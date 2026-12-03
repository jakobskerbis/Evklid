// Predlog 10 (j 27. 11., »Vseh 10«): večje tipke na pokončnem iPadu (postavitev .sc-tall že od 740 px, prej od 861,
// zato je iPad mini, iPad in iPad 11 ni dobil) in tipka se ob pritisku rahlo pogrezne (.down iz sci.js, vidna vsaj
// 90 ms tudi ob hitrem dotiku). Pravi brskalnik (Chromium in WebKit).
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
<style>body { margin: 0; } #ovoj { height: 100vh; display: flex; flex-direction: column; } #glava { height: 62px; flex: none; }</style>
<div id="ovoj"><div id="glava"></div><div id="s"></div></div>
<script type="module">
import { createScientific } from "/graph/sci.js";
localStorage.clear();
window.sci = createScientific(document.getElementById("s"), { t: (k) => k, icon: () => "", locale: () => "sl", storageKey: () => "t-sci", toast() {}, canSteps: () => false });
window.ready = true;
</script>`;
const engines = [];
for (const name of ["chromium", "webkit"]) {
  try {
    if (playwright) engines.push([name, await playwright[name].launch()]);
  } catch {}
}
const skip = engines.length ? false : "Playwright ni nameščen";

const touch = { hasTouch: true, isMobile: true };
// [ime, velikost, pričakovana .sc-tall, najmanjša višina številke]
const VIEWS = [
  ["iPad mini pokončno", { width: 744, height: 1133 }, true, 50],
  ["iPad pokončno", { width: 820, height: 1180 }, true, 52],
  ["iPad 11 pokončno", { width: 834, height: 1194 }, true, 52],
  ["telefon pokončno", { width: 390, height: 844 }, false, 0],
];

test("Znanstveni: večje tipke na pokončnem iPadu, tipka se ob pritisku pogrezne", { skip }, async (t) => {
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
    for (const [name, viewport, tall, minDigit] of VIEWS) {
      const ctx = await browser.newContext({ viewport, ...touch });
      const page = await ctx.newPage();
      const errors = [];
      page.on("pageerror", (e) => errors.push(e.message));
      await page.goto(`http://127.0.0.1:${server.address().port}/t.html`);
      await page.waitForFunction(() => window.ready && document.querySelector('.sc-key[data-ins="7"]'));
      const where = `${engine} ${name}`;
      const m = await page.evaluate(() => {
        const r = document.querySelector('.sc-key[data-ins="7"]').getBoundingClientRect();
        const keys = document.querySelector(".sc-keys").getBoundingClientRect();
        return { tall: document.getElementById("s").classList.contains("sc-tall"), h: r.height, bottom: keys.bottom, vh: innerHeight };
      });
      assert.equal(m.tall, tall, `${where}: postavitev za tablico`);
      assert.ok(m.h >= minDigit, `${where}: številka visoka ${m.h}`);
      assert.ok(m.bottom <= m.vh + 0.5, `${where}: tipke na zaslonu`);
      if (name === "iPad pokončno") {
        // pritisk: tipka se pogrezne, po dvigu prsta se vrne (vidno vsaj 90 ms)
        const key = '.sc-key[data-ins="7"]';
        // pritisk in dvig v enem koraku brskalnika: 90 ms ne sme poteči med obhodi Playwrighta (počasen WebKit v CI)
        const p = await page.evaluate((s) => {
          const k = document.querySelector(s);
          const ev = (type) => k.dispatchEvent(new PointerEvent(type, { bubbles: true, cancelable: true, pointerId: 7, pointerType: "touch", isPrimary: true, button: 0 }));
          ev("pointerdown");
          const down = k.classList.contains("down");
          const tr = getComputedStyle(k).transform;
          ev("pointerup");
          return { down, tr, still: k.classList.contains("down") };
        }, key);
        assert.ok(p.down && p.tr !== "none", `${where}: tipka se ob pritisku pogrezne (${p.tr})`);
        assert.ok(p.still, `${where}: še vidna takoj po dvigu`);
        await page.waitForFunction((s) => !document.querySelector(s).classList.contains("down"), key, { timeout: 2000 });
        // dva prsta: dvig prvega ne dvigne tipke, ki jo drugi še drži
        const two = await page.evaluate(() => {
          const a = document.querySelector('.sc-key[data-ins="7"]');
          const b = document.querySelector('.sc-key[data-ins="8"]');
          const ev = (k, type, id) => k.dispatchEvent(new PointerEvent(type, { bubbles: true, cancelable: true, pointerId: id, pointerType: "touch", button: 0 }));
          ev(a, "pointerdown", 1);
          ev(b, "pointerdown", 2);
          ev(a, "pointerup", 1);
          return new Promise((ok) => setTimeout(() => ok(b.classList.contains("down")), 200)).then((held) => (ev(b, "pointerup", 2), held));
        });
        assert.ok(two, `${where}: drugi prst še drži tipko`);
        await page.waitForFunction(() => !document.querySelector(".sc-key.down"), null, { timeout: 2000 });
        // brez gibanja, če naprava prosi za manj gibanja
        await page.emulateMedia({ reducedMotion: "reduce" });
        await page.dispatchEvent(key, "pointerdown", { pointerType: "touch", isPrimary: true, button: 0 });
        assert.equal(await page.evaluate((s) => getComputedStyle(document.querySelector(s)).transform, key), "none", `${where}: manj gibanja`);
        await page.dispatchEvent(key, "pointerup", { pointerType: "touch", isPrimary: true, button: 0 });
        await page.waitForFunction((s) => !document.querySelector(s).classList.contains("down"), key, { timeout: 2000 });
      }
      assert.deepEqual(errors, [], where);
      await ctx.close();
    }
  }
});
