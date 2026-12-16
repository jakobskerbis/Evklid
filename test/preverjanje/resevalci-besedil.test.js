// Rešljivci besedilnih nalog in sodba rezultata (server/preverjanje/resevalci-besedil.js, j 10. 12. 2026). Sodba potrebuje SymPy.
import { test } from "node:test";
import assert from "node:assert/strict";
import { resiBesedilo, besedilnaNaloga } from "../../server/preverjanje/resevalci-besedil.js";
import { casAvailable, casStop } from "../../server/cas.js";

const skip = !(await casAvailable()) && "SymPy ni na voljo";
const rok = () => Date.now() + 20000;
test.after(() => casStop());
const sodi = async (t, naloga, tutor = "") => (await besedilnaNaloga(t, { naloga, tutor, rok: rok() }))?.verdict ?? null;
const blizu = (a, b) => Math.abs(a - b) < 1e-6;

test("rešljivci: vrednosti", () => {
  const primeri = [
    ["Kateti pravokotnega trikotnika merita 5 cm in 12 cm. Koliko meri hipotenuza?", 13],
    ["V trikotniku je a = 7 cm, b = 5 cm in γ = 60°. Izračunaj c.", Math.sqrt(39)],
    ["V trikotniku je a = 10 cm, α = 30° in β = 45°. Izračunaj b.", 10 * Math.SQRT2],
    ["Po znižanju za 15 % stane plašč 102 €. Koliko je stal prej?", 120],
    ["Izdelek stane z DDV (22 %) 61 €. Koliko stane brez DDV?", 50],
    ["Cena se je najprej zvišala za 20 %, nato znižala za 20 %. Za koliko odstotkov se je spremenila?", -4],
    ["Delež brezposelnih se je zmanjšal z 8 % na 6 %. Za koliko odstotkov se je zmanjšal?", -25],
    ["Na začetku je 500 bakterij, vsako uro se njihovo število podvoji. Koliko jih je po 6 urah?", 32000],
    ["Na banko vložimo 2000 € po 3 % letni obrestni meri z letnim obrestovanjem. Koliko denarja bomo imeli po 5 letih?", 2000 * 1.03 ** 5],
    ["Določi mediano podatkov: 3, 8, 5, 12, 7, 10", 7.5],
    ["Podatki: 2, 4, 6. Izračunaj standardni odklon (populacijski).", Math.sqrt(8 / 3)],
    ["Pot do šole prevoziš s 30 km/h, nazaj (isto pot) s 60 km/h. Kolikšna je povprečna hitrost?", 40],
  ];
  for (const [n, v] of primeri) assert.ok(blizu(resiBesedilo(n)?.v, v), n);
  // dodatno število ali dve vprašanji: brez branja
  for (const n of ["Kateti pravokotnega trikotnika merita 5 cm in 12 cm, višina 4 cm. Koliko meri hipotenuza?", "Določi mediano in povprečje podatkov: 1, 2, 3. Koliko je razpon?", "Vložimo 2000 € po 3 % letni obrestni meri. Koliko denarja bomo imeli po 5 letih?"])
    assert.equal(resiBesedilo(n), null, n);
});

test("napačen rezultat: napačno; pravilen po pravi verigi: pravilno", { skip }, async () => {
  for (const [t, n, p] of [
    ["c = 5 + 12 = 17 cm", "Kateti pravokotnega trikotnika merita 5 cm in 12 cm. Koliko meri hipotenuza?", "Odlično. Vstavi podatke in izračunaj $c$."],
    ["N = 500 * 2 * 6 = 6000", "Na začetku je 500 bakterij, vsako uro se njihovo število podvoji. Koliko jih je po 6 urah?", ""],
    ["jih uredim: 3, 5, 7, 8, 10, 12. Mediana je 7", "Določi mediano podatkov: 3, 8, 5, 12, 7, 10", "Kaj narediš najprej s podatki?"],
    ["v = (30 + 60)/2 = 45 km/h", "Pot do šole prevoziš s 30 km/h, nazaj (isto pot) s 60 km/h. Kolikšna je povprečna hitrost?", ""],
  ]) assert.equal((await sodi(t, n, p))?.wrong, true, t);
  // pravilna veriga: od pregleda niti jedra (PR #1502) potrdimo le golo končno vrednost, veriga ostane brez sodbe
  assert.equal(await sodi("povprečje je (2+3+3+4+5+5)/6 = 22/6 = 3,67", "Ocene: 2, 3, 3, 4, 5, 5. Izračunaj povprečno oceno."), null);
  assert.equal(await sodi("S = 1/2 * 6 * 8 * sin 30 = 12 cm^2", "Izračunaj ploščino trikotnika s stranicama 6 cm in 8 cm, ki oklepata kot 30°."), null);
  assert.equal((await sodi("S = 12 cm^2", "Izračunaj ploščino trikotnika s stranicama 6 cm in 8 cm, ki oklepata kot 30°."))?.wrong, false);
});

