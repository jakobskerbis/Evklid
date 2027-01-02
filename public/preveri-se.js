// »Preveri se« v lekciji: preverjanje odgovorov na vprašanja z vpisom števila in razvrščanjem.
// Čiste funkcije brez DOM: uporabljajo jih splet (public/textbook.js), aplikacija (mobile/src/app/topic/[id].tsx)
// in strežnik (server/vsebina/textbook.js razčlenjevanje, server/napredek/weaknesses.js šibke točke), zato so odgovori povsod enaki.
//
// Vrste vprašanj (content/lessons/README.md, »Preveri se«):
//   izbira (brez polja type): { q, options, correct, why, optionWhy }
//   število:  { type: "stevilo", q, answer, value, tol, unit, range? ([lo, hi] pri zaokroženih podatkih), wrong: [{ answer, value, tol, why }], why }
//   razvrsti: { type: "razvrsti", q, items (pravilni vrstni red), shown (premešan vrstni red indeksov), why }

import { parseUnit, convert, sameDim, dimensionless, isTemp } from "./preveri-se-enote.js";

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
  // »= 3,78 | 3,73 do 3,83«: podatki naloge so zaokroženi, zato je pravilen vsak odgovor v tem razponu (enotna-semantika.md § 10).
  const od = /^(.+?)\s+do\s+(.+)$/.exec(tolText);
  if (od) {
    const lo = token(od[1]);
    const hi = token(od[2]);
    if (!lo || !hi || (lo.rest && lo.rest !== tk.rest) || (hi.rest && hi.rest !== tk.rest) || !(lo.value <= tk.value && tk.value <= hi.value)) return null;
    return { ...answerOf(tk), value: tk.value, unit: tk.rest, tol: 0.5 * 10 ** (tk.exp - tk.decimals), range: [lo.value, hi.value] };
  }
  if (tolText) {
    const tt = token(tolText);
    if (!tt || tt.value < 0 || tt.rest) return null;
    tol = tt.value;
  } else tol = 0.5 * 10 ** (tk.exp - tk.decimals);
  return { ...answerOf(tk), value: tk.value, unit: tk.rest, tol };
}

// S potenco kot formula ($1{,}5\cdot 10^{-3}$), da se v rešitvi, tisku in aplikaciji izpiše kot potenca.
const answerOf = (tk) => ({
  answer: tk.hasExp
    ? `$${tk.mant.replace(/^\+/, "").replace(" ", "\\,").replace(/[.,]/, "{,}")}\\cdot 10^{${tk.exp}}$`
    : tk.text.replace(/^\+/, "").replace(/-/g, "−").replace(".", ","),
});

const near = (x, v, tol) => Math.abs(x - v) <= tol * (1 + 1e-9) + 1e-12 * Math.max(1, Math.abs(v));
// Pravilen odgovor: blizu vrednosti ali, pri zaokroženih podatkih, samo v razponu »od … do« (c.range, vsebuje vrednost).
const eps = (v) => 1e-12 * Math.max(1, Math.abs(v));
const hit = (x, c) => (c.range ? x >= c.range[0] - eps(c.range[0]) && x <= c.range[1] + eps(c.range[1]) : near(x, c.value, c.tol));

// Besedilo vprašanja brez risb, skritih računov, HTML in oblike LaTeX ($6500\,\text{g}$ → »6500 g«, $120\,^\circ\mathrm{C}$ → »120 °C«).
const plainQ = (q) =>
  String(q || "")
    .replace(/<<\s*RA[CČ]UN\b[\s\S]*?>>/g, " ")
    .replace(/:::[\s\S]*?:::/g, " ")
    .replace(/<figure[\s\S]*?<\/figure>|<[^>]+>/g, " ")
    .replace(/\{,\}/g, ",")
    .replace(/\\(?:mathrm|text|rm)\s*\{([^{}]*)\}/g, "$1")
    .replace(/\^\s*\{?\s*\\circ\s*\}?|\\circ/g, "°")
    .replace(/\\(?:cdot|times)/g, "·")
    .replace(/\\Omega/g, "Ω")
    .replace(/\\%/g, "%")
    .replace(/\$|\\[,;: !]/g, " ")
    .replace(/\s+/g, " ");

