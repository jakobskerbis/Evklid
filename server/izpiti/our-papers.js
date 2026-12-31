// Naše pole v slogu preteklih pol NPZ in mature (j 30. 10. 2026: »ne uporabljaj dobesednih nalog, samo strukturo
// nalog«). Vsaka datoteka content/exam-papers/<id>.json ima isti id kot vnos v server/izpiti/exam-papers-si.js, isto
// število nalog in točk po delih kot izvirna pola RIC, naloge pa so naše (Opus pisec, Opus pregledovalec, Opus
// bralec). Vsak del ima rešitev in razlago na enega ali več načinov (ways), deli z 2 ali več točkami vsaj dva.
//
// Oblika: { id, exam, subject, minutes, points, maxPoints?, author: "AI", tools?, tasks: [{ n, intro?, figure?, parts: [{
//   id: "a", points, format: open|choice|fill|construct|table, text, figure?, choices?, correct?, answer,
//   ways: [{ title, text }], solutionFigure?, scoring?, mistake? }] }] }
// figure se vidi ob nalogi, solutionFigure (npr. končana konstrukcija) šele v »Pokaži rešitev«.
// Več izpitnih pol (matura): polas: [{ pola: 1, minutes: 90, tools: "Računalo ni dovoljeno." }], vsaka naloga
// ima pola; deli: sections: { A: "Kratke naloge" }, naloga ima section. n se šteje v skupini (pola, del) kot v
// izvirniku. Zgradba izvirnika: content/exam-papers/structures/<id>.json ali server/izpiti/our-paper-structures.js.
// Besedila so Markdown z LaTeX v $…$ (public/markdown.js), figure so vrstični SVG brez skript.
import fs from "node:fs";
import path from "node:path";
import katex from "katex";
import { napakaIzraza } from "../../public/mat/izris.js";
import { checkArithmetic } from "../lesson-math.js";
import { polaEn } from "./pole-en.js";
import { PAPER_STRUCTURES } from "./our-paper-structures.js";

export const OUR_PAPERS_DIR = path.join(path.dirname(new URL(import.meta.url).pathname), "..", "..", "content", "exam-papers");
const FORMATS = ["open", "choice", "fill", "construct", "table"];
const ID = /^(NPZ6|NPZ9|MATURA|POKLICNA)-(MAT|FIZ|KEM|BIO)-(?:(?:OR|VR)-)?\d{4}-[a-z0-9-]+$/;
const SVG_BAD_RE = /<script|[\s/"']on\w+\s*=|javascript:|<foreignObject|url\(\s*["']?(?!#)|href\s*=(?!\s*["']?#)/i; // samo notranje povezave (<use href="#oznaka">)
// Samo risarske oznake: <img>, <iframe>, <embed>, <style>, <set>/<animate> (href → javascript:) ipd. niso dovoljene.
const SVG_TAGS = new Set(["svg", "g", "path", "circle", "ellipse", "line", "polyline", "polygon", "rect", "text", "tspan", "title", "desc", "defs", "marker", "use", "lineargradient", "stop", "clippath", "pattern"]);
const SVG_BAD = { test: (s) => SVG_BAD_RE.test(s) || [...String(s).matchAll(/<\s*([a-zA-Z][\w:-]*)/g)].some((m) => !SVG_TAGS.has(m[1].toLowerCase())) };

function texErrors(md, where, err) {
  const s = String(md ?? "");
  const n = (s.replace(/\\\$/g, "").match(/\$/g) || []).length;
  if (n % 2) err(`${where}: liho število znakov $`);
  const texs = [];
  s.replace(/\$\$([\s\S]+?)\$\$/g, (_, t) => (texs.push([t, true]), ""));
  s.replace(/\$\$[\s\S]+?\$\$/g, "").replace(/(^|[^\\$])\$([^$\n]+?)\$/g, (_, p, t) => (texs.push([t, false]), ""));
  for (const [tex, display] of texs) {
    const napaka = napakaIzraza(tex, { blok: display, katex });
    if (napaka) err(`${where}: formula se ne izriše: $${tex.slice(0, 50)}$ (${napaka.slice(0, 70)})`);
  }
}

