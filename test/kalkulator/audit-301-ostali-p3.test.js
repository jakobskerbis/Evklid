// AUDIT-301 (P3, ChatGPT na #539, j kartica »Popravi vse« 23. 12. 2026): ostale manjše napake kalkulatorja.
// NSV zelo velikih števil, /kalkulator/ s poševnico, dvojna neenačba z |…| in ≠, acos(x) = 0,00001,
// kopiranje pogoja »Velja za«, imena celic tabele za bralnik zaslona (zadnja dva v Chromiumu).
import test from "node:test";
import assert from "node:assert/strict";
import http from "node:http";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";
import { evaluate } from "../../public/graph/scicore.js";
import { analyze } from "../../public/graph/scisolve.js";
import { mountCalculator } from "../../server/mobile/calculator.js";

const require = createRequire(import.meta.url);
let playwright = null;
try {
  playwright = require("playwright");
} catch {}

test("AUDIT-301: NSV zelo velikih števil je točen (najprej deli z D, nato množi)", () => {
  assert.equal(
    evaluate("lcm(7000000000000001;7000000000000001)-7000000000000001", {})
      .value,
    0,
  );
  assert.equal(
    evaluate("lcm(600000000000021;1400000000000049)-4200000000000147", {})
      .value,
    0,
  );
  assert.equal(evaluate("lcm(100000001;100000001)", {}).value, 100000001);
  assert.equal(evaluate("lcm(4;6)", {}).value, 12);
  assert.equal(evaluate("lcm(0;5)", {}).value, 0);
  assert.equal(evaluate("lcm(-4;6)", {}).value, 12);
});

test("AUDIT-301: /kalkulator/ s poševnico preusmeri na /kalkulator in ohrani poizvedbo", () => {
  let handler;
  mountCalculator({
    get: (pot, h) => (pot === "/kalkulator" ? (handler = h) : null),
  });
  let kam = null;
  let naprej = false;
  handler(
    { url: "/kalkulator/?mode=sci&lang=en", path: "/kalkulator/" },
    { redirect: (koda, url) => (kam = [koda, url]) },
    () => (naprej = true),
  );
  assert.deepEqual(kam, [301, "/kalkulator?mode=sci&lang=en"]);
  assert.equal(naprej, false);
  const req = { url: "/kalkulator?mode=sci", path: "/kalkulator" };
  handler(req, {}, () => (naprej = true));
  assert.equal(naprej, true);
  assert.equal(req.url, "/kalkulator.html?mode=sci");
});

const intervali = (s) =>
  analyze(s, {}).intervals.map((p) =>
    [
      p.loIn ? "[" : "(",
      p.loQ ? `${p.loQ.p}/${p.loQ.q}` : p.lo,
      p.hiQ ? `${p.hiQ.p}/${p.hiQ.q}` : p.hi,
      p.hiIn ? "]" : ")",
    ].join(""),
  );

test("AUDIT-301: dvojna neenačba z |…| in ≠ s točnimi krajišči", () => {
  assert.deepEqual(intervali("0<=abs(3*x-1)+abs(3*x+1)<=2"), ["[-1/31/3]"]);
  assert.deepEqual(intervali("0<=abs(x-0.1)+abs(x-0.2)<=0.1"), ["[1/101/5]"]);
  assert.deepEqual(intervali("0<=abs(1000x-1)+abs(1000x+1)<=2"), [
    "[-1/10001/1000]",
  ]);
  assert.deepEqual(intervali("abs(3x-1)+abs(3x+1)!=2"), [
    "(-Infinity-1/3)",
    "(1/3Infinity)",
  ]);
  // naravne dvojne neenačbe ostanejo pravilne
  assert.deepEqual(intervali("1<=abs(x-1)+abs(x-2)<=3"), ["[03]"]);
  assert.deepEqual(intervali("2<abs(x-1)+abs(x+1)<4"), ["(-2-1)", "(12)"]);
  assert.deepEqual(intervali("1<=abs(3x-1)<=2"), ["[-1/30]", "[2/31]"]);
  assert.deepEqual(intervali("-1<=abs(x)<=-0.5"), []);
  // graf pri ≠ riše abs(x), ne abs(x)! (fakulteta)
  assert.deepEqual(analyze("abs(x)!=1", {}).plot, ["y = abs(x)", "y = 1"]);
});

