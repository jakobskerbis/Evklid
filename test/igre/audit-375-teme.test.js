// AUDIT-375: pojem igre z več temami učne poti pove, katero temo uči naloga, da se napaka zapiše pri pravi temi.
import test from "node:test";
import assert from "node:assert/strict";
import { makeQuestion } from "../../public/games/topics.js";
import { LESSONS } from "../../public/games/lessons.js";
import { topicForGame } from "../../server/napredek/weaknesses.js";

// pojem → [vzorec naloge, konec imena teme]
const PRAV = {
  area: [[/▭/, "pravokotnika-in-kvadrata"], [/△/, "ploscina-trikotnika"], [/[▱⏢]/, "stirikotnikov"]],
  volume: [[/⬛|×/, "kocka-in-kvader"], [/⌭/, "/valj"], [/◬/, "/stozec"]],
  surface: [[/⬛|×/, "kocka-in-kvader"], [/●/, "/krogla"]],
  domain: [[/√/, "funkcije-in-njihove-lastnosti"], [/ln/, "logaritemska-funkcija-in-enacbe"], [/1 \//, "racionalne-funkcije"]],
  units: [[/²/, "pravokotnika-in-kvadrata"], [/³/, "kocka-in-kvader"], [/./, "merske-enote"]],
  intercept: [[/f\(0\)/, "/linearna-funkcija"], [/./, "graf-linearne-funkcije"]],
  line_eq: [[/n = |c = /, "/linearna-funkcija"], [/./, "premica-v-ravnini"]],
  der_value: [[/f′/, "/odvod"], [/./, "uporaba-odvoda"]],
};

test("AUDIT-375: vsaka naloga kaže na temo, ki jo uči", () => {
  for (const [pojem, pravila] of Object.entries(PRAV)) {
    const videne = new Set();
    for (const tier of [1, 2, 3])
      for (let i = 0; i < 150; i++) {
        const q = makeQuestion(pojem, tier);
        const tema = LESSONS[pojem][q.tema];
        const [, prav] = pravila.find(([v]) => v.test(q.q));
        assert.ok(tema?.endsWith(prav), `${pojem} ${tier}: »${q.q}« → ${tema}`);
        videne.add(q.tema);
      }
    assert.equal(videne.size, LESSONS[pojem].length, `${pojem}: vse teme pridejo na vrsto`);
  }
});

test("AUDIT-375: starejša aplikacija (brez polja) pri definicijskem območju dobi isto temo kot prej", () => {
  assert.ok(topicForGame(LESSONS.domain, 11).endsWith("logaritemska-funkcija-in-enacbe"));
  assert.ok(topicForGame(LESSONS.domain, 12).endsWith("racionalne-funkcije"));
});
