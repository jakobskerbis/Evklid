// »Preveri se« v lekciji: preverjanje odgovorov na vprašanja z vpisom števila in razvrščanjem.
// Čiste funkcije brez DOM: uporabljajo jih splet (public/textbook.js), aplikacija (mobile/src/app/topic/[id].tsx)
// in strežnik (server/vsebina/textbook.js razčlenjevanje, server/napredek/weaknesses.js šibke točke), zato so odgovori povsod enaki.
//
// Vrste vprašanj (content/lessons/README.md, »Preveri se«):
//   izbira (brez polja type): { q, options, correct, why, optionWhy }
//   število:  { type: "stevilo", q, answer, value, tol, unit, wrong: [{ answer, value, tol, why }], why }
//   razvrsti: { type: "razvrsti", q, items (pravilni vrstni red), shown (premešan vrstni red indeksov), why }

import { parseUnit, convert, sameDim, dimensionless } from "./preveri-se-enote.js";

const MINUS = /[−‐-―﹣－]/g;
const SPACES = /[\s   ]+/g;
// Število na začetku: predznak, števke (tisočice smejo biti ločene s presledkom), decimalna vejica ali pika,
// neobvezno »e-3«, »·10^-3«, »×10^{-3}«, »* 10^3«. Kar sledi (enota), se ne upošteva.
const NUM = /^([+-]?)\s*(\d+(?: \d{3})*(?:[.,]\d*)?|[.,]\d+)(?:\s*(?:[eE]|[·⋅*×xX]\s*10\s*\^)\s*\{?\s*([+-]?\d+)\s*\}?)?/;

// AUDIT-195: kar sme stati za številom: besede in znaki enot (črke s č, š, ž in grškimi, ° % ‰ ′ ″ € ℃ ℉, okrajšava s
// piko, vezaj med besedama »x-os«), med njimi presledek, »/«, »·«, »*« in oklepaji (»mol/(L·s)«). Potenca le tik za
// znakom enote z največ tremi črkami ali »…mol« (»m^2«, »m²«, »s-1«, »cm-3«, »kmol-1«, »m⁻²«), za njo ne črka
// (»cm-3cm« je odštevanje); za znaki ° % € …, okrajšavo s piko in daljšo besedo (»krat2«) potence ni.
// Števka, računski znak ali oklepaj s številom drugje pomeni izraz. Zapis enote v lekciji je lahko v LaTeX-u
// ($\mathrm{m^2}$). Brez ugnezdenih ponavljanj (ni počasnega vračanja).
const W = "A-Za-zÀ-ÖØ-öø-ɏΑ-Ωα-ωµΩ";
const SYM = "°%‰′″€℃℉";
const UNIT_PART = new RegExp(
  `(?:[${W}]{1,3}|[${W}]*mol)(?:(?:\\^\\{?[+-]?\\d+\\}?|\\^\\([+-]?\\d+\\)|-?\\d+)(?![${W}\\d.,])|[⁺⁻]?[⁰¹²³⁴⁵⁶⁷⁸⁹]+)` +
    `|[${W}]+\\.?(?:-[${W}]+\\.?)*|[${SYM}]|[ /·⋅*()]`,
  "y",
);
function unitLike(rest) {
  const u = rest
    .replace(/\\(?:mathrm|text|rm)\s*\{([^{}]*)\}/g, "$1")
    .replace(/\$|\\[,;: ]/g, " ")
    .trim();
  let depth = 0;
  const words = [];
  UNIT_PART.lastIndex = 0;
  while (UNIT_PART.lastIndex < u.length) {
    const m = UNIT_PART.exec(u);
    if (!m) return false;
    depth += m[0] === "(" ? 1 : m[0] === ")" ? -1 : 0;
    if (depth < 0) return false;
    words.push(m[0]);
  }
  // »48 cm-3 cm« je odštevanje, ne cm⁻³·cm: znak enote z negativno potenco se ne ponovi.
  const base = words.map((w) => w.replace(/[⁺⁻]?[⁰¹²³⁴⁵⁶⁷⁸⁹]+$|\^.*$|-?\d+$/, ""));
  const seen = new Map();
  for (const b of base) seen.set(b, (seen.get(b) || 0) + 1);
  if (words.some((w, i) => /-\d+$/.test(w) && seen.get(base[i]) > 1)) return false;
  return depth === 0;
}

