// »Uči se« v brskalniku (j, 1. 12. 2026): dokler sta Laboratorij in 3D svet zamrznjena, se gumb »Uči se« vedno odpre na
// Učbeniku, ne na zadnjem zavihku (public/uci-se.js UCI_ODPRI_UCBENIK). Telefon (390×844) in računalnik (1440):
// Uči se → Laboratorij → drug pogled → Uči se je Učbenik; Laboratorij ostane dosegljiv z zavihkom; po osvežitvi enako.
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
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 180000 };
test.after(() => chromium?.close());

for (const [ime, viewport] of [
  ["telefon 390×844", { width: 390, height: 844 }],
  ["računalnik 1440", { width: 1440, height: 900 }],
])
  test(`Uči se se odpre na Učbeniku, ne na zadnjem zavihku (${ime})`, opts, async () => {
    const store = openDb(":memory:");
    const server = createApp(store, { scheduler: false, log: { error() {}, warn() {}, info() {} } }).listen(0);
    const base = `http://127.0.0.1:${server.address().port}`;
    const ctx = await chromium.newContext({ viewport, locale: "sl-SI", serviceWorkers: "block" });
    try {
      await ctx.addInitScript(() => localStorage.setItem("evklid.tour", "1"));
      const p = await ctx.newPage();
      const napake = [];
      p.on("pageerror", (e) => napake.push(e.message));
      await p.goto(base + "/healthz");
      const id = await p.evaluate(() =>
        fetch("/api/students", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify({ name: "Uči", settings: { school: "SREDNJA_SOLA", grade: "4. letnik" } }) })
          .then((r) => r.json())
          .then((s) => s.id),
      );
      await p.evaluate((id) => localStorage.setItem("studentId", String(id)), id);
      const odpri = async () => {
        await p.goto(base + "/");
        await p.waitForSelector("#view-path #xp-card .hero", { timeout: 60000 });
      };
      // Vidni gumb (telefon: spodnja vrstica, računalnik: zgornja), pravi klik.
      const tab = (v) => p.locator(`.tab[data-view="${v}"]:visible`).first().click();
      const zavihek = () =>
        p.evaluate(() => ({
          izbran: document.querySelector('[data-uci-tab][aria-selected="true"]')?.dataset.uciTab,
          vidni: ["textbook", "lab", "3d"].filter((v) => !document.getElementById(`view-${v}`).hidden),
          pogled: !document.getElementById("view-uci").hidden,
        }));
      const naUcbeniku = { izbran: "textbook", vidni: ["textbook"], pogled: true };

      await odpri();
      await tab("uci");
      assert.deepEqual(await zavihek(), naUcbeniku);
      await p.locator('[data-uci-tab="lab"]').click();
      await p.waitForSelector("#view-lab:not([hidden])");
      assert.deepEqual(await zavihek(), { izbran: "lab", vidni: ["lab"], pogled: true });
      // Odhod v drug pogled in vrnitev z gumbom »Uči se«: Učbenik.
      await tab("me"); // Jaz (klepet na telefonu skrije spodnjo vrstico)
      await tab("uci");
      assert.deepEqual(await zavihek(), naUcbeniku, "po vrnitvi se Uči se odpre na Učbeniku");
      // Laboratorij in 3D svet ostaneta dosegljiva z zavihkom.
      await p.locator('[data-uci-tab="3d"]').click();
      await p.waitForSelector("#view-3d:not([hidden])");
      await tab("path");
      await tab("uci");
      assert.deepEqual(await zavihek(), naUcbeniku, "tudi po 3D svetu");
      // Osvežena stran z zadnjim zavihkom Laboratorij na napravi: Učbenik.
      await p.locator('[data-uci-tab="lab"]').click();
      await p.waitForSelector("#view-lab:not([hidden])");
      await tab("path");
      assert.equal(await p.evaluate(() => localStorage.getItem("evklid.uciZavihek")), "lab");
      await odpri();
      await tab("uci");
      assert.deepEqual(await zavihek(), naUcbeniku, "po osvežitvi");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
      server.close();
      store.db.close();
    }
  });
