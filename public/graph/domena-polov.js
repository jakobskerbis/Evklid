// Poli racionalnih izrazov iz definicijskega območja (AUDIT-271, ponovni pregled ChatGPT 8021160204).
// Številsko iskanje sodih polov (dotiki-poli.js sodiPol) sklepa iz rasti in je zgrešilo v obe smeri: 1/(1 + (10⁹x)²)
// pri 0 je vrh 1, ne pol (rešitev {0} pri ≥ 1 je izginila), pol 123 pri 1/(x − 123)² pa je zunaj goste mreže ±100
// (»x ∈ ℝ«), drugi od bližnjih polov 1 in 1,01 je ostal v rešitvi, pri 1/x² > 10¹⁶ pa je bil pas ±10⁻⁸ ožji od mreže.
// Pri racionalnem izrazu so poli natanko ničle imenovalcev (tudi tiste, ki se krajšajo: (x − 1)²/(x − 1)² pri 1 ni
// definiran), zato jih vzamemo od tam in številskega iskanja polov ne uporabimo.
import { imenovalciIn } from "./cas.js";
import { polyRootsExact } from "./toolscore.js";

/**
 * { racionalen, poli } za člene neenačbe (vsak člen racionalen v v z racionalnimi koeficienti) ali null. poli so
 * realne ničle vseh imenovalcev, urejene; null tudi, če ničel imenovalca ne znamo izračunati.
 */
export function poliImenovalcev(terms, v, scope) {
  const poli = [];
  for (let i = 0; i + 1 < terms.length; i++) {
    const dens = imenovalciIn(terms[i], terms[i + 1], scope, v);
    if (!dens) return null;
    for (const c of dens) {
      if (c.length < 2) continue;
      const rs = polyRootsExact(c)?.roots;
      if (!rs) return null;
      for (const r of rs) if (r.im === 0 && !poli.some((p) => Math.abs(p - r.re) <= 1e-12 * Math.max(1, Math.abs(p)))) poli.push(r.re);
    }
  }
  return { racionalen: true, poli: poli.sort((a, b) => a - b) };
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
    const sosed = Math.min(...poli.filter((q) => q !== p).map((q) => Math.abs(q - p) / 2));
    for (let d = Math.min(Math.max(1, Math.abs(p)), sosed); p + s * d !== p; d /= 10) {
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
    if (c !== r && Math.abs(c - r) <= 1e-12 * Math.max(1, Math.abs(r)) && Math.abs(val(c)) <= fr) return c;
  }
  return r;
}

/** Intervali brez točk poli (istovetnost (x − 1)²/(x − 1)² > 0 velja povsod razen v 1). */
export function brezTock(intervals, poli) {
  let out = intervals;
  for (const p of poli || [])
    out = out.flatMap((I) =>
      p > I.lo && p < I.hi ? [{ ...I, hi: p, hiIn: false }, { ...I, lo: p, loIn: false }] : (p === I.lo && I.loIn) || (p === I.hi && I.hiIn) ? [{ ...I, loIn: I.loIn && p !== I.lo, hiIn: I.hiIn && p !== I.hi }] : [I],
    );
  return out;
}
