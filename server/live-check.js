// Sprotno preverjanje odgovorov inštruktorja (j, 2026-10-30: »kako vemo, da Haiku najprej ne da napačnega
// rezultata?« in »vgradi preverjanje s kodo povsod, kjer gre, in model, če je potrebno«).
//   1. Pred klicem: če učenčevo sporočilo vsebuje nalogo, ki jo zna rešiti naš preverjeni reševalnik
//      (public/scan/solvecore.js), dobi model v trenutni potezi skrito opombo s pravilnim rezultatom.
//   2. Po odgovoru: koda preračuna vsak številski račun (server/lesson-math.js) in končne vrednosti
//      neznank (public/scan/verify.js). Ob neujemanju en kratek »Popravek:« istega modela.
//   3. Model (Sonnet) pregleda, kjer je tveganje večje (tekmovanja, fakulteta, »Razloži podrobneje«), in pri SŠ
//      odgovor z dodatno vajo ali z okvirjem »Zapomni si« v rešeni nalogi (2026-11-11), samo Haikujeve odgovore,
//      z dnevno mejo (šolski del posebej), mejo na učenca in rokom.
//   4. Sodba o učenčevem koraku (j, 2026-11-01: »naj se nikoli ne zgodi«, da inštruktor potrdi napačen ali
//      zavrne pravilen odgovor): ko učenec pošlje rezultat ali trditev, odgovor ni pretakan, dokler sodbe
//      ne preveri koda (rešitev naloge iz prvega sporočila) ali model (Sonnet). Ob napačni sodbi inštruktor
//      odgovori še enkrat s skrito ugotovitvijo preverjevalca.
// Vse izklopi EVKLID_LIVE_CHECK=0. Stroški: docs/stroski-ai.md, kakovost: docs/kakovost.md.
import "./env.js";
import { solve, texToText, prep, mesanaStevila } from "../public/scan/solvecore.js";
import { joinThousands, digitGap, parse, compile, calcText } from "../public/graph/math.js";
import { sodbaResitve, zaokrozitev, sodbaPribliznih } from "./preverjanje/zaokrozitev.js";
import { verifyAi } from "../public/scan/verify.js";
import { checkArithmetic } from "./lesson-math.js";
import { diagnose } from "./practice/check.js";
import { askModel, checkerUser, SYSTEM as CHECKER_SYSTEM } from "./instruktor/verify.js";
import { MODEL_MID, addUsage } from "./instruktor/claude.js";
import { SKIP_LINE, notClaimAt, TEX_SHORT, EXERCISE_RE, hasExercise, calcFact, plainToTex, numTex, ambiguousCalc, noteAmbiguousCalc, noteLine, valueTex, OTHER_SYSTEM, LABELLED_REPLY, presentedAsResult, lastFormula, segmentOf, statesNumber, prevLine, wordAfter } from "./preverjanje/besedilo-trditev.js";
export { SKIP_LINE, notClaimAt, TEX_SHORT, hasExercise };

export const liveCheckOn = () => process.env.EVKLID_LIVE_CHECK !== "0";
// Največ toliko USD na dan za pregled z modelom (vrsta »preverjanje«); negativno = brez meje.
export const LIVE_CHECK_DAILY_USD = () => {
  const raw = process.env.EVKLID_LIVE_CHECK_DAILY_USD;
  const v = Number(raw === undefined || raw === "" ? 0.3 : raw);
  return Number.isFinite(v) ? v : 0.3;
};

// Oznaka skrite opombe; preizkusni način (server/claude.js) jo pri izbiri odgovora prezre.
export const NOTE_TAG = "preverjen_racun";

// ---------------------------------------------------------------------------
// 1. Rešitev vnaprej

// Uvodne besede pred nalogo (»Reši enačbo …«, »Koliko je …«); karkoli drugega pomeni besedilno nalogo.
const LEAD = new Set(
  "prosim pomagaj mi pri reši rešite rešiti izračunaj izračunajte izračunati poenostavi koliko je kaj odvajaj odvajajte odvod odvoda funkcije funkcija funkcijo enačbo enačba enačbi enačb sistem sistema izraz izraza vrednost določi poišči solve calculate compute evaluate find what is the equation system of equations derivative differentiate"
    .split(" "),
);
const DERIV_WORD = /^(odvajaj|odvajajte|odvod|odvoda|derivative|differentiate)$/i;
// Beseda, ki pove, da je sporočilo nova naloga (ne učenčev korak, npr. »2x = 12« med vodenjem).
// Glagol naloge (AUDIT-124: uvodni stavek): samostalnik »odvod« ali »koliko« sam ne zadošča.
const TASK_VERB = /^(reši|rešite|izračunaj|izračunajte|poenostavi|odvajaj|odvajajte|določi|poišči|solve|calculate|compute|evaluate|find|differentiate|simplify)$/i;
const TASK_WORD = /^(prosim|pomagaj|reši|rešite|rešiti|izračunaj|izračunajte|izračunati|poenostavi|koliko|kaj|odvajaj|odvajajte|odvod|odvoda|določi|poišči|solve|calculate|compute|evaluate|find|what|derivative|differentiate)$/i;
const FUNCS = /\b(sin|cos|tan|cot|ln|log|exp|sqrt)\b/g;
const KEYS = {
  "scan.a.noReal": "no real solution",
  "scan.a.none": "no solution",
  "scan.a.all": "every real number is a solution",
  "scan.a.sysMany": "infinitely many solutions",
};
const MAX_PROBLEMS = 2;

function stripLead(text) {
  let s = String(text).trim();
  let deriv = false;
  let task = false;
  for (let i = 0; i < 8; i++) {
    const m = /^([\p{L}]+)[\s:,]*/u.exec(s);
    if (!m || !LEAD.has(m[1].toLowerCase())) break;
    if (DERIV_WORD.test(m[1])) deriv = true;
    if (TASK_WORD.test(m[1])) task = true;
    s = s.slice(m[0].length);
  }
  return { rest: s.replace(/[\s?!.]+$/, "").trim(), deriv, task };
}

// Samo čist matematični zapis: števila, ena črka za spremenljivko, operatorji, znane funkcije.
function mathOnly(c) {
  if (c.length < 3 || c.length > 160) return false;
  if (/[<>≤≥≠]/.test(c)) return false;
  if (!/^[\p{L}\d\s+\-*/^().,=·×÷:√;\n]+$/u.test(c)) return false;
  return !/\p{L}{2,}/u.test(c.replace(/^\s*d\/d[a-z]\s*/i, "").replace(FUNCS, ""));
}

const opsCount = (c) => (c.replace(/^\s*[-+]/, "").match(/[+\-*/^·×÷:]/g) || []).length;
// Že rešena oblika (»x = 5«, »-3 = y«) ni naloga: tako bi »potrdili« učenčev odgovor.
// Mešano število po mesanaStevila (»x = 2 1/2« → »x = (2+1/2)«, TeX »(2+((1)/(2)))«) je tudi število (AUDIT-105).
const SOLVED_NUM = String.raw`[-+]?\s*(?:[\d.,]+|\(\d+\+\(*\d+\)*\/\(*\d+\)*\))`;
const SOLVED = new RegExp(`^\\s*[a-z]\\s*=\\s*${SOLVED_NUM}\\s*$|^\\s*${SOLVED_NUM}\\s*=\\s*[a-z]\\s*$`, "i");
const solvedForm = (c) => SOLVED.test(c);

function answerText(r, type) {
  const a = r.answer || {};
  if (a.key) return KEYS[a.key] || null;
  if (!a.tex) return null;
  // Pri sistemu je »approx« le zapis para (x, y), ne približek.
  const approx = a.approx && (type === "arith" || a.approx.includes("\\approx")) ? a.approx.replace(/^\s*=\s*/, "") : null;
  return approx ? `${a.tex} (${type === "arith" ? "= " : ""}${approx})` : a.tex;
}

