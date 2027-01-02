// SEM-116, SEM-117 (nit »Odpravi matematične napake in uskladi jedro«, j 20. 12. 2026 »Sprejmi vse združljive«):
// pri zaokroženih podatkih je pravilen vsak odgovor, ki ga lahko dajo pravi podatki. Avtor naloge zapiše
// answer.interval = [lo, hi]; checkAnswer sprejme lo ≤ x ≤ hi (po pretvorbi enote). Brez polja vse ostane kot prej.
import { test } from "node:test";
import assert from "node:assert/strict";
import { checkAnswer } from "../../server/practice/check.js";
import * as MATH from "../../public/graph/math.js";

// Vadnica (strežnik) in Vadnica na telefonu (isti checkAnswer brez math, mobile/src/lib/offline.ts)
const POTI = { vadnica: (text) => ({ convert: true, text, math: MATH }), telefon: (text) => ({ convert: true, text }) };
const sodba = (pot, ans, text, vnos) => {
  const r = checkAnswer(ans, vnos, POTI[pot](text));
  return r.kind === "correct" || r.kind === "wrong" ? r.kind : `${r.kind}:${r.code}`;
};

const T116 = "V razredu 4.a je 25 dijakov s povprečno oceno 3,4, v razredu 4.b pa 23 dijakov s povprečno oceno 4,2. Kolikšna je povprečna ocena vseh dijakov? Zaokroži na dve decimalki.";
const A116 = { type: "number", value: 3.7833333333333337, decimals: 2, interval: [3.73, 3.83] };
const T117 = "Pravokotnik ima stranici 2,3 cm in 4,1 cm (izmerjeni na mm natančno). Izračunaj ploščino. Zaokroži na eno decimalko.";
const A117 = { type: "number", value: 9.43, decimals: 1, interval: [9.1, 9.8] };

for (const pot of Object.keys(POTI)) {
  test(`SEM-116 (${pot}): vsak odgovor v razponu je pravilen, zunaj napačen`, () => {
    for (const v of ["3,78", "3.78", "3,75", "3,81", "3,73", "3,83", "3,8"]) assert.equal(sodba(pot, A116, T116, v), "correct", v);
    for (const v of ["3,72", "3,84", "3,9"]) assert.notEqual(sodba(pot, A116, T116, v), "correct", v);
    // v razponu, a z več decimalkami, kot jih zahteva naloga: napaka zaokroževanja, ne »napačno«
    const r = checkAnswer(A116, "3,775", POTI[pot](T116));
    assert.equal(r.kind, "rounding");
    assert.equal(r.code, "chk.rounding");
    assert.equal(r.params.right, "3,78");
    assert.equal(checkAnswer(A116, "3,78333", POTI[pot](T116)).kind, "rounding");
    // premalo decimalk v razponu ostane napaka zaokroževanja kot pri točni vrednosti (3,7 ni v razponu)
    assert.equal(sodba(pot, A116, T116, "3,7"), sodba(pot, { ...A116, interval: undefined }, T116, "3,7"));
  });

  test(`SEM-117 (${pot}): 9,1 … 9,8 pravilno, 9,0 in 9,9 napačno`, () => {
    for (const v of ["9,4", "9,6", "9,1", "9,8", "9.6"]) assert.equal(sodba(pot, A117, T117, v), "correct", v);
    for (const v of ["9,0", "9,9", "10"]) assert.equal(sodba(pot, A117, T117, v), "wrong", v);
  });
}

test("SEM-117: brez polja interval ostane vse kot prej (9,6 napačno, 9,4 pravilno)", () => {
  const brez = { type: "number", value: 9.43, decimals: 1 };
  assert.equal(sodba("vadnica", brez, T117, "9,4"), "correct");
  assert.equal(sodba("vadnica", brez, T117, "9,6"), "wrong");
  assert.equal(sodba("vadnica", brez, T117, "9,1"), "wrong");
});

