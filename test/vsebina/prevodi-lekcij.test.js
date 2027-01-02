// Angleški prevodi lekcij, listov formul in gradiv (content/prevodi/en) proti slovenskemu izvirniku: isti razdelki,
// vprašanja, pravilni odgovori, števila, formule in risbe (server/vsebina/prevod-preverjanje.js). Zastarel prevod (izvirnik
// se je spremenil) ni napaka: javi ga node scripts/prevodi/lekcije.mjs stanje.
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { primerjajPrevod, slovenskiOstanki, zastarel } from "../../server/vsebina/prevod-preverjanje.js";
import { loadLesson, lessonView, formulaSheetSections, searchTextbook, prevodovVPomnilniku, PREVODOV_MAX } from "../../server/vsebina/textbook.js";
import { enotaPrikaza, prikazBesedila, naslovPrikaza } from "../../server/vsebina/prevod-prikaza.js";
import { checkNumber, vnosAngleski } from "../../public/preveri-se.js";
import { answerOk } from "../../server/napredek/weaknesses.js";
import { sestavi } from "../../scripts/prevodi/lekcije.mjs";

const CONTENT = path.join(import.meta.dirname, "..", "..", "content");
const EN = path.join(CONTENT, "prevodi", "en");
const datoteke = (dir) => (fs.existsSync(dir) ? fs.readdirSync(dir, { recursive: true, withFileTypes: true }).filter((e) => e.isFile() && e.name.endsWith(".md")).map((e) => path.join(e.parentPath, e.name)) : []);
const VSE = datoteke(EN);

