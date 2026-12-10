// AUDIT-118: »log(x)« brez osnove v bloku RACUN inštruktorja in kartic je desetiški kot v kalkulatorju
// (public/graph/math.js: log = log10) in skenerju (server/scan.js casText). SymPy ga bere kot ln, zato je bil pravilen
// pH »vrednost: -log(0.01) | 2« ovržen in je sprožil popravek pri pravilnem odgovoru. ln, lg, log10, log2, log_b(x) in
// log(x, b) ostanejo; lekcije (scripts/vsebina/check-lesson.js → checkClaims) berejo log(x) še kot SymPy (njihovi bloki ga
// pišejo kot ln). Prva dva testa tečeta brez Pythona (lažni worker vrne, kar je prejel), ostali s SymPy.
import { test, after } from "node:test";
import assert from "node:assert/strict";
import { fileURLToPath } from "node:url";
import { logKotKalkulator, parseClaims, checkClaims, checkAnswerClaims } from "../../server/racun.js";
import { casAvailable, casStop } from "../../server/cas.js";

after(() => casStop());
const blok = (...vrstice) => `Besedilo.\n<<RACUN\n${vrstice.join("\n")}\n>>`;

test("logKotKalkulator: log z enim argumentom → lg, drugi zapisi ostanejo", () => {
  const v = {
    "-log(0.01)": "-lg(0.01)",
    "log(100)": "lg(100)",
    "log (100)": "lg(100)",
    "2log(100)": "2lg(100)",
    "log(100)^2": "lg(100)^2",
    "14+log(0.0080)": "14+lg(0.0080)",
    "log(log(10^10))": "lg(lg(10^10))",
    "log(log(100), 2)": "log(lg(100), 2)",
    "log(x, log(100))": "log(x, lg(100))",
    "log(max(1, 2))": "lg(max(1, 2))", // vejica znotraj notranjega klica ni osnova
    "log(x)+log(x-3)=1": "lg(x)+lg(x-3)=1",
    "log_2(log(x))=1": "log_2(lg(x))=1",
  };
  for (const [a, b] of Object.entries(v)) assert.equal(logKotKalkulator(a), b, a);
  // z osnovo, drugo ime ali brez zaklepaja: nespremenjeno (log(0,01) je bil in ostane dvoargumenten)
  for (const a of ["log(8, 2)", "log(8,2)", "log_2(8)", "log_{2}(8)", "log_(2)(8)", "log2(8)", "log10(1000)", "lg(1000)", "ln(e^2)", "ln(100)", "logb(8, 2)", "Log(100)", "log(0,01)", "log(100", "log 100", "2*x+1"]) {
    assert.equal(logKotKalkulator(a), a, a);
  }
});

test("brez SymPy: inštruktor pošlje lg in dobi izpis z ln, lekcija ostane pri zapisu SymPy", async () => {
  const PREJ = process.env.EVKLID_PYTHON;
  casStop();
  process.env.EVKLID_PYTHON = fileURLToPath(new URL("../fixtures/racun/odmev-workerja.mjs", import.meta.url));
  try {
    const r = await checkAnswerClaims(blok("vrednost: -log(0.01) | 2", "vrednost: log(8, 2) | 3", "resi: log_2(x)=3 | x | 8", "vrednost: ln(e^2) | 2"));
    assert.deepEqual(r.failed.map((f) => f.why.split(" ; ")[0]), ["value: -lg(0.01) | 2", "value: log(8, 2) | 3", "solve: log_2(x)=3 | x | 8", "value: ln(e^2) | 2"]);
    // izpis SymPy (log = ln) v jeziku kalkulatorja, ki ga bere popravek; vrstica ostane, kot jo je napisal model
    assert.equal(r.failed[0].why.split(" ; ")[1], "sympy: pravilno je ln(2)/ln(10)");
    assert.equal(r.failed[0].line, "vrednost: -log(0.01) | 2");
    assert.match(r.issue, /»vrednost: -log\(0\.01\) \| 2« found it wrong \(value: -lg\(0\.01\) \| 2 ; sympy: pravilno je ln\(2\)\/ln\(10\)\)/);
    // kartice iz zapiskov gredo skozi isto pot (server/orodja/zapiski.js → checkAnswerClaims)
    // lekcija: checkClaims brez možnosti pošlje zapis nespremenjen in izpisa ne prevaja
    const l = await checkClaims(parseClaims(blok("odvod: 2^x | x | 2^x*log(2)"), Infinity), { max: Infinity, budgetMs: Infinity });
    assert.equal(l.failed[0].why, "diff: 2^x | x | 2^x*log(2) ; sympy: pravilno je log(2)/log(10)");
  } finally {
    casStop();
    PREJ === undefined ? delete process.env.EVKLID_PYTHON : (process.env.EVKLID_PYTHON = PREJ);
  }
});

