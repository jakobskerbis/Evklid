// Definicijsko območje pri številskem preverjanju skenerja (ponovni pregled ChatGPT 24. 12. 2026, #934 komentar
// 8021160204): exp(ln(x)) = 0 z »0«, 1/(x − 1)² > 0 z »R«. V plavajoči vejici je exp(ln 0) = exp(−∞) = 0, zato vstavljanje
// »potrdi« točko, kjer izraz ni definiran; točke pola mreža neenačbe ne zadene. Kjer številska pot tega ne loči, skener
// ne sodi (ne »Numerično« ne »Napačno«). SymPy območje preveri točno, kjer ga zna; kjer ne (lihi koreni), velja lokalna sodba.
import { compile, parse } from "../graph/math.js";
import { tryPoly, withLimit, evalCs, surdOf } from "./algebra.js";

const fin = Number.isFinite;
const LOG = new Set(["ln", "log", "logb"]);

function vozlisca(n, out = []) {
  if (!n || typeof n !== "object") return out;
  if (typeof n.k === "string") out.push(n);
  // vsota, produkt, integral z vezano spremenljivko (k, t): njihovo telo samo ni izraz v neznanki (pregled 2)
  if (typeof n.k === "string" && typeof n.v === "string") {
    vozlisca(n.lo, out);
    vozlisca(n.hi, out);
    return out;
  }
  for (const c of Object.values(n)) {
    if (Array.isArray(c)) c.forEach((x) => vozlisca(x, out));
    else if (c && typeof c === "object") vozlisca(c, out);
  }
  return out;
}

function prevedi(n) {
  try {
    return compile(n);
  } catch {
    return null;
  }
}

/** Funkcije vseh podizrazov drevesa ast (strani enačbe ali neenačbe). */
export function podizrazi(ast) {
  return vozlisca(ast)
    .filter((n) => n.k !== "cmp" && n.k !== "num")
    .map(prevedi)
    .filter(Boolean);
}

/**
 * Ali je pri x = vrednost kak podizraz nedefiniran (ni končen), čeprav je cel izraz končen? exp(ln 0) = 0 v plavajoči
 * vejici, ln 0 pa ne obstaja. Tudi prekoračitev (10^400 / 10^400) da true: klicatelj zato ne sodi, ne razglasi napake.
 */
export function nedefiniranVmes(fs, v, x) {
  for (const f of fs) {
    let y;
    try {
      y = f({ [v]: x });
    } catch {
      continue; // podizraza ne znamo izračunati: to ni dokaz, da ni definiran
    }
    if (typeof y === "number" && !fin(y)) return true;
  }
  return false;
}

/** Kritični podizrazi: imenovalci, argumenti logaritmov in osnove negativnih potenc (njihova ničla ni v območju). */
function kriticni(ast) {
  const out = [];
  for (const n of vozlisca(ast)) {
    if (n.k === "/" && n.b) out.push(n.b);
    else if (n.k === "call" && LOG.has(n.f) && n.args?.[0]) out.push(n.args[0]);
    else if (n.k === "^" && n.a && n.b) {
      const e = prevedi(n.b);
      let ev = NaN;
      try {
        ev = e ? e({}) : NaN;
      } catch {}
      if (fin(ev) && ev < 0) out.push(n.a);
    }
  }
  return out.map(prevedi).filter(Boolean);
}

/**
 * Ničle kritičnih podizrazov na mreži xs (pol, ln 0): sprememba predznaka ali lokalni minimum |d|, ki je praktično 0.
 * Vrne približke ničel; mreža mora biti urejena.
 */
export function kriticneTocke(ast, v, xs) {
  const out = [];
  for (const d of kriticni(ast)) {
    const g = (x) => {
      try {
        return d({ [v]: x });
      } catch {
        return NaN;
      }
    };
    const ys = xs.map(g);
    for (let i = 1; i < xs.length; i++) {
      const [a, b, ya, yb] = [xs[i - 1], xs[i], ys[i - 1], ys[i]];
      if (!fin(ya) || !fin(yb)) continue;
      if (ya === 0) out.push(a);
      if (ya * yb < 0) {
        let lo = a;
        let hi = b;
        for (let k = 0; k < 80; k++) {
          const m = (lo + hi) / 2;
          if (g(lo) * g(m) <= 0) hi = m;
          else lo = m;
        }
        const z = (lo + hi) / 2;
        // sprememba predznaka čez pol imenovalca (1/x − 1) ni ničla
        if (fin(g(z)) && Math.abs(g(z)) <= 1e-9 * Math.max(1, Math.abs(ya), Math.abs(yb))) out.push(z);
      } else if (i + 1 < xs.length && fin(ys[i + 1]) && Math.abs(yb) <= Math.abs(ya) && Math.abs(yb) <= Math.abs(ys[i + 1])) {
        let lo = a;
        let hi = xs[i + 1];
        const k = (Math.sqrt(5) - 1) / 2;
        for (let n = 0; n < 120 && hi - lo > 1e-15 * Math.max(1, Math.abs(lo)); n++) {
          const c = hi - k * (hi - lo);
          const e = lo + k * (hi - lo);
          if (Math.abs(g(c)) < Math.abs(g(e))) hi = e;
          else lo = c;
        }
        const z = (lo + hi) / 2;
        const skala = Math.max(1, Math.abs(ya), Math.abs(ys[i + 1]));
        if (fin(g(z)) && Math.abs(g(z)) <= 1e-12 * skala) out.push(z);
      }
    }
  }
  return out;
}