// Preveri eno polo. expected: { points, tasks: [[točke dela a, b, …], …] } iz zgradbe izvirne pole (neobvezno).
export function validatePaper(p, expected = null) {
  const errors = [];
  const err = (m) => errors.push(m);
  if (!p || typeof p !== "object") return { errors: ["ni objekt"], checked: 0, points: 0 };
  if (!ID.test(p.id || "")) err(`id »${p.id}« ni v obliki NPZ9-MAT-2026-redni`);
  if (p.author !== "AI") err("author mora biti »AI«");
  if (!Number.isInteger(p.minutes) || p.minutes < 10) err("minutes manjka");
  if (!Array.isArray(p.tasks) || !p.tasks.length) err("ni nalog");
  let total = 0;
  let checked = 0;
  const md = [];
  // Pola z več izpitnimi polami (pola: 1, 2) ali deli (section: "A") šteje naloge v vsaki skupini posebej.
  const seen = new Map();
  const keys = new Set();
  if (p.polas !== undefined && (!Array.isArray(p.polas) || p.polas.some((x) => !Number.isInteger(x?.pola) || x.pola < 1))) err("polas mora biti seznam { pola, minutes, tools }");
  (p.tasks || []).forEach((task, ti) => {
    const group = `${task?.pola ?? ""}|${task?.section ?? ""}`;
    const tw = `naloga ${task?.pola ? `${task.pola}-` : ""}${task?.section ?? ""}${task?.n ?? ti + 1}`;
    if (task?.pola !== undefined && (!Number.isInteger(task.pola) || !(p.polas || []).some((x) => x.pola === task.pola))) err(`${tw}: pola ${task.pola} ni v polas`);
    else if (task?.pola === undefined && Array.isArray(p.polas) && p.polas.length) err(`${tw}: pola manjka (pola ima polas)`);
    // Skupina (pola, del) je strnjena: naslov pole in dela se izpiše enkrat, številčenje teče naprej.
    if (seen.has(group) && (p.tasks[ti - 1]?.pola ?? "") + "|" + (p.tasks[ti - 1]?.section ?? "") !== group) err(`${tw}: naloge pole ${task?.pola ?? ""} dela ${task?.section ?? ""} niso skupaj`);
    if (task?.section !== undefined && !/^[A-Z]$/.test(task.section)) err(`${tw}: section je ena velika črka`);
    // V skupini zaporedno; prva naloga skupine z delom ali polo lahko nadaljuje številčenje izvirnika (B9 za A8).
    const want = seen.has(group) ? seen.get(group) + 1 : group === "|" ? 1 : null;
    if (!Number.isInteger(task?.n) || task.n < 1) err(`${tw}: n mora biti pozitivno celo število`);
    else if (want !== null && task.n !== want) err(`${tw}: n mora biti ${want}`);
    else if (keys.has(`${group}|${task.n}`)) err(`${tw}: podvojena številka naloge`);
    seen.set(group, task?.n);
    keys.add(`${group}|${task?.n}`);
    if (task.intro) md.push([task.intro, `${tw} uvod`]);
    if (task.figure && (typeof task.figure !== "string" || !/^<svg[\s>]/.test(task.figure.trim()) || SVG_BAD.test(task.figure))) err(`${tw}: figure mora biti varen <svg>`);
    if (!Array.isArray(task.parts) || !task.parts.length) return err(`${tw}: ni delov`);
    const ids = new Set();
    task.parts.forEach((part) => {
      const w = `${tw}${part?.id ? ` ${part.id})` : ""}`;
      if (!/^[a-z]?$/.test(part.id ?? "")) err(`${w}: id je ena črka ali prazen`);
      if (ids.has(part.id)) err(`${w}: podvojen id`);
      ids.add(part.id);
      if (!Number.isInteger(part.points) || part.points < 1) err(`${w}: points`);
      total += part.points || 0;
      if (!FORMATS.includes(part.format)) err(`${w}: format mora biti ${FORMATS.join("|")}`);
      if (!String(part.text || "").trim() && !task.intro) err(`${w}: ni besedila`);
      if (!String(part.answer || "").trim()) err(`${w}: ni odgovora (answer)`);
      if (part.format === "choice") {
        if (!Array.isArray(part.choices) || part.choices.length < 2) err(`${w}: izbirni del potrebuje choices`);
        if (!Array.isArray(part.correct) || !part.correct.length || part.correct.some((i) => !Number.isInteger(i) || i < 0 || i >= (part.choices || []).length)) err(`${w}: correct mora biti seznam indeksov v choices`);
      }
      for (const k of ["figure", "solutionFigure"]) if (part[k] && (typeof part[k] !== "string" || !/^<svg[\s>]/.test(part[k].trim()) || SVG_BAD.test(part[k]))) err(`${w}: ${k} mora biti varen <svg>`);
      const ways = Array.isArray(part.ways) ? part.ways : [];
      if (!ways.length) err(`${w}: ni razlage (ways)`);
      if (part.points >= 2 && ways.length < 2) err(`${w}: del z ${part.points} točkama potrebuje vsaj dva načina razlage`);
      ways.forEach((x, i) => {
        if (!String(x?.title || "").trim() || !String(x?.text || "").trim()) err(`${w}: način ${i + 1} potrebuje title in text`);
        md.push([x?.text, `${w} način ${i + 1}`]);
      });
      for (const k of ["text", "answer", "scoring", "mistake"]) if (part[k]) md.push([part[k], `${w} ${k}`]);
      for (const c of part.choices || []) md.push([c, `${w} izbira`]);
      // Pregledovalnik možnosti sam označi z A, B, C …; »A: …« v besedilu bi se pokazalo kot »A. A: …« (ne »I. kvadrant«).
      const own = (Array.isArray(part.choices) ? part.choices : []).filter((c, i) => i < 26 && new RegExp(`^\\s*(\\*\\*)?\\(?${String.fromCharCode(65 + i)}[):.]`).test(String(c)));
      if (own.length >= 2) err(`${w}: izbire se začnejo s črkami (»${String(own[0]).slice(0, 12)}«), črke doda pregledovalnik`);
    });
    if (expected?.tasks?.[ti]) {
      const e = expected.tasks[ti];
      const want = Array.isArray(e) ? e : e.points;
      const got = task.parts.map((x) => x.points);
      if (want.join(",") !== got.join(",")) err(`${tw}: točke po delih ${got.join("+")}, zgradba izvirne pole ${want.join("+")}`);
      if (!Array.isArray(e) && ((e.pola ?? null) !== (task.pola ?? null) || (e.section ?? null) !== (task.section ?? null) || (e.n ?? task.n) !== task.n)) err(`${tw}: pola/del/številka se ne ujema z zgradbo (${e.pola ?? ""}-${e.section ?? ""}${e.n})`);
    }
  });
  if (expected?.tasks && (p.tasks || []).length !== expected.tasks.length) err(`število nalog ${(p.tasks || []).length}, izvirna pola ${expected.tasks.length}`);
  if (Number.isInteger(p.points) && p.points !== total) err(`points ${p.points}, vsota delov ${total}`);
  // Pri izbirnih nalogah (pola 2 mature: učenec izbere nekaj nalog) pola vsebuje vse naštete (maxListed).
  const want = expected?.maxListed ?? expected?.points;
  if (want && total !== want) err(`vsota točk ${total}, izvirna pola ${want}`);
  // maxPoints: največ točk na izpitu, ko učenec izbere le nekaj nalog (manj od vsote naštetih).
  if (p.maxPoints !== undefined && (!Number.isInteger(p.maxPoints) || p.maxPoints < 1 || p.maxPoints > total)) err(`maxPoints ${p.maxPoints} mora biti celo število do ${total}`);
  if (expected?.maxListed && p.maxPoints !== expected.points) err(`maxPoints mora biti ${expected.points} (učenec izbere naloge)`);
  for (const [text, where] of md) {
    texErrors(text, where, err);
    const calc = checkArithmetic(String(text || ""));
    checked += calc.checked;
    for (const m of calc.mismatches) err(`${where}: račun se ne izide: $${m.tex}$ (${m.left} ≠ ${m.right})`);
  }
  return { errors, checked, points: total };
}

