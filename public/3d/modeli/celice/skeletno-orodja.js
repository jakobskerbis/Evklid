// Skupna orodja prikazov skeletnega mišičnega vlakna (skeletno-vlakno.js): šum, ploskve iz funkcije, cevi, miofibrile z
// mnogokotnim prerezom, progavost in premik delov ob krčenju. Vse mere v tem in v sosednjih modulih so v mikrometrih.

// Mere sarkomere človeške mišice: debeli filamenti 1,6 µm; tanki 1,19–1,37 µm (tu 1,2); sproščeno vlakno v telesu
// ima sarkomere okoli 2,8 µm (Chen 2016), pri močnem krčenju okoli 2,2 µm.
export const DEBELI = 1.6, TANKI = 1.2, L0 = 2.8, L1 = 2.2;
export const POLA = DEBELI / 2; // od sredine sarkomere do meje pasov A in I, kjer ležijo triade

export function orodja(THREE, { hi, odpad }) {
  const v3 = (x, y, z) => new THREE.Vector3(x, y, z);
  const q = (n) => Math.max(3, Math.round(n * (hi ? 1 : 0.55)));
  const nakljucje = (seme) => () => ((seme = (seme * 16807) % 2147483647) - 1) / 2147483646;
  const hash = (x, y, z) => { const s = Math.sin(x * 127.1 + y * 311.7 + z * 74.7) * 43758.5453; return s - Math.floor(s); };
  function sum(x, y, z) { // gladek 3D šum vrednosti, -1 … 1
    const xi = Math.floor(x), yi = Math.floor(y), zi = Math.floor(z), xf = x - xi, yf = y - yi, zf = z - zi;
    const u = xf * xf * (3 - 2 * xf), v = yf * yf * (3 - 2 * yf), w = zf * zf * (3 - 2 * zf);
    const l = (a, b, t) => a + (b - a) * t, h = (a, b, c) => hash(xi + a, yi + b, zi + c);
    return 2 * l(l(l(h(0, 0, 0), h(1, 0, 0), u), l(h(0, 1, 0), h(1, 1, 0), u), v), l(l(h(0, 0, 1), h(1, 0, 1), u), l(h(0, 1, 1), h(1, 1, 1), u), v), w) - 1;
  }
  const nsd = (a, b) => (b ? nsd(b, a % b) : a);
  const mesano = (a, b, t) => a + (b - a) * t;
  const gladko = (a, b, x) => { const t = Math.min(1, Math.max(0, (x - a) / (b - a))); return t * t * (3 - 2 * t); };
  const hex = (a) => { const c = new THREE.Color(a); c.convertLinearToSRGB(); return [c.r * 255, c.g * 255, c.b * 255]; };
  function mat(barva, o = {}) {
    const m = new THREE.MeshPhysicalMaterial({ color: barva, roughness: 0.4, clearcoat: 0.8, clearcoatRoughness: 0.3, sheen: 0.5, sheenColor: new THREE.Color(0xffffff), sheenRoughness: 0.5, ...o });
    odpad.push(m);
    return m;
  }
  // snov ploskev reza: barve so v ogliščih, relief se ne doda
  const rezMat = (o = {}) => { const m = mat(0xffffff, { vertexColors: true, roughness: 0.55, clearcoat: 0.3, ...o }); m.userData.rez = true; return m; };

  // Tekstura iz funkcije f(u, v) → [r, g, b, a] (0 … 255); osvezi() jo izračuna znova (pasovi ob krčenju).
  function tekstura(w, h, f, { barvna = true, mip = true } = {}) {
    const d = new Uint8Array(w * h * 4), t = new THREE.DataTexture(d, w, h, THREE.RGBAFormat);
    const osvezi = () => {
      for (let j = 0; j < h; j++) for (let i = 0; i < w; i++) { const c = f((i + 0.5) / w, (j + 0.5) / h), k = (j * w + i) * 4; d[k] = c[0]; d[k + 1] = c[1]; d[k + 2] = c[2]; d[k + 3] = c.length > 3 ? c[3] : 255; }
      t.needsUpdate = true;
    };
    t.wrapS = t.wrapT = THREE.RepeatWrapping; t.magFilter = THREE.LinearFilter;
    t.minFilter = mip ? THREE.LinearMipmapLinearFilter : THREE.LinearFilter; t.generateMipmaps = mip; t.anisotropy = 4;
    if (barvna) t.colorSpace = THREE.SRGBColorSpace;
    osvezi(); odpad.push(t);
    t.userData.osvezi = osvezi;
    return t;
  }

  // Ploskev iz funkcije f(u, v, out), u in v od 0 do 1. zanka: v = 0 in v = 1 je isti rob (brez šiva v senčenju).
  // ven(p) = smer, v katero naj gledajo trikotniki; zavoj se izbere po večini.
  function ploskev(n, m, f, { uv, barva, zanka = false, ven } = {}) {
    const N = (n + 1) * (m + 1), pos = new Float32Array(N * 3), uvA = new Float32Array(N * 2), col = barva ? new Float32Array(N * 3) : null, idx = [], p = v3(0, 0, 0), c = new THREE.Color();
    for (let i = 0, k = 0; i <= n; i++) for (let j = 0; j <= m; j++, k++) {
      const u = i / n, v = j / m; f(u, zanka && j === m ? 0 : v, p); p.toArray(pos, k * 3);
      const t = uv ? uv(u, v, p) : [u, v]; uvA[k * 2] = t[0]; uvA[k * 2 + 1] = t[1];
      if (col) { c.set(barva(u, v, p)); c.toArray(col, k * 3); }
    }
    for (let i = 0; i < n; i++) for (let j = 0; j < m; j++) { const a = i * (m + 1) + j, b = a + m + 1; idx.push(a, a + 1, b, a + 1, b + 1, b); }
    if (ven) {
      const e = v3(0, 0, 0), h = v3(0, 0, 0); let k = Math.floor(idx.length / 180) * 2 + 1, glas = 0;
      while (nsd(k, m) > 1) k += 2; // brez skupnega delitelja z vrsto, da vzorec zajame vse strani
      const korak = k * 3;
      for (let i = 0; i < idx.length; i += korak) { p.fromArray(pos, idx[i] * 3); e.fromArray(pos, idx[i + 1] * 3).sub(p); h.fromArray(pos, idx[i + 2] * 3).sub(p); glas += e.cross(h).dot(ven(p)); }
      if (glas < 0) for (let i = 0; i < idx.length; i += 3) { const t = idx[i + 1]; idx[i + 1] = idx[i + 2]; idx[i + 2] = t; }
    }
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.BufferAttribute(pos, 3)); g.setAttribute("uv", new THREE.BufferAttribute(uvA, 2));
    if (col) g.setAttribute("color", new THREE.BufferAttribute(col, 3));
    g.setIndex(idx); g.computeVertexNormals();
    if (zanka) { const nr = g.attributes.normal; for (let i = 0; i <= n; i++) { const a = i * (m + 1), b = a + m; p.set(nr.getX(a) + nr.getX(b), nr.getY(a) + nr.getY(b), nr.getZ(a) + nr.getZ(b)).normalize(); nr.setXYZ(a, p.x, p.y, p.z); nr.setXYZ(b, p.x, p.y, p.z); } }
    return g;
  }

  // Cev s polmerom r(t) vzdolž krivulje; konca zaprta s kroglico. sredina (atribut) = točka osi, za premik brez raztezanja.
  function cev(kr, n, r, m, { kape = true, sredina = false } = {}) {
    const rF = typeof r === "function" ? r : () => r, F = kr.computeFrenetFrames(n, !!kr.closed), P = [];
    for (let i = 0; i <= n; i++) P.push(kr.getPointAt(i / n));
    // polkrogla na koncu: nekaj dodatnih obročev z manjšim polmerom
    const ob = [], kk = kape && !kr.closed ? (hi ? 3 : 2) : 0;
    const daj = (i, zam, k) => ob.push([i, zam, k]);
    for (let j = 0; j < kk; j++) { const a = (j / kk) * Math.PI / 2; daj(0, -Math.cos(a), Math.max(0.02, Math.sin(a))); }
    for (let i = 0; i <= n; i++) daj(i, 0, 1);
    for (let j = kk - 1; j >= 0; j--) { const a = (j / kk) * Math.PI / 2; daj(n, Math.cos(a), Math.max(0.02, Math.sin(a))); }
    const L = ob.length - 1, sr = [];
    const g = ploskev(L, m, (u, v, out) => {
      const [i, zam, k] = ob[Math.round(u * L)], a = v * Math.PI * 2, R = rF(i / n), T = F.tangents[i];
      out.copy(P[i]).addScaledVector(T, zam * R).addScaledVector(F.normals[i], Math.cos(a) * R * k).addScaledVector(F.binormals[i], Math.sin(a) * R * k);
      if (sredina) sr.push(P[i].x, P[i].y, P[i].z);
    }, { zanka: true, uv: (u, v) => [v, u] }); // zavoj: v teče okoli normale in binormale, u vzdolž tangente
    if (sredina) g.setAttribute("sredina", new THREE.Float32BufferAttribute(sr, 3));
    return g;
  }
  const krivulja = (T, zaprta = false) => new THREE.CatmullRomCurve3(T.map((p) => (Array.isArray(p) ? v3(...p) : p)), zaprta, "centripetal");

  // Združi geometrije; ohrani lastnosti, ki jih imajo vse (uv, color, sredina).
  function zdruzi(geos) {
    const kljuci = ["position", "normal", "uv", "color", "sredina", "m"].filter((k) => geos.every((g) => g.attributes[k])), out = new THREE.BufferGeometry(), idx = [];
    const N = geos.reduce((s, g) => s + g.attributes.position.count, 0);
    for (const k of kljuci) {
      const v = geos[0].attributes[k].itemSize, A = new Float32Array(N * v); let off = 0;
      for (const g of geos) { A.set(g.attributes[k].array, off); off += g.attributes[k].array.length; }
      out.setAttribute(k, new THREE.BufferAttribute(A, v));
    }
    let off = 0;
    for (const g of geos) { const n = g.attributes.position.count; if (g.index) for (const i of g.index.array) idx.push(i + off); else for (let i = 0; i < n; i++) idx.push(i + off); off += n; g.dispose(); }
    out.setIndex(idx);
    return out;
  }
  const barvno = (g, b) => { const c = new THREE.Color(b), n = g.attributes.position.count, A = new Float32Array(n * 3); for (let i = 0; i < n; i++) c.toArray(A, i * 3); g.setAttribute("color", new THREE.BufferAttribute(A, 3)); return g; };
  // Ravna ploskev iz obrisa [[a, b], …] (z luknjami), postavljena s funkcijo na(a, b) → [x, y, z]; smer = normala
  function plosca(obris, luknje, na, smer, barva) {
    const s = new THREE.Shape(obris.map(([a, b]) => new THREE.Vector2(a, b)));
    for (const l of luknje) s.holes.push(new THREE.Path(l.map(([a, b]) => new THREE.Vector2(a, b))));
    const g = new THREE.ShapeGeometry(s, 1), p = g.attributes.position, n = g.attributes.normal, ix = g.index.array, A = v3(0, 0, 0), B = v3(0, 0, 0), C = v3(0, 0, 0), S = v3(...smer);
    for (let i = 0; i < p.count; i++) { p.setXYZ(i, ...na(p.getX(i), p.getY(i))); n.setXYZ(i, ...smer); }
    for (let i = 0; i < ix.length; i += 3) {
      A.fromBufferAttribute(p, ix[i]); B.fromBufferAttribute(p, ix[i + 1]).sub(A); C.fromBufferAttribute(p, ix[i + 2]).sub(A);
      if (B.cross(C).dot(S) < 0) { const t = ix[i + 1]; ix[i + 1] = ix[i + 2]; ix[i + 2] = t; }
    }
    return barva == null ? g : barvno(g, barva);
  }
  const o = new THREE.Object3D();
  // Primerki iz seznama matrik ali { p, r: [x, y, z], s: [x, y, z] }
  function primerki(g, m, sez) {
    const im = new THREE.InstancedMesh(g, m, sez.length), c = new THREE.Color();
    sez.forEach((e, i) => {
      if (e.isMatrix4) im.setMatrixAt(i, e);
      else { o.position.set(e.p.x ?? e.p[0], e.p.y ?? e.p[1], e.p.z ?? e.p[2]); if (e.q) o.quaternion.copy(e.q); else o.rotation.set(...(e.r || [0, 0, 0])); o.scale.set(...(e.s || [1, 1, 1])); o.updateMatrix(); im.setMatrixAt(i, o.matrix); }
      const k = 0.86 + 0.22 * hash(i * 1.37, sez.length * 0.11, 7); im.setColorAt(i, c.setRGB(k, k, k));
    });
    return im;
  }

  // ---------- miofibrile z mnogokotnim prerezom ----------
  // središča [y, z] → celice; r(a, zamik) = polmer prereza v smeri a. Rob je gladek minimum simetral do sosed (Voronoi),
  // zato so ploskve ravne, vogali zaobljeni, sosede pa se nikoli ne sekajo. rob = največja oddaljenost od osi vlakna.
  function mnogokotniki(S, { razmak, reza, rob = Infinity }) {
    return S.map(([y, z], i) => {
      const H = [];
      S.forEach(([a, b], j) => { const d = Math.hypot(a - y, b - z); if (j !== i && d < razmak * 2.1) H.push([Math.atan2(b - z, a - y), d / 2 - reza]); });
      const rc = Math.hypot(y, z), odRoba = rob - rc;
      if (odRoba < razmak * 1.6) for (let k = -1; k <= 1; k++) { const f = Math.atan2(z, y) + k * 0.7; H.push([f, (rob - reza - rc * Math.cos(k * 0.7)) ]); }
      // devetkratna potenčna norma razdalj do simetral; vrednosti si zapomnimo na 256 delov kroga
      const TAB = new Float64Array(257), osn = Math.pow(razmak * 0.72, -9);
      const tocno = (k) => { if (!TAB[k]) { let s = osn; const a = (k / 256) * Math.PI * 2; for (const [f, h] of H) { const c = Math.cos(a - f) / h; if (c > 0) { const c2 = c * c, c4 = c2 * c2; s += c4 * c4 * c; } } TAB[k] = Math.pow(s, -1 / 9); } return TAB[k]; };
      const r = (a, zam = 0) => { const u = (a / (Math.PI * 2) - Math.floor(a / (Math.PI * 2))) * 256, k = Math.min(255, Math.floor(u)), t = u - k; return tocno(k) * (1 - t) + (t ? tocno(k + 1) * t : 0) + zam; };
      return { i, y, z, r, rc };
    });
  }
  // Pas sarkomere pri oddaljenosti x od Z-linije (µm) in dolžini L
  const pasPri = (x, L) => { const d = Math.abs(x - L / 2); if (x < 0.055 || x > L - 0.055) return "z"; if (d < DEBELI / 2) return d < 0.045 ? "m" : d < L / 2 - TANKI ? "h" : "a"; return "i"; };

  // Filamenti, ki štrlijo iz konca miofibrile c pri x (povečani in redkejši kot v resnici): [debeli, tanki]
  function copic(c, x, { raz, rD, rT, dolz }) {
    const deb = [], tan = [], naj = c.r(0) * 0.8;
    const nit = (y, z, l, k, r, m) => cev(krivulja([[x - 0.15, c.y + y, c.z + z], [x + l * 0.5, c.y + y * (1 + k * 0.3), c.z + z * (1 + k * 0.3)], [x + l, c.y + y * (1 + k), c.z + z * (1 + k)]]), 4, r, m);
    for (let i = -4; i <= 4; i++) for (let j = -4; j <= 4; j++) {
      const y = raz * (i + j / 2), z = raz * j * 0.866;
      if (Math.hypot(y, z) < naj) deb.push(nit(y, z, dolz * (0.55 + 0.2 * hash(i, j, 3)), 0.12, rD, hi ? 6 : 4));
      for (const s of [1, -1]) { const y2 = y + raz * 0.5, z2 = z + s * raz * 0.2887; if (Math.hypot(y2, z2) < naj) tan.push(nit(y2, z2, dolz * (0.85 + 0.3 * hash(j, i, 8 + s)), 0.22, rT, hi ? 5 : 3)); }
    }
    return [new THREE.Mesh(zdruzi(deb), mat(BARVE_M.MIO, { emissive: new THREE.Color(BARVE_M.MIO).multiplyScalar(0.15) })), new THREE.Mesh(zdruzi(tan), mat(BARVE_M.AKT, { emissive: new THREE.Color(BARVE_M.AKT).multiplyScalar(0.2) }))];
  }
  // Mitohondrij, prerezan v ravnini z = p.z: zadnja polovica telesa in ploskev reza z dvojno ovojnico in kristami.
  // Vrne [telo, rez]; a = nagib v ravnini, l in w = polovici dolžine in debeline.
  function mitoRez(p, a, l, w, seme = 1) {
    const ca = Math.cos(a), sa = Math.sin(a), nK = q(36), sup = (t, k) => { const c = Math.cos(t), s = Math.sin(t); return [Math.sign(c) * Math.pow(Math.abs(c), 0.72) * (l - w * (1 - k)), Math.sign(s) * Math.pow(Math.abs(s), 0.86) * w * k]; };
    const vP = ([x, y], z) => [p.x + x * ca - y * sa, p.y + x * sa + y * ca, p.z + z], kr = (k) => Array.from({ length: nK }, (_, i) => sup((i / nK) * Math.PI * 2, k));
    const telo = ploskev(q(12), nK, (u, v, o2) => { const f = u * Math.PI / 2, [x, y] = sup(v * Math.PI * 2, 1); o2.fromArray(vP([x * Math.cos(f), y * Math.cos(f)], -w * Math.sin(f))); }, { zanka: true, ven: (t) => W.copy(t).sub(p) });
    const G = [], d = w * 0.018;
    [[1, 0xb8651a], [0.93, 0xffe0a0], [0.86, 0xb8651a], [0.79, 0x7a3f12]].forEach(([k, b], i) => G.push(plosca(kr(k), [], (x, y) => vP([x, y], d * (i + 1)), [0, 0, 1], b)));
    const n = Math.max(3, Math.round((l * 1.5) / (w * 0.42)));
    for (let i = 0; i < n; i++) {
      const x = -l * 0.72 + (1.44 * l * (i + 0.5)) / n, h = w * 0.78 * Math.pow(Math.max(0.05, 1 - Math.pow(Math.abs(x) / (l * 0.95), 3)), 0.5), g = i % 2 ? 1 : -1, b = w * 0.075, n1 = 7, L = [], D2 = [];
      for (let j = 0; j <= n1; j++) { const t = j / n1, y = g * mesano(h, -h * (0.35 + 0.35 * hash(i, seme, 2)), t), xx = x + w * 0.09 * Math.sin(t * 4 + i * 2 + seme), bb = b * (j === n1 ? 0.45 : 1); L.push([xx - bb, y]); D2.unshift([xx + bb, y]); }
      G.push(plosca([...L, ...D2], [], (x1, y1) => vP([x1, y1], d * 5), [0, 0, 1], 0xffd67e));
    }
    return [telo, zdruzi(G)];
  }
  const W = v3(0, 0, 0);

  return { v3, q, nakljucje, hash, sum, mesano, gladko, hex, mat, rezMat, tekstura, ploskev, cev, krivulja, zdruzi, barvno, plosca, primerki, mnogokotniki, pasPri, copic, mitoRez };
}

// Barve prikazov (kjer skupna paleta celic nima svoje); pas A = miozin, pas I = aktin
export const BARVE_M = {
  AKT: "#4fe0b0", MIO: "#ff4f9a", GLAV: "#ffb0d4", MLIN: "#ff9b4a", ZLIN: "#9d8cff", TC: "#f4f6ff", PLO: "#ffb35c",
  SARKOLEMA: "#d9707c", LAMINA: "#e6c9a4", VEZ: "#efe0c6", KAP: "#f2a3ab", ERI: "#c8202c", SAT: "#35c2a2", SOS: "#c86a74",
  Z: 0x3a1a6e, M: 0x7a1f4c, H: 0xdc6a94, A: 0xb82c5e, I: 0xf6c3c4,
};