test("razpon z enoto: velja po pretvorbi enote", () => {
  const T = "Izmerjeni dolžini sta 0,75 m in 0,77 m. Kolikšna je skupna dolžina? Zaokroži na dve decimalki.";
  const A = { type: "number", value: 1.52, decimals: 2, unit: "m", interval: [1.5, 1.54] };
  for (const v of ["1,52 m", "1,50 m", "1,54 m", "150 cm", "153 cm"]) assert.equal(sodba("vadnica", A, T, v), "correct", v);
  for (const v of ["1,49 m", "1,55 m", "156 cm"]) assert.equal(sodba("vadnica", A, T, v), "wrong", v);
  assert.equal(sodba("vadnica", A, T, "1,52"), "unit:chk.addUnit"); // brez enote: kot prej
  // »v metrih« zahteva metre: 150 cm je zapis v napačni enoti (AUDIT-442), v metrih pa razpon velja kot zgoraj
  const Tm = T.replace("dolžina?", "dolžina v metrih?");
  assert.equal(sodba("vadnica", A, Tm, "150 cm"), "unit:chk.unit");
  assert.equal(sodba("vadnica", A, Tm, "1,50 m"), "correct");
});

test("neveljaven razpon se prezre (vse kot brez polja)", () => {
  const brez = { type: "number", value: 9.43, decimals: 1 };
  for (const iv of [[9.8, 9.1], [9.1], [9.1, 9.8, 10], ["9,1", "9,8"], [NaN, 9.8], [9.1, Infinity], "9,1 do 9,8", null]) {
    const a = { ...brez, interval: iv };
    for (const v of ["9,4", "9,6", "9,0", "9,8"]) assert.equal(sodba("vadnica", a, T117, v), sodba("vadnica", brez, T117, v), `${JSON.stringify(iv)} ${v}`);
  }
});

test("razpon ne spremeni preverjanja oblike in diagnoze napačnih odgovorov", () => {
  // nedokončan izračun z vrednostjo v razponu: še vedno »izračunaj do konca«, ne »pravilno«
  assert.equal(sodba("vadnica", A117, T117, "2,3 · 4,1"), sodba("vadnica", { ...A117, interval: undefined }, T117, "2,3 · 4,1"));
  // znana napačna pot (neuteženo povprečje 3,8 je v razponu SEM-116 → pravilno, ker ga dajo združljivi podatki)
  assert.equal(sodba("vadnica", A116, T116, "3,80"), "correct");
});

test("pregled: ulomek v razponu je »izračunaj do konca«, ne napačno", () => {
  assert.equal(sodba("vadnica", A116, T116, "181/48"), "format:chk.quotient"); // 3,7708
  assert.equal(sodba("vadnica", A116, T116, "227/60"), "format:chk.quotient"); // točna vrednost, kot prej
  assert.equal(sodba("vadnica", A116, T116, "200/48"), "wrong"); // 4,17 zunaj razpona
});

test("pregled: nezaokrožena vrednost, ki se zaokroži v razpon, je napaka zaokroževanja", () => {
  for (const [v, right] of [["3,8333", "3,83"], ["3,8349", "3,83"], ["3,7251", "3,73"]]) {
    const r = checkAnswer(A116, v, POTI.vadnica(T116));
    assert.equal(r.kind, "rounding", v);
    assert.equal(r.params.right, right, v);
  }
  assert.equal(sodba("vadnica", A116, T116, "3,8351"), "wrong"); // zaokroženo 3,84: zunaj
  assert.equal(sodba("vadnica", A116, T116, "3,7249"), "wrong"); // zaokroženo 3,72: zunaj
});

test("pregled: pri nalogi s piko (dot) je pravilno zaokroženo zapisano s piko", () => {
  const r = checkAnswer({ ...A116, dot: true }, "3.775", POTI.vadnica(T116));
  assert.equal(r.kind, "rounding");
  assert.equal(r.params.right, "3.78");
});