// Pole, ki obstajajo (id → pot). Prebere imenik ob zagonu; manjkajoč imenik pomeni brez naših pol.
let index = null;
export function ourPaperIds() {
  if (!index) {
    index = new Map();
    try {
      for (const f of fs.readdirSync(OUR_PAPERS_DIR)) if (f.endsWith(".json") && ID.test(f.slice(0, -5))) index.set(f.slice(0, -5), path.join(OUR_PAPERS_DIR, f));
    } catch {
      /* brez naših pol */
    }
  }
  return index;
}
/** Pola za prikaz in ocenjevanje; lang "en": angleška besedila (pole-en.js), če je prevod popoln. */
export function loadOurPaper(id, lang = "sl") {
  const file = ourPaperIds().get(String(id));
  if (!file) return null;
  const izvirna = JSON.parse(fs.readFileSync(file, "utf8"));
  const paper = (lang === "en" && polaEn(id, izvirna)) || izvirna;
  // Pravilo izbire iz zgradbe izvirne pole (choose: { pola?, section?, solve } ali seznam takih), da poskusni izpit
  // (public/our-paper-key.js simScope) ve, katere naloge so izbirne (AUDIT-198).
  const choose = PAPER_STRUCTURES[String(id)]?.choose;
  return choose ? { ...paper, choose } : paper;
}

// Teme delov nalog (content/exam-papers/teme/<id>.json: { paper, parts: { "1-A3b": "MAT-SS-2/…" | null } }; označil
// Opus po besedilu in rešitvi dela, pregledali trije ločeni pregledovalci). Tema je tista, katere vaja bi učencu najbolj
// pomagala, če je del rešil narobe; null = noben del učnega načrta ne ustreza (ne ugibaj po besedah). Brez datoteke {}.
// Nova pola potrebuje svojo datoteko tem (vsak ključ dela natanko enkrat, teme iz poti izpita: test/izpiti/teme-pol.test.js).
export function ourPaperTopicTags(id) {
  if (!ourPaperIds().has(String(id))) return {};
  try {
    const j = JSON.parse(fs.readFileSync(path.join(OUR_PAPERS_DIR, "teme", `${id}.json`), "utf8"));
    return j?.paper === id && j.parts && typeof j.parts === "object" ? j.parts : {};
  } catch {
    return {};
  }
}
