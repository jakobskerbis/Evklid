// Pilot 1. 12. 2026 (pregled pripravljenosti, ovira 2): na telefonu pokončno je Evklidova tipkovnica ob prvi nalogi
// polje za odgovor dvignila na sredino (scrollIntoView »center«), besedilo naloge pa je zdrsnilo pod glavo; vidni sta bili
// le »… ulomek).«, polje in tipkovnica. Zdaj (public/tipkovnica.js pokaziNalogo): besedilo naloge in polje sta hkrati
// vidna nad tipkovnico. Ležeče stoji tipkovnica desno (UX-106, test/vmesnik/lezece.test.js): polje ostane na zaslonu.
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";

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
// ko je naloga pod lekcijo; spodaj: prostor pod kartico, da se pogled lahko pomakne tudi navzdol. vrzel: kartica je
// toliko px nižja od prostora med glavo in tipkovnico (višino doda prazen blok v besedilu, gumb ostane ob dnu kartice).
async function odpri(fn, viewport, spodaj = 0, besedilo = DOLGO, vrzel = null, odVrha = null) {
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
    // Zgornji rob vidnega dela kot v public/tipkovnica.js (pokaziNalogo): drsni pogled polja (v Vadnici #view-topic pod
    // glavo) ali pritrjena glava; sc: drsni pogled ali null, če drsi okno.
    await p.evaluate(() => {
      window.vrhTest = () => {
        let sc = document.querySelector("#answer")?.parentElement;
        while (sc && sc !== document.body && !(/(auto|scroll)/.test(getComputedStyle(sc).overflowY) && sc.scrollHeight > sc.clientHeight)) sc = sc.parentElement;
        if (sc && sc !== document.body) return { zgoraj: sc.getBoundingClientRect().top, sc };
        const glava = document.querySelector("body > .topbar");
        return { zgoraj: glava && /fixed|sticky/.test(getComputedStyle(glava).position) ? glava.getBoundingClientRect().bottom : 0, sc: null };
      };
    });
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
    // Dotik ponovimo: kartica se lahko med njim izriše znova (počasen CI) in fokus izgine s starim poljem.
    for (let i = 0; i < 5 && !(await p.locator(".tk:not([hidden])").count()); i++) {
      await p.locator("#answer").tap();
      await p.waitForSelector(".tk:not([hidden])", { timeout: 2000 }).catch(() => {});
    }
    await p.waitForSelector(".tk:not([hidden])");
    await p.waitForTimeout(300);
    // Višina tipkovnice in zgornji rob vidnega dela ob odprti tipkovnici (tedaj sta pasici skriti, pogled je višje).
    const [tkVisina, zgorajOdprta] = await p.evaluate(() => [document.querySelector(".tk:not([hidden])").getBoundingClientRect().height, window.vrhTest().zgoraj]);
    await p.locator(".tk .tk-hide").click();
    await p.waitForFunction(() => !document.body.classList.contains("tk-open"));
    await p.evaluate(
      ([besedilo, spodaj, vrzel, tkVisina, zgorajOdprta, odVrha]) => {
        const card = document.querySelector("#view-topic .card.task");
        if (besedilo) card.querySelector(".task-text").textContent = besedilo;
        card.querySelectorAll("figure.fig").forEach((f) => f.remove()); // naključna naloga s sliko ne gre na zaslon
        if (vrzel != null) {
          const prostor = (window.visualViewport?.height || innerHeight) - tkVisina - zgorajOdprta;
          const dodaj = Math.round(prostor - vrzel - card.getBoundingClientRect().height);
          card.querySelector(".task-text").insertAdjacentHTML("beforeend", `<span class="test-visina" style="display:block;height:${dodaj}px"></span>`);
        }
        if (spodaj) card.insertAdjacentHTML("afterend", `<div style="height:${spodaj}px"></div>`);
        // odVrha: vrh kartice toliko px pod zgornjim robom pogleda (učenec je bral nalogo), sicer kartica ob dnu.
        if (odVrha == null) card.scrollIntoView({ block: "end" });
        else {
          card.scrollIntoView({ block: "start" });
          window.vrhTest().sc?.scrollBy({ top: -odVrha, behavior: "instant" });
        }
      },
      [besedilo, spodaj, vrzel, tkVisina, zgorajOdprta, odVrha],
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

// Preverba #1243 (koordinacijska nit profila B, 1. 12.): kartica, ki gre ravno še med glavo in tipkovnico (manj kot 16 px
// rezerve), je šla po poti »ne gre cela«: polje tik nad tipkovnico, gumb pod njim pod tipkovnico, nad kartico prazno
// (390 × 844: kartica 440 px v prostoru 448 px; iPad: 715 px v 724 px). Zdaj je cela nad tipkovnico z manjšim robom.
// Kartica, ki je malo višja od prostora (iPad ležeče: 370 px v 364 px), gre na vrh in ne pusti praznega prostora nad sabo.
for (const [ime, viewport, vrzel, odVrha = null] of [
  ["telefon 390 × 844, kartica 8 px nižja od prostora", { width: 390, height: 844 }, 8],
  ["telefon 390 × 844, kartica 2 px nižja od prostora", { width: 390, height: 844 }, 2],
  ["iPad 820 × 1180, kartica 9 px nižja od prostora", { width: 820, height: 1180 }, 9],
  ["iPad 1180 × 820 ležeče, kartica 6 px višja od prostora", { width: 1180, height: 820 }, -6],
  ["telefon 390 × 844, kartica 4 px višja, vrh 30 px pod glavo", { width: 390, height: 844 }, -4, 30],
])
  test(`${ime}: kartica je na vrhu, gumb pod poljem nad tipkovnico`, opts, async () => {
    await odpri(
      async (p) => {
        const m = await p.evaluate(() => {
          const tk = document.querySelector(".tk:not([hidden])").getBoundingClientRect().top;
          const card = document.querySelector("#view-topic .card.task").getBoundingClientRect();
          const gumb = document.querySelector("#hint-btn, #p-skip")?.getBoundingClientRect();
          const polje = document.querySelector("#answer").getBoundingClientRect();
          return { tk: Math.round(tk), zgoraj: Math.round(window.vrhTest().zgoraj), kartica: [Math.round(card.top), Math.round(card.bottom)], polje: Math.round(polje.bottom), gumb: gumb && [Math.round(gumb.top), Math.round(gumb.bottom)] };
        });
        const s = JSON.stringify(m);
        if (m.kartica[1] - m.kartica[0] <= m.tk - m.zgoraj) assert.ok(m.kartica[0] >= m.zgoraj - 1 && m.kartica[1] <= m.tk + 1, `kartica je cela med glavo in tipkovnico: ${s}`);
        else assert.ok(Math.abs(m.kartica[0] - m.zgoraj) <= 1 && m.polje <= m.tk, `višja kartica je na vrhu, polje nad tipkovnico: ${s}`);
        if (m.gumb) assert.ok(m.gumb[1] <= m.tk, `gumb pod poljem je nad tipkovnico: ${s}`);
      },
      viewport,
      odVrha == null ? 0 : 600, // prostor pod kartico, da gre njen vrh res pod glavo
      "Izračunaj 3 + 4.",
      vrzel,
      odVrha,
    );
  });

// Preverba #1243: po »Preveri« na Evklidovi tipkovnici (tipkovnica ostane odprta) je sledenje kartici ob njeni rasti
// (pozne pisave, KaTeX, povratna informacija zraste) pogled vleklo nazaj do polja; povratna informacija je zdrsnila pod
// tipkovnico (390 × 844: »Ni še pravilno …« [475,598] pod 509). Oddaja sledenje konča. Odgovor strežnika je stalen
// (»retry«), da je izid enak pri vsaki nalogi.
test("telefon 390 × 844: po »Preveri« na tipkovnici ostane povratna informacija vidna, ko zraste", opts, async () => {
  await odpri(async (p) => {
    await p.route(/\/tasks\/\d+\/answer$/, (route) => route.fulfill({ json: { retry: true, message: "Zapiši rezultat kot okrajšan ulomek." } }));
    await p.fill("#answer", "5");
    await p.locator(".tk:not([hidden]) .go").click();
    await p.waitForFunction(() => document.querySelector("#feedback")?.textContent.includes("okrajšan"));
    await p.waitForTimeout(800); // gladek pomik do povratne informacije
    const meri = () =>
      p.evaluate(() => {
        const tk = document.querySelector(".tk:not([hidden])")?.getBoundingClientRect().top ?? innerHeight;
        const fb = document.querySelector("#feedback .fb").getBoundingClientRect();
        const { zgoraj, sc } = window.vrhTest();
        return { tk: Math.round(tk), zgoraj: Math.round(zgoraj), fb: [Math.round(fb.top), Math.round(fb.bottom)], st: Math.round(sc ? sc.scrollTop : scrollY) };
      });
    const pred = await meri();
    // Prva vrstica povratne informacije: vsaj 20 px nad tipkovnico in pod glavo.
    const vidna = (m) => m.fb[0] >= m.zgoraj && m.fb[0] + 20 <= m.tk;
    assert.ok(vidna(pred), `po »Preveri« je povratna informacija vidna: ${JSON.stringify(pred)}`);
    // Povratna informacija zraste (kot razlaga, ki pride pozneje): kartica naloge zraste pod poljem.
    await p.evaluate(() => document.querySelector("#feedback").insertAdjacentHTML("beforeend", '<div class="fb info">Pomagaj si z razširitvijo ulomka in ga nato okrajšaj.</div>'));
    await p.waitForTimeout(500);
    const po = await meri();
    assert.ok(vidna(po), `povratna informacija je še vidna nad tipkovnico: ${JSON.stringify({ pred, po })}`);
    assert.ok(po.st >= pred.st - 1, `pogled se ni pomaknil nazaj navzgor: ${JSON.stringify({ pred, po })}`);
  }, { width: 390, height: 844 });
});

// Sledenje (slediNalogi) pogled le dvigne, da polje ne zdrsne pod tipkovnico; nazaj navzgor ga ne vleče nikoli, tudi ko
// je pogled pomaknila aplikacija (npr. do povratne informacije) in kartica nato zraste.
test("telefon 390 × 844: rast kartice po pomiku aplikacije navzdol pogleda ne vleče nazaj navzgor", opts, async () => {
  await odpri(async (p) => {
    const pred = await p.evaluate(async () => {
      const { sc } = window.vrhTest();
      (sc || window).scrollBy({ top: 200, behavior: "instant" });
      await new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(r)));
      return Math.round(sc ? sc.scrollTop : scrollY);
    });
    await p.evaluate(() => {
      const tx = document.querySelector("#view-topic .card.task .task-text");
      tx.textContent += " Nato zapiši še vse vmesne korake in rezultat preveri s preizkusom.".repeat(2);
    });
    await p.waitForTimeout(500);
    const po = await p.evaluate(() => {
      const { sc } = window.vrhTest();
      return Math.round(sc ? sc.scrollTop : scrollY);
    });
    assert.ok(po >= pred - 1, `pogled ostane (ali se dvigne), ne gre nazaj navzgor: pred ${pred}, po ${po}`);
  }, { width: 390, height: 844 }, 600);
});

