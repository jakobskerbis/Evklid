// Preverjanje angleških prevodov (content/prevodi/en) proti slovenskemu izvirniku. Račune, enačbe in risbe izvirnika
// preveri checkLessonSource (lesson-check.js) in <<RACUN …>> SymPy; tu dokažemo, da ima prevod iste formule, števila,
// vprašanja in risbe, zato zanj velja isti dokaz. Uporabljajo ga scripts/vsebina/check-lesson.js, oznake lekcije
// (oznake-vsebine.js) in test/vsebina/prevodi-lekcij.test.js.
import crypto from "node:crypto";
import katex from "katex";
import { napakaIzraza } from "../../public/mat/izris.js";
import { parseLesson, stripRacunBlocks } from "./textbook.js";
import { istaEnota } from "./prevod-prikaza.js";
import { drawingErrors, renderDrawing, DRAW_RE } from "./risbe.js";
import { besedeFormule, besedeVPrevodu } from "./besede-formul.js";
import { SYMBOLS_BLOCK_RE } from "../../public/formula-data.js";

const odtis = (s) => crypto.createHash("sha256").update(s).digest("hex").slice(0, 12);
export const zastarel = (izvor, prevod) => !prevod.slice(0, 400).includes(`izvirnik: ${odtis(izvor)}`);

const MAT = /(?<!\\)\$\$[\s\S]*?(?<!\\)\$\$|(?<!\\)\$(?:\\.|[^$\\])*\$/g;
const formule = (s) => [...s.matchAll(MAT)].map((m) => m[0]);
const besedilnih = /\\(?:text|mathrm|operatorname|textbf|textit|mbox|mathit|mathbf)\s*\{((?:[^{}]|\{[^{}]*\})*)\}/g;
// Formula brez razlik v zapisu: decimalna vejica = pika, podpičje = vejica, tg = tan, presledki in besede v \text se ne štejejo.
const jedro = (f, en) =>
  f
    .replace(/^\$\$?|\$\$?$/g, "")
    .replace(/[.,;\s]+$/, "")
    .replace(/\\(?:operatorname\{(?:sl|tr)|mathrm\{(?:Sl|Tr))\}/g, "¤") // sled matrike
    .replace(/\\mathrm\{AE\}/g, "\\mathrm{AU}") // astronomska enota
    .replace(/([_^])\{\s*\p{Ll}{3,}\s*\}/gu, "$1¤")
    .replace(/\\(?:operatorname|mathrm|text)\{tg\}|\\tg(?![a-zA-Z])/g, "\\tan ")
    .replace(/\\(?:operatorname|mathrm|text)\{ctg\}|\\ctg(?![a-zA-Z])/g, "\\cot ")
    .replace(/\\(?:operatorname|mathrm)\{arctg\}|\\arctg(?![a-zA-Z])/g, "\\arctan ")
    .replace(besedilnih, (m, b) => (/[A-Za-zčšžČŠŽćđ]{3,}/.test(b.replace(/\\[a-zA-Z]+/g, " ")) || /[čšžČŠŽ]/.test(b) || (/^\\text/.test(m) && /[A-Za-z]/.test(b)) ? "¤" : m))
    .replace(/(\d)\{,\}(?=\d)/g, en ? "$1," : "$1.") // v prevodu je {,} med števkami vejica med indeksi (x_{1{,}2})
    .replace(/\{,\}/g, ",")
    .replace(/;/g, ",")
    .replace(/\\,|\\ |\\;|\\:|\\!|\\quad|\\qquad|[\s~{}]/g, "");
const stevke = (f) => (f.replace(besedilnih, (m) => m).match(/\d+/g) || []).sort().join(" ");

// Števila v besedilu zunaj formul: »0,4« = »0.4«, ura »18.00« = »18:00«. Vrstilni števniki (»3. zakon« → »third law«,
// »v 1. koraku« → »in step 1«) in desetletja so neobvezni, krvna skupina 0 je v angleščini O.
const cista = (s) => s.replace(MAT, " ").replace(/<[^>]*>/g, " ");
const najdi = (s) => (s.match(/\d+(?:[.,:]\d+)*/g) || []).map((x) => x.replace(/[,:]/g, ".").replace(/^0(?=\d)|\.00$/g, ""));
const NEOBVEZNO = /(?<![\d.,])\d+(?:\.(?=[ )»]|$)|(?:s|st|nd|rd|th|-?ih|-?a|-?krat|-?let\p{L}*)(?!\p{L}))/gmu;
function stevilaRazlika(sl, en) {
  const a = cista(sl), b = cista(en);
  const manjka = najdi(a.replace(NEOBVEZNO, " ")).filter((x) => x !== "0");
  const vsa = new Set(najdi(a));
  const vPrevodu = najdi(b);
  for (const x of vPrevodu) if (manjka.includes(x)) manjka.splice(manjka.indexOf(x), 1);
  const dodana = najdi(b.replace(NEOBVEZNO, " ")).filter((x) => !vsa.has(x));
  return manjka.length || dodana.length ? `manjka »${manjka.join(" ")}«, dodano »${dodana.join(" ")}«` : "";
}

