// AUDIT-344 in AUDIT-351 (P2, ChatGPT na #539, ponovljeno 30. 12. 2026) v pravem brskalniku (Chromium):
// »Uporabi v računu« pri odsekoma podani funkciji z »<=« je levo stran odrezal pri enačaju v »<=« (∫(0:-x,x}; …));
// shranjevanje grafa je po odzivu strežnika savedId zapisalo v graf, ki je bil medtem odprt z »Nov graf«.
// AUDIT-349: orodje za diferencialne enačbe je pol na poti preskočilo in izpisalo neobstoječo rešitev.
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
const TYPES = {
  ".js": "text/javascript",
  ".css": "text/css",
  ".json": "application/json",
  ".woff2": "font/woff2",
  ".svg": "image/svg+xml",
};
const PAGE = `<!doctype html><meta charset="utf-8"><link rel="stylesheet" href="/vendor/katex/katex.min.css"><link rel="stylesheet" href="/style.css"><script src="/vendor/katex/katex.min.js"></script>
<div id="g" style="width:1000px;height:700px"></div>
<script type="module">
import { createCalculator } from "/graph/calc.js";
localStorage.clear();
localStorage.setItem("t-graph", JSON.stringify({ v: 1, zapis: 3, vejica: false, items: [{ id: "u1", type: "expr", text: "{x<=0:-x,x}", color: 0, tools: { area: [-1, 1] } }], view: { xmin: -4, xmax: 4, ymin: -3, ymax: 5 }, settings: { grid: true, axes: true, deg: false, square: false } }));
window.calls = [];
window.pending = [];
const api = (url, o = {}) => {
  window.calls.push([o.method || "GET", url]);
  if (o.method === "POST") return new Promise((ok) => window.pending.push(() => ok({ id: 41 })));
  return Promise.resolve([]);
};
window.graph = createCalculator(document.getElementById("g"), { t: (k) => k, icon: () => "", locale: () => "sl", toast() {}, storageKey: () => "t-graph", studentId: () => 7, api,
  useInCalc: (text) => { window.used = text; } });
window.ready = true;
</script>`;

const ODE = `<!doctype html><meta charset="utf-8"><link rel="stylesheet" href="/vendor/katex/katex.min.css"><script src="/vendor/katex/katex.min.js"></script>
<div id="o"></div>
<script type="module">
import { anaTools } from "/graph/tools-ana.js";
localStorage.clear();
const t = (k, p) => k + (p ? " " + JSON.stringify(p) : "");
const ana = anaTools({ t, icon: () => "", num: (v) => ({ text: String(+v.toPrecision(6)), tex: String(+v.toPrecision(6)) }), card: (h) => h, err: (m) => '<p class="napaka">' + m + "</p>", insertBtn: () => "", comma: () => false });
ana.ode(document.getElementById("o"));
window.nastavi = (f, x0, y0, x1, N) => {
  const el = document.getElementById("o");
  el.querySelector(".tl-of").value = f;
  for (const [k, v] of Object.entries({ x0, y0, x1, N })) el.querySelector(\`[data-k="\${k}"]\`).value = v;
  el.querySelector(".tl-of").dispatchEvent(new Event("input", { bubbles: true }));
  return [...el.querySelectorAll(".tl-out .napaka")].map((p) => p.textContent).join(" | ") || "brez opozorila";
};
window.ready = true;
</script>`;

function serve() {
  const server = http.createServer((req, res) => {
    const url = decodeURIComponent(req.url.split("?")[0]);
    if (url === "/ode.html") return res.writeHead(200, { "content-type": "text/html; charset=utf-8" }).end(ODE);
    if (url === "/stran.html")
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
        "content-type": TYPES[path.extname(file)] || "application/octet-stream",
      })
      .end(fs.readFileSync(file));
  });
  return new Promise((ok) => server.listen(0, "127.0.0.1", () => ok(server)));
}

let browser = null;
try {
  if (playwright) browser = await playwright.chromium.launch();
} catch {}

