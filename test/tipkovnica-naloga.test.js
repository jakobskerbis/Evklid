// Pilot 1. 12. 2026 (pregled pripravljenosti, ovira 2): na telefonu pokončno je Evklidova tipkovnica ob prvi nalogi
// polje za odgovor dvignila na sredino (scrollIntoView »center«), besedilo naloge pa je zdrsnilo pod glavo; vidni sta bili
// le »… ulomek).«, polje in tipkovnica. Zdaj (public/tipkovnica.js pokaziNalogo): besedilo naloge in polje sta hkrati
// vidna nad tipkovnico. Ležeči telefon pokriva test/lezece.test.js (UX-106).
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

test("telefon 390 × 844 pokončno: ob odprti tipkovnici sta besedilo prve naloge in polje za odgovor vidna", opts, async () => {
  const app = createApp(openDb(":memory:"), { scheduler: false, log: { error() {}, warn() {}, info() {} } });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const ctx = await chromium.newContext({ viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true, locale: "sl-SI", serviceWorkers: "block" });
  try {
    const p = await ctx.newPage();
    const errors = [];
    p.on("pageerror", (e) => errors.push(e.message));
    await p.goto(base + "/healthz");
    // Odrasli maturant iz pilota: srednja šola, 4. letnik (naloge z dolgim besedilom in ulomki).
    const id = await p.evaluate(() =>
      fetch("/api/students", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify({ name: "Maja", settings: { interests: [], educational_track: "SREDNJA_SOLA", curriculum_level: "4. letnik", subject: "MAT" } }) })
        .then((r) => r.json())
        .then((s) => s.id),
    );
    await p.evaluate((id) => (localStorage.setItem("studentId", String(id)), localStorage.setItem("evklid.tour", "1")), id);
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
    // Naloge so naključne: zapremo tipkovnico, damo nalogi dolgo besedilo kot pri pilotu (5–6 vrstic) in jo odpremo znova
    // (prvo odprtje za polje), da test vedno preveri primer, ko »center« besedilo potisne pod glavo.
    await p.locator(".tk .tk-hide").click();
    await p.waitForFunction(() => !document.body.classList.contains("tk-open"));
    await p.evaluate(() => {
      document.querySelector("#view-topic .card.task .task-text").textContent =
        "Zaporedje je podano s splošnim členom a(n) = (n + 5)/(3n − 2). Izračunaj člen a(12) in ga zapiši kot okrajšan ulomek. Nato preveri, ali je zaporedje naraščajoče, in rezultat zapiši kot okrajšan ulomek. Pri tem upoštevaj, da je n naravno število, in odgovor zapiši brez decimalne vejice (okrajšan ulomek).";
      // Kot pri pilotu: naloga je pod lekcijo, kartica ob spodnjem robu zaslona (polje bi bilo pod tipkovnico).
      document.querySelector("#view-topic .card.task").scrollIntoView({ block: "end" });
    });
    await p.locator("#answer").tap();
    await p.waitForSelector(".tk:not([hidden])");
    await p.waitForTimeout(500);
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
    assert.deepEqual(errors, []);
  } finally {
    await ctx.close();
    server.close();
  }
});