// AUDIT-214: kaj naloga izrecno zahteva: odstotke, decimalno število (tudi »zaokroži na dve decimalki«, »na desetinko«)
// ali ulomek. convert: naloga sprašuje po pretvorbi enote (»Koliko m² je 500 cm²?«, »v osnovni enoti SI«);
// pct: v besedilu so odstotki ali promili.
export function demands(q) {
  const t = plainQ(q);
  const s = t.toLowerCase();
  return {
    percent: /v odstotkih|koliko odstotkov|kolikšen (?:je )?(?:[a-zčšž]+ )?odstotek|na cele odstotke/.test(s),
    decimal: /decimaln[a-zčšž]* (?:števil|zapis|oblik|mest)|decimalk|na (?:desetink|stotink|tisočink)/.test(s),
    fraction: /(?:kot|z|v obliki) (?:okrajšan[a-zčšž]* )?ulom(?:ek|k)/.test(s),
    convert: asksConversion(t),
    pct: /[%‰]|odstot|procent|promil/.test(s),
  };
}

// Vprašanje sprašuje po pretvorbi ali izrecno po enoti: »v osnovni enoti SI«, »Koliko minut je to?«, »Koliko je to v
// kilometrih?«, »Pretvori 3 km v metre«, »Izrazi maso v kilogramih« (beseda za »koliko« oziroma »v« mora biti enota, zato
// »Koliko energije je …« in »… se pretvori v svetlobo« nista pretvorbi enot).
const isUnitWord = (w) => {
  const u = w && parseUnit(w.replace(/[.,;:?!]+$/, ""));
  return !!u && !dimensionless(u);
};
function asksConversion(t) {
  if (/v osnovni enoti|v enotah? SI\b/i.test(t)) return true;
  for (const m of t.matchAll(/\bkoliko (\S+) je\b|\bkoliko je to v (\S+)/gi)) if (isUnitWord(m[1] ?? m[2])) return true;
  for (const sentence of t.split(/[.?!](?:\s|$)/))
    if (/pretvor|\bizrazi|\bizražen/i.test(sentence)) for (const m of sentence.matchAll(/\bv (\S+)/gi)) if (isUnitWord(m[1])) return true;
  return false;
}

// Ali vprašanje navaja količino, ki jo je učenec vpisal (isto število v isti enoti): »6500 g« pri »Nahrbtnik ima maso 6500 g«.
function givenInQuestion(q, value, unit) {
  const s = plainQ(q).replace(MINUS, "-");
  for (const m of s.matchAll(/(?<![\d.,])-?\d{1,3}(?: \d{3})+(?:[.,]\d+)?|(?<![\d.,])-?\d+(?:[.,]\d+)?/g)) {
    const v = Number(m[0].replace(/ /g, "").replace(",", "."));
    if (!near(v, value, 1e-9 * Math.max(1, Math.abs(value)))) continue;
    const w = /^\s*([^\s,;:?!()]+)/.exec(s.slice(m.index + m[0].length));
    const u = w && parseUnit(w[1].replace(/\.$/, ""));
    if (u && sameDim(u, unit) && near(u.f, unit.f, 1e-9 * unit.f) && (u.o || 0) === (unit.o || 0)) return true;
  }
  return false;
}

const normUnit = (u) =>
  String(u || "")
    .replace(/\\(?:mathrm|text|rm)\s*\{([^{}]*)\}/g, "$1")
    .replace(/[\s$·⋅*{}\\^]/g, "");
/**
 * Vnos pri angleški lekciji: »1,500« in »12,345.6« imata vejico za tisočice, zato jo izpustimo (»1500«; »1.500« bi imel v
 * token obe branji, AUDIT-422); »10.000« je v angleščini deset in ne deset tisoč, zato pika postane decimalna vejica
 * (AUDIT-407); »0,4« in »0.4« ostaneta. Oznaka pred enačajem (»x = 10.000«) ne moti. Isti niz gre tudi strežniku, da sodi enako.
 */
const EN_STEVILO = String.raw`(?:[1-9]\d{0,2}(?:,\d{3})+(?:\.\d+)?|[1-9]\d{0,2}\.\d{3})(?![\d.,])`;
const EN_VNOS = new RegExp(String.raw`^((?:[^\d+\-.,=]{0,12}=)?\s*[+−-]?\s*(?:\d{1,15}\s*/\s*)?)(${EN_STEVILO})(\s*/\s*)?(${EN_STEVILO})?`);
const izAngleskega = (x) => x.replace(/,/g, "").replace(".", ",");
export const vnosAngleski = (s) =>
  String(s ?? "").replace(EN_VNOS, (_, pred, a, crta = "", b = "") => pred + izAngleskega(a) + crta + izAngleskega(b));
