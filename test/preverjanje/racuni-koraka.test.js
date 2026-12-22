// Računi, kotne funkcije in pretvorbe enot v učenčevem koraku (server/preverjanje/racuni-koraka.js, j 10. 12. 2026).
import { test } from "node:test";
import assert from "node:assert/strict";
import { racuniKoraka } from "../../server/preverjanje/racuni-koraka.js";
import { sodbaKlepeta } from "../../server/preverjanje/sodba-klepeta.js";

test("napačen račun, kotna funkcija, enota ali pretvorba: napačno", () => {
  for (const t of [
    "c^2 = 49 + 25 - 2*7*5*cos120 = 74 - 35 = 39, c = 6,24 cm",
    "2,5 m in 0,8 m, ploščina je 2,5 * 0,8 = 20 m^2",
    "72 km/h = 72 * 3,6 = 259,2 m/s",
    "500 m^3 = 50 000 litrov",
    "V = 64 cm^3 = 0,64 litra",
    "8 je 2^3, 4^3 je 2^5, skupaj 2^8, torej 8",
    "tan 135° = 1",
    "log 1000 = 30",
    "0! = 0",
  ]) assert.equal(racuniKoraka(t)?.wrong, true, t);
});

test("pravilen račun ali zapis z dvema branjema: brez sodbe (koda tu nikoli ne potrdi)", () => {
  for (const t of [
    "c^2 = 49 + 25 - 2*7*5*cos60 = 74 - 35 = 39, c = 6,24 cm",
    "S = 1/2 * 6 * 8 * sin 30 = 12 cm^2",
    "72 km/h = 72 / 3,6 = 20 m/s",
    "1 m^2 = 10 000 cm^2, torej 35 000 cm^2",
    "x = ln7/2 ≈ 0,973",
    "21/28 = 0,75 = 75 %",
    "1/36 ≈ 2,8 %",
    "(2+3+3+4+5+5)/6 = 22/6 = 3,67",
    "b = 10 * 0,5 / 0,707 = 7,07 cm",
    "x + 3 = 7 = 4",
    "prej je stal 102 + 15 % = 117,30 €",
    "preizkus pri x = 2: 4 - 10 + 6 = 0",
    "Reši enačbo 2x + 1 = 7. 2·3 + 1 = 7",
    "Izračunaj 3/4 −\n1/6 = 7/12",
    "${2^{3}}^{2} = 64$",
    "$\\sqrt(16) \\cdot 2 = 8$",
    "Ni res, da je 2 + 2 = 5",
    "ne vem, ali je 4^3 = 2^5",
  ]) assert.equal(racuniKoraka(t), null, t);
});

test("TeX ulomki se berejo", () => {
  assert.equal(racuniKoraka("$\\frac{2}{4} + \\frac{1}{4} = \\frac{5}{4}$")?.wrong, true);
  assert.equal(racuniKoraka("$\\frac {2}{4} + \\frac {1}{4} = \\frac {3}{4}$"), null);
});

test("ovoj sodbe v klepetu: orodje le za stikalom in le za poznejši korak", async () => {
  const prej = process.env.EVKLID_RACUNI_KORAKA;
  const cas = async () => ({ ok: false });
  const args = { text: "2,5 * 0,8 = 20 m^2", isFirst: false, claimAsked: true, earlier: ["Izračunaj ploščino pravokotnika 250 cm × 80 cm v m²."], prevTutorText: "Najprej zapiši obe dolžini v isti enoti.", stepVerdict: () => null, presolve: () => null, looksLikeTask: () => true, cas };
  try {
    // privzeto vklopljeno (j 16. 12., kartica »Združi in vklopi vseh 5«); EVKLID_RACUNI_KORAKA=0 izklopi
    process.env.EVKLID_RACUNI_KORAKA = "0";
    assert.equal((await sodbaKlepeta(args))?.verdict ?? null, null);
    delete process.env.EVKLID_RACUNI_KORAKA;
    assert.equal((await sodbaKlepeta(args))?.verdict?.wrong, true);
    assert.equal((await sodbaKlepeta({ ...args, claimAsked: false }))?.verdict ?? null, null);
  } finally {
    if (prej === undefined) delete process.env.EVKLID_RACUNI_KORAKA;
    else process.env.EVKLID_RACUNI_KORAKA = prej;
  }
});

test("33. pregled: periodična decimalka, π ≈ 3,14, zaokrožitev na veljavne cifre: brez sodbe", () => {
  for (const t of ["1 : 6 = 0,1(6)", "0,8(3) = 5/6", "1/3 = 0,333…", "π · 30² = 2826", "π · 30² = 2830", "1000/3 ≈ 330", "1234 · 5 ≈ 6200"])
    assert.equal(racuniKoraka(t), null, t);
  assert.equal(racuniKoraka("1234 · 5 ≈ 6300")?.wrong, true);
});

test("35. pregled: merilo načrta, šolski zapis odstotka, »16^1/2«: brez sodbe", () => {
  for (const t of ["Merilo 1 : 100\n4 cm = 4 m", "Načrt je narisan v merilu 1 : 200, zato 3 cm = 6 m.", "4 cm = 4 m", "12/48 · 100 = 25 %", "16^1/2 = 4", "√9+16 = 5"])
    assert.equal(racuniKoraka(t), null, t);
  assert.equal(racuniKoraka("12/48 · 100 = 30 %")?.wrong, true);
});

