// j 3. 12. 2026: »V grafičnem kalkulatorju ob odprti tipkovnici ni viden noben izraz razen prvega« in »Ne da se
// scrollat« (tudi z zaprto tipkovnico). Vzrok: odvečen »}« v graph.css je pokvaril pravilo .gc-list (brez drsenja),
// ob tipkovnici pa so bile skrite vse vrstice razen urejane. Zdaj: seznam se drsa, ob tipkovnici ostane cel, urejana
// vrstica je v vidnem delu. Pravi brskalnik (Chromium in WebKit) in preverjanje oklepajev vseh slogov.
import test from "node:test";
import assert from "node:assert/strict";
import http from "node:http";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";

const PUB = path.resolve("public");

test("Slogi: oklepaji { } so v vseh datotekah CSS uravnoteženi (odvečen } pokvari naslednje pravilo)", () => {
  const files = fs.readdirSync(PUB, { recursive: true }).filter((f) => f.endsWith(".css") && !f.includes("vendor"));
  assert.ok(files.length > 5);
  for (const f of files) {
    const s = fs
      .readFileSync(path.join(PUB, f), "utf8")
      .replace(/\/\*[\s\S]*?\*\//g, "")
      .replace(/"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'/g, '""');
    let d = 0;
    for (let i = 0; i < s.length; i++) {
      if (s[i] === "{") d++;
      else if (s[i] === "}" && --d < 0) assert.fail(`${f}: odvečen } v vrstici ${s.slice(0, i).split("\n").length}`);
    }
    assert.equal(d, 0, `${f}: manjka }`);
  }
});

const require = createRequire(import.meta.url);
let playwright = null;
try {
  playwright = require("playwright");
} catch {}
const KX = path.resolve("node_modules/katex/dist");
const TYPES = { ".js": "text/javascript", ".css": "text/css", ".json": "application/json", ".woff2": "font/woff2", ".svg": "image/svg+xml" };
const PAGE = `<!doctype html><meta charset="utf-8"><meta name="viewport" content="width=device-width"><link rel="stylesheet" href="/vendor/katex/katex.min.css"><link rel="stylesheet" href="/style.css"><link rel="stylesheet" href="/ui.css"><link rel="stylesheet" href="/graph.css"><script src="/vendor/katex/katex.min.js"></script>
<style>body { margin: 0; } #ovoj { height: 100vh; display: flex; flex-direction: column; } #glava { height: 110px; flex: none; } #ovoj.kp #tk { height: 335px; flex: none; }</style>
<div id="ovoj"><div id="glava"></div><div id="g" style="flex: 1; min-height: 0"></div><div id="tk"></div></div>
<script type="module">
import { createCalculator } from "/graph/calc.js";
localStorage.setItem("t-seznam", JSON.stringify({
  v: 1,
  items: [
    { id: "a", type: "expr", text: "y=(x-81)^2", color: 0, tools: { roots: true, deriv: true, tangent: 160 } },
    { id: "b", type: "expr", text: "y=2x+1", color: 1 },
    { id: "c", type: "expr", text: "y=sin(x)", color: 2 },
    { id: "d", type: "expr", text: "y=x^3", color: 3 },
    { id: "e", type: "expr", text: "y=x^2", color: 4 },
    { id: "f", type: "expr", text: "y=1/x", color: 5 },
  ],
  view: { xmin: -10, xmax: 10, ymin: -7, ymax: 7 },
  settings: { grid: true, axes: true, deg: false, square: false },
}));
window.graph = createCalculator(document.getElementById("g"), { t: (k) => k, icon: () => "", locale: () => "sl", toast() {}, storageKey: () => "t-seznam", studentId: () => null });
window.ready = true;
</script>`;
const engines = [];
for (const name of ["chromium", "webkit"]) {
  try {
    if (playwright) engines.push([name, await playwright[name].launch()]);
  } catch {}
}
const skip = engines.length ? false : "Playwright ni nameščen";

test("Grafični na telefonu: seznam izrazov se drsa, ob tipkovnici ostane cel", { skip }, async (t) => {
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
    const ctx = await browser.newContext({ viewport: { width: 412, height: 915 }, hasTouch: true });
    const page = await ctx.newPage();
    const errors = [];
    page.on("pageerror", (e) => errors.push(e.message));
    await page.goto(`http://127.0.0.1:${server.address().port}/t.html`);
    await page.waitForFunction(() => window.ready && document.querySelectorAll(".gc-row").length >= 6);
    await page.waitForTimeout(200);
    const drsa = () =>
      page.evaluate(() => {
        const l = document.querySelector(".gc-list");
        const r = l.getBoundingClientRect();
        const panel = document.querySelector(".gc-panel").getBoundingClientRect();
        l.scrollTop = 0;
        l.scrollTop = 99999;
        const pomik = l.scrollTop;
        return { ov: getComputedStyle(l).overflowY, pomik, preveč: l.scrollHeight - l.clientHeight, spodaj: r.bottom - panel.bottom, skrite: [...l.querySelectorAll(".gc-row")].filter((x) => getComputedStyle(x).display === "none").length };
      });
    // zaprta tipkovnica: šest vrstic ne gre v seznam, seznam se drsa in ostane v plošči
    let m = await drsa();
    assert.equal(m.ov, "auto", `${engine}: seznam z drsenjem`);
    assert.ok(m.preveč > 0 && m.pomik > 0, `${engine}: seznam se drsa ${JSON.stringify(m)}`);
    assert.ok(m.spodaj <= 0.5, `${engine}: seznam ne sega pod ploščo`);
    // odprta tipkovnica (dogodek iz tipkovnica.js), urejana je 5. vrstica: vse vrstice ostanejo, urejana je vidna
    await page.evaluate(() => {
      document.getElementById("ovoj").classList.add("kp");
      const field = document.querySelectorAll(".gc-row")[4].querySelector(".gc-input, .gc-math");
      window.dispatchEvent(new CustomEvent("evklid:tipkovnica", { detail: { open: true, field } }));
    });
    await page.waitForTimeout(200);
    m = await drsa();
    assert.equal(m.skrite, 0, `${engine}: ob tipkovnici so vidni vsi izrazi`);
    assert.ok(m.pomik > 0, `${engine}: ob tipkovnici se seznam drsa`);
    // urejana vrstica se pomakne v vidni del (po spremembi postavitve)
    await page.evaluate(() => (document.querySelector(".gc-list").scrollTop = 0));
    await page.evaluate(() => {
      const field = document.querySelectorAll(".gc-row")[4].querySelector(".gc-input, .gc-math");
      window.dispatchEvent(new CustomEvent("evklid:tipkovnica", { detail: { open: true, field } }));
    });
    await page.waitForTimeout(200);
    const vidna = await page.evaluate(() => {
      const l = document.querySelector(".gc-list").getBoundingClientRect();
      const r = document.querySelectorAll(".gc-row")[4].getBoundingClientRect();
      return r.top >= l.top - 1 && r.top < l.bottom;
    });
    assert.ok(vidna, `${engine}: urejana vrstica je vidna`);
    assert.deepEqual(errors, [], engine);
    await ctx.close();
  }
});
