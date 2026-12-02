// Predlog 7 (j 27. 11., »Vseh 10«): pri izidu znanstvenega kalkulatorja gumb »Vprašaj inštruktorja«, ki račun in
// izid vpiše v polje pogovora (pošlje učenec sam). Brez askTutor (stran /kalkulator brez prijave) gumba ni.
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
<div id="s" style="height:100vh"></div>
<script type="module">
import { createScientific } from "/graph/sci.js";
localStorage.clear();
window.asked = [];
const brez = new URLSearchParams(location.search).has("brez");
window.sci = createScientific(document.getElementById("s"), { t: (k) => k, icon: () => "", locale: () => "sl", toast() {}, storageKey: () => "t-sci", canSteps: () => false, stage: () => null, ...(brez ? {} : { askTutor: (x) => window.asked.push(x) }) });
window.ready = true;
</script>`;
const engines = [];
for (const name of ["chromium", "webkit"]) {
  try {
    if (playwright) engines.push([name, await playwright[name].launch()]);
  } catch {}
}
const skip = engines.length ? false : "Playwright ni nameščen";

test("Znanstveni: »Vprašaj inštruktorja« vpiše račun in izid v pogovor", { skip }, async (t) => {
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
    const ctx = await browser.newContext({ viewport: { width: 1280, height: 800 } });
    const page = await ctx.newPage();
    const errors = [];
    page.on("pageerror", (e) => errors.push(e.message));
    await page.goto(`http://127.0.0.1:${server.address().port}/t.html`);
    await page.waitForFunction(() => window.ready);
    await page.fill(".sc-input", "2x+3=7");
    await page.press(".sc-input", "Enter");
    await page.click('.sc-h-row.last [data-act="ask"]');
    const asked = await page.evaluate(() => window.asked);
    assert.equal(asked.length, 1, engine);
    assert.match(asked[0], /^sc\.askText\n2x\+3=7\nsc\.askResult: x = 2/, engine);
    // sistem brez rešitve: namesto praznega izida opomba kalkulatorja; Ans z vrednostjo ob računu
    for (const x of ["x+y=3; x+y=4", "Ans·2"]) {
      await page.fill(".sc-input", x);
      await page.press(".sc-input", "Enter");
      await page.click('.sc-h-row.last [data-act="ask"]');
    }
    const [sys, ans] = (await page.evaluate(() => window.asked)).slice(1);
    assert.match(sys, /sc\.askResult: sc\.sysNone/, engine);
    assert.doesNotMatch(sys, /: \n/, engine);
    assert.match(ans, /Ans·2 \(Ans = /, engine);
    // brez inštruktorja (stran brez prijave) gumba ni
    await page.goto(`http://127.0.0.1:${server.address().port}/t.html?brez`);
    await page.waitForFunction(() => window.ready);
    await page.fill(".sc-input", "2+2");
    await page.press(".sc-input", "Enter");
    await page.waitForSelector(".sc-h-row.last");
    assert.equal(await page.locator('[data-act="ask"]').count(), 0, engine);
    assert.deepEqual(errors, [], engine);
    await ctx.close();
  }
});
