// Jedro kot zadnje orodje sodbe v klepetu (server/preverjanje/jedro-klepet.js, j 22. 12. 2026).
import test from "node:test";
import assert from "node:assert/strict";
import { jedroKlepet } from "../../server/preverjanje/jedro-klepet.js";
import { sodbaKlepeta } from "../../server/preverjanje/sodba-klepeta.js";

const TANGENTA = "Zapiši enačbo tangente na graf f(x) = x^3 - 2x v točki z absciso 1.";
const TRAPEZ = "Trapez ima osnovnici 10 cm in 6 cm ter višino 4 cm. Izračunaj ploščino.";
const VALJ = "Izračunaj prostornino valja s polmerom 3 cm in višino 4 cm.";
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
  ]) assert.equal(izid(t, n), null, t);
});

test("inštruktor sprašuje po drugem: brez sodbe", () => {
  for (const tutor of ["Koliko je $r^2$?", "Kolikšna je osnovna ploskev?", "Koliko je 3 na kvadrat?", "Kaj pa, če bi bil polmer dvakrat večji?", "Seštej osnovnici."])
    for (const t of ["V = 36π cm^3", "V = 12π cm^3"]) assert.equal(izid(t, VALJ, tutor), null, `${tutor} ${t}`);
  assert.equal(izid("V = 12π cm^3", VALJ, "Kateri obrazec uporabiš?"), "napačno");
  assert.equal(izid("V = 36π cm^3", VALJ, ""), "pravilno");
});

test("odprta pravila: brez enote, brez »+ C«, stacionarne točke brez ordinate", () => {
  for (const [t, n, p] of [
    ["V = 36π", VALJ, null], ["36π cm^3", VALJ, "pravilno"],
    ["x^4/4", "Izračunaj ∫ x^3 dx", null], ["x^4/4 + C", "Izračunaj ∫ x^3 dx", "pravilno"],
    ["x = 1 in x = -1", "Določi stacionarne točke funkcije f(x) = x^3 - 3x.", null],
    ["p = 5", "Izračunaj ploščino kroga s polmerom 5 cm.", null],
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
