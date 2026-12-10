// AUDIT-188 (10. 12. 2026): vidna opomba ob prezrti sodbi SymPy. Prej je verdictNoteSafe vsako sodbo SymPy brez naloge
// za reševalnik (pre === null) zavrnil (taskModified brez pre = »naloga spremenjena«) in uporabil pravilo prevTutor,
// čeprav sodba-cas.js inštruktorjevo vprašanje presodi sama. Meritev: scripts/meritve/meri-brez-api.mjs.
import { test } from "node:test";
import assert from "node:assert/strict";
import { stepVerdict, verdictNoteSafe } from "../../server/sodba-koraka.js";
import { presolve } from "../../server/live-check.js";

// sodba kot jo vrne sodbaCas (server/preverjanje/sodba-cas.js)
const napaka = { wrong: true, partial: false, finding: "korak ne drži", fact: null, how: "symbolic", status: "napaka", vir: "sympy" };
const prav = { wrong: false, partial: false, finding: "korak drži", fact: null, how: "symbolic", status: "izracunano", vir: "sympy" };

test("AUDIT-188: sodba SymPy brez naloge za reševalnik dobi opombo, ko jo inštruktor prezre", () => {
  const taskMsg = "Poenostavi (2a - 3)^2 - (a + 1)(a - 1)";
  // inštruktorjevo vprašanje s TeX in dvema stavkoma (pravilo prevTutor velja le za sodbe proti nalogi)
  const prevTutor = "Začni s kvadratom binoma. Koliko je $(2a - 3)^2$?";
  assert.equal(verdictNoteSafe("Da, pravilno! Kaj narediš naprej?", napaka, { prevTutor, taskMsg, pre: null }), true);
  assert.equal(verdictNoteSafe("Ne, to ni prav. Preveri še enkrat.", prav, { prevTutor: "Kako izračunaš prvo koordinato temena $p$?", taskMsg: "Določi teme parabole f(x) = 2x^2 - 8x + 3", pre: null }), true);
  // inštruktor je sledil sodbi: brez opombe
  assert.equal(verdictNoteSafe("Ne, to ni prav. Preveri še enkrat.", napaka, { prevTutor, taskMsg, pre: null }), false);
});

test("AUDIT-188: hipotetično vprašanje inštruktorja ostane brez opombe (pregled)", () => {
  const taskMsg = "Razstavi x^2 - 6x + 8";
  for (const prevTutor of ["Kaj bi dobil, če bi bilo zadnje število devet?", "Kaj bi dobil, če bi bil pred šest iks plus?", "Kaj bi dobil, če bi bila na mestu dvojke trojka?", "What would you get if the last number were nine?", "Recimo, da je zadnje število devet. Kaj dobiš?", "Zamenjaj šest z devet. Kaj dobiš?", "Kaj dobiš za devet?"]) {
    assert.equal(verdictNoteSafe("Da, pravilno! Kaj narediš naprej?", napaka, { prevTutor, taskMsg, pre: null }), false, prevTutor);
  }
});

test("AUDIT-188: brez opombe, ko sporočilo z nalogo nalogo spreminja ali naloge ni", () => {
  for (const taskMsg of ["", "Oprosti, mislil sem (2a - 5)^2 - (a + 1)(a - 1)", "Kaj pa (2a - 3)^2?", "V knjigi piše (3a - 2)^2, ne (2a - 3)^2", "Namesto 3 vzemi 5.", "Ups, narobe sem napisal. Razstavi x^2 - 6x + 9"]) {
    assert.equal(verdictNoteSafe("Da, pravilno!", napaka, { prevTutor: "Kaj dobiš?", taskMsg, pre: null }), false, taskMsg);
  }
});

test("AUDIT-188: sodbe proti nalogi (stepVerdict) ostanejo pri strogih pravilih", () => {
  const T = "Reši enačbo $3x + 7 = 22$.";
  const pre = presolve(T);
  const v = stepVerdict("x = 6", { pre, prevTutor: "Koliko je $x$?" });
  assert.equal(v?.wrong, true);
  assert.equal(v.vir, undefined);
  assert.equal(verdictNoteSafe("Da, pravilno!", v, { prevTutor: "Kaj dobiš za x?", taskMsg: T, pre }), true);
  // pre === null: taskModified velja kot prej (brez opombe)
  assert.equal(verdictNoteSafe("Da, pravilno!", v, { prevTutor: "Kaj dobiš za x?", taskMsg: T, pre: null }), false);
  // inštruktorjevo vprašanje s števko ali TeX: brez opombe kot prej
  assert.equal(verdictNoteSafe("Da, pravilno!", v, { prevTutor: "Odštej 7. Kaj dobiš?", taskMsg: T, pre }), false);
});