test("36. pregled: alineja ali minus, deljenje s »2π«, površna tekoča veriga: brez sodbe", () => {
  for (const t of ["- 3 + 4 = 7\n- 7 · 2 = 14", "– 2 · 3 = 6", "360/2π = 57,3", "1/2π ≈ 0,16", "6/2(1 + 2) = 1", "9 + 16 = √25 = 5", "1/2 + 1/3 = 5/6 · 6 = 5"])
    assert.equal(racuniKoraka(t), null, t);
  assert.equal(racuniKoraka("• 7 · 2 = 15")?.wrong, true);
});

test("37. pregled: zaokrožen vmesni člen, »sin π/6«, koren nad produktom: brez sodbe; velika napaka ostane", () => {
  for (const t of ["10 · sin 20° = 10 · 0,34 = 3,4", "√2 · 3 ≈ 1,4 · 3 ≈ 4,2", "4 · cos 5° = 4 · 1 = 4", "1/3 · 9 = 0,33 · 9 = 2,97", "sin π/6 = 1/2", "sin 2·30° = sin 60° = 0,87", "√16·4 = 8", "∛8·27 = 6"])
    assert.equal(racuniKoraka(t), null, t);
  assert.equal(racuniKoraka("c^2 = 49 + 25 - 2*7*5*cos120 = 74 - 35 = 39")?.wrong, true);
});

test("38. pregled: sklepni račun z %, zaokrožen odstotek, negativen kot brez stopinj, »÷« z ulomkom: brez sodbe", () => {
  for (const t of ["1 % = 80 : 100 = 0,8 €", "15 % = 15 · 0,8 = 12 €", "1/3 · 100 = 33,3 %", "13/17 · 100 ≈ 76 %", "sin(-30) = -0,5", "cos -60 = 0,5", "6 ÷ 2/3 = 6 · 3/2 = 9"])
    assert.equal(racuniKoraka(t), null, t);
});

test("39. pregled: ostanek, razmerje treh členov, pika na koncu, klicaj, pika kot množenje, »1/2·3«: brez sodbe", () => {
  for (const t of ["23 : 4 = 5, ostanek 3", "198 : 54 = 3; ost. 36", "6 : 9 : 15 = 2 : 3 : 5", "a : b : c = 12 : 18 : 24 = 2 : 3 : 4",
    "Dobim 2000 · (1 + 3/100)^3 ≈ 2185.", "17/3 ≈ 6!", "2.5 + 3 = 13", "1/2·3 = 1/6"])
    assert.equal(racuniKoraka(t), null, t);
  for (const t of ["12/48 · 100 = 30 %", "2.5 + 3 = 9", "3 + 4 = 8."]) assert.equal(racuniKoraka(t)?.wrong, true, t);
});

test("40. pregled: merilo brez besede »merilo« (razmerje ni potenca 10, ista enota): brez sodbe; napačna pretvorba ostane", () => {
  for (const t of ["1 cm = 5 m", "3 cm = 6 m", "1 cm = 50 cm"]) assert.equal(racuniKoraka(t), null, t);
  for (const t of ["2,5 m = 25 cm", "72 km/h = 72 * 3,6 = 259,2 m/s"]) assert.equal(racuniKoraka(t)?.wrong, true, t);
});

test("41. pregled: tekoča veriga z zaokroženo glavo ali vmesnim členom: brez sodbe; napačen konec ostane napaka", () => {
  for (const t of ["√2 = 1,41 · 3 = 4,23", "1,05^10 = 1,63 · 1000 = 1630", "sin 25° = 0,42 · 12 = 5,04", "22 : 7 = 3,14 · 2 = 6,28", "1/3 · 300 = 0,33 · 300 = 100"])
    assert.equal(racuniKoraka(t), null, t);
  for (const t of ["√2 = 1,41 · 3 = 5", "√2 = 1,51 · 3 = 4,53", "1/3 · 300 = 0,33 · 300 = 120"]) assert.equal(racuniKoraka(t)?.wrong, true, t);
});

test("MAT-14: potenca kotne funkcije pred argumentom (»sin^2(30)«) brez sodbe", () => {
  for (const t of ["sin^2(30) = 0,25", "cos^2(60) = 0,25", "tg^2(45) = 1", "tan^2(60) = 3", "1 - cos^2(60) = 0,75", "2 sin^2(30) = 0,5", "$\\sin^2(30) = \\frac{1}{4}$", "sin^2(30) = 0,3"])
    assert.equal(racuniKoraka(t), null, t);
});

test("MAT-14: zunanji oklepaj okoli kotne funkcije ostane (»(sin 30)^2 = 0,25«) in ni napaka", () => {
  for (const t of ["(sin 30)^2 = 0,25", "(cos 60)^2 = 0,25", "(sin 30) = 0,5", "2(sin 30) = 1", "(tg 45)^3 = 1", "(sin(30))^2 = 0,25"])
    assert.notEqual(racuniKoraka(t)?.wrong, true, t);
  for (const t of ["(sin 30)^2 = 0,5", "2(sin 30) = 2"]) assert.equal(racuniKoraka(t)?.wrong, true, t);
});

test("MAT-14: kot kot izraz v oklepaju (»sin(180 - 30)«) brez sodbe, ker branja v stopinjah ne dodamo", () => {
  for (const t of ["sin(180 - 30) = 0,5", "cos(180 - 60) = -0,5", "sin(90 - 60) = 0,5", "cos(2·60) = -0,5", "tg(180 + 45) = 1", "sin(90/3) = 0,5", "sin(30^2) = 0", "sin((30)) = 0,5"])
    assert.equal(racuniKoraka(t), null, t);
  assert.equal(racuniKoraka("sin(180° - 30°) = 0,7")?.wrong, true);
});
