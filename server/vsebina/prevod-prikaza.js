// Angleški prikaz lekcij, gradiv in listov s formulami (j, 30. 12. 2026). Prevodi so v content/prevodi/en/… in imajo
// slovensko skladnjo (»## Razlaga«, »**Podatki:**«, »:::premisli«, »(Odgovor: …)«), da isti razčlenjevalniki veljajo za
// oba jezika. Tu so besede te skladnje v angleščini; prikaz jih zamenja šele, ko so razčlenjevalniki končali.
// Lekcija brez prevoda ostane slovenska, tudi z naslovi razdelkov (zato povsod velja jezik lekcije: jezikLekcije).
import path from "node:path";
import { fileURLToPath } from "node:url";
import { contentLanguage } from "../../public/i18n/languages.js";
import { slovar, KOREN } from "../prevodi/moduli.js";
import { imeEn } from "../prevodi/imena.js";
export { contentLanguage };
export const PREVODI_DIR = process.env.EVKLID_PREVODI || path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..", "content", "prevodi");
/** Datoteka prevoda: vrsta je "lessons", "gradiva" ali "formulas", rel pot v njej. null za slovenščino. */
export const potPrevoda = (vrsta, rel, lang) => (lang === "en" ? vMapi(path.join(PREVODI_DIR, "en", vrsta), rel) : null);
/** Polna pot datoteke rel v mapi; null, če bi kazala iz mape (oznaka teme ali učbenika pride iz naslova zahteve). */
export function vMapi(mapa, rel) {
  const koren = path.resolve(mapa);
  const pot = path.resolve(koren, rel);
  if (!pot.startsWith(koren + path.sep)) return null;
  return pot;
}
export const jezikLekcije = (lesson) => (lesson?.lang === "en" ? "en" : "sl");
/** Glava prevoda (»--- izvirnik: … ---«) pri listih, ki v slovenščini glave nimajo. */
export const brezGlave = (md) => String(md).replace(/^---\n[\s\S]*?\n---\n+/, "");

// Naslovi razdelkov lekcije, »Drugače: …« s stalnim naslovom in razdelki gradiv.
const NASLOVI = {
  "Zakaj se tega učimo": "Why we learn this",
  Razlaga: "Explanation",
  "Rešeni primeri": "Worked examples",
  "Pogoste napake": "Common mistakes",
  Povzetek: "Summary",
  "Za maturo": "For the Matura exam",
  "Za izpit": "For the exam",
  Ponovitev: "Revision",
  "Preveri se": "Check yourself",
  "Bolj natančno": "More precisely",
  "Na sliki": "In a picture",
  "Korak za korakom s številkami": "Step by step with numbers",
  "Z analogijo": "With an analogy",
  "Uporaba v stroki": "Use in practice",
  "Iz vsakdanjega življenja": "From everyday life",
  "Kot zgodba": "As a story",
  // gradiva (server/vsebina/gradiva-vsebina.js)
  Potrebuješ: "You need",
  Postopek: "Method",
  "Kaj opaziš": "What you notice",
  Zakaj: "Why",
  Vprašanje: "Question",
  Varnost: "Safety",
  Izziv: "Challenge",
  Koraki: "Steps",
  "Kaj oddaš": "What to hand in",
  Merila: "Criteria",
};
export const naslovPrikaza = (naslov, lang) => (lang === "en" ? NASLOVI[String(naslov).trim()] || naslov : naslov);