// Pregled #1243 (prehod 2, 1. 12.): ležeče se tipkovnica v vaji odpre sama, medtem ko nextPractice še gladko pomika
// do naloge (scrollIntoView »smooth«). Ko tipkovnica stopi ob stran, se vsebina zoži in cilj gladkega pomika ne velja
// več; če pokaziNalogo ne pomakne ničesar (d = 0), gladki pomik teče naprej in kartica ostane pod zaslonom.
test("telefon 844 × 390 ležeče: naloga v vaji, tipkovnica se odpre sama, polje je na zaslonu", opts, async () => {
  const app = createApp(openDb(":memory:"), { scheduler: false, log: { error() {}, warn() {}, info() {} } });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const ctx = await chromium.newContext({ viewport: { width: 844, height: 390 }, isMobile: true, hasTouch: true, locale: "sl-SI", serviceWorkers: "block" });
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
    // Brez testa predznanja (naravnost v vajo, nextPractice) in s kratko nalogo s poljem.
    await p.route(/\/pretest$/, (route) => route.fulfill({ json: { skip: true } }));
    await p.route(/\/practice\/next$/, async (route) => {
      const res = await route.fetch();
      const body = await res.json().catch(() => null);
      if (!body?.task) return route.fulfill({ response: res });
      const { options, optionsTex, correctIndex, figure, ...task } = body.task;
      await route.fulfill({ response: res, json: { ...body, task: { ...task, answerType: "number", text: "Izračunaj 3 + 4." } } });
    });
    await p.goto(base + "/");
    await p.waitForFunction(() => window.evklid && window.evklid.showView, null, { timeout: 60000 });
    await p.waitForSelector("#view-path #xp-card .hero button.primary", { timeout: 60000 });
    await p.click("#xp-card .hero button.primary");
    await p.waitForSelector("#view-topic .topic-head, #view-topic #practice .task");
    for (let i = 0; i < 8 && !(await p.locator("#answer").count()); i++) {
      for (const s of ["#pt-practice", "#t-practice", "#ex-next", "#p-skip"])
        if (await p.locator(s).isVisible()) {
          await p.click(s, { timeout: 4000 });
          break;
        }
      await p.waitForTimeout(500);
    }
    await p.waitForSelector(".tk:not([hidden])", { timeout: 15000 });
    await p.waitForTimeout(1500); // gladki pomik aplikacije bi se do zdaj končal
    const m = await p.evaluate(() => {
      const tk = document.querySelector(".tk:not([hidden])").getBoundingClientRect();
      const polje = document.querySelector("#answer").getBoundingClientRect();
      return { tkLevo: Math.round(tk.left), polje: [Math.round(polje.top), Math.round(polje.bottom), Math.round(polje.right)], visina: innerHeight };
    });
    assert.ok(m.polje[0] >= 0 && m.polje[1] <= m.visina && m.polje[2] <= m.tkLevo + 1, `polje je na zaslonu levo od tipkovnice: ${JSON.stringify(m)}`);
    assert.deepEqual(errors, []);
  } finally {
    await ctx.close();
    server.close();
  }
});

