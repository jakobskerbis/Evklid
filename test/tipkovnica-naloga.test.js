// Pilot 1. 12. 2026 (pregled pripravljenosti, ovira 2): na telefonu pokončno je Evklidova tipkovnica ob prvi nalogi
// polje za odgovor dvignila na sredino (scrollIntoView »center«), besedilo naloge pa je zdrsnilo pod glavo; vidni sta bili
// le »… ulomek).«, polje in tipkovnica. Zdaj (public/tipkovnica.js pokaziNalogo): besedilo naloge in polje sta hkrati
// vidna nad tipkovnico. Ležeče stoji tipkovnica desno (UX-106, test/lezece.test.js): polje ostane na zaslonu.
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { createApp } from "../server/app.js";
import { openDb } from "../server/db.js";

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
test.after(() => chromium?.close());
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 180000 };

const DOLGO =
  "Zaporedje je podano s splošnim členom a(n) = (n + 5)/(3n − 2). Izračunaj člen a(12) in ga zapiši kot okrajšan ulomek. Nato preveri, ali je zaporedje naraščajoče, in rezultat zapiši kot okrajšan ulomek. Pri tem upoštevaj, da je n naravno število, in odgovor zapiši brez decimalne vejice (okrajšan ulomek).";

// Prva naloga Vadnice (odrasli maturant: srednja šola, 4. letnik) z dolgim besedilom kot pri pilotu. Naloge so naključne,
// zato besedilo zamenjamo in tipkovnico odpremo znova (prvo odprtje za polje). Kartica je ob spodnjem robu zaslona, kot
// ko je naloga pod lekcijo; spodaj: prostor pod kartico, da se pogled lahko pomakne tudi navzdol.
async function odpri(fn, viewport, spodaj = 0, besedilo = DOLGO) {
  const app = createApp(openDb(":memory:"), { scheduler: false, log: { error() {}, warn() {}, info() {} } });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const ctx = await chromium.newContext({ viewport, isMobile: true, hasTouch: true, locale: "sl-SI", serviceWorkers: "block" });
  try {
    const p = await ctx.newPage();
    const errors = [];
    p.on("pageerror", (e) => errors.push(e.message));
    await p.goto(base + "/healthz");
    const id = await p.evaluate(() =>
      fetch("/api/students", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify({ name: "Maja", settings: { interests: [], educational_track: "SREDNJA_SOLA", curriculum_level: "4. letnik", subject: "MAT" } }) })
        .then((r) => r.json())
        .then((s) => s.id),
    );
    await p.evaluate((id) => (localStorage.setItem("studentId", String(id)), localStorage.setItem("evklid.tour", "1")), id);
    // Prva naloga teme (vaja ali test predznanja) je včasih z izbirami (npr. matematična indukcija), brez polja #answer
    // (pregled profila B 1. 12.: 1 od 30, pod obremenitvijo pogosteje). Strežnik ob ponovni zahtevi vrne isto nerešeno
    // nalogo, zato jo v odgovoru spremenimo v nalogo s poljem: besedilo ostane pravo, test preverja le postavitev in
    // odgovora ne pošlje.
    await p.route(/\/(practice\/next|pretest)$/, async (route) => {
      const res = await route.fetch();
      const body = await res.json().catch(() => null);
      if (body?.task?.answerType !== "choice") return route.fulfill({ response: res });
      const { options, optionsTex, correctIndex, ...task } = body.task;
      await route.fulfill({ response: res, json: { ...body, task: { ...task, answerType: "number" } } });
    });
    await p.goto(base + "/");
    await p.waitForFunction(() => window.evklid && window.evklid.showView, null, { timeout: 60000 });
    // Glavni gumb Učne poti (»Vadi«): prva tema, kot pri pilotu.
    await p.waitForSelector("#view-path #xp-card .hero button.primary", { timeout: 60000 });
    await p.click("#xp-card .hero button.primary");
    await p.waitForSelector("#view-topic .topic-head, #view-topic #practice .task");
    for (let i = 0; i < 8 && !(await p.locator("#answer").isVisible()); i++) {
      for (const s of ["#pt-practice", "#t-practice", "#ex-next", "#p-skip"])
        if (await p.locator(s).isVisible()) {
          await p.click(s, { timeout: 4000 });
          break;
        }
      await p.waitForTimeout(500);
    }
    // Na napravi na dotik se tipkovnica odpre sama; če se ne, jo odpre dotik polja.
    if (!(await p.locator(".tk:not([hidden])").count())) await p.locator("#answer").tap();
    await p.waitForSelector(".tk:not([hidden])");
    await p.waitForTimeout(300);
    await p.locator(".tk .tk-hide").click();
    await p.waitForFunction(() => !document.body.classList.contains("tk-open"));
    await p.evaluate(
      ([besedilo, spodaj]) => {
        const card = document.querySelector("#view-topic .card.task");
        if (besedilo) card.querySelector(".task-text").textContent = besedilo;
        card.querySelectorAll("figure.fig").forEach((f) => f.remove()); // naključna naloga s sliko ne gre na zaslon
        if (spodaj) card.insertAdjacentHTML("afterend", `<div style="height:${spodaj}px"></div>`);
        card.scrollIntoView({ block: "end" });
      },
      [besedilo, spodaj],
    );
    await p.locator("#answer").tap();
    await p.waitForSelector(".tk:not([hidden])");
    await p.waitForTimeout(500);
    await fn(p);
    assert.deepEqual(errors, []);
  } finally {
    await ctx.close();
    server.close();
  }
}

