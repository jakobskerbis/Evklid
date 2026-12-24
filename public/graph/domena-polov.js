// Poli racionalnih izrazov iz definicijskega območja (AUDIT-271, ponovni pregled ChatGPT 8021160204).
// Številsko iskanje sodih polov (dotiki-poli.js sodiPol) sklepa iz rasti in je zgrešilo v obe smeri: 1/(1 + (10⁹x)²)
// pri 0 je vrh 1, ne pol (rešitev {0} pri ≥ 1 je izginila), pol 123 pri 1/(x − 123)² pa je zunaj goste mreže ±100
// (»x ∈ ℝ«), drugi od bližnjih polov 1 in 1,01 je ostal v rešitvi, pri 1/x² > 10¹⁶ pa je bil pas ±10⁻⁸ ožji od mreže.
// Pri racionalnem izrazu so poli natanko ničle imenovalcev (tudi tiste, ki se krajšajo: (x − 1)²/(x − 1)² pri 1 ni
// definiran), zato jih vzamemo od tam in številskega iskanja polov ne uporabimo.
import { exactRationalIn, imenovalciIn } from "./cas.js";
import { polyRootsExact } from "./toolscore.js";

const MAKS_STOPNJA = 24;

/** Realne ničle točnega polinoma (koeficienti kot pri exactPolyIn) ali null, če jih ne znamo zanesljivo izračunati. */
function realneNicle(c, shramba = new Map()) {
  if (c.length < 2) return [];
  const sf = brezKratnih(c);
  // nad stopnjo 24 je točno iskanje ničel predrago (stopnja 60: 0,8 s); takrat ostane številsko iskanje kot prej
  if (sf.length - 1 > MAKS_STOPNJA) return null;
  const kljuc = sf.join(",");
  if (!shramba.has(kljuc)) {
    const rs = polyRootsExact(sf.map((n) => ({ n, d: 1n })))?.roots;
    shramba.set(
      kljuc,
      !rs || rs.some((r) => r.unc)
        ? null
        : rs.filter((r) => r.im === 0).map((r) => r.re),
    );
  }
  return shramba.get(kljuc);
}

// Celoštevilski polinomi (BigInt, od najvišje potence). Kratne ničle odstranimo (P/gcd(P, P')), ker so ničle iste,
// iskanje ničel pa je pri stopnji 60 s kratnimi ničlami počasno: 1/((x − 1)²⁰(x − 2)²⁰(x − 3)²⁰) > 1 je trajal 0,6 s
// (pregled #1673). Rezultat je primitiven z vodilnim pozitivnim koeficientom, zato 2x − 1 in x − 1/2 dasta isto.
const bAbs = (a) => (a < 0n ? -a : a);
const bGcd = (a, b) => {
  a = bAbs(a);
  b = bAbs(b);
  while (b) [a, b] = [b, a % b];
  return a;
};
const odrezi = (a) => {
  let i = 0;
  while (i < a.length - 1 && a[i] === 0n) i++;
  return a.slice(i);
};
function primitiven(a) {
  a = odrezi(a);
  const g = a.reduce((g, x) => bGcd(g, x), 0n) || 1n;
  return a.map((x) => (a[0] < 0n ? -x : x) / g);
}
function ostanek(a, b) {
  a = a.slice();
  while (a.length >= b.length && !(a.length === 1 && a[0] === 0n)) {
    const [la, lb] = [a[0], b[0]];
    a = odrezi(
      a.map((x, i) => x * lb - (i < b.length ? la * b[i] : 0n)).slice(1),
    );
    if (a.every((x) => x === 0n)) return [0n];
  }
  return a;
}
function deli(a, b) {
  // točen kvocient a / b (b deli a nad ℚ); a najprej pomnožimo z lc(b)^(st a − st b + 1)
  const n = a.length - b.length + 1;
  let r = a.map((x) => x * b[0] ** BigInt(n));
  const q = [];
  for (let k = 0; k < n; k++) {
    const c = r[0] / b[0];
    q.push(c);
    r = r.map((x, i) => x - (i < b.length ? c * b[i] : 0n)).slice(1);
  }
  return q;
}
const VELIKO = 1n << 20000n;
function brezKratnih(c) {
  const L = c.reduce((l, q) => (l * q.d) / bGcd(l, q.d), 1n);
  const P = primitiven(c.map((q) => (q.n * L) / q.d));
  if (P.length < 3) return P;
  try {
    let [a, b] = [
      P,
      primitiven(P.slice(0, -1).map((x, i) => x * BigInt(P.length - 1 - i))),
    ];
    while (!(b.length === 1 && b[0] === 0n)) {
      if (b.some((x) => bAbs(x) > VELIKO)) return P;
      [a, b] = [b, b.length === 1 ? [0n] : primitiven(ostanek(a, b))];
    }
    return a.length < 2 ? P : primitiven(deli(P, a));
  } catch {
    return P;
  }
}

