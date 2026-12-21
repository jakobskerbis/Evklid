// AUDIT-237 (P1, j 21. 12. 2026): sodba končne vrednosti v klepetu je dopuščala eno enoto zadnjega zapisanega mesta,
// zato je bil pri »Reši 4x = 10« odgovor »x = 2,4« ali »x = 2,6« »pravilno« (točno 2,5). Zdaj je pravilna le točna,
// pravilno zaokrožena ali odrezana vrednost; napačna smer zaokrožitve (»1,42« za √2) ostane brez sodbe kode.
import test from "node:test";
import assert from "node:assert/strict";
import { presolve, claimNote } from "../../server/live-check.js";
import { stepVerdict } from "../../server/sodba-koraka.js";
import { zaokrozitev, zaokrozitevResitve } from "../../server/preverjanje/zaokrozitev.js";

const sodba = (naloga, korak) => {
  const v = stepVerdict(korak, { pre: presolve(naloga, { first: true }), prevTutor: "", seen: naloga, turns: 1 });
  return v ? (v.wrong ? "napačno" : "pravilno") : null;
};
const opomba = (naloga, korak) => {
  const n = claimNote(korak, presolve(naloga, { first: true }));
  return n ? (/is WRONG/.test(n) ? "napačno" : "pravilno") : null;
};

test("AUDIT-237: sosednja decimalka točne končne rešitve je napačna", () => {
  for (const [naloga, korak] of [
    ["Reši 4x = 10", "x = 2,4"], ["Reši 4x = 10", "x = 2,6"], ["Reši 4x = 10", "$x = 2{,}4$"], ["Reši 4x = 10", "x = 2.4"],
    ["Reši 2x = 5", "x = 2,4"], ["Reši 6x = 15", "x = 2,6"], ["Reši 8x = 2", "x = 0,24"], ["Reši 8x = 2", "x = 0,26"],
    ["Reši 2x = 7", "x = 3,4"], ["Reši 2x = 6", "x = 2,9"], ["Reši 2x = 6", "x = 3,1"], ["Reši 4x = -10", "x = -2,4"],
  ]) {
    assert.equal(sodba(naloga, korak), "napačno", `${naloga} | ${korak}`);
    assert.equal(opomba(naloga, korak), "napačno", `${naloga} | ${korak} (claimNote)`);
  }
});

test("AUDIT-237: točna, zaokrožena in odrezana vrednost ostanejo pravilne", () => {
  for (const [naloga, korak] of [
    ["Reši 4x = 10", "x = 2,5"], ["Reši 4x = 10", "x = 2,50"], ["Reši 8x = 2", "x = 0,25"], ["Reši 2x = 6", "x = 3,0"],
    ["Reši 3x = 2", "x = 0,67"], ["Reši 3x = 2", "x = 0,66"], ["Reši 3x = 2", "x = 0,667"], ["Reši 3x = 2", "x = 0,7"],
    ["Reši 7x = 1", "x = 0,14"], ["Reši 7x = 1", "x = 0,143"], ["Reši 3x = -2", "x = -0,67"], ["Reši 3x = -2", "x = -0,66"],
    ["Reši 3x + 2 = 12", "x = 3,33"], ["Reši 3x + 2 = 12", "x = 3,3"],
    // dolga odrezana vrednost (pregled PR: relativna toleranca jo je štela za končen zapis)
    ["Reši 3x = 20", "x = 6,66666666"], ["Reši 3x = 140", "x = 46,6666666"], ["Reši 3x = 140", "x = 46,6666667"], ["Reši 7x = 3801,8", "x = 543,114285"],
    ["Reši 4x = 10", "x = 5/2"], ["Reši 4x = 10", "x = 2,5 cm"], ["Reši x^2 = 4", "x = ±2"],
  ]) {
    assert.equal(sodba(naloga, korak), "pravilno", `${naloga} | ${korak}`);
  }
});

test("AUDIT-237: do ene enote zadnjega mesta, a ne zaokroženo ne odrezano, je brez sodbe kode; več kot ena enota je napačno", () => {
  for (const [naloga, korak] of [["Reši 7x = 1", "x = 0,15"], ["Reši 3x = 1", "x = 0,34"], ["Reši 3x = -1", "x = -0,34"], ["Reši 3x = 1", "x = 0,4"], ["Reši 25x = 1", "x = 0,0"], ["Reši 3x = 3754", "x = 1251,34"]]) {
    assert.equal(opomba(naloga, korak), null, `${naloga} | ${korak}`);
    assert.notEqual(sodba(naloga, korak), "pravilno", `${naloga} | ${korak}`);
  }
  for (const [naloga, korak] of [["Reši 3x = 2", "x = 0,65"], ["Reši 3x = 2", "x = 0,68"], ["Reši 3x = 2", "x = 0,668"], ["Reši 3x = 2", "x = 0,5"], ["Reši x^2 = 4", "x = ±2,1"], ["Reši x^2 - 5x + 6 = 0", "x = 2,1"], ["Reši 4x = 10", "x = 2,4 cm"], ["Reši 4x = 10", "x = 2,49"]]) {
    assert.equal(opomba(naloga, korak), "napačno", `${naloga} | ${korak}`);
  }
});