test("vmesni rezultat, vprašanje po delu, zaokrožitev, vzorčni odklon, pravo število po napačnem obrazcu: brez sodbe", { skip }, async () => {
  const brez = [
    ["500 · 2 = 1000", "Na začetku je 500 bakterij, vsako uro se njihovo število podvoji. Koliko jih je po 6 urah?", ""],
    ["102 · 15 % = 15,30 €", "Po znižanju za 15 % stane plašč 102 €. Koliko je stal prej?", "Koliko je 15 % od $102$ €?"],
    ["c^2 = 25 + 144 = 169", "Kateti pravokotnega trikotnika merita 5 cm in 12 cm. Koliko meri hipotenuza?", ""],
    ["Mediana je 8", "Določi mediano podatkov: 3, 8, 5, 12, 7, 10", ""],
    ["s = 2", "Podatki: 2, 4, 6. Izračunaj standardni odklon.", ""],
    ["c = √(25 + 144) = 13 cm", "Kateti pravokotnega trikotnika merita 5 cm in 12 cm. Koliko meri hipotenuza?", "Kolikšna je vsota kvadratov katet?"],
    ["znižala se je za 4 %, mislim", "Cena se je najprej zvišala za 20 %, nato znižala za 20 %. Za koliko odstotkov se je spremenila?", ""],
    ["za 4 %", "Cena se je najprej zvišala za 20 %, nato znižala za 20 %. Za koliko odstotkov se je spremenila?", ""],
  ];
  for (const [t, n, p] of brez) assert.equal(await sodi(t, n, p), null, `${t} | ${p}`);
});

test("33. pregled: pogoj z besedami, dodatna poved, ena pot, napačna metoda: brez sodbe", { skip }, async () => {
  for (const n of [
    "Izračunaj povprečje pozitivnih ocen: 5, 4, 1, 3, 5.",
    "Ocene: 2, 3, 1, 5, 5, 4, 1. Izračunaj povprečje brez najslabše ocene.",
    "Na začetku je 64 bakterij, vsako uro se njihovo število podvoji. Ob koncu vsake ure pa četrtina vseh bakterij odmre. Koliko jih je po 3 urah?",
    "Kateti pravokotnega trikotnika merita 3 cm in 4 cm. Obe kateti podaljšamo na dvakratno dolžino. Koliko meri nova hipotenuza?",
    "Avto vozi iz kraja A v kraj B s hitrostjo 60 km/h, nazaj pa s hitrostjo 40 km/h. Kolikšna je povprečna hitrost na poti nazaj?",
    "Avto vozi iz kraja A v kraj B s hitrostjo 60 km/h, nazaj pa po dvakrat daljši poti s hitrostjo 90 km/h. Kolikšna je povprečna hitrost?",
  ]) assert.equal(resiBesedilo(n), null, n);
  assert.equal(await sodi("Me = (1 + 9)/2 = 5", "Izračunaj mediano podatkov: 3, 7, 1, 9, 5."), null);
  assert.equal(await sodi("x̄ = (2 + 8)/2 = 5", "Izračunaj povprečje podatkov: 2, 4, 6, 8."), null);
  assert.equal(await sodi("x̄ = (2 + 4 + 6 + 8)/4 = 5", "Izračunaj povprečje podatkov: 2, 4, 6, 8."), null);
});

test("34. pregled: tisočice v nalogi, namig o vmesni količini, druga enota: brez sodbe", { skip }, async () => {
  assert.equal(resiBesedilo("Po znižanju za 20 % stane 1.200 €. Koliko je stal prej?"), null);
  assert.equal(resiBesedilo("Po znižanju za 20 % stane 1 200 €. Koliko je stal prej?"), null);
  assert.equal(await sodi("x = 100 €", "Televizor stane 500 €. Cena se zniža za 20 %. Koliko stane zdaj?", "Najprej izračunaj popust."), null);
  assert.equal(await sodi("x = 100 €", "Televizor stane 500 €. Cena se zniža za 20 %. Koliko stane zdaj?"), null);
  assert.equal(await sodi("x = 11 €", "Izdelek stane z DDV (22 %) 61 €. Koliko stane brez DDV?", "Najprej izračunaj DDV."), null);
});

test("35. pregled: prepisani podatki naloge niso odgovor", { skip }, async () => {
  assert.equal(await sodi("p = 20 %", "Po znižanju za 20 % stane 320 €. Koliko je stal prej?", "Zapiši podatke."), null);
  assert.equal(await sodi("p = 20 %", "Po znižanju za 20 % stane 320 €. Koliko je stal prej?"), null);
  assert.equal(await sodi("p = 5 %, n = 3, G = 1000 €", "Vložimo 1000 € po 5 % letni obrestni meri z letnim obrestovanjem. Koliko denarja bomo imeli po 3 letih?", "Najprej zapiši podatke."), null);
  assert.equal(await sodi("Cena se zviša za 10 %, nato se zniža za 10 %", "Cena se je najprej zvišala za 10 %, nato pa znižala za 10 %. Za koliko odstotkov se je spremenila?"), null);
});

