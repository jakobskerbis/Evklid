// Meje plavajoče vejice pri preverjanju skenerja (MAT-04, MAT-22, nit »Odpravi matematične napake«, 17. 12. 2026).
// Kjer številska pot ne more ločiti pravilnega od napačnega, skener ne sodi: ne »Napačno« ne »Preverjeno«.
import { parse, compile } from "../graph/math.js";
import { prep } from "./solvecore.js";
import { surdOf, qFromFloat, tryPoly } from "./algebra.js";

const fin = Number.isFinite;

/**
 * Ali je vrednost x (iz zapisa raw) točno število, ki ga zapis pomeni? »2«, »0.5«, »-3/4« da; »1000 + 10^(-30)« ne
 * (v plavajoči vejici je 1000), »1/3« ne. Iracionalnih (√2) ne presojamo: null.
 */
export function tocnoVPlavajoci(raw, x) {
  try {
    const s = surdOf(parse(prep(String(raw))));
    if (!s) return null; // zapisa ne znamo točno (π, e, prevelik eksponent): ne vemo
    if (!s.w.zero) return null;
    return qFromFloat(x).eq(s.u);
  } catch {
    return false;
  }
}

/**
 * Ali je kak imenovalec enačbe pri točni vrednosti raw točno 0? true / false; null, kadar tega ne znamo točno
 * (imenovalec ni polinom, vrednost ni racionalna). Točno tudi tam, kjer bi plavajoča vejica zgrešila (1/3, 1000 + 10⁻³⁰).
 */
export function imenovalecTocnoNic(problemText, v, raw) {
  let s;
  let ast;
  try {
    s = surdOf(parse(prep(String(raw))));
    ast = parse(prep(String(problemText)));
  } catch {
    return null;
  }
  if (!s || !s.w.zero) return null;
  const imen = [];
  const isci = (n) => {
    if (!n || typeof n !== "object") return;
    if (n.k === "/" && n.b) imen.push(n.b);
    for (const c of Object.values(n)) {
      if (Array.isArray(c)) c.forEach(isci);
      else if (c && typeof c === "object") isci(c);
    }
  };
  isci(ast);
  let vsi = true;
  for (const b of imen) {
    let p = null;
    try {
      p = tryPoly(b);
      if (p && p.vars().some((x) => x !== v)) p = null;
      if (p && p.evalQ({ [v]: s.u }).zero) return true;
    } catch {
      p = null;
    }
    if (!p) vsi = false;
  }
  return vsi ? false : null;
}

/**
 * Ali zapis rešitve sešteva števila zelo različnih velikosti (»1000 + 10^(-30)«, »2·10^15/(10^15 − 1)«)? Samo takrat
 * plavajoča vejica izgubi del vrednosti; »π/2« ali »1/3« sta zaokrožena le na zadnjem mestu.
 */
export function mesaneVelikosti(raw) {
  let ast;
  try {
    ast = parse(prep(String(raw)));
  } catch {
    return false;
  }
  let najdeno = false;
  const vrednost = (n) => {
    try {
      return Math.abs(compile(n)({}));
    } catch {
      return NaN;
    }
  };
  const isci = (n) => {
    if (najdeno || !n || typeof n !== "object") return;
    if ((n.k === "+" || n.k === "-") && n.a && n.b) {
      const [a, b] = [vrednost(n.a), vrednost(n.b)];
      if (fin(a) && fin(b) && a > 0 && b > 0 && Math.max(a, b) / Math.min(a, b) > 1e12) najdeno = true;
    }
    for (const c of Object.values(n)) {
      if (Array.isArray(c)) c.forEach(isci);
      else if (c && typeof c === "object") isci(c);
    }
  };
  isci(ast);
  return najdeno;
}

/**
 * Ali leži v relativni okolici 10⁻¹² od x ničla ali pol funkcije g? Tam je zapis rešitve v plavajoči vejici
 * (1000 + 10⁻³⁰ → 1000) premalo natančen, da bi »ne drži« dokazal napako.
 */
export function negotovoBlizu(g, x) {
  if (!fin(x)) return false;
  const d = 1e-12 * Math.abs(x);
  if (d === 0) return false; // x = 0 je v plavajoči vejici točen
  const ys = [-1, -0.5, -1e-3, 0, 1e-3, 0.5, 1].map((t) => g(x + t * d));
  // pol v okolici (nedefinirana točka med definiranimi): prava vrednost je lahko tik ob njem; rob območja (ln(−1), ena
  // stran ni definirana) ni
  const i0 = ys.findIndex(fin);
  const i1 = ys.length - 1 - [...ys].reverse().findIndex(fin);
  if (i0 >= 0 && ys.slice(i0, i1 + 1).some((y) => !fin(y))) return true;
  const koncne = ys.filter(fin);
  if (koncne.some((y) => y === 0)) return true;
  return koncne.some((y, i) => i && Math.sign(y) !== Math.sign(koncne[i - 1]));
}

