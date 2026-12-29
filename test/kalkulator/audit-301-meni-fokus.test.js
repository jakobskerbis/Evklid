// AUDIT-301 (P3, ChatGPT na #539, j kartica »Popravi vse« 23. 12. 2026): meni ⋮ v grafičnem kalkulatorju ni
// prevzel fokusa tipkovnice (do »Odvod« 32 pritiskov Tab), po izbiri ga je izgubil (fokus na body), Escape pa ga ni
// vrnil na gumb ⋮. Pravi brskalnik (Chromium).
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
const HEAD = `<!doctype html><meta charset="utf-8"><meta name="viewport" content="width=device-width"><link rel="stylesheet" href="/vendor/katex/katex.min.css"><link rel="stylesheet" href="/style.css"><link rel="stylesheet" href="/ui.css"><link rel="stylesheet" href="/graph.css"><script src="/vendor/katex/katex.min.js"></script>
<style>body { margin: 0; } #ovoj { height: 100vh; display: flex; flex-direction: column; } #glava { height: 62px; flex: none; }</style>`;
const GRAF = `${HEAD}<div id="g" style="height:100vh"></div>
<script type="module">
import { createCalculator } from "/graph/calc.js";
window.graph = createCalculator(document.getElementById("g"), { t: (k) => k, icon: () => "", locale: () => "sl", toast() {}, storageKey: () => "t-graph", studentId: () => null });
window.ready = true;
</script>`;
const engines = [];
try {
  if (playwright)
    engines.push(["chromium", await playwright.chromium.launch()]);
} catch {}
const skip = engines.length ? false : "Playwright ni nameščen";

test(
  "AUDIT-301: meni ⋮ prevzame fokus, ga ob preklopu ohrani in ob Escape vrne gumbu",
  { skip },
  async (t) => {
    const server = http.createServer((req, res) => {
      const url = decodeURIComponent(req.url.split("?")[0]);
      if (url === "/graf.html")
        return res
          .writeHead(200, { "content-type": "text/html; charset=utf-8" })
          .end(GRAF);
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
    const base = `http://127.0.0.1:${server.address().port}`;
    t.after(async () => {
      for (const [, b] of engines) await b.close();
      server.close();
    });
    const [, browser] = engines[0];
    const page = await browser.newPage({
      viewport: { width: 1000, height: 760 },
    });
    const errors = [];
    page.on("pageerror", (e) => errors.push(e.message));
    await page.goto(`${base}/graf.html`);
    await page.waitForFunction(
      () => window.ready && document.querySelector('.gc-x[data-act="menu"]'),
    );
    const vMeniju = () =>
      page.evaluate(() => !!document.activeElement?.closest(".gc-pop"));
    await page.focus('.gc-x[data-act="menu"]');
    await page.keyboard.press("Enter");
    await page.waitForFunction(
      () => !!document.activeElement?.closest(".gc-pop"),
    );
    assert.equal(await vMeniju(), true, "po odprtju je fokus v meniju");
    // Tab do tretjega gumba in preslednica (barva): meni se prerisa, fokus ostane na istem gumbu
    await page.keyboard.press("Tab");
    await page.keyboard.press("Tab");
    const prej = await page.evaluate(() =>
      [...document.querySelectorAll(".gc-pop button")].indexOf(
        document.activeElement,
      ),
    );
    await page.keyboard.press("Space");
    await page.waitForFunction(
      (i) =>
        [...document.querySelectorAll(".gc-pop button")].indexOf(
          document.activeElement,
        ) === i,
      prej,
    );
    assert.equal(await vMeniju(), true, "po izbiri je fokus še v meniju");
    await page.keyboard.press("Escape");
    assert.equal(
      await page.evaluate(() => document.activeElement?.dataset.act),
      "menu",
      "Escape vrne fokus gumbu ⋮",
    );
    assert.equal(await page.isVisible(".gc-pop"), false, "meni zaprt");
    assert.deepEqual(errors, []);
  },
);
