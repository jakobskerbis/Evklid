// Predlog 9 (j 27. 11., »Vseh 10«): tabela vrednosti funkcije ima začetek in korak (stolpec x se napolni sam),
// dotik vrstice pokaže točko na grafu. Pravi brskalnik (Chromium in WebKit).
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
const PAGE = `<!doctype html><html lang="sl"><meta charset="utf-8"><meta name="viewport" content="width=device-width"><link rel="stylesheet" href="/vendor/katex/katex.min.css"><link rel="stylesheet" href="/style.css"><link rel="stylesheet" href="/ui.css"><link rel="stylesheet" href="/graph.css"><script src="/vendor/katex/katex.min.js"></script>
<div id="g" style="height:700px"></div>
<script type="module">
window.texts = [];
const orig = CanvasRenderingContext2D.prototype.fillText;
CanvasRenderingContext2D.prototype.fillText = function (txt, ...rest) {
  window.texts.push(String(txt));
  return orig.call(this, txt, ...rest);
};
import { createCalculator } from "/graph/calc.js";
localStorage.clear();
localStorage.setItem("t-graph", JSON.stringify({ v: 1, zapis: 3, vejica: true, items: [{ id: "f", type: "expr", text: "y = x^2", color: 0 }, { id: "t", type: "table", ref: "f", color: 0, cols: [{ name: "x", values: [-2, -1, 0, 1, 2] }, { name: "y", values: [] }] }], view: { xmin: -6, xmax: 6, ymin: -6, ymax: 6 }, settings: {} }));
window.graph = createCalculator(document.getElementById("g"), { t: (k) => k, icon: () => "", locale: () => "sl", toast() {}, storageKey: () => "t-graph", studentId: () => null });
window.ready = true;
</script>`;
const engines = [];
for (const name of ["chromium", "webkit"]) {
  try {
    if (playwright) engines.push([name, await playwright[name].launch()]);
  } catch {}
}
const skip = engines.length ? false : "Playwright ni nameščen";
const shranjeno = (page) => page.evaluate(() => JSON.parse(localStorage.getItem("t-graph")));

test("Grafični: tabela vrednosti z začetkom in korakom, dotik vrstice pokaže točko", { skip }, async (t) => {
  const server = http.createServer((req, res) => {
    const url = decodeURIComponent(req.url.split("?")[0]);
    if (url === "/stran.html") return res.writeHead(200, { "content-type": "text/html; charset=utf-8" }).end(PAGE);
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
    const page = await browser.newPage({ viewport: { width: 1280, height: 800 } });
    const errors = [];
    page.on("pageerror", (e) => errors.push(e.message));
    await page.goto(`http://127.0.0.1:${server.address().port}/stran.html`);
    await page.waitForFunction(() => window.ready && document.querySelector('.gc-row[data-id="t"] [data-act="tstep"]'));
    assert.equal(await page.inputValue('[data-act="tstart"]'), "−2", engine);
    assert.equal(await page.inputValue('[data-act="tstep"]'), "1", engine);
    await page.fill('[data-act="tstep"]', "0,5");
    await page.dispatchEvent('[data-act="tstep"]', "change");
    await page.waitForFunction(() => JSON.parse(localStorage.getItem("t-graph")).items[1].cols[0].values.join() === "-2,-1.5,-1,-0.5,0");
    assert.equal(await page.inputValue('.gc-row[data-id="t"] input[data-col="1"][data-row="1"]'), "2,25", engine);
    // napačen korak se ne upošteva, polje se vrne
    await page.fill('[data-act="tstep"]', "-1");
    await page.dispatchEvent('[data-act="tstep"]', "change");
    await page.waitForFunction(() => document.querySelector('[data-act="tstep"]').value === "0,5");
    assert.equal((await shranjeno(page)).items[1].tstep, 0.5, engine);
    // dotik vrstice (−0,5; 0,25) pokaže točko z oznako na grafu
    await page.evaluate(() => (window.texts = []));
    await page.click('.gc-row[data-id="t"] input[data-col="1"][data-row="3"]');
    await page.waitForFunction(() => window.texts.some((s) => /\(−0,5; 0,25\)/.test(s)));
    // točka zunaj pogleda: pogled se premakne nanjo
    await page.fill('[data-act="tstart"]', "20");
    await page.dispatchEvent('[data-act="tstart"]', "change");
    await page.click('.gc-row[data-id="t"] input[data-col="1"][data-row="0"]');
    await page.waitForFunction(() => {
      const v = JSON.parse(localStorage.getItem("t-graph")).view;
      return v.xmin < 20 && v.xmax > 20 && v.ymin < 400 && v.ymax > 400;
    });
    // zelo velika vrednost (x² pri x = 10⁸): pogled ostane, stran se ne zatakne (pregled #1319)
    await page.waitForTimeout(800); // shranjevanje z zamikom
    const pred = (await shranjeno(page)).view;
    await page.fill('[data-act="tstart"]', "100000000");
    await page.dispatchEvent('[data-act="tstart"]', "change");
    await page.click('.gc-row[data-id="t"] input[data-col="1"][data-row="0"]');
    await page.waitForTimeout(800);
    assert.deepEqual((await shranjeno(page)).view, pred, `${engine}: pogled ostane`);
    // ročno vpisan x: začetek in korak se preberesta iz stolpca
    await page.fill('.gc-row[data-id="t"] input[data-col="0"][data-row="0"]', "10");
    await page.fill('.gc-row[data-id="t"] input[data-col="0"][data-row="1"]', "20");
    await page.waitForFunction(() => document.querySelector('[data-act="tstart"]').value === "10" && document.querySelector('[data-act="tstep"]').value === "10");
    await page.waitForFunction(() => JSON.parse(localStorage.getItem("t-graph")).items[1].tstart === undefined); // shrani se z zamikom
    assert.deepEqual(errors, [], engine);
    await page.close();
  }
});