// ask: vse sporočilo je le beseda naloge in ta zapis (»Izračunaj $7 \cdot 8$.«, »Koliko je 81 % od 300?«). Le tedaj šteje
// tudi račun z eno samo operacijo ali odstotek (AUDIT-069): v besedilni nalogi (»Koliko je $\frac{3}{4}$ od 200?«,
// »ostanek pri deljenju $17 : 5$«) je tak zapis le del naloge in opomba bi navedla napačen »točen rezultat«; učenčev
// gol odgovor (»1/2«, »20 %«, »3 + 5«) pa ostane odgovor, ne nova naloga (looksLikeTask kot na main).
function trySolve(cand, deriv, ask = false) {
  // »1 000« je tisoč; presledek med števkami, ki ni zapis tisočic (»12 34«), ni jasen: raje nič kot napačen »preverjen« rezultat
  let c = joinThousands(cand.replace(/\s+in\s+(?=[^=]*=)/g, "; ").trim());
  if (digitGap(c)) return null;
  // »2x = 1.000«: v Sloveniji je to tisoč, razčlenjevalnik pa bi bral 1,0 – dvoumno, zato brez »preverjenega« rezultata
  if (/(?<![\d.,])[1-9]\d{0,2}(?:\.\d{3})+(?![\d,.])/.test(c)) return null;
  // »Odvajaj f(x) = e^{3x}«: odvaja se desna stran (AUDIT-063)
  // Ime funkcije (»g(x) = …«) šteje pri primerjavi odvoda: »g'(x)« drugje je pomožna funkcija (pregled prevzema).
  let fname = null;
  if (deriv) {
    const fm = /^\s*(?:([a-zA-Z])\s*\(\s*x\s*\)|(y))\s*=(?!=)\s*/.exec(c);
    if (fm) fname = fm[1] || fm[2];
    c = c.slice(fm ? fm[0].length : 0).replace(/\{/g, "(").replace(/\}/g, ")");
  }
  // »81 % od 300«: odstotek od števila (AUDIT-069), le v nalogi »Izračunaj …«. Drugi »%« ne (pregled prevzema 3:
  // »100 % - 35 %« je 65 %, ne 13/20).
  const pct = ask && /\d\s*%\s*(?:od|of)\s/iu.test(c);
  if (pct) c = c.replace(/(\d+(?:[.,]\d+)?)\s*%\s*(?:od|of)\s+(\d+(?:[.,]\d+)?)/giu, "($1/100*$2)");
  if (!mathOnly(c)) return null;
  if (/^\s*d\/d[a-z]/i.test(c)) deriv = true;
  const hasEq = c.includes("=");
  if (hasEq && deriv) return null;
  // Tudi račun z eno samo operacijo (»7 · 8«, AUDIT-069): rezultat je potem mogoče primerjati z odgovorom.
  if (!hasEq && !deriv && (/\p{L}/u.test(c.replace(FUNCS, "")) || opsCount(c) < (ask ? 1 : 2))) return null;
  if (hasEq && (solvedForm(c) || opsCount(c.replace(/=/g, " ")) + (/\d\s*[a-z(]/i.test(c) ? 1 : 0) < 1)) return null;
  let r;
  try {
    r = solve(c, deriv ? { goal: "derivative" } : {});
  } catch {
    return null;
  }
  // približek s kalkulatorjem (sin 15, ln 2) ni »točno preverjen« rezultat, kot ga opomba obljublja
  if (!r?.ok || r.verified !== true || r.numeric) return null;
  const type = r.type === "system" ? "system" : r.type === "equation" ? "equation" : r.type === "arith" ? "arith" : deriv && r.goal === "derivative" ? "derivative" : null;
  if (!type || (hasEq && type !== "equation" && type !== "system") || (!hasEq && type !== "arith" && type !== "derivative")) return null;
  const ans = answerText(r, type);
  if (!ans) return null;
  // narrow: naloga, ki je main ne bi prepoznal (ena operacija, »% od«): sodba učenčevega koraka (claimNote) je ne
  // uporabi, ker bi njeno ohlapno zaokroževanje »3,4« za 10/3 štelo za pravilno (pregled prevzema 3).
  const narrow = type === "arith" && (pct || opsCount(c) < 2);
  return { type, problem: c, problemTex: r.problemTex, answer: ans, answerTex: r.answer.tex, ...(type === "derivative" ? { fname } : {}), ...(narrow ? { narrow } : {}) };
}

// Sporočilo je videti kot nova naloga (beseda naloge ali rešljiv zapis): učenčev rezultat po njem
// se ne sme soditi proti starejši nalogi.
export const looksLikeTask = (text) => stripLead(text).task || !!presolve(text, { first: true });

/**
 * Naloge iz učenčevega sporočila, ki jih reševalnik reši in preveri. Ob dvomu nič.
 * first: prvo sporočilo pogovora. Pozneje samo z besedo naloge (»Reši …«, »Izračunaj …«): med vodenjem je
 * »2x = 12« učenčev korak (morda napačen), ne naloga, in opomba bi ga »potrdila«.
 * narrow: false vrne le naloge, ki jih bere tudi main (brez ene same operacije in »% od«), za sodbo učenčevega koraka:
 * njeno ohlapno zaokroževanje bi »3,4« pri 10/3 štelo za pravilno (pregled prevzema 3, AUDIT-069).
 * @returns {{ problems: Array<{type, problem, problemTex, answer, answerTex}>, note: string } | null}
 */
// »\frac14«, »\frac12 x«, »\sqrt4« brez oklepajev: texToText jih bere narobe, zato koda o njih ne sodi.
export function presolve(text, { first = true, narrow = true } = {}) {
  // »x + 1\frac{1}{2} = 4«, »x + 2 1/2 = 4«: mešano število v nalogi je vsota, ne zmnožek (AUDIT-105)
  // AUDIT-155: tipka »−« Evklidove tipkovnice v Inštruktorju vpiše U+2212; mathOnly in opsCount poznata le »-«, zato bi
  // vsaka naloga z minusom (»Reši x^6 = −64«) ostala brez preverjenega rezultata in sodbe koraka.
  const src = mesanaStevila(String(text || "").replace(/−/g, "-"));
  if (!src.trim() || src.length > 600) return null;
  if (!first && !stripLead(src).task) return null;
  const problems = [];
  // »\frac14«, »\sqrt4« brez oklepajev texToText bere narobe (»14«): tak zapis ni naloga (pregled prevzema 3)
  const segs = [...src.matchAll(/\$\$([\s\S]+?)\$\$|\$([^$\n]+?)\$/g)].map((m) => (TEX_SHORT.test(m[1] ?? m[2]) ? "?" : texToText(m[1] ?? m[2])));
  if (segs.length) {
    let { deriv, task } = stripLead(src);
    // AUDIT-124: uvodni stavek (»Pomagaj mi pri tej nalogi, rada bi jo rešila sama.\n\nIzračunaj odvod …«): besede
    // naloge so na začetku stavka z zapisom, ne sporočila. Sporočilo zato ni »samo naloga« (whole ostane false).
    const sent = src.split(/\n\s*\n|(?<=[.!?])\s+(?=\p{Lu})/u).find((x) => x.includes("$"));
    // Le stavek »<besede naloge> $zapis$«: en zapis takoj za besedami naloge. »Odvod mi je prišel $6x + 2$« ali
    // »Odvod $a$ je $b$« je učenčev rezultat, ne naloga (pregled #1269).
    // Strožje (ponovni pregled #1269): pred zapisom glagol naloge (»Odvod $3x^2 + 2$ sem dobil« ni naloga), za njim le
    // ločilo, in reši se samo ta zapis (»Odvajaj $x^4$. Dobil sem $4x^3$.«: drugi zapis je učenčev rezultat).
    let only = null;
    if (sent && sent.trim() !== src.trim() && (sent.match(/\$+[^$]+\$+/g) || []).length === 1) {
      const l = stripLead(sent);
      const lead = sent.slice(0, sent.indexOf("$")).match(/\p{L}+/gu) || [];
      const m = /^(\$\$?)([^$]+)\1[\s.?!:,]*$/.exec(l.rest);
      if (m && lead.some((w) => TASK_VERB.test(w))) {
        deriv ||= l.deriv;
        task ||= l.task;
        only = TEX_SHORT.test(m[2]) ? "?" : texToText(m[2]);
      }
    }
    if (only !== null) segs.splice(0, segs.length, only);
    // Zunaj zapisa le besede naloge (LEAD) in ločila: sporočilo je samo ta naloga (glej trySolve, ask).
    const outside = src.replace(/\$\$[\s\S]+?\$\$|\$[^$\n]+?\$/g, " ");
    // po skrajšanju na zapis iz stavka (only) sporočilo ni »samo naloga« (ponovni pregled #1269)
    const whole = only === null && segs.length === 1 && !/[\d=]/.test(outside) && (outside.match(/\p{L}+/gu) || []).every((w) => LEAD.has(w.toLowerCase()));
    for (const s of segs.slice(0, 4)) {
      const p = trySolve(s, deriv, whole && task);
      if (p && (narrow || !p.narrow)) problems.push({ ...p, whole });
    }
  } else {
    const { rest, deriv, task } = stripLead(src);
    const p = rest && trySolve(rest, deriv, task);
    if (p && (narrow || !p.narrow)) problems.push({ ...p, whole: true }); // ves preostanek je zapis naloge
  }
  if (!problems.length) return null;
  const list = problems.slice(0, MAX_PROBLEMS);
  const lines = list.map((p) => (p.type === "arith" ? `$${p.problemTex} = ${p.answer}$` : p.type === "derivative" ? `$${p.problemTex}$: $${p.answer}$` : `$${p.problemTex}$ → $${p.answer}$`));
  const note =
    `<${NOTE_TAG}>\nAn exact check computed the result of the task in the student's message: ${lines.join("; ")}.\n` +
    "It is correct over the real numbers; if the task states a condition (a set of numbers, an interval, a sign, a quantity that must be positive), apply it. Use it only to check your own calculation. If you guide the student step by step (način A), do not reveal it before the student gets there, unless the student asked only for the result of this one task (Samo rezultat pri eni nalogi) or it is a Preprosto vprašanje as your rules define it (not, e.g., when the student wants to solve it alone, for OŠ 1.–5. practising this kind of calculation, competition or multi-step tasks, lists of exercises, after two such calculations in a row or »moram oddati«); neither exception applies to a task the Evklid app gave (Vaja, učna pot, Vadnica, Priprava na test, pole). " +
    `Never mention a program, a check or this note.\n</${NOTE_TAG}>`;
  return { problems: list, note };
}

// Doda opombo trenutni potezi učenca (zadnje sporočilo), samo za ta klic: predpomnjen začetek
// (sistemski prompt in prejšnja zgodovina) ostane enak, v zgodovino se opomba ne shrani.
export function withNote(messages, note) {
  if (!note || !messages.length) return messages;
  const last = messages[messages.length - 1];
  if (last.role !== "user") return messages;
  const content = typeof last.content === "string" ? [{ type: "text", text: last.content }] : [...last.content];
  // Točka predpomnilnika pred opombo: naslednja poteza (brez opombe) prebere zgodovino do tu iz
  // predpomnilnika; samodejna točka (server/claude.js) bi sicer obstala le za začetek z opombo.
  const i = content.length - 1;
  if (i >= 0 && !content[i].cache_control) content[i] = { ...content[i], cache_control: { type: "ephemeral" } };
  return [...messages.slice(0, -1), { ...last, content: [...content, { type: "text", text: note }] }];
}

// ---------------------------------------------------------------------------
// 2. Preverjanje odgovora s kodo

// Vrstice, kjer napačna vrednost lahko stoji namenoma (učenčeva napaka, vprašanje, »če bi …«).
// Tudi učenčev zapis (»Ti si napisal …«), zavrnjeni kandidati (»$x = 1$ odpade«) in poskusi.

// Računi in končne vrednosti (AUDIT-066, pregled prevzema 3): vrstica se preskoči kot na main (SKIP_LINE: vprašanje,
// »če«, »ali«, »bi«, učenčev zapis …). Izjema za račune za »če« je odstranjena: »Če zanemarimo predznak, dobimo
// $(-2)^3 = 8$« je namerno napačen zapis.

// Zadnja navedena vrednost vsake neznanke (»$x = 4$«, »$x_1 = \frac{1}{2}$«, »$x = \frac{8}{2} = 4$«).
// Vrednost, ki jo je napisal tudi učenec, se preverja (pregled prevzema, P1): »Da, $x = 5$ je pravilno« ob učenčevem
// napačnem »x = 5« je prav napaka, ki jo mora koda ujeti; citat z zavrnitvijo ujame SKIP_LINE (»napisal«, »tvoj«).
export function statedValues(answer, vars) {
  const out = new Map();
  for (const e of statedEntries(answer, vars)) out.set(e.key, e);
  return out;
}

// Vse navedene vrednosti (»all«: tudi v vrsticah, ki jih koda ne sodi, in »$x = \pm 3$« kot dve vrednosti), z vrstico
// in zapisom vrednosti za opombo brez modela.
function* statedEntries(answer, vars, all = false) {
  for (const [lineIdx, line] of String(answer).split("\n").entries()) {
    if (!all && notClaimAt(line)) continue;
    for (const m of line.matchAll(/\$\$([\s\S]+?)\$\$|\$([^$\n]+?)\$/g)) {
      let tex = m[1] ?? m[2];
      // »±« je par vrednosti; »≈« (texToText ga izpusti) loči točno vrednost od približka.
      if (/\\pm|\\mp|[±∓]/.test(tex)) {
        const pm = all ? /^\s*([a-zA-Z])(?:_\{?\d+\}?)?\s*=\s*(?:\\pm|±)\s*([^=]+)$/.exec(tex) : null;
        const x = pm && vars.includes(pm[1]) ? num(texToText(pm[2].replace(/\{,\}/g, ","))) : null;
        if (x !== null) for (const y of [x, -x]) yield { key: pm[1], v: pm[1], val: String(y), approx: false, line, lineIdx, start: m.index, end: m.index + m[0].length, tex: null };
        continue;
      }
      const ap = tex.search(/\\approx|\\doteq|≈|≐/);
      let approx = false;
      if (ap >= 0) {
        const head = tex.slice(0, ap);
        approx = !head.includes("=");
        tex = approx ? head + "=" + tex.slice(ap).replace(/^(\\approx|\\doteq|≈|≐)/, "") : head;
      }
      const parts = texToText(tex.replace(/\{,\}/g, ",")).split("=").map((p) => p.trim()); // AUDIT-186: »1.234{,}5«
      if (parts.length < 2) continue;
      const lhs = /^([a-zA-Z])(?:_?\(?(\d)\)?)?$/.exec(parts[0]);
      if (!lhs || !vars.includes(lhs[1])) continue;
      const val = parts.at(-1).replace(/[.,;]$/, "");
      if (!val || /[a-zA-Z]/.test(val.replace(/sqrt|π/g, "")) || !/\d/.test(val)) continue;
      yield { key: lhs[1] + (lhs[2] || ""), v: lhs[1], idx: lhs[2] || "", val, approx, line, lineIdx, start: m.index, end: m.index + m[0].length, tex: tex.split("=").at(-1) };
    }
  }
}

// Število ali račun (»1.234,5«, »2e3«, »1 000«, »√2«) po istem pravilu kot kalkulatorja in preverjanje odgovorov
// (calcText v math.js). Prej je bil »1.234,5« 1,234 · 0,5 = 0,617, »2e3« pa 2·e·3 (AUDIT-042). Nejasno (»12 34«) → null.
export const num = (t) => {
  try {
    if (/[∑∏∫]/.test(t) || digitGap(joinThousands(String(t)))) return null; // vsota (»∑«): brez sodbe; »1 1/2«: mešano število ali 1 · ½? nejasno
    const text = calcText(prep(String(t)));
    if (text.includes(",")) return null; // »1;2«, »1, 2«: dve vrednosti, ne eno število
    const v = compile(parse(text))({});
    return Number.isFinite(v) ? v : null;
  } catch {
    return null;
  }
};

// Vrednosti iz rešitve reševalnika (»x_{1} = -\\sqrt{2},\\quad x_{2} = \\sqrt{2}«) po neznankah.
export function solverValues(answerTex) {
  const out = [];
  for (const part of String(answerTex || "").split(/,?\s*\\quad\s*|;/)) {
    const m = /^\s*([a-zA-Z])(?:_\{?\d+\}?)?\s*=([^=]+)$/.exec(part);
    const v = m ? num(texToText(m[2].replace(/\{,\}/g, ","))) : null;
    if (v !== null) out.push({ v: m[1], x: v });
  }
  return out;
}

// Zaokrožena vrednost (»1,41« za √2) ni napaka: dovolj je ena enota zadnjega mesta.
function nearSolver(s, sols) {
  const x = num(s.val);
  if (x === null) return true; // ne znamo prebrati: raje brez popravka
  const dec = /[.,](\d+)\s*$/.exec(s.val)?.[1].length ?? 0;
  const tol = dec ? 1.01 * 10 ** -dec : s.approx ? 0.51 : 1e-9;
  return sols.some((r) => r.v === s.v && Math.abs(r.x - x) <= tol * (dec || s.approx ? 1 : Math.max(1, Math.abs(r.x))));
}

// Opomba brez modela pri napačni vrednosti (AUDIT-060; pregled A, 018af7ab6): le ob pozitivnih znakih, da je vrednost
// odgovor. Odgovor ne navede nobene druge vrednosti te neznanke (»pri $x = 0$«, »sicer dobiš $x = 6$«, vse prave
// rešitve), vrednost je predstavljena kot rezultat (presentedAsResult: »Rešitev«, »torej«, krepko, sam zapis), za njo
// v vrstici ni »?«, vrstica ni zgled, vaja, teme, enota … (noteLine) in vrednost se da zapisati v TeX. Sicer brez
// opombe (kot main); ugotovitev gre v popravek kot na main.
function valueNoteFact(answer, vars, sols, wrongs, fact) {
  const lines = String(answer).split("\n");
  const all = [...statedEntries(answer, vars, true)];
  const texs = [];
  for (const s of wrongs) {
    const x = num(s.val);
    if (x === null) return null;
    // Druga vrednost iste neznanke je dovoljena le v istem stavku (navedba rešitev »$x_1 = 4$, $x_2 = -3$«).
    const sameSentence = (e) => {
      if (e.lineIdx !== s.lineIdx) return false;
      const [a, b] = [Math.min(e.start, s.start), Math.max(e.end, s.end)];
      return !/[.!?;]/.test(String(s.line).slice(a, b).replace(/\$\$[\s\S]+?\$\$|\$[^$\n]+?\$/g, " "));
    };
    const others = all.filter((e) => e.v === s.v).some((e) => {
      const y = num(e.val);
      if (y !== null && Math.abs(y - x) <= 1e-9 * Math.max(1, Math.abs(x))) return false;
      // v istem stavku le druge napačne vrednosti (»$x_1 = 4$, $x_2 = -3$«), ne prava (»$x = 4$, ne $x = 7$«)
      return !sameSentence(e) || y === null || (sols.length && nearSolver(e, sols));
    });
    if (others) return null;
    // zanikana vrednost (»ne $x = 7$«, »(ne $x = 7$)«)
    if (/(?<!\p{L})(?:ne|ni|not|nikakor)\s*[(:]?\s*$/iu.test(String(s.line).slice(0, s.start))) return null;
    const t = valueTex(s.tex);
    if (!t || !noteLine(`${prevLine(lines, s.lineIdx)}\n${s.line}`) || wordAfter(s.line, s.end) || !presentedAsResult(answer, lines, s.lineIdx, s.start, s.end)) return null;
    texs.push(`${s.v}${s.idx ? `_{${s.idx}}` : ""} ${s.approx ? "\\approx" : "="} ${t}`);
  }
  return texs.length ? { ...fact, wrong: texs.join(",\\; ") } : null;
}

function valueIssue(answer, p) {
  const vars = [...new Set([...String(p.answerTex || "").matchAll(/([a-zA-Z])(?:_\{?\d+\}?)?\s*=/g)].map((m) => m[1]))];
  if (!vars.length) return null;
  const stated = statedValues(answer, vars);
  if (!stated.size) return null;
  if (p.type === "system") {
    const byVar = new Map([...stated.values()].map((s) => [s.v, s.val]));
    if (!vars.every((v) => byVar.has(v))) return null;
    const sol = vars.map((v) => `${v} = ${byVar.get(v)}`).join("; ");
    const sols = solverValues(p.answerTex);
    const rounded = sols.length && [...stated.values()].every((s) => nearSolver(s, sols));
    return !rounded && verifyAi(p.problem, { kind: "system", solutions: [sol] }).reason === "wrong"
      ? { checked: 1, issue: `the answer gives ${sol} for the system ${p.problem}, but the correct solution is ${p.answer}`, fact: valueNoteFact(answer, vars, sols, vars.map((v) => [...stated.values()].findLast((s) => s.v === v)), { kind: "value", sys: true, eq: p.problemTex, right: p.answerTex }) }
      : { checked: 1 };
  }
  const sols = solverValues(p.answerTex);
  for (const s of stated.values()) {
    const r = verifyAi(p.problem, { kind: "equation", variable: s.v, solutions: [s.val] });
    if (sodbaPribliznih(r.reason === "wrong" ? (sols.length && !r.zunajObmocja && nearSolver(s, sols) ? "da" : "ne") : sodbaResitve(r, s.v, num(s.val), s.val, sols, /\\approx/.test(p.answerTex)), p, s.v, s.val, r) === "ne") return { checked: 1, issue: `the answer gives ${s.v} = ${s.val} for the equation ${p.problem}, but the correct solution is ${p.answer}`, fact: valueNoteFact(answer, vars, sols, [s], { kind: "value", eq: p.problemTex, right: p.answerTex }) };
  }
  return { checked: 1 };
}

// Znan odvod (presolve) proti »f'(x) = …« ali »y' = …« v odgovoru (AUDIT-063): primerjava vrednosti v več točkah (brez
// SymPy). Prej se je končna vrednost preverjala le pri enačbah: »Odvajaj x³« → »f'(x) = 2x« je šlo mimo.
// Pregled prevzema (26. 11.): šteje le odvod funkcije iz naloge (»f«, »y« ali ime iz »g(x) = …«), ne pomožna
// »g'(x) = 2x« ali »v'(x) = \cos x« pri verižnem ali produktnem pravilu; vrstica s primerom, notranjo ali zunanjo
// funkcijo se preskoči; pogoj za izrazom (»\quad (x \in \mathbb{R})«, »\text{ za vse } x«, », \; x > 0«) se odreže.
// Ko se katerikoli zapis odvoda ujema s pravilnim, ni napake.
// Pregled prevzema 4: sodi le »f'(x) = …« z imenom iz naloge ali »y' = …«, ko naloga imena nima; nikoli »\frac{d}{dx}«
// (pravilo »Velja $\frac{d}{dx}\sin x = \cos x$«, vrednost v točki).
const PRIME = String.raw`\s*(?:'|\^\{?\\prime\}?|′)(?!\s*(?:'|\^|′))`;
const derivLhs = (name) => new RegExp(name === "y" ? String.raw`^y${PRIME}\s*(?:\(\s*x\s*\))?$` : String.raw`^${name}${PRIME}\s*\(\s*x\s*\)$`); // le prvi odvod (f'' je drugi)
// Ni odgovor (pregled prevzema 2, 3 in 4): primer, opomnik pravila, pogosta napaka, delni, zunanji/notranji odvod ali
// odvod člena (»Zunanja: $f'(x) = \cos x$«, »Odvod prvega člena: $f'(x) = 3x^2$«), vrednost v točki (»V točki $x = 1$:
// $y' = 3$«, »naklon«) in učenčev zapis (»Imaš $f'(x) = …$«). Beseda »pravilo« sama ne (»Produktno pravilo: …« je odgovor).
const DERIV_SKIP_LINE = /primer|example|npr\.|spomni|remember|recall|napak|zmot|zunanj|notranj|manjka|veriž|verig|chain|pozabi|forget|pomnož|multipl|še ni|skoraj|ustav|člen|točk|naklon|velja|ker je|(?<!\p{L})del(?!\p{L})|sledi|prvi|drugi|korak|najprej|začn|(?<!\p{L})(?:pri\s*\$?\s*x|imaš|imas|mistake|error|outer|inner|almost|term|slope|point|at\s*\$?\s*x)(?!\p{L})/iu;
const derivFn = (tex) => {
  if (TEX_SHORT.test(String(tex))) return null; // »$f'(x) = \frac12 x^{-\frac12}$« (pregled prevzema 3)
  try {
    const f = compile(parse(calcText(prep(texToText(String(tex).replace(/\\(?:mathrm|operatorname|text)\s*\{\s*e\s*\}/g, "e"))), { comma: false })));
    return (x) => {
      const v = f({ x });
      return typeof v === "number" ? v : NaN;
    };
  } catch {
    return null;
  }
};
// Pogoj ali opomba za izrazom odvoda ni del izraza (brez začetnega \s* pred izbiro: linearno, pregled prevzema 3).
const cutCondition = (x) =>
  x
    .replace(/(?:\\q?quad|\\text\s*\{(?!\s*e\s*\})|\\mbox|\\[;:]|,\s*\\[,;:! ]|\\in(?![a-zA-Z])|\\forall|\\mathbb|\\(?:geq|ge|leq|le|neq|ne|gt|lt|Rightarrow|rightarrow|implies|to)(?![a-zA-Z])|[<>≤≥≠⇒→]|\s(?:za|for)\s).*$/s, "")
    .trim()
    .replace(/[.,;]$/, "")
    .trim();
const XS = [0.37, 1.3, 2.1, -0.8, 3.7];
// Funkciji enaki v vseh točkah: »match«; v kateri drugačni: »diff«; ni mogoče prebrati: null.
const sameFn = (f, g) => {
  if (!f || !g) return null;
  let n = 0;
  for (const x of XS) {
    const a = f(x);
    const b = g(x);
    if (!Number.isFinite(a) || !Number.isFinite(b)) continue;
    n++;
    if (Math.abs(a - b) > 1e-6 * Math.max(1, Math.abs(a))) return "diff";
  }
  return n ? "match" : null;
};
export function derivativeIssue(answer, p) {
  // »\log x« brez osnove je lahko desetiški ali naravni logaritem (pregled prevzema 5): brez sodbe.
  if (/\\log(?![_a-zA-Z])|(?<![\\a-zA-Z])log(?![_a-zA-Z\d])/.test(`${p.problem} ${p.problemTex}`)) return null;
  const want = derivFn(String(p.answerTex || p.answer).split("=").at(-1));
  if (!want) return null;
  // Ime iz naloge (»g(x) = …«), sicer »f(x)« ali »y«. Ime, ki ga odgovor kjerkoli uporabi za drugo funkcijo
  // (»$y = x^2$« v vrstici zase, nato »$y' = 2x$« pri nalogi sin(x²)), ne govori o odvodu naloge.
  const task = derivFn(String(p.problemTex || "").split("=").at(-1));
  const formulas = [...String(answer).matchAll(/\$\$([\s\S]+?)\$\$|\$([^$\n]+?)\$/g)].map((m) => m[1] ?? m[2]);
  const names = (p.fname ? [p.fname] : ["f", "y"]).filter((name) => {
    const nameRe = new RegExp(String.raw`^\s*(?:${name}\s*\(\s*x\s*\)${name === "y" ? "|y" : ""})\s*$`);
    return !formulas.some((tex) => {
      const parts = tex.split("=");
      return parts.length === 2 && nameRe.test(parts[0]) && sameFn(task, rhsFn(parts[1])) !== "match";
    });
  });
  if (!names.length) return null;
  // Odvod, ki ni konstanta, mora imeti x na desni (»$y' = 3$ (naklon)« je vrednost v točki).
  const w0 = want(XS[0]);
  const constant = XS.every((x) => Math.abs(want(x) - w0) <= 1e-9 * Math.max(1, Math.abs(w0)));
  const lhsList = names.map(derivLhs);
  const lhs = { test: (t) => lhsList.some((re) => re.test(t)) };
  const found = [];
  const lines = String(answer).split("\n");
  for (const [i, line] of lines.entries()) {
    if (SKIP_LINE.test(line) || DERIV_SKIP_LINE.test(line)) continue;
    for (const m of line.matchAll(/\$\$([\s\S]+?)\$\$|\$([^$\n]+?)\$/g)) {
      const tex = m[1] ?? m[2];
      if (/\\approx|≈|\\pm|±/.test(tex)) continue;
      const parts = tex.split("=");
      if (parts.length < 2 || !lhs.test(parts[0].trim())) continue;
      // »f'(x) = 0« (iskanje stacionarnih točk) ni odvod; v verigi »f'(x) = 3x^2 - 3 = 0« šteje vsak del razen 0
      const rhs = parts
        .slice(1, 9) // veriga »= … = …« največ do 8 delov (linearno)
        .map((x) => cutCondition(x.replace(/\s+/g, " ").trim()))
        .filter((x) => x && x.length <= 300 && /x|\d/.test(x) && !/^0$/.test(x) && (constant || /x/.test(x)));
      if (rhs.length) found.push({ tex: tex.trim(), rhs, line: i, end: m.index + m[0].length });
    }
  }
  if (!found.length || found.length > 50) return null; // največ 50 kandidatov (linearno)
  // Sodi se le zadnji zapis odgovora: za »$f'(x) = \cos(x^2)$, in množimo z $2x$« sledi še korak (pregled prevzema 5).
  if (found.at(-1).tex !== String(formulas.at(-1) || "").trim()) return null;
  // Vprašanje ali namig za zadnjim zapisom (»$y' = 5(3x+1)^4$⏎⏎Kaj moraš še pomnožiti?«, »Ne pozabi na verižno
  // pravilo!«) pomeni, da je zapis delni korak vodenega odgovora: brez sodbe (pregled prevzema 6).
  const tail = [lines[found.at(-1).line].slice(found.at(-1).end), ...lines.slice(found.at(-1).line + 1)].join("\n");
  if (/\?/.test(tail) || DERIV_SKIP_LINE.test(tail) || SKIP_LINE.test(tail)) return null;
  // Sodi se le zapis, ki je očitno končni odgovor (pregled prevzema 7): cel odgovor je ta zapis, zapis je krepak, ali
  // njegova vrstica oziroma prejšnja neprazna vrstica pove, da je to rezultat (»Torej«, »Odvod je«, »Rezultat:«).
  // Oznaka v vrstici pred zapisom (»Zunanji odvod:⏎$$y' = …$$«, »Korak 1:«) je delni korak: brez sodbe.
  const fl = found.at(-1).line;
  let prev = "";
  for (let j = fl - 1; j >= 0 && j >= fl - 20; j--) if (lines[j].trim()) { prev = lines[j]; break; }
  if (prev && (SKIP_LINE.test(prev) || DERIV_SKIP_LINE.test(prev))) return null;
  const rest = String(answer).replace(/\$\$[\s\S]+?\$\$|\$[^$\n]+?\$/g, "").replace(/[\s*_.!:,;]/g, "");
  const bold = /\*\*\s*\$[^$\n]+\$\s*\*\*/.test(lines[fl]);
  const FINAL = /(?<!\p{L})(?:torej|rezultat\p{L}*|odgovor\p{L}*|končn\p{L}*|odvod (?:je|funkcije|naloge)|thus|therefore|hence|result|answer|final)(?!\p{L})/iu;
  if (rest && !bold && !FINAL.test(lines[fl]) && !FINAL.test(prev)) return null;
  // Za zapisom ne sme biti nič več (»Zdaj še odvod oklepaja.«, »Nato …«); »vmesni/delni rezultat« ni končni (pregled prevzema 8).
  if (!/^[\s.!*_]*$/.test(tail)) return null;
  if (/vmesn|deln|partial|so far|napač|narobe|wrong|incorrect|pogost|common|(?<!\p{L})(?:ni|not)(?!\p{L})/iu.test(`${lines[fl]}\n${prev}`)) return null;
  const judge = (rhs) => sameFn(want, derivFn(rhs));
  if (found.some((f) => f.rhs.map(judge).includes("match"))) return { checked: 1, issue: null };
  // Pravilen odvod kjerkoli v odgovoru (tudi brez »f'(x) =«, v vrstici, ki se preskoči): »f'(x) = 3x^2« je bil delni
  // korak (»Najprej prvi del: $f'(x) = 3x^2$ … Skupaj $3x^2 + 2$.«), pregled prevzema 5. Največ 50 delov, sicer brez sodbe.
  const pieces = formulas.flatMap((tex) => tex.split("=").slice(0, 9)).map((x) => cutCondition(x.replace(/\s+/g, " ").trim())).filter((x) => x && x.length <= 300 && /x|\d/.test(x));
  if (pieces.length > 50 || pieces.some((x) => judge(x) === "match")) return { checked: 1, issue: null };
  const last = found.at(-1);
  if (last.rhs.map(judge).some((v) => v === null)) return { checked: 0, issue: null };
  return { checked: 1, issue: `the derivative $${last.tex}$ is wrong: the derivative of $${p.problemTex}$ is $${p.answerTex}$`, fact: { kind: "deriv", wrong: last.tex, fn: p.problemTex, right: p.answerTex } };
}
// Desna stran zapisa funkcije: presledki strnjeni, dolga (> 300 znakov) brez sodbe (prep v solvecore ni linearen).
const rhsFn = (x) => {
  const t = cutCondition(String(x).replace(/\s+/g, " ").trim());
  return t.length > 300 ? null : derivFn(t);
};

// Gol rezultat računa (AUDIT-069): »**Rezultat:** 317«, »Odgovor: 56«, odgovor iz enega samega števila (»**54**«) se
// primerja z rešitvijo, ki jo pozna presolve. Prej se je pri računu primerjal le zapisan račun »$… = 317$«, kratek
// odgovor »Samo rezultat« pa ne. Vrednost mora biti enaka ali pravilno zaokrožena (pol zadnjega mesta).
// Pregled prevzema (26. 11.): le kadar je vprašanje samo ta račun (p.whole: »Izračunaj $…$«, »Koliko je …?«), ne pri
// besedilni nalogi, kjer je račun le del (»Koliko je $\frac{3}{4}$ od 200?«, »Zaokroži $\frac{17}{3}$ …«), in le zadnja
// vrstica z rezultatom, za katero ni več števil (vmesni »Rezultat:« po korakih ali preizkus za njim: brez sodbe).
// Brez polinomskega vračanja (pregled prevzema 2: »Rezultat: 56« + 140 presledkov + »!x« je trajalo 34 s): presledki se
// najprej strnejo v enega, vrstica z rezultatom se išče po vrsticah (največ 160 znakov), gol odgovor le do 80 znakov.
const RESULT_LINE = /^[*_]*(?:rezultat|odgovor|rešitev|result|answer)[*_]* ?(?:(?:je|is) ?)?(?:[:=] ?)?[*_]* ?\$? ?(?:[a-zA-Z] ?= ?)?([-−+]?\d[\d .,]*?(?:\/\d+)?) ?\$?[*_]*(?: ?([\p{L}%€°]{1,6})\.?)? ?[*_]*$/iu;
const BARE_ANSWER = /^[*_]* ?\$? ?([-−+]?\d[\d .,]*?(?:\/\d+)?) ?\$? ?[*_]* ?[.!]?$/u;
// Ena sama vrstica z rezultatom in brez drugih števil v odgovoru (pregled prevzema 3: več vrstic »Rezultat:«, vaja ali
// nova naloga za rezultatom ali pred njim → brez sodbe).
function finalResult(a) {
  let hit = null;
  for (const raw of a.split("\n")) {
    const l = raw.trim();
    if (!l) continue;
    const m = l.length <= 160 ? RESULT_LINE.exec(l) : null;
    if (m) {
      if (hit) return null;
      hit = m;
    } else if (/\d/.test(l)) return null;
  }
  return hit;
}
// »3 1/3« je mešano število (10/3), ne 31/3; »1 000« so tisočice.
function resultValue(t) {
  const mixed = /^([-−+]?)(\d+) (\d+)\/(\d+)$/.exec(t);
  if (mixed) return { x: (mixed[1] && mixed[1] !== "+" ? -1 : 1) * (Number(mixed[2]) + Number(mixed[3]) / Number(mixed[4])), raw: t };
  const raw = joinThousands(t).replace(/\s+/g, "").replace(/[.,]$/, "");
  if (/(?<![\d.,])[1-9]\d{0,2}(?:\.\d{3})+(?![\d,.])/.test(raw)) return null; // »1.000«: tisočice ali decimalke?
  const x = num(raw);
  return x === null ? null : { x, raw };
}
function bareResultIssue(answer, p) {
  if (!p.whole) return null;
  // Dvoumna naloga: množenje brez znaka za deljenjem (»6 : 2(1+2)«) bere vsak po svoje (pregled prevzema 4).
  if (/(?:[:/÷]|\\div)\s*[\d.,]+\s*[(a-zA-Z]/.test(String(p.problem))) return null;
  const a = String(answer || "").replace(/[^\S\n]+/g, " ").replace(/ ?\n[\s]*/g, "\n").trim();
  // ves odgovor je en sam zapis »$… = 317$«: zadnji del je rezultat
  const only = a.length <= 300 ? /^(?:[*_]*(?:rezultat|odgovor|rešitev)[*_: ]*)?\$([^$\n]+)\$ ?[.!]?$/iu.exec(a) : null;
  const tail = only && !/\\approx|≈/.test(only[1]) ? /= ?([-−+]?\d[\d .,{}\\]*?) ?(\\%)? ?$/.exec(only[1]) : null;
  const m = (a.length <= 80 && BARE_ANSWER.exec(a)) || finalResult(a) || (tail && [tail[0], tail[1].replace(/\{,\}/g, ",").replace(/\\,|\\ |[{}\\]/g, ""), tail[2] && "%"]);
  if (!m) return null;
  // Enota ali beseda za številom (»3 km«, »2 tisoč«, »45 min«): brez sodbe. »%«: velja vrednost ali stotinka (»12,5 %« za 1/8).
  const unit = m[2];
  if (unit && unit !== "%") return null;
  const v = resultValue(m[1].trim());
  const y = num(texToText(String(p.answerTex)));
  if (!v || y === null) return null;
  const dec = /[.,](\d+)$/.exec(v.raw)?.[1].length ?? 0;
  // Zaokroženo (pol zadnjega mesta) ali odrezano (»0,666« za 2/3, »3« za 10/3; pregled prevzema 3). Pri celem y le točno.
  const eps = 1e-9 * Math.max(1, Math.abs(y));
  // Ulomek ali mešano število (»3 1/3«) je točen zapis: brez zaokroževanja.
  const exact = /\//.test(v.raw);
  const cut = (x, d) => !exact && !Number.isInteger(y) && Math.sign(x) === Math.sign(y) && Math.abs(x) <= Math.abs(y) + eps && Math.abs(y) - Math.abs(x) < 10 ** -d;
  const near = (x, d) => Math.abs(x - y) <= Math.max(exact ? 0 : 0.5 * 10 ** -d * (d || !Number.isInteger(y) ? 1 : 0), eps) * (1 + 1e-9) || cut(x, d);
  if (near(v.x, dec) || (unit === "%" && near(v.x / 100, dec + 2))) return { checked: 1, issue: null };
  // »\frac{10}{3}« dobi še decimalni približek, da je opomba razumljiva (»= \frac{10}{3} \approx 3{,}33333«)
  const n = numTex(y);
  const approx = n && !/\\approx|\d(?:[.,]|\{,\})\d/.test(String(p.answerTex)) && n.tex !== String(p.answerTex).trim() ? ` ${n.rel} ${n.tex}` : "";
  const stated = plainToTex(m[1].trim()) + (unit === "%" ? " \\%" : "");
  return { checked: 1, issue: `the stated result ${m[1].trim()} is wrong: $${p.problemTex} = ${p.answerTex}$`, fact: { kind: "calc", wrong: `${p.problemTex} = ${stated}`, right: `${p.problemTex} = ${p.answerTex}${approx}` } };
}

/**
 * Preveri odgovor (brez vrstice META) s kodo.
 * @returns {{ checked: number, issue: string|null }} checked = koliko računov in vrednosti je koda preverila
 */
// AUDIT-066 (pregled prevzema 6, j na kartici): vrstica, ki jo main preskoči le zaradi »če«, »ali«, »bi« ali »?«, je
// lahko namerni primer napake (»Če najprej množimo: …«). Napačen račun v njej ni sodba kode, le blaga ugotovitev za
// obstoječi plačani popravek, ki ob pravilni razlagi odgovori »OK«.
const SOFT_SKIP_WORDS = /\?|(?<!\p{L})(?:če|ali|bi|if)(?!\p{L})/giu;
const softSkip = (line) => notClaimAt(line) && !SKIP_LINE.test(line.replace(SOFT_SKIP_WORDS, " "));
const SOFT_HINT =
  "This line may be a deliberate example of a mistake (an »if«/»or« case, a hypothetical or a question to the student): answer OK unless the tutor really presents the wrong value as true.";

// Vrstica računa z vrstico pred njo (»Kaj dobiš, če pozabiš na oklepaj?⏎⏎$2 + 3 \\cdot 4 = 20$«).
const withPrev = (lines, i) => `${prevLine(lines, i)}\n${lines[i] || ""}`;
// Prava vrednost računa (leva stran; pri »54 = 7 \\cdot 8« desna).
const calcValue = (m) => {
  const bare = (t) => /^[-+]?[\d\s.,{}]+$/.test(String(t || ""));
  return bare(m.lhs) && !bare(m.rhs) && typeof m.rv === "number" ? m.rv : m.lv;
};
// Opomba brez modela za napačen račun (AUDIT-060; pregleda A in B, 018af7ab6): le ob pozitivnih znakih. Račun je
// zadnja formula odgovora ali v vrstici z besedo rezultata, odgovor nikjer ne navede prave vrednosti istega računa,
// v odgovoru ni drugega številskega sistema, ostankov, ure ali logike (OTHER_SYSTEM), ne oznak napake (❌, ~~,
// »namesto«) in vrstica ni zgled, napaka, vaja … (noteLine). Sicer brez opombe; ugotovitev gre v popravek kot na main.
// Blaga (AUDIT-066) ostane previdna opomba, razen ob pravi vrednosti v odgovoru ali drugem sistemu (quiet).
// Rezultat besedilne naloge (pregled A, bd0af5dac): deljenje, zaokroženo navzgor ali navzdol (»$25 : 6 = 5$«
// avtobusov), in pretvorba enot, kjer je navedena vrednost prava, pomnožena ali deljena s potenco 10, 60, 24, 3600
// ali 1440 (»$3 \cdot 500 = 1{,}5$« kg). Ugotovitev ostane (popravek kot main), opombe brez modela pa ni.
export function wordProblemResult(m) {
  const reversed = calcValue(m) !== m.lv;
  const [side, exact, stated] = reversed ? [m.rhs, m.rv, m.lv] : [m.lhs, m.lv, m.rv];
  if (typeof exact !== "number" || typeof stated !== "number" || !Number.isFinite(exact) || !Number.isFinite(stated)) return false;
  const near = (a, b) => Math.abs(a - b) <= 1e-9 * Math.max(1, Math.abs(b));
  if (/:|\/|÷|\\div(?![a-zA-Z])|\\[dt]?frac(?![a-zA-Z])/.test(String(side || "")) && (near(stated, Math.floor(exact)) || near(stated, Math.ceil(exact)))) return true;
  if (!exact || !stated) return false;
  for (const r of [stated / exact, exact / stated]) {
    if (r <= 1) continue;
    const k = Math.round(Math.log10(r));
    if ((k >= 1 && near(r, 10 ** k)) || [60, 24, 3600, 1440].some((f) => near(r, f))) return true;
  }
  return false;
}

function calcNote(answer, lines, m, { hard = true } = {}) {
  const text = String(answer || "");
  if (OTHER_SYSTEM.test(text) || statesNumber(text, calcValue(m), m.tex) || noteAmbiguousCalc(m) || wordProblemResult(m)) return { fact: null, quiet: true };
  if (LABELLED_REPLY.test(text) || !noteLine(withPrev(lines, m.line - 1), { value: false })) return { fact: null };
  if (hard) {
    const i = m.line - 1;
    const seg = segmentOf(lines[i], m.tex);
    const cue = seg && presentedAsResult(text, lines, i, seg[0], seg[1]);
    if (!seg || !(lastFormula(lines, i, seg[1]) || cue) || String(lines[i]).slice(seg[1]).includes("?") || wordAfter(lines[i], seg[1])) return { fact: null };
  }
  return { fact: calcFact(m) };
}

// Učenec je nalogo spremenil ali dodal drugo (pregleda A, 4cf3be1fb in bd0af5dac): opomba proti nalogi (vrednost,
// gol rezultat, odvod) le, ko je v sporočilu samo stavek z nalogo: za zapisom naloge nič razen ločil (»Oprosti, mislil
// sem trinajst.«, », oziroma kvadrat«, »(v knjigi je desno trinajst)« ne), ena enačba in nobenega števila zunaj zapisa.
// Sicer brez opombe; ugotovitev gre v popravek kot na main.
const ONLY_PUNCT = /^[\s.!?:;,)\]]*(?:(?:prosim|please)[\s.!?]*)?$/iu;
// Pred zapisom naloge le glagol naloge (pregled A, f3d3893c3: »V knjigi piše trinajst, ne enajst: $2x + 3 = 11$.«,
// »Desni strani prištej dva. Reši …« ne).
// Ločila na robovih odreže zanka (regex z ločili na obeh straneh je bil kvadraten: 60 000 presledkov 2 s).
function taskLead(s) {
  let i = 0;
  let j = s.length;
  while (i < j && /[\s,:;.!]/.test(s[i])) i++;
  while (j > i && /[\s,:;.]/.test(s[j - 1])) j--;
  return TASK_LEAD.test(s.slice(i, j));
}
const TASK_LEAD = /^(?:(?:prosim|please)[\s,:]*)?(?:(?:reši(?:te)?|izračunaj(?:te)?|odvajaj(?:te)?|poenostavi(?:te)?|določi(?:te)?|poišči(?:te)?|koliko\s+je|solve|calculate|compute|differentiate|simplify|find|what\s+is|what's)(?:\s+(?:prosim|please|enačbo|enačba|nalogo|funkcijo|izraz|sistem|odvod|the|equation|expression|function|derivative|of|za\s+\p{L}|for\s+\p{L}))*)?$/iu;
// začetek zapisa brez »$« (»Reši x + 3 = 5«: »x + « je del zapisa): odreže presledke, operatorje in posamične črke
function withoutMathTail(s) {
  let i = s.length;
  while (i > 0) {
    const c = s[i - 1];
    if (/[\s\-+*/^()=·×:{}\[\]]/.test(c) || (/\p{L}/u.test(c) && !(i > 1 && /\p{L}/u.test(s[i - 2])))) i--;
    else break;
  }
  return s.slice(0, i);
}
const TASK_CHANGE = /(?<!\p{L})(?:kaj pa|kaj če|če je|če bi|namesto|vzemi|vzemimo|zamenj\p{L}*|spremen\p{L}*|recimo|denimo|potem pa|nato pa|pa še|what if|instead|suppose)(?!\p{L})/iu;
export function taskModified(question, pre) {
  if ((pre?.problems || []).length !== 1) return true;
  const q = String(question || "").replace(/\u2212/g, "-"); // AUDIT-155: dolgi minus Evklidove tipkovnice
  if (TASK_CHANGE.test(q) || (q.match(/=/g) || []).length > 1) return true;
  const all = [...q.matchAll(/\$\$[\s\S]+?\$\$|\$[^$\n]+?\$/g)];
  const segs = all.filter((m) => /[\d=]/.test(m[0]));
  if (segs.length > 1) return true;
  if (all.length) {
    if (!taskLead(q.slice(0, all[0].index))) return true;
    const last = all.at(-1);
    return /\d/.test(q.replace(/\$\$[\s\S]+?\$\$|\$[^$\n]+?\$/g, " ")) || !ONLY_PUNCT.test(q.slice(last.index + last[0].length));
  }
  // brez »$«: za zadnjo števko (zapis naloge) le ločila
  if (!q.trim()) return false; // klicatelj ni podal sporočila (le pre)
  const first = q.search(/\d/);
  if (first >= 0 && !taskLead(withoutMathTail(q.slice(0, first)))) return true;
  const tail = q.match(/\d[^\d]*$/);
  return !tail || !ONLY_PUNCT.test(tail[0].slice(1).replace(/^(?:\s*(?:\p{L}(?!\p{L})|[-+*/^()=·×:{}\[\]]))*/u, ""));
}

export function codeFindings(answer, pre = null, question = "") {
  let checked = 0;
  let soft = null; // AUDIT-066: le če koda sicer ne najde ničesar
  let softFact = null;
  let softQuiet = false;
  try {
    const r = checkArithmetic(String(answer || ""));
    checked += r.checked;
    // Vrstice z učenčevim ali namerno napačnim računom (»Ti si napisal $3 + 4 \\cdot 2 = 14$«) niso napaka odgovora.
    const lines = String(answer || "").split("\n");
    // Račun, ki ga je napisal tudi učenec, se preverja: »Prav, $7 \cdot 8 = 54$« ob učenčevem 54 je napaka (P1).
    // Periodični zapis, pika za tisočice, kratki TeX: branje ni zanesljivo, brez ugotovitve (pregled B, 7f565d941).
    const clear = r.mismatches.filter((m) => !ambiguousCalc(m));
    const real = clear.filter((m) => {
      const line = lines[m.line - 1] || "";
      return !notClaimAt(line);
    });
    if (real.length) {
      const m = real[0];
      // Vrstica z uro, ostankom, zgledom, enoto … (noteLine): ugotovitev ostane, opombe brez modela ni (pregled A).
      return { checked, issue: `in the step $${m.tex}$ the calculation does not hold: ${m.left} ≠ ${m.right}`, fact: calcNote(answer, lines, m).fact };
    }
    const s = clear.find((m) => softSkip(lines[m.line - 1] || ""));
    if (s) {
      soft = `in the step $${s.tex}$ the calculation does not hold: ${s.left} ≠ ${s.right}. ${SOFT_HINT}`;
      const n = calcNote(answer, lines, s, { hard: false });
      softFact = n.fact;
      softQuiet = !!n.quiet;
    }
  } catch {
    // račun, ki ga ni mogoče prebrati, ni napaka
  }
  const der = (pre?.problems || []).filter((p) => p.type === "derivative");
  if (der.length === 1) {
    const d = derivativeIssue(answer, der[0]);
    if (d) {
      checked += d.checked;
      if (d.issue) return { checked, issue: d.issue, fact: taskModified(question, pre) ? null : d.fact };
    }
  }
  const ar = (pre?.problems || []).filter((p) => p.type === "arith");
  if (ar.length === 1) {
    const b = bareResultIssue(answer, ar[0]);
    if (b) {
      checked += b.checked;
      if (b.issue) return { checked, issue: b.issue, fact: taskModified(question, pre) ? null : b.fact };
    }
  }
  const eq = (pre?.problems || []).filter((p) => p.type === "equation" || p.type === "system");
  if (eq.length === 1) {
    const v = valueIssue(answer, eq[0]);
    if (v) {
      checked += v.checked;
      if (v.issue) return { checked, issue: v.issue, fact: taskModified(question, pre) ? null : v.fact };
    }
  }
  // Kemijske preverbe se združijo v eno napako (en »Popravek:«), da »Dušik je v 5. skupini in v 3. periodi.« popravi
  // obe (pregled A, PR #589).
  const chem = [valenceIssue(answer, question), groupIssue(answer, question), periodIssue(answer, question), pairsIssue(answer, question), lewisIssue(answer, question), subscriptIssue(answer, question), ionRatioIssue(answer, question)];
  for (const f of chem) checked += f.checked;
  const chemIssues = chem.map((f) => f.issue).filter(Boolean);
  if (chemIssues.length) return { checked, issue: chemIssues.join("; ") };
  const c = celsiusIssue(answer, question);
  checked += c.checked;
  // Blaga ugotovitev (AUDIT-066) ni sodba kode: le za popravek in blago opombo. Kemija in °C (ožje, hevristične preverbe)
  // nimata »fact«: brez opombe brez modela.
  if (!c.issue && soft) return { checked, issue: soft, soft: true, fact: softFact, ...(softQuiet ? { quiet: true } : {}) };
  return { checked, issue: c.issue || null };
}

// Kemija in enote brez modela (meritev 11. 11., OŠ brez pregleda z modelom): »$v = 8 - 7$« za dušik (vrstno
// število namesto števila zunanjih elektronov) in »$20\,\text{K} - 0\,\text{K}$« za temperaturi v °C.
// Ujemanje je ozko (vzorec v = 8 − z ob imenu elementa), da je lažnih zadetkov čim manj; nejasen primer
// popravek (FIX_SYSTEM) zavrne z »OK«.
const ELEMENTS = [
  ["C", "ogljik", /ogljik|carbon/iu, 4, 6],
  ["N", "dušik", /dušik|nitrogen/iu, 5, 7],
  ["O", "kisik", /kisik|oxygen/iu, 6, 8],
  ["F", "fluor", /fluor(?!esc)/iu, 7, 9],
  ["Cl", "klor", /(?<!\p{L})klor(?!ofil|id)|chlorin/iu, 7, 17],
  ["Br", "brom", /(?<!\p{L})brom(?!id)|bromin/iu, 7, 35],
  ["I", "jod", /(?<!\p{L})jod(?!id)|iodin/iu, 7, 53],
  ["S", "žveplo", /žvepl|sulfur/iu, 6, 16],
  ["P", "fosfor", /fosfor|phosphor/iu, 5, 15],
  ["Si", "silicij", /silicij|silicon/iu, 4, 14],
];
// Omembe elementov v vrstici (ime ali »\mathrm{N}«) s položajem.
function elementMentions(line) {
  const out = [];
  for (const [sym, , re, outer, z] of ELEMENTS) {
    for (const m of line.matchAll(new RegExp(re.source, "giu"))) out.push({ at: m.index, sym, outer, z });
  }
  for (const m of line.matchAll(/\\(?:mathrm|text|ce)\{([A-Z][a-z]?)\}/g)) {
    const e = ELEMENTS.find((x) => x[0] === m[1]);
    if (e) out.push({ at: m.index, sym: e[0], outer: e[3], z: e[4] });
  }
  return out.sort((a, b) => a.at - b.at);
}
const ELEMENT_NAME = Object.fromEntries(ELEMENTS.map((e) => [e[0], e[1]]));

// Pregledi 2 in 3 (PR #574): ime elementa največ ~60 znakov pred »v = 8 − k«; k, ki je število zunanjih elektronov
// katerega koli elementa v vrstici, ni napaka, razen če je vrstno število elementa ob ujemanju; vrstica s hitrostjo
// (»hitrost«, m/s, km/h) ni kemija; »8 − k« iz učenčevega sporočila je njegov račun.
const VALENCE_RE = /(?<![\p{L}\d])v\s*=\s*(?:8\s*(?:-|−|–|\\minus)\s*z\s*=\s*)?8\s*(?:-|−|–|\\minus)\s*(\d+)(?![\d.,\p{L}]|\{,\}|\s*(?:\\cdot|\\times|[·*×/^]|[a-z]\b))/gu;
const SPEED_RE = /hitrost|\b(?:k?m|cm)\s*\/\s*(?:s|h)\b|\\(?:text|mathrm)\{\s*(?:k?m|cm)\s*\/\s*(?:s|h)\s*\}|\\frac\{\s*(?:\\(?:text|mathrm)\{)?\s*k?m\s*\}?\s*\}\{\s*(?:\\(?:text|mathrm)\{)?\s*(?:s|h)\b/iu;
const eightMinus = (t) => new Set([...String(t || "").matchAll(/8\s*(?:-|−|–|\\minus)\s*(\d+)(?!\d)/g)].map((m) => Number(m[1])));
export function valenceIssue(answer, question = "") {
  let checked = 0;
  const pupil = eightMinus(question);
  for (const line of String(answer || "").split("\n")) {
    // »vzel/uporabil« samo tukaj: v skupnem SKIP_LINE bi skrili napake v računih popravkov (pregled krog 2).
    if (SKIP_LINE.test(line) || /(?<!\p{L})(vzel|uporabil)a?(?!\p{L})/iu.test(line) || SPEED_RE.test(line)) continue;
    const outerOnLine = new Set(elementMentions(line).map((e) => e.outer));
    for (const m of line.matchAll(VALENCE_RE)) {
      const el = elementMentions(line.slice(Math.max(0, m.index - 60), m.index)).at(-1);
      if (!el) continue;
      checked++;
      const k = Number(m[1]);
      if (pupil.has(k)) continue;
      if (k === el.z || (k !== el.outer && !outerOnLine.has(k)))
        return {
          checked,
          issue: `in $v = 8 - ${k}$ for ${ELEMENT_NAME[el.sym]} (${el.sym}) the answer uses ${k}${k === el.z ? ", its atomic number," : ""} but ${el.sym} has ${el.outer} outer (valence) electrons, so $v = 8 - ${el.outer} = ${8 - el.outer}$`,
        };
    }
  }
  return { checked, issue: null };
}

// Skupina po stari oznaki glavnih skupin (meritev 12. 11., OŠ: »dušik je v 5. skupini«; slovenski učbeniki štejejo
// 1–18, dušik je v 15.). Vsi elementi v ELEMENTS so p-elementi, skupina = zunanji elektroni + 10. Zadetek je samo,
// ko je k točno število zunanjih elektronov elementa, ki je v isti povedi zadnji omenjen največ 60 znakov pred
// »k. skupin…«. Ne štejejo (pregled A, PR #585): vrstica, ki omeni tudi pravo skupino; k iz učenčevega sporočila;
// prehodna kovina med elementom in številko (»s kromom iz 6. skupine«); skupina česa drugega (»4. skupino nalog«).
// Znane zgrešitve (namerno, da ni lažnih zadetkov): stara oznaka »VA« ali rimske številke, »skupini 5«, vrstilni
// števnik v LaTeXu (»$5.$ skupina«).
const GROUP_RE = /(?<![\p{L}\d.,])(\d{1,2})\.\s*skupin/giu;
const D_BLOCK_RE = /skandij|titan|vanadij|krom|mangan|želez|kobalt|nikelj|nikl|baker|bakr|cink|cirkonij|niobij|molibden|volfram|prehodn|(?<![\p{L}\d])(?:Sc|Ti|V|Cr|Mn|Fe|Co|Ni|Cu|Zn|Zr|Nb|Mo|W)(?![\p{L}\d])/u;
const NOT_CHEM_RE = /^\p{L}*\s+(?:nalog|vprašanj|vaj|učenc|dijak|točk|podatk|primer|otrok|ljudi)/iu;
const groupsIn = (t) => new Set([...String(t || "").matchAll(GROUP_RE)].map((m) => Number(m[1])));
export function groupIssue(answer, question = "") {
  let checked = 0;
  const pupil = groupsIn(question);
  for (const line of String(answer || "").split("\n")) {
    if (SKIP_LINE.test(line)) continue;
    const named = groupsIn(line);
    for (const m of line.matchAll(GROUP_RE)) {
      if (NOT_CHEM_RE.test(line.slice(m.index + m[0].length))) continue;
      let win = line.slice(Math.max(0, m.index - 60), m.index);
      // Samo ista poved: konec povedi je ».!?« in presledek, ne vrstilni števnik (»2. periodi«).
      const ends = [...win.matchAll(/(?<!\d)[.!?]\s/g)];
      if (ends.length) win = win.slice(ends.at(-1).index + ends.at(-1)[0].length);
      const el = elementMentions(win).at(-1);
      if (!el) continue;
      checked++;
      const k = Number(m[1]);
      if (k !== el.outer || pupil.has(k) || named.has(el.outer + 10) || D_BLOCK_RE.test(win.slice(el.at + 1))) continue;
      return {
        checked,
        issue: `the answer puts ${ELEMENT_NAME[el.sym]} (${el.sym}) in the ${k}. skupina, but Slovenian schools number the groups 1–18 and ${el.sym} is in the ${el.outer + 10}. skupina (it has ${el.outer} outer electrons)`,
      };
    }
  }
  return { checked, issue: null };
}

// Perioda lahkih elementov (meritev 12. 11. po krogu 4, OŠ: »dušik v 3. periodi«, pravilno 2.). Isti varovali kot
// groupIssue: ista poved (konec tudi pri »;« in »:«), element največ 60 znakov pred »k. period…«, vrstica s pravo
// periodo, k iz učenčevega sporočila, SKIP_LINE, prehodna kovina. Dodatno (pregled A, PR #589): element 4. periode
// ali višje (kalij, brom, \mathrm{Br} …) kot zadnja omemba pred številko ali prva za njo (»s kalijem, ki je v
// 4. periodi«, »v 4. periodi pa so kovine kalij«); primerjava (»pod/nad dušikom«, »kot elementi 3. periode«);
// imenovalnik na začetku stavka (», 4. perioda pa ima 18 elementov«); »perioda nihanja«; opis učenčeve napake
// (»učenec«, »zamenjava«); jedro žlahtnega plina (»[Ar] 3d⁵«). Bor je izpuščen (»bor« je tudi drevo).
// Znane zgrešitve (namerno): angleški zapis (»period 3«, »Nitrogen is in period 3«), rimske številke, »perioda 3«.
const PERIODS = [
  [/(?<!\p{L})vodik|hydrogen/iu, "H", 1],
  [/(?<!\p{L})liti(?:j|ja|ju|jem)(?!\p{L})|lithium/iu, "Li", 2],
  [/(?<!\p{L})berilij|beryllium/iu, "Be", 2],
  [/ogljik|carbon/iu, "C", 2],
  [/dušik|nitrogen/iu, "N", 2],
  [/kisik|oxygen/iu, "O", 2],
  [/fluor(?!esc)/iu, "F", 2],
  [/(?<!\p{L})neon(?!\p{L})|(?<!\p{L})neona|(?<!\p{L})neonu/iu, "Ne", 2],
  [/(?<!\p{L})natrij|sodium/iu, "Na", 3],
  [/magnezij|magnesium/iu, "Mg", 3],
  [/aluminij|alumini?um/iu, "Al", 3],
  [/silicij|silicon/iu, "Si", 3],
  [/fosfor|phosphor/iu, "P", 3],
  [/žvepl|sulfur/iu, "S", 3],
  [/(?<!\p{L})klor(?!ofil|id)|chlorin/iu, "Cl", 3],
  [/(?<!\p{L})argon/iu, "Ar", 3],
];
// Elementi 4. periode in višje (ime ali simbol): ob njih perioda ≥ 4 ni napaka lahkega elementa.
const HEAVY_EL_RE = new RegExp(
  String.raw`(?<!\p{L})(?:kalij|kalcij|brom|jod|arzen|selen|stroncij|galij|germanij|kripton|ksenon|rubidij|cezij|barij|kositer|kositr|svinec|svinc|srebr|zlat|živ\p{L}*srebr|radij|radon|polonij|bizmut|antimon|telur)` +
    String.raw`|\\(?:mathrm|text|ce)\{(?:K|Ca|Br|I|As|Se|Sr|Ga|Ge|Kr|Xe|Rb|Cs|Ba|Sn|Pb|Ag|Au|Hg|Sb|Te|Bi|Rn|Ra)(?![a-z])` +
    String.raw`|(?<![\p{L}\d])(?:Ca|Br|As|Se|Sr|Ga|Ge|Kr|Xe|Rb|Cs|Ba|Sn|Pb|Ag|Au|Hg|Sb|Te|Bi)(?![\p{L}\d])`,
  "gu",
);
function periodMentions(text) {
  const out = [];
  for (const [re, sym, p] of PERIODS) for (const m of text.matchAll(new RegExp(re.source, "giu"))) out.push({ at: m.index, end: m.index + m[0].length, sym, p });
  for (const m of text.matchAll(/\\(?:mathrm|text|ce)\{([A-Z][a-z]?)(?![a-z])/g)) {
    const e = PERIODS.find((x) => x[1] === m[1]);
    if (e) out.push({ at: m.index, end: m.index + m[0].length, sym: e[1], p: e[2] });
  }
  for (const m of text.matchAll(new RegExp(HEAVY_EL_RE.source, "giu"))) out.push({ at: m.index, end: m.index + m[0].length, sym: m[0], p: 0, heavy: true });
  for (const m of text.matchAll(new RegExp(D_BLOCK_RE.source, "gu"))) out.push({ at: m.index, end: m.index + m[0].length, sym: m[0], p: 0, heavy: true });
  return out.sort((a, b) => a.at - b.at);
}
const PERIOD_RE = /(?<![\p{L}\d.,])(\d)\.\s*period(?!n|ič)/giu;
const PERIOD_NOT_CHEM_RE = /^\p{L}*\s+(?:nihanj|nihal|valovanj|vala|ure|let|leta|šolsk|pouk)/iu;
const COMPARE_RE = /(?<!\p{L})(?:pod|nad|kot|od|elementi|elementov|elementih|atomi|atomov|ostali|drugi|drugih)(?!\p{L})/iu;
// Opis učenčeve napake (»Učenec postavi magnezij v 2. periodo«) in zapis z jedrom žlahtnega plina (»[Ar] 3d⁵ … M je
// v 4. periodi«, argon ni element, o katerem govori poved).
const PERIOD_SKIP_RE = /(?<!\p{L})(?:učen\p{L}*|zamenj\p{L}*)(?!\p{L})|\[\s*(?:\\mathrm\{)?\s*(?:He|Ne|Ar|Kr|Xe|Rn)\b/iu;
const CLAUSE_END_RE = /(?<!\d)[.!?;:](?:\s|$)/g;
const periodsIn = (t) => new Set([...String(t || "").matchAll(PERIOD_RE)].map((m) => Number(m[1])));
export function periodIssue(answer, question = "") {
  let checked = 0;
  const pupil = periodsIn(question);
  for (const line of String(answer || "").split("\n")) {
    if (SKIP_LINE.test(line) || PERIOD_SKIP_RE.test(line)) continue;
    const named = periodsIn(line);
    for (const m of line.matchAll(PERIOD_RE)) {
      const after = line.slice(m.index + m[0].length);
      if (PERIOD_NOT_CHEM_RE.test(after)) continue;
      let win = line.slice(Math.max(0, m.index - 60), m.index);
      const ends = [...win.matchAll(CLAUSE_END_RE)];
      if (ends.length) win = win.slice(ends.at(-1).index + ends.at(-1)[0].length);
      // »…, 4. perioda pa ima 18 elementov«: perioda je osebek novega stavka, ne mesto elementa.
      if (/^a(?!\p{L})/u.test(after) && /(?:^|[,;:])\s*$/u.test(win)) continue;
      const el = periodMentions(win).at(-1);
      if (!el || el.heavy) continue;
      checked++;
      const k = Number(m[1]);
      if (k === el.p || pupil.has(k) || named.has(el.p)) continue;
      const between = win.slice(el.end);
      if (COMPARE_RE.test(between) || /(?<!\p{L})(?:pod|nad|kot|od)\s+$/iu.test(win.slice(0, el.at))) continue;
      const next = periodMentions(after.split(CLAUSE_END_RE)[0].slice(0, 40))[0];
      if (next && (next.heavy || next.p === k)) continue;
      return {
        checked,
        issue: `the answer puts ${el.sym === "H" ? "hydrogen" : el.sym} in the ${k}. perioda, but ${el.sym} is in the ${el.p}. perioda`,
      };
    }
  }
  return { checked, issue: null };
}

// Pari ob enem atomu 2. periode (meritev 12. 11.: »vsak atom 3 + 2 = 5 parov« v N₂; pravilno 3 vezni + 1 nevezni
// = 4 pari). Atom C, N, O ali F ima ob sebi največ 4 elektronske pare (lupina L sprejme 8 elektronov). Zadetek je
// samo, ko vrstica govori o enem atomu (»vsak atom«, »ob atomu/dušiku«, »okoli kisika« …) in je število parov
// (ali vsota veznih in neveznih: »3 vezni pari in 2 nevezna para«) večje od 4. Ne šteje: element 3. periode ali
// višje ali njegova formula v vrstici (SF₆, PCl₅ smejo imeti več), »molekul«, »skupaj«, »vseh« pred številom,
// drug stavek (».!?;:« ali vejica, razen »…, to je 5 parov«), SKIP_LINE, število iz učenčevega sporočila. Znane zgrešitve: angleško
// (»Each nitrogen atom has 5 pairs«), števila z besedo (»pet parov«).
const ONE_ATOM_RE = /(?<!\p{L})(?:vsak(?:i|em|ega)?\s+atom\p{L}*|ob\s+(?:vsakem\s+)?(?:atomu|ogljiku|dušiku|kisiku|fluoru)|okoli\s+(?:vsakega\s+)?(?:atoma|ogljika|dušika|kisika|fluora))(?!\p{L})/giu;
const PAIR_ADJ = String.raw`(?:skupn|elektronsk|vezn|nevezn|prost)\p{L}*`;
const PAIRS_RE = new RegExp(String.raw`(?<![\d.,])(\d+)\s*\$?\s*(?:${PAIR_ADJ}\s+(?:in\s+${PAIR_ADJ}\s+)?)?par(?:ov|i|a|e|ih)?(?!\p{L})`, "giu");
// »3 vezni (pari) in 2 nevezna para«: vezni in nevezni pari ob istem atomu se seštejejo.
const KIND_RE = /(?<![\d.,])(\d+)\s*\$?\s*(nevezn|prost|vezn)\p{L}*(?=\s+(?:in\s+(?:\d+\s*\$?\s*)?(?:nevezn|prost|vezn)\p{L}*\s+)?par)/giu;
const WHOLE_RE = /molekul|skupaj|vseh|vsega|celot/iu;
const HEAVY_RE = /žvepl|fosfor|(?<!\p{L})klor(?!ofil)|brom|(?<!\p{L})jod|ksenon|kripton|silicij|selen|telur|arzen|\\(?:mathrm|text|ce)\{(?:S|P|Cl|Br|I|Xe|Kr|Si|Se|Te|As)\b/iu;
// Formule brez zastavice i (sicer bi »so« ujel SO in »if« IF): za znaki mora biti števka, indeks ali »_«.
const HEAVY_FORMULA_RE = /(?<![\p{L}\d])(?:SF|PCl|XeF|SO|PF|ClF|BrF|IF)(?=[\d₀-₉_]|$)/u;
export function pairsIssue(answer, question = "") {
  let checked = 0;
  for (const line of String(answer || "").split("\n")) {
    if (SKIP_LINE.test(line) || HEAVY_RE.test(line) || HEAVY_FORMULA_RE.test(line)) continue;
    if (!periodMentions(line).some((e) => e.p === 2) && !/atom/iu.test(line)) continue;
    for (const a of line.matchAll(ONE_ATOM_RE)) {
      let rest = line.slice(a.index + a[0].length).split(CLAUSE_END_RE)[0];
      // Po vejici se začne nov stavek (»…, etin pa 5 veznih parov«, »…, zato v C₂H₆ nastane 7 veznih parov«),
      // razen ko nadaljuje isti atom (»…, to je 5 parov«).
      const comma = rest.search(/,(?!\s*(?:to je|tj\.?|torej|kar je)(?!\p{L}))/u);
      if (comma >= 0) rest = rest.slice(0, comma);
      const whole = rest.search(WHOLE_RE);
      if (whole >= 0) rest = rest.slice(0, whole);
      const counts = [];
      for (const m of rest.matchAll(PAIRS_RE)) counts.push(Number(m[1]));
      let bond = 0, lone = 0;
      for (const m of rest.matchAll(KIND_RE)) /^vezn/iu.test(m[2]) ? (bond ||= Number(m[1])) : (lone ||= Number(m[1]));
      if (bond && lone) counts.push(bond + lone);
      for (const k of counts) {
        checked++;
        if (k <= 4 || question.includes(`${k} par`)) continue;
        return { checked, issue: `the answer says one atom has ${k} electron pairs around it, but an atom of period 2 (C, N, O, F) has at most 4 pairs (8 electrons) around it; e.g. each N in N₂ has 3 bonding pairs + 1 lone pair = 4 pairs` };
      }
    }
  }
  return { checked, issue: null };
}

// Nevezni pari v narisani Lewisovi formuli v eni vrstici (meritev 12. 11. po krogu 5: 2 od 4 odgovorov N₂ s
// »$:\!\ddot{N}\!\equiv\!\ddot{N}\!:$«, kjer dvopičje IN \ddot pomenita vsak en par, torej 2 para ob N namesto 1).
// Vsaka oznaka je en nevezni par: »:« ob strani (tudi \colon, {:}, »··«, \cdot\cdot), \ddot{X} nad znakom,
// \overset{··}{X} / \underset{··}{X} / \stackrel{··}{X}. Pari ob atomu se primerjajo s pravilom v = 8 − z: H 0,
// C 0, N 1, O 2, F/Cl/Br/I 3 nevezni pari. Preverja se samo verižna formula, ki jo lahko preberemo v celoti:
// samo H, C, N, O, F, Cl, Br, I; med vsakima atomoma vez (-, =, ≡); vsak atom ima natanko običajno število vezi
// (C 4, N 3, O 2, H in halogeni 1), zato CO, ioni, razvejane molekule (NH₃ v eni vrstici) in razširjeni okteti
// izpadejo sami; vsaj ena oznaka para. Ne šteje: karkoli drugega v formuli (števke, indeksi, naboj, oklepaji,
// \ce, en sam \cdot ali \dot = radikal), dvopičje med dvema atomoma (pikčasta formula vezi »H:H«), SKIP_LINE,
// formula iz učenčevega sporočila. Navadno besedilo (zunaj $…$): samo formule z N, C, H (pari se ne dajo narisati
// nad in pod znakom), ne ob vrstici iz samih pik (večvrstična risba) in ne, ko je dvopičje samo na koncu (ločilo: »N≡N: trojna«).
const LEWIS_V = { H: 1, C: 4, N: 3, O: 2, F: 1, Cl: 1, Br: 1, I: 1 };
const LEWIS_LONE = { H: 0, C: 0, N: 1, O: 2, F: 3, Cl: 3, Br: 3, I: 3 };
const LEWIS_NAME = { H: "H", C: "C", N: "N", O: "O", F: "F", Cl: "Cl", Br: "Br", I: "I" };
const LEWIS_PAIR = String.raw`(?:··|\.\.|:)`;
const LEWIS_ATOM = String.raw`([A-Z][a-z]?¨*)`;
const LEWIS_STEPS = [
  [/\\(?:mathrm|text|textrm|rm|mathsf|textsf)\s*\{([^{}]*)\}/g, "$1"],
  [new RegExp(String.raw`\\(?:overset|underset|stackrel)\s*\{${LEWIS_PAIR}\}\s*\{${LEWIS_ATOM}\}`, "g"), "$1¨"],
  [/\\ddot\s*\{([A-Z][a-z]?¨*)\}/g, "$1¨"],
  [/\\ddot\s*([A-Z][a-z]?)/g, "$1¨"],
  [/\{([^{}]*)\}/g, "$1"],
];
function lewisTokens(tex) {
  let s = String(tex)
    .replace(/\\[,;:! >]|\\quad|\\qquad|~/g, "")
    .replace(/\\colon/g, ":")
    .replace(/\\cdot\s*\\cdot/g, "··")
    .replace(/\\equiv/g, "≡")
    .replace(/\\minus|−|–|—/g, "-");
  // Splošne zavite oklepaje odstrani šele, ko se nič drugega ne spremeni: sicer izgine {··} zunanjega
  // \overset{··}{\underset{··}{O}}, preden ga naslednji krog prebere (priporočeni zapis vode bi izpadel).
  const marks = LEWIS_STEPS.slice(0, -1), braces = LEWIS_STEPS[LEWIS_STEPS.length - 1];
  for (let i = 0; i < 24; i++) {
    const before = s;
    for (const [re, to] of marks) s = s.replace(re, to);
    if (s === before) s = s.replace(braces[0], braces[1]);
    if (s === before) break;
  }
  s = s.replace(/\s+/g, "").replace(/··/g, ":");
  if (!/^[A-Za-z¨:≡=-]+$/.test(s)) return null;
  const toks = s.match(/[A-Z][a-z]?|¨|:|[≡=-]/g) || [];
  if (toks.join("") !== s) return null;
  return toks;
}
// Vrne [{ el, bonds, lone }] ali null, ko formule ni mogoče zanesljivo prebrati.
function lewisAtoms(toks) {
  const items = [];
  for (const t of toks) {
    if (t === "¨") {
      const a = items[items.length - 1];
      if (!a || a.kind !== "atom") return null;
      a.lone++;
    } else if (t === ":") {
      const last = items[items.length - 1];
      if (last?.kind === "colon") last.n++;
      else items.push({ kind: "colon", n: 1 });
    } else if (/[≡=-]/.test(t)) items.push({ kind: "bond", order: t === "≡" ? 3 : t === "=" ? 2 : 1 });
    else {
      if (!(t in LEWIS_V)) return null;
      items.push({ kind: "atom", el: t, bonds: 0, lone: 0 });
    }
  }
  const atoms = [];
  let marks = 0;
  for (let i = 0; i < items.length; i++) {
    const it = items[i];
    if (it.kind === "atom") {
      atoms.push(it);
      marks += it.lone;
      continue;
    }
    const prev = items[i - 1], next = items[i + 1];
    if (it.kind === "bond") {
      if (prev?.kind !== "atom" && prev?.kind !== "colon") return null;
      // vez mora biti med atomoma (dvopičje ob vezi spada k atomu na drugi strani)
      const left = prev?.kind === "atom" ? prev : items[i - 2];
      const right = next?.kind === "atom" ? next : items[i + 2];
      if (left?.kind !== "atom" || right?.kind !== "atom") return null;
      left.bonds += it.order;
      right.bonds += it.order;
      continue;
    }
    // dvopičje: k atomu, ob katerem stoji; med dvema atomoma (»H:H«) ali dvema vezema ga ne beremo
    const pa = prev?.kind === "atom", na = next?.kind === "atom";
    if (pa && na) return null;
    if (!pa && !na) return null;
    (pa ? prev : next).lone += it.n;
    marks += it.n;
  }
  if (atoms.length < 2 || !marks) return null;
  for (let i = 1; i < items.length; i++) if (items[i].kind === "atom" && items[i - 1].kind === "atom") return null;
  if (atoms.some((a) => a.bonds !== LEWIS_V[a.el])) return null;
  return atoms;
}
const LEWIS_N2 = String.raw`$\{:\}\mathrm{N}{\equiv}\mathrm{N}{:}$`.replace(/\\([{}])/g, "$1");
const LEWIS_MATH_RE = /\$\$([^$]+?)\$\$|\$([^$\n]+?)\$|\\\(([\s\S]+?)\\\)/g;
const LEWIS_PLAIN_ATOM = String.raw`(?::|··)*(?:H|C|N)(?::|··)*`;
const LEWIS_PLAIN_RE = new RegExp(String.raw`(?<![\p{L}\d:·.])(${LEWIS_PLAIN_ATOM}(?:\s?[≡=\-–—−]\s?${LEWIS_PLAIN_ATOM})+)(?![\p{L}\d·]|:\s*\p{L})`, "gu");
const DOTS_ONLY_RE = /^[\s·.:'|`]*[·.:][\s·.:'|`]*$/;
export function lewisIssue(answer, question = "") {
  let checked = 0;
  const lines = String(answer || "").split("\n");
  const asked = new Set();
  for (const m of String(question || "").matchAll(LEWIS_MATH_RE)) {
    const t = lewisTokens(m[1] ?? m[2] ?? m[3]);
    if (t) asked.add(t.join(""));
  }
  for (const m of String(question || "").matchAll(LEWIS_PLAIN_RE)) {
    const t = lewisTokens(m[1]);
    if (t) asked.add(t.join(""));
  }
  for (let li = 0; li < lines.length; li++) {
    const line = lines[li];
    if (SKIP_LINE.test(line) || /\\ce\s*\{/.test(line)) continue;
    const found = [];
    for (const m of line.matchAll(LEWIS_MATH_RE)) found.push({ src: m[0], toks: lewisTokens(m[1] ?? m[2] ?? m[3]) });
    const near = [lines[li - 2], lines[li - 1], lines[li + 1], lines[li + 2]].some((l) => l != null && DOTS_ONLY_RE.test(l));
    if (!near) {
      const plain = line.replace(LEWIS_MATH_RE, " ");
      for (const m of plain.matchAll(LEWIS_PLAIN_RE)) {
        // dvopičje na koncu je ločilo (»N≡N: trojna vez«, »Formula je N≡N:«), razen pri risbi s pari na obeh straneh
        if (m[1].endsWith(":") && !/^(?::|··)/.test(m[1])) continue;
        found.push({ src: m[1], toks: lewisTokens(m[1]) });
      }
    }
    for (const f of found) {
      if (!f.toks || asked.has(f.toks.join(""))) continue;
      const atoms = lewisAtoms(f.toks);
      if (!atoms) continue;
      checked++;
      const bad = atoms.find((a) => a.lone !== LEWIS_LONE[a.el]);
      if (!bad) continue;
      const want = LEWIS_LONE[bad.el];
      const el = LEWIS_NAME[bad.el];
      return {
        checked,
        issue: `the Lewis formula ${f.src} draws ${bad.lone} lone pair(s) on ${el}, but ${el} with ${bad.bonds} bond(s) has ${want} lone pair(s) (bonds + lone pairs = 4 pairs = 8 electrons; H: 1 pair). Every mark is one lone pair: each ":" beside the symbol and each \\ddot or \\overset/\\underset dot pair, so never put both a ":" and \\ddot for one pair. Redraw it, e.g. N₂ as ${LEWIS_N2}`,
      };
    }
  }
  return { checked, issue: null };
}

// Krog 7 (2026-11-12): križno pravilo brez krajšanja (»$\mathrm{Mg_2O_2}$« namesto MgO). Preveri samo preprosto
// ionsko formulo kovine s stalnim nabojem (Be, Mg, Ca, Sr, Ba, Zn 2+; Al 3+) in enostavnega aniona (O, S, N, P,
// SO₄, CO₃, SO₃, PO₄), ko sta indeksa natanko neskrajšani rezultat križnega pravila (indeks kovine = naboj aniona,
// indeks aniona = naboj kovine) in imata skupni delitelj. Molekulske spojine (H₂O₂, N₂O₄, C₂H₄), Hg₂Cl₂, Fe₂S₂ in
// peroksidi (Na₂O₂, BaO₂) zato izpadejo sami. Ne šteje: `SKIP_LINE`, vrstica s krajšanjem (tudi »poenostav«) ali
// besedo »namesto«, formula, katere skrajšana oblika je v odgovoru, in formula iz učenčevega sporočila.
const IONIC_CATION = { Be: 2, Mg: 2, Ca: 2, Sr: 2, Ba: 2, Zn: 2, Al: 3 };
const IONIC_ANION = { O: 2, S: 2, N: 3, P: 3, SO4: 2, CO3: 2, SO3: 2, PO4: 3 };
const SUB_DIGITS = "₀₁₂₃₄₅₆₇₈₉";
const IONIC_RE = /(?<![A-Za-z)\]])(Be|Mg|Ca|Sr|Ba|Zn|Al)(\d)(O|S|N|P|\((?:SO4|CO3|SO3|PO4)\))(\d)(?![A-Za-z\d(+\-−])/g;
// »križ« ne izpusti vrstice: »Po križnem pravilu dobimo Mg₂O₂.« je prav napaka, ki jo iščemo (pregled 1, PR #606).
const REDUCE_LINE_RE = /krajš|poenostav|(?<!\p{L})del(?:i|imo|iš)(?!\p{L})|razmerj|namesto/iu;
const ionicPlain = (t) =>
  String(t)
    .replace(/[₀-₉]/g, (d) => String(SUB_DIGITS.indexOf(d)))
    .replace(/\\(?:mathrm|text|ce|rm)\s*/g, "")
    .replace(/\\left|\\right/g, "")
    .replace(/_\{?\s*(\d)\s*\}?/g, "$1")
    .replace(/[{}]/g, "");
function ionicFormulas(text) {
  const out = [];
  for (const m of ionicPlain(text).matchAll(IONIC_RE)) {
    const an = m[3].replace(/[()]/g, "");
    const a = Number(m[2]), b = Number(m[4]);
    if (a !== IONIC_ANION[an] || b !== IONIC_CATION[m[1]] || a === 1) continue;
    const g = gcdInt(a, b);
    if (g < 2) continue;
    const ra = a / g, rb = b / g;
    const group = an.length > 1;
    const reduced = `${m[1]}${ra > 1 ? ra : ""}${group ? (rb > 1 ? `(${an})${rb}` : an) : `${an}${rb > 1 ? rb : ""}`}`;
    out.push({ src: m[0], reduced });
  }
  return out;
}
function gcdInt(a, b) {
  while (b) [a, b] = [b, a % b];
  return a;
}
export function subscriptIssue(answer, question = "") {
  let checked = 0;
  const text = String(answer || "");
  const asked = new Set(ionicFormulas(question).map((f) => f.src));
  const plainAll = ionicPlain(text);
  for (const line of text.split("\n")) {
    if (SKIP_LINE.test(line) || REDUCE_LINE_RE.test(line)) continue;
    for (const f of ionicFormulas(line)) {
      if (asked.has(f.src)) continue;
      checked++;
      if (new RegExp(`(?<![A-Za-z)\\]\\d])${f.reduced.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")}(?![A-Za-z\\d(])`).test(plainAll)) continue;
      return {
        checked,
        issue: `the formula ${f.src} keeps the subscripts unreduced; an ionic formula gives the smallest whole-number ratio of ions, so the cross rule ends by reducing them: ${f.src} → ${f.reduced} (Mg²⁺ + O²⁻ → Mg₂O₂ → MgO)`,
      };
    }
  }
  return { checked, issue: null };
}

// Krog 8 (2026-11-12): razmerje ionov, ki ne da vsote nabojev 0 (»na 2 iona Mg²⁺ en ion O²⁻« pri MgO; ponovitev po
// #606). Preveri samo stavek z »na«, v katerem sta natanko dva iona s števcem in zapisanim nabojem (»2 iona Mg²⁺«,
// »en $\mathrm{O^{2-}}$«), en kation in en anion: števec · naboj mora biti na obeh straneh enak. Ne šteje: `SKIP_LINE`
// (»bi«, »če«, »napačn«, vprašanje …), stavek z »ne«/»ni«/»namesto«, razmerje iz učenčevega sporočila. Znane
// zgrešitve: ioni brez zapisanega naboja ali z imenom (»dva magnezijeva iona«), razmerje brez »na« ali v ulomku.
const COUNT_WORDS = { en: 1, ena: 1, eno: 1, eden: 1, enega: 1, enemu: 1, one: 1, dva: 2, dve: 2, dveh: 2, dvema: 2, two: 2, trije: 3, tri: 3, treh: 3, trem: 3, three: 3, štirje: 4, štiri: 4, štirih: 4, four: 4, pet: 5, petih: 5, šest: 6, šestih: 6 };
const SUP = { "⁰": "0", "¹": "1", "²": "2", "³": "3", "⁴": "4", "⁵": "5", "⁶": "6", "⁷": "7", "⁸": "8", "⁹": "9", "⁺": "+", "⁻": "-" };
const ionPlain = (t) =>
  String(t)
    .replace(/\\(?:mathrm|text|ce|rm)\s*/g, "")
    .replace(/\\left|\\right|\$/g, "")
    .replace(/[⁰-⁹¹²³⁺⁻]+/g, (m) => "^" + [...m].map((c) => SUP[c]).join(""))
    .replace(/[₀-₉]/g, (d) => String(SUB_DIGITS.indexOf(d)))
    .replace(/_\{?\s*(\d)\s*\}?/g, "$1")
    .replace(/[{}]/g, "")
    .replace(/[−–]/g, "-");
const ION_MENTION_RE = new RegExp(
  `(?<![\\p{L}\\d])(\\d|${Object.keys(COUNT_WORDS).join("|")})\\s+(?:ion\\p{L}*\\s+)?([A-Z][A-Z\\d]*)\\^(\\d?)([+-])(?![\\d+-])`,
  "giu",
);
// Navedba zmote (»Praviš, da …«, »Mnogi mislijo …«, »Recimo, da …«) ni trditev tutorja (pregled #610).
const RATIO_SKIP_RE = /(?<!\p{L})(ne|ni|nista|niso|namesto|not|instead|praviš|pravite|trdiš|trdite|recimo|denimo|kaj pa)(?!\p{L})|misli|zmotn/iu;
function ionRatios(text) {
  const out = [];
  for (const line of ionPlain(text).split("\n")) {
    if (SKIP_LINE.test(line)) continue;
    for (const clause of line.split(/[.;!](?!\d)/)) {
      if (!/(?<!\p{L})(na|per)(?!\p{L})/iu.test(clause) || RATIO_SKIP_RE.test(clause)) continue;
      const ions = [...clause.matchAll(ION_MENTION_RE)].map((m) => ({
        n: /^\d$/.test(m[1]) ? Number(m[1]) : COUNT_WORDS[m[1].toLowerCase()],
        ion: m[2],
        q: Number(m[3] || 1),
        sign: m[4],
        src: m[0].trim(),
      }));
      if (ions.length !== 2 || ions[0].sign === ions[1].sign || ions.some((i) => !i.n)) continue;
      out.push(ions);
    }
  }
  return out;
}
export function ionRatioIssue(answer, question = "") {
  let checked = 0;
  const asked = new Set(ionRatios(question).map((r) => r.map((i) => `${i.n}${i.ion}`).join("/")));
  for (const r of ionRatios(answer)) {
    if (asked.has(r.map((i) => `${i.n}${i.ion}`).join("/"))) continue;
    checked++;
    const [a, b] = r;
    if (a.n * a.q === b.n * b.q) continue;
    const g = gcdInt(a.q, b.q);
    const sa = a.sign === "+" ? "+" : "−", sb = b.sign === "+" ? "+" : "−";
    return {
      checked,
      issue: `"${a.src} … ${b.src}" gives charges ${sa}${a.n * a.q} and ${sb}${b.n * b.q}, which do not add up to 0; the ion ratio must balance the charges: ${b.q / g} ${a.ion} per ${a.q / g} ${b.ion} (e.g. MgO: one Mg²⁺ per one O²⁻, +2 − 2 = 0; Al₂O₃: 2 · (+3) + 3 · (−2) = 0). In the cross rule the anion's charge becomes the cation's subscript and the cation's charge the anion's subscript, then reduce and check the sum`,
    };
  }
  return { checked, issue: null };
}

// Temperaturi iz naloge v °C, v odgovoru zapisani kot kelvini v razliki (»$20\,\text{K} - 0\,\text{K}$«).
const plainTex = (t) =>
  String(t)
    .replace(/\{,\}/g, ",")
    .replace(/\\(?:text|mathrm)\{\s*([KC])\s*\}/g, "$1")
    .replace(/\^\s*\{?\s*\\circ\s*\}?|\\degree/g, "°")
    .replace(/\\[,;:! ]|~/g, " ")
    .replace(/−|–|\\minus/g, "-");
export function celsiusIssue(answer, question = "") {
  const q = plainTex(question);
  const celsius = new Set([...q.matchAll(/(-?\d+(?:[.,]\d+)?)\s*°\s*C/g)].map((m) => m[1].replace(".", ",")));
  if (!celsius.size) return { checked: 0, issue: null };
  const kelvinInTask = new Set([...q.matchAll(/(-?\d+(?:[.,]\d+)?)\s*K(?![a-zA-Z])/g)].map((m) => m[1].replace(".", ",")));
  let checked = 0;
  for (const seg of String(answer || "").matchAll(/\$\$([\s\S]+?)\$\$|\$([^$\n]+?)\$/g)) {
    const tex = plainTex(seg[1] ?? seg[2]);
    for (const m of tex.matchAll(/(?<![\d.,])(\d+(?:,\d+)?)\s*K\s*-\s*\(?\s*(-?\d+(?:,\d+)?)\s*K(?![a-zA-Z])/g)) {
      const [a, b] = [m[1], m[2]];
      if (!celsius.has(a) || !celsius.has(b) || kelvinInTask.has(a) || kelvinInTask.has(b)) continue;
      checked++;
      const d = Number(a.replace(",", ".")) - Number(b.replace(",", "."));
      return {
        checked,
        issue: `the task gives ${a} °C and ${b} °C, but the answer writes them as ${a} K and ${b} K; the difference is $${a}\\,°\\text{C} - ${b.startsWith("-") ? `(${b}\\,°\\text{C})` : `${b}\\,°\\text{C}`} = ${String(d).replace(".", ",")}\\,\\text{K}$, while ${a} K itself would be ${String(Number(a.replace(",", ".")) - 273).replace(".", ",")} °C`,
      };
    }
  }
  return { checked, issue: null };
}

// ---------------------------------------------------------------------------
// 3. Pregled z modelom, »če je potrebno«

const val = (x) => (typeof x === "function" ? x() : x);

// Pri SŠ (po izbiri OŠ) model pregleda odgovor z dodatno vajo ali z okvirjem »Zapomni si« v rešeni nalogi
// (j, 2026-11-11, meritev 10. 11.: 11 od 13 napak je bilo v trditvah in dodatnih vajah, ki jih koda ne preveri).
// Vaja: oznaka z dvopičjem v svoji vrstici (»**Vaja:**«, ki jo zahteva prompt, »Dodatna vaja:«, »Za vajo:«,
// »Practice:«). Sam okvir »Zapomni si« je v večini razlag, zato šteje le ob oznaki rešene naloge (Podatki,
// Iščemo ali Preverba iz vzorca za računske naloge).
const BOX_RE = /📌|zapomni si/iu;
const SOLVED_RE = /(?:^|\n)[ \t>*_\d.]*(?:podatki|iščemo|preverba)[*_ \t]*[:：]/iu;
// Načrt poskusa v odgovoru (»Boljši načrt«, »Izboljšan načrt«, »načrt poskusa«, kontrolna skupina). Pregled PR #848: tudi
// odgovor samo z načrtom (brez vaje ali okvirja) gre v pregled (j: natančnost).
const PLAN_RE = /(?<!\p{L})(?:(?:boljši|izboljšan\p{L}*|popravljen\p{L}*|nov\p{L}*)\s+načrt|načrt\p{L}*\s+poskus\p{L}*|kontroln\p{L}*\s+skupin\p{L}*|improved\s+plan|experimental\s+design)/iu;
export const hasPlan = (answer) => PLAN_RE.test(String(answer || ""));
export const hasClaims = (answer) => {
  const a = String(answer || "");
  return EXERCISE_RE.test(a) || PLAN_RE.test(a) || (BOX_RE.test(a) && SOLVED_RE.test(a));
};

// Stopnje, kjer model pregleda odgovor z vajo ali okvirjem tudi brez tveganja (privzeto SŠ; OŠ z EVKLID_LIVE_REVIEW_OS=1).
export const claimReviewFor = (stopnja) =>
  stopnja === "SS" ? process.env.EVKLID_LIVE_REVIEW_SS !== "0" : stopnja === "OS" ? process.env.EVKLID_LIVE_REVIEW_OS === "1" : false;

const envNum = (name, def) => {
  const raw = process.env[name];
  const v = Number(raw === undefined || raw === "" ? def : raw);
  return Number.isFinite(v) ? v : def;
};
// Del dnevne meje za pregled pri SŠ/OŠ (vrsta »preverjanje-sola«; šteje tudi v skupno mejo), da šolski pregledi ne
// porabijo vsega za tekmovanja in fakulteto. Privzeto pol skupne meje; negativno = brez posebne meje.
export const LIVE_REVIEW_SS_DAILY_USD = () => {
  const total = LIVE_CHECK_DAILY_USD();
  return envNum("EVKLID_LIVE_REVIEW_SS_DAILY_USD", total < 0 ? -1 : total / 2);
};
// Največ toliko pregledov na učenca na dan (vse stopnje); negativno = brez meje.
export const LIVE_REVIEW_PER_PUPIL = () => envNum("EVKLID_LIVE_REVIEW_PER_PUPIL", 6);
// Rok za en pregled (ms); po njem odgovor ostane brez pregleda.
export const LIVE_REVIEW_TIMEOUT_MS = () => envNum("EVKLID_LIVE_REVIEW_TIMEOUT_MS", 25_000);
// Rezerva enega pregleda v dnevnem bazenu aplikacije (USD): pričakovani strošek, ne najslabši primer (~0,10 $ pri
// 8000 izhodnih žetonih), sicer bi meja 0,30 $ (šolski del 0,15 $) ustavila pregled že pri ~0,05–0,20 $ porabe.
// Klici v teku se štejejo, zato vzporedni pregledi mejo presežejo največ za razliko do dejanskega stroška.
// Meja učenca (marža ≥ 75 %) ostane rezervirana po najslabšem primeru (checkReserveUsd v server/app.js).
export const LIVE_REVIEW_POOL_RESERVE_USD = () => envNum("EVKLID_LIVE_REVIEW_RESERVE_USD", 0.02);
// Vrsti porabe pregleda: »preverjanje« (tekmovanja, fakulteta, podrobna razlaga) in »preverjanje-sola« (SŠ/OŠ).
export const REVIEW_KINDS = ["preverjanje", "preverjanje-sola"];
export const reviewKindFor = (risky) => (risky ? "preverjanje" : "preverjanje-sola");

/**
 * Meje za rezervacijo pregleda (usage.hold(null, caps)): skupna dnevna meja za obe vrsti in pri SŠ/OŠ še šolski
 * del. Rezervacija šteje klice v teku, zato vzporedni pregledi meje ne prekoračijo.
 * spent(kinds) → USD danes za te vrste.
 */
export function reviewPoolCaps({ school, spent }) {
  return () => {
    const caps = [];
    const total = LIVE_CHECK_DAILY_USD();
    if (total >= 0) caps.push({ key: "app:preverjanje", usd: total, spent: spent(REVIEW_KINDS) });
    const ss = LIVE_REVIEW_SS_DAILY_USD();
    if (school && ss >= 0) caps.push({ key: "app:preverjanje-sola", usd: ss, spent: spent(["preverjanje-sola"]) });
    return caps;
  };
}

/**
 * Ali odgovor pregleda še model. level (raven proračuna, server/proracun.js) je lahko funkcija.
 * risky (tekmovanja, fakulteta, »Razloži podrobneje«): vedno, tudi če je koda preverila račune (koda preveri
 * števila, ne trditev; prejšnji argument »checked« je zato odstranjen). claimLevel (SŠ, po izbiri OŠ): samo
 * odgovor z vajo ali okvirjem v rešeni nalogi (claims). Dnevne meje in meja na učenca: reviewBlock in rezervacija.
 */
export function needsReview({ model, lite, premium, level, risky, claims = false, claimLevel = false, answerLength }) {
  if (!liveCheckOn() || lite || !premium) return false;
  if (!risky && !(claimLevel && claims)) return false;
  if (!/haiku/i.test(String(model || ""))) return false;
  if (answerLength < 120) return false; // kratka vprašanja učencu (»Kaj bi naredil zdaj?«) nimajo kaj preveriti
  return val(level) > 0; // varčni način ali ustavljen proračun
}

/**
 * Meja, ki ustavi sicer upravičen pregled: "ucenec" (pregledov učenca danes), "sola" (šolski del), "dan" (skupna
 * meja) ali null. Rezervacija (reviewPoolCaps) je dokončna; to je hiter pregled za razlog v dnevniku.
 */
export function reviewBlock({ school, pupilToday, spent, needUsd = 0 }) {
  const per = LIVE_REVIEW_PER_PUPIL();
  if (per >= 0 && val(pupilToday) >= per) return "ucenec";
  const ss = LIVE_REVIEW_SS_DAILY_USD();
  const over = (used, cap) => used >= cap || used + needUsd > cap;
  if (school && ss >= 0 && over(spent(["preverjanje-sola"]), ss)) return "sola";
  const total = LIVE_CHECK_DAILY_USD();
  if (total >= 0 && over(spent(REVIEW_KINDS), total)) return "dan";
  return null;
}

// Števec preskočenih pregledov (kv »pregledi_preskoceni«): { "2026-11-11": { "SS": { "dan": 3, "rok": 1 } } },
// zadnjih 60 dni. Iz njega se po pilotu nastavi meja (docs/stroski-ai.md). Napaka pri zapisu ne ustavi odgovora.
export const SKIP_KV = "pregledi_preskoceni";
export function noteReviewSkip(db, stopnja, reason) {
  try {
    const day = new Date().toISOString().slice(0, 10);
    const cur = JSON.parse(db.prepare("SELECT value FROM kv WHERE key = ?").get(SKIP_KV)?.value || "{}");
    const lvl = ((cur[day] ||= {})[stopnja] ||= {});
    lvl[reason] = (lvl[reason] || 0) + 1;
    for (const d of Object.keys(cur).sort().slice(0, -60)) delete cur[d];
    db.prepare("INSERT OR REPLACE INTO kv (key, value) VALUES (?, ?)").run(SKIP_KV, JSON.stringify(cur));
  } catch {
    // brez tabele kv (stara baza v testu)
  }
}

// ---------------------------------------------------------------------------
// 4. Sodba o učenčevem koraku

// Učenčevo sporočilo je rezultat ali trditev, o kateri bo inštruktor sodil: število, enačba, zapis
// z »=«, ali odgovor (ne vprašanje) na inštruktorjevo vprašanje.
// Brez dvoumnih zaporednih \s* v ponovljeni skupini (pregled prevzema 2: »x = 5« + 18 × » ne« + » y?« je trajalo > 30 s):
// enota ne sme biti beseda repa (»ne«, »ali« …), med deli je vejica ali presledek (ne oboje kot dva \s*), rep največ 3-krat,
// sporočilo največ CQ_MAX znakov. Za besedo repa ni nove vrednosti (pregled prevzema 3: »x = 4 ali x = 6?« je vprašanje).
// Pregled prevzema 5: kot prezrta sodba šteje le izrecna potrditev (sodba-koraka.js, verdictIgnored, »asked«).
const CQ_TAIL_WORD = String.raw`(?:ali|ne|prav|kajne|a ne|res|right)(?![\p{L}])`;
const CQ_NUM = String.raw`[-−+]?\d+(?:[.,]\d+)?(?:\s*\/\s*\d+)?(?:\s*(?!${CQ_TAIL_WORD})[A-Za-zµΩ]{1,4}(?:\/[A-Za-z]{1,3})?[²³]?(?![\p{L}]))?`;
const CQ_LHS = String.raw`(?:[a-zA-Z](?:_?\{?\d\}?)?|\d+[a-zA-Z]|[\d(][\d.,+\-−*·×:/()^ ]{0,60}?)`;
const CQ_VAL = String.raw`(?:${CQ_LHS}\s*(?:=|je)\s*${CQ_NUM}|${CQ_NUM})`;
const CQ_MAX = 120;
const CLAIM_QUESTION = new RegExp(
  String.raw`^(?:(?:a|ali)\s+)?(?:je\s+)?(?:(?:mogoče|morda|menda|torej|potem|rezultat(?:\s+je)?|to\s+je)\s*)?${CQ_VAL}(?:(?:\s*,\s*|\s+)${CQ_TAIL_WORD}){0,3}\s*\?+$`,
  "iu",
);
export function isClaim(text, prevTutor = "") {
  const t = String(text || "").trim();
  if (!t || t.length > 1500) return false;
  // Vprašanje ni trditev, razen če je VSE sporočilo predlog vrednosti ali rezultata (»x = 5?«, »je 7 · 8 = 54?«,
  // »mogoče 12?«, »x = 4, ne?«): tak negotov odgovor je trditev, o kateri inštruktor sodi (AUDIT-059). Vprašanje z
  // drugimi besedami (»Kaj dobim, če je x = 5?«, »Lahko narediš še eno z x = 2?«, »Kaj pa 3x = 15?«) ostane vprašanje.
  if (/\?\s*$/.test(t)) return t.length <= CQ_MAX && CLAIM_QUESTION.test(t.replace(/\s+/g, " "));
  if (/\d|=/.test(t)) return true;
  return /\?\s*$/.test(String(prevTutor || "").trim()) && /\p{L}{2,}/u.test(t);
}

// Inštruktorjev odgovor izreče sodbo o učenčevem koraku (potrdi ali zavrne).
// Gemini 18. 11.: sam »Prav!«, »Dobro, zdaj …«, »Lepo.« sodbe niso sprožili, zato je napačna potrditev šla mimo pregleda.
const VERDICT_RE =
  /(?<!\p{L})(?:točno|tako je|pravilno|pravilen|pravilna|pravilni|prav|dobro|lepo|natanko|perfektno|drži|res je|bravo|odlično|super|izvrstno|krasno|ni (?:čisto |povsem |še |ravno )?(?:prav|pravilno|res|tako|to|enako)|narobe|napačn\p{L}*|napak\p{L}*|ne drži|ne velja|zmotil\p{L}*|skoraj|correct|incorrect|exactly|right|wrong|not quite|almost)(?!\p{L})/iu;
// Kratka potrditev ali zavrnitev na začetku stavka (»Da, …«, »Ja.«, »Seveda!«, »Okej, …«, »Tako.«, »Ne, …«, »Ni čisto: …«).
const VERDICT_OPEN_RE = /(?:^|[.!?:\n]\s*)[\s>*_"'»«„“(]*(?:da|ja|seveda|okej|ok|tako|ne|ni čisto|ni povsem|yes|good|great|nice|well done|no|nope)(?=[\s,.!:;—–-]|$)/imu;
export const givesVerdict = (answer) => {
  const head = String(answer || "").slice(0, 600);
  return VERDICT_RE.test(head) || VERDICT_OPEN_RE.test(head);
};

// Učenčeva vrednost neznanke ali rezultata (»x = 3«, »x1 = 2, x2 = -2«, golo število »11/12«).
// Vrednost, ki ji sledi zavrnitev (»x = 3, x = -3 ni rešitev«, »x = 1 ne ustreza«, »x = 1 odpade«), ni učenčev
// odgovor: v trditvah ne šteje, za popolnost odgovora tudi ne (slepi nabor 6. 12.: zavrnjena prava rešitev je bila
// »pravilno« namesto »nepopolno«).
export const REJECTED_AFTER =
  /^[ \t]*[,;)]?[ \t]*(?:pa |že |tudi |seveda |torej |zato )?(?:(?:ni|ne)\s+(?:rešitev|rešitve|ustreza\p{L}*|velja\p{L}*|dobr\p{L}*|pravil\p{L}*|mogoč\p{L}*|možn\p{L}*|šteje|pride\s+v\s+poštev|v\s+definicijsk\p{L}*)|odpad\p{L}*|izpad\p{L}*|zavrž\p{L}*|zavrn\p{L}*|je\s+(?:napačn\p{L}*|odveč\p{L}*|lažn\p{L}*|navidezn\p{L}*))(?!\p{L})/iu;
// Vprašanje (»x = -3 ni rešitev?«, »… je odveč?«) ni zavrnitev, le dvom (pregled).
export const rejectedAfter = (s, end) => {
  const rest = String(s).slice(end);
  return REJECTED_AFTER.test(rest) && !/^[^.!?\n]*\?/.test(rest);
};

function claimValues(text, vars) {
  // »1 247«, »1\,247« je eno število (tisočice), ne 1 in 247
  // »1.234,5« (pika za tisočice, vejica za decimalke) je nedvoumen: 1234,5
  // »\frac{5}{2} x«, »\frac{5}{2}\,x«, »\left(\frac{5}{2}\right) x«, »$\frac{5}{2}$ x«, »(2+1) x« (presledek za ulomkom ali
  // številskim oklepajem) je še vedno koeficient: presledek odpade. »a) x = 4« in »(po deljenju) x = 4« ostaneta (pregled).
  const COEF_GAP = /(\\[dt]?frac\{[^{}]*\}\{[^{}]*\}(?:\\right\))?\$?|\([\d\s+\-−*·/.,^]*\d[\d\s+\-−*·/.,^]*\)\$?)(?:\\[,;: ]|~|[ \t])+(?=[a-zA-Z](?![a-zA-Z]))/g;
  const t = joinThousands(String(text).replace(COEF_GAP, "$1").replace(/\$/g, "").replace(/(\d)\{,\}(?=\d)/g, "$1,").replace(/(\d)(?:\\[,;: ]|~|\{\\,\})(?=\d{3}(?!\d))/g, "$1 "))
    .replace(/(?<![\d.,])\d{1,3}(?:\.\d{3})+(?=,\d)/g, (m) => m.replace(/\./g, ""))
    .replace(/\s*=\s*/g, "=");
  // Vrednost, ki ji sledi operator ali črka (»x = 6 - 3«, »x = 2x - 1«, »x = 12 : 4«), je vmesni korak, ne rezultat:
  // o njem sodi model. Pri večkratni navedbi iste neznanke šteje zadnja (»x = 6 … torej x = 3«).
  const byKey = new Map();
  // Neznanka s koeficientom pred njo (»\frac{5}{2}x = 10«, »(a+1)x = 4«, »2 \cdot x = 6«) je prepisana enačba, ne
  // rezultat »x = 10« (AUDIT-113): tik pred črko ni zaklepaja, ne števila ali zaklepaja z znakom za množenje.
  // »a) x = 4«, »\text{torej } x = 4« in »(drži)\nx = 4« ostanejo rezultat (presledek, pregled).
  // »x = ±2«, »x = \pm 2«: obe vrednosti (AUDIT-092); sodi se, kot da bi učenec napisal obe.
  for (const m of t.matchAll(/(?<![\p{L}\d}\])])(?<![\d}\])][ \t]*(?:[*·×]|\\cdot)[ \t]*)([a-zA-Z])(?:_?\{?(\d)\}?)?=(?:±|\\pm|\+-|\+\/-)\s*(\d+(?:[.,]\d+)?(?:\/\d+)?)(?![\d\/\p{L}!]|[.,]\d)(?![ \t]*(?:[-+*/:·×÷^=(\\±]|i(?!\p{L})))/gu)) {
    if (!vars.includes(m[1]) || rejectedAfter(t, m.index + m[0].length)) continue;
    byKey.set(`${m[1]}${m[2] || ""}+`, { v: m[1], val: m[3], shown: `±${m[3]}` });
    byKey.set(`${m[1]}${m[2] || ""}-`, { v: m[1], val: `-${m[3]}`, shown: `±${m[3]}` });
  }
  for (const m of t.matchAll(/(?<![\p{L}\d}\])])(?<![\d}\])][ \t]*(?:[*·×]|\\cdot)[ \t]*)([a-zA-Z])(?:_?\{?(\d)\}?)?=([-+]?\s*(?:\d{1,3}(?:\.\d{3})+(?!\d)|\d+(?:[.,]\d+)?(?:\/\d+)?|[.,]\d+))(?![\d\/\p{L}!]|[.,]\d)(?![ \t]*(?:[-+*/:·×÷^=(\\±]|i(?!\p{L})))/gu)) {
    if (vars.includes(m[1]) && !rejectedAfter(t, m.index + m[0].length)) byKey.set(m[1] + (m[2] || ""), { v: m[1], val: m[3].replace(/\s+/g, "") });
  }
  const out = [...byKey.values()];
  if (out.length) return out;
  // Golo število kot celotno sporočilo (»mislim da 58«): samo pri računu brez neznank. Pri enačbi je
  // lahko vmesni korak (»8« za 2x = 8), zato tam brez sodbe kode.
  const bare = /^(?:[\p{L}\s,]{0,30}?)([-+]?(?:\d{1,3}(?:\.\d{3})+|\d+(?:[.,]\d+)?(?:\/\d+)?))(?:\s*\.|\s+!)?$/u.exec(t); // »4!« je fakulteta (AUDIT-309)
  if (bare && vars.length === 1 && vars[0] === "r") return [{ v: "r", val: bare[1] }];
  return out;
}

