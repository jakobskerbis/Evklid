// AUDIT-308 (P2), AUDIT-309 (P3) in ostanek AUDIT-289 (j »Popravi obe«, 23. 12. 2026): sodba končne vrednosti v klepetu.
// 308: vsak izid verifyAi, ki ni »wrong«, je štel kot potrditev, tudi »big« (16 decimalk, kopija s kalkulatorja).
// 309: »4!« se je bralo kot 4. 289: pri zelo majhni rešitvi je bil »potrjen« tudi desetkratnik.
import test from "node:test";
import assert from "node:assert/strict";
import { presolve, claimNote, codeFindings } from "../../server/live-check.js";
import { stepVerdict } from "../../server/sodba-koraka.js";
import { sodbaResitve } from "../../server/preverjanje/zaokrozitev.js";

const sodba = (naloga, korak) => {
  const v = stepVerdict(korak, {
    pre: presolve(naloga, { first: true }),
    prevTutor: "",
    seen: naloga,
    turns: 1,
  });
  return v ? (v.wrong ? "napačno" : "pravilno") : null;
};
const opomba = (naloga, korak) => {
  const n = claimNote(korak, presolve(naloga, { first: true }));
  return n ? (/is WRONG/.test(n) ? "napačno" : "pravilno") : null;
};

test("AUDIT-308: napačna rešitev s 16 decimalkami ni potrjena", () => {
  for (const [naloga, korak] of [
    ["Reši 3x = 2.", "x = 0,3333333333333333"],
    ["Reši 7x = 3.", "x = 0,8571428571428571"],
    ["Reši x^2 = 2.", "x = 1,7320508075688772"],
  ]) {
    assert.equal(sodba(naloga, korak), "napačno", `${naloga} ${korak}`);
    assert.equal(opomba(naloga, korak), "napačno", `${naloga} ${korak}`);
  }
});

test("AUDIT-308: prava rešitev s 16 decimalkami ostane pravilna", () => {
  for (const [naloga, korak] of [
    ["Reši 3x = 2.", "x = 0,6666666666666666"],
    ["Reši 3x = 2.", "x = 0,6666666666666667"],
    ["Reši 7x = 3.", "x = 0,42857142857142855"],
    ["Reši x^2 = 2.", "x = 1,4142135623730951"],
  ])
    assert.equal(sodba(naloga, korak), "pravilno", `${naloga} ${korak}`);
});

test("pregled #1676: netočen koren reševalnika ne zavrne pravilne vrednosti", () => {
  // manjši koren iz (b − √(b² − 4))/2 izgubi števke; verifyAi pa vrednost potrdi točno
  for (const [naloga, korak] of [
    ["Reši x^2 - 14371x + 1 = 0.", "x = 0,000069584580"],
    ["Reši x^2 - 4477x + 1 = 0.", "x = 0,00022336387087"],
    ["Reši x^2 - 10000x + 1 = 0.", "x = 0,00010000000100"],
    ["Reši x^2 - 4865x + 1 = 0.", "x = 0,000205549855"],
  ])
    assert.equal(sodba(naloga, korak), "pravilno", `${naloga} ${korak}`);
  assert.notEqual(
    sodba("Reši x^2 - 10000x + 1 = 0.", "x = 0,00010000000100000002"),
    "napačno",
  );
});

test("pregled 2 #1676: koren, ki ga reševalnik da le približno (≈), ni napačen", () => {
  for (const [naloga, korak] of [
    ["Reši x^4 - 3x^2 + x = 0.", "x = 0,3472963553338607"],
    ["Reši x^4 - 3x^2 + x = 0.", "x = 1,5320888862379561"],
    ["Reši (x-2)(x^5 - x - 1) = 0.", "x = 1,1673039782614187"],
  ])
    assert.notEqual(sodba(naloga, korak), "napačno", `${naloga} ${korak}`);
  const f = (naloga, odgovor) =>
    codeFindings(odgovor, presolve(naloga, { first: true }), naloga).issue;
  assert.equal(
    f(
      "Reši x^4 - 3x^2 + x = 0.",
      "Rešitev je tudi $x = 0{,}3472963553338607$.",
    ),
    null,
  );
  // napačna vrednost pri isti nalogi ostane napačna (verifyAi »wrong«)
  assert.equal(sodba("Reši x^4 - 3x^2 + x = 0.", "x = 1"), "napačno");
});

test("AUDIT-308: inštruktorjeva vrednost (valueIssue)", () => {
  const f = (naloga, odgovor) =>
    codeFindings(odgovor, presolve(naloga, { first: true }), naloga).issue;
  assert.ok(f("Reši 3x = 2.", "Rešitev je $x = 0{,}3333333333333333$."));
  assert.equal(
    f("Reši 3x = 2.", "Rešitev je $x = 0{,}6666666666666666$."),
    null,
  );
  assert.equal(f("Reši 3x = 2.", "Rešitev je $x = \\frac{2}{3}$."), null);
  assert.equal(
    f(
      "Reši x^2 - 10000x + 1 = 0.",
      "Rešitvi sta $x_1 = 0{,}00010000000100$ in $x_2 = 9999{,}9998999999990$.",
    ),
    null,
  );
});

test("AUDIT-289 ostanek: zelo majhna rešitev, desetkratnik ni potrjen", () => {
  assert.notEqual(
    sodba("Reši 10000000000000x = 1.", "x = 0,000000000001"),
    "pravilno",
  );
  assert.equal(
    sodba("Reši 10000000000000x = 1.", "x = 0,0000000000001"),
    "pravilno",
  );
  assert.equal(sodba("Reši 1000000000x = 5.", "x = 0,000000004"), "napačno");
  assert.equal(sodba("Reši 1000000000x = 5.", "x = 0,000000005"), "pravilno");
  assert.notEqual(sodba("Reši 10000000000000x = 1.", "x = 0"), "pravilno");
});

test("AUDIT-309: število s klicajem (fakulteta) brez sodbe kode", () => {
  assert.equal(sodba("Izračunaj 2 · 3 - 2.", "4!"), null);
  assert.equal(sodba("Reši x + 1 = 25.", "x = 4!"), null);
  assert.equal(sodba("Reši x + 1 = 25.", "x = 24!"), null);
  // brez klicaja kot prej
  assert.equal(sodba("Izračunaj 2 · 3 - 2.", "4"), "pravilno");
  assert.equal(sodba("Reši x + 1 = 25.", "x = 24"), "pravilno");
  assert.equal(sodba("Reši x + 1 = 25.", "x = 4"), "napačno");
});

test("sodbaResitve: le uspešno preverjanje je potrditev", () => {
  const sols = [{ v: "x", x: 2 / 3 }];
  assert.equal(
    sodbaResitve(
      { verified: false, reason: "big" },
      "x",
      1 / 3,
      "0,3333333333333333",
      sols,
    ),
    "ne",
  );
  assert.equal(
    sodbaResitve(
      { verified: false, reason: "unknown" },
      "x",
      2 / 3,
      "0,6666666666666666",
      sols,
    ),
    "da",
  );
  assert.equal(
    sodbaResitve({ verified: false, reason: "big" }, "y", 5, "5", sols),
    "nejasno",
  );
  assert.equal(
    sodbaResitve({ verified: false, reason: "kind" }, "x", 5, "5", []),
    "nejasno",
  );
  assert.equal(
    sodbaResitve({ verified: true, reason: null }, "x", 7, "7", sols),
    "da",
  ); // reševalnik ni našel vseh rešitev
  assert.equal(
    sodbaResitve({ verified: false, reason: "wrong" }, "x", 7, "7", []),
    "ne",
  );
});
