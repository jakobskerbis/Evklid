// AUDIT-187 (10. 12. 2026): solve (public/scan/solvecore.js) je za te zapise vrnil »preverjen« napačen izid, ki ga
// Inštruktor (live-check, sodba-koraka) in zaslon Skeniraj vzameta za točen. Varovala: public/scan/solve-varovala.js.
import { test } from "node:test";
import assert from "node:assert/strict";
import { solve } from "../../public/scan/solvecore.js";
import { presolve } from "../../server/live-check.js";

const odgovor = (t) => {
  const r = solve(t);
  return r.ok ? r.answer?.tex ?? r.answer?.key : null;
};

test("AUDIT-187: napačni »preverjeni« izidi niso več izidi", () => {
  // prej: f'(x) = x², 1, 7a, x = 1, 36do
  for (const t of ["∫x^2dx", "∫ 2*x dx", "x^2 dx", "√2/2", "2√2/2", "√9/4", "-√3/3", "a / 1 / 7", "(x+1) / 2 / 3", "√2÷2", "sqrt 2/2", "∛8/2", "2. 2x+3=7", "(2) 2x+3=7", "2. x = 3", "12. 11. 2026", "15 % od 240", "15 % of 240", "3/4 od 12", "3/4 od12", "60 in 70", "7 · 8 je 56"]) {
    assert.equal(odgovor(t), null, t);
  }
});

test("AUDIT-187: zelo majhno število ni »= 0«, zaokrožitveni ostanek vsote ali funkcije pa je", () => {
  assert.equal(odgovor("1/20!"), "\\approx 4{,}110 \\cdot 10^{-19}"); // prej »0«
  assert.equal(odgovor("e^(-60)"), "\\approx 8{,}757 \\cdot 10^{-27}");
  assert.equal(odgovor("exp(-60)"), "\\approx 8{,}757 \\cdot 10^{-27}"); // napaka zaokroževanja je le pri kotnih funkcijah
  for (const t of ["sin(150°)+cos(120°)", "cos(90°)", "2-sin(30°)*4", "ln(1)"]) assert.equal(odgovor(t), "0", t);
  // seštevanec, ki ga double ob večjem izgubi, ni »= 1« (prej »1/20! + 1 = 1«, status številsko)
  for (const [t, a] of [["1/20!+1", "\\approx 1"], ["2 - 1/20!", "\\approx 2"], ["1 + e^(-60)", "\\approx 1"], ["sin(30°)+1/20!", "\\approx 0{,}5"]]) assert.equal(odgovor(t), a, t);
  assert.equal(odgovor("ln(1+10^(-200))"), null); // prej »0«
  for (const t of ["1/20!+cos(90°)+1", "1+(cos(90°)+1/20!)"]) assert.equal(odgovor(t), "\\approx 1", t); // ob ostanku cos 90° (pregled)
  assert.equal(odgovor("cos(90°)+1/20!"), null);
  assert.equal(odgovor("10^7+sin(30°)/1000"), "10000000{,}0005"); // točne 4 decimalke ostanejo »=«
  for (const [t, a] of [["1+cos(90°)", "1"], ["5 + sin(150°)+cos(120°)", "5"], ["3!+1", "7"], ["e^(-60) - e^(-60)", "0"]]) assert.equal(odgovor(t), a, t);
});

test("AUDIT-187: nedvoumni sosedi ostanejo, kot so bili", () => {
  assert.equal(odgovor("6/8 ÷ 4/9"), "\\frac{27}{16}"); // ulomek deljen z ulomkom
  assert.equal(odgovor("a/1/7"), "\\frac{a}{7}");
  assert.equal(odgovor("x/(1/7)"), "7x");
  assert.equal(odgovor("12 / 2 / 3"), "2");
  assert.equal(odgovor("15% * 240"), "36");
  assert.equal(odgovor("2.2x+3=7"), "x = \\frac{20}{11}");
  assert.equal(odgovor("1. 2x+3=7"), "x = 2"); // oznaka 1 in faktor 1 dasta isto
  assert.equal(odgovor("(5) : (4)"), "\\frac{5}{4}");
  assert.equal(odgovor("√(9/4)"), "\\frac{3}{2}");
  assert.equal(odgovor("x\\ln 2"), "f'(x) = \\ln\\left(2\\right)"); // »xln«: x · ln, ne beseda
  assert.equal(odgovor("sin x + cos x"), "f'(x) = \\cos\\left(x\\right) - \\sin\\left(x\\right)");
  assert.equal(odgovor("x + y = 3; x - y = 1"), "x = 2,\\quad y = 1");
});

test("AUDIT-187: Inštruktor ne dobi napačnega »točnega rezultata«", () => {
  assert.equal(presolve("Izračunaj √2/2 + 1"), null); // prej »2«
  assert.equal(presolve("Reši: 2. 2x+3=7"), null); // prej »x = 1«
  assert.equal(presolve("Izračunaj √2÷2 + 1"), null);
  // texToText je \\div in \\binom izbrisal (»x = 2/3«, »104«)
  assert.deepEqual(presolve("Reši $2x \\div 3 = 4$")?.problems.map((p) => p.answer), ["x = 6"]);
  assert.deepEqual(presolve("Reši $x \\div \\frac{1}{2} = 4$")?.problems.map((p) => p.answer), ["x = 2"]);
  assert.equal(presolve("Izračunaj $\\binom{5}{2} \\cdot 2$"), null);
  assert.deepEqual(presolve("Reši 2x+3=7")?.problems.map((p) => p.answer), ["x = 2"]);
  assert.deepEqual(presolve("Koliko je 15 % od 240?")?.problems.map((p) => p.answer), ["36"]); // AUDIT-069 ostane
});
