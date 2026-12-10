// Besedilne naloge v naravnem zapisu (server/preverjanje/jedro/predloge.js): seznam vrzeli niti pokritosti
// (10. 12. 2026), zaprti svet in pravilo verige (pravo število po napačnem obrazcu ni »pravilno«).
import test from "node:test";
import assert from "node:assert/strict";
import { sodbaBesedila } from "../../server/preverjanje/jedro/razvrsti.js";
import { preoblikuj, besedilna, verigaOdgovora, neporacunano } from "../../server/preverjanje/jedro/predloge.js";

const izid = (n, o) => sodbaBesedila(n, o)?.izid ?? null;

test("naraven zapis teles in tangente → kanonični zapis jedra", () => {
  assert.equal(
    preoblikuj("Izračunaj prostornino stožca s polmerom osnovne ploskve 3 cm in višino 4 cm."),
    "Izračunaj prostornino stožca s polmerom r = 3 cm in višino v = 4 cm.",
  );
  assert.equal(preoblikuj("Izračunaj površino krogle s polmerom 3 cm."), "Izračunaj površino krogle s polmerom r = 3 cm.");
  assert.equal(
    preoblikuj("Kvader ima robove 3 cm, 4 cm in 12 cm. Izračunaj telesno diagonalo."),
    "Izračunaj telesno diagonalo kvadra z robovi a = 3 cm, b = 4 cm in c = 12 cm.",
  );
  assert.equal(
    preoblikuj("Zapiši enačbo tangente na graf f(x) = x^3 - 2x v točki z absciso 1."),
    "Zapiši enačbo tangente na graf f(x) = x^3 - 2x v točki x0 = 1.",
  );
  // neznan zapis ostane nespremenjen
  assert.equal(preoblikuj("Izračunaj prostornino stožca."), "Izračunaj prostornino stožca.");
});

test("liki in telesa iz seznama vrzeli: prava in napačna vrednost", () => {
  const stozec = "Izračunaj prostornino stožca s polmerom osnovne ploskve 3 cm in višino 4 cm.";
  assert.equal(izid(stozec, "12π cm^3"), "enako");
  assert.equal(izid(stozec, "36π cm^3"), "napaka");
  assert.equal(izid(stozec, "12π cm^2"), null); // enota ne ustreza prostornini
  const krogla = "Izračunaj površino krogle s polmerom 3 cm.";
  assert.equal(izid(krogla, "36π cm^2"), "enako");
  assert.equal(izid(krogla, "36π cm^3"), null);
  const kvader = "Kvader ima robove 3 cm, 4 cm in 12 cm. Izračunaj telesno diagonalo.";
  assert.equal(izid(kvader, "13 cm"), "enako");
  assert.equal(izid(kvader, "D = 13 cm"), "enako");
  assert.equal(izid(kvader, "19 cm"), "napaka");
  assert.equal(izid(kvader, "V = 13 cm"), null); // oznaka ni diagonala
  const trapez = "Trapez ima osnovnici 10 cm in 6 cm ter višino 4 cm. Izračunaj ploščino.";
  assert.equal(izid(trapez, "32 cm^2"), "enako");
  assert.equal(izid(trapez, "64 cm^2"), "napaka");
  assert.equal(izid("Izračunaj telesno diagonalo kocke z robom 2 cm.", "2√3 cm"), "enako");
  // ploskovna diagonala ni v tabeli
  assert.equal(izid("Izračunaj diagonalo kvadrata s stranico a = 2 cm.", "2√2 cm"), null);
  const tangenta = "Zapiši enačbo tangente na graf f(x) = x^3 - 2x v točki z absciso 1.";
  assert.equal(izid(tangenta, "y = x - 2"), "enako");
  assert.equal(izid(tangenta, "y = x - 1"), "napaka");
});

test("kombinatorika in verjetnost v besedilu", () => {
  const P = [
    ["Na koliko načinov lahko iz 10 dijakov izberemo 3-člansko komisijo?", "120", "720"],
    ["Koliko različnih besed (tudi nesmiselnih) dobimo s premetavanjem črk besede MAMA?", "6", "24"],
    ["Vržemo dve kocki. Kolikšna je verjetnost, da je vsota pik 7?", "1/6", "7/36"],
    ["V vrečki je 5 rdečih in 3 modre kroglice. Brez vračanja izvlečemo dve. Kolikšna je verjetnost, da sta obe rdeči?", "5/14", "25/64"],
    ["V vrečki je 5 rdečih in 3 modre kroglice. Z vračanjem izvlečemo dve. Kolikšna je verjetnost, da sta obe modri?", "9/64", "3/28"],
    ["Kovanec vržemo 4-krat. Kolikšna je verjetnost, da pade natanko dvakrat grb?", "3/8", "1/2"],
    ["Kovanec vržemo trikrat. Kolikšna je verjetnost, da pade vsaj en grb?", "7/8", "1/8"],
    ["Verjetnost, da pada dež, je 0,3, da piha veter 0,4, da se zgodi oboje pa 0,1. Kolikšna je verjetnost, da pada dež ali piha veter?", "0,6", "7/10"],
    ["Trikotnika sta podobna s koeficientom podobnosti 3. Manjši ima ploščino 12 cm^2. Kolikšna je ploščina večjega?", "108 cm^2", "36 cm^2"],
  ];
  for (const [n, prav, narobe] of P) {
    assert.equal(izid(n, prav), "enako", `${n} | ${prav}`);
    assert.equal(izid(n, narobe), "napaka", `${n} | ${narobe}`);
  }
});

