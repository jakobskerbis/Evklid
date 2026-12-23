// AUDIT-289 (P2, 23. 12. 2026): pri zelo majhnem rezultatu je absolutni prag 1e-9 potrdil tudi 0 ali desetkratnik
// (»10^(-6) · 10^(-5)« z odgovorom 0,0000000001).
// AUDIT-303 (P3): »4!« pri kombinatoriki je jedro prebralo kot 4; tangenta in stacionarna točka v točki, kjer dvojni
// ulomek (»1/(1/x)« v 0) ni definiran.
import test from "node:test";
import assert from "node:assert/strict";
import { presolve, claimNote, looksLikeTask } from "../../server/live-check.js";
import { stepVerdict } from "../../server/sodba-koraka.js";
import { zaokrozitev, zaokrozitevResitve } from "../../server/preverjanje/zaokrozitev.js";
import { jedroKlepet } from "../../server/preverjanje/jedro-klepet.js";
import { sodbaBesedila } from "../../server/preverjanje/jedro/razvrsti.js";
import { sodbaKlepeta } from "../../server/preverjanje/sodba-klepeta.js";

const izid = (v) => (v ? (v.wrong ? "napačno" : "pravilno") : null);
const korak = (naloga, k) => izid(stepVerdict(k, { pre: presolve(naloga, { first: true }), prevTutor: "", seen: naloga, turns: 1 }));
const opomba = (naloga, k) => {
  const n = claimNote(k, presolve(naloga, { first: true }));
  return n ? (/is WRONG/.test(n) ? "napačno" : "pravilno") : null;
};
const jedro = (naloga, k) => izid(jedroKlepet(k, { naloga, tutor: "Kaj dobiš?" })?.verdict);

test("AUDIT-289: zelo majhen rezultat ne potrdi 0 in ne napačnega desetkratnika", () => {
  for (const [naloga, k] of [
    ["Izračunaj 10^(-6) * 10^(-5)", "0,0000000001"], ["Izračunaj 10^(-6) * 10^(-5)", "0,000000000001"], ["Izračunaj 10^(-6) * 10^(-5)", "0"],
    ["Izračunaj 2 * 10^(-6) * 3 * 10^(-6)", "0,00000000006"], ["Izračunaj 1,6 · 10^(-19) · 2", "0"], ["Izračunaj 1,6 · 10^(-19) · 2", "0,0"],
    ["Izračunaj 1 : 2500000000 + 0 · 2", "0,0000000008"], ["Izračunaj 1 : 2500000000 + 0 · 2", "0"],
  ]) {
    assert.notEqual(korak(naloga, k), "pravilno", `${naloga} | ${k}`);
    assert.notEqual(opomba(naloga, k), "pravilno", `${naloga} | ${k} (claimNote)`);
  }
  for (const k of ["x = 0,000000004", "x = 0,0000000055", "x = 0"]) assert.equal(korak("Reši enačbo 1000000000x = 5", k), "napačno", k);
});

test("AUDIT-289: pravilen zelo majhen rezultat ostane pravilen", () => {
  for (const [naloga, k] of [
    ["Izračunaj 10^(-6) * 10^(-5)", "0,00000000001"], ["Izračunaj 2 * 10^(-6) * 3 * 10^(-6)", "0,000000000006"],
    ["Izračunaj 1 : 2500000000 + 0 · 2", "0,0000000004"], ["Izračunaj 6,67 · 10^(-11) · 2", "0,0000000001334"],
    ["Izračunaj 6,67 · 10^(-11) · 2", "0,00000000013"], ["Reši enačbo 1000000000x = 5", "x = 0,000000005"],
  ]) assert.equal(korak(naloga, k), "pravilno", `${naloga} | ${k}`);
});

