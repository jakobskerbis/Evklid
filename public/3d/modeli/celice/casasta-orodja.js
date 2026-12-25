// Geometrijska orodja čašaste celice (casasta.js): mreže s pravilno obrnjenimi trikotniki, plasti na ploskvi prereza,
// zvezdasta telesa, prerezana z ravnino z = 0, in vrtenine membranskih mešičkov (ER, Golgijev aparat).
export function orodjaCasaste(THREE, visoka = true) {
  const V = (x = 0, y = 0, z = 0) => new THREE.Vector3(x, y, z);
  const _c = new THREE.Color();

  const isti = (a, b) => Math.abs(a.x - b.x) + Math.abs(a.y - b.y) + Math.abs(a.z - b.z) < 1e-9;
  function brezIzrojenih(T, idx) {
    const out = [];
    for (let i = 0; i < idx.length; i += 3) { const a = T[idx[i]], b = T[idx[i + 1]], c = T[idx[i + 2]]; if (!isti(a, b) && !isti(b, c) && !isti(a, c)) out.push(idx[i], idx[i + 1], idx[i + 2]); }
    return out;
  }
  // Geometrija iz točk, trikotnikov in (po želji) barv oglišč. smer(i, p) → vektor, proti kateremu naj gleda ploskev v
  // oglišču i; če je večina trikotnikov obrnjena stran, jih obrne vse.
  // Izrojeni trikotniki (na osi in v polih) odpadejo.
  function izTock(T, idx, barve, smer) {
    idx = brezIzrojenih(T, idx);
    const pos = new Float32Array(T.length * 3);
    T.forEach((p, i) => { pos[3 * i] = p.x; pos[3 * i + 1] = p.y; pos[3 * i + 2] = p.z; });
    if (smer) {
      let vsota = 0;
      const a = V(), b = V(), k = Math.max(1, Math.floor(idx.length / 300));
      for (let i = 0; i < idx.length; i += 3 * k) {
        const A = T[idx[i]]; a.subVectors(T[idx[i + 1]], A).cross(b.subVectors(T[idx[i + 2]], A));
        vsota += Math.sign(a.dot(smer(idx[i], A)));
      }
      if (vsota < 0) for (let i = 0; i < idx.length; i += 3) { const t = idx[i + 1]; idx[i + 1] = idx[i + 2]; idx[i + 2] = t; }
    }
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.BufferAttribute(pos, 3));
    if (barve) g.setAttribute("color", new THREE.BufferAttribute(Float32Array.from(barve), 3));
    g.setIndex(idx);
    g.computeVertexNormals();
    return g;
  }
  // Mreža vrstic (nv + 1) × (nu + 1) točk P(i, j); zaprt: zadnji stolpec se zlepi s prvim (brez šiva).
  function mreza(nu, nv, P, { zaprt = false, barva = null, smer = null } = {}) {
    const n = zaprt ? nu : nu + 1, T = [], idx = [], bar = barva ? [] : null;
    for (let j = 0; j <= nv; j++) for (let i = 0; i < n; i++) { const p = P(i, j); T.push(p); if (bar) { const c = barva(p, i, j); bar.push(c.r, c.g, c.b); } }
    for (let j = 0; j < nv; j++) for (let i = 0; i < nu; i++) { const a = j * n + i, b = j * n + ((i + 1) % n), d = a + n, e = b + n; idx.push(a, b, d, b, e, d); }
    return izTock(T, idx, bar, smer);
  }
  // Združi geometrije; barve[i] pobarva celo geometrijo, barve === true ohrani barve oglišč (brez njih bela).
  function zdruzi(geos, barve) {
    let n = 0, m = 0;
    for (const g of geos) { n += g.attributes.position.count; m += g.index ? g.index.count : g.attributes.position.count; }
    const pos = new Float32Array(3 * n), nor = new Float32Array(3 * n), col = barve ? new Float32Array(3 * n).fill(1) : null, idx = new Uint32Array(m);
    let o = 0, k = 0;
    geos.forEach((g, i) => {
      const c = g.attributes.position.count;
      pos.set(g.attributes.position.array, 3 * o); nor.set(g.attributes.normal.array, 3 * o);
      if (col && Array.isArray(barve)) { _c.set(barve[i]); for (let q = o; q < o + c; q++) { col[3 * q] = _c.r; col[3 * q + 1] = _c.g; col[3 * q + 2] = _c.b; } }
      else if (col && g.attributes.color) col.set(g.attributes.color.array, 3 * o);
      if (g.index) for (const x of g.index.array) idx[k++] = x + o; else for (let q = 0; q < c; q++) idx[k++] = q + o;
      o += c; g.dispose();
    });
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.BufferAttribute(pos, 3)); g.setAttribute("normal", new THREE.BufferAttribute(nor, 3));
    if (col) g.setAttribute("color", new THREE.BufferAttribute(col, 3));
    g.setIndex(new THREE.BufferAttribute(idx, 1));
    return g;
  }

  // ---------- plasti na ploskvi prereza (gleda proti +z) ----------
  const bela = new THREE.Color(0xffffff);
  // dvosloj fosfolipidov: temni glavi ob obeh straneh, svetel rep v sredini
  const DVOSLOJ = (b) => { const c = new THREE.Color(b), g = c.clone().multiplyScalar(0.5); return [[0, 0.2, g], [0.34, 0.66, c.clone().lerp(bela, 0.55)], [0.8, 1, g]]; };
  // dvojna ovojnica (jedro, mitohondrij): dva dvosloja z ozkim presledkom
  const DVOJNA = (b, vmes) => { const c = new THREE.Color(b), g = c.clone().multiplyScalar(0.55), s = c.clone().lerp(bela, 0.4); return [[0, 0.24, g], [0.3, 0.36, s], [0.42, 0.6, new THREE.Color(vmes)], [0.66, 0.72, s], [0.78, 1, g]]; };
  function barvaPlasti(pl, s, out) {
    for (let i = 0; i < pl.length; i++) {
      const [a, b, c] = pl[i];
      if (s <= b + 1e-6) return s >= a - 1e-6 || i === 0 ? out.copy(c) : out.copy(pl[i - 1][2]).lerp(c, (s - pl[i - 1][1]) / (a - pl[i - 1][1]));
    }
    return out.copy(pl[pl.length - 1][2]);
  }
  // Trak med krivuljama A (s = 0) in B (s = 1) v ravnini z = zam; pora(t) → barva pore ali null.
  function trak(A, B, pl, { zam = 0, zaprt = false, pora = null } = {}) {
    if (!visoka && pl.length > 2) pl = [[0, 0.28, pl[0][2]], [0.5, 0.5, pl[pl.length >> 1][2]], [0.72, 1, pl.at(-1)[2]]]; // manj plasti na telefonu
    const S = [...new Set(pl.flatMap(([a, b]) => [a, b]).concat(0, 1))].sort((a, b) => a - b), n = A.length;
    return mreza(zaprt ? n : n - 1, S.length - 1, (i, j) => V().lerpVectors(A[i], B[i], S[j]).setZ(zam), {
      zaprt, smer: () => V(0, 0, 1),
      barva: (p, i, j) => (pora && S[j] > 0.01 && S[j] < 0.99 && pora(i / n)) || barvaPlasti(pl, S[j], _c),
    });
  }

  // ---------- telo, zvezdasto okoli c, prerezano z ravnino z = 0: polovica z ≤ 0 in krog na ploskvi prereza ----------
  // R(smer) = polmer v smeri; obris (b = 0) leži natanko v ravnini prereza.
  function prerezanoTelo(c, R, na, nb) {
    const d = V(), dir = [];
    const tocka = (i, j) => { const a = (i / na) * Math.PI * 2, b = (j / nb) * Math.PI / 2; d.set(Math.cos(a) * Math.cos(b), Math.sin(a) * Math.cos(b), j ? -Math.sin(b) : 0); return d.clone().multiplyScalar(R(d)).add(c); };
    const rob = []; for (let i = 0; i < na; i++) { rob.push(tocka(i, 0)); dir.push(d.clone()); }
    return {
      rob,
      lupina: (barva) => mreza(na, nb, tocka, { zaprt: true, barva, smer: (i, p) => V().subVectors(p, c) }),
      // ploskev prereza do deleža k obrisa; barva(p, s) s = 0 v sredini, 1 na robu
      krog: (nr, k, barva, zam = 0) => mreza(na, nr, (i, j) => V().lerpVectors(c, rob[i], (k * j) / nr).setZ(zam), { zaprt: true, barva: (p, i, j) => barva(p, j / nr), smer: () => V(0, 0, 1) }),
      // plasti ob robu, od deleža debeline d (v µm) do obrisa
      ovoj: (deb, pl, zam, pora) => trak(rob.map((p) => p.clone().addScaledVector(V().subVectors(c, p).normalize(), deb)), rob, pl, { zam, zaprt: true, pora }),
    };
  }
  // Polmer kapsule (mitohondrij) z osjo u, polovico valja h in polmerom r v smeri d.
  const kapsula = (u, h, r) => (d) => { const a = Math.abs(d.dot(u)), p = Math.sqrt(Math.max(1e-9, 1 - a * a)), t = r / p; return t * a <= h ? t : h * a + Math.sqrt(Math.max(0, r * r - h * h * p * p)); };

  // Prerezan mitohondrij (r ≈ 0,25 µm): telo, dvojna membrana in kriste, ki izmenično segajo z obeh strani.
  function mitohondrij(c, kot, h, r, hi) {
    const u = V(Math.cos(kot), Math.sin(kot), 0), n = V(-u.y, u.x, 0), t = prerezanoTelo(c, kapsula(u, h, r), hi ? 30 : 12, hi ? 3 : 1);
    const matriks = new THREE.Color(0x9a4a12), zunaj = new THREE.Color(0xe08a22), kos = [t.lupina(() => zunaj), t.krog(1, 1, () => matriks), t.ovoj(0.075, [[0, 0.3, new THREE.Color(0xffe0a0)], [0.4, 0.6, new THREE.Color(0x8a3c0c)], [0.7, 1, new THREE.Color(0xffc862)]], 0.006)];
    const nk = Math.max(2, Math.round((2 * h + r) / (hi ? 0.17 : 0.32))), kr = new THREE.Color(0xffd67e);
    for (let i = 0; i < nk; i++) {
      const a = -h - r * 0.45 + ((2 * h + r * 0.9) * (i + 0.5)) / nk, s = i % 2 ? 1 : -1, sir = Math.sqrt(Math.max(0, r * r - Math.max(0, Math.abs(a) - h) ** 2)) - 0.05;
      const o = c.clone().addScaledVector(u, a), k = (x, y) => o.clone().addScaledVector(u, x).addScaledVector(n, s * y).setZ(0.007);
      kos.push(mreza(1, 1, (x, y) => k((x - 0.5) * 0.055, y ? sir : -sir * 0.5), { barva: () => kr, smer: () => V(0, 0, 1) }));
    }
    return zdruzi(kos, true);
  }

  // Sploščen membranski mešiček kot vrtenina okoli osi celice, polovica z ≤ 0 (φ od π do 2π), z obema ploskvama prereza.
  // C(s, φ) → [polmer, y] srednje ploskve, s od 0 do 1; deb(s) debelina; osno: mešiček sega do osi (skodelica).
  function mesicek({ C, deb, ns, nf, osno = false, barva, plasti, preslikaj }) {
    const obod = (s, f, str) => {
      const e = 0.004, a = C(Math.max(0, s - e), f), b = C(Math.min(1, s + e), f), p = C(s, f), l = Math.hypot(b[0] - a[0], b[1] - a[1]) || 1;
      const k = osno ? Math.sqrt(Math.max(0, 1 - Math.max(0, (s - 0.93) / 0.07) ** 2)) : Math.sqrt(Math.max(0, 1 - Math.max(0, (Math.abs(s - 0.5) - 0.44) / 0.06) ** 2));
      const h = str * deb(s) * 0.5 * k;
      return [Math.max(0, p[0] - ((b[1] - a[1]) / l) * h), p[1] + ((b[0] - a[0]) / l) * h];
    };
    // gostejše točke ob zaobljenem robu
    const S = []; for (let i = 0; i <= ns; i++) S.push(osno ? (i / ns) * 0.93 : 0.06 + (i / ns) * 0.88);
    for (const x of [0.6, 0.9, 1]) { S.push(osno ? 0.93 + 0.07 * x : 0.94 + 0.06 * x); if (!osno) S.unshift(0.06 - 0.06 * x); }
    const N = S.length, tocka = (i, j) => { const f = Math.PI * (1 + j / nf), prva = i < N, s = prva ? S[i] : S[2 * N - 1 - i], [d, y] = obod(s, f, prva ? 1 : -1); return preslikaj(d, y, f); };
    const sredina = (k) => { const i = k % (2 * N), j = Math.floor(k / (2 * N)), f = Math.PI * (1 + j / nf), [d, y] = C(i < N ? S[i] : S[2 * N - 1 - i], f); return preslikaj(d, y, f); };
    const g = mreza(2 * N, nf, tocka, { zaprt: true, barva: () => barva, smer: (k, p) => V().subVectors(p, sredina(k)) });
    const rez = [0, nf].map((j) => trak(S.map((_, i) => tocka(2 * N - 1 - i, j)), S.map((_, i) => tocka(i, j)), plasti, { zam: 0.004 }));
    return { g, rez, naPovrsini: (s, f, str, odmik) => { const e = obod(s, f, str), sr = C(s, f), l = Math.hypot(e[0] - sr[0], e[1] - sr[1]) || 1; return preslikaj(e[0] + ((e[0] - sr[0]) / l) * odmik, e[1] + ((e[1] - sr[1]) / l) * odmik, f); } };
  }

  // Enotska krogla iz ikozaedra s skupnimi oglišči: { smeri, idx }.
  function ikoza(detajl) {
    const g = new THREE.IcosahedronGeometry(1, detajl), p = g.attributes.position, m = new Map(), smeri = [], idx = [];
    for (let i = 0; i < p.count; i++) {
      const k = [p.getX(i), p.getY(i), p.getZ(i)].map((x) => Math.round(x * 1e4)).join();
      if (!m.has(k)) { m.set(k, smeri.length); smeri.push(V().fromBufferAttribute(p, i).normalize()); }
      idx.push(m.get(k));
    }
    g.dispose();
    return { smeri, idx };
  }
  // Gladka krivulja skozi točke [x, y] (monotona Hermitova), brez prenihajev.
  function krivulja(T) {
    const n = T.length, s = [], m = [];
    for (let i = 0; i < n - 1; i++) s.push((T[i + 1][1] - T[i][1]) / (T[i + 1][0] - T[i][0]));
    for (let i = 0; i < n; i++) m.push(i === 0 ? s[0] : i === n - 1 ? s[n - 2] : s[i - 1] * s[i] <= 0 ? 0 : (2 * s[i - 1] * s[i]) / (s[i - 1] + s[i]));
    return (x) => {
      if (x <= T[0][0]) return T[0][1];
      if (x >= T[n - 1][0]) return T[n - 1][1];
      let i = 0; while (x > T[i + 1][0]) i++;
      const h = T[i + 1][0] - T[i][0], t = (x - T[i][0]) / h, t2 = t * t, t3 = t2 * t;
      return (2 * t3 - 3 * t2 + 1) * T[i][1] + (t3 - 2 * t2 + t) * h * m[i] + (3 * t2 - 2 * t3) * T[i + 1][1] + (t3 - t2) * h * m[i + 1];
    };
  }
  return { V, izTock, mreza, zdruzi, DVOSLOJ, DVOJNA, trak, prerezanoTelo, mitohondrij, mesicek, ikoza, krivulja };
}
