// Predlog 8 (j 27. 11., »Vseh 10«): Grafični in Znanstveni sta videti enako. Evklidova tipkovnica v odprtem
// kalkulatorju (body.graph-open) ima tipke znanstvenega (ozadje plošče, tipk in številk, krepkost, zaobljenost,
// Enter v barvi »=«), v klepetu pa ostane nespremenjena. Stikalo DEG/RAD ima v obeh načinih enako pisavo in višino
// (razmik se na telefonu razlikuje, ker ima Znanstveni tri gumbe in je vrstica polna).
// Pravi brskalnik (Chromium in WebKit), samo slogi.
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
const PAGE = `<!doctype html><html lang="sl"><meta charset="utf-8"><meta name="viewport" content="width=device-width"><link rel="stylesheet" href="/style.css"><link rel="stylesheet" href="/ui.css"><link rel="stylesheet" href="/graph.css"><link rel="stylesheet" href="/tipkovnica.css"><style>* { transition: none !important; }</style>
<body>
<div class="sc-keys"><button class="sc-key">sin</button><button class="sc-key digit n">7</button><button class="sc-key eq n">=</button></div>
<div class="gc-bar"><div class="seg gc-angle"><button>DEG</button></div></div><div class="sc-bar"><div class="seg sc-angle"><button>DEG</button></div></div>
<div class="tk"><div class="tk-in"><div class="tk-rows"><div class="tk-row"><button class="tk-k">x</button><button class="tk-k dig">7</button><button class="tk-k fn">←</button><button class="tk-k go">↵</button><button class="tk-k fn shift lock">⇧</button><button class="tk-k fn word sm">Uredi</button></div></div></div></div>
<main id="view-graph" class="in-okno"><input id="vnos-graf"></main><input id="vnos-klepet">
</body>`;
const engines = [];
for (const name of ["chromium", "webkit"]) {
  try {
    if (playwright) engines.push([name, await playwright[name].launch()]);
  } catch {}
}
const skip = engines.length ? false : "Playwright ni nameščen";

const read = (page) =>
  page.evaluate(() => {
    const cs = (s) => getComputedStyle(document.querySelector(s));
    const pick = (s) => {
      const c = cs(s);
      return { bg: c.backgroundColor, color: c.color, fw: c.fontWeight, r: c.borderTopLeftRadius };
    };
    return {
      board: cs(".tk").backgroundColor,
      pad: cs(".sc-keys").backgroundColor,
      tkKey: pick(".tk-k:not(.dig):not(.fn):not(.go)"),
      tkDig: pick(".tk-k.dig"),
      tkFn: pick(".tk-k.fn"),
      tkGo: pick(".tk-k.go"),
      lock: cs(".tk-k.lock").boxShadow,
      word: cs(".tk-k.word").fontSize,
      scKey: pick(".sc-key:not(.digit):not(.eq)"),
      scDig: pick(".sc-key.digit"),
      scEq: pick(".sc-key.eq"),
      angG: [cs(".gc-angle > button").fontSize, cs(".gc-angle > button").minHeight],
      angS: [cs(".sc-angle > button").fontSize, cs(".sc-angle > button").minHeight],
    };
  });

