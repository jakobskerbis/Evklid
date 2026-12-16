// Prepoznava matematične naloge in učenčevih trditev v besedilu klepeta za sodbo s SymPy (server/preverjanje/sodba-cas.js).
// Naročilo j, 6. 12. 2026 (»celovito povečanje pokritosti matematičnega preverjanja«): čim več učenčevih korakov in
// rezultatov naj presodi koda. Ta modul ne računa: samo prebere, kaj je naloga (vrsta, izraz, enačba, neznanka) in
// kaj učenec trdi (verige »a = b = c«, rešitve, neenačbe), ter zapis prevede v zapis, ki ga bere server/cas/worker.py.
// Ob dvomu vrne null: raje brez sodbe kot napačna sodba (docs/preverjanje.md).
import { texToText, mesanaStevila } from "../../public/scan/solvecore.js";

// ---------------------------------------------------------------------------
// TeX in Unicode v navaden zapis

// Ukazi, ki jih texToText izgubi (»\sin 150^\circ« → »sin 150^«, »\int« izgine), prevedemo prej.
const TEX_PRE = [
  // mešano število v TeX (»2\\frac{1}{2}« = 2½ ali 2·½?): neprebrano (enajsti pregled)
  [/(\d)\s*(?=\\[dt]?frac\s*\{?\s*\d)/g, "$1⍰"],
  [/\\[dt]frac(?![a-zA-Z])/g, "\\frac"],
  [/\\pm(?![a-zA-Z])/g, "±"],
  [/\\mp(?![a-zA-Z])/g, "∓"],
  [/\\(?:lvert|rvert|vert|mid)(?![a-zA-Z])|\\left\s*\||\\right\s*\|/g, "|"],
  [/\\(arcsin|arccos|arctan)(?![a-zA-Z])/g, "$1"],
  [/\\div(?![a-zA-Z])/g, ":"],
  [/\\approx(?![a-zA-Z])/g, "≈"],
  [/\\not\s*=/g, "≠"],
  [/\\(?:Rightarrow|implies|rightarrow|to|Longrightarrow|longrightarrow)(?![a-zA-Z])/g, "⇒"],
  [/\^\s*\{?\s*\\circ\s*\}?|\\circ|\\degree/g, "°"],
  [/\\int(?:\\limits)?\s*_\s*\{([^{}]*)\}\s*\^\s*\{([^{}]*)\}/g, " ∫ od $1 do $2 "],
  [/\\int(?:\\limits)?\s*_\s*([^\s{}^]+)\s*\^\s*([^\s{}]+)/g, " ∫ od $1 do $2 "],
  [/\\int(?:\\limits)?/g, " ∫ "],
  // ukaz brez zavitih oklepajev vzame en znak, kot v TeX-u (»\\sqrt3« = √3, »\\frac12« = 1/2); texToText bi ga izgubil
  [/\\sqrt\s*\d\d|\\frac\s*\d\d\d/g, "⍰"],
  [/\\sqrt\s*([0-9a-zA-Z])/g, "\\sqrt{$1}"],
  [/\\frac\s*([0-9a-zA-Z])\s*([0-9a-zA-Z])/g, "\\frac{$1}{$2}"],
  // »\\frac{1}2«, »\\frac1{2}«, »\\frac{x+1}2«: mešani oklepaji, texToText bi argumente zlepil (»12«): neprebrano
  // (devetnajsti pregled)
  [/\\frac(?!\s*\{(?:[^{}]|\{[^{}]*\})*\}\s*\{)/g, "⍰"],
  [/\\(?:left|right|big|Big|bigg|Bigg)(?![a-zA-Z])/g, ""],
  [/\\[,;:!]|\\quad|\\qquad|~/g, " "],
  [/\\(?:le|leq|leqslant)(?![a-zA-Z])/g, "≤"],
  [/\\(?:ge|geq|geqslant)(?![a-zA-Z])/g, "≥"],
  [/\\(?:ne|neq)(?![a-zA-Z])/g, "≠"],
  [/\\infty/g, "∞"],
  [/\\in(?![a-zA-Z])/g, "∈"],
  [/\\(?:mathbb|mathrm|text|textrm|operatorname)\s*\{([^{}]*)\}/g, "$1"],
  [/\\(alpha|beta|gamma|delta|varphi|phi|theta|omega|lambda|mu)(?![a-zA-Z])/g, "$1"],
  [/\\(?:cdot|times)(?![a-zA-Z])/g, "·"],
  [/\\(?:tg)(?![a-zA-Z])/g, "tan"],
  [/\\(sin|cos|tan|cot|ln|log|lg|exp)(?![a-zA-Z])/g, "$1"],
  // »6!« v TeX je fakulteta, ne ločilo (dvanajsti pregled)
  [/!/g, "⍰"],
];

// Ukazi, ki jih po TEX_PRE pravilno prevede texToText; vsak drug ukaz je neprebran.
const TEX_ZNANI = new Set(["left", "right", "big", "Big", "bigg", "Bigg", "cdot", "pi", "frac", "sqrt", "sin", "cos", "tan", "cot", "ln", "log", "exp", "quad", "qquad"]);

// texToText na koncu izbriše vsak preostali ukaz in zaviti oklepaj: »\\sqrt(16)«, »\\sqrt\\frac{1}{4}«, »\\frac {3}{4}«
// (presledek), »{2^{3}}^{2}«, »\\cos{3x - 1}« bi se tiho prebrali kot drug račun. Iste pretvorbe naredimo tu; če ostane
// »\\sqrt«, »\\frac« ali zaviti oklepaj, je zapis neprebran (dvajseti pregled).
function texOstanek(s) {
  let out = String(s).replace(/\\left|\\right|\\big|\\Big/g, "").replace(/\{,\}/g, ".").replace(/\\[{}]/g, " ");
  for (let i = 0; i < 12; i++) {
    const prej = out;
    out = out
      .replace(/\^\{([^{}]*)\}/g, "^($1)")
      .replace(/\\sqrt\{([^{}]*)\}/g, "sqrt($1)")
      .replace(/\\frac\{([^{}]*)\}\{([^{}]*)\}/g, "(($1)/($2))")
      .replace(/_\{([^{}]*)\}/g, "_$1");
    if (out === prej) break;
  }
  return /[{}]|\\sqrt|\\frac/.test(out);
}

/** Besedilo z $…$ in $$…$$ → navaden zapis (TeX segmenti prevedeni, ostalo besedilo ostane). */
export function izTeX(text) {
  return String(text || "")
    .replace(/\\\(([\s\S]+?)\\\)|\\\[([\s\S]+?)\\\]/g, (_, a, b) => `$${a ?? b}$`)
    .replace(/\$\$([\s\S]+?)\$\$|\$([^$\n]+?)\$/g, (_, a, b) => {
      let s = a ?? b;
      for (const [re, to] of TEX_PRE) s = s.replace(re, to);
      // ukaz, ki ga texToText ne pozna, bi izbrisal (»\\binom«, »\\overline«, »\\sqrt[3]«): oznaka ⍰ = neprebrano,
      // sodba kode se nato odpove (deseti pregled)
      s = s.replace(/\\sqrt\s*\[/g, "⍰[").replace(/\\([a-zA-Z]+)/g, (m, c) => (TEX_ZNANI.has(c) ? m : "⍰"));
      return ` ${texOstanek(s) ? "⍰" : ""}${texToText(s)} `;
    });
}

// Imena, ki jih worker pozna kot funkcije ali konstante (vse drugo z več črkami je produkt enočrkovnih neznank).
const FN = ["sqrt", "root", "cbrt", "exp", "ln", "log", "lg", "sin", "cos", "tan", "cot", "asin", "acos", "atan", "arcsin", "arccos", "arctan", "sinh", "cosh", "tanh", "Abs", "abs", "diff", "pi", "oo", "factorial", "binomial"];
const FN_RE = FN.join("|");
// Slovenske okrajšave in zapisi, ki jih worker ne pozna.
const FN_SL = [[/\btg\b/g, "tan"], [/\bctg\b/g, "cot"], [/\barc\s*tg\b/g, "atan"], [/\barc\s*sin\b/g, "asin"], [/\barc\s*cos\b/g, "acos"]];

/**
 * Matematični zapis (navaden, že brez TeX) → zapis za worker (SymPy). null, če zapis ni čista matematika.
 * Slovenski dogovori: decimalna vejica, »:« deljenje, »log x« je desetiški logaritem (kot »lg«), »tg« je tangens,
 * stopinje »°«. opts.stopinje: kotne funkcije golega števila (»sin 150«) so v stopinjah (naloga je v stopinjah).
 */
export function vSympy(src, opts = {}) {
  let s = String(src || "").trim();
  if (!s || s.length > 300) return null;
  // mešano število (»2 1/2«) je dvoumno (AUDIT-105): brez sodbe
  if (mesanaStevila(s) !== s) return null;
  // »6/8 : 4/9«: ulomkova črta veže močneje kot deljenje z »:« ali »÷« (sicer bi bilo ((6/8)/4)/9)
  if (/[\d)]\s*[:÷]\s*[\d(]/.test(s)) s = s.replace(/(?<![\w^.)/])(\d+(?:[.,]\d+)?)\/(\d+(?:[.,]\d+)?)(?![\w(^./])/g, "($1/$2)");
  s = s
    .replace(/[−–—]/g, "-")
    .replace(/[·×⋅∙•]/g, "*")
    .replace(/÷/g, "/")
    .replace(/(?<=[\d)a-zA-Z])\s*:\s*(?=[\d(a-zA-Z√])/g, "/")
    .replace(/π/g, "pi")
    .replace(/∞/g, "oo")
    .replace(/²/g, "^2")
    .replace(/³/g, "^3")
    .replace(/⁻¹/g, "^(-1)")
    .replace(/′/g, "'");
  for (const [re, to] of FN_SL) s = s.replace(re, to);
  // tisočice s presledkom (»50 000«) in decimalna vejica (»0,64«); »1,2,3« je seznam: ne
  if (/\d,\d+,\d/.test(s)) return null;
  // periodično decimalno število (»0,8(3)«) in pika kot ločilo tisočic (»1.000«): dvoumno
  // tisočice s piko (»3.000«, tudi »3.000,00«) in angleški zapis (»1,000.00«) sta dvoumna: brez sodbe (49. pregled)
  if (/\d[.,]\d*\(\d+\)/.test(s) || /(?<![\d.,])\d{1,3}(?:\.\d{3})+(?![\d.])/.test(s) || /(?<![\d.,])\d{1,3}(?:,\d{3})+\.\d/.test(s)) return null;
  s = s.replace(/(?<![\d.,])(\d{1,3})(?:[  ](\d{3}))+(?!\d|[.,]\d{3}(?!\d))/g, (m) => m.replace(/[  ]/g, ""));
  s = s.replace(/(\d),(\d)/g, "$1.$2");
  if (/,/.test(s)) return null;
  // |…| → Abs(…) (brez gnezdenja)
  if ((s.match(/\|/g) || []).length % 2) return null;
  s = s.replace(/\|([^|]+)\|/g, "Abs($1)");
  // √ in sqrt brez oklepajev
  s = s.replace(/[√]\s*\(/g, "sqrt(").replace(/[√]\s*(\d+(?:\.\d+)?|[a-zA-Z])/g, "sqrt($1)").replace(/[∛]\s*(\d+(?:\.\d+)?|[a-zA-Z]|\([^()]*\))/g, "cbrt($1)");
  s = s.replace(/\bsqrt\s*(\d+(?:\.\d+)?|[a-zA-Z])(?![a-zA-Z(])/g, "sqrt($1)");
  // »log_2 8«, »log_{2}(x)«, »log2 8«: osnova z indeksom
  // osnova brez vračanja (»log_10(x)« ni »log_1(0)(x)«)
  s = s.replace(/\blog_\{?(\d+(?:\.\d+)?(?![\d.])|[a-z])\}?\s*(?!\()((?:[+-]?\d+(?:\.\d+)?|[a-zA-Z](?![a-zA-Z]))(?:\^(?:\{\d+\}|\(\d+\)|\d+(?![\d.])))?)/g, "log_$1($2)");
  s = s.replace(/\blog_\{?(\d+(?:\.\d+)?|[a-z])\}?\s+\(/g, "log_$1(").replace(/\blog_\{(\d+(?:\.\d+)?|[a-z])\}\s*\(/g, "log_$1(");
  // funkcija brez oklepajev: »sin x«, »sin 2x«, »ln 7«, »cos120«, »sin^2 x« (tega ne: dvoumno)
  if (new RegExp(`\\b(?:${FN_RE})\\s*\\^`).test(s)) return null;
  const ARG = String.raw`([+-]?\d*(?:\.\d+)?(?:[a-zA-Z](?![a-zA-Z(]))?(?:\^\(?-?\d+\)?)?°?)`;
  s = s.replace(new RegExp(`\\b(sin|cos|tan|cot|ln|lg|log|exp)\\s*(?!\\()${ARG}`, "g"), (m, f, a) => (a && /[\da-zA-Z]/.test(a) ? `${f}(${a})` : m));
  // stopinje pri golem številu v nalogi s stopinjami (»sin 150« = sin 150°)
  if (opts.stopinje) s = s.replace(/\b(sin|cos|tan|cot)\((\d+(?:\.\d+)?)\)/g, (m, f, a) => `${f}(${a}°)`);
  if (/°\s*[\d(a-zA-Z]/.test(s)) return null;
  s = s.replace(/°/g, "*pi/180");
  // »log x« brez osnove: v slovenski šoli desetiški logaritem
  // »log (x)« s presledkom je tudi desetiški (dvaindvajseti pregled)
  s = s.replace(/\blog\s*\(/g, "lg(");
  // več črk zapored, ki niso ime funkcije: produkt enočrkovnih neznank (»3xy« = 3·x·y, »ab« = a·b)
  s = s.replace(/[a-zA-Z]{2,}/g, (w) => {
    if (new RegExp(`^(?:${FN_RE})$`).test(w) || /^lg$|^log_?$/.test(w)) return w;
    // funkcija na začetku besede (»xsin« ne): ne razumemo
    const m = new RegExp(`^([a-zA-Z]*?)(${FN_RE})$`).exec(w);
    if (m) return [...m[1]].join("*") + "*" + m[2];
    return [...w].join("*");
  });
  s = s.replace(/\s+/g, " ").trim();
  if (!s || /[^0-9a-zA-Z+\-*/^().\s_<>=!]/.test(s)) return null;
  // oklepaji morajo biti v ravnovesju
  let d = 0;
  for (const c of s) {
    d += c === "(" ? 1 : c === ")" ? -1 : 0;
    if (d < 0) return null;
  }
  return d === 0 ? s : null;
}

/** Neznanke (ena črka) v zapisu za worker, brez imen funkcij in konstant. */
export function neznanke(sym) {
  const t = String(sym || "").replace(new RegExp(`\\b(?:${FN_RE}|lg|log_[0-9a-z]+)\\b`, "g"), " ");
  return [...new Set((t.match(/(?<![a-zA-Z_])[a-zA-Z](?![a-zA-Z_])/g) || []).filter((c) => c !== "e" && c !== "i" && c !== "C" && c !== "K"))].sort();
}

// ---------------------------------------------------------------------------
// Trditve v učenčevem sporočilu

// Besede, ob katerih zapis ni učenčeva trditev (hipoteza, primer, dvom, citat napake).
const NI_TRDITEV = /(?<!\p{L})(?:če|ko bi|recimo|denimo|npr|na primer|mislil[a]? sem|ne vem|ne razumem|zakaj|kako|ampak sem|namesto|ali je|a je|kaj če)(?!\p{L})/iu;
// Zavrnitev kandidata (»x = -3 ni v definicijskem območju«, »-2 odpade«).
export const ZAVRNE = /(?<!\p{L})(?:ni (?:v definicijsk\p{L}*|rešitev|dobra|ustrezn\p{L}*|možn\p{L}*)|ne (?:ustreza|pride v poštev|velja|zadošča|gre|šteje|pride)|odpade|odpadeta|izpade|izpadeta|ne obstaja|ne obstajata|ni prav|ni dobr\p{L}*|zavržem|zavrž\p{L}*|izloč\p{L}*|ni pravil\p{L}*)(?!\p{L})/iu;
// Vezniki, ki ločijo trditve (»…, torej x = 3«, »… in x = 6«).
const VEZNIK = /\s+(?:torej|zato|potem|nato|tako|in|ali|pa|ter|dobim|dobimo|dobiš|sledi|ostane|ostaneta|skupaj|oziroma|tj\.?|so|sta|je)\s+/giu;

/**
 * Deli sporočila, ki so čista matematika (z relacijo ali brez), v vrstnem redu, z besedami okoli.
 * [{ zapis (navaden), pred (besede pred zapisom v istem delu), za (besede za njim), zavrnjen, del (indeks dela) }]
 */
export function deliTrditev(text) {
  const t = izTeX(text)
    .replace(/[−–—]/g, "-")
    // oznaka pogoja (»pogoj: x > 1«, »D: x ≠ 0«, »definicijsko območje: …«): pogoj ni korak reševanja
    .replace(/(^|\n)[ \t]*(?:pogoj\p{L}*|D_?f?|def\p{L}*\.?(?:\s+območje)?|definicijsko\s+območje|domena)\s*:\s*/giu, "$1\u2063")
    // okrajšave veznikov (»x = -6 oz. x = 4«, »x = 8 tj. x = -2«): pika ni konec stavka (49. pregled)
    .replace(/(?<!\p{L})(?:oz|ozr|ozir)\.(?=\s)/giu, "oziroma")
    .replace(/(?<!\p{L})tj\.(?=\s)/giu, "tj")
    .replace(/(?<=\S):\s+(?=\S)/g, "\n") // »najprej delim z 2: x^2 - …« (oznaka), ne »6 : 2«
    .replace(/(?<=[^\d\s])\.\s+|(?<=\d)\.\s+(?=\p{L})/gu, "\n") // konec stavka
    .replace(/[;!?]+/g, "\n")
    .replace(/\s*(?:→|⇒|⟹|=>)\s*/g, ", "); // »x = (7 ± 3)/2 → x = 5, x = 2«
  const out = [];
  let del = 0;
  let vr = -1;
  for (const vrstica of t.split(/\n+/)) {
    vr++;
    // vejica s presledkom loči trditve, decimalna (»0,64«) ne; vejica v oklepaju (točka, interval) ne
    const kosi = [];
    let cur = "";
    let depth = 0;
    for (let i = 0; i < vrstica.length; i++) {
      const c = vrstica[i];
      if ("([{".includes(c)) depth++;
      else if (")]}".includes(c)) depth = Math.max(0, depth - 1);
      if (c === "," && depth === 0 && /\s/.test(vrstica[i + 1] || " ")) {
        kosi.push(cur);
        cur = "";
      } else cur += c;
    }
    kosi.push(cur);
    const pogoj = vrstica.startsWith("\u2063");
    if (pogoj) kosi[0] = kosi[0].slice(1);
    for (const kos of kosi) {
      const dvom = NI_TRDITEV.test(kos);
      // zavrnjen je kandidat, ob katerem stoji zavrnitev (»x = -3 ni v definicijskem območju, zato je rešitev x = 3«)
      let zadnji = -1;
      for (const p of kos.split(VEZNIK)) {
        const z = izlusci(p);
        if (z) {
          out.push({ ...z, zavrnjen: ZAVRNE.test(p), dvom, del, vr, ...(pogoj ? { pogoj: true } : {}) });
          zadnji = out.length - 1;
        } else if (zadnji >= 0 && ZAVRNE.test(p)) out[zadnji].zavrnjen = true; // »x = -3 pa ne velja«
      }
      del++;
    }
  }
  return out;
}

// Iz dela besedila odreže besede spredaj in zadaj; ostane čista matematika ali null.
const BESEDA = /^\p{L}{2,}$/u;
const ENOTA = /^(?:[kcmdµun]?(?:m|g|s|l|L|N|J|W|V|A|Pa|Hz|mol)|h|min|t|ha|°C|K|€|eur\p{L}*|evr\p{L}*|%|cm\^?[23]|m\^?[23]|dm\^?[23]|mm\^?[23]|km\/h|m\/s|lit\p{L}*)$/u;
// Kratke slovenske besede (2–4 črke), ki jih jeBeseda sicer ne odreže, ker so lahko zmnožek spremenljivk (»xy«, »abc«).
const KRATKE = /^(?:do|sem|si|smo|ste|so|sta|imam|ima|imaš|imamo|zdaj|zato|tako|tak|kot|ker|pri|mi|ti|ga|jo|to|tu|tam|že|pa|da|še|res|kar|ali|mam|dobi|vem|ok|okej|oke|aha|ja|ne|tudi|samo|nato|nam|vas|moj|moja|moje|moji|dva|dve|tri|ta|ki|te|tej|ni|je|bo|bi)$/i;
function izlusci(p) {
  // alineja (»- x = 3«, »• …«) se odreže; predznak (»-x - 3y = 14«, »- 3«, »-(x+1)«) ostane
  let s = p.trim().replace(/^[\s\-–•*>]+(?=\S)/, (m) => (/^\s*-(?:\s*\d|[\p{L}(√|])/u.test(p) ? m : "")).trim();
  if (!s) return null;
  const pred = [];
  const za = [];
  let toks = s.split(/\s+/);
  const jeBeseda = (w) => {
    const c = w.replace(/^[(„"»«]+|[)"«».,:]+$/g, "");
    if (KRATKE.test(c)) return true; // »Dobil sem x = 6«, »Imam x = 8«: kratke slovenske besede niso spremenljivke
    return BESEDA.test(c) && !new RegExp(`^(?:${FN_RE}|tg|ctg|lg|log)$`).test(c) && !/^[a-zA-Z]{2,4}$/.test(c);
  };
  // slovenski enočrkovni predlogi in vezniki pred zapisom (»z 2«, »v točki«)
  // (ne pred operatorjem: »a + 3b« je izraz)
  while (toks.length && (jeBeseda(toks[0]) || /^[zsvkoaiu]$/i.test(toks[0]) && toks.length > 1 && !/^[=<>≤≥(+\-−*/·:^]/.test(toks[1]))) pred.push(toks.shift());
  // zadaj besede (tudi kratke »ni«, »je« in predlog pred besedo: »x = -3 ni v definicijskem območju«)
  while (toks.length > 1) {
    const w = toks.at(-1);
    if ((jeBeseda(w) && !ENOTA.test(w)) || ((/^(?:ni|je|so|sta|ne|da|pa|in|ok|okej|oke|ja|aha)$/i.test(w) || (/^\p{L}$/u.test(w) && za.length)) && /[\d)=a-zA-Z]$/.test(toks.at(-2)))) za.unshift(toks.pop());
    else break;
  }
  // kratke angleške ali slovenske besede (»je«, »in«) med zapisom pomenijo, da to ni čist zapis
  const zapis = toks.join(" ").replace(/[.,]+$/, "").trim();
  if (!zapis || !/[\da-zA-Zπ√]/.test(zapis)) return null;
  if (toks.some((w) => /^\p{L}{3,}$/u.test(w) && !new RegExp(`^(?:${FN_RE}|tg|ctg|lg|log|dx|dt)$`).test(w) && !ENOTA.test(w))) return null;
  return { zapis, pred: pred.join(" "), za: za.join(" ") };
}

/** Razdeli zapis na relacijo: { rel: "=", deli: [...] } (veriga z enakimi relacijami) ali null. */
export function relacija(zapis) {
  const s = String(zapis).replace(/<=|≤/g, "≤").replace(/>=|≥/g, "≥").replace(/!=|≠/g, "≠");
  const rels = s.match(/[=<>≤≥≠≈]/g) || [];
  const deli = s.split(/[=<>≤≥≠≈]/).map((x) => x.trim());
  if (deli.some((x) => !x)) return null;
  return { rels, deli };
}

// ---------------------------------------------------------------------------
// Naloga

const GLAGOL = /(?<!\p{L})(?:reši|rešite|rešimo|izračunaj|izračunajte|poenostavi|poenostavite|razstavi|razstavite|odvajaj|odvajajte|integriraj|določi|določite|poišči|poiščite|pretvori|seštej|odštej|zmnoži|deli|okrajšaj|racionaliziraj|koliko je|zapiši|solve|calculate|compute|evaluate|simplify|factor|differentiate|integrate|find)(?!\p{L})/iu;

// Definicije funkcij v besedilu naloge: »f(x) = x^2 + 1, g(x) = 2x - 3.« → { f: "x^2+1", g: "2*x-3" }.
export function definicije(text) {
  const t = izTeX(text).replace(/[−–—]/g, "-");
  const out = new Map(); // ime funkcije iz besedila: Map, nato objekt brez prototipa (CodeQL)
  for (const m of t.matchAll(/(?<![\p{L}\d])([a-hk-z])\s*\(\s*x\s*\)\s*=\s*([^=\n;]+?)(?=(?:\s*[,;]\s+(?:\p{L}|[a-z]\s*\()|\.\s|\.$|\s+(?:in|na|v|za|ter|pri|je|ki|med|z|s|ali|and|for|on)\s|\?|\n|$))/gu)) {
    const sym = vSympy(m[2].trim());
    if (sym && !out.has(m[1])) out.set(m[1], sym);
  }
  return Object.assign(Object.create(null), Object.fromEntries(out));
}

// Interval ali območje rešitev: »na intervalu [0, 2π)«, »x ∈ [0, 2π]« → zapis za worker; »za vse realne x« → "".
function obmocje(t) {
  const m = /(?:interval\p{L}*|∈|območj\p{L}*)\s*([[(])\s*([^,\]\)]+?)\s*,\s*([^\]\)]+?)\s*([\])])/iu.exec(t);
  if (!m) return "";
  const a = vSympy(m[2]);
  const b = vSympy(m[3]);
  return a && b ? `${m[1]}${a}, ${b}${m[4]}` : null;
}

// Zaokroževanje v nalogi: »na dve decimalki«, »na 3 decimalna mesta«, »na eno decimalko«.
const STEVNIK = { eno: 1, ena: 1, dve: 2, dva: 2, tri: 3, štiri: 4, pet: 5 };
export function decimalke(t) {
  const m = /na\s+(\d|eno|ena|dve|dva|tri|štiri|pet)\s+(?:decimalk\p{L}*|decimaln\p{L}*|mest\p{L}*)/iu.exec(t);
  if (!m) return null;
  return /\d/.test(m[1]) ? Number(m[1]) : STEVNIK[m[1].toLowerCase()];
}

// Zadnji matematični zapis za besedo (»Poenostavi (2a - 3)^2 - (a+1)(a-1)«): do konca stavka, brez besed.
function zapisZa(t, re) {
  const m = re.exec(t);
  if (!m) return null;
  let rest = t.slice(m.index + m[0].length);
  rest = rest.replace(/^[\s:,]*(?:(?:enačb\p{L}*|neenačb\p{L}*|sistem\p{L}*|izraz\p{L}*|ulom\p{L}*|funkcij\p{L}*|polinom\p{L}*|odvod\p{L}*|vrednost\p{L}*|imenovalec|števec|prosim|na\s+tri|the|equation|expression)\s*)*/iu, "");
  const stop = rest.search(/(?:\.\s|\.$|\?|\n|;|\s+(?:na\s+(?:interval|\d|eno|dve|tri)|za\s+vse|v\s+(?:radian|stopinj)|in\s+(?:povej|zapiši|določi))|,\s+(?:\p{L}{3,}))/iu);
  const z = (stop >= 0 ? rest.slice(0, stop) : rest).trim();
  return z || null;
}

/**
 * Vrsta naloge iz učenčevega sporočila z nalogo. null, če naloge ne prepoznamo zanesljivo.
 * { vrsta: "enacba" | "neenacba" | "sistem" | "odvod" | "integral" | "dolocen" | "izraz" | "razstavi" | "vrednost"
 *   | "nicle" | "stacionarne" | "ekstrem" | "teme" | "pretvori" | null, ... , def: definicije funkcij, stopinje }
 * Tudi brez prepoznane vrste vrne definicije funkcij, točke in podatke (za sodbo vmesnih količin), če jih je kaj.
 */
// Račun z enotami (»2 dm · 3 m«, »2,5 m + 30 cm«, »6 dm^3 : 2 dm«) v nalogi z izrazom: enote niso spremenljivke,
// algebrska enakost ne pomeni fizikalne (šestnajsti pregled). Pretvorbe sodi pot »pretvori« z enotami.
const ENOTA_V_RACUNU = /\d\s*(?:[kcdmµun]?(?:m|g|s|l|L|N|J|W|V|A)|min|h|t|ha)(?:\s*\^?\s*[23²³])?(?![\p{L}(])/u;
// Argument funkcije brez oklepaja, ki mu sledi potenca ali deljenje (»ln e^x«, »log_3 9^x«, »log_2 1/8«, »sin 3π/2«,
// »sin x/2«; s presledkom »log 20 / log 3« je deljenje; »ln e^2«, »sin x^2« z golim številom beremo), in »√x^2«: kje se argument konča, ni zanesljivo; ne sodimo (osemnajsti pregled)
const ARG_DVOUMEN_RE = /(?<![a-zA-Z])(?:ln|lg|log(?:_\{?[\w.]+\}?(?![\w.}]))?|sin|cos|tan|tg|ctg|cot|arcsin|arccos|arctan)\s*(?![\s(^])[^\s()^/=<>,;]+(?:\/|\^(?!\d+(?![\d.,]*[a-zA-Z(√π])))|(?:√|(?<![a-zA-Z])sqrt)\s*[a-zA-Z\d]+\s*\^|(?<![a-zA-Z])(?:ln|lg|log(?:_\{?[\w.]+\}?(?![\w.}]))?|sin|cos|tan|tg|ctg|cot)\s*\d+(?:[.,]\d+)?\s+[bcdefghjlmnpqrtuwxyABCDEFGHJLMNPQRTUWXYπ](?![a-zA-Z])|\^\s*(?!(?:sin|cos|tan|ln|log|lg|pi|sqrt|exp)(?![a-zA-Z]))[a-zA-Z]{2,}|[⁰¹²³⁴⁵⁶⁷⁸⁹]{2,}|\+\s*-\s*\d|-\s*\+\s*\d|[\/:]\s*\d+(?:[.,]\d+)?\s*π|\(\s*-[^()]*\)\s*\^\s*[({]*\s*-?\s*[({]*\s*\d+(?:[.,]\d+)?\s*[)}]*\s*[/:]|\(\s*-[^()]*\)\s*\^\s*[({]*\s*-?\s*\d+[.,]\d|(?:√|(?<![a-zA-Z])sqrt)\s*(?:[({]\s*-\s*\d+(?:[.,]\d+)?\s*[)}]|-\s*\d)|(?<![a-zA-Z])arc\s*(?:cot|ctg)|(?<![a-zA-Z])acot|°\s*\^|\^\s*\(?\s*[-+]?\s*∞|(?<![a-zA-Z])(?:sin|cos|tan|tg|ctg|cot)\s*\d+(?:[.,]\d+)?\s*π|π(?:\^\d+)?[a-zA-Z]|(?<![a-zA-Z])e\d|\^\s+\d+\s+[bcdefghjlmnpqrtuwxyABCDEFGHJLMNPQRTUWXY](?![a-zA-Z])/;
// »√x²«, »sin x²«: Unicode potenco beremo kot »^2« šele v vSympy, zato jo za preverjanje dvoumnosti prevedemo prej
// (devetnajsti pregled: »√x²«, »2³²«, »sin 2 x«, »2^ab«, »x = +-3«, »|2|-3|-5|«, »2πr«, »e3«, »e^ 2 x«)
// »|2|-3|-5|«: navpičnica, ki lahko zapre ali odpre absolutno vrednost (pred njo operand, za njo operand)
const absDvoumno = (s) => (s.match(/\|/g) || []).length >= 3 && /(?:\d|(?<![a-zA-Z])[a-zA-Z]|\))\s*\|\s*[-−+]?\s*[\w(√]/.test(s);
export const ARG_DVOUMEN = { test: (s) => absDvoumno(String(s)) || ARG_DVOUMEN_RE.test(String(s)) || ARG_DVOUMEN_RE.test(String(s).replace(/²/g, "^2").replace(/³/g, "^3")) };
// Naloga s puščico (»2^x = 8 → 16«: popravek naloge ali odgovor?), z zapisom operacije (»= 9 / -3«, »= 10 / 2«) ali
// s številko v oklepaju na koncu (»(5)«, »(2019)«): kaj je naloga, ni zanesljivo (triindvajseti pregled)
const NALOGA_DVOUMNA = /[→⇒⟹]|=>|\/\s*[-+−·:*×/]|\/\s*\(\s*[-+−]\s*\d+\s*\)\s*(?:[.\n]|$)|\s\/\s*[-+−]?\d|(?<!(?:log|ln|lg|sin|cos|tan|tg|ctg|cot|sqrt|exp))\s\(\s*\d+\s*\)\s*(?:[.\n]|$)/;
// številki, ločeni s presledkom (»7 8«, »1 5«, »2x = 1 0«): produkt, seznam ali tipkarska napaka; tisočice (»3 500«) in meje
// »od 1 do 3 2x« nista dvoumni (petindvajseti pregled)
export const presledekMedStevili = (t) => /\d[ \t]+\d/.test(String(t).replace(/(?<![\d.,])\d{1,3}(?:[ \t]\d{3})+(?:,\d+)?(?![\d.,])/g, "N").replace(/(?<!\p{L})od\s+\S+\s+do\s+[-+]?[\d.,]+|_\s*\{?[\d.,]+\}?/giu, "M"));
// zapis z dvema branjema (»(x + 1)2«, »x 2 − 3x«, »(1,2)·(3,4)«; 30. pregled; »2^3^2«, »e^x^2«, »log_2 8^2«, »6 ÷ 2(1 + 2)«, »12x^2 : 4x«, »sin x^2«, »ln e^2«): brez sodbe (petindvajseti pregled)
export const dvoumenZapis = (t) => presledekMedStevili(t) || /\^\s*(?:[\w.]+|\([^()]*\))\s*\^|(?<!\p{L})(?:sin|cos|tg|tan|ctg|cot|ln|log|lg)\s*(?:_\s*(?:\{[^{}]*\}|[\d.,]+|[a-z]))?\s*[a-z\d]+\s*\^|\^[a-z][-+]\d|\)[ \t]*\d|(?<![\p{L}\d])[bcdefghjlmnpqrtwxyBCDEFGHJLMNPQRTWXY][ \t]+\d|\(\s*[-+]?\d+,\d+\s*\)|(?:÷|(?:[\d)²³]|(?<!\p{L})[a-z])\s*:)\s*\d+(?:[.,]\d+)?\s*[a-zA-Z(√π]/u.test(String(t));
// »2^2x«, »e^2x«, »√2x«: eksponent ali koren samo na številu ali na celem produktu? Brez sodbe (35. pregled)
// »360/2π«, »1/2√2«, »6/2(1 + 2)«, »x/2π«: deljenje s številom ali s celim produktom? (36. pregled)
export const deljenjeDvoumno = (t) => /\/\s*(?:\d+(?:[.,]\d+)?|[a-zA-Z])\s*[a-zA-Z(√π]/.test(String(t));
// »x^1/2« (koren ali x/2?), »√x+1«, »1/x+1« (manjka oklepaj?), »log_0,5« (decimalna osnova je v SymPy približek; 40. pregled)
// »4^x/2«, »1/x^2+1«, »√x/2«, »2^-x+1«, »ln x+1«, »x+1/2« (41. pregled)
export const dvoumenKoren = (t) => /\^\s*-?\s*[a-z]\s*\/|\/\s*[a-z]\s*\^\s*\d+\s*[+\-−]|√\s*[a-z0-9]+\s*\/|\^\s*[-−]\s*[a-z]\s*[+\-−]|(?<![a-z])(?:ln|log(?:_\S+)?)\s*[a-z]\s*[+\-−]|[a-z]\s*[+\-−]\s*\d+\s*\/\s*\d|\^\s*\d+\s*\/\s*\d|√\s*[a-z0-9]+(?:[.,]\d+)?\s*[+\-−]|\/\s*[a-z]\s*[+\-−]|log_\s*\{?\s*\(?\s*\d+[.,]\d/.test(String(t));
export const dvoumnaPotenca = (t) => /\^\s*-?\d+(?:[.,]\d+)?[a-zA-Z]|√\s*\d+(?:[.,]\d+)?\s*[a-zA-Z]/.test(String(t));
// Učenčevo sporočilo PRED nalogo (sodimo le, ko je naloga zadnje sporočilo): pogoj ali navodilo (»Rešujemo v N.«,
// »Pogoj: x > 0«, »Rezultat v obliki ulomka.«) lahko velja za nalogo. Dovoljeno je le: druga naloga brez pogoja, račun
// brez neenakosti in besed ali pozdrav iz zaprtega seznama (sedemindvajseti pregled).
const POGOJ_BESEDE = /(?<!\p{L})(?:naravn|cel[aeiou]?h?(?!\p{L})|celoštevil|pozitiv|negativ|kompleks|realn|pogoj|interval|decimal|zaokro|ulom|stopinj|radian|oblik|vedno|vse|množic|natančn|rezultat|rešitev|rešitve|zapiši|piši|uporab|potrebuj|točk|delamo|rešuj|rešujemo|mora|odstot|enot)|(?<!\p{L})(?:samo|le|brez|kot|v\s+[NZQRC])(?!\p{L})|[ℕℤℚℝℂ]/iu;
const POZDRAV = /^(?:živjo|zdravo|pozdravljen\p{L}*|hej|hvala|ok|okej|oke|ja|da|aha|razumem|super|prav|lepo|dobro|odlično|naprej|imam|eno|vprašanje|pomagaj|pomoč|mi|prosim|lahko|in|še|naloga|nalogo|imam|test|jutri|danes|kontrolno|kontrolna|maturo|matura|vadim|učim|zdaj|spet|tole|rabim|pri|za|iz|matematik\p{L}*|zbirk\p{L}*|učbenik\p{L}*|stran|strani)$/iu;
// Inštruktorjeva sporočila pred nalogo (zadnje učenčevo sporočilo pred odgovorom): naloga iz besedilnega problema ali
// pogoj, ki ga je postavil inštruktor (»Stranica je pozitivna …«), modul sicer ne vidi (devetindvajseti pregled).
export function tutorPredNalogo(history, textOf) {
  const u = history.map((m, i) => (m.role === "user" ? i : -1)).filter((i) => i >= 0);
  return u.length >= 2 ? history.slice(0, u.at(-2)).filter((m) => m.role === "assistant").map(textOf) : [];
}
// inštruktorjevo sporočilo pred nalogo: le pozdrav brez števil in pogojev (»Živjo! Kako ti lahko pomagam?«; 30. pregled)
export const tutorPozdrav = (m) => !/[\d$=√^<>ℕℤℚℝℂ]/.test(String(m)) && (String(m).match(/\p{L}{2,}/gu) || []).every((w) => POZDRAV.test(w) || /^(?:kako|ti|tebi|pomagam|pomagal\p{L}*|danes|čim|kaj|bi|rad|rada|delal\p{L}*|vprašaj|pošlji|napiši)$/iu.test(w));
export function predNalogoCisto(m, looksLikeTask) {
  const t = izTeX(String(m || ""));
  if (/[<>≤≥≠∈]/.test(t) || POGOJ_BESEDE.test(t)) return false;
  if (prepoznajNalogo(t)?.vrsta || looksLikeTask(m)) return true;
  return (t.match(/\p{L}{2,}/gu) || []).every((w) => POZDRAV.test(w) || /^(?:sin|cos|tg|tan|ln|log|lg|sqrt|pi)$/i.test(w));
}
export function prepoznajNalogo(text) {
  if (ARG_DVOUMEN.test(izTeX(String(text || ""))) || NALOGA_DVOUMNA.test(izTeX(String(text || "")))) return null;
  // določeni integral z mejami kot indeksoma brez TeX (»∫_0^1 2x dx«): beremo le »od a do b« in TeX »\int_0^1«
  // (sedemnajsti pregled)
  // številki s presledkom (»2x = 1 0«, »3 4 + 1«): produkt ali tipkarska napaka (petindvajseti pregled); »x2 − 5x«
  // v nalogi: izgubljen eksponent (trideseti pregled)
  if (/∫\s*_/.test(izTeX(String(text || ""))) || dvoumenZapis(izTeX(String(text || ""))) || /(?<![\p{L}_])[a-z]\d/u.test(izTeX(String(text || "")))) return null;
  const out = prepoznajNalogoZapis(text);
  // neznanka z ali w (v šoli kompleksno število) ali n, k (naravno ali celo število): worker rešuje v realnih (sedemindvajseti pregled)
  if (out && /enacba|sistem/.test(out.vrsta || "") && [out.x, ...(out.vars || [])].some((v) => ["n", "k", ...(out.vrsta === "sistem" ? [] : ["z", "w"])].includes(v))) return null;
  if (out && ["izraz", "vrednost", "razstavi"].includes(out.vrsta) && ENOTA_V_RACUNU.test(izTeX(String(text || "")))) return null;
  return out;
}
function prepoznajNalogoZapis(text) {
  const surovo = String(text || "");
  if (!surovo.trim() || surovo.length > 800) return null;
  const t = izTeX(surovo).replace(/[−–—]/g, "-").replace(/\s+/g, " ").trim();
  const def = definicije(surovo);
  const stopinje = /°|stopinj/iu.test(t) && !/radian/iu.test(t);
  // kotna funkcija golega celega števila brez enote (»sin 30 + 1«): stopinje ali radiani? Ni sodbe (deseti pregled).
  // dvoumen ali šolsko nedefiniran zapis (enajsti pregled): »log10 x« (lg 10·x?), »e^2x« (e^(2x)?), »x^1/2«, »1/2x«,
  // »0^0«, realni kubni koren negativnega števila (SymPy vzame kompleksnega)
  if (/log\d|log_\{?\w+\}?\s*\d+(?:[.,]\d+)?[a-zA-Z]|√\s*\d+(?:[.,]\d+)?[a-zA-Z]|√\s*[a-zA-Z]\s*[-+]|√\s*\(?\s*-|:\s*\d+(?:[.,]\d+)?\s*\(|\^\s*-?\d+(?:[.,]\d+)?[a-zA-Z√]|\^\s*-?\d+\s*\/\s*\d|\/\s*\d+(?:[.,]\d+)?[a-zA-Z(√]|(?<![\d.,])0\s*\^\s*[({]?\s*0(?!\d|[.,]\d)|∛\s*\(?\s*-|\(\s*-[^()]*\)\s*\^\s*[({]\s*-?\d+\s*\/\s*\d/.test(t)) return null;
  if (!stopinje && !/radian/iu.test(t) && /(?<!\p{L})(?:sin|cos|tan|tg|cot|ctg)\s*\(?\s*[-+]?(?:[2-9]|\d{2,})(?![\d.,]*\s*(?:[π°(]|\p{L}(?!\p{L})))/iu.test(t)) return null;
  const out = { def, stopinje, besedilo: t };
  const glagol = GLAGOL.test(t);

  // odvod
  if (/(?<!\p{L})(?:odvajaj\p{L}*|odvod\p{L}*|derivative|differentiate)(?!\p{L})/iu.test(t) && !/stacionarn|ekstrem|tangent|narašč|pada/iu.test(t)) {
    const f = Object.values(def)[0] || (() => {
      const z = zapisZa(t, /(?:odvajaj\p{L}*|odvod\p{L}*(?:\s+funkcije)?|derivative of|differentiate)\s*/iu);
      const m = z && /^(?:y\s*=\s*)?(.+)$/.exec(z);
      return m ? vSympy(m[1]) : null;
    })();
    if (f && neznanke(f).length === 1 && neznanke(f)[0] === "x") return { ...out, vrsta: "odvod", f, x: "x" };
  }
  // integral
  if (/∫|integr\p{L}*/iu.test(t)) {
    const m = /∫\s*(?:od\s+(\S+)\s+do\s+(\S+)\s+)?(.+?)\s*d([a-z])(?![a-z])/iu.exec(t) || /integr\p{L}*\s+(?:funkcij\p{L}*\s+)?(?:od\s+(\S+)\s+do\s+(\S+)\s+)?(.+?)\s*(?:d([a-z]))?(?:\s|$|\.)/iu.exec(t);
    if (m) {
      const f = vSympy(m[3].replace(/^\(([^()]*)\)$/, "$1"));
      const x = m[4] || "x";
      if (f && neznanke(f).every((v) => v === x)) {
        if (m[1] !== undefined) {
          const a = vSympy(m[1]);
          const b = vSympy(m[2]);
          if (a && b) return { ...out, vrsta: "dolocen", f, x, a, b };
          return null;
        }
        if (!/ploščin|prostornin|lik/iu.test(t)) return { ...out, vrsta: "integral", f, x };
      }
    }
  }
  // ničle, stacionarne točke, ekstrem, teme
  const f0 = Object.entries(def)[0];
  if (f0 && /(?<!\p{L})ničl\p{L}*/iu.test(t) && !/asimptot|pol(?!\p{L})/iu.test(t)) return { ...out, vrsta: "enacba", enacba: `${f0[1]} = 0`, x: "x", obm: "" };
  if (f0 && /stacionarn\p{L}*/iu.test(t)) return { ...out, vrsta: "enacba", enacba: `diff(${f0[1]}, x) = 0`, x: "x", obm: "", fn: f0[0], f: f0[1] };
  if (f0 && /ekstrem\p{L}*|maksim\p{L}*|minim\p{L}*/iu.test(t)) return { ...out, vrsta: "ekstrem", f: f0[1], fn: f0[0], x: "x" };
  if (f0 && /(?<!\p{L})tem(?:e|ena|enu)(?!\p{L})/iu.test(t)) return { ...out, vrsta: "teme", f: f0[1], fn: f0[0], x: "x" };

  // pretvorba enot
  const pm = /pretvori\s+(\d+(?:[.,]\d+)?)\s*([a-zA-Zµ°/^²³]+)\s+v\s+([a-zA-Zµ/^²³]+)/iu.exec(t);
  if (pm) return { ...out, vrsta: "pretvori", kolicina: `${pm[1].replace(",", ".")} ${pm[2]}`, enota: pm[3] };

  // enačba, neenačba, sistem
  const reši = /(?<!\p{L})(?:reši\p{L}*|solve)(?!\p{L})/iu.test(t);
  if (reši || /(?<!\p{L})(?:enačb\p{L}*|neenačb\p{L}*|sistem\p{L}*)(?!\p{L})/iu.test(t)) {
    const obm = obmocje(t);
    if (obm === null) return null;
    const brez = t.replace(/(?:na\s+)?interval\p{L}*\s*[[(][^\])]*[\])]|∈\s*[[(][^\])]*[\])]|za\s+vse\s+realn\p{L}*\s+\p{L}+/giu, " ");
    const rel = [];
    for (const d of deliTrditev(brez)) {
      const r = relacija(d.zapis);
      if (!r || !r.rels.length || r.rels.includes("≈") || r.rels.includes("≠")) continue;
      rel.push(d.zapis);
    }
    if (!rel.length) return null;
    const syms = rel.map((z) => vSympy(z.replace(/≤/g, "<=").replace(/≥/g, ">=")));
    if (syms.some((x) => !x)) return null;
    const vars = neznanke(syms.join(" "));
    if (rel.length >= 2) {
      if (syms.some((s) => /[<>]/.test(s)) || vars.length !== rel.length || vars.length > 3) return null;
      return { ...out, vrsta: "sistem", enacbe: syms, vars };
    }
    if (vars.length !== 1) return null;
    const s = syms[0];
    if (/[<>]/.test(s)) {
      if ((s.match(/[<>]=?/g) || []).length !== 1) return null;
      return { ...out, vrsta: "neenacba", neenacba: s, x: vars[0], obm };
    }
    if ((s.match(/=/g) || []).length !== 1) return null;
    // že rešena oblika (»x = 5«) ni naloga
    if (new RegExp(`^\\s*${vars[0].replace(/[^a-zA-Z]/g, "")}\\s*=\\s*[-+]?[\\d.]+\\s*$`).test(s)) return null;
    return { ...out, vrsta: "enacba", enacba: s, x: vars[0], obm };
  }

  // razstavi, poenostavi, izračunaj
  const razstavi = /(?<!\p{L})(?:razstavi\p{L}*|faktoriziraj|factor)(?!\p{L})/iu.test(t);
  const izraz = /(?<!\p{L})(?:poenostavi\p{L}*|okrajšaj|racionaliziraj|razširi|zmnoži|seštej|odštej|izračunaj\p{L}*|koliko je|simplify|calculate|compute|evaluate)(?!\p{L})/iu.test(t);
  if (razstavi || izraz) {
    const z = zapisZa(t, /(?:razstavi\p{L}*|faktoriziraj|factor|poenostavi\p{L}*|okrajšaj|racionaliziraj(?:\s+imenovalec)?|razširi|zmnoži|seštej|odštej|izračunaj\p{L}*|koliko je|simplify|calculate|compute|evaluate)\s*/iu);
    if (z && !/[=<>≤≥]/.test(z) && !/\p{L}{3,}/u.test(z.replace(new RegExp(`(?<![a-zA-Z])(?:${FN_RE}|tg|ctg|lg|log)(?![a-zA-Z])`, "g"), ""))) {
      const sym = vSympy(z, { stopinje });
      // zapis mora biti račun (operator ali funkcija), ne ime količine (»Izračunaj c.«, »a20«)
      if (sym && /[a-zA-Z]\d|\d[a-zA-Z]_/.test(z.replace(/log_\d+|[a-z]\^\d/g, ""))) return null;
      if (sym && (/[-+*/^(]/.test(sym.replace(/^-/, "")) || /[a-z]{2,}\(/.test(sym))) {
        const vars = neznanke(sym);
        if (razstavi) return vars.length ? { ...out, vrsta: "razstavi", izraz: sym, vars } : null;
        if (vars.length) return { ...out, vrsta: "izraz", izraz: sym, vars };
        return { ...out, vrsta: "vrednost", izraz: sym, dec: decimalke(t) };
      }
    }
  }
  if (!glagol) return null;
  return Object.keys(def).length ? { ...out, vrsta: null } : null;
}

// ---------------------------------------------------------------------------
// AUDIT-119: naloga in učenčev odgovor v istem sporočilu

// Začetek učenčevega odgovora za nalogo (»Dobil sem 3«, »Rezultat je …«, »Moja rešitev: …«).
const ODGOVOR = /(?:^|[.!?:;\n]\s*|,\s*|\s+)(?=(?:jaz\s+)?(?:sem\s+)?(?:dobil[a]?\s+sem|dobim|dobila|dobil|rezultat\s+(?:je|mi\s+je)|moj\p{L}*\s+(?:rezultat|rešitev|odgovor|postopek)|rešitev\s+(?:je|mi\s+je)|odgovor\s+(?:je|mi\s+je)|prišel\s+sem|prišla\s+sem|izšlo\s+(?:mi\s+)?je|mislim,?\s+da\s+je|po\s+moje|i\s+got|my\s+answer|my\s+result)(?!\p{L}))/iu;

// Prva vrstica kot naloga: z glagolom (»Reši …«), v prvi osebi (»Odvajam f(x) = …« → »Odvajaj …«) ali gola
// enačba/neenačba (»4^(x+1) = 8^(x-1)«, »tan x = √3, vse rešitve«, »sin 2x = 1/2 na [0, 2π)«), ki ni že rešena oblika.
const PRVA_OSEBA = [
  [/^(?:odvajam|odvajal\p{L}* sem)(?!\p{L})/iu, "Odvajaj"],
  [/^(?:rešujem|rešim|rešil\p{L}* sem)(?!\p{L})/iu, "Reši"],
  [/^(?:računam|izračunam|izračunal\p{L}* sem)(?!\p{L})/iu, "Izračunaj"],
  [/^(?:poenostavljam|poenostavim)(?!\p{L})/iu, "Poenostavi"],
  [/^(?:razstavljam|razstavim)(?!\p{L})/iu, "Razstavi"],
  [/^(?:integriram)(?!\p{L})/iu, "Integriraj"],
];
function nalogaPrveVrstice(vrstica) {
  let v = vrstica.trim();
  for (const [re, glagol] of PRVA_OSEBA) if (re.test(v)) return { naloga: v.replace(re, glagol) };
  if (GLAGOL.test(izTeX(v))) return { naloga: v };
  // gola relacija brez besed (razen pripon »vse rešitve«, »na [a, b)«)
  v = v.replace(/[,;]?\s*\(?vse\s+rešitve\)?\s*[.:]?\s*$/iu, "").replace(/(?<!\p{L})na\s+(?=[[(])/iu, "na intervalu ");
  const brez = izTeX(v).replace(/na intervalu\s*[[(][^\])]*[\])]/iu, "");
  if (!/[=<>≤≥]/.test(brez) || /\p{L}{3,}/u.test(brez.replace(new RegExp(`(?<![a-zA-Z])(?:${FN_RE}|tg|ctg|lg|log|sqrt)(?![a-zA-Z])`, "g"), ""))) return null;
  if (/^\s*[a-z]\s*=\s*[-+]?[\d.,]+\s*$/i.test(brez) || /^\s*[a-z]\s*'?\s*\(/i.test(brez)) return null;
  return { naloga: `Reši ${v}`, implicitna: true };
}

/**
 * Sporočilo z nalogo in učenčevim odgovorom (»Izračunaj 6 : 1/2. Dobil sem 3. Je prav?«, »Reši 3x - 7 = 11.\n3x = 18\nx = 6«).
 * Vrne { naloga, odgovor } ali null. Naloga mora biti prepoznana (prepoznajNalogo z vrsto), odgovor mora imeti matematiko.
 */
export function razdeliSporocilo(text) {
  const t = String(text || "").trim();
  if (!t || t.length > 1500) return null;
  // 1. izrecen uvod odgovora
  const m = ODGOVOR.exec(t);
  if (m && m.index > 0) {
    const naloga = t.slice(0, m.index).trim();
    const odgovor = t.slice(m.index).replace(/^[\s.,:;]+/, "").trim();
    const n = prepoznajNalogo(naloga);
    if (n?.vrsta && /\d|[a-z]\s*=/.test(odgovor)) return { naloga, odgovor, n };
  }
  // 2. naloga v prvi vrstici, postopek v naslednjih
  const vrstice = t.split(/\n+/).map((x) => x.trim()).filter(Boolean);
  if (vrstice.length >= 2) {
    const prva = nalogaPrveVrstice(vrstice[0]);
    const odgovor = vrstice.slice(1).join("\n");
    if (prva && /=|[<>≤≥]/.test(odgovor)) {
      const n = prepoznajNalogo(prva.naloga);
      if (n?.vrsta) return { naloga: prva.naloga, odgovor, n, ...(prva.implicitna ? { implicitna: true } : {}) };
    }
  }
  // 3. »Reši 3x - 7 = 11: x = 6« ali »Izračunaj 2^10 = 1024?«: prvi stavek naloga, ostanek odgovor
  const st = izTeX(t).split(/(?<=[.:])\s+(?=\S)/);
  if (st.length >= 2) {
    const naloga = st[0].replace(/[.:]\s*$/, "");
    const n = prepoznajNalogo(naloga);
    const odgovor = st.slice(1).join(" ");
    if (n?.vrsta && GLAGOL.test(naloga) && /=|[<>≤≥]/.test(odgovor)) return { naloga, odgovor, n };
  }
  return null;
}
