// Predlog 5 (j 27. 11., »Vseh 10«): prijaznejše napake v Grafičnem z gumbom »Popravi«. Za pogoste zatipke
// (manjkajoč ali odveč zaklepaj, ** namesto ^, == namesto =, sni namesto sin) predlaga popravljeno besedilo.
// Brez DOM; kalkulator predlog pokaže samo, če se popravljena vrstica res prebere (calc.js), sicer nič.
import { BUILTINS } from "./math.js";

// Damerau-Levenshtein ≤ 1: ena zamenjava, vrinjena ali manjkajoča črka ali zamenjani sosednji črki
function near(a, b) {
  if (a === b) return false;
  if (Math.abs(a.length - b.length) > 1) return false;
  if (a.length === b.length) {
    const d = [...a].map((c, i) => (c === b[i] ? -1 : i)).filter((i) => i >= 0);
    return d.length === 1 || (d.length === 2 && d[1] === d[0] + 1 && a[d[0]] === b[d[1]] && a[d[1]] === b[d[0]]);
  }
  const [s, l] = a.length < b.length ? [a, b] : [b, a];
  for (let i = 0; i < l.length; i++) if (l.slice(0, i) + l.slice(i + 1) === s) return true;
  return false;
}

const COMMON = new Set(["sin", "cos", "tan", "cot", "log", "sqrt", "exp", "abs", "arcsin", "arccos", "arctan"]);
const NAMES = [...BUILTINS].filter((n) => /^[a-z]{3,}$/.test(n));

/** Ime funkcije, ki ga kalkulator pozna in se od napisanega razlikuje za eno črko (sni → sin); sicer null. */
export function nearName(w, own = new Set()) {
  if (w.length < 3 || BUILTINS.has(w) || own.has(w)) return null;
  const hits = NAMES.filter((n) => near(w, n));
  if (hits.length === 1) return hits[0];
  // več možnosti (cso → cos ali csc, sqtr → sqrt ali sqr): izberemo pogosto funkcijo, če je med njimi ena sama
  const common = hits.filter((n) => COMMON.has(n));
  return common.length === 1 ? common[0] : null;
}

/**
 * Predlogi popravka za vrstico z napako, najprej brez preimenovanja funkcij, nato z njim: [{ text, key, params }]
 * (key je ključ i18n za opis napake). Kalkulator izbere prvega, ki se prebere (calc.js), zato »abc(x« z drsniki a, b, c
 * dobi zaklepaj in ne »abs«. err je napaka iz modela; own so imena funkcij, ki jih je definiral učenec (sni(x) = …).
 */
export function fixesFor(text, err, own = new Set()) {
  const src = String(text ?? "");
  if (!src.trim() || !err) return [];
  const out = [];
  for (const names of [false, true]) {
    const c = candidate(src, names, own);
    if (c && c.text !== src && !out.some((x) => x.text === c.text)) out.push(c);
  }
  return out;
}

/** Prvi predlog (za preizkuse in klice brez preverjanja): { text, key, params } ali null. */
export const fixFor = (text, err, own) => fixesFor(text, err, own).at(-1) ?? null;

function candidate(src, names, own) {
  let s = src;
  let first = null;
  const note = (key, params = {}) => (first ||= { key, params });
  if (/\*\*/.test(s)) {
    s = s.replace(/\s*\*\*\s*/g, "^");
    note("gc.fixPow");
  }
  if (/==/.test(s)) {
    s = s.replace(/={2,}/g, "=");
    note("gc.fixEq");
  }
  if (names) {
    s = s.replace(/(?<![A-Za-z_\d])([A-Za-z]{3,})(?=\s*\()/g, (w) => {
      const good = nearName(w, own);
      if (!good) return w;
      note("gc.fixName", { bad: w, good });
      return good;
    });
  }
  // zaklepaj brez oklepaja odstranimo, manjkajoče zaklepaje dodamo na konec
  let depth = 0;
  let out = "";
  for (const c of s) {
    if (c === "(") depth++;
    if (c === ")") {
      if (!depth) {
        note("gc.fixExtra");
        continue;
      }
      depth--;
    }
    out += c;
  }
  s = out;
  if (depth > 0 && !/[+\-−*/^·:×(,;]\s*$/.test(s)) {
    s = s.replace(/\s+$/, "") + ")".repeat(depth);
    note("gc.fixClose");
  }
  return first ? { text: s, ...first } : null;
}

/** Operator na koncu vrstice (»y = x^2 +«), da napaka pove, kaj manjka; sicer null. */
export function trailingOp(text) {
  const m = /([+\-−*/^·:×])\s*$/.exec(String(text ?? ""));
  return m ? m[1] : null;
}
