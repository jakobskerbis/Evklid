// Učbenik: lekcije za teme učnih poti.
//
// Lekcije so Markdown datoteke v content/lessons/<pot>/<slug-teme>.md, da jih
// učitelj lahko pregleda in popravi kar v repozitoriju. Branje ne stane nič.
// Oblika je opisana v content/lessons/README.md.
import "../env.js";
import { SUBJECT_NAMES } from "./subjects.js";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { getTopic, getPath, listPaths, topicOrder, getProgram, listProgramPaths, sameTopics, baseTopicIds, localTopic, localUnitTitle } from "./curriculum.js";
import { getExplanation } from "./explanations.js";
import { hasGenerator } from "../practice/index.js";
import { simsForTopic, labKey, LAB_INFO } from "../../public/sim/katalog.js";
import { SCHOOL_SYSTEMS, isRegional } from "../../public/regions.js";
import { SUBJECT_EN } from "./region-curricula.js";
import { hasEngine } from "../../public/sim/index.js";
import { expandDrawings } from "./risbe.js";
import { brezSkic } from "./skice.js";
import { topicReferences } from "./references.js";
import { SYMBOLS_BLOCK_RE, parseSymbolsBlock } from "../../public/formula-data.js";
import { parseAnswerLine, shuffled } from "../../public/preveri-se.js";
import { PREDMETI_EN, SOLE_EN, brezGlave, jezikLekcije, naslovPrikaza, potPrevoda, potPrikaza, prikazBesedila, prikazRazdelka, oznakePrikaza, vprasanjePrikaza, enakaVprasanja, naslovSim, simulacijaPrikaza, vMapi } from "./prevod-prikaza.js";

const here = path.dirname(fileURLToPath(import.meta.url));
export const LESSONS_DIR = process.env.EVKLID_LESSONS || path.join(here, "..", "..", "content", "lessons");

// Lastne interaktivne simulacije (public/sim/). Katera se pokaže pri kateri temi,
// je zapisano v public/sim/katalog.js; prikažemo samo že narejene.
export function simsFor(topicId, lesson = loadLesson(topicId)) {
  const usable = (d) => hasEngine(d.id) && (d.id !== "zbirka" || (d.opts?.items || []).some((it) => hasEngine(it[0])));
  // Regijska tema vzame simulacije svojih osnovnih tem, fakultetna še simulacije enake teme drugih programov (sameTopics),
  // ki ima isto lekcijo (brez ponovitev).
  const seen = new Set();
  const list = baseTopicIds(topicId)
    .flatMap((id) => [id, ...sameTopics(id).filter((x) => x !== id)]) // lastna tema prva (prva simulacija je za tisk)
    .flatMap((id) => simsForTopic(id))
    .filter((d) => usable(d) && !seen.has(d.id + JSON.stringify(d.opts)) && seen.add(d.id + JSON.stringify(d.opts)));
  const extra = lesson?.meta.demo;
  if (extra && hasEngine(extra) && !list.some((d) => d.id === extra)) list.unshift({ id: extra, title: jezikLekcije(lesson) === "en" ? "Interactive experiment" : "Interaktivni poskus", opts: {} });
  return list;
}

// Napis gumba že pove »Poskus v laboratoriju« ali »Poglej v 3D«: naslov simulacije brez predpone »3D: « oziroma »Laboratorij: «.
const bare = (title) => String(title || "").replace(/^(3D|Laboratorij)\s*:\s*/i, "");

// Ista tema v Laboratoriju in 3D svetu (»Uči se«, public/uci-se.js): iz simulacij lekcije, ki so v katalogu poskus
// (lab-…, ključ kot na seznamu laboratorija) ali 3D model (3d-<id>). Brez lastnih povezav: samo, kar je v katalogu.
export function lessonLinks(demos) {
  const out = [];
  const seen = new Set();
  for (const d of demos || []) {
    if (d.id.startsWith("lab-")) {
      const key = labKey(d.id, d.opts);
      if (seen.has(key)) continue;
      seen.add(key);
      out.push({ kind: "lab", key, title: (LAB_INFO[key] || LAB_INFO[d.id])?.title || bare(d.title) });
    }
    const m3 = /^3d-([a-z0-9]+(?:-[a-z0-9]+)*)$/.exec(d.id);
    if (m3 && !seen.has(d.id)) {
      seen.add(d.id);
      // Začetne vrednosti iz kataloga (npr. faks lekcije: `zacetek: { faks: true }`) gredo z gumbom »Poglej v 3D«
      // v naslov /3d#<id>?faks=1, da se model odpre enako kot v lekciji.
      const z = Object.entries(d.opts?.zacetek || {}).filter(([k, v]) => /^[a-z][a-z0-9-]*$/i.test(k) && v != null && v !== false);
      out.push({ kind: "3d", id: m3[1], title: bare(d.title), ...(z.length ? { zacetek: Object.fromEntries(z.map(([k, v]) => [k, v === true ? "1" : String(v)])) } : {}) });
    }
  }
  return out;
}

// Glave razdelkov, ki imajo v lekciji poseben pomen.
const ALT_PREFIX = /^drugače\s*:\s*/i;
const CHECKS = /^preveri se$/i;

