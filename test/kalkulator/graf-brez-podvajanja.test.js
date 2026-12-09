// j 3. 12. 2026: »Naj se grafi v kalkulatorju ne podvajajo, naj se izbriše prejšnji, ko zapustiš kalkulator oziroma
// nalogo, na katero se graf nanaša.« (Posnetek: y = x², y = 4, x² < 4 dvakrat.) Vrstice iz »Pokaži na grafu« in iz
// naloge (show) so označene (auto): isti izračun se ne doda znova, ob odhodu (pospravi, ponovno nalaganje) se izbrišejo,
// učenčevi in spremenjeni izrazi ostanejo. Pravi brskalnik (Chromium in WebKit).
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
<div id="g" style="height:700px"></div>
<script type="module">
import { createCalculator } from "/graph/calc.js";
if (!localStorage.getItem("t-pod")) localStorage.setItem("t-pod", JSON.stringify({ v: 1, zapis: 3, vejica: true, items: [{ id: "u1", type: "expr", text: "y = x^3", color: 0 }], view: { xmin: -10, xmax: 10, ymin: -7, ymax: 7 }, settings: {} }));
window.graph = createCalculator(document.getElementById("g"), { t: (k) => k, icon: () => "", locale: () => "sl", toast() {}, storageKey: () => "t-pod", studentId: () => null });
window.ready = true;
</script>`;
const engines = [];
for (const name of ["chromium", "webkit"]) {
  try {
    if (playwright) engines.push([name, await playwright[name].launch()]);
  } catch {}
}
const skip = engines.length ? false : "Playwright ni nameščen";

test("Grafični: »Pokaži na grafu« in graf naloge se ne podvajata, ob odhodu se izbrišeta", { skip }, async (t) => {
  const server = http.createServer((req, res) => {
    const url = decodeURIComponent(req.url.split("?")[0]);
    if (url === "/t.html") return res.writeHead(200, { "content-type": "text/html; charset=utf-8" }).end(PAGE);
    const file = url.startsWith("/vendor/katex/") ? path.join(KX, url.slice(14)) : path.join(PUB, path.normalize(url));
    if (!(file.startsWith(PUB) || file.startsWith(KX)) || !fs.existsSync(file) || fs.statSync(file).isDirectory()) return res.writeHead(404).end();
    res.writeHead(200, { "content-type": TYPES[path.extname(file)] || "application/octet-stream" }).end(fs.readFileSync(file));
  });
  await new Promise((ok) => server.listen(0, "127.0.0.1", ok));
  const url = `http://127.0.0.1:${server.address().port}/t.html`;
  t.after(async () => {
    for (const [, b] of engines) await b.close();
    server.close();
  });
  for (const [engine, browser] of engines) {
    const page = await browser.newPage({ viewport: { width: 1000, height: 760 } });
    const errors = [];
    page.on("pageerror", (e) => errors.push(e.message));
    await page.goto(url);
    await page.waitForFunction(() => window.ready);
    const texts = () => page.evaluate(() => window.graph.state.items.filter((x) => x.type === "expr").map((x) => x.text.replace(/\s+/g, "")));
    const env = { vars: {}, funcs: {}, ans: 0, angle: "rad", comma: true };
    const plan = (text, ans = 0) => page.evaluate((req) => window.graph.showPlan(req), { text, env: { ...env, ans } });
    // isti izračun dvakrat (tudi z drugim Ans): vrstice le enkrat, učenčev izraz ostane
    assert.equal(await plan("x²<4"), true, engine);
    const enkrat = await texts();
    assert.equal(await plan("x²<4", 7), true, engine);
    assert.deepEqual(await texts(), enkrat, `${engine}: isti izračun se ne podvoji`);
    assert.equal(enkrat[0], "y=x^3", engine);
    assert.ok(enkrat.length >= 3, `${engine}: ${enkrat}`);
    // isti zapis z drugim Ans je drug izračun (pregled): nariše se nov graf, ne ostane le star
    await plan("Ans·x=4", 2);
    assert.ok((await texts()).includes("y=2x"), engine);
    await plan("Ans·x=4", 5);
    await plan("Ans·x=4", 5);
    const ans = await texts();
    assert.equal(ans.filter((x) => x === "y=5x").length, 1, `${engine}: Ans 5 ${ans}`);
    assert.equal(ans.filter((x) => x === "y=2x").length, 1, `${engine}: Ans 2 ${ans}`);
    // drug izračun doda svoje vrstice, ne podvoji enakih (y = x² je že na grafu iz x² < 4)
    await plan("x²=4");
    const drugi = await texts();
    assert.equal(drugi.filter((x) => x === "y=x^2").length, 1, `${engine}: y = x² le enkrat ${drugi}`);
    // učenec spremeni eno vrstico izračuna: ta ostane njegova
    await page.evaluate(() => {
      const it = window.graph.state.items.find((x) => x.auto && x.type === "expr" && /x\^2/.test(x.text));
      const inp = document.querySelector(`.gc-row[data-id="${it.id}"] .gc-input`);
      inp.value = "y = x^2 + 1";
      inp.dispatchEvent(new Event("input", { bubbles: true }));
    });
    // odhod iz kalkulatorja: vrstice izračunov se izbrišejo, ostaneta učenčeva in spremenjena; razveljavi jih vrne
    assert.equal(await page.evaluate(() => window.graph.pospravi()), true, engine);
    assert.deepEqual(await texts(), ["y=x^3", "y=x^2+1"], `${engine}: po odhodu`);
    assert.deepEqual(await page.evaluate(() => window.graph.state.view), { xmin: -10, xmax: 10, ymin: -7, ymax: 7 }, `${engine}: brez povečave na izbrisan izračun`);
    assert.equal(await page.evaluate(() => window.graph.pospravi()), false, `${engine}: nič več za pospraviti`);
    // graf naloge (show) in ponovno nalaganje (zaprta aplikacija): vrstice naloge se ne vrnejo
    await page.evaluate(() => window.graph.show(["y = 2x", "y = 4"]));
    assert.deepEqual(await texts(), ["y=2x", "y=4"], engine);
    await page.waitForTimeout(1200); // shranjevanje na napravi
    await page.reload();
    await page.waitForFunction(() => window.ready);
    const po = await texts();
    assert.ok(!po.includes("y=2x") && !po.includes("y=4"), `${engine}: graf naloge se ob odhodu izbriše ${po}`);
    assert.deepEqual(errors, [], engine);
    await page.evaluate(() => localStorage.clear());
    await page.close();
  }
});
