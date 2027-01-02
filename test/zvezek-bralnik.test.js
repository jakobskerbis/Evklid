// Ideja 40: bralnik strani, matematični zapis v besede za govor (public/zvezek/bralnik.js).
import test from "node:test";
import assert from "node:assert/strict";
import { zaGlas, deliZaBranje, PISAVA, kosi } from "../public/zvezek/bralnik.js";

test("zaGlas: matematika v besede jezika vmesnika, besedilo ostane", () => {
  const sl = (s) => zaGlas(s, "sl");
  assert.equal(sl("x^2 - 4 = 0"), "x na kvadrat minus 4 je enako 0");
  assert.equal(sl("sqrt(16)/2 = 2"), "koren iz (16) deljeno z 2 je enako 2");
  assert.equal(sl("2x+3 ≤ 7"), "2x plus 3 je manjše ali enako 7");
  assert.equal(sl("a^n · b"), "a na n krat b");
  assert.equal(sl("-3 + x³"), "minus 3 plus x na kub");
  assert.equal(sl("x^10"), "x na 10");
  assert.equal(sl("π r^2"), "pi r na kvadrat");
  assert.equal(sl("x ≠ 1, x > 0"), "x ni enako 1, x je večje od 0");
  // vezaj v besedi ni minus, navadno besedilo ostane
  assert.equal(sl("Levo-desno je smer."), "Levo-desno je smer.");
  assert.equal(sl("Pomisli na razliko kvadratov."), "Pomisli na razliko kvadratov.");
  assert.equal(zaGlas("x^2 - 4 = 0", "en"), "x squared minus 4 equals 0");
  assert.equal(zaGlas("x^2 = 4", "de"), "x zum Quadrat gleich 4");
  assert.equal(zaGlas("x^2 = 4", "fr"), "x squared equals 4"); // nepodprt jezik: angleško
  assert.equal(zaGlas("", "sl"), "");
  // absolutna vrednost, deljenje z dvopičjem, limita, stopinje, približno
  assert.equal(sl("|x-1| = 3"), "absolutna vrednost (x minus 1) je enako 3");
  assert.equal(sl("10:2 = 5"), "10 deljeno z 2 je enako 5");
  assert.equal(sl("x → ∞"), "x gre proti neskončno");
  assert.equal(sl("α = 30°"), "α je enako 30 stopinj");
  assert.equal(sl("π ≈ 3,14"), "pi je približno 3,14");
  assert.equal(sl("a ⇒ b"), "a sledi b");
});

test("zaGlas: kvadrat in kub le za cel eksponent; sestavljen eksponent z mejama (pregled #1498)", () => {
  const sl = (s) => zaGlas(s, "sl");
  // pri x = 2: x^(2+1) = 8, »x na kvadrat plus 1« bi pomenilo 5
  assert.equal(sl("x^(2+1)"), "x na oklepaj 2 plus 1 zaklepaj");
  assert.equal(sl("x^(3/2)"), "x na oklepaj 3 deljeno z 2 zaklepaj");
  assert.equal(sl("x^(n-1) = 1"), "x na oklepaj n minus 1 zaklepaj je enako 1");
  assert.doesNotMatch(sl("x^(2x)"), /kvadrat/);
  // cel eksponent 2 ali 3 ostane kvadrat in kub, tudi v oklepaju
  assert.equal(sl("x^2 + 1"), "x na kvadrat plus 1");
  assert.equal(sl("x^(2) + x^(3)"), "x na kvadrat plus x na kub");
  assert.equal(sl("x^3"), "x na kub");
  assert.equal(sl("x^2,5"), "x na 2,5");
  assert.equal(sl("Velja x^2."), "Velja x na kvadrat."); // pika na koncu stavka ni decimalka
  assert.equal(zaGlas("x^(2+1)", "en"), "x to the power of open bracket 2 plus 1 close bracket");
  for (const j of ["sl", "en", "de", "hr", "it", "hu"]) assert.doesNotMatch(zaGlas("x^(2+1)", j), /undefined/, j);
});

test("deliZaBranje: brez praznih delov; velikost pisave v mejah", () => {
  assert.deepEqual(deliZaBranje([{ vir: "rokopis", besedilo: "  a + b  " }, { vir: "racun", besedilo: " " }, { vir: "namig", besedilo: null }]), [{ vir: "rokopis", besedilo: "a + b" }]);
  assert.ok(PISAVA.min < PISAVA.privzeto && PISAVA.privzeto < PISAVA.max);
});

test("kosi: dolgo besedilo po stavkih, največ 200 znakov (glas sredi dolgega besedila ne utihne)", () => {
  assert.deepEqual(kosi("Prvi. Drugi stavek!"), ["Prvi. Drugi stavek!"]);
  const k = kosi("Uvod. " + "beseda ".repeat(80) + "Konec.");
  assert.ok(k.length >= 3 && k.every((x) => x.length <= 200), JSON.stringify(k.map((x) => x.length)));
  assert.equal(k.join(" ").replace(/\s+/g, " "), ("Uvod. " + "beseda ".repeat(80) + "Konec.").replace(/\s+/g, " ").trim());
  assert.deepEqual(kosi("  "), []);
  assert.equal(PISAVA.max % PISAVA.korak, PISAVA.min % PISAVA.korak, "A+ do največje velikosti v enakih korakih");
});

test("zaGlas: večmesten nadpisan eksponent je en eksponent (AUDIT-290)", () => {
  assert.equal(zaGlas("2²³"), "2 na 23");
  assert.equal(zaGlas("10⁻²³"), "10 na minus 23");
  assert.equal(zaGlas("2·10⁻³"), "2 krat 10 na minus 3");
  assert.equal(zaGlas("2²⁴"), "2 na 24");
  assert.equal(zaGlas("x²+1"), "x na kvadrat plus 1");
  assert.equal(zaGlas("x³"), "x na kub");
});

test("bralnik: decimalna pika brez vodilne ničle ne izgine (AUDIT-440)", () => {
  assert.deepEqual(kosi(".5+1"), [".5+1"]);
  assert.deepEqual(kosi(zaGlas(".5+1", "sl")), ["0.5 plus 1"]);
  assert.equal(zaGlas("x = .5", "sl"), "x je enako 0.5");
  assert.equal(zaGlas(",5 + 1", "sl"), "0,5 plus 1");
  assert.equal(zaGlas("Konec. 5 jabolk", "sl"), "Konec. 5 jabolk", "pika na koncu stavka ostane");
  assert.equal(zaGlas("1,5 + 2", "sl"), "1,5 plus 2");
  assert.equal(zaGlas("(.5)", "sl"), "(0.5)");
  assert.equal(zaGlas("(.5,.5)", "sl"), "(0.5,0.5)");
  assert.equal(zaGlas("1,2,3", "sl"), "1,2,3");
  assert.equal(zaGlas("f(2),3", "sl"), "f(2),3", "vejica za oklepajem ni decimalna");
  assert.equal(zaGlas("x²,5", "sl"), "x na 2,5", "kot prej, brez vrinjene ničle");
});
