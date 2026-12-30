// AUDIT-379: skica Spin, »Vstavi pred izbranega«: kot na sredini krajšega loka, enak za +180° in −180° (ista smer).
import test from "node:test";
import assert from "node:assert/strict";
import { vmesniKot } from "../../public/skice-lekcij/veriga-analizatorjev/skica.js";

const razlika = (a, b) => Math.abs(((((a - b) % 360) + 540) % 360) - 180);

test("AUDIT-379: vmesni kot je na sredini in ni odvisen od zapisa smeri", () => {
  assert.equal(vmesniKot(90, 180), 135);
  assert.equal(vmesniKot(90, -180), 135);
  assert.equal(vmesniKot(0, 180), 90);
  assert.equal(vmesniKot(0, -180), 90);
  assert.equal(vmesniKot(0, -90), -45);
  assert.equal(Math.abs(vmesniKot(170, -170)), 180);
  for (let a = -180; a <= 180; a += 5) {
    for (let b = -180; b <= 180; b += 5) {
      const k = vmesniKot(a, b);
      assert.ok(k >= -180 && k <= 180 && k % 5 === 0, `${a}, ${b}: ${k}`);
      // enako oddaljen od obeh (zaokroženo na 5°) in ne dlje kot polovica razlike
      assert.ok(Math.abs(razlika(k, a) - razlika(k, b)) <= 5, `${a}, ${b}: ${k}`);
      assert.ok(razlika(k, a) <= razlika(a, b) / 2 + 2.5, `${a}, ${b}: ${k}`);
    }
    assert.equal(razlika(vmesniKot(a, 180), vmesniKot(a, -180)), 0, `${a}`);
  }
});
