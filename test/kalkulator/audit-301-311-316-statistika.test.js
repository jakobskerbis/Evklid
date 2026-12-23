// AUDIT-301 (P3, statistika, matrike, preglednica, finance), AUDIT-311 (P2, χ² prileganja) in AUDIT-316 (P3, normalna
// daleč od sredine); ChatGPT na #539, ponovljeno 23. 12. 2026, j kartici »Popravi vse« in »Popravi vseh 9«.
// Pričakovane vrednosti iz mpmath (40 mest).
import { test } from "node:test";
import assert from "node:assert/strict";
import {
  normal,
  binomial,
  poisson,
  hypergeometric,
  geometric,
  fisherF,
  chi2,
  probability,
} from "../../public/graph/probcore.js";
import { fTest2, chiGof, irr } from "../../public/graph/testcore.js";
import { stats, M } from "../../public/graph/toolscore.js";
import { evaluate } from "../../public/graph/scicore.js";
import { evalSheet } from "../../public/graph/sheetcore.js";
import { analyze } from "../../public/graph/scisolve.js";

const rel = (v, w, msg, tol = 1e-6) =>
  assert.ok(Math.abs(v - w) <= tol * Math.abs(w), `${msg}: ${v} ≠ ${w}`);

test("AUDIT-316: normalna porazdelitev v repu ni 0", () => {
  const Z = normal(0, 1);
  rel(probability(Z, "ge", 9), 1.1285884059538406e-19, "P(Z ≥ 9)");
  rel(probability(Z, "le", -9), 1.1285884059538406e-19, "P(Z ≤ −9)");
  rel(probability(Z, "gt", 8), 6.220960574271785e-16, "P(Z > 8)");
  rel(probability(Z, "between", 8, 9), 6.21983198586583e-16, "P(8 ≤ Z ≤ 9)");
  rel(
    probability(Z, "between", -1, 1),
    0.6826894921370859,
    "P(−1 ≤ Z ≤ 1)",
    1e-12,
  );
});

test("AUDIT-301: diskretne porazdelitve v repu (binomska, hipergeometrijska, Poissonova, geometrijska)", () => {
  const B = binomial(60, 0.5);
  for (const [k, a, b] of [
    ["le", 0],
    ["ge", 60],
    ["between", 0, 0],
  ])
    rel(probability(B, k, a, b), 2 ** -60, `Bin(60; 0,5) ${k}`);
  rel(probability(binomial(18, 0.9), "le", 0), 1e-18, "Bin(18; 0,9) X ≤ 0");
  rel(
    probability(binomial(20, 0.3), "between", 3, 8),
    0.8511854048245529,
    "Bin(20; 0,3) 3–8",
    1e-10,
  );
  assert.equal(
    probability(hypergeometric(100000, 1, 50000), "ge", 2),
    0,
    "nemogoče: K = 1, X ≥ 2",
  );
  assert.equal(
    probability(hypergeometric(90000, 7, 9), "ge", 8),
    0,
    "nemogoče: X ≥ 8 pri K = 7",
  );
  rel(
    probability(hypergeometric(90000, 7, 9), "ge", 7),
    3.79434493426695e-30,
    "X ≥ 7",
  );
  assert.equal(probability(hypergeometric(52, 4, 5), "ge", 5), 0, "5 asov");
  rel(
    probability(poisson(100000), "le", 99999),
    0.4995794778896348,
    "Poisson λ = 10⁵, X ≤ 99 999",
    1e-9,
  );
  rel(
    probability(poisson(100000), "between", 99999, 99999),
    0.00126157,
    "P(X = 99 999)",
    1e-5,
  );
  rel(
    probability(poisson(100000), "ge", 100500),
    0.0571941761081026,
    "X ≥ 100 500",
    1e-9,
  );
  rel(
    probability(geometric(0.5), "ge", 200),
    1.244603055572228e-60,
    "geometrijska X ≥ 200",
  );
});