// Možna branja učenčeve vrednosti: »1.250« → 1.250 ali 1250, »1.250.000« → samo 1250000,
// »0.250« → samo 0,250 (tisočice se ne začnejo z 0), drugo ostane, kot je.
export function claimReadings(val) {
  const v = String(val).replace(/\s+/g, "");
  if (/^[-+]?[1-9]\d{0,2}(?:\.\d{3}){2,}$/.test(v)) return [v.replace(/\./g, "")];
  if (/^[-+]?[1-9]\d{0,2}\.\d{3}$/.test(v)) return [v, v.replace(/\./g, "")];
  return [v];
}

// Reševalnik je pokazal, da enačba nima realne rešitve: [neznanka] ali null.
export function noSolution(p) {
  const a = String(p.answerTex || "").trim();
  const m = /^([a-zA-Z])\s*\\in\s*\\emptyset$/.exec(a);
  if (m) return [m[1]];
  if (!/^D\s*<\s*0$/.test(a)) return null;
  const letters = [...new Set(String(p.problem || "").match(/(?<![a-zA-Z])[a-zA-Z](?![a-zA-Z])/g) || [])];
  return letters.length === 1 ? letters : null;
}

/**
 * Sodba kode o učenčevem rezultatu, če je naloga iz prvega sporočila znana (presolve) in učenec navede
 * vrednost. Vrne opombo za model (pravilno ali napačno z rešitvijo) ali null, če koda ne more soditi.
 */
