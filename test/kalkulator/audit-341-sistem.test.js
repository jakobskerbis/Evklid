// AUDIT-341 (P2, ChatGPT na #539, ponovljeno 30. 12. 2026): sistem linearnih enačb z velikimi števili. Koeficient je bil
// razlika f(e) − f(0), ki se ob velikem prostem členu utopi v zaokrožitvi; protislovje 10⁻¹⁰ je veljalo za šum.
import { test } from "node:test";
import assert from "node:assert/strict";
import { analyze } from "../../public/graph/scisolve.js";

const sistem = (s) => analyze(s, { comma: false });

test("AUDIT-341: velika števila v sistemu", () => {
  assert.deepEqual(sistem("0.001*x+y=1000000;0.001*x-y=0").values, [500000000, 500000]);
  assert.deepEqual(sistem("x+y=10000000000000;x-y=0").values, [5e12, 5e12]);
  assert.equal(sistem("x+y=2;x+y=2+1/10^10").none, true);
  assert.equal(sistem("x+y=10^12;x+y=10^12+1").none, true); // pregled: prag protislovja ne sme pojesti razlike 1
  assert.equal(sistem("2x+3y=10^12;4x+6y=2*10^12+1").none, true);
  assert.deepEqual(sistem("-0.45*x-0.6*y=9000018;280*x+90*y=-5600002700").values, [-20000000, -30]);
});

test("AUDIT-341: običajni sistemi kot prej", () => {
  assert.deepEqual(sistem("0.05x+0.03y=460;x+y=10000").values, [8000, 2000]);
  assert.equal(sistem("x+y=3;2x+2y=6").many, true);
  assert.equal(sistem("x+y=3;2x+2y=7").none, true);
  assert.equal(sistem("0.1x+0.2y=0.3;0.2x+0.4y=0.6").many, true);
  assert.equal(sistem("x/3+y/7=1;2x/3+2y/7=2").many, true);
  assert.deepEqual(sistem("x+y+z=6;x-y=0;2z=4").values, [2, 2, 2]);
  assert.equal(sistem("x^2+y=1;x-y=0").kind, "plot");
});
