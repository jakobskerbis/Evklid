// Jedro kot zadnje orodje sodbe v klepetu (server/preverjanje/jedro-klepet.js, j 22. 12. 2026).
import test from "node:test";
import assert from "node:assert/strict";
import { jedroKlepet } from "../../server/preverjanje/jedro-klepet.js";
import { sodbaKlepeta } from "../../server/preverjanje/sodba-klepeta.js";

const TANGENTA = "Zapiši enačbo tangente na graf f(x) = x^3 - 2x v točki z absciso 1.";
const TRAPEZ = "Trapez ima osnovnici 10 cm in 6 cm ter višino 4 cm. Izračunaj ploščino.";
const VALJ = "Izračunaj prostornino valja s polmerom 3 cm in višino 4 cm.";
const TANGENTA_K = "Zapiši enačbo tangente na krožnico s središčem S(0, 0) in polmerom 5 v točki T(3, 4).";
const izid = (text, naloga, tutor = "Kaj dobiš?") => {
  const v = jedroKlepet(text, { naloga, tutor })?.verdict;
  return v ? (v.wrong ? "napačno" : "pravilno") : null;
};

test("pravilen in napačen končni odgovor", () => {
  for (const [t, n, p] of [
    ["y = x - 2", TANGENTA, "pravilno"],
    ["y = x - 1", TANGENTA, "napačno"],
    ["S = 32 cm^2", TRAPEZ, "pravilno"],
    ["S = 64 cm^2", TRAPEZ, "napačno"],
    ["$V = 36\\pi$ cm³", VALJ, "pravilno"],
    ["Torej V = 12π cm^3.", VALJ, "napačno"],
    ["y = 2x - 8", "Zapiši enačbo tangente na graf f(x) = x^2 - 4x v točki z absciso 3.", "napačno"],
    ["f'(x) = 3x^2", "Odvajaj f(x) = x^3 - 2x.", "napačno"],
    ["f'(x) = 3x^2 - 5x", "Odvajaj f(x) = x^3 - 5x + 1.", "napačno"],
    ["f'(x) = 6x^2 + 2x", "Odvajaj f(x) = 2x^3 + 2x^2.", "napačno"],
    ["V = 2000π cm^3", "Izračunaj prostornino krogle s polmerom 10 cm.", "napačno"],
    ["120", "Na koliko načinov lahko iz 10 dijakov izberemo 3-člansko komisijo?", "pravilno"],
  ]) assert.equal(izid(t, n), p, t);
});