test("AUDIT-237: račun (»Izračunaj«) potrdi le točno, zaokroženo ali odrezano vrednost", () => {
  const A = "Izračunaj 1 : 4 + 9 : 4"; // 2,5
  const B = "Izračunaj 12,5 · 20 + 0 · 3"; // 250
  const C = "Izračunaj 1 : 3 + 1 : 3"; // 2/3
  for (const k of ["2,5", "2,50"]) assert.equal(opomba(A, k), "pravilno", k);
  for (const k of ["250", "250,0"]) assert.equal(opomba(B, k), "pravilno", k);
  for (const k of ["0,67", "0,66", "0,667", "0,6667"]) assert.equal(opomba(C, k), "pravilno", k);
  // prej »pravilno«: ena enota zadnjega mesta, pomnožena z velikostjo rezultata (pri 250 kar ±25). Drugačno število
  // je pri računu lahko vmesni rezultat, zato koda tu ne reče »napačno«, ampak ne sodi.
  for (const k of ["2,4", "2,6"]) assert.equal(opomba(A, k), null, k);
  for (const k of ["240,5", "262,5", "249,9"]) assert.equal(opomba(B, k), null, k);
  for (const k of ["0,68", "0,65"]) assert.equal(opomba(C, k), null, k);
  for (const [n, k] of [["Izračunaj 1000 · 3 + 700", "3400,0"], ["Izračunaj 48 · 52 − 96", "2600,0"], ["Izračunaj 3 · 0,7 + 1", "3,2"]]) assert.notEqual(opomba(n, k), "pravilno", `${n} | ${k}`);
  assert.equal(opomba("Izračunaj 140 : 3 + 0 · 2", "46,6666666"), "pravilno");
  assert.equal(opomba("Izračunaj 1 : 7 + 0 · 2", "0,15"), null);
});

test("zaokrozitev: pravilo", () => {
  const z = (zapis, y) => zaokrozitev(Number(zapis.replace(",", ".")), zapis, y);
  for (const [zapis, y] of [["2,5", 2.5], ["0,67", 2 / 3], ["0,66", 2 / 3], ["1,41", Math.SQRT2], ["1,414", Math.SQRT2], ["3,14", Math.PI], ["0,13", 0.125], ["0,12", 0.125], ["543,114285", 3801.8 / 7], ["6,66666666", 20 / 3], ["-1,41", -Math.SQRT2], ["3", 3], ["0,3", 0.3], ["1234,57", 1234.5678]]) assert.equal(z(zapis, y), "da", `${zapis} za ${y}`);
  for (const [zapis, y] of [["2,4", 2.5], ["2,6", 2.5], ["0,2", 0.3], ["0,4", 0.3], ["2,9", 3], ["3,1", 3], ["0,65", 2 / 3], ["4", 3], ["3", 10 / 3], ["1,41", -Math.SQRT2], ["0,24", 0.25]]) assert.equal(z(zapis, y), "ne", `${zapis} za ${y}`);
  for (const [zapis, y] of [["1,42", Math.SQRT2], ["0,34", 1 / 3], ["3,15", Math.PI], ["0,1", 0.04], ["0,0", 0.04], ["0,00", 0.004], ["-1,42", -Math.SQRT2]]) assert.equal(z(zapis, y), "nejasno", `${zapis} za ${y}`);
  assert.equal(zaokrozitev(NaN, "1,5", 1.5), "ne");
  const sols = [{ v: "x", x: -Math.SQRT2 }, { v: "x", x: Math.SQRT2 }, { v: "y", x: 2.5 }];
  assert.equal(zaokrozitevResitve("x", 1.41, "1,41", sols), "da");
  assert.equal(zaokrozitevResitve("x", 1.42, "1,42", sols), "nejasno");
  assert.equal(zaokrozitevResitve("y", 2.4, "2,4", sols), "ne");
  assert.equal(zaokrozitevResitve("z", 2.5, "2,5", sols), "ne");
});
