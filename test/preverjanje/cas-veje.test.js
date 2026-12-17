// Šolske veje in zaokroževanje v workerju SymPy (server/cas/worker.py), register AUDIT-209 … AUDIT-212 (17. 12. 2026).
// Specifikacija: docs/preverjanje/enotna-semantika.md; isti primeri so v test/fixtures/semantika/primeri.json.
import { test, after } from "node:test";
import assert from "node:assert/strict";
import { casCheck, casAvailable, casStop } from "../../server/cas.js";

const HAVE = await casAvailable();
after(() => casStop());
const skip = !HAVE && "SymPy ni na voljo";
const ok = async (op, args) => (await casCheck(op, args)).ok;

test("AUDIT-209: negativna osnova z racionalnim eksponentom je v ℝ realni koren ali ni definirana", { skip }, async () => {
  // lih imenovalec okrajšanega eksponenta: realni koren
  for (const [izraz, prav, narobe] of [
    ["(-8)^(1/3)", "-2", "2"], ["(-8)^(2/6)", "-2", "2"], ["(-8)^(2/3)", "4", "-4"], ["(-32)^(3/5)", "-8", "8"],
    ["(-8)^(-1/3)", "-1/2", "1/2"], ["(-1)^(0,2)", "-1", "1"], ["(-1)^(1/999999999999)", "-1", "1"],
    ["(-1)^(333333333333/999999999999)", "-1", "1"], ["(-2)^(1/3)", "-cbrt(2)", "cbrt(2)"], ["root(-8, 3)", "-2", "2"],
  ]) {
    assert.equal(await ok("value", [izraz, prav]), true, `${izraz} = ${prav}`);
    assert.equal(await ok("value", [izraz, narobe]), false, `${izraz} ≠ ${narobe}`);
  }
  // glavna kompleksna vrednost v ℝ ni pravilen odgovor
  assert.equal(await ok("value", ["(-8)^(1/3)", "1 + sqrt(3)*i"]), false);
  // sod imenovalec (eksponent prebran točno, ne s toleranco): v ℝ ni definirano
  for (const [izraz, trditev] of [
    ["(-1)^(1/10^13)", "1"], ["(-1)^(333333333333/10^12)", "-1"], ["(-1)^(1/3 + 10^(-15))", "-1"], ["(-1)^(3/6)", "-1"],
    ["(-1)^(0,5)", "1"], ["(-16)^(1/4)", "2"], ["sqrt(-4)", "2"],
  ]) {
    const r = await casCheck("value", [izraz, trditev]);
    assert.equal(r.ok, false, `${izraz} ni ${trditev}`);
    assert.match(r.why, /ni definiran/);
  }
  // brez območja je √(−4) = 2i glavna vrednost v ℂ (trditev z i), napačna kompleksna vrednost pa je napaka
  assert.equal(await ok("value", ["sqrt(-4)", "2i"]), true);
  assert.equal(await ok("value", ["sqrt(-4)", "3i"]), false);
  // kompleksno: imaginarna enota v zapisu ali območje C ohrani glavno vejo
  assert.equal(await ok("value", ["(-8)^(1/3)", "1 + sqrt(3)*i", "C"]), true);
  assert.equal(await ok("value", ["(-8)^(1/3)", "-2", "C"]), false);
  assert.equal(await ok("value", ["(-1)^(1/2)", "i", "C"]), true);
  assert.equal(await ok("value", ["(1+i)^2", "2i"]), true);
  assert.equal(await ok("value", ["(-8)^(1/3)", "-2", "Q"]), null);
  // trditev z negativno osnovo in skener (»equal«)
  assert.equal(await ok("value", ["-2", "(-8)^(1/3)"]), true);
  assert.equal(await ok("equal", ["(-8)^(1/3)", "-2"]), true);
  assert.equal(await ok("equal", ["(-4)^(1/2)", "2"]), false);
  assert.equal(await ok("equal", ["sqrt(-4)", "2*i"]), true);
});