test("zaprti svet: drugačna naloga ali nejasen odgovor ostane brez sodbe", () => {
  const BREZ = [
    ["Na koliko načinov lahko iz 10 dijakov izberemo 3-člansko komisijo in predsednika?", "120"],
    ["Na koliko načinov lahko iz 3 dijakov izberemo 5-člansko komisijo?", "0"],
    ["Vržemo dve kocki. Kolikšna je verjetnost, da je vsota pik 13?", "0"],
    ["Vržemo tri kocke. Kolikšna je verjetnost, da je vsota pik 7?", "1/6"],
    ["Verjetnost, da pada dež, je 0,3, da piha veter 0,4, da se zgodi oboje pa 0,1. Kolikšna je verjetnost, da pada sneg ali piha veter?", "0,6"],
    ["Verjetnost, da pada dež, je 0,3, da piha veter 0,4, da se zgodi oboje pa 0,5. Kolikšna je verjetnost, da pada dež ali piha veter?", "0,2"],
    ["Trikotnika sta podobna s koeficientom podobnosti 3. Manjši ima ploščino 12 cm^2. Kolikšen je obseg večjega?", "36 cm"],
    ["Trikotnika sta podobna s koeficientom podobnosti 3. Manjši ima ploščino 12 cm^2. Kolikšna je ploščina večjega?", "108 cm^3"],
    ["Kovanec vržemo 4-krat. Kolikšna je verjetnost, da pade natanko dvakrat grb?", "37,5 %"],
    ["Kovanec vržemo 4-krat. Kolikšna je verjetnost, da pade natanko dvakrat grb?", "0,4"], // decimalno, morda zaokroženo
    ["Kovanec vržemo 4-krat. Kolikšna je verjetnost, da pade natanko dvakrat grb?", "6/16"], // ni poenostavljeno
    ["Izračunaj površino stožca s polmerom osnovne ploskve 3 cm in višino 4 cm.", "24π cm^2"], // ni v tabeli
  ];
  for (const [n, o] of BREZ) assert.equal(sodbaBesedila(n, o), null, `${n} | ${o}`);
  assert.equal(besedilna("Vržemo dve kocki. Kolikšna je verjetnost, da je vsota pik 13?"), null);
});

test("veriga v odgovoru: pravo število po napačnem obrazcu ni »pravilno«", () => {
  // krogla-napacen-obrazec (nit pokritosti): obrazec za prostornino, število se ujema slučajno
  assert.equal(sodbaBesedila("Izračunaj površino krogle s polmerom 3 cm.", "P = 4/3 π r^3 = 36π cm^2"), null);
  assert.equal(sodbaBesedila("Izračunaj prostornino stožca s polmerom osnovne ploskve 3 cm in višino 4 cm.", "V = π r^2 v = π * 9 * 4 = 36π cm^3"), null);
  // veriga nikoli ne da »enako« (pravega postopka iz števil ne vidimo), napačna zadnja vrednost pa je napaka
  assert.equal(sodbaBesedila("Izračunaj prostornino stožca s polmerom osnovne ploskve 3 cm in višino 4 cm.", "V = 1/3 · π · 9 · 4 = 12π cm^3"), null);
  assert.equal(sodbaBesedila("Kvader ima robove 3 cm, 4 cm in 12 cm. Izračunaj telesno diagonalo.", "D = sqrt(9 + 16 + 144) = sqrt(169) = 13 cm"), null);
  assert.equal(izid("Izračunaj prostornino stožca s polmerom osnovne ploskve 3 cm in višino 4 cm.", "V = π · 9 · 4 = 36π cm^3"), "napaka");
  // vmesni račun z drugo vrednostjo: veriga ni dosledna
  assert.equal(sodbaBesedila("Izračunaj prostornino stožca s polmerom osnovne ploskve 3 cm in višino 4 cm.", "V = π · 9 · 4 = 12π cm^3"), null);
  assert.equal(verigaOdgovora("V = 1/3 · π · 9 · 4 = 12π cm^3"), "V = 12π cm^3");
  assert.equal(verigaOdgovora("5/8 · 4/7 = 20/56 = 5/14"), "5/14");
  assert.equal(verigaOdgovora("P = 4/3 π r^3 = 36π cm^2"), null);
  // seznam rešitev in en »=« nista veriga
  assert.equal(verigaOdgovora("x = 2 ali x = 3"), "x = 2 ali x = 3");
  assert.equal(verigaOdgovora("x1 = 2, x2 = 3"), "x1 = 2, x2 = 3");
  assert.equal(verigaOdgovora("y = 3x - 5"), "y = 3x - 5");
});