/**
 * { poli, nicle } za člene neenačbe (vsak člen racionalen v v z racionalnimi koeficienti) ali null. poli so realne
 * ničle vseh imenovalcev, urejene; nicle[i] so realne ničle točnega števca L − R para i po krajšanju z imenovalci
 * (exactRationalIn) ali null, če para ne znamo točno (polinom brez imenovalca, istovetnost, negotove ničle). Racionalna
 * funkcija spremeni predznak le v ničli števca ali polu, zato drugih kritičnih točk ni: (x² − 4)/(x − 2) ≥ 4 je točno
 * (2; ∞), brez drobca ob 2, ki ga je dala mreža (pregled #1673).
 */
export function poliImenovalcev(terms, v, scope) {
  const poli = [];
  const nicle = [];
  const shramba = new Map();
  for (let i = 0; i + 1 < terms.length; i++) {
    const dens = imenovalciIn(terms[i], terms[i + 1], scope, v);
    if (!dens) return null;
    for (const c of dens) {
      const rs = realneNicle(c, shramba);
      if (!rs) return null;
      for (const r of rs)
        if (
          !poli.some(
            (p) =>
              // isti pol iz dveh imenovalcev se lahko razlikuje za ulp; 1 in 1 + 10⁻¹³ pa sta dva pola (pregled #1673)
              Math.abs(p - r) <=
              4 * Number.EPSILON * Math.max(Math.abs(p), Math.abs(r)),
          )
        )
          poli.push(r);
    }
    const rx = exactRationalIn(terms[i], terms[i + 1], scope, v);
    nicle.push(rx ? realneNicle(rx, shramba) : null);
  }
  return { poli: poli.sort((a, b) => a - b), nicle };
}

/**
 * Ničle F tik ob polu p, ki jih mreža zgreši (1/x² > 10¹⁶: ±10⁻⁸; 1/(x − 150)² > 10⁴ zunaj mreže): na vsaki strani
 * gremo od razdalje max(1, |p|) (največ pol razdalje do sosednjega pola, da ne razpolovimo čezenj) proti polu po
 * faktorju 10 in pri prvi menjavi predznaka razpolovimo.
 */
export function nicleObTocnemPolu(F, p, poli = []) {
  const val = (x) => {
    const y = F(x);
    return typeof y === "number" ? y : NaN;
  };
  const out = [];
  for (const s of [-1, 1]) {
    let prej = null;
    const sosed = Math.min(
      ...poli.filter((q) => q !== p).map((q) => Math.abs(q - p) / 2),
    );
    // ne do podnormalnih razdalj: tam je y = 0 ali ∞ le preliv (x²/x ≥ 0 je dal [−10⁻¹⁶²; 0), pregled #1673)
    for (
      let d = Math.min(Math.max(1, Math.abs(p)), sosed);
      d >= 1e-15 * Math.max(Math.abs(p), 1e-140);
      d /= 10
    ) {
      const x = p + s * d;
      const y = val(x);
      if (y === 0) out.push(x);
      if (!Number.isFinite(y) || y === 0) break;
      if (prej && Math.sign(y) !== Math.sign(prej.y)) {
        let [a, ya, b] = [prej.x, prej.y, x];
        for (let k = 0; k < 200; k++) {
          const m = (a + b) / 2;
          if (m === a || m === b) break;
          const ym = val(m);
          if (ym === 0) [a, b] = [m, m];
          else if (Math.sign(ym) === Math.sign(ya)) [a, ya] = [m, ym];
          else b = m;
        }
        out.push(ulomek(val, (a + b) / 2));
        break;
      }
      prej = { x, y };
    }
  }
  return out;
}

