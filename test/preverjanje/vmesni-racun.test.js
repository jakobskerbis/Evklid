// AUDIT-116: napačen vmesni račun sredi izpeljave ostane brez sodbe (zlati nabor 1. 12. 2026, astra-04-preveri-logaritem:
// učenec zapiše 2³ = 9 in x² − 2x − 9 = 0, inštruktor izpeljavo potrdi). Vzroki: nadpisana števila (»2³«) niso bila
// potenca, beseda pred presledkom (»Torej 2^3 = 9«) je zapis izločila kot »j2^3«, veriga za izrazom z neznanko
// (»x(x-2) = 2^3 = 9«) pa se ni presojala.
import test from "node:test";
import assert from "node:assert/strict";
import { arithmeticErrors, stepVerdict } from "../../server/sodba-koraka.js";
import { presolve } from "../../server/live-check.js";

test("AUDIT-116: vmesni račun v izpeljavi dobi sodbo (2³ = 9, sredi stavka, v verigi za neznanko)", () => {
  for (const s of ["2³ = 9", "Ker je $2^3 = 9$.", "Torej 2^3 = 9.", "Torej $x(x-2) = 2^3 = 9$, zato $x^2 - 2x - 9 = 0$."]) {
    assert.deepEqual(arithmeticErrors(s), ["the student's calculation $2^3 = 9$ is wrong: $2^3 = 8$"], s);
    assert.equal(stepVerdict(s, {})?.wrong, true, s);
  }
  // pravilna izpeljava: brez lažnega alarma
  for (const s of ["2³ = 8", "Torej $x(x-2) = 2^3 = 8$, zato $x^2 - 2x - 8 = 0$.", "Ker je 7 · 8 = 56, je ploščina 56."]) assert.deepEqual(arithmeticErrors(s), [], s);
});

test("AUDIT-116: veriga za izrazom z neznanko se sodi le, ko učenec napačno vrednost uporabi naprej", () => {
  // konec verige je lahko površno zapisan naslednji korak: brez sodbe (kot prej)
  for (const s of ["x + 1 = 2·3 = 7", "x(x-2) = 2^3 = 9", "f(2) = 5", "x2 = 3", "a 2 + 2 = 5"]) assert.deepEqual(arithmeticErrors(s), [], s);
  // enote in potence v enotah niso računi
  for (const s of ["5 m² = 50000 cm²", "Ploščina je 3 · 4 = 12 cm²."]) assert.deepEqual(arithmeticErrors(s), [], s);
});

test("AUDIT-116: beseda pred računom ga izloči, razen stavčne besede (pregled #1255: brez lažnih »napačno«)", () => {
  for (const s of ["Korak 2: 3 · 4 = 12", "naloga 3: 2 + 2 = 4", "Primer 1: 2 + 3 = 5", "Step 2: 3 · 4 = 12", "dvakrat 3 = 6", "trikrat 4 = 12", "pol 10 = 5", "polovica 10 = 5", "četrtina 12 = 3", "kub 2 = 8", "koren iz 16 = 4", "half of 10 = 5", "the square of 3 = 9", "Imam 3 jabolka + 2 = 5", "ostanek 7 : 2 = 1"]) assert.equal(stepVerdict(s, {}), null, s);
  // površna veriga z gol številom (»x + 3 = 7 = 4«), tudi ko se vrednost ponovi
  for (const s of ["x + 3 = 7 = 4, x = 4", "x - 2 = 5 = 7, x = 7", "x/2 = 3 = 6, x = 6"]) assert.equal(stepVerdict(s, {}), null, s);
  // stavčna beseda pred napačnim računom: sodba ostane
  assert.equal(stepVerdict("dobim 7 · 8 = 54", {})?.wrong, true);
});

test("AUDIT-116: funkcije, oznake in koraki enačbe po pregledu #1255", () => {
  // funkcija ali oznaka pred računom (ni na seznamu stavčnih besed): brez sodbe kot na main
  // »in« (veznik) in ura po stavčni besedi (ponovni pregled #1255)
  for (const s of ["Seštejem 3 in 4 = 7", "3 in 4 = 7", "Stranici sta 3 in 4 = 7", "Razlika med 5 in 2 = 3", "in 3 = 4", "Ura je 23 + 2 = 1", "Ura je 11 + 3 = 2", "Zdaj je 15:30 + 2 = 17:30"]) assert.equal(stepVerdict(s, {}), null, s);
  for (const s of ["arcsin 1 = 2", "sinh 0 = 1", "sgn 5 = 2", "korak 1 = 2", "točka 1 = 2", "mod 7 = 3", "ura 23 + 2 = 1", "binarno 1 + 1 = 10"]) assert.equal(stepVerdict(s, {}), null, s);
  const pre = presolve("Reši enačbo $x^2 = 9$", { first: true });
  // nov primer z oznako ni korak te enačbe; korak za stavčno besedo se sodi kot brez nje (kot na main »x + 1 = 3«)
  assert.equal(stepVerdict("Primer 2x + 3 = 12", { pre, prevTutor: "Kaj dobiš?" }), null);
  assert.equal(stepVerdict("Potem x + 1 = 3", { pre, prevTutor: "Kaj dobiš?" })?.wrong, stepVerdict("x + 1 = 3", { pre, prevTutor: "Kaj dobiš?" })?.wrong);
  // »3²« pri preizkusu ni še eno število 2 ali 3: manjkajoča rešitev −3 ostane zaznana
  assert.equal(stepVerdict("x = 3, preverim 3² = 9", { pre, prevTutor: "Kaj dobiš?" })?.partial, true);
});
