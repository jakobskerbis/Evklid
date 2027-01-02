// Najdbe revizije, j »Popravi vseh 34« 2. 1. 2027 (kalkulator): AUDIT-420 (zelo majhna števila kot »0«), 423 (pogoj
// korena iz več faktorjev), 424 (inverz z lažnim x ≠ 1), 429 (D in v enega negativnega števila), 435 (limita ob
// odštevanju skoraj enakih števil), 442 (»Koliko litrov«), 444 (vsota v statistiki), 453 (normalna pri 10³⁰⁸).
import test from "node:test";
import assert from "node:assert/strict";
import { analyze, numberTex } from "../../public/graph/scisolve.js";
import { parseCommand, runCas } from "../../public/graph/cas.js";
import { limit } from "../../public/graph/anacore.js";
import { stats } from "../../public/graph/toolscore.js";
import { normal } from "../../public/graph/probcore.js";
import { parse, compile, calcText } from "../../public/graph/math.js";
import * as math from "../../public/graph/math.js";
import { checkAnswer, unitRequired } from "../../server/practice/check.js";

const cas = (t) => {
  const r = runCas(parseCommand(t), { comma: true });
  return `${r.resTex} | ${r.cond ?? ""}`;
};
const fn = (e) => {
  const g = compile(parse(calcText(e, { comma: false })));
  return (x) => g({ x });
};

test("AUDIT-420: zelo majhno število ni »0«", () => {
  assert.equal(numberTex(1e-10), "1\\cdot 10^{-10}");
  assert.equal(numberTex(1e-21), "1\\cdot 10^{-21}");
  assert.equal(numberTex(-1e-10), "-1\\cdot 10^{-10}");
  assert.equal(numberTex(analyze("0.0000000001", { comma: true }).value), "1\\cdot 10^{-10}");
  // kot prej
  assert.equal(numberTex(1e-7), "1\\cdot 10^{-7}");
  assert.equal(numberTex(0), "0");
  assert.equal(numberTex(0.5), "\\frac{1}{2} \\approx 0{,}5");
  assert.equal(numberTex(2.0000000001), "2");
});

