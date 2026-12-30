// AUDIT-199 (pregled ChatGPT, 16. 12. 2026): pri privzeti širini plošče grafičnega kalkulatorja (380 px) sta bila napisa
// »Primeri« in »Moji grafi« stisnjena na 5,6 in 10,7 px, z dvema drsnikoma (»Predvajaj vse«) je vrstica segla 24 px čez
// ploščo in sredina gumba »Več« je padla na graf. Zdaj (public/graph/vrstica-gumbov.js): napis je cel ali le za
// bralnike zaslona, noben gumb ne sega čez ploščo, vsak gumb ima dostopno ime. Pravi brskalnik s pravimi pisavami.
import test from "node:test";
import assert from "node:assert/strict";
import http from "node:http";
import { createRequire } from "node:module";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";

const require = createRequire(import.meta.url);
let playwright = null;
try {
  playwright = require("playwright");
} catch {}
const engines = [];
for (const name of ["chromium", "webkit"]) {
  try {
    if (playwright) engines.push([name, await playwright[name].launch()]);
  } catch {}
}
const skip = engines.length ? false : "Playwright ni nameščen";

const PAGE = (drsniki) => `<!doctype html><html lang="sl"><meta charset="utf-8"><meta name="viewport" content="width=device-width">
<link rel="stylesheet" href="/vendor/instrument-sans/index.css"><link rel="stylesheet" href="/vendor/nunito/index.css"><link rel="stylesheet" href="/vendor/katex/katex.min.css"><link rel="stylesheet" href="/style.css"><link rel="stylesheet" href="/ui.css"><link rel="stylesheet" href="/graph.css"><script src="/vendor/katex/katex.min.js"></script>
<body><div id="g" style="height:800px"></div>
<script type="module">
import { createCalculator } from "/graph/calc.js";
import { icon } from "/icons.js";
import SL from "/i18n/sl.js";
const t = (k) => (SL && SL[k]) || k;
localStorage.setItem("t-199", JSON.stringify({ v: 1, zapis: 3, vejica: true, items: ${drsniki ? `[{ id: "u1", type: "expr", text: "y = a x + b", color: 0 }, { id: "u2", type: "expr", text: "a = 1", color: 1 }, { id: "u3", type: "expr", text: "b = 2", color: 2 }]` : `[{ id: "u1", type: "expr", text: "y = x^2", color: 0 }]`}, view: { xmin: -10, xmax: 10, ymin: -7, ymax: 7 }, settings: {} }));
window.graph = createCalculator(document.getElementById("g"), { t, icon, api: async () => ({}), locale: () => "sl", toast() {}, storageKey: () => "t-199", studentId: () => 1 });
window.ready = true;
</script>`;

test("AUDIT-199: orodna vrstica grafičnega kalkulatorja pri 360–440 px (brez drsnikov in z dvema)", { skip, timeout: 120000 }, async (t) => {
  const app = createApp(openDb(":memory:"), { scheduler: false, log: { error() {}, info() {}, warn() {} } });
  const server = http.createServer((req, res) => {
    const m = /^\/t(\d)\.html/.exec(req.url);
    if (m) return res.writeHead(200, { "content-type": "text/html; charset=utf-8" }).end(PAGE(m[1] === "1"));
    app(req, res);
  });
  await new Promise((ok) => server.listen(0, "127.0.0.1", ok));
  t.after(async () => {
    for (const [, b] of engines) await b.close();
    server.close();
  });
  for (const [engine, browser] of engines) {
    const page = await browser.newPage({ viewport: { width: 1363, height: 936 } });
    const errors = [];
    page.on("pageerror", (e) => errors.push(e.message));
    for (const drsniki of [0, 1]) {
      await page.goto(`http://127.0.0.1:${server.address().port}/t${drsniki}.html`);
      await page.waitForFunction(() => window.ready);
      await page.evaluate(() => document.fonts.ready);
      for (const w of [360, 370, 380, 400, 440, 520]) {
        // Vrstica se izmeri v sličici po tisti, v kateri ResizeObserver javi novo širino (nacrtuj v vrstica-gumbov.js). Počakamo
        // štiri sličice, ne 150 ms: WebKit v obremenjenem CI v tem času ni narisal niti dveh in test je bral staro stanje.
        await page.evaluate(async (w) => {
          document.querySelector(".gc").style.setProperty("--gc-panel", w + "px");
          for (let i = 0; i < 4; i++) await new Promise((ok) => requestAnimationFrame(ok));
        }, w);
        const r = await page.evaluate(() => {
          const panel = document.querySelector(".gc-panel").getBoundingClientRect();
          const bar = document.querySelector(".gc-bar");
          const gumbi = [...bar.querySelectorAll("button")].filter((b) => b.offsetParent);
          const ven = gumbi.filter((b) => b.getBoundingClientRect().right > panel.right + 0.5 || b.getBoundingClientRect().left < panel.left - 0.5).map((b) => b.dataset.act);
          const vec = document.querySelector('[data-act="more"]').getBoundingClientRect();
          const zadetek = document.elementFromPoint((vec.left + vec.right) / 2, (vec.top + vec.bottom) / 2)?.closest("[data-act]")?.dataset.act;
          const napisi = [...bar.querySelectorAll(".gc-text-btn span")].map((s) => {
            const cs = getComputedStyle(s);
            if (cs.display === "none" || cs.position === "absolute") return "skrit";
            return s.scrollWidth <= s.clientWidth + 0.5 ? "cel" : `stisnjen ${Math.round(s.clientWidth)}/${s.scrollWidth}`;
          });
          const brezImena = gumbi.filter((b) => !(b.getAttribute("aria-label") || b.textContent.trim() || b.title)).map((b) => b.dataset.act);
          return { prelivanje: bar.scrollWidth - bar.clientWidth, ven, zadetek, napisi, brezImena, predvajaj: !document.querySelector(".gc-playall").hidden };
        });
        const kje = `${engine}, ${drsniki ? "dva drsnika" : "brez drsnikov"}, ${w} px: ${JSON.stringify(r)}`;
        assert.equal(r.predvajaj, !!drsniki, kje);
        assert.ok(r.prelivanje <= 0.5, `vrstica ne sega čez ploščo (${kje})`);
        assert.deepEqual(r.ven, [], `noben gumb ne sega čez rob (${kje})`);
        assert.equal(r.zadetek, "more", `sredina »Več« je na gumbu (${kje})`);
        assert.ok(r.napisi.every((n) => n === "cel" || n === "skrit"), `napis je cel ali skrit (${kje})`);
        assert.deepEqual(r.brezImena, [], `vsak gumb ima dostopno ime (${kje})`);
      }
    }
    assert.deepEqual(errors, [], engine);
    await page.close();
  }
});
