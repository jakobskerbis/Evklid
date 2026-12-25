// Oblika listne reže v mikrometrih: celici zapiralki, plasti v njiju in lega organelov pri danem turgorju.
// Uporablja jo zapiralka.js. Koordinate: x prečno čez režo, y navzven (iz lista), z vzdolž reže; središče reže je (0, 0, 0).
//
// Merila (bob, Vicia faba): reža z zapiralkama ≈ 45 × 30 µm; ko se odprtina poveča s 6 na 12,5 µm, naraste prostornina
// zapiralke za ≈ 25 %, odprtina se širi, dolžina kompleksa pa ostane skoraj enaka (Meckel in sod., Biophys. J. 2007);
// vakuole zavzemajo ≈ 27 % zaprte in ≈ 50 % odprte zapiralke (Mirasole in sod., Sci. Rep. 2023).
export const DOLZINA = 45, POLREZE = 12.5, NAJ_ODPRTINA = 10; // dolžina reže z zapiralkama, polovica dolžine odprtine, µm
export const KOT_STIKA = 0.61; // ψ, do katerega se hrbtna stena dotika povrhnjičnih celic (35°)
const PI = Math.PI;
export const omeji = (x, a, b) => Math.min(b, Math.max(a, x));
export const gladko = (a, b, x) => { const t = omeji((x - a) / (b - a), 0, 1); return t * t * (3 - 2 * t); };
const pot = (x, p) => Math.sign(x) * Math.pow(Math.abs(x), p);

