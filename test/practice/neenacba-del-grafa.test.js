// j 3. 12. 2026: »Ko bo v kalkulatorju rešitev neenačbe interval, naj se obarva samo del funkcije na tem intervalu,
// ne celoten pas.« Neenačba samo z x (x² − 4 < 0) v grafičnem kalkulatorju: odebeljen del grafa na intervalih rešitve
// s polnimi (≤, ≥) ali praznimi (<, >) krožci na koncih, brez navpičnega pasu. Model (Node) in risanje (pravi brskalnik).
import test from "node:test";
import assert from "node:assert/strict";
import http from "node:http";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";
import { buildModel, emptyState } from "../../public/graph/model.js";

const vrstica = (text) => {
  const s = emptyState();
  s.items = [{ id: "a", type: "expr", text, color: 0 }];
  return buildModel(s).items.find((o) => o.id === "a");
};

test("Neenačba samo z x: model pozna strani, ki so funkcije x", () => {
  const o = vrstica("x^2 - 4 < 0");
  assert.equal(o.kind, "region");
  assert.ok(o.xOnly);
  assert.equal(o.sides.length, 1);
  assert.equal(o.sides[0](3), 5);
  const dve = vrstica("x^2 < x + 2");
  assert.equal(dve.sides.length, 2);
  assert.equal(dve.sides[1](1), 3);
  // veriga: konstanti nista funkciji, x² je
  assert.equal(vrstica("1 < x^2 <= 4").sides.length, 1);
  assert.deepEqual(vrstica("1 < x^2 <= 4").pairs.map((p) => p.op), ["<", "<="]);
  // brez funkcije (1 < x < 4): ostane pas
  assert.ok(!vrstica("1 < x < 4").xOnly);
  // z y ali polarno: območje v ravnini kot prej
  assert.ok(!vrstica("x^2 + y^2 < 9").xOnly);
  assert.equal(vrstica("y > x^2").kind, "ineq-y");
  assert.equal(vrstica("x < 3").kind, "ineq-x");
});

const require = createRequire(import.meta.url);
let playwright = null;
try {
  playwright = require("playwright");
} catch {}
const PUB = path.resolve("public");
const KX = path.resolve("node_modules/katex/dist");
const TYPES = { ".js": "text/javascript", ".css": "text/css", ".json": "application/json", ".woff2": "font/woff2", ".svg": "image/svg+xml" };
const PAGE = `<!doctype html><meta charset="utf-8"><meta name="viewport" content="width=device-width"><link rel="stylesheet" href="/vendor/katex/katex.min.css"><link rel="stylesheet" href="/style.css"><link rel="stylesheet" href="/ui.css"><link rel="stylesheet" href="/graph.css"><script src="/vendor/katex/katex.min.js"></script>
<style>body { margin: 0; }</style><div id="g" style="height:100vh"></div>
<script type="module">
import { createCalculator } from "/graph/calc.js";
window.graph = createCalculator(document.getElementById("g"), { t: (k) => k, icon: () => "", locale: () => "sl", toast() {}, storageKey: () => "t-neen", studentId: () => null });
window.ready = true;
</script>`;
const engines = [];
for (const name of ["chromium", "webkit"]) {
  try {
    if (playwright) engines.push([name, await playwright[name].launch()]);
  } catch {}
}
const skip = engines.length ? false : "Playwright ni nameščen";

// stanje grafa brez mreže in osi: vse, kar ni krivulja ali krožec, je ozadje
const stanje = (texts) =>
  JSON.stringify({
    v: 1,
    items: texts.map((text, i) => ({ id: `r${i}`, type: "expr", text, color: i })),
    view: { xmin: -10, xmax: 10, ymin: -7, ymax: 7 },
    settings: { grid: false, minor: false, axes: false, numbers: false, arrows: false, deg: false, piX: false, xLabel: "x", yLabel: "y", square: false },
  });

