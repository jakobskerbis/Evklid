// Predlog 4 (j 27. 11., »Vseh 10«): ob vsaki krivulji je njeno ime v barvi vrstice (f pri f(x) = …, sicer y z
// zaporedno številko vrstice), nastavitev »Imena krivulj« ga izklopi. Pravi brskalnik (Chromium in WebKit).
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
<div id="g" style="height:600px"></div>
<script type="module">
// zapišemo smer vsakega besedila na platnu
window.texts = [];
const orig = CanvasRenderingContext2D.prototype.fillText;
CanvasRenderingContext2D.prototype.fillText = function (txt, ...rest) {
  window.texts.push([String(txt), this.fillStyle]);
  return orig.call(this, txt, ...rest);
};
import { createCalculator } from "/graph/calc.js";
localStorage.clear();
const off = new URLSearchParams(location.search).has("brez");
localStorage.setItem("t-graph", JSON.stringify({ v: 1, zapis: 3, vejica: true, items: [{ id: "f", type: "expr", text: "f_1(x) = x^2 - 3", color: 0 }, { id: "a", type: "expr", text: "y = 2x + 1", color: 1 }, { id: "b", type: "expr", text: "y = x/2 + 1", color: 2 }, { id: "p", type: "expr", text: "(2; 1)", color: 3 }], view: { xmin: -6, xmax: 6, ymin: -6, ymax: 6 }, settings: off ? { curveLabels: false } : {} }));
if (new URLSearchParams(location.search).has("gola")) {
  // graf brez kalkulatorja (odgovor inštruktorja, skener): vrstice niso oštevilčene, zato imen ni (pregled #1315)
  const [{ GraphView }, { buildModel, emptyState }] = await Promise.all([import("/graph/plot.js"), import("/graph/model.js")]);
  const state = emptyState();
  state.items = ["a = 2", "a*x^2", "y = x + 1"].map((text, i) => ({ id: "g" + i, type: "expr", text, color: i }));
  const model = buildModel(state);
  new GraphView(document.getElementById("g"), { getState: () => state, getModel: () => model, label: (k) => k, asimptote: true, fmt: (v) => String(v) }).draw();
} else {
  window.graph = createCalculator(document.getElementById("g"), { t: (k) => k, icon: () => "", locale: () => "sl", toast() {}, storageKey: () => "t-graph", studentId: () => null });
}
window.ready = true;
</script>`;
const engines = [];
for (const name of ["chromium", "webkit"]) {
  try {
    if (playwright) engines.push([name, await playwright[name].launch()]);
  } catch {}
}
const skip = engines.length ? false : "Playwright ni nameščen";

test("Grafični: krivulje imajo ime v barvi vrstice (f, y₂, y₃), nastavitev ga izklopi", { skip }, async (t) => {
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
    for (const [w, h] of [[1280, 800], [390, 844]]) {
      const where = `${engine} ${w}`;
      const page = await browser.newPage({ viewport: { width: w, height: h } });
      const errors = [];
      page.on("pageerror", (e) => errors.push(e.message));
      await page.goto(`http://127.0.0.1:${server.address().port}/stran.html`);
      await page.waitForFunction(() => window.ready && window.texts.length > 5);
      await page.waitForTimeout(150);
      const imena = await page.evaluate(() => [...new Set(window.texts.map(([s]) => s).filter((s) => ["f", "f_1", "f₁", "y₁", "y₂", "y₃", "y₄"].includes(s)))].sort());
      assert.deepEqual(imena, ["f₁", "y₂", "y₃"], where);
      // barva imena je barva krivulje: različne krivulje, različne barve
      const barve = await page.evaluate(() => new Set(window.texts.filter(([s]) => ["f₁", "y₂", "y₃"].includes(s)).map(([, c]) => c)).size);
      assert.equal(barve, 3, where);
      await page.goto(`http://127.0.0.1:${server.address().port}/stran.html?brez`);
      await page.waitForFunction(() => window.ready && window.texts.length > 5);
      await page.waitForTimeout(150);
      assert.equal(await page.evaluate(() => window.texts.filter(([s]) => ["f₁", "y₂", "y₃"].includes(s)).length), 0, `${where}: izklopljeno`);
      await page.goto(`http://127.0.0.1:${server.address().port}/stran.html?gola`);
      await page.waitForFunction(() => window.ready && window.texts.length > 5);
      await page.waitForTimeout(150);
      assert.equal(await page.evaluate(() => window.texts.filter(([s]) => /^y[₀-₉]+$/.test(s)).length), 0, `${where}: graf brez kalkulatorja`);
      assert.deepEqual(errors, [], where);
      await page.close();
    }
  }
});
