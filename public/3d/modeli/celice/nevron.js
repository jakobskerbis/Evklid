// Gibalni nevron: celično telo v prerezu, razvejani dendriti s sinapsami drugih nevronov, akson z mielinom in konci na
// mišičnem vlaknu; dve povečavi v svojem merilu (Ranvierjev zažemek z mielinom, živčno-mišična sinapsa).
// Pogodba graditelja: docs/3d.md. THREE pride od kompleta; skupni videz celic iz public/3d/celice-videz.js.
//
// Mere (viri): telo gibalnega nevrona 33–59 µm (Kawamura in Dyck 1977, človek), jedro 11–18 µm (Kölliker), iz telesa izhaja
// 7–18 dendritov (mačka), vejitev po Rallovem pravilu d^1,5 = d1^1,5 + d2^1,5. Nisslovih telesc ni v aksonskem griču in začetnem
// odseku, tam so snopi mikrotubulov (Palay in sod. 1968). Zažemek je dolg okoli 1 µm ne glede na debelino aksona (eLife 23329),
// razmik med zažemki je okoli 100 premerov aksona. Najbolj zunanji ovoji mielina se končajo najbliže zažemku.
import { videzCelic, BARVE as B } from "../../celice-videz.js";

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
  // Mreža → BufferGeometry samo z uporabljenimi oglišči.
  function geo(m) {
    const nov = new Map(), P = [], N = [], C = m.C ? [] : null, I = new Array(m.I.length);
    for (let i = 0; i < m.I.length; i++) {
      const a = m.I[i]; let b = nov.get(a);
      if (b === undefined) { b = P.length / 3; nov.set(a, b); for (let k = 0; k < 3; k++) { P.push(m.P[a * 3 + k]); N.push(m.N[a * 3 + k]); if (C) C.push(m.C[a * 3 + k]); } }
      I[i] = b;
    }
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.Float32BufferAttribute(P, 3));
    g.setAttribute("normal", new THREE.Float32BufferAttribute(N, 3));
    if (C) g.setAttribute("color", new THREE.Float32BufferAttribute(C, 3));
    g.setIndex(I);
    return g;
  }
  const barva = (m, c) => { _c.set(c); const C = new Array(m.P.length); for (let i = 0; i < C.length; i += 3) { C[i] = _c.r; C[i + 1] = _c.g; C[i + 2] = _c.b; } return { ...m, C }; };
  function skupaj(...ms) {
    const r = mreza([], [], [], ms.some((m) => m.C) ? [] : null);
    for (const m of ms.flat()) { const z = r.P.length / 3; for (const x of m.P) r.P.push(x); for (const x of m.N) r.N.push(x); if (r.C) for (const x of m.C) r.C.push(x); for (const i of m.I) r.I.push(i + z); }
    return r;
  }
  // iz BufferGeometry (three) v mrežo, s premikom M
  function izGeo(g, M = null) {
    if (M) g.applyMatrix4(M);
    const m = mreza([...g.attributes.position.array], [...g.attributes.normal.array], g.index ? [...g.index.array] : [...Array(g.attributes.position.count).keys()]);
    g.dispose();
    return m;
  }
  // Natančen rez mreže po ploskvi g = 0: noter (g < 0), zunaj in rob (pari oglišč na rezu).
  function prerezi(m, g) {
    const { P, N, I } = m, n0 = P.length / 3, G = new Float64Array(n0), noter = [], zunaj = [], rob = [], E = new Map();
    for (let i = 0; i < n0; i++) G[i] = g(P[i * 3], P[i * 3 + 1], P[i * 3 + 2]);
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
      a.sub(p).multiplyScalar(Math.sign(u1)); b.sub(p).multiplyScalar(Math.sign(v1)); a.cross(b).normalize();
      m.P.push(p.x, p.y, p.z); m.N.push(a.x, a.y, a.z);
    }
    for (let i = 0; i < nu; i++) for (let j = 0; j < nv; j++) { const a = i * (nv + 1) + j, b = a + nv + 1; m.I.push(a, b, b + 1, a, b + 1, a + 1); }
    return m;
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
    const celice = new Map(), kl = (i, j, k) => i + 512 + 1024 * (j + 512 + 1024 * (k + 512)), D = [];
    veje.forEach((w, v) => {
      for (let i = 0; i < w.T.length - 1; i++) {
        const a = w.T[i], b = w.T[i + 1], s = { v, ax: a.x, ay: a.y, az: a.z, dx: b.x - a.x, dy: b.y - a.y, dz: b.z - a.z, r: w.R[i], dr: w.R[i + 1] - w.R[i] };
        s.l = s.dx * s.dx + s.dy * s.dy + s.dz * s.dz || 1e-12; D.push(s);
        const e = Math.max(w.R[i], w.R[i + 1]) + Math.max(w.k, ROB * 0.5), od = (u, d) => Math.floor((Math.min(u, u + d) - e) / kos), po = (u, d) => Math.floor((Math.max(u, u + d) + e) / kos);
        for (let x = od(a.x, s.dx); x <= po(a.x, s.dx); x++) for (let y = od(a.y, s.dy); y <= po(a.y, s.dy); y++) for (let z = od(a.z, s.dz); z <= po(a.z, s.dz); z++) { const c = kl(x, y, z), l = celice.get(c); if (l) l.push(s); else celice.set(c, [s]); }
      }
    });
    const razd = (s, x, y, z) => { const px = x - s.ax, py = y - s.ay, pz = z - s.az, t = omeji((px * s.dx + py * s.dy + pz * s.dz) / s.l, 0, 1), a = px - s.dx * t, b = py - s.dy * t, c = pz - s.dz * t; return Math.sqrt(a * a + b * b + c * c) - s.r - s.dr * t; };
    const oceni = (S, x, y, z) => {
      let d = telo ? telo(x, y, z) : ROB;
      if (S) for (let i = 0; i < S.length;) { const v = S[i].v; let m = 1e3; for (; i < S.length && S[i].v === v; i++) m = Math.min(m, razd(S[i], x, y, z)); d = zlij(d, m, veje[v].k); }
      return d;
    };
    const seznam = (x, y, z) => celice.get(kl(Math.floor(x / kos), Math.floor(y / kos), Math.floor(z / kos)));
    const f = (x, y, z) => oceni(seznam(x, y, z), x, y, z);
    f.veja = (x, y, z) => { let n = -1, m = 1e3; for (const s of seznam(x, y, z) || []) { const d = razd(s, x, y, z); if (d < m) { m = d; n = s.v; } } return n; };
    // surface nets po kosih; [okvir telesa] doda kose, kjer ni vej
    f.mreza = (h, okvir = null) => {
      const n = Math.max(2, Math.round(kos / h)), H = kos / n, kosi = new Set(celice.keys()), M = n + 1, F = new Float32Array(M * M * M), Ogl = new Map(), P = [], N = [], I = [], Q = [];
      if (okvir) for (let i = Math.floor(okvir[0] / kos); i <= okvir[1] / kos; i++) for (let j = Math.floor(okvir[2] / kos); j <= okvir[3] / kos; j++) for (let k = Math.floor(okvir[4] / kos); k <= okvir[5] / kos; k++) kosi.add(kl(i, j, k));
      const W = 4096, kc = (i, j, k) => i + 2048 + W * (j + 2048 + W * (k + 2048)), G = [0, 0, 0], diag = kos * 0.87 * 1.15;
      const grad = (S, x, y, z) => { const e = H * 0.35, a = oceni(S, x + e, y - e, z - e), b = oceni(S, x - e, y - e, z + e), c = oceni(S, x - e, y + e, z - e), d = oceni(S, x + e, y + e, z + e); G[0] = (a - b - c + d) / (4 * e); G[1] = (-a - b + c + d) / (4 * e); G[2] = (-a + b - c + d) / (4 * e); };
      for (const c of kosi) {
        const bi = (c % 1024) - 512, bj = (Math.floor(c / 1024) % 1024) - 512, bk = Math.floor(c / 1048576) - 512, S = celice.get(c), X = bi * kos, Y = bj * kos, Z = bk * kos;
        if (Math.abs(oceni(S, X + kos / 2, Y + kos / 2, Z + kos / 2)) > diag) continue;
        let neg = 0;
        for (let i = 0, a = 0; i < M; i++) for (let j = 0; j < M; j++) for (let k = 0; k < M; k++, a++) if ((F[a] = oceni(S, X + i * H, Y + j * H, Z + k * H)) < 0) neg++;
        if (!neg || neg === F.length) continue;
        const id = (i, j, k) => (i * M + j) * M + k;
        for (let i = 0; i < n; i++) for (let j = 0; j < n; j++) for (let k = 0; k < n; k++) {
          const f0 = F[id(i, j, k)], a = f0 < 0; let sx = 0, sy = 0, sz = 0, m = 0;
          for (let r = 0; r < 12; r++) { // robovi celice
            const os = r >> 2, u = r & 1, w = (r >> 1) & 1, A = os === 0 ? [0, u, w] : os === 1 ? [u, 0, w] : [u, w, 0];
            const p0 = F[id(i + A[0], j + A[1], k + A[2])], p1 = F[id(i + A[0] + (os === 0), j + A[1] + (os === 1), k + A[2] + (os === 2))];
            if (p0 < 0 === p1 < 0) continue;
            const t = p0 / (p0 - p1); sx += A[0] + (os === 0 ? t : 0); sy += A[1] + (os === 1 ? t : 0); sz += A[2] + (os === 2 ? t : 0); m++;
          }
          const gi = bi * n + i, gj = bj * n + j, gk = bk * n + k;
          if (m) {
            let x = X + (i + sx / m) * H, y = Y + (j + sy / m) * H, z = Z + (k + sz / m) * H;
            grad(S, x, y, z); const l = G[0] * G[0] + G[1] * G[1] + G[2] * G[2], d = l > 0.05 ? omeji(oceni(S, x, y, z) / l, -H * 0.5, H * 0.5) : 0;
            x -= G[0] * d; y -= G[1] * d; z -= G[2] * d; grad(S, x, y, z); const L = Math.hypot(...G) || 1;
            Ogl.set(kc(gi, gj, gk), P.length / 3); P.push(x, y, z); N.push(G[0] / L, G[1] / L, G[2] / L);
          }
          if (a !== F[id(i + 1, j, k)] < 0) Q.push(a ? [gi, gj - 1, gk - 1, gi, gj, gk - 1, gi, gj, gk, gi, gj - 1, gk] : [gi, gj - 1, gk, gi, gj, gk, gi, gj, gk - 1, gi, gj - 1, gk - 1]);
          if (a !== F[id(i, j + 1, k)] < 0) Q.push(a ? [gi - 1, gj, gk, gi, gj, gk, gi, gj, gk - 1, gi - 1, gj, gk - 1] : [gi - 1, gj, gk - 1, gi, gj, gk - 1, gi, gj, gk, gi - 1, gj, gk]);
          if (a !== F[id(i, j, k + 1)] < 0) Q.push(a ? [gi - 1, gj - 1, gk, gi, gj - 1, gk, gi, gj, gk, gi - 1, gj, gk] : [gi - 1, gj, gk, gi, gj, gk, gi, gj - 1, gk, gi - 1, gj - 1, gk]);
        }
      }
      for (const w of Q) { const a = Ogl.get(kc(w[0], w[1], w[2])), b = Ogl.get(kc(w[3], w[4], w[5])), c = Ogl.get(kc(w[6], w[7], w[8])), d = Ogl.get(kc(w[9], w[10], w[11])); if (a === undefined || b === undefined || c === undefined || d === undefined) continue; I.push(a, b, c, a, c, d); }
      return mreza(P, N, I);
    };
    return f;
  }
  const _g = v3();
  function gradient(f, p, e = 1.5e-3) { return _g.set(f(p.x + e, p.y, p.z) - f(p.x - e, p.y, p.z), f(p.x, p.y + e, p.z) - f(p.x, p.y - e, p.z), f(p.x, p.y, p.z + e) - f(p.x, p.y, p.z - e)).multiplyScalar(0.5 / e); }
  function naNivo(f, p, nivo) { for (let i = 0; i < 4; i++) { gradient(f, p); const l = _g.lengthSq(); if (l < 0.05) break; p.addScaledVector(_g, -(f(p.x, p.y, p.z) - nivo) / l); } return p; }
  // ---------- krivulja z dolžino in stalnim ogrodjem ----------
  function pot(tocke, n = 240) {
    const kr = new THREE.CatmullRomCurve3(tocke, false, "centripetal"), Pt = kr.getSpacedPoints(n), L = kr.getLength(), T = Pt.map((_, i) => Pt[Math.min(n, i + 1)].clone().sub(Pt[Math.max(0, i - 1)]).normalize()), N = [v3(0, 0, 1).addScaledVector(T[0], -T[0].z).normalize()];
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
  const NEV = "#8793e6", CIT = "#4b3f93", MISICA = "#b8473f", TUJ = "#27b99a", ZAV = "#e0645c";
  const S = v3(-0.36, 0.34, 0), RS = [0.235, 0.2, 0.17], DM = 0.009; // telo 56 × 48 × 41 µm; DM: debelina membrane v prerezu (povečana)
  const elips = (x, y, z) => { const a = (x - S.x) / RS[0], b = (y - S.y) / RS[1], c = (z - S.z) / RS[2], k = Math.hypot(a, b, c), l = Math.hypot(a / RS[0], b / RS[1], c / RS[2]); return l < 1e-6 ? -RS[2] : k * (k - 1) / l; };
  const telo = (x, y, z) => { const d = elips(x, y, z); return d > 0.1 || d < -0.05 ? d : d + 0.009 * V.sum(x * 9 + 3, y * 9, z * 9); };

  // ---------- pot aksona: prvih 0,6 naravnost (grič in začetni odsek), nato v loku do mišice ----------
  const dA = v3(0.97, -0.243, 0).normalize(), nA = v3(-dA.y, dA.x, 0);
  const naOsi = (s) => S.clone().addScaledVector(dA, s);
  const GRIC = [0.2, 0.33], ZAC = 0.6, REZ_A = 0.5; // grič, konec začetnega odseka (32 µm), do kod sega prerez
  const aks = pot([naOsi(0), naOsi(0.2), naOsi(0.4), naOsi(ZAC), v3(0.47, 0.15, 0.02), v3(0.73, 0.055, 0.05), v3(0.85, -0.13, 0.07), v3(0.79, -0.32, 0.08), v3(0.57, -0.43, 0.08), v3(0.3, -0.455, 0.08), v3(0.12, -0.46, 0.07)], 320);
  const RAZMIK = 0.022, N_OD = 4, ODS = (aks.L - 0.03 - ZAC - (N_OD - 1) * RAZMIK) / N_OD; // odseki mielina; zažemek je v tem pogledu razširjen
  const odseki = Array.from({ length: N_OD }, (_, i) => { const a = ZAC + i * (ODS + RAZMIK); return [a, a + ODS]; });
  const zazemki = odseki.map(([, b]) => b + RAZMIK / 2); // med odseki; zadnji je tam, kjer se mielin konča
  const RA = 0.031, RN = 0.019, RF = 0.05; // akson 7,4 µm, zožen v zažemku, vlakno z mielinom 12 µm (razmerje 0,62)
  const robOdseka = (s) => { let e = -1; for (const [a, b] of odseki) if (s >= a && s <= b) e = Math.min(s - a, b - s); return e; };
  const rAks = (s) => { const e = robOdseka(s); return s < ZAC + 0.02 ? 0.022 : RN + (RA - RN) * gladko(0.004, 0.06, e); };

  // ---------- mišični vlakni ----------
  const MIS = [{ y: -0.74, z: 0, R: 0.18, x0: -0.52, x1: 0.52 }, { y: -0.7, z: -0.38, R: 0.165, x0: -0.5, x1: 0.5 }];
  const rMis = (i, x) => MIS[i].R * (1 + 0.025 * Math.sin(x * 7 + i * 2) + 0.012 * Math.sin(x * 17));
  const naMisici = (i, x, fi, h) => v3(x, MIS[i].y + Math.sin(fi) * (rMis(i, x) + h), MIS[i].z + Math.cos(fi) * (rMis(i, x) + h));
  const doMisice = (p) => Math.min(...MIS.map((m, i) => Math.max(Math.hypot(p.y - m.y, p.z - m.z) - rMis(i, p.x), Math.abs(p.x) - 0.52)));

  // ---------- dendriti: 11 dreves; vsaka vejitev po Rallu, brez križanja z drugimi vejami, aksonom in mišico ----------
  // [kot v ravnini, smer z, polmer debla, dolžina, spredaj (samo cel nevron)]
  const DREVESA = [[128, 0.02, 0.037, 1.05, 0], [84, -0.03, 0.035, 1, 0], [42, 0.03, 0.034, 1.1, 0], [178, 0, 0.037, 1.05, 0], [226, 0.02, 0.036, 1.05, 0], [272, -0.02, 0.033, 0.85, 0], [313, 0.02, 0.03, 0.75, 0],
    [155, -0.85, 0.032, 0.85, 0], [30, -0.9, 0.031, 0.85, 0], [100, 0.95, 0.03, 0.8, 1], [235, 1, 0.03, 0.8, 1]];
  const veje = [], RMIN = hi ? 0.0072 : 0.0115, DOL = [0.2, 0.19, 0.17, 0.15], aksT = Array.from({ length: 70 }, (_, i) => aks.at(0.22 + (aks.L - 0.22) * i / 69).P);
  const vPrerezu = (x, y) => { const a = (x - S.x) / 0.305, b = (y - S.y) / 0.27, k = Math.hypot(a, b), l = Math.hypot(a / 0.305, b / 0.27); return l < 1e-6 ? -0.27 : k * (k - 1) / l; };
  const _d = v3(), _e = v3();
  function razdaljaVeje(w, p) { let m = 9; for (let i = 0; i < w.T.length - 1; i++) { const a = w.T[i], b = w.T[i + 1]; _d.subVectors(b, a); const t = omeji(_e.subVectors(p, a).dot(_d) / _d.lengthSq(), 0, 1); m = Math.min(m, _e.copy(a).addScaledVector(_d, t).distanceTo(p) - w.R[i] - (w.R[i + 1] - w.R[i]) * t); } return m; }
  function raste(p0, smer, r0, stopnja, drevo, dol, stars) {
    const [, , , , spredaj] = DREVESA[drevo], L = DOL[stopnja] * dol * (0.85 + 0.3 * rnd()), n = 5, r1 = r0 * (stopnja ? 0.88 : 0.84);
    for (let poskus = 0; poskus < 26; poskus++) {
      const T = [p0.clone()], R = [r0], d = smer.clone().add(nakljucna(0.1 + poskus * 0.028)).normalize(), zavoj = nakljucna(stopnja ? 0.17 : 0.06); zavoj.z *= 0.6;
      let dobra = true;
      for (let i = 1; i <= n && dobra; i++) {
        d.add(zavoj).addScaledVector(T[i - 1].clone().sub(S).normalize(), 0.07).normalize();
        const p = T[i - 1].clone().addScaledVector(d, L / n), r = r0 + (r1 - r0) * i / n;
        T.push(p); R.push(Math.max(RMIN, r));
        if (p.length() > 0.985 - r || Math.abs(p.z) > 0.62) dobra = false;
        else if (stopnja === 0 && i < 4) continue;
        else if (doMisice(p) < 0.09 + r || aksT.some((a) => a.distanceTo(p) < RF + r + 0.018) || elips(p.x, p.y, p.z) < 0.05 + r) dobra = false;
        else if (!spredaj && p.z > -r && vPrerezu(p.x, p.y) < 0.03) dobra = false;
        else for (const w of veje) if (w !== stars && !(w.stars === stars && i < 3) && razdaljaVeje(w, p) < r + 0.014) { dobra = false; break; }
      }
      if (!dobra) continue;
      const w = { T, R, k: stopnja ? r0 * 0.9 : 0.07, d: drevo, stopnja, stars, r0, r1, otroci: [] };
      veje.push(w); stars?.otroci.push(w);
      if (stopnja < (hi || drevo < 7 ? 3 : 2)) {
        const os = d.clone().cross(nakljucna().addScaledVector(Z, 1.6)).normalize(), vz = d.clone().cross(os).normalize(), delez = 0.42 + 0.16 * rnd(), kot = 0.42 + 0.22 * rnd();
        const konec = T[n].clone().addScaledVector(d, -r1 * 0.3);
        for (const [sg, x] of [[1, delez], [-1, 1 - delez]]) raste(konec, d.clone().multiplyScalar(Math.cos(kot)).addScaledVector(vz, sg * Math.sin(kot)), r1 * Math.pow(x, 2 / 3), stopnja + 1, drevo, dol, w); // Rall: Σ d^1,5 se ohrani
      }
      return w;
    }
    return null;
  }
  DREVESA.forEach(([kot, z, r, dol], i) => { const a = kot * Math.PI / 180, d = v3(Math.cos(a), Math.sin(a), z).normalize(); raste(S.clone().add(v3(d.x * RS[0], d.y * RS[1], d.z * RS[2]).multiplyScalar(0.72)), d, r, 0, i, dol, null); });
  const N_DEND = veje.length;
  // aksonski grič in začetni odsek: stožec, ki se zoži v 5,3 µm debel akson
  { const T = [], R = []; for (let i = 0; i <= 16; i++) { const s = 0.13 + (ZAC - 0.13) * i / 16; T.push(naOsi(s)); R.push(0.022 + 0.05 * Math.pow(1 - gladko(0.13, 0.34, s), 1.4)); } veje.push({ T, R, k: 0.06, d: -1 }); }
  const fNev = polje(telo, veje, hi ? 0.03 : 0.05);

  // ---------- površina, prerezana z ravnino z = 0 v območju telesa, griča in začetnega odseka ----------
  const sA = (x, y) => (x - S.x) * dA.x + (y - S.y) * dA.y, nOd = (x, y) => Math.abs((x - S.x) * nA.x + (y - S.y) * nA.y);
  const fRez = (x, y) => Math.min(vPrerezu(x, y), Math.max(nOd(x, y) - 0.09, sA(x, y) - REZ_A, -sA(x, y)));
  const cela = fNev.mreza(hi ? 0.0075 : 0.0125, [S.x - 0.3, S.x + 0.3, S.y - 0.27, S.y + 0.27, -0.24, 0.24]);
  const [zadaj, spredaj] = (() => { const a = prerezi(cela, (x, y, z) => z), b = prerezi(a.zunaj, (x, y) => fRez(x, y)); return [a.noter, { pokrov: b.noter, ostalo: b.zunaj }]; })();
  const jeSpredaj = (x, y, z) => { const n = fNev.veja(x, y, z); return n >= 0 && n < N_DEND && DREVESA[veje[n].d][4] === 1; };
  const loci = (m, pogoj) => { const a = [], b = []; for (let i = 0; i < m.I.length; i += 3) { const k = m.I[i] * 3; (pogoj(m.P[k], m.P[k + 1], m.P[k + 2]) ? a : b).push(m.I[i], m.I[i + 1], m.I[i + 2]); } return [{ ...m, I: a }, { ...m, I: b }]; };
  const [vejeSpredaj, ostalo] = loci(spredaj.ostalo, jeSpredaj);
  const nevMat = {}; for (const id of ["telo", "dend", "gric", "zac"]) nevMat[id] = mat(NEV);
  // vsak kos površine razreže na telo, dendrite, grič in začetni odsek
  function razdeli(kam, ...kosi) {
    const r = { telo: [], dend: [], gric: [], zac: [] };
    for (const m of kosi) {
      const a = prerezi(m, (x, y, z) => Math.max(nOd(x, y) - 0.095, GRIC[0] - sA(x, y), Math.abs(z) - 0.095)), b = prerezi(a.noter, (x, y) => sA(x, y) - GRIC[1]), c = prerezi(a.zunaj, (x, y, z) => elips(x, y, z) - 0.04);
      r.gric.push(b.noter); r.zac.push(b.zunaj); r.telo.push(c.noter); r.dend.push(c.zunaj);
    }
    const out = {};
    for (const k in r) if (r[k].some((m) => m.I.length)) out[k] = dodaj(kam, zdruziIste(r[k]), nevMat[k]);
    return out;
  }
  const zdruziIste = (l) => skupaj(l.map((m) => { const g = geo(m); return izGeo(g); }));
  const zun = razdeli(glavni, zadaj, ostalo), pok = razdeli(pokrov, spredaj.pokrov, vejeSpredaj);

  // ---------- ploskve prereza ----------
  const LIPID = [[0.0022, "#5b3fb0"], [0.0068, "#ded6ff"], [DM, "#5b3fb0"]], H = hi ? 0.0095 : 0.018;
  const fXY = (x, y, z = 0) => fNev(x, y, z);
  const ravnina = obdrzi(ravna(S.x - 0.33, S.x + 0.52, S.y - 0.3, S.y + 0.3, H), (x, y) => fRez(x, y), (x, y) => fXY(x, y));
  const [obroba, notri] = plasti(ravnina, (x, y) => fXY(x, y), LIPID);
  const DMAX = 0.055, globina = (x, y) => { const a = Math.max(0, zlij(-fXY(x, y) - DM, -fRez(x, y), 0.02)); return DMAX * (1 - Math.exp(-0.95 * a / DMAX)); };
  // stene na robu prereza: dendriti so prerezani počez
  const stena = [];
  {
    const kr = krpa((u, v, p) => { const a = -2 * Math.PI * u; p.set(S.x + 0.305 * Math.cos(a), S.y + 0.27 * Math.sin(a), 0.1 * v); }, hi ? 190 : 100, hi ? 12 : 7); // gleda proti sredini celice
    const [k1] = loci(obdrzi(kr, (x, y, z) => fXY(x, y, z), (x, y) => 0.001 - Math.max(nOd(x, y) - 0.09, -sA(x, y))), (x, y, z) => !jeSpredaj(x, y, z));
    const kA = krpa((u, v, p) => p.copy(naOsi(REZ_A)).addScaledVector(nA, 0.045 - 0.09 * u).setZ(0.045 * v), q(16), q(8));
    for (const m of [k1, obdrzi(kA, (x, y, z) => fXY(x, y, z))]) { const [a, b] = plasti(m, fXY, LIPID); stena.push(...a, barva(b, CIT)); }
  }
  const rezObroba = dodaj(odprto, zdruziIste2([...obroba, ...stena]), rezMat());
  function zdruziIste2(l) { return skupaj(l.filter((m) => m.I.length).map((m) => { const g = geo(m), r = mreza([...g.attributes.position.array], [...g.attributes.normal.array], [...g.index.array], [...g.attributes.color.array]); g.dispose(); return r; })); }
  const citMat = mat(CIT, { roughness: 0.7, clearcoat: 0.15 });
  const citoplazma = dodaj(odprto, vglobi(notri, globina), citMat);

  // ---------- jedro: veliko, okroglo, svetlo, z enim velikim jedrcem ----------
  const J = v3(S.x - 0.012, S.y + 0.004, 0), RJ = 0.074, RI = 0.0685; // 17,8 µm
  const pol = (R, noter, f0 = Math.PI) => izGeo(new THREE.SphereGeometry(R, q(48), q(20), 0, Math.PI * 2, 0, Math.PI / 2).rotateX(-Math.PI / 2 + (f0 ? 0 : 0)), new THREE.Matrix4().makeTranslation(J.x, J.y, 0)).I.length && kupola(R, noter);
  function kupola(R, noter) { // polkrogla pod ravnino prereza; noter: gleda v jedro
    return krpa((u, v, p) => { const a = (noter ? 1 : -1) * 2 * Math.PI * u, b = v * Math.PI / 2; p.set(J.x + R * Math.cos(b) * Math.cos(a), J.y + R * Math.cos(b) * Math.sin(a), -R * Math.sin(b)); }, q(56), q(16));
  }
  void pol;
  const jedroMat = mat("#8f63e0"), jZun = dodaj(odprto, kupola(RJ, false), jedroMat);
  const nukleoplazma = dodaj(odprto, kupola(RI, true), mat("#cbb4f7", { roughness: 0.65, clearcoat: 0.2 }));
  const obroc = []; // ovojnica v prerezu: dve membrani, vmes prostor; ponekod pora
  for (const [a, b, c] of [[RJ, 0.0722, "#5a2fc0"], [0.0722, 0.0703, "#efe6ff"], [0.0703, RI, "#5a2fc0"]]) obroc.push(barva(krpa((u, v, p) => { const f = -2 * Math.PI * u, r = b + (a - b) * v; p.set(J.x + r * Math.cos(f), J.y + r * Math.sin(f), 0.0004); }, q(72), 1), c));
  const jObroc = dodaj(odprto, zdruziIste2(obroc.map((m) => usmeri(m, Z))), rezMat());
  function usmeri(m, d) { if (m.N[0] * d.x + m.N[1] * d.y + m.N[2] * d.z >= 0) return m; const I = m.I.slice(); for (let i = 0; i < I.length; i += 3) { const t = I[i]; I[i] = I[i + 1]; I[i + 1] = t; } return { ...m, N: m.N.map((x) => -x), I }; }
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
  const vlaknaT = [], ovire = []; // ovire za zlaganje organelov: krogi [x, y, r]
  const vPrerez = [0, 1, 2, 3, 4, 5, 6].map((i) => ({ a: DREVESA[i][0] * Math.PI / 180, i }));
  const kotA = Math.atan2(dA.y, dA.x), relKot = (a) => Math.atan2(Math.sin(a - kotA), Math.cos(a - kotA));
  const nVl = hi ? 3 : 2;
  for (const st of [1, -1]) vPrerez.filter((d) => Math.sign(relKot(d.a)) === st).sort((a, b) => Math.abs(relKot(b.a)) - Math.abs(relKot(a.a))).forEach((d, vrsta) => {
    for (let j = 0; j < nVl; j++) {
      const w = veje.find((x) => x.d === d.i && x.stopnja === 0); if (!w) continue;
      const r = RJ + 0.02 + 0.021 * vrsta + 0.006 * j, a1 = relKot(d.a), T = [], os = d.a + (j - (nVl - 1) / 2) * 0.05 * st;
      for (const k of [0.3, 0.262, 0.225]) T.push(v3(S.x + Math.cos(os) * k, S.y + Math.sin(os) * k * 0.87, -0.007));
      const a0 = Math.abs(a1) - 0.22, k1 = 0.62 - 0.1 * vrsta, n = 6;
      if (a0 > k1) for (let i = 0; i <= n; i++) { const a = kotA + st * (a0 + (k1 - a0) * i / n); T.push(v3(J.x + Math.cos(a) * r, J.y + Math.sin(a) * r, -0.009)); }
      const odm = st * (0.0035 + 0.0042 * vrsta + 0.0013 * j);
      for (const s of [0.27, 0.34, 0.42, REZ_A + 0.03]) T.push(naOsi(s).addScaledVector(nA, odm * (s < 0.3 ? 2.6 : 1)).setZ(-0.006));
      const k = new THREE.CatmullRomCurve3(T, false, "centripetal"); vlaknaT.push(k);
      for (const p of k.getSpacedPoints(50)) ovire.push([p.x, p.y, 0.0035]);
    }
  });
  const nfTelo = V.vlakna(vlaknaT, 0.0015, B.citoskelet, { sij: 0.4, seg: hi ? 60 : 30, rad: hi ? 5 : 3 }); odprto.add(nfTelo);

  // ---------- organeli v citoplazmi: zlagajo se po ploskvi prereza, brez prekrivanja ----------
  const fRob = (x, y) => Math.max(fXY(x, y) + DM, fRez(x, y));
  const prosto = (kr) => kr.every(([x, y, r]) => Math.hypot(x - J.x, y - J.y) > RJ + r + 0.004 && fRob(x, y) < -r - 0.002 && ovire.every((e) => Math.hypot(e[0] - x, e[1] - y) > r + e[2]));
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
  for (const [a, m] of [[2.35, 1], [1.05, 1], [3.7, 1], [4.9, 0.9], [2.95, 0.85]]) { // več skladov okoli jedra
    for (let k = 0; k < 14; k++) {
      const r = RJ + 0.017 + 0.003 * k, b = a + 0.09 * k, x = J.x + Math.cos(b) * r, y = J.y + Math.sin(b) * r, kr = krogi(x, y, b + Math.PI / 2, 0.024 * m, 0.0095 * m);
      if (!prosto(kr)) continue;
      ovire.push(...kr); golgiM.push(lega(v3(x, y, -0.0092 * m), zas(Z, b - Math.PI / 2), m));
      for (let i = 0; i < 4; i++) { const c = b + (i - 1.5) * 0.12, R = r + 0.0135; golMes.push(lega(v3(J.x + Math.cos(c) * R, J.y + Math.sin(c) * R, -0.006), null, 0.8 + 0.4 * rnd())); }
      break;
    }
  }
  const golgi = primerki(odprto, sklad(4, 0.024, 0.0085, 0.0014, 0.0043, -7, q(14), q(8)), mat(B.golgi), golgiM);
  const golgiMes = primerki(odprto, new THREE.IcosahedronGeometry(0.0022, hi ? 2 : 1), mat(B.golgiSvetel), golMes);
  // Nisslova telesca: skladi zrnatega ER, v telesu in debelejših dendritih, ne v griču in začetnem odseku
  const nisslM = [], nisslG = sklad(hi ? 5 : 4, 0.0185, 0.0095, 0.0012, 0.0041, 4, q(13), q(7)), nisslTocke = V.posej(new THREE.Mesh(nisslG), 160), rib = [];
  const vGricu = (x, y) => sA(x, y) > GRIC[0] - 0.035 && nOd(x, y) < 0.1;
  for (let t = 0; t < 5200 && nisslM.length < (hi ? 150 : 62); t++) {
    const u = rnd() * 6.2832, k = Math.sqrt(rnd()), x = S.x + 0.31 * k * Math.cos(u), y = S.y + 0.275 * k * Math.sin(u), m = (t < 2200 ? 1.05 : t < 3600 ? 0.8 : 0.6) * (0.9 + 0.2 * rnd()), a = Math.atan2(y - J.y, x - J.x) + Math.PI / 2 + (rnd() - 0.5) * 1.5;
    if (vGricu(x, y)) continue;
    const kr = krogi(x, y, a, 0.0195 * m, 0.0118 * m); if (!prosto(kr)) continue;
    ovire.push(...kr); const M = lega(v3(x, y, -0.0103 * m), zas(Z, a), m); nisslM.push(M);
    for (let i = 0; i < (hi ? 26 : 12); i++) { const b = nisslTocke[Math.floor(rnd() * nisslTocke.length)], p = b.p.clone().addScaledVector(b.n, 0.0007).applyMatrix4(M); if (p.z < -0.0005) rib.push(p); }
  }
  const nissl = primerki(odprto, nisslG, mat(B.ger), nisslM);
  // mitohondriji (okoli 1 × 3 µm, rahlo povečani), tudi v griču in začetnem odseku
  const mitG = new THREE.CapsuleGeometry(0.0043, 0.017, q(5), q(12)); { const p = mitG.attributes.position; for (let i = 0; i < p.count; i++) p.setX(i, p.getX(i) + 14 * p.getY(i) ** 2 - 0.0008); mitG.computeVertexNormals(); }
  const mitM = [];
  for (let t = 0; t < 4000 && mitM.length < (hi ? 46 : 26); t++) {
    const vA = mitM.length < 3, u = rnd() * 6.2832, k = Math.sqrt(rnd()), p = vA ? naOsi(0.3 + 0.18 * rnd()).addScaledVector(nA, (rnd() - 0.5) * 0.05) : v3(S.x + 0.3 * k * Math.cos(u), S.y + 0.265 * k * Math.sin(u), 0), a = vA ? kotA : Math.atan2(p.y - J.y, p.x - J.x) + Math.PI / 2 + (rnd() - 0.5) * 1.8, m = vA ? 0.62 : 0.85 + 0.3 * rnd();
    const kr = krogi(p.x, p.y, a, 0.0128 * m, 0.0052 * m); if (!prosto(kr)) continue;
    ovire.push(...kr); mitM.push(lega(p.setZ(-0.0056 * m), zas(Z, a - Math.PI / 2), m));
  }
  const mito = primerki(odprto, mitG, mat(B.mitohondrij), mitM);
  for (let t = 0; t < (hi ? 1500 : 500); t++) { const u = rnd() * 6.2832, k = Math.sqrt(rnd()), x = S.x + 0.3 * k * Math.cos(u), y = S.y + 0.265 * k * Math.sin(u); if (!vGricu(x, y) && prosto([[x, y, 0.001]])) rib.push(v3(x, y, -globina(x, y) + 0.0012)); } // prosti ribosomi na dnu
  const ribosomi = V.pike(rib, B.ribosomi, 0.0034, 0.35, { lovi: true, prag: 0.004 }); odprto.add(ribosomi);

  // ---------- akson, mielin, Schwannove celice, zažemki ----------
  const RN_F = hi ? 28 : 14, akson = dodaj(glavni, cev(aks, ZAC - 0.02, aks.L - 0.004, rAks, hi ? 210 : 100, hi ? 20 : 10), mat(NEV));
  const jeM = odseki.map(([a, b], i) => ({ s: (a + b) / 2 + (i === 1 ? 0.0 : (rnd() - 0.5) * 0.06), fi: i === 1 ? 1.2 : [-0.75, 0, -0.75, -0.7][i] }));
  const rMiel = (s, fi) => {
    const i = odseki.findIndex(([a, b]) => s >= a - 1e-6 && s <= b + 1e-6); if (i < 0) return RN;
    const e = Math.min(s - odseki[i][0], odseki[i][1] - s), f = 1 - Math.pow(1 - omeji(e / 0.05, 0, 1), 2.2), j = jeM[i], du = Math.atan2(Math.sin(fi - j.fi), Math.cos(fi - j.fi)) / 0.55, ds = (s - j.s) / 0.075;
    return RN + 0.0022 + (RF - RN - 0.0022) * f * (1 + 0.018 * Math.sin(s * 31 + i)) + 0.0065 * Math.exp(-du * du - ds * ds);
  };
  const OKNO = { i: 1, f0: -1.75, f1: 0.2, s0: odseki[1][0] + 0.1, s1: odseki[1][1] - 0.09 }, mielM = [], mielP = [], mielR = [], TAU = Math.PI * 2;
  odseki.forEach(([a, b], i) => {
    const nS = hi ? 64 : 30;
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
  const mielMat = mat(B.mielin), mielin = dodaj(glavni, skupaj(mielM), mielMat), mielPok = dodaj(pokrov, skupaj(mielP), mielMat), mielRez = dodaj(odprto, zdruziIste2(mielR), rezMat());
  const schw = primerki(glavni, new THREE.SphereGeometry(1, q(22), q(14)), mat("#7a52d8"), jeM.map((j) => { const a = aks.at(j.s), n = aks.ob(j.s, j.fi, 1).sub(a.P).normalize(); return lega(aks.ob(j.s, j.fi, RF + 0.0035), zasuk(a.T, n), v3(0.058, 0.0068, 0.02)); }), 0.1);
  const zazemek = dodaj(glavni, skupaj(zazemki.map((s, i) => cev(aks, s - RAZMIK / 2 - 0.002, s + (i === N_OD - 1 ? -0.004 : RAZMIK / 2 + 0.002), (x) => rAks(x) + 0.0007, 3, hi ? 24 : 12))), mat("#2fc9b4"));
  const kanT = []; zazemki.forEach((s, i) => { for (let k = 0; k < (hi ? 40 : 14); k++) { const fi = rnd() * TAU, x = s + (rnd() - 0.5) * RAZMIK * 0.8 - (i === N_OD - 1 ? 0.005 : 0), p = aks.ob(x, fi, RN + 0.001); kanT.push({ p, n: p.clone().sub(aks.at(x).P).normalize() }); } });
  const kanali = V.beljakovine(kanT, "#0f7f86", 0.0019, { visina: 1.3 }); glavni.add(kanali);

  // ---------- mišični vlakni: prečna progavost (2,4 µm), jedra ob površini, miofibrile v prerezu ----------
  const SAR = 0.02, progTex = (() => { const n = 32, d = new Uint8Array(n * 4); for (let i = 0; i < n; i++) { const x = (i + 0.5) / n, a = Math.abs(x - 0.5), t = a < 0.03 ? 0.42 : a < 0.17 ? 1 : a < 0.2 ? 0.85 : a > 0.47 ? 0.78 : 0.66; d[i * 4] = d[i * 4 + 1] = d[i * 4 + 2] = 255 * t; d[i * 4 + 3] = 255; } const t = new THREE.DataTexture(d, n, 1, THREE.RGBAFormat); t.wrapS = THREE.RepeatWrapping; t.magFilter = THREE.LinearFilter; t.minFilter = THREE.LinearMipmapLinearFilter; t.generateMipmaps = true; t.needsUpdate = true; odpad.push(t); return t; })();
  const misM = [], misR = [], misJ = [], fib = [];
  MIS.forEach((m, i) => {
    const p = pot([v3(m.x0, m.y, m.z), v3(0, m.y, m.z), v3(m.x1, m.y, m.z)], 8);
    misM.push(cev(p, 0, p.L, (s) => rMis(i, m.x0 + s), hi ? 60 : 26, hi ? 56 : 30));
    for (const [x, sg] of [[m.x0, -1], [m.x1, 1]]) {
      const R = rMis(i, x);
      misR.push(usmeri(krpa((u, v, w) => w.set(x, m.y + R * v * Math.cos(u * TAU), m.z + R * v * Math.sin(u * TAU)), hi ? 48 : 26, 3), v3(sg, 0, 0)));
      const d = hi ? 0.0165 : 0.027; for (let a = -14; a <= 14; a++) for (let b = -14; b <= 14; b++) { const y = (a + b / 2) * d + (rnd() - 0.5) * 0.002, z = b * d * 0.866; if (Math.hypot(y, z) < R - d * 0.75) fib.push(lega(v3(x + sg * 0.0008, m.y + y, m.z + z), zas(v3(0, 1, 0), sg * Math.PI / 2), d * (0.41 + 0.06 * rnd()))); }
    }
    for (let k = 0; k < 5; k++) { const x = m.x0 + 0.09 + k * 0.2 + rnd() * 0.05, fi = [0.35, 1.25, 0.75, 0.15, 1.35][k] - 0.15, t = naMisici(i, x, fi, 0.0005), n = v3(0, Math.sin(fi), Math.cos(fi)); if (i === 0 && Math.abs(x) < 0.2 && fi > 0.4) continue; misJ.push(lega(t, zasuk(v3(1, 0, 0), n), v3(0.045, 0.005, 0.013))); }
  });
  const misGeo = geo(skupaj(misM)); { const p = misGeo.attributes.position, uv = new Float32Array(p.count * 2); for (let i = 0; i < p.count; i++) { uv[i * 2] = p.getX(i) / SAR; uv[i * 2 + 1] = 0.5; } misGeo.setAttribute("uv", new THREE.BufferAttribute(uv, 2)); }
  const misica = dodaj(glavni, misGeo, mat(MISICA, { map: progTex })), misKonca = dodaj(glavni, skupaj(misR), mat("#7d2b2c")), miofibrile = primerki(glavni, new THREE.CircleGeometry(1, hi ? 9 : 6), mat("#e08a78"), fib), misJedra = primerki(glavni, new THREE.SphereGeometry(1, q(20), q(12)), mat("#6f45c4"), misJ);

  // ---------- končne razvejitve in končiči na vlaknih (motorična ploščica) ----------
  const RB = 0.0165, RT = hi ? 0.0062 : 0.0095, koncici = [], razvej = [], E = aks.at(aks.L - 0.02).P;
  function koncnaVeja(T, buti) { // T: pot, buti: razdalje končičev vzdolž nje
    const p = pot(T, 80), P = [], R = [], n = Math.ceil(p.L / 0.006);
    for (let i = 0; i <= n; i++) { const s = p.L * i / n; let r = RT + 0.004 * (1 - gladko(0, 0.05, s)); for (const b of buti) { const d = (s - b) / 0.019; if (Math.abs(d) < 1) r = Math.max(r, RT + (RB - RT) * Math.sqrt(1 - d * d)); } P.push(p.at(s).P); R.push(r); }
    razvej.push({ T: P, R, k: 0.008 }); for (const b of buti) koncici.push(p.at(Math.min(b, p.L)).P);
  }
  const NAD = RB * 0.62; // končiči so rahlo ugreznjeni v vlakno
  const pahljaca = (i, x0, fi0, koti, n, od) => koti.forEach((a, k) => {
    const T = [], hub = naMisici(i, x0, fi0, 0.03); if (od.length) T.push(...od.map((p) => p.clone())); T.push(hub.clone());
    const D = 0.05 + (n[k] - 1) * 0.037;
    for (let j = 1; j <= 6; j++) { const d = D * j / 6, b = a + 0.22 * Math.sin(j * 1.3 + k * 2); T.push(naMisici(i, x0 - Math.cos(b) * d, fi0 + Math.sin(b) * d / MIS[i].R, NAD + 0.02 * Math.pow(1 - j / 6, 3))); }
    const L = pot(T, 80).L; koncnaVeja(T, Array.from({ length: n[k] }, (_, j) => L - j * 0.037));
  });
  pahljaca(0, 0.06, 1.05, [-1.35, -0.62, 0.02, 0.66, 1.4], [4, 5, 5, 4, 3], [E]);
  pahljaca(1, 0.02, 1.3, [-0.8, 0.05, 0.9], [3, 4, 3], [E, v3(0.1, -0.475, -0.06), v3(0.07, -0.475, -0.2)]);
  const fKon = polje(null, razvej, 0.03, 0.02), drevoK = fKon.mreza(hi ? 0.0055 : 0.0092);
  const fBut = (x, y, z) => { let m = 9; for (const b of koncici) m = Math.min(m, (x - b.x) ** 2 + (y - b.y) ** 2 + (z - b.z) ** 2); return Math.sqrt(m) - RB * 1.12; };
  const [koncicM, razvejM] = (() => { const r = prerezi(drevoK, fBut); return [dodaj(glavni, geo(r.noter), mat("#ff9d4d")), dodaj(glavni, geo(r.zunaj), mat(NEV))]; })();

  // ---------- končiči drugih nevronov: tanki aksoni, ki se vzdolž dendritov dotikajo površine ----------
  const RP = 0.0098, sinapse = [], tujiZ = [], tujiS = [];
  function tujAkson(T, zaviralni, spred) {
    if (T.length < 4) return;
    const p = pot(T, 60), n = Math.max(1, Math.round((p.L - 0.05) / 0.052)), B0 = Array.from({ length: n }, (_, i) => p.L - 0.012 - i * 0.052), rt = hi ? 0.0026 : 0.0032;
    const r = (s) => { let x = rt; for (const b of B0) { const d = (s - b) / 0.0125; if (Math.abs(d) < 1) x = Math.max(x, rt + (RP - rt) * Math.sqrt(1 - d * d)); } return s > p.L - 0.0005 ? 0.0005 : x; };
    for (const b of B0) sinapse.push({ p: p.at(b).P, spred });
    (spred ? tujiS : tujiZ).push(barva(cev(p, 0, p.L, r, Math.round(p.L / (hi ? 0.0032 : 0.0065)), hi ? 9 : 5), zaviralni ? ZAV : TUJ));
  }
  const listi = veje.slice(0, N_DEND).filter((w) => !w.otroci.length && w.stopnja >= 2), izbrani = new Set();
  listi.forEach((w, i) => {
    if (i % (hi ? 3 : 4) !== 0) return;
    const spred = DREVESA[w.d][4] === 1, pt = []; for (let u = w; u; u = u.stars) { if (izbrani.has(u)) break; izbrani.add(u); for (let k = u.T.length - 1; k > 0; k--) pt.push([u.T[k], u.R[k], u]); }
    if (pt.length < 7) return;
    const T = [], st = i % 2 ? 1 : -1; let f = 0.4 + rnd() * 0.8;
    const p0 = pt[0][0], d0 = p0.clone().sub(pt[2][0]).normalize();
    pt.forEach(([c, r], k) => {
      const t = pt[Math.min(pt.length - 1, k + 1)][0].clone().sub(pt[Math.max(0, k - 1)][0]).normalize(), n = Z.clone().addScaledVector(t, -t.z).normalize(), b = t.clone().cross(n); f += 0.12;
      const p = naNivo(fNev, c.clone().addScaledVector(n, Math.cos(f) * (r + RP)).addScaledVector(b, st * Math.sin(f) * (r + RP)), RP * 0.72);
      if (k === 0) { const z = p.clone().addScaledVector(d0, 0.05).add(v3(0, 0, 0.012)); if (z.length() < 1.02) T.push(z); }
      if (!T.konec && (spred || p.z < 0.004 || fRez(p.x, p.y) > RP + 0.004) && Math.abs(fNev(p.x, p.y, p.z) - RP * 0.72) < 0.003) T.push(p); else T.konec = true;
    });
    tujAkson(T, i % 3 === 1, spred);
  });
  for (const [a, b, sg] of [[2.5, -0.5, 0], [0.9, -2.2, 1], [-2.6, 0.35, 0]]) { // čez sprednjo stran telesa (samo cel nevron)
    const A = v3(Math.cos(a), Math.sin(a), 0.45).normalize(), C = v3(Math.cos(b), Math.sin(b), 0.6).normalize(), T = [];
    for (let i = 0; i <= 9; i++) { const d = A.clone().lerp(C, i / 9 * 0.8).normalize(), p = v3(S.x + d.x * RS[0] * 1.1, S.y + d.y * RS[1] * 1.1, d.z * RS[2] * 1.1); T.push(naNivo(fNev, p, RP * 0.72)); }
    tujAkson(T, sg, true);
  }
  const tujMat = mat(0xffffff, { vertexColors: true }), tuji = dodaj(glavni, skupaj(tujiZ), tujMat), tujiSpredaj = dodaj(pokrov, skupaj(tujiS), tujMat);

  // ---------- deli glavnega pogleda ----------
  const OBA = ["prerez", "cela"], P1 = ["prerez"], najblizje = (M, x, y) => { const p = v3(); let b = null, m = 9; for (const a of M) { p.setFromMatrixPosition(a); const d = Math.hypot(p.x - x, p.y - y); if (d < m) { m = d; b = p.clone(); } } return b; };
  const OPIS = {
    telo: ["celicno-telo", "Celično telo (soma)", "Najdebelejši del nevrona z jedrom in večino organelov; obdaja ga celična membrana (v prerezu je njena debelina povečana). Tu se seštejejo signali iz dendritov.", NEV],
    dend: ["dendriti", "Dendriti", "Razvejani izrastki, ki sprejemajo signale drugih nevronov. Pri vsaki vejitvi so tanjši; gibalni nevron jih ima okoli deset in so v resnici dolgi tudi več kot 1 mm.", NEV],
    gric: ["aksonski-gric", "Aksonski grič", "Stožčast začetek aksona. Nisslovih telesc tu ni, mikrotubuli pa se zberejo v snope.", NEV],
    zac: ["zacetni-odsek", "Začetni odsek aksona", "Prvih 20–40 µm aksona brez mielina, z zelo veliko natrijevimi kanalčki. Tu se sproži živčni impulz, ko je vzburjenje dovolj močno.", NEV],
  };
  del(...OPIS.telo, [zun.telo, rezObroba], vrh(rezObroba, blizu(S.x - 0.15, S.y - 0.15, 0)), P1);
  del(...OPIS.telo, [zun.telo, pok.telo], vrh(pok.telo, blizu(S.x, S.y - 0.05, 0.2)), ["cela"]);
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
  del(...OPIS.dend, [zun.dend], vrh(zun.dend, blizu(-0.62, 0.66, 0.1)), P1);
  del(...OPIS.dend, [zun.dend, pok.dend], vrh(zun.dend, blizu(-0.62, 0.66, 0.1)), ["cela"]);
  del("sinapse-drugih", "Končiči drugih nevronov", "Aksoni drugih nevronov se dotikajo dendritov in telesa: zeleni gibalni nevron vzburijo, rdeči ga zavrejo. V resnici je sinaps več tisoč.", TUJ, [tuji], vrh(tuji, (p) => p.z - 0.5 * p.x), P1);
  del("sinapse-drugih", "Končiči drugih nevronov", "Aksoni drugih nevronov se dotikajo dendritov in telesa: zeleni gibalni nevron vzburijo, rdeči ga zavrejo. V resnici je sinaps več tisoč.", TUJ, [tuji, tujiSpredaj], vrh(tujiSpredaj, (p) => p.z), ["cela"]);
  del(...OPIS.gric, [zun.gric], vrh(zun.gric, (p) => -p.y - Math.abs(sA(p.x, p.y) - 0.27) + 0.6 * p.z), P1);
  del(...OPIS.gric, [zun.gric, pok.gric], vrh(pok.gric, blizu(...naOsi(0.27).setZ(0.1).toArray())), ["cela"]);
  del(...OPIS.zac, [zun.zac], vrh(zun.zac, blizu(...naOsi(0.55).setZ(0.1).toArray())), P1);
  del(...OPIS.zac, [zun.zac, pok.zac], vrh(pok.zac, blizu(...naOsi(0.42).setZ(0.1).toArray())), ["cela"]);
  const sOkna = (OKNO.s0 + OKNO.s1) / 2, AKS = ["akson", "Akson (nevrit)", "Dolg izrastek, ki prevaja živčni impulz stran od celičnega telesa. V modelu je močno skrajšan: v resnici je lahko dolg do 1 m (od hrbtenjače do stopala)."];
  del(...AKS, "#7f95ff", [akson], vrh(akson, blizu(...aks.ob(sOkna, -0.6, RA * 1.4).toArray())), P1);
  del(...AKS, "#7f95ff", [akson], vrh(akson, blizu(...aks.ob(zazemki[0], 0, RA).toArray())), ["cela"]);
  const MIEL = ["mielinska-ovojnica", "Mielinska ovojnica", "Membrana Schwannove celice, večkrat ovita okoli aksona (v oknu so vidne plasti). Izolira ga, zato impulz potuje hitreje. V hrbtenjači jo naredijo oligodendrociti."];
  del(...MIEL, B.mielin, [mielin, mielRez], vrh(mielin, blizu(...aks.ob((odseki[2][0] + odseki[2][1]) / 2 - 0.13, -0.2, RF).toArray())), P1);
  del(...MIEL, B.mielin, [mielin, mielPok], vrh(mielin, blizu(...aks.ob((odseki[2][0] + odseki[2][1]) / 2 - 0.13, -0.2, RF).toArray())), ["cela"]);
  del("schwannova-celica", "Jedro Schwannove celice", "Vsak odsek mielina je ena Schwannova celica. Jedro in večina citoplazme sta potisnjena na zunanjo stran ovoja.", "#7a52d8", [schw], vrh(schw, blizu(...aks.ob(jeM[0].s, jeM[0].fi, RF + 0.02).toArray())), OBA);
  del("ranvierjev-zazemek", "Ranvierjev zažemek", "Kratek gol del aksona med dvema odsekoma mielina, poln natrijevih kanalčkov; impulz skače od zažemka do zažemka. Dolg je le okoli 1 µm, tu je razširjen (pravo razmerje je v prikazu »Mielin«).", "#2fc9b4", [zazemek, kanali], vrh(zazemek, blizu(...aks.ob(zazemki[0], -0.2, RN * 1.5).toArray())), OBA);
  del("koncne-razvejitve", "Končne razvejitve aksona", "Akson se na koncu razveji. En gibalni nevron oživčuje več mišičnih vlaken hkrati (motorična enota); tu sta narisani dve, v resnici jih je od deset do več kot tisoč.", NEV, [razvejM], vrh(razvejM, (p) => p.y), OBA);
  del("sinapticni-koncici", "Sinaptični končiči", "Odebeljeni konci aksona na mišičnem vlaknu, veliki nekaj µm. V njih so mešički s prenašalcem acetilholinom; notranjost pokaže prikaz »Sinapsa«.", "#ff9d4d", [koncicM], vrh(koncicM, (p) => p.z + 0.4 * p.y), OBA);
  del("misicno-vlakno", "Skeletno mišično vlakno", "Tarča gibalnega nevrona: debela, prečno progasta celica z več jedri ob površini in miofibrilami v notranjosti. Ob impulzu se skrči.", MISICA, [misica, misKonca, miofibrile, misJedra], vrh(misica, blizu(-0.33, MIS[0].y + 0.1, 0.3)), OBA);
  const nadzor = [{ tip: "izbira", id: "prikaz", oznaka: "Prikaz", moznosti: [["prerez", "Prerez"], ["cela", "Cel nevron"]], vrednost: "prerez", ob: (v) => { pogled = v; pokrov.visible = v === "cela"; odprto.visible = v === "prerez"; } }];
  let pogled = "prerez"; nadzor[0].ob(ctx.zacetek?.prikaz || "prerez");
  const vsi = [...new Set(Object.values(POGLEDI).flat())];
  V.poliraj(group, vsi, {});
  nadzor.push(V.barveUcbenika(vsi, {}));
  return { group, get deli() { return POGLEDI[pogled]; }, nadzor, oder: "celica", pogled: [-0.28, 0.24, 1], dispose() {} };
}
