// AUDIT-105: mešano število v NALOGI je vsota, ne zmnožek. Prej je texToText »1\frac{1}{2}« bral kot 1·½ in prep
// »2 1/2« kot 2·½: presolve je nalogo rešil narobe, sodba koraka je pravilen odgovor označila WRONG in napačnega
// CORRECT (od #1202 koda prevlada nad modelom), skener pa je pravilno rešitev zavrnil. Učenčeva vrstica z mešanim
// številom ostane nejasna (pregled #976, test/practice/branje-stevil-preverjanje.test.js).
import test from "node:test";
import assert from "node:assert/strict";
import { mesanaStevila } from "../../public/scan/solvecore.js";
import { presolve, looksLikeTask } from "../../server/live-check.js";
import { stepVerdict } from "../../server/sodba-koraka.js";
import { verifyAiFull } from "../../server/scan.js";

test("AUDIT-105: mesanaStevila prepiše samo celo število tik pred številskim pravim ulomkom", () => {
  for (const [vhod, izhod] of [
    ["x + 1\\frac{1}{2} = 4", "x + (1+\\frac{1}{2}) = 4"],
    ["2\\tfrac{1}{2}x = 10", "(2+\\frac{1}{2})x = 10"],
    ["-3\\dfrac{1}{3}", "-(3+\\frac{1}{3})"],
    ["\\frac{1\\frac{1}{2}}{3}", "\\frac{(1+\\frac{1}{2})}{3}"],
    ["x + 2 1/2 = 4", "x + (2+1/2) = 4"],
    ["2 1/2 + 1 1/4", "(2+1/2) + (1+1/4)"],
    // ostane: eksponent, indeks, decimalno število, spremenljivka v ulomku, nepravi ulomek, tisočice, zapis kalkulatorja
    ["x^2\\frac{1}{2}", "x^2\\frac{1}{2}"],
    ["x^{2}\\frac{1}{2}", "x^{2}\\frac{1}{2}"],
    ["2,5\\frac{1}{2}", "2,5\\frac{1}{2}"],
    ["2\\frac{x}{3}", "2\\frac{x}{3}"],
    ["2\\frac{3}{2}", "2\\frac{3}{2}"],
    ["2 3/2", "2 3/2"],
    ["1 000/2", "1 000/2"],
    ["2 100/300", "2 100/300"],
    ["x_2 1/2", "x_2 1/2"],
    ["x^2 1/2", "x^2 1/2"],
    ["x + 1(1)/(2) = 4", "x + 1(1)/(2) = 4"],
    ["3/4", "3/4"],
  ])
    assert.equal(mesanaStevila(vhod), izhod, vhod);
});

// Družina mešanih števil v nalogi: [naloga, učenčev odgovor, pravilen?]. Na main 0654dfb so bile sodbe obrnjene.
const DRUZINA = [
  ["Reši enačbo $x + 1\\frac{1}{2} = 4$", "x = 2,5", true],
  ["Reši enačbo $x + 1\\frac{1}{2} = 4$", "x = 3,5", false],
  ["Reši enačbo $2\\frac{1}{2}x = 10$", "x = 4", true],
  ["Reši enačbo $2\\frac{1}{2}x = 10$", "x = 10", false],
  ["Reši enačbo $x - 1\\dfrac{1}{4} = 2$", "x = 3,25", true],
  ["Reši enačbo $x - 1\\dfrac{1}{4} = 2$", "x = 2,25", false],
  ["Reši enačbo $x : 1\\tfrac{1}{2} = 4$", "x = 6", true],
  ["Reši enačbo $x : 1\\tfrac{1}{2} = 4$", "x = 2", false],
  ["Reši enačbo x + 2 1/2 = 4", "x = 1,5", true],
  ["Reši enačbo x + 2 1/2 = 4", "x = 3,5", false],
  ["Koliko je $3\\frac{1}{3} \\cdot 3$?", "10", true],
];

