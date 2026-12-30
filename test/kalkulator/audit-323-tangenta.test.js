// AUDIT-323: tangenta v točki brez odvoda. Simbolni odvod |x| je sign(x), floor(x) ima odvod 0, zato sta graf in
// vrstica pri x = 0 kazala »y = 0x«. Odvod v točki zdaj preveri levi in desni odvod (derivCheck iz math.js).
import { test } from "node:test";
import assert from "node:assert/strict";
import http from "node:http";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";
import {
  buildModel,
  derivativeOf,
  emptyState,
} from "../../public/graph/model.js";
import { odvodVTocki } from "../../public/graph/odvod-tocka.js";

const vrstica = (text) => {
  const model = buildModel({
    ...emptyState(),
    items: [{ id: "a", type: "expr", text }],
  });
  const o = model.items[0];
  return derivativeOf(o, model);
};

test("AUDIT-323: brez tangente, kjer odvoda ni", () => {
  for (const [f, x] of [
    ["y = abs(x)", 0],
    ["y = floor(x)", 0],
    ["y = abs(x - 2)", 2],
    ["y = sqrt(x^2)", 0],
    ["y = x^(1/3)", 0],
    ["y = abs(sin(x))", Math.PI],
    // ponovni pregled ChatGPT (#1680): majhen vogal in vogal na strmem trendu
    ["y = 0.0001*abs(x)", 0],
    ["y = 0.0005*abs(x)", 0],
    ["y = 1000*x+abs(x)", 0],
    ["y = max(x,0)", 0],
    ["y = round(x)", 0.5],
    // pregled 3 (#1680): konica brez simbolnega odvoda, majhen skok na nagnjeni premici
    ["y = max(sqrt(abs(x)),-1)", 0],
    ["y = sqrt(abs(x))+mod(x+5,10)", 0],
    ["y = abs(x)^0.9", 0],
    ["y = x+abs(x)", 0],
    ["y = x^5+2x^3-3+10^(-4)*max(x,0)", 0],
    // pregled 4 (#1680): skok brez simbolnega odvoda (številski odvod čez skok je nesmiseln)
    ["y = mod(x,3)", 3],
    ["y = frac(x)", 1],
    ["y = mod(x+5,10)", 5],
    ["y = mod(2x,3)", 1.5],
    ["y = x+mod(x,2)", 2],
  ]) {
    const d = vrstica(f);
    assert.ok(d?.at, f);
    assert.ok(Number.isNaN(d.at(x)), `${f} pri ${x}: ${d.at(x)}`);
  }
});

test("AUDIT-323: gladke funkcije ohranijo odvod v točki", () => {
  for (const [f, x, k] of [
    ["y = x^2", 1, 2],
    ["y = abs(x)", 1, 1],
    ["y = abs(x)", -3, -1],
    ["y = floor(x)", 0.5, 0],
    ["y = sin(x)", 0, 1],
    ["y = e^x", 0, 1],
    ["y = x^3", 0, 0],
    // velik navpični odmik: šum v številskih odvodih ne sme odvzeti tangente (ChatGPT, #1680)
    ["y = 10^11+x", 1, 1],
    ["y = 10^12+x^2", 1, 2],
    ["y = ln(x)", 1e-8, 1e8],
    ["y = 0.001*sin(x)+2*ln(x^2+1)+0.001", 0, 0.001],
    ["y = 0.0001*x", 0, 0.0001],
    // pregled 3 (#1680): blizu pola in roba območja odvod ostane
    ["y = ln(x)", 1e-12, 1e12],
    ["y = 1/(x-100)", 100 + 2e-6, -1 / (100 + 2e-6 - 100) ** 2],
    ["y = tan(x)", Math.PI / 2 - 3e-8, 1 / Math.cos(Math.PI / 2 - 3e-8) ** 2],
    ["y = sin(x)", 4e8, Math.cos(4e8)],
    ["y = -3x+x+2", 1, -2],
    ["y = 2*10^(-6)/(x^2+1)+2", 0, 0],
    // pregled 4 (#1680): zaokrožitev x pri velikem |x| ni vogal; bližnji pol ni konica
    ["y = sin(20x)", -126.7695, 20 * Math.cos(20 * -126.7695)],
    ["y = sin(5x)", -131.16, 5 * Math.cos(5 * -131.16)],
    ["y = mod(x,3)", 1, 1],
    ["y = ln(x-5)", 5 + 2e-8, 1 / (5 + 2e-8 - 5)],
    // pregled 6 (#1680): šum vmesnega računa (1 + x², cos x) ni vogal
    [
      "y = ln(x^2+1)",
      0.0100968432965045,
      (2 * 0.0100968432965045) / (0.0100968432965045 ** 2 + 1),
    ],
    ["y = 1-cos(x)", 0.0014659211322750705, Math.sin(0.0014659211322750705)],
    [
      "y = ln(cos(x))",
      -0.0059726910896355356,
      -Math.tan(-0.0059726910896355356),
    ],
  ]) {
    const d = vrstica(f);
    assert.ok(
      Math.abs(d.at(x) - k) < 1e-9 * Math.max(1, Math.abs(k)),
      `${f} pri ${x}: ${d.at(x)}`,
    );
    assert.ok(Math.abs(d.fn(x) - k) < 1e-9 * Math.max(1, Math.abs(k)), f);
  }
});