test("AUDIT-423: pogoj korena iz več faktorjev", () => {
  assert.equal(cas("poenostavi(sqrt(x^2-1))"), "\\sqrt{x^{2} - 1} | ");
  assert.equal(cas("poenostavi(sqrt(x^2-1)^2)"), "x^{2} - 1 | x \\in \\left(-\\infty;\\,-1\\right] \\cup \\left[1;\\,\\infty\\right)");
  assert.equal(cas("poenostavi((sqrt(1-x^2)+x)/(sqrt(1-x^2)+x))"), "1 | -1 \\le x \\le 1,\\; 2x^{2} - 1 \\ne 0");
  assert.equal(cas("poenostavi((sqrt(x^2-1)+1)/(sqrt(x^2-1)+1))"), "1 | x \\in \\left(-\\infty;\\,-1\\right] \\cup \\left[1;\\,\\infty\\right)");
  // dva korena v vnosu: oba morata biti definirana (kot prej)
  assert.equal(cas("poenostavi(sqrt(x)*sqrt(x-1))"), "\\sqrt{x\\left(x - 1\\right)} | x \\ge 0,\\; x \\ge 1");
  // imenovalec pod korenom ostane strogo > 0: x = 1 ni dovoljen (pregled)
  assert.equal(cas("poenostavi(sqrt(x/(x-1))^2)"), "\\frac{x}{x - 1} | x \\in \\left(-\\infty;\\,0\\right] \\cup \\left(1;\\,\\infty\\right)");
  assert.equal(cas("poenostavi(sqrt((x+1)/(1-x))^2)").split(" | ")[1], "-1 \\le x < 1");
  assert.equal(cas("poenostavi(sqrt((1-x)/(1+x))^2)").split(" | ")[1], "-1 < x \\le 1");
  assert.match(cas("poenostavi(sqrt(1/(x^2-1))^2)"), /\\left\(-\\infty;\\,-1\\right\) \\cup \\left\(1;/);
});

test("AUDIT-424: inverz brez lažnega pogoja", () => {
  assert.equal(cas("inverz([[1/(sqrt(x)+1);0];[0;1]])"), "\\begin{pmatrix}\\sqrt{x} + 1 & 0 \\\\ 0 & 1\\end{pmatrix} | ");
  // pravi pogoji ostanejo
  assert.match(cas("inverz([[1/(sqrt(x)-1);0];[0;1]])"), /\| x \\ne 1$/);
  assert.match(cas("inverz([[sqrt(x)+1;0];[0;1]])"), /\| x \\ne 1$/);
  assert.match(cas("inverz([[x;1];[1;x]])"), /\| x \\ne -1,\\; x \\ne 1$/);
});

test("AUDIT-429: D in v enega negativnega števila", () => {
  for (const t of ["gcd(-12)", "lcm(-12)"]) assert.equal(analyze(t, { comma: true }).value, 12, t);
  assert.equal(analyze("gcd(-12;18)", { comma: true }).value, 6);
  assert.equal(analyze("lcm(-4;6)", { comma: true }).value, 12);
});

test("AUDIT-435: limita ob odštevanju skoraj enakih števil", () => {
  assert.equal(limit(fn("(1-cos(x))/x^2"), 0), 0.5);
  assert.equal(limit(fn("(1-cos(3x))/x^2"), 0, -1), 4.5);
  assert.equal(limit(fn("(1-cos(3x))/x^2"), 0, 1), 4.5);
  assert.equal(limit(fn("(sin(x)-x)/x^3"), 0), -1 / 6);
  // kot prej
  assert.equal(limit(fn("sin(x)/x"), 0), 1);
  assert.equal(limit(fn("1/x"), 0), Infinity);
  assert.equal(limit(fn("ln(x)"), 0), -Infinity);
  assert.ok(Number.isNaN(limit(fn("sin(1/x)"), 0)));
  assert.equal(limit(fn("(x^2-1)/(x-1)"), 1), 2);
  // pregled: napaka ~ h po odrezu, nihanje brez šuma, pozno razhajanje
  assert.equal(limit(fn("(exp(x)-1-x)/x^2"), 0), 0.5);
  assert.equal(limit(fn("(ln(1+x)-x)/x^2"), 0), -0.5);
  assert.equal(limit(fn("x*sin(6.39/x)"), 0) + 0, 0);
  assert.equal(limit(fn("x*sin(6.39/x)"), 0, -1) + 0, 0);
  assert.equal(limit(fn("x^2+1e-12/x"), 0), Infinity);
  // po dodatnem Richardsonovem koraku ni ulomka z velikim imenovalcem: 9,958295 ni 239/24
  assert.ok(Math.abs(limit(fn("(exp(x)-1-x)/x^2*19.91658961"), 0) - 9.958294805) < 1e-4);
  assert.notEqual(limit(fn("(exp(x)-1-x)/x^2*7.809541251"), 0), 82 / 21);
  assert.equal(limit(fn("sin(x)/x+1e-16/x^2"), 0), Infinity);
});

test("AUDIT-442: »Koliko litrov« zahteva litre", () => {
  assert.equal(unitRequired("Koliko litrov vode drži akvarij?", "L"), true);
  assert.equal(unitRequired("Koliko kilometrov je prevozil?", "km"), true);
  assert.equal(unitRequired("Izrazi v gramih.", "g"), true);
  assert.equal(unitRequired("Cena je 1,20 € na kilometer. Koliko je plačal?", "km"), false);
  // »v litru« je »na liter«, ne enota odgovora (pregled)
  assert.equal(unitRequired("Raztopina ima 5 g sladkorja v litru. Koliko raztopine potrebujemo za 12 g sladkorja?", "L"), false);
  assert.equal(unitRequired("Koliko stane v metru ograje?", "cm"), false);
  assert.equal(unitRequired("Rezultat zapiši v metrskih enotah.", "m"), false);
  assert.equal(unitRequired("V metrih izrazi višino.", "m"), true);
  assert.equal(unitRequired("How many grams are left?", "g"), true);
  const a = { type: "number", value: 100, unit: "L", tolerance: 0.001 };
  const r = checkAnswer(a, "100000 cm³", { convert: true, text: "Koliko litrov vode drži akvarij?", math });
  assert.equal(r.kind, "unit");
  assert.equal(checkAnswer(a, "100 L", { convert: true, text: "Koliko litrov vode drži akvarij?", math }).kind, "correct");
});

test("AUDIT-444: vsota neodvisna od vrstnega reda", () => {
  for (const xs of [[9007199254740991, 6, -9007199254740991], [6, 9007199254740991, -9007199254740991]]) assert.equal(stats(xs).sum, 6);
  assert.equal(stats([1, 2, 3]).sum, 6);
  assert.equal(stats([1e308, 1e308, -1e308]).sum, 1e308); // preliv vmesne vsote (pregled)
  assert.equal(stats([1e308, 1e308]).sum, Infinity);
});

test("AUDIT-453: normalna porazdelitev pri 10³⁰⁸", () => {
  const n = normal(-1e308, 1e308);
  assert.ok(Math.abs(n.cdf(1e308) - 0.9772498680518208) < 1e-12);
  assert.ok(Math.abs(n.sf(1e308) - 0.02275013194817916) < 1e-12);
  assert.ok(Math.abs(n.pdf(1e308) * 1e308 - 0.05399096651318806) < 1e-12);
  // kot prej
  assert.equal(normal(0, 1).cdf(1.96), 0.9750021048517796);
  assert.equal(normal(5, 2).inv(0.5), 5);
});
