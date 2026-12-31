// AUDIT-365: simulaciji kvadratne enačbe in neenačbe zapišeta ničle točno (−2/3, √2) ali s približkom za »≈«,
// nikoli zaokroženega števila za »=« ali v intervalu.
import test, { before, after } from "node:test";
import assert from "node:assert/strict";
import { nicleKvadratne, kolicnik } from "../../public/sim/koreni-kvadratne.js";
import { playwright, serve, odpri, nastavi } from "../laboratorij/laboratorij-pomoc.js";

const blizu = (a, b) => Math.abs(a - b) < 1e-9 * Math.max(1, Math.abs(b));
// Vrednost natančnega zapisa: »−2/3«, »0,75«, »(1 − 2√17)/4«, »−√2«
const vrednost = (t) => {
  const js = t.replace(/−/g, "-").replace(/,/g, ".").replace(/(\d)√/g, "$1*√").replace(/√(\d+)/g, "Math.sqrt($1)");
  assert.match(js, /^[-+*/(). \dMathsqr]+$/);
  return Function(`return ${js}`)();
};
const vrednostTex = (t) => vrednost(t.replace(/\{,\}/g, ",").replace(/\\sqrt\{(\d+)\}/g, "√$1").replace(/^(-?)\\frac\{(.+)\}\{(\d+)\}$/, "$1($2)/$3"));

test("AUDIT-365: ničle so točne za vse nastavitve drsnikov", () => {
  let n = 0;
  for (let a = -3; a <= 3; a += 0.25) for (let b = -6; b <= 6; b += 0.5) for (let c = -6; c <= 6; c += 0.5) {
    if (!a) continue;
    const D = b * b - 4 * a * c, z = nicleKvadratne(a, b, c), ime = `${a}, ${b}, ${c}`;
    assert.equal(z.length, D < 0 ? 0 : D === 0 ? 1 : 2, ime);
    const prave = [(-b - Math.sqrt(D)) / (2 * a), (-b + Math.sqrt(D)) / (2 * a)].sort((x, y) => x - y);
    z.forEach((x, i) => {
      n++;
      assert.ok(blizu(x.v, prave[i]), ime);
      for (const [zapis, znak, val] of [[x.txt, " ≈ ", vrednost], [x.tex, " \\approx ", vrednostTex]]) {
        const [tocno, pribl] = zapis.split(znak);
        assert.ok(blizu(val(tocno), prave[i]), `${ime}: ${zapis}`);
        assert.equal(pribl !== undefined, tocno.includes("√") || tocno.includes("sqrt"), `${ime}: ${zapis}`);
        if (pribl) assert.ok(Math.abs(val(pribl) - prave[i]) <= 0.005 + 1e-9, `${ime}: ${zapis}`);
      }
    });
    assert.ok(blizu(vrednost(kolicnik(-b, a).txt), -b / a) && blizu(vrednost(kolicnik(c, a).txt), c / a), ime);
  }
  // Temenska oblika a(x − p)² + q
  for (let a = -3; a <= 3; a += 0.25) for (let q0 = -5; q0 <= 5; q0 += 0.5) for (let p = -4; p <= 4; p += 0.5) {
    if (!a) continue;
    const w = -q0 / a, z = nicleKvadratne(a, -2 * a * p, a * p * p + q0);
    assert.equal(z.length, w < 0 ? 0 : w === 0 ? 1 : 2);
    z.forEach((x, i) => assert.ok(blizu(vrednost(x.txt.split(" ≈ ")[0]), p + (i || w === 0 ? 1 : -1) * Math.sqrt(w)), `${a}, ${p}, ${q0}: ${x.txt}`));
  }
  assert.ok(n > 10000);
  const t = (...k) => nicleKvadratne(...k).map((x) => x.txt);
  assert.deepEqual(t(3, -1, -2), ["−2/3", "1"]);
  assert.deepEqual(t(1, 0, -2), ["−√2 ≈ −1,41", "√2 ≈ 1,41"]);
  assert.deepEqual(t(2, -1, -2), ["(1 − √17)/4 ≈ −0,78", "(1 + √17)/4 ≈ 1,28"]);
  assert.deepEqual(t(-1, 2, 1), ["1 − √2 ≈ −0,41", "1 + √2 ≈ 2,41"]);
  assert.deepEqual(t(2, -3, 0), ["0", "1,5"]);
  assert.equal(nicleKvadratne(3, 0, -1)[0].tex, "-\\frac{\\sqrt{3}}{3} \\approx -0{,}58");
});