// Gol napačen rezultat (AUDIT-120, usklajeno z vrstico poziva o golem rezultatu): inštruktor vpraša po koraku, ki
// najverjetneje da učenčevo število, ne po vsem postopku. Kadar koda pozna obe vrednosti, opomba imenuje vzorec.
export const RESULT_ONLY =
  "if the student sent only a result without working, ask one short question about the step that most likely gives their number (for example a sign, a factor 2, a reciprocal, a unit conversion or the order of operations) instead of asking for all the working; if no step plausibly gives their number, ask how they got it";
const SLIP_EN = {
  "chk.sign": "the right value with the opposite sign",
  "chk.magnitudeBig": "the right value times a power of ten (a unit conversion or the decimal point)",
  "chk.magnitudeSmall": "the right value divided by a power of ten (a unit conversion or the decimal point)",
  "chk.reciprocal": "the reciprocal of the right value (a division in the wrong order)",
  "chk.factor2Big": "twice the right value (a factor 2 too many, such as ½ left out or a diameter for a radius)",
  "chk.factor2Small": "half the right value (a factor 2 missing)",
  "chk.inverseOp": "what multiplying instead of dividing, or the other way round, gives (such as a conversion factor applied in the wrong direction)",
};
/** Vrstica za opombo: učenčevo število ustreza tipičnemu zdrsu glede na pravo vrednost, ali "". */
// Učenčevo število je v vrstici, da je jasno, na katero od več napak se nanaša (pregled #1266).
export function slipNote(student, right, shown = String(student)) {
  if (!Number.isFinite(student) || !Number.isFinite(right)) return "";
  const c = diagnose({ value: right }, { value: student, decimals: 6, unit: "" }).mistake?.code;
  // obratna operacija le pri vsaj treh veljavnih mestih zapisa (»13« za 1 je naključje; kot v Vadnici, pregled #1266)
  if (c === "chk.inverseOp" && String(shown).replace(/\D/g, "").replace(/^0+/, "").length < 3) return "";
  return c && SLIP_EN[c] ? `The student's number ${shown} is ${SLIP_EN[c]}: if they sent no working, ask about that step; do not state the right value or the ratio.\n` : "";
}

