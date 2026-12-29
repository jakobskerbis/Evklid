// Oblika paramecija (Paramecium caudatum) kot polje razdalj f(x, y, z) (znotraj celice < 0) in orodja za mreže iz polja.
// Uporablja jo paramecij.js. 1 enota = 125 µm. Lega celice: sprednji konec pri −x, zadnji pri +x, trebuh (usta) zgoraj (+y),
// hrbet spodaj (−y); desna stran celice je zato +z, leva −z.
import { poljeCelic } from "../../celice-polje.js";

export const UM = 1 / 125; // 1 µm v enotah modela
export const X0 = -0.9, X1 = 0.9; // konca celice: dolžina 225 µm (vrsta: 170–330 µm, večinoma 200–300 µm)
// Debeline plasti: pelikula z alveoli okoli 1 µm, bistra ektoplazma s trihocistami (te so dolge 3,7 µm) okoli 5 µm.
export const D_PEL = 1.1 * UM, D_EKTO = 5.2 * UM, D_USTA = 1.5 * UM;

export function oblikaParamecija(THREE) {
  const polje = poljeCelic(THREE);
  const { naPloskev } = polje;
  const DOL = X1 - X0;
  // Trup je vrtenina okoli rahlo upognjene osi: R(x)² = A(x) = t(1 − t)·c(t). c(t) določi top sprednji konec (polmer
  // krivine 28 µm), ožjo sprednjo tretjino, največjo širino (63 µm) za sredino in bolj koničast zadnji konec (8 µm).
  const TK = [0, 0.25, 0.62, 0.82, 1], CK = [0.4, 0.222, 0.268, 0.225, 0.115];
  const c = (t) => { let s = 0; for (let i = 0; i < 5; i++) { let p = CK[i]; for (let j = 0; j < 5; j++) if (j !== i) p *= (t - TK[j]) / (TK[i] - TK[j]); s += p; } return Math.max(0.08, s); };
  const A = (x) => { const t = (x - X0) / DOL, k = Math.min(1.05, Math.max(-0.05, t)); return t * (1 - t) * c(k); };
  const dA = (x) => (A(x + 1e-3) - A(x - 1e-3)) / 2e-3;
  const osY = (x) => { const t = Math.min(1, Math.max(0, (x - X0) / DOL)); return 0.012 - 0.022 * Math.sin(Math.PI * t); };
  const R = (x) => Math.sqrt(Math.max(0, A(x)));
  // A, A' in os se berejo iz tabele (linearno po 1/600 dolžine), ker jih mreža potrebuje več stotisočkrat
  const NT = 1300, TX0 = -1.2, TK1 = NT / 2.4, TA = new Float64Array(NT + 2), TD = new Float64Array(NT + 2), TO = new Float64Array(NT + 2);
  for (let i = 0; i < NT + 2; i++) { const x = TX0 + i / TK1; TA[i] = A(x); TD[i] = dA(x); TO[i] = osY(x); }
  function trup(x, y, z) {
    const s = Math.min(NT, Math.max(0, (x - TX0) * TK1)), i = Math.floor(s), k = s - i;
    const a = TA[i] + (TA[i + 1] - TA[i]) * k, d = TD[i] + (TD[i + 1] - TD[i]) * k, h = y - (TO[i] + (TO[i + 1] - TO[i]) * k), r2 = h * h + z * z;
    return (r2 - a) / Math.sqrt(2 * r2 + 2 * Math.max(a, 0) + d * d + 1e-9);
  }
  // Veriga krogel s spremenljivim polmerom (ustna kotanja in ustna votlina): razdalja do njene površine.
  function veriga(T) {
    const N = T.length - 1, s = T.map((p) => [p.x, p.y, p.z, p.r]);
    const b = new THREE.Box3().setFromPoints(T.map((p) => new THREE.Vector3(p.x, p.y, p.z)));
    const rm = Math.max(...T.map((p) => p.r));
    return (x, y, z) => {
      const dx = Math.max(b.min.x - x, x - b.max.x, 0), dy = Math.max(b.min.y - y, y - b.max.y, 0), dz = Math.max(b.min.z - z, z - b.max.z, 0), dd = Math.sqrt(dx * dx + dy * dy + dz * dz);
      if (dd > rm + 0.12) return dd - rm; // daleč stran zadošča spodnja meja
      let m = 9;
      for (let i = 0; i < N; i++) {
        const p = s[i], q = s[i + 1], ux = q[0] - p[0], uy = q[1] - p[1], uz = q[2] - p[2];
        const t = Math.min(1, Math.max(0, ((x - p[0]) * ux + (y - p[1]) * uy + (z - p[2]) * uz) / (ux * ux + uy * uy + uz * uz)));
        const ex = x - p[0] - ux * t, ey = y - p[1] - uy * t, ez = z - p[2] - uz * t, e = Math.sqrt(ex * ex + ey * ey + ez * ez) - p[3] - (q[3] - p[3]) * t;
        if (e < m) m = e;
      }
      return m;
    };
  }
  const krivulja = (T, n) => {
    const k = new THREE.CatmullRomCurve3(T.map((p) => new THREE.Vector3(p[0], p[1], p[2])), false, "centripetal"), kr = new THREE.CatmullRomCurve3(T.map((p) => new THREE.Vector3(p[3], 0, 0)));
    return Array.from({ length: n + 1 }, (_, i) => { const p = k.getPoint(i / n); p.r = kr.getPoint(i / n).x; return p; });
  };
  // Ustna kotanja: od levega sprednjega roba poševno nazaj do sredine trebuha. Točka: x, odmik od sredine trebuha proti levi
  // (rad), globina, polmer žleba.
  const KOT = [[-0.84, 0.95, 0.012, 0.075], [-0.68, 0.74, 0.03, 0.085], [-0.48, 0.48, 0.046, 0.09], [-0.27, 0.22, 0.058, 0.09], [-0.09, 0.03, 0.072, 0.082]]
    .map(([x, kot, g, r]) => { const d = R(x) + r - g; return [x, osY(x) + d * Math.cos(kot), -d * Math.sin(kot), r]; });
  const kotanja = krivulja(KOT, 14);
  // Ustna votlina: lijak na zadnjem koncu kotanje, ki se zoži do celičnih ust (citostoma).
  const VOT = [[-0.06, 0.215, 0, 0.066], [0.03, 0.15, 0, 0.058], [0.115, 0.095, 0, 0.044], [0.19, 0.058, 0, 0.03], [0.235, 0.04, 0, 0.021]];
  const votlina = krivulja(VOT, 14);
  const fKot = veriga(kotanja), fVot = veriga(votlina);
  const smax = (a, b, k) => { const h = Math.max(k - Math.abs(a - b), 0) / k; return Math.max(a, b) + h * h * k * 0.25; };
  // površina celice in meja endoplazme (ob ustih je skorja tanjša, ker tam ni trihocist)
  const f = (x, y, z) => smax(smax(trup(x, y, z), -fKot(x, y, z), 0.05), -fVot(x, y, z), 0.03);
  const fEndo = (x, y, z) => smax(smax(trup(x, y, z) + D_EKTO, -fKot(x, y, z) + D_EKTO, 0.05), -fVot(x, y, z) + D_USTA, 0.02);

  // Koordinati skorje: dolžina loka poldnevnika S(x) in kot a okoli osi (0 = sredina hrbta, +π/2 = desna, ±π = sredina trebuha).
  const LOK = new Float64Array(2001);
  for (let i = 1; i <= 2000; i++) { const x = X0 + (DOL * i) / 2000; LOK[i] = LOK[i - 1] + Math.hypot(DOL / 2000, R(x) - R(x - DOL / 2000)); }
  const lok = (x) => { const s = Math.min(1999.999, Math.max(0, ((x - X0) / DOL) * 2000)), i = Math.floor(s); return LOK[i] + (LOK[i + 1] - LOK[i]) * (s - i); };
  const xLoka = (S) => { let a = 0, b = 2000; while (b - a > 1) { const m = (a + b) >> 1; if (LOK[m] < S) a = m; else b = m; } return X0 + (DOL * (a + (S - LOK[a]) / (LOK[b] - LOK[a] || 1))) / 2000; };
  const kot = (x, y, z) => Math.atan2(z, osY(x) - y);
  // Točka površine (nivo polja g) na poldnevniku a pri dolžini x: iskanje vzdolž polmera od osi navzven.
  function naPovrsini(x, a, g = f, nivo = 0, out = new THREE.Vector3()) {
    const sy = -Math.cos(a), sz = Math.sin(a), y0 = osY(x);
    const g1 = (m) => g(x, y0 + sy * m, sz * m) - nivo, vrh = R(x) + 0.03;
    let a0 = R(x), b0 = g1(a0), m = a0 - b0; // sekantna metoda: polje je približno razdalja, zato zadošča nekaj korakov
    for (let i = 0; i < 9 && Math.abs(m - a0) > 1e-6; i++) { const v = g1(m), d = v - b0, k = Math.abs(d) > 1e-9 ? (m - a0) / d : 1; a0 = m; b0 = v; m = Math.min(vrh, Math.max(0, m - v * Math.min(3, Math.max(0.3, k)))); }
    return out.set(x, y0 + sy * m, sz * m);
  }

  // ---------- mreže iz polja ----------
  // Ploskev g = 0 (surface nets) v kvadru; mreža = { pos, nor, idx }, normale gledajo navzven (iz celice).
  function mreza(g, [x0, x1, y0, y1, z0, z1], h) {
    const nx = Math.ceil((x1 - x0) / h) + 1, ny = Math.ceil((y1 - y0) / h) + 1, nz = Math.ceil((z1 - z0) / h) + 1;
    const F = new Float32Array(nx * ny * nz), id = (i, j, k) => k + nz * (j + ny * i);
    for (let i = 0; i < nx; i++) for (let j = 0; j < ny; j++) for (let k = 0; k < nz;) {
      // daleč od ploskve (polje je približno razdalja) se predznak ne spremeni, zato se vmesne točke preskočijo
      const v = g(x0 + i * h, y0 + j * h, z0 + k * h);
      for (let m = Math.max(1, Math.floor(Math.abs(v) / (1.7 * h))); m > 0 && k < nz; m--, k++) F[id(i, j, k)] = v;
    }
    const O8 = [], R12 = [], ogl = new Int32Array(F.length).fill(-1), pos = [], nor = [], idx = [], v = new Float32Array(8), p = new THREE.Vector3(), n = new THREE.Vector3();
    for (let a = 0; a < 8; a++) { O8.push(id(a & 1, (a >> 1) & 1, a >> 2)); for (const b of [1, 2, 4]) if (!(a & b)) R12.push([a, a | b]); }
    for (let i = 0; i < nx - 1; i++) for (let j = 0; j < ny - 1; j++) for (let k = 0; k < nz - 1; k++) {
      const o = id(i, j, k); let zn = 0;
      for (let a = 0; a < 8; a++) { v[a] = F[o + O8[a]]; if (v[a] < 0) zn++; }
      if (zn === 0 || zn === 8) continue;
      let sx = 0, sy = 0, sz = 0, m = 0;
      for (const [a, b] of R12) if (v[a] < 0 !== v[b] < 0) {
        const t = v[a] / (v[a] - v[b]);
        sx += (a & 1) + ((b & 1) - (a & 1)) * t; sy += ((a >> 1) & 1) + (((b >> 1) & 1) - ((a >> 1) & 1)) * t; sz += (a >> 2) + ((b >> 2) - (a >> 2)) * t; m++;
      }
      p.set(x0 + (i + sx / m) * h, y0 + (j + sy / m) * h, z0 + (k + sz / m) * h);
      const e = 1e-3, g0 = g(p.x, p.y, p.z);
      n.set(g(p.x + e, p.y, p.z) - g0, g(p.x, p.y + e, p.z) - g0, g(p.x, p.y, p.z + e) - g0).divideScalar(e);
      const l2 = n.lengthSq();
      p.addScaledVector(n, -g0 / l2); p.addScaledVector(n, -g(p.x, p.y, p.z) / l2); n.normalize();
      ogl[o] = pos.length / 3; pos.push(p.x, p.y, p.z); nor.push(n.x, n.y, n.z);
    }
    const stir = (a, b, d, e, obrni) => { if (a < 0 || b < 0 || d < 0 || e < 0) return; if (obrni) idx.push(a, d, b, a, e, d); else idx.push(a, b, d, a, d, e); };
    for (let i = 1; i < nx - 1; i++) for (let j = 1; j < ny - 1; j++) for (let k = 1; k < nz - 1; k++) {
      const o = id(i, j, k), a = F[o] < 0;
      if (a !== F[o + O8[1]] < 0) stir(ogl[id(i, j - 1, k - 1)], ogl[id(i, j, k - 1)], ogl[o], ogl[id(i, j - 1, k)], !a);
      if (a !== F[o + O8[2]] < 0) stir(ogl[id(i - 1, j, k)], ogl[o], ogl[id(i, j, k - 1)], ogl[id(i - 1, j, k - 1)], !a);
      if (a !== F[o + O8[4]] < 0) stir(ogl[id(i - 1, j - 1, k)], ogl[id(i, j - 1, k)], ogl[o], ogl[id(i - 1, j, k)], !a);
    }
    return { pos, nor, idx };
  }
  // Razreže mrežo po ničli funkcije s(x, y, z): [del s < 0, del s ≥ 0]. popravi(p): premakne novo oglišče na robu.
  function razrezi(M, s, popravi) {
    const N = M.pos.length / 3, S = new Float64Array(N), kos = [0, 1].map(() => ({ pos: [], nor: [], idx: [], sp: new Map() }));
    for (let i = 0; i < N; i++) S[i] = s(M.pos[3 * i], M.pos[3 * i + 1], M.pos[3 * i + 2]);
    const p = new THREE.Vector3(), n = new THREE.Vector3(), robne = new Map();
    const dodaj = (K, kljuc, q) => { let o = K.sp.get(kljuc); if (o === undefined) { o = K.pos.length / 3; K.sp.set(kljuc, o); K.pos.push(q[0], q[1], q[2]); K.nor.push(q[3], q[4], q[5]); } return o; };
    const staro = (i) => [M.pos[3 * i], M.pos[3 * i + 1], M.pos[3 * i + 2], M.nor[3 * i], M.nor[3 * i + 1], M.nor[3 * i + 2]];
    const novo = (a, b) => {
      if (a > b) [a, b] = [b, a];
      const kl = N + a * N + b; let q = robne.get(kl);
      if (!q) {
        const t = S[a] / (S[a] - S[b]), A1 = staro(a), B1 = staro(b);
        p.set(A1[0], A1[1], A1[2]).lerp(n.set(B1[0], B1[1], B1[2]), t); if (popravi) popravi(p); const P = p.toArray();
        n.set(A1[3], A1[4], A1[5]).lerp(p.set(B1[3], B1[4], B1[5]), t).normalize();
        robne.set(kl, (q = [...P, n.x, n.y, n.z]));
      }
      return [kl, q];
    };
    for (let t = 0; t < M.idx.length; t += 3) {
      const T = [M.idx[t], M.idx[t + 1], M.idx[t + 2]], neg = T.map((i) => S[i] < 0), k = neg.filter(Boolean).length;
      if (k === 0 || k === 3) { const K = kos[k ? 0 : 1]; for (const i of T) K.idx.push(dodaj(K, i, staro(i))); continue; }
      const sam = neg.findIndex((x) => x === (k === 1)), a = T[sam], b = T[(sam + 1) % 3], d = T[(sam + 2) % 3], ab = novo(a, b), ad = novo(a, d);
      const K1 = kos[k === 1 ? 0 : 1], K2 = kos[k === 1 ? 1 : 0];
      K1.idx.push(dodaj(K1, a, staro(a)), dodaj(K1, ...ab), dodaj(K1, ...ad));
      const o1 = dodaj(K2, ...ab), o2 = dodaj(K2, b, staro(b)), o3 = dodaj(K2, d, staro(d)), o4 = dodaj(K2, ...ad);
      K2.idx.push(o1, o2, o3, o1, o3, o4);
    }
    return kos.map(({ pos, nor, idx }) => ({ pos, nor, idx }));
  }
  // BufferGeometry iz mreže; noter: ploskev gleda v notranjost celice; uv(x, y, z) → [u, v].
  function geometrija(M, { noter = false, uv = null } = {}) {
    const g = new THREE.BufferGeometry(), idx = M.idx.slice();
    if (noter) for (let i = 0; i < idx.length; i += 3) [idx[i + 1], idx[i + 2]] = [idx[i + 2], idx[i + 1]];
    g.setAttribute("position", new THREE.Float32BufferAttribute(M.pos, 3));
    g.setAttribute("normal", new THREE.Float32BufferAttribute(noter ? M.nor.map((x) => -x) : M.nor, 3));
    const t = [];
    for (let i = 0; i < M.pos.length; i += 3) t.push(...(uv ? uv(M.pos[i], M.pos[i + 1], M.pos[i + 2]) : [M.pos[i], M.pos[i + 1]]));
    g.setAttribute("uv", new THREE.Float32BufferAttribute(t, 2));
    g.setIndex(idx);
    return g;
  }
  return { ...polje, R, osY, trup, f, fEndo, fKot, fVot, kotanja, votlina, lok, xLoka, LOK_VSE: LOK[2000], kot, naPovrsini, mreza, razrezi, geometrija };
}
