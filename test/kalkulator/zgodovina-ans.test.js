// Predlog 6 (j 27. 11., »Vseh 10«): znanstveni kalkulator ima čip Ans z vrednostjo (dotik vstavi Ans), vrstico
// zgodovine izbrišeš s potegom v levo ali s tipko Delete; Ans ostane, kot je. Pravi brskalnik (Chromium in WebKit).
import test from "node:test";
import assert from "node:assert/strict";
import http from "node:http";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";

const require = createRequire(import.meta.url);
let playwright = null;
try {
  playwright = require("playwright");
} catch {}
const PUB = path.resolve("public");
const KX = path.resolve("node_modules/katex/dist");
const TYPES = { ".js": "text/javascript", ".css": "text/css", ".json": "application/json", ".woff2": "font/woff2", ".svg": "image/svg+xml" };
const PAGE = `<!doctype html><meta charset="utf-8"><meta name="viewport" content="width=device-width"><link rel="stylesheet" href="/vendor/katex/katex.min.css"><link rel="stylesheet" href="/style.css"><link rel="stylesheet" href="/ui.css"><link rel="stylesheet" href="/graph.css"><script src="/vendor/katex/katex.min.js"></script>
<div id="s" style="height:100vh"></div>
<script type="module">
import { createScientific } from "/graph/sci.js";
localStorage.clear();
window.toasts = [];
window.sci = createScientific(document.getElementById("s"), { t: (k) => k, icon: () => "", locale: () => "sl", toast: (m) => window.toasts.push(m), storageKey: () => "t-sci", canSteps: () => false, stage: () => null });
window.ready = true;
</script>`;
const engines = [];
for (const name of ["chromium", "webkit"]) {
  try {
    if (playwright) engines.push([name, await playwright[name].launch()]);
  } catch {}
}
const skip = engines.length ? false : "Playwright ni nameščen";

test("Znanstveni: čip Ans, izbris vrstice s potegom in s tipko Delete", { skip }, async (t) => {
  const server = http.createServer((req, res) => {
    const url = decodeURIComponent(req.url.split("?")[0]);
    if (url === "/t.html") return res.writeHead(200, { "content-type": "text/html; charset=utf-8" }).end(PAGE);
    const file = url.startsWith("/vendor/katex/") ? path.join(KX, url.slice(14)) : path.join(PUB, path.normalize(url));
    if (!(file.startsWith(PUB) || file.startsWith(KX)) || !fs.existsSync(file) || fs.statSync(file).isDirectory()) return res.writeHead(404).end();
    res.writeHead(200, { "content-type": TYPES[path.extname(file)] || "application/octet-stream" }).end(fs.readFileSync(file));
  });
  await new Promise((ok) => server.listen(0, "127.0.0.1", ok));
  t.after(async () => {
    for (const [, b] of engines) await b.close();
    server.close();
  });
  for (const [engine, browser] of engines) {
    const ctx = await browser.newContext({ viewport: { width: 1280, height: 800 }, hasTouch: true });
    const page = await ctx.newPage();
    const errors = [];
    page.on("pageerror", (e) => errors.push(e.message));
    await page.goto(`http://127.0.0.1:${server.address().port}/t.html`);
    await page.waitForFunction(() => window.ready);
    assert.equal(await page.locator(".sc-ans").count(), 0, `${engine}: brez zgodovine ni Ans`);
    for (const text of ["2+3", "4*5", "7-1"]) {
      await page.fill(".sc-input", text);
      await page.press(".sc-input", "Enter");
    }
    await page.waitForFunction(() => document.querySelectorAll(".sc-h-row[data-row]").length === 3);
    assert.match(await page.textContent(".sc-ans"), /Ans\s*=\s*6/, engine);
    // dotik čipa vstavi Ans v vrstico
    await page.click(".sc-ans");
    assert.equal(await page.inputValue(".sc-input"), "Ans", engine);
    await page.fill(".sc-input", "");
    // poteg v levo po drugi vrstici (4·5) jo izbriše
    await page.evaluate(() => {
      const row = document.querySelector('.sc-h-row[data-row="1"]');
      const r = row.getBoundingClientRect();
      const at = (x) => [{ identifier: 1, target: row, clientX: x, clientY: r.top + r.height / 2 }];
      // WebKit na Linuxu nima konstruktorja Touch: dogodek z enakimi polji, kot jih bere kalkulator
      const fire = (type, x) => {
        const ev = new Event(type, { bubbles: true, cancelable: true });
        Object.defineProperties(ev, { touches: { value: type === "touchend" ? [] : at(x) }, changedTouches: { value: at(x) } });
        row.dispatchEvent(ev);
      };
      fire("touchstart", r.right - 20);
      for (let x = r.right - 40; x > r.right - 220; x -= 20) fire("touchmove", x);
      fire("touchend", r.right - 220);
    });
    await page.waitForFunction(() => document.querySelectorAll(".sc-h-row[data-row]").length === 2);
    const left = await page.evaluate(() => JSON.parse(localStorage.getItem("t-sci")).history.map((e) => e.text));
    assert.deepEqual(left, ["2+3", "7-1"], engine);
    assert.ok((await page.evaluate(() => window.toasts)).includes("sc.rowDeleted"), engine);
    // kratek poteg vrstice ne izbriše
    await page.evaluate(() => {
      const row = document.querySelector('.sc-h-row[data-row="0"]');
      const r = row.getBoundingClientRect();
      const at = (x) => [{ identifier: 2, target: row, clientX: x, clientY: r.top + r.height / 2 }];
      // WebKit na Linuxu nima konstruktorja Touch: dogodek z enakimi polji, kot jih bere kalkulator
      const fire = (type, x) => {
        const ev = new Event(type, { bubbles: true, cancelable: true });
        Object.defineProperties(ev, { touches: { value: type === "touchend" ? [] : at(x) }, changedTouches: { value: at(x) } });
        row.dispatchEvent(ev);
      };
      fire("touchstart", r.right - 20);
      fire("touchmove", r.right - 50);
      fire("touchend", r.right - 50);
    });
    assert.equal(await page.locator(".sc-h-row[data-row]").count(), 2, engine);
    // tipka Delete na vrstici (tipkovnica) jo izbriše, Ans ostane 6
    await page.focus('.sc-h-row[data-row="0"] .sc-h-expr');
    await page.keyboard.press("Delete");
    await page.waitForFunction(() => document.querySelectorAll(".sc-h-row[data-row]").length === 1);
    assert.match(await page.textContent(".sc-ans"), /Ans\s*=\s*6/, engine);
    // Backspace (Mac, iPad) izbriše zadnjo vrstico, fokus gre v vnosno vrstico
    await page.focus('.sc-h-row[data-row="0"] .sc-h-expr');
    await page.keyboard.press("Backspace");
    await page.waitForFunction(() => !document.querySelector(".sc-h-row[data-row]"));
    assert.ok(await page.evaluate(() => document.activeElement?.classList.contains("sc-input")), `${engine}: fokus`);
    // telefon: sam čip Ans ne doda vrstice nad zgodovino
    await page.setViewportSize({ width: 390, height: 844 });
    assert.equal(await page.locator(".sc-vars").isVisible(), false, `${engine}: telefon`);
    assert.deepEqual(errors, [], engine);
    await ctx.close();
  }
});