test("pregled 1: enota in oznaka pri podobnosti, napačen obrazec s števili, enote v verigi, seznami s »ter«", () => {
  const pod = "Trikotnika sta podobna s koeficientom podobnosti 3. Manjši ima ploščino 12 cm^2. Kolikšna je ploščina večjega?";
  for (const o of ["108 m^2", "108 dm²", "o = 108 cm^2", "V = 108 cm^2", "r = 108 cm^2"]) assert.equal(sodbaBesedila(pod, o), null, o);
  assert.equal(izid(pod, "P = 108 cm^2"), "enako");
  const obseg = "Trikotnika sta podobna s koeficientom podobnosti 3. Manjši ima obseg 12 cm. Kolikšen je obseg večjega?";
  assert.equal(izid(obseg, "36 cm"), "enako");
  assert.equal(sodbaBesedila(obseg, "36 m"), null);
  // pravo število po napačnem obrazcu, zapisanem s števili: drug obrazec iz tabele da isto vrednost
  const BREZ = [
    ["Izračunaj površino krogle s polmerom 3 cm.", "P = 4/3·π·3^3 = 36π cm^2"],
    ["Izračunaj površino kocke z robom 6 cm.", "P = 6^3 = 216 cm^2"],
    ["Izračunaj ploščino kroga s polmerom 2 cm.", "S = 2·π·2 = 4π cm^2"],
    ["Izračunaj obseg kroga s polmerom 2 cm.", "o = π·2^2 = 4π cm"],
    ["Izračunaj obseg kvadrata s stranico 4 cm.", "o = 4^2 = 16 cm"],
    // vmesni člen z drugo enoto
    ["Izračunaj prostornino krogle s polmerom 3 cm.", "V = 36π dm³ = 36π cm³"],
    ["Kvader ima robove 3 cm, 4 cm in 12 cm. Izračunaj telesno diagonalo.", "D = 13 m = 13 cm"],
    // dogodek, ki vsebuje drugega
    ["Verjetnost, da pada dež, je 0,3, da pada dež in piha veter 0,2, da se zgodi oboje pa 0,1. Kolikšna je verjetnost, da pada dež ali pada dež in piha veter?", "0,4"],
  ];
  for (const [n, o] of BREZ) assert.equal(sodbaBesedila(n, o), null, `${n} | ${o}`);
  // »ter« in »oz.« ločita rešitve, ne verige
  assert.equal(izid("2x + y = 5; x - y = 1", "x = 2 ter y = 1"), "enako");
  assert.equal(verigaOdgovora("x = 1 oz. x = -1"), "x = 1 oz. x = -1");
  // verjetnost sme imeti oznako P(…)
  assert.equal(izid("Verjetnost, da pada dež, je 0,3, da piha veter 0,4, da se zgodi oboje pa 0,1. Kolikšna je verjetnost, da pada dež ali piha veter?", "P(A ∪ B) = 0,6"), "enako");
  assert.equal(izid("Verjetnost, da pada dež, je 0,3, da piha veter 0,4, da se zgodi oboje pa 0,1. Kolikšna je verjetnost, da pada dež ali piha veter?", "P(A ∪ B) = 0,3 + 0,4 = 7/10"), "napaka");
});

