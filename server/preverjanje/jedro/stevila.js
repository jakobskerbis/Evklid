// Točna števila jedra: racionalna števila (BigInt) in števila oblike p + q·√m (m kvadratno prosto celo število).
// Vse primerjave so točne; približki služijo le razvrščanju števil z različnima korenoma in izbiri vzorčnih točk,
// in če razlika ni varno večja od napake približka, računanje odpove (raje brez sodbe kot napačna sodba).
// Namerno ločeno od server/preverjanje/lean-izraz.js in lean-algebra.js: druga pot jedra naj ne deli kode z drugimi preverjanji.

const absB = (a) => (a < 0n ? -a : a);
export function gcd(a, b) {
  a = absB(a);
  b = absB(b);
  while (b) [a, b] = [b, a % b];
  return a;
}

// ---------- racionalna števila [števec, imenovalec], imenovalec > 0, okrajšano ----------
export function Q(n, d = 1n) {
  n = BigInt(n);
  d = BigInt(d);
  if (d === 0n) throw Error("deljenje z 0");
  if (d < 0n) [n, d] = [-n, -d];
  const g = gcd(n, d) || 1n;
  return [n / g, d / g];
}
export const NIC = Q(0n);
export const ENA = Q(1n);
export const qadd = (a, b) => Q(a[0] * b[1] + b[0] * a[1], a[1] * b[1]);
export const qsub = (a, b) => Q(a[0] * b[1] - b[0] * a[1], a[1] * b[1]);
export const qmul = (a, b) => Q(a[0] * b[0], a[1] * b[1]);
export const qdiv = (a, b) => Q(a[0] * b[1], a[1] * b[0]);
export const qneg = (a) => [-a[0], a[1]];
export const qzero = (a) => a[0] === 0n;
export const qsign = (a) => (a[0] < 0n ? -1 : a[0] > 0n ? 1 : 0);
export const qeq = (a, b) => a[0] === b[0] && a[1] === b[1];
export const qstr = (a) => (a[1] === 1n ? `${a[0]}` : `${a[0]}/${a[1]}`);
export function qread(s) {
  const m = /^(-?\d+)(?:\/(\d+))?$/.exec(String(s));
  if (!m) throw Error("literal");
  return Q(BigInt(m[1]), BigInt(m[2] ?? 1));
}
export function qpowInt(a, k) {
  let r = ENA;
  const n = k < 0n ? -k : k;
  if (n > 64n) throw Error("prevelik eksponent");
  for (let i = 0n; i < n; i++) r = qmul(r, a);
  return k < 0n ? qdiv(ENA, r) : r;
}
const MEJA = 10n ** 30n;
export function preveriVelikost(a) {
  if (absB(a[0]) > MEJA || a[1] > MEJA) throw Error("preveliko število");
  return a;
}

// celoštevilski koren (floor) za n >= 0
export function isqrt(n) {
  if (n < 0n) throw Error("koren negativnega");
  if (n < 2n) return n;
  // Newtonova metoda v celih številih (pri velikih n je približek v plavajoči vejici premalo natančen)
  let x = 1n << BigInt(Math.ceil(n.toString(2).length / 2));
  for (;;) {
    const y = (x + n / x) >> 1n;
    if (y >= x) break;
    x = y;
  }
  while (x * x > n) x--;
  while ((x + 1n) * (x + 1n) <= n) x++;
  return x;
}
// k-ti koren racionalnega števila, če je racionalen, sicer null
export function qroot(a, k) {
  if (a[0] < 0n && k % 2n === 0n) return null;
  if (k > 64n) return null; // velik korenski eksponent: raje brez sodbe kot počasno računanje
  const r = (n) => {
    const sg = n < 0n ? -1n : 1n;
    const m = n < 0n ? -n : n;
    if (m > 10n ** 30n) return null;
    let lo = 0n;
    let hi = 1n;
    while (hi ** k <= m) hi *= 2n;
    while (lo < hi) {
      const mid = (lo + hi + 1n) >> 1n;
      if (mid ** k <= m) lo = mid;
      else hi = mid - 1n;
    }
    return lo ** k === m ? sg * lo : null;
  };
  const n = r(a[0]);
  const d = r(a[1]);
  return n === null || d === null ? null : Q(n, d);
}

