// AUDIT-264 (pregled #1598, 22. 12. 2026): v Vadnici je bil »10⁴« pri rezultatu 10 000 »napačno, 1000-krat premajhen«
// (MATH_TAIL je poznal le ² in ³, zato je bil »⁴« prebran kot enota števila 10; napačen poskus). Zdaj je vsaka potenca
// z nadpisanim eksponentom potenca kot »10^4«: prava vrednost je »izračunaj do konca« (format, ne poskus), napačna pa
// napaka brez namiga o velikostnem redu. Enako na strežniku (math) in na telefonu (brez math), kjer je bil prej
// napačen poskus tudi »10^4«. Znanstveni zapis »1·10⁴« ostane pravilen.
import { test } from "node:test";
import assert from "node:assert/strict";
import { checkAnswer } from "../../server/practice/check.js";
import * as MATH from "../../public/graph/math.js";

const POTI = { vadnica: { convert: true, math: MATH }, telefon: { convert: true } };
const sodba = (pot, ans, vnos, text = "Izračunaj.") => {
  const r = checkAnswer(ans, vnos, { ...POTI[pot], text });
  return r.kind === "correct" || r.kind === "wrong" ? r.kind : `${r.kind}:${r.code}`;
};
const CALC = "format:chk.calcFully";

for (const pot of Object.keys(POTI)) {
  test(`AUDIT-264 (${pot}): potenca s pravo vrednostjo je »izračunaj do konca«, ne napačen poskus`, () => {
    const a = { type: "number", value: 10000 };
    for (const v of ["10⁴", "10^4", "10^(4)", "10 ^ 4"]) assert.equal(sodba(pot, a, v), CALC, v);
    for (const v of ["1·10⁴", "10000", "1e4"]) assert.equal(sodba(pot, a, v), "correct", v);
    for (const [v, x] of [["10⁻³", 0.001], ["10^-3", 0.001], ["10⁶", 1e6], ["2⁴", 16], ["2^4", 16], ["4²", 16], ["2⁵", 32], ["2⁻²", 0.25]]) {
      assert.equal(sodba(pot, { type: "number", value: x }, v), CALC, v);
    }
  });

  test(`AUDIT-264 (${pot}): napačna potenca je napaka brez namiga o velikostnem redu`, () => {
    for (const [v, x] of [["10⁵", 10000], ["10³", 10000], ["2⁴", 10000], ["2⁵", 16], ["10⁻²", 0.001]]) {
      const r = checkAnswer({ type: "number", value: x }, v, { ...POTI[pot], text: "Izračunaj." });
      assert.equal(r.kind, "wrong", v);
      assert.doesNotMatch(JSON.stringify(r), /krat|velikostni/, v); // prej »⁴« kot enota: »1000-krat premajhen«
    }
  });
}

test("AUDIT-264: drugi zapisi ostanejo kot prej", () => {
  const S = (x, v) => sodba("vadnica", { type: "number", value: x }, v);
  assert.equal(S(10000, "100^2"), CALC);
  assert.equal(S(102, "102"), "correct");
  assert.equal(S(10.5, "10,5"), "correct");
  assert.equal(S(2500, "2,5·10³"), "correct");
  assert.equal(S(30000, "3·10^4"), "correct");
  assert.equal(S(30000, "10^4·3"), CALC);
  // z enoto: »1·10⁴ m« pravilno; »10⁴ m« ostane namig o enoti kot »10^4 m« (ne napačen poskus)
  const m = { type: "number", value: 10000, unit: "m" };
  assert.equal(sodba("vadnica", m, "1·10⁴ m", "Koliko metrov?"), "correct");
  assert.equal(sodba("vadnica", m, "10⁴ m", "Koliko metrov?"), sodba("vadnica", m, "10^4 m", "Koliko metrov?"));
});