test("38. pregled: potrditev le končne številke, »S« ni standardni odklon", { skip }, async () => {
  assert.equal(await sodi("c = √(9 + 16) cm", "Kateti pravokotnega trikotnika merita 3 cm in 4 cm. Koliko meri hipotenuza?"), null);
  assert.equal(await sodi("S = 2 + 4 + 6 + 8 = 20", "Izračunaj standardni odklon podatkov: 2, 4, 6, 8."), null);
});

test("39. pregled: obe smeri spremembe v stavku: brez sodbe", { skip }, async () => {
  const n = "Cena izdelka se je najprej znižala za 20 %, nato zvišala za 30 %. Za koliko odstotkov se je spremenila cena?";
  assert.equal(await sodi("Po znižanju in zvišanju se je cena povečala za 4 %.", n), null);
  assert.equal(await sodi("Kljub znižanju se je cena na koncu povečala za 4 %.", n), null);
});

test("40. pregled: inštruktorjevo »kaj pa, če …« spremeni nalogo: brez sodbe", { skip }, async () => {
  const n = "Kateti pravokotnega trikotnika merita 6 cm in 8 cm. Koliko meri hipotenuza?";
  assert.equal(await sodi("c = 20 cm", n, "Kaj pa, če bi bili kateti dvakrat daljši?"), null);
});

test("41. pregled: inštruktor opisno spremeni podatke, količina z besedo v nalogi o odstotkih: brez sodbe", { skip }, async () => {
  const h = "Avto pelje do kraja s hitrostjo 60 km/h, nazaj pa s hitrostjo 40 km/h. Kolikšna je povprečna hitrost?";
  assert.equal(await sodi("v = 68,57 km/h", h, "Naj bo hitrost nazaj dvakrat večja. Kolikšna je povprečna hitrost?"), null);
  assert.equal(await sodi("v = 48 km/h", h, "Zdaj pa naj se vrne z dvakrat večjo hitrostjo. Kaj dobiš?"), null);
  assert.equal(await sodi("cena = 4,5 €", "Pol kilograma sira stane 6 €. Cena se zniža za 25 %. Koliko stane kilogram zdaj?"), null);
  assert.equal(await sodi("30 €", "Paket petih zvezkov stane 40 €. Cena se zniža za 25 %. Koliko stane zvezek zdaj?"), null);
  assert.equal((await sodi("S = 12 cm^2", "Izračunaj ploščino trikotnika s stranicama 6 cm in 8 cm, ki oklepata kot 30°.", "Kateri obrazec za ploščino uporabiš, ko poznaš dve stranici in vmesni kot?"))?.status, "pravilno");
});

test("42. pregled: količina z besedo »dvanajst« v nalogi o odstotkih: brez sodbe", { skip }, async () => {
  for (const t of ["c = 4,80 €", "c = 0,40 €"])
    assert.equal(await sodi(t, "Dvanajst svinčnikov stane 6 €. Cena se zniža za 20 %. Koliko stane svinčnik zdaj?"), null, t);
});

test("44. pregled: »stane 20 € več«, »spet«: brez sodbe", { skip }, async () => {
  assert.equal(await sodi("Cena = 16 €", "Po podražitvi za 25 % stane kolo 20 € več. Koliko je stalo prej?"), null);
  assert.equal(await sodi("cena = 25,60 €", "Majica stane 40 €. Cena se zniža za 20 %, čez teden spet. Koliko stane zdaj?"), null);
});

test("pregled niti jedra (PR #1502): veriga ni potrjena, drugo ime ni potrjeno, odstotne točke brez sodbe", { skip }, async () => {
  const hip = "Kateti pravokotnega trikotnika merita 3 cm in 4 cm. Koliko meri hipotenuza?";
  for (const t of ["c = 3² − 4 = 5 cm", "c = 2² + 1 = 5 cm"]) assert.notEqual((await sodi(t, hip))?.status, "pravilno", t);
  assert.notEqual((await sodi("v = 2·12 = 24 km/h", "Pot do šole prevoziš s 20 km/h, nazaj (isto pot) s 30 km/h. Kolikšna je povprečna hitrost?"))?.status, "pravilno");
  const hip2 = "Kateti pravokotnega trikotnika merita 6 cm in 8 cm. Koliko meri hipotenuza?";
  for (const t of ["o = 10 cm", "p = 10 cm"]) assert.equal(await sodi(t, hip2), null, t);
  // gola končna vrednost z imenom ali enoto ostane potrjena
  assert.equal((await sodi("c = 10 cm", hip2))?.status, "pravilno");
  assert.equal((await sodi("10 cm", hip2))?.status, "pravilno");
  assert.equal((await sodi("Torej je 10 cm.", hip2))?.status, "pravilno");
  assert.equal(await sodi("Zvišala se je za 5 %.", "Cena se je zvišala z 20 % na 25 %. Za koliko odstotkov se je zvišala?"), null);
});
