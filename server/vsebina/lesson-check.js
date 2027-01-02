// Preverjanje oblike lekcije učbenika (content/lessons/README.md).
// Uporabljata ga scripts/vsebina/check-lesson.js in testi.
import katex from "katex";
import { napakaIzraza } from "../../public/mat/izris.js";
import { parseLesson, podrazdelek, expandFormulaBlocks, simsFor } from "./textbook.js";
import { drawingErrors, DRAW_RE } from "./risbe.js";
import { parseAnswerLine } from "../../public/preveri-se.js";
import { getTopic } from "./curriculum.js";
import { checkArithmetic } from "../lesson-math.js";
import { checkIdentities } from "../preverjanje/lesson-identity.js";
import { najdiNastevanja } from "../preverjanje/nastevanje.js";
import { SYMBOLS_BLOCK_RE, parseSymbolsBlock, symbolsIn, SYMBOLS, SUBJECT_TABLES } from "../../public/formula-data.js";

export const LESSON_STATES = ["osnutek", "preverjeno", "pregledano"];

// Datum strokovnega pregleda: pravi koledarski datum LLLL-MM-DD, ne v prihodnosti (UTC).
export function veljavenDatumPregleda(d, danes = new Date()) {
  if (typeof d !== "string" || !/^\d{4}-\d{2}-\d{2}$/.test(d)) return false;
  const t = Date.parse(`${d}T00:00:00Z`);
  if (!Number.isFinite(t) || new Date(t).toISOString().slice(0, 10) !== d) return false;
  return t <= Date.UTC(danes.getUTCFullYear(), danes.getUTCMonth(), danes.getUTCDate());
}

const REQUIRED = [
  [/^zakaj/i, "Zakaj se tega učimo"],
  [/^razlag/i, "Razlaga"],
  [/^rešen/i, "Rešeni primeri"],
  [/^pogoste/i, "Pogoste napake"],
  [/^povzetek/i, "Povzetek"],
];

// Vrne { errors, warnings } za vir lekcije. topicId je neobvezen (preveri obstoj teme).
const STOCK_PHRASES = [/\bV tej lekciji\b/, /\bse bomo naučili\b/, /\bPoglejmo si\b/, /\bKot vemo\b/, /\bKot vidimo\b/];

