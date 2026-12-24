// Zaprt 3D model ne sme ostati v pomnilniku (24. 12. 2026): poslušalec `fullscreenchange` na dokumentu je držal ves
// pregledovalnik z modelom, zato je telefon ob vsakem odprtem modelu izgubil okoli 1 MB in vsa vozlišča strani.
import { test } from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";

const require = createRequire(import.meta.url);
let playwright = null;
for (const p of ["playwright", process.env.PLAYWRIGHT, "/opt/npm-tools/node_modules/playwright"].filter(Boolean)) {
  try {
    playwright = require(p);
    break;
  } catch {}
}

test("3D svet: zaprti modeli se sprostijo, tudi model z odprtim spustnim seznamom; gumb za cel zaslon še deluje", { skip: playwright ? false : "Playwright ni nameščen", timeout: 180000 }, async (t) => {
  let browser;
  try {
    browser = await playwright.chromium.launch({ args: ["--use-gl=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist"] });
  } catch {
    return t.skip("Chromium ni nameščen");
  }
  const app = createApp(openDb(":memory:"), { accounts: true, scheduler: false, log: { error() {}, info() {}, warn() {} } });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const ctx = await browser.newContext({ viewport: { width: 640, height: 520 }, reducedMotion: "reduce", locale: "sl-SI", serviceWorkers: "block" });
  try {
    const p = await ctx.newPage(), napake = [];
    p.on("pageerror", (e) => napake.push(String(e)));
    const cdp = await ctx.newCDPSession(p);
    await p.goto(`${base}/3d?kakovost=nizka`, { waitUntil: "load" });
    await p.waitForSelector(".k3-veja, .k3-kartica");
    await p.evaluate(() => { window.__zaprti = []; });
    let seznamov = 0;
    for (const id of ["telesa", "celica-eritrocit", "telesa"]) {
      await p.evaluate((h) => { location.hash = h; }, id);
      // brez waitForSelector: vrnjena referenca na element bi platno sama držala v pomnilniku
      await p.waitForFunction(() => document.querySelector(".k3-model canvas.k3-platno") && !document.querySelector(".k3-nalaganje"), null, { timeout: 60000 });
      const cel = p.locator(".k3-cel-zaslon");
      if (await cel.count()) {
        // poslušalec mora ob menjavi celega zaslona osvežiti oznako odprtega modela
        await cel.evaluate((b) => { b.title = "zastarelo"; document.dispatchEvent(new Event("fullscreenchange")); });
        assert.notEqual(await cel.getAttribute("title"), "zastarelo", "gumb za cel zaslon se ne osveži");
      }
      seznamov += await p.evaluate(() => {
        document.querySelector(".k3-izbor")?.click();
        const el = [...document.querySelectorAll(".k3-model *")].find((x) => x.k3Pregled);
        window.__zaprti.push(new WeakRef(el.k3Pregled), new WeakRef(document.querySelector(".k3-model")), new WeakRef(document.querySelector("canvas.k3-platno")));
        return document.querySelectorAll(".k3-odprt").length;
      });
      await p.evaluate(() => { location.hash = ""; });
      await p.waitForFunction(() => !document.querySelector(".k3-model"), null, { timeout: 30000 });
    }
    assert.ok(seznamov > 0, "noben model ni imel odprtega spustnega seznama: preizkus ne preveri te poti");
    let zivi = -1;
    for (let i = 0; i < 20 && zivi !== 0; i++) {
      await p.waitForTimeout(200);
      await cdp.send("HeapProfiler.collectGarbage");
      zivi = await p.evaluate(() => window.__zaprti.filter((r) => r.deref()).length);
    }
    assert.equal(zivi, 0, `v pomnilniku je ostalo ${zivi} od 9 zaprtih pregledovalnikov, strani in platen`);
    assert.deepEqual(napake, []);
  } finally {
    await browser.close();
    server.close();
  }
});
