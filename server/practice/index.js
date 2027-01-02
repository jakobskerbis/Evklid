// Register generatorjev in ustvarjanje nalog.
import crypto from "node:crypto";
import { makeRng } from "./rng.js";
import { checkAnswer, fmt } from "./check.js";
import { unitChoices } from "../../public/enote-izbira.js";
import { popraviNastevanja } from "../preverjanje/nastevanje.js";
import { popraviPredlog } from "./predlog.js";
import { angleska } from "./naloga-en.js";
import { MAT_GENERATORS } from "./generators/mat.js";
import { FIZ_GENERATORS } from "./generators/fiz.js";
import { KEM_GENERATORS } from "./generators/kem.js";
import { UNI_GENERATORS } from "./generators/uni.js";
import { DODATNE_MAT_OS } from "./generators/dodatne-mat-os.js";
import { DODATNE_MAT_SS12 } from "./generators/dodatne-mat-ss12.js";
import { DODATNE_MAT_SS34 } from "./generators/dodatne-mat-ss34.js";
import { MATURA_MAT_SS4 } from "./generators/matura-mat-ss4.js";
import { MATURA_MAT_SS3 } from "./generators/matura-mat-ss3.js";
import { MATURA_MAT_SS2 } from "./generators/matura-mat-ss2.js";
import { MATURA_MAT_SS1_GEO } from "./generators/matura-mat-ss1-geo.js";
import { MATURA_MAT_SS1 } from "./generators/matura-mat-ss1.js";
import { DODATNE_OS_FIZ_KEM } from "./generators/dodatne-os-fiz-kem.js";
import { DODATNE_FIZ_SS } from "./generators/dodatne-fiz-ss.js";
import { DODATNE_KEM_SS } from "./generators/dodatne-kem-ss.js";
import { DODATNE_VRZELI_MAT } from "./generators/dodatne-vrzeli-mat.js";
import { DODATNE_VRZELI_FIZ_KEM } from "./generators/dodatne-vrzeli-fiz-kem.js";
import { GIMNAZIJA_MAT_SS1 } from "./generators/gimnazija-mat-ss1.js";
import { GIMNAZIJA_MAT_SS2 } from "./generators/gimnazija-mat-ss2.js";
import { GIMNAZIJA_MAT_SS3 } from "./generators/gimnazija-mat-ss3.js";
import { GIMNAZIJA_MAT_SS4 } from "./generators/gimnazija-mat-ss4.js";
import { GIMNAZIJA_FIZ_SS1 } from "./generators/gimnazija-fiz-ss1.js";
import { GIMNAZIJA_FIZ_SS23 } from "./generators/gimnazija-fiz-ss23.js";
import { GIMNAZIJA_KEM_SS } from "./generators/gimnazija-kem-ss.js";
import { NAR_GENERATORS } from "./generators/nar.js";
import { BIO_GENERATORS } from "./generators/bio.js";
import { RAZVRSCANJE_OBLIKE } from "./generators/razvrscanje-oblike.js";
import { TEK_MAT_OS } from "./generators/tek-mat-os.js";
import { TEK_MAT_SS } from "./generators/tek-mat-ss.js";
import { TEK_FIZ } from "./generators/tek-fiz.js";
import { TEK_KEM } from "./generators/tek-kem.js";
import { EXAM_MAT } from "./generators/exam-mat.js";
import { EXAM_FIZ } from "./generators/exam-fiz.js";
import { EXAM_KEM } from "./generators/exam-kem.js";
import { EXAM_IN_MAT } from "./generators/exam-in-mat.js";
import { EXAM_IN_FIZ } from "./generators/exam-in-fiz.js";
import { EXAM_IN_KEM } from "./generators/exam-in-kem.js";
import { EXAM_IN_BIO } from "./generators/exam-in-bio.js";
import { EXAM_GAP_MAT } from "./generators/exam-gap-mat.js";
import { EXAM_GAP_FIZ } from "./generators/exam-gap-fiz.js";
import { EXAM_GAP_KEM } from "./generators/exam-gap-kem.js";
import { EXAM_GAP_BIO } from "./generators/exam-gap-bio.js";
import { OBLIKE_MAT_OS } from "./generators/oblike-mat-os.js";
import { OBLIKE_FIZ_OS } from "./generators/oblike-fiz-os.js";
import { OBLIKE_KEM_OS8 } from "./generators/oblike-kem-os8.js";
import { OBLIKE_KEM_SNOVI } from "./generators/oblike-kem-snovi.js";
import { OBLIKE_KEM_OS9 } from "./generators/oblike-kem-os9.js";
import { baseTopicIds } from "../vsebina/curriculum.js";

