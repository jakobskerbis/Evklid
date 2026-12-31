// Najdbe ChatGPT (#539), 31. 12. 2026: AUDIT-393 (Vadnica: »6/2+1« prebran kot količnik 6/2 z enoto »+1«),
// AUDIT-391 in 395 (izpis rešitve: 10¹² + 0,5 kot ≈ 1·10¹², 10⁻¹⁰ kot 0), AUDIT-397 (dotik premice in krožnice:
// 2–6 točk namesto ene), AUDIT-399 (log₅x + log₅(x − 624) = 4 v RAD brez rešitve, v DEG z njo).
import test from "node:test";
import assert from "node:assert/strict";
import { checkAnswer } from "../../server/practice/check.js";
import * as MATH from "../../public/graph/math.js";
import { analyze, systemTex, solutionTex } from "../../public/graph/scisolve.js";
import { graphPlan } from "../../public/graph/v-graf.js";

const sodba = (a, v) => {
  const r = checkAnswer({ type: "number", ...a }, v, { math: MATH });
  return r.kind === "wrong" ? `wrong:${r.mistake?.code ?? ""}` : r.code ? `${r.kind}:${r.code}` : r.kind;
};

test("AUDIT-393: račun za imenovalcem ni enota količnika", () => {
  for (const dot of [false, true]) {
    // pravilna vrednost: »izračunaj do konca« (ne šteje kot poskus); prej pri 4 napačen poskus
    for (const [v, e] of [["6/2+1", 4], ["6/2-1", 2], ["6/2^2", 1.5], ["6/2*4", 12], ["6/2·4", 12], ["6/2 + 1", 4], ["1/2²", 0.25]])
      assert.equal(sodba({ value: e, dot }, v), "format:chk.calcFully", `${v} = ${e}`);
    // napačna vrednost: prej »Količnik je zapisan pravilno« (6/2 = 3)
    for (const v of ["6/2+1", "6/2-1", "6/2^2", "6/2*4"]) assert.equal(sodba({ value: 3, dot }, v), "wrong:chk.expression", v);
  }
  // količnik in količnik z enoto ostaneta kot prej
  assert.equal(sodba({ value: 3 }, "6/2"), "format:chk.quotient");
  assert.equal(sodba({ value: 0.75, unit: "m" }, "3/4 m"), "format:chk.quotient");
  assert.equal(sodba({ value: 0.75, unit: "m²" }, "3/4 m²"), "format:chk.quotient");
  assert.equal(sodba({ value: 3, unit: "%" }, "6/2 %"), "format:chk.quotient");
  // »:« kot »/« (pregled): prej napačen poskus pri pravi vrednosti
  assert.equal(sodba({ value: 4 }, "6:2+1"), "format:chk.calcFully");
  assert.equal(sodba({ value: 5 }, "6 : 2 + 1"), "wrong:chk.expression");
  // brez modula math (ustno) kot prej
  assert.equal(checkAnswer({ type: "number", value: 4 }, "6/2+1", {}).kind, "wrong");
});

const sistem = (t) => {
  const r = analyze(t, { comma: true });
  return [r.values.map((v) => v + 0), systemTex(r, true)];
};
const enacba = (t, env = {}) => solutionTex(analyze(t, { comma: true, ...env }), true);

test("AUDIT-391: velika necela rešitev ni zaokrožena ne v sistemu ne v približku", () => {
  assert.deepEqual(sistem("2x=2000000000001;y=1"), [[1000000000000.5, 1], "x = 1000000000000{,}5,\\quad y = 1"]);
  assert.deepEqual(sistem("x=1000000000000.5;y=1"), [[1000000000000.5, 1], "x = 1000000000000{,}5,\\quad y = 1"]);
  assert.equal(sistem("x=1000000000.0005;y=1")[1], "x = 1000000000{,}0005,\\quad y = 1");
  // približek ob točnem ulomku: 2000000001/2 ≈ 1000000000,5 (prej ≈ 1000000001)
  assert.equal(enacba("2*x=2000000001"), "x = \\frac{2000000001}{2} \\approx 1000000000{,}5");
  assert.equal(enacba("4x=4000000001"), "x = \\frac{4000000001}{4} \\approx 1000000000{,}25");
  assert.equal(enacba("2x = 2000000000001"), "x = 1000000000000{,}5");
  // kot prej: šum zaokrožitve da celo število, 1/3 na 6 decimalk
  assert.equal(enacba("3x=1"), "x = \\frac{1}{3} \\approx 0{,}333333");
  assert.equal(sistem("-0.263*x*10+(-2.67/7)*y*7=-8009.84;6.2*x+0.13*y=414.28")[1], "x = 4,\\quad y = 2996");
  assert.equal(sistem("0.1x+0.2y=0.3;x-y=0")[1], "x = 1,\\quad y = 1");
});

