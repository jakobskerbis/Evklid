// AUDIT-323 ostanek (ChatGPT, komentar 8209694030 na #539): znanstveni kalkulator je odvod v točki še presojal s
// starim derivCheck (stalni korak, toleranca 10⁻³), graf in Orodja pa z odvodVTocki. Zdaj vse tri poti enako.
import { test } from "node:test";
import assert from "node:assert/strict";
import { evaluate } from "../../public/graph/scicore.js";

const odvod = (s) => {
  const r = evaluate(s, { comma: false });
  return r?.error ? r.error.code : r.value;
};

test("AUDIT-323: znanstveni kalkulator kot graf (vogal, velik odmik, blizu 0)", () => {
  assert.equal(odvod("d/dx(abs(x)/2000; 0)"), "noDeriv");
  assert.equal(odvod("d/dx(0.0001*abs(x); 0)"), "noDeriv");
  assert.equal(odvod("d/dx(x+10^12; 0)"), 1);
  assert.ok(Math.abs(odvod("d/dx(sqrt(x); 10^-10)") - 50000) < 1e-6);
  // kot prej
  assert.equal(odvod("d/dx(x^2; 3)"), 6);
  assert.equal(odvod("d/dx(ln(x); 10^-6)"), 1000000);
  assert.equal(odvod("d/dx(abs(x); 0)"), "noDeriv");
  assert.equal(odvod("d/dx(floor(x); 0)"), "noDeriv");
  assert.equal(odvod("d/dx(1/x; 0)"), "noDerivDomain");
  const r = evaluate("d/dx(abs(x-1)+x; 1)", { comma: false });
  assert.deepEqual([r.error.code, r.error.info.left, r.error.info.right], ["noDeriv", 0, 2]); // enostranska odvoda v sporočilu
});