export const GENERATORS = [
  ...MAT_GENERATORS,
  ...FIZ_GENERATORS,
  ...KEM_GENERATORS,
  ...UNI_GENERATORS,
  // teme OŠ/SŠ, ki prej niso imele nalog
  ...DODATNE_MAT_OS,
  ...DODATNE_MAT_SS12,
  ...DODATNE_MAT_SS34,
  ...MATURA_MAT_SS1,
  ...MATURA_MAT_SS1_GEO,
  ...MATURA_MAT_SS2,
  ...MATURA_MAT_SS3,
  ...MATURA_MAT_SS4,
  ...DODATNE_OS_FIZ_KEM,
  ...DODATNE_FIZ_SS,
  ...DODATNE_KEM_SS,
  // teme, dodane po primerjavi z učnimi načrti (2026-10-30)
  ...DODATNE_VRZELI_MAT,
  ...DODATNE_VRZELI_FIZ_KEM,
  // Gimnazija: drugi tip naloge za teme z enim samim generatorjem (2026-11-25).
  ...GIMNAZIJA_MAT_SS1,
  ...GIMNAZIJA_MAT_SS2,
  ...GIMNAZIJA_MAT_SS3,
  ...GIMNAZIJA_MAT_SS4,
  ...GIMNAZIJA_FIZ_SS1,
  ...GIMNAZIJA_FIZ_SS23,
  ...GIMNAZIJA_KEM_SS,
  // naravoslovje OŠ 6. in 7. razred
  ...NAR_GENERATORS,
  ...BIO_GENERATORS,
  // Dodatne oblike vprašanj za nabore za razvrščanje (NAR in BIO): manj ponovitev iste naloge.
  ...RAZVRSCANJE_OBLIKE,
  // Dodatne oblike nalog za OŠ matematiko in fiziko (teme z eno samo obliko naloge na kaki ravni).
  ...OBLIKE_MAT_OS,
  ...OBLIKE_FIZ_OS,
  ...OBLIKE_KEM_OS8,
  ...OBLIKE_KEM_SNOVI,
  ...OBLIKE_KEM_OS9,
  // Tekmovanja (razdelek »Tekmovanja«): samo težje naloge v slogu tekmovanj.
  ...TEK_MAT_OS,
  ...TEK_MAT_SS,
  ...TEK_FIZ,
  ...TEK_KEM,
  // Priprave na izpite (SAT, gaokao, JEE, NEET, CBSE): angleške naloge v banki *-EXB.
  ...EXAM_MAT,
  ...EXAM_FIZ,
  ...EXAM_KEM,
  // Indija (CBSE, ICSE/ISC, državne šole, JEE, NEET): dvojezične naloge (angleško, hindijsko).
  ...EXAM_IN_MAT,
  ...EXAM_IN_FIZ,
  ...EXAM_IN_KEM,
  ...EXAM_IN_BIO,
  // Teme drugih državnih izpitov (množice, razpršenost, tlak, polimeri …).
  ...EXAM_GAP_MAT,
  ...EXAM_GAP_FIZ,
  ...EXAM_GAP_KEM,
  ...EXAM_GAP_BIO,
];

const BY_TOPIC = Object.create(null); // brez prototipa (id teme pride iz zahteve)
for (const g of GENERATORS) {
  for (const t of g.topics) (BY_TOPIC[t] ||= []).push(g);
}

// Regijska tema (npr. MAT-IN-8/…) vzame generatorje svojih osnovnih tem.
function gensFor(topicId) {
  if (BY_TOPIC[topicId]) return BY_TOPIC[topicId].map((g) => [g, topicId]);
  return baseTopicIds(topicId).flatMap((b) => (b === topicId ? [] : (BY_TOPIC[b] || []).map((g) => [g, b])));
}

