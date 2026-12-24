// Gibalni nevron: celično telo v prerezu, razvejani dendriti s sinapsami drugih nevronov, akson z mielinom in konci na
// mišičnem vlaknu; dve povečavi v svojem merilu (Ranvierjev zažemek z mielinom, živčno-mišična sinapsa).
// Pogodba graditelja: docs/3d.md. THREE pride od kompleta; skupni videz celic iz public/3d/celice-videz.js.
//
// Mere (viri): telo gibalnega nevrona 33–59 µm (Kawamura in Dyck 1977, človek), jedro 11–18 µm (Kölliker), iz telesa izhaja
// 7–18 dendritov (mačka), vejitev po Rallovem pravilu d^1,5 = d1^1,5 + d2^1,5. Nisslovih telesc ni v aksonskem griču in začetnem
// odseku, tam so snopi mikrotubulov (Palay in sod. 1968). Zažemek je dolg okoli 1 µm ne glede na debelino aksona (eLife 23329),
// razmik med zažemki je okoli 100 premerov aksona. Najbolj zunanji ovoji mielina se končajo najbliže zažemku.
import { videzCelic, BARVE as B } from "../../celice-videz.js";
import { zacetnaIzbira } from "../../skupine.js";

export const info = {
  id: "celica-nevron",
  naslov: "Nevron (živčna celica)",
  podrocje: "celice",
  predmet: "BIO",
  opis: "Gibalni nevron z dendriti, celičnim telesom v prerezu in aksonom, ki se konča na mišičnem vlaknu. Akson je močno skrajšan: v resnici meri do 1 m, odsek med zažemkoma pa 0,2–2 mm. Tudi dendriti so skrajšani; membrana, vlakna, ribosomi in mitohondriji so povečani, da se vidijo.",
  poskusi: "Pritisni »Pošlji signal« in opazuj, kako impulz skače od zažemka do zažemka do mišice. Nato v prikazu »Sinapsa« preveri, kaj se zgodi na koncu.",
  merilo: { m: 240e-6, oznaka: "240 µm" },
};