test("telefon 390 × 844 pokončno: ob odprti tipkovnici sta besedilo prve naloge in polje za odgovor vidna", opts, async () => {
  await odpri(async (p) => {
    const m = await p.evaluate(() => {
      const tk = document.querySelector(".tk:not([hidden])").getBoundingClientRect().top;
      const glava = document.querySelector("body > .topbar")?.getBoundingClientRect().bottom || 0;
      const task = document.querySelector("#view-topic .card.task");
      const besedilo = task.querySelector(".task-text").getBoundingClientRect();
      const polje = document.querySelector("#answer").getBoundingClientRect();
      // Zgoraj ga ne sme prekriti nič (glava, pasica): točka v prvi vrstici besedila je besedilo samo.
      const prvaVrstica = document.elementFromPoint(besedilo.left + 4, besedilo.top + 6);
      return {
        besediloOdGlave: Math.round(besedilo.top - glava),
        besediloNadTipkovnico: Math.round(tk - besedilo.bottom),
        poljeNadTipkovnico: Math.round(tk - polje.bottom),
        prvaVrsticaVidna: !!prvaVrstica && task.querySelector(".task-text").contains(prvaVrstica),
        visina: Math.round(polje.bottom - besedilo.top),
        prostor: Math.round(tk - glava),
      };
    });
    // Besedilo in polje gresta skupaj v prostor med glavo in tipkovnico (sicer bi test ne preveril tega primera).
    assert.ok(m.visina < m.prostor, `naloga je višja od prostora: ${JSON.stringify(m)}`);
    assert.ok(m.besediloOdGlave >= 0 && m.prvaVrsticaVidna, `začetek besedila naloge je viden: ${JSON.stringify(m)}`);
    assert.ok(m.besediloNadTipkovnico >= 0 && m.poljeNadTipkovnico >= 0, `besedilo in polje sta nad tipkovnico: ${JSON.stringify(m)}`);
  }, { width: 390, height: 844 });
});

