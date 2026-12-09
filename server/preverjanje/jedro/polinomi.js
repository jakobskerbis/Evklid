// Polinomi z racionalnimi koeficienti (seznam od prostega člena navzgor) in njihove točne realne ničle.
// Ničle znamo točno, ko se polinom razcepi na racionalne ničle in ostanek stopnje največ 2 (izrek o racionalnih
// ničlah + kvadratna formula). Sicer napaka: jedro ne ugiba in ne računa s približki.
import { Q, NIC, ENA, qadd, qsub, qmul, qdiv, qneg, qzero, qsign, gcd, R, koren, sadd, smul, sdiv, sneg, scmp, sjeEnak } from "./stevila.js";

export const MAX_STOPNJA = 12;
export function pocisti(p) {
  const r = p.slice();
  while (r.length && qzero(r.at(-1))) r.pop();
  return r;
}
export const stopnja = (p) => pocisti(p).length - 1; // ničelni polinom: -1
export const konst = (c) => pocisti([c]);
export const X = [NIC, ENA];
export function padd(a, b) {
  const n = Math.max(a.length, b.length);
  return pocisti(Array.from({ length: n }, (_, i) => qadd(a[i] || NIC, b[i] || NIC)));
}
export const pneg = (a) => a.map(qneg);
export const psub = (a, b) => padd(a, pneg(b));
const VELIKO = 1n << 4096n;
export function pmul(a, b) {
  if (!a.length || !b.length) return [];
  if (a.length + b.length - 2 > MAX_STOPNJA) throw Error("previsoka stopnja");
  const r = Array.from({ length: a.length + b.length - 1 }, () => NIC);
  for (let i = 0; i < a.length; i++) for (let j = 0; j < b.length; j++) r[i + j] = qadd(r[i + j], qmul(a[i], b[j]));
  // koeficienti največ 4096 bitov: zaščita pred eksplozijo velikosti (brez sodbe namesto zastoja strežnika)
  for (const c of r) if (c[0] > VELIKO || -c[0] > VELIKO || c[1] > VELIKO) throw Error("prevelika števila");
  return pocisti(r);
}
export function ppow(a, k) {
  let r = konst(ENA);
  for (let i = 0; i < k; i++) r = pmul(r, a);
  return r;
}
// vrednost v številu p + q√m (Horner)
export function pvred(p, x) {
  let r = R(NIC);
  for (let i = p.length - 1; i >= 0; i--) r = sadd(smul(r, x), R(p[i]));
  return r;
}
// deljenje z (x - r) za racionalni r; vrne količnik (ostanek mora biti 0)
function deli(p, r) {
  const n = p.length - 1;
  const out = Array(n).fill(NIC);
  let c = NIC;
  for (let i = n; i >= 1; i--) {
    c = qadd(p[i], qmul(c, r));
    out[i - 1] = c;
  }
  return pocisti(out);
}
function delitelji(n) {
  n = n < 0n ? -n : n;
  if (n > 10n ** 7n) throw Error("prevelik koeficient");
  const out = [];
  for (let d = 1n; d * d <= n; d++) if (n % d === 0n) out.push(d, n / d);
  return [...new Set(out)];
}
// Racionalne ničle (izrek o racionalnih ničlah) in ostanek stopnje <= 2; napaka, ko ostanek višje stopnje nima
// racionalnih ničel (z ohrani: true ostanek vrne). Vrne { racionalne: [števila], ostanek: polinom s celimi koeficienti }.
export function racionalniRazcep(p, { ohrani = false } = {}) {
  p = pocisti(p);
  if (!p.length) throw Error("ničelni polinom");
  const out = [];
  // celoštevilski koeficienti
  let l = 1n;
  for (const c of p) l = (l / gcd(l, c[1])) * c[1];
  p = p.map((c) => Q((c[0] * l) / c[1]));
  let g = 0n;
  for (const c of p) g = gcd(g, c[0]);
  if (g > 1n) p = p.map((c) => Q(c[0] / g));
  while (p.length > 1 && qzero(p[0])) {
    out.push(R(NIC));
    p = p.slice(1);
  }
  for (let poskus = 0; poskus < MAX_STOPNJA && p.length > 3; poskus++) {
    const a0 = p[0][0];
    const an = p.at(-1)[0];
    let najden = null;
    const du = delitelji(a0);
    const dv = delitelji(an);
    // kandidati × stopnja največ 3000: pri višjih stopnjah vsak preizkus stane, klic mora ostati pod ~50 ms
    if (du.length * dv.length * p.length > 3000) throw Error("preveč kandidatov za racionalne ničle");
    outer: for (const u of du)
      for (const v of dv)
        for (const s of [1n, -1n]) {
          const r = Q(s * u, v);
          if (qzero(pvred(p, R(r)).p)) {
            najden = r;
            break outer;
          }
        }
    if (!najden) {
      if (ohrani) break;
      throw Error("ostanek brez racionalnih ničel");
    }
    out.push(R(najden));
    p = deli(p, najden);
  }
  return { racionalne: out, ostanek: p };
}
// Vse realne ničle (brez ponovitev), razvrščene. Napaka, ko ostanek brez racionalnih ničel ni stopnje <= 2.
export function nicle(p0) {
  const { racionalne: out, ostanek: p } = racionalniRazcep(p0);
  if (p.length === 3) {
    const [c, b, a] = p;
    const D = qsub(qmul(b, b), qmul(Q(4n), qmul(a, c)));
    if (qsign(D) >= 0) {
      const k = koren(D);
      const dva = R(qmul(Q(2n), a));
      out.push(sdiv(sadd(R(qneg(b)), k), dva), sdiv(sadd(R(qneg(b)), sneg(k)), dva));
    }
  } else if (p.length === 2) out.push(R(qdiv(qneg(p[0]), p[1])));
  const urejene = [];
  for (const x of out) if (!urejene.some((y) => sjeEnak(x, y))) urejene.push(x);
  return urejene.sort(scmp);
}

// ---------- racionalne funkcije {n, d} ----------
export const rf = (n, d = konst(ENA)) => ({ n: pocisti(n), d: pocisti(d) });
export const rfadd = (a, b) => rf(padd(pmul(a.n, b.d), pmul(b.n, a.d)), pmul(a.d, b.d));
export const rfsub = (a, b) => rf(psub(pmul(a.n, b.d), pmul(b.n, a.d)), pmul(a.d, b.d));
export const rfmul = (a, b) => rf(pmul(a.n, b.n), pmul(a.d, b.d));
export function rfdiv(a, b) {
  if (!b.n.length) throw Error("deljenje z 0");
  return rf(pmul(a.n, b.d), pmul(a.d, b.n));
}
export const rfneg = (a) => rf(pneg(a.n), a.d);
export function rfpow(a, k) {
  if (k === 0) return rf(konst(ENA));
  if (k < 0) return rfdiv(rf(konst(ENA)), rfpow(a, -k));
  return rf(ppow(a.n, k), ppow(a.d, k));
}
export const rfkonst = (a) => stopnja(a.n) <= 0 && stopnja(a.d) === 0;
export const rfvrednostKonst = (a) => qdiv(a.n[0] || NIC, a.d[0]);
// vrednost v točki; null, ko je imenovalec 0
export function rfvred(a, x) {
  const d = pvred(a.d, x);
  if (qzero(d.p) && qzero(d.q)) return null;
  return sdiv(pvred(a.n, x), d);
}