// ---------- p + q·√m ----------
// m = 1 pomeni racionalno število (q = 0).
export const R = (p) => ({ p, q: NIC, m: 1n });
export const jeRac = (x) => qzero(x.q);
function kvadratnoProsto(n) {
  // n > 0: n = s²·m, vrne [s, m]
  if (n > 10n ** 10n) throw Error("prevelik koren");
  let s = 1n;
  let m = n;
  for (let f = 2n; f * f <= m; f++) {
    while (m % (f * f) === 0n) {
      m /= f * f;
      s *= f;
    }
  }
  return [s, m];
}
// √r za racionalno r >= 0
export function koren(r) {
  if (r[0] < 0n) throw Error("koren negativnega");
  if (r[0] === 0n) return R(NIC);
  const [s, m] = kvadratnoProsto(r[0] * r[1]);
  const k = Q(s, r[1]);
  return m === 1n ? R(k) : { p: NIC, q: k, m };
}
export function stevilo(p, q = NIC, m = 1n) {
  if (qzero(q) || m === 1n) return R(m === 1n ? qadd(p, q) : p);
  return { p, q, m };
}
function skupni(a, b) {
  if (jeRac(a)) return b.m;
  if (jeRac(b) || a.m === b.m) return a.m;
  throw Error("različna korena");
}
export const sadd = (a, b) => stevilo(qadd(a.p, b.p), qadd(a.q, b.q), skupni(a, b));
export const ssub = (a, b) => stevilo(qsub(a.p, b.p), qsub(a.q, b.q), skupni(a, b));
export const sneg = (a) => stevilo(qneg(a.p), qneg(a.q), a.m);
export function smul(a, b) {
  const m = skupni(a, b);
  const M = Q(m);
  return stevilo(qadd(qmul(a.p, b.p), qmul(qmul(a.q, b.q), M)), qadd(qmul(a.p, b.q), qmul(a.q, b.p)), m);
}
export function sdiv(a, b) {
  const m = skupni(a, b);
  const imen = qsub(qmul(b.p, b.p), qmul(qmul(b.q, b.q), Q(m)));
  if (qzero(imen)) throw Error("deljenje z 0");
  const konj = { p: b.p, q: qneg(b.q), m };
  const s = smul(a, konj);
  return stevilo(qdiv(s.p, imen), qdiv(s.q, imen), m);
}
// predznak p + q√m (točno)
export function ssign(x) {
  const u = qsign(x.p);
  const v = qsign(x.q);
  if (v === 0) return u;
  if (u === 0 || u === v) return v;
  // nasprotna predznaka: primerjamo p² in q²m
  return u * qsign(qsub(qmul(x.p, x.p), qmul(qmul(x.q, x.q), Q(x.m))));
}
export const sjeEnak = (a, b) => qeq(a.p, b.p) && qeq(a.q, b.q) && (jeRac(a) || a.m === b.m);

// Približek ⌊x·10^40⌋ z napako največ 4 enote (zaokrožitev p in |q|√m, nato deljenje).
const S = 10n ** 40n;
function floorDiv(a, b) {
  const q = a / b;
  return a % b !== 0n && (a < 0n) !== (b < 0n) ? q - 1n : q;
}
export function priblizek(x) {
  const p = floorDiv(x.p[0] * S, x.p[1]);
  if (jeRac(x)) return p;
  // |q₀|·√m·S točno zaokroženo navzdol (napaka < 1), nato deljenje z imenovalcem q₁
  const t = isqrt(x.q[0] * x.q[0] * x.m * S * S);
  return p + floorDiv(x.q[0] < 0n ? -t - 1n : t, x.q[1]);
}
// Točna primerjava; pri različnih korenih prek približka, sicer napaka (ne ugibamo).
export function scmp(a, b) {
  if (jeRac(a) || jeRac(b) || a.m === b.m) return ssign(ssub(a, b));
  const d = priblizek(a) - priblizek(b);
  if (d > 32n) return 1;
  if (d < -32n) return -1;
  throw Error("preblizu");
}
// Racionalno število strogo med a < b (za vzorčno točko celice).
export function med(a, b) {
  if (jeRac(a) && jeRac(b)) return qdiv(qadd(a.p, b.p), Q(2n));
  const A = priblizek(a);
  const B = priblizek(b);
  if (B - A <= 64n) throw Error("preblizu");
  // čim krajši desetiški ulomek n/d z robom 16 enot približka na obeh straneh
  for (let d = 1n; d <= S; d *= 10n) {
    const n = floorDiv((A + 16n) * d, S) + 1n;
    if (n * S < (B - 16n) * d) return Q(n, d);
  }
  throw Error("preblizu"); // nedosegljivo pri B − A > 64; raje odpoved kot tiha izbira
}
export const vMeje = (x) => {
  preveriVelikost(x.p);
  preveriVelikost(x.q);
  return { p: qstr(x.p), q: qstr(x.q), d: jeRac(x) ? "0" : `${x.m}` };
};
export function izMeje(t) {
  const p = qread(t.p);
  const q = qread(t.q);
  const d = qread(t.d);
  if (qzero(q) || qzero(d)) return R(p);
  const k = koren(d);
  return sadd(R(p), smul(R(q), k));
}
