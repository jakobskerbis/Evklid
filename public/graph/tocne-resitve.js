// AUDIT-190 (17. 12. 2026, ChatGPT ponovni pregled #1489): točne rešitve enačb tik ob polu ali zelo majhne.
// Ničla točnega linearnega ali kvadratnega faktorja (BigInt) nosi točno obliko xf:
//   racionalna  { p, q }            x = p/q                   (nizi, da gre v zgodovino kot JSON)
//   kvadratna   { h: [p, q], r: [p, q], s }   x = h + s·√r     (s = ±1, r > 0 ni kvadrat racionalnega števila)
// Iz nje: zapis brez izgube (1/x = 10¹⁶ → x = 10⁻¹⁶, ne »≈ 0«; 1/(x − 1000) = 10³⁰ → x = 1000 + 10⁻³⁰) in številska
// vrednost na pravi strani pola (double najbližji točni vrednosti; če je to pol, sosednji double proti točni vrednosti).
const abs = (a) => (a < 0n ? -a : a);
function gcd(a, b) {
  a = abs(a);
  b = abs(b);
  while (b) [a, b] = [b, a % b];
  return a;
}
// okrajšan ulomek z imenovalcem > 0
export function ulomek(p, q) {
  p = BigInt(p);
  q = BigInt(q);
  if (q < 0n) [p, q] = [-p, -q];
  const g = gcd(p, q) || 1n;
  return { p: p / g, q: q / g };
}
const niz = (f) => ({ p: String(f.p), q: String(f.q) });
export const xfUlomek = (p, q) => niz(ulomek(p, q));
// x = h + s·√r iz a·x² + b·x + c (BigInt, D = b² − 4ac > 0 ni popoln kvadrat)
export function xfKvadratna(a, b, c, s) {
  const h = ulomek(-b, 2n * a);
  const r = ulomek(b * b - 4n * a * c, 4n * a * a);
  return { h: [String(h.p), String(h.q)], r: [String(r.p), String(r.q)], s };
}

// p/q kot double (25 veljavnih mest, nato zaokrožitev pri branju niza)
export function ratNum(p, q) {
  const f = ulomek(p, q);
  if (f.p === 0n) return 0;
  const a = abs(f.p);
  const sh = 25 - (String(a).length - String(f.q).length);
  const n = sh >= 0 ? (a * 10n ** BigInt(sh)) / f.q : a / (f.q * 10n ** BigInt(-sh));
  const v = Number(`${n}e${-sh}`);
  return f.p < 0n ? -v : v;
}

// točna vrednost double kot ulomek
function dblFrac(x) {
  if (x === 0) return { p: 0n, q: 1n };
  const dv = new DataView(new ArrayBuffer(8));
  dv.setFloat64(0, x);
  const hi = dv.getUint32(0);
  const lo = dv.getUint32(4);
  const exp = (hi >>> 20) & 0x7ff;
  let m = (BigInt(hi & 0xfffff) << 32n) | BigInt(lo);
  if (exp) m |= 1n << 52n;
  const e = (exp || 1) - 1075;
  const p = x < 0 ? -m : m;
  return e >= 0 ? { p: p << BigInt(e), q: 1n } : ulomek(p, 1n << BigInt(-e));
}
// sosednji double v smeri dir (+1 navzgor, −1 navzdol)
export function sosednji(x, dir) {
  if (x === 0) return dir * Number.MIN_VALUE;
  const dv = new DataView(new ArrayBuffer(8));
  dv.setFloat64(0, x);
  const b = dv.getBigUint64(0);
  dv.setBigUint64(0, (x > 0) === dir > 0 ? b + 1n : b - 1n);
  return dv.getFloat64(0);
}
const cmp = (a, b) => (a.p * b.q < b.p * a.q ? -1 : a.p * b.q > b.p * a.q ? 1 : 0);
const sub = (a, b) => ulomek(a.p * b.q - b.p * a.q, a.q * b.q);
// predznak (točna vrednost − x): +1, −1 ali 0
export function stran(xf, x) {
  const X = dblFrac(x);
  if (xf.p !== undefined) return cmp(ulomek(xf.p, xf.q), X);
  const d = sub(X, ulomek(...xf.h)); // točna = h + s√r; primerjamo s√r z d
  const r = ulomek(...xf.r);
  const d2 = ulomek(d.p * d.p, d.q * d.q);
  if (xf.s > 0) return d.p < 0n ? 1 : cmp(r, d2);
  return d.p >= 0n ? -1 : -cmp(r, d2);
}
// številska vrednost: najbližji double; če je F tam nedefinirana (pol) ali je rešitev na drugi strani, sosednji double
export function naPraviStrani(xf, x, F) {
  const ok = (t) => {
    try {
      return Number.isFinite(F(t));
    } catch {
      return false;
    }
  };
  if (ok(x)) return x;
  const dir = stran(xf, x);
  if (!dir) return x;
  const y = sosednji(x, dir);
  return ok(y) ? y : x;
}

