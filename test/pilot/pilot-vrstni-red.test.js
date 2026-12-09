// Prvi preizkus znanja je prvi korak člana pilota (j, 1. 12. 2026): kartica preizkusa je na vrhu, dokler prvi preizkus
// ni končan; uvodno obvestilo in stran vabila ga omenita pred vajo. Pilot traja do 31. 1. 2027.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { quizFirst, cardOrder } from "../../public/pilot/pilot-vrstni-red.js";
import { PILOT_DO_DEFAULT } from "../../server/accounts/pilot-meja.js";
import { LIVE_UI_LANGUAGES } from "../../public/i18n/languages.js";

const member = (pre = {}, extra = {}) => ({ member: true, quiz: { pre, post: {} }, ...extra });

test("preizkus je prvi, dokler prvi preizkus ni končan", () => {
  assert.equal(quizFirst(member()), true, "nov član");
  assert.equal(quizFirst(member({ started: true })), true, "začet, ne končan");
  assert.equal(quizFirst(member({ done: true })), false, "končan: običajni vrstni red");
  assert.equal(quizFirst(member({}, { quizNone: true })), false, "za njegovo snov preizkusa ni");
  assert.equal(quizFirst({ member: false }), false, "nečlan");
  assert.equal(quizFirst(null), false, "stanje še ni naloženo");
});

test("številke kartic sledijo vrstnemu redu prikaza", () => {
  assert.deepEqual(cardOrder(member()), { quiz: 1, scan: 2, feature: 3, flag: 4, survey: 5 });
  assert.deepEqual(cardOrder(member({ done: true })), { scan: 1, feature: 2, flag: 3, survey: 4, quiz: 5 });
  // Pravkar oddan prvi preizkus: kartica ostane na vrhu do naslednjega odprtja zaslona (UX-167), številke ji sledijo.
  assert.deepEqual(cardOrder(member({ done: true }), true), { quiz: 1, scan: 2, feature: 3, flag: 4, survey: 5 });
});

test("zaslon pilota, obvestilo in vabilo uporabijo vrstni red", () => {
  const src = fs.readFileSync(new URL("../../public/pilot/pilot-naloge.js", import.meta.url), "utf8");
  assert.match(src, /const top = \(quizTop \|\|= quizFirst\(s\)\);[\s\S]*?top \? \[quizCard, scanCard/, "kartica preizkusa na vrhu (in tam ostane po oddaji)");
  assert.match(src, /first \? "pn\.quizStart"/, "gumb uvodnega obvestila začne preizkus");
  assert.doesNotMatch(src, /head\([1-5], "/, "številke kartic niso več stalne");
  // Po »Začni preizkus« vrh kartice pod glavo, fokus na gumbu (UX-141; v brskalniku test/pilot/pilot-preizkus-pot.test.js).
  assert.match(src, /if \(dlg\.dataset\.first\) return openQuiz\(\);/);
  // Vrh kartice pod glavo, gumb s fokusom pa ves nad spodnjo vrstico (showQuizCard; test/pilot/pilot-preizkus-pot.test.js).
  assert.match(src, /if \(b\?\.height && b\.bottom - d > dno\) d = b\.bottom - dno;\s*\(sc \|\| window\)\.scrollBy\(\{ top: d/);
  const vab = fs.readFileSync(new URL("../../public/strani/vabilo.js", import.meta.url), "utf8");
  assert.ok(vab.indexOf('t("vab.ask0")') > 0 && vab.indexOf('t("vab.ask0")') < vab.indexOf('t("vab.ask1")'), "vabilo: preizkus je prva prošnja");
});

test("nova besedila so v vseh živih jezikih", async () => {
  const { default: sl } = await import("../../public/i18n/sl.js");
  for (const lang of LIVE_UI_LANGUAGES) {
    const dict = lang === "sl" ? sl : JSON.parse(fs.readFileSync(new URL(`../../public/i18n/ui/${lang}.json`, import.meta.url), "utf8"));
    for (const k of ["pn.introQuizFirst", "vab.ask0", "pn.introWhereQuiz"]) assert.ok(String(dict[k] || "").length > 40, `${lang}: ${k}`);
    assert.match(String(dict["pn.quizContinueAt"] || ""), /\{i\}.*\{n\}/, `${lang}: pn.quizContinueAt`);
  }
});

test("pilot traja do 31. 1. 2027 (koda in render.yaml)", () => {
  assert.equal(PILOT_DO_DEFAULT, "2027-01-31");
  const yaml = fs.readFileSync(new URL("../../render.yaml", import.meta.url), "utf8");
  assert.match(yaml, /key: EVKLID_PILOT_DO\n\s+value: "2027-01-31"/);
});