test("AUDIT-105: sodba koraka pri mešanem številu v nalogi nikoli ne sodi po branju kot zmnožek", () => {
  for (const [naloga, odgovor, prav] of DRUZINA) {
    const pre = presolve(naloga, { first: true });
    const v = stepVerdict(odgovor, { pre, prevTutor: "Kaj dobiš?" });
    // Brez sodbe je dovoljeno; sodba mora biti prava.
    if (v) assert.equal(!v.wrong, prav, `${naloga} | ${odgovor}: ${v.wrong ? "WRONG" : "CORRECT"}`);
  }
  // Glavni primer iz prijave mora dobiti sodbo (ne le izostati).
  const pre = presolve("Reši enačbo $x + 1\\frac{1}{2} = 4$", { first: true });
  assert.equal(stepVerdict("x = 2,5", { pre, prevTutor: "Kaj dobiš?" })?.wrong, false);
  assert.equal(stepVerdict("x = 3,5", { pre, prevTutor: "Kaj dobiš?" })?.wrong, true);
});

test("AUDIT-105: učenčeva vrstica z mešanim številom ostane nejasna (pregled #976), tudi ob nalogi z mešanim številom", () => {
  for (const m of ["1 1/2 + 1 = 2 1/2", "$1\\frac{1}{2} + 1 = 2\\frac{1}{2}$", "$2\\frac{1}{2} \\cdot 2 = 5$"]) assert.equal(stepVerdict(m, {}), null, m);
  // Pregled #1246: naloga se bere kot vsota, učenčeva vrstica kot zmnožek bi dala lažen WRONG.
  const pre = presolve("Reši enačbo $x + 1\\frac{1}{2} = 4$", { first: true });
  for (const m of ["$x = 4 - 1\\frac{1}{2}$", "$x+1\\frac{1}{2}=4$", "$x = 2\\frac{1}{2}$", "x = 2 1/2", "$x = 4-1\\,\\frac{1}{2}$", "$x = 4\\cdot1\\frac{1}{2}-3,5$"]) assert.equal(stepVerdict(m, { pre, prevTutor: "Kaj dobiš?" }), null, m);
  const pre2 = presolve("Reši enačbo $2\\frac{1}{2}x = 10$", { first: true });
  assert.equal(stepVerdict("$2\\frac{1}{2}x = 10$", { pre: pre2, prevTutor: "Kaj dobiš?" }), null);
});

test("AUDIT-105: gol odgovor z mešanim številom ni nova naloga (looksLikeTask, live-check.js solvedForm)", () => {
  for (const m of ["x = 2 1/2", "$x = 2\\frac{1}{2}$", "x = 5", "-3 = y"]) assert.equal(looksLikeTask(m), false, m);
  assert.equal(looksLikeTask("Reši x + 2 1/2 = 4"), true);
});

test("AUDIT-105: skener bere mešano število v nalogi kot vsoto (lokalno, brez SymPy)", async () => {
  for (const [naloga, sol, status] of [
    ["2 1/2 + 1 1/4", { kind: "arith", value: "15/4" }, "verified"],
    ["2 1/2 + 1 1/4", { kind: "arith", value: "5/4" }, "wrong"],
    ["x + 1 1/2 = 4", { kind: "equation", variable: "x", solutions: ["5/2"] }, "verified"],
    ["x + 1 1/2 = 4", { kind: "equation", variable: "x", solutions: ["7/2"] }, "wrong"],
    ["x + 1\\frac{1}{2} = 4", { kind: "equation", variable: "x", solutions: ["5/2"] }, "verified"],
    ["x + 1\\frac{1}{2} = 4", { kind: "equation", variable: "x", solutions: ["7/2"] }, "wrong"],
  ])
    assert.equal((await verifyAiFull(naloga, sol, { cas: false })).status, status, `${naloga} → ${JSON.stringify(sol)}`);
});