// AUDIT-107 (prvotni primer pilota 1. 12.: iPhone 13 Safari 390 × 664, dolga naloga): prej je bila nad tipkovnico vidna le
// zadnja vrstica besedila (»… ulomek).«). Besedilo (13 vrstic) in polje skupaj nista višja od prostora med glavo in
// tipkovnico, zato je polje tik nad tipkovnico in nad njim čim več besedila (vsaj 40 %; pred #1243 32 px od 258). Učenec
// začetek prebere s pomikom navzgor: tipkovnica ostane odprta in pogleda nič ne vleče nazaj, tudi ko kartica nato zraste
// (sledenje se ob pomiku navzgor konča). Pomik je dogodek scroll (drsnik, tipke); poteg s prstom (touchmove) ga konča takoj.
test("AUDIT-107: telefon 390 × 664, dolga naloga: polje nad tipkovnico, nad njim vsaj pol besedila, začetek s pomikom navzgor", opts, async () => {
  await odpri(async (p) => {
    const meri = () =>
      p.evaluate(() => {
        const tk = document.querySelector(".tk:not([hidden])")?.getBoundingClientRect().top ?? null;
        const { zgoraj } = window.vrhTest();
        const b = document.querySelector("#view-topic .card.task .task-text").getBoundingClientRect();
        const polje = document.querySelector("#answer").getBoundingClientRect();
        return { tk: tk == null ? null : Math.round(tk), zgoraj: Math.round(zgoraj), besedilo: [Math.round(b.top), Math.round(b.bottom)], polje: [Math.round(polje.top), Math.round(polje.bottom)] };
      });
    const m = await meri();
    const s = JSON.stringify(m);
    assert.ok(m.polje[0] >= m.zgoraj && m.polje[1] <= m.tk, `polje je med glavo in tipkovnico: ${s}`);
    const vidno = Math.min(m.besedilo[1], m.tk) - Math.max(m.besedilo[0], m.zgoraj);
    assert.ok(vidno >= 0.4 * (m.besedilo[1] - m.besedilo[0]), `nad tipkovnico je vidnih vsaj 40 % besedila: ${s}`);
    // Učenec pomakne pogled navzgor do začetka besedila (kot poteg s prstom).
    await p.evaluate((dy) => {
      const { sc } = window.vrhTest();
      (sc || window).scrollBy({ top: -dy, behavior: "instant" });
      (sc || window).dispatchEvent(new Event("scroll"));
    }, Math.max(0, m.zgoraj - m.besedilo[0] + 4));
    await p.waitForTimeout(400);
    const po = await meri();
    assert.ok(po.tk != null, `tipkovnica je po pomiku še odprta: ${JSON.stringify(po)}`);
    assert.ok(po.besedilo[0] >= po.zgoraj && po.besedilo[0] < po.tk, `po pomiku navzgor je začetek besedila viden: ${JSON.stringify({ m, po })}`);
    // Kartica nato zraste (pozne pisave, KaTeX): sledenje je končano, pogled ostane pri začetku besedila.
    await p.evaluate(() => document.querySelector("#view-topic .card.task .task-text").insertAdjacentHTML("beforeend", '<span style="display:block;height:80px"></span>'));
    await p.waitForTimeout(500);
    const rast = await meri();
    assert.ok(rast.besedilo[0] >= rast.zgoraj, `po rasti kartice je začetek besedila še viden: ${JSON.stringify({ po, rast })}`);
  }, { width: 390, height: 664 });
});

