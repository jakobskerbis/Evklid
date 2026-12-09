// Skener, graf neenačbe (j 3. 12. 2026, posnetek x² − 4 < 0 → (−2, 2)): rešitev je obarvan del grafa na intervalu, kot
// v grafičnem kalkulatorju (#1327), ne navpičen pas čez ves graf; dotik krivulje med pomikanjem strani ne pusti
// označene točke (»(2,116; 0,477)« čez krožec pri 2). public/scan/graf.js; model v Node, risanje v pravem brskalniku.
import test from "node:test";
import assert from "node:assert/strict";
import http from "node:http";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";
import { neenacbaNaGrafu, izraziZaKalkulator } from "../../public/scan/graf.js";
import { solve, oznakaGrafa } from "../../public/scan/solvecore.js";

const na = (t) => {
  const r = solve(t);
  return neenacbaNaGrafu(r.graph, oznakaGrafa(r));
};

test("neenačba z x: del narisane krivulje, sicer ostane prejšnja oznaka", () => {
  // neenačba je sestavljena iz narisane krivulje (rešilnik: x² < 4 → y = x² − 4), da je obarvan del res na njej
  assert.equal(na("x^2-4<0"), "x^(2) - 4 < 0");
  assert.equal(na("x^2<4"), "x^(2) - 4 < 0");
  assert.equal(na("x^2<x+2"), "x^(2) - x - 2 < 0");
  assert.equal(na("x^2-4<=0"), "x^(2) - 4 <= 0");
  assert.equal(na("x^2-4>=0"), "x^(2) - 4 >= 0");
  assert.equal(na("-x^2+4>0"), "x^(2) - 4 < 0");
  assert.equal(na("2x-4<0"), "2x - 4 < 0");
  assert.equal(na("x^2+1>0"), "x^(2) + 1 > 0");
  // osamljena točka, luknja (x ≠ −1) in dve krivulji: prejšnja oznaka (krožci na osi, pas)
  assert.equal(na("x^2+2x+1<=0"), null);
  assert.equal(na("x^2+2x+1>0"), null);
  assert.equal(na("3-x>=2x"), null);
  // krajišče, ki ni ničla krivulje (pol, napačen interval), mešani krajišči ali brez rešitve: prejšnja oznaka
  const g = { exprs: ["y=x^(2) - 4"] };
  assert.equal(
    neenacbaNaGrafu(g, {
      intervals: [{ lo: -3, hi: 2, loClosed: false, hiClosed: false }],
    }),
    null,
  );
  assert.equal(
    neenacbaNaGrafu(g, {
      intervals: [{ lo: -2, hi: 2, loClosed: true, hiClosed: false }],
    }),
    null,
  );
  assert.equal(
    neenacbaNaGrafu(g, {
      intervals: [{ lo: null, hi: -2, loClosed: false, hiClosed: false }],
    }),
    null,
  );
  assert.equal(neenacbaNaGrafu(g, null), null);
  assert.equal(neenacbaNaGrafu(g, { points: [-2, 2], curves: false }), null);
  assert.equal(
    neenacbaNaGrafu(
      { exprs: ["y=1/(x-1)"] },
      { intervals: [{ lo: 1, hi: null, loClosed: false, hiClosed: false }] },
    ),
    null,
  );
  // »Odpri v kalkulatorju« odpre isto sliko: krivulja in neenačba
  const r = solve("x^2<4");
  assert.deepEqual(izraziZaKalkulator(r.graph, oznakaGrafa(r)), [
    "y=x^(2) - 4",
    "x^(2) - 4 < 0",
  ]);
  const s = solve("3-x>=2x");
  assert.deepEqual(izraziZaKalkulator(s.graph, oznakaGrafa(s)), s.graph.exprs);
});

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
const PAGE = `<!doctype html><meta charset="utf-8"><meta name="viewport" content="width=device-width"><link rel="stylesheet" href="/vendor/katex/katex.min.css"><link rel="stylesheet" href="/style.css"><link rel="stylesheet" href="/ui.css"><link rel="stylesheet" href="/graph.css"><script src="/vendor/katex/katex.min.js"></script>
<style>body { margin: 0; } #g { width: 360px; height: 300px; position: relative; }</style><div id="g"></div>
<script type="module">
import { narisiGraf } from "/scan/graf.js";
import { GraphView } from "/graph/plot.js";
import { buildModel, emptyState } from "/graph/model.js";
const hooks = { label: (k) => k, fmt: (v) => String(Math.round(v * 1000) / 1000), axisFmt: (v, d) => v.toFixed(Math.max(0, d)) };
window.narisi = (exprs, oznaka) => {
  window.v?.destroy?.();
  document.getElementById("g").innerHTML = "";
  window.v = narisiGraf(document.getElementById("g"), { exprs }, oznaka, hooks);
};
// kontrola: isti graf brez skenerjevega pospravljanja (kot prej), da preizkus res sproži označeno točko
window.surovo = (exprs) => {
  window.v?.destroy?.();
  document.getElementById("g").innerHTML = "";
  const s = emptyState();
  s.items = exprs.map((text, i) => ({ id: "s" + i, type: "expr", text, color: i }));
  const m = buildModel(s);
  window.v = new GraphView(document.getElementById("g"), { getState: () => s, getModel: () => m, ...hooks });
  const b = window.v.fitBounds?.();
  if (b) s.view = b;
  window.v.draw();
};
window.ready = true;
</script>`;
const IV = { intervals: [{ lo: -2, hi: 2, loClosed: false, hiClosed: false }] };