test("AUDIT-301: acos(x) = 0,00001 in √(1 − x) = 0,00001 najdeta rešitev tik pod 1", () => {
  const a = analyze("acos(x)=0.00001", {}).roots;
  assert.equal(a.length, 1);
  assert.ok(Math.abs(a[0] - Math.cos(1e-5)) < 1e-15, String(a));
  const b = analyze("sqrt(1-x)=0.00001", {}).roots;
  assert.equal(b.length, 1);
  assert.ok(Math.abs(b[0] - (1 - 1e-10)) < 1e-15, String(b));
  assert.deepEqual(analyze("x^2=4", {}).roots, [-2, 2]);
  // ob skoku floor/ceil ni lažne ničle (prvi pregled)
  assert.deepEqual(analyze("floor(x)=2x-1", {}).roots, [0.5, 1]);
  assert.deepEqual(analyze("ceil(x)=2x", {}).roots, [0, 0.5]);
  assert.deepEqual(analyze("floor(x)+e^x=0", {}).roots, []);
  assert.deepEqual(analyze("floor(x)+e^x=x/2", {}).roots, []);
  // skok tik ob celem številu (drugi pregled)
  assert.deepEqual(analyze("sign(x-3e-10)=1e-8", {}).roots, []);
  assert.deepEqual(analyze("floor(x-3e-10)=-1e-8", {}).roots, []);
});

const PUB = path.resolve("public");
const KX = path.resolve("node_modules/katex/dist");
const HEAD = `<!doctype html><meta charset="utf-8"><link rel="stylesheet" href="/vendor/katex/katex.min.css"><link rel="stylesheet" href="/graph.css"><script src="/vendor/katex/katex.min.js"></script>`;
const STRANI = {
  "/sci.html": `${HEAD}<div id="s" style="height:700px"></div>
<script type="module">
import { createScientific } from "/graph/sci.js";
window.kopirano = [];
Object.defineProperty(navigator, "clipboard", { value: { writeText: async (s) => window.kopirano.push(s) } });
window.sci = createScientific(document.getElementById("s"), { t: (k, p) => (p && "row" in p ? k + "|" + p.col + "|" + p.row : k), icon: () => "", locale: () => "sl", storageKey: () => "t-sci", toast() {}, canSteps: () => false });
window.ready = true;
</script>`,
  "/graf.html": `${HEAD}<div id="g" style="height:100vh"></div>
<script type="module">
import { createCalculator } from "/graph/calc.js";
window.graph = createCalculator(document.getElementById("g"), { t: (k, p) => (p && "row" in p ? k + "|" + p.col + "|" + p.row : k), icon: () => "", locale: () => "sl", toast() {}, storageKey: () => "t-graph", studentId: () => null });
window.ready = true;
</script>`,
};

test(
  "AUDIT-301: kopiranje doda pogoj »Velja za«, celice tabele imajo ime",
  { skip: playwright ? false : "Playwright ni nameščen" },
  async (t) => {
    const server = http.createServer((req, res) => {
      const url = decodeURIComponent(req.url.split("?")[0]);
      if (STRANI[url])
        return res
          .writeHead(200, { "content-type": "text/html; charset=utf-8" })
          .end(STRANI[url]);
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
          "content-type": file.endsWith(".js")
            ? "text/javascript"
            : file.endsWith(".css")
              ? "text/css"
              : "application/octet-stream",
        })
        .end(fs.readFileSync(file));
    });
    await new Promise((ok) => server.listen(0, "127.0.0.1", ok));
    const browser = await playwright.chromium.launch();
    t.after(async () => {
      await browser.close();
      server.close();
    });
    const base = `http://127.0.0.1:${server.address().port}`;
    const page = await browser.newPage();
    await page.goto(`${base}/sci.html`);
    await page.waitForFunction(() => window.ready);
    for (const vnos of ["sqrt(x)^2=x", "x^2=4"]) {
      await page.fill(".sc-input", vnos);
      await page.press(".sc-input", "Enter");
      await page
        .locator(".sc-h-row")
        .last()
        .locator('.sc-act[data-act="copy"]')
        .click();
    }
    const kop = await page.evaluate(() => window.kopirano);
    assert.equal(kop.length, 2);
    assert.match(kop[0], /ℝ.*; sc\.cas\.cond x ≥ 0$/);
    assert.doesNotMatch(kop[1], /sc\.cas\.cond/);

    await page.goto(`${base}/graf.html`);
    await page.waitForFunction(() => window.ready);
    await page.click('.gc-btn[data-act="add"]');
    await page.click('.gc-menu-row[data-add="table"]');
    const prva = page.locator(
      '.gc-cell:not(.gc-head)[data-row="0"][data-col="0"]',
    );
    assert.equal(await prva.getAttribute("aria-label"), "gc.cell|x_1|1");
    await prva.fill("2");
    await prva.press("Tab");
    const druga = page.locator(
      '.gc-cell:not(.gc-head)[data-row="0"][data-col="1"]',
    );
    await druga.fill("5");
    await druga.press("Tab");
    // nova vrstica, dodana med vnosom
    await page.waitForSelector(
      '.gc-cell:not(.gc-head)[data-row="1"][data-col="1"]',
    );
    assert.equal(
      await page
        .locator('.gc-cell:not(.gc-head)[data-row="1"][data-col="1"]')
        .getAttribute("aria-label"),
      "gc.cell|y_1|2",
    );
  },
);
