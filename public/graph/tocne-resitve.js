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

// ---------- zapis ----------
const skupine = (s) => (s.length > 4 ? s.replace(/\B(?=(\d{3})+(?!\d))/g, "\\,") : s);
const vejica = (s, comma) => (comma ? s.replace(".", "{,}") : s);
// m·10^e (m: veljavne števke kot niz)
function potenca(m, e, comma) {
  const t = m.length > 1 ? `${m[0]}.${m.slice(1)}` : m;
  return `${vejica(t, comma)}\\cdot 10^{${e}}`; // kot formatNumber: 1\cdot 10^{-10}
}
// pozitiven ulomek a/q s končnim decimalnim zapisom → TeX ali null
function koncni(a, q, comma) {
  let k = 0;
  let t = q;
  while (t % 10n === 0n) [t, k] = [t / 10n, k + 1];
  while (t % 2n === 0n || t % 5n === 0n) [t, k] = [t % 2n === 0n ? t / 2n : t / 5n, k + 1];
  if (t !== 1n) return null;
  const N = (a * 10n ** BigInt(k)) / q;
  const cel = N / 10n ** BigInt(k);
  const dec = String(N % 10n ** BigInt(k)).padStart(k, "0").replace(/0+$/, "");
  if (!dec) return skupine(String(cel));
  const vodilne = dec.match(/^0*/)[0].length;
  const sig = dec.slice(vodilne);
  if (cel === 0n) return vodilne >= 4 ? potenca(sig, -(vodilne + 1), comma) : vejica(`0.${dec}`, comma);
  // 1000 + 10⁻³⁰, 4 + 10⁻¹³: dolga vrsta ničel za celim delom ali več mest, kot jih zapiše double
  if (vodilne >= 10 || String(cel).length + dec.length > 15) return `${skupine(String(cel))} + ${potenca(sig, -(vodilne + 1), comma)}`;
  return String(cel).length + dec.length <= 40 ? vejica(`${skupine(String(cel))}.${dec}`, comma) : null;
}
// TeX racionalnega števila; plain: brez \frac (sicer \frac{p}{q}) – null, če zapis ne bi bil kratek
export function ratTex(p, q, comma = true) {
  const f = ulomek(p, q);
  const a = abs(f.p);
  // kratek ulomek kot doslej (exactTex: \frac{1}{10} ≈ 0,1); sicer končna decimalka brez izgube (1000,000001, 10⁻¹⁶)
  const k = f.q > 1n && f.q <= 1000n && a <= 10n ** 12n ? null : koncni(a, f.q, comma);
  const t = k ?? (String(a).length + String(f.q).length <= 30 ? `\\frac{${a}}{${f.q}}` : null);
  if (t === null) return null;
  if (f.p >= 0n) return t;
  return / \+ /.test(t) ? `-${t.replace(" + ", " - ")}` : `-${t}`;
}
// { tex, tocna }: tocna = zapis je sama vrednost brez »≈« (končna decimalka, 10ⁿ, 1000 + 10⁻³⁰)
export function xfTex(xf, comma = true) {
  if (xf.p !== undefined) {
    const t = ratTex(xf.p, xf.q, comma);
    return t && { tex: t, tocna: !/\\frac/.test(t) };
  }
  const r = ratTex(...xf.r, comma);
  const h = ulomek(...xf.h);
  const ht = h.p === 0n ? "" : ratTex(h.p, h.q, comma);
  if (!r || ht === null) return null;
  const koren = `\\sqrt{${r}}`;
  return { tex: ht ? `${ht} ${xf.s < 0 ? "-" : "+"} ${koren}` : `${xf.s < 0 ? "-" : ""}${koren}`, tocna: false };
}
// številska vrednost točne oblike (kvadratna: √ na ~40 mest z BigInt, brez odštevanja bližnjih doublov)
function isqrt(n) {
  if (n < 2n) return n;
  let x = BigInt(Math.floor(Math.sqrt(Number(n))));
  for (;;) {
    const y = (x + n / x) >> 1n;
    if (y >= x && x * x <= n && (x + 1n) * (x + 1n) > n) return x;
    if (y === x) return x;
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