// Celi prerez zapiralke leži v navpični ravnini skozi točko I(s) ob reži in O(s) na hrbtni strani, s ∈ [−1, 1].
// ψ teče po obodu prereza: 0 hrbtna stran, π/2 zunanja (gornja), π stran ob reži, −π/2 notranja (spodnja).
export function oblikaZapiralke(THREE) {
  const st = { tau: 0, w: 0, xo: 0, h: 0, beta: 0 };
  function nastavi(tau) {
    st.tau = omeji(tau, 0, 1);
    st.w = NAJ_ODPRTINA * Math.pow(omeji((st.tau - 0.1) / 0.9, 0, 1), 0.9); // širina odprtine
    st.xo = 12.3 + 0.8 * st.tau + 0.35 * st.w; // hrbtna stran se izboči proti sosedam
    st.h = 5.9 + 1.1 * st.tau; // polovica višine prereza
    st.beta = 1 - gladko(0.08, 0.8, st.tau); // 1: vakuola je razpadla na mehurčke, 0: ena sama velika
    R.s = NaN;
    return st;
  }
  const R = { s: NaN, ix: 0, iz: 0, hx: 0, hz: 0, hw: 0, hh: 0 };
  function rez(s) {
    if (s === R.s) return R; // zaporedne točke ležijo večinoma v istem prerezu
    R.s = s;
    const c = Math.max(0, 1 - s * s), th = s * PI / 2;
    const ix = st.w / 2 * Math.pow(c, 0.75), iz = POLREZE * s, ox = st.xo * Math.max(0, Math.cos(th)), oz = DOLZINA / 2 * Math.sin(th);
    R.hx = (ox - ix) / 2; R.hz = (oz - iz) / 2; R.ix = ix + R.hx; R.iz = iz + R.hz;
    R.hw = Math.hypot(R.hx, R.hz); R.hh = st.h * (1 - 0.2 * s * s);
    return R;
  }
  // debelina stene: hrbtna ≈ 0,6 µm, ob reži 1,6 µm, ob zgornjem in spodnjem robu reže do 2,7 µm
  const stena = (psi) => { const a = Math.abs(Math.atan2(Math.sin(psi), Math.cos(psi))); return 0.6 + gladko(1.6, 2.6, a) + 1.15 * Math.exp(-(((a - 2.3) / 0.42) ** 2)); };
  const MEMBRANA = 0.35, KONEC = 0.93, KONEC_V = 0.88;
  const zaobli = (s, k, d) => { const t = (Math.abs(s) - (k - d)) / d; return t <= 0 ? 1 : Math.sqrt(Math.max(0, 1 - t * t)); };
  const obodi = new Map(); // za vsak ψ: enotski obris prereza in debelina stene
  function obod(psi) { let o = obodi.get(psi); if (!o) { o = [pot(Math.cos(psi), 0.85), pot(Math.sin(psi), 0.85), stena(psi)]; obodi.set(psi, o); } return o; }
  // točka v prerezu (a vodoravno od reže proti hrbtu, y): plast 0 zunanja stena, 1 notranja meja stene, 2 notranja meja membrane
  function vRezu(s, psi, plast, q) {
    const o = obod(psi);
    q.a = R.hw * o[0]; q.y = R.hh * o[1];
    if (plast) {
      const l = Math.hypot(q.a, q.y), k = Math.max(0.05, 1 - (o[2] + (plast === 2 ? MEMBRANA : 0)) / l) * zaobli(s, KONEC, 0.13);
      q.a *= k; q.y *= k;
    }
    return q;
  }
  const izRezaV = (a, y, stran, out) => out.set(stran * (R.ix + R.hx / R.hw * a), y, R.iz + R.hz / R.hw * a);
  const Q = { a: 0, y: 0 };
  function tocka(s, psi, plast, stran, out) { rez(s); vRezu(s, psi, plast, Q); return izRezaV(Q.a, Q.y, stran, out); }
  // okvir na membrani: točka p, zunanja normala n in smer t vzdolž celice
  const A = new THREE.Vector3(), B = new THREE.Vector3();
  function okvir(s, psi, stran, o) {
    const e = 0.004;
    tocka(s + e, psi, 2, stran, o.t); tocka(s - e, psi, 2, stran, A); o.t.sub(A).normalize();
    tocka(s, psi + 0.02, 2, stran, A); tocka(s, psi - 0.02, 2, stran, B); A.sub(B);
    tocka(s, psi, 2, stran, o.p);
    o.n.crossVectors(A, o.t).normalize();
    rez(s); izRezaV(0, 0, stran, B); // normala gleda stran od sredine prereza
    if (o.n.dot(B.sub(o.p)) > 0) o.n.negate();
    return o;
  }
  // Vakuola: sledi membrani v razmiku, se izogne kloroplastom (jamice) in jedru; ob nizkem turgorju se zoži v mehurčke.
  // kos = { stran, jedro: { s, psi, r, dol }, klo: [{ s, psi, m: Vector3 (točka na membrani) }] }
  const V = new THREE.Vector3(), N0 = { a: 0, y: 0 }, C = { a: 0, y: 0 };
  function vakuola(s, psi, kos, out) {
    rez(s);
    const J = kos.jedro, ds = Math.abs(s - J.s), blizu = 1 - gladko(0.13, 0.34, ds);
    vRezu(s, J.psi, 2, N0);
    const ln = Math.hypot(N0.a, N0.y) || 1, ua = N0.a / ln, uy = N0.y / ln, sred = ln - J.r - 0.35; // središče jedra v prerezu
    const umik = (1.65 + 0.65 * st.tau) * blizu; // sredina vakuole se jedru odmakne
    C.a = -ua * umik; C.y = -uy * umik;
    vRezu(s, psi, 2, Q); izRezaV(Q.a, Q.y, kos.stran, V);
    const da = Q.a - C.a, dy = Q.y - C.y, l = Math.hypot(da, dy) || 1e-6;
    let jama = 0;
    for (const k of kos.klo) jama = Math.max(jama, 2.15 * (1 - gladko(2.6, 4.6, V.distanceTo(k.m))));
    let r = Math.max(0.1, l - 0.8 - 0.12 * st.beta - jama);
    const kapljice = Math.pow(Math.abs(Math.cos(PI * s / 0.36)), 0.6);
    r *= (1 - st.beta * 0.88 * (1 - kapljice)) * zaobli(s, KONEC_V, 0.12);
    const cosk = -(da * ua + dy * uy) / l; // proti jedru je < 0
    const ravnina = sred - (J.r + 0.45) + umik + 7 * (1 - blizu); // razdalja od C do ravnine tik pred jedrom
    if (cosk < 0) r = Math.min(r, Math.max(0.15, ravnina) / Math.max(0.05, -cosk));
    const f = r / l;
    return izRezaV(C.a + da * f, C.y + dy * f, kos.stran, out);
  }
  return { st, nastavi, tocka, okvir, vakuola, stena, MEMBRANA, KONEC, KONEC_V };
}