// Generatorji za učenčev razred (games.js schoolYear: OŠ 1–9, SŠ 10–13): minYear/maxYear pri generatorju
// (npr. tekmovalne naloge za 1.–4. razred v tek-mat-os-mladi.js). Brez razreda: generatorji brez maxYear.
// Če za razred ni nobenega, ostanejo vsi (tema brez naloge bi bila slabša od pretežke naloge).
export function fitsYear(g, year) {
  if (!Number.isInteger(year)) return g.maxYear == null;
  return (g.minYear == null || year >= g.minYear) && (g.maxYear == null || year <= g.maxYear);
}
function gensForYear(topicId, year) {
  const all = gensFor(topicId);
  const fit = all.filter(([g]) => fitsYear(g, year));
  return fit.length ? fit : all;
}

// Id-ji generatorjev, med katerimi žreba generateTask (tema, leto).
export const generatorIds = (topicId, year = null) => gensForYear(topicId, year).map(([g]) => g.id);

export function hasGenerator(topicId) {
  return gensFor(topicId).length > 0;
}

export function topicsWithGenerators() {
  return Object.keys(BY_TOPIC);
}

// TeX-ova vejica {,} zunaj formul ($…$, $$…$$) bi se izpisala dobesedno (»1{,}86 a.e.«):
// tam jo zamenjamo z navadno vejico (tx() se uporablja tudi v navadnem besedilu).
const MATH_SPLIT = /(\$\$[\s\S]+?\$\$|\$[^$\n]+\$)/;
// Pred tem naštevanja z decimalno vejico dobijo podpičje (»$1{,}5$; $2$«, »$(3; 7{,}5)$«; server/preverjanje/nastevanje.js),
// razen pri dvojezičnih (indijskih) generatorjih z decimalno piko. Predlog s/z se ujema s številom (»s 5«, »z 8«; predlog.js).
const plainOnly = (s) => (typeof s === "string" && s.includes("{,}") ? s.split(MATH_SPLIT).map((p, i) => (i % 2 ? p : p.replaceAll("{,}", ","))).join("") : s);
export function plainCommas(t, slovensko = true) {
  const plain = slovensko ? (s) => plainOnly(popraviPredlog(popraviNastevanja(s))) : plainOnly;
  const a = t.answer;
  return {
    ...t,
    text: plain(t.text),
    hint: plain(t.hint),
    solution: Array.isArray(t.solution) ? t.solution.map(plain) : plain(t.solution),
    answer: {
      ...a,
      ...(a.mistakes ? { mistakes: a.mistakes.map((m) => (m ? { ...m, why: plain(m.why) } : m)) } : {}),
      ...(Array.isArray(a.why) ? { why: a.why.map(plain) } : {}),
    },
  };
}

// Ustvari nalogo za temo. level: 1 (lažje) – 3 (težje).
// lang: jezik besedila pri dvojezičnih generatorjih ("hi" = hindijsko, sicer angleško
// ali slovensko); drugi generatorji ga prezrejo. Isto seme da v vseh jezikih isto nalogo.
// year: leto šolanja učenca (izbira generatorjev s minYear/maxYear); drugi generatorji ga prezrejo.
// generatorId (neobvezno): naloga točno tega generatorja teme. Žreb generatorja vseeno porabi eno število,
// zato sta seme in besedilo enaka kot takrat, ko je žreb izbral ta generator (zamrznjeni nabori, npr. AUDIT-094).
// lang "en-GB": učenec z angleškim vmesnikom (progress.js taskLang); naloga slovenskega generatorja v angleščini (naloga-en.js).
export function generateTask(topicId, level = 1, seed = crypto.randomInt(2 ** 31), lang = "en", year = null, generatorId = null) {
  if (lang === "en-GB") return angleska(generateTask(topicId, level, seed, "en", year, generatorId), [topicId, level, seed, "en", year, generatorId]);
  const t = surovaNaloga(topicId, level, seed, lang, year, generatorId);
  return t && plainCommas(t.naloga, !t.dvojezicna);
}
// Naloga brez slovenskih popravkov ločil (tudi za angleško različico generatorjev, naloga-en.js).
export function surovaNaloga(topicId, level, seed, lang, year = null, generatorId = null) {
  const gens = gensForYear(topicId, year);
  if (!gens.length) return null;
  const r = makeRng(seed);
  let [g, genTopic] = r.pick(gens);
  if (generatorId && g.id !== generatorId) {
    const izbran = gens.find(([x]) => x.id === generatorId);
    if (!izbran) return null;
    [g, genTopic] = izbran;
  }
  // Nekaj poskusov, če bi generator vrnil neveljavno nalogo.
  for (let i = 0; i < 5; i++) {
    const t = g.gen(level, r, genTopic, lang, year);
    if (t && t.text && t.answer) return { naloga: { ...t, generator: g.id, topicId, level, seed, ...(lang === "hi" && g.langs?.includes("hi") ? { textLang: "hi" } : {}) }, dvojezicna: !!g.langs };
  }
  throw new Error(`Generator ${g.id} ni ustvaril naloge.`);
}

