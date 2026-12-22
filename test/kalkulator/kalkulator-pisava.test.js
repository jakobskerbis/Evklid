// Predlog 10 (j 27. 11., »Vseh 10«): velikost pisave v kalkulatorju (Običajna, Večja, Največja), ena nastavitev na
// napravi za Znanstveni (tipka ⋯) in Grafični (ključ z nastavitvami). Pisava tipk, zapisa in seznama funkcij zraste,
// tipke ostanejo na zaslonu in brez odrezanega besedila. Pravi brskalnik (Chromium in WebKit).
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
const HEAD = `<!doctype html><meta charset="utf-8"><meta name="viewport" content="width=device-width"><link rel="stylesheet" href="/vendor/katex/katex.min.css"><link rel="stylesheet" href="/style.css"><link rel="stylesheet" href="/ui.css"><link rel="stylesheet" href="/graph.css"><script src="/vendor/katex/katex.min.js"></script>
<style>body { margin: 0; } #ovoj { height: 100vh; display: flex; flex-direction: column; } #glava { height: 62px; flex: none; }</style>`;
const SCI = `${HEAD}<div id="ovoj"><div id="glava"></div><div id="s"></div></div>
<script type="module">
import { createScientific } from "/graph/sci.js";
window.sci = createScientific(document.getElementById("s"), { t: (k) => k, icon: () => "", locale: () => "sl", storageKey: () => "t-sci", toast() {}, canSteps: () => false });
window.ready = true;
</script>`;
const GRAF = `${HEAD}<div id="g" style="height:100vh"></div>
<script type="module">
import { createCalculator } from "/graph/calc.js";
window.graph = createCalculator(document.getElementById("g"), { t: (k) => k, icon: () => "", locale: () => "sl", toast() {}, storageKey: () => "t-graph", studentId: () => null });
window.ready = true;
</script>`;
const engines = [];
for (const name of ["chromium", "webkit"]) {
  try {
    if (playwright) engines.push([name, await playwright[name].launch()]);
  } catch {}
}
const skip = engines.length ? false : "Playwright ni nameščen";
const px = (page, sel) => page.evaluate((s) => parseFloat(getComputedStyle(document.querySelector(s)).fontSize), sel);