// Poenoten vnos: vejica v LaTeX-u, vsi minusi, presledki; »x = 2,5« ali »pH = 2,30«: oznaka pred enačajem se ne šteje.
const tidy = (s) =>
  String(s ?? "")
    .replace(/\{,\}/g, ",")
    .replace(MINUS, "-")
    .replace(SPACES, " ")
    .trim()
    .replace(/^[^\d+\-.,=]{0,12}=\s*/, "");

function token(s) {
  // »10^-4« (brez množitelja) je 1·10^-4.
  const t = tidy(s).replace(/^([+-]?)\s*10\s*\^/, "$11·10^");
  // Tisočice s piko (»10.000«, »1.250.000«, »10.000,5«): pike so ločila tisočic, ne decimalna vejica.
  // Z eno samo piko in brez vejice (»10.000«) je zapis dvoumen (lahko je tudi 10,000), zato token vrne
  // obe branji (value in alt); checkNumber sprejme odgovor, če se katero od njiju ujema.
  const th = /^([+-]?)\s*([1-9]\d{0,2}(?:\.\d{3})+)(,\d*)?(?![\d.])/.exec(t);
  if (th && (th[3] != null || (th[2].match(/\./g) || []).length > 1)) {
    return token(t.replace(th[2], th[2].replace(/\./g, "")));
  }
  const m = NUM.exec(t);
  if (!m) return null;
  const digits = m[2].replace(/ /g, "").replace(",", ".");
  const exp = m[3] ? Number(m[3]) : 0;
  const n = Number(`${m[1]}${digits}`);
  const value = exp < 0 ? n / 10 ** -exp : n * 10 ** exp; // deljenje: 1·10^-4 je točno 0,0001
  if (!Number.isFinite(value)) return null;
  const decimals = (/[.,](\d*)/.exec(m[2]) || [, ""])[1].length;
  const rest = t.slice(m[0].length).trim();
  // Za številom še števka, ulomek, potenca ali množenje (»2 5«, »1/2«, »10^-3«, »2·10³«): to ni eno število.
  if (rest !== "×" && /^[\d.,/^:·⋅*×⁰¹²³⁴⁵⁶⁷⁸⁹⁻]/.test(rest)) return null;
  // AUDIT-195: za številom sme stati le enota ali kratka beseda (unitLike), ne izraz (»−18 + 12«, »48−3«, »48 x 2«,
  // »48 cm · 3«, »2,30 + 1«); »48e« (nedokončan eksponent) tudi ni število. Sam »x« ali »×« (»30x«: kolikokrat) sme.
  // »30-krat«, »5-kratnik«: vezaj tik za številom in beseda (ne števka) je pravilni zapis.
  const unit = /^-[A-Za-zÀ-ÖØ-öø-ɏ]/.test(t.slice(m[0].length)) ? rest.slice(1) : rest;
  if (/^[eE](?![A-Za-z])/.test(t.slice(m[0].length)) || /^[xX×]\s*(?:[\d.,(]|[+-]\s*\d)/.test(unit) || (unit !== "×" && !unitLike(unit))) return null;
  let alt = th && !m[3] ? Number(`${m[1]}${m[2].replace(".", "")}`) : null;
  // »2.000«, »1.000«: decimalke 000 nihče ne piše za 2 ali 1, zato je to skoraj gotovo dva tisoč (branje zamenjamo).
  if (alt != null && /\.000$/.test(m[2])) return { value: alt, decimals: 0, exp: 0, rest, unit, text: m[0].trim().replace(".", ""), mant: `${m[1]}${m[2].replace(".", "")}`, hasExp: false, alt: null };
  return { value, decimals, exp, rest, unit, text: m[0].trim(), mant: `${m[1]}${m[2]}`, hasExp: m[3] != null, alt };
}

// AUDIT-214: ulomek »7/20«, »−3/4«, »1,5/3« (le v odgovoru učenca, ne v vrstici »=« lekcije); za njim sme stati enota.
const FRAC = /^([+-]?)\s*(\d+(?:[.,]\d+)?)\s*\/\s*(\d+(?:[.,]\d+)?)(?![\d.,])/;
function fraction(s) {
  const t = tidy(s);
  const m = FRAC.exec(t);
  if (!m) return null;
  const den = Number(m[3].replace(",", "."));
  const value = Number(`${m[1]}${m[2].replace(",", ".")}`) / den;
  const unit = t.slice(m[0].length).trim();
  if (!den || !Number.isFinite(value) || /^[\d.,/^:·⋅*×⁰¹²³⁴⁵⁶⁷⁸⁹⁻]/.test(unit) || !unitLike(unit)) return null;
  return { value, decimals: 0, exp: 0, rest: unit, unit, hasExp: false, alt: null, frac: true };
}

/** Število iz vnosa učenca (vejica ali pika, različni minusi, enota za številom se ne upošteva); sicer null. */
export function parseNum(s) {
  return token(s)?.value ?? null;
}

/**
 * Vrstica »= 2,30 | 0,01« oziroma »= 2,5 m/s | 0,1« (brez »=«): { answer, value, unit, tol } ali null.
 * Brez tolerance velja natančno na izpisane decimalke (2,30 → ±0,005).
 */
export function parseAnswerLine(s) {
  const [left, ...rest] = String(s ?? "").split("|");
  const tk = token(left);
  if (!tk || /^[\d.,]/.test(tk.rest)) return null;
  const tolText = rest.join("|").trim();
  let tol;
  if (tolText) {
    const tt = token(tolText);
    if (!tt || tt.value < 0 || tt.rest) return null;
    tol = tt.value;
  } else tol = 0.5 * 10 ** (tk.exp - tk.decimals);
  // S potenco kot formula ($1{,}5\cdot 10^{-3}$), da se v rešitvi, tisku in aplikaciji izpiše kot potenca.
  const answer = tk.hasExp
    ? `$${tk.mant.replace(/^\+/, "").replace(" ", "\\,").replace(/[.,]/, "{,}")}\\cdot 10^{${tk.exp}}$`
    : tk.text.replace(/^\+/, "").replace(/-/g, "−").replace(".", ",");
  return { answer, value: tk.value, unit: tk.rest, tol };
}

const near = (x, v, tol) => Math.abs(x - v) <= tol * (1 + 1e-9) + 1e-12 * Math.max(1, Math.abs(v));

// AUDIT-214: kaj naloga izrecno zahteva (besedilo vprašanja brez risb, skritih računov in HTML): odstotke,
// decimalno število (tudi »zaokroži na dve decimalki«, »na desetinko«) ali ulomek.
export function demands(q) {
  const s = String(q || "")
    .replace(/<<\s*RA[CČ]UN\b[\s\S]*?>>/g, " ")
    .replace(/:::[\s\S]*?:::/g, " ")
    .replace(/<figure[\s\S]*?<\/figure>|<[^>]+>/g, " ")
    .replace(/\s+/g, " ")
    .toLowerCase();
  return {
    percent: /v odstotkih|koliko odstotkov|kolikšen (?:je )?(?:[a-zčšž]+ )?odstotek|na cele odstotke/.test(s),
    decimal: /decimaln[a-zčšž]* (?:števil|zapis|oblik|mest)|decimalk|na (?:desetink|stotink|tisočink)/.test(s),
    fraction: /(?:kot|z|v obliki) (?:okrajšan[a-zčšž]* )?ulom(?:ek|k)/.test(s),
  };
}

const normUnit = (u) =>
  String(u || "")
    .replace(/\\(?:mathrm|text|rm)\s*\{([^{}]*)\}/g, "$1")
    .replace(/[\s$·⋅*{}\\^]/g, "");
const fmt = (x) => String(Number(x.toPrecision(10))).replace(".", ",").replace("-", "−");
const noVerdict = (remark, extra) => ({ empty: true, ok: false, wrong: -1, remark, ...extra });

/** @typedef {{ ok: boolean, wrong: number, empty?: boolean, remark?: "decimal" | "percent" | "fraction" | "unit", note?: "pct", typed?: string, is?: string }} NumberResult */

/**
 * Odgovor na vprašanje z vpisom števila: { ok: true }, { ok: false, wrong } (wrong = indeks tipične napačne vrednosti
 * »~« ali -1) ali { empty: true } (brez sodbe, vpiše znova; nič ne gre med šibke točke): ni števila ali pa ima
 * remark: prava vrednost v zapisu, ki ga naloga ne dovoli (»decimal«, »percent«, »fraction«), ali enota, ki je ni
 * mogoče pretvoriti v enoto naloge (»unit«; AUDIT-227). note »pct«: napačno, ker »0,3 %« ni 0,3 (typed, is za izpis).
 * Odstotek je število (35 % = 0,35, AUDIT-214), ulomek »7/20« je 0,35; enota se pretvori (9 km/h = 2,5 m/s).
 * @returns {NumberResult}
 */
export function checkNumber(c, input) {
  const tk = token(input) ?? fraction(input);
  if (!tk) return { empty: true, ok: false, wrong: -1 };
  const wrong = c.wrong || [];
  const need = demands(c.q);
  const wantText = c.unit || (need.percent ? "%" : "");
  const want = parseUnit(wantText);
  // Vpisano število pretvorimo v enoto naloge. Brez enote velja enota ob polju (tudi »%«).
  let conv = null; // null: brez pretvorbe
  let typed = null;
  if (tk.unit && wantText === "") {
    // Naloga brez enote: odstotek in promil spremenita vrednost (»35 %« = 0,35); druge besede in enote kot prej ne štejejo.
    typed = parseUnit(tk.unit);
    if (typed?.ratio) conv = (n) => n * typed.f;
    else typed = null;
  } else if (tk.unit && normUnit(tk.unit) !== normUnit(wantText)) {
    typed = parseUnit(tk.unit);
    if (!typed || !want || !sameDim(typed, want) || (dimensionless(want) && !(typed.ratio && want.ratio))) return noVerdict("unit");
    conv = (n) => convert(n, typed, want);
  }
  const x = conv ? conv(tk.value) : tk.value;
  const xAlt = tk.alt == null ? null : conv ? conv(tk.alt) : tk.alt;
  const ratioField = !!want?.ratio; // odgovor v % (ali ‰): vnos brez enote je v odstotkih
  const pctTyped = !!typed?.ratio && !ratioField;
  if (near(x, c.value, c.tol) || (xAlt != null && near(xAlt, c.value, c.tol))) {
    if (!ratioField) {
      if (pctTyped && (need.decimal || need.fraction)) return noVerdict(need.decimal ? "decimal" : "fraction");
      if (tk.frac && need.decimal) return noVerdict("decimal");
      if (!tk.frac && !pctTyped && need.fraction && !need.decimal) return noVerdict("fraction");
    } else if (tk.frac && need.decimal) return noVerdict("decimal");
    if (near(x, c.value, c.tol)) return { ok: true, wrong: -1 };
  }
  // »0,3 %« pri pravilnem 0,3: znak % deli s 100. Napačno, z razlago o znaku (ne s tujo tipično napako).
  if (pctTyped && near(tk.value, c.value, c.tol)) return { ok: false, wrong: -1, note: "pct", typed: `${fmt(tk.value)} ${tk.unit}`, is: fmt(x) };
  // Tipična napačna vrednost »~« ima svojo natančnost (izpisane decimalke), ne tolerance pravilnega odgovora.
  const exact = wrong.findIndex((w) => near(x, w.value, w.tol ?? c.tol));
  if (exact >= 0) return { ok: false, wrong: exact };
  // »12.345« je lahko 12,345 ali dvanajst tisoč: branje s tisočicami velja le, če prvo branje ni tipična napaka
  // (»2.345« pri pretvorbi kg v g je napaka »~ 2,345«, ne pravilni odgovor 2345).
  if (xAlt != null) {
    if (near(xAlt, c.value, c.tol)) return { ok: true, wrong: -1 };
    const i = wrong.findIndex((w) => near(xAlt, w.value, w.tol ?? c.tol));
    if (i >= 0) return { ok: false, wrong: i };
  }
  // Odgovor v odstotkih, vpisan kot delež (»0,35« ali »7/20« pri 35 %): prava vrednost v napačnem zapisu.
  if (ratioField && !tk.unit && near(tk.value / want.f, c.value, c.tol)) return noVerdict("percent");
  // Učenec napačno vrednost pogosto vpiše zaokroženo (1/64 kot 0,016 ali 0,0156): če ima vnos vsaj eno decimalko in
  // je napačna vrednost na toliko decimalk enaka vnosu, se pokaže razlaga najbližje. Ne, če je vnos le zaokrožen ali
  // odrezan pravilni odgovor (2,5 ali 2,6 pri 2,54; 0,6 pri 0,67) ali 0, in ne pri pretvorjeni enoti.
  const d = tk.decimals > 0 && !tk.hasExp && !conv ? tk.decimals : 0;
  const half = 0.5 * 10 ** -d;
  if (!d || x === 0 || Math.abs(x - c.value) < 10 ** -d * (1 + 1e-9)) return { ok: false, wrong: -1 };
  let best = -1;
  wrong.forEach((w, i) => {
    if (near(x, w.value, half) && (best < 0 || Math.abs(x - w.value) < Math.abs(x - wrong[best].value))) best = i;
  });
  return { ok: false, wrong: best };
}

/** Vrstni red učenca (indeksi elementov v pravilnem vrstnem redu) je pravilen. */
export function orderOk(c, order) {
  return Array.isArray(order) && order.length === c.items.length && order.every((v, i) => v === i);
}
/** Koliko elementov je na pravem mestu. */
export const orderHits = (order) => (order || []).filter((v, i) => v === i).length;

// Premešan vrstni red, enak ob vsakem nalaganju (seme iz besedila vprašanja), nikoli že pravilen.
function seed(text) {
  let h = 2166136261;
  for (const ch of String(text)) h = Math.imul(h ^ ch.codePointAt(0), 16777619) >>> 0;
  return h;
}
export function shuffled(n, key) {
  let a = seed(key) || 1;
  const rnd = () => {
    a = (a + 0x6d2b79f5) >>> 0;
    let t = a;
    t = Math.imul(t ^ (t >>> 15), t | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
  const out = Array.from({ length: n }, (_, i) => i);
  for (let i = n - 1; i > 0; i--) {
    const j = Math.floor(rnd() * (i + 1));
    [out[i], out[j]] = [out[j], out[i]];
  }
  if (n > 1 && out.every((v, i) => v === i)) out.push(out.shift());
  return out;
}

/** Premakne element na mestu i za d mest (−1 gor, +1 dol); vrne nov seznam. */
export function moveItem(order, i, d) {
  const j = i + d;
  if (j < 0 || j >= order.length) return order.slice();
  const out = order.slice();
  [out[i], out[j]] = [out[j], out[i]];
  return out;
}
/** Dotik elementa na mestu i: postavi ga na prvo še nepostavljeno mesto (placed = koliko jih je že po vrsti). */
export function placeItem(order, placed, i) {
  if (i < placed) return { order: order.slice(), placed };
  const out = order.slice();
  const [x] = out.splice(i, 1);
  out.splice(placed, 0, x);
  return { order: out, placed: placed + 1 };
}
