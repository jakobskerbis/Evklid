// Jetrni režnjič: šesterokotni režnjič s centralno veno v sredini in portalnimi prostori (vejica portalne vene, vejica
// jetrne arterije, žolčni vod) v vogalih; vmes ploščice jetrnih celic in sinusoidi. Mere: Ross & Pawlina, Histology
// (8. izd.), Junqueira's Basic Histology (16. izd.), pogl. Jetra; viri v viri.json. Gradi se v µm. Pogodba: docs/3d.md.

export const info = {
  id: "organ-jetrni-reznjic",
  naslov: "Jetrni režnjič",
  podrocje: "organi",
  predmet: "BIO",
  opis: "Rezina jetrnega režnjiča, širokega slabih 0,7 mm. Kri teče iz vogalov po sinusoidih med ploščicami jetrnih celic proti centralni veni, žolč pa v nasprotni smeri proti žolčnim vodom v vogalih. Ploščic je manj in sinusoidi so širši kot v resnici; človeški režnjiči nimajo ostre meje.",
  poskusi: "Spredaj, kjer je zgornja plast celic odstranjena, primerjaj smer rdečih krvničk in zelenih kapljic: kam teče kri in kam žolč?",
  merilo: { m: 800e-6, oznaka: "0,8 mm" },
};

