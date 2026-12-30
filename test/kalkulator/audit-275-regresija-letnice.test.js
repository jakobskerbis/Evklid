// AUDIT-275 (P2, ChatGPT na #539, ponovljeno 23. 12. 2026, j kartica »Popravi vse«): regresija z letnicami na osi x.
// Polinomske normalne enačbe iz potenc surovih x (2020⁶ ~ 10²⁰) so izgubile vse števke: kubična skozi
// (x − 2018)³ je napovedala 129,5 namesto 343 (R² 0,886); eksponentna pri podvajanju z leti je dala a = 0 in ŷ = NaN.
import { test } from "node:test";
import assert from "node:assert/strict";
import {
  regression,
  regressionX,
  regressionTex,
} from "../../public/graph/model.js";

const leta = (a, b) => Array.from({ length: b - a + 1 }, (_, i) => a + i);
const blizu = (v, w, msg) =>
  assert.ok(
    Math.abs(v - w) <= 1e-7 * Math.max(1, Math.abs(w)),
    `${msg}: ${v} ≠ ${w}`,
  );

test("AUDIT-275: polinomska regresija z letnicami da pravo napoved in R² = 1", () => {
  for (const [model, xs, ys, x, y] of [
    ["cubic", leta(2020, 2025), [1, 2, 9, 28, 65, 126], 2026, 217],
    [
      "cubic",
      leta(2015, 2022),
      leta(2015, 2022).map((x) => (x - 2018) ** 3),
      2025,
      343,
    ],
    [
      "quad",
      leta(2015, 2022),
      leta(2015, 2022).map((x) => (x - 2018) ** 2),
      2025,
      49,
    ],
    ["quart", leta(2020, 2025), [1, 2, 17, 82, 257, 626], 2026, 1297],
    ["quad", [1e6, 1e6 + 1, 1e6 + 2, 1e6 + 3], [1, 2, 5, 10], 1e6 + 4, 17],
  ]) {
    const f = regression(xs, ys, model);
    blizu(f.fn(x), y, `${model} ŷ(${x})`);
    blizu(f.r2, 1, `${model} R²`);
  }
  // izpisani koeficienti so pravi: (x − 2018)³ = x³ − 6054x² + …
  const f = regression(
    leta(2015, 2022),
    leta(2015, 2022).map((x) => (x - 2018) ** 3),
    "cubic",
  );
  blizu(f.p[0], 1, "a");
  blizu(f.p[1], -6054, "b");
  // obratna napoved pri kvadratni: x̂ za y = 49 je 2011 in 2025
  const q = regression(
    leta(2015, 2022),
    leta(2015, 2022).map((x) => (x - 2018) ** 2),
    "quad",
  );
  const xh = regressionX(q, 49);
  blizu(xh[0], 2011, "x̂₁");
  blizu(xh[1], 2025, "x̂₂");
});

test("AUDIT-275: šum zaokroževanja ne pokvari x̂ in izpisa (pregled #1660)", () => {
  // premica s kvadratnim modelom: a = 0 (ne 10⁻¹⁵), x̂ ena sama prava vrednost
  for (const [xs, ys, y, x] of [
    [[2016, 2017, 2018, 2019], [3, 6, 9, 12], 4.5, 2016.5],
    [[2016, 2017, 2018, 2019, 2020, 2021], [1, 2, 3, 4, 5, 6], 1.5, 2016.5],
    [[1, 2, 3, 4], [2, 3, 4, 5], 2.5, 1.5],
  ]) {
    const f = regression(xs, ys, "quad");
    assert.equal(f.p[0], 0, `a pri ${xs[0]}`);
    const xh = regressionX(f, y);
    assert.equal(xh.length, 1);
    blizu(xh[0], x, "x̂");
  }
  // konstanten y: y = 7, brez x̂ za y = 8
  const k = regression([2010, 2005, 2006], [7, 7, 7], "quad");
  assert.equal(regressionTex(k), "y = 7");
  assert.deepEqual(regressionX(k, 8), []);
  assert.equal(
    regressionTex(
      regression(
        [1e6, 1e6 + 1, 1e6 + 2, 1e6 + 3, 1e6 + 4, 1e6 + 5],
        [7, 7, 7, 7, 7, 7],
        "quart",
      ),
    ),
    "y = 7",
  );
  // potenčna s konstantnim y in x = 0: R² = 1 (ne NaN iz 0·(−∞))
  assert.equal(regression([0, 1, 2, 3], [5, 5, 5, 5], "pow").r2, 1);
  // skoraj singularno v sredinski obliki (1…6 in 300): prilagoditev kot prej, ne »ni mogoče« (pregled 2)
  const xs3 = [1, 2, 3, 4, 5, 6, 300];
  const z = regression(
    xs3,
    xs3.map((x) => (x * x) / 10 + 1),
    "quart",
  );
  assert.ok(Math.abs(z.fn(7) - 5.9) < 1e-4, `ŷ(7) = ${z.fn(7)}`); // enako kot main (ne boljše)
  // velik y z majhnim naklonom: naklon ostane
  const xs = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  const l = regression(
    xs,
    xs.map((x) => 1e13 + x),
    "lin",
  );
  assert.equal(regressionTex(l), "y = x+10000000000000");
  blizu(regressionX(l, 1e13 + 5)[0], 5, "x̂");
});

test("AUDIT-275: eksponentna in potenčna z letnicami (a zunaj obsega števil)", () => {
  const xs = leta(2015, 2025);
  for (const model of ["exp", "expe"]) {
    const f = regression(
      xs,
      xs.map((x) => 2 ** (x - 2015)),
      model,
    );
    blizu(f.fn(2025), 1024, `${model} ŷ`);
    blizu(f.r2, 1, `${model} R²`);
    blizu(regressionX(f, 1024)[0], 2025, `${model} x̂`);
    // a = 2^−2015 ≈ 2,658·10^−607 se izpiše, ne kot 0
    assert.match(regressionTex(f), /^y = 2\{,\}658\\cdot 10\^\{-607\}/, model);
  }
  const p = regression(
    leta(1990, 2000),
    leta(1990, 2000).map((x) => 3 * (x / 1990) ** 200),
    "pow",
  );
  blizu(p.fn(2000), 3 * (2000 / 1990) ** 200, "pow ŷ");
  blizu(p.r2, 1, "pow R²");
});

test("AUDIT-275: običajni podatki ostanejo enaki", () => {
  const f = regression([0, 1, 2, 3, 4], [1, 0, 3, 10, 30], "cubic");
  blizu(f.fn(5), 64.8, "ŷ(5)");
  assert.equal(
    regressionTex(f),
    "y = 0{,}75x^{3}-1{,}214x^{2}+0{,}1071x+0{,}8714",
  );
  const e = regression([0, 1, 2, 3], [3, 6, 12, 24], "exp");
  assert.equal(regressionTex(e), "y = 3\\cdot 2^{x}");
  assert.equal(e.lnA, undefined);
  // x = 10⁻⁶: šum zaokroževanja v x⁴ se ne izpiše
  const m = regression(
    [1e-6, 2e-6, 3e-6, 4e-6, 5e-6, 6e-6],
    [1, 3, 2, 5, 4, 6],
    "quart",
  );
  assert.equal(m.p[0], 0);
  blizu(m.fn(7e-6), 8, "ŷ");
});