export function zgradi(THREE, ctx = {}) {
  const hi = ctx.kakovost !== "nizka";
  const q = (n) => Math.max(3, Math.round(n * (hi ? 1 : 0.55)));
  const gib = ctx.gibanje !== false;
  const group = new THREE.Group(), odpad = [];
  const V = videzCelic(THREE, { hi, odpad });
  let seme = 77;
  const rnd = () => ((seme = (seme * 16807) % 2147483647) - 1) / 2147483646;
  const v3 = (x, y, z) => new THREE.Vector3(x, y, z);
  const nakljucna = (s = 1) => v3(rnd() * 2 - 1, rnd() * 2 - 1, rnd() * 2 - 1).multiplyScalar(s);
  const omeji = (x, a, b) => Math.min(b, Math.max(a, x));
  const gladko = (a, b, x) => { const t = omeji((x - a) / (b - a), 0, 1); return t * t * (3 - 2 * t); };
  const zlij = (a, b, k) => { const h = Math.max(k - Math.abs(a - b), 0) / k; return Math.min(a, b) - h * h * k * 0.25; };
  const _c = new THREE.Color();
  const o = new THREE.Object3D();
  function mat(barva, s = {}) {
    const m = new THREE.MeshPhysicalMaterial(Object.assign({ color: barva, roughness: 0.5, clearcoat: 0.5, clearcoatRoughness: 0.25, sheen: 0.4, sheenColor: new THREE.Color(0xffffff), sheenRoughness: 0.5 }, s));
    odpad.push(m);
    return m;
  }
  // ploskve prereza: barve oglišč ostanejo take, kot so (poliraj jih pusti pri miru)
  const rezMat = (s = {}) => { const m = mat(0xffffff, Object.assign({ vertexColors: true, roughness: 0.55, clearcoat: 0.35, sheen: 0.15 }, s)); m.userData.rez = true; return m; };

  // ---------- mreže: { P: koordinate, N: normale, I: trikotniki, C: barve ali null } ----------
  const mreza = (P = [], N = [], I = [], C = null) => ({ P, N, I, C });
  // Mreže → ena BufferGeometry samo z uporabljenimi oglišči.
  function geo(...vse) {
    const ms = vse.flat().filter((m) => m.I.length), P = [], N = [], C = ms.some((m) => m.C) ? [] : null, I = [];
    for (const m of ms) {
      const nov = new Int32Array(m.P.length / 3).fill(-1);
      for (const a of m.I) {
        if (nov[a] < 0) { nov[a] = P.length / 3; const j = a * 3; P.push(m.P[j], m.P[j + 1], m.P[j + 2]); N.push(m.N[j], m.N[j + 1], m.N[j + 2]); if (C) C.push(m.C[j], m.C[j + 1], m.C[j + 2]); }
        I.push(nov[a]);
      }
    }
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.Float32BufferAttribute(P, 3));
    g.setAttribute("normal", new THREE.Float32BufferAttribute(N, 3));
    if (C) g.setAttribute("color", new THREE.Float32BufferAttribute(C, 3));
    g.setIndex(I);
    return g;
  }
  const barva = (m, c) => { _c.set(c); const C = new Array(m.P.length); for (let i = 0; i < C.length; i += 3) { C[i] = _c.r; C[i + 1] = _c.g; C[i + 2] = _c.b; } return { ...m, C }; };
  // Natančen rez mreže po ploskvi g = 0: noter (g < 0), zunaj in rob (pari oglišč na rezu).
  function prerezi(m, g) {
    const { P, N, I } = m, n0 = P.length / 3, G = new Float64Array(n0).fill(NaN), noter = [], zunaj = [], rob = [], E = new Map();
    for (const i of I) if (G[i] !== G[i]) G[i] = g(P[i * 3], P[i * 3 + 1], P[i * 3 + 2]);
    const sece = (a, b) => {
      const kl = a < b ? a * 4194304 + b : b * 4194304 + a; let c = E.get(kl);
      if (c !== undefined) return c;
      let t0 = 0, t1 = 1, g0 = G[a], g1 = G[b], t = 0;
      for (let k = 0; k < 3; k++) { t = t0 + (t1 - t0) * g0 / (g0 - g1); const gt = g(P[a * 3] + (P[b * 3] - P[a * 3]) * t, P[a * 3 + 1] + (P[b * 3 + 1] - P[a * 3 + 1]) * t, P[a * 3 + 2] + (P[b * 3 + 2] - P[a * 3 + 2]) * t); if (Math.abs(gt) < 1e-7) break; if (gt < 0 === g0 < 0) { t0 = t; g0 = gt; } else { t1 = t; g1 = gt; } }
      c = P.length / 3; E.set(kl, c);
      for (let k = 0; k < 3; k++) { P.push(P[a * 3 + k] + (P[b * 3 + k] - P[a * 3 + k]) * t); N.push(N[a * 3 + k] + (N[b * 3 + k] - N[a * 3 + k]) * t); if (m.C) m.C.push(m.C[a * 3 + k] + (m.C[b * 3 + k] - m.C[a * 3 + k]) * t); }
      return c;
    };
    for (let i = 0; i < I.length; i += 3) {
      const T = [I[i], I[i + 1], I[i + 2]], s = T.map((a) => G[a] < 0), n = s[0] + s[1] + s[2];
      if (n === 3) noter.push(...T); else if (n === 0) zunaj.push(...T);
      else {
        const j = s.indexOf(n === 1), a = T[j], b = T[(j + 1) % 3], c = T[(j + 2) % 3], d = sece(a, b), e = sece(c, a); // a je sam na svoji strani
        (n === 1 ? noter : zunaj).push(a, d, e);
        (n === 1 ? zunaj : noter).push(d, b, c, d, c, e);
        rob.push(n === 1 ? [d, e] : [e, d]);
      }
    }
    return { noter: { ...m, I: noter }, zunaj: { ...m, I: zunaj }, rob };
  }
  const obdrzi = (m, ...pogoji) => pogoji.reduce((a, g) => prerezi(a, g).noter, m);
  // Krpa P(u, v), u, v ∈ [0, 1]; normala = ∂u × ∂v.
  function krpa(f, nu, nv) {
    const m = mreza(), p = v3(), a = v3(), b = v3(), e = 1e-3;
    for (let i = 0; i <= nu; i++) for (let j = 0; j <= nv; j++) {
      const u = i / nu, v = j / nv, u1 = u > 0.5 ? -e : e, v1 = v > 0.5 ? -e : e;
      f(u, v, p); f(u + u1, v, a); f(u, v + v1, b);
      if (a.distanceToSquared(p) < 1e-14) { f(u + u1, v + v1, a); a.sub(b); } else a.sub(p); // tečaj krpe
      b.sub(p); a.cross(b).multiplyScalar(Math.sign(u1 * v1)).normalize();
      m.P.push(p.x, p.y, p.z); m.N.push(a.x, a.y, a.z);
    }
    for (let i = 0; i < nu; i++) for (let j = 0; j < nv; j++) { const a = i * (nv + 1) + j, b = a + nv + 1; m.I.push(a, b, b + 1, a, b + 1, a + 1); }
    return m;
  }
  // Obrne krpo, da gleda v smer d.
  function usmeri(m, d) {
    if (m.N[0] * d.x + m.N[1] * d.y + m.N[2] * d.z >= 0) return m;
    const I = m.I.slice(); for (let i = 0; i < I.length; i += 3) { const t = I[i]; I[i] = I[i + 1]; I[i + 1] = t; }
    return { ...m, N: m.N.map((x) => -x), I };
  }
  const ravna = (x0, x1, y0, y1, h, z = 0) => krpa((u, v, p) => p.set(x0 + (x1 - x0) * u, y0 + (y1 - y0) * v, z), Math.ceil((x1 - x0) / h), Math.ceil((y1 - y0) / h));
  // Ploskev prereza po plasteh: meje = [[f, barva], …] od zunaj navznoter; zadnja meja je notranjost (vrne se posebej).
  function plasti(m, f, meje) {
    const out = []; let ost = m;
    for (const [d, c] of meje) { const r = prerezi(ost, (x, y, z) => f(x, y, z) + d); if (c != null) out.push(barva(r.zunaj, c)); ost = r.noter; }
    return [out, ost];
  }
  // Notranjost prereza se pod ravnino z = 0 usloči v plitvo kotanjo globine D(x, y) (relief citoplazme).
  function vglobi(m, D) {
    const r = { ...m, P: m.P.slice(), N: m.N.slice() }, e = 2e-3, raba = new Set(m.I);
    for (const i of raba) {
      const x = r.P[i * 3], y = r.P[i * 3 + 1], d = D(x, y), gx = (D(x + e, y) - D(x - e, y)) / (2 * e), gy = (D(x, y + e) - D(x, y - e)) / (2 * e), l = Math.hypot(gx, gy, 1);
      r.P[i * 3 + 2] -= d; r.N[i * 3] = gx / l; r.N[i * 3 + 1] = gy / l; r.N[i * 3 + 2] = 1 / l;
    }
    return r;
  }
  // ---------- polje: telo(x, y, z) in veje (lomljenke s polmeri), gladko zlite; mreža ploskve f = 0 ----------
  // veje: [{ T: [Vector3 …], R: [polmer …], k: gladkost stika, d: drevo }]
  function polje(telo, veje, kos, ROB = 0.05) {
    const celice = new Map(), kl = (i, j, k) => i + 64 + 128 * (j + 64 + 128 * (k + 64)), SEG = new Float64Array(10 * veje.reduce((a, w) => a + w.T.length - 1, 0)); let nS = 0;
    veje.forEach((w, v) => {
      for (let i = 0; i < w.T.length - 1; i++) {
        const a = w.T[i], b = w.T[i + 1], s = nS, dx = b.x - a.x, dy = b.y - a.y, dz = b.z - a.z; nS += 10; // izhodišče, smer, 1/dolžina², polmer, sprememba polmera, veja
        SEG.set([a.x, a.y, a.z, dx, dy, dz, 1 / (dx * dx + dy * dy + dz * dz || 1e-12), w.R[i], w.R[i + 1] - w.R[i], v], s);
        const e = Math.max(w.R[i], w.R[i + 1]) + Math.max(w.k, ROB * 0.5), od = (u, d) => Math.floor((Math.min(u, u + d) - e) / kos), po = (u, d) => Math.floor((Math.max(u, u + d) + e) / kos);
        for (let x = od(a.x, dx); x <= po(a.x, dx); x++) for (let y = od(a.y, dy); y <= po(a.y, dy); y++) for (let z = od(a.z, dz); z <= po(a.z, dz); z++) { const c = kl(x, y, z), l = celice.get(c); if (l) l.push(s); else celice.set(c, [s]); }
      }
    });
    const razd = (s, x, y, z) => { const px = x - SEG[s], py = y - SEG[s + 1], pz = z - SEG[s + 2], dx = SEG[s + 3], dy = SEG[s + 4], dz = SEG[s + 5]; let t = (px * dx + py * dy + pz * dz) * SEG[s + 6]; t = t < 0 ? 0 : t > 1 ? 1 : t; const a = px - dx * t, b = py - dy * t, c = pz - dz * t; return Math.sqrt(a * a + b * b + c * c) - SEG[s + 7] - SEG[s + 8] * t; }, K = Float64Array.from(veje, (w) => w.k);
    const oceni = (S, x, y, z) => {
      let d = telo ? telo(x, y, z) : ROB;
      if (S) for (let i = 0; i < S.length;) { const v = SEG[S[i] + 9], k = K[v]; let m = 1e3; for (; i < S.length && SEG[S[i] + 9] === v; i++) { const e = razd(S[i], x, y, z); if (e < m) m = e; } const h = k - Math.abs(d - m); if (m < d) d = m; if (h > 0) d -= h * h * 0.25 / k; }
      return d;
    };
    const seznam = (x, y, z) => celice.get(kl(Math.floor(x / kos), Math.floor(y / kos), Math.floor(z / kos)));
    const f = (x, y, z) => oceni(seznam(x, y, z), x, y, z);
    f.veja = (x, y, z) => { let n = -1, m = 1e3; for (const s of seznam(x, y, z) || []) { const d = razd(s, x, y, z); if (d < m) { m = d; n = SEG[s + 9]; } } return n; };
    // surface nets po kosih; [okvir telesa] doda kose, kjer ni vej
    f.mreza = (h, okvir = null) => {
      const n = 2 * Math.max(1, Math.round(kos / h / 2)), m2 = n / 2, sr = new Float64Array(8), H = kos / n, kosi = new Set(celice.keys()), M = n + 1, F = new Float32Array(M * M * M), Ogl = new Map(), P = [], N = [], I = [], Q = [];
      if (okvir) for (let i = Math.floor(okvir[0] / kos); i <= okvir[1] / kos; i++) for (let j = Math.floor(okvir[2] / kos); j <= okvir[3] / kos; j++) for (let k = Math.floor(okvir[4] / kos); k <= okvir[5] / kos; k++) kosi.add(kl(i, j, k));
      const W = 640, WW = W * W, kc = (i, j, k) => i + 320 + W * (j + 320 + W * (k + 320)), G = [0, 0, 0], diag = kos * 0.87 * 1.15;
      const grad = (S, x, y, z) => { const e = H * 0.35, a = oceni(S, x + e, y - e, z - e), b = oceni(S, x - e, y - e, z + e), c = oceni(S, x - e, y + e, z - e), d = oceni(S, x + e, y + e, z + e); G[0] = (a - b - c + d) / (4 * e); G[1] = (-a - b + c + d) / (4 * e); G[2] = (-a + b - c + d) / (4 * e); };
      for (const c of kosi) {
        const bi = (c & 127) - 64, bj = ((c >> 7) & 127) - 64, bk = (c >> 14) - 64, S = celice.get(c), X = bi * kos, Y = bj * kos, Z = bk * kos;
        if (Math.abs(oceni(S, X + kos / 2, Y + kos / 2, Z + kos / 2)) > diag) continue;
        // osmine kosa, skozi katere ploskev ne gre, dobijo eno samo vrednost (predznak); ostale se izračunajo v vseh točkah
        let neg = 0; F.fill(NaN);
        for (let r = 0; r < 8; r++) {
          const i0 = (r & 1) * m2, j0 = ((r >> 1) & 1) * m2, k0 = (r >> 2) * m2, c1 = oceni(S, X + (i0 + m2 / 2) * H, Y + (j0 + m2 / 2) * H, Z + (k0 + m2 / 2) * H); sr[r] = Math.abs(c1) > diag / 2 ? c1 : NaN; if (sr[r] === c1) continue;
          for (let i = i0; i <= i0 + m2; i++) for (let j = j0; j <= j0 + m2; j++) for (let k = k0; k <= k0 + m2; k++) { const a = (i * M + j) * M + k; if (F[a] !== F[a]) F[a] = oceni(S, X + i * H, Y + j * H, Z + k * H); }
        }
        for (let i = 0, a = 0; i < M; i++) for (let j = 0; j < M; j++) for (let k = 0; k < M; k++, a++) { if (F[a] !== F[a]) F[a] = sr[(i > m2 ? 1 : 0) + (j > m2 ? 2 : 0) + (k > m2 ? 4 : 0)] || 1; if (F[a] < 0) neg++; }
        if (!neg || neg === F.length) continue;
        const id = (i, j, k) => (i * M + j) * M + k;
        for (let i = 0; i < n; i++) for (let j = 0; j < n; j++) for (let k = 0; k < n; k++) {
          const f0 = F[id(i, j, k)], a = f0 < 0; let sx = 0, sy = 0, sz = 0, m = 0, gx = 0, gy = 0, gz = 0;
          for (let r = 0; r < 12; r++) { // robovi celice
            const os = r >> 2, u = r & 1, w = (r >> 1) & 1, A = os === 0 ? [0, u, w] : os === 1 ? [u, 0, w] : [u, w, 0];
            const p0 = F[id(i + A[0], j + A[1], k + A[2])], p1 = F[id(i + A[0] + (os === 0), j + A[1] + (os === 1), k + A[2] + (os === 2))];
            if (os === 0) gx += p1 - p0; else if (os === 1) gy += p1 - p0; else gz += p1 - p0;
            if (p0 < 0 === p1 < 0) continue;
            const t = p0 / (p0 - p1); sx += A[0] + (os === 0 ? t : 0); sy += A[1] + (os === 1 ? t : 0); sz += A[2] + (os === 2 ? t : 0); m++;
          }
          const g0 = kc(bi * n + i, bj * n + j, bk * n + k);
          if (m) {
            let x = X + (i + sx / m) * H, y = Y + (j + sy / m) * H, z = Z + (k + sz / m) * H;
            gx /= 4 * H; gy /= 4 * H; gz /= 4 * H; const l = gx * gx + gy * gy + gz * gz, d = l > 0.05 ? omeji(oceni(S, x, y, z) / l, -H * 0.5, H * 0.5) : 0; // Newton z odvodom iz mreže
            x -= gx * d; y -= gy * d; z -= gz * d; grad(S, x, y, z); const L = Math.hypot(...G) || 1;
            Ogl.set(g0, P.length / 3); P.push(x, y, z); N.push(G[0] / L, G[1] / L, G[2] / L);
          }
          if (a !== F[id(i + 1, j, k)] < 0) { if (a) Q.push(g0 - W - WW, g0 - WW, g0, g0 - W); else Q.push(g0 - W, g0, g0 - WW, g0 - W - WW); }
          if (a !== F[id(i, j + 1, k)] < 0) { if (a) Q.push(g0 - 1, g0, g0 - WW, g0 - 1 - WW); else Q.push(g0 - 1 - WW, g0 - WW, g0, g0 - 1); }
          if (a !== F[id(i, j, k + 1)] < 0) { if (a) Q.push(g0 - 1 - W, g0 - W, g0, g0 - 1); else Q.push(g0 - 1, g0, g0 - W, g0 - 1 - W); }
        }
      }
      for (let i = 0; i < Q.length; i += 4) { const a = Ogl.get(Q[i]), b = Ogl.get(Q[i + 1]), c = Ogl.get(Q[i + 2]), d = Ogl.get(Q[i + 3]); if (a === undefined || b === undefined || c === undefined || d === undefined) continue; I.push(a, b, c, a, c, d); }
      return mreza(P, N, I);
    };
    return f;
  }
  const _g = v3();
  function gradient(f, p, e = 1.5e-3) { return _g.set(f(p.x + e, p.y, p.z) - f(p.x - e, p.y, p.z), f(p.x, p.y + e, p.z) - f(p.x, p.y - e, p.z), f(p.x, p.y, p.z + e) - f(p.x, p.y, p.z - e)).multiplyScalar(0.5 / e); }
  function naNivo(f, p, nivo, n = 3) { for (let i = 0; i < n; i++) { gradient(f, p); const l = _g.lengthSq(); if (l < 0.05) break; p.addScaledVector(_g, -(f(p.x, p.y, p.z) - nivo) / l); } return p; }
  // ---------- krivulja z dolžino in stalnim ogrodjem ----------
  function pot(tocke, n = 240) {
    const kr = new THREE.CatmullRomCurve3(tocke, false, "centripetal"); kr.arcLengthDivisions = Math.max(60, n);
    const Pt = kr.getSpacedPoints(n), L = kr.getLength(), T = Pt.map((_, i) => Pt[Math.min(n, i + 1)].clone().sub(Pt[Math.max(0, i - 1)]).normalize()), N = [v3(0, 0, 1).addScaledVector(T[0], -T[0].z).normalize()];
    if (N[0].lengthSq() < 0.5) N[0].set(1, 0, 0);
    for (let i = 1; i <= n; i++) N.push(N[i - 1].clone().addScaledVector(T[i], -N[i - 1].dot(T[i])).normalize());
    const at = (s) => { const x = omeji(s / L, 0, 1) * n, i = Math.min(n - 1, Math.floor(x)), t = x - i, d = s < 0 ? s : s > L ? s - L : 0, r = { P: Pt[i].clone().lerp(Pt[i + 1], t), T: T[i].clone().lerp(T[i + 1], t).normalize(), N: N[i].clone().lerp(N[i + 1], t).normalize() }; if (d) r.P.addScaledVector(r.T, d); r.B = r.T.clone().cross(r.N); return r; };
    // točka ob krivulji: kot fi od smeri N (proti +z) proti B, oddaljenost r
    const ob = (s, fi, r) => { const a = at(s); return a.P.addScaledVector(a.N, Math.cos(fi) * r).addScaledVector(a.B, Math.sin(fi) * r); };
    return { L, at, ob };
  }
  // Cev vzdolž poti: polmer r(s, fi) za s ∈ [s0, s1], fi ∈ [f0, f1]; noter = gleda proti osi.
  function cev(pt, s0, s1, r, ns, nf, f0 = 0, f1 = Math.PI * 2, noter = false) {
    const m = mreza(), e = (s1 - s0) * 1e-3;
    for (let i = 0; i <= ns; i++) {
      const s = s0 + (s1 - s0) * i / ns, a = pt.at(s);
      for (let j = 0; j <= nf; j++) {
        const fi = f0 + (f1 - f0) * j / nf, c = Math.cos(fi), z = Math.sin(fi), R = r(s, fi), ds = (r(Math.min(s1, s + e), fi) - r(Math.max(s0, s - e), fi)) / (Math.min(s1, s + e) - Math.max(s0, s - e)), df = (r(s, fi + 1e-3) - r(s, fi - 1e-3)) / 2e-3 / (R || 1);
        const n = a.N.clone().multiplyScalar(c + df * z).addScaledVector(a.B, z - df * c).addScaledVector(a.T, -ds).normalize().multiplyScalar(noter ? -1 : 1);
        m.P.push(a.P.x + (a.N.x * c + a.B.x * z) * R, a.P.y + (a.N.y * c + a.B.y * z) * R, a.P.z + (a.N.z * c + a.B.z * z) * R); m.N.push(n.x, n.y, n.z);
      }
    }
    for (let i = 0; i < ns; i++) for (let j = 0; j < nf; j++) { const a = i * (nf + 1) + j, b = a + nf + 1; if (noter) m.I.push(a, b, b + 1, a, b + 1, a + 1); else m.I.push(a, b + 1, b, a, a + 1, b + 1); }
    return m;
  }
  const dodaj = (kam, m, material) => { const x = new THREE.Mesh(m.isBufferGeometry ? m : geo(m), material); kam.add(x); return x; };
  function primerki(kam, g, material, M, svetlost = 0.2) { // primerki po matrikah, rahlo različno svetli
    const x = new THREE.InstancedMesh(g, material, M.length);
    M.forEach((a, i) => { x.setMatrixAt(i, a); const k = 1 - svetlost / 2 + svetlost * rnd(); x.setColorAt(i, _c.setRGB(k, k, k)); });
    kam.add(x);
    return x;
  }
  const lega = (p, qt = null, s = 1) => { o.position.copy(p); if (qt) o.quaternion.copy(qt); else o.quaternion.identity(); if (s.isVector3) o.scale.copy(s); else o.scale.setScalar(s); o.updateMatrix(); return o.matrix.clone(); };
  const zasuk = (x, y) => new THREE.Quaternion().setFromRotationMatrix(new THREE.Matrix4().makeBasis(x, y, x.clone().cross(y))); // os x in y primerka (pravokotni, enotski)
  const zas = (os, kot) => new THREE.Quaternion().setFromAxisAngle(os, kot);
  const Z = v3(0, 0, 1);
  // deli po pogledih: isti id sme biti v več pogledih, vsakič s svojimi mrežami in točko
  const POGLEDI = { prerez: [], cela: [], mielin: [], sinapsa: [] };
  function del(id, ime, opis, barvaDela, meshes, tocka, kje, dodatno = {}) {
    for (const m of meshes) m.userData.del = id;
    for (const p of kje) POGLEDI[p].push({ id, ime, opis, barva: barvaDela, meshes, tocka: (tocka.toArray ? tocka.toArray() : tocka).map((x) => Math.round(x * 1e4) / 1e4), ...dodatno });
  }
  // oglišče mreže z največjo oceno (točka dela zanesljivo leži na delu)
  function vrh(mesh, ocena) {
    const p = mesh.geometry.attributes.position, a = v3(), M = new THREE.Matrix4(), n = mesh.isInstancedMesh ? mesh.count : 1; let best = null, m = -Infinity;
    for (let k = 0; k < n; k++) { if (mesh.isInstancedMesh) mesh.getMatrixAt(k, M); for (let i = 0; i < p.count; i++) { a.fromBufferAttribute(p, i); if (mesh.isInstancedMesh) a.applyMatrix4(M); const s = ocena(a); if (s > m) { m = s; best = a.clone(); } } }
    return best;
  }
  const blizu = (x, y, z) => { const c = v3(x, y, z); return (p) => -p.distanceTo(c); };

  // =====================================================================================================================
  // CEL NEVRON (1 enota = 120 µm)
  // =====================================================================================================================
  const glavni = new THREE.Group(), pokrov = new THREE.Group(), odprto = new THREE.Group(); // pokrov: samo »Cel nevron«, odprto: samo »Prerez«
  glavni.add(pokrov, odprto); group.add(glavni);
  const NEV = "#8793e6", CIT = "#4b3f93", MISICA = "#96392f", TUJ = "#27b99a", ZAV = "#e0645c";
  const S = v3(-0.36, 0.34, 0), RS = [0.235, 0.2, 0.17], DM = 0.009; // telo 56 × 48 × 41 µm; DM: debelina membrane v prerezu (povečana)
  const elips = (x, y, z) => { const a = (x - S.x) / RS[0], b = (y - S.y) / RS[1], c = (z - S.z) / RS[2], k = Math.sqrt(a * a + b * b + c * c), l = Math.sqrt((a / RS[0]) ** 2 + (b / RS[1]) ** 2 + (c / RS[2]) ** 2); return l < 1e-6 ? -RS[2] : k * (k - 1) / l; };
  const telo = (x, y, z) => { if ((x - S.x) ** 2 + (y - S.y) ** 2 + z * z > 0.11) return 0.12; const d = elips(x, y, z); return d > 0.1 || d < -0.05 ? d : d + 0.0045 * (Math.sin(x * 17 + 1) + Math.sin(y * 21 + z * 9)) * Math.cos(z * 15 + x * 6); };

  // ---------- pot aksona: prvih 0,6 naravnost (grič in začetni odsek), nato v loku do mišice ----------
  const dA = v3(0.97, -0.243, 0).normalize(), nA = v3(-dA.y, dA.x, 0);
  const naOsi = (s) => S.clone().addScaledVector(dA, s);
  const GRIC = [0.2, 0.33], ZAC = 0.6, REZ_A = 0.5; // grič, konec začetnega odseka (32 µm), do kod sega prerez
  const aks = pot([naOsi(0), naOsi(0.2), naOsi(0.4), naOsi(ZAC), v3(0.47, 0.15, 0.02), v3(0.73, 0.055, 0.05), v3(0.85, -0.13, 0.07), v3(0.79, -0.32, 0.08), v3(0.57, -0.43, 0.08), v3(0.3, -0.455, 0.08), v3(0.12, -0.46, 0.07)], 320);
  const RAZMIK = 0.022, N_OD = 3, ODS = (aks.L - 0.03 - ZAC - (N_OD - 1) * RAZMIK) / N_OD; // odseki mielina; zažemek je v tem pogledu razširjen
  const odseki = Array.from({ length: N_OD }, (_, i) => { const a = ZAC + i * (ODS + RAZMIK); return [a, a + ODS]; });
  const zazemki = odseki.map(([, b]) => b + RAZMIK / 2); // med odseki; zadnji je tam, kjer se mielin konča
  const RA = 0.031, RN = 0.019, RF = 0.05; // akson 7,4 µm, zožen v zažemku, vlakno z mielinom 12 µm (razmerje 0,62)
  const robOdseka = (s) => { let e = -1; for (const [a, b] of odseki) if (s >= a && s <= b) e = Math.min(s - a, b - s); return e; };
  const rAks = (s) => { const e = robOdseka(s); return s < ZAC + 0.02 ? 0.022 : RN + (RA - RN) * gladko(0.004, 0.06, e); };

  // ---------- mišični vlakni ----------
  const MIS = [{ y: -0.74, z: 0, R: 0.18, x0: -0.52, x1: 0.52 }, { y: -0.7, z: -0.38, R: 0.165, x0: -0.5, x1: 0.48 }];
  const rMis = (i, x) => MIS[i].R * (1 + 0.025 * Math.sin(x * 7 + i * 2) + 0.012 * Math.sin(x * 17));
  const naMisici = (i, x, fi, h) => v3(x, MIS[i].y + Math.sin(fi) * (rMis(i, x) + h), MIS[i].z + Math.cos(fi) * (rMis(i, x) + h));
  const doMisice = (p) => Math.min(...MIS.map((m, i) => Math.max(Math.hypot(p.y - m.y, p.z - m.z) - rMis(i, p.x), Math.abs(p.x) - 0.52)));

  // privzeti pogled (kamera pregledovalnika): v njem dendriti ne segajo pred mišico, njihovi konci pa ne pred druge veje
  const KAMERE = [[v3(-0.94, 0.81, 3.37), v3()], [v3(-1.11, 1.05, 3.96), v3(0, 0.1, 0)]].map(([C, cilj]) => { const n = C.clone().sub(cilj), D = n.length(), u = v3(0, 1, 0).cross(n.normalize()).normalize(); return { C, n, D, u, w: n.clone().cross(u) }; }); // računalnik, telefon
  const naZaslon = (p, { C, n, D, u, w } = KAMERE[0]) => { const q = p.clone().sub(C), k = -D / q.dot(n); return v3(q.dot(u) * k, q.dot(w) * k, 0); };
  const obrisM = new Map(), OBR = 0.04; // zgornji rob mišice na zaslonu po stolpcih
  MIS.forEach((m, i) => { for (let x = m.x0 - 0.05; x < m.x1 + 0.06; x += 0.01) for (let f = 0; f < 6.28; f += 0.2) { const q = naZaslon(naMisici(i, x, f, 0)), k = Math.floor(q.x / OBR); obrisM.set(k, Math.max(obrisM.get(k) ?? -9, q.y)); } });
  const nadMisico = (p) => { const q = naZaslon(p), k = Math.floor(q.x / OBR); return q.y - Math.max(...[-2, -1, 0, 1, 2].map((d) => obrisM.get(k + d) ?? -9)); };

  // ---------- dendriti: 11 dreves; vsaka vejitev po Rallu, brez križanja z drugimi vejami, aksonom in mišico ----------
  // [kot v ravnini, smer z, polmer debla, dolžina, spredaj (samo cel nevron)]
  const DREVESA = [[131, 0.02, 0.036, 0.8, 0], [84, -0.03, 0.035, 0.82, 0], [42, 0.03, 0.034, 1.05, 0], [178, 0, 0.037, 0.85, 0], [222, 0.02, 0.036, 0.85, 0], [270, -0.02, 0.033, 0.55, 0], [311, 0.02, 0.03, 0.55, 0],
    [205, -2.4, 0.032, 0.85, 0], [30, -0.9, 0.031, 0.85, 0], [100, 0.95, 0.03, 0.8, 1], [235, 1, 0.03, 0.8, 1]];
  const veje = [], RMIN = hi ? 0.0078 : 0.013, DOL = hi ? [0.2, 0.19, 0.17, 0.15] : [0.2, 0.22, 0.24], aksT = Array.from({ length: 70 }, (_, i) => aks.at(0.22 + (aks.L - 0.22) * i / 69).P);
  const vPrerezu = (x, y) => { const a = (x - S.x) / 0.305, b = (y - S.y) / 0.27, k = Math.hypot(a, b), l = Math.hypot(a / 0.305, b / 0.27); return l < 1e-6 ? -0.27 : k * (k - 1) / l; };
  const _d = v3(), _e = v3();
  // krog okoli veje: hiter izločilni pogoj, preden merimo razdaljo do njenih odsekov
  const obseg = (T, R) => { const c = T[0].clone().add(T[T.length - 1]).multiplyScalar(0.5); return { c, r: Math.max(...T.map((p, i) => p.distanceTo(c) + R[i])) }; };
  const dalecOd = (o, p, d) => p.distanceToSquared(o.c) > (o.r + d) ** 2;
  function razdaljaVeje(w, p) { let m = 9; for (let i = 0; i < w.T.length - 1; i++) { const a = w.T[i], b = w.T[i + 1]; _d.subVectors(b, a); const t = omeji(_e.subVectors(p, a).dot(_d) / _d.lengthSq(), 0, 1); m = Math.min(m, _e.copy(a).addScaledVector(_d, t).distanceTo(p) - w.R[i] - (w.R[i + 1] - w.R[i]) * t); } return m; }
  const doVeje2 = (w, q, c) => { const Q = w.Q[c]; let m = 9; for (let i = 1; i < Q.length; i++) { const a = Q[i - 1], b = Q[i]; _d.subVectors(b, a); const t = omeji(_e.subVectors(q, a).dot(_d) / (_d.lengthSq() || 1), 0, 1); m = Math.min(m, _e.copy(a).addScaledVector(_d, t).distanceTo(q) - w.R[i]); } return m; };
  const prednik = (e, w) => { for (; w; w = w.stars) if (w === e) return true; return false; };
  const KONEC_PROST = 0.022; // toliko je konec dendrita na zaslonu oddaljen od drugih vej
  const prost = (e, w, c, n) => dalecOd(e.O2[c], w.Q[c][n], w.R[n] + KONEC_PROST) || doVeje2(e, w.Q[c][n], c) > w.R[n] + KONEC_PROST; // konec veje w je na zaslonu stran od veje e
  const konciProsti = (w) => { const n = w.T.length - 1; return veje.every((e) => prednik(e, w.stars) || KAMERE.every((_, c) => prost(e, w, c, n) && prost(w, e, c, n))); };
  const vrsta = [];
  function raste(p0, smer, r0, stopnja, drevo, dol, stars) {
    const [kot, , , , spredaj] = DREVESA[drevo], L = DOL[stopnja] * (stopnja ? dol : Math.max(dol, 0.9)) * (0.85 + 0.3 * rnd()), n = 5, r1 = r0 * (stopnja ? 0.88 : 0.84);
    for (let poskus = 0; poskus < 140; poskus++) {
      const T = [p0.clone()], R = [r0], d = smer.clone().add(nakljucna(0.1 + poskus * 0.008)).normalize(), zavoj = nakljucna(stopnja ? 0.17 : 0.06); zavoj.z *= 0.6;
      let dobra = true;
      for (let i = 1; i <= n && dobra; i++) {
        d.add(zavoj).addScaledVector(T[i - 1].clone().sub(S).normalize(), 0.07).normalize();
        const p = T[i - 1].clone().addScaledVector(d, L / n), r = r0 + (r1 - r0) * i / n;
        T.push(p); R.push(Math.max(RMIN, r));
        if (p.length() > 0.985 - r || Math.abs(p.z) > 0.62) dobra = false;
        else if (nadMisico(p) < 0.06 + r) dobra = false;
        else if (!stopnja) continue;
        else if (drevo < 7 && Math.abs(Math.atan2(Math.sin(Math.atan2(p.y - S.y, p.x - S.x) - kot * Math.PI / 180), Math.cos(Math.atan2(p.y - S.y, p.x - S.x) - kot * Math.PI / 180))) > 0.42) dobra = false; // vsako drevo v svojem krožnem izseku
        else if (doMisice(p) < 0.12 + r || aksT.some((a) => a.distanceTo(p) < RF + r + 0.018) || elips(p.x, p.y, p.z) < 0.05 + r) dobra = false;
        else if (!spredaj && stopnja && p.z > -r && vPrerezu(p.x, p.y) < 0.03) dobra = false;
        else for (const w of veje) if (w !== stars && !(w.stars === stars && i < 3) && !dalecOd(w.O, p, r + 0.014) && razdaljaVeje(w, p) < r + 0.014) { dobra = false; break; }
      }
      if (!dobra) continue;
      const w = { T, Q: KAMERE.map((c) => T.map((p) => naZaslon(p, c))), R, k: stopnja ? r0 * 0.9 : 0.07, d: drevo, stopnja, stars, r0, r1, otroci: [] };
      w.O = obseg(T, R); w.O2 = w.Q.map((Q) => obseg(Q, R));
      if (stopnja && !konciProsti(w)) continue;
      veje.push(w); stars?.otroci.push(w);
      if (stopnja < (hi ? 3 : 2)) {
        const os = d.clone().cross(nakljucna().addScaledVector(Z, 1.6)).normalize(), vz = d.clone().cross(os).normalize(), delez = 0.42 + 0.16 * rnd(), razpon = 0.42 + 0.22 * rnd();
        const konec = T[n].clone().addScaledVector(d, -r1 * 0.3);
        for (const [sg, x] of [[1, delez], [-1, 1 - delez]]) vrsta.push([konec, d.clone().multiplyScalar(Math.cos(razpon)).addScaledVector(vz, sg * Math.sin(razpon)), r1 * Math.pow(x, 2 / 3), stopnja + 1, drevo, dol, w]); // Rall: Σ d^1,5 se ohrani
      }
      return;
    }
  }
  DREVESA.forEach(([kot, z, r, dol], i) => { const a = kot * Math.PI / 180, d = v3(Math.cos(a), Math.sin(a), z).normalize(); raste(S.clone().add(v3(d.x * RS[0], d.y * RS[1], d.z * RS[2]).multiplyScalar(0.72)), d, r, 0, i, dol, null); });
  while (vrsta.length) raste(...vrsta.shift()); // najprej vsa debla, nato vejitve po stopnjah
  const N_DEND = veje.length;
  // aksonski grič in začetni odsek: stožec, ki se zoži v 5,3 µm debel akson
  { const T = [], R = []; for (let i = 0; i <= 16; i++) { const s = 0.13 + (ZAC - 0.13) * i / 16; T.push(naOsi(s)); R.push(0.022 + 0.05 * Math.pow(1 - gladko(0.13, 0.34, s), 1.4)); } veje.push({ T, R, k: 0.06, d: -1 }); }
  const fNev = polje(telo, veje, hi ? 0.035 : 0.068);

  // ---------- površina, prerezana z ravnino z = 0 v območju telesa, griča in začetnega odseka ----------
  const sA = (x, y) => (x - S.x) * dA.x + (y - S.y) * dA.y, nOd = (x, y) => Math.abs((x - S.x) * nA.x + (y - S.y) * nA.y);
  const hodnik = (x, y) => Math.max(nOd(x, y) - 0.09, sA(x, y) - REZ_A, -sA(x, y)), fRez = (x, y) => Math.min(vPrerezu(x, y), hodnik(x, y));
  const cela = fNev.mreza(hi ? 0.00875 : 0.017, [S.x - 0.3, S.x + 0.3, S.y - 0.27, S.y + 0.27, -0.24, 0.24]);
  const jeSpredaj = (x, y, z) => { const n = fNev.veja(x, y, z); return n >= 0 && n < N_DEND && DREVESA[veje[n].d][4] === 1; };
  const loci = (m, pogoj) => { const a = [], b = [], Z0 = new Int8Array(m.P.length / 3); for (let i = 0; i < m.I.length; i += 3) { const j = m.I[i], k = j * 3; if (!Z0[j]) Z0[j] = pogoj(m.P[k], m.P[k + 1], m.P[k + 2]) ? 1 : 2; (Z0[j] === 1 ? a : b).push(j, m.I[i + 1], m.I[i + 2]); } return [{ ...m, I: a }, { ...m, I: b }]; };
  const [dalec, blizuT] = loci(cela, (x, y, z) => (x - S.x) ** 2 + (y - S.y) ** 2 + z * z > 0.35 ** 2 && !(sA(x, y) > 0 && nOd(x, y) < 0.13 && Math.abs(z) < 0.13)), [dalecS, dalecZ] = loci(dalec, jeSpredaj); // daleč od telesa ni kaj rezati
  const [zadaj, spredaj] = (() => { const a = prerezi(blizuT, (x, y, z) => z), b = prerezi(a.zunaj, (x, y) => fRez(x, y)); return [a.noter, { pokrov: b.noter, ostalo: b.zunaj }]; })();
  const [vejeSpredaj, ostalo] = loci(spredaj.ostalo, jeSpredaj);
  const nevMat = {}; for (const id of ["telo", "dend", "gric", "zac"]) nevMat[id] = mat(NEV);
  // vsak kos površine razreže na telo, dendrite, grič in začetni odsek
  function razdeli(kam, dalecDend, ...kosi) {
    const r = { telo: [], dend: [dalecDend], gric: [], zac: [] };
    for (const m of kosi) {
      const a = prerezi(m, (x, y, z) => Math.max(nOd(x, y) - 0.095, GRIC[0] - sA(x, y), Math.abs(z) - 0.095)), b = prerezi(a.noter, (x, y) => sA(x, y) - GRIC[1]), c = prerezi(a.zunaj, (x, y, z) => elips(x, y, z) - 0.04);
      r.gric.push(b.noter); r.zac.push(b.zunaj); r.telo.push(c.noter); r.dend.push(c.zunaj);
    }
    const out = {};
    for (const k in r) if (r[k].some((m) => m.I.length)) out[k] = dodaj(kam, geo(r[k]), nevMat[k]);
    return out;
  }
  const zun = razdeli(glavni, dalecZ, zadaj, ostalo), pok = razdeli(pokrov, dalecS, spredaj.pokrov, vejeSpredaj);

  // ---------- ploskve prereza ----------
  const LIPID = [[0.0022, "#5b3fb0"], [0.0068, "#ded6ff"], [DM, "#5b3fb0"]], H = hi ? 0.0095 : 0.018;
  const fXY = (x, y, z = 0) => fNev(x, y, z);
  const ravnina = obdrzi(ravna(S.x - 0.33, S.x + 0.52, S.y - 0.3, S.y + 0.3, H), (x, y) => fRez(x, y), (x, y) => fXY(x, y));
  const [obroba, notri] = plasti(ravnina, (x, y) => fXY(x, y), LIPID);
  const DMAX = 0.055, globina = (x, y) => { const a = Math.max(0, zlij(-fXY(x, y) - DM, -zlij(vPrerezu(x, y), hodnik(x, y), 0.08), 0.02)); return DMAX * (1 - Math.exp(-0.95 * a / DMAX)); };
  // stene na robu prereza: dendriti so prerezani počez
  const stena = [];
  {
    const kr = krpa((u, v, p) => { const a = -2 * Math.PI * u; p.set(S.x + 0.305 * Math.cos(a), S.y + 0.27 * Math.sin(a), 0.1 * v); }, hi ? 190 : 100, hi ? 12 : 7); // gleda proti sredini celice
    const [k1] = loci(obdrzi(kr, (x, y, z) => fXY(x, y, z), (x, y) => 0.001 - Math.max(nOd(x, y) - 0.09, -sA(x, y))), (x, y, z) => !jeSpredaj(x, y, z));
    const kA = krpa((u, v, p) => p.copy(naOsi(REZ_A)).addScaledVector(nA, 0.045 - 0.09 * u).setZ(0.045 * v), q(16), q(8));
    for (const m of [k1, obdrzi(kA, (x, y, z) => fXY(x, y, z))]) { const [a, b] = plasti(m, fXY, LIPID); stena.push(...a, barva(b, CIT)); }
  }
  const rezObroba = dodaj(odprto, geo([...obroba, ...stena]), rezMat());
  const citMat = mat(CIT, { roughness: 0.7, clearcoat: 0.15 });
  const J = v3(S.x - 0.012, S.y + 0.004, 0), RJ = 0.074, RI = 0.0685; // jedro: 17,8 µm
  const citoplazma = dodaj(odprto, vglobi(prerezi(notri, (x, y) => Math.hypot(x - J.x, y - J.y) - RJ * 0.98).zunaj, globina), citMat);

  // ---------- jedro: veliko, okroglo, svetlo, z enim velikim jedrcem ----------
  function kupola(R, noter) { // polkrogla pod ravnino prereza; noter: gleda v jedro
    return krpa((u, v, p) => { const a = (noter ? 1 : -1) * 2 * Math.PI * u, b = v * Math.PI / 2; p.set(J.x + R * Math.cos(b) * Math.cos(a), J.y + R * Math.cos(b) * Math.sin(a), -R * Math.sin(b)); }, q(56), q(16));
  }
  const jedroMat = mat("#8f63e0"), jZun = dodaj(odprto, kupola(RJ, false), jedroMat);
  const nukleoplazma = dodaj(odprto, kupola(RI, true), mat("#cbb4f7", { roughness: 0.65, clearcoat: 0.2 }));
  const obroc = []; // ovojnica v prerezu: dve membrani, vmes prostor; ponekod pora
  for (const [a, b, c] of [[RJ, 0.0722, "#5a2fc0"], [0.0722, 0.0703, "#efe6ff"], [0.0703, RI, "#5a2fc0"]]) obroc.push(barva(krpa((u, v, p) => { const f = -2 * Math.PI * u, r = b + (a - b) * v; p.set(J.x + r * Math.cos(f), J.y + r * Math.sin(f), 0.0004); }, q(72), 1), c));
  const jObroc = dodaj(odprto, geo(obroc.map((m) => usmeri(m, Z))), rezMat());
  const poreM = []; for (let i = 0; i < q(30); i++) { const a = (i / q(30)) * 6.2832; poreM.push(lega(v3(J.x + (RJ + RI) / 2 * Math.cos(a), J.y + (RJ + RI) / 2 * Math.sin(a), 0.0004), zas(Z, a), v3(1, 1, 1))); }
  const pore = primerki(odprto, new THREE.SphereGeometry(1, q(8), q(6)).scale(0.0034, 0.0022, 0.0009), mat("#ffc06a"), poreM);
  const jedrce = dodaj(odprto, (() => { const g = new THREE.IcosahedronGeometry(0.0205, hi ? 4 : 2), p = g.attributes.position, a = v3(); for (let i = 0; i < p.count; i++) { a.fromBufferAttribute(p, i); a.multiplyScalar(1 + 0.07 * V.sum(a.x * 160, a.y * 160, a.z * 160)); p.setXYZ(i, a.x, a.y, a.z); } g.computeVertexNormals(); return g.translate(J.x + 0.014, J.y + 0.008, -0.0235); })(), mat("#3c1688"));
  const NUK = v3(J.x + 0.014, J.y + 0.008, -0.0235);
  const kromK = [];
  for (let i = 0; i < q(17); i++) { // tanke, razrahljane niti kromatina
    const T = []; let p = nakljucna(0.045).add(v3(0, 0, -0.03));
    for (let j = 0; j < 7; j++) { p = p.clone().add(nakljucna(0.017)); const l = p.length(); if (l > RI * 0.9) p.multiplyScalar(RI * 0.9 / l); p.z = Math.min(-0.004, p.z); const w = p.clone().add(J), d = w.distanceTo(NUK); if (d < 0.0255) w.sub(NUK).multiplyScalar(0.0255 / d).add(NUK); w.z = Math.min(-0.003, w.z); T.push(w); }
    kromK.push(new THREE.CatmullRomCurve3(T));
  }
  const kromatin = dodaj(odprto, V.zdruzi(kromK.map((k) => new THREE.TubeGeometry(k, q(26), 0.0011, hi ? 5 : 3))), mat("#6a35cf"));

  // ---------- nevrofilamenti in mikrotubuli: iz dendritov mimo jedra v grič, tam v snopu ----------
  const vlaknaT = [], OK = 0.03, ovire = new Map(); // ovire za zlaganje organelov: krogi [x, y, r] po kvadratih
  const ovira = (e) => { const k = Math.floor(e[0] / OK) * 1000 + Math.floor(e[1] / OK), l = ovire.get(k); if (l) l.push(e); else ovire.set(k, [e]); };
  const prazno = ([x, y, r]) => { const i = Math.floor(x / OK), j = Math.floor(y / OK); for (let a = i - 1; a <= i + 1; a++) for (let b = j - 1; b <= j + 1; b++) for (const e of ovire.get(a * 1000 + b) || []) if ((e[0] - x) ** 2 + (e[1] - y) ** 2 < (r + e[2]) ** 2) return false; return true; };
  const vPrerez = [0, 1, 2, 3, 4, 5, 6].map((i) => ({ a: DREVESA[i][0] * Math.PI / 180, i }));
  const kotA = Math.atan2(dA.y, dA.x), relKot = (a) => Math.atan2(Math.sin(a - kotA), Math.cos(a - kotA));
  const nVl = hi ? 3 : 2;
  for (const st of [1, -1]) vPrerez.filter((d) => Math.sign(relKot(d.a)) === st).sort((a, b) => Math.abs(relKot(b.a)) - Math.abs(relKot(a.a))).forEach((d, vrsta) => {
    for (let j = 0; j < nVl; j++) {
      const w = veje.find((x) => x.d === d.i && x.stopnja === 0); if (!w) continue;
      const r = RJ + 0.02 + 0.021 * vrsta + 0.006 * j, a1 = relKot(d.a), T = [];
      { const pd = pot(w.T, 40); for (const s of [0.13, 0.1, 0.07]) { const c = pd.at(s); T.push(v3(c.P.x - c.T.y * (j - (nVl - 1) / 2) * 0.007, c.P.y + c.T.x * (j - (nVl - 1) / 2) * 0.007, -0.006)); } }
      const a0 = Math.abs(a1) - 0.22, k1 = 0.62 - 0.1 * vrsta, n = 6;
      if (a0 > k1) for (let i = 0; i <= n; i++) { const a = kotA + st * (a0 + (k1 - a0) * i / n); T.push(v3(J.x + Math.cos(a) * r, J.y + Math.sin(a) * r, -0.009)); }
      const odm = st * (0.0022 + 0.0034 * vrsta + 0.0011 * j);
      for (const s of [0.26, 0.3, 0.34, 0.38, 0.42, 0.46, REZ_A + 0.03]) T.push(naOsi(s).addScaledVector(nA, odm * (s < 0.29 ? 1.9 : s < 0.33 ? 1.35 : 1)));
      for (let n = 0; n < 3; n++) for (let i = 1; i < T.length - 1; i++) T[i].multiplyScalar(2).add(T[i - 1]).add(T[i + 1]).multiplyScalar(0.25); // brez ostrih zavojev
      for (const p of T) { const d = v3(p.x - J.x, p.y - J.y, 0), l = d.length(); if (l < RJ + 0.012) p.addScaledVector(d, (RJ + 0.012 - l) / l); }
      for (const p of T) p.z = -omeji(globina(p.x, p.y) * 0.5, 0.002, 0.008); // tik nad dnom prereza
      const G = new THREE.CatmullRomCurve3(T, false, "centripetal").getSpacedPoints(36); // kjer pride preblizu membrane, ga odmaknemo v citoplazmo
      for (const p of G) for (let i = 0; i < 2; i++) { const f = fXY(p.x, p.y) + DM + 0.003; if (f > 0) { const g = gradient(fXY, v3(p.x, p.y, 0)); const l = Math.hypot(g.x, g.y) || 1; p.x -= g.x / l * f; p.y -= g.y / l * f; } }
      const k = new THREE.CatmullRomCurve3(G, false, "centripetal"); vlaknaT.push(k);
      for (const p of k.getSpacedPoints(50)) ovira([p.x, p.y, 0.0035]);
    }
  });
  const nfTelo = V.vlakna(vlaknaT, 0.0015, B.citoskelet, { sij: 0.4, seg: hi ? 60 : 22, rad: hi ? 5 : 3 }); odprto.add(nfTelo);

  const vGricu = (x, y) => sA(x, y) > GRIC[0] - 0.035 && nOd(x, y) < 0.1;
  // ---------- organeli v citoplazmi: zlagajo se po ploskvi prereza, brez prekrivanja ----------
  const fRob = (x, y) => Math.max(fXY(x, y) + DM, fRez(x, y));
  const prosto = (kr) => kr.every((k) => Math.hypot(k[0] - J.x, k[1] - J.y) > RJ + k[2] + 0.004 && prazno(k)) && kr.every(([x, y, r]) => fRob(x, y) < -r - 0.002);
  const krogi = (x, y, a, l, r, n = 3) => Array.from({ length: n }, (_, i) => { const t = ((i / (n - 1)) * 2 - 1) * Math.max(0, l - r); return [x + Math.cos(a) * t, y + Math.sin(a) * t, r]; });
  // sklad upognjenih cistern: x dolžina, y čez sklad, z globina
  function sklad(n, l, gl, deb, razmik, upog, segU, segV) {
    return V.zdruzi(Array.from({ length: n }, (_, k) => {
      const g = new THREE.SphereGeometry(1, segU, segV).rotateX(Math.PI / 2), p = g.attributes.position, y0 = (k - (n - 1) / 2) * razmik, l1 = l * (1 - 0.1 * Math.abs(k - (n - 1) / 2) * (4 / n));
      for (let i = 0; i < p.count; i++) { const x = p.getX(i) * l1; p.setXYZ(i, x, p.getY(i) * deb + y0 + upog * x * x + 0.0009 * Math.sin(x * 330 + k * 2), p.getZ(i) * gl); }
      g.computeVertexNormals(); return g;
    }));
  }
  const golgiM = [], golMes = [];
  for (const [a, m] of [[2.35, 1], [1.1, 1], [3.6, 1], [4.75, 0.95], [2.9, 0.9], [0.25, 0.9], [5.6, 0.85]]) { // več skladov okoli jedra
    for (let k = 0; k < 60; k++) {
      const r = RJ + 0.016 + 0.004 * Math.floor(k / 10), b = a + 0.045 * (k % 10) * (k % 2 ? 1 : -1), x = J.x + Math.cos(b) * r, y = J.y + Math.sin(b) * r, kr = krogi(x, y, b + Math.PI / 2, 0.024 * m, 0.0095 * m);
      if (!prosto(kr)) continue;
      kr.forEach(ovira); golgiM.push(lega(v3(x, y, -0.0092 * m), zas(Z, b - Math.PI / 2), m));
      for (let i = 0; i < 4; i++) { const c = b + (i - 1.5) * 0.12, R = r + 0.0135; golMes.push(lega(v3(J.x + Math.cos(c) * R, J.y + Math.sin(c) * R, -0.006), null, 0.8 + 0.4 * rnd())); }
      break;
    }
  }
  const golgi = primerki(odprto, sklad(4, 0.024, 0.0085, 0.0014, 0.0043, -7, hi ? 14 : 6, hi ? 8 : 4), mat(B.golgi), golgiM);
  const golgiMes = primerki(odprto, new THREE.IcosahedronGeometry(0.0022, hi ? 2 : 1), mat(B.golgiSvetel), golMes);
  // mitohondriji (okoli 1 × 3 µm, rahlo povečani), tudi v griču in začetnem odseku
  const mitG = new THREE.CapsuleGeometry(0.0043, 0.017, hi ? 5 : 2, hi ? 12 : 6); { const p = mitG.attributes.position; for (let i = 0; i < p.count; i++) p.setX(i, p.getX(i) + 14 * p.getY(i) ** 2 - 0.0008); mitG.computeVertexNormals(); }
  const mitM = [];
  for (let t = 0; t < 4000 && mitM.length < (hi ? 30 : 20); t++) {
    const vA = t < 500 && mitM.length < 4, u = rnd() * 6.2832, k = Math.sqrt(rnd()), p = vA ? naOsi(0.3 + 0.18 * rnd()).addScaledVector(nA, (rnd() - 0.5) * 0.05) : v3(S.x + 0.3 * k * Math.cos(u), S.y + 0.265 * k * Math.sin(u), 0), a = vA ? kotA : Math.atan2(p.y - J.y, p.x - J.x) + Math.PI / 2 + (rnd() - 0.5) * 1.8, m = vA ? 0.62 : 0.85 + 0.3 * rnd();
    const kr = krogi(p.x, p.y, a, 0.0128 * m, 0.0048 * m); if (!prosto(kr)) continue;
    kr.forEach(ovira); mitM.push(lega(p.setZ(-0.0056 * m), zas(Z, a - Math.PI / 2), m));
  }
  const mito = primerki(odprto, mitG, mat(B.mitohondrij), mitM);
  // Nisslova telesca: skladi zrnatega ER, v telesu in debelejših dendritih, ne v griču in začetnem odseku
  const nisslM = [], nisslG = sklad(hi ? 5 : 3, 0.0185, 0.0095, hi ? 0.0012 : 0.0018, hi ? 0.0041 : 0.0062, 4, hi ? 13 : 6, hi ? 7 : 4), nisslTocke = V.posej(new THREE.Mesh(nisslG), 160), rib = [];
  for (let t = 0; t < 5200 && nisslM.length < (hi ? 150 : 38); t++) {
    const u = rnd() * 6.2832, k = Math.sqrt(rnd()), x = S.x + 0.31 * k * Math.cos(u), y = S.y + 0.275 * k * Math.sin(u), m = (t < 2200 ? 1.05 : t < 3600 ? 0.8 : 0.6) * (0.9 + 0.2 * rnd()), a = Math.atan2(y - J.y, x - J.x) + Math.PI / 2 + (rnd() - 0.5) * 1.5;
    if (vGricu(x, y)) continue;
    const kr = krogi(x, y, a, 0.0195 * m, 0.0118 * m); if (!prosto(kr)) continue;
    kr.forEach(ovira); const M = lega(v3(x, y, -0.0103 * m), zas(Z, a), m); nisslM.push(M);
    for (let i = 0; i < (hi ? 26 : 12); i++) { const b = nisslTocke[Math.floor(rnd() * nisslTocke.length)], p = b.p.clone().addScaledVector(b.n, 0.0007).applyMatrix4(M); if (p.z < -0.0005) rib.push(p); }
  }
  const nissl = primerki(odprto, nisslG, mat(B.ger), nisslM);
  for (let t = 0; t < (hi ? 1500 : 500); t++) { const u = rnd() * 6.2832, k = Math.sqrt(rnd()), x = S.x + 0.3 * k * Math.cos(u), y = S.y + 0.265 * k * Math.sin(u); if (!vGricu(x, y) && prosto([[x, y, 0.001]])) rib.push(v3(x, y, -globina(x, y) + 0.0012)); } // prosti ribosomi na dnu
  const ribosomi = V.pike(rib, B.ribosomi, 0.0034, 0.35, { lovi: true, prag: 0.004 }); odprto.add(ribosomi);

  // ---------- akson, mielin, Schwannove celice, zažemki ----------
  const RN_F = hi ? 28 : 14, akson = dodaj(glavni, cev(aks, ZAC - 0.02, aks.L - 0.018, rAks, hi ? 200 : 84, hi ? 20 : 9), mat(NEV));
  const jeM = odseki.map(([a, b], i) => ({ s: (a + b) / 2 + (i === 1 ? 0.0 : (rnd() - 0.5) * 0.06), fi: [-0.75, 1.2, -0.75][i] }));
  const rMiel = (s, fi) => {
    const i = odseki.findIndex(([a, b]) => s >= a - 1e-6 && s <= b + 1e-6); if (i < 0) return RN;
    const e = Math.min(s - odseki[i][0], odseki[i][1] - s), f = 1 - Math.pow(1 - omeji(e / 0.085, 0, 1), 1.9), j = jeM[i], du = Math.atan2(Math.sin(fi - j.fi), Math.cos(fi - j.fi)) / 0.55, ds = (s - j.s) / 0.075;
    return RN + 0.0022 + (RF - RN - 0.0022) * f * (1 + 0.018 * Math.sin(s * 31 + i)) + 0.0065 * Math.exp(-du * du - ds * ds);
  };
  const OKNO = { i: 1, f0: -1.75, f1: 0.2, s0: odseki[1][0] + 0.15, s1: odseki[1][1] - 0.15 }, mielM = [], mielP = [], mielR = [], TAU = Math.PI * 2;
  odseki.forEach(([a, b], i) => {
    const nS = hi ? 80 : 34;
    if (i !== OKNO.i) { mielM.push(cev(aks, a, b, rMiel, nS, RN_F)); return; }
    mielM.push(cev(aks, a, OKNO.s0, rMiel, nS >> 1, RN_F), cev(aks, OKNO.s1, b, rMiel, nS >> 1, RN_F), cev(aks, OKNO.s0, OKNO.s1, rMiel, nS >> 1, RN_F, OKNO.f1, OKNO.f0 + TAU));
    mielP.push(cev(aks, OKNO.s0, OKNO.s1, rMiel, nS >> 1, RN_F >> 1, OKNO.f0, OKNO.f1));
    const nPl = hi ? 9 : 6, r0 = (s) => rAks(s) + 0.0012, sr = (s, fi, t) => r0(s) + (rMiel(s, fi) - r0(s)) * t;
    for (let k = 0; k < nPl * 2; k++) { // plasti: svetli maščobni pas in tanjša temna črta
      const t0 = (Math.floor(k / 2) + (k % 2 ? 0.68 : 0)) / nPl, t1 = (Math.floor(k / 2) + (k % 2 ? 1 : 0.68)) / nPl, c = k % 2 ? "#a98a55" : "#fbf3df";
      for (const [fi, sg] of [[OKNO.f0, 1], [OKNO.f1, -1]]) { const n = aks.at((OKNO.s0 + OKNO.s1) / 2), d = n.N.clone().multiplyScalar(-Math.sin(fi) * sg).addScaledVector(n.B, Math.cos(fi) * sg); mielR.push(barva(usmeri(krpa((u, v, p) => { const s = OKNO.s0 + (OKNO.s1 - OKNO.s0) * u; p.copy(aks.ob(s, fi, sr(s, fi, t0 + (t1 - t0) * v))); }, q(30), 1), d), c)); }
      for (const [s, sg] of [[OKNO.s0, 1], [OKNO.s1, -1]]) { const d = aks.at(s).T.clone().multiplyScalar(sg); mielR.push(barva(usmeri(krpa((u, v, p) => { const fi = OKNO.f0 + (OKNO.f1 - OKNO.f0) * u, tt = u * 0.999 / nPl; p.copy(aks.ob(s, fi, sr(s, fi, omeji(t0 + (t1 - t0) * v + (u - 0.5) * 0.5 * tt, 0, 1)))); }, q(24), 1), d), c)); }
    }
  });
  const mielMat = mat(B.mielin), mielin = dodaj(glavni, geo(mielM), mielMat), mielPok = dodaj(pokrov, geo(mielP), mielMat), mielRez = dodaj(odprto, geo(mielR), rezMat());
  const schw = primerki(glavni, new THREE.SphereGeometry(1, q(22), q(14)), mat("#7a52d8"), jeM.map((j) => { const a = aks.at(j.s), n = aks.ob(j.s, j.fi, 1).sub(a.P).normalize(); return lega(aks.ob(j.s, j.fi, RF + 0.0035), zasuk(a.T, n), v3(0.058, 0.0068, 0.02)); }), 0.1);
  const zazemek = dodaj(glavni, geo(zazemki.map((s, i) => cev(aks, s - RAZMIK / 2 - 0.002, s + (i === N_OD - 1 ? -0.004 : RAZMIK / 2 + 0.002), (x) => rAks(x) + 0.0007, 3, hi ? 24 : 12))), mat("#2fc9b4"));
  const kanT = []; zazemki.forEach((s, i) => { for (let k = 0; k < (hi ? 40 : 14); k++) { const fi = rnd() * TAU, x = s + (rnd() - 0.5) * RAZMIK * 0.8 - (i === N_OD - 1 ? 0.005 : 0), p = aks.ob(x, fi, RN + 0.001); kanT.push({ p, n: p.clone().sub(aks.at(x).P).normalize() }); } });
  const kanali = V.beljakovine(kanT, "#0f7f86", 0.0019, { visina: 1.3 }); glavni.add(kanali);

  // ---------- mišični vlakni: prečna progavost (2,4 µm), jedra ob površini, miofibrile v prerezu ----------
  const SAR = 0.02, progTex = (() => { const n = 32, d = new Uint8Array(n * 4); for (let i = 0; i < n; i++) { const x = (i + 0.5) / n, a = Math.abs(x - 0.5), t = a < 0.03 ? 0.42 : a < 0.17 ? 1 : a < 0.2 ? 0.85 : a > 0.47 ? 0.78 : 0.66; d[i * 4] = d[i * 4 + 1] = d[i * 4 + 2] = 255 * t; d[i * 4 + 3] = 255; } const t = new THREE.DataTexture(d, n, 1, THREE.RGBAFormat); t.wrapS = THREE.RepeatWrapping; t.magFilter = THREE.LinearFilter; t.minFilter = THREE.LinearMipmapLinearFilter; t.generateMipmaps = true; t.needsUpdate = true; odpad.push(t); return t; })();
  const misM = [], misR = [], misJ = [], fib = [];
  MIS.forEach((m, i) => {
    const p = pot([v3(m.x0, m.y, m.z), v3(0, m.y, m.z), v3(m.x1, m.y, m.z)], 8);
    misM.push(cev(p, 0, p.L, (s) => rMis(i, m.x0 + s), hi ? 48 : 16, hi ? 56 : 28));
    for (const [x, sg] of [[m.x0, -1], [m.x1, 1]]) {
      const R = rMis(i, x);
      misR.push(usmeri(krpa((u, v, w) => w.set(x, m.y + R * v * Math.cos(u * TAU), m.z + R * v * Math.sin(u * TAU)), hi ? 48 : 26, 3), v3(sg, 0, 0)));
      const d = hi ? 0.0165 : 0.031; for (let a = -14; a <= 14; a++) for (let b = -14; b <= 14; b++) { const y = (a + b / 2) * d + (rnd() - 0.5) * 0.002, z = b * d * 0.866; if (Math.hypot(y, z) < R - d * 0.75) fib.push(lega(v3(x + sg * 0.0025, m.y + y, m.z + z), zas(v3(0, 1, 0), sg * Math.PI / 2), d * (0.41 + 0.06 * rnd()))); }
    }
    for (let k = 0; k < 5; k++) { const x = m.x0 + 0.09 + k * 0.2 + rnd() * 0.05, fi = [0.35, 1.25, 0.75, 0.15, 1.35][k] - 0.15, t = naMisici(i, x, fi, 0.0005), n = v3(0, Math.sin(fi), Math.cos(fi)); if (i === 0 && Math.abs(x) < 0.2 && fi > 0.4) continue; misJ.push(lega(t, zasuk(v3(1, 0, 0), n), v3(0.045, 0.005, 0.013))); }
  });
  const misGeo = geo(misM); { const p = misGeo.attributes.position, uv = new Float32Array(p.count * 2); for (let i = 0; i < p.count; i++) { uv[i * 2] = p.getX(i) / SAR; uv[i * 2 + 1] = 0.5; } misGeo.setAttribute("uv", new THREE.BufferAttribute(uv, 2)); }
  const misica = dodaj(glavni, misGeo, mat(MISICA, { map: progTex })), misKonca = dodaj(glavni, geo(misR), mat("#7d2b2c", { roughness: 0.95, clearcoat: 0, sheen: 0 })), miofibrile = primerki(glavni, new THREE.CircleGeometry(1, hi ? 9 : 6), mat("#e08a78"), fib), misJedra = primerki(glavni, new THREE.SphereGeometry(1, q(20), q(12)), mat("#6f45c4"), misJ); misJedra.material.userData.rez = misKonca.material.userData.rez = true; // v »Barvah kot v učbeniku« jedra ostanejo vijolična

  // ---------- končne razvejitve in končiči na vlaknih (motorična ploščica) ----------
  const RB = 0.0165, RT = hi ? 0.0062 : 0.0102, koncici = [], razvej = [], E = aks.at(aks.L - 0.024).P;
  function koncnaVeja(T, buti) { // T: pot, buti: razdalje končičev vzdolž nje
    const p = pot(T, 80), P = [], R = [], n = Math.ceil(p.L / (hi ? 0.0078 : 0.01));
    for (let i = 0; i <= n; i++) { const s = p.L * i / n; let r = RT + (RN + 0.001 - RT) * (1 - gladko(0.01, 0.05, s)); for (const b of buti) { const d = (s - b) / 0.0175; if (Math.abs(d) < 1) r = Math.max(r, RT + (RB - RT) * Math.sqrt(1 - d * d)); } P.push(p.at(s).P); R.push(r); }
    razvej.push({ T: P, R, k: 0.008 }); for (const b of buti) koncici.push(p.at(Math.min(b, p.L)).P);
  }
  const NAD = RB * 0.62; // končiči so rahlo ugreznjeni v vlakno
  const pahljaca = (i, x0, fi0, koti, n, od) => koti.forEach((a, k) => {
    const T = [], hub = naMisici(i, x0, fi0, 0.03); if (od.length) T.push(...od.map((p) => p.clone())); T.push(hub.clone());
    const D = 0.05 + (n[k] - 1) * 0.047;
    for (let j = 1; j <= 6; j++) { const d = D * j / 6, b = a + 0.22 * Math.sin(j * 1.3 + k * 2); T.push(naMisici(i, x0 - Math.cos(b) * d, fi0 + Math.sin(b) * d / MIS[i].R, NAD + 0.02 * Math.pow(1 - j / 6, 3))); }
    const L = pot(T, 80).L; koncnaVeja(T, Array.from({ length: n[k] }, (_, j) => L - j * 0.047));
  });
  pahljaca(0, 0.06, 1.05, [-1.4, -0.7, 0, 0.7, 1.4], [3, 4, 4, 3, 3], [E]);
  pahljaca(1, 0.02, 1.3, [-0.8, 0.05, 0.9], [2, 3, 2], [E, v3(0.1, -0.475, -0.06), v3(0.07, -0.475, -0.2)]);
  const fKon = polje(null, razvej, hi ? 0.022 : 0.046, 0.03), drevoK = fKon.mreza(hi ? 0.0055 : 0.0115);
  const fBut = (x, y, z) => { let m = 9; for (const b of koncici) m = Math.min(m, (x - b.x) ** 2 + (y - b.y) ** 2 + (z - b.z) ** 2); return Math.sqrt(m) - RB * 1.27; };
  const [koncicM, razvejM] = (() => { const r = prerezi(drevoK, fBut); return [dodaj(glavni, geo(r.noter), mat("#ff9d4d")), dodaj(glavni, geo(r.zunaj), mat(NEV))]; })();

  // ---------- končiči drugih nevronov: tanki aksoni, ki se vzdolž dendritov dotikajo površine ----------
  const RP = 0.0098, sinapse = [], tujiZ = [], tujiS = [];
  function tujAkson(T, zaviralni, spred) {
    if (T.length < 4) return;
    const p = pot(T, 60), n = Math.max(1, Math.round((p.L - 0.05) / 0.052)), B0 = Array.from({ length: n }, (_, i) => p.L - 0.012 - i * 0.052), rt = hi ? 0.0026 : 0.0032;
    const r = (s) => { let x = rt; for (const b of B0) { const d = (s - b) / 0.0125; if (Math.abs(d) < 1) x = Math.max(x, rt + (RP - rt) * Math.sqrt(1 - d * d)); } return s > p.L - 0.0005 ? 0.0005 : x; };
    for (const b of B0) sinapse.push({ p: p.at(b).P, spred });
    (spred ? tujiS : tujiZ).push(barva(cev(p, 0, p.L, r, Math.round(p.L / (hi ? 0.0036 : 0.0085)), hi ? 8 : 4), zaviralni ? ZAV : TUJ));
  }
  const listi = veje.slice(0, N_DEND).filter((w) => !w.otroci.length && w.stopnja >= 2), izbrani = new Set(); let stTujih = 0;
  listi.forEach((w, i) => {
    if (i % 3 !== 0) return;
    const spred = DREVESA[w.d][4] === 1, pt = []; for (let u = w; u; u = u.stars) { if (izbrani.has(u)) break; izbrani.add(u); for (let k = u.T.length - 1; k > 0; k--) pt.push([u.T[k], u.R[k], u]); }
    if (pt.length < 7) return;
    const T = [], st = i % 2 ? 1 : -1; let f = 0.4 + rnd() * 0.8;
    const p0 = pt[0][0], d0 = p0.clone().sub(pt[2][0]).normalize();
    pt.forEach(([c, r], k) => {
      const t = pt[Math.min(pt.length - 1, k + 1)][0].clone().sub(pt[Math.max(0, k - 1)][0]).normalize(), n = Z.clone().addScaledVector(t, -t.z).normalize(), b = t.clone().cross(n); f += 0.12;
      const p = naNivo(fNev, c.clone().addScaledVector(n, Math.cos(f) * (r + RP)).addScaledVector(b, st * Math.sin(f) * (r + RP)), RP * 0.72);
      if (k === 0) { const z = p.clone().addScaledVector(d0, 0.05).add(v3(0, 0, 0.012)); if (z.length() < 1.02 && nadMisico(z) > 0.04) T.push(z); }
      if (!T.konec && (spred || p.z < 0.004 || fRez(p.x, p.y) > RP + 0.004) && Math.abs(fNev(p.x, p.y, p.z) - RP * 0.72) < 0.003) T.push(p); else T.konec = true;
    });
    tujAkson(T, stTujih++ % 3 === 1, spred);
  });
  for (const [a, b, sg] of [[2.5, -0.5, 0], [0.9, -2.2, 1], [-2.6, 0.35, 0]]) { // čez sprednjo stran telesa (samo cel nevron)
    const A = v3(Math.cos(a), Math.sin(a), 0.45).normalize(), C = v3(Math.cos(b), Math.sin(b), 0.6).normalize(), T = [];
    for (let i = 0; i <= 9; i++) { const d = A.clone().lerp(C, i / 9 * 0.8).normalize(), p = v3(S.x + d.x * RS[0] * 1.1, S.y + d.y * RS[1] * 1.1, d.z * RS[2] * 1.1); T.push(naNivo(fNev, p, RP * 0.72)); }
    tujAkson(T, sg, true);
  }
  const tujMat = mat(0xffffff, { vertexColors: true }), tuji = dodaj(glavni, geo(tujiZ), tujMat), tujiSpredaj = dodaj(pokrov, geo(tujiS), tujMat);

  // ---------- deli glavnega pogleda ----------
  const OBA = ["prerez", "cela"], P1 = ["prerez"], najblizje = (M, x, y) => { const p = v3(); let b = null, m = 9; for (const a of M) { p.setFromMatrixPosition(a); const d = Math.hypot(p.x - x, p.y - y); if (d < m) { m = d; b = p.clone(); } } return b; };
  // ime dela mora biti v del(…) dobesedno: strežnik ga bere iz izvorne kode (server/instruktor/odpri.js imenaDelov)
  const OPIS = {
    telo: ["Najdebelejši del nevrona z jedrom in večino organelov; obdaja ga celična membrana (v prerezu je njena debelina povečana). Tu se seštejejo signali iz dendritov.", NEV],
    dend: ["Razvejani izrastki, ki sprejemajo signale drugih nevronov. Pri vsaki vejitvi so tanjši; gibalni nevron jih ima okoli deset in so v resnici dolgi tudi več kot 1 mm.", NEV],
    gric: ["Stožčast začetek aksona. Nisslovih telesc tu ni, mikrotubuli pa se zberejo v snope.", NEV],
    zac: ["Prvih 20–40 µm aksona brez mielina, z zelo veliko natrijevimi kanalčki. Tu se sproži živčni impulz, ko je vzburjenje dovolj močno.", NEV],
  };
  del("celicno-telo", "Celično telo (soma)", ...OPIS.telo, [zun.telo, rezObroba], vrh(rezObroba, blizu(S.x - 0.15, S.y - 0.15, 0)), P1);
  del("celicno-telo", "Celično telo (soma)", ...OPIS.telo, [zun.telo, pok.telo], vrh(pok.telo, blizu(S.x, S.y - 0.05, 0.2)), ["cela"]);
  del("citoplazma", "Citoplazma", "Tekočina z beljakovinami, v kateri so jedro, Nisslova telesca, Golgijev aparat in mitohondriji.", CIT, [citoplazma], vrh(citoplazma, (p) => { const d = sA(p.x, p.y); return -Math.abs(d - 0.22) - Math.abs(nOd(p.x, p.y) - 0.03); }), P1);
  del("jedro", "Jedro", "Veliko, okroglo in svetlo jedro z DNK, ki usmerja delovanje nevrona. Odrasli nevroni se ne delijo več. V ovojnici so jedrne pore.", B.jedro, [jZun, jObroc, pore], vrh(jObroc, blizu(J.x - 0.06, J.y + 0.04, 0)), P1);
  del("nukleoplazma", "Nukleoplazma", "Vsebina jedra, v kateri sta kromatin in jedrce.", "#cbb4f7", [nukleoplazma], vrh(nukleoplazma, blizu(J.x - 0.045, J.y - 0.03, -0.04)), P1);
  del("kromatin", "Kromatin", "Niti DNK, navite na beljakovine. V nevronu so večinoma razrahljane, ker celica ves čas bere navodila za beljakovine, zato je jedro svetlo.", "#6a35cf", [kromatin], vrh(kromatin, blizu(J.x - 0.02, J.y - 0.03, 0.02)), P1);
  del("jedrce", "Jedrce", "Veliko temno telesce v jedru. V njem nastajajo deli ribosomov, ki jih nevron potrebuje zelo veliko.", "#3c1688", [jedrce], vrh(jedrce, (p) => p.z), P1);
  del("nisslova-telesca", "Nisslova telesca", "Skladi zrnatega endoplazemskega retikuluma z ribosomi; izdelujejo beljakovine za ves nevron. So v telesu in začetku dendritov, v aksonskem griču in aksonu jih ni.", B.ger, [nissl], vrh(nissl, blizu(S.x - 0.12, S.y + 0.09, 0.03)), P1);
  del("ribosomi", "Ribosomi", "Drobna zrnca, ki sestavljajo beljakovine: na Nisslovih telescih in v skupinah prosto v citoplazmi.", B.ribosomi, [ribosomi], rib.reduce((a, b) => (b.z > a.z && b.x < S.x ? b : a)), P1);
  del("golgi", "Golgijev aparat", "Skladi sploščenih membranskih vrečk okoli jedra; beljakovine dodelajo in zapakirajo v mešičke, tudi za končiče aksona.", B.golgi, [golgi, golgiMes], vrh(golgi, (p) => p.z), P1);
  del("mitohondriji", "Mitohondriji", "Pridobivajo energijo (ATP), ki jo nevron porabi predvsem za črpanje ionov skozi membrano. Po mikrotubulih potujejo tudi v akson in končiče.", B.mitohondrij, [mito], vrh(mito, blizu(...najblizje(mitM, S.x - 0.1, S.y - 0.1).setZ(0.05).toArray())), P1);
  del("citoskelet", "Nevrofilamenti in mikrotubuli", "Vlakna, ki tečejo iz dendritov mimo jedra v akson. Dajejo oporo, po mikrotubulih pa motorne beljakovine prevažajo mešičke in mitohondrije.", B.citoskelet, [nfTelo], vrh(nfTelo, blizu(...naOsi(0.4).toArray())), P1);
  del("dendriti", "Dendriti", ...OPIS.dend, [zun.dend], vrh(zun.dend, blizu(-0.62, 0.66, 0.1)), P1);
  del("dendriti", "Dendriti", ...OPIS.dend, [zun.dend, pok.dend], vrh(zun.dend, blizu(-0.62, 0.66, 0.1)), ["cela"]);
  del("sinapse-drugih", "Končiči drugih nevronov", "Aksoni drugih nevronov se dotikajo dendritov in telesa: zeleni gibalni nevron vzburijo, rdeči ga zavrejo. V resnici je sinaps več tisoč.", TUJ, [tuji], vrh(tuji, (p) => p.z - 0.5 * p.x), P1);
  del("sinapse-drugih", "Končiči drugih nevronov", "Aksoni drugih nevronov se dotikajo dendritov in telesa: zeleni gibalni nevron vzburijo, rdeči ga zavrejo. V resnici je sinaps več tisoč.", TUJ, [tuji, tujiSpredaj], vrh(tujiSpredaj, (p) => p.z), ["cela"]);
  del("aksonski-gric", "Aksonski grič", ...OPIS.gric, [zun.gric], vrh(zun.gric, (p) => -p.y - Math.abs(sA(p.x, p.y) - 0.27) + 0.6 * p.z), P1);
  del("aksonski-gric", "Aksonski grič", ...OPIS.gric, [zun.gric, pok.gric], vrh(pok.gric, blizu(...naOsi(0.27).setZ(0.1).toArray())), ["cela"]);
  del("zacetni-odsek", "Začetni odsek aksona", ...OPIS.zac, [zun.zac], vrh(zun.zac, blizu(...naOsi(0.55).setZ(0.1).toArray())), P1);
  del("zacetni-odsek", "Začetni odsek aksona", ...OPIS.zac, [zun.zac, pok.zac], vrh(pok.zac, blizu(...naOsi(0.42).setZ(0.1).toArray())), ["cela"]);
  const sOkna = (OKNO.s0 + OKNO.s1) / 2, AKS = "Dolg izrastek, ki prevaja živčni impulz stran od celičnega telesa. V modelu je močno skrajšan: v resnici je lahko dolg do 1 m (od hrbtenjače do stopala).";
  del("akson", "Akson (nevrit)", AKS, "#7f95ff", [akson], vrh(akson, blizu(...aks.ob(sOkna, -0.6, RA * 1.4).toArray())), P1);
  del("akson", "Akson (nevrit)", AKS, "#7f95ff", [akson], vrh(akson, blizu(...aks.ob(zazemki[0], 0, RA).toArray())), ["cela"]);
  const MIEL = "Membrana Schwannove celice, večkrat ovita okoli aksona (v oknu so vidne plasti). Izolira ga, zato impulz potuje hitreje. V hrbtenjači jo naredijo oligodendrociti.";
  del("mielinska-ovojnica", "Mielinska ovojnica", MIEL, B.mielin, [mielin, mielRez], vrh(mielin, blizu(...aks.ob((odseki[2][0] + odseki[2][1]) / 2 - 0.13, -0.2, RF).toArray())), P1);
  del("mielinska-ovojnica", "Mielinska ovojnica", MIEL, B.mielin, [mielin, mielPok], vrh(mielin, blizu(...aks.ob((odseki[2][0] + odseki[2][1]) / 2 - 0.13, -0.2, RF).toArray())), ["cela"]);
  del("schwannova-celica", "Jedro Schwannove celice", "Vsak odsek mielina je ena Schwannova celica. Jedro in večina citoplazme sta potisnjena na zunanjo stran ovoja.", "#7a52d8", [schw], vrh(schw, blizu(...aks.ob(jeM[0].s, jeM[0].fi, RF + 0.02).toArray())), OBA);
  del("ranvierjev-zazemek", "Ranvierjev zažemek", "Kratek gol del aksona med dvema odsekoma mielina, poln natrijevih kanalčkov; impulz skače od zažemka do zažemka. Dolg je le okoli 1 µm, tu je razširjen (pravo razmerje je v prikazu »Mielin«).", "#2fc9b4", [zazemek, kanali], vrh(zazemek, blizu(...aks.ob(zazemki[0], -0.2, RN * 1.5).toArray())), OBA);
  del("koncne-razvejitve", "Končne razvejitve aksona", "Akson se na koncu razveji. En gibalni nevron oživčuje več mišičnih vlaken hkrati (motorična enota); tu sta narisani dve, v resnici jih je od deset do več kot tisoč.", NEV, [razvejM], vrh(razvejM, (p) => p.y), OBA);
  del("sinapticni-koncici", "Sinaptični končiči", "Odebeljeni konci aksona na mišičnem vlaknu, veliki nekaj µm. V njih so mešički s prenašalcem acetilholinom; notranjost pokaže prikaz »Sinapsa«.", "#ff9d4d", [koncicM], vrh(koncicM, (p) => p.z + 0.4 * p.y), OBA);
  del("misicno-vlakno", "Skeletno mišično vlakno", "Tarča gibalnega nevrona: debela, prečno progasta celica z več jedri ob površini in miofibrilami v notranjosti. Ob impulzu se skrči.", MISICA, [misica, misKonca, miofibrile, misJedra], vrh(misica, blizu(-0.33, MIS[0].y + 0.1, 0.3)), OBA);

  // Mitohondrij v prerezu (z = 0): dve membrani in grebeni notranje membrane. c: središče, kot, L in r: polovična dolžina in polmer.
  function odprtMito(c, kot, L, r, nGr) {
    const M = new THREE.Matrix4().compose(c, zas(Z, kot), v3(1, 1, 1)), P0 = v3(), kos = [];
    const lupina = (R, noter) => krpa((u, v, p) => { const t = (noter ? 1 : -1) * 6.2832 * u + 0.11, b = v * Math.PI / 2, x = Math.cos(t); p.set(Math.sign(x) * (L - r) + R * Math.cos(b) * x, R * Math.cos(b) * Math.sin(t), -R * Math.sin(b)); }, q(28), q(8));
    kos.push(barva(lupina(r, false), "#c8791c"), barva(lupina(r * 0.8, true), "#a8500f"));
    for (const [a, b, cc] of [[r, r * 0.92, "#8f4c0c"], [r * 0.92, r * 0.88, "#ffe3a8"], [r * 0.88, r * 0.8, "#8f4c0c"]]) kos.push(barva(usmeri(krpa((u, v, p) => { const t = 6.2832 * u + 0.11, R = b + (a - b) * v, x = Math.cos(t); p.set(Math.sign(x) * (L - r) + R * x, R * Math.sin(t), 0); }, q(40), 1), Z), cc));
    for (let i = 0; i < nGr; i++) { // grebeni segajo izmenično z ene in druge strani
      const x = -(L - r * 0.62) + 2 * (L - r * 0.62) * (i + 0.5) / nGr, s = i % 2 ? 1 : -1, g = new THREE.SphereGeometry(1, q(12), q(8)), p = g.attributes.position;
      for (let k = 0; k < p.count; k++) p.setXYZ(k, x + p.getX(k) * r * 0.085 + 0.1 * r * Math.sin(p.getY(k) * 2 + i), s * r * 0.16 + p.getY(k) * r * 0.58, Math.min(-0.03 * r, p.getZ(k) * r * 0.7));
      g.computeVertexNormals(); const m = mreza([...g.attributes.position.array], [...g.attributes.normal.array], [...g.index.array]); g.dispose(); kos.push(barva(m, "#f3b64c"));
    }
    return kos.map((m) => { const N3 = new THREE.Matrix3().getNormalMatrix(M); for (let i = 0; i < m.P.length; i += 3) { P0.set(m.P[i], m.P[i + 1], m.P[i + 2]).applyMatrix4(M); m.P[i] = P0.x; m.P[i + 1] = P0.y; m.P[i + 2] = P0.z; P0.set(m.N[i], m.N[i + 1], m.N[i + 2]).applyMatrix3(N3); m.N[i] = P0.x; m.N[i + 1] = P0.y; m.N[i + 2] = P0.z; } return m; });
  }
  const vMitu = (c, kot, L, r) => (x, y) => { const a = (x - c.x) * Math.cos(kot) + (y - c.y) * Math.sin(kot), b = -(x - c.x) * Math.sin(kot) + (y - c.y) * Math.cos(kot); return Math.hypot(a - omeji(a, r - L, L - r), b) - r; };

  // =====================================================================================================================
  // MIELIN: Ranvierjev zažemek in konca dveh odsekov (1 enota = 13 µm); zgradi se ob prvem prikazu
  // =====================================================================================================================
  const uM = 1 / 13, XZ = 0.5 * uM, NL = hi ? 14 : 9, RAI = 3.75 * uM, RAN = 1.95 * uM, RZ = 6 * uM, XR = 0.45; // zažemek 1 µm; akson 7,5 µm, v zažemku 3,9 µm; vlakno 12 µm
  const rA = (x) => RAN + (RAI - RAN) * gladko(0.05, 0.5, Math.abs(x)), TL = (RZ - RAI - 0.022) / NL, xK = (j) => XZ + 0.012 + 0.29 * (NL - 1 - j) / (NL - 1); // xK: kje se ovoj j konča (najbolj zunanji najbliže zažemku)
  const rL = (j, x) => { let n = 0; const X = Math.abs(x); for (let i = 0; i < Math.min(j, NL); i++) n += gladko(xK(i) - 0.006, xK(i) + 0.035, X); return rA(X) + 0.006 + TL * (n + Math.max(0, j - NL)); };
  const rZun = (x) => rL(NL, x) + 0.016 * gladko(XZ * 0.6, XZ + 0.03, Math.abs(x));
  function zgradiMielin() {
    const g = new THREE.Group(), cilji = ["mielin"]; group.add(g);
    const os = pot([v3(-1, 0, 0), v3(0, 0, 0), v3(1, 0, 0)], 40), ZAD = [Math.PI / 2, Math.PI * 1.5], SPR = [-Math.PI / 2, Math.PI / 2], AX = "#5a4fae";
    const obmocja = [[-1, -XZ - 0.004], [XZ + 0.004, 1]];
    // zunanja površina: zadaj cela, spredaj le desno od reza
    const zunM = []; for (const [a, b] of obmocja) zunM.push(cev(os, a + 1, b + 1, (s) => rZun(s - 1), hi ? 60 : 26, hi ? 30 : 16, ...ZAD)); zunM.push(cev(os, XR + 1, 2, (s) => rZun(s - 1), hi ? 22 : 10, hi ? 30 : 16, ...SPR));
    const zun = dodaj(g, geo(zunM), mat("#e3cfa9"));
    // ovoji mielina v vzdolžnem prerezu: svetla maščobna plast in temna črta
    const trakovi = [], zanke = [], zankeR = [], xs = (j, k, n, D) => { const t = k / n; return xK(j) + (D - xK(j)) * Math.pow(t, 1.7); };
    const trak = (r0, r1, X, c, sg, y) => { const m = mreza([], [], [], []); _c.set(c); X.forEach((x) => { for (const r of [r0(x), r1(x)]) { m.P.push(sg * x, y * r, 0); m.N.push(0, 0, 1); m.C.push(_c.r, _c.g, _c.b); } }); for (let i = 0; i < X.length - 1; i++) { const a = i * 2; if (sg * y > 0) m.I.push(a, a + 3, a + 1, a, a + 2, a + 3); else m.I.push(a, a + 1, a + 3, a, a + 3, a + 2); } return m; };
    const nX = hi ? 44 : 22;
    for (const [sg, D] of [[-1, 1], [1, XR]]) for (const y of [1, -1]) {
      for (let j = 0; j < NL; j++) { const X = Array.from({ length: nX + 1 }, (_, k) => xs(j, k, nX, D)); trakovi.push(trak((x) => rL(j, x), (x) => rL(j, x) + TL * 0.66, X, "#fdf5df", sg, y), trak((x) => rL(j, x) + TL * 0.66, (x) => Math.max(rL(j, x) + TL * 0.66, Math.min(rL(j, x) + TL, rL(j + 1, x) + 0.002)), X, "#9c7a45", sg, y)); }
      const X = Array.from({ length: nX + 1 }, (_, k) => XZ + 0.004 + (D - XZ - 0.004) * Math.pow(k / nX, 1.5)); trakovi.push(trak((x) => rL(NL, x), rZun, X, "#d98f8a", sg, y));
    }
    for (const sg of [-1, 1]) for (let j = 0; j < NL; j++) zanke.push(new THREE.TorusGeometry(rA(xK(j)) + 0.0125, Math.min(0.0105, 0.145 / NL * 0.98), hi ? 9 : 5, hi ? 26 : 12, Math.PI).rotateY(Math.PI / 2).rotateX(-Math.PI / 2).translate(sg * xK(j), 0, 0));
    const zR = Math.min(0.0105, 0.145 / NL * 0.98); for (const sg of [-1, 1]) for (const y of [1, -1]) for (let j = 0; j < NL; j++) for (const [r, c, z] of [[zR, "#8f3f46", 0.001], [zR * 0.78, "#f3b0a8", 0.0018]]) zankeR.push(barva(krpa((u, v, p) => { const a = TAU * u; p.set(sg * xK(j) + Math.cos(a) * r * (1 - v), y * (rA(xK(j)) + 0.0125) + Math.sin(a) * r * (1 - v), z); }, hi ? 14 : 8, 1), c));
    // prečni rezi: ovoji kot spirala, v sredini akson
    const cel = [0, TAU], precni = [], pike = [];
    for (const [x, sg, [f0, f1]] of [[XR, -1, SPR], [1, 1, cel], [-1, -1, ZAD]]) {
      const r0 = rA(x), ns = hi ? (f1 - f0 > 4 ? 64 : 34) : 18, pas = (a, b, c) => precni.push(barva(usmeri(krpa((u, v, p) => { const fi = f0 + (f1 - f0) * u, A = a(fi), R = A + (b(fi) - A) * v; p.set(x, -Math.sin(fi) * R, Math.cos(fi) * R); }, ns, 1), v3(sg, 0, 0)), c));
      pas(() => 0, () => r0 - 0.01, AX); pas(() => r0 - 0.01, () => r0, "#8f7fe0");
      const R0 = r0 + 0.006, R1 = R0 + NL * TL, sp = (j) => (fi) => omeji(R0 + TL * (j - 1 + (fi + Math.PI / 2) / TAU), R0, R1);
      for (let j = 0; j <= NL; j++) { pas(sp(j), sp(j + 0.66), "#fdf5df"); pas(sp(j + 0.66), sp(j + 1), "#9c7a45"); }
      pas(() => R1, () => rZun(x), "#d98f8a");
      const D = hi ? 0.03 : 0.048; for (let a = -10; a <= 10; a++) for (let b = -10; b <= 10; b++) { const y = (a + b / 2) * D + (rnd() - 0.5) * D * 0.4, z = b * D * 0.866 + (rnd() - 0.5) * D * 0.4; if (Math.hypot(y, z) < r0 - 0.03 && (f1 - f0 > 4 || z * (x > 0 ? 1 : -1) > 0.012)) pike.push(lega(v3(x + sg * 0.002, y, z), zas(v3(0, 1, 0), sg * Math.PI / 2), (a * b) % 5 === 0 ? 0.0062 : 0.0035)); }
    }
    const mielR = dodaj(g, geo(trakovi, precni), rezMat());
    const zankeM = dodaj(g, V.zdruzi(zanke), mat("#e08a86")), zankeP = dodaj(g, geo(zankeR.map((m) => usmeri(m, Z))), rezMat());
    // akson: membrana, vsebina, citoskelet
    const fA = (x, y) => Math.abs(y) - rA(x), DA = (x, y) => { const a = Math.max(0, zlij(-fA(x, y) - 0.012, XR - x, 0.03)); return 0.15 * (1 - Math.exp(-0.95 * a / 0.15)); };
    const [aM, aN] = plasti(obdrzi(ravna(-1, XR, -0.3, 0.3, hi ? 0.02 : 0.04), fA), fA, [[0.003, "#5b3fb0"], [0.009, "#ded6ff"], [0.012, "#5b3fb0"]]);
    const aksRob = dodaj(g, geo(aM), rezMat()), aksoplazma = dodaj(g, vglobi(aN, DA), mat(AX)), aksZad = dodaj(g, cev(os, 1 - 0.08, 1.08, (s) => rA(s - 1), 6, hi ? 24 : 12, ...ZAD), mat("#2fc9b4"));
    const nit = (k, z) => { const T = []; for (let i = 0; i <= 26; i++) { const x = -1 + (XR + 0.995) * i / 26, y = k * (rA(x) - 0.03) + 0.004 * Math.sin(x * 11 + k * 30); T.push(v3(x, y, -Math.max(0.004, DA(x, y) * z))); } return new THREE.CatmullRomCurve3(T); };
    const nf = [], mt = []; const nN = hi ? 17 : 9; for (let i = 0; i < nN; i++) { const k = -0.92 + 1.84 * i / (nN - 1); (i % 3 === 1 ? mt : nf).push(nit(k, 0.55 + 0.2 * (i % 2))); }
    const nfM = V.vlakna(nf, 0.0028, "#c9b6ff", { sij: 0.15, seg: hi ? 60 : 30, rad: hi ? 5 : 3 }), mtM = V.vlakna(mt, 0.0062, B.citoskelet, { sij: 0.3, seg: hi ? 60 : 30, rad: hi ? 6 : 4 }); g.add(nfM, mtM);
    const pikeM = primerki(g, new THREE.CircleGeometry(1, hi ? 10 : 6), mat("#ffe08a"), pike);
    const mitL = [[-0.62, 0.42, 1], [-0.24, -0.35, 0.8], [0.27, 0.3, 0.7], [-0.86, -0.5, 0.9]].map(([x, k, m]) => { const y = k * rA(x); return lega(v3(x, y, -Math.max(0.022, DA(x, y) * 0.35)), zas(Z, 0.05), m); }); // 0,5 × 2 µm, prava velikost
    const mitoM = primerki(g, new THREE.CapsuleGeometry(0.0195, 0.12, q(6), q(14)).rotateZ(Math.PI / 2), mat(B.mitohondrij), mitL);
    const vezM = []; for (let i = 0; i < (hi ? 26 : 12); i++) { const p = mt[i % mt.length].getPointAt(0.04 + 0.92 * rnd()); vezM.push(lega(p.add(v3(0, 0.009, 0.004)), null, 0.8 + 0.4 * rnd())); }
    const vez = primerki(g, new THREE.IcosahedronGeometry(0.0055, 1), mat(B.mesicki), vezM);
    // zažemek: Na⁺-kanalčki, mikrovili Schwannovih celic, bazalna lamina; K⁺-kanalčki pod mielinom
    const naK = [], kK = [], mv = [], krogla = (x, fi, r) => os.ob(x + 1, fi, r), nor = (fi) => krogla(0, fi, 1).normalize();
    for (let i = 0; i < (hi ? 150 : 60); i++) { const fi = i % 5 === 0 ? (i % 2 ? Math.PI / 2 + 0.02 : Math.PI * 1.5 - 0.02) : ZAD[0] + Math.PI * rnd(), x = (rnd() - 0.5) * 2 * XZ * 0.92; naK.push({ p: krogla(x, fi, rA(x) + 0.003), n: nor(fi) }); }
    for (const sg of [-1, 1]) for (let i = 0; i < (hi ? 44 : 20); i++) { const x = sg * (0.35 + 0.095 * rnd()), fi = (i % 2 ? Math.PI / 2 + 0.03 + 0.1 * rnd() : Math.PI * 1.5 - 0.03 - 0.1 * rnd()); kK.push({ p: krogla(x, fi, rA(x) + 0.002), n: nor(fi) }); }
    const naM = V.beljakovine(naK, "#0fa39a", 0.0062, { visina: 1.5 }), kM = V.beljakovine(kK, "#d8455f", 0.0055, { visina: 1.2 }); g.add(naM, kM);
    for (let i = 0; i < (hi ? 120 : 44); i++) { const fi = ZAD[0] + 0.03 + (Math.PI - 0.06) * rnd(), sg = i % 2 ? 1 : -1, x = sg * XZ * (0.15 + 0.7 * rnd()), n = nor(fi).addScaledVector(v3(1, 0, 0), sg * 0.25).normalize(); mv.push(lega(krogla(x, fi, RAN + 0.034), new THREE.Quaternion().setFromUnitVectors(v3(0, 1, 0), n), v3(1, 0.8 + 0.5 * rnd(), 1))); }
    const mikro = primerki(g, new THREE.CapsuleGeometry(0.0033, 0.03, 3, hi ? 7 : 5), mat("#f0b0a4"), mv);
    const rBL = (x) => Math.max(rZun(x) + 0.007, 0.24 + 0.02 * Math.cos(x * 9)), lamina = dodaj(g, cev(os, 0.72, 1.28, (s) => rBL(s - 1), q(30), hi ? 30 : 16, ...ZAD), mat("#8fa6c9", { side: THREE.DoubleSide, roughness: 0.8 }));
    // ---- deli ----
    const naRezu = (x, y) => blizu(x, y, 0);
    del("akson", "Akson (nevrit)", "V zažemku je gol in zožen (pri debelih aksonih na približno polovico). V njem so nevrofilamenti in mikrotubuli, po katerih potujejo mešički in mitohondriji.", "#7f95ff", [aksoplazma, aksRob], vrh(aksoplazma, naRezu(-0.5, 0.03)), cilji);
    del("mielinska-ovojnica", "Mielinska ovojnica", "Membrana Schwannove celice, zavita v spiralo: svetle maščobne plasti in temne črte, kjer se membrani stikata. Tu je ovojev malo, pri tako debelem vlaknu jih je v resnici okoli sto.", B.mielin, [mielR], vrh(mielR, naRezu(-0.75, 0.38)), cilji);
    del("paranodij", "Zanke ob zažemku (paranodij)", "Vsak ovoj mielina se ob zažemku konča s citoplazemsko zanko, pritrjeno na akson; najbolj zunanji ovoj se konča najbliže zažemku. Zanke tesnijo, da tok ne uhaja pod mielin.", "#e08a86", [zankeM, zankeP], vrh(zankeP, naRezu(-0.2, 0.2)), cilji);
    del("schwannova-celica", "Schwannova celica (zunanji sloj)", "Zunanji del Schwannove celice s citoplazmo; celica obdaja en sam odsek enega aksona. Jedro je na sredini odseka, zato ga tu ni videti.", "#e3cfa9", [zun], vrh(zun, blizu(0.72, 0.1, 0.5)), cilji);
    del("ranvierjev-zazemek", "Ranvierjev zažemek", "Okoli 1 µm dolg gol del aksona. V membrani je zelo veliko natrijevih kanalčkov: ko se odprejo, Na⁺ vdre v akson in impulz se tu obnovi.", "#2fc9b4", [naM, aksZad], naK.filter((k) => Math.abs(k.p.z) < 0.02).sort((a, b) => b.p.y - a.p.y)[0].p, cilji);
    del("kalijevi-kanalcki", "Kalijevi kanalčki", "Ležijo ob zažemku pod mielinom; skoznje K⁺ izhaja iz aksona in pomaga vzdrževati mirovni potencial.", "#d8455f", [kM], kK.filter((k) => k.p.x < 0 && k.p.y > 0).sort((a, b) => b.p.z - a.p.z)[0].p, cilji);
    del("mikrovili", "Mikrovili Schwannovih celic", "Drobni izrastki obeh sosednjih Schwannovih celic, ki segajo do gole membrane zažemka.", "#f0b0a4", [mikro], vrh(mikro, naRezu(0, RAN + 0.05)), cilji);
    del("bazalna-lamina", "Bazalna lamina", "Tanka plast beljakovin, ki obdaja Schwannove celice in neprekinjeno teče tudi čez zažemek.", "#8fa6c9", [lamina], vrh(lamina, blizu(0.02, 0.24, 0)), cilji, { ovoj: false });
    del("citoskelet", "Nevrofilamenti in mikrotubuli", "Nevrofilamenti (tanki) določajo debelino aksona in so v zažemku bolj na gosto; mikrotubuli (debelejši) so tiri za prevoz. Oboji so narisani debelejše.", B.citoskelet, [mtM, nfM, pikeM], vrh(mtM, (p) => -Math.abs(p.x + 0.42) + 0.4 * p.z), cilji);
    del("mitohondriji", "Mitohondriji", "Dajejo ATP za črpalke, ki po impulzu vrnejo ione skozi membrano.", B.mitohondrij, [mitoM], vrh(mitoM, blizu(-0.62, 0.42 * rA(-0.62), 0.1)), cilji);
    del("mesicki", "Prenašalni mešički", "Potujejo po mikrotubulih od celičnega telesa do končičev in nazaj.", B.mesicki, [vez], vrh(vez, (p) => p.z - 0.2 * Math.abs(p.x + 0.4)), cilji);
    // Na⁺ vdre v akson ob impulzu
    const ioni = []; for (let i = 0; i < (hi ? 44 : 24); i++) { const s = i % 2 ? 1 : -1, x = (rnd() - 0.5) * XZ * 1.7; ioni.push([v3(x, s * (RAN + 0.06 + 0.02 * rnd()), 0.006), v3(x * 2 + (rnd() - 0.5) * 0.25, s * (0.02 + 0.09 * rnd()), 0.002), rnd() * 0.25]); }
    return { g, ioni, naK, kK, zanke: { xK, NL }, obseg: { rA, rZun, XZ } };
  }

  // =====================================================================================================================
  // SINAPSA: končič na mišičnem vlaknu v prerezu (1 enota = 2,2 µm); zgradi se ob prvem prikazu
  // =====================================================================================================================
  const uS = 1 / 2.2, SPR = 0.05 * uS, RVEZ = 0.0225 * uS; // špranja 50 nm, mešički 45 nm
  const elipsoid = (x, y, z, a, b, c) => { const p = x / a, r = y / b, s = z / c, k = Math.sqrt(p * p + r * r + s * s), l = Math.sqrt((p / a) ** 2 + (r / b) ** 2 + (s / c) ** 2); return l < 1e-6 ? -Math.min(a, b, c) : k * (k - 1) / l; };
  const kroglaS = (x, y, z) => elipsoid(x, y, z, 0.98, 0.98, 0.6); // izrez tkiva
  const VR0 = v3(0.12, 0.4, 0), VR1 = v3(0.4, 1.15, -0.02);
  const fT = (x, y, z = 0) => { const t = omeji(((x - VR0.x) * (VR1.x - VR0.x) + (y - VR0.y) * (VR1.y - VR0.y)) / ((VR1.x - VR0.x) ** 2 + (VR1.y - VR0.y) ** 2), 0, 1), c = Math.hypot(x - VR0.x - (VR1.x - VR0.x) * t, y - VR0.y - (VR1.y - VR0.y) * t, z) - 0.135; return zlij(elipsoid(x, y - 0.17, z, 0.68, 0.37, 0.46) + 0.006 * Math.sin(x * 13 + 1), c, 0.16); }; // končič 3 µm in akson 0,6 µm
  const fM0 = (x, y, z = 0) => -zlij(-(y - 0.09 - 0.05 * Math.cos(x * 2.2)), fT(x, y, z) - SPR, 0.05); // mišica z žlebom pod končičem
  // gube: vdolbine pod špranjo, 0,5–0,65 µm globoke
  const GUBE = Array.from({ length: 9 }, (_, i) => { const x = -0.52 + i * 0.13, p = v3(x, -0.1, 0); naNivo((a, b, c) => fT(a, b, c), p, SPR, 6); for (let k = 0; k < 6; k++) { p.x = x; p.y -= (fT(p.x, p.y) - SPR) * -1; } gradient((a, b, c) => fT(a, b, c), p); const n = v3(_g.x * 0.45, _g.y, 0).normalize(); return { p: p.clone(), n, L: (0.5 + 0.15 * rnd()) * uS, f: rnd() * 6 }; });
  const osGube = (g, t) => g.p.clone().addScaledVector(g.n, t * g.L).add(v3(0.012 * Math.sin(t * 5 + g.f) * t, 0, 0));
  for (const g of GUBE) g.T = Array.from({ length: 9 }, (_, i) => osGube(g, i / 8 * 1.08 - 0.08));
  const doGube = (x, y) => { let m = 9; for (const g of GUBE) { if (Math.abs(x - g.p.x) > 0.16) continue; for (let i = 0; i < 8; i++) { const a = g.T[i], b = g.T[i + 1], dx = b.x - a.x, dy = b.y - a.y, t = omeji(((x - a.x) * dx + (y - a.y) * dy) / (dx * dx + dy * dy), 0, 1); m = Math.min(m, Math.hypot(x - a.x - dx * t, y - a.y - dy * t) - 0.004 * i / 8); } } return Math.min(m, 0.12) - 0.017; }; // širina gube 75–95 nm
  const fMis = (x, y, z = 0) => -zlij(-fM0(x, y, z), doGube(x, y), 0.02);
  const fSch = (x, y, z = 0) => Math.max(fT(x, y, z) - 0.092, 0.014 - fT(x, y, z), 0.014 - fM0(x, y, z));
  function zgradiSinapso() {
    const g = new THREE.Group(), cilji = ["sinapsa"], h = hi ? 0.016 : 0.03, KON = "#7683dc", SCH = "#d9a07a", MIS_S = "#8f4440", kr = (x, y) => kroglaS(x, y, 0); group.add(g);
    const osnova = obdrzi(ravna(-0.98, 0.98, -0.98, 0.98, h), kr), dvo = (s, a) => [[0.25 * s, a], [0.75 * s, "#efe6ff"], [s, a]];
    // stena od roba prereza v globino (špranja in gube so vdolbene)
    const vGlob = (m, rob, f, dz, c) => { const r = mreza([], [], [], []); _c.set(c); for (const [a, b] of rob) { const A = v3(m.P[a * 3], m.P[a * 3 + 1], 0), D = v3(m.P[b * 3], m.P[b * 3 + 1], 0); if (kroglaS(A.x, A.y, 0) > -0.004) continue; const n = gradient(f, A.clone().add(D).multiplyScalar(0.5)).clone().setZ(0).normalize(), z = r.P.length / 3, s = D.clone().sub(A).cross(v3(0, 0, -dz)).dot(n) > 0; for (const p of [A, D]) for (const k of [0, -dz]) { r.P.push(p.x, p.y, k); r.N.push(n.x, n.y, 0); r.C.push(_c.r, _c.g, _c.b); } if (s) r.I.push(z, z + 2, z + 3, z, z + 3, z + 1); else r.I.push(z, z + 3, z + 2, z, z + 1, z + 3); } return r; };
    const GL = 0.07;
    // končič
    const MITK = [[-0.4, 0.17, 0.3, 0.16, 0.07], [0.37, 0.17, -0.5, 0.17, 0.068], [-0.09, 0.375, 0.16, 0.145, 0.062]], MITM = [[-0.36, -0.625, 0.1, 0.17, 0.058], [0.28, -0.635, -0.06, 0.2, 0.06]], stadij = (l) => l.map(([x, y, k, L, r]) => vMitu({ x, y }, k, L, r)), mk = stadij(MITK), mm = stadij(MITM);
    const brez = (m, f) => f.reduce((a, x) => prerezi(a, x).zunaj, m);
    const kT = prerezi({ ...osnova, P: osnova.P.slice(), N: osnova.N.slice() }, fT), [obT, notT] = plasti(kT.noter, fT, dvo(0.011, "#4a3cae"));
    const DT = (x, y) => { const a = Math.max(0, zlij(-fT(x, y) - 0.011, -kr(x, y), 0.03)); return 0.17 * (1 - Math.exp(-0.95 * a / 0.17)); };
    const konRob = dodaj(g, geo(obT, vGlob(kT.noter, kT.rob, fT, GL, "#4a3cae")), rezMat()), konNotri = dodaj(g, vglobi(brez(notT, mk), DT), mat("#4a4099"));
    // Schwannova celica nad končičem
    const [obS, notS] = plasti(obdrzi(kT.zunaj, fSch), fSch, dvo(0.008, "#8a5636")), schRez = dodaj(g, geo(obS, barva(notS, SCH)), rezMat());
    // mišica z gubami
    const kM = prerezi(kT.zunaj, fMis), [obM, notM] = plasti(kM.noter, fMis, dvo(0.01, "#7c2430")), DMm = (x, y) => { const a = Math.max(0, zlij(-fMis(x, y) - 0.01, -kr(x, y), 0.03)); return 0.045 * (1 - Math.exp(-0.9 * a / 0.045)); };
    const misRob = dodaj(g, geo(obM, vGlob(kM.noter, kM.rob, fMis, GL, "#c4606a")), rezMat()), misNotri = dodaj(g, vglobi(brez(notM, mm), DMm), mat(MIS_S));
    // dno špranje in gub, v njem bazalna lamina z acetilholinesterazo
    const spr = obdrzi(kM.zunaj, (x, y) => Math.max(Math.min(fT(x, y) - SPR * 1.7, doGube(x, y) - 0.012), fM0(x, y) - SPR * 1.6 - 0.02, 0.002 - fMis(x, y))), dol = (m, z) => ({ ...m, P: m.P.map((x, i) => (i % 3 === 2 ? x - z : x)) });
    const dno = dodaj(g, barva(dol(spr, GL), "#2a1f52"), rezMat({ roughness: 0.85, clearcoat: 0 })), lamK = GUBE.map((u) => new THREE.CatmullRomCurve3(u.T.slice(1, 8).map((p) => p.clone().setZ(-0.028))));
    { const T = []; for (let i = 0; i <= 40; i++) { const p = v3(-0.6 + 0.03 * i, -0.1, 0); for (let k = 0; k < 12; k++) p.y += fT(p.x, p.y) - SPR * 0.55; T.push(p.setZ(-0.028)); } lamK.push(new THREE.CatmullRomCurve3(T)); }
    const lamina = V.vlakna(lamK, 0.0034, "#d8c98a", { sij: 0.1, seg: hi ? 60 : 30, rad: hi ? 5 : 3 }); g.add(lamina);
    // zadnja stran izreza: mišica in Schwannova celica (telesi brez gub); zadaj rob celice sega malo v mišico, da ni reže
    const zadaj = (f, c) => dodaj(g, obdrzi(polje((x, y, z) => -zlij(-f(x, y, z), -kroglaS(x, y, z), 0.04), [], hi ? 0.1 : 0.12).mreza(hi ? 0.025 : 0.06, [-1.05, 1.05, -1.05, 1.05, -0.7, 0.01]), (x, y, z) => z), mat(c));
    const misZad = zadaj((x, y, z) => fM0(x, y, z), MIS_S), schZad = zadaj((x, y, z) => Math.max(fT(x, y, z) - 0.092, 0.014 - omeji(-z - GL - 0.005, 0, 0.06) - fM0(x, y, z)), SCH);
    const mitoK = dodaj(g, geo(...MITK.map(([x, y, k, L, r]) => odprtMito(v3(x, y, -0.001), k, L, r, 6)), ...MITM.map(([x, y, k, L, r]) => odprtMito(v3(x, y, -0.001), k, L, r, 7))), rezMat());
    // aktivne cone nad ustji gub; ob vsaki sta pripravljena dva mešička
    const cone = [], dok = [], kalcij = [];
    for (const { p } of GUBE.slice(1, 8)) { const c = naNivo(fT, p.clone(), -0.014, 6), n = gradient(fT, c).clone().normalize(), t = v3(-n.y, n.x, 0); cone.push(lega(c.clone().setZ(-0.0065), zasuk(t, n), 1)); for (const s of [-1, 1]) { dok.push({ p: c.clone().addScaledVector(t, s * 0.022).addScaledVector(n, -(RVEZ - 0.0015)).setZ(-RVEZ - 0.002), n: n.clone() }); kalcij.push({ p: c.clone().addScaledVector(t, s * 0.036).addScaledVector(n, 0.012), n: n.clone() }); } }
    const coneM = primerki(g, new THREE.SphereGeometry(1, q(12), q(8)).scale(0.0155, 0.0062, 0.0062), mat("#160c40"), cone);
    // mikrotubuli: snop iz aksona gre med mitohondrijema in se v končiču razpre; mešički se jim izognejo
    const mtK = [[[0.28, 0.9], [0.215, 0.74], [0.145, 0.55], [0.099, 0.4], [0.082, 0.28], [0.02, 0.17], [-0.07, 0.09]], [[0.31, 0.89], [0.25, 0.72], [0.18, 0.54], [0.12, 0.4], [0.1, 0.27], [0.07, 0.15], [0.04, 0.05]],
      [[0.345, 0.88], [0.285, 0.71], [0.215, 0.53], [0.142, 0.4], [0.118, 0.27], [0.125, 0.15], [0.14, 0.05]], [[0.38, 0.86], [0.32, 0.7], [0.25, 0.53], [0.165, 0.4], [0.137, 0.27], [0.18, 0.13], [0.24, 0.03]]].map((T) => new THREE.CatmullRomCurve3(T.map(([x, y]) => v3(x, y, -omeji(DT(x, y) * 0.3, 0.004, 0.02)))));
    const mtT = mtK.flatMap((k) => k.getSpacedPoints(60)), mt = V.vlakna(mtK, 0.0052, B.citoskelet, { sij: 0.3 }); g.add(mt);
    // mešički: gosto ob aktivnih conah, redkeje više
    const vez = [], mreza2 = new Map(), KV = 0.024, prazen = (p) => { const i = Math.floor(p.x / KV), j = Math.floor(p.y / KV); for (let a = i - 1; a <= i + 1; a++) for (let b = j - 1; b <= j + 1; b++) for (const e of mreza2.get(a * 1000 + b) || []) if (e.distanceToSquared(p) < (2 * RVEZ) ** 2) return false; const k = i * 1000 + j; if (mreza2.has(k)) mreza2.get(k).push(p); else mreza2.set(k, [p]); return true; };
    dok.forEach((d) => prazen(d.p));
    const cs = cone.map((m) => v3().setFromMatrixPosition(m));
    for (let t = 0; t < 26000 && vez.length < (hi ? 640 : 230); t++) {
      const x = -0.68 + 1.36 * rnd(), y = -0.2 + 0.74 * rnd(), f = fT(x, y); if (f > -0.011 - RVEZ * 1.3 || mk.some((m) => m(x, y) < RVEZ * 1.3) || mtT.some((m) => (m.x - x) ** 2 + (m.y - y) ** 2 < (RVEZ + 0.007) ** 2)) continue;
      let d = 9; for (const c of cs) d = Math.min(d, Math.hypot(c.x - x, c.y - y)); if (rnd() > 0.06 + Math.exp(-((d / 0.12) ** 2))) continue;
      const D = DT(x, y), p = v3(x, y, -RVEZ - 0.002 - rnd() * Math.max(0, D - RVEZ)); if (cs.some((c) => c.distanceTo(p) < 0.026) || !prazen(p)) continue; vez.push(p);
    }
    const vezG = new THREE.IcosahedronGeometry(RVEZ, hi ? 2 : 1), vezMat = mat(B.mesicki), pros = primerki(g, hi ? new THREE.IcosahedronGeometry(RVEZ, 1) : vezG, vezMat, vez.map((p) => lega(p))), pripr = primerki(g, vezG, vezMat, dok.map((d) => lega(d.p)), 0.05);
    const kanCa = V.beljakovine(kalcij.map((k) => ({ p: k.p.clone().setZ(-0.012), n: k.n })), "#c9e85a", 0.0062, { visina: 1.6 }); g.add(kanCa);
    // receptorji za acetilholin: na grebenih med gubami in ob ustjih
    const rec = []; for (let x = -0.6; x <= 0.6; x += hi ? 0.0115 : 0.02) { const p = v3(x, -0.12, 0); for (let k = 0; k < 10; k++) p.y += (fT(p.x, p.y) - SPR) * 1; if (doGube(p.x, p.y) < 0.004 || fM0(p.x, p.y) > 0.02) continue; const w = naNivo(fMis, p.clone(), 0, 6); w.z = 0; const n = gradient(fMis, w).clone().setZ(0).normalize(); for (const z of [-0.007, -0.026, -0.045]) rec.push({ p: w.clone().addScaledVector(n, 0.002).setZ(z), n }); }
    const recM = V.beljakovine(rec, "#5fe08a", 0.0056, { visina: 1.35, razp: 0.15 }); g.add(recM);
    // mikrotubuli v aksonu, miofibrila: debela in tanka vlakna na obeh straneh Z-linije
    const palice = [], zL = 1.05 / 2, w = (y) => Math.sqrt(Math.max(0, 0.94 ** 2 - y * y)), pal = (x0, x1, y, r, c) => { const a = Math.max(x0, -w(y)), b = Math.min(x1, w(y)); if (b - a > 0.03) { const c0 = new THREE.CapsuleGeometry(r, b - a - 2 * r, 2, hi ? 7 : 5).rotateZ(Math.PI / 2).translate((a + b) / 2, y, -0.004 - r), m = mreza([...c0.attributes.position.array], [...c0.attributes.normal.array], [...c0.index.array]); c0.dispose(); palice.push(barva(m, c)); } };
    for (let i = 0; i < 6; i++) { const y = -0.735 - i * 0.036; for (const k of [-1, 1]) pal(k * zL - 0.364, k * zL + 0.364, y, 0.0075, "#5c1220"); for (const dy of [-0.012, 0.012]) pal(-0.455, 0.455, y + dy, 0.003, "#ffb59a"); }
    { const c0 = new THREE.CapsuleGeometry(0.008, 0.2, 3, 8).translate(0, -0.825, -0.011), m = mreza([...c0.attributes.position.array], [...c0.attributes.normal.array], [...c0.index.array]); c0.dispose(); palice.push(barva(m, "#3d0b16")); }
    const fibrila = dodaj(g, geo(palice), rezMat());
    // ---- deli ----
    del("sinapticni-koncici", "Sinaptični končič", "Odebeljeni konec aksona, tu v prerezu: v njem so mešički s prenašalcem acetilholinom in mitohondriji. Ko prispe impulz, vanj vdre Ca²⁺.", KON, [konNotri, konRob], vrh(konNotri, blizu(0.05, 0.12, 0.2)), cilji);
    del("sinapticni-mesicki", "Sinaptični mešički", "Mehurčki s premerom okoli 45 nm, v vsakem je več tisoč molekul acetilholina. Ko vdre Ca²⁺, se zlijejo z membrano in ga izločijo v špranjo.", B.mesicki, [pros, pripr], vrh(pripr, (p) => p.z - Math.abs(p.x)), cilji);
    del("aktivne-cone", "Aktivne cone", "Mesta na membrani končiča, kjer se mešički sprostijo; ob njih so kalcijevi kanalčki. Ležijo nasproti ustjem gub.", "#c9e85a", [coneM, kanCa], vrh(coneM, blizu(0.13, -0.2, 0.05)), cilji);
    del("sinapticna-spranja", "Sinaptična špranja", "Okoli 50 nm široka reža med končičem in mišico. V njej je bazalna lamina z encimom, ki acetilholin hitro razgradi, zato se signal konča.", "#d8c98a", [dno, lamina], vrh(lamina, blizu(GUBE[4].T[4].x, GUBE[4].T[4].y, 0)), cilji, { ovoj: false });
    del("receptorji", "Receptorji za acetilholin", "Kanalčki na grebenih gub mišične membrane. Ko se nanje veže acetilholin, se odprejo, Na⁺ vdre v vlakno in sproži mišični impulz.", "#5fe08a", [recM], rec.filter((r) => r.p.z > -0.01).sort((a, b) => Math.abs(a.p.x) - Math.abs(b.p.x))[0].p, cilji);
    del("stikovne-gube", "Gube mišične membrane", "Pod špranjo se membrana mišičnega vlakna globoko naguba; gube okrepijo odziv in zagotovijo, da vsak impulz sproži krčenje.", "#c4606a", [misRob], vrh(misRob, (p) => -Math.abs(p.x - 0.1) - 0.3 * Math.abs(p.y + 0.4) + p.z), cilji, { ovoj: false });
    del("misicno-vlakno", "Skeletno mišično vlakno", "Tarča gibalnega nevrona; končič leži v plitvem žlebu na njegovi površini.", MIS_S, [misNotri, misZad], vrh(misNotri, blizu(0.72, -0.3, 0)), cilji);
    del("miofibrila", "Miofibrila", "Tanka (aktinska) vlakna so pritrjena na Z-linijo (temna prečna črta), debela (miozinska) ležijo med njimi. Ob impulzu zdrsnejo med seboj in vlakno se skrči.", "#e08a78", [fibrila], vrh(fibrila, blizu(0, -0.75, 0.05)), cilji);
    del("mitohondriji", "Mitohondriji", "V prerezu so vidni grebeni notranje membrane. Dajejo ATP za črpalke in za polnjenje mešičkov.", B.mitohondrij, [mitoK], vrh(mitoK, blizu(MITK[0][0], MITK[0][1], 0)), cilji);
    del("koncna-schwannova-celica", "Končna Schwannova celica", "Pokriva končič z zgornje strani in ga varuje; med končič in mišico ne sega.", SCH, [schRez, schZad], vrh(schRez, blizu(-0.5, 0.52, 0)), cilji, { ovoj: false });
    del("citoskelet", "Mikrotubuli", "Po njih mešički in mitohondriji pripotujejo iz celičnega telesa.", B.citoskelet, [mt], vrh(mt, blizu(0.27, 0.72, 0.1)), cilji);
    return { g, mtK, mk, dok, vez, rec, cs, pripr, kalcij, GL };
  }

  // =====================================================================================================================
  // SIGNAL: sinapse → telo → začetni odsek → zažemek za zažemkom → končiči → mišica
  // =====================================================================================================================
  const sijMat = (c, a = 0.6) => { const m = new THREE.MeshBasicMaterial({ color: c, transparent: true, opacity: a, blending: THREE.AdditiveBlending, depthWrite: false }); odpad.push(m); return m; };
  const NIC = 1e-4, KORAK = 0.26, ZAC_T = 0.85; // s: premor med zažemki, čas proženja v začetnem odseku
  const utrip = (tau, t, s) => Math.exp(-(((tau - t) / s) ** 2));
  const dodajSij = (kam, g, m, n) => { const x = new THREE.InstancedMesh(g, m, n); x.visible = false; x.frustumCulled = false; x.raycast = () => {}; kam.add(x); return x; };
  const vir = sinapse.filter((s) => !s.spred && fRez(s.p.x, s.p.y) > 0.02).filter((_, i, a) => i % Math.ceil(a.length / 14) === 0);
  // [točka, polmer, čas, trajanje]: vrstni red je smer signala
  const POT_AP = [
    ...vir.map((s, i) => ({ kaj: "sinapsa", p: s.p, r: 0.026, t: 0.1 + 0.02 * i, s: 0.13 })), { kaj: "telo", p: S, r: 0.2, t: 0.55, s: 0.16 }, { kaj: "zacetni-odsek", p: naOsi(0.46), r: 0.062, t: ZAC_T, s: 0.1 },
    ...zazemki.map((s, i) => ({ kaj: "zazemek", p: aks.at(s - (i === N_OD - 1 ? 0.005 : 0)).P, r: 0.055, t: ZAC_T + KORAK * (i + 1), s: 0.1 })), ...koncici.map((p) => ({ kaj: "koncic", p, r: 0.031, t: ZAC_T + KORAK * (N_OD + 0.8), s: 0.13 })),
  ];
  const T_MIS = ZAC_T + KORAK * (N_OD + 1.5), KONEC = T_MIS + 1.1;
  const apSij = dodajSij(glavni, new THREE.SphereGeometry(1, q(16), q(12)), sijMat(0x47d4ff, 0.5), POT_AP.length), misSij = dodajSij(glavni, new THREE.TorusGeometry(1, 0.075, 6, q(48)).rotateY(Math.PI / 2), sijMat(0xffb060, 0.55), 4);
  let stMielin = null, stSinapsa = null;
  const postavi = (m, i, p, s) => { o.position.copy(p); o.quaternion.identity(); if (s.isVector3) o.scale.copy(s); else o.scale.setScalar(Math.max(NIC, s)); o.updateMatrix(); m.setMatrixAt(i, o.matrix); };
  const _p = v3(), _s = v3();
  // tau: sekunde od pritiska; mirno (gibanje: false) pokaže vso pot naenkrat
  function signalGlavni(tau, mirno) {
    POT_AP.forEach((a, i) => postavi(apSij, i, a.p, a.r * (mirno ? 0.75 : utrip(tau, a.t, a.s)) * (a.kaj === "telo" && mirno ? 0.4 : 1)));
    for (let i = 0; i < 4; i++) { const k = i >> 1, u = mirno ? 0.3 : omeji((tau - T_MIS) / 1.0, 0, 1), x = 0.02 + (i % 2 ? 1 : -1) * (0.02 + 0.48 * u), viden = mirno || (u > 0 && u < 1); postavi(misSij, i, _p.set(x, MIS[k].y, MIS[k].z), viden ? _s.set(0.25, 1, 1).multiplyScalar(rMis(k, x) + 0.002) : NIC); }
    apSij.instanceMatrix.needsUpdate = misSij.instanceMatrix.needsUpdate = true;
  }
  const T_NA = 0.35; // v povečavi zažemka: Na⁺ vdre, ko impulz priskoči
  function signalMielin(tau, mirno) {
    const st = stMielin;
    st.ioni.forEach(([a, b, z], i) => { const u = mirno ? 0.6 : gladko(T_NA + z, T_NA + z + 0.55, tau); postavi(st.na, i, _p.copy(a).lerp(b, u), mirno || (tau > 0.02 && tau < 1.7) ? 1 : NIC); });
    const m = mirno ? 0.7 : utrip(tau, T_NA + 0.28, 0.24); postavi(st.sij, 0, _p.set(0, 0, 0.01), m < 0.02 ? NIC : _s.set(0.16, 0.24, 0.1).multiplyScalar(m));
    st.na.instanceMatrix.needsUpdate = st.sij.instanceMatrix.needsUpdate = true;
  }
  const T_CA = 0.45, T_ZLIT = 0.8, T_VEZ = 1.35; // sinapsa: Ca²⁺ vdre, mešički se zlijejo, prenašalec doseže receptorje
  function signalSinapsa(tau, mirno) {
    const st = stSinapsa, t = mirno ? 1.2 : tau;
    for (let i = 0; i < 6; i++) { const u = omeji(t / T_CA, 0, 1.2) - i * 0.04, y = 0.95 - 0.62 * u; postavi(st.ap, i, _p.set(VR0.x + (VR1.x - VR0.x) * (y - VR0.y) / (VR1.y - VR0.y), y, -0.01), mirno ? NIC : u > 0 && t < T_CA + 0.15 ? 0.12 - i * 0.012 : NIC); }
    st.dok.forEach((d, i) => { // mešiček se zlije z membrano, pozneje ga nadomesti nov
      const z = gladko(T_ZLIT, T_ZLIT + 0.22, t), n = gladko(2.2, 2.8, t); postavi(st.pripr, i, _p.copy(d.p).addScaledVector(d.n, RVEZ * 0.7 * z * (1 - n)), Math.max(1 - z, n));
    });
    st.ca.forEach(([a, b, z], i) => { const u = gladko(T_CA + z, T_CA + z + 0.3, t); postavi(st.caM, i, _p.copy(a).lerp(b, u), t > T_CA - 0.1 && t < 1.9 ? 1 : NIC); });
    st.ach.forEach(([a, b, z], i) => { const u = gladko(T_ZLIT + 0.12 + z, T_VEZ + z, t); postavi(st.achM, i, _p.copy(a).lerp(b, u), t > T_ZLIT + 0.1 && t < 2.1 ? 1 : NIC); });
    const m = mirno ? 0.8 : gladko(T_VEZ - 0.05, T_VEZ + 0.2, t) * (1 - gladko(1.95, 2.3, t)); st.tarce.forEach((r, i) => postavi(st.recSij, i, r.p, 0.017 * m));
    for (const x of [st.ap, st.pripr, st.caM, st.achM, st.recSij]) x.instanceMatrix.needsUpdate = true;
  }
  function pripraviMielin() {
    const st = (stMielin = zgradiMielin());
    st.na = dodajSij(st.g, new THREE.SphereGeometry(0.0085, q(12), q(8)), mat("#ffb02e", { emissive: 0x7a4200 }), st.ioni.length); st.sij = dodajSij(st.g, new THREE.SphereGeometry(1, q(24), q(16)), sijMat(0x47d4ff, 0.5), 1);
  }
  function pripraviSinapso() {
    const st = (stSinapsa = zgradiSinapso()), kr = (r) => new THREE.SphereGeometry(r, q(10), q(7));
    st.ca = st.kalcij.flatMap((k) => [0, 1, 2].map((i) => [k.p.clone().addScaledVector(k.n, 0.006 + 0.004 * i).setZ(0.003), k.p.clone().addScaledVector(k.n, -0.03 - 0.02 * rnd()).add(v3((rnd() - 0.5) * 0.03, 0, 0.006)), 0.05 * i]));
    st.tarce = st.rec.filter((r) => r.p.z > -0.01);
    st.ach = st.dok.flatMap((d) => { const a = d.p.clone().addScaledVector(d.n, RVEZ + 0.004).setZ(0), bl = [...st.tarce].sort((x, y) => x.p.distanceTo(a) - y.p.distanceTo(a)); return Array.from({ length: hi ? 12 : 7 }, (_, i) => [a, bl[i % Math.min(8, bl.length)].p.clone().addScaledVector(d.n, -0.006).add(v3((rnd() - 0.5) * 0.008, 0, 0.004)), rnd() * 0.12]); });
    st.caM = dodajSij(st.g, kr(0.0048), mat("#d8f56a", { emissive: 0x4a5a10 }), st.ca.length); st.achM = dodajSij(st.g, kr(0.0042), mat("#ff6fd0", { emissive: 0x6a1450 }), st.ach.length);
    st.recSij = dodajSij(st.g, kr(1), sijMat(0x8dffb0, 0.45), st.tarce.length); st.ap = dodajSij(st.g, kr(1), sijMat(0x47d4ff, 0.3), 6);
    signalSinapsa(9, false);
  }

  // ---------- nadzor ----------
  const NAST = {
    citoplazma: { tex: "fino", rf: 120, k: 0.5, b: 0.22, rough: 0.8, cc: 0.05, sheen: 0.1, lisa: 0.12, f: 20 }, nukleoplazma: { tex: "fino", rf: 160, k: 0.4, rough: 0.7, cc: 0.15 }, jedro: { tex: "zrna", rf: 170, k: 0.8 }, jedrce: { tex: "gube", rf: 260, k: 1 },
    "misicno-vlakno": { tex: "vlakna", rf: 130, k: 0.8, b: 0.25, rough: 0.6, cc: 0.25, lisa: 0.1, f: 6 }, "mielinska-ovojnica": { tex: "fino", rf: 60, k: 0.5, b: 0.12, lisa: 0.05, f: 9, ton: 0.4 },
    "celicno-telo": { tex: "fino", rf: 90, k: 0.6, rough: 0.55, cc: 0.4 }, dendriti: { tex: "fino", rf: 90, k: 0.6, rough: 0.55, cc: 0.4 }, "nisslova-telesca": { tex: null }, golgi: { tex: null },
    "schwannova-celica": { tex: "fino", rf: 40, k: 0.7 }, "sinapticni-koncici": { tex: "fino", rf: 60, k: 0.5, rough: 0.7, cc: 0.1 }, "koncna-schwannova-celica": { tex: "fino", rf: 30, k: 0.6 }, akson: { tex: "fino", rf: 60, k: 0.5, rough: 0.65, cc: 0.15 },
  };
  const UCB = {
    "celicno-telo": "#e8809a", dendriti: "#f09ab0", "aksonski-gric": "#e0708e", "zacetni-odsek": "#d85c80", akson: "#e27e98", "koncne-razvejitve": "#ec92aa", "nisslova-telesca": "#4f95e8", "mielinska-ovojnica": "#f6efc4",
    "schwannova-celica": "#7d5fd0", "ranvierjev-zazemek": "#35c4b0", "sinapticni-koncici": "#f2a65a", "sinapticni-mesicki": "#f8de72", "sinapse-drugih": "#58b368", "misicno-vlakno": "#c8574f", paranodij: "#e8a0a8", "koncna-schwannova-celica": "#a58be0", receptorji: "#58b368",
  };
  const vsi = [];
  let pogled = "prerez", zacetek = null, mirno = false, ucbenik = null;
  const obdelaj = (g, kateri) => { const novi = [...new Set(kateri.flatMap((k) => POGLEDI[k]))]; V.poliraj(g, novi, NAST); vsi.push(...novi); if (ucbenik?.vrednost) ucbenik.ob(true); };
  const SIG = { prerez: [signalGlavni, () => [apSij, misSij], KONEC], cela: [signalGlavni, () => [apSij, misSij], KONEC], mielin: [signalMielin, () => [stMielin.na, stMielin.sij], 1.8], sinapsa: [signalSinapsa, () => [stSinapsa.ap, stSinapsa.caM, stSinapsa.achM, stSinapsa.recSij], 3] };
  function pokaziSignal(v, tau) { const [f, m] = SIG[pogled]; for (const x of m()) x.visible = v; f(v ? tau : 9, v && mirno); }
  function zgradiPogled(v) {
    if (v === "mielin" && !stMielin) { pripraviMielin(); obdelaj(stMielin.g, ["mielin"]); stMielin.g.visible = false; }
    if (v === "sinapsa" && !stSinapsa) { pripraviSinapso(); obdelaj(stSinapsa.g, ["sinapsa"]); stSinapsa.g.visible = false; }
  }
  function nastaviPogled(v) {
    if (zacetek !== null || mirno) { zacetek = null; mirno = false; pokaziSignal(false); }
    zgradiPogled(v);
    pogled = v; const gl = v === "prerez" || v === "cela";
    glavni.visible = gl; pokrov.visible = v === "cela"; odprto.visible = v === "prerez";
    if (stMielin) stMielin.g.visible = v === "mielin"; if (stSinapsa) stSinapsa.g.visible = v === "sinapsa";
  }
  const MERILA = { mielin: { m: 26e-6, oznaka: "26 µm" }, sinapsa: { m: 4.4e-6, oznaka: "4,4 µm" } };
  const izbira = { tip: "izbira", id: "prikaz", oznaka: "Prikaz", moznosti: [["prerez", "Prerez"], ["cela", "Cel nevron"], ["mielin", "Mielin"], ["sinapsa", "Sinapsa"]], vrednost: "prerez", ob: nastaviPogled };
  const nadzor = [izbira, {
    tip: "gumb", id: "signal", oznaka: "Pošlji signal",
    ob: () => { if (gib) { zacetek = -1; pokaziSignal(true, 0); } else { mirno = !mirno; pokaziSignal(mirno, 0); } },
  }];
  obdelaj(glavni, ["prerez", "cela"]);
  nadzor.push((ucbenik = V.barveUcbenika(vsi, UCB)));
  // del iz povezave (?del=…) odpre prvi prikaz, ki ga ima; ujemanje kot v pregledovalniku. Povečavi se zgradita le, če ga prej ni.
  function pogledZaDel(q) {
    if (!q) return "prerez";
    for (const [v] of izbira.moznosti) { zgradiPogled(v); if (zacetnaIzbira(info.id, POGLEDI[v], q)) return v; }
    return "prerez";
  }
  const zacetni = izbira.moznosti.some(([v]) => v === ctx.zacetek?.prikaz) ? ctx.zacetek.prikaz : pogledZaDel(ctx.zacetek?.del);
  izbira.vrednost = zacetni; nastaviPogled(zacetni);
  group.userData.preizkus = { UM: 120, RS, S, J, RJ, DM, telo, fNev, fRez, veje: veje.slice(0, N_DEND), DREVESA, GRIC, ZAC, dA, sA, nOd, aks, odseki, zazemki, RAZMIK, RA, RN, RF, rAks, rMiel, MIS, rMis, koncici, RB, sinapse, RP, nisslM, mitM, golgiM, vlaknaT, POT_AP, T_MIS, KONEC, apSij, misSij, mielin: () => stMielin, sinapsa: () => stSinapsa, uM, uS, NL, xK, rL, rA, rZun, XZ, RZ, fT, fMis, fM0, doGube, GUBE, SPR, RVEZ, casi: { T_NA, T_CA, T_ZLIT, T_VEZ } };

  return {
    group, get deli() { return POGLEDI[pogled]; }, nadzor, oder: "celica",
    get merilo() { return MERILA[pogled] || info.merilo; },
    pogled: () => (pogled === "mielin" ? [-0.42, 0.3, 1] : pogled === "sinapsa" ? [-0.14, 0.16, 1] : [-0.28, 0.24, 1]),
    okvir: ({ pokoncno } = {}) => (pokoncno ? { sredisce: [0, 0.1, 0], polmer: 1.1 } : { sredisce: [0, 0, 0], polmer: 1 }), // na telefonu vrh ne sega pod gumbe orodij
    korak(t) {
      if (!gib || zacetek === null || !Number.isFinite(t)) return false;
      if (zacetek < 0) zacetek = t;
      const tau = t - zacetek;
      if (tau > SIG[pogled][2]) { zacetek = null; pokaziSignal(false); return true; }
      SIG[pogled][0](tau, false);
      return true;
    },
    dispose() { group.traverse((x) => { x.geometry?.dispose(); if (x.isInstancedMesh) x.dispose(); }); odpad.forEach((m) => m.dispose()); },
  };
}