test("pregled 2: pravo število po napačnem postopku v vseh delih jedra ni »pravilno«", () => {
  const BREZ = [
    ["Izračunaj prostornino stožca s polmerom 3 cm in višino 4 cm.", "V = π·3·4 = 12π cm³"],
    ["Izračunaj prostornino stožca s polmerom r = 3 cm in višino v = 4 cm.", "V = π·3·4 = 12π cm³"],
    ["Trapez ima osnovnici 3 cm in 1 cm ter višino 2 cm. Izračunaj ploščino.", "P = (3+1)/2 + 2 = 4 cm²"],
    ["Izračunaj ploščino kvadrata s stranico 2 cm.", "P = 2+2 = 4 cm²"],
    ["Izračunaj vsoto geometrijske vrste z a1 = 4 in q = 1/2.", "S = 4/(1/2) = 8"],
    ["Izračunaj smerni koeficient premice skozi A(1, 2) in B(3, 4).", "k = (3 - 1)/(4 - 2) = 1"],
    ["Izračunaj ploščino trikotnika ABC: A(0, 0), B(3, 0), C(0, 6).", "S = 3 + 6 = 9"],
    ["Na koliko načinov lahko iz 10 dijakov izberemo 3-člansko komisijo?", "N = 5! = 120"],
    ["C(10,3)", "C = 5! = 120"],
    ["Vržemo dve kocki. Kolikšna je verjetnost, da je vsota pik 7?", "P = 1/6 · 1 = 1/6"],
    // dvoumni »a/b·c« ali »+ -« v vmesnem členu
    ["Trapez ima osnovnici 10 cm in 6 cm ter višino 4 cm. Izračunaj ploščino.", "P = (10 + 6)/2·4 = 64 cm^2"],
  ];
  for (const [n, o] of BREZ) assert.equal(sodbaBesedila(n, o), null, `${n} | ${o}`);
  // »da pade noben grb ne pade« ni slovenski stavek
  assert.equal(besedilna("Kovanec vržemo trikrat. Kolikšna je verjetnost, da pade noben grb ne pade?"), null);
  assert.equal(izid("Kovanec vržemo trikrat. Kolikšna je verjetnost, da noben grb ne pade?", "1/8"), "enako");
  // dolg odgovor se zavrne takoj
  const t0 = Date.now();
  assert.equal(sodbaBesedila("Izračunaj ploščino kvadrata s stranico 2 cm.", "P = " + "1 + ".repeat(50000) + "1"), null);
  assert.ok(Date.now() - t0 < 250);
});

test("pregled 3: neporačunan račun s pravo vrednostjo (brez verige) ni »pravilno«", () => {
  const BREZ = [
    ["Izračunaj prostornino krogle s polmerom 3 cm.", "V = 4·π·3^2 cm³"],
    ["Izračunaj površino krogle s polmerom 3 cm.", "P = π·3^3·4/3"],
    ["Izračunaj prostornino stožca s polmerom osnovne ploskve 3 cm in višino 4 cm.", "V = π·3·4 cm³"],
    ["Izračunaj ploščino trikotnika ABC: A(0, 0), B(3, 0), C(0, 6).", "S = 3 + 6"],
    ["Izračunaj ploščino kvadrata s stranico 2 cm.", "P = 2 + 2 cm²"],
    ["Trapez ima osnovnici 3 cm in 1 cm ter višino 2 cm. Izračunaj ploščino.", "P = (3 + 1)/2 + 2"],
    ["Izračunaj smerni koeficient premice skozi A(1, 2) in B(3, 4).", "k = (3 - 1)/(4 - 2)"],
    ["Izračunaj vsoto geometrijske vrste z a1 = 4 in q = 1/2.", "S = 4/(1/2)"],
    ["Izračunaj ∫_0^2 x^2 dx.", "16/6"],
    ["Zapiši enačbo krožnice s središčem S(1, -2) in polmerom r = 3.", "(x - 1)^2 + (y + 2)^2 = 6 + 3"],
    // število načinov z oznako, ki ni število (»P = 120« je ploščina ali verjetnost)
    ["Na koliko načinov lahko iz 10 dijakov izberemo 3-člansko komisijo?", "P = 120"],
    ["Na koliko načinov lahko iz 10 dijakov izberemo 3-člansko komisijo?", "x = 120"],
  ];
  for (const [n, o] of BREZ) assert.equal(sodbaBesedila(n, o), null, `${n} | ${o}`);
  // poenostavljene oblike ostanejo
  const ENAKO = [
    ["Izračunaj prostornino krogle s polmerom 3 cm.", "V = 36π cm³"],
    ["Na koliko načinov lahko iz 10 dijakov izberemo 3-člansko komisijo?", "N = 120"],
    ["Na koliko načinov lahko iz 10 dijakov izberemo 3-člansko komisijo?", "120"],
    ["Izračunaj vsoto geometrijske vrste z a1 = 4 in q = 1/2.", "S = 8"],
    ["Zapiši enačbo krožnice s središčem S(1, -2) in polmerom r = 3.", "(x - 1)^2 + (y + 2)^2 = 3^2"],
  ];
  for (const [n, o] of ENAKO) assert.equal(izid(n, o), "enako", `${n} | ${o}`);
});

test("neporačunano: zmnožek števila z oklepajem, v katerem je spremenljivka, ni račun s samimi števili (skener odvod2)", () => {
  assert.equal(neporacunano("10*(5*x+2)^1"), false);
  assert.equal(neporacunano("16*(4*x+2)^3"), false);
  assert.equal(neporacunano("3·(x - 1)"), false);
  assert.equal(neporacunano("k = (3 - 1)/(4 - 2)"), true);
  assert.equal(neporacunano("S = 3 + 6"), true);
  assert.equal(sodbaBesedila("Odvajaj f(x) = (5*x+2)^2.", "10*(5*x+2)^1")?.izid, "enako");
});
