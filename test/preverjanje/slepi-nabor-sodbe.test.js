// Slepi nabor 6. 12. 2026 (nit »Povečaj pokritost matematičnega preverjanja«, ločen agent): tri napačne sodbe
// stepVerdict na main. (1) in (2) »√2/2« je prep (public/scan/solvecore.js) prebral kot √(2/2) = 1, zato je bil pravilen
// račun »napačno«; zdaj koda pri dvoumnem »√a/b« (√a / b ali √(a/b)) ne sodi, kadar se branji razlikujeta. (3) »x = 3, x = -3 ni rešitev« pri x² = 9: zavrnjena prava rešitev je štela kot odgovor, sodba je bila
// »pravilno« namesto »nepopolno«.
import test from "node:test";
import assert from "node:assert/strict";
import { presolve } from "../../server/live-check.js";
import { stepVerdict, value } from "../../server/sodba-koraka.js";
import { prep } from "../../public/scan/solvecore.js";

const sodi = (naloga, odgovor) => stepVerdict(odgovor, { pre: presolve(naloga, { first: true, narrow: false }), prevTutor: "Kaj dobiš?", seen: naloga, turns: 2 });
const vrsta = (v) => (v ? (v.wrong ? "napačno" : v.partial ? "nepopolno" : "pravilno") : null);

test("dvoumen koren pred ulomkom (√a/b): brez sodbe, ko se branji razlikujeta", () => {
  assert.equal(value("√2/2"), null);
  assert.equal(value("10 · (√2/2)/(1/2)"), null);
  assert.equal(value("√9/4"), null);
  assert.equal(value("√(2)/2"), Math.SQRT1_2); // nedvoumno
  assert.ok(Math.abs(value("1/√2") - Math.SQRT1_2) < 1e-12);
  assert.equal(value("√1/1"), 1); // obe branji enaki
  assert.equal(prep("3/4·2/5"), "(3/4)*(2/5)");
});

test("slepi nabor s-140 in s-199: pravilen račun s korenom ni »napačno«", () => {
  assert.notEqual(vrsta(sodi("Trikotnik: a = 10, α = 30°, β = 45°. S sinusnim izrekom izračunaj b.", "b = a·sin β/sin α = 10 · (√2/2)/(1/2) = 10√2 ≈ 14,14")), "napačno");
  assert.notEqual(vrsta(sodi("Izračunaj kot med vektorjema a⃗ = (1, 0) in b⃗ = (1, 1).", "cos φ = 1/(1·√2) = √2/2\nφ = 45°")), "napačno");
  // »√9/4 = 3/2« za √(9/4): ni lažno »napačno« (pregled)
  assert.notEqual(vrsta(sodi("Izračunaj √(9/4).", "√9/4 = 3/2")), "napačno");
  // nedvoumna napaka s korenom ostane napaka
  assert.equal(vrsta(sodi("Izračunaj 10 · √(2)/2.", "10 · √(2)/2 = 10")), "napačno");
});

test("zavrnjena rešitev (»ni rešitev«, »odpade«) ne šteje kot odgovor", () => {
  const n = "Reši enačbo x^2 = 9.";
  for (const a of ["x = 3, x = -3 ni rešitev", "x = 3, -3 ni rešitev", "x1 = 3, x2 = -3 odpade", "x = 3, x = −3 ne ustreza"]) assert.equal(vrsta(sodi(n, a)), "nepopolno", a);
  // dvom v vprašanju ni zavrnitev: ne »nepopolno« (pregled)
  for (const a of ["x = 3, x = -3 ni pravilno?", "x = 3, x = -3 je odveč?", "x1 = 2, x2 = 3 ni dobro?"]) assert.notEqual(vrsta(sodi(n, a)), "nepopolno", a);
  for (const a of ["x = 3, x = -3", "x = ±3", "x = 3 in x = -3, oba ustrezata", "x = 3, x = -3 ni napačna"]) assert.equal(vrsta(sodi(n, a)), "pravilno", a);
  // le zavrnjena vrednost: brez sodbe kode
  assert.equal(sodi(n, "x = -3 ni rešitev"), null);
  // zavrnjena napačna vrednost (preizkus): odgovor je pravilen
  assert.equal(vrsta(sodi("Reši enačbo x^2 - 5x + 6 = 0.", "x = 2, x = 3, x = 1 ne ustreza")), "pravilno");
});