let browser = null, server = null, ctx = null, base = "";
before(async () => {
  try {
    if (playwright) browser = await playwright.chromium.launch();
  } catch {}
  if (!browser) return;
  server = await serve();
  base = `http://127.0.0.1:${server.address().port}`;
  ctx = await browser.newContext({ locale: "sl-SI", viewport: { width: 390, height: 900 }, serviceWorkers: "block" });
});
after(async () => {
  await browser?.close();
  server?.close();
});
const sim = (preset, fn) => test(`AUDIT-365: ${preset} v brskalniku`, { timeout: 60000 }, async (t) => {
  if (!browser) return t.skip("Playwright/Chromium ni nameščen");
  const { p, errs } = await odpri(ctx, base, null);
  await p.evaluate((preset) => window.mount("graf", { preset }), preset);
  const daj = async (o) => {
    for (const [k, v] of Object.entries(o)) await nastavi(p, k, v);
    await p.evaluate(() => new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(r))));
    return p.evaluate(() => {
      const m = document.querySelector("#m").cloneNode(true);
      m.querySelectorAll(".katex-html").forEach((x) => x.remove());
      return m.textContent.replace(/\s+/g, " ");
    });
  };
  await fn(daj, p);
  assert.deepEqual(errs, []);
  await p.close();
});

sim("kvadratna", async (daj) => {
  assert.match(await daj({ a: 1, p: 0, q: -2 }), /Ničli: −√2 ≈ −1,41 in √2 ≈ 1,41\./);
  assert.match(await daj({ a: 3, p: 0, q: -3 }), /Ničli: −1 in 1\./);
  assert.match(await daj({ a: 0.25, p: 0.5, q: 0 }), /osjo y: \(0; 0,0625\)/);
});

sim("kvadratna-enacba", async (daj, p) => {
  const t = await daj({ a: 3, b: -1, c: -2 });
  assert.match(t, /\\frac\{2\}\{3\}/);
  assert.doesNotMatch(t, /0\{?,\}?67/, "−2/3 ni −0,67");
  assert.match(t, /−b\/a = 1\/3, x₁ · x₂ = c\/a = −2\/3/);
  const u = await daj({ a: 1, b: 0, c: -2 });
  assert.match(u, /x_1 = -\\sqrt\{2\} \\approx -1\{,\}41/);
  assert.ok(await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth), "nič ne sega čez rob telefona");
});

sim("kvadratna-neenacba", async (daj) => {
  assert.match(await daj({ a: 3, b: -1, c: -2 }), /x ∈ \(−∞, −2\/3\) ∪ \(1, ∞\)/);
  assert.match(await daj({ a: 1, b: 0, c: -2 }), /x ∈ \(−∞, x₁\) ∪ \(x₂, ∞\), kjer je x₁ = −√2 ≈ −1,41 in x₂ = √2 ≈ 1,41/);
  assert.match(await daj({ a: 2, b: -3, c: 0 }), /x ∈ \(−∞; 0\) ∪ \(1,5; ∞\)/);
  // Dvojna ničla: 2x² − 3x + 1,125 ni na drsniku; (x − 0,5)² z a = 2: 2x² − 2x + 0,5 > 0.
  assert.match(await daj({ a: 2, b: -2, c: 0.5 }), /x ∈ ℝ, x ≠ 0,5/);
  assert.match(await daj({ a: 3, b: -3, c: 0.5 }), /x₁ = \(3 − √3\)\/6 ≈ 0,21/);
});
