// Folio: prava navigacija in prava tipkovnica na preizkusnem strežniku.
// Brez prijave, klicev inštruktorja ali dostopa do kamere.
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { existsSync } from "node:fs";

const require = createRequire(import.meta.url);
let chromium;
try {
  chromium = require("playwright").chromium;
} catch (e) {
  if (e.code !== "MODULE_NOT_FOUND") throw e;
}

test("Folio – preklop sloga, ozka tipkovnica in samostojni kalkulator", { timeout: 180000 }, async (t) => {
  if (!chromium || !existsSync(chromium.executablePath())) return t.skip("Playwright Chromium ni nameščen");
  const { createApp } = await import("../../server/app.js");
  const { openDb } = await import("../../server/db.js");
  const app = createApp(openDb(":memory:"), { scheduler: false, log: { error() {}, warn() {}, info() {} } });
  const server = app.listen(0);
  t.after(() => server.close());
  const base = `http://127.0.0.1:${server.address().port}`;
  const browser = await chromium.launch();
  t.after(() => browser.close());
  const p = await browser.newPage({ viewport: { width: 360, height: 740 }, locale: "sl-SI", hasTouch: true,
    isMobile: true, serviceWorkers: "block", reducedMotion: "reduce" });
  await p.goto(base + "/healthz");
  await p.evaluate(async () => {
    const s = await fetch("/api/students", { method: "POST", headers: { "content-type": "application/json" },
      body: JSON.stringify({ name: "Folio", settings: { educational_track: "OSNOVNA_SOLA", curriculum_level: "8. razred",
        subject: "MAT", tour_version: 99, interests: [], game_childhood: [] } }) }).then((r) => r.json());
    localStorage.setItem("studentId", String(s.id));
    localStorage.setItem("evklid.tour", "done");
    localStorage.setItem("evklid.lite", "0");
  });
  await p.goto(base + "/");
  await p.waitForFunction(() => window.evklid?.showView && document.documentElement.hasAttribute("data-folio-stamps"));
  const bg = (sel) => p.locator(sel).first().evaluate((el) => getComputedStyle(el).backgroundImage);
  const tab = '#tabbar [data-view="chat"] svg.i';
  assert.match(await bg(tab), /folio\/stamps\.svg/);
  const style = (style, mode) => p.evaluate(([style, mode]) => window.STEMTheme.save({ ...window.STEMTheme.load(), style, mode }), [style, mode]);
  await style("igriv", "light");
  assert.doesNotMatch(await bg(tab), /folio\//);
  await style("cist", "dark");
  await p.evaluate(() => window.evklid.showView("chat"));
  await p.waitForSelector("#input");
  await p.evaluate(async () => {
    const { openKeyboard } = await import("/tipkovnica.js");
    openKeyboard(document.querySelector("#input"), { layer: "abc" });
  });
  const key = p.locator('.tk-rows[data-layer="abc"] .tk-row:first-child .tk-k').first();
  await key.waitFor();
  assert.equal(await key.evaluate((el) => getComputedStyle(el).backgroundColor), "rgb(255, 242, 214)");
  await key.tap();
  assert.ok((await p.inputValue("#input")).length > 0);
  assert.ok(await p.evaluate(() => [...document.querySelectorAll(".tk-row")].every((r) => r.scrollWidth <= r.clientWidth + 1)));
  await p.emulateMedia({ forcedColors: "active" });
  assert.doesNotMatch(await bg(tab), /folio\//);
  await p.emulateMedia({ forcedColors: "none" });
  await p.setViewportSize({ width: 1280, height: 800 });
  await p.goto(base + "/kalkulator?mode=sci");
  const digit = p.locator('.sc-key[data-ins="2"]').first();
  await digit.waitFor();
  assert.ok(await digit.evaluate((el) => getComputedStyle(el).boxShadow.includes("inset")));
  for (const k of ["2", "+", "3", "#eq"]) await p.locator(`.sc-key[data-ins="${k}"]`).first().click();
  await p.waitForSelector(".sc-h-res");
  assert.match(await p.locator(".sc-h-res").first().textContent(), /5/);
  assert.equal(await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth + 1), true);

  // Tudi brez slik mora ostati ikona na gumbu z berljivim besedilom.
  await p.route("**/folio/stamps.svg", (r) => r.abort());
  await p.reload();
  await digit.waitFor();
  assert.doesNotMatch(await bg('[data-calc-mode="sci"] svg.i'), /folio\//);
  assert.equal(await p.locator('[data-calc-mode="sci"]').getAttribute("aria-selected"), "true");
});