// Lestev namigov pred odgovorom: 1) podatki in iskano, 2) formula, 3) prvi korak (namig).
export function hintSteps(task) {
  const steps = [];
  const given = task.data?.given?.filter(Boolean) || [];
  const find = task.data?.find?.filter(Boolean) || [];
  if (given.length) steps.push({ kind: "data", given, find });
  const formula = task.formula ? [].concat(task.formula).filter(Boolean) : [];
  if (formula.length) steps.push({ kind: "formula", formula });
  if (task.hint) steps.push({ kind: "hint", text: task.hint });
  return steps;
}

// Možnosti so čisti TeX (»A \\wedge \\neg B«), tudi če generator ni nastavil options_tex:
// vsaj ena ima ukaz TeX in nobena nima $…$. Sicer bi učenec videl surove ukaze.
export function optionsAreTex(task) {
  if (task.options_tex) return true;
  const opts = task.answer?.type === "choice" ? (task.answer.options || []).map(String) : [];
  return opts.length > 0 && !opts.some((o) => o.includes("$")) && opts.some((o) => /\\[a-zA-Z]+/.test(o));
}

// Ali preverjanje sprejme enoto u kot pravo (ne vrne napake enote) pri pravi številski vrednosti.
function unitAccepts(answer) {
  const value = Number.isFinite(answer.value) ? fmt(answer.value, answer.decimals ?? null) : "1";
  return (u) => {
    try {
      return checkAnswer(answer, `${value} ${u}`).kind !== "unit";
    } catch {
      return true; // v dvomu enote ne ponudimo
    }
  };
}

// Kar gre k odjemalcu: brez pravilnega odgovora in rešitve.
export function publicTask(task) {
  const { answer } = task;
  return {
    text: task.text,
    figure: task.figure || null,
    inputHint: task.inputHint || null,
    level: task.level,
    answerType: answer.type,
    // Prave enote odjemalec pred odgovorom ne dobi (pregled PR 786, C): le, ali jo naloga ima, in enote za izbiro.
    hasUnit: !!answer.unit,
    // Enote za izbiro (prava in pet drugih po abecedi, public/enote-izbira.js): brez enot, ki jih preverjanje
    // sprejme kot pravo (velikost črke, unitAlternatives), da izbira ne ponudi »napačne«, ki je v resnici prava.
    units: answer.unit ? unitChoices(answer.unit, { subject: task.topicId || task.subject || "", seed: task.text, accepts: unitAccepts(answer) }) : null,
    options: answer.type === "choice" ? answer.options : null,
    optionsTex: optionsAreTex(task),
    coefficientCount: answer.type === "coefficients" ? answer.values.length : null,
    // Podatki iz besedila (Podatki / Iščemo) in potrebna formula za rešen zgled.
    data: task.data || null,
    formula: task.formula || null,
    topicId: task.topicId || null, // za razlago teme ob seriji nalog
    textLang: task.textLang || null, // "hi" pri hindijski nalogi (atribut lang v vmesniku)
    hintSteps: hintSteps(task).length, // koliko korakov ima lestev namigov
  };
}
