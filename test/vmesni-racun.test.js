// AUDIT-116: napačen vmesni račun sredi izpeljave ostane brez sodbe (zlati nabor 1. 12. 2026, astra-04-preveri-logaritem:
// učenec zapiše 2³ = 9 in x² − 2x − 9 = 0, inštruktor izpeljavo potrdi). Vzroki: nadpisana števila (»2³«) niso bila
// potenca, beseda pred presledkom (»Torej 2^3 = 9«) je zapis izločila kot »j2^3«, veriga za izrazom z neznanko
// (»x(x-2) = 2^3 = 9«) pa se ni presojala.
import test from "node:test";
import assert from "node:assert/strict";
import { arithmeticErrors, stepVerdict } from "../server/sodba-koraka.js";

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