export function claimNote(text, pre) {
  const problems = (pre?.problems || []).filter((p) => p.type === "equation" || (p.type === "arith" && !p.narrow));
  if (problems.length !== 1) return null;
  const p = problems[0];
  let vars = p.type === "arith" ? ["r"] : [...new Set([...String(p.answerTex || "").matchAll(/([a-zA-Z])(?:_\{?\d+\}?)?\s*=/g)].map((m) => m[1]))];
  // AUDIT-092: enačba brez realne rešitve ($x^6 = -64$ → $x \in \emptyset$, $x^2 = -4$ → $D < 0$). Vsako učenčevo
  // vrednost spodaj vstavi verifyAi, zato zadošča neznanka iz rešitve ali edina črka naloge.
  const none = p.type === "equation" ? noSolution(p) : null;
  // Pri nalogi brez rešitve je vrednost v razlagi (»x = 2 ni rešitev«, »če bi bil x = 2«) preizkus, ne odgovor: le golo sporočilo.
  if (none && !vars.length) {
    if (!/^[\s$]*[a-zA-Z](?:_?\{?\d\}?)?\s*=\s*(?:±|\\pm|\+-|\+\/-)?\s*[-+]?\d+(?:[.,]\d+)?(?:\/\d+)?[\s$]*(?:[.!][\s$]*)?$/.test(String(text))) return null;
    vars = none;
  }
  if (!vars.length) return null;
  const claims = claimValues(text, vars);
  if (!claims.length) return null;
  let wrong = null;
  let slip = "";
  for (const c of claims) {
    // »1.250« je lahko 1250 (pika za tisočice) ali 1,25 (decimalna pika): pravilno, če je pravilno katero koli
    // branje; če ni nobeno, koda ne sodi (raje brez sodbe kot napačna sodba).
    const vals = claimReadings(c.val);
    if (p.type === "arith") {
      const y = num(texToText(String(p.answerTex)));
      if (y === null) return null;
      const hit = vals.some((val) => {
        const x = num(val); // AUDIT-237: zaokrožena ali odrezana vrednost, ne katera koli v eni enoti zadnjega mesta
        return x !== null && zaokrozitev(x, val, y) === "da";
      });
      // Drugačno število je lahko vmesni rezultat (»56« za 7 · 8 pri 7 · 8 + 2): o napaki sodi model, ne koda.
      if (!hit) return null;
    } else {
      const sols = solverValues(p.answerTex);
      let [right, unsure] = [false, false];
      for (const val of vals) {
        const r = verifyAi(p.problem, { kind: "equation", variable: c.v, solutions: [val] });
        if (r.reason === "parse") return null;
        const k = sodbaPribliznih(sodbaResitve(r, c.v, num(val), val, sols, /\\approx/.test(p.answerTex)), p, c.v, val, r); // AUDIT-240, 289, 308, 325
        [right, unsure] = [right || k === "da", unsure || k === "nejasno"]; // AUDIT-237: »2,4« za 2,5 ni zaokrožitev; »1,42« za √2 brez sodbe kode
      }
      if (!right) {
        if (vals.length > 1 || unsure) return null;
        wrong = `${c.v} = ${c.shown || c.val}`;
        if (sols.length === 1) slip = slipNote(num(vals[0]), sols[0].x, c.shown || c.val);
      }
    }
  }
  const task = p.type === "arith" ? `$${p.problemTex} = ${p.answer}$` : none ? `that $${p.problemTex}$ has no real solution` : `$${p.problemTex}$ → $${p.answer}$`;
  const finding = wrong ? `the student's result ${wrong} is WRONG; the exact result of the task is ${task}` : `the student's result is CORRECT (exact result of the task: ${task})`;
  return (
    `<${NOTE_TAG}>\nAn exact check compared the student's last message with the task: ${finding}.\n` +
    slip +
    `Your reply must agree with this check: never confirm a wrong result and never reject a correct one. For a wrong result: ${RESULT_ONLY}; otherwise show the step where it fails. In način A never state the final result or the full solution. Never mention a program, a check or this note.\n` +
    `</${NOTE_TAG}>`
  );
}