test("Kalkulator: velikost pisave (Običajna, Večja, Največja) v Znanstvenem in Grafičnem", { skip }, async (t) => {
  const server = http.createServer((req, res) => {
    const url = decodeURIComponent(req.url.split("?")[0]);
    if (url === "/sci.html") return res.writeHead(200, { "content-type": "text/html; charset=utf-8" }).end(SCI);
    if (url === "/graf.html") return res.writeHead(200, { "content-type": "text/html; charset=utf-8" }).end(GRAF);
    const file = url.startsWith("/vendor/katex/") ? path.join(KX, url.slice(14)) : path.join(PUB, path.normalize(url));
    if (!(file.startsWith(PUB) || file.startsWith(KX)) || !fs.existsSync(file) || fs.statSync(file).isDirectory()) return res.writeHead(404).end();
    res.writeHead(200, { "content-type": TYPES[path.extname(file)] || "application/octet-stream" }).end(fs.readFileSync(file));
  });
  await new Promise((ok) => server.listen(0, "127.0.0.1", ok));
  const base = `http://127.0.0.1:${server.address().port}`;
  t.after(async () => {
    for (const [, b] of engines) await b.close();
    server.close();
  });
  for (const [engine, browser] of engines) {
    for (const viewport of [{ width: 360, height: 740 }, { width: 820, height: 1180 }, { width: 740, height: 360 }, { width: 320, height: 640 }]) {
      const where = `${engine} ${viewport.width}×${viewport.height}`;
      const ctx = await browser.newContext({ viewport, hasTouch: true });
      const page = await ctx.newPage();
      const errors = [];
      page.on("pageerror", (e) => errors.push(e.message));
      await page.goto(`${base}/sci.html`);
      await page.waitForFunction(() => window.ready && document.querySelector('.sc-key[data-ins="7"]'));
      const digit = '.sc-key[data-ins="7"]';
      const prej = { key: await px(page, digit), input: await px(page, ".sc-input") };
      // Znanstveni: tipka ⋯ → Velikost pisave → Največja (plošča ostane odprta)
      await page.click('.sc-key[data-ins="#more"]');
      await page.click('.sc-more [data-pisava="3"]');
      assert.equal(await page.evaluate(() => document.documentElement.dataset.kalkPisava), "3", `${where}: nastavljeno`);
      assert.equal(await page.evaluate(() => localStorage.getItem("evklid.kalkPisava")), "3", `${where}: shranjeno na napravi`);
      assert.ok(await page.isVisible(".sc-more"), `${where}: plošča ostane odprta`);
      assert.equal(await page.getAttribute('.sc-more [data-pisava="3"]', "aria-pressed"), "true", where);
      // tri možnosti vidne tudi z najdaljšim prevodom (madžarščina)
      const sirok = await page.evaluate(() => {
        const g = document.querySelector(".sc-more .kalk-pisava");
        const t = ["Normál", "Nagyobb", "Legnagyobb"];
        g.querySelectorAll("button").forEach((b, i) => (b.textContent = t[i]));
        // tudi s širšo pisavo (v CI ni pisave aplikacije: DejaVu Sans je širša)
        const meri = () => ({ seg: g.scrollWidth - g.clientWidth, gumbi: [...g.querySelectorAll("button")].map((b) => b.scrollWidth - b.clientWidth), desno: g.getBoundingClientRect().right - g.parentElement.getBoundingClientRect().right });
        const a = meri();
        const st = document.head.appendChild(Object.assign(document.createElement("style"), { textContent: '* { font-family: "DejaVu Sans", Verdana, sans-serif !important; }' }));
        const b = meri();
        st.remove();
        return { seg: Math.max(a.seg, b.seg), gumbi: a.gumbi.map((d, i) => Math.max(d, b.gumbi[i])), desno: Math.max(a.desno, b.desno) };
      });
      assert.ok(sirok.seg <= 1 && sirok.gumbi.every((d) => d <= 1) && sirok.desno <= 1, `${where}: stikalo v plošči ${JSON.stringify(sirok)}`);
      await page.click(".sc-more-x");
      // ležeč telefon: tipke ostanejo običajne (ni prostora), zapis zraste
      const fk = viewport.width > viewport.height && viewport.height <= 480 ? 1 : 1.25;
      assert.ok(Math.abs((await px(page, digit)) - prej.key * fk) < 0.6, `${where}: številka ×${fk}`);
      assert.ok(Math.abs((await px(page, ".sc-input")) - prej.input * 1.25) < 0.6, `${where}: zapis ×1,25`);
      // tipke na zaslonu, besedilo nobene tipke ni odrezano
      await page.waitForTimeout(100);
      const m = await page.evaluate(() => {
        const rezane = () => [...document.querySelectorAll(".sc-key")].filter((k) => k.getClientRects().length && k.scrollWidth > k.clientWidth + 1).map((k) => k.textContent);
        const a = rezane();
        // tudi s širšo pisavo (v CI je napis ×10ˣ pri 320 px brez tega pravila presegel tipko)
        const st = document.head.appendChild(Object.assign(document.createElement("style"), { textContent: '* { font-family: "DejaVu Sans", Verdana, sans-serif !important; }' }));
        const b = rezane();
        st.remove();
        return { bottom: document.querySelector(".sc-keys").getBoundingClientRect().bottom, vh: innerHeight, rezane: [...new Set([...a, ...b])] };
      });
      assert.ok(m.bottom <= m.vh + 0.5, `${where}: tipke na zaslonu`);
      assert.deepEqual(m.rezane, [], `${where}: besedilo tipk ni odrezano`);
      // Grafični prebere isto nastavitev, ključ z nastavitvami jo spremeni (Večja)
      await page.goto(`${base}/graf.html`);
      await page.waitForFunction(() => window.ready && document.querySelector(".gc-input"));
      assert.equal(await page.evaluate(() => document.documentElement.dataset.kalkPisava), "3", `${where}: Grafični isto`);
      const gNaj = await px(page, ".gc-input");
      await page.click('.gc [data-act="settings"]');
      const gs = await page.evaluate(() => {
        const g = document.querySelector(".gc-pop .kalk-pisava");
        const t = ["Normál", "Nagyobb", "Legnagyobb"];
        const prej = [...g.querySelectorAll("button")].map((b) => b.textContent);
        g.querySelectorAll("button").forEach((b, i) => (b.textContent = t[i]));
        const meri = () => ({ seg: g.scrollWidth - g.clientWidth, gumbi: [...g.querySelectorAll("button")].map((b) => b.scrollWidth - b.clientWidth), desno: g.getBoundingClientRect().right - document.querySelector(".gc-pop").getBoundingClientRect().right });
        const a = meri();
        const st = document.head.appendChild(Object.assign(document.createElement("style"), { textContent: '* { font-family: "DejaVu Sans", Verdana, sans-serif !important; }' }));
        const w = meri();
        st.remove();
        const r = { seg: Math.max(a.seg, w.seg), gumbi: a.gumbi.map((d, i) => Math.max(d, w.gumbi[i])), desno: Math.max(a.desno, w.desno) };
        g.querySelectorAll("button").forEach((b, i) => (b.textContent = prej[i]));
        return r;
      });
      assert.ok(gs.seg <= 1 && gs.gumbi.every((d) => d <= 1) && gs.desno <= 1, `${where}: stikalo v nastavitvah grafa ${JSON.stringify(gs)}`);
      await page.click('.gc-pop [data-pisava="2"]');
      assert.ok(Math.abs((await px(page, ".gc-input")) - (gNaj / 1.25) * 1.12) < 0.6, `${where}: seznam funkcij ×1,12`);
      await page.click('.gc-pop [data-pisava="1"]');
      const ob = await page.evaluate(() => [document.documentElement.dataset.kalkPisava ?? null, localStorage.getItem("evklid.kalkPisava")]);
      assert.deepEqual(ob, [null, null], `${where}: Običajna izbriše nastavitev`);
      await page.goto(`${base}/sci.html`);
      await page.waitForFunction(() => window.ready && document.querySelector('.sc-key[data-ins="7"]'));
      assert.ok(Math.abs((await px(page, digit)) - prej.key) < 0.1, `${where}: spet običajna`);
      assert.deepEqual(errors, [], where);
      await ctx.close();
    }
  }
});
