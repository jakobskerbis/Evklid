// Referenčni material za fakultetne predmete: prosto in zakonito dostopni viri
// (odprti učbeniki, zapiski predavanj, video, zbirke nalog, spletni tečaji).
//
// Podatki so v content/references/*.json (oblika je opisana v README.md tam):
//   themes      – tematska področja s seznamom virov (npr. »Organska kemija«)
//   courses     – predmet (ključ poti UNI-…) → id-ji tem
//   courseItems – gradivo, objavljeno prav za ta predmet (npr. skripta fakultete)
//   topicItems  – viri prav za eno temo (id teme UNI-…/slug): poglavje, posnetek predavanja, zapiski
// Branje ne stane nič; povezave preveri `node scripts/vsebina/preveri-reference.js`.
import "../env.js";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { imeEn } from "../prevodi/imena.js";
import { virEn } from "../prevodi/viri-en.js";
import { getPath, getProgram, getTopic, listProgramPaths, sameTopics } from "./curriculum.js";

const here = path.dirname(fileURLToPath(import.meta.url));
export const REFERENCES_DIR = process.env.EVKLID_REFERENCES || path.join(here, "..", "..", "content", "references");

export const REF_TYPES = ["ucbenik", "zapiski", "video", "naloge", "tecaj", "prirocnik"];

// Naloži in združi vse datoteke. Napake v podatkih javi takoj (ob zagonu in v testih).
export function loadReferences(dir = REFERENCES_DIR) {
  const data = { themes: {}, courses: {}, courseItems: {}, topicItems: {}, files: [] };
  let files = [];
  try {
    files = fs.readdirSync(dir).filter((f) => f.endsWith(".json")).sort();
  } catch {
    return data;
  }
  for (const f of files) {
    const d = JSON.parse(fs.readFileSync(path.join(dir, f), "utf8"));
    data.files.push(f);
    for (const [id, t] of Object.entries(d.themes || {})) {
      if (data.themes[id]) throw new Error(`reference: tema ${id} je v več datotekah (${f})`);
      data.themes[id] = { id, title: t.title, items: t.items || [], file: f };
    }
    for (const [k, ids] of Object.entries(d.courses || {})) data.courses[k] = [...new Set([...(data.courses[k] || []), ...ids])];
    for (const [k, items] of Object.entries(d.courseItems || {})) data.courseItems[k] = [...(data.courseItems[k] || []), ...items];
    for (const [id, items] of Object.entries(d.topicItems || {})) {
      if (data.topicItems[id]) throw new Error(`reference: viri teme ${id} so v več datotekah (${f})`);
      data.topicItems[id] = items;
    }
  }
  return data;
}

let DATA = null;
const data = () => (DATA ||= loadReferences());
// Za teste: drug imenik ali ponovno branje.
export function reloadReferences(dir) {
  DATA = loadReferences(dir);
  return DATA;
}

const pick = (it, theme) => ({
  title: it.title,
  url: it.url,
  source: it.source,
  author: it.author || null,
  lang: it.lang,
  type: it.type,
  desc: it.desc,
  license: it.license,
  theme,
});

// lang "en": opisi, področja in pripisi v angleščini (server/prevodi/viri-en.js).
const vJeziku = (viri, lang) => (lang === "en" ? viri.map(virEn) : viri);
const ime = (s, lang) => (lang === "en" && imeEn(s)) || s;

// Viri za en predmet: najprej gradivo fakultete, nato viri tem; brez podvojenih povezav.
export function referencesFor(courseKey, lang = "sl") {
  const d = data();
  const seen = new Set();
  const out = [];
  const add = (it, theme) => {
    if (!it?.url || seen.has(it.url)) return;
    seen.add(it.url);
    out.push(pick(it, theme));
  };
  for (const it of d.courseItems[courseKey] || []) add(it, null);
  for (const id of d.courses[courseKey] || []) {
    const t = d.themes[id];
    if (t) for (const it of t.items) add(it, t.title);
  }
  return vJeziku(out, lang);
}

// Viri na koncu fakultetne lekcije: najprej prav za to temo (tudi ko ima ista tema lekcijo pri drugem predmetu),
// nato viri predmeta, brez podvojenih povezav. Zunaj fakultete null.
export function topicReferences(topicId, lang = "sl") {
  const t = getTopic(topicId);
  if (!t?.path.startsWith("UNI-")) return null;
  const d = data();
  const seen = new Set();
  const topic = [];
  for (const id of [t.id, ...sameTopics(t.id)])
    for (const it of d.topicItems[id] || []) {
      if (seen.has(it.url)) continue;
      seen.add(it.url);
      topic.push(pick(it, t.name));
    }
  return { topic: vJeziku(topic, lang), course: referencesFor(t.path, lang).filter((it) => !seen.has(it.url)) };
}

// Teme predmeta (za oznako »Področje«).
export function themesFor(courseKey, lang = "sl") {
  const d = data();
  return (d.courses[courseKey] || []).map((id) => d.themes[id]?.title).filter(Boolean).map((s) => ime(s, lang));
}

// Vsi predmeti študijskega programa z viri, po letnikih (izbirni na koncu).
// Skupina (»1. letnik«) je v obeh jezikih ista kot v kazalu učbenika (textbook.js programBook): po njej odjemalec izbira letnik.
export function programReferences(programId, lang = "sl") {
  const prog = getProgram(programId);
  if (!prog) return null;
  const courses = listProgramPaths(programId).map((p) => ({
    key: p.key,
    label: ime(getPath(p.key).label, lang),
    group: ime(p.elective ? "Izbirni predmeti" : `${p.year}. letnik`, lang),
    year: p.year,
    themes: themesFor(p.key, lang),
    items: referencesFor(p.key, lang),
  }));
  return { program: programId, label: ime(prog.label, lang), courses };
}

// Povzetek za preverjanje in README: koliko tem, virov, slovenskih virov.
export function referenceStats() {
  const d = data();
  const items = [...Object.values(d.themes).flatMap((t) => t.items), ...Object.values(d.courseItems).flat(), ...Object.values(d.topicItems).flat()];
  const urls = new Set(items.map((i) => i.url));
  return {
    themes: Object.keys(d.themes).length,
    items: items.length,
    urls: urls.size,
    slovenian: items.filter((i) => i.lang === "sl").length,
    courses: Object.keys(d.courses).length,
    courseItems: Object.values(d.courseItems).flat().length,
    topics: Object.keys(d.topicItems).length,
  };
}

// Vsi viri (za preverjanje povezav).
export function allReferenceItems() {
  const d = data();
  return [
    ...Object.values(d.themes).flatMap((t) => t.items.map((it) => ({ ...it, where: `tema ${t.id}` }))),
    ...Object.entries(d.courseItems).flatMap(([k, items]) => items.map((it) => ({ ...it, where: `predmet ${k}` }))),
    ...Object.entries(d.topicItems).flatMap(([id, items]) => items.map((it) => ({ ...it, where: `tema ${id}` }))),
  ];
}
