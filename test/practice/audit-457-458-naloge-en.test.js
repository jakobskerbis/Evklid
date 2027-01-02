// AUDIT-457: množina in člen v angleških nalogah. AUDIT-458: naloge, ki so v angleščini ostale cele slovenske.
import test, { before } from "node:test";
import assert from "node:assert/strict";
import { GENERATORS, generateTask } from "../../server/practice/index.js";
import { naloziAngleske } from "../../server/practice/naloga-en.js";
import { imenaSpojin } from "../../server/prevodi/imena-spojin.js";
import { steviloEn } from "../../server/prevodi/stevilo-en.js";

before(() => naloziAngleske());
/** Vsa besedila angleških nalog generatorja (n semen, tri ravni); naloga, ki je ostala slovenska, test podre. */
function besedila(id, n) {
  const g = GENERATORS.find((x) => x.id === id);
  assert.ok(g, id);
  const out = [];
  for (let s = 1; s <= n; s++)
    for (let r = 1; r <= 3; r++) {
      const t = generateTask(g.topics[0], r, s * 7919, "en-GB", g.maxYear ?? null, id);
      if (!t) continue;
      assert.equal(t.textLang, "en", `${id} raven ${r} seme ${s * 7919}: ${t.text}`);
      out.push(...[t.text, t.hint, t.solution, t.answer.options].flat().filter((x) => typeof x === "string"));
    }
  assert.ok(out.length > n);
  return out;
}

test("AUDIT-457: število in člen se ujemata s samostalnikom", () => {
  for (const [sl, en] of [
    ["$2$ atom of carbon and 1 atoms of oxygen", "$2$ atoms of carbon and 1 atom of oxygen"],
    ["one molecules of water reacts", "one molecule of water reacts"],
    ["The equation has 4 solution.", "The equation has 4 solutions."],
    ["There are 1 molecules of water.", "There is 1 molecule of water."],
    ["There are $1$ of them.", "There is $1$ of them."],
    ["each of them exactly 1 times", "each of them exactly once"],
    ["So it is a a radical.", "So it is a radical."],
    ["It is a an ion.", "It is an ion."],
    ["It is a neither acid nor base.", "It is neither acid nor base."],
  ])
    assert.equal(steviloEn(sl), en);
  for (const s of ["Between n units in a chain there are n − 1 bonds.", "n − 1 molecules of water", "Method 2 solution.", "Group 1 ions form", "each one bonds with the next", "1 times 5 is 5", "25 apple trees", "0.1 hours", "$x = 2$ solution", "6 electron domains", "of 21 atoms", "In DNA, A always pairs with T", "There are 12 solutions."])
    assert.equal(steviloEn(s), s);
});

test("AUDIT-457: naloge iz najdbe nimajo napačne množine ali dvojnega člena", () => {
  const NAPAKA = /(?<![\d.,/])\$?\b(?:[2-9]|[1-9]\d+)\$? (?:atom|molecule|ion|solution)(?= of |[.,?])|(?<![\d.,/$-])\b(?:1|one)\$? (?:atoms|molecules|ions|solutions)\b|\b(?:a|an|the) (?:a|an|the) (?=\p{L}{3,})/iu;
  for (const id of ["gim-mnozina-dop", "dod-kem-ss-3-mehanizmi", "mat-ss1-matura-linearne-enacbe", "alkoholi-druge", "nevtralizacija-druge"])
    for (const b of besedila(id, 60)) assert.doesNotMatch(b, NAPAKA, id);
});

test("AUDIT-458: naloge iz najdbe so v angleščini pri vsakem semenu", () => {
  for (const id of ["dod-mat-ss34-racionalne-funkcije", "dod-fiz-ss-krozenje", "dod-fiz-ss-indukcija", "gim-kompleksna-dop", "dod-kem-ss-3-aminokisline"]) besedila(id, 150);
});

test("AUDIT-458: ime ketona s številko v sredini nima odvečnega e", () => {
  assert.equal(imenaSpojin("pentan-3-on"), "pentan-3-one");
  assert.equal(imenaSpojin("pentane-3-one"), "pentan-3-one");
  assert.equal(imenaSpojin("butane-1,4-diol"), "butane-1,4-diol");
});
