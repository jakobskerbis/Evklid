// Naše pole v angleščini (server/izpiti/pole-en.js): popoln prevod, ista zgradba, točke, pravilne izbire, formule in slike.
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { ourPaperIds, loadOurPaper, validatePaper } from "../../server/izpiti/our-papers.js";
import { zamenjajBesedila, odtisBesedila, polaEn } from "../../server/izpiti/pole-en.js";
import { besedilaPole } from "../../scripts/prevodi/pole.mjs";
import { primerjajPrevod, slovenskiOstanki } from "../../server/vsebina/prevod-preverjanje.js";

const EN = path.join(import.meta.dirname, "..", "..", "content", "prevodi", "en", "exam-papers");
const brezBesedil = (p) => JSON.stringify(zamenjajBesedila(p, () => "¤")).replace(/viewBox=\\"[^"]*"/g, ""); // angleška slika ima širši rob

test("vsaka naša pola ima popoln angleški prevod z isto zgradbo, števili in formulami", () => {
  const napake = [];
  for (const id of ourPaperIds().keys()) {
    const sl = loadOurPaper(id), en = loadOurPaper(id, "en");
    if (en.textLang !== "en") {
      napake.push(`${id}: ni popolnega prevoda (node scripts/prevodi/pole.mjs stanje)`);
      continue;
    }
    const { textLang, ...brez } = en;
    assert.equal(brezBesedil(brez), brezBesedil(sl), id);
    const { besedila } = JSON.parse(fs.readFileSync(path.join(EN, `${id}.json`), "utf8"));
    const { md, mesta } = besedilaPole(sl);
    const prevod = ["", ...mesta.flatMap(([s]) => [...besedila[odtisBesedila(s)].split("\n"), ""])].join("\n");
    for (const n of primerjajPrevod(md, prevod).napake) napake.push(`${id}: ${n}`);
    for (const o of slovenskiOstanki(prevod)) napake.push(`${id}: »${o.beseda}« v: ${o.vrstica}`);
    for (const n of validatePaper(en).errors.filter((x) => /svg|formula|izbire/.test(x))) napake.push(`${id}: ${n}`);
  }
  assert.deepEqual(napake.slice(0, 40), []);
  // Kar učenec res dobi: brez slovenskih oznak (»Podatki:«, »Preizkus:«), tudi sredi vrstice.
  const oznake = [];
  for (const id of ourPaperIds().keys())
    zamenjajBesedila(loadOurPaper(id, "en"), (s) => {
      const m = /(?<!\p{L})(?:Podatki|Iščemo|Preizkus|Preveri|Odgovor|Rešitev|Točkovanje|Postopek|Formule|Pazi na|Namig)(?!\p{L})/u.exec(s);
      if (m) oznake.push(`${id}: ${s.slice(Math.max(0, m.index - 20), m.index + 40)}`);
      return s;
    });
  assert.deepEqual(oznake, []);
});

test("nepopoln prevod: učenec dobi celo polo v slovenščini; slovenska pola je nespremenjena", () => {
  const id = [...ourPaperIds().keys()][0];
  const izvirna = loadOurPaper(id);
  assert.equal(izvirna.textLang, undefined);
  assert.deepEqual(loadOurPaper(id, "de"), izvirna);
  const spremenjena = structuredClone(izvirna);
  spremenjena.tasks[0].parts[0].text = "Novo slovensko besedilo brez prevoda.";
  assert.equal(polaEn(id, spremenjena), null);
  assert.deepEqual(loadOurPaper(id, "sl"), izvirna);
  assert.equal(zamenjajBesedila({ figure: '<svg viewBox="0 0 1 1"><text x="1">Voda</text></svg>' }, (s) => s.toUpperCase()).figure, '<svg viewBox="0 0 1 1"><text x="1">VODA</text></svg>');
});
