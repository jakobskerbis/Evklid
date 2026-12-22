// AUDIT-120: ob golem napačnem rezultatu opomba ne zahteva vsega postopka, ampak usmeri na korak, ki najverjetneje
// da učenčevo število (predznak, faktor 2, obratna vrednost, pretvorba). Vadnica prepozna »množil namesto delil«.
import test from "node:test";
import assert from "node:assert/strict";
import { diagnose, checkAnswer } from "../../server/practice/check.js";
import { presolve, claimNote, slipNote, verdictNote, RESULT_ONLY } from "../../server/live-check.js";
import { stepVerdict } from "../../server/sodba-koraka.js";

const koda = (prav, ucenec) => diagnose({ value: prav }, { value: ucenec, decimals: 6, unit: "" }).mistake?.code ?? null;

test("AUDIT-120: diagnose prepozna obratno operacijo (pretvorbeni faktor v napačno smer)", () => {
  assert.equal(koda(20, 259.2), "chk.inverseOp"); // 72 · 3,6 namesto 72 : 3,6
  // pregled #1266: razmerje 4 je lahko premer namesto polmera, celo število z dvema mestoma naključje
  assert.equal(koda(12, 3), null);
  assert.equal(checkAnswer({ type: "number", value: 9 * Math.PI, decimals: 1 }, "113,1").mistake?.code, undefined);
  assert.equal(checkAnswer({ type: "number", value: 1, decimals: 0 }, "13").mistake?.code, undefined);
  assert.equal(checkAnswer({ type: "number", value: 7, decimals: 0 }, "2").mistake?.code, undefined);
  assert.equal(koda(300, 5 / 60), "chk.inverseOp"); // 5 : 60 namesto 5 · 60
  // obstoječi namigi ostanejo
  assert.equal(koda(3, -3), "chk.sign");
  assert.equal(koda(3, 6), "chk.factor2Big");
  assert.equal(koda(3, 30), "chk.magnitudeBig");
  assert.equal(koda(4, 0.25), "chk.reciprocal");
  assert.equal(koda(7, 8), null);
  assert.equal(checkAnswer({ type: "number", value: 20 }, "259,2").mistake?.code, "chk.inverseOp");
});

test("AUDIT-120: slipNote imenuje vzorec in nikoli ne pove prave vrednosti", () => {
  assert.match(slipNote(-3, 3), /^The student's number -3 is the right value with the opposite sign/);
  assert.match(slipNote(6, 3), /do not state the right value or the ratio/);
  assert.match(slipNote(6, 3), /twice/);
  assert.match(slipNote(259.2, 20), /multiplying instead of dividing/);
  assert.equal(slipNote(8, 7), "");
  assert.equal(slipNote(13, 1), "");
  assert.equal(slipNote(52, 4), "");
  assert.match(slipNote(259.2, 20, "259,2"), /multiplying instead of dividing/);
  assert.equal(slipNote(NaN, 7), "");
  for (const [s, r] of [[-3, 3], [6, 3], [259.2, 20], [0.25, 4]]) assert.doesNotMatch(slipNote(s, r, "N"), new RegExp(`\\b${r}\\b`));
});

test("AUDIT-120: opombe ne zahtevajo vsega postopka, ampak vprašanje o enem koraku", () => {
  const pre = presolve("Reši enačbo $2x = 6$", { first: true });
  const claim = claimNote("x = 6", pre);
  assert.match(claim, /twice the right value/);
  assert.ok(claim.includes(RESULT_ONLY));
  assert.doesNotMatch(claim, /ask for it;/);
  assert.ok(verdictNote("x").includes(RESULT_ONLY));
  assert.doesNotMatch(verdictNote("x"), /ask for the working/);
  // pravilen rezultat: brez vzorca
  assert.doesNotMatch(claimNote("x = 3", pre), /The student's number/);
  const v = stepVerdict("x = 6", { pre, prevTutor: "Kaj dobiš?" });
  assert.equal(v.wrong, true);
  assert.match(v.note, /twice the right value/);
  assert.doesNotMatch(v.note, /ask for the working/);
  const neg = stepVerdict("x = -3", { pre: presolve("Reši enačbo $2x - 1 = 5$", { first: true }), prevTutor: "Kaj dobiš?" });
  assert.match(neg.note, /opposite sign/);
  // brez prepoznanega vzorca: vprašaj, kako je dobil število, ne ugibaj (pregled #1266)
  assert.match(RESULT_ONLY, /if no step plausibly gives their number, ask how they got it/);
});

test("AUDIT-120: vrstica o zdrsu le za prvo navedeno napako in ne pri negotovem branju (pregled #1266)", () => {
  const pre = presolve("Reši enačbo $2x = 6$", { first: true });
  const v = stepVerdict("6 · 2 = 24, x = 5", { pre, prevTutor: "Kaj dobiš?" });
  assert.equal(v.wrong, true);
  assert.doesNotMatch(v.note, /The student's number/);
  assert.doesNotMatch(stepVerdict("7 · 8 = 54\n12 · 2 = 48", {}).note, /The student's number/);
  assert.match(stepVerdict("12 · 2 = 48\n7 · 8 = 54", {}).note, /The student's number 48 is twice/);
  const q = stepVerdict("72 · 3,6 = 20", {});
  assert.doesNotMatch(q?.note ?? "", /The student's number/);
});

test("AUDIT-120: vmesni račun in odgovor na inštruktorjevo vprašanje dobita vzorec, naključna napaka ne", () => {
  const dvakrat = stepVerdict("12 · 2 = 48", {});
  assert.equal(dvakrat.wrong, true);
  assert.match(dvakrat.note, /twice the right value/);
  const nakljucno = stepVerdict("7 · 8 = 54", {});
  assert.equal(nakljucno.wrong, true);
  assert.doesNotMatch(nakljucno.note, /The student's number/);
  const T = presolve("Izračunaj $12 \\cdot 2 + 1$.", { first: true, narrow: false });
  const odg = stepVerdict("-24?", { pre: T, prevTutor: "Koliko je $12 \\cdot 2$?" });
  assert.equal(odg?.wrong, true);
  assert.match(odg.note, /opposite sign/);
});