// Podrazdelek, v katerem se besedilo konča: { r: naslov ##, h: vrstica ### }; null zunaj podrazdelka ### ter pri
// »Drugače: …« in »Preveri se«, ki se ne izrišeta kot razdelek lekcije.
export function podrazdelek(pred) {
  const r = [...pred.matchAll(/^## +(.*)$/gm)].pop();
  const h = [...pred.matchAll(/^### .*$/gm)].pop();
  return r && h && h.index > r.index && !/^(?:Drugače|Preveri se)/.test(r[1]) ? { r: r[1].trim(), h: h[0].trim() } : null;
}

// Razčleni lekcijo. Glava med --- vrsticama: "ključ: vrednost".
// Razdelki so ## naslovi; "## Drugače: …" so druge razlage, "## Preveri se"
// vsebuje vprašanja (? vprašanje, - napačen, + pravilen odgovor, > pojasnilo).
export function parseLesson(src) {
  const meta = {};
  let body = src.replace(/^﻿/, "").replace(/\r\n/g, "\n");
  const fm = /^---\n([\s\S]*?)\n---\n?/.exec(body);
  if (fm) {
    for (const line of fm[1].split("\n")) {
      const m = /^\s*([\w-]+)\s*:\s*(.*)$/.exec(line);
      if (m) meta[m[1].toLowerCase()] = m[2].trim();
    }
    body = body.slice(fm[0].length);
  }
  // Oznake lekcije (:::simboli): za klikljive formule, ne izpišejo se. Zadnji blok velja za vso lekcijo, prejšnji pa samo
  // v svojem podrazdelku ### (npr. »### Naloga 26 …«) in tam namesto oznak lekcije (AUDIT-400, public/obseg-oznak.js).
  const bloki = [...body.matchAll(SYMBOLS_BLOCK_RE)];
  const symbols = [];
  const obsegi = []; // { r: naslov razdelka ##, h: vrstica naslova ###, symbols }
  bloki.forEach((m, i) => {
    const { list } = parseSymbolsBlock(m[1]);
    const o = i < bloki.length - 1 ? podrazdelek(body.slice(0, m.index)) : null;
    if (o) obsegi.push({ ...o, symbols: list });
    else symbols.push(...list);
  });
  body = body.replace(SYMBOLS_BLOCK_RE, "");
  const sections = [];
  const alternatives = [];
  let checks = [];
  const parts = body.split(/^## +/m);
  const intro = parts.shift().trim();
  if (intro) sections.push({ title: "", md: intro });
  for (const part of parts) {
    const nl = part.indexOf("\n");
    const title = (nl === -1 ? part : part.slice(0, nl)).trim();
    const md = nl === -1 ? "" : part.slice(nl + 1).trim();
    if (ALT_PREFIX.test(title)) alternatives.push({ title: title.replace(ALT_PREFIX, "").trim(), md });
    else if (CHECKS.test(title)) checks = parseChecks(md);
    else {
      const oznake = obsegi.filter((o) => o.r === title).map(({ h, symbols: s }) => ({ h, symbols: s }));
      sections.push({ title, md, ...(oznake.length ? { oznake } : {}) });
    }
  }
  return { meta, sections, alternatives, checks, symbols };
}

// Vrste vprašanj (content/lessons/README.md): izbira (»+« / »-«), vpiši število (»= vrednost | toleranca«,
// »~ vrednost | zakaj«) in razvrsti (»1.« … »6.« v pravilnem vrstnem redu). Risba »:::risba … :::« sme stati
// v besedilu vprašanja (pred prvim odgovorom) in ostane cel blok; izriše jo prikaz (lessonView, tisk, checkPlain).
// Vprašanje z izbiro ima isto obliko kot prej (brez polja type), da stari odjemalci delujejo enako.
const ITEM_LINE = /^(\d+)\.\s+(.*)$/;
const DRAW_OPEN = /^:::[ \t]*(?:risba|skica)\b/;
function parseChecks(md) {
  const out = [];
  let cur = null;
  const lines = md.split("\n");
  // Nadaljevanje besedila vprašanja. Vrstice tabele ostanejo vsaka v svoji vrstici (prej zlite v eno: tabela se
  // je v vprašanju izpisala kot surov zapis »| A | 50 | … |«); za risbo se začne nov odstavek.
  const addText = (q, line) => {
    const last = q.split("\n").pop();
    const table = line.startsWith("|");
    const afterTable = last.startsWith("|");
    const afterBlock = last.trim() === ":::";
    return q + (afterBlock ? "\n\n" : table ? (afterTable ? "\n" : "\n\n") : afterTable ? "\n\n" : " ") + line;
  };
  for (let li = 0; li < lines.length; li++) {
    const line = lines[li].trim();
    if (!line) continue;
    const kind = line[0];
    const text = line.slice(1).trim();
    if (kind === "?") {
      cur = { q: text, options: [], correct: -1, why: "", optionWhy: [], qText: text, eq: [], wrong: [], items: [] };
      out.push(cur);
    } else if (!cur) continue;
    else if (DRAW_OPEN.test(line) && !cur.options.length && !cur.eq.length && !cur.items.length) {
      // Risba v vprašanju: blok do »:::« dobesedno (vrstice risbe se ne razčlenijo kot odgovori). Zamiki ostanejo:
      // v risbi »molekula« presledki povedo, nad katerim atomom stoji vez.
      const block = [line];
      while (++li < lines.length) {
        block.push(lines[li].trim() === ":::" ? ":::" : lines[li].trimEnd());
        if (lines[li].trim() === ":::") break;
      }
      const b = block.join("\n");
      cur.q += `\n\n${b}`;
      cur.qText += `\n\n${b}`;
    } else if (kind === "+" || kind === "-") {
      if (kind === "+") cur.correct = cur.options.length;
      cur.options.push(text);
      cur.optionWhy.push("");
    } else if (kind === "~" && cur.options.length) {
      // »~« pod napačno možnostjo: zakaj je napačna (tipična napačna predstava)
      const i = cur.options.length - 1;
      cur.optionWhy[i] += (cur.optionWhy[i] ? " " : "") + text;
    } else if (kind === "=" && !cur.options.length) cur.eq.push(text);
    else if (kind === "~" && cur.eq.length) cur.wrong.push(text);
    else if (kind === ">") cur.why += (cur.why ? " " : "") + text;
    else if (!cur.options.length) {
      const item = !cur.eq.length && ITEM_LINE.exec(line);
      if (item) cur.items.push(item[2].trim());
      else cur.qText = addText(cur.qText, line);
      cur.q = addText(cur.q, line);
    }
  }
  return out.map(finishCheck).filter(Boolean);
}

function finishCheck(c) {
  if (c.options.length) {
    if (c.options.length < 2 || c.correct < 0) return null;
    return { q: c.q, options: c.options, correct: c.correct, why: c.why, optionWhy: c.optionWhy };
  }
  if (c.eq.length) {
    const a = parseAnswerLine(c.eq[0]);
    if (!a) return null;
    const wrong = c.wrong
      .map((w) => {
        const [v, ...why] = w.split("|");
        const x = parseAnswerLine(v);
        return x ? { answer: x.answer, value: x.value, tol: x.tol, why: why.join("|").trim() } : null;
      })
      .filter(Boolean);
    return { type: "stevilo", q: c.qText, answer: a.answer, value: a.value, tol: a.tol, unit: a.unit, ...(a.range ? { range: a.range } : {}), wrong, why: c.why };
  }
  if (c.items.length >= 2) return { type: "razvrsti", q: c.qText, items: c.items, shown: shuffled(c.items.length, `${c.qText}\n${c.items.join("\n")}`), why: c.why };
  return null;
}

/** Vprašanje kot navadno besedilo (inštruktor, branje na glas): risba postane »[Slika: opis]«. */
export function checkPlain(c, lang = "sl") {
  if (lang === "en") return prikazBesedila(checkPlain0(c, lang), lang);
  return checkPlain0(c);
}
function checkPlain0(c, lang) {
  const q = expandDrawings(c.q, "plain", lang).replace(/\n{2,}/g, "\n");
  if (c.type === "stevilo") return `${q}\nOdgovor (število): ${c.answer}${c.unit ? ` ${c.unit}` : ""}${c.why ? `\nPojasnilo: ${c.why}` : ""}`;
  if (c.type === "razvrsti")
    return `${q}\n${c.shown.map((k, i) => `${"abcdefgh"[i]}) ${c.items[k]}`).join("\n")}\nPravilni vrstni red: ${c.items.join(" → ")}${c.why ? `\nPojasnilo: ${c.why}` : ""}`;
  return `${q}\n${c.options.map((o, i) => `${"abcdefgh"[i]}) ${o}`).join("\n")}\nPravilno: ${"abcdefgh"[c.correct]})${c.why ? `\nPojasnilo: ${c.why}` : ""}`;
}

// Vprašanje za prikaz v aplikaciji: risbe v besedilu vprašanja izrisane (kot v razdelkih). Brez risbe isti predmet.
export const viewCheck = (c, lang = "sl") => (c.q.includes(":::") ? { ...c, q: expandDrawings(c.q, "html", lang) } : c);

// Stari odjemalci (mobilna aplikacija pred vprašanji z vpisom in razvrščanjem; ne pošljejo glave
// x-app-kviz) poznajo samo izbiro: drugo vrsto spremenimo v izbiro, sicer izpustimo. src = indeks v lekciji.
// Razvrsti → »kateri vrstni red je pravi« (pravi, obratni, premešani in z zamenjanim parom); število → izbira
// med pravilno in tipičnimi napačnimi vrednostmi (»~«); brez njih vprašanja ni (ni ga mogoče odgovoriti).
export function legacyChecks(checks) {
  const out = [];
  (checks || []).forEach((c, src) => {
    if (!c.type) return out.push({ c, src });
    let opts;
    if (c.type === "razvrsti") {
      const n = c.items.length;
      const idx = Array.from({ length: n }, (_, i) => i);
      const swap = (a, i, j) => ((a = a.slice()), ([a[i], a[j]] = [a[j], a[i]]), a);
      const cands = [idx, c.shown, idx.slice().reverse(), swap(idx, 0, 1), swap(idx, n - 2, n - 1)];
      opts = [];
      for (const o of cands) if (!opts.some((x) => x.join() === o.join())) opts.push(o);
      opts = opts.slice(0, 4).map((o, k) => ({ text: o.map((i) => c.items[i]).join(" → "), why: "", ok: k === 0 }));
    } else if (c.type === "stevilo") {
      const u = c.unit ? ` ${c.unit}` : "";
      opts = [{ text: c.answer + u, why: "", ok: true }];
      for (const w of c.wrong) if (!opts.some((x) => x.text === w.answer + u)) opts.push({ text: w.answer + u, why: w.why, ok: false });
    } else return;
    if (opts.length < 2) return;
    const order = shuffled(opts.length, c.q);
    const list = order.map((k) => opts[k]);
    out.push({
      c: { q: c.q, options: list.map((o) => o.text), correct: list.findIndex((o) => o.ok), why: c.why, optionWhy: list.map((o) => o.why) },
      src,
    });
  });
  return out;
}

// Blok s formulo v rešenem primeru: vrstice med »:::formula« in »:::«.
// V aplikaciji je skrit za gumbom »Pokaži formulo« (učenec najprej poskusi sam),
// v PDF-ju je izpisan kot okvir »Formula«, tutor ga dobi kot navadno besedilo.
const FORMULA_RE = /^[ \t]*:::[ \t]*formula[ \t]*\n([\s\S]*?)\n[ \t]*:::[ \t]*$/gm;
export function expandFormulaBlocks(md, mode = "html", lang = "sl") {
  return expandThinkBlocks(md, mode, lang).replace(SYMBOLS_BLOCK_RE, "").replace(FORMULA_RE, (_, body) => {
    const inner = body.trim();
    if (mode === "plain") return inner;
    if (mode === "print") return `<div class="formula"><p class="formula-label">Formula</p>\n\n${inner}\n\n</div>`;
    return `<details class="tb-formula"><summary>Pokaži formulo</summary>\n\n${inner}\n\n</details>`;
  });
}
// Rešitev rešenega primera (od »**Rešitev:**« do naslednjega naslova ali vprašanja »Premisli«) je v
// aplikaciji skrita za gumbom »Pokaži rešitev«, da učenec najprej poskusi sam (j, 1. 11. 2026). Samo v
// načinu html; tudi enovrstična rešitev na koncu razdelka (»Za izpit«). »Premisli« na koncu razdelka (v 270 lekcijah) ostane viden pod gumbom, ne v rešitvi.
const SOLUTION_RE = /^\*\*Rešitev:\*\*[ \t]*([^\n]*)\n?([\s\S]*?)(?=^#{2,3}[ \t]|^[ \t]*<div class="tb-think">|(?![\s\S]))/gm;
// Primer »… zadnji korak je tvoj« (v naslovu primera ali v zadnjem koraku rešitve): postopek je odprt, skrit ostane le zadnji korak v »Premisli« pod njim (sicer
// sta drug pod drugim dva podobna gumba za razkritje; Geminijev pregled 17. 11. 2026).
const OPEN_SOLUTION_RE = /zadnji korak je tvoj|the last step is yours/i;
export function hideSolutions(md) {
  const src = String(md ?? "");
  return src.replace(SOLUTION_RE, (_, first, body, offset) => {
    const inner = `${first.trim()}\n\n${body.trim()}`.trim();
    const heading = src.slice(0, offset).match(/^#{2,3}[ \t]+(.*)$/gm)?.pop() || "";
    if (OPEN_SOLUTION_RE.test(heading) || OPEN_SOLUTION_RE.test(body)) return `<details class="tb-solution" open><summary>Skrij rešitev</summary>\n\n${inner}\n\n</details>\n\n`;
    return `<details class="tb-solution"><summary>Pokaži rešitev</summary>\n\n${inner}\n\n</details>\n\n`;
  });
}
// Vmesno vprašanje v razlagi (»Premisli«): vprašanje, vrstica »---«, odgovor.
//   :::premisli
//   Kaj se zgodi z gostoto, če kocko prerežemo na pol?
//   ---
//   Ostane enaka: masa in prostornina se razpolovita.
//   :::
// V aplikaciji je odgovor skrit za gumbom (učenec najprej odgovori v mislih).
const THINK_RE = /^[ \t]*:::[ \t]*premisli[ \t]*\n([\s\S]*?)\n[ \t]*:::[ \t]*$/gm;
export function expandThinkBlocks(md, mode = "html", lang = "sl") {
  // Risbe (»:::risba«, server/vsebina/risbe.js) najprej: stojijo lahko tudi v odgovoru »Premisli« ali v bloku s formulo.
  return expandDrawings(md, mode, lang).replace(THINK_RE, (_, body) => {
    const [q, ...rest] = body.split(/^[ \t]*---[ \t]*$/m);
    const question = q.trim();
    const answer = rest.join("\n").trim();
    if (mode === "plain") return `Vprašanje: ${question}${answer ? `\nOdgovor: ${answer}` : ""}`;
    if (mode === "print") return `<div class="think"><p class="think-label">Premisli</p>\n\n${question}\n\n${answer ? `*Odgovor:* ${answer}\n\n` : ""}</div>`;
    return `<div class="tb-think"><p class="tb-think-label">Premisli</p>\n\n${question}\n\n${
      answer ? `<details><summary>Pokaži odgovor</summary>\n\n${answer}\n\n</details>` : ""
    }</div>`;
  });
}
// Hitro vprašanje v razlagi z odgovorom v isti vrstici (»*Preveri:* … ? *(Odgovor: …)*«, profil A, A5): v aplikaciji je
// odgovor skrit za gumbom »Pokaži odgovor«, da učenec najprej poskusi sam; tisk, PDF in tutor ga vidijo kot prej. Vrstica
// se začne z oznako, odgovor je na koncu: zadnji oklepaj (oklepaji v $…$ se ne štejejo), »Odgovor: …« / »Rešitev: …« ali
// ležeči del. Pred odgovorom mora biti vprašaj, ukaz (»reši«, »oceni« …) ali prazno mesto »(\ldots)«, sicer odgovor začne
// z »Odgovor«/»Rešitev«.
// »(Namig …)« ni odgovor. Česar ne prepozna (npr. »… ? Vse tri.« brez oklepaja), ostane vidno.
const QUICK_LABELS = "Preveri|Hitro preveri|Preveri v eni vrstici|Hitro preverjanje|Preverba|Preizkus|Hitri preizkus|Hiter preizkus|Hitra preizkušnja|Hitri test|Hiter test|Hitro vprašanje|Kratko vprašanje|Vprašanje za sproti|Check|Quick check|Quick test|Quick question";
const QUICK_RE = new RegExp(`^((?:\\*\\*|\\*)?(?:${QUICK_LABELS}):(?:\\*\\*|\\*)?[ \\t]+)(\\S.*?)[ \\t]*$`, "gm");
const QUICK_TASK = /^[*_]*(?:do konca )?(?:reši|izračunaj|oceni|uredi|zapiši|skrajšaj|poenostavi|razstavi|določi|poišči|pretvori|izrazi|odvajaj|integriraj|(?:solve|calculate|work out|compute|evaluate|estimate|arrange|order|put|write|reduce|cancel|simplify|factorise|find|determine|convert|express|rearrange|differentiate|integrate|expand)(?= ))\b/i;
const outsideMath = (s) => s.replace(/\\\$/g, "  ").replace(/\$\$?[^$]*\$\$?/g, (m) => " ".repeat(m.length));
export function splitQuickAnswer(rest) {
  let q, ans;
  const said = rest.match(/^(.*?[?.!»«*$)])[ \t]+(\*{0,2}(?:Odgovor|Rešitev|Answer|Solution):\*{0,2}[ \t]*\S.*)$/);
  const tail = rest.match(/\)\.?(\*{0,2})\.?$/);
  if (said) [, q, ans] = said;
  else if (tail) {
    const flat = outsideMath(rest);
    const end = rest.length - tail[0].length;
    let o = end;
    for (let d = 1; d > 0 && o > 0; ) d += { ")": 1, "(": -1 }[flat[--o]] || 0;
    const stars = tail[1];
    const pre = rest.slice(0, o - stars.length);
    if (flat[o] !== "(" || !rest.slice(0, o).endsWith(stars) || !/[ \t]$/.test(pre)) return null;
    q = pre.trimEnd();
    const inner = rest.slice(o + 1, end).trim();
    ans = stars ? `${stars}${inner}${stars}` : inner;
  } else {
    const it = rest.match(/^(.*?[?.][*_»«]*)[ \t]+\*([^*\s][^*]*[^*\s])\*$/);
    if (!it) return null;
    [, q] = it;
    ans = `*${it[2]}*`;
  }
  const plain = ans.replace(/^[*_]+/, "");
  if (!q || !plain || /^(?:Namig|Hint)\b/i.test(plain)) return null;
  const task = (QUICK_TASK.test(q) || /\\ldots\)/.test(q)) && /[.:][*_$]*$/.test(q) && !q.includes("?");
  if (!/\?[*_»«"]*$/.test(q) && !/^(?:Odgovor|Rešitev|Answer|Solution)\b/i.test(plain) && !task) return null;
  return { q, ans };
}
export function hideQuickAnswers(md) {
  return String(md ?? "").replace(QUICK_RE, (line, lead, rest) => {
    const hit = splitQuickAnswer(rest);
    return hit ? `${lead}${hit.q}\n<details class="tb-ans"><summary>Pokaži odgovor</summary>\n\n${hit.ans}\n\n</details>\n` : line;
  });
}
const withFormulas = (parts, mode, lang) =>
  parts.map((x) => prikazRazdelka({ ...x, ...(x.oznake ? { oznake: x.oznake.map((o) => ({ ...o, symbols: oznakePrikaza(o.symbols, lang) })) } : {}), md: mode === "html" ? hideSolutions(hideQuickAnswers(expandFormulaBlocks(x.md, mode, lang))) : expandFormulaBlocks(x.md, mode, lang) }, lang));

function lessonFile(topicId) {
  const [pathKey, slug] = topicId.split("/");
  if (!/^[A-Z]+-[A-Z]+-[A-Z0-9]+$/.test(pathKey) || !/^[a-z0-9-]+$/.test(slug || "")) return null;
  return vMapi(LESSONS_DIR, `${pathKey}/${slug}.md`);
}

const cache = new Map(); // datoteka -> { mtime, lesson }
// Angleški prevodi: največ PREVODOV_MAX nazadnje branih lekcij (cel učbenik za tisk). Vseh 820 v dveh jezikih bi zasedlo še
// ~41 MB kopice in strežnik (meja 256 MB) je ob tisku padel; iskanje hrani le poenoteno besedilo (iskalnaVrstica).
export const PREVODOV_MAX = 160;
const cachePrevodov = new Map();
export const prevodovVPomnilniku = () => cachePrevodov.size; // testi

// Lekcija teme. Fakultetna tema, ki se ponovi v več predmetih (enak naslov in
// predmet), ima eno lekcijo: če je ni v mapi tega predmeta, vzamemo prvo, ki obstaja.
export const stripRacunBlocks = (src) => String(src).replace(/\n?[ \t]*<<\s*RA[CČ]UN\b[\s\S]*?>>[ \t]*\n?/g, "\n");

// lang "en": angleški prevod (content/prevodi/en, polje lesson.lang = "en"); lekcija brez prevoda ostane slovenska.
export function loadLesson(topicId, lang = "sl") {
  const t = getTopic(topicId);
  // Regijska tema: lekcija prve osnovne teme, ki jo ima.
  if (t?.base) {
    for (const id of t.base) {
      const l = loadLesson(id, lang);
      if (l) return l;
    }
    return null;
  }
  const own = beriLekcijo(topicId, lang);
  if (own !== null || !t) return own;
  for (const id of sameTopics(topicId)) {
    if (id === topicId) continue;
    const l = beriLekcijo(id, lang);
    if (l) return l;
  }
  return null;
}
const prevodLekcije = (file, lang) => file && potPrevoda("lessons", path.relative(LESSONS_DIR, file), lang);
function beriLekcijo(id, lang) {
  const file = lessonFile(id);
  return (lang === "en" && readLesson(prevodLekcije(file, lang), file)) || readLesson(file);
}

// Tema, katere datoteko lekcije uporabi loadLesson (regijska tema → osnovna, fakultetna → prva z lekcijo), in pot do
// nje; null, če lekcije ni. Za oznake vsebine (server/vsebina/oznake-vsebine.js), ki berejo izvirno besedilo datoteke.
export function lessonSource(topicId, lang = "sl") {
  const t = getTopic(topicId);
  if (t?.base) {
    for (const id of t.base) {
      const s = lessonSource(id, lang);
      if (s) return s;
    }
    return null;
  }
  const ids = [topicId, ...(t ? sameTopics(topicId).filter((id) => id !== topicId) : [])];
  for (const id of ids) {
    const file = lessonFile(id);
    const prevod = prevodLekcije(file, lang);
    if (prevod && fs.existsSync(prevod)) return { id, file: prevod, lang };
    if (file && fs.existsSync(file)) return { id, file };
  }
  return null;
}

// izvirnik: slovenska datoteka, kadar je file njen angleški prevod (null, če prevod nima istih vprašanj kot izvirnik).
function readLesson(file, izvirnik) {
  if (!file) return null;
  const shramba = izvirnik ? cachePrevodov : cache;
  // Brez izjeme za manjkajočo lekcijo: iskanje preveri vse teme (~200 jih lekcije še nima), izjema s skladom
  // klicev pa je ~4-krat dražja od samega stat (iskanje brez prijave, 2 jedri).
  let st;
  try {
    st = fs.statSync(file, { throwIfNoEntry: false });
  } catch {
    st = undefined;
  }
  if (!st) {
    shramba.delete(file);
    return null;
  }
  // Prevod velja le za izvirnik, s katerim je bil primerjan: ob spremembi izvirnika ga primerjamo znova.
  const izvor = izvirnik ? fs.statSync(izvirnik, { throwIfNoEntry: false })?.mtimeMs : undefined;
  const hit = shramba.get(file);
  if (hit && hit.mtime === st.mtimeMs && hit.izvor === izvor) {
    if (izvirnik) (shramba.delete(file), shramba.set(file, hit)); // LRU: na konec
    return hit.lesson;
  }
  // Datoteka lahko izgine med stat in branjem (posodobitev, git checkout) ali ni berljiva: brez lekcije, ne 500.
  let src;
  try {
    src = fs.readFileSync(file, "utf8");
  } catch {
    shramba.delete(file);
    return null;
  }
  // Blok <<RACUN …>> je za preverjanje s kodo (scripts/vsebina/check-lesson.js), učenec ga ne vidi.
  // Kopija prek JSON: odseki razčlenjene lekcije so rezine izvirnega besedila in vmesnih nizov, zato bi lekcija v
  // predpomnilniku zadržala tudi te. Kopija ima iste podatke (test/vsebina/textbook.test.js) in pol manj kopice
  // (3. 12. 2026, vseh 766 lekcij: 68 → 34 MB; iskanje in učbenik za tisk naložita vse lekcije učbenika).
  const lesson = JSON.parse(JSON.stringify(parseLesson(stripRacunBlocks(src))));
  if (izvirnik) {
    lesson.lang = "en";
    // Izvirnika ne pustimo v predpomnilniku (pol manj pomnilnika), kadar ga slovenski učenci ne berejo.
    const imamo = cache.has(izvirnik);
    const vir = readLesson(izvirnik)?.checks;
    if (!imamo) cache.delete(izvirnik);
    if (!vir || !enakaVprasanja(vir, lesson.checks)) {
      shramba.set(file, { mtime: st.mtimeMs, izvor, lesson: null });
      return null;
    }
    lesson.checks = lesson.checks.map((c, i) => vprasanjePrikaza(c, vir[i]));
  }
  shramba.set(file, { mtime: st.mtimeMs, izvor, lesson });
  if (izvirnik) while (shramba.size > PREVODOV_MAX) shramba.delete(shramba.keys().next().value);
  return lesson;
}

// Vnaprej pripravljena razlaga teme (pri regijski temi prve osnovne teme, ki jo ima).
// Razlage so samo slovenske: kdor bere angleško, dobi razlago iz angleške lekcije (lessonExplanation), če je na voljo.
export function explanationFor(topicId, lang = "sl") {
  if (lang === "en" && jezikLekcije(loadLesson(topicId, lang)) === "en") return null;
  for (const id of baseTopicIds(topicId)) {
    const e = getExplanation(id)?.text;
    if (e) return e;
  }
  return null;
}

// Ime, cilji in sklop teme v jeziku besedil: v slovenščini, kot so zapisani v poti.
const imenaTeme = (t, lang) => (lang === "en" ? localTopic(t, lang) : t);

// Vse, kar potrebuje stran lekcije.
export function lessonView(topicId, lang = "sl") {
  const t0 = getTopic(topicId);
  if (!t0) return null;
  const t = imenaTeme(t0, lang);
  const lesson = loadLesson(topicId, lang);
  const jezik = jezikLekcije(lesson); // jezik besedila; brez prevoda slovensko tudi v angleškem vmesniku
  const simulacije = simsFor(topicId, lesson);
  const demos = simulacije.map((d) => simulacijaPrikaza(d, lang));
  const order = topicOrder(t.path);
  const i = order.findIndex((x) => x.id === topicId);
  const nav = (x) => (x ? { id: x.id, name: imenaTeme(x, lang).name } : null);
  return {
    id: t.id,
    name: t.name,
    goals: t.goals,
    unit: t.unit,
    path: t.path,
    pathLabel: potPrikaza(getPath(t.path).label, lang, t.subject),
    subject: t.subject,
    // Jezik besedila lekcije (textLang, lang na strani, decimalna pika); polja ni, kadar je slovensko kot doslej.
    ...(jezik === "en" ? { textLang: "en" } : {}),
    lesson: lesson
      ? {
          status: lesson.meta.stanje || "osnutek",
          sections: withFormulas(lesson.sections, "html", jezik),
          alternatives: withFormulas(lesson.alternatives, "html", jezik),
          checks: lesson.checks.map((c) => viewCheck(c, jezik)),
          symbols: oznakePrikaza(lesson.symbols, jezik),
        }
      : null,
    // Če lekcije še ni, pokažemo vsaj kratko razlago teme (če obstaja).
    explanation: lesson ? null : explanationFor(topicId, lang),
    demos,
    demo: demos[0] || null,
    links: lessonLinks(simulacije).map((l) => (lang === "en" ? { ...l, title: naslovSim(l.title, lang) } : l)),
    practice: hasGenerator(topicId),
    references: topicReferences(topicId, lang), // { topic, course } ali null (samo fakulteta)
    prev: nav(order[i - 1]),
    next: nav(order[i + 1]),
  };
}

// Odjemalec pozna vprašanja z vpisom števila in razvrščanjem: splet (brez glave x-app-client) vedno, aplikacija
// od različice, ki pošlje glavo »x-app-kviz: 2« (mobile/src/lib/api.ts). Starejše nameščene aplikacije dobijo
// samo izbiro (legacyChecks), da se ne zrušijo in ne pokažejo vprašanja, na katero ne morejo odgovoriti.
export const KVIZ_VERSION = 2;
export const legacyClient = (req) => !!req.get?.("x-app-client") && !(Number(req.get("x-app-kviz")) >= KVIZ_VERSION);
export function viewForClient(view, legacy) {
  if (!legacy || !view?.lesson) return view;
  const checks = loadLesson(view.id, view.textLang)?.checks || [];
  if (!checks.some((c) => c.type)) return view;
  return { ...view, lesson: { ...view.lesson, checks: legacyChecks(checks).map((x) => viewCheck(x.c, view.textLang)) } };
}

// Učbeniki: za vsak predmet in vsako raven svoj učbenik (npr. MAT-OS = matematika
// za osnovno šolo, vsi razredi). Nove poti (npr. univerzitetne) se samodejno
// pridružijo; ime predmeta in ravni dopolni v SUBJECT_NAMES / SCHOOL_NAMES.
export { SUBJECT_NAMES };
export const SCHOOL_NAMES = { OS: "osnovna šola", SS: "srednja šola", TEK: "tekmovanja in olimpijade" };
const SCHOOL_ORDER = ["OS", "SS", "TEK"];
const subjectName = (p) => SUBJECT_NAMES[p.subject] || p.label.split(",")[0].trim();
const schoolName = (school) => SCHOOL_NAMES[school] || school;

// Študijski program (fakulteta): en učbenik, deli so predmeti programa po letnikih.
function programBook(programId, lang = "sl") {
  const prog = getProgram(programId);
  if (!prog) return null;
  const paths = listProgramPaths(programId).map((p) => ({
    key: p.key,
    label: `${potPrikaza(p.elective ? "Izbirni predmet" : `${p.year}. letnik`, lang)}: ${potPrikaza(p.label, lang)}`,
    group: potPrikaza(p.elective ? "Izbirni predmeti" : `${p.year}. letnik`, lang),
  }));
  const topics = paths.flatMap((p) => topicOrder(p.key));
  const ime = potPrikaza(prog.label || prog.name, lang);
  return {
    key: `P-${programId}`,
    subject: "PROG",
    school: "UNI",
    subjectName: ime,
    schoolName: lang === "en" ? "degree programme" : "študijski program",
    paths,
    label: ime,
    topics: topics.length,
    lessons: topics.filter((t) => loadLesson(t.id)).length,
  };
}

export function listBooks({ program, system = "SI", lang = "sl" } = {}) {
  const prog = program ? programBook(program, lang) : null;
  return prog ? [prog, ...schoolBooks(system, lang)] : schoolBooks(system, lang);
}

// Regijski sistem (public/regions.js) ima svoje učbenike: po en na predmet (npr. MAT-IN, FIZ-INT).
function schoolBooks(system = "SI", lang = "sl") {
  const regional = isRegional(system);
  const all = listPaths(undefined, system);
  const books = new Map();
  for (const p of all) {
    const key = `${p.subject}-${p.school}`;
    if (!books.has(key))
      books.set(key, {
        key,
        subject: p.subject,
        school: p.school,
        subjectName: (lang === "en" && PREDMETI_EN[p.subject]) || (regional ? SUBJECT_EN[p.subject] || subjectName(p) : subjectName(p)),
        schoolName: regional ? SCHOOL_SYSTEMS[system].name : (lang === "en" && SOLE_EN[p.school]) || schoolName(p.school),
        paths: [],
      });
    books.get(key).paths.push({ key: p.key, label: potPrikaza(p.label, lang, p.subject) });
  }
  const rank = (s) => (SCHOOL_ORDER.includes(s) ? SCHOOL_ORDER.indexOf(s) : SCHOOL_ORDER.length);
  const subjects = [...new Set(all.map((p) => p.subject))];
  return [...books.values()]
    .sort((a, b) => subjects.indexOf(a.subject) - subjects.indexOf(b.subject) || rank(a.school) - rank(b.school))
    .map((b) => {
      const topics = b.paths.flatMap((p) => topicOrder(p.key));
      return {
        ...b,
        label: `${b.subjectName} · ${b.schoolName}`,
        topics: topics.length,
        lessons: topics.filter((t) => loadLesson(t.id)).length,
        formulas: !!formulaSheet(b.key),
      };
    });
}

// Formule in konstante predmeta: content/formulas/<učbenik>.md (npr. MAT-OS.md).
export const FORMULAS_DIR = process.env.EVKLID_FORMULAS || path.join(here, "..", "..", "content", "formulas");
export function formulaSheet(bookKey, lang = "sl") {
  if (!/^[A-Z]+-[A-Z]+$/.test(bookKey || "")) return null;
  const prevod = potPrevoda("formulas", `${bookKey}.md`, lang);
  try {
    if (prevod && fs.existsSync(prevod)) return brezGlave(fs.readFileSync(prevod, "utf8"));
    return fs.readFileSync(vMapi(FORMULAS_DIR, `${bookKey}.md`), "utf8");
  } catch {
    return null;
  }
}

// Vsak razdelek lista (## …) ima lahko svoj skrit blok :::simboli: pomen črk v tem razdelku
// (pri »Številih« je a poljubno število, pri kvadratni enačbi vodilni koeficient). Bloki se ne izpišejo.
export function formulaSheetSections(bookKey, lang = "sl") {
  const raw = formulaSheet(bookKey, lang);
  if (!raw) return null;
  const sections = raw
    .split(/^(?=## )/m)
    .map((part) => {
      const symbols = [];
      const md = part.replace(SYMBOLS_BLOCK_RE, (_, block) => (symbols.push(...oznakePrikaza(parseSymbolsBlock(block).list, lang)), "")).trim();
      return { md, symbols };
    })
    .filter((x) => x.md);
  return { md: sections.map((x) => x.md).join("\n\n"), sections };
}

export function getBook(bookKey, system = "SI", lang = "sl") {
  if (String(bookKey).startsWith("P-")) return programBook(String(bookKey).slice(2), lang);
  // Regijski učbenik brez podanega sistema (npr. povezava za PDF): vzamemo tipičen sistem učnega načrta.
  for (const sys of [system, "SI", "IN-CBSE", "INTL"]) {
    const b = schoolBooks(sys, lang).find((x) => x.key === bookKey);
    if (b) return b;
  }
  return null;
}

// Kazalo celega učbenika: deli = razredi oziroma letniki.
export function bookView(bookKey, system = "SI", lang = "sl") {
  const b = getBook(bookKey, system, lang);
  if (!b) return null;
  // group: letnik pri študijskem programu (več predmetov skupaj), sicer vsak del zase.
  return { ...b, parts: b.paths.map((p) => ({ ...tocView(p.key, lang), group: p.group || null })) };
}

// Kazalo poti: sklopi in teme z oznakami, kaj je na voljo.
export function tocView(pathKey, lang = "sl") {
  const p = getPath(pathKey);
  if (!p) return null;
  return {
    key: p.key,
    label: potPrikaza(p.label, lang, p.subject),
    subject: p.subject,
    units: p.units.map((u) => ({
      title: lang === "en" ? localUnitTitle(u, lang) : u.title,
      topics: u.topics.map((t) => ({
        id: t.id,
        name: imenaTeme(t, lang).name,
        lesson: !!loadLesson(t.id),
        demo: simsFor(t.id).length > 0,
        practice: hasGenerator(t.id),
      })),
    })),
  };
}

const fold = (s) =>
  String(s || "")
    .toLowerCase()
    .normalize("NFD")
    .replace(/[̀-ͯ]/g, "");

// Poenoteno besedilo lekcije za iskanje, enkrat na lekcijo: brez tega je vsako iskanje znova poenotilo vse lekcije
// (20–100 ms procesorja na zahtevo brez prijave). Ključ je predmet lekcije (readLesson ga zamenja ob spremembi datoteke).
// Po fold je besedilo latinica brez strešic; redki drugi znaki (α, →, “) za iskanje niso pomembni. En bajt na znak: pol
// manj kopice (vseh 822 lekcij: 18 → 9 MB).
const enobajtno = (s) => Buffer.from(fold(s).replace(/[^\x00-\xff]/g, " "), "latin1").toString("latin1");
const foldedLessons = new WeakMap();
function foldedText(lesson) {
  let text = foldedLessons.get(lesson);
  if (text === undefined) {
    // Risbe iščemo po opisu »[Slika: …]«, ne po surovem bloku (ključi in slogi bi dali lažne zadetke).
    text = enobajtno([...lesson.sections, ...lesson.alternatives].map((s) => `${naslovPrikaza(s.title, lesson.lang)} ${expandDrawings(s.md, "plain", lesson.lang)}`).join(" "));
    foldedLessons.set(lesson, text);
  }
  return text;
}

// Naslov in opis teme (cilji, poglavje, demonstracije) za iskanje; znova le, ko se lekcija teme zamenja.
const foldedTopics = new Map();
function foldedMeta(t, lesson) {
  const hit = foldedTopics.get(t.id);
  if (hit && hit.lesson === lesson && hit.t === t) return hit;
  const row = { t, x: t, lesson, title: fold(t.name), meta: fold(`${t.goals} ${t.unit} ${simsFor(t.id, lesson).map((d) => d.title).join(" ")}`) };
  foldedTopics.set(t.id, row);
  return row;
}
// Vrstica iskanja { x (ime, cilji, sklop v jeziku), title, meta, text, ima }. Angleška ne drži lekcije (PREVODOV_MAX), le
// besedilo; znova jo zgradi, ko se datoteka prevoda zamenja. Tema brez prevoda se išče po slovenski lekciji.
const vrsticeEn = new Map();
function iskalnaVrstica(t, lang) {
  if (lang !== "en") {
    const lesson = loadLesson(t.id);
    return { ...foldedMeta(t, lesson), text: lesson ? foldedText(lesson) : "", ima: !!lesson };
  }
  const file = lessonSource(t.id, lang)?.file;
  const mtime = file ? fs.statSync(file, { throwIfNoEntry: false })?.mtimeMs : 0;
  const hit = vrsticeEn.get(t.id);
  if (hit && hit.t === t && hit.file === file && hit.mtime === mtime) return hit;
  const x = imenaTeme(t, lang);
  const lesson = loadLesson(t.id, lang);
  const sim = simsFor(t.id, lesson).map((d) => naslovSim(d.title, lang)).join(" ");
  const row = { t, file, mtime, x, title: fold(x.name), meta: fold(`${x.goals} ${x.unit} ${sim}`), text: lesson ? foldedText(lesson) : "", ima: !!lesson };
  vrsticeEn.set(t.id, row);
  return row;
}

// Iskanje po naslovih, ciljih in besedilu lekcij. Brez stroškov, brez indeksa:
// tem je nekaj sto, zato preprosto preletimo vse.
export function searchTextbook(q, { subject, limit = 30, system = "SI", lang = "sl" } = {}) {
  const words = fold(q).split(/[^a-z0-9]+/).filter((w) => w.length >= 2);
  if (!words.length) return [];
  const hits = [];
  for (const p of listPaths(subject, system)) {
    for (const t of topicOrder(p.key)) {
      const { title, meta, x, text, ima } = iskalnaVrstica(t, lang);
      let score = 0;
      for (const w of words) {
        const s = (title.includes(w) ? 10 : 0) + (meta.includes(w) ? 4 : 0) + (text.includes(w) ? 1 : 0);
        if (!s) {
          score = 0;
          break;
        }
        score += s;
      }
      if (!score) continue;
      if (ima) score += 1;
      hits.push({ id: t.id, name: x.name, unit: x.unit, path: p.key, pathLabel: potPrikaza(p.label, lang, p.subject), subject: p.subject, lesson: ima, score });
    }
  }
  // Odlomek samo za prikazane zadetke (prej za vse: kratka beseda je zadela sto lekcij).
  return hits
    .sort((a, b) => b.score - a.score)
    .slice(0, limit)
    .map(({ score, ...h }) => ({ ...h, snippet: snippet(loadLesson(h.id, lang), words) }));
}

const plainLessons = new WeakMap();
function snippet(lesson, words) {
  if (!lesson) return "";
  let cached = plainLessons.get(lesson);
  if (!cached) {
    // Formule ostanejo cele kot $…$ (tudi $$…$$, \[…\], \(…\) in bloki :::formula), odjemalec jih izriše s KaTeX
    // (public/textbook.js). Prej je odlomek iz formule pobral oklepaje in pustil surov LaTeX (»F = k\,\frac{q1 q2}{r^2}«;
    // N-07, j 25. 11. 2026: vsa matematika v KaTeX). Oznake Markdowna odstranimo samo zunaj formul.
    const plain = lesson.sections
      .map((s) => prikazBesedila(expandFormulaBlocks(expandDrawings(s.md, "plain", lesson.lang), "plain", lesson.lang), lesson.lang))
      .join(" ")
      .replace(/\$\$([\s\S]+?)\$\$|\\\[([\s\S]+?)\\\]|\\\(([\s\S]+?)\\\)/g, (_, a, b, c) => `$${(a ?? b ?? c).trim()}$`)
      .split(/(\$[^$]+\$)/)
      .map((p, i) => (i % 2 ? p : p.replace(/[#*_>`|]/g, "")))
      .join("")
      .replace(/\s+/g, " ");
    cached = { plain, f: fold(plain) };
    plainLessons.set(lesson, cached);
  }
  const { plain, f } = cached;
  const at = Math.min(...words.map((w) => f.indexOf(w)).filter((i) => i >= 0));
  if (!Number.isFinite(at)) return "";
  // Meji odlomka nikoli sredi formule: začetek na njen začetek, konec za njen konec (zelo dolga formula ostane zunaj).
  const vFormuli = (i) => (plain.slice(0, i).match(/\$/g) || []).length % 2 === 1;
  let start = Math.max(0, at - 50);
  let end = Math.min(plain.length, start + 140);
  if (vFormuli(start)) start = plain.lastIndexOf("$", start - 1);
  if (vFormuli(end)) {
    const konec = plain.indexOf("$", end) + 1;
    end = konec > 0 && konec - start <= 260 ? konec : plain.lastIndexOf("$", end - 1);
  }
  return (start ? "…" : "") + plain.slice(start, end).trim() + (end < plain.length ? "…" : "");
}

// Razlaga teme iz lekcije, kadar vnaprej pripravljene razlage (explanations.json) ni:
// »Zakaj se tega učimo« in »Povzetek« ter napotek na celotno lekcijo.
export function lessonExplanation(topicId, lang = "sl") {
  const lesson = loadLesson(topicId, lang);
  if (!lesson) return null;
  const en = jezikLekcije(lesson) === "en";
  // Kartica teme ni bralnik lekcije: skice (:::skica) tam ne oživijo in ostal bi samo njihov opis.
  const pick = (re) => prikazBesedila(expandFormulaBlocks(brezSkic(lesson.sections.find((s) => re.test(s.title))?.md ?? ""), "html", lesson.lang), lesson.lang).trim();
  const why = pick(/^zakaj/i);
  const sum = pick(/^povzetek/i);
  if (!why && !sum) return null;
  return [why, sum ? `### ${en ? "Key points" : "Bistvo"}\n${sum}` : "", en ? "*The full lesson with worked examples and questions is under the “Lesson” button.*" : "*Celotna lekcija z rešenimi primeri in vprašanji je pod gumbom »Lekcija«.*"]
    .filter(Boolean)
    .join("\n\n");
}

// Oznake lekcije (:::simboli) za razlago teme in »Bistvo« zunaj učbenika (kartica ob temi, naloge).
export function lessonSymbols(topicId, lang = "sl") {
  const lesson = loadLesson(topicId, lang);
  return lesson?.symbols?.length ? oznakePrikaza(lesson.symbols, lesson.lang) : null;
}

// Kratek povzetek lekcije za sistemski prompt tutorja (če lekcija obstaja),
// da tutor razlaga skladno z učbenikom.
export function lessonSummaryForPrompt(topicId, lang = "sl") {
  const lesson = loadLesson(topicId, lang);
  if (!lesson) return "";
  const sum = lesson.sections.find((s) => /^povzetek/i.test(s.title));
  if (!sum) return "";
  return `Učenec ima v učbeniku lekcijo o tej temi. Njen povzetek (razlagaj skladno z njim, a z drugimi besedami in primeri):\n${prikazBesedila(expandFormulaBlocks(sum.md, "plain", lesson.lang), lesson.lang).slice(0, 1200)}`;
}