// Hitra vprašanja v razlagi (textbook.js QUICK_LABELS).
const HITRA = {
  Preveri: "Check",
  Preverba: "Check",
  Preizkus: "Check",
  "Hitro preveri": "Quick check",
  "Preveri v eni vrstici": "Check in one line",
  "Hitro preverjanje": "Quick check",
  "Hitri preizkus": "Quick check",
  "Hiter preizkus": "Quick check",
  "Hitra preizkušnja": "Quick check",
  "Hitri test": "Quick test",
  "Hiter test": "Quick test",
  "Hitro vprašanje": "Quick question",
  "Kratko vprašanje": "Quick question",
  "Vprašanje za sproti": "Question on the way",
};
const OZNAKE = {
  Podatki: "Given",
  Iščemo: "Find",
  Rešitev: "Solution",
  Odgovor: "Answer",
  Točkovanje: "Marking",
  Vprašanje: "Question",
  Namig: "Hint",
  Pojasnilo: "Explanation",
  Pravilno: "Correct",
  "Pravilni vrstni red": "Correct order",
  "Odgovor (število)": "Answer (number)",
};
// Besedila gumbov, ki jih textbook.js doda v HTML.
const GUMBI = {
  "Pokaži formulo": "Show formula",
  "Pokaži rešitev": "Show solution",
  "Skrij rešitev": "Hide solution",
  "Pokaži odgovor": "Show answer",
};
const rx = (o) => Object.keys(o).sort((a, b) => b.length - a.length).map((k) => k.replace(/[\\^$.*+?()[\]{}|]/g, "\\$&")).join("|");
const HITRA_RE = new RegExp(`^([ \\t]*(?:\\*\\*|\\*)?)(${rx(HITRA)}):`, "gm");
const OZNAKE_RE = new RegExp(`(^|[\\s(*_>])(${rx(OZNAKE)}):`, "gm");
const GUMBI_RE = new RegExp(`(<summary>)(${rx(GUMBI)})(?=</summary>)`, "g");
const DELI_RE = /^([ \t]*\*\*)(Postopek|Formule|Pazi na)(:?\*\*:?)/gm;
const DELI = { Postopek: "Method", Formule: "Formulas", "Pazi na": "Watch out for" };

/** Besedilo angleške lekcije po razčlenjevanju: slovenske besede skladnje → angleške. Za »sl« vrne vhod. */
export function prikazBesedila(md, lang) {
  if (lang !== "en" || !md) return md;
  return String(md)
    .replace(GUMBI_RE, (_, a, b) => a + GUMBI[b])
    .replace(/(<p class="(?:tb-think-label|think-label)">)Premisli(?=<\/p>)/g, "$1Think")
    .replace(/(<p class="formula-label">)Formula(?=<\/p>)/g, "$1Formula")
    .replace(HITRA_RE, (_, a, b) => `${a}${HITRA[b]}:`)
    .replace(DELI_RE, (_, a, b, c) => a + DELI[b] + c)
    .replace(OZNAKE_RE, (_, a, b) => `${a}${OZNAKE[b]}:`);
}
// Enote z besedo v :::simboli (prevod datoteke jih pusti slovenske).
const ENOTE = {
  dan: "day", dni: "days", teden: "week", tedni: "weeks", mesec: "month", leto: "year", leta: "years", let: "years", ali: "or", uši: "aphids",
  bajt: "byte", besed: "words", nukleotidov: "nucleotides", kos: "piece", mio: "million", milijon: "million", na: "per", topila: "of solvent", imp: "pulses", sv: "light", enota: "unit", meritve: "of the measurement",
};
export const enotaPrikaza = (u, lang) => (lang === "en" && u ? String(u).replace(/a\.\s?e\./g, "AU").replace(/(?<![\p{L}\\])(\p{Ll}+)(\.?)(?!\p{L})/gu, (m, b, pika) => (ENOTE[b] ? ENOTE[b] : m)) : u);
/** Oznake lekcije (parseSymbolsBlock) v jeziku prikaza. */
// Decimalna vejica v formuli ali opombi oznake; »x_{1{,}2}« je seznam indeksov in ostane.
const decimalke = (s) => (s ? s.replace(/(?<=\d)\{,\}(?=\d)/g, ".").replace(/(_\{\d)\.(?=\d\})/g, "$1{,}") : s);
export const oznakePrikaza = (list, lang) => (lang === "en" && list ? list.map((g) => ({ ...g, u: enotaPrikaza(g.u, lang), r: decimalke(g.r), note: decimalke(g.note) })) : list);

const brezVejice = (a) => String(a).replace(/\{,\}|,/, ".");
/**
 * Vprašanje »Preveri se« iz prevoda v obliki za prikaz: odgovor z decimalno piko, prevedena enota in vir (slovensko
 * vprašanje in enota), po katerem sodi checkNumber (public/preveri-se.js), da je sodba v obeh jezikih enaka.
 */
export const vprasanjePrikaza = (c, izvirnik) =>
  c.type !== "stevilo"
    ? c
    : {
        ...c,
        answer: brezVejice(c.answer),
        unit: enotaPrikaza(c.unit, "en"),
        wrong: c.wrong.map((w) => ({ ...w, answer: brezVejice(w.answer) })),
        vir: { q: izvirnik.q.replace(/^[ \t]*:::[\s\S]*?^[ \t]*:::[ \t]*$/gm, " ").trim(), unit: izvirnik.unit },
      };