test("telefon 844 × 390 ležeče: tipkovnica desno, polje za odgovor ostane na zaslonu (ne odleti nad rob)", opts, async () => {
  // Pregled 1. 12.: ležeče je bila višina tipkovnice (cel zaslon) odšteta od višine okna, zato je pokaziNalogo polje
  // pomaknil nad zgornji rob (top −63). Prostor pod kartico omogoči ta premik.
  await odpri(async (p) => {
    const m = await p.evaluate(() => {
      const tk = document.querySelector(".tk:not([hidden])").getBoundingClientRect();
      const polje = document.querySelector("#answer").getBoundingClientRect();
      return { tkLevo: Math.round(tk.left), tkVrh: Math.round(tk.top), poljeVrh: Math.round(polje.top), poljeDno: Math.round(polje.bottom), poljeDesno: Math.round(polje.right), visina: innerHeight };
    });
    assert.ok(m.tkVrh <= 1, `tipkovnica ob strani čez vso višino: ${JSON.stringify(m)}`);
    assert.ok(m.poljeVrh >= 0 && m.poljeDno <= m.visina && m.poljeDesno <= m.tkLevo + 1, `polje je na zaslonu levo od tipkovnice: ${JSON.stringify(m)}`);
  }, { width: 844, height: 390 }, 1200);
});

// Pregled profila B 1. 12.: kratka naloga gre na zaslon cela, a najmanjši premik je pustil gumb pod poljem (»Namig«,
// v testu predznanja »Tega še ne znam«) pod tipkovnico (na main viden). Če gre kartica cela, je cela nad tipkovnico.
for (const [ime, viewport, isMobile] of [
  ["telefon 390 × 844", { width: 390, height: 844 }, true],
  ["iPad 820 × 1180", { width: 820, height: 1180 }, true],
])
  test(`${ime}: kratka naloga, ob odprti tipkovnici je cela kartica (tudi gumb pod poljem) nad njo`, opts, async () => {
    await odpri(
      async (p) => {
        const m = await p.evaluate(() => {
          const tk = document.querySelector(".tk:not([hidden])").getBoundingClientRect().top;
          const card = document.querySelector("#view-topic .card.task").getBoundingClientRect();
          const gumb = document.querySelector("#hint-btn, #p-skip")?.getBoundingClientRect();
          return { tk: Math.round(tk), kartica: [Math.round(card.top), Math.round(card.bottom)], gumb: gumb && Math.round(gumb.bottom) };
        });
        assert.ok(m.kartica[1] <= m.tk, `kartica je nad tipkovnico: ${JSON.stringify(m)}`);
        if (m.gumb != null) assert.ok(m.gumb <= m.tk, `gumb pod poljem je nad tipkovnico: ${JSON.stringify(m)}`);
      },
      viewport,
      0,
      "Izračunaj 3 + 4.",
    );
  });

// Pregled profila B 1. 12. (prehod 3): besedilo naloge zraste po odprtju tipkovnice (pisave ali KaTeX pridejo pozneje na
// počasni povezavi); polje, postavljeno tik nad tipkovnico, je zdrsnilo podnjo in tam ostalo (4 od 10 pri 360 × 740).
test("telefon 360 × 740: besedilo naloge zraste po odprtju tipkovnice, polje ostane nad njo", opts, async () => {
  await odpri(
    async (p) => {
      await p.evaluate(() => {
        const tx = document.querySelector("#view-topic .card.task .task-text");
        tx.textContent += " Nato zapiši še vse vmesne korake in rezultat preveri s preizkusom. ".repeat(3);
      });
      await p.waitForTimeout(400);
      const m = await p.evaluate(() => {
        const tk = document.querySelector(".tk:not([hidden])").getBoundingClientRect().top;
        const polje = document.querySelector("#answer").getBoundingClientRect();
        return { tk: Math.round(tk), polje: [Math.round(polje.top), Math.round(polje.bottom)] };
      });
      assert.ok(m.polje[0] >= 0 && m.polje[1] <= m.tk, `polje je po rasti besedila nad tipkovnico: ${JSON.stringify(m)}`);
    },
    { width: 360, height: 740 },
    0,
    "Izračunaj 3 + 4.",
  );
});