test(
  "AUDIT-344 in AUDIT-351: odsekoma podana funkcija v račun, shranjevanje med »Nov graf«",
  { skip: browser ? false : "Playwright ni nameščen" },
  async (t) => {
    const server = await serve();
    t.after(async () => {
      await browser.close();
      server.close();
    });
    const page = await (
      await browser.newContext({ viewport: { width: 1100, height: 800 } })
    ).newPage();
    const errors = [];
    page.on("pageerror", (e) => errors.push(e.message));
    await page.goto(`http://127.0.0.1:${server.address().port}/stran.html`);
    await page.waitForFunction(() => window.ready);

    // AUDIT-344: cel zapis z zavitim oklepajem, ne »0:-x,x}« za enačajem v »<=«
    await page.locator('[data-act="use-area"]').waitFor({ state: "visible" });
    await page.click('[data-act="use-area"]');
    await page.waitForFunction(() => window.used);
    assert.equal(
      await page.evaluate(() => window.used),
      "∫({x<=0:-x,x}; -1; 1)",
    );

    // AUDIT-351: Shrani → med čakanjem »Nov graf« → odziv (id 41) ne sme pristati v novem grafu
    await page.click('[data-act="graphs"]');
    await page.waitForSelector(".gc-save-row");
    await page.evaluate(() =>
      document.querySelector(".gc-save-row").requestSubmit(),
    ); // meni se še odpira (animacija)
    await page.waitForFunction(() => window.pending.length === 1);
    await page.click('[data-act="graphs"]');
    await page.waitForSelector("[data-new]");
    await page.evaluate(() => document.querySelector("[data-new]").click());
    await page.evaluate(() => window.pending[0]());
    await page.waitForTimeout(100);
    assert.equal(
      await page.evaluate(() => window.graph.state.savedId),
      undefined,
      "nov graf nima številke starega",
    );
    // naslednje »Shrani« novega grafa je POST (nov graf), ne PUT čez graf 41
    await page.click('[data-act="graphs"]');
    await page.waitForSelector(".gc-save-row");
    await page.evaluate(() =>
      document.querySelector(".gc-save-row").requestSubmit(),
    ); // meni se še odpira (animacija)
    await page.waitForFunction(
      () => window.calls.filter(([m]) => m !== "GET").length === 2,
    );
    const zapisi = await page.evaluate(() =>
      window.calls.filter(([m]) => m !== "GET").map(([m]) => m),
    );
    assert.deepEqual(zapisi, ["POST", "POST"]);
    assert.deepEqual(errors, []);
  
    // AUDIT-349: pol na poti → napaka namesto vrednosti; premalo korakov → opozorilo z natančnejšo vrednostjo
    await page.goto(`http://127.0.0.1:${server.address().port}/ode.html`);
    await page.waitForFunction(() => window.ready);
    const ode = (...a) => page.evaluate((a) => window.nastavi(...a), a);
    assert.equal(await ode("1/(x-1)^2", "0", "0", "3", "4"), 'sc.ode.pol {"x":"1"}');
    assert.equal(await ode("tan(x)", "0", "0", "3", "100"), 'sc.ode.pol {"x":"1.5708"}');
    assert.equal(await ode("1/x", "-1", "0", "2", "100"), 'sc.ode.pol {"x":"0"}');
    assert.match(await ode("-1000*y", "0", "1", "2", "100"), /^sc.ode.inexact {"x":"2"/);
    assert.equal(await ode("-y", "0", "1", "20", "4"), 'sc.ode.inexact {"x":"20","v":"2.06115e-9"}'); // e^(−20)
    assert.equal(await ode("y", "0", "1", "2", "100"), "brez opozorila");
    assert.equal(await ode("y", "0", "1", "800", "100000"), 'sc.ode.blowup {"x":"707.992"}'); // prekoračitev obsega, ne pol
    assert.doesNotMatch(await ode("-y/sqrt(1-x)", "0", "1", "1", "100"), /sc\.ode\.pol/); // pol le na krajišču, y(1) obstaja
    assert.deepEqual(errors, []);
  },
);