const fmt = (x) => String(Number(x.toPrecision(10))).replace(".", ",").replace("-", "−");
const noVerdict = (remark) => ({ empty: true, ok: false, wrong: -1, ...(remark ? { remark } : {}) });

// AUDIT-356: »10 tisoč«, »4 milijarde«, »2 mio ljudi«: beseda za tisoč, milijon ali milijardo pomnoži vpisano število.
// { f, word, rest } ali null; »milijonina«, »tisočinka« in podobne besede niso množitelj.
const MULTIPLIER = /^(?:(tisoč(?:a|e|i|ev|ih|em|imi)?|tis\.|thousands?)|(milijon(?:a|i|e|u|ov|om|ih|oma)?|mio\.?|millions?)|(milijard(?:a|e|i|o|ah|am|ami)?|mrd\.?|billions?))(?![\p{L}])/iu;
function multiplier(unit) {
  const m = MULTIPLIER.exec(unit);
  return m ? { f: m[1] ? 1e3 : m[2] ? 1e6 : 1e9, word: m[0], rest: unit.slice(m[0].length).trim() } : null;
}
// Ali enota ob polju ali vprašanje že šteje v teh enotah (»Koliko milijonov …?«, »… v tisočih«): potem »2 milijona«
// pomeni tudi 2. Beseda drugje v besedilu (»Mesto ima 10 tisoč prebivalcev«) tega ne pove.
const countsIn = (c, f) =>
  multiplier(plainQ(c.unit).trim())?.f === f || (!c.unit && [...plainQ(c.q).matchAll(/(?:^|[^\p{L}])(?:(?:koliko(?:\s+je)?(?:\s+to)?|število)(?:\s+v)?(?:\s+celih)?|v)\s+(\p{L}+)/giu)].some((m) => multiplier(m[1])?.f === f));

/** @typedef {{ ok: boolean, wrong: number, empty?: boolean, remark?: "decimal" | "percent" | "fraction" | "unit" | "convert", note?: "pct", typed?: string, is?: string }} NumberResult */

/**
 * Odgovor na vprašanje z vpisom števila: { ok: true }, { ok: false, wrong } (wrong = indeks tipične napačne vrednosti
 * »~« ali -1) ali { empty: true } (brez sodbe, vpiše znova; nič ne gre med šibke točke): ni števila ali pa ima
 * remark: prava vrednost v zapisu, ki ga naloga ne dovoli (»decimal«, »percent«, »fraction«), ali enota, ki je ni
 * mogoče pretvoriti v enoto naloge (»unit«; AUDIT-227), ali enota, ki je naloga ne dovoli (»convert«: pri pretvorbi enot
 * vpisana dana količina ali drugačna enota, pri temperaturi druga lestvica, npr. K namesto °C).
 * note »pct«: napačno, ker »0,3 %« ni 0,3 (typed, is za izpis).
 * Odstotek je število (35 % = 0,35, AUDIT-214), ulomek »7/20« je 0,35; enota se pretvori (9 km/h = 2,5 m/s).
 * @returns {NumberResult}
 */