export function zgradi(THREE, ctx = {}) {
  const hi = ctx.kakovost !== "nizka";
  const gib = ctx.gibanje !== false;
  const S = 1 / 400;
  const group = new THREE.Group();
  const svet = new THREE.Group();
  svet.scale.setScalar(S);
  group.add(svet);
  const U = (v) => [v.x * S, v.y * S, v.z * S].map((x) => Math.round(x * 1000) / 1000);
  const odpad = [];
  const V = (x, y, z) => new THREE.Vector3(x, y, z);
  const o = new THREE.Object3D();
  let seme = 13;
  const rnd = () => ((seme = (seme * 16807) % 2147483647) - 1) / 2147483646;

  // ---------- orodja ----------
  function mat(barva, x = {}) {
    const c = new THREE.Color(barva);
    const m = new THREE.MeshPhysicalMaterial({
      color: c, roughness: 0.52, clearcoat: 0.35, clearcoatRoughness: 0.4,
      sheen: 0.5, sheenRoughness: 0.55, sheenColor: c.clone().lerp(new THREE.Color(0xffffff), 0.45), ...x,
    });
    odpad.push(m);
    return m;
  }
  // Ponovljiv gladek šum na [0, 1]² (vsota sinusov s celimi frekvencami).
  function valovi(s, k, fu, fv = fu) {
    seme = s;
    const w = [];
    for (let i = 0; i < k; i++) w.push([Math.round((rnd() - 0.5) * 2 * fu), Math.round((rnd() - 0.5) * 2 * fv) || 1, rnd() * 6.283, 0.4 + rnd()]);
    const vs = w.reduce((a, x) => a + x[3], 0);
    return (u, v) => w.reduce((a, [m, n, p, am]) => a + am * Math.sin(6.283 * (m * u + n * v) + p), 0) / vs;
  }
  function tekstura(n, f) {
    const d = new Uint8Array(n * n * 4);
    for (let j = 0; j < n; j++) for (let i = 0; i < n; i++) {
      const g = Math.max(0, Math.min(255, Math.round(f(i / n, j / n) * 255))), k = (j * n + i) * 4;
      d[k] = d[k + 1] = d[k + 2] = g; d[k + 3] = 255;
    }
    const t = new THREE.DataTexture(d, n, n, THREE.RGBAFormat);
    t.wrapS = t.wrapT = THREE.RepeatWrapping;
    t.magFilter = THREE.LinearFilter;
    t.minFilter = THREE.LinearMipmapLinearFilter;
    t.generateMipmaps = true;
    t.needsUpdate = true;
    odpad.push(t);
    return t;
  }
  function geo(pos, nor, uv, idx) {
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3));
    if (nor) g.setAttribute("normal", new THREE.Float32BufferAttribute(nor, 3));
    g.setAttribute("uv", new THREE.Float32BufferAttribute(uv || new Array((pos.length / 3) * 2).fill(0), 2));
    g.setIndex(idx);
    if (!nor) g.computeVertexNormals();
    return g;
  }
  function zdruzi(geos) {
    const pos = [], nor = [], uv = [], idx = [];
    let off = 0;
    for (const g0 of geos) {
      const g = g0, p = g.attributes.position, n = g.attributes.normal, t = g.attributes.uv;
      for (let k = 0; k < p.count; k++) {
        pos.push(p.getX(k), p.getY(k), p.getZ(k));
        nor.push(n.getX(k), n.getY(k), n.getZ(k));
        uv.push(t ? t.getX(k) : 0, t ? t.getY(k) : 0);
      }
      if (g.index) for (let k = 0; k < g.index.count; k++) idx.push(g.index.getX(k) + off);
      else for (let k = 0; k < p.count; k++) idx.push(k + off);
      off += p.count;
      g0.dispose();
    }
    return geo(pos, nor, uv, idx);
  }
  // Cev s spremenljivim polmerom r(t) po krivulji skozi točke; zaobljena konca.
  function cev(tocke, r, nSeg, nRad = hi ? 8 : 6, kapi = true) {
    const kr = new THREE.CatmullRomCurve3(tocke.map((p) => V(...p)));
    const fr = kr.computeFrenetFrames(nSeg, false), P = new THREE.Vector3();
    const pos = [], idx = [];
    for (let i = 0; i <= nSeg; i++) {
      kr.getPointAt(i / nSeg, P);
      const rr = typeof r === "function" ? r(i / nSeg) : r, N = fr.normals[i], B = fr.binormals[i];
      for (let j = 0; j < nRad; j++) {
        const a = (j / nRad) * 6.283, c = Math.cos(a) * rr, s = Math.sin(a) * rr;
        pos.push(P.x + c * N.x + s * B.x, P.y + c * N.y + s * B.y, P.z + c * N.z + s * B.z);
      }
    }
    for (let i = 0; i < nSeg; i++) for (let j = 0; j < nRad; j++) {
      const a = i * nRad + j, b = i * nRad + ((j + 1) % nRad);
      idx.push(a, b, a + nRad, b, b + nRad, a + nRad);
    }
    if (kapi) for (const [i, sg] of [[0, -1], [nSeg, 1]]) {
      kr.getPointAt(i / nSeg, P);
      const T = fr.tangents[i], rr = typeof r === "function" ? r(i / nSeg) : r, c = pos.length / 3;
      pos.push(P.x + T.x * rr * 0.7 * sg, P.y + T.y * rr * 0.7 * sg, P.z + T.z * rr * 0.7 * sg);
      for (let j = 0; j < nRad; j++) {
        const a = i * nRad + j, b = i * nRad + ((j + 1) % nRad);
        if (sg < 0) idx.push(c, b, a); else idx.push(c, a, b);
      }
    }
    return geo(pos, null, null, idx);
  }
  const polkrogla = (n, m) => new THREE.SphereGeometry(1, n, m, 0, Math.PI * 2, 0, Math.PI / 2);
  const kroglica = (x, y, z, rx, ry = rx, rz = rx, n = hi ? 14 : 9) => new THREE.SphereGeometry(1, n, Math.round(n * 0.7)).scale(rx, ry, rz).translate(x, y, z);

  const RH = 340, H = 96, Y1 = H / 2, Y0 = -H / 2; // polmer šesterokotnika (do vogala), višina rezine
  const RCV = 42, RTR = 62; // centralna vena, portalni prostor
  const PL = 4, HC = H / PL, LC = 22, T0 = 20; // plasti celic v rezini, višina, dolžina in debelina jetrne celice (~ 20–25 µm)
  const YK = Y1 - HC; // višina, do katere je v izrezu odstranjena zgornja plast celic
  const VOG = [0, 1, 2, 3, 4, 5].map((k) => V(Math.cos((k * Math.PI) / 3 + Math.PI / 6) * RH, 0, Math.sin((k * Math.PI) / 3 + Math.PI / 6) * RH));
  const rHex = (a) => { const f = ((((a - Math.PI / 6) % (Math.PI / 3)) + Math.PI / 3) % (Math.PI / 3)) - Math.PI / 6; return (RH * Math.cos(Math.PI / 6)) / Math.cos(f); };
  const vTriadi = (x, z, m = 0) => VOG.some((c) => Math.hypot(x - c.x, z - c.z) < RTR + m);
  // izrez spredaj: brez zgornje plasti celic, da se vidijo žolčni kanalčki med celicama
  const vIzrezu = (a, r) => { const d = Math.abs(((a - 1.25 + Math.PI * 3) % (Math.PI * 2)) - Math.PI); return d < 0.72 && r > 92; };

  // ---------- materiali ----------
  const sum = valovi(4, 12, 6), sum2 = valovi(9, 16, 14);
  const stTex = tekstura(128, (u, v) => 0.86 + 0.08 * sum(u, v) + 0.06 * sum2(u, v));
  const celTex = tekstura(64, (u, v) => 0.88 + 0.07 * sum(u, v) + 0.09 * sum2(u, v)); // zrnata citoplazma
  // luknjičava (fenestrirana) stena sinusoida: skupine drobnih odprtin
  const oknaTex = tekstura(64, (u, v) => { const x = (u * 6) % 1 - 0.5, y = (v * 6) % 1 - 0.5; return Math.hypot(x, y) < 0.27 && (Math.floor(u * 6) + Math.floor(v * 6) * 2) % 5 ? 0.15 : 1; });
  const M = {
    hep: mat(0xc67660, { bumpMap: celTex, map: celTex, bumpScale: 0.8, roughness: 0.55, clearcoat: 0.25 }),
    jedro: mat(0x5f3f98, { roughness: 0.45, clearcoat: 0.6 }),
    sin: mat(0x8e2f3a, { roughness: 0.45, clearcoat: 0.6, emissive: 0x2a0508 }),
    endo: mat(0xf08a98, { map: oknaTex, alphaMap: oknaTex, roughness: 0.5, transparent: true, opacity: 0.5, side: THREE.DoubleSide, depthWrite: false }),
    dno: mat(0xb9705a, { map: stTex, bumpMap: stTex, bumpScale: 1.2 }),
    zolc: mat(0x4cc25a, { roughness: 0.3, clearcoat: 0.9, emissive: 0x0b3a10 }),
    cv: mat(0x7a72cc, { roughness: 0.35, clearcoat: 0.8, side: THREE.DoubleSide }),
    pv: mat(0x7b72cc, { roughness: 0.35, clearcoat: 0.8, side: THREE.DoubleSide }), art: mat(0xd23c48, { roughness: 0.35, clearcoat: 0.8 }),
    vod: mat(0x5fb878, { roughness: 0.4, clearcoat: 0.7 }), lumen: mat(0x2b1d24, { roughness: 0.8 }),
    vez: mat(0xe2b9b0, { bumpMap: stTex, map: stTex, bumpScale: 2, roughness: 0.65, clearcoat: 0.2 }),
    kupf: mat(0xf0d08a, { roughness: 0.45, clearcoat: 0.5 }),
    kri: mat(0xe0303c, { roughness: 0.3, clearcoat: 1, emissive: 0x400808 }), bil: mat(0xb6ff8a, { roughness: 0.3, clearcoat: 1, emissive: 0x2c6a10 }),
  };

  // ---------- ploščice jetrnih celic: valovite stene, debele eno celico, ki se proti robu razvejijo ----------
  // sosednje ploščice valovijo skupaj, zato ostane med njimi povsod prostor za sinusoid
  const kot = (a, r) => a + (7 * Math.sin(r * 0.03 + 2 * Math.sin(a * 3)) + 3 * Math.sin(r * 0.071 + 2 * Math.sin(a * 2 + 1))) / Math.max(r, 60);
  const PLOSCE = [];
  for (let k = 0; k < 12; k++) PLOSCE.push({ a: (k / 12) * 6.2832 + 0.13, r0: RCV + 14 });
  for (let k = 0; k < 12; k++) PLOSCE.push({ a: ((k + 0.5) / 12) * 6.2832 + 0.13, r0: 104 + 8 * (k % 2), razvoj: 6.2832 / 24 });
  for (let k = 0; k < 24; k++) PLOSCE.push({ a: ((k + 0.5) / 24) * 6.2832 + 0.13, r0: 204 + 9 * (k % 3), razvoj: 6.2832 / 48 });
  const celice = [], jedra = [], kanG = [], pikeK = [], endG = [], potiZ = [];
  seme = 5;
  const celica = (x, y, z, dx, dz, l, t, r, cela = false) => celice.push({ x, y, z, cela, a: Math.atan2(dz, dx) + (rnd() - 0.5) * 0.14, n: (rnd() - 0.5) * 0.1, l, t, b: 0.9 + 0.13 * rnd() + 0.05 * Math.cos((r / RH) * 3) });
  for (const p of PLOSCE) {
    // pot po korakih dolžine ene celice
    const pot = [];
    let r = p.r0;
    for (;;) {
      const a = kot(p.a, r), x = Math.cos(a) * r, z = Math.sin(a) * r;
      if (r > rHex(a) - 30 || vTriadi(x, z, 11)) break;
      pot.push({ x, z, r, a });
      const a2 = kot(p.a, r + 1);
      r += LC / Math.hypot((r + 1) * Math.cos(a2) - x, (r + 1) * Math.sin(a2) - z);
    }
    if (pot.length < 2) continue;
    p.pot = pot;
    const n = pot.length;
    pot.forEach((q, i) => {
      const u = pot[Math.min(i + 1, n - 1)], w = pot[Math.max(i - 1, 0)], l = Math.hypot(u.x - w.x, u.z - w.z);
      q.dx = (u.x - w.x) / l; q.dz = (u.z - w.z) / l; q.iz = vIzrezu(q.a, q.r);
    });
    for (let k = 0; k < PL; k++) for (let i = 0; i < n - (k % 2); i++) {
      // celice sosednjih plasti so zamaknjene za pol celice
      const f = k % 2 ? 0.5 : 0, A = pot[i], B = pot[Math.min(i + 1, n - 1)], x = A.x + (B.x - A.x) * f, z = A.z + (B.z - A.z) * f;
      if (k === PL - 1 && A.iz) continue;
      const t = T0 * (0.94 + 0.12 * rnd());
      celica(x, Y0 + HC * (k + 0.5), z, A.dx, A.dz, LC * 1.05, t, A.r, i === 0 || i === n - 1 - (k % 2));
      if (k === PL - 1 || (k === PL - 2 && A.iz)) {
        const y = Y0 + HC * (k + 1), dve = k === PL - 1 && rnd() < 0.22; // približno petina jetrnih celic ima dve jedri
        for (const s of dve ? [-1, 1] : [0]) if (k === PL - 1) jedra.push([x + A.dx * (s * 4.6 + 2 * (rnd() - 0.5)), y - 0.4, z + A.dz * (s * 4.6 + 2 * (rnd() - 0.5)), dve ? 3 : 3.9]);
        // kanalček je med celicama: na prerezu ga vidimo kot drobno luknjico na meji
        if (k === PL - 1) if (i < n - 1) pikeK.push([(A.x + B.x) / 2 + (B.x - A.x) * f, y + 0.1, (A.z + B.z) / 2 + (B.z - A.z) * f]);
      }
    }
    // razvejitev: v spodnji plasti je ploščica povezana s sosednjo, nad povezavo je odprtina, skozi katero se sinusoida združita
    if (p.razvoj) {
      const q = pot[0], a = kot(p.a - p.razvoj, q.r - 6), x = Math.cos(a) * (q.r - 6), z = Math.sin(a) * (q.r - 6), l = Math.hypot(q.x - x, q.z - z);
      celica((q.x + x) / 2, Y0 + HC * 0.5, (q.z + z) / 2, (q.x - x) / l, (q.z - z) / l, l - T0 * 0.6, T0 * 0.95, q.r, true);
    }
    // žolčni kanalčki v izrezu: vzdolžni med spodnjo in odstranjeno zgornjo plastjo, prečni navzdol med sosednjima celicama
    const iz = pot.filter((q) => q.iz);
    if (iz.length > 2) {
      kanG.push(cev(iz.map((q, i) => [q.x + q.dz * 1.6 * (i % 2 ? 1 : -1), YK + 0.4, q.z - q.dx * 1.6 * (i % 2 ? 1 : -1)]), 1.7, iz.length * (hi ? 4 : 2), hi ? 6 : 3));
      for (const q of iz) for (const sg of [-1, 1]) kanG.push(cev([[q.x, YK + 0.4, q.z], [q.x + q.dz * sg * 3.5, YK, q.z - q.dx * sg * 3.5], [q.x + q.dz * sg * 6, YK - 2.5, q.z - q.dx * sg * 6]], (t) => 1.4 - 0.7 * t, 2, hi ? 5 : 3));
      potiZ.push(iz.map((q) => V(q.x, YK + 1.6, q.z)));
    }
    // stena sinusoida: tanek endotelij, z ozkim (Dissejevim) prostorom ločen od jetrnih celic
    for (const sg of [-1, 1]) {
      const pos = [], idx = [], uv = [];
      pot.slice(0, n - 1).forEach((q, i) => {
        const y = q.iz ? YK : Y1;
        for (const [d, yy] of [[2.2, Y0 + 3], [2.2, y - 1.5], [3.4, y - 1.5]]) { pos.push(q.x - q.dz * sg * (T0 / 2 + d), yy, q.z + q.dx * sg * (T0 / 2 + d)); uv.push(i, yy / 20); }
        if (i) { const b = i * 3, a = b - 3; idx.push(a, b, a + 1, a + 1, b, b + 1, a + 1, b + 1, a + 2, a + 2, b + 1, b + 2); }
      });
      if (pos.length > 9) endG.push(geo(pos, null, uv, idx));
    }
  }
  // jetrna celica: večploskovno telo s posnetimi robovi; ploskve = [os, smer], izpuščene so tiste, ki jih pokrijejo sosednje celice
  const VSE = [[0, -1], [0, 1], [1, 1], [2, -1], [2, 1]];
  function telo(b, ploskve = VSE) {
    const pos = [], idx = [], x = [-0.5, -0.5 + b, 0.5 - b, 0.5], N = 4, st = (i) => i === 0 || i === N - 1;
    for (const [a, sg] of ploskve) {
      const c = (a + 1) % 3, d = (a + 2) % 3;
      const o0 = pos.length / 3;
      for (let i = 0; i < N; i++) for (let j = 0; j < N; j++) {
        const p = [0, 0, 0]; p[c] = x[i]; p[d] = x[j];
        const rob = (st(i) ? 1 : 0) + (st(j) ? 1 : 0);
        p[a] = sg * (0.5 - (rob ? b * (rob === 2 ? 0.8 : 0.45) : 0));
        if (rob === 2) { p[c] *= 1 - b * 0.7; p[d] *= 1 - b * 0.7; } else if (rob) { if (st(i)) p[c] *= 1 - b * 0.35; if (st(j)) p[d] *= 1 - b * 0.35; }
        pos.push(...p);
      }
      for (let i = 0; i < N - 1; i++) for (let j = 0; j < N - 1; j++) {
        const q = o0 + i * N + j, t = sg > 0 ? [q, q + N, q + 1, q + 1, q + N, q + N + 1] : [q, q + 1, q + N, q + 1, q + N + 1, q + N];
        idx.push(...t);
      }
    }
    const uv = []; for (let i = 0; i < pos.length; i += 3) uv.push(pos[i] + pos[i + 1] * 0.7 + 0.5, pos[i + 2] + pos[i + 1] * 0.7 + 0.5);
    return geo(pos, null, uv, idx);
  }
  const vrhnja = (c) => (c.y > Y1 - HC || (c.y > YK - HC && vIzrezu(Math.atan2(c.z, c.x), Math.hypot(c.x, c.z))));
  const barvaC = new THREE.Color();
  const postavi = (g, sez) => {
    const m = new THREE.InstancedMesh(g, M.hep, sez.length);
    sez.forEach((c, i) => {
      o.position.set(c.x, c.y, c.z); o.rotation.set(0, -c.a, c.y > Y1 - HC ? 0 : c.n); o.scale.set(c.l, HC * 1.03, c.t); o.updateMatrix(); m.setMatrixAt(i, o.matrix);
      m.setColorAt(i, barvaC.setRGB(c.b, c.b * (0.97 + 0.05 * Math.sin(i * 7.1)), c.b));
    });
    m.computeBoundingSphere();
    return m;
  };
  // tri skupine: vidne od zgoraj, konci ploščic in celice, vidne samo iz sinusoida
  const skatla = new THREE.BoxGeometry(0.97, 0.96, 1);
  const vrh = postavi(telo(0.17, VSE.slice(2)), celice.filter((c) => vrhnja(c) && !(hi && c.cela)));
  const konci = postavi(hi ? telo(0.17) : skatla, celice.filter((c) => c.cela && !(vrhnja(c) && !hi)));
  const stena = postavi(hi ? telo(0.17, VSE.slice(3)) : skatla, celice.filter((c) => !c.cela && !vrhnja(c)));
  const kan = new THREE.Mesh(zdruzi(kanG), M.zolc);
  const pike = new THREE.InstancedMesh(polkrogla(hi ? 7 : 5, 2), M.zolc, pikeK.length);
  pikeK.forEach(([x, y, z], i) => { o.position.set(x, y, z); o.rotation.set(0, 0, 0); o.scale.set(1.9, 0.9, 1.9); o.updateMatrix(); pike.setMatrixAt(i, o.matrix); });
  const jedM = new THREE.InstancedMesh(polkrogla(hi ? 10 : 6, hi ? 3 : 2), M.jedro, jedra.length);
  jedra.forEach(([x, y, z, r], i) => { o.position.set(x, y, z); o.rotation.set(0, 0, 0); o.scale.set(r, r * 0.45, r); o.updateMatrix(); jedM.setMatrixAt(i, o.matrix); });
  jedM.computeBoundingSphere(); pike.computeBoundingSphere();
  const endo = new THREE.Mesh(zdruzi(endG), M.endo);
  endo.renderOrder = 2;
  svet.add(vrh, konci, stena, kan, pike, jedM, endo);

  // ---------- dno rezine s krvjo v sinusoidih ----------
  const sin = new THREE.Mesh(new THREE.CircleGeometry(RH - 12, 6, Math.PI / 6).rotateX(-Math.PI / 2).translate(0, Y0 + 2, 0), M.sin);
  const dnoS = new THREE.Mesh(new THREE.CylinderGeometry(RH - 8, RH - 8, 5, 6, 1).rotateY(Math.PI / 3).translate(0, Y0 - 1, 0), M.dno);
  svet.add(sin, dnoS);

  // ---------- sinusoidi: poti krvi po sredini med ploščicama, ki ju kri v tistem polmeru obteka ----------
  const krog = Math.PI * 2, norm = (a) => ((a % krog) + krog) % krog;
  function potSinusoida(a0) {
    const t = [];
    let a = a0;
    for (let r = rHex(a0) - 20; r > RCV - 6; r -= 7) {
      let l = -9, d = 9;
      for (const p of PLOSCE) {
        if (!p.pot || r < p.r0 - 12 || r > p.pot[p.pot.length - 1].r + 12) continue;
        const k = norm(kot(p.a, r) - a + Math.PI) - Math.PI;
        if (k <= 0 && k > l) l = k;
        if (k > 0 && k < d) d = k;
      }
      const cilj = l > -9 && d < 9 ? (l + d) / 2 : 0, meja = (T0 / 2 + 5) / r;
      a += cilj * 0.4;
      l -= cilj * 0.4; d -= cilj * 0.4;
      if (l > -meja && d > meja) a += l + meja; else if (d < meja && l < -meja) a += d - meja;
      t.push(V(Math.cos(a) * r, 0, Math.sin(a) * r));
    }
    return t;
  }
  const kotiZ = PLOSCE.filter((p) => p.pot).map((p) => norm(p.a)).sort((a, b) => a - b);
  const vmes = kotiZ.map((a, i) => (a + (i + 1 < kotiZ.length ? kotiZ[i + 1] : kotiZ[0] + krog)) / 2);
  const sinPoti = vmes.map((a) => potSinusoida(a)).filter((t) => !vTriadi(t[0].x, t[0].z, -4));
  const vtoki = [];
  for (const t of sinPoti) { const q = t[t.length - 1], a = Math.atan2(q.z, q.x); if (!vtoki.some((v) => Math.abs(norm(v - a + Math.PI) - Math.PI) < 0.3)) vtoki.push(a); }

  // ---------- centralna vena: tanka stena z odprtinami, skozi katere se vanjo izlivajo sinusoidi ----------
  let cvG;
  const nCV = hi ? 100 : 60, mCV = hi ? 14 : 8, VIS = [Y1 - 30, Y0 + 26];
  {
    const pos = [], idx = [], uv = [];
    for (let i = 0; i <= nCV; i++) for (let k = 0; k <= mCV; k++) { const a = (i / nCV) * krog, y = Y0 - 1 + ((H + 3) * k) / mCV; pos.push(Math.cos(a) * RCV, y, Math.sin(a) * RCV); uv.push(i / 6, k / 3); }
    for (let i = 0; i < nCV; i++) for (let k = 0; k < mCV; k++) {
      const a = ((i + 0.5) / nCV) * krog, y = Y0 - 1 + ((H + 3) * (k + 0.5)) / mCV;
      if (vtoki.some((v) => VIS.some((h) => Math.hypot((norm(v - a + Math.PI) - Math.PI) * RCV, y - h) < 5.5))) continue;
      const q = i * (mCV + 1) + k; idx.push(q, q + 1, q + mCV + 1, q + 1, q + mCV + 2, q + mCV + 1);
    }
    cvG = geo(pos, null, uv, idx);
  }
  const cv = new THREE.Mesh(zdruzi([cvG, new THREE.TorusGeometry(RCV, 2, hi ? 8 : 5, hi ? 60 : 30).rotateX(Math.PI / 2).translate(0, Y1 + 2, 0)]), M.cv);
  const cvL = new THREE.Mesh(new THREE.CircleGeometry(RCV - 1, hi ? 40 : 24).rotateX(-Math.PI / 2).translate(0, Y0 + 4, 0), M.sin);
  svet.add(cv, cvL);

  // ---------- portalni prostori v vogalih ----------
  const vezG = [], pvG = [], artG = [], vodG = [], lumG = [], jedP = [];
  const obroc = (x, z, r0, r1, seg, val = 0, nv = 8) => { // votla cev z valovito svetlino, prerez zgoraj
    const pos = [], idx = [], P = [[r1, Y0 - 3], [r1, Y1 + 2], [r1 - (r1 - r0) * 0.25, Y1 + 3], [r0, Y1 + 2.4], [r0, Y0 - 3]];
    for (let i = 0; i <= seg; i++) for (const [r, y] of P) { const a = (i / seg) * krog, rr = r + (r <= r0 ? val * Math.cos(a * nv) : 0); pos.push(x + Math.cos(a) * rr, y, z + Math.sin(a) * rr); }
    for (let i = 0; i < seg; i++) for (let k = 0; k < P.length - 1; k++) { const q = i * P.length + k; idx.push(q, q + 1, q + P.length, q + 1, q + P.length + 1, q + P.length); }
    return geo(pos, null, null, idx);
  };
  VOG.forEach((c, k) => {
    const sm = c.clone().normalize(), pr = V(-sm.z, 0, sm.x);
    const nV = hi ? 60 : 30, prof = [];
    for (let i = 0; i < nV; i++) { const a = (i / nV) * krog, f = RTR * (0.93 + 0.05 * Math.sin(a * 3 + k) + 0.03 * Math.sin(a * 7 + 2 * k)); prof.push(new THREE.Vector2(c.x + Math.cos(a) * f, -(c.z + Math.sin(a) * f))); }
    const obl = new THREE.Shape(prof);
    const pv = c.clone().addScaledVector(pr, -14).addScaledVector(sm, 4), ar = c.clone().addScaledVector(pr, 26).addScaledVector(sm, -18), bd = c.clone().addScaledVector(pr, 23).addScaledVector(sm, 22);
    for (const [q, r] of [[pv, 29], [ar, 11.5], [bd, 13.5]]) { const l = new THREE.Path(); l.absarc(q.x, -q.z, r - 0.5, 0, krog, true); obl.holes.push(l); }
    const g = new THREE.ExtrudeGeometry(obl, { depth: H, bevelEnabled: false, curveSegments: hi ? 20 : 12 }).rotateX(-Math.PI / 2).translate(0, Y0, 0);
    const uvv = g.attributes.uv; for (let i = 0; i < uvv.count; i++) uvv.setXY(i, uvv.getX(i) / 70, uvv.getY(i) / 70);
    vezG.push(g);
    pvG.push(obroc(pv.x, pv.z, 26.5, 29.5, hi ? 40 : 22));
    artG.push(obroc(ar.x, ar.z, 5.5, 12, hi ? 40 : 20, 0.8)); // mišična stena, valovita notranja plast
    lumG.push(...[[pv, 27], [ar, 6.5], [bd, 6]].map(([q, r]) => new THREE.CircleGeometry(r, hi ? 24 : 14).rotateX(-Math.PI / 2).translate(q.x, Y0 + 5, q.z)));
    const nK = 12; // žolčni vod: kolobar kockastih celic, vsaka z okroglim jedrom
    for (let i = 0; i < nK; i++) {
      const a = (i / nK) * krog, x = bd.x + Math.cos(a) * 9.6, z = bd.z + Math.sin(a) * 9.6;
      vodG.push(telo(0.14, [[1, 1], [0, -1], ...(hi ? VSE.slice(3) : [])]).scale(7.4, H + 5, 4.9).rotateY(-a).translate(x, 0.5, z));
      jedP.push([x, Y1 + 2.8, z, 1.7]);
    }
    if (hi) for (let i = 0; i < 7; i++) { const a = i * 0.9 + k; jedP.push([ar.x + Math.cos(a) * 9, Y1 + 2.6, ar.z + Math.sin(a) * 9, 1.4]); }
    Object.assign(VOG[k], { pv, ar, bd });
  });
  // razdelilne žilice in žolčna cevka vzdolž stranic režnjiča: iz portalnega prostora do sinusoidov (oziroma iz kanalčkov v žolčni vod)
  const robP = [];
  const naRobu = (A, B, od, y) => (t) => { const p = A.clone().lerp(B, t); const s = p.clone().normalize(); return p.addScaledVector(s, od).setY(y); };
  for (let k = 0; k < 6; k++) {
    const A = VOG[k], B = VOG[(k + 1) % 6], st = {};
    for (const [ime, G, od, y, r, tA, tB] of [["pv", pvG, -9, Y1 - 13, 7, A.pv, B.pv], ["art", artG, -1, Y1 - 27, 3, A.ar, B.ar], ["vod", vodG, -7, Y1 - 28, 3.2, A.bd, B.bd]]) {
      const f = naRobu(A, B, od, y), t = [];
      const zac = (q, u) => q.clone().setY(y).add(f(u).sub(q.clone().setY(y)).setLength(27)), vezv = (q, u) => q.clone().setY(y).add(f(u).sub(q.clone().setY(y)).setLength(RTR - 8)); t.push(ime === "pv" ? zac(tA, 0.2) : vezv(A, 0.2)); for (const u of [0.2, 0.32, 0.44, 0.56, 0.68, 0.8]) t.push(f(u)); t.push(ime === "pv" ? zac(tB, 0.8) : vezv(B, 0.8));
      G.push(cev(t.map((q) => q.toArray()), (u) => r * (0.72 + 0.28 * Math.abs(2 * u - 1)), hi ? 22 : 12, hi ? 9 : 5, ime !== "pv")); // konca venule sta v steni portalne vene, kapa bi štrlela v svetlino
      st[ime] = t;
    }
    robP.push(st);
  }
  // najbližji vogal in pot po robu do točke q
  const poRobu = (ime, q) => {
    let naj = null, dm = 1e9;
    for (let k = 0; k < 6; k++) for (const obr of [0, 1]) {
      const t = obr ? [...robP[k][ime]].reverse() : robP[k][ime];
      for (let i = 1; i <= 4; i++) { const d = t[i].distanceTo(q) + i * 0.01; if (d < dm) { dm = d; naj = t.slice(0, i + 1); } }
    }
    return naj;
  };
  // kratki vtoki iz razdelilne žilice v sinusoide
  const vtokG = [];
  for (const t of sinPoti) { const q = t[0].clone().setY(Y1 - 16), r = poRobu("pv", q), z = r[r.length - 1]; const e = robP.flatMap((x) => x.pv.slice(1, 7)).reduce((m, x) => (x.distanceTo(q) < m.distanceTo(q) ? x : m), z); const s = q.clone().normalize(); if (e.distanceTo(q) < 60) vtokG.push(cev([[q.x + s.x * 11, Y1 - 13, q.z + s.z * 11], [q.x + s.x * 4, Y1 - 14.5, q.z + s.z * 4], [q.x - s.x * 5, Y1 - 16, q.z - s.z * 5]], 3.4, hi ? 6 : 3, hi ? 8 : 5)); }
  // še nekaj tankih vtokov iz arterijske žilice: v sinusoidih teče mešana kri
  const vtokA = [];
  sinPoti.forEach((t, i) => {
    if (i % 3) return;
    const q = t[0].clone().setY(Y1 - 15);
    let c = null, dm = 1e9;
    for (const x of robP) for (let k = 0; k < x.art.length - 1; k++) for (let u = 0; u < 1; u += 0.1) { const e = x.art[k].clone().lerp(x.art[k + 1], u), d = e.distanceTo(q); if (d < dm) { dm = d; c = e; } }
    if (c && dm < 60) vtokA.push(cev([c.toArray(), c.clone().lerp(q, 0.55).setY(Math.max(c.y, q.y) - 1).toArray(), q.toArray()], (u) => 2 - 0.5 * u, hi ? 5 : 3, hi ? 6 : 4));
  });
  const enakomerno = (t, n) => new THREE.CatmullRomCurve3(t, false, "centripetal").getSpacedPoints(n);
  // Heringovi kanali: iz žolčnih kanalčkov izreza v žolčno cevko ob robu
  const potiB = potiZ.map((t) => {
    const e = t[t.length - 1], rob = poRobu("vod", e).reverse(), s = e.clone().normalize();
    let c = null, dm = 1e9; // najbližja točka žolčne cevke
    for (const x of robP) for (let i = 0; i < x.vod.length - 1; i++) for (let u = 0; u < 1; u += 0.1) { const q = x.vod[i].clone().lerp(x.vod[i + 1], u), d = q.distanceTo(e); if (d < dm) { dm = d; c = q; } }
    const h = [e, e.clone().addScaledVector(s, 13).setY(e.y - 2), c.clone().lerp(e, 0.25).setY(c.y + 3), c];
    vodG.push(cev(h.map((q) => q.toArray()), (u) => 1.7 + 0.8 * u, hi ? 8 : 4, hi ? 6 : 4));
    return enakomerno([...t.slice(0, -1), ...h, ...rob.filter((q) => q.distanceTo(rob[rob.length - 1]) < c.distanceTo(rob[rob.length - 1]))], 90);
  });
  const vez = new THREE.Mesh(zdruzi(vezG), M.vez), pv = new THREE.Mesh(zdruzi([...pvG, ...vtokG]), M.pv), art = new THREE.Mesh(zdruzi([...artG, ...vtokA]), M.art), vod = new THREE.Mesh(zdruzi(vodG), M.vod), lum = new THREE.Mesh(zdruzi(lumG), M.lumen);
  const jedPM = new THREE.InstancedMesh(polkrogla(hi ? 8 : 6, 2), M.jedro, jedP.length);
  jedP.forEach(([x, y, z, r], i) => { o.position.set(x, y, z); o.rotation.set(0, 0, 0); o.scale.set(r, r * 0.5, r); o.updateMatrix(); jedPM.setMatrixAt(i, o.matrix); });
  jedPM.computeBoundingSphere();
  svet.add(vez, pv, art, vod, lum, jedPM);

  // Kupfferjeve celice: zvezdasti makrofagi, pripeti na steno sinusoida
  const zvezda = zdruzi([kroglica(0, 0, 0, 5, 3.6, 3.4, hi ? 8 : 6), ...[[1, 0.2, 0.3], [-1, 0.1, 0.25], [0.7, -0.5, 0.5], [-0.6, 0.6, 0.35], [0.2, 0.9, 0.2], [-0.1, -0.9, 0.3]].map(([x, y, z]) => cev([[0, 0, 0], [x * 5, y * 5, z * 4], [x * 9, y * 8, z * 3]], (t) => 1.9 * (1 - 0.8 * t), hi ? 3 : 2, hi ? 4 : 3))]);
  const kupf = [];
  seme = 71;
  // celice ob stiku ploščic lahko segajo čez sredino sinusoida; tam makrofaga ni
  const vCelici = (x, y, z) => celice.some((c) => { const u = x - c.x, w = z - c.z, k = Math.cos(c.a), n = Math.sin(c.a); return Math.abs(y - c.y) < HC / 2 && Math.abs(u * k + w * n) < c.l / 2 && Math.abs(w * k - u * n) < c.t / 2; });
  for (let i = 0; i < 200 && kupf.length < (hi ? 24 : 14); i++) {
    const p = sinPoti[Math.floor(rnd() * sinPoti.length)], j = 2 + Math.floor(rnd() * (p.length - 12)), q = p[j], s = p[j + 1].clone().sub(q).normalize(), st = rnd() < 0.5 ? 1 : -1;
    const a = Math.atan2(q.z, q.x), y = (vIzrezu(a, q.length()) ? YK : Y1) - 7 - rnd() * 14;
    o.position.set(q.x - s.z * 2.5 * st, y, q.z + s.x * 2.5 * st);
    if (vCelici(o.position.x, y, o.position.z)) continue;
    o.rotation.set(0, -Math.atan2(s.z, s.x), 0); o.scale.setScalar(0.85 + 0.25 * rnd()); o.updateMatrix(); kupf.push(o.matrix.clone());
  }
  const kupM = new THREE.InstancedMesh(zvezda, M.kupf, kupf.length);
  kupf.forEach((m, i) => kupM.setMatrixAt(i, m));
  kupM.computeBoundingSphere();
  svet.add(kupM);

  // ---------- tok: kri iz portalne vene po robu in sinusoidih v centralno veno, žolč po kanalčkih v žolčni vod ----------
  const potiK = sinPoti.map((t, i) => {
    const y = Y1 - 16, q0 = t[0].clone().setY(y), rob = poRobu("pv", q0), h = VIS[i % 2], n = t.length;
    const sred = t.map((q, k) => q.clone().setY((vIzrezu(Math.atan2(q.z, q.x), q.length()) ? YK - 8 : y) * Math.max(0, 1 - Math.max(0, k - n + 9) / 8) + h * Math.min(1, Math.max(0, k - n + 9) / 8)));
    const e = sred[n - 1], k1 = e.clone().multiplyScalar(0.45).setY(h - 6), k2 = k1.clone().multiplyScalar(0.6).setY(Y0 + 10);
    return enakomerno([VOG.reduce((m, v) => (v.pv.distanceTo(rob[0]) < m.distanceTo(rob[0]) ? v.pv : m), VOG[0].pv).clone().setY(Y1 - 13), ...rob, ...sred, k1, k2], 90);
  });
  const nKr = hi ? 200 : 70, nB = hi ? 40 : 30;
  // rdeča krvnička: na sredini vbočena ploščica premera ~ 7,5 µm
  const krG = new THREE.LatheGeometry([[0.01, 0.1], [0.72, 0.3], [1, 0], [0.72, -0.3], [0.01, -0.1]].reverse().map(([x, y]) => new THREE.Vector2(x, y)), hi ? 8 : 7);
  const kri = new THREE.InstancedMesh(krG, M.kri, nKr);
  const bil = new THREE.InstancedMesh(new THREE.IcosahedronGeometry(1, hi ? 1 : 0), M.bil, nB);
  svet.add(kri, bil);
  const krvPoti = [], bilPoti = [];
  seme = 3;
  for (let i = 0; i < nKr; i++) krvPoti.push({ p: potiK[i % potiK.length], f: rnd(), v: 0.8 + 0.4 * rnd(), a: rnd() * 6, dy: -rnd() * 9, d: (rnd() - 0.5) * 3 });
  for (let i = 0; i < nB; i++) bilPoti.push({ p: potiB[i % potiB.length], f: rnd() });
  const naPoti = (p, f, c) => { const s = f * (p.length - 1), j = Math.min(p.length - 2, Math.floor(s)); return c.copy(p[j]).lerp(p[j + 1], s - j); };
  const P = V(0, 0, 0);
  function tok(t) {
    krvPoti.forEach((k, i) => {
      const f = (k.f + t * 0.05 * k.v) % 1, e = Math.min(1, f * 14, (1 - f) * 14);
      naPoti(k.p, f, P);
      o.position.set(P.x + k.d, P.y + k.dy * Math.min(1, e), P.z + k.d * 0.5); o.rotation.set(k.a + f * 3, k.a * 2, k.a * 0.7 + f * 4); o.scale.setScalar(3.75 * e); o.updateMatrix(); kri.setMatrixAt(i, o.matrix);
    });
    bilPoti.forEach((b, i) => {
      const f = (b.f + t * 0.035) % 1;
      naPoti(b.p, f, P);
      o.position.copy(P); o.rotation.set(0, 0, 0); o.scale.setScalar(2.5 * Math.min(1, f * 12, (1 - f) * 12)); o.updateMatrix(); bil.setMatrixAt(i, o.matrix);
    });
    kri.instanceMatrix.needsUpdate = bil.instanceMatrix.needsUpdate = true;
    kri.computeBoundingSphere(); bil.computeBoundingSphere();
  }
  tok(0.3);

  // ---------- deli ----------
  const deli = [];
  const del = (id, ime, la, opis, barva, meshes, p, x = {}) => deli.push({ id, ime, la, opis, barva, meshes, tocka: U(p), ...x });
  const c0 = VOG[5], c1 = VOG[0];
  const pl = PLOSCE[3].pot, plT = PLOSCE[8].pot[4], iz = potiZ[1], sT = sinPoti[Math.floor(sinPoti.length * 0.6)];
  del("hepatociti", "Jetrne celice (hepatociti)", "Hepatocyti", "Mnogokotne celice v ploščicah, debelih eno celico; nekatere imajo dve jedri. Predelujejo hranila, shranjujejo glikogen, razgrajujejo strupe in izdelujejo žolč.", "#e2a07a", [vrh, konci, stena, jedM, dnoS], V(plT.x, Y1, plT.z));
  del("sinusoidi", "Sinusoidi", "Vasa sinusoidea", "Široke kapilare med ploščicami; po njih teče mešana kri iz portalne vene in arterije proti centralni veni. Njihova luknjičava stena prepušča krvno plazmo do jetrnih celic.", "#8e2f3a", [sin, endo, kri], sT[8].clone().setY(Y1 - 12));
  del("centralna-vena", "Centralna vena", "Vena centralis", "Skozi odprtine v tanki steni zbira kri iz sinusoidov in jo odvaja v jetrne vene in naprej v spodnjo votlo veno.", "#6a62bc", [cv, cvL], V(0, Y1 + 3, RCV));
  del("portalna-vena", "Vejica portalne vene", "Ramus venae portae", "Prinaša kri iz črevesja, bogato s hranili; je največja cev v portalnem prostoru. Drobne žilice vzdolž roba režnjiča kri razdelijo po sinusoidih.", "#7b72cc", [pv], c0.pv.clone().setY(Y1 + 5));
  del("jetrna-arterija", "Vejica jetrne arterije", "Ramus arteriae hepaticae", "Prinaša kri, bogato s kisikom; ima debelo mišično steno in ozko svetlino.", "#d23c48", [art], c0.ar.clone().setY(Y1 + 5));
  del("zolcni-vod", "Žolčni vod", "Ductus bilifer interlobularis", "Cevka iz kockastih celic, ki odvaja žolč iz režnjiča proti žolčniku in dvanajstniku.", "#4fa86a", [vod, bil], c0.bd.clone().setY(Y1 + 5));
  del("portalni-prostor", "Portalni prostor (trias)", "Spatium portale", "Vezivo v vogalu režnjiča, v katerem ležijo vejica portalne vene, vejica jetrne arterije in žolčni vod.", "#f2e2d6", [vez, lum, jedPM], c1.clone().multiplyScalar(1.12).setY(Y1 + 2));
  del("zolcni-kanalcki", "Žolčni kanalčki", "Canaliculi biliferi", "Drobni kanalčki med sosednjimi jetrnimi celicami, brez lastne stene (v modelu širši); žolč po njih teče proti robu režnjiča. Spredaj je zgornja plast celic odstranjena, da se vidijo.", "#58b05a", [kan, pike], iz[Math.floor(iz.length / 2)].clone());
  del("kupffer", "Kupfferjeve celice", "Macrophagocyti stellati", "Zvezdasti makrofagi v steni sinusoidov, ki iz krvi odstranjujejo bakterije in stare rdeče krvničke.", "#f0d08a", [kupM], V(0, Y0, 0), { skrijTocko: true });

  group.userData.preizkus = { potiK, potiB, krvPoti, bilPoti, kri, bil, RH, RCV }; // za test/3d/3d-natancnost-tkiva.test.js
  return {
    group,
    deli,
    korak(t) { if (gib) tok(t); },
    pogled: [0.3, 1.0, 1],
    okvir: { sredisce: [0, 0, 0.03], polmer: 1 }, // odzgoraj ne pod orodno vrstico (ocena 18. 11.)
    dispose() {
      group.traverse((x) => { x.geometry?.dispose(); if (x.isInstancedMesh) x.dispose(); });
      for (const x of odpad) x.dispose();
    },
  };
}