// UX-110 ostanek (j 7. 12. 2026: pred pilotom): pri kartici, ki je dosti višja od prostora (360 × 740), so bili gumbi pod
// poljem (»Namig«, »Tega še ne znam«) pod tipkovnico, dosegljivi šele po zaprtju tipkovnice. Tipkovnica jih zdaj pokaže v
// vrstici nad tipkami (tipkovnica.js dejanjaHtml); dotik sproži pravi gumb. Kratka kartica (gumbi vidni) vrstice nima.
// Prva naloga je naključna (vaja z namigom ali test predznanja s »Tega še ne znam«); če ni nobenega takega gumba, ga test
// doda kot »Namig« (isti izbirnik), da preverja tipkovnico in ne izbora naloge.
async function gumbPodPoljem(p) {
  return p.evaluate(() => {
    const card = document.querySelector("#view-topic .card.task");
    let b = card.querySelector('#hint-btn, #p-skip, #c-skip, [data-pn="quiz-skip"]');
    if (!b) {
      card.querySelector("#feedback").insertAdjacentHTML("beforebegin", '<div class="hint-row"><button type="button" class="ghost small" id="hint-btn"><span>Namig</span></button></div>');
      b = card.querySelector("#hint-btn");
    }
    window.__klik = 0;
    // Kot »Namig« v Vadnici: med nalaganjem je gumb onemogočen, nato dobi nov napis (vadnica.js #hint-btn).
    b.addEventListener(
      "click",
      (e) => {
        e.preventDefault();
        e.stopImmediatePropagation();
        window.__klik++;
        b.disabled = true;
        setTimeout(() => ((b.disabled = false), (b.innerHTML = "<span>Še en namig</span>")), 700);
      },
      true,
    );
    return b.textContent.trim();
  });
}
test("UX-110: telefon 360 × 740, dolga naloga: gumbi pod poljem so v vrstici nad tipkami, dotik sproži pravi gumb", opts, async () => {
  await odpri(
    async (p) => {
      const napis = await gumbPodPoljem(p);
      // Gumb je dodan po odprtju: tipkovnico zapremo in odpremo znova (prvo odprtje za polje, kot učenec).
      await p.locator(".tk .tk-hide").click();
      await p.waitForFunction(() => !document.body.classList.contains("tk-open"));
      await p.locator("#answer").tap();
      await p.waitForSelector(".tk:not([hidden]) .tk-dejanja .dej", { timeout: 5000 });
      const m = await p.evaluate(() => {
        const tk = document.querySelector(".tk:not([hidden])").getBoundingClientRect();
        const polje = document.querySelector("#answer").getBoundingClientRect();
        const pravi = document.querySelector('#view-topic .card.task :is(#hint-btn, #p-skip, #c-skip)').getBoundingClientRect();
        const vVrsticiZavihkov = !!document.querySelector(".tk-tabs .tk-dejanja .dej");
        const dej = [...document.querySelectorAll(".tk-dejanja .dej")];
        return { tk: Math.round(tk.top), polje: Math.round(polje.bottom), pravi: Math.round(pravi.bottom), vVrsticiZavihkov, napisi: dej.map((d) => d.textContent.trim()), vidna: dej.every((d) => d.getBoundingClientRect().top >= tk.top && d.getBoundingClientRect().bottom <= innerHeight) };
      });
      const s = JSON.stringify(m);
      assert.ok(m.pravi > m.tk, `pravi gumb je (vsaj delno) pod tipkovnico (sicer test ne preverja ničesar): ${s}`);
      assert.ok(m.vVrsticiZavihkov, `gumb je v vrstici zavihkov (tipkovnica ni višja): ${s}`);
      assert.ok(m.napisi.includes(napis), `vrstica nad tipkami ima »${napis}«: ${s}`);
      assert.ok(m.vidna, `vrstica je v tipkovnici in na zaslonu: ${s}`);
      assert.ok(m.polje <= m.tk, `polje ostane nad (višjo) tipkovnico: ${s}`);
      // Učenec je prej podrsal po besedilu naloge (pritisk na strani brez klika): dotik nadomestnega gumba tipkovnice ne
      // sme zapreti (pregled #1395: klik na pravi gumb je zunaj plošče in je štel kot dotik zunaj tipkovnice).
      await p.evaluate(() => document.querySelector("#view-topic .card.task .task-text").dispatchEvent(new PointerEvent("pointerdown", { bubbles: true, pointerType: "touch" })));
      await p.locator(".tk-dejanja .dej", { hasText: napis }).tap();
      await p.waitForFunction(() => window.__klik === 1, null, { timeout: 3000 });
      await p.waitForTimeout(400);
      assert.ok(await p.evaluate(() => document.body.classList.contains("tk-open")), "tipkovnica ostane odprta po dotiku nadomestnega gumba");
      // Med nalaganjem ostane v vrstici (onemogočen), nato z novim napisom (pregled #1395).
      await p.waitForFunction(() => [...document.querySelectorAll(".tk-dejanja .dej")].some((d) => d.textContent.trim() === "Še en namig" && !d.disabled), null, { timeout: 4000 });
    },
    { width: 360, height: 740 },
    0,
    DOLGO,
    -300,
  );
});

test("UX-110: kratka naloga (gumbi nad tipkovnico) nima vrstice dejanj", opts, async () => {
  await odpri(
    async (p) => {
      await gumbPodPoljem(p);
      await p.locator(".tk .tk-hide").click();
      await p.waitForFunction(() => !document.body.classList.contains("tk-open"));
      await p.locator("#answer").tap();
      await p.waitForSelector(".tk:not([hidden])");
      await p.waitForTimeout(600);
      assert.equal(await p.locator(".tk-dejanja").count(), 0, "gumbi so vidni nad tipkovnico, vrstice ni");
    },
    { width: 390, height: 844 },
    0,
    "Izračunaj 2 + 3.",
  );
});