test("AUDIT-289: zaokrozitev meri relativno; 0 proti skoraj 0 ne sodi", () => {
  assert.equal(zaokrozitev(0, "0", 0), "da");
  assert.equal(zaokrozitev(0, "0,00", 0), "da");
  assert.equal(zaokrozitev(0.01, "0,01", 0), "ne");
  assert.equal(zaokrozitev(0, "0", 1e-17), "nejasno");
  assert.equal(zaokrozitev(0, "0,00", 4e-10), "nejasno");
  assert.equal(zaokrozitev(4e-10, "0,0000000004", 4e-10 * (1 + 1e-15)), "da");
  assert.equal(zaokrozitev(1e-10, "1e-10", 1e-11), "ne");
  assert.equal(zaokrozitev(6000000002, "6000000002", 6000000001), "ne");
  assert.equal(zaokrozitev(6000000001, "6000000001,0", 6000000001), "da");
  assert.equal(zaokrozitev(0.1 + 0.2, "0,3", 0.3), "da");
  assert.equal(zaokrozitevResitve("x", 8e-10, "0,0000000008", [{ v: "x", x: 4e-10 }]), "ne");
});

test("AUDIT-303: število s klicajem pri kombinatoriki ni potrjeno (4! = 24)", async () => {
  const komisija = "Na koliko načinov lahko iz 4 dijakov izberemo 1-člansko komisijo?";
  const klepet = async (text) => izid((await sodbaKlepeta({ text, isFirst: false, claimAsked: true, earlier: [komisija], zgodovina: [], textOf: String, taskMsg: komisija, firstPre: presolve(komisija, { first: true, narrow: false }), prevTutorText: "Kaj dobiš?", stepVerdict, presolve, looksLikeTask }))?.verdict);
  for (const k of ["4!", "$4!$", "4 !", "4!.", "(4)!"]) {
    assert.equal(jedro(komisija, k), null, k);
    assert.equal(await klepet(k), null, `${k} (klepet)`);
  }
  assert.equal(await klepet("4"), "pravilno");
  assert.equal(jedro("Na koliko načinov lahko iz 6 dijakov izberemo 3-člansko komisijo?", "20!"), null);
  assert.equal(jedro(komisija, "4"), "pravilno");
  assert.equal(jedro(komisija, "4."), "pravilno");
});

test("AUDIT-303: tangenta in stacionarna točka zunaj definicijskega območja dvojnega ulomka", () => {
  const tangenta = (f, x0) => `Zapiši enačbo tangente na graf funkcije f(x) = ${f} v točki z absciso ${x0}.`;
  for (const [f, x0, k] of [["1/(1/x)", 0, "y = x"], ["x/(1/x)", 0, "y = 0"], ["1/(1/(x-2))", 2, "y = x - 2"], ["x^2/x", 0, "y = x"]]) assert.equal(jedro(tangenta(f, x0), k), null, f);
  assert.equal(jedro(tangenta("1/(1/x)", 1), "y = x"), "pravilno");
  assert.equal(jedro(tangenta("x^3", 1), "y = 3x - 2"), "pravilno");
  assert.equal(jedro(tangenta("1/x", 1), "y = -x + 2"), "pravilno");
  // x/(1/x) = x^2 z luknjo v 0: »x = 0« ni stacionarna točka
  assert.notEqual(sodbaBesedila("Določi stacionarne točke funkcije f(x) = x/(1/x).", "x = 0")?.izid, "enako");
  assert.equal(sodbaBesedila("Določi stacionarne točke funkcije f(x) = x^2.", "x = 0")?.izid, "enako");
});

test("AUDIT-303: odgovor z dvojnim ulomkom skrije luknjo, zato ni potrjen", () => {
  assert.equal(jedro("Odvajaj f(x) = x^2.", "f'(x) = 2/(1/x)"), null);
  assert.equal(jedro("Odvajaj f(x) = x^2.", "f'(x) = 2x*x^0"), null);
  assert.equal(jedro("Zapiši enačbo tangente na graf funkcije f(x) = x^2 v točki z absciso 1.", "y = 2/(1/x) - 1"), null);
  assert.equal(jedro("Zapiši enačbo tangente na graf funkcije f(x) = x^2 v točki z absciso 1.", "y = 2x - 1"), "pravilno");
  assert.equal(jedro("Odvajaj f(x) = x^2.", "f'(x) = 2x"), "pravilno");
  assert.equal(jedro("Odvajaj f(x) = 1/x.", "f'(x) = -1/x^2"), "pravilno");
  assert.equal(jedro("Odvajaj f(x) = 1/x.", "f'(x) = -x^(-2)"), "pravilno");
});
