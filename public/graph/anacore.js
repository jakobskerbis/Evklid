// Analiza, vektorji, diferencialne enačbe in merske napake. Brez DOM (preizkusi v test/tools.test.js).
import { parse, compile, diff, simplify, toTex, freeVars, integrate, normalize } from "./math.js";
import { dvojniProdukt, tocnaVsota } from "./tocna-vsota.js"; // skalarni produkt (10⁸; 1; 10⁸)·(10⁸; 1; −10⁸) je 1 (AUDIT-419)

const real = (v) => (typeof v === "number" ? v : Array.isArray(v) ? NaN : v && typeof v.re === "number" ? (Math.abs(v.im) < 1e-12 ? v.re : NaN) : NaN);

/** Prevede izraz v realno funkcijo spremenljivk. ctx: { deg }. Vrne { node, f(vars), vars: Set } ali vrže MathError. */
export function fn(text, ctx = {}) {
  const src = String(text ?? "").replace(/y''/g, "y_{dd}").replace(/y'/g, "y_{d}");
  const node = parse(src);
  const c = compile(node, ctx);
  return {
    node,
    vars: freeVars(node),
    f: (vars) => {
      try {
        return real(c(vars));
      } catch {
        return NaN;
      }
    },
  };
}

/** Odvod po spremenljivki v (poenostavljen). */
export function derivative(node, v = "x", ctx = {}) {
  return simplify(diff(node, v, ctx));
}
export { toTex, integrate, normalize };

/**
 * Realne ničle funkcije na [a, b]: menjave predznaka (bisekcija) in dotikališča (lokalni minimumi |f|).
 * Vrne razvrščen seznam (največ 50).
 */
export function roots(f, a, b, n = 4000) {
  const out = [];
  const h = (b - a) / n;
  let x0 = a;
  let y0 = f(a);
  const add = (x) => {
    if (out.some((r) => Math.abs(r - x) < 1e-7 * Math.max(1, Math.abs(x)))) return;
    out.push(Math.abs(x) < 1e-12 ? 0 : x);
  };
  if (y0 === 0) add(a);
  let ym = NaN;
  for (let i = 1; i <= n; i++) {
    const x1 = a + i * h;
    const y1 = f(x1);
    if (y1 === 0) add(x1);
    else if (Number.isFinite(y0) && Number.isFinite(y1) && y0 * y1 < 0) {
      // bisekcija; skok (npr. 1/x) ni ničla
      let lo = x0;
      let hi = x1;
      let flo = y0;
      for (let k = 0; k < 200 && hi - lo > 1e-15 * Math.max(1, Math.abs(lo)); k++) {
        const m = (lo + hi) / 2;
        const fm = f(m);
        if (!Number.isFinite(fm)) break;
        if (fm === 0) {
          lo = hi = m;
          break;
        }
        if (flo * fm < 0) hi = m;
        else {
          lo = m;
          flo = fm;
        }
      }
      const r = (lo + hi) / 2;
      const scale = Math.max(Math.abs(y0), Math.abs(y1), 1e-300);
      if (Math.abs(f(r)) < 1e-6 * Math.max(1, scale)) add(r);
    } else if (Number.isFinite(ym) && Number.isFinite(y0) && Number.isFinite(y1) && Math.abs(y0) < Math.abs(ym) && Math.abs(y0) <= Math.abs(y1) && Math.sign(ym) === Math.sign(y0) && Math.sign(y0) === Math.sign(y1)) {
      // lokalni minimum |f| ob istem predznaku: morda dotikališče (dvojna ničla)
      let lo = x0 - h;
      let hi = x1;
      const g = (x) => Math.abs(f(x));
      for (let k = 0; k < 200; k++) {
        const m1 = lo + (hi - lo) / 3;
        const m2 = hi - (hi - lo) / 3;
        if (g(m1) < g(m2)) hi = m2;
        else lo = m1;
      }
      const r = (lo + hi) / 2;
      if (g(r) < 1e-10) add(r);
    }
    ym = y0;
    x0 = x1;
    y0 = y1;
    if (out.length >= 50) break;
  }
  // zaokrožimo skoraj cela števila
  return out.map((r) => (Math.abs(r - Math.round(r)) < 1e-9 ? Math.round(r) : r)).sort((p, q) => p - q);
}

/** Limita f v točki c (side: -1 levo, 1 desno) ali v ±∞ (c = ±Infinity). Vrne število, ±Infinity ali NaN (ne obstaja). */
export function limit(f, c, side = 1) {
  const [L, kMax] = limitNaMrezi(f, c, side);
  if (Number.isNaN(L)) return NaN;
  // Mreža 10⁻ᵏ ujame nihanje, ki je s 10ᵏ v koraku: cos(2π/x) je v vseh točkah 1, sin(π/x) ≈ 0. Zato še točke
  // v iracionalnih razmikih (1/√2, (√5 − 1)/2, 1/√3, e/4 krat 10⁻ᵏ; pri ∞ ne cela števila); če se tam ne ujemajo, limita ne obstaja (AUDIT-276).
  // točka v »oddaljenosti« t·10⁻ᵏ od c (pri ±∞: t·10ᵏ⁻²)
  const at = (t, k) => (Number.isFinite(c) ? c + side * t * 10 ** -k * Math.max(1, Math.abs(c)) : Math.sign(c) * t * 10 ** (k - 2));
  for (const k of [Math.min(8, kMax - 1), Math.min(9, kMax)])
    for (const r of [Math.SQRT1_2, (Math.sqrt(5) - 1) / 2, 1 / Math.sqrt(3), Math.E / 4]) {
      const v = f(at(r, k));
      if (Number.isFinite(L)) {
        if (!(Math.abs(v - L) <= 1e-3 * Math.max(1, Math.abs(L)))) return NaN;
        continue;
      }
      // ±∞: ne pade (pri −∞ ne zraste) za več kot 90 % od vrednosti v točki, 10-krat dlje od c (pri ∞ 10-krat
      // bližje 0): x·(1,1 + sin(x/3)) niha, a raste; v najbližjih točkah pa že pravi predznak (x·cos(2πx) ga menja,
      // x/1000 − 1000 ga ima šele blizu ∞; pregleda #1661)
      const daleč = f(at(Number.isFinite(c) ? 10 : 0.1, k));
      if (!(Math.sign(L) * (v - daleč) >= -0.9 * Math.abs(daleč)) || (k === 9 && Math.sign(v) !== Math.sign(L))) return NaN;
    }
  return L;
}

function limitNaMrezi(f, c, side) {
  let pts = [];
  for (let k = Number.isFinite(c) ? 1 : 3; k <= 10; k++) {
    const x = Number.isFinite(c) ? c + side * 10 ** -k * Math.max(1, Math.abs(c)) : Math.sign(c) * 10 ** (k - 3); // do 10^7: dlje zaokrožitvena napaka prevlada
    pts.push(f(x));
  }
  // Popolno odštevanje: 1 − cos x je pri 10⁻⁸ natanko 0, zato (1 − cos x)/x⁴ tam da 0 in x/(1 − cos x) ∞ (deljenje z 0).
  // Končne ničle ali ±∞ od 10⁻⁶ naprej za vsaj tremi pravimi vrednostmi izpustimo, z eno točko pred njimi (AUDIT-462)
  if (Number.isFinite(c)) {
    let z = pts.length;
    while (z > 0 && (pts[z - 1] === 0 || pts[z - 1] === Infinity || pts[z - 1] === -Infinity)) z--;
    const pred = pts.slice(Math.max(0, z - 3), z).map(Math.abs);
    const raste = pred.length === 3 && pred[1] >= 5 * pred[0] && pred[2] >= 5 * pred[1]; // le ob razhajanju; šum ob konvergenci ureja odrez spodaj
    if (z < pts.length && z >= 5 && raste && pts.slice(0, z).filter((v) => Number.isFinite(v) && v !== 0).length >= 4) pts = pts.slice(0, z - 1);
  }
  // Odštevanje skoraj enakih števil: (1 − cos x)/x² je pri 10⁻⁸ že 0, pri 10⁻⁶ šum 10⁻⁴. Ko se razlike sosednjih
  // vrednosti, ki so že majhne, spet povečajo za 10-krat, so naslednje točke šum: uporabimo le točke do najmanjše
  // razlike (AUDIT-435)
  let konec = pts.length;
  let dvomljivo = false;
  if (Number.isFinite(c)) {
    const d = pts.slice(1).map((v, i) => Math.abs(v - pts[i]));
    let m = 0;
    for (let i = 0; i < d.length; i++) {
      if (!Number.isFinite(d[i])) m = i + 1; // točke zunaj območja na začetku (10⁻¹ od c)
      else if (!(d[i] > d[m])) m = i;
      else if (d[i] > 10 * d[m] + 1e-12 * Math.max(1, Math.abs(pts[m + 1]))) {
        // pravo razhajanje pozno (x² + 10⁻¹²/x): naprej ena smer in enakomerna rast razlik (šum je neenakomeren)
        const dd = pts.slice(m + 2).map((v, j) => v - pts[m + 1 + j]);
        const r = dd.slice(1).map((v, j) => v / dd[j]);
        const realno = r.length >= 2 && r.every((x) => x >= 2) && Math.max(...r) <= 2 * Math.min(...r);
        // neenakomeren šum, pred njim pa se vrednosti že ustaljujejo ((atan x − x + x³/3)/x⁵ gre proti 0,2, nato
        // atan x = x in ostane 1/(3x²)): razhajanje za tem se z mrežo ne loči od L + c/x², zato ni določeno, ne ∞ (AUDIT-467)
        const ustaljeno = m >= 1 ? d[m] <= 0.2 * d[m - 1] : d[0] <= 0.1 * Math.abs(pts[1]);
        if (!realno && ustaljeno) dvomljivo = true;
        if (!realno && d[m] <= 1e-4 * Math.max(1, Math.abs(pts[m + 1])) && m >= 1 && (m >= 2 || d[m] > 0)) konec = m + 2; // tri enake točke (x·⌊1/x⌋ = 1) niso šum
        break;
      }
    }
  }
  const rezultatIz = (konec) => {
    const tail = pts.slice(0, konec).slice(-5);
    const rezultat = (L) => [L, (Number.isFinite(c) ? 0 : 2) + konec];
    if (tail.some((v) => Number.isNaN(v))) return rezultat(NaN);
    const last = tail[tail.length - 1];
    const odrezano = konec < pts.length;
    // po odrezanem šumu je L natančen le na ~10⁻⁷: ulomek z majhnim imenovalcem (1/2, 9/2, −1/6), da gumb ne prenese 0,5000000013
    // Po dodatnem Richardsonovem koraku je L natančen le na ~10⁻⁵: toleranca iz ocene napake, absolutno največ
    // 3·10⁻⁶, in le imenovalci do 6 (sicer bi 9,958295 postalo 239/24, 3,904771 pa 82/21; pregled)
    const zaokrozi = (L, napaka = null) => {
      const tol = napaka === null ? 1e-6 : Math.min(3e-6, Math.max(1e-6, 3 * napaka));
      if (Math.abs(L - Math.round(L)) < tol) return Math.round(L) + 0; // ne −0
      for (let q = 2; odrezano && q <= (napaka === null ? 24 : 6); q++) if (Math.abs(L - Math.round(L * q) / q) < tol) return Math.round(L * q) / q;
      return L;
    };
    const razpon = (v) => Math.max(...v) - Math.min(...v);
    const spread = razpon(tail.slice(-3));
    // Richardsonova ekstrapolacija (korak se zmanjša 10-krat, napaka ~ h)
    // odrezan rep mora konvergirati relativno: x·sin(a/x) ima pri 10⁻⁴ le majhne vrednosti, ne šuma; limita 0 ostane celemu repu
    const mera = (v) => (odrezano ? Math.abs(v) : Math.max(1, Math.abs(v)));
    // Aitken: zadnje tri vrednosti z enakomernim razmerjem razlik r (napaka ~ r^k): √x v 0 (r = 1/√10) ali le tri
    // dobre točke pred šumom ((eˣ − e⁻ˣ − 2x)/x³); Richardson s korakom 10 velja le za r ≈ 1/10 (AUDIT-462)
    const aitken = () => {
      if (tail.length < 3) return null;
      const [x0, x1, x2] = tail.slice(-3);
      const r = (x2 - x1) / (x1 - x0);
      if (!(r > 0 && r < 0.5)) return null;
      // le tri točke: razmerje mora ustrezati napaki ~ h ali ~ h² (x·sin(a/x) ima po naključju kakršnokoli)
      if (tail.length === 3 && !(Math.abs(r - 0.01) <= 0.002 || Math.abs(r - 0.1) <= 0.01)) return null;
      if (tail.length >= 4) {
        const r0 = (x1 - x0) / (x0 - tail[tail.length - 4]);
        if (!(Math.abs(r0 - r) <= 0.1 * r)) return null;
      }
      const A = x2 - (x2 - x1) ** 2 / (x2 - x1 - (x1 - x0));
      return Number.isFinite(A) ? [A, Math.abs((x2 - x1) * r)] : null;
    };
    if (Number.isFinite(spread) && spread <= 1e-4 * mera(last)) {
      const A = aitken();
      if (A && ((x) => x >= 0.2)((tail.at(-1) - tail.at(-2)) / (tail.at(-2) - tail.at(-3)))) return rezultat(zaokrozi(A[0], odrezano ? A[1] / Math.max(1, Math.abs(A[0])) : null));
      return rezultat(zaokrozi(last + (last - tail[tail.length - 2]) / 9));
    }
    if (odrezano) {
      // napaka ~ h je pri odrezanih točkah še prevelika ((eˣ − 1 − x)/x²): Richardsonove vrednosti se zbližajo hitreje
      const R = tail.slice(1).map((v, i) => v + (v - tail[i]) / 9);
      const RL = R[R.length - 1];
      if (R.length >= 3 && razpon(R.slice(-3)) <= 1e-4 * mera(RL)) return rezultat(zaokrozi(RL, Math.abs(RL - R[R.length - 2]) / Math.max(1, Math.abs(RL))));
      const A = aitken();
      if (A && A[1] <= 1e-6 * Math.abs(A[0]) && Math.abs(A[0] - last) <= 1e-3 * Math.abs(A[0])) return rezultat(zaokrozi(A[0], A[1] / Math.max(1, Math.abs(A[0]))));
      return null; // odrezani rep ne konvergira: kot brez odreza (x·sin(a/x))
    }
    return undefined;
  };
  const sum = konec < pts.length; // točke za odrezom so šum odštevanja
  let izid = sum ? rezultatIz(konec) : undefined;
  if (izid) return izid;
  konec = pts.length;
  izid = rezultatIz(konec);
  if (izid) return izid;
  const tail = pts.slice(-5);
  const last = tail[tail.length - 1];
  const rezultat = (L) => [L, (Number.isFinite(c) ? 0 : 2) + konec];
  // Razhajanje šele za odrezom, v šumu ((cos x − 1 + x²/2)/x⁴: pri 10⁻⁸ je cos x = 1 in ostane x²/2/x⁴), ni limita:
  // ni določeno, ne napačna ∞ (AUDIT-467)
  if (sum || dvomljivo) return rezultat(NaN);
  // razhajanje: monotono in razlike se ne manjšajo (1/x, ln x)
  const d = tail.slice(1).map((v, i) => v - tail[i]);
  const up = d.every((x) => x > 0);
  const down = d.every((x) => x < 0);
  const steady = Math.abs(d[d.length - 1]) >= 0.5 * Math.abs(d[0]);
  if ((up || down) && (steady || Math.abs(last) > 1e8)) return rezultat(up ? Infinity : -Infinity);
  return rezultat(NaN); // niha ali ne konvergira
}

/** Taylorjev polinom stopnje n v x0: koeficienti [c0, c1, …] (c_k = f^(k)(x0)/k!). */
export function taylor(node, x0, n, v = "x", ctx = {}) {
  const coef = [];
  let d = node;
  let fact = 1;
  for (let k = 0; k <= n; k++) {
    if (k > 0) {
      d = simplify(diff(d, v, ctx));
      fact *= k;
    }
    coef.push(real(compile(d, ctx)({ [v]: x0 })) / fact);
  }
  return coef;
}

// ---------- vektorji ----------

const produkti = (pari) => tocnaVsota(pari.flatMap(([a, b]) => dvojniProdukt(a, b)));

export const V = {
  read(text) {
    const s = String(text ?? "").replace(/[()[\]⟨⟩]/g, " ").trim();
    if (!s) return null;
    // »1, 2, 3« ali »1; 2; 3« ali »1 2 3«; »1,5« je decimalno, če ni presledka
    const parts = (s.includes(";") ? s.split(";") : /,\s/.test(s) || !/\d,\d/.test(s) ? s.split(/[,\s]+/) : s.split(/\s+/)).map((p) => p.trim()).filter(Boolean);
    const v = parts.map((p) => Number(p.replace(/[−–]/g, "-").replace(",", ".")));
    return v.length >= 2 && v.length <= 3 && v.every(Number.isFinite) ? v : null;
  },
  pad3: (a) => (a.length === 2 ? [...a, 0] : a),
  add: (a, b) => a.map((x, i) => x + b[i]),
  sub: (a, b) => a.map((x, i) => x - b[i]),
  scale: (a, k) => a.map((x) => x * k),
  dot: (a, b) => produkti(a.map((x, i) => [x, b[i]])),
  norm: (a) => Math.hypot(...a),
  cross(a, b) {
    const [a1, a2, a3] = V.pad3(a);
    const [b1, b2, b3] = V.pad3(b);
    return [produkti([[a2, b3], [-a3, b2]]), produkti([[a3, b1], [-a1, b3]]), produkti([[a1, b2], [-a2, b1]])];
  },
  angle(a, b) {
    const c = V.dot(a, b) / (V.norm(a) * V.norm(b));
    return Math.acos(Math.max(-1, Math.min(1, c)));
  },
  proj(a, b) {
    const k = V.dot(a, b) / V.dot(b, b);
    return V.scale(b, k);
  },
  // determinanta iz šestih trojnih produktov brez izgube (a·(b × c) bi zaokrožil že b × c)
  triple(a, b, c) {
    const [A, B, C] = [a, b, c].map(V.pad3);
    // zunaj [10⁻¹⁰⁰; 10¹⁰⁰] bi A·B pred C prekoračil obseg: kot prej, a·(b × c)
    if (![...A, ...B, ...C].every((x) => x === 0 || (Math.abs(x) >= 1e-100 && Math.abs(x) <= 1e100))) return V.dot(A, V.cross(B, C));
    const cleni = [];
    for (const [i, j, k, z] of [[0, 1, 2, 1], [1, 2, 0, 1], [2, 0, 1, 1], [0, 2, 1, -1], [1, 0, 2, -1], [2, 1, 0, -1]])
      for (const p of dvojniProdukt(z * A[i], B[j])) cleni.push(...dvojniProdukt(p, C[k]));
    return tocnaVsota(cleni);
  },
};

// ---------- diferencialne enačbe ----------

/**
 * Numerično reši y' = f(x, y) ali y'' = f(x, y, y') od x0 do x1 v N korakih.
 * order 1: f({x, y}); order 2: f({x, y, y_d}). method: "rk4" | "euler".
 * Vrne [{ x, y, yd? }, …] (N + 1 točk).
 */
export function odeSolve(f, { order = 1, x0, y0, yd0 = 0, x1, N = 100, method = "rk4" }) {
  const h = (x1 - x0) / N;
  // stanje kot vektor: [y] ali [y, y']
  const F = order === 1 ? (x, s) => [f({ x, y: s[0] })] : (x, s) => [s[1], f({ x, y: s[0], y_d: s[1] })];
  let s = order === 1 ? [y0] : [y0, yd0];
  const out = [{ x: x0, y: s[0], yd: s[1] }];
  const add = (a, b, k) => a.map((v, i) => v + k * b[i]);
  for (let i = 0; i < N; i++) {
    const x = x0 + i * h;
    if (method === "euler") s = add(s, F(x, s), h);
    else {
      const k1 = F(x, s);
      const k2 = F(x + h / 2, add(s, k1, h / 2));
      const k3 = F(x + h / 2, add(s, k2, h / 2));
      const k4 = F(x + h, add(s, k3, h));
      s = s.map((v, j) => v + (h / 6) * (k1[j] + 2 * k2[j] + 2 * k3[j] + k4[j]));
    }
    if (!s.every(Number.isFinite)) break;
    out.push({ x: x0 + (i + 1) * h, y: s[0], yd: s[1] });
  }
  // AUDIT-349: mreža s fiksnim korakom lahko pol preskoči (y' = 1/(x − 1)², y' = tan x) in izpiše neobstoječo
  // rešitev; prilagodljiv račun pri polu ne more naprej, ker se korak zmanjšuje brez konca, sicer da primerjavo
  out.ref = odeRef(F, order === 1 ? [y0] : [y0, yd0], x0, x1);
  return out;
}

/**
 * Prilagodljiv RK4 (dvojni korak, ocena napake): { pol: x, s }, kjer se korak zmanjša pod 1e-9 intervala (pol, rešitev
 * uide v neskončnost ali desna stran tam ni definirana), { s } stanje na koncu ali null (preseženi čas ali koraki).
 */
export function odeRef(F, s0, x0, x1, { ms = 60, maxSteps = 200000 } = {}) {
  const add = (a, b, k) => a.map((v, i) => v + k * b[i]);
  const rk4 = (x, s, h) => {
    const k1 = F(x, s);
    const k2 = F(x + h / 2, add(s, k1, h / 2));
    const k3 = F(x + h / 2, add(s, k2, h / 2));
    const k4 = F(x + h, add(s, k3, h));
    return s.map((v, j) => v + (h / 6) * (k1[j] + 2 * k2[j] + 2 * k3[j] + k4[j]));
  };
  const L = x1 - x0;
  const hmin = 1e-9 * Math.abs(L);
  const hmax = Math.abs(L) / 1000; // ozek vrh (1/(x² + 10⁻⁶)) z velikim korakom ne bi videl ne en ne drug račun
  let h = L / 1000;
  let x = x0;
  let s = s0.slice();
  const t0 = Date.now();
  for (let n = 0; n < maxSteps && (x1 - x) * Math.sign(L) > 0; n++) {
    if ((n & 255) === 255 && Date.now() - t0 > ms) return null;
    if ((x + h - x1) * Math.sign(L) > 0) h = x1 - x;
    const a = rk4(x, s, h);
    const b = rk4(x + h / 2, rk4(x, s, h / 2), h / 2);
    let err = Infinity;
    if (a.every(Number.isFinite) && b.every(Number.isFinite)) err = Math.max(...a.map((v, j) => Math.abs(v - b[j]) / 15 / (1e-7 * (1 + Math.abs(b[j])))));
    if (err <= 1) {
      x += h;
      s = b.map((v, j) => v + (b[j] - a[j]) / 15);
      h = Math.sign(L) * Math.min(hmax, Math.abs(h) * Math.min(4, 0.9 * Math.max(err, 1e-12) ** -0.2));
    } else {
      if (Math.abs(h) <= hmin) return { pol: x, s, velika: s.some((v) => Math.abs(v) > 1e290) }; // velika: le prekoračitev obsega
      h *= Math.max(0.1, 0.9 * (Number.isFinite(err) ? err : 1e10) ** -0.2);
      if (Math.abs(h) < hmin) h = hmin * Math.sign(L);
    }
  }
  return (x1 - x) * Math.sign(L) > 0 ? null : { s };
}

// ---------- merske napake ----------

/** Ponovljene meritve: povprečje, standardni odklon, standardna napaka povprečja, največji odmik. */
export function measurement(values) {
  const xs = values.filter(Number.isFinite);
  const n = xs.length;
  if (n < 2) return null;
  const mean = xs.reduce((a, b) => a + b, 0) / n;
  const s = Math.sqrt(xs.reduce((a, b) => a + (b - mean) ** 2, 0) / (n - 1));
  return { n, mean, s, sem: s / Math.sqrt(n), maxDev: Math.max(...xs.map((x) => Math.abs(x - mean))) };
}

/**
 * Prenos napak: f(x1, x2, …) z vrednostmi in absolutnimi napakami.
 * Vrne { value, max (vsota |∂f/∂xi|·Δxi), quad (koren vsote kvadratov), parts: [{ v, d, contrib }] }.
 */
export function propagate(node, values, errors, ctx = {}) {
  const vars = Object.keys(values);
  const f = compile(node, ctx);
  const value = real(f(values));
  const parts = vars.map((v) => {
    const d = real(compile(simplify(diff(node, v, ctx)), ctx)(values));
    return { v, d, contrib: Math.abs(d) * (errors[v] || 0) };
  });
  const max = parts.reduce((a, p) => a + p.contrib, 0);
  const quad = Math.sqrt(parts.reduce((a, p) => a + p.contrib ** 2, 0));
  return { value, max, quad, parts };
}

/** Zaokroži rezultat meritve: napaka na 1 (ali 2, če se začne z 1) veljavno mesto, vrednost na isto decimalno mesto. */
export function roundMeasurement(x, dx) {
  if (!(dx > 0) || !Number.isFinite(x)) return null;
  const e = Math.floor(Math.log10(dx));
  const lead = dx / 10 ** e;
  const digits = lead < 2 ? 2 : 1;
  const p = e - digits + 1;
  const r = (v) => Math.round(v / 10 ** p) * 10 ** p;
  const dec = Math.max(0, -p);
  return { x: Number(r(x).toFixed(dec)), dx: Number(r(dx).toFixed(dec)), dec };
}
