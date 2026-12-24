// AUDIT-302 (P3 v server/practice/check.js): izrazi brez vrednosti, devanagarske števke, razpon pri zelo majhnih
// vrednostih in »natančnejši rezultat« v sporočilu o zaokroževanju.
import test from "node:test";
import assert from "node:assert/strict";
import { checkAnswer } from "../../server/practice/check.js";
import * as MATH from "../../public/graph/math.js";

const sodba = (a, v, o = {}) => {
  const r = checkAnswer({ type: "number", ...a }, v, { math: MATH, ...o });
  return r.kind === "wrong"
    ? `wrong:${r.mistake?.code ?? ""}`
    : r.code
      ? `${r.kind}:${r.code}`
      : r.kind;
};

test("AUDIT-302: izraz brez vrednosti (0⁻¹, 5·ln(0), 5^(1/0)) ni število na začetku", () => {
  for (const v of ["0^(-2)", "0⁻¹", "0^-1"])
    assert.equal(sodba({ value: 0 }, v), "format:chk.number", v);
  for (const v of ["5·ln(0)", "5^(1/0)", "5⁹⁹⁹"])
    assert.equal(sodba({ value: 5 }, v), "format:chk.number", v);
  // izrazi z vrednostjo ostanejo kot prej (»izračunaj do konca«)
  assert.equal(sodba({ value: 5 }, "5"), "correct");
  assert.equal(sodba({ value: 5 }, "√25"), "format:chk.calcFully");
  assert.equal(sodba({ value: 0.2 }, "5^(-1)"), "format:chk.calcFully");
});

test("AUDIT-302: devanagarske števke (hindijske naloge)", () => {
  assert.equal(sodba({ value: 0.0545 }, "०.०५४५"), "correct");
  assert.equal(sodba({ value: 47.92 }, "४७.९२"), "correct");
  assert.equal(sodba({ value: 47.92 }, "४७.९३"), "wrong:");
});

test("AUDIT-302: razpon pri zelo majhnih vrednostih ([1,9; 2,1]·10⁻¹² F)", () => {
  for (const a of [
    { value: 2e-12, unit: "F", interval: [1.9e-12, 2.1e-12] },
    { value: 2e-12, unit: "F" },
  ]) {
    for (const v of ["3,05·10^-12 F", "1·10^-10 F", "0 F"])
      assert.equal(
        sodba(a, v, { convert: true }).split(":")[0],
        "wrong",
        `${v} ${JSON.stringify(a)}`,
      );
    for (const v of ["2·10^-12 F", "2 pF"])
      assert.equal(sodba(a, v, { convert: true }), "correct", v);
  }
  assert.equal(
    sodba(
      { value: 2e-12, unit: "F", interval: [1.9e-12, 2.1e-12] },
      "2,05 pF",
      { convert: true },
    ),
    "correct",
  );
  // zahtevanih 13 decimalk: prej je absolutna meja 10⁻⁹ izenačila 10⁻¹⁰ F in 2·10⁻¹² F
  assert.equal(
    sodba({ value: 2e-12, unit: "F", decimals: 13 }, "1·10^-10 F", {
      convert: true,
    }).split(":")[0],
    "wrong",
  );
  // pri e = 0 ostane majhna absolutna meja
  assert.equal(sodba({ value: 0 }, "0"), "correct");
  assert.equal(sodba({ value: 0 }, "0,0000000000001"), "correct");
  // osnovni naboj: 0 C in 5·10⁻¹⁹ C nista 1,6·10⁻¹⁹ C
  assert.equal(
    sodba({ value: 1.602e-19, unit: "C" }, "0 C").split(":")[0],
    "wrong",
  );
  assert.equal(
    sodba({ value: 1.602e-19, unit: "C" }, "5·10^-19 C").split(":")[0],
    "wrong",
  );
  assert.equal(
    sodba({ value: 1.602e-19, unit: "C" }, "1,602·10^-19 C"),
    "correct",
  );
});

test("AUDIT-302: pri zelo majhnih vrednostih ni lažnih namigov (predznak, 2-krat, 10-krat)", () => {
  const F = { value: 2e-12, unit: "F", interval: [1.9e-12, 2.1e-12] };
  const namig = (v) =>
    checkAnswer({ type: "number", ...F }, v, { math: MATH, convert: true })
      .mistake?.code ?? "";
  for (const v of ["-3·10^-12 F", "3,05·10^-12 F", "5·10^-13 F", "0,9 pF"])
    assert.equal(namig(v), "", v);
  // pravi namigi ostanejo
  assert.equal(namig("-2·10^-12 F"), "chk.sign");
  assert.equal(namig("4·10^-12 F"), "chk.factor2Big");
  assert.equal(namig("2·10^-11 F"), "chk.magnitudeBig");
});

test("AUDIT-302: pretvorjena vrednost v razponu je pravilna (153,4 cm v [1,50; 1,54] m)", () => {
  const R = { value: 1.52, unit: "m", decimals: 2, interval: [1.5, 1.54] };
  assert.equal(sodba(R, "153,4 cm", { convert: true }), "correct");
  assert.equal(sodba(R, "152,4 cm", { convert: true }), "correct");
  assert.equal(sodba(R, "1,53 m", { convert: true }), "correct");
  assert.equal(sodba(R, "1,55 m", { convert: true }).split(":")[0], "wrong");
  assert.equal(sodba(R, "149 cm", { convert: true }).split(":")[0], "wrong");
  // pretvorjena vrednost se pred primerjavo z razponom zaokroži na zahtevane decimalke (154,4 cm → 1,54 m)
  assert.equal(sodba(R, "154,4 cm", { convert: true }), "correct");
  assert.equal(sodba(R, "154,6 cm", { convert: true }).split(":")[0], "wrong");
});

test("AUDIT-302: natančnejši rezultat v sporočilu pokaže pravo zaokroženje (0,2586496, ne 0,258650)", () => {
  const r = checkAnswer(
    { type: "number", value: 1697 / 6561, decimals: 4 },
    "0,2587",
    { math: MATH },
  );
  assert.equal(r.kind, "rounding");
  assert.match(r.message, /0,2586496/);
  assert.doesNotMatch(r.message, /0,258650\b/);
  // običajno ostane d + 3 decimalk
  const s = checkAnswer(
    { type: "number", value: 2.34567, decimals: 2 },
    "2,34",
    { math: MATH },
  );
  assert.equal(s.kind, "rounding");
  assert.match(s.message, /natančnejši rezultat 2,34567,/);
  // pri d ≥ 6 je vidna vsaj ena števka več od zaokroženega rezultata
  const t = checkAnswer(
    { type: "number", value: 0.123456785, decimals: 8 },
    "0,1234568",
    { math: MATH },
  );
  assert.match(t.message, /natančnejši rezultat 0,123456785/);
});