test("AUDIT-209, pregled PR #1533: imaginarna enota na razčlenjenem izrazu, glavna vrednost brez sodbe", { skip }, async () => {
  // »2i« (i takoj za števko) je imaginarna enota v izrazu in v trditvi
  assert.equal(await ok("equal", ["sqrt(-4)", "2i"]), true);
  assert.equal(await ok("equal", ["(4+sqrt(-36))/2", "2+3i"]), true);
  assert.equal(await ok("equal", ["sqrt(-9)", "3i"]), true);
  assert.equal(await ok("equal", ["sqrt(-4)", "3i"]), false);
  assert.equal(await ok("value", ["(3i)^2+sqrt(-4)^2", "-13"]), true);
  assert.equal(await ok("value", ["(3i)^2+sqrt(-4)^2", "13"]), false);
  assert.equal(await ok("value", ["2i*sqrt(-1)", "-2"]), true);
  assert.equal(await ok("value", ["2i", "sqrt(-4)"]), true);
  assert.equal(await ok("value", ["sqrt(-36)", "6i"]), true);
  assert.equal(await ok("value", ["(4+sqrt(-36))/2", "2+3i"]), true);
  // trditev z i, izraz brez i (MAT-SS-2/kompleksna-stevila.md, RACUN)
  assert.equal(await ok("value", ["(4+sqrt(-36))/2", "2+3*I"]), true);
  assert.equal(await ok("value", ["(4+sqrt(-36))/2", "2-3*I"]), false);
  // v ℝ nedefiniran izraz, glavna vrednost enaka trditvi brez i: brez sodbe; drugačna tudi v ℂ: napačno
  for (const [op, izraz, trditev] of [
    ["value", "sqrt(-4)*sqrt(-9)", "-6"], ["value", "sqrt(-1)^2", "-1"], ["equal", "sqrt(-4)*sqrt(-9)", "-6"],
    ["value", "(2+sqrt(-9))*(2-sqrt(-9))", "13"], ["value", "-6", "sqrt(-4)*sqrt(-9)"],
  ]) assert.equal(await ok(op, [izraz, trditev]), null, `${op} ${izraz} | ${trditev}`);
  assert.equal(await ok("value", ["sqrt(-4)*sqrt(-9)", "6"]), false);
  assert.equal(await ok("value", ["sqrt(-1)^2", "1"]), false);
  assert.equal(await ok("equal", ["sqrt(-4)*sqrt(-9)", "6"]), false);
  // z območjem ℝ nedefinirano, z območjem ℂ glavna vrednost
  assert.equal(await ok("value", ["sqrt(-4)*sqrt(-9)", "-6", "R"]), false);
  assert.equal(await ok("value", ["sqrt(-4)*sqrt(-9)", "-6", "C"]), true);
  // izraz, definiran v ℝ (lih koren): realna vrednost je odgovor, glavna kompleksna vrednost ni (tudi pri »equal«)
  assert.equal(await ok("value", ["(-1)^(1/3)", "1/2+sqrt(3)/2*i"]), false);
  assert.equal(await ok("value", ["(-1)^(1/3)", "1/2+sqrt(3)/2*i", "C"]), true);
  assert.equal(await ok("equal", ["(-8)^(1/3)", "1+sqrt(3)*i"]), false);
  // negativna osnova šele po izračunu (v zapisu ni »-«)
  assert.equal(await ok("value", ["cos(pi)^(1/3)", "-1"]), true);
  assert.equal(await ok("value", ["cos(pi)^(1/3)", "1/2+sqrt(3)/2*i"]), false);
  assert.equal((await casCheck("value", ["sqrt(cos(pi))", "1"])).ok, false);
});

test("AUDIT-210: arccot ima zalogo vrednosti (0, π)", { skip }, async () => {
  for (const [izraz, prav, narobe] of [
    ["arccot(-1)", "3*pi/4", "-pi/4"], ["arccot(0)", "pi/2", "0"], ["arccot(1)", "pi/4", "5*pi/4"],
    ["arccot(-sqrt(3))", "5*pi/6", "-pi/6"], ["acot(-1/sqrt(3))", "2*pi/3", "-pi/3"],
  ]) {
    assert.equal(await ok("value", [izraz, prav]), true, `${izraz} = ${prav}`);
    assert.equal(await ok("value", [izraz, narobe]), false, `${izraz} ≠ ${narobe}`);
  }
  assert.equal(await ok("diff", ["arccot(x)", "x", "-1/(1+x^2)"]), true);
  assert.equal(await ok("solve", ["arccot(x) = 3*pi/4", "x", "-1"]), true);
});

test("AUDIT-211: slovenska imena tg, ctg, arctg, arcctg", { skip }, async () => {
  assert.equal(await ok("value", ["tg(pi/4)", "1"]), true);
  assert.equal(await ok("value", ["ctg(pi/6)", "sqrt(3)"]), true);
  assert.equal(await ok("value", ["arctg(1)", "pi/4"]), true);
  assert.equal(await ok("value", ["arcctg(-1)", "3*pi/4"]), true);
  assert.equal(await ok("value", ["arcctg(-1)", "-pi/4"]), false);
  assert.equal(await ok("equal", ["tg(x)*ctg(x)", "1"]), true);
});

test("AUDIT-212: zaokrožitev na polovici navzgor, sosed na napačni strani polovice ni pravilen", { skip }, async () => {
  assert.equal(await ok("value", ["6/8", "0,8"]), true);
  assert.equal(await ok("value", ["6/8", "0,7"]), false);
  assert.equal(await ok("value", ["-6/8", "-0,8"]), true);
  assert.equal(await ok("value", ["-6/8", "-0,7"]), false);
  assert.equal(await ok("value", ["1/8", "0,13"]), true);
  assert.equal(await ok("value", ["1/8", "0,12"]), false);
  assert.equal(await ok("value", ["3257/2", "≈ 1629"]), true);
  assert.equal(await ok("value", ["3257/2", "≈ 1628"]), false);
  // zunaj meje ostane kot prej
  assert.equal(await ok("value", ["1/3", "0,33"]), true);
  assert.equal(await ok("value", ["2/3", "0,67"]), true);
  assert.equal(await ok("value", ["2/3", "0,66"]), false);
  // reševanje enačb in sistemov z zaokroženimi rešitvami
  assert.equal(await ok("solve", ["8*x = 3", "x", "0.38"]), true);
  assert.equal(await ok("solve", ["8*x = 3", "x", "0.37"]), false);
  assert.equal(await ok("solve", ["x + y = 1, x - y = -0.75", "x, y", "x=0.13, y=0.88"]), true);
  assert.equal(await ok("solve", ["x + y = 1, x - y = -0.75", "x, y", "x=0.12, y=0.87"]), false);
});