test("Kalkulator: Evklidova tipkovnica v kalkulatorju ima tipke znanstvenega, drugod ostane enaka", { skip }, async (t) => {
  const server = http.createServer((req, res) => {
    const url = decodeURIComponent(req.url.split("?")[0]);
    if (url === "/stran.html") return res.writeHead(200, { "content-type": "text/html; charset=utf-8" }).end(PAGE);
    const file = path.join(PUB, path.normalize(url));
    if (!file.startsWith(PUB) || !fs.existsSync(file) || fs.statSync(file).isDirectory()) return res.writeHead(404).end();
    res.writeHead(200, { "content-type": url.endsWith(".css") ? "text/css" : "application/octet-stream" }).end(fs.readFileSync(file));
  });
  await new Promise((ok) => server.listen(0, "127.0.0.1", ok));
  t.after(async () => {
    for (const [, b] of engines) await b.close();
    server.close();
  });
  for (const [engine, browser] of engines) {
    const page = await browser.newPage({ viewport: { width: 390, height: 844 } });
    await page.goto(`http://127.0.0.1:${server.address().port}/stran.html`);
    const zunaj = await read(page);
    for (const [ime, root] of [["svetlo", ""], ["temno", "dark"], ["zgodovinski slog", "era"], ["temni zgodovinski", "dark era"]]) {
      await page.evaluate((root) => {
        document.documentElement.classList.toggle("dark", root.includes("dark"));
        const r = document.documentElement;
        if (root.includes("era")) {
          // zgodovinski slog: plošča v barvi menija, Enter v poudarku menija (theme.js)
          r.dataset.era = "egipt";
          r.style.setProperty("--menu", "#efe2d2");
          r.style.setProperty("--menu-text", "#4a2a10");
          r.style.setProperty("--menu-accent", "#123456");
        } else {
          delete r.dataset.era;
          r.removeAttribute("style");
        }
        document.body.classList.add("graph-open");
      }, root);
      const v = await read(page);
      const m = `${engine}, ${ime}`;
      assert.equal(v.board, v.pad, `${m}: plošča`);
      assert.deepEqual(v.tkKey, v.scKey, `${m}: tipka`);
      assert.deepEqual(v.tkDig, v.scDig, `${m}: številka`);
      assert.equal(v.tkFn.bg, v.scKey.bg, `${m}: puščice in brisanje`);
      assert.deepEqual([v.tkGo.bg, v.tkGo.color], [v.scEq.bg, v.scEq.color], `${m}: Enter kot =`);
      assert.deepEqual(v.angG, v.angS, `${m}: DEG/RAD`);
      await page.evaluate(() => document.body.classList.remove("graph-open"));
    }
    // nazaj v svetli slog brez obdobja
    await page.evaluate(() => {
      document.documentElement.classList.remove("dark");
      delete document.documentElement.dataset.era;
      document.documentElement.removeAttribute("style");
    });
    // zaklenjene velike črke (⇧ dvakrat) ostanejo označene, tipka »Uredi« obdrži manjšo pisavo
    await page.evaluate(() => document.body.classList.add("graph-open"));
    const v = await read(page);
    assert.match(v.lock, /inset/, `${engine}: ⇧ zaklenjen`);
    assert.equal(v.word, zunaj.word, `${engine}: tipka z besedo`);
    await page.evaluate(() => document.body.classList.remove("graph-open"));
    // premično okno kalkulatorja (#view-graph.in-okno, brez body.graph-open): enako, ko je fokus v njem
    await page.focus("#vnos-graf");
    const z = await read(page);
    assert.deepEqual([z.board, z.tkKey, z.tkDig], [z.pad, z.scKey, z.scDig], `${engine}: zavihek Kalkulator`);
    await page.focus("#vnos-klepet");
    assert.deepEqual(await read(page), zunaj, `${engine}: fokus v klepetu (okno kalkulatorja ob klepetu)`);
    // odprt zavihek Kalkulator (ne okno): tudi brez fokusa, npr. klik v prazno z miško
    await page.evaluate(() => document.getElementById("view-graph").classList.remove("in-okno"));
    const p = await read(page);
    assert.deepEqual([p.board, p.tkKey], [p.pad, p.scKey], `${engine}: zavihek Kalkulator brez fokusa`);
    await page.evaluate(() => (document.getElementById("view-graph").hidden = true));
    assert.deepEqual(await read(page), zunaj, `${engine}: skrit zavihek Kalkulator`);
    // zunaj kalkulatorja (klepet) tipkovnica ostane svoja: tanjša pisava, Enter v barvi menija
    assert.deepEqual(await read(page), zunaj, `${engine}: zunaj kalkulatorja brez sprememb`);
    assert.notEqual(zunaj.tkKey.fw, zunaj.scKey.fw, `${engine}: v klepetu tipkovnica ni prevzela sloga kalkulatorja`);
    await page.close();
  }
});