// Meritev 19. 11. (scripts/meri-prav-matura.mjs, brezplačni paket): pregled je spustil »Pravilno, Ana.« pred namigom o
// napaki, dvom o pravilnem računu (»ali je 61 : 1,22 res 50?«) in namig na napačno mesto; zato izrecno v navodilih.
const VERDICT_SYSTEM = `You check one thing in an AI tutor's reply to a school or university student: whether the tutor judged the student's last message correctly.
You get the tutor's previous message (context), the student's message and the tutor's reply, in any language.
First work out yourself, independently and carefully, whether the student's statement, result or step is right (recompute every number, check every fact and unit). Then compare with the tutor's judgement.
It is an error if the tutor confirms something wrong, rejects or "corrects" something right, or states a wrong value or fact in its reply. Opening with praise or a confirmation (»Pravilno«, »Prav«, »Tako je«, »Dobro«) of a message that is wrong, or of an answer that leaves out solutions, is an error even when a hint about the error follows later (confirming only a named part that is really right, such as »x = 5 je res rešitev«, is fine); so is casting doubt on a right result or step (saying it has an error, or asking the student to re-check a correct calculation as if it were wrong), and so is pointing at a wrong place while the real error is elsewhere. Teaching style, hints, questions, asking for the student's working and leaving steps to the student are fine. A partially right answer that the tutor treats as partially right is fine. If you cannot decide with certainty, reply OK.
Reply with exactly one line: OK, or NAPAKA: <at most two sentences: whether the student's statement is right or wrong and why, with the correct value, and what the tutor got wrong>.`;