// Formule, ki so v prevodu namenoma drugačne (vse drugo mora biti enako izvirniku).
const DRUGACNE = {
  "lessons/UNI-ULFKKT-STATVAR/klasicna-verjetnost.md": /[$({, ][CG]+[$}, \\]/, // kovanec: C in G sta v angleščini T in H
  "lessons/UNI-ULFKKT-ORG1/alkani-alkeni-in-alkini.md": /\$1\{,\}2\$/, // lokanta 1,2, ne decimalno število
  "lessons/UNI-ULFKKT-ORG1/nomenklatura-organskih-spojin.md": /\$= 1\{,\}[234]\$/,
  "lessons/UNI-UPFAMNIT-MATPRAK1/osnove-latex-a.md": /\d\{,\}\d|\$v je hitrost\$/, // decimalna vejica je tam učna snov
};
test("vsak prevod ima izvirnik in enako zgradbo, odgovore, formule in risbe", () => {
  assert.ok(VSE.length > 0);
  const napake = [];
  for (const f of VSE) {
    const rel = path.relative(EN, f);
    const izvor = path.join(CONTENT, rel);
    if (!fs.existsSync(izvor)) {
      napake.push(`${rel}: ni izvirnika`);
      continue;
    }
    const r = primerjajPrevod(fs.readFileSync(izvor, "utf8"), fs.readFileSync(f, "utf8"));
    const drugace = DRUGACNE[rel.split(path.sep).join("/")];
    for (const n of r.napake) if (!(n.startsWith("formule ni v prevodu: ") && drugace?.test(n))) napake.push(`${rel}: ${n}`);
  }
  assert.deepEqual(napake.slice(0, 40), []);
});

// Besede, ki so v angleškem besedilu upravičeno slovenske: { "lessons/…/….md": ["beseda"] }.
const DOVOLJENE = {
  "lessons/BIO-OS-8/dna-in-dedna-informacija.md": ["oče"], // razloži oznako O na risbi
  "lessons/MAT-TEK-SS/dirichletovo-nacelo.md": ["žep"], // razloži oznako Ž na risbi
  "lessons/UNI-ULFKKT-MAT/lastne-vrednosti-in-lastni-vektorji.md": ["ker"], // \\ker, jedro preslikave
  "lessons/UNI-UPFAMNIT-MATPRAK1/osnove-latex-a.md": ["č", "š", "ž"], // vnos šumnikov
  "lessons/UNI-ULBF-CBTINF/poizvedbe-sql.md": ["količina"], // zgled imena stolpca s šumnikom
};
test("v prevodih ni slovenskih ostankov", () => {
  const ostanki = [];
  for (const f of VSE) {
    const rel = path.relative(EN, f).split(path.sep).join("/");
    const md = fs.readFileSync(f, "utf8");
    for (const o of slovenskiOstanki(md)) if (!DOVOLJENE[rel]?.includes(o.beseda)) ostanki.push(`${rel}: »${o.beseda}« v: ${o.vrstica}`);
  }
  assert.deepEqual(ostanki.slice(0, 40), []);
});

test("enota v oklepaju: »(v $…$)« v vrstici brez drugega besedila postane »(in $…$)«", () => {
  const vrstica = "$f = 42{,}5 \\cdot 1{,}5 \\approx 63{,}9$ (v $\\mathrm{MHz}$).";
  assert.deepEqual(slovenskiOstanki(vrstica).map((o) => o.beseda), ["v"]);
  const { md, napake } = sestavi(vrstica, "");
  assert.deepEqual(napake, []);
  assert.match(md, /\(in \$\\mathrm\{MHz\}\$\)/);
  assert.deepEqual(slovenskiOstanki(md), []);
});

test("primerjajPrevod najde drugačen pravilni odgovor, število, formulo in blok RACUN", () => {
  const f = VSE.find((x) => x.includes(`${path.sep}lessons${path.sep}`) && /^= .*\d/m.test(fs.readFileSync(x, "utf8")) && !zastarel(fs.readFileSync(path.join(CONTENT, path.relative(EN, x)), "utf8"), fs.readFileSync(x, "utf8")));
  assert.ok(f);
  const izvor = fs.readFileSync(path.join(CONTENT, path.relative(EN, f)), "utf8");
  const prevod = fs.readFileSync(f, "utf8");
  assert.deepEqual(primerjajPrevod(izvor, prevod).napake, []);
  const pokvarjen = (a, b) => {
    const p = prevod.replace(a, b);
    assert.notEqual(p, prevod);
    return primerjajPrevod(izvor, p).napake.join("\n");
  };
  assert.match(pokvarjen(/^= .*$/m, "= 987654 | 0"), /vprašanje \d+/);
  const formula = prevod.match(/\$[^$\n|]*=[^$\n|]*\$/)[0];
  assert.match(pokvarjen(formula, () => "$987654 = x$"), /formul/);
  assert.match(pokvarjen(/^\+ /m, "- "), /vprašanj|možnost/);
  assert.equal(primerjajPrevod(`${izvor}\nDodana vrstica.`, prevod).zastarelo, true);
});

test("sestavi: vrstni števnik z »!«, rimski števnik v tabeli, črka v risbi in bilijon", () => {
  const izvor = ["## Razlaga", "", "V telesu je $30\\,000$ milijard celic.", "", "4. raven: dobi malo.", "", "| kvadrant | predznak |", "|---|---|", "| II. | plus |", "", ":::risba premica", "opis: Hladilnik H je pri 1.", "od: 0", "do: 2", "točka: 1 | H", ":::", ""].join("\n");
  const vrstice = ["3|There are ⟦1!:$30$⟧ trillion cells in the body.", "5!|Level 4 gets little.", "7|| quadrant | sign |", "9|| II | plus |", "12|The fridge F is at 1.", "15|F"];
  const { md, napake } = sestavi(izvor, vrstice.join("\n"));
  assert.deepEqual(napake, []);
  assert.match(md, /^Level 4 gets little\.$/m);
  assert.match(md, /^\| II \| plus \|$/m);
  assert.match(md, /^točka: 1 \| F$/m);
  assert.deepEqual(primerjajPrevod(izvor, md).napake, []);
  assert.match(primerjajPrevod(izvor, md.replace("trillion", "billion")).napake.join(), /formule ni v prevodu/);
  assert.match(sestavi(izvor, vrstice.join("\n").replace("5!|", "5|")).napake.join(), /5!\|/);
});

test("sestavi: vrstica tabele s samimi števili dobi decimalno piko, seznam ostane", () => {
  const izvor = ["## Razlaga", "", "| $x$ | $y$ |", "|---|---|", "| $30^\\circ$ | 0,5 | 12 258,13 |", "| 1, 2 | 1,2,3 | (1,2) |", ""].join("\n");
  const { md, napake } = sestavi(izvor, "");
  assert.deepEqual(napake, []);
  assert.match(md, /^\| \$30\^\\circ\$ \| 0\.5 \| 12 258\.13 \|$/m);
  assert.match(md, /^\| 1, 2 \| 1,2,3 \| \(1,2\) \|$/m);
});

test("prevedena lekcija: angleški naslovi in gumbi, decimalna pika, slovenska ostane enaka", () => {
  const id = VSE.map((f) => path.relative(path.join(EN, "lessons"), f)).find((x) => !x.startsWith("..") && loadLesson(x.replace(/\.md$/, ""), "en")?.lang === "en" && /tb-solution|Rešitev/.test(fs.readFileSync(path.join(EN, "lessons", x), "utf8"))).replace(/\.md$/, "").split(path.sep).join("/");
  const en = lessonView(id, "en");
  const sl = lessonView(id);
  assert.equal(en.textLang, "en");
  assert.equal(sl.textLang, undefined);
  assert.equal(en.lesson.sections[0].title, "Why we learn this");
  assert.equal(sl.lesson.sections[0].title, "Zakaj se tega učimo");
  const vse = en.lesson.sections.map((s) => s.md).join("\n");
  assert.doesNotMatch(vse, /Pokaži|Premisli<|\*\*(?:Rešitev|Podatki|Iščemo)/);
  assert.equal(en.lesson.checks.length, sl.lesson.checks.length);
  assert.equal(naslovPrikaza("Povzetek", "sl"), "Povzetek");
  assert.equal(prikazBesedila("**Rešitev:** x", "sl"), "**Rešitev:** x");
  assert.equal(lessonView("MAT-OS-8/ni-teme-s-tem-imenom", "en"), null);
  for (const k of ["MAT-OS", "FIZ-SS"]) if (fs.existsSync(path.join(EN, "formulas", `${k}.md`))) assert.doesNotMatch(formulaSheetSections(k, "en").md, /\d,\d\d?(?!\d|,)/);
});

test("vpis števila pri prevedeni lekciji: pika, vejica, tisočice in angleške enote; sodba je enaka na strežniku", () => {
  assert.equal(vnosAngleski("1,500"), "1.500");
  assert.equal(vnosAngleski("12,345.6"), "12.345,6");
  const daljava = { type: "stevilo", q: "How far is it?", answer: "1234.5", value: 1234.5, tol: 0.01, unit: "m", wrong: [], why: "", vir: { q: "Kako daleč je?", unit: "m" } };
  for (const v of ["1,234.5", "1234.5", "1234,5"]) assert.equal(checkNumber(daljava, v).ok, true, v);
  assert.equal(vnosAngleski("0,4"), "0,4");
  assert.equal(vnosAngleski("0.40 m/s"), "0.40 m/s");
  const vir = { type: "stevilo", q: "Koliko dni traja? Zaokroži na eno decimalko.", answer: "2,5", value: 2.5, tol: 0.05, unit: "dni", wrong: [], why: "" };
  const en = { ...vir, q: "How many days does it take?", answer: "2.5", unit: enotaPrikaza("dni", "en"), vir: { q: vir.q, unit: vir.unit } };
  assert.equal(en.unit, "days");
  for (const v of ["2.5", "2,5", "2.5 days", "60 hours", "2,5 dni"]) {
    assert.equal(checkNumber(en, v).ok, true, v);
    assert.equal(answerOk(vir, { v: vnosAngleski(v) }), true, v);
  }
  const tisoc = { ...vir, value: 1500, tol: 0, unit: "", answer: "1500" };
  for (const v of ["1,500", "1500", "1 500", "1.5 thousand"]) assert.equal(checkNumber({ ...tisoc, vir: { q: "Koliko?", unit: "" } }, v).ok, true, v);
  // Vsa vpisna vprašanja prevodov: prikazani odgovor je pravilen v obeh jezikih.
  let n = 0;
  for (const f of datoteke(path.join(EN, "lessons"))) {
    const id = path.relative(path.join(EN, "lessons"), f).replace(/\.md$/, "").split(path.sep).join("/");
    const e = loadLesson(id, "en");
    const s = loadLesson(id);
    if (e?.lang !== "en" || !s) continue;
    e.checks.forEach((c, i) => {
      if (c.type !== "stevilo" || /\$/.test(c.answer)) return;
      n++;
      assert.doesNotMatch(c.answer, /,/, `${id} ${i}`);
      assert.equal(checkNumber(c, c.answer).ok, true, `${id} ${i}: ${c.answer}`);
      assert.equal(answerOk(s.checks[i], { v: vnosAngleski(c.answer) }), true, `${id} ${i}: ${c.answer}`);
    });
  }
  assert.ok(n > 10);
});

test("iskanje po angleških lekcijah: angleški zadetek z odlomkom, v pomnilniku je omejeno število prevodov", () => {
  const f = VSE.map((x) => path.relative(path.join(EN, "lessons"), x)).find((x) => /^(?:MAT|FIZ|KEM|BIO)-(?:OS|SS)/.test(x));
  const id = f.replace(/\.md$/, "").split(path.sep).join("/");
  const ime = lessonView(id, "en").name;
  const z = searchTextbook(ime, { lang: "en" }).find((h) => h.id === id);
  assert.ok(z, `»${ime}« najde ${id}`);
  assert.equal(z.name, ime);
  assert.equal(z.lesson, true);
  assert.ok(prevodovVPomnilniku() <= PREVODOV_MAX);
  assert.deepEqual(searchTextbook("Pitagorov izrek").slice(0, 1).map((h) => h.name), ["Pitagorov izrek"]);
});