test("AUDIT-301: F-test in Fisherjevi kvantili", () => {
  rel(
    fTest2({ s: 30, n: 3 }, { s: 1, n: 21 }, "gt", 1e-21).p,
    91 ** -10,
    "F-test >",
  );
  rel(
    fTest2({ s: 1, n: 21 }, { s: 30, n: 3 }, "lt", 1e-21).p,
    91 ** -10,
    "F-test <",
  );
  assert.equal(
    fTest2({ s: 30, n: 3 }, { s: 1, n: 21 }, "gt", 1e-21).reject,
    false,
    "pri α = 10⁻²¹ ne zavrnemo",
  );
  rel(fisherF(1, 1).inv(0.999), 405284.0679028489, "F(1; 1) 99,9 %", 1e-8);
  rel(fisherF(1, 1).inv(0.9995), 1621138.2719, "F(1; 1) 99,95 %", 1e-7);
  rel(fisherF(1, 1).inv(0.975), 647.789, "F(1; 1) 97,5 %", 1e-6);
  rel(
    probability(chi2(1), "ge", 50),
    1.537459794428035e-12,
    "χ²(1) ≥ 50",
    1e-9,
  );
});

test("AUDIT-311: χ² prileganja ne zamenja napačnih pričakovanih frekvenc z enakimi", () => {
  assert.equal(chiGof([40, 60], [40]), null, "ena vrednost namesto dveh");
  assert.equal(
    chiGof([40, 60], [40, 60, 10]),
    null,
    "tri vrednosti namesto dveh",
  );
  const r = chiGof([40, 60], [4, 6]);
  assert.deepEqual(
    r.vsota,
    { opazene: 100, pricakovane: 10 },
    "vsoti se ne ujemata: opozorilo",
  );
  assert.equal(chiGof([40, 60], [50, 50]).vsota, undefined);
  rel(chiGof([40, 60], null).p, 0.04550026389635842, "prazno = enake", 1e-9);
});

test("AUDIT-301: varianca, IRR, preglednica", () => {
  assert.equal(stats([4503599627370496, 4503599627370497]).varP, 0.25);
  assert.equal(
    evaluate("stdevp([4503599627370496; 4503599627370497])", {}).value,
    0.5,
  );
  rel(
    irr([-1000000, 2203000, -1213302]),
    10.1,
    "IRR, dve ničli 0,1 % narazen",
    1e-9,
  );
  rel(irr([-1000, 2]), -99.8, "IRR pod −99,9 %", 1e-12);
  rel(irr([-1000, 300, 400, 500]), 8.896339469335, "IRR običajen", 1e-10);
  assert.equal(irr([-1000, -5]), null);
  const r = evalSheet({
    A1: "12",
    A3: "0",
    B1: "=mean(A1;A2;A3)",
    B2: "=count(A1;A2;A3)",
    B3: "=min(A1;A2)",
    B4: "=A2+1",
    B5: "=mean(A1:A3)",
  });
  assert.deepEqual([r.B1.v, r.B2.v, r.B3.v, r.B4.v, r.B5.v], [6, 2, 12, 1, 6]);
});

test("AUDIT-301: matrike in sistemi z zelo majhnimi ali velikimi števili", () => {
  rel(
    M.det([
      [1e-7, 0],
      [0, 1e-7],
    ]),
    1e-14,
    "det(10⁻⁷·I)",
  );
  rel(
    M.det([
      [1e-5, 2e-6],
      [3e-6, 1e-6],
    ]),
    4e-12,
    "det",
  );
  assert.deepEqual(
    M.inverse([
      [1e13, 0],
      [0, 1e13],
    ]),
    [
      [1e-13, 0],
      [0, 1e-13],
    ],
  );
  rel(
    M.charPoly([
      [1e-7, 0],
      [0, 1e-7],
    ])[2],
    1e-14,
    "konstanta karakterističnega polinoma",
  );
  assert.deepEqual(
    M.solve(
      [
        [1e-13, 0],
        [0, 1e-13],
      ],
      [1e-13, 2e-13],
    ),
    { x: [1, 2] },
  );
  assert.equal(
    M.det([
      [1, 2, 3],
      [4, 5, 6],
      [7, 8, 9],
    ]),
    0,
  );
  assert.deepEqual(
    M.solve(
      [
        [1, 2],
        [2, 4],
      ],
      [3, 7],
    ),
    { none: true },
  );
  assert.deepEqual(
    analyze("10^-9 x + 10^-9 y = 3·10^-9; 10^-9 x - 10^-9 y = 10^-9", {})
      .values,
    [2, 1],
  );
  assert.equal(analyze("x + y = 1; x + y = 2", {}).none, true);
});