/** Ničla r ali bližnji ulomek z imenovalcem do 1000, kjer je |F| enako majhna ((−4x − 6)²/(−4x + 6)² ≥ 4: 1/2, ne 0,4999999999999999). */
function ulomek(val, r) {
  const fr = Math.abs(val(r));
  for (let q = 1; q <= 1000; q++) {
    const c = Math.round(r * q) / q;
    if (
      c !== r &&
      Math.abs(c - r) <= 1e-12 * Math.max(1, Math.abs(r)) &&
      Math.abs(val(c)) <= fr
    )
      return c;
  }
  return r;
}

/** Neenačba a ≤ a (holds) oziroma a < a: povsod razen v polih (racionalna: območje so izločene točke, ne pogoj). */
export function istovetnaNeenacba(holds, poli, cond) {
  const R = [{ lo: -Infinity, loIn: false, hi: Infinity, hiIn: false }];
  return {
    intervals: holds ? brezTock(R, poli) : [],
    ...(poli?.length ? {} : cond),
  };
}

/** Intervali brez točk poli (istovetnost (x − 1)²/(x − 1)² > 0 velja povsod razen v 1). */
export function brezTock(intervals, poli) {
  let out = intervals;
  for (const p of poli || [])
    out = out.flatMap((I) =>
      p > I.lo && p < I.hi
        ? [
            { ...I, hi: p, hiIn: false },
            { ...I, lo: p, loIn: false },
          ]
        : (p === I.lo && I.loIn) || (p === I.hi && I.hiIn)
          ? [{ ...I, loIn: I.loIn && p !== I.lo, hiIn: I.hiIn && p !== I.hi }]
          : [I],
    );
  return out;
}

/**
 * Zapisi krajišč, ki se v običajnem prikazu (6 decimalk) ne ločijo od soseda: 1/(x − 5)² > 10¹⁶ je bil (5; 5) ∪ (5; 5),
 * 1/(x − 1/3)² > 10¹⁶ pa (0,333333; 1/3) ∪ (1/3; 0,333333). Takim krajiščem (tudi točnim, npr. 1/3) da toliko
 * veljavnih mest (8 do 17), da se vsa sosednja razlikujejo. privzeto(x) je običajni zapis (1/x > 10¹⁶: 10⁻¹⁶ se
 * izpiše kot 0). Vrne zapis krajišča (x, q) → TeX: razločeni zapis ali osnova(x, q).
 */
export function razlocniKrajisca(
  vals,
  comma = true,
  privzeto = String,
  osnova = (x) => privzeto(x),
) {
  const xs = [...new Set(vals.filter(Number.isFinite))].sort((a, b) => a - b);
  const prikaz = (x) =>
    Math.abs(x) >= 1e-3 || x === 0 ? x.toFixed(6) : x.toPrecision(6);
  const slabi = new Set();
  for (let i = 0; i + 1 < xs.length; i++)
    if (
      prikaz(xs[i]) === prikaz(xs[i + 1]) ||
      privzeto(xs[i]) === privzeto(xs[i + 1])
    )
      slabi.add(xs[i]).add(xs[i + 1]);
  for (const x of xs) if (x !== 0 && privzeto(x) === privzeto(0)) slabi.add(x); // 10⁻¹⁶ ni 0
  const out = new Map();
  const zapis = (x, q) => out.get(x) ?? osnova(x, q);
  if (!slabi.size) return zapis;
  const z = (x, k) => String(Number(x.toPrecision(k)));
  // dovolj mest, da je vsak prikazan zapis bližje svoji vrednosti kot desetina razdalje do soseda (1,000000000000001 ni
  // »1« ob 0,999999999999999, pregled #1673)
  const netocen = (x, k, y) =>
    Math.abs(Number(z(x, k)) - x) * 10 > Math.abs(x - y);
  let k = 8;
  while (
    k < 17 &&
    xs.some(
      (x, i) =>
        i &&
        (slabi.has(x) || slabi.has(xs[i - 1])) &&
        (z(x, k) === z(xs[i - 1], k) ||
          netocen(x, k, xs[i - 1]) ||
          netocen(xs[i - 1], k, x)),
    )
  )
    k++;
  const tex = (t) => {
    const [m, e] = t.split("e");
    const mm = comma ? m.replace(".", "{,}") : m;
    return e === undefined ? mm : `${mm}\\cdot 10^{${Number(e)}}`;
  };
  for (const x of slabi) out.set(x, tex(z(x, k)));
  return zapis;
}
