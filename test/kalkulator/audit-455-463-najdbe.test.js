// Najdbe revizije 2. 1. 2027 (kalkulator, ostanki #1757): AUDIT-461 (pogoj pri potencah in ln produkta),
// 462 (numerične limite v 0 ob popolnem odštevanju), 463 (D in v le za cela števila).
import test from "node:test";
import assert from "node:assert/strict";
import { analyze } from "../../public/graph/scisolve.js";
import { parseCommand, runCas } from "../../public/graph/cas.js";
import { limit } from "../../public/graph/anacore.js";
import { parse, compile, calcText } from "../../public/graph/math.js";

const cas = (t) => {
  const r = runCas(parseCommand(t), { comma: true });
  return `${r.error ? "ERR" : r.resTex} | ${r.cond ?? ""}`;
};
const fn = (e) => {
  const g = compile(parse(calcText(e, { comma: false })));
  return (x) => g({ x });
};
const UNIJA = "x \\in \\left(-\\infty;\\,-1\\right] \\cup \\left[1;\\,\\infty\\right)";

test("AUDIT-461: pogoj pri potenci z ulomkom in pri ln produkta", () => {
  assert.equal(cas("poenostavi((x^2-1)^(1/2))"), "\\sqrt{x^{2} - 1} | ");
  assert.equal(cas("poenostavi((x^2-1)^(3/2))"), "x^{2}\\sqrt{x^{2} - 1} - \\sqrt{x^{2} - 1} | ");
  assert.equal(cas("poenostavi((x^2-1)^(1/2)*(x^2-1)^(1/2))"), `x^{2} - 1 | ${UNIJA}`);
  assert.equal(cas("poenostavi(ln(x^2-1))"), "\\ln\\left(x^{2} - 1\\right) | x \\in \\left(-\\infty;\\,-1\\right) \\cup \\left(1;\\,\\infty\\right)");
  assert.equal(cas("poenostavi(ln(x*y))"), "\\ln\\left(xy\\right) | xy > 0");
  assert.equal(cas("poenostavi(sqrt(1/(x*y))^2)"), "\\frac{1}{xy} | xy > 0");
  // (x²)^(1/2) = |x| (prej casUnverified), ((x − 1)²)^(1/4) = √|x − 1|
  assert.equal(cas("poenostavi((x^2)^(1/2))"), "\\left|x\\right| | ");
  assert.equal(cas("poenostavi(((x-1)^2)^(1/4))"), "\\sqrt{\\left|x - 1\\right|} | ");
  // kot prej: ln(x) + ln(x − 1) zahteva oba, ln(x² − 1) − ln(x − 1) = ln(x + 1) za x > 1
  assert.equal(cas("poenostavi(ln(x)+ln(x-1))"), "\\ln\\left(x\\left(x - 1\\right)\\right) | x > 0,\\; x > 1");
  assert.match(cas("poenostavi(ln(x^2-1)-ln(x-1))"), /^\\ln\\left\(x \+ 1\\right\) \| .*x > 1$/);
  assert.equal(cas("poenostavi(x^(1/2))"), "\\sqrt{x} | ");
  // pregled: razvij še uporabi pravilo za logaritem produkta; ln(xy) − ln x − ln y je 0, ne »−ln 1«
  assert.equal(cas("razvij(ln(x*y))"), "\\ln x + \\ln y | x, y > 0");
  assert.match(cas("poenostavi(ln(x*y)-ln(x)-ln(y))"), /^0 \|/);
  assert.match(cas("poenostavi(ln(x^2-1)-ln(x+1)-ln(x-1))"), /^0 \|/);
});

test("AUDIT-462: limite v 0 ob popolnem odštevanju", () => {
  assert.equal(limit(fn("(1-cos(x))/x^4"), 0), Infinity);
  assert.equal(limit(fn("x/(1-cos(x))"), 0), Infinity);
  assert.equal(limit(fn("x/(1-cos(x))"), 0, -1), -Infinity);
  assert.equal(limit(fn("(exp(x)-exp(-x)-2x)/x^3"), 0), 1 / 3);
  assert.equal(limit(fn("sqrt(x)"), 0), 0);
  assert.equal(limit(fn("(1-cos(x))/x^3"), 0, -1), -Infinity);
  // kot prej
  assert.equal(limit(fn("(1-cos(x))/x^2"), 0), 0.5);
  assert.equal(limit(fn("x*sin(6.39/x)"), 0) + 0, 0);
  assert.equal(limit(fn("round(100x)/x"), 0), 0);
  // pregled: tri enake točke niso šum (x·⌊1/x⌋ → 1)
  assert.equal(limit(fn("x*floor(1/x)"), 0, -1), 1);
  assert.equal(limit(fn("x*ceil(1/x)"), 0), 1);
  assert.equal(limit(fn("x*floor(3/x)"), 0, -1), 3);
  assert.equal(limit(fn("1/x"), 0), Infinity);
  assert.ok(Number.isNaN(limit(fn("sin(1/x)"), 0)));
});

test("AUDIT-463: D in v le za cela števila", () => {
  for (const t of ["gcd(-12,5)", "gcd(12,5;3)", "lcm(2,5)"]) assert.ok(Number.isNaN(analyze(t, { comma: true }).value), t);
  assert.equal(analyze("gcd(12;18)", { comma: true }).value, 6);
  assert.equal(analyze("lcm(-4;6)", { comma: true }).value, 12);
  assert.equal(analyze("gcd(0,1*30;12)", { comma: true }).value, 3);
  assert.equal(analyze("gcd(-12)", { comma: true }).value, 12);
});