// Slovenske besede, ki v angleškem besedilu nimajo dvojnika.
const SL_BESEDE = /(?<!\p{L})(?:ker|kjer|zato|torej|samo|lahko|vsak[aeo]?|število|števila|enačb[aeio]|vrednost|naloga|rešitev|kolik[oa]|izračunaj|določi|kadar|vendar|pri|ali|tudi|nato|ki|sta|smo|bodo|kot je|imamo|iz|velja|odgovor|na primer|primer \d+)(?!\p{L})/iu;
// Skladnja, ki ostane slovenska (prikaz jo prevede: prevod-prikaza.js).
const SKLADNJA = /\*{1,2}(?:Podatki|Iščemo|Rešitev|Odgovor|Preveri|Preverba|Preizkus|Točkovanje|Postopek|Formule|Pazi na|Hiter test|Hitri test|Hitro preveri|Hitro preverjanje|Hitri preizkus|Hiter preizkus|Hitra preizkušnja|Preveri v eni vrstici|Kratko vprašanje|Hitro vprašanje|Vprašanje za sproti)(?: \([^)]*\))?:?\*{1,2}:?|(?<=^|[(*>\s])(?:Odgovor|Rešitev|Namig|Preveri|Hitro preveri):/gu;

const besedila = (md) =>
  md
    .replace(/^---\n[\s\S]*?\n---\n/, "")
    .replace(DRAW_RE, (_, k, telo) => (telo.match(/^\s*(?:opis|podnapis)\s*:.*$/gm) || []).map((x) => x.replace(/^\s*\S+\s*:/, "").replace(/\{[^{}]*\}/g, " ")).join("\n"))
    .replace(SYMBOLS_BLOCK_RE, (blok) => blok.split("\n").map((v) => v.split(/(?<!\\)\|/).filter((_, k) => k !== 3).join("|")).join("\n")) // enoto prevede prikaz (enotaPrikaza)
    .replace(/```[\s\S]*?```/g, " ")
    .replace(MAT, " ")
    .replace(/^## .*$/gm, " ")
    .replace(SKLADNJA, " ");

/** Vrstice, v katerih je najbrž ostala slovenščina: [{ beseda, vrstica }]. */
export function slovenskiOstanki(md) {
  const out = [...stripRacunBlocks(md).matchAll(/^.*\(v (?=\$).*$/gm)].map((m) => ({ beseda: "v", vrstica: m[0].trim().slice(0, 140) })); // »(v $\mathrm{s}$)«
  for (const vrstica of besedila(stripRacunBlocks(md)).split("\n")) {
    const v = vrstica.replace(/\*\*|\bKI\b|\bKi-67\b/g, ""); // KI je kalijev jodid, Ki-67 beljakovina
    const b = SL_BESEDE.exec(v)?.[0] || (/(?<!\p{L})\p{Ll}*[čšž]\p{Ll}*(?!\p{L})/u.exec(v.replace(/\*[^*\n]+\*/g, " ").replace(/[“"][^”"]*[”"]/g, " ")) || [])[0];
    if (b) out.push({ beseda: b, vrstica: v.trim().slice(0, 140) });
  }
  return out;
}

const risbe = (md) => [...md.matchAll(DRAW_RE)].map((m) => ({ vrsta: m[1] || "", telo: m[2] }));
// Podatki risbe brez napisov: koordinate, območja, koraki.
const podatkiRisbe = (telo) =>
  telo
    .split("\n")
    .filter((l) => l.trim() && !/^\s*(?:opis|podnapis|naslov|premik|vprašanje|namig|spodaj|desno|os|oznaka|stolpec)\s*:/i.test(l))
    .map((l) => l.replace(/\s*\|.*$/, "").replace(/\s+/g, " ").trim());

/** Primerja prevod z izvirnikom. { zastarelo, napake: [], opozorila: [] } */
export function primerjajPrevod(izvor, prevod) {
  const napake = [];
  const opozorila = [];
  const n = (s) => napake.push(s);
  if (zastarel(izvor, prevod)) return { zastarelo: true, napake, opozorila };
  const a = parseLesson(stripRacunBlocks(izvor));
  const b = parseLesson(stripRacunBlocks(prevod));
  const nas = (l) => l.sections.map((s) => s.title).join(" | ");
  const stalni = /^(?:Zakaj se|Razlaga|Rešeni|Pogoste|Povzetek|Za maturo|Za izpit|Ponovitev)/;
  if (a.sections.length !== b.sections.length || a.sections.some((s, i) => stalni.test(s.title) && s.title !== b.sections[i].title)) n(`razdelki: »${nas(a)}« ≠ »${nas(b)}«`);
  if (a.alternatives.length !== b.alternatives.length) n(`»Drugače«: ${a.alternatives.length} ≠ ${b.alternatives.length}`);
  // Vprašanja: enako število, vrste, pravilni odgovori in vrednosti (napredek je shranjen po indeksu vprašanja).
  if (a.checks.length !== b.checks.length) n(`vprašanj ${a.checks.length} ≠ ${b.checks.length}`);
  else
    a.checks.forEach((c, i) => {
      const d = b.checks[i];
      const q = `vprašanje ${i + 1}`;
      if ((c.type || "") !== (d.type || "")) return n(`${q}: vrsta ${c.type || "izbira"} ≠ ${d.type || "izbira"}`);
      if (c.type === "stevilo") {
        if (c.value !== d.value || c.tol !== d.tol || String(c.range) !== String(d.range)) n(`${q}: ${c.value} ± ${c.tol} ≠ ${d.value} ± ${d.tol}`);
        if (!istaEnota(c.unit, d.unit)) n(`${q}: enota ${c.unit} ≠ ${d.unit}`);
        if (c.wrong.map((w) => `${w.value} ± ${w.tol}`).join() !== d.wrong.map((w) => `${w.value} ± ${w.tol}`).join()) n(`${q}: napačne vrednosti se razlikujejo`);
      } else if (c.type === "razvrsti") {
        if (c.items.length !== d.items.length) n(`${q}: elementov ${c.items.length} ≠ ${d.items.length}`);
        if (new Set(d.items).size !== d.items.length) n(`${q}: elementa razvrščanja sta v prevodu enaka`);
      } else {
        if (c.correct !== d.correct || c.options.length !== d.options.length) n(`${q}: pravilna možnost ${c.correct}/${c.options.length} ≠ ${d.correct}/${d.options.length}`);
        if (c.optionWhy.map(Boolean).join() !== d.optionWhy.map(Boolean).join()) n(`${q}: razlage možnosti »~« se ne ujemajo`);
        if (new Set(d.options).size !== d.options.length) n(`${q}: možnosti v prevodu sta enaki`);
      }
    });
  // Oznaka z besedo (V_velike, $\text{pot}$) je v prevodu prevedena; črke in indeksi so enaki.
  // Oznake posameznih nalog (blok v podrazdelku ###) štejejo v vrstnem redu datoteke, za njimi oznake lekcije.
  const oznake = (l) => [...l.sections.flatMap((s) => (s.oznake || []).flatMap((o) => o.symbols)), ...l.symbols].map((g) => g.keys.map((k) => k.replace(/(?<=_)\p{L}{2,}|\p{L}{3,}/gu, "¤")).join());
  const oa = oznake(a), ob = oznake(b);
  const og = oznake(parseLesson(besedeVPrevodu(stripRacunBlocks(izvor))));
  if (oa.length !== ob.length || oa.some((k, i) => k !== ob[i] && og[i] !== ob[i])) n(`:::simboli: druge oznake kot v izvirniku: ${oa.map((k, i) => `${k} ≠ ${ob[i]}`).filter((_, i) => oa[i] !== ob[i] && og[i] !== ob[i]).slice(0, 3)}`);
  const racuni = (s) => (s.match(/<<\s*RA[CČ]UN\b[\s\S]*?>>/g) || []).join("\n");
  if (racuni(izvor) !== racuni(prevod)) n("blok <<RACUN …>> ni enak izvirniku");
  // Risbe: enake vrste in koordinate, vsaka se izriše tudi v angleščini.
  const ra = risbe(izvor), rb = risbe(prevod);
  if (ra.map((r) => r.vrsta).join() !== rb.map((r) => r.vrsta).join()) n("risbe: drugo število ali vrste");
  else
    ra.forEach((r, i) => {
      if (podatkiRisbe(r.telo).join("\n") !== podatkiRisbe(rb[i].telo).join("\n")) n(`risba ${i + 1}: podatki niso enaki izvirniku: »${podatkiRisbe(r.telo).find((x, j) => x !== podatkiRisbe(rb[i].telo)[j])}«`);
      if (r.vrsta.includes("/")) return;
      try {
        renderDrawing(r.vrsta, rb[i].telo, { jezik: "en" });
      } catch (e) {
        n(`risba ${i + 1}: ${e.message}`);
      }
    });
  for (const e of drawingErrors(prevod)) n(e);
  // Formule in števila po vrsticah: prevod je sestavljen vrstico za vrstico (scripts/prevodi/lekcije.mjs).
  const telo = (s) => s.replace(/^---\n[\s\S]*?\n---\n+/, "").replace(SYMBOLS_BLOCK_RE, "");
  const ta = telo(izvor), tb = telo(prevod);
  const fa = formule(ta), fb = formule(tb);
  if (fa.length !== fb.length) n(`formul ${fa.length} ≠ ${fb.length}`);
  const ostane = new Map();
  for (const f of fb) ostane.set(jedro(f, true), (ostane.get(jedro(f, true)) || 0) + 1);
  // »$30\,000$ milijard« je v angleščini »$30$ trillion«.
  const trilijoni = new Set([...tb.matchAll(/(\$[^$\n]+\$) trillion/g)].map((m) => jedro(m[1], true)));
  const vTrilijonih = (f) => {
    const x = jedro(f.replace(/\\,000(?=\$$)/, ""));
    return x !== jedro(f) && ta.includes(`${f} milijard`) && trilijoni.has(x) ? x : "";
  };
  for (const f of fa) {
    const k = [jedro(besedeFormule(f)), jedro(f), vTrilijonih(f)].find((x) => ostane.get(x)); // kratke besede v indeksih (F_tr → F_fr)
    if (k !== undefined) ostane.set(k, ostane.get(k) - 1);
    else (/^\$\d+\.?\$$/.test(f) ? opozorila.push.bind(opozorila) : n)(`formule ni v prevodu: ${f.slice(0, 90)}`);
  }
  for (const f of new Set(fb)) {
    const tex = f.replace(/^\$\$?|\$\$?$/g, "");
    const napaka = napakaIzraza(tex, { blok: f.startsWith("$$"), katex });
    if (napaka) n(`formula se ne izriše: ${f.slice(0, 60)} (${napaka.slice(0, 60)})`);
  }
  const la = ta.split("\n"), lb = tb.split("\n");
  if (la.length !== lb.length) opozorila.push(`vrstic ${la.length} ≠ ${lb.length}`);
  else
    la.forEach((l, i) => {
      const razlika = stevilaRazlika(l, lb[i]);
      if (razlika) opozorila.push(`števila: ${razlika}: ${lb[i].trim().slice(0, 110)}`);
      if (stevke(formule(l).join(" ")) !== stevke(formule(lb[i]).join(" "))) opozorila.push(`formule v drugi vrstici: ${lb[i].trim().slice(0, 90)}`);
    });
  for (const o of slovenskiOstanki(prevod)) opozorila.push(`slovenska beseda »${o.beseda}«: ${o.vrstica}`);
  return { zastarelo: false, napake, opozorila };
}
