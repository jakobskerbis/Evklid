// MAT-07 in MAT-13 (nit »Odpravi matematične napake in uskladi jedro«, 17. 12. 2026).
// MAT-07: »arcctg« (slovenski zapis) je bil a·r·c·ctg = NaN; zdaj sopomenka za arccot.
// MAT-13: TeX decimalna vejica »2{,}5« je bila prebrana kot 2 (»x = 2 is wrong«). Ob tem: približek za »\approx« ni
// del enačbe (»x = \frac{10}{3} \approx 3{,}33« je bil lažno »does not follow«).
import { test } from "node:test";
import assert from "node:assert/strict";
import { parse, compile } from "../../public/graph/math.js";
import { stepVerdict } from "../../server/sodba-koraka.js";
import { presolve } from "../../server/live-check.js";

test("MAT-07: arcctg je arccot", () => {
  const r = (t) => compile(parse(t))({});
  assert.ok(Math.abs(r("arcctg(-1)") - (3 * Math.PI) / 4) < 1e-12);
  assert.ok(Math.abs(r("arcctg(1)") - Math.PI / 4) < 1e-12);
  assert.equal(r("arcctg(0)"), r("arccot(0)"));
  assert.equal(r("arctg(1)"), Math.PI / 4);
});

const sodba = (naloga, korak) => {
  const v = stepVerdict(korak, { pre: presolve(naloga, { first: true }), prevTutor: "", seen: naloga, turns: 1 });
  return v ? (v.wrong ? "napaka" : "prav") : null;
};

test("MAT-13: »{,}« je decimalna vejica", () => {
  assert.equal(sodba("Reši 2x = 5", "$x = 2{,}5$"), "prav");
  assert.equal(sodba("Reši 3x + 2 = 12", "$x = 3{,}33$"), "prav");
  assert.equal(sodba("Reši 2x = 5", "$x = 2{,}3$"), "napaka");
  assert.equal(sodba("Reši 2x = 5000", "$x = 2\\,500$"), "prav"); // tisočice ostanejo
  assert.equal(sodba("Reši 2x = 5000", "$x = 2{,}500$"), "napaka"); // 2,5 ≠ 2500
});

test("približek za »\\approx« ni del enačbe", () => {
  assert.equal(sodba("Reši 3x + 2 = 12", "$x = \\frac{10}{3} \\approx 3{,}33$"), "prav");
  assert.equal(sodba("Reši 3x + 2 = 12", "$x = \\frac{10}{3} \\approx 3,33$"), "prav");
  assert.equal(sodba("Reši 3x + 2 = 12", "$3x = 10 \\Rightarrow x \\approx 3{,}33$"), "prav");
  assert.equal(sodba("Reši 3x + 2 = 12", "$x = \\frac{11}{3} \\approx 3{,}67$"), "napaka");
  assert.equal(sodba("Reši 3x + 2 = 12", "$3x = 11 \\Rightarrow x \\approx 3{,}67$"), "napaka");
});

test("pregled: napačen približek ni potrjen, ostanek za »≈« ni del enačbe", () => {
  // korak drži, zaokrožitev ne → brez potrditve (prej lažno »prav«, ki bi utišal inštruktorja)
  for (const k of ["$3x = 10 \\Rightarrow x \\approx 4$", "$3x = 10 \\Rightarrow x \\approx -3{,}33$", "$3x = 10 \\Rightarrow x \\approx 3{,}33 \\cdot 1$", "$3x = 10 \\approx 9 + 1$"]) assert.equal(sodba("Reši 3x + 2 = 12", k), null, k);
  for (const k of ["$x = \\frac{5}{2} \\approx 4$", "$x = \\frac{5}{2} ≈ 4$"]) assert.equal(sodba("Reši 2x = 5", k), null, k);
  assert.equal(sodba("Reši 3x + 2 = 12", "$x = \\frac{10}{3} \\approx 3{,}3$"), "prav");
});

test("MAT-07: arcctg v stopinjah in pri preverjanju enot kota", async () => {
  const { degreesToCalc } = await import("../../public/graph/model.js");
  assert.equal(degreesToCalc("arcctg(x)"), "(arcctg(x)·180/π)");
  assert.equal(degreesToCalc("arctg(x)"), "(arctg(x)·180/π)");
});
