// Ideja 40: bralnik strani, matematični zapis v besede za govor (public/zvezek/bralnik.js).
import test from "node:test";
import assert from "node:assert/strict";
import { zaGlas, deliZaBranje, PISAVA } from "../public/zvezek/bralnik.js";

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
});

test("deliZaBranje: brez praznih delov; velikost pisave v mejah", () => {
  assert.deepEqual(deliZaBranje([{ vir: "rokopis", besedilo: "  a + b  " }, { vir: "racun", besedilo: " " }, { vir: "namig", besedilo: null }]), [{ vir: "rokopis", besedilo: "a + b" }]);
  assert.ok(PISAVA.min < PISAVA.privzeto && PISAVA.privzeto < PISAVA.max);
});
