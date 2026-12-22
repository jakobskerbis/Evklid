// Obrat tablice (j, 10. 12. 2026, kartica »Kot računalnik«): ležeča tablica ima plavajoča okna kot računalnik, pokončna
// spodnji list. Ob obratu odprta okna preidejo v nov način (okna.js preklopiNacin): list je en sam, pripeto okno ne pusti
// odmika (body.docked), pogled ostane isti in zapis v zgodovini ostane. Pade na stari različici: okna so ostala v starem načinu.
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

test("obrat iPada: okna ↔ spodnji list, brez odmika, vnos, fokus in zgodovina ostanejo, ročaji za prst", opts, async () => {
  const app = createApp(openDb(":memory:"), { scheduler: false, log: { error() {}, warn() {}, info() {} } });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const ctx = await chromium.newContext({ viewport: { width: 1180, height: 820 }, isMobile: true, hasTouch: true, serviceWorkers: "block" });
  try {
    const p = await ctx.newPage();
    const errors = [];
    p.on("pageerror", (e) => errors.push(e.message));
    await p.goto(base + "/healthz");
    const id = await p.evaluate(() =>
      fetch("/api/students", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify({ name: "Nika", settings: { interests: [], educational_track: "OSNOVNA_SOLA", curriculum_level: "9. razred", subject: "MAT" } }) })
        .then((r) => r.json())
        .then((s) => s.id),
    );
    await p.evaluate((id) => (localStorage.setItem("studentId", String(id)), localStorage.setItem("evklid.tour", "1")), id);
    await p.goto(base + "/");
    await p.waitForFunction(() => window.evklid && window.evklid.openWindow, null, { timeout: 60000 });
    await p.waitForSelector("#view-path #xp-card .hero", { timeout: 60000 });
    const stanje = () =>
      p.evaluate(() => ({
        okna: [...document.querySelectorAll("#okna .okno")].map((o) => `${o.dataset.view}:${o.classList.contains("okno-sheet") ? "list" : "okno"}`).sort(),
        docked: document.body.classList.contains("docked"),
        rocaji: document.querySelectorAll("#okna .okno-rs").length,
        zgodovina: history.length,
        vnos: document.getElementById("input")?.value,
        fokus: document.activeElement?.id || document.activeElement?.tagName,
      }));

    // Ležeče: dve okni, klepet pripet desno (odmakne glavni pogled), v polju je začet odgovor.
    await p.evaluate(() => {
      window.evklid.openWindow("uci");
      window.evklid.openWindow("chat", { snap: "right" });
    });
    await p.waitForSelector("#okna .okno #input", { state: "visible" });
    await p.evaluate(() => (document.getElementById("input").value = "2 + 3"));
    await p.tap("#okna #input"); // dotik odpre Evklidovo tipkovnico
    await p.waitForFunction(() => document.body.classList.contains("tk-open"));
    let s = await stanje();
    assert.deepEqual(s.okna, ["chat:okno", "uci:okno"]);
    assert.ok(s.docked, "pripeto okno odmakne glavni pogled");
    const zgodovina = s.zgodovina;

    // Pokončno: ostane okno v ospredju (klepet) kot spodnji list, brez odmika in ročajev; vnos in fokus ostaneta.
    await p.setViewportSize({ width: 820, height: 1180 });
    await p.waitForFunction(() => document.querySelector("#okna .okno-sheet"));
    s = await stanje();
    assert.deepEqual(s.okna, ["chat:list"]);
    assert.equal(s.docked, false, "pokončno ni odmika pripetega okna");
    assert.equal(s.rocaji, 0);
    assert.equal(s.vnos, "2 + 3", "začet odgovor ostane");
    assert.equal(s.fokus, "input", "polje obdrži fokus");
    // Odprta Evklidova tipkovnica: list s poljem gre nad njo (polje ni pod tipkami).
    const tk = await p.evaluate(() => {
      const t = document.querySelector(".tk");
      if (!document.body.classList.contains("tk-open") || !t || t.hidden) return null;
      return { dno: document.getElementById("input").getBoundingClientRect().bottom, vrh: t.getBoundingClientRect().top };
    });
    assert.ok(tk, "tipkovnica ostane odprta");
    assert.ok(tk.dno <= tk.vrh + 1, `polje nad tipkovnico (${tk.dno} ≤ ${tk.vrh})`);

    // Nazaj ležeče: list postane okno (zaprto okno »Uči se« se ne vrne samo); vnos in fokus ostaneta.
    await p.setViewportSize({ width: 1180, height: 820 });
    await p.waitForFunction(() => document.querySelector("#okna .okno:not(.okno-sheet)"));
    s = await stanje();
    assert.deepEqual(s.okna, ["chat:okno"]);
    assert.equal(s.vnos, "2 + 3");
    assert.equal(s.fokus, "input");
    assert.ok(s.rocaji > 0, "okno ima ročaje za velikost");
    assert.ok(s.zgodovina <= zgodovina + 1, `obrat ne doda zapisov v zgodovino (${zgodovina} → ${s.zgodovina})`);
    // Na dotik so gumba okna in ročaji dovolj veliki za prst, ročaj pa sega v okno le 8 px (robne tipke ostanejo cele).
    const mere = await p.evaluate(() => {
      const o = document.querySelector('#okna .okno[data-view="chat"]'); // v ospredju, pripet desno
      const r = o.getBoundingClientRect();
      const y = r.top + r.height / 2;
      return {
        gumb: o.querySelector(".okno-x").getBoundingClientRect().height,
        rob: o.querySelector(".okno-rs-w").getBoundingClientRect().width,
        znotraj: !!document.elementFromPoint(r.left + 12, y)?.closest(".okno-rs"),
        zunaj: !!document.elementFromPoint(r.left - 6, y)?.closest(".okno-rs-w"),
        vogal: !!document.elementFromPoint(r.left + 10, r.bottom - 10)?.closest(".okno-rs"),
      };
    });
    assert.ok(mere.gumb >= 44, `gumb okna ${mere.gumb} px`);
    assert.ok(mere.rob >= 24, `ročaj za velikost ${mere.rob} px`);
    assert.equal(mere.znotraj, false, "12 px od roba je vsebina okna, ne ročaj");
    assert.equal(mere.zunaj, true, "ročaj sega čez rob okna");
    assert.equal(mere.vogal, false, "10 px od vogala je vsebina okna, ne ročaj");
    assert.deepEqual(errors, []);

    // Računalnik (miška): okno brskalnika, zoženo pod 760 px in nazaj, ne zapira oken (preklop velja samo na dotik).
    const pc = await ctx.browser().newContext({ viewport: { width: 1180, height: 820 }, serviceWorkers: "block" });
    try {
      const q = await pc.newPage();
      await q.goto(base + "/healthz");
      await q.evaluate((id) => (localStorage.setItem("studentId", String(id)), localStorage.setItem("evklid.tour", "1")), id);
      await q.goto(base + "/");
      await q.waitForFunction(() => window.evklid && window.evklid.openWindow, null, { timeout: 60000 });
      await q.waitForSelector("#view-path #xp-card .hero", { timeout: 60000 });
      await q.evaluate(() => (window.evklid.openWindow("uci"), window.evklid.openWindow("chat")));
      await q.setViewportSize({ width: 700, height: 820 });
      await q.waitForTimeout(300);
      await q.setViewportSize({ width: 1180, height: 820 });
      await q.waitForTimeout(300);
      const okna = await q.evaluate(() => [...document.querySelectorAll("#okna .okno")].map((o) => `${o.dataset.view}:${o.classList.contains("okno-sheet") ? "list" : "okno"}`).sort());
      assert.deepEqual(okna, ["chat:okno", "uci:okno"]);
    } finally {
      await pc.close();
    }
  } finally {
    await ctx.close();
    server.close();
  }
});