test("AUDIT-323: vrstice brez simbolnega odvoda in hitro nihanje (pregled 5, #1680)", () => {
  const vsota = (n, x, g) =>
    Array.from({ length: n }, (_, i) => g(i + 1, x)).reduce((a, b) => a + b, 0);
  for (const [f, x, k] of [
    [
      "y = ∑_(n=1)^(20) sin(n x)/n",
      -4.71,
      vsota(20, -4.71, (n, x) => Math.cos(n * x)),
    ],
    [
      "y = ∑_(n=1)^(5) sin((2n-1)x)/(2n-1)",
      5.97,
      vsota(5, 5.97, (n, x) => Math.cos((2 * n - 1) * x)),
    ],
    ["y = max(sin(10x),-2)", 35.42, 10 * Math.cos(354.2)],
    ["y = max(sqrt(x),-1)", 0.001, 1 / (2 * Math.sqrt(0.001))],
    ["y = mod(x,3)", 2.99999, 1],
    ["y = frac(x)", 0.99999, 1],
    [
      "y = sin(x^2)",
      -40105.2989485,
      2 * -40105.2989485 * Math.cos(40105.2989485 ** 2),
    ],
  ]) {
    const d = vrstica(f);
    assert.ok(
      Math.abs(d.at(x) - k) < 1e-7 * Math.max(1, Math.abs(k)),
      `${f} pri ${x}: ${d.at(x)}`,
    );
  }
});

test("AUDIT-323: odvodVTocki ne vrže napake", () => {
  assert.ok(Number.isNaN(odvodVTocki((x) => Math.abs(x), 0, 0)));
  assert.equal(
    odvodVTocki((x) => x * x, 3, 6),
    6,
  );
  assert.ok(Number.isNaN(odvodVTocki((x) => Math.log(x), -1, -1)));
  // pregled 3 (#1680): majhen skok na nagnjeni premici je skok, ne naklon
  for (const [f, k] of [
    [(x) => (x < 0 ? x : x + 1e-5), 1],
    [(x) => (x < 0 ? 2 * x : 2 * x + 1e-4), 2],
    [(x) => (x < 0 ? 1000 * x : 1000 * x + 0.05), 1000],
  ])
    assert.ok(Number.isNaN(odvodVTocki(f, 0, k)), String(f));
});

// Vrstica v pravem brskalniku: pri |x| v 0 sporočilo namesto »y = 0x«, pri x² v 1 tangenta ostane.
const require = createRequire(import.meta.url);
let playwright = null;
try {
  playwright = require("playwright");
} catch {}
const PUB = path.resolve("public");
const KX = path.resolve("node_modules/katex/dist");
const TYPES = {
  ".js": "text/javascript",
  ".css": "text/css",
  ".json": "application/json",
  ".woff2": "font/woff2",
};
const PAGE = `<!doctype html><meta charset="utf-8"><link rel="stylesheet" href="/vendor/katex/katex.min.css"><script src="/vendor/katex/katex.min.js"></script>
<div id="g" style="width: 900px; height: 700px"></div>
<script type="module">
import { createCalculator } from "/graph/calc.js";
localStorage.setItem("t-323", JSON.stringify({ v: 1, items: [
  { id: "a", type: "expr", text: "y=abs(x)", color: 0, tools: { tangent: 0 } },
  { id: "b", type: "expr", text: "y=floor(x)", color: 1, tools: { tangent: 0 } },
  { id: "c", type: "expr", text: "y=x^2", color: 2, tools: { tangent: 1 } },
], view: { xmin: -5, xmax: 5, ymin: -5, ymax: 5 }, settings: { grid: true, axes: true, deg: false, square: false } }));
window.graph = createCalculator(document.getElementById("g"), { t: (k) => k, icon: () => "", locale: () => "sl", toast() {}, storageKey: () => "t-323", studentId: () => null });
window.ready = true;
</script>`;

test(
  "AUDIT-323: vrstica s tangento v brskalniku",
  { skip: playwright ? false : "Playwright ni nameščen" },
  async (t) => {
    const server = http.createServer((req, res) => {
      const url = decodeURIComponent(req.url.split("?")[0]);
      if (url === "/t.html")
        return res
          .writeHead(200, { "content-type": "text/html; charset=utf-8" })
          .end(PAGE);
      const file = url.startsWith("/vendor/katex/")
        ? path.join(KX, url.slice(14))
        : path.join(PUB, path.normalize(url));
      if (
        !(file.startsWith(PUB) || file.startsWith(KX)) ||
        !fs.existsSync(file) ||
        fs.statSync(file).isDirectory()
      )
        return res.writeHead(404).end();
      res
        .writeHead(200, {
          "content-type":
            TYPES[path.extname(file)] || "application/octet-stream",
        })
        .end(fs.readFileSync(file));
    });
    await new Promise((ok) => server.listen(0, "127.0.0.1", ok));
    const browser = await playwright.chromium.launch();
    t.after(async () => {
      await browser.close();
      server.close();
    });
    const page = await browser.newPage();
    const errors = [];
    page.on("pageerror", (e) => errors.push(e.message));
    await page.goto(`http://127.0.0.1:${server.address().port}/t.html`);
    await page.waitForFunction(
      () => window.ready && document.querySelectorAll(".gc-row").length >= 3,
    );
    await page.waitForTimeout(300);
    const vrstice = await page.evaluate(() =>
      [...document.querySelectorAll(".gc-row")].map((r) =>
        [...r.querySelectorAll(".gc-val")]
          .map((v) => v.textContent)
          .join(" | "),
      ),
    );
    for (const i of [0, 1]) {
      assert.match(vrstice[i], /gc\.tangent: sc\.errNoDeriv/, vrstice[i]);
      assert.doesNotMatch(vrstice[i], /0x/, vrstice[i]);
    }
    assert.match(vrstice[2], /gc\.tangent: .*y\s*=\s*2x/, vrstice[2]);
    assert.deepEqual(errors, []);
  },
);
