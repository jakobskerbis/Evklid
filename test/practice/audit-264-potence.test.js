// AUDIT-264 (pregled #1598, 22. 12. 2026): v Vadnici je bil »10⁴« pri rezultatu 10 000 »napačno, 1000-krat premajhen«
// (MATH_TAIL je poznal le ² in ³, zato je bil »⁴« prebran kot enota števila 10). Zdaj: gola potenca desetice (»10⁴«,
// »10^4«, »10⁻³«) je znanstveni zapis 1·10ⁿ kot »1·10⁴«; druga potenca s pravo vrednostjo (»2⁴«) je »izračunaj do konca«
// (format, ne poskus), z napačno pa napaka. Enako na strežniku (math) in na telefonu (brez math).
import { test } from "node:test";
import assert from "node:assert/strict";
import { checkAnswer } from "../../server/practice/check.js";
import * as MATH from "../../public/graph/math.js";

const POTI = { vadnica: { convert: true, math: MATH }, telefon: { convert: true } };
const sodba = (pot, ans, vnos, text = "Izračunaj.") => {
  const r = checkAnswer(ans, vnos, { ...POTI[pot], text });
  return r.kind === "correct" || r.kind === "wrong" ? r.kind : `${r.kind}:${r.code}`;
};

for (const pot of Object.keys(POTI)) {
  test(`AUDIT-264 (${pot}): potenca desetice je znanstveni zapis`, () => {
    const a = { type: "number", value: 10000 };
    for (const v of ["10⁴", "10^4", "10^(4)", "10 ^ 4", "1·10⁴", "10000"]) assert.equal(sodba(pot, a, v), "correct", v);
    assert.equal(sodba(pot, a, "10⁵"), "wrong");
    assert.equal(sodba(pot, a, "10³"), "wrong");
    for (const [v, x] of [["10⁻³", 0.001], ["10^-3", 0.001], ["10^(−3)", 0.001], ["10⁶", 1e6], ["−10³", -1000], ["-10^3", -1000]]) {
      assert.equal(sodba(pot, { type: "number", value: x }, v), "correct", v);
    }
    // z enoto: kot pri 1·10⁴ m
    const m = { type: "number", value: 10000, unit: "m" };
    assert.equal(sodba(pot, m, "10⁴ m", "Koliko metrov?"), "correct");
    assert.equal(sodba(pot, m, "10⁴", "Koliko metrov?"), "unit:chk.addUnit");
  });

  test(`AUDIT-264 (${pot}): druga potenca z nadpisanim eksponentom ni več »enota«`, () => {
    const a = { type: "number", value: 16 };
    for (const v of ["2⁴", "2^4", "4²", "2^(4)"]) assert.equal(sodba(pot, a, v), "format:chk.calcFully", v);
    assert.equal(sodba(pot, a, "2⁵"), "wrong");
    assert.equal(sodba(pot, { type: "number", value: 32 }, "2⁵"), "format:chk.calcFully");
    assert.equal(sodba(pot, { type: "number", value: 0.25 }, "2⁻²"), "format:chk.calcFully");
    // napačna potenca ne dobi več namiga o velikostnem redu (»⁴« ni enota)
    const r = checkAnswer({ type: "number", value: 10000 }, "2⁴", { ...POTI[pot], text: "Izračunaj." });
    assert.equal(r.kind, "wrong");
    assert.doesNotMatch(JSON.stringify(r), /krat|velikostni/);
  });
}

test("AUDIT-264: drugi zapisi ostanejo kot prej", () => {
  const a = { type: "number", value: 10000 };
  assert.equal(sodba("vadnica", a, "100^2"), "format:chk.calcFully");
  assert.equal(sodba("vadnica", { type: "number", value: 102 }, "102"), "correct");
  assert.equal(sodba("vadnica", { type: "number", value: 10.5 }, "10,5"), "correct");
  assert.equal(sodba("vadnica", { type: "number", value: 2500 }, "2,5·10³"), "correct");
  assert.equal(sodba("vadnica", { type: "number", value: 30000 }, "10^4·3"), "format:chk.calcFully"); // ni zapis a·10ⁿ: izračunaj do konca
});