// zaokrožitev rešitve brez točne oblike (AUDIT-190): na celo število le, če tam F obstaja (1/(x⁴ − 16) = 10²⁰ ni
// »x = 2«); double na polu → sosednji double z manjšim |F|
export function brezPola(F) {
  const ok = (t) => {
    try {
      return Number.isFinite(F(t));
    } catch {
      return false;
    }
  };
  const tight = (x, t = Math.round(x)) =>
    Math.abs(x - t) <= 1e-13 * Math.max(1, Math.abs(x)) && ok(t) ? t : Math.abs(x) < 1e-15 && ok(0) ? 0 : x;
  const obPolu = (x) => (ok(x) ? x : ([sosednji(x, -1), sosednji(x, 1)].filter(ok).sort((a, b) => Math.abs(F(a)) - Math.abs(F(b)))[0] ?? x));
  return { tight, obPolu };
}

// ---------- zapis ----------
// cela števila kot doslej: do 15 mest brez presledkov (2400000), večja s presledki (kot pri 2⁶⁰)
const cela = (n) => (String(n).length > 15 ? String(n).replace(/\B(?=(\d{3})+(?!\d))/g, "\\,") : String(n));
const vejica = (s, comma) => (comma ? s.replace(".", "{,}") : s);
// m·10^e (m: veljavne števke kot niz)
function potenca(m, e, comma) {
  const t = m.length > 1 ? `${m[0]}.${m.slice(1)}` : m;
  return `${vejica(t, comma)}\\cdot 10^{${e}}`; // kot formatNumber: 1\cdot 10^{-10}
}
// decimalke d (niz k mest) → { v: št. vodilnih ničel, sig: veljavne števke } ali null pri 0
function decimalke(d) {
  const t = d.replace(/0+$/, "");
  if (!t) return null;
  const v = t.match(/^0*/)[0].length;
  return { t, v, sig: t.slice(v) };
}
// pozitiven ulomek a/q s končnim decimalnim zapisom → TeX ali null
function koncni(a, q, comma) {
  let k = 0;
  let t = q;
  while (t % 10n === 0n) [t, k] = [t / 10n, k + 1];
  while (t % 2n === 0n || t % 5n === 0n) [t, k] = [t % 2n === 0n ? t / 2n : t / 5n, k + 1];
  if (t !== 1n) return null;
  const K = 10n ** BigInt(k);
  const N = (a * K) / q;
  const cel = N / K;
  const frac = N % K;
  const d = frac ? decimalke(String(frac).padStart(k, "0")) : null;
  if (!d) {
    // celo število; ≥ 10¹² z največ 15 veljavnimi mesti kot formatNumber (1·10³⁰)
    const s = String(cel);
    const sig = s.replace(/0+$/, "");
    return s.length > 12 && sig.length <= 15 ? potenca(sig, s.length - 1, comma) : cela(cel);
  }
  // pod 10⁻⁶ kot formatNumber z eksponentom (1·10⁻¹⁶), sicer decimalno (0,000001)
  if (cel === 0n && d.v >= 6) return potenca(d.sig, -(d.v + 1), comma);
  // dolga vrsta ničel (več mest, kot jih zapiše double, ali vsaj 12 ničel): 1000 + 10⁻³⁰, 4 + 10⁻¹³;
  // ali devetk: 1000 − 10⁻³⁰ (999,99…9); krajše ostane decimalno kot vpisano (2,00000000001)
  const dolga = (z, n) => z >= 12 || (z >= 10 && n > 15);
  if (dolga(d.v, String(cel).length + d.t.length)) return `${cela(cel)} + ${potenca(d.sig, -(d.v + 1), comma)}`;
  // kratek začetek decimalk, nato dolga vrsta ničel: 0,25 + 10⁻²⁰ (namesto 0,25000000000000000001)
  const g = d.t.match(/^(\d{1,6}?)(0+)([1-9]\d*)$/);
  if (g && dolga(g[2].length, String(cel).length + d.t.length))
    return `${vejica(`${cela(cel)}.${g[1]}`, comma)} + ${potenca(g[3].replace(/0+$/, ""), -(g[1].length + g[2].length + 1), comma)}`;
  const c = decimalke(String(K - frac).padStart(k, "0"));
  if (c && dolga(c.v, String(cel + 1n).length + c.t.length)) return `${cela(cel + 1n)} - ${potenca(c.sig, -(c.v + 1), comma)}`;
  const mest = String(cel).length + d.t.length;
  return mest <= 40 ? vejica(`${cela(cel)}.${d.t}`, comma) : null;
}
// a/q (a > 0) kot kratek del + odmik, ki ga double ne zapiše (≥ 15 mest): 1/3 + 1/3·10⁻²⁰, 1 + 1/9999999999999999;
// vpisane decimalke (3x − 1,000000000001: odmik 10⁻¹²) ostanejo »≈« (pregled #993)
function razcep(a, q) {
  let k = 0n;
  let K = 1n;
  while (q % (K * 10n) === 0n) [k, K] = [k + 1n, K * 10n];
  const m = q / K;
  const A = a / K;
  const B = a % K;
  if (k >= 15n && m <= 1000n && B && B < 1000000n && A <= 10n ** 12n) {
    const prvi = A === 0n ? "" : ratTex(A, m, false);
    const b = ulomek(B, m);
    const odmik = `${b.q === 1n ? b.p : `\\frac{${b.p}}{${b.q}}`}\\cdot 10^{-${k}}`;
    return prvi ? `${prvi} + ${odmik}` : odmik;
  }
  const cel = a / q;
  const ost = a % q;
  if (cel > 0n && ost < 1000000n && q > ost * 10n ** 15n && String(q).length <= 24) return `${cela(cel)} + \\frac{${ost}}{${q}}`;
  return null;
}
// TeX racionalnega števila – null, če zapis ne bi bil kratek
export function ratTex(p, q, comma = true) {
  const f = ulomek(p, q);
  const a = abs(f.p);
  // kratek ulomek kot doslej (exactTex: \frac{1}{10} ≈ 0,1); sicer končna decimalka brez izgube (1000,000001, 10⁻¹⁶)
  // dolg ulomek iz vpisanih decimalk (1000000000001/3000000000000) ne: le »≈« (pregled #993)
  const t = f.q > 1n && f.q <= 1000n && a <= 10n ** 12n ? `\\frac{${a}}{${f.q}}` : koncni(a, f.q, comma) ?? razcep(a, f.q);
  if (t === null) return null;
  if (f.p >= 0n) return t;
  return `-${t.replace(/ ([+-]) /, (_, z) => (z === "+" ? " - " : " + "))}`;
}
// n = k²·m: kvadratni faktorji praštevil do 1000 (√8 = 2√2, √(2·10²⁰) = 10¹⁰√2)
function kvadratniDel(n) {
  let k = 1n;
  for (let p = 2n; p < 1000n && p * p <= n; p++) {
    while (n % (p * p) === 0n) [n, k] = [n / (p * p), k * p];
  }
  return { k, m: n };
}
// x = h ± √r kot (H ± k√m)/d, če so vsi deli kratki (do 12 mest): (1 ± √17)/2 namesto 1/2 ± √(17/4)
function skupniUlomek(xf) {
  const h = ulomek(...xf.h);
  const r = ulomek(...xf.r);
  const rq = isqrt(r.q);
  const s = rq * rq === r.q ? rq : r.q; // r·s² je celo število
  let d = (h.q * s) / gcd(h.q, s);
  const R = (r.p * d * d) / r.q;
  let H = (h.p * d) / h.q;
  let { k, m } = kvadratniDel(R);
  const g = gcd(gcd(H, k), d);
  [H, k, d] = [H / g, k / g, d / g];
  if (m === 1n || [H, k, m, d].some((x) => String(abs(x)).length > 12)) return null;
  const pm = xf.s < 0 ? "-" : "+";
  const koren = `${k === 1n ? "" : k}\\sqrt{${m}}`;
  const st = H === 0n ? `${xf.s < 0 ? "-" : ""}${koren}` : `${H} ${pm} ${koren}`;
  if (d === 1n) return st;
  return H === 0n ? `${xf.s < 0 ? "-" : ""}\\frac{${koren}}{${d}}` : `\\frac{${st}}{${d}}`;
}
// { tex, tocna }: tocna = zapis je sama vrednost brez »≈« (končna decimalka, 10ⁿ, 1000 + 10⁻³⁰)
export function xfTex(xf, comma = true) {
  if (xf.p !== undefined) {
    const t = ratTex(xf.p, xf.q, comma);
    return t && { tex: t, tocna: !/\\frac/.test(t) };
  }
  const sk = skupniUlomek(xf);
  if (sk) return { tex: sk, tocna: false };
  const r = ratTex(...xf.r, comma);
  const h = ulomek(...xf.h);
  const ht = h.p === 0n ? "" : ratTex(h.p, h.q, comma);
  // predolg koren (√2 499 999 … 999) ni v pomoč: le »≈«
  // dolga decimalka pod korenom (√2,000000000001, vpisana) ni v pomoč, prav tako predolg koren: le »≈« (pregled #993)
  if (!r || ht === null || r.replace(/\D/g, "").length > 30 || /(\{,\}|\.)\d{7}/.test(r)) return null;
  const koren = `\\sqrt{${r}}`;
  return { tex: ht ? `${ht} ${xf.s < 0 ? "-" : "+"} ${koren}` : `${xf.s < 0 ? "-" : ""}${koren}`, tocna: false };
}
// številska vrednost točne oblike (kvadratna: √ na ~40 mest z BigInt, brez odštevanja bližnjih doublov)
function isqrt(n) {
  if (n < 2n) return n;
  let x = 1n << BigInt((n.toString(2).length >> 1) + 1); // ≥ √n
  for (;;) {
    const y = (x + n / x) >> 1n;
    if (y >= x) return x;
    x = y;
  }
}
export function xfNum(xf) {
  if (xf.p !== undefined) return ratNum(xf.p, xf.q);
  const h = ulomek(...xf.h);
  const r = ulomek(...xf.r);
  const K = 40n + BigInt(String(r.q).length);
  const den = r.q * 10n ** K;
  const num = isqrt(r.p * r.q * 10n ** (2n * K));
  return ratNum(h.p * den + BigInt(xf.s) * num * h.q, h.q * den);
}
