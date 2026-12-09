// »Nova raven!« (public/napredek/xp-fx.js levelUp) je okno brez polja: ne sme biti pod Evklidovo tipkovnico. Tipkovnica je nad
// okni (--z-tipkovnica 500 > --z-modal 100), da se da tipkati v oknih; okno ravni pa je bilo na 80, zato je bil gumb
// »Nadaljuj« med vajo z odprto tipkovnico pod tipkami (posnetki naprav ipad-1024 ležeče, 7. 12. 2026: »pc-nova-raven«
// 12× zapored, nadaljnji koraki niso mogli klikniti). Telefon in iPad na dotik ležeče.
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
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 120000 };

for (const [ime, viewport] of [
  ["telefon 390 × 844", { width: 390, height: 844 }],
  ["iPad ležeče 1366 × 1024", { width: 1366, height: 1024 }],
]) {
  test(`${ime}: okno »Nova raven!« je nad odprto Evklidovo tipkovnico, »Nadaljuj« se da pritisniti`, opts, async () => {
    const store = openDb(":memory:");
    const server = createApp(store, { scheduler: false, log: { error() {}, warn() {}, info() {} } }).listen(0);
    const base = `http://127.0.0.1:${server.address().port}`;
    const ctx = await chromium.newContext({ viewport, hasTouch: true, isMobile: true, locale: "sl-SI", serviceWorkers: "block" });
    try {
      const p = await ctx.newPage();
      const napake = [];
      p.on("pageerror", (e) => napake.push(e.message));
      await p.goto(base + "/healthz");
      const id = Number(store.db.prepare("INSERT INTO students (name, settings) VALUES (?, ?)").run("Raven", JSON.stringify({ educational_track: "SREDNJA_SOLA", curriculum_level: "4. letnik", subject: "MAT", interests: [], tour_version: 99, first_task: 1 })).lastInsertRowid);
      await p.evaluate((id) => (localStorage.setItem("studentId", String(id)), localStorage.setItem("evklid.tour", "done")), id);
      await p.goto(base + "/");
      await p.waitForSelector("#view-path #xp-card .hero", { timeout: 30000 });
      // Polje z Evklidovo tipkovnico (kot odgovor v Vadnici), nato nova raven.
      await p.evaluate(async () => {
        const f = document.createElement("input");
        f.id = "test-polje";
        f.style.cssText = "position:fixed;top:120px;left:20px;width:200px";
        document.body.append(f);
        const tk = await import("/tipkovnica.js");
        tk.openKeyboard(f);
      });
      await p.waitForFunction(() => document.body.classList.contains("tk-open") && document.querySelector(".tk:not([hidden])")?.getBoundingClientRect().height > 100);
      await p.evaluate(async () => {
        const xp = await import("/napredek/xp-fx.js");
        xp.celebrateXp({ total: 40, today: 40, goal: 500, level: 1 }, { total: 60, today: 60, goal: 500, level: 2 });
      });
      await p.waitForSelector(".xp-cele-card button", { timeout: 10000 });
      await p.waitForTimeout(500); // animaciji okna (pop 0,4 s)
      const r = await p.evaluate(() => {
        const b = document.querySelector(".xp-cele-card button");
        const k = b.getBoundingClientRect();
        const t = document.querySelector(".tk:not([hidden])").getBoundingClientRect();
        const zgoraj = document.elementFromPoint(k.left + k.width / 2, k.top + k.height / 2);
        return { gumbNaVrhu: b === zgoraj || b.contains(zgoraj), pod: k.bottom > t.top, zgoraj: zgoraj?.className || zgoraj?.tagName };
      });
      assert.ok(r.gumbNaVrhu, `»Nadaljuj« je prekrit (${JSON.stringify(r)})`);
      await p.locator(".xp-cele-card button").tap();
      await p.waitForFunction(() => !document.querySelector(".xp-cele"));
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
      server.close();
    }
  });
}