// Negativna osnova in ulomljen eksponent: kalkulator (graph/math.js pow) išče le lihe imenovalce do 15 in »1/10¹³« prebere
// kot 0/3 (vrne 1, čeprav v ℝ vrednost ne obstaja), pri lihem imenovalcu nad 15 ((−1)^(1/17) = −1) pa vrne NaN. Kjer se
// izračun kalkulatorja ne ujema s točno vrednostjo, skener ne sodi (MAT-04). Sod imenovalec, pri katerem kalkulator
// pravilno vrne NaN ((−1)^(1/2)), ostane, kot je bil (odgovor s številom je napačen).
function potencaNezanesljiva(n) {
  let osnova = null;
  try {
    osnova = surdOf(n.a);
  } catch {
    osnova = null;
  }
  if (!osnova || osnova.sign >= 0) return false;
  let r;
  try {
    r = compile(n)({});
  } catch {
    return false;
  }
  let e = null;
  try {
    e = surdOf(n.b);
  } catch {
    e = null;
  }
  // eksponent ni točen ulomek (√2, π): kalkulator naj vrne NaN; končna vrednost je ugibanje
  if (!e || !e.w.zero) return fin(r);
  const { n: p, d: q } = e.u;
  if (q === 1n) return false;
  if (q % 2n === 0n) return fin(r);
  // lih imenovalec nad 15: SymPy vzame glavno kompleksno vrednost ((−1)^(1/17) ≠ −1), zato brez sodbe kot pred #1528
  if (q > 15n) return true;
  const prava = (p % 2n === 0n ? 1 : -1) * Math.abs(osnova.num()) ** (Number(p) / Number(q));
  return !fin(r) || Math.abs(r - prava) > 1e-9 * Math.max(1, Math.abs(prava));
}
export function negotovaPotenca(text) {
  if (text === undefined || text === null || text === "") return false;
  let ast;
  try {
    ast = parse(prep(String(text)));
  } catch {
    return false;
  }
  let najdeno = false;
  const isci = (n) => {
    if (najdeno || !n || typeof n !== "object") return;
    if (n.k === "^" && n.a && n.b && potencaNezanesljiva(n)) najdeno = true;
    for (const c of Object.values(n)) {
      if (Array.isArray(c)) c.forEach(isci);
      else if (c && typeof c === "object") isci(c);
    }
  };
  isci(ast);
  return najdeno;
}

/**
 * Neznanka v stopinjah (»cos(x°) = 0«): rešitev »90° + 180°·k« pomeni x = 90 + 180k. Brez tega bi preverjanje stopinje
 * pretvorilo dvakrat (90° → π/2, nato x° → π/2 · π/180) in pravilno rešitev zavrnilo (MAT-22).
 */
export function stopinjeNeznanke(problemText, sol) {
  const v = /^[a-zA-Z]$/.test(sol?.variable || "") ? sol.variable : "x";
  if (!Array.isArray(sol?.solutions)) return sol;
  if (!new RegExp(`(?<![A-Za-z_])${v}\\s*(?:°|\\^\\s*\\{?\\s*\\\\circ\\s*\\}?)`).test(String(problemText ?? ""))) return sol;
  const brez = (s) => String(s).replace(/\s*(?:°|\^\s*\{?\s*\\circ\s*\}?)/g, "");
  return { ...sol, solutions: sol.solutions.map(brez) };
}

/**
 * Ali racionalna rešitev raw točno reši enačbo ast (dve strani, racionalne operacije, celi eksponenti do ±16, √)?
 * true / false; null, kadar strani ne znamo izračunati točno (ln, sin, π, imenovalec 0, prevelik eksponent).
 * Za zapise, pri katerih plavajoča vejica odpove: 1/(x − 1) = 10¹² z x = 1 + 10⁻¹² (SEM-132).
 */
export function tocnoResi(ast, v, raw) {
  try {
    if (ast?.k !== "cmp" || ast.terms?.length !== 2 || ast.ops?.[0] !== "=") return null;
    const s = surdOf(parse(prep(String(raw))));
    if (!s || !s.w.zero) return null;
    const vstavi = (n) => {
      if (!n || typeof n !== "object") return n;
      if (Array.isArray(n)) return n.map(vstavi);
      if (n.k === "var" && n.name === v) return { k: "q", q: s.u };
      const out = {};
      for (const [k, c] of Object.entries(n)) out[k] = vstavi(c);
      return out;
    };
    const L = surdOf(vstavi(ast.terms[0]));
    const R = surdOf(vstavi(ast.terms[1]));
    if (!L || !R) return null;
    return L.sub(R).sign === 0;
  } catch {
    return null;
  }
}