// Dnevna meja za pregled sodb z modelom (USD, vrsta »sodba«, ločen števec od vrste »preverjanje«); negativno = brez meje.
export const VERDICT_DAILY_USD = () => {
  const raw = process.env.EVKLID_VERDICT_DAILY_USD;
  const v = Number(raw === undefined || raw === "" ? 2 : raw);
  return Number.isFinite(v) ? v : 2;
};

export function needsVerdictReview({ answer, lite, spentToday }) {
  if (!liveCheckOn() || lite || !givesVerdict(answer)) return false;
  const cap = VERDICT_DAILY_USD();
  return !(cap >= 0 && val(spentToday) >= cap);
}

/**
 * Razlog pregleda ali null. Samo izrecna NAPAKA na začetku; odrezan ali nejasen odgovor preverjevalca ni dovolj za popravek.
 * Zbere vse vrstice »NAPAKA: …« (pregled jih lahko vrne več ali več napak v eni vrstici, ločenih z »; «; meritev 18. 11.
 * po #835: popravljena je bila le ena od dveh napak), združi jih z »; « in odreže pri 600 znakih (parseVerdict: 300).
 */
export function reviewReason(r) {
  const text = String(r?.text || "");
  if (r?.verdict?.ok || !/^[\s*`_]*NAPAKA/i.test(text)) return null;
  const all = [...text.matchAll(/NAPAKA\s*:?\s*(.+)/gi)].map((m) => m[1].replace(/[*`_\s]+$/, "").trim()).filter(Boolean);
  return (all.join("; ").slice(0, 600) || r.verdict?.reason) ?? null;
}

/** Pregled sodbe s Sonnetom. Vrne { reason: ugotovitev preverjevalca ali null, cost }. */
export async function reviewVerdict({ context, student, answer, createFn = null, usage = null, studentId = null }) {
  const user = `TUTOR'S PREVIOUS MESSAGE:\n${String(context || "(none)").slice(0, 3000)}\n\nSTUDENT'S MESSAGE:\n${String(student || "").slice(0, 2000)}\n\nTUTOR'S REPLY:\n${String(answer || "").slice(0, 6000)}`;
  const r = await askModel(MODEL_MID, user, createFn, VERDICT_SYSTEM);
  const cost = usage ? usage.log(studentId, r.model, r.usage, "sodba") : 0;
  return { reason: reviewReason(r), cost };
}

// Opomba za ponovni odgovor po napačni sodbi.
export const verdictNote = (reason) =>
  `<${NOTE_TAG}>\nAn independent check of the student's last message found: ${String(reason).slice(0, 600)}\n` +
  `Your previous reply judged the student's message wrongly, so answer again from scratch, in agreement with this check: confirm what is right; for what is wrong, ${RESULT_ONLY}; otherwise show the step where it fails. In način A never state the final result or the full solution. Never mention a program, a check, a reviewer or this note.\n` +
  `</${NOTE_TAG}>`;

// Navodila preverjevalca iz server/verify.js in dodatek za vaje in trditve (meritev 10. 11.: bakterija 300 μm,
// »raztopljen« MgO, razvrščanje brez enolične rešitve, napačna trditev ob pravilnem rezultatu; meritev SŠ 18. 11.: »K > 1, prevladujejo produkti« za Kc z enoto, obrnjena deljivost v načrtu;
// meritev SŠ 18. 11. po #833: en primer posplošen v pravilo, vzrok le s spremljajočo lastnostjo, vaja z drugo vrednostjo za isti
// encim, neenake skupine v načrtu poskusa, dvoumno opozorilo; namenoma pomanjkljiv poskus v vaji ni napaka; meritev po #835:
// vaja z nemogočo vrednostjo (4 biti na nukleotid), trditev o zapisu 2n, zamenjana beseda, več napak v enem odgovoru).
export const LIVE_REVIEW_SYSTEM =
  CHECKER_SYSTEM +
  `
Also check, as strictly as the calculations:
- every practice exercise the tutor sets for the student: the quantities must be realistic (sizes, masses, speeds, concentrations that really occur), the substances and objects must behave as the exercise assumes (solubility, state, reactions, biology), the data must be consistent, it must have exactly one correct answer (in a classification every item fits exactly one group and every offered group is used), every value it assumes must be possible (a changed number must not contradict known facts or limits, such as how much information one symbol of a few possible kinds can carry; a value the exercise clearly states as hypothetical is fine), and it must not give the object of the task, under the same conditions, a value different from the task's;
- every side remark, »remember« box and check step, also when the final result is right: definitions, structures, charges, formulas, rules and statements about notation (what a symbol such as n, 2n or a unit stands for) must be correct, every sentence must say what is meant (a swapped word, unit or quantity that changes the meaning, e.g. »bite pretvorimo v bite« for bytes, is an error; spelling, grammar, style and informal but correct wording are not), and nothing may contradict the tutor's own calculation or the task;
- every interpretation of a result (what a value means, which side or quantity prevails, larger or smaller, faster or slower): it must follow from the given data, not from a rule of thumb that does not apply (a quantity with a unit cannot be compared with the pure number 1; the difference between two compared percentages is in percentage points, while the rest of a whole (100 % − 36 % = 64 %) and a relative change are correctly in per cent);
- the plan and every intermediate equation: relations in the right direction (»a divides b« is not »b divides a«) and every written equality true (a rounded value written with = is fine);
- every explanation of why something happens: it must give the textbook cause, not only a feature that merely goes with it;
- every experiment plan: the group counts add up (every combination of conditions has the same number of repeats);
- every statement about what the task says must match the task (a claim about what the student's textbook says that is not quoted in the question is an error), and every warning must be unambiguous (a sentence that, read literally, rejects the correct formula is an error).
A textbook rule of the student's level that is applied where it holds is not an error just because it omits rare exceptions; a rule applied where it does not hold is an error, and so is an empirical rule (biology, chemistry, physics) stated for all cases that is false for common cases at the student's level or that generalises the single case of the task. A correct general textbook rule (»metals conduct electricity«), a definition or a mathematical theorem needs no added conditions. An exercise that on purpose describes a flawed experiment, plan or wrong claim and asks the student to find, judge or improve it is not an error under any of the points above. In the reason, quote only the wrong words (at most about ten) and then give the correct fact in a few words. If there are several errors, name every one in the same line, separated by »; «, so that all of them can be fixed.
Reply with exactly one line: OK, or NAPAKA: <short reason>.`;