test(
  "graf v skenerju: del grafa namesto pasu, dotik ne pusti točke",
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
    const ctx = await browser.newContext({
      viewport: { width: 400, height: 400 },
      hasTouch: true,
    });
    const page = await ctx.newPage();
    const errors = [];
    page.on("pageerror", (e) => errors.push(e.message));
    await page.goto(`http://127.0.0.1:${server.address().port}/t.html`);
    await page.waitForFunction(() => window.ready);
    // barva grafa v točki (x, y) v koordinatah grafa
    // Nov graf (narisi) se izriše v naslednji sličici: ob polnem CPU je branje takoj vrnilo prazno platno »0,0,0,0«
    // (CI #1345, ponovitev). Zato pred branjem počakamo dve sličici.
    const pike = (pts) =>
      page.evaluate(async (pts) => {
        await new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(r)));
        const c = window.v.canvas;
        const k = c.width / c.getBoundingClientRect().width;
        const g = c.getContext("2d");
        return pts.map(([x, y]) =>
          [
            ...g.getImageData(
              Math.round(window.v.X(x) * k),
              Math.round(window.v.Y(y) * k),
              1,
              1,
            ).data,
          ].join(),
        );
      }, pts);

    // x² − 4 < 0: brez pasu (točka nad parabolo na intervalu je kot ista točka zunaj intervala), rešitev je del krivulje
    await page.evaluate((iv) => window.narisi(["y=x^(2) - 4"], iv), IV);
    assert.equal(await page.evaluate(() => window.v.hooks.oznaka), null);
    assert.ok(
      await page.evaluate(() =>
        window.v.hooks.getModel().items.some((o) => o.xOnly),
      ),
    );
    // točki v vidnem delu, daleč od krivulje in mrežnih črt: na intervalu (x = 0,3) in levo od njega
    const pogled = () => page.evaluate(() => window.v.hooks.getState().view);
    let vw = await pogled();
    assert.ok(
      vw.xmin < -2.7 && vw.xmax > 2 && vw.ymin < -3.6 && vw.ymax > 0,
      JSON.stringify(vw),
    );
    let [znotraj, zunaj] = await pike([
      [0.3, -0.3],
      [-2.7, -0.3],
    ]);
    assert.notEqual(znotraj, "0,0,0,0", "točka je na platnu");
    assert.equal(znotraj, zunaj, "ni navpičnega pasu nad intervalom");
    // kontrola: konca nista ničli krivulje (npr. 1 < x < 4 ob y = x), zato ostane pas (prej enako)
    await page.evaluate(() =>
      window.narisi(["y=x"], {
        intervals: [{ lo: 1, hi: 4, loClosed: false, hiClosed: false }],
      }),
    );
    assert.notEqual(await page.evaluate(() => window.v.hooks.oznaka), null);
    vw = await pogled();
    const ys = vw.ymin + 0.37 * (vw.ymax - vw.ymin);
    [znotraj, zunaj] = await pike([
      [2.3, ys],
      [Math.max(vw.xmin + 0.1, 0.3), ys],
    ]);
    assert.notEqual(znotraj, zunaj, "1 < x < 4: pas ostane");

    // kratek dotik krivulje (med pomikanjem strani s prstom) in povlek, ki konča na ničli (2, 0)
    // pravi dotik (CDP), da ima kazalec aktiven pointerId (setPointerCapture)
    const cdp = await ctx.newCDPSession(page);
    const prst = (type, [x, y]) =>
      cdp.send("Input.dispatchTouchEvent", {
        type,
        touchPoints: type === "touchEnd" ? [] : [{ x, y }],
      });
    const dotik = async (pot) => {
      const pts = await page.evaluate((pot) => {
        const r = window.v.canvas.getBoundingClientRect();
        return pot.map(([x, y]) => [
          r.left + window.v.X(x),
          r.top + window.v.Y(y),
        ]);
      }, pot);
      await prst("touchStart", pts[0]);
      for (const p of pts.slice(1)) {
        await prst("touchMove", p);
        await page.waitForTimeout(16);
      }
      await prst("touchEnd", pts.at(-1));
      await page.waitForTimeout(80);
      return page.evaluate(() => ({
        shown: window.v.shown.length,
        trace: !!window.v.trace,
        izbrana: !!window.v.selected,
      }));
    };
    const TAP = [[2.2, 2.2 ** 2 - 4]];
    const DO_NICLE = [
      [2.2, 2.2 ** 2 - 4],
      [2.15, 2.15 ** 2 - 4],
      [2.08, 2.08 ** 2 - 4],
      [2.0, 0],
    ];
    for (const [ime, pot] of [
      ["dotik", TAP],
      ["povlek do ničle", DO_NICLE],
    ]) {
      await page.evaluate(() => window.surovo(["y=x^(2) - 4"]));
      const prej = await dotik(pot);
      assert.ok(
        (prej.shown > 0 || prej.trace) && prej.izbrana,
        `kontrola (${ime}): brez pospravljanja ostane označena točka`,
      );
      await page.evaluate((iv) => window.narisi(["y=x^(2) - 4"], iv), IV);
      assert.deepEqual(
        await dotik(pot),
        { shown: 0, trace: false, izbrana: false },
        `${ime}: v skenerju po dvigu prsta ni označene točke ne izbrane krivulje`,
      );
    }
    // z miško (računalnik) klik na krivuljo pusti napis s koordinatami kot v kalkulatorju
    await page.evaluate((iv) => window.narisi(["y=x^(2) - 4"], iv), IV);
    const [mx, my] = await page.evaluate(() => {
      const r = window.v.canvas.getBoundingClientRect();
      return [r.left + window.v.X(2.2), r.top + window.v.Y(2.2 ** 2 - 4)];
    });
    await page.mouse.click(mx, my);
    await page.waitForTimeout(80);
    assert.ok(
      await page.evaluate(() => !!window.v.trace || window.v.shown.length > 0),
      "miška: napis ostane",
    );
    // osamljena točka x² + 2x + 1 ≤ 0: ostane krožec na osi (prejšnja oznaka)
    await page.evaluate(() =>
      window.narisi(["y=x^(2) + 2x + 1"], { intervals: [{ point: -1 }] }),
    );
    assert.notEqual(await page.evaluate(() => window.v.hooks.oznaka), null);
    assert.deepEqual(errors, []);
  },
);