/** Pogoji območja: [podizraz, pogoj] z »ne0« (imenovalec, osnova negativne potence), »poz« (logaritem), »nen« (koren). */
function pogoji(ast) {
  const out = [];
  for (const n of vozlisca(ast)) {
    if (n.k === "/" && n.b) out.push([n.b, "ne0"]);
    else if (n.k === "call" && LOG.has(n.f) && n.args?.[0]) out.push([n.args[0], "poz"]);
    else if (n.k === "call" && (n.f === "sqrt" || n.f === "root4") && n.args?.[0]) out.push([n.args[0], "nen"]);
    else if (n.k === "^" && n.a && n.b) {
      const e = prevedi(n.b);
      let ev = NaN;
      try {
        ev = e ? e({}) : NaN;
      } catch {}
      if (fin(ev) && ev < 0) out.push([n.a, "ne0"]);
      // osnova ≥ 0 le pri sodem korenu (x^(1/2), x^(3/4)); lihi koren (x^(1/3)) je v ℝ definiran povsod (pregled 2)
      let q;
      for (let d = 2; d <= 1000 && q === undefined; d++) if (Math.abs(ev * d - Math.round(ev * d)) < 1e-9) q = d;
      if (fin(ev) && !Number.isInteger(ev) && (q === undefined || q % 2 === 0)) out.push([n.a, "nen"]);
    }
  }
  return out;
}

/**
 * Rob območja, ki ga iskanje ničel najde z bisekcijo (exp(ln(x)) = 0 »ima ničlo« pri 0⁺): če leži tik ob preprostem
 * številu s (0, 1/2, 3 …) in kak polinomski pogoj območja (ln: argument > 0, imenovalec ≠ 0, koren: argument ≥ 0) pri s
 * TOČNO ne velja, rob ni v območju in to ni rešitev. Točno, ker plavajoča vejica pri √(0,7x − 2,1) v x = 3 da −4·10⁻¹⁶:
 * tak rob je v območju in ostane rešitev. Česar ne znamo točno, ostane, kot je bilo.
 */
export function odprtRob(ast, v, r) {
  for (const k of [1, 2, 3, 4, 5, 6, 8, 10, 12]) {
    const p = Math.round(r * k);
    if (!Number.isSafeInteger(p) || Math.abs(r - p / k) > 1e-9 * Math.max(1, Math.abs(p / k))) continue;
    let s;
    try {
      s = surdOf(parse(`(${p})/${k}`));
    } catch {
      return false;
    }
    if (!s) return false;
    for (const [n, pogoj] of pogoji(ast)) {
      let z = null;
      try {
        z = withLimit(10n ** 400n, () => {
          const poly = tryPoly(n);
          if (!poly || [...poly.vars()].some((x) => x !== v)) return null;
          return evalCs(poly.coeffs(v), s).sign;
        });
      } catch {}
      if (z === null || z === undefined) continue;
      if ((pogoj === "ne0" && z === 0) || (pogoj === "poz" && z <= 0) || (pogoj === "nen" && z < 0)) return true;
    }
    return false;
  }
  return false;
}

/**
 * Ali je pri x kak kritični podizraz (imenovalec, argument logaritma, osnova negativne potence) skoraj 0 ali nedefiniran?
 * (3x − 1)/∛(3x − 1)² in ∛(3x − 1)·ln|3x − 1| gresta ob 1/3 proti 0, a tam nista definirana: to ni ničla (pregled 3c).
 */
export function kriticnoBlizu(ast, v, x) {
  for (const d of kriticni(ast)) {
    let y;
    try {
      y = d({ [v]: x });
    } catch {
      continue;
    }
    if (typeof y === "number" && (!fin(y) || Math.abs(y) <= 1e-6)) return true;
  }
  return false;
}