export function checkNumber(c0, input0) {
  // Prevedeno vprašanje sodimo po izvirniku (c.vir: slovensko besedilo in enota), zato je sodba v vseh jezikih enaka.
  const c = c0.vir ? { ...c0, ...c0.vir, vir: null } : c0;
  const input = c0.vir ? vnosAngleski(input0) : input0;
  const r = sodba(c, input);
  return c0.vir && r.note ? { ...r, typed: r.typed.replace(",", "."), is: r.is.replace(",", ".") } : r;
}
function sodba(c, input) {
  let tk = token(input) ?? fraction(input);
  if (!tk) return { empty: true, ok: false, wrong: -1 };
  const mult = multiplier(tk.unit);
  if (mult && !multiplier(plainQ(c.unit).trim())) {
    // »Koliko milijonov …?« z odgovorom 2: »2 milijona« je pravilno.
    const asked = countsIn(c, mult.f) && sodba(c, String(input).replace(mult.word, ""));
    if (asked?.ok) return asked;
    tk = { ...tk, value: tk.value * mult.f, alt: tk.alt == null ? null : tk.alt * mult.f, unit: mult.rest, decimals: 0 };
  }
  const wrong = c.wrong || [];
  const need = demands(c.q);
  const wantText = c.unit || (need.percent ? "%" : "");
  const want = parseUnit(wantText);
  // Pri temperaturi so »stopinj (Celzija)« in sam »°« stopinje Celzija, ne kot.
  const unitText = isTemp(want) && /^(?:°|stopinj[a-zčšž]*)(?:\s*(?:C|Celzij[a-zčšž]*))?$/i.test(tk.unit) ? "°C" : tk.unit;
  // Vpisano število pretvorimo v enoto naloge. Brez enote velja enota ob polju (tudi »%«).
  let conv = null; // null: brez pretvorbe
  let typed = null;
  if (tk.unit && wantText === "") {
    // Naloga brez enote: odstotek in promil spremenita vrednost (»35 %« = 0,35); druge besede in enote kot prej ne štejejo.
    typed = parseUnit(tk.unit);
    // »4800 %« pri »48 rastlin«: odstotek pri številu, večjem od 1, v nalogi brez odstotkov ni odgovor (brez sodbe).
    if (typed?.ratio && Math.abs(c.value) > 1 && !need.pct) return noVerdict();
    if (typed?.ratio) conv = (n) => n * typed.f;
    else typed = null;
  } else if (tk.unit && normUnit(unitText) !== normUnit(wantText)) {
    typed = parseUnit(unitText);
    if (!typed || !want || !sameDim(typed, want) || (dimensionless(want) && !(typed.ratio && want.ratio))) return noVerdict("unit");
    const scaled = Math.abs(typed.f - want.f) > 1e-12 * want.f || (typed.o || 0) !== (want.o || 0);
    // Temperatura v drugi lestvici (K, °F pri °C): razlika ali temperatura? 290 K je razlika 290 °C, a temperatura 16,85 °C.
    if (scaled && (isTemp(typed) || isTemp(want))) return noVerdict("convert");
    // Pretvorba enot: dana količina (»6500 g« pri »6500 g … v osnovni enoti SI«) ali druga enota ni odgovor.
    if (scaled && (need.convert || givenInQuestion(c.q, tk.value, typed))) return noVerdict("convert");
    conv = (n) => convert(n, typed, want);
  }
  const x = conv ? conv(tk.value) : tk.value;
  const xAlt = tk.alt == null ? null : conv ? conv(tk.alt) : tk.alt;
  const ratioField = !!want?.ratio; // odgovor v % (ali ‰): vnos brez enote je v odstotkih
  const pctTyped = !!typed?.ratio && !ratioField;
  if (hit(x, c) || (xAlt != null && hit(xAlt, c))) {
    if (!ratioField) {
      if (pctTyped && (need.decimal || need.fraction)) return noVerdict(need.decimal ? "decimal" : "fraction");
      if (tk.frac && need.decimal) return noVerdict("decimal");
      if (!tk.frac && !pctTyped && need.fraction && !need.decimal) return noVerdict("fraction");
    } else if (tk.frac && need.decimal) return noVerdict("decimal");
    if (hit(x, c)) return { ok: true, wrong: -1 };
  }
  // Odgovor v odstotkih, vpisan kot delež (»0,35« ali »7/20« pri 35 %): prava vrednost v napačnem zapisu, ne tipična
  // napaka »~ 0,35« (pravilna vrednost nikoli ni »napačno«).
  if (ratioField && !tk.unit && hit(tk.value / want.f, c)) return noVerdict("percent");
  // »0,3 %« pri pravilnem 0,3: znak % deli s 100. Napačno, z razlago o znaku (ne s tujo tipično napako).
  if (pctTyped && hit(tk.value, c)) return { ok: false, wrong: -1, note: "pct", typed: `${fmt(tk.value)} ${tk.unit}`, is: fmt(x) };
  // Tipična napačna vrednost »~« ima svojo natančnost (izpisane decimalke), ne tolerance pravilnega odgovora.
  const exact = wrong.findIndex((w) => near(x, w.value, w.tol ?? c.tol));
  if (exact >= 0) return { ok: false, wrong: exact };
  // »12.345« je lahko 12,345 ali dvanajst tisoč: branje s tisočicami velja le, če prvo branje ni tipična napaka
  // (»2.345« pri pretvorbi kg v g je napaka »~ 2,345«, ne pravilni odgovor 2345).
  if (xAlt != null) {
    if (hit(xAlt, c)) return { ok: true, wrong: -1 };
    const i = wrong.findIndex((w) => near(xAlt, w.value, w.tol ?? c.tol));
    if (i >= 0) return { ok: false, wrong: i };
  }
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