test("vmesni korak ali druga količina ni »napačno«", () => {
  for (const [t, n] of [
    ["y = -1", TANGENTA], // ordinata dotikališča
    ["k = 1", TANGENTA],
    ["f'(x) = 3x^2 - 2", TANGENTA],
    ["16", TRAPEZ], // vsota osnovnic
    ["(10 + 6)/2 = 8", TRAPEZ],
    ["9π", VALJ], // osnovna ploskev
    ["S = 9π cm^2", VALJ],
    ["S = 9π cm^2", "Izračunaj površino valja s polmerom 3 cm in višino 4 cm."],
    ["P(A) = 0,3", "Vržemo dve kocki. Kolikšna je verjetnost, da je vsota pik 7?"],
    ["x = 1", "Določi stacionarne točke funkcije f(x) = x^3 - 3x."],
    // pravilna enačba, ki ni odgovor: prepis funkcije, odvod, krožnica, nosilka polmera, dana premica (pregled #1617)
    ["y = x^3 - 2x", TANGENTA],
    ["y = 3x^2 - 2", TANGENTA],
    ["y = x", TANGENTA], // šele smerni koeficient
    ["x^2 + y^2 = 25", TANGENTA_K],
    ["4x - 3y = 0", TANGENTA_K],
    ["y = 3x - 4", "Zapiši enačbo premice, ki gre skozi T(2, 1) in je pravokotna na premico y = 3x - 4."],
    ["y = 3x - 4", "Zapiši enačbo premice, ki gre skozi T(2, 1) in je vzporedna s premico y = 3x - 4."],
    ["x^2/9 + y^2/25 = 1", "Zapiši enačbo elipse s polosema a = 5 in b = 3."],
    // zaokrožitev: π ≈ 3 ali zaokrožen koeficient ob π; »-2^4« je lahko mišljeno (-2)^4
    ["V = 108 cm^3", VALJ],
    ["V = 1333π cm^3", "Izračunaj prostornino krogle s polmerom 10 cm."],
    ["V = π·1333 cm^3", "Izračunaj prostornino krogle s polmerom 10 cm."],
    ["V = 1300π cm^3", "Izračunaj prostornino krogle s polmerom 10 cm."],
    ["S = 6π cm^2", "Izračunaj ploščino kroga s polmerom 2,5 cm."],
    ["$a_5 = -\\frac{1}{2}^4$", "Geometrijsko zaporedje ima a1 = 1 in q = -1/2. Izračunaj a5."],
    // odvod kvadratne funkcije pri tangenti, odvod brez oklepaja okrog števca, neizračunan eksponent
    ["y = 2x - 4", "Zapiši enačbo tangente na graf f(x) = x^2 - 4x v točki z absciso 3."],
    ["f'(x) = 1·(x-1) - (x+1)·1/(x-1)^2", "Odvajaj f(x) = (x + 1)/(x - 1)."],
    ["f'(x) = 3x^3-1 - 2", "Odvajaj f(x) = x^3 - 2x."],
    ["f'(x) = 3x - (3x + 2)/x^2", "Odvajaj f(x) = (3x + 2)/x."],
    ["f'(x) = 2 - x/x^3", "Odvajaj f(x) = (x - 1)/x^2."],
    ["y = 2x - 2·2", "Zapiši enačbo tangente na graf f(x) = x^2 - 4x v točki z absciso 3."],
    ["a5 = -2^4", "Geometrijsko zaporedje ima a1 = 1 in q = -2. Izračunaj a5."],
  ]) assert.equal(izid(t, n), null, t);
});

test("mešano število v TeX ni zmnožek: brez sodbe", () => {
  for (const [t, n] of [
    ["$a_2 = 2\\frac{1}{2}$", "Aritmetično zaporedje ima a1 = 1/2 in d = 1/2. Izračunaj a2."],
    ["$a_5 = 1\\frac{5}{6}$", "Aritmetično zaporedje ima a1 = 1/2 in d = 1/3. Izračunaj a5."],
    ["$S = 10\\dfrac{1}{2}$ cm²", "Trapez ima osnovnici 4 cm in 3 cm ter višino 3 cm. Izračunaj ploščino."],
    ["$a_2 = 2\\ \\frac{1}{2}$", "Aritmetično zaporedje ima a1 = 1/2 in d = 1/2. Izračunaj a2."],
    ["$a_2 = 2~\\frac{1}{2}$", "Aritmetično zaporedje ima a1 = 1/2 in d = 1/2. Izračunaj a2."],
    ["$a_5 = 1\\left(\\frac{5}{6}\\right)$", "Aritmetično zaporedje ima a1 = 1/2 in d = 1/3. Izračunaj a5."],
    ["a5 = 1 (5/6)", "Aritmetično zaporedje ima a1 = 1/2 in d = 1/3. Izračunaj a5."],
    ["S = 10$\\frac{1}{2}$ cm²", "Trapez ima osnovnici 4 cm in 3 cm ter višino 3 cm. Izračunaj ploščino."],
    ["f'(x) = x", "Odvajaj $f(x) = 1\\frac{1}{2}x^2$."],
  ]) assert.equal(izid(t, n), null, t);
  assert.equal(izid("$a_5 = \\frac{11}{6}$", "Aritmetično zaporedje ima a1 = 1/2 in d = 1/3. Izračunaj a5."), "pravilno");
});