// Izid trditve v poti inštruktorja: true (potrjena), false (ovržena), null (nepreverjena).
const izid = async (vrstica) => {
  const r = await checkAnswerClaims(blok(vrstica));
  return r.failed.length ? false : r.checked ? true : null;
};

test("SymPy: log(x) je desetiški, ln naravni, zapisi z osnovo nespremenjeni", async (t) => {
  if (!(await casAvailable())) return t.skip("SymPy ni na voljo");
  for (const v of [
    "vrednost: -log(0.01) | 2", // pH iz ugotovitve
    "vrednost: log(100) | 2",
    "vrednost: ln(e^2) | 2",
    "vrednost: ln(100) | 4.605",
    "vrednost: log(8, 2) | 3",
    "vrednost: log(8,2) | 3",
    "vrednost: log_2(8) | 3",
    "vrednost: log_{2}(8) | 3",
    "vrednost: log2(8) | 3",
    "vrednost: log10(1000) | 3",
    "vrednost: lg(1000) | 3",
    "vrednost: log(1000, 10) | 3",
    "vrednost: 14+log(0.0080) | 11.90",
    "vrednost: 10*log(10^(-6)/10^(-12)) | 60",
    "vrednost: log(25/12)/log(1.08) | 9.54", // razmerje ne zavisi od osnove
  ]) assert.equal(await izid(v), true, v);
  for (const v of ["vrednost: log(100) | 4.605", "vrednost: log(2) | 0.693", "vrednost: -log(0.01) | 4.605"]) assert.equal(await izid(v), false, v);
});

test("SymPy: robovi (gnezdenje, potenca, enačba, odvod, neenačba, integral)", async (t) => {
  if (!(await casAvailable())) return t.skip("SymPy ni na voljo");
  for (const v of [
    "vrednost: 2log(100) | 4",
    "vrednost: log(100)^2 | 4",
    "vrednost: log (100) | 2",
    "vrednost: log(log(10^10)) | 1",
    "vrednost: log(log(100), 2) | 1",
    "vrednost: 10^log(7) | 7",
    "enako: log(100) | 2",
    "enako: log(x) | ln(x)/ln(10)",
    "resi: log(x)=2 | x | 100",
    "resi: log(x)+log(x-3)=1 | x | 5",
    "resi: 10^x=50 | x | log(50)",
    "resi: log_2(log(x))=1 | x | 100",
    "odvod: log(x) | x | 1/(x*ln(10))",
    "neenacba: log(x) > 2 | x | x > 100",
    "integral: 1/x | x | ln(x)",
    "limita: log(x)/x | x | oo | 0",
  ]) assert.equal(await izid(v), true, v);
  for (const v of ["resi: log(x)=2 | x | 7.389", "enako: log(x) | ln(x)", "odvod: log(x) | x | 1/x", "integral: 1/x | x | log(x)"]) assert.equal(await izid(v), false, v);
  // zapis, ki ga worker ne razume, ostane nepreverjen (ni napaka)
  for (const v of ["vrednost: log 100 | 2", "vrednost: log(0,01) | -2"]) assert.equal(await izid(v), null, v);
  // popravek dobi točen odvod v zapisu kalkulatorja (ln), ne SymPy »log(10)«, ki bi ga prebral kot 1
  const r = await checkAnswerClaims(blok("odvod: log(x) | x | 1/x"));
  assert.match(r.failed[0].why, /ln\(10\)/);
  assert.doesNotMatch(r.failed[0].why, /log/);
  // potrjena trditev obdrži izvirni zapis: logaritemske enačbe vidno besedilo še vedno preskoči (visibleFinding)
  const p = await checkAnswerClaims(`Rešitev: $x = 5$.\n<<RACUN\nresi: log(x)=2 | x | 100\n>>`);
  assert.equal(p.confirmed[0].args[0], "log(x)=2");
  assert.equal(p.issue, null);
});

test("SymPy: lekcije berejo log(x) kot SymPy (bloki lekcij ga pišejo kot ln), inštruktor kot kalkulator", async (t) => {
  if (!(await casAvailable())) return t.skip("SymPy ni na voljo");
  const vrstica = "odvod: 2^x | x | 2^x*log(2)"; // MAT-SS-4/odvod.md
  const lekcija = await checkClaims(parseClaims(blok(vrstica), Infinity), { max: Infinity, budgetMs: Infinity });
  assert.equal(lekcija.checked, 1);
  assert.equal(lekcija.failed.length, 0);
  assert.equal(await izid(vrstica), false);
  assert.equal(await izid("odvod: 2^x | x | 2^x*ln(2)"), true);
});