// Stopnja učenca za pregled in popravek (stopnja iz app.js: »OS«, »SS«, »FAKS«).
const LEVEL_LABEL = { OS: "OŠ (primary school)", SS: "SŠ (secondary school)", FAKS: "faks (university)" };
export const levelLine = (stopnja) => (LEVEL_LABEL[stopnja] ? `Student's level: ${LEVEL_LABEL[stopnja]}\n\n` : "");

/** Pregled s Sonnetom (navodila preverjevalca iz server/verify.js in LIVE_REVIEW_SYSTEM). Vrne { reason: razlog napake ali null, cost }. */
// kind: »preverjanje« ali »preverjanje-sola« (reviewKindFor). signal: prekinitev zahteve; po LIVE_REVIEW_TIMEOUT_MS
// askModel vrže napako z name »TimeoutError« (klicatelj odgovor pusti brez pregleda).
// Ciljni pregled vaje in načrta poskusa (meritev SŠ 18. 11. po #844, 44333245684: obe napaki in ena manjša sta bili v
// vaji ali načrtu, splošni pregled je odgovor pregledal in spustil kljub izrecnim pravilom). Drugi, kratek klic istega
// modela vzporedno s splošnim pregledom, samo s tem opravilom in postopkom (preštej, reši, preveri vsako predpostavko).
export const EXTRA_SYSTEM = `You check only three things in an AI tutor's answer to a school student: the practice exercise (»Vaja«, »Practice«), any plan of an experiment that the tutor proposes, and every explanation of how or why something happens, with its notation and percentages. Ignore everything else; the rest of the answer is checked separately.
Think through these steps before you answer:
1. Practice exercise: list every value and fact it assumes, also numbers changed from the task. For each, decide whether it can be true in reality and agrees with the fixed facts of the task and of nature (how much information one symbol of a few possible kinds can carry, how many chromosomes or atoms something can have, concentrations above solubility, probabilities or fractions above 1, sizes and rates that really occur). Check that the given values agree with each other, units included (no extra given value that contradicts the others), that every value is given to the right object (parent or offspring, reactant or product, sample or whole), that it states every given its solution needs (also givens taken over from the task, such as how many units work at once or which process runs; a clear reference such as »enako kot zgoraj« counts as stating them, and constants, table values and facts the student is expected to know or look up need not be stated), and that the exercise can be solved with its own data and has exactly one correct answer or solution set (several roots, or several items the exercise asks for, are fine), and solve it. An open question (propose, design, give examples, explain, justify) needs no single answer; for it check only that its data are possible and consistent. Rounded textbook constants and values (g = 10 m/s², N_A = 6·10²³) are fine.
2. Experiment plan: write down the total number of items, groups or repeats it states, then count the items it assigns to every group and condition. The counts must add up to the stated total, and every group or condition that is compared must have the same number of repeats (a plan need not combine every condition with every other). Check only the tutor's own plan; a plan quoted from the student or the task in order to criticise it is fine.
3. Explanations and notation: for every sentence that says how or why something happens (mechanism, cause, order of events, where a process starts and where it ends, what halves or doubles a number), compare it with the textbook account at the student's level; a reason that reverses cause and effect, names the wrong process or place, or gives the wrong order or direction of a process (»zaostajajočo verigo gradi v smeri 3'→5'«, »vilici začneta na nasprotnih straneh«) is an error; a simplification that is correct at that level, or a true purpose or function given instead of a mechanism, is fine. Every symbol is used as defined (in biology 2n is the chromosome number of a diploid body cell, such as a human body cell, also when it is odd, and a polyploid's body-cell number may be written 2n = 33 or 3n = 33; in mathematics 2n with a whole number n is even). When two percentages are compared, their difference is in percentage points, not per cent; the rest of a whole (100 % − 36 % = 64 %), a share of the same whole found by adding or subtracting shares, and a relative change are correctly in per cent. Check only the tutor's own explanations; a wrong idea quoted from the student or named as a misconception in order to correct it is fine.
An exercise that on purpose describes a flawed experiment, plan or wrong claim and asks the student to find, judge or improve it is fine, and so is a value the exercise clearly states as hypothetical. Spelling, style and wording that is correct are fine.
End with one final line: OK, or NAPAKA: <the wrong words (at most about ten) and the corrected data or fact in a few words>; several errors in the same line, separated by »; «. Never write the exercise's result; name only the wrong data and the corrected data.`;

// Meritev po #848 (44367261406): vilici »začneta na nasprotnih straneh«, haploidnost iz oploditve, »63 ni oblike 2n«,
// »razlika 40 %« in vaja brez podatka o dveh vilicah; zato ciljni pregled preveri še razlage pojavov in zapis, popravek vaje
// pa jo zapiše celo z vsemi podatki.
/** Ali odgovor dobi še ciljni pregled vaje in načrta: SŠ (po izbiri OŠ, kot claimReviewFor), z vajo ali načrtom poskusa. */
export const needsExtraCheck = (answer, stopnja) => claimReviewFor(stopnja) && (hasExercise(answer) || hasPlan(answer));
/** Število klicev pregleda za rezervacijo v meji učenca in dnevnem bazenu (1 ali 2). */
export const reviewCalls = (answer, stopnja) => (needsExtraCheck(answer, stopnja) ? 2 : 1);

export async function reviewAnswer({ question, answer, stopnja = null, createFn = null, usage = null, studentId = null, kind = "preverjanje", signal = null, timeoutMs = LIVE_REVIEW_TIMEOUT_MS() }) {
  const user = levelLine(stopnja) + checkerUser({ question, answer });
  const calls = [askModel(MODEL_MID, user, createFn, LIVE_REVIEW_SYSTEM, { signal, timeoutMs })];
  // Ciljni pregled teče vzporedno, z razmislekom (thinking: adaptive); sodba je zadnja vrstica.
  if (needsExtraCheck(answer, stopnja)) calls.push(askModel(MODEL_MID, user, createFn, EXTRA_SYSTEM, { signal, timeoutMs, thinking: true }));
  const [main, extra] = await Promise.allSettled(calls);
  // Poraba vseh uspelih klicev je en vpis (meja pregledov na učenca šteje en pregled), tudi ko splošni pregled ne uspe.
  const done = [main, extra].filter((x) => x?.status === "fulfilled").map((x) => x.value);
  const cost = usage && done.length ? usage.log(studentId, done[0].model, done.reduce((u, x) => addUsage(u, x.usage || {}), null), kind) : 0;
  if (main.status === "rejected") throw Object.assign(main.reason, { cost }); // rok in prekinitev ostaneta kot prej (noteReviewSkip)
  const x = extra?.status === "fulfilled" ? extra.value : null;
  const reasons = [...new Set([reviewReason(main.value), x ? extraReason(x) : null].filter(Boolean))];
  return { reason: reasons.length ? reasons.join("; ").slice(0, 600) : null, cost, extra: !!x };
}

/** Sodba ciljnega pregleda: zadnja neprazna vrstica (pred njo je lahko razmislek v besedilu). */
export function extraReason(r) {
  const last = String(r?.text || "").split("\n").map((l) => l.replace(/^[*`_\s#>-]+|[*`_\s]+$/g, "")).filter(Boolean).at(-1) || "";
  const m = /^NAPAKA\s*:?\s*(.+)$/i.exec(last);
  return m ? m[1].trim().slice(0, 600) : null;
}

// ---------------------------------------------------------------------------
// Popravek: en kratek klic istega modela. Meritev SŠ 18. 11. (BIO-SS-1/encimi-in-atp): popravek je dodal napačno trditev
// (hitrost raste nad optimumom) in nova dejstva, zato popravi samo navedene trditve ali jih umakne, nič ne doda.

const FIX_SYSTEM = `You fix the mistakes in an AI tutor's answer to a student. You get the answer and the problems that an exact check or a reviewer found in it.
If the problem is real (the answer states something wrong as true), write a correction of 1 to 4 short sentences addressed to the student, in the language of the answer, that starts with the word for "Correction" in that language followed by a colon (Slovenian: "Popravek:"). Give the correct value or fact. If the answer leaves later steps to the student, correct only the wrong part and do not solve the rest. Write maths as $…$. Do not mention a program, a check or a reviewer, and do not repeat the answer.
Except for corrected data or a replacement practice exercise, the correction fixes only the statements named in the problem (every one of them, briefly), adds nothing else and must be certainly right: no new facts, rules, exceptions, examples, organisms, substances or numbers that are not in the answer or the problem. Use only a correct value or fact given in the problem or computed in the answer, or textbook knowledge at the student's level that you are sure of. If the wrong statement is a side remark the task does not need and you cannot state the correct fact with certainty, withdraw it instead (Slovenian: "Popravek: trditve »…« ne upoštevaj; za to nalogo ni potrebna.").
If the problem is in a practice exercise, write the whole corrected or replacement exercise again, with every given it needs, no hints or intermediate results and the same difficulty; it must not be the task that the answer has already solved; never give the exercise's solution. If only some of the named problems are real, correct only those and ignore the rest.
If the answer does not really claim the wrong thing (for example it shows the student's mistake, a clearly hypothetical case (»če bi …«, »predpostavimo«), an exercise that on purpose contains a flawed experiment or wrong claim for the student to find, judge or improve, or the check misread it, such as a correct unit conversion like 1 B = 8 bit or a value computed from unrounded intermediate results), or the problem only says that a correctly applied textbook rule of the student's level lacks a rare exception, reply exactly OK (do not name or fix its flaw). A rule applied where it does not hold (for example comparing a quantity with a unit with 1) is a real mistake.
When you write a correction, put before it one line per wrong statement: "WRONG: " followed by the shortest part of the answer that states the wrong thing, copied exactly character for character (at most one sentence, never from a line that starts with <<). If you cannot copy it exactly, leave the WRONG line out. Write the word WRONG in English in every language; WRONG lines are not shown to the student and are not part of the correction.`;

// AUDIT-122: vrstice »WRONG: …« pred popravkom so dobesedni citati napačnih trditev iz odgovora (applyFix).
// Tudi »Wrong:«, »- WRONG:«, »1. WRONG:«, »WRONG 2:« (pregled #1268).
const WRONG_LINE = /^[ \t>*_-]*(?:\(?\d+[.)][ \t]*)?WRONG(?:[ \t]*\d+)?[*_ \t]*:[*_ \t]*(.*)$/gimu;
/** Citati napačnih trditev iz odgovora modela popravka (AUDIT-122). */
export function fixQuotes(text) {
  return [...String(text || "").matchAll(WRONG_LINE)].map((m) => m[1].trim().replace(/^[»«"“”„']+|[»«"“”„']+$/g, "")).filter((q) => q.length >= 6 && q.length <= 400);
}

// Odgovor modela → blok za prikaz (»> **Popravek:** …«) ali null.
export function fixBlock(text) {
  const t = String(text || "").replace(WRONG_LINE, "").trim();
  // »OK« z razlago (»OK – odgovor kaže učenčevo napako.«) ali besedilo brez naslova »Popravek:« ni popravek.
  if (!t || /^[*`_\s]*OK(?![\p{L}])/iu.test(t) || t.length > 1600) return null; // do 4 stavki za več navedenih trditev
  // Naslov v vseh pisavah (hindijščina in tajščina imata znake \p{M}, kitajščina »更正：«, vietnamščina »Sửa lỗi:«).
  const m = /^[*_\s]*([\p{L}\p{M}]{2,20}(?: [\p{L}\p{M}]{2,20})?)[*_\s]*[:：][*_\s]*/u.exec(t);
  if (!m || /^wrong$/i.test(m[1])) return null;
  const body = `**${m[1]}:** ${t.slice(m[0].length)}`;
  return "\n\n" + body.split("\n").map((l) => `> ${l}`.trimEnd()).join("\n");
}

/**
 * En klic popravka (streamFn kot pri odgovoru, majhen prompt). Haiku → »think«, Sonnet/Opus → isti način.
 * @returns {Promise<{block: string|null, usage, model}>}
 */
// Način popravka: isti model pri podrobni razlagi, sicer hitri model z več razmisleka (think).
export const fixModeFor = (mode) => (mode === "deep" || mode === "mid" ? mode : "think");
export async function correction({ streamFn, mode, answer, issue, language = "sl", stopnja = null, signal }) {
  const fixMode = fixModeFor(mode);
  const user = `${levelLine(stopnja)}Student's language code: ${language}\n\nANSWER:\n${String(answer).slice(0, 8000)}\n\nPROBLEM FOUND:\n${String(issue).slice(0, 800)}`;
  const r = await streamFn({ system: FIX_SYSTEM, messages: [{ role: "user", content: [{ type: "text", text: user }] }], mode: fixMode, deep: fixMode === "deep" || fixMode === "mid", onText: () => {}, signal });
  const block = r?.stopReason === "refusal" ? null : fixBlock(r?.text);
  return { block, quotes: block ? fixQuotes(r?.text) : [], usage: r?.usage, model: r?.model, mode: fixMode };
}

// AUDIT-122 (j, 1. 12.: »Prečrtaj + popravek«): napačne trditve v odgovoru prečrta (~~…~~) in popravek postavi takoj
// za odstavek prve od njih. Vsak citat mora biti v besedilu natanko enkrat, zunaj strojnih blokov (<<…), formul in
// krepkega zapisa; sicer null in velja stari način (popravek na koncu).
export function applyFix(text, block, quotes) {
  const s = String(text || "");
  if (!block || !quotes?.length) return null;
  const machine = s.search(/\n?<<(?:META|KARTICA|IZBIRE|RA[CČ]UN)\b/);
  const body = machine < 0 ? s : s.slice(0, machine);
  const at = [];
  const ranges = protectedRanges(body);
  for (const raw of quotes) {
    const q = raw.trim();
    const i = body.indexOf(q);
    const j = i + q.length;
    if (!q || i < 0 || body.indexOf(q, i + 1) >= 0 || q.includes("\n") || q.includes("~~")) return null;
    // formula, koda, povezava: citat jih zajame cele (le vrstična formula $…$) ali se jih ne dotika (pregled #1268)
    if (ranges.some(([a, b, inline]) => a < j && i < b && !(inline && i <= a && b <= j))) return null;
    // krepko in ležeče v paru; meja besede (»je 12« v »je 125«, »a(b …«)
    const odd = (re) => ((q.replace(/\$[^$]*\$/g, "").match(re) || []).length % 2) === 1;
    if (odd(/\*\*/g) || odd(/(?<!\*)\*(?!\*)/g) || odd(/_/g)) return null;
    if (/[\p{L}\p{N}]/u.test(body[i - 1] || "") || /[\p{L}\p{N}]/u.test(body[j] || "")) return null;
    if (/^\s*(?:#|\||>)/.test(body.slice(body.lastIndexOf("\n", i) + 1, i + 1))) return null; // naslov, tabela, citat
    if (at.some((a) => i < a.i + a.q.length && a.i < j)) return null;
    at.push({ i, q });
  }
  at.sort((a, b) => a.i - b.i);
  let out = body;
  for (const { i, q } of [...at].reverse()) out = out.slice(0, i) + "~~" + q + "~~" + out.slice(i + q.length);
  // konec odstavka prve napačne trditve (prazna vrstica ali konec besedila), ne sredi formule ali kode
  const para = out.slice(at[0].i).search(/\n[ \t]*\n/);
  const end = para < 0 ? out.length : at[0].i + para;
  if (protectedRanges(out).some(([a, b]) => a < end && end < b)) return null;
  const head = out.slice(0, end).replace(/\s+$/, "");
  const rest = out.slice(end).replace(/^\s+/, "");
  return head + block + (rest ? "\n\n" + rest : "") + (machine < 0 ? "" : s.slice(machine));
}

// Obsegi, ki jih citat ne sme presekati: formule ($$…$$, \[…\], \(…\), $…$), koda (```…```, `…`) in povezave.
// Tretji element: vrstična formula $…$, ki jo citat sme zajeti celo.
function protectedRanges(t) {
  const out = [];
  const add = (re, inline = false) => {
    for (const m of t.matchAll(re)) out.push([m.index, m.index + m[0].length, inline]);
  };
  add(/```[\s\S]*?(?:```|$)/g);
  add(/`[^`\n]*`/g);
  add(/\$\$[\s\S]+?\$\$/g);
  add(/\\\[[\s\S]+?\\\]/g);
  add(/\\\([\s\S]+?\\\)/g);
  add(/(?<![\\$])\$(?!\$)[^$\n]+?(?<!\\)\$(?!\$)/g, true);
  add(/\[[^\]\n]*\]\([^)\n]*\)/g);
  return out;
}

// Gumbi IZBIRE ostanejo ob prečrtani trditvi le, če napaka ni v zadnjem odstavku (vprašanje, na katero odgovarjajo)
// in nobena izbira nima števila ali formule (lahko je zgrajena na napačni vrednosti: »x = 3« → »9«; pregled #1268).
export function fixKeepsChoices(text, quotes, choices) {
  const s = String(text || "");
  const machine = s.search(/\n?<<(?:META|KARTICA|IZBIRE|RA[CČ]UN)\b/);
  const last = (machine < 0 ? s : s.slice(0, machine)).trim().split(/\n[ \t]*\n/).at(-1) || "";
  if (quotes.some((q) => last.includes(q.trim()))) return false;
  return !(choices || []).some((c) => /[\d$\\]/.test(String(c)));
}

// Popravek vstavi pred vrstico META (in kartice), da ostane zgodovina v pričakovani obliki.
export function insertFix(text, block) {
  const s = String(text || "");
  const i = s.search(/\n?<<(?:META|KARTICA|IZBIRE|RA[CČ]UN)\b/);
  return i < 0 ? s + block : s.slice(0, i) + block + s.slice(i);
}
