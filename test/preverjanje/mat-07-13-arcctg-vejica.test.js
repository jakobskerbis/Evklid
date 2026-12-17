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
