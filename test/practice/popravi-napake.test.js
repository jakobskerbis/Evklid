// Predlog 5 (j 27. 11., »Vseh 10«): prijaznejše napake v Grafičnem z gumbom »Popravi« za pogoste zatipke.
import test from "node:test";
import assert from "node:assert/strict";
import http from "node:http";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";
import { fixFor, nearName, trailingOp } from "../../public/graph/popravi.js";
import { buildModel, emptyState } from "../../public/graph/model.js";

const vrstica = (text) => {
  const s = emptyState();
  s.items = [{ id: "a", type: "expr", text }];
  return buildModel(s).items[0];
};

test("popravek: zaklepaji, ** in ==, zatipkano ime funkcije; popravljena vrstica se prebere", () => {
  const cases = [
    ["y = sin(x", "y = sin(x)", "gc.fixClose"],
    ["y = ((x+1)*(x-2)", "y = ((x+1)*(x-2))", "gc.fixClose"],
    ["y = (x+1))", "y = (x+1)", "gc.fixExtra"],
    ["y = x**2", "y = x^2", "gc.fixPow"],
    ["y == 2x", "y = 2x", "gc.fixEq"],
    ["y = sni(x)", "y = sin(x)", "gc.fixName"],
    ["y = cso(2x)", "y = cos(2x)", "gc.fixName"],
    ["y = sqtr(x)", "y = sqrt(x)", "gc.fixName"],
  ];
  for (const [text, want, key] of cases) {
    const o = vrstica(text);
    assert.equal(o.kind, "error", text);
    const f = fixFor(text, o.error);
    assert.equal(f?.text, want, text);
    assert.equal(f.key, key, text);
    assert.notEqual(vrstica(f.text).kind, "error", want);
  }
  // brez popravka: nedokončan izraz (učenec še tipka), dvoumno ime, lastna funkcija, pravilna vrstica
  assert.equal(fixFor("y = x^2 +", vrstica("y = x^2 +").error), null);
  assert.equal(fixFor("y = sin(x+", vrstica("y = sin(x+").error), null);
  assert.equal(nearName("sni", new Set(["sni"])), null);
  assert.equal(nearName("sin"), null);
  assert.equal(nearName("xy"), null);
  assert.equal(fixFor("y = x", null), null);
  assert.equal(trailingOp("y = x^2 + "), "+");
  assert.equal(trailingOp("y = x^2"), null);
});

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
import { createCalculator } from "/graph/calc.js";
localStorage.clear();
const druga = new URLSearchParams(location.search).has("druga");
// druga stran: drsniki a, b, c (abc(x je le brez zaklepaja, ne »abs«) in lastna funkcija sni, ki jo nato izbrišemo
const items = druga
  ? ["a = 1", "b = 1", "c = 1", "y = abc(x", "sni(x) = x^2", "y = sni(x"].map((text, i) => ({ id: "r" + i, type: "expr", text, color: i % 6 }))
  : [{ id: "a", type: "expr", text: "y = sni(x", color: 0 }, { id: "b", type: "expr", text: "y = x^2 +", color: 1 }];
localStorage.setItem("t-graph", JSON.stringify({ v: 1, zapis: 3, vejica: true, items, view: { xmin: -6, xmax: 6, ymin: -6, ymax: 6 }, settings: {} }));
window.graph = createCalculator(document.getElementById("g"), { t: (k, p = {}) => k + JSON.stringify(p), icon: () => "", locale: () => "sl", toast() {}, storageKey: () => "t-graph", studentId: () => null });
window.ready = true;
</script>`;
const engines = [];
for (const name of ["chromium", "webkit"]) {
  try {
    if (playwright) engines.push([name, await playwright[name].launch()]);
  } catch {}
}
const skip = engines.length ? false : "Playwright ni nameščen";

test("Grafični: gumb »Popravi« popravi vrstico, nedokončan izraz pove, kaj manjka", { skip }, async (t) => {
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
    await page.waitForFunction(() => window.ready && document.querySelector('.gc-row[data-id="a"] [data-act="fix"]'));
    // dva zatipka hkrati (sni in manjkajoč zaklepaj): opis prvega, popravek obeh
    assert.match(await page.textContent('.gc-row[data-id="a"] .gc-err'), /gc\.fixName\{"bad":"sni","good":"sin"\}/, engine);
    assert.match(await page.textContent('.gc-row[data-id="a"] [data-act="fix"]'), /y = sin\(x\)/, engine);
    // »y = x^2 +«: brez popravka, napaka pove, da za + nekaj manjka
    assert.equal(await page.locator('.gc-row[data-id="b"] [data-act="fix"]').count(), 0, engine);
    assert.match(await page.textContent('.gc-row[data-id="b"] .gc-err'), /gc\.errTrail\{"op":"\+"\}/, engine);
    await page.click('.gc-row[data-id="a"] [data-act="fix"]');
    await page.waitForFunction(() => !document.querySelector('.gc-row[data-id="a"]').classList.contains("error"));
    assert.equal(await page.inputValue('.gc-row[data-id="a"] .gc-input'), "y = sin(x)", engine);
    // shrani se z zamikom
    await page.waitForFunction(() => JSON.parse(localStorage.getItem("t-graph")).items[0].text === "y = sin(x)");
    await page.goto(`http://127.0.0.1:${server.address().port}/stran.html?druga`);
    await page.waitForFunction(() => window.ready && document.querySelector('.gc-row[data-id="r5"] [data-act="fix"]'));
    assert.match(await page.textContent('.gc-row[data-id="r3"] [data-act="fix"]'), /y = abc\(x\)/, `${engine}: abc z drsniki`);
    assert.match(await page.textContent('.gc-row[data-id="r5"] [data-act="fix"]'), /y = sni\(x\)/, `${engine}: lastna funkcija sni`);
    // definicijo izbrišemo: predlog ni več star, zdaj je »sin«
    await page.evaluate(() => document.querySelector('.gc-row[data-id="r4"] [data-act="del"]').click());
    await page.waitForFunction(() => !document.querySelector('.gc-row[data-id="r4"]'));
    await page.waitForFunction(() => /y = sin\(x\)/.test(document.querySelector('.gc-row[data-id="r5"] [data-act="fix"]')?.textContent || ""));
    assert.deepEqual(errors, [], engine);
    await page.close();
  }
});