// »a.e.« je v prevodih »AU« ali (po priporočilu IAU) »au«.
const enotaZaPrimerjavo = (u) => String(enotaPrikaza(u, "en") ?? "").replace(/\bau\b/g, "AU").replace(/\s+/g, " ").trim();
/** Ali sta enota izvirnika in enota prevoda ista (»dni« in »days« sta, »g« in »kg« nista). */
export const istaEnota = (a, b) => enotaZaPrimerjavo(a) === enotaZaPrimerjavo(b);
const isto = (a, b) => JSON.stringify(a) === JSON.stringify(b);
const enakoStevilo = (c, d) => c.value === d.value && c.tol === d.tol && isto(c.range, d.range) && istaEnota(c.unit, d.unit) && isto(c.wrong?.map((w) => [w.value, w.tol]), d.wrong?.map((w) => [w.value, w.tol]));
/**
 * Napredek je shranjen po indeksu vprašanja, sodba pa mora biti v obeh jezikih enaka: zastarel prevod z drugačnimi
 * vprašanji, vrednostjo, dovoljenim odstopanjem, razponom, enoto ali tipičnimi napačnimi vrednostmi se ne prikaže (lekcija ostane slovenska).
 */
export const enakaVprasanja = (a, b) =>
  a.length === b.length && a.every((c, i) => (c.type || "") === (b[i].type || "") && c.correct === b[i].correct && c.items?.length === b[i].items?.length && c.options?.length === b[i].options?.length && (c.type !== "stevilo" || enakoStevilo(c, b[i])));

// Naslovi simulacij so v public/sim/katalog.js; angleški so v slovarju kode tega modula (server/prevodi/en/koda) ali med
// imeni (server/prevodi/imena.js). Prevedejo se tudi napisi v opts (seznam poskusov v zbirki).
let slovarSim = null;
export function naslovSim(naslov, lang) {
  if (lang !== "en" || !naslov) return naslov;
  slovarSim ||= slovar(path.join(KOREN, "public", "sim", "katalog.js"));
  const en = Object.hasOwn(slovarSim, naslov) ? slovarSim[naslov] : null;
  return (typeof en === "string" && en) || imeEn(naslov) || naslov;
}
const napisiEn = (v) => (typeof v === "string" ? (/^\p{Lu}|\s/u.test(v) ? naslovSim(v, "en") : v) : Array.isArray(v) ? v.map(napisiEn) : v && typeof v === "object" ? Object.fromEntries(Object.entries(v).map(([k, x]) => [k, napisiEn(x)])) : v);
export const simulacijaPrikaza = (d, lang) => (lang === "en" ? { ...d, title: naslovSim(d.title, lang), opts: napisiEn(d.opts) } : d);

/** Razdelek { title, md } v jeziku prikaza. */
export const prikazRazdelka = (s, lang) => (lang === "en" ? { ...s, title: naslovPrikaza(s.title, lang), md: prikazBesedila(s.md, lang) } : s);

// Imena predmetov, ravni in poti za angleški učbenik (server/vsebina/textbook.js listBooks, tocView; tisk).
export const PREDMETI_EN = { MAT: "Mathematics", FIZ: "Physics", KEM: "Chemistry", BIO: "Biology", NAR: "Science" };
export const SOLE_EN = { OS: "primary school", SS: "secondary school", TEK: "competitions and olympiads" };
/** Ime poti: »Fizika, 1. letnik« → »Physics, Year 1 (secondary school)«, »Izbirni predmet: …« → »Elective: …«. Drugo (imena fakultetnih
 *  predmetov) ostane, kot je. */
export function potPrikaza(label, lang, predmet = "") {
  if (lang !== "en" || !label) return label;
  const ime = imeEn(label); // isto ime kot v seznamu enot (server/vsebina/imena-tem/en-faks.json)
  if (ime) return ime;
  const i = label.indexOf(",");
  const s = PREDMETI_EN[predmet] && i > 0 && /razred|letnik|tekmovanja/.test(label) ? PREDMETI_EN[predmet] + label.slice(i) : label;
  return s
    .replace(/Izbirni predmeti/g, "Electives")
    .replace(/Izbirni predmet/g, "Elective")
    .replace(/(\d+)\. letnik/g, "Year $1")
    .replace(/(\d+)\. razred/g, "Year $1")
    .replace(/tekmovanja OŠ/, "primary school competitions")
    .replace(/tekmovanja SŠ/, "secondary school competitions")
    .replace(/olimpijada/, "olympiad")
    .replace(/\(matura\)/, "(Matura)")
    .replace(/^[a-z]/, (c) => c.toUpperCase());
}
