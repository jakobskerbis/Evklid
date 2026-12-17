// AUDIT-190, ponovni pregled ChatGPT na #1489 (13. in 15. 12. 2026): rešitev tik ob polu ali zelo majhna rešitev.
// 1/x = 10¹⁶ je dal »x ≈ 0« (0 ni v domeni), 1/(x² − 4) = 10¹³ »x ≈ ±2« (pola), 1/(x − 1000) = 10³⁰ vrednost
// 999,9999999999999 (na napačni strani pola), 1/(x − 1000) = 10⁶ »x = 1000«. Zdaj točna oblika iz točnega faktorja
// (tocne-resitve.js), vrednost na pravi strani pola, isti zapis v zgodovini (tudi po ponovnem nalaganju) in pri kopiranju.
import { test } from "node:test";
import assert from "node:assert/strict";
import http from "node:http";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";
import { analyze, solutionTex } from "../../public/graph/scisolve.js";
import { texPlain } from "../../public/graph/sci.js";

const PRIMERI = [
  // vnos, funkcija za preizkus vrednosti, pol, točen zapis (vejica), kopirano besedilo
  ["1/x=10^16", (x) => 1 / x, 0, "x = 1\\cdot 10^{-16}", "x = 1· 10^(-16)"],
  ["1/(x^2-4)=10^13", (x) => 1 / (x * x - 4), 2, "x_{1} = -\\sqrt{4 + 1\\cdot 10^{-13}} \\approx -2{,}00000000000002,\\quad x_{2} = \\sqrt{4 + 1\\cdot 10^{-13}} \\approx 2{,}00000000000002", "x1 = -√(4 + 1· 10^(-13)) ≈ -2,00000000000002, x2 = √(4 + 1· 10^(-13)) ≈ 2,00000000000002"],
  ["1/(x-1000)=10^30", (x) => 1 / (x - 1000), 1000, "x = 1000 + 1\\cdot 10^{-30}", "x = 1000 + 1· 10^(-30)"],
  ["1/(x-1000)=10^6", (x) => 1 / (x - 1000), 1000, "x = 1000{,}000001", "x = 1000,000001"],
];

test("AUDIT-190: točna rešitev ob polu, vrednost na pravi strani, zapis brez »≈ pol«", () => {
  for (const [vnos, f, pol, tex, kopija] of PRIMERI) {
    const r = analyze(vnos, { vars: {}, comma: true });
    assert.equal(r.kind, "solve", vnos);
    for (const x of r.roots) {
      assert.ok(Number.isFinite(f(x)) && f(x) > 0, `${vnos}: ${x} (na pravi strani pola, F definirana)`);
      assert.ok(Math.abs(x) > pol, `${vnos}: |${x}| > ${pol}`);
    }
    assert.equal(solutionTex(r, true), tex, vnos);
    assert.equal(texPlain(solutionTex(r, true)), kopija, vnos);
    // decimalna pika
    assert.equal(solutionTex(analyze(vnos, { vars: {}, comma: false }), false), tex.replace(/\{,\}/g, "."), vnos);
    // zgodovina: e.r gre skozi JSON (localStorage) in se izriše znova
    assert.equal(solutionTex(JSON.parse(JSON.stringify(r)), true), tex, `${vnos} (zgodovina)`);
  }
  assert.deepEqual(analyze("1/(x+1000)=-10^30", { vars: {}, comma: true }).roots, [-1000.0000000000001]);
  assert.equal(solutionTex(analyze("1/(x+1000)=-10^30", { vars: {}, comma: true })), "x = -1000 - 1\\cdot 10^{-30}");
  // običajne rešitve ostanejo kot prej
  assert.equal(solutionTex(analyze("3x=2", { vars: {}, comma: true })), "x = \\frac{2}{3} \\approx 0{,}666667");
  assert.equal(solutionTex(analyze("x^2-5x+6=0", { vars: {}, comma: true })), "x_{1} = 2,\\quad x_{2} = 3");
  assert.equal(solutionTex(analyze("1/(x-0,5)=4", { vars: {}, comma: true })), "x = \\frac{3}{4} \\approx 0{,}75");
});

const require = createRequire(import.meta.url);
let playwright = null;
try {
  playwright = require("playwright");
} catch {}
const PUB = path.resolve("public");
const KX = path.resolve("node_modules/katex/dist");
const PAGE = `<!doctype html><meta charset="utf-8"><link rel="stylesheet" href="/vendor/katex/katex.min.css"><link rel="stylesheet" href="/graph.css"><script src="/vendor/katex/katex.min.js"></script><div id="s" style="height:700px"></div>
<script type="module">
import { createScientific } from "/graph/sci.js";
if (!sessionStorage.getItem("zagnano")) (localStorage.clear(), sessionStorage.setItem("zagnano", "1"));
window.sci = createScientific(document.getElementById("s"), { t: (k) => k, icon: () => "", locale: () => "sl", storageKey: () => "t-sci", toast() {}, canSteps: () => false });
window.ready = true;
</script>`;

test("AUDIT-190: zgodovina po ponovnem nalaganju ohrani točen zapis", { skip: playwright ? false : "Playwright ni nameščen" }, async (t) => {
  const server = http.createServer((req, res) => {
    const url = decodeURIComponent(req.url.split("?")[0]);
    if (url === "/stran.html") return res.writeHead(200, { "content-type": "text/html; charset=utf-8" }).end(PAGE);
    const file = url.startsWith("/vendor/katex/") ? path.join(KX, url.slice(14)) : path.join(PUB, path.normalize(url));
    if (!(file.startsWith(PUB) || file.startsWith(KX)) || !fs.existsSync(file) || fs.statSync(file).isDirectory()) return res.writeHead(404).end();
    res.writeHead(200, { "content-type": file.endsWith(".js") ? "text/javascript" : file.endsWith(".css") ? "text/css" : "application/octet-stream" }).end(fs.readFileSync(file));
  });
  await new Promise((ok) => server.listen(0, "127.0.0.1", ok));
  const browser = await playwright.chromium.launch();
  t.after(async () => {
    await browser.close();
    server.close();
  });
  const page = await browser.newPage();
  await page.goto(`http://127.0.0.1:${server.address().port}/stran.html`);
  await page.waitForFunction(() => window.ready);
  for (const [vnos] of PRIMERI) {
    await page.fill(".sc-input", vnos);
    await page.press(".sc-input", "Enter");
  }
  const zapisi = () => page.$$eval(".sc-h-row .sc-h-res annotation", (l) => l.map((a) => a.textContent));
  const prej = await zapisi();
  for (const [, , , tex] of PRIMERI) for (const del of tex.split(",\\quad ")) assert.ok(prej.includes(del), `${del} v ${JSON.stringify(prej)}`);
  await page.reload();
  await page.waitForFunction(() => window.ready);
  assert.deepEqual(await zapisi(), prej);
});
