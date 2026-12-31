// AUDIT-400: v zbirki nalog ista črka v vsaki nalogi pomeni nekaj drugega (v lekciji »Vadbena maturitetna pola« je bil k v
// binomskem členu »število točk naloge«). Blok :::simboli v podrazdelku ### velja samo v njem in namesto oznak lekcije.
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import katex from "katex";
import { Marked } from "marked";
import { createRenderer } from "../../public/rich.js";
import { annotateTex, withFormulaSubject } from "../../public/formula-data.js";
import { cardFor, configureCard } from "../../public/formula-card.js";
import { izrisZObsegom } from "../../public/obseg-oznak.js";
import { lessonSteps } from "../../public/lesson-steps.js";
import { lessonView, parseLesson } from "../../server/vsebina/textbook.js";
import { checkSymbols } from "../../server/vsebina/lesson-check.js";
import { htmlLekcije } from "../../public/zvezek/lekcija.js";
import SL from "../../public/i18n/sl.js";

configureCard({ katex, t: (k, v = {}) => String(SL[k] || k).replace(/\{(\w+)\}/g, (_, n) => v[n] ?? "") });
const fx = createRenderer({ marked: new Marked(), katex, sanitize: (h) => h, annotate: (tex, o) => annotateTex(tex, undefined, o) });
// { črka: Set pomenov } za izrisan HTML
const pomeni = (html) => {
  const out = {};
  for (const [, x] of html.matchAll(/data-fx="([^"]+)"/g)) {
    const c = decodeURIComponent(x.replace(/&#x27;/g, "'").replace(/\./g, "%"));
    if (c.startsWith("u")) continue;
    (out[c.split(":")[2]] ??= new Set()).add(cardFor(c)?.label);
  }
  return out;
};
const izris = (v) => (md, s) => withFormulaSubject("MAT", () => fx.renderRich(md), s, [v.name, v.unit].filter(Boolean).join(" · "));

const TEMA = "MAT-SS-4/vadbena-maturitetna-pola";
// naloga → črka → del pomena (sl, en)
const PRICAKOVANO = {
  "Primer 1": { q: ["količnik", "ratio"], n: ["število tednov", "number of weeks"] },
  "Primer 2": { T: ["temperatura zraka", "air temperature"], t: ["čas v urah", "time in hours"] },
  "Primer 3": { v: ["hitrost", "rate of change"], a: ["meji integrala", "limits of the integral"] },
  "Naloga 4": { a: ["koeficient", "coefficient"] },
  "Naloga 5": { a_1: ["prvi člen", "first term"], d: ["diferenca", "common difference"], n: ["zaporedna številka", "position"] },
  "Naloga 6": { m: ["parameter", "parameter"] },
  "Naloga 12": { n: ["število vrst", "number of rows"], d: ["diferenca", "common difference"] },
  "Naloga 14": { k: ["člena v razvoju", "term in the expansion"] },
  "Naloga 16": { n: ["zaporedna številka", "position"] },
  "Naloga 18": { a: ["faktor rasti", "growth factor"], t: ["število let", "number of years"] },
  "Naloga 19": { a: ["pred potenco", "in front of the power"], k: ["eksponent", "exponent"] },
  "Naloga 21": { a: ["stranica", "side"] },
  "Naloga 23": { T: ["točka", "point"], a: ["velika polos", "semi-major"], b: ["mala polos", "semi-minor"] },
  "Naloga 24": { v: ["višina valja", "height of the cylinder"] },
  "Naloga 25": { a: ["stranica BC", "side BC"], v_a: ["višina na stranico", "height to side"] },
  "Naloga 26": { T: ["temperatura čaja", "temperature of the tea"], t: ["v minutah", "in minutes"], k: ["konstanta ohlajanja", "cooling constant"] },
  "Naloga 29": { V: ["prostornina", "volume"], "V'": ["odvod prostornine", "derivative of the volume"] },
  "Naloga 30": { n: ["število let", "number of years"] },
  "Naloga 31": { t: ["tangenta", "tangent"], k_t: ["smerni koeficient", "gradient"], k_p: ["smerni koeficient", "gradient"] },
  "Naloga 32": { t: ["čas po zaužitju", "after taking the drug"], v: ["po delih", "integration by parts"] },
  "Ustno vprašanje 1": { a: ["osnova", "base"] },
  "Ustno vprašanje 2": { a: ["vodilni", "leading"], b: ["vodilni", "leading"] },
  "Ustno vprašanje 3": { n: ["število členov", "number of terms"], d: ["diferenca", "common difference"] },
};
const EN = { Primer: "Example", Naloga: "Question", "Ustno vprašanje": "Oral question" };

for (const [i, jezik] of ["sl", "en"].entries()) {
  test(`AUDIT-400: črke v nalogah vadbene pole imajo pomen svoje naloge (${jezik})`, () => {
    const v = lessonView(TEMA, jezik);
    const { sections, symbols } = v.lesson;
    if (i) assert.equal(v.textLang, jezik);
    // Koraki, kot jih izriše Učbenik: en korak = ena naloga.
    const koraki = lessonSteps(sections, 0).filter((s) => s.type === "text");
    for (const [naloga, crke] of Object.entries(PRICAKOVANO)) {
      const [, ime, st] = /^(.*) (\d+)$/.exec(naloga);
      const glava = new RegExp(`^### ${i ? EN[ime] : ime} ${st}\\b`);
      const korak = koraki.filter((k) => glava.test(k.md.trimStart()));
      assert.equal(korak.length, 1, naloga);
      const p = pomeni(izrisZObsegom(korak[0].md, sections[korak[0].section].oznake, symbols, izris(v)));
      for (const [crka, pomen] of Object.entries(crke)) {
        assert.equal(p[crka]?.size, 1, `${naloga}: ${crka} ima en pomen`);
        assert.ok([...p[crka]][0].includes(pomen[i]), `${naloga}: ${crka} = ${[...p[crka]]}`);
      }
    }
    // Pravilo minute in pol ostane v razlagi; pomeni iz primerov ne uhajajo v druge dele lekcije.
    const razlaga = pomeni(izrisZObsegom(sections[1].md, sections[1].oznake, symbols, izris(v)));
    assert.match([...razlaga.k][0], i ? /number of marks/ : /število točk/);
    for (const c of ["a", "b", "q", "t"]) assert.equal(razlaga[c], undefined, `razlaga: ${c}`);
    // Lekcija ob Zvezku izriše cel razdelek naenkrat: pomeni so isti kot v Učbeniku.
    const zvezek = htmlLekcije(v, { esc: (x) => String(x), t: (x) => x, rich: (md) => fx.renderRich(md) });
    const k = pomeni(zvezek.slice(zvezek.search(/<h3>(?:Za maturo|For the Matura)/))).k;
    assert.equal(k.size, 3, `k v nalogah 14, 19 in 26: ${[...k]}`);
  });
}

test("AUDIT-400: Učbenik izriše razdelek in korak z oznakami naloge", () => {
  const js = fs.readFileSync(new URL("../../public/textbook.js", import.meta.url), "utf8");
  assert.match(js, /\$\{Rs\(s\.md, s\)\}/);
  assert.match(js, /\$\{Rs\(st\.md, sections\[st\.section\]\)\}/);
  assert.doesNotMatch(js, /\bR\((?:s|st)\.md\)/, "brez obsega bi veljale oznake lekcije");
});

test("AUDIT-400: blok v podrazdelku ### velja le v njem, zadnji blok za vso lekcijo", () => {
  const md = "---\nid: X\n---\n## Razlaga\n$k$\n\n## Za maturo\nUvod $k$.\n\n### Naloga 1\n$k$\n\n:::simboli\nk | prvi pomen | | – |\n:::\n\n### Naloga 2\n$k$\n\n## Preveri se\n\n:::simboli\nk | splošni pomen | | – |\n:::\n";
  const L = parseLesson(md);
  assert.deepEqual(L.symbols.map((g) => g.n), ["splošni pomen"]);
  assert.equal(L.sections[0].oznake, undefined);
  assert.deepEqual(L.sections[1].oznake.map((o) => [o.h, o.symbols[0].n]), [["### Naloga 1", "prvi pomen"]]);
  assert.ok(!L.sections.some((s) => s.md.includes(":::")));
  const klici = [];
  const html = izrisZObsegom(L.sections[1].md, L.sections[1].oznake, L.symbols, (m, s) => (klici.push([m.match(/### .*/)?.[0], s[0].n]), m));
  assert.deepEqual(klici, [[undefined, "splošni pomen"], ["### Naloga 1", "prvi pomen"], ["### Naloga 2", "splošni pomen"]]);
  assert.equal(html, L.sections[1].md, "nič besedila se ne izgubi");
  // Brez lastnih blokov se izriše naenkrat kot doslej.
  assert.equal(izrisZObsegom("a\n### b", undefined, 1, (m, s) => `${s}:${m}`), "1:a\n### b");
});

test("AUDIT-400: preverjevalnik lekcije preveri vsak obseg posebej", () => {
  const opozorila = (body) => { const w = []; checkSymbols(body, (e) => w.push(`E ${e}`), (x) => w.push(x)); return w; };
  const blok = (v) => `\n\n:::simboli\n${v}\n:::\n\n`;
  assert.deepEqual(opozorila(`## Za maturo\n### Naloga 1\n$$k = 2$$${blok("k | a | | – |")}## Preveri se\n$$m = 1$$${blok("m | b | | – |")}`), []);
  assert.match(opozorila(`## Za maturo\n### Naloga 1\n$$k = n$$${blok("k | a | | – |")}## Preveri se\n$$n = 1$$${blok("n | b | | – |")}`).join(), /Naloga 1: .*\bn\b/, "črka naloge manjka v njenem bloku");
  assert.match(opozorila(`## Razlaga\n$k$${blok("k | a | | – |")}## Preveri se\n$k$${blok("k | b | | – |")}`).join(), /več blokov/);
  assert.match(opozorila(`## Za maturo\n### Naloga 1\n$k$${blok("k | a | | – |")}$k$${blok("k | c | | – |")}## Preveri se\n$m$${blok("m | b | | – |")}`).join(), /ima več blokov/);
  assert.match(opozorila(`## Za maturo\n### Naloga 1\n$k$${blok("k | a | | – |")}### Naloga 2\n$k$${blok("k | b | | – |")}`).join(), /manjka blok/);
});