test("AUDIT-395: majhna neničelna rešitev sistema ni 0", () => {
  assert.equal(sistem("x+y=0.0000000001;y=0")[1], "x = 1\\cdot 10^{-10},\\quad y = 0");
  // šum ostane 0
  assert.equal(sistem("x-y=0.1+0.2-0.3;y=0")[1], "x = 0,\\quad y = 0");
  assert.equal(sistem("x+y=0.0000000000001;y=0")[1], "x = 0,\\quad y = 0");
  // ob veliki drugi neznanki je tak x šum (pregled)
  assert.equal(sistem("8/7*x+5.8e-2*y=5.8e-2*(9000000);1e11*x+y=9000000")[1], "x = 0,\\quad y = 9000000");
});

const tocke = (t) => {
  const it = graphPlan(t, { comma: true })?.items?.find((i) => /^\[?\(.*;/.test(i.text ?? ""));
  return it?.text ?? "";
};

test("AUDIT-397: dotik premice in krivulje je ena točka", () => {
  assert.equal(tocke("(x+1)^2+(y-3)^2=9;x-2=0"), "(2; 3)");
  assert.equal(tocke("x^2+y^2=2;x+y=2"), "(1; 1)");
  assert.equal(tocke("y=x^2;y=2x-1"), "(1; 1)");
  assert.equal(tocke("x^2+y^2=4;y=x^2-2"), "[(-1,73205080757; 1); (0; -2); (1,73205080757; 1)]");
  // dve presečišči ostaneta dve, bližnji presečišči se ne združita in ne premakneta na drugo rešitev
  assert.equal(tocke("x^2+y^2=25;x-y=1"), "[(-3; -4); (4; 3)]");
  assert.equal(tocke("y=x^2;y=0.00000001"), "[(-0,0001; 1·10^(-8)); (0,0001; 1·10^(-8))]");
  assert.equal(tocke("y=-2;y=-3x^2-1x-2"), "[(-0,333333333333; -2); (0; -2)]");
  // pregled: ločeni bližnji presečišči ostaneta dve; dotik z iracionalno točko le z zanesljivimi mesti
  assert.equal(tocke("y=(x-3)^2+2;y=2.000000001"), "[(2,99996837722; 2,000000001); (3,00003162278; 2,000000001)]");
  assert.equal(tocke("y=x^2;y=0.0000000001"), "[(-0,00001; 1·10^(-10)); (0,00001; 1·10^(-10))]");
  assert.equal(tocke("x^2+y^2=1;x=0.9999999999"), "[(0,9999999999; -0,00001414213541); (0,9999999999; 0,00001414213915)]");
  assert.equal(tocke("y=x^2;y=2*sqrt(3)*x-3"), "(1,73205; 3)");
});

test("AUDIT-399: logaritemska enačba z rešitvijo daleč od 0 tudi v RAD", () => {
  for (const deg of [false, true]) {
    assert.equal(enacba("log_5(x)+log_5(x-624)=4", { deg }), "x = 625");
    assert.equal(enacba("log_10(x)+log_10(x-498)=3", { deg }), "x = 500");
  }
  const [x] = analyze("ln(x-790)=1", { comma: true }).roots;
  assert.ok(Math.abs(x - (790 + Math.E)) < 1e-9, String(x));
  assert.equal(analyze("log(x^2-160801)=1", { comma: true }).roots.length, 2);
});
