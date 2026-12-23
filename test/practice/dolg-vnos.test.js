// Predolg odgovor: ni poskus in se razčleni hitro; branje števila z enoto ostane enako.
import test from "node:test";
import assert from "node:assert/strict";
import { checkAnswer, parseNumberWithUnit } from "../../server/practice/check.js";

const ms = (f) => {
  const t = performance.now();
  f();
  return performance.now() - t;
};

test("branje števila z enoto je hitro tudi pri zelo dolgem vnosu", () => {
  for (const v of ["+" + "\t".repeat(90000) + "a\nb", "1" + " ".repeat(90000) + "a\nb", "1 000".repeat(18000), "1".repeat(90000) + "\nb"]) {
    assert.ok(ms(() => parseNumberWithUnit(v)) < 500, JSON.stringify(v.slice(0, 8)));
  }
});

test("odgovor, daljši od 300 znakov, je zapis za popravek, ne napačen poskus", () => {
  for (const answer of [{ type: "number", value: 5 }, { type: "fraction", num: 1, den: 2, value: 0.5 }, { type: "coefficients", values: [1, 2] }]) {
    for (const v of ["+" + "\t".repeat(20000) + "a\nb", "5" + " cm".repeat(100), "(".repeat(20000)]) {
      let r;
      assert.ok(ms(() => (r = checkAnswer(answer, v, { convert: true, text: "Koliko?" }))) < 500);
      assert.equal(r.kind, "format");
      assert.equal(r.code, "chk.number");
    }
  }
  assert.equal(checkAnswer({ type: "number", value: 5 }, "5" + " ".repeat(295)).kind, "correct");
});

test("branje števila z enoto: presledki, ločila in prelom vrstice", () => {
  const p = (v, o) => parseNumberWithUnit(v, o);
  assert.deepEqual(p(" + 5\ncm "), { value: 5, decimals: 0, unit: "cm" });
  assert.deepEqual(p("1.200,5  m²"), { value: 1200.5, decimals: 1, unit: "m²" });
  assert.deepEqual(p("−0.120 s", { dot: true }), { value: -0.12, decimals: 3, unit: "s" });
  assert.deepEqual(p("1.1484"), { value: 1.1484, decimals: 4, unit: "" });
  assert.deepEqual(p(",5km"), { value: 0.5, decimals: 1, unit: "km" });
  for (const v of ["5 a\nb", "cm", "+", "\n"]) assert.equal(p(v), null, JSON.stringify(v));
});
