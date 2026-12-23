// AUDIT-274 (P2) in iz AUDIT-301 (P3) dve najdbi pri enotah (ChatGPT na #539, ponovljeno 23. 12. 2026, j kartica »Popravi vse«):
// število z ozkim (U+202F) ali tankim (U+2009) presledkom med tisočicami se je pri pretvorbi enot tiho prebralo kot
// zmnožek (12 345 m → 4,14 km), tanki presledek tudi brez enot (12 345 = 4140); »1e-3 m → mm« in kopirani rezultat
// »1 · 10^-9 m → nm« sta dala napako, čeprav sta 1E-3 in 1·10^-9 delovala.
import { test } from "node:test";
import assert from "node:assert/strict";
import { evaluate } from "../../public/graph/scicore.js";
import { token } from "../../public/graph/enote.js";

const N = "\u202f"; // ozki nedeljivi presledek (kopirano s spleta)
const T = "\u2009"; // tanki presledek
const vrednost = (s) => {
  const r = evaluate(s, {});
  assert.ok(!r.error, `${s}: ${JSON.stringify(r.error)}`);
  return { v: Number(r.value.toPrecision(12)), u: r.unit?.sym };
};

test("AUDIT-274: ozki in tanki presledek med tisočicami je ločilo, ne množenje", () => {
  for (const [s, v, u] of [
    [`12${N}345 ${token("m")} → ${token("km")}`, 12.345, "km"],
    [`1${N}000,5 ${token("m")} → ${token("km")}`, 1.0005, "km"],
    [`12${N}345 m → km`, 12.345, "km"],
    [`12${T}345 m → km`, 12.345, "km"],
    [`2${N}000${N}000 ${token("g")} → ${token("kg")}`, 2000, "kg"],
    [`12${N}345${token("m")}`, 12345, "m"],
    [`12${T}345`, 12345, undefined],
    [`1${T}000,5`, 1000.5, undefined],
    [`12 345 m → km`, 12.345, "km"],
  ])
    assert.deepEqual(vrednost(s), { v, u }, s);
  // skupina, ki ni tri števke, ostane nejasen zapis (napaka), ne tiho množenje
  for (const s of [`12${T}34`, `12${N}34`]) assert.ok(evaluate(s, {}).error, s);
});

test("AUDIT-301: 1e-3 m → mm in kopirani »1 · 10^-9 m« se pretvorita", () => {
  for (const [s, v, u] of [
    ["1e-3 m → mm", 1, "mm"],
    ["1e−3 m → mm", 1, "mm"],
    ["1e+3 m → km", 1, "km"],
    [`1e-3 ${token("m")} → ${token("mm")}`, 1, "mm"],
    ["1 · 10^-9 m → nm", 1, "nm"],
    ["1 · 10^12 mWh → GWh", 1, "GWh"],
    [`1 · 10^-9 ${token("m")} → ${token("nm")}`, 1, "nm"],
    ["1·10^-9 m → nm", 1, "nm"],
  ])
    assert.deepEqual(vrednost(s), { v, u }, s);
  assert.equal(vrednost("1e-3").v, 0.001);
  // presledek ob »· 10^n« ne sme zlepiti števila pred njim z enoto iz menija (pregled #1659)
  for (const [s, v, u] of [
    [`2/3 · 10^3 ${token("m")}`, 666.666666667, "m"],
    [`6 / 3 · 10^2 ${token("s")}`, 200, "s"],
    [`√2 · 10^3 ${token("m")}`, 1414.21356237, "m"],
  ])
    assert.deepEqual(vrednost(s), { v, u }, s);
});

test("AUDIT-274: Vadnica sprejme odgovor z nedeljivim, ozkim ali tankim presledkom med tisočicami (pregled #1659)", async () => {
  const { checkAnswer, parseNumberWithUnit } =
    await import("../../server/practice/check.js");
  for (const sp of [" ", "\u00a0", "\u202f", "\u2009"]) {
    assert.equal(
      parseNumberWithUnit(`12${sp}345`).value,
      12345,
      JSON.stringify(sp),
    );
    assert.equal(
      parseNumberWithUnit(`1${sp}000,5 m`).value,
      1000.5,
      JSON.stringify(sp),
    );
    assert.equal(
      checkAnswer({ type: "number", value: 12345 }, `12${sp}345`).kind,
      "correct",
      JSON.stringify(sp),
    );
  }
});
