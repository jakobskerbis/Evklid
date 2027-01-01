// Najdbe ChatGPT (#539), j »Popravi vseh 16« 1. 1. 2027: AUDIT-409 (floor in ceil na decimalni meji), AUDIT-410
// (F(1; 1) pri p = 10⁻¹⁰⁰), AUDIT-413 (lažni pogoj po racionalizaciji), AUDIT-414 (kopiranje izgubi ≠),
// AUDIT-419 (vektorji z velikimi komponentami).
import test from "node:test";
import assert from "node:assert/strict";
import { analyze } from "../../public/graph/scisolve.js";
import { parseCommand, runCas } from "../../public/graph/cas.js";
import { texPlain } from "../../public/graph/sci.js";
import { V } from "../../public/graph/anacore.js";
import { fisherF } from "../../public/graph/probcore.js";

const vrednost = (t) => analyze(t, { comma: true }).value;
const cas = (t) => {
  const r = runCas(parseCommand(t), { comma: true });
  return `${r.resTex} | ${r.cond ?? ""}`;
};

test("AUDIT-409: celi del konstantnega izraza točno, brez epsilona", () => {
  assert.equal(vrednost("floor(0.3/0.1)"), 3);
  assert.equal(vrednost("ceil(0.1+0.2-0.3)"), 0);
  assert.equal(vrednost("floor(3-10^-16)"), 2);
  assert.equal(vrednost("floor((0.7+0.1)*10)"), 8);
  assert.equal(vrednost("frac(-2.7)"), -0.7);
  // kot prej
  assert.equal(vrednost("round(2.5)"), 3);
  assert.equal(vrednost("Int(-2.7)"), -2);
  assert.equal(vrednost("floor(π)"), 3); // π: računa se kot prej
  assert.equal(vrednost("floor(2^0.5)"), 1);
  assert.equal(vrednost("floor(1/0)"), Infinity);
  assert.equal(vrednost("floor(2.9999999999999996)"), 2); // vpisano število ostane, kot je
  // shranjena vrednost (1/3 v spremenljivki) ni točen decimalni zapis: računa se kot prej (pregled 1)
  assert.equal(analyze("limita(floor(3A)+x; x; 0)", { comma: true, vars: { A: 1 / 3 } }).value, 1);
  assert.equal(analyze("∫(floor(10B)·x; 0; 1)", { comma: true, vars: { B: 0.1 + 0.2 } }).value, 1.5);
  assert.ok(Math.abs(vrednost("frac((2/3)^700)") / 5.4465144605104e-124 - 1) < 1e-12);
  assert.equal(vrednost("frac(10^-310*5)"), 5e-310);
  for (const t of ["0.99999999999999999", "2.99999999999999999"]) assert.equal(vrednost(`frac(${t})`), 1 - 2 ** -53, t);
  assert.equal(vrednost("frac(-0.99999999999999999)"), -(1 - 2 ** -53));
});

test("AUDIT-410: F(1; 1) pri zelo majhni verjetnosti", () => {
  for (const p of [1e-100, 1e-150]) {
    const t = Math.tan((p * Math.PI) / 2) ** 2;
    assert.ok(Math.abs(fisherF(1, 1).inv(p) - t) <= 1e-12 * t, String(p));
  }
});

test("AUDIT-413: racionalizacija ne doda lažnega pogoja", () => {
  assert.equal(cas("poenostavi((sqrt(x)+1)/(sqrt(x)+1))"), "1 | x \\ge 0");
  assert.equal(cas("poenostavi((sqrt(x)+3)/(sqrt(x)+3)*x)"), "x | x \\ge 0");
  assert.equal(cas("poenostavi((abs(x)+2)/(abs(x)+2))"), "1 | ");
  assert.equal(cas("det([[(sqrt(x)+1)/(sqrt(x)+1); 0]; [0; 1]])"), "1 | x \\ge 0");
  // pogoj pri minusu ostane; imenovalec prikazanega rezultata tudi
  assert.equal(cas("poenostavi((sqrt(x)-1)/(sqrt(x)-1))"), "1 | x \\ge 0,\\; x \\ne 1");
  assert.equal(cas("poenostavi((cbrt(x)+1)/(cbrt(x)+1))"), "1 | x \\ne -1");
  assert.equal(cas("poenostavi(1/(sqrt(x)+1))"), "\\frac{\\sqrt{x} - 1}{x - 1} | x \\ne 1");
  assert.match(cas("inverz([[sqrt(x)+1; 0]; [0; 1]])"), /\| x \\ne 1$/);
});

test("AUDIT-414: kopiranje ohrani ≠ in ≤, ≥", () => {
  assert.equal(texPlain("x \\ne 0"), "x ≠ 0");
  assert.equal(texPlain("x \\neq 1,\\; y \\geq 0"), "x ≠ 1, y ≥ 0");
  assert.equal(texPlain("x \\le 1"), "x ≤ 1");
  assert.equal(texPlain("\\left(x\\right) \\lt 2"), "(x) < 2");
});

test("AUDIT-419: skalarni, vektorski in mešani produkt pri velikih komponentah", () => {
  assert.equal(V.dot([1e8, 1, 1e8], [1e8, 1, -1e8]), 1);
  const a = [1e8, 1e8 + 1, 0];
  const b = [1e8 + 1, 1e8 + 2, 0];
  assert.deepEqual(V.cross(a, b), [0, 0, -1]);
  assert.equal(V.triple(a, b, [0, 0, 1]), -1);
  // kot prej
  assert.equal(V.triple([1e200, 0, 0], [0, 1e200, 0], [0, 0, 1e-200]), 1e200);
  assert.equal(V.triple([Infinity, 0, 0], [0, 1, 0], [0, 0, 1]), Infinity);
  assert.equal(V.dot([1, 2, 3], [4, 5, 6]), 32);
  assert.deepEqual(V.cross([1, 2, 3], [4, 5, 6]), [-3, 6, -3]);
  assert.equal(V.triple([1, 2, 3], [4, 5, 6], [7, 8, 10]), -3);
});