test("Neenačba samo z x: obarvan del grafa na intervalu, brez navpičnega pasu", { skip }, async (t) => {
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
    const page = await browser.newPage({ viewport: { width: 600, height: 900 } });
    const errors = [];
    page.on("pageerror", (e) => errors.push(e.message));
    // barva točke (x, y) grafa in barva ozadja (kot v levem zgornjem kotu, kjer ni ničesar)
    const pike = (pts) =>
      page.evaluate((pts) => {
        const c = document.querySelector(".gc-canvas");
        const r = c.getBoundingClientRect();
        const k = c.width / r.width;
        const g = c.getContext("2d");
        const px = (x, y) => [...g.getImageData(Math.round((((x + 10) / 20) * r.width) * k), Math.round((((7 - y) / 14) * r.height) * k), 1, 1).data].join();
        return { bg: [...g.getImageData(2, 2, 1, 1).data].join(), pts: pts.map(([x, y]) => px(x, y)) };
      }, pts);
    const odpri = async (texts) => {
      await page.goto(`http://127.0.0.1:${server.address().port}/t.html`);
      await page.evaluate((s) => localStorage.setItem("t-neen", s), stanje(texts));
      await page.goto(`http://127.0.0.1:${server.address().port}/t.html`);
      await page.waitForFunction(() => window.ready && document.querySelector(".gc-canvas")?.width > 0);
      await page.waitForTimeout(150);
    };
    const where = engine;
    // x² − 4 < 0: rešitev (−2, 2); nad parabolo pri x = 0 ni pasu, parabola je obarvana le na (−2, 2)
    await odpri(["x^2 - 4 < 0"]);
    let m = await pike([
      [0, 3], // nad parabolo, na intervalu: prej pas
      [0, -4], // parabola na intervalu
      [1, -3],
      [3, 5], // parabola zunaj intervala: ni narisana
      [2, 0], // konec intervala: prazen krožec (sredina je ozadje)
    ]);
    assert.equal(m.pts[0], m.bg, `${where}: ni navpičnega pasu`);
    assert.notEqual(m.pts[1], m.bg, `${where}: del grafa na intervalu je obarvan`);
    assert.notEqual(m.pts[2], m.bg, `${where}: del grafa na intervalu je obarvan (x = 1)`);
    assert.equal(m.pts[3], m.bg, `${where}: zunaj intervala ni obarvano`);
    assert.equal(m.pts[4], m.bg, `${where}: < ima prazen krožec`);
    // ≤: poln krožec na koncu
    await odpri(["x^2 - 4 <= 0"]);
    m = await pike([[2, 0]]);
    assert.notEqual(m.pts[0], m.bg, `${where}: ≤ ima poln krožec`);
    // veriga z iracionalnim koncem (revizija): 1 < x² < 2 ima pri √2 prazen krožec, 1 ≤ x² ≤ 2 poln
    await odpri(["1 < x^2 < 2"]);
    m = await pike([[Math.SQRT2, 2], [-Math.SQRT2, 2]]);
    assert.deepEqual(m.pts, [m.bg, m.bg], `${where}: < pri √2 prazen krožec`);
    await odpri(["1 <= x^2 <= 2"]);
    m = await pike([[Math.SQRT2, 2], [-1, 1]]);
    assert.ok(m.pts.every((p) => p !== m.bg), `${where}: ≤ pri √2 in 1 poln krožec`);
    // ob grafu funkcije (»Pokaži na grafu« iz znanstvenega): pas tudi zdaj ni narisan
    await odpri(["y = x^2 - 4", "x^2 - 4 < 0"]);
    m = await pike([[0, 3], [-1.5, 5]]);
    assert.equal(m.pts[0], m.bg, `${where}: z grafom funkcije ni pasu`);
    assert.equal(m.pts[1], m.bg, `${where}: z grafom funkcije ni pasu (x = −1,5)`);
    // brez funkcije (1 < x < 4) ostane pas
    await odpri(["1 < x < 4"]);
    m = await pike([[2, 3]]);
    assert.notEqual(m.pts[0], m.bg, `${where}: 1 < x < 4 ostane pas`);
    assert.deepEqual(errors, [], where);
    await page.close();
  }
});
