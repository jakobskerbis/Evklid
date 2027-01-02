// AUDIT-467 (revizija 2. 1. 2027): numerična limita v 0, kjer odštevanje Taylorjevega ostanka na mreži razpade v šum
// in za njim ostane le člen c/xⁿ. Prej je kalkulator vrnil točno ±∞, zdaj vrne »ni določeno« (NaN), ker se z mrežo
// ne loči prava limita od L + c/xⁿ. Prava razhajanja in prave limite ostanejo.
import test from "node:test";
import assert from "node:assert/strict";
import { limit } from "../../public/graph/anacore.js";
import { parse, compile, calcText } from "../../public/graph/math.js";

const fn = (e) => {
  const g = compile(parse(calcText(e, { comma: false })));
  return (x) => g({ x });
};
const lim = (e, s = 1) => limit(fn(e), 0, s);

test("AUDIT-467: Taylorjev ostanek v šumu ni ±∞", () => {
  for (const s of [1, -1]) {
    assert.ok(Number.isNaN(lim("(cos(x)-1+x^2/2)/x^4", s)), `cos /x⁴ ${s}`); // prava 1/24
    assert.ok(Number.isNaN(lim("(1-cos(x))/x^4-1/(2x^2)", s)), `1−cos ${s}`); // prava −1/24
    assert.ok(Number.isNaN(lim("(atan(x)-x+x^3/3)/x^5", s)), `atan /x⁵ ${s}`); // prava 1/5
    assert.ok(Number.isNaN(lim("(cos(x)-1+x^2/2-x^4/24)/x^6", s)), `cos /x⁶ ${s}`); // prava −1/720
  }
  assert.ok(Number.isNaN(lim("(sqrt(1+x)-1-x/2+x^2/8)/x^3", -1))); // prava 1/16
});

test("AUDIT-467: prava razhajanja in limite ostanejo", () => {
  assert.equal(lim("x^2+1e-12/x"), Infinity);
  assert.equal(lim("(1-cos(x))/x^4"), Infinity);
  assert.equal(lim("x/(1-cos(x))"), Infinity);
  assert.equal(lim("1/sqrt(x)+100"), Infinity);
  assert.equal(lim("1/x^2+1000"), Infinity);
  assert.equal(lim("1/(x-sin(x))"), Infinity);
  assert.equal(lim("sin(x)/x+1e-16/x^2"), Infinity);
  assert.equal(lim("ln(x)+10"), -Infinity);
  assert.equal(lim("x*sin(6.39/x)"), 0);
  assert.equal(lim("x*floor(1/x)"), 1);
  assert.equal(lim("(1-cos(x))/x^2"), 0.5);
});