// Vsebina blokov ``` brez oznake jezika. Ograje se parijo po vrsti, zato zapiralna ograja bloka z oznako
// (```python … ```) ne odpre novega bloka.
export function untaggedFences(body) {
  const out = [];
  let open = null, lines = [];
  for (const line of body.split(/\r?\n/)) {
    const m = /^```(.*)$/.exec(line);
    if (open === null) {
      if (m) { open = m[1].trim(); lines = []; }
    } else if (m && !m[1].trim()) {
      if (!open) out.push(lines.join("\n"));
      open = null;
    } else lines.push(line);
  }
  return out;
}

export function checkLessonSource(src, topicId) {
  const errors = [];
  const warnings = [];
  const err = (m) => errors.push(m);
  const warn = (m) => warnings.push(m);

  if (topicId && !getTopic(topicId)) err(`tema ${topicId} ne obstaja v server/vsebina/curriculum-data.js`);
  const lesson = parseLesson(src);
  const { meta, sections, alternatives, checks } = lesson;

  // Stanja (j 2026-11-13): osnutek → preverjeno (račune sta preverila program in AI) → pregledano (pregledal človek).
  if (!meta.stanje) err("v glavi manjka »stanje: osnutek«, »stanje: preverjeno« ali »stanje: pregledano«");
  else if (!LESSON_STATES.includes(meta.stanje)) err(`stanje »${meta.stanje}« ni osnutek, preverjeno ali pregledano`);
  if (/opus|sonnet|haiku|fable|claude|gpt/i.test(meta.avtor || "")) err("v glavi ne navajaj imena modela, piši »avtor: AI«");
  // »pregledal:« je ime učitelja (človeka), ki je lekcijo pregledal; AI tu ni pregledovalec.
  // Meje besed po Unicode (\b je samo ASCII: »Ana Čaić« bi sicer veljala za AI).
  if (/(?<![\p{L}\p{N}])(ai|opus|sonnet|haiku|fable|claude|gpt|program)(?![\p{L}\p{N}])/iu.test(meta.pregledal || "")) err("»pregledal:« je samo za človeka; pregled AI je stanje »preverjeno«");
  if (meta.pregledal != null && !meta.pregledal) warn("polje »pregledal:« je prazno");
  // Strokovni pregled mora biti dokazan v glavi (N-03, server/vsebina/oznake-vsebine.js): ime učitelja in datum pregleda.
  if (meta.stanje === "pregledano" && !meta.pregledal) err("lekcija s stanjem »pregledano« mora imeti v glavi »pregledal: <ime učitelja>«");
  if (meta.stanje === "pregledano" && !veljavenDatumPregleda(meta.pregledano)) err("lekcija s stanjem »pregledano« mora imeti v glavi »pregledano: LLLL-MM-DD« (datum pregleda, ne v prihodnosti)");
  if (meta.pregledal && meta.stanje !== "pregledano") warn("lekcija ima »pregledal:«, stanje pa ni »pregledano«");

  for (const [re, name] of REQUIRED) if (!sections.some((s) => re.test(s.title))) err(`manjka razdelek »## ${name}«`);
  if (alternatives.length < 2) err(`premalo razdelkov »## Drugače: …« (${alternatives.length}, vsaj 2)`);

  // Fakultetna zgradba (j 2026-11-04, po primerjavi s preteklimi izpiti): razdelek »Za izpit« z
  // 2–3 izpitnimi nalogami, katerih »**Rešitev:**« je skrita za gumbom, »Uporaba v stroki« namesto šolskega »Iz vsakdanjega življenja«.
  // Opozorilo, ne napaka, dokler starejših fakultetnih lekcij ne predelamo.
  const uni = /^UNI-/.test(topicId || "");
  if (uni) {
    const exam = sections.find((s) => /^za izpit/i.test(s.title));
    if (!exam) warn("fakultetna lekcija: manjka razdelek »## Za izpit« (kaj moraš znati povedati + 2–3 izpitne naloge s skrito rešitvijo)");
    else {
      const tasks = exam.md.split(/^### +/m).slice(1);
      if (tasks.length < 2) warn(`»Za izpit«: potrebni sta vsaj 2 nalogi z naslovom »### Naloga …« (${tasks.length})`);
      const open = tasks.filter((t) => !/^\*\*Rešitev:\*\*/m.test(t)).length;
      if (open) warn(`»Za izpit«: ${open} nalog nima celotne rešitve za »**Rešitev:**« (v aplikaciji skrita za gumbom)`);
    }
    if (alternatives.some((a) => /vsakdanjega/i.test(a.title))) warn("fakultetna lekcija: namesto »Drugače: Iz vsakdanjega življenja« napiši »Drugače: Uporaba v stroki«");
  }

  // Maturitetna zgradba (j, 13. 11. 2026, točki C4 in C5): lekcija MAT-SS-* ima za »Povzetek« razdelek »## Za maturo«
  // z nalogami v obliki in točkovanju kataloga (»### Naloga …« z oznako pole in točkami, »**Rešitev:**«, ki je v aplikaciji
  // skrita za gumbom, in »**Točkovanje:**«) ter 2–3 »### Ustno vprašanje« z blokom »:::premisli« (vzorčni odgovor gre
  // tudi v »Vprašaj me«). Opozorilo, ne napaka, dokler razdelka nimajo vse lekcije.
  if (/^MAT-SS-/.test(topicId || "")) {
    const za = sections.find((s) => /^za maturo/i.test(s.title));
    if (!za) warn("maturitetna lekcija: manjka razdelek »## Za maturo« (naloge z oznako pole, točkami in skrito rešitvijo; 2–3 ustna vprašanja)");
    else {
      const parts = za.md.split(/^### +/m).slice(1);
      const tasks = parts.filter((t) => /^naloga/i.test(t));
      const oral = parts.filter((t) => /^ustno vprašanje/i.test(t));
      if (tasks.length < 2) warn(`»Za maturo«: potrebni sta vsaj 2 nalogi z naslovom »### Naloga …« (${tasks.length})`);
      for (const t of tasks) {
        const title = t.split("\n")[0].trim();
        if (!/pola 1 \(brez računala\)|pola 2 \(z računalom\)/.test(title)) warn(`»Za maturo«, »${title}«: v naslovu manjka »pola 1 (brez računala)« ali »pola 2 (z računalom)«`);
        if (!/\d\s+točk/.test(title)) warn(`»Za maturo«, »${title}«: v naslovu manjka število točk (npr. »6 točk«)`);
        if (!/^\*\*Rešitev:\*\*/m.test(t)) warn(`»Za maturo«, »${title}«: manjka celotna rešitev za »**Rešitev:**« (v aplikaciji skrita za gumbom)`);
        if (!/^\*\*Točkovanje:\*\*/m.test(t)) warn(`»Za maturo«, »${title}«: manjka vrstica »**Točkovanje:** …« (za kaj se dajejo točke)`);
      }
      if (oral.length < 2 || oral.length > 3) warn(`»Za maturo«: priporočena so 2–3 »### Ustno vprašanje …« (${oral.length})`);
      for (const t of oral) {
        if (!/^[ \t]*:::[ \t]*premisli[ \t]*\n[\s\S]*?\n[ \t]*---[ \t]*\n[\s\S]*?\n[ \t]*:::/m.test(t)) warn(`»Za maturo«, »${t.split("\n")[0].trim()}«: vprašanje in vzorčni odgovor zapiši v blok »:::premisli« (vprašanje, »---«, odgovor)`);
      }
    }
    // Kratka ponovitev na en zaslon telefona (j, 15. 11. 2026, točka C8): »## Ponovitev« pred »Za maturo« s tremi deli
    // »**Formule**« (vsaka z oznako, ali je na prilogi pole ali jo moraš znati na pamet), »**Postopek**« (koraki) in
    // »**Pazi na**« (natanko 3 najpogostejše napake). Opozorilo, ne napaka, dokler je nimajo vse lekcije.
    const pon = sections.find((s) => /^ponovitev/i.test(s.title));
    if (!pon) warn("maturitetna lekcija: manjka razdelek »## Ponovitev« (formule z oznako priloge, postopek, 3 napake; en zaslon telefona)");
    else {
      const part = (label) => (pon.md.split(new RegExp(`^\\*\\*${label}\\*\\*[ \\t]*$`, "m"))[1] || "").split(/^\*\*[^*\n]+\*\*[ \t]*$/m)[0];
      const items = (md, re) => md.replace(/\n[ \t]+(?![-\d])/g, " ").split("\n").filter((l) => re.test(l)); // samo alineje na vrhu, nadaljevalne vrstice združene
      for (const label of ["Formule", "Postopek", "Pazi na"]) if (!new RegExp(`^\\*\\*${label}\\*\\*[ \\t]*$`, "m").test(pon.md)) warn(`»Ponovitev«: manjka vrstica »**${label}**«`);
      const formule = items(part("Formule"), /^- /);
      if (!formule.length) warn("»Ponovitev«: pod »**Formule**« ni nobene alineje");
      for (const f of formule) if (!/\((priloga|priloga, višja raven|na pamet)\)[ .]*$/.test(f)) warn(`»Ponovitev«, formula »${f.trim().slice(2, 60)}«: na koncu manjka oznaka »(priloga)«, »(priloga, višja raven)« ali »(na pamet)«`);
      const koraki = items(part("Postopek"), /^\d+\. /);
      if (koraki.length < 2 || koraki.length > 6) warn(`»Ponovitev«: pod »**Postopek**« naj bo 2–6 oštevilčenih korakov (${koraki.length})`);
      const napake = items(part("Pazi na"), /^- /);
      if (napake.length !== 3) warn(`»Ponovitev«: pod »**Pazi na**« naj bodo natanko 3 napake (${napake.length})`);
      const w = pon.md.replace(/\$[^$]*\$/g, " ").split(/\s+/).filter(Boolean).length;
      if (w > 170) warn(`»Ponovitev« je predolga za en zaslon telefona (${w} besed brez formul, največ 170)`);
      const iPon = sections.indexOf(pon), iZa = sections.findIndex((s) => /^za maturo/i.test(s.title)), iPov = sections.findIndex((s) => /^povzetek/i.test(s.title));
      if ((iZa >= 0 && iPon > iZa) || (iPov >= 0 && iPon < iPov)) warn("»Ponovitev« naj stoji za »Povzetek« in pred »Za maturo«");
    }
  }

  // Rešeni primeri: vsak ### Primer ima Podatki, Iščemo in blok :::formula.
  const ex = sections.find((s) => /^rešen/i.test(s.title));
  if (ex) {
    const examples = ex.md.split(/^### +/m).slice(1);
    if (examples.length < 2) err(`v »Rešeni primeri« sta potrebna vsaj 2 primera z naslovom »### Primer …« (${examples.length})`);
    for (const e of examples) {
      const title = e.split("\n")[0].trim();
      if (!/\*\*Podatki:?\*\*/.test(e)) err(`primer »${title}«: manjka vrstica »**Podatki:** …« z vsemi podatki iz besedila`);
      if (!/\*\*Iščemo:?\*\*/.test(e)) err(`primer »${title}«: manjka vrstica »**Iščemo:** …«`);
      if (!/^[ \t]*:::[ \t]*formula[ \t]*$/m.test(e)) err(`primer »${title}«: manjka blok »:::formula … :::« s formulo ali pravilom`);
      if (!/\*\*Rešitev:?\*\*/.test(e)) warn(`primer »${title}«: ni oznake »**Rešitev:**«`);
    }
  }

  // Bloki s formulo morajo biti zaprti.
  const body = src.replace(/^---\n[\s\S]*?\n---\n?/, "");
  // Brez razdelkov »Za maturo« (naloge in ustna vprašanja) in »Ponovitev« (C8): za štetje besed in vmesnih vprašanj v razlagi.
  const bodyLesson = body.replace(/^## +(?:za maturo|ponovitev)\b[^\n]*\n[\s\S]*?(?=^## |(?![\s\S]))/gim, "");
  const stripped = expandFormulaBlocks(body, "plain");
  for (const e of drawingErrors(body)) err(e);
  // Slika iz znakov v bloku ``` brez oznake jezika je v aplikaciji in PDF videti kot surov izpis (j, 10. 11. 2026).
  const untagged = untaggedFences(body);
  const ascii = untagged.filter((b) => /[■●○▲▼│┌└├─═█▓▒░]|\|-{2,}|-{3,}\||<-{2,}|-{2,}>/.test(b)).length;
  if (ascii) warn(`Slike iz znakov v blokih (${ascii}): \`\`\` – zamenjaj jih z risbo »:::risba« (content/lessons/README.md, razdelek Risbe)`);
  // Blok ``` je samo za kodo in izpis ukazov, vedno z oznako jezika (README, Risbe); vsak drug blok brez oznake je
  // risba, tabela ali shema iz znakov, ki se izpiše kot surovo besedilo.
  if (untagged.length > ascii) warn(`Bloki \`\`\` brez oznake jezika (${untagged.length - ascii}): risbo zapiši z »:::risba«, preglednico kot tabelo Markdown, kodo z oznako jezika (\`\`\`python)`);
  if (/^[ \t]*:::/m.test(stripped)) err("nezaprt ali napačno zapisan blok »:::formula … :::« ali »:::premisli … :::« (vsak začetek in konec v svoji vrstici)");
  // Merila docs/kakovost.md §1: vmesna vprašanja v razlagi in razlaga vsakega napačnega odgovora.
  const thinks = bodyLesson.match(/^[ \t]*:::[ \t]*premisli[ \t]*$/gm) || [];
  if (thinks.length < 2) warn(`v razlagi sta priporočeni 2 vmesni vprašanji »:::premisli« (${thinks.length})`);
  const noWhy = checks.reduce((n, c) => n + (c.type ? 0 : c.options.filter((_, i) => i !== c.correct && !c.optionWhy?.[i]).length), 0);
  if (checks.length && noWhy) warn(`${noWhy} napačnih možnosti v »Preveri se« nima razlage »~ …«`);
  // §1.9: simulacija pod lekcijo (public/sim/katalog.js ali »demo:« v glavi) dobi vsaj en stavek, kaj naj učenec v njej poskusi.
  const sims = topicId && getTopic(topicId) ? simsFor(topicId, lesson) : [];
  if (sims.length && !/simulacij/i.test(bodyLesson)) {
    // Simulacija iz »demo:« ima splošen naslov »Interaktivni poskus«; raje imenujemo tisto iz kataloga.
    const t = (sims.find((d) => d.title !== "Interaktivni poskus") || sims[0]).title;
    warn(`pod lekcijo je simulacija »${t}«, besedilo pa ne pove, kaj naj učenec v njej naredi (docs/kakovost.md §1.9): dodaj stavek »V simulaciji spodaj (»${t}«) nastavi/poskusi … in opazuj …«`);
  }

  // Kviz (content/lessons/README.md, »Preveri se«): izbira – natanko en »+«, vsaj 3 možnosti, brez ponavljanja;
  // vpiši število – natanko en »= vrednost | toleranca«, »~ vrednost | zakaj«; razvrsti – 3 do 6 vrstic »1.« … po vrsti.
  // Risba »:::risba« sme stati v besedilu vprašanja (pred prvim odgovorom); drugi bloki »:::« (simboli) se preskočijo.
  const quizMd = body.split(/^## +/m).find((p) => /^preveri se/i.test(p)) || "";
  const qs = [];
  let block = null; // "risba" | "drugo" | null
  for (const raw of quizMd.split("\n").slice(1)) {
    const line = raw.trim();
    if (block) {
      if (line === ":::") block = null;
      continue;
    }
    if (!line) continue;
    const cur = qs[qs.length - 1];
    if (/^:::/.test(line)) {
      block = /^:::[ \t]*(?:risba|skica)\b/.test(line) ? "risba" : "drugo";
      if (block === "risba" && cur && (cur.opts.length || cur.eq.length || cur.items.length)) cur.late = true;
      continue;
    }
    if (line[0] === "?") qs.push({ q: line.slice(1).trim(), plus: 0, opts: [], eq: [], tilde: [], items: [], late: false });
    else if (!cur) continue;
    else if (line[0] === "+" || line[0] === "-") {
      if (line[0] === "+") cur.plus++;
      cur.opts.push(line.slice(1).trim().replace(/\s+/g, " ").toLowerCase());
    } else if (line[0] === "=") cur.eq.push(line.slice(1).trim());
    else if (line[0] === "~") {
      if (!cur.opts.length) cur.tilde.push(line.slice(1).trim());
    } else if (line[0] !== ">" && !cur.opts.length && !cur.eq.length && /^\d+\.\s/.test(line)) cur.items.push(line);
  }
  if (qs.length < 3) err(`v »Preveri se« so potrebna vsaj 3 vprašanja (${qs.length})`);
  qs.forEach((q, i) => {
    const n = i + 1;
    const kinds = [q.opts.length && "izbira (+/-)", q.eq.length && "število (=)", q.items.length && !q.opts.length && "razvrsti (1. 2. …)"].filter(Boolean);
    if (kinds.length > 1) return err(`vprašanje ${n}: mešane vrste odgovorov (${kinds.join(", ")}); vsako vprašanje ima eno vrsto`);
    if (q.late) err(`vprašanje ${n}: risba »:::risba« mora stati v besedilu vprašanja, pred prvim odgovorom`);
    if (q.eq.length) {
      if (q.eq.length !== 1) err(`vprašanje ${n}: natanko ena vrstica »= vrednost | toleranca« (zdaj ${q.eq.length})`);
      const a = parseAnswerLine(q.eq[0]);
      if (!a) err(`vprašanje ${n}: »= ${q.eq[0]}« ni število (zapis: »= 2,30«, »= 2,5 m/s | 0,1« ali pri zaokroženih podatkih »= 3,78 | 3,73 do 3,83«; decimalna vejica, brez $)`);
      for (const w of q.tilde) {
        const [v, ...why] = w.split("|");
        const x = parseAnswerLine(v);
        if (!x) err(`vprašanje ${n}: »~ ${w}« potrebuje obliko »~ napačna vrednost | zakaj« (vrednost kot število)`);
        else if (!why.join("|").trim()) err(`vprašanje ${n}: »~ ${v.trim()}« nima razlage za »|«`);
        else if (a && (Math.abs(x.value - a.value) <= a.tol || (a.range && x.value >= a.range[0] && x.value <= a.range[1]))) err(`vprašanje ${n}: napačna vrednost »~ ${v.trim()}« je znotraj tolerance ali razpona pravilnega odgovora`);
      }
      return;
    }
    if (q.items.length && !q.opts.length) {
      if (q.items.length < 3 || q.items.length > 6) err(`vprašanje ${n}: razvrsti potrebuje 3 do 6 elementov (zdaj ${q.items.length})`);
      q.items.forEach((it, k) => {
        if (Number(/^(\d+)\./.exec(it)[1]) !== k + 1) err(`vprašanje ${n}: elementi razvrščanja so oštevilčeni po vrsti 1., 2., 3. … (»${it.slice(0, 30)}«)`);
      });
      const texts = q.items.map((it) => it.replace(/^\d+\.\s*/, "").replace(/\s+/g, " ").toLowerCase());
      if (new Set(texts).size !== texts.length) err(`vprašanje ${n}: elementi razvrščanja se ponavljajo`);
      if (texts.some((x) => !x)) err(`vprašanje ${n}: prazen element razvrščanja`);
      if (q.tilde.length) err(`vprašanje ${n}: vrstice »~« pri razvrščanju niso mogoče (razlago napiši v »>«)`);
      return;
    }
    if (q.plus !== 1) err(`vprašanje ${n}: natanko en pravilen odgovor »+« (zdaj ${q.plus})`);
    if (q.opts.length < 3) err(`vprašanje ${n}: vsaj 3 možnosti (zdaj ${q.opts.length})`);
    if (new Set(q.opts).size !== q.opts.length) err(`vprašanje ${n}: možnosti se ponavljajo`);
    if (q.opts.some((o) => !o)) err(`vprašanje ${n}: prazna možnost`);
  });
  if (checks.length !== qs.length) err("nekaterih vprašanj v »Preveri se« ni mogoče prebrati (oblika ? - + = 1. ~ >)");

  // LaTeX: vsaka formula se mora izrisati, $ v vrstici v parih.
  const lines = body.split("\n");
  lines.forEach((line, i) => {
    const n = (line.replace(/\\\$/g, "").match(/\$/g) || []).length;
    if (n % 2) err(`vrstica ${i + 1}: liho število znakov $ (${n})`);
  });
  const texs = [];
  body.replace(/\$\$([\s\S]+?)\$\$/g, (_, t) => (texs.push([t, true]), ""));
  body.replace(/\$\$[\s\S]+?\$\$/g, "").replace(/(^|[^\\$])\$([^$\n]+?)\$/g, (_, p, t) => (texs.push([t, false]), ""));
  for (const [tex, display] of texs) {
    const napaka = napakaIzraza(tex, { blok: display, katex });
    if (napaka) err(`formula se ne izriše: $${tex.slice(0, 60)}$ (${napaka.slice(0, 80)})`);
  }
  // Računi: čisto številske korake preračuna sam (docs/kakovost.md §1.1); razlika nad 2 % je napaka, manjša opozorilo.
  const calc = checkArithmetic(body);
  const fmOffset = src.split("\n").length - body.split("\n").length; // vrstice glave
  for (const m of calc.mismatches) {
    (m.rel > 0.02 ? err : warn)(`vrstica ${m.line + fmOffset}: račun se ne ujema: $${m.tex}$ (${m.left} ≠ ${m.right})`);
  }
  // Enačbe z neznankami (identitete, :::simboli, odgovori kviza): naključna števila v vse strani (j, 1. 11. 2026).
  const ids = checkIdentities(body);
  for (const m of ids.mismatches) err(`vrstica ${m.line + fmOffset}: enakost ne velja za vse vrednosti: $${m.tex}$ (${m.left} ≠ ${m.right}); če je to enačba ali pogoj, to napiši v isti vrstici (»enačba«, »če je …«)`);
  checkSymbols(body, err, warn);
  // Naštevanje z decimalno vejico ločimo s podpičjem: »1,5; 2 ali 2,99«, »(1,5; 2)« (j, 6. 11. 2026).
  for (const h of najdiNastevanja(body)) err(`vrstica ${h.line + fmOffset}: naštevanje z decimalnim številom loči s podpičjem: »${h.after.trim()}« namesto »${h.before.trim()}« (node scripts/vsebina/nastevanje.js --popravi)`);
  if (/\bPhET\b/.test(body)) err("v besedilu ne omenjaj PhET; napiši »interaktivna simulacija spodaj«");
  if (/\.{3}\s*$/m.test(body.replace(/\$[^$]*\$/g, ""))) warn("vrstica se konča s »...« (nedokončano besedilo?)");

  // Vrstice risb (:::risba) niso besedilo lekcije.
  // Razdelka »Za maturo« (naloge in rešitve) ne štejemo: meja velja za razlago, kot pri »Za izpit« ima lekcija nalog več.
  const words = bodyLesson.replace(SYMBOLS_BLOCK_RE, "").replace(DRAW_RE, " ").replace(/\$[^$]*\$/g, " ").split(/\s+/).filter(Boolean).length;
  // Šablonski stavki naredijo lekcije enolične (j, 29. 10. 2026: lekcije ne smejo biti monotone).
  const stock = STOCK_PHRASES.filter((re) => re.test(body)).map((re) => `»${re.source.replace(/\\b|\\s\+/g, " ").trim()}«`);
  if (stock.length) warn(`šablonski stavek ${stock.join(", ")}: začni s situacijo, vprašanjem ali poskusom`);
  const goal = /^UNI-/.test(topicId || "") ? "1800–3000" : "1300–2300"; // fakultetne imajo še »Za izpit«
  if (words < 800) warn(`lekcija je kratka (${words} besed, cilj ${goal})`);
  if (words > (goal === "1300–2300" ? 2800 : 3500)) warn(`lekcija je dolga (${words} besed, cilj ${goal})`);
  return { errors, warnings, words, examples: ex ? ex.md.split(/^### +/m).length - 1 : 0, questions: qs.length, calcChecked: calc.checked, identitiesChecked: ids.checked };
}

// Oznake lekcije (:::simboli, content/lessons/README.md): vsaka vrstica se razbere in izriše,
// vsaka oznaka iz izpostavljenih formul ($$…$$ in :::formula) ima svojo vrstico.
const DISPLAY_FORMULA_RE = /^[ \t]*:::[ \t]*formula[ \t]*\n([\s\S]*?)\n[ \t]*:::[ \t]*$/gm;
const ALWAYS_KNOWN = new Set(["π"]);
export function checkSymbols(body, err, warn) {
  // Blok pred zadnjim velja samo v svojem podrazdelku ### (parseLesson): tam mora stati, biti edini in pokriti njegove formule.
  const obseg = [...body.matchAll(SYMBOLS_BLOCK_RE)].map((m) => podrazdelek(body.slice(0, m.index)));
  if (obseg.length > 1 && obseg.at(-1)) warn("manjka blok »:::simboli« za vso lekcijo: zadnji blok stoji v podrazdelku ###, velja pa povsod");
  const mesta = obseg.slice(0, -1);
  if (mesta.some((o) => !o)) warn("več blokov »:::simboli«; blok za eno nalogo stoji v njenem podrazdelku ###, drugi so združeni v enega na koncu lekcije");
  const kje = mesta.filter(Boolean).map((o) => `${o.r}|${o.h}`);
  if (new Set(kje).size < kje.length) warn("podrazdelek ### ima več blokov »:::simboli« ali pa se njegov naslov ponovi");
  const deli = body.split(/^(?=###? )/m);
  const zadnji = deli.findLastIndex((d) => d.match(SYMBOLS_BLOCK_RE));
  const obsegi = deli.filter((d, i) => i !== zadnji && d.startsWith("### ") && d.match(SYMBOLS_BLOCK_RE));
  for (const d of obsegi) checkSymbolsScope(d, err, (w) => warn(`${d.split("\n", 1)[0].slice(4, 40)}: ${w}`));
  checkSymbolsScope(obsegi.length ? deli.filter((d) => !obsegi.includes(d)).join("") : body, err, warn);
}
function checkSymbolsScope(body, err, warn) {
  const blocks = [...body.matchAll(SYMBOLS_BLOCK_RE)];
  const keys = new Set();
  for (const [, block] of blocks) {
    const { list, errors } = parseSymbolsBlock(block);
    for (const e of errors) err(`:::simboli: ${e}`);
    for (const g of list) {
      for (const [what, tex] of [["oznaka", g.tex.join(", ")], ["zveza", g.r], ["enota", g.u && !/^(–|-|—|1|brez)$/.test(g.u) ? `\\mathrm{${g.u}}` : ""]]) {
        if (!tex) continue;
        const napaka = napakaIzraza(tex, { katex });
        if (napaka) err(`:::simboli: ${what} »${tex.slice(0, 40)}« se ne izriše (${napaka.slice(0, 60)})`);
      }
      if (/\\[a-zA-Z]|[_^]\{/.test(`${g.n} ${g.note}`.replace(/\$[^$]*\$/g, ""))) warn(`:::simboli: ime ali opomba pri »${g.tex.join(", ")}« ima TeX brez $…$ (na kartici bi se izpisal surov)`);
      g.keys.forEach((k) => keys.add(k));
    }
  }
  const text = body.replace(SYMBOLS_BLOCK_RE, "");
  const display = [];
  text.replace(/\$\$([\s\S]+?)\$\$/g, (_, t) => (display.push(t), ""));
  text.replace(DISPLAY_FORMULA_RE, (_, f) => (f.replace(/\$\$?([^$]+?)\$\$?/g, (__, t) => (display.push(t), "")), ""));
  const used = new Set();
  const missing = new Set();
  const inner = (k) => /^\w+\((.+)\)/.exec(k)?.[1]; // bar(x) → x
  const covered = (k) => covered1(k) || covered1(k.replace(/'/g, "")); // v'_1 brez lastne vrstice = pomen v
  const covered1 = (k) => keys.has(k) || keys.has(k.split("_")[0]) || (k[0] === "Δ" && keys.has(k.slice(1).split("_")[0])) || keys.has(inner(k));
  for (const tex of display) {
    for (const [k] of symbolsIn(tex, "@*")) if (!covered(k) && !ALWAYS_KNOWN.has(k)) missing.add(k);
  }
  const all = [];
  text.replace(/\$\$?([^$]+?)\$\$?/g, (_, t) => (all.push(t), ""));
  for (const tex of all) for (const [k] of symbolsIn(tex, "@*")) { used.add(k); used.add(k.split("_")[0]); if (k[0] === "Δ") used.add(k.slice(1).split("_")[0]); if (inner(k)) used.add(inner(k)).add(k.replace(/^\w+\((.+?)\)/, "$1")); }
  if (missing.size) {
    const list = [...missing];
    warn(`${list.length} oznak v formulah nima vrstice v »:::simboli«: ${list.slice(0, 12).join(", ")}${list.length > 12 ? " …" : ""}`);
  }
  const rawUsed = (k) => { // \mathrm{SE}, \mathrm{pH}, \mathrm{p}K_a
    const b = k.replace(/^Δ/, "").split("_")[0];
    return text.includes(`{${b}}`) || (b.length > 1 && text.includes(`{${b.slice(0, -1)}}${b.slice(-1)}`));
  };
  const unused = [...keys].filter((k) => !used.has(k) && !rawUsed(k));
  if (unused.length) warn(`:::simboli: oznake ${unused.slice(0, 8).join(", ")} ni v nobeni formuli lekcije`);
}

// Pomen črke iz drugega predmeta (c = »hitrost svetlobe« v matematiki, j 1. 11. 2026): ime vrstice je
// enako pomenu iste črke v slovarju drugega predmeta, v slovarju lastnega predmeta pa ga ni.
// Samo za liste s formulami: v lekciji je t = »čas« pri besedilni nalogi iz matematike pravilen.
const normName = (x) => String(x || "").toLowerCase().replace(/\(.*?\)/g, "").replace(/\s+/g, " ").trim();
export function foreignMeanings(list, subject) {
  const own = new Set(SUBJECT_TABLES[subject] || [subject]);
  const out = [];
  for (const g of list) {
    for (const k of g.keys) {
      const name = normName(g.n);
      const names = (tb) => [].concat(SYMBOLS[tb]?.[k] || []).map((e) => normName(e.n));
      if ([...own].some((tb) => names(tb).includes(name))) continue;
      const other = Object.keys(SYMBOLS).find((tb) => !own.has(tb) && names(tb).includes(name));
      if (other) out.push(`»${k}« je »${g.n}«, kar je pomen iz predmeta ${other}, ne ${subject}`);
    }
  }
  return out;
}

// List s formulami (content/formulas/<PREDMET>-<STOPNJA>.md): vsak razdelek »## …« ima svoj blok
// :::simboli in v njem vrstico za vsako črko iz formul razdelka, s pomenom iz tega predmeta.
export function checkFormulaSheet(raw, subject) {
  const problems = [];
  for (const part of String(raw).split(/^(?=## )/m)) {
    const title = /^## +(.+)/.exec(part)?.[1]?.trim() || "(uvod)";
    const blocks = [...part.matchAll(SYMBOLS_BLOCK_RE)];
    const text = part.replace(SYMBOLS_BLOCK_RE, "");
    const formulas = [];
    text.replace(/\$\$?([^$]+?)\$\$?/g, (_, t) => (formulas.push(t), ""));
    if (!formulas.length) continue;
    if (blocks.length !== 1) { problems.push(`${title}: ${blocks.length ? "več blokov" : "ni bloka"} »:::simboli«`); if (!blocks.length) continue; }
    const { list, errors } = parseSymbolsBlock(blocks[0][1]);
    errors.forEach((e) => problems.push(`${title}: ${e}`));
    const keys = new Set(list.flatMap((g) => g.keys));
    const inner = (k) => /^\w+\((.+)\)/.exec(k)?.[1];
    const has = (k) => keys.has(k) || keys.has(k.replace(/'/g, "")) || keys.has(k.split("_")[0]) || (k[0] === "Δ" && keys.has(k.slice(1).split("_")[0])) || keys.has(inner(k));
    const missing = new Set();
    for (const f of formulas) for (const [k] of symbolsIn(f, "@*")) if (!has(k) && !ALWAYS_KNOWN.has(k)) missing.add(k);
    if (missing.size) problems.push(`${title}: brez vrstice: ${[...missing].join(", ")}`);
    // Fizika in kemija si pomene delita (T, Q, c); tuj pomen je napaka le na listu iz matematike.
    if (subject === "MAT") foreignMeanings(list, subject).forEach((f) => problems.push(`${title}: ${f}`));
  }
  return problems;
}
