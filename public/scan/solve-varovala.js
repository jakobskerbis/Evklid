// Varovala reševalnika solve (public/scan/solvecore.js), AUDIT-187 (10. 12. 2026). Kličeta ga Inštruktor (live-check,
// sodba-koraka) in zaslon Skeniraj. Ti zapisi so dobili »preverjen« napačen izid, zato jih solve zdaj ne rešuje (raje
// nič kot napačen »Preverjeno«):
//   ∫x^2dx        integrala reševalnik ne pozna, bral ga je kot funkcijo (»f'(x) = x²«)
//   √2/2          razčlenjevalnik bere √(2/2) = 1, učenec pa morda √2 : 2 (»√9/4« pa pogosto √(9/4)): dvoumno
//   2. 2x+3=7     številka naloge, ne zmnožek 2 · 2x (»x = 1«)
//   a / 1 / 7     prep bere a / (1/7) = 7a, »a/1/7« pa a/7; »6/8 ÷ 4/9« (ulomek deljen z ulomkom) ostane
//   15 % od 240   besede (»od«, »je«, »koliko«) je bral kot zmnožek neznank (»36do«)
// Zelo majhno število (1/20!, e^(−60)) ni več »= 0«: numValue pokaže 0 le pri ostanku zaokroževanja vsote ali funkcije.
import { approxTex } from "./algebra.js";

const INTEGRAL = /∫|\\int(?![a-z])/;
// »2. «, »2) «, »(2) «; pri 1 sta branji (oznaka ali faktor 1) enaki, zato »1. 2x+3=7« in »(1) x = 4« ostaneta
const STEVILKA_NALOGE = /^\s*(?:(?!1[.)])\d+[.)]|\((?!1\))\d+\)(?!\s*[-+*/:·÷=^]))\s+\S/;
const KOREN_ULOMEK = /(?:[√∛∜]|\\?sqrt)\s*\d+(?:[.,]\d+)?\s*[\/÷]\s*\d/; // tudi √2÷2, sqrt 2/2, ∛8/2
// prep »x / 1/7« da »x / (1/7)«, zapisani oklepaji »x/(1/7)« pa »x/((1/7))« (ostane: 7x)
const DELJENJE_ULOMKA = /(?<!\(\d+\/\d+\)\s*)\/\s*\(\d+\/\d+\)/;
const ODSTOTEK_BESEDA = /%\s*\p{L}/u;
// Imena funkcij in oznake, ki niso besede (»sin x«, »nCr(10, 3)«).
const NE_BESEDE = new Set(["sin", "cos", "tan", "tg", "cot", "ctg", "ln", "log", "lg", "logb", "exp", "sqrt", "abs", "pi", "oo", "arcsin", "arccos", "arctan", "arcctg", "arccot", "arctg", "sinh", "cosh", "tanh", "sec", "csc", "cosec", "sgn", "sign", "ncr", "npr", "binom", "binomial", "factorial"]);
// Kratke besede: dve črki sta sicer zmnožek neznank (»ab«, »xy«).
const KRATKE = new Set(["od", "do", "je", "in", "na", "za", "ki", "po", "iz", "so", "se", "ga", "ne", "of", "to", "is", "by", "or", "if", "da", "di", "von", "um", "zu"]);

const FUNKCIJA = new RegExp(`(?:${[...NE_BESEDE].sort((a, b) => b.length - a.length).join("|")})`, "gi");
function imaBesedo(s) {
  for (const m of s.matchAll(/(?<=^|\s)([A-Za-zčšžćđČŠŽĆĐ]{2,})(?=[\s:.,;!?\d]|$)/g)) {
    // »x\\ln 2« da »xln 2«: x · ln 2, ne beseda
    const w = m[1].toLowerCase().replace(FUNKCIJA, "");
    // »x^2 dx« brez ∫ je tudi zapis integrala
    if (!NE_BESEDE.has(w) && (w.length > 2 || KRATKE.has(w) || /^d[a-z]$/.test(w))) return true;
  }
  return false;
}

// text: kar je dobil solve; prepped: isto po prep (ali null, če prep ne uspe).
export function dvoumenZapis(text, prepped) {
  const t = String(text ?? "");
  const p = prepped ?? t;
  return INTEGRAL.test(t) || STEVILKA_NALOGE.test(t) || KOREN_ULOMEK.test(t) || KOREN_ULOMEK.test(p) || DELJENJE_ULOMKA.test(p) || ODSTOTEK_BESEDA.test(p) || imaBesedo(p);
}

const TRIG = /^(?:sin|cos|tan|tg|cot|ctg|sec|csc|cosec)$/;
// Največja absolutna vrednost seštevanca (pri + in −) ali argumenta kotne funkcije: merilo zaokrožitvene napake izida.
export function meraZaokrozitve(ast, vrednost) {
  let m = 0;
  const vzemi = (n) => {
    let v = 0;
    try {
      v = Math.abs(vrednost(n));
    } catch {}
    if (Number.isFinite(v)) m = Math.max(m, v);
  };
  const pojdi = (n) => {
    if (!n || typeof n !== "object") return;
    if (Array.isArray(n)) return n.forEach(pojdi);
    if (n.k === "+" || n.k === "-") [n.a, n.b].filter(Boolean).forEach(vzemi);
    if (n.k === "call" && TRIG.test(n.f)) (n.args || []).forEach(vzemi); // exp(−60), ln: napake ni, vrednost je majhna
    for (const c of Object.values(n)) if (c && typeof c === "object") pojdi(c);
  };
  pojdi(ast);
  return m;
}

// Številski izid na 4 decimalke: ["=", tex] ali ["\\approx", tex], null brez vrednosti.
// mera: meraZaokrozitve; »= 0« le, ko je |v| v okviru zaokrožitvene napake (sin 150° + cos 120°, cos 90°), ne pri 1/20!.
export function numValue(v, mera = Infinity) {
  if (!Number.isFinite(v) || Math.abs(v) > 1e12) return null; // npr. tan 90°, log(−1)
  const w = Math.round(v * 1e4) / 1e4;
  if (Math.abs(v - w) <= 1e-10 * Math.max(1, Math.abs(v)) && (w !== 0 || Math.abs(v) <= 1e-12 * mera)) return ["=", approxTex(w, 4)];
  if (Math.abs(v) >= 1e-3) return ["\\approx", approxTex(v, 4)];
  const [m, e] = v.toExponential(3).split("e");
  return ["\\approx", `${m.replace(".", "{,}")} \\cdot 10^{${Number(e)}}`];
}