test("dolga števila za ulomkovo črto ne ustavijo strežnika", () => {
  const t0 = performance.now();
  for (const k of [30, 120, 250]) izid(`V = 1/${"3".repeat(k)} + 1/2·3`, VALJ);
  for (const clen of ["x^11", "3^22", "x¹¹", "(x)^12"]) for (const k of [24, 40, 70]) izid(`V = 1/${clen.repeat(k)} + 1/2·3`, VALJ);
  assert.ok(performance.now() - t0 < 500);
});

test("inštruktor sprašuje po drugem: brez sodbe", () => {
  for (const tutor of ["Koliko je $r^2$?", "Kolikšna je osnovna ploskev?", "Koliko je 3 na kvadrat?", "Kaj pa, če bi bil polmer dvakrat večji?", "Seštej osnovnici."])
    for (const t of ["V = 36π cm^3", "V = 12π cm^3"]) assert.equal(izid(t, VALJ, tutor), null, `${tutor} ${t}`);
  // vprašanje po metodi: potrditev da, »napačno« ne
  assert.equal(izid("V = 12π cm^3", VALJ, "Kateri obrazec uporabiš?"), null);
  assert.equal(izid("V = 36π cm^3", VALJ, "Kateri obrazec uporabiš?"), "pravilno");
  assert.equal(izid("V = 36π cm^3", VALJ, ""), "pravilno");
});

test("odprta pravila: brez enote, brez »+ C«, stacionarne točke brez ordinate", () => {
  for (const [t, n, p] of [
    ["V = 36π", VALJ, null], ["36π cm^3", VALJ, "pravilno"],
    ["x^4/4", "Izračunaj ∫ x^3 dx", null], ["x^4/4 + C", "Izračunaj ∫ x^3 dx", "pravilno"],
    ["x = 1 in x = -1", "Določi stacionarne točke funkcije f(x) = x^3 - 3x.", null],
    ["S = 25π", "Izračunaj ploščino kroga s polmerom 5 cm.", null], ["S = 25π cm^2", "Izračunaj ploščino kroga s polmerom 5 cm.", "pravilno"],
  ]) assert.equal(izid(t, n), p, t);
  // vprašanje po začetku: vmesni korak ni »napačno«
  assert.equal(izid("S = 16", TRAPEZ, "Kako bi začel?"), null);
});

test("dvom, vprašanje, več vrstic ali zaokrožen odgovor: brez sodbe", () => {
  for (const t of ["V ni 12π", "V = 12π?", "mogoče V = 12π", "V = 12π\nV = 36π", "V = 113,1 cm^3", "V = 12 cm^3 ali 36π cm^3", "V = π · 9 · 4"])
    assert.equal(izid(t, VALJ), null, t);
});

test("pot klepeta: jedro presodi, stikalo 0 ga izklopi", async () => {
  const args = { text: "y = x - 1", isFirst: false, claimAsked: true, earlier: [TANGENTA], zgodovina: [], prevTutorText: "Odlično. Zapiši enačbo tangente.", stepVerdict: () => null, presolve: () => null, looksLikeTask: () => false, cas: async () => ({ ok: null, why: "" }) };
  const old = process.env.EVKLID_JEDRO_BESEDILO;
  try {
    delete process.env.EVKLID_JEDRO_BESEDILO;
    const v = (await sodbaKlepeta(args))?.verdict;
    assert.equal(v?.wrong, true);
    assert.equal(v.izvor, "jedro");
    process.env.EVKLID_JEDRO_BESEDILO = "0";
    assert.ok(!(await sodbaKlepeta(args))?.verdict);
  } finally {
    if (old === undefined) delete process.env.EVKLID_JEDRO_BESEDILO;
    else process.env.EVKLID_JEDRO_BESEDILO = old;
  }
});
