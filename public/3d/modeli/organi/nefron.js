// Nefron: glomerul v Bowmanovi kapsuli, proksimalni zviti tubul, Henlejeva zanka, distalni zviti tubul in zbiralca;
// okoli njih peritubularne kapilare in vasa recta. Mere: Ross & Pawlina, Histology (8. izd.), Junqueira's Basic Histology
// (16. izd.), pogl. Sečila; viri v viri.json. Gradi se v µm (zanka močno skrajšana). Pogodba: docs/3d.md.
// Kako je narejen (docs/3d.md »Nefron«): vse cevi, kapsula in žile so iz iste funkcije cevka(): stena z zunanjo in
// notranjo ploskvijo ter oknom proti gledalcu, v katerem se vidijo celice in tok. Zviti cevki se zgostita sami
// (zgosti(): cevka »zraste«, deli se odrivajo med sabo, od kapsule in od žil), zato se nikjer ne prekrivata.

export const info = {
  id: "organ-nefron",
  naslov: "Nefron",
  podrocje: "organi",
  predmet: "BIO",
  opis: "Nefron je osnovna enota ledvice; vsaka ledvica jih ima okoli milijon. V glomerulu se iz krvi precedi primarni seč, v cevkah se večina vode in snovi vrne v kri, ostanek odteče po zbiralcu. Glomerul je narisan povečan, cevke, posebno Henlejeva zanka, pa močno skrajšane: v resnici je nefron dolg nekaj centimetrov.",
  poskusi: "Sledi rumenim kapljicam od glomerula do zbiralca: skozi katere dele gredo?",
  merilo: { m: 1.73e-3, oznaka: "1,7 mm" },
};

export function zgradi(THREE, ctx = {}) {
  const hi = ctx.kakovost !== "nizka";
  const gib = ctx.gibanje !== false;
  const S = 1 / 865, YC = 165, XC = 65;
  const group = new THREE.Group();
  const svet = new THREE.Group();
  svet.scale.setScalar(S);
  svet.position.set(-XC * S, -YC * S, 0);
  group.add(svet);
  const U = (v) => [(v.x - XC) * S, (v.y - YC) * S, v.z * S].map((x) => Math.round(x * 1000) / 1000);
  const odpad = [];
  const V = (x, y, z) => new THREE.Vector3(x, y, z);
  const o = new THREE.Object3D();
  let seme = 9;
  const rnd = () => ((seme = (seme * 16807) % 2147483647) - 1) / 2147483646;

  // ---------- orodja ----------
  const TAU = Math.PI * 2;
  const POGLED = V(0.16, 0.12, 1).normalize(); // okna gledajo proti začetni kameri
  const { clamp, lerp, smoothstep } = THREE.MathUtils;
  const B = (h) => new THREE.Color(h);
  function mat(barva, x = {}) {
    const c = B(barva);
    const m = new THREE.MeshPhysicalMaterial({
      color: c, roughness: 0.48, clearcoat: 0.4, clearcoatRoughness: 0.35,
      sheen: 0.25, sheenRoughness: 0.5, sheenColor: c.clone().lerp(B(0xffffff), 0.3), ...x,
    });
    odpad.push(m);
    return m;
  }
  // Ponovljiva tekstura celic (Voronoi, k × k celic): vdolbine med celicami, rahlo temnejša jedra v sredini.
  function celice(n, k, s, { jedro = 0.12, rob = 0.3 } = {}) {
    seme = s;
    const p = [];
    for (let i = 0; i < k * k; i++) p.push([(i % k) + 0.5 + (rnd() - 0.5) * 0.55, Math.floor(i / k) + 0.5 + (rnd() - 0.5) * 0.55, 0.94 + rnd() * 0.06]);
    const d = new Uint8Array(n * n * 4);
    for (let j = 0; j < n; j++) for (let i = 0; i < n; i++) {
      const x = (i / n) * k, y = (j / n) * k;
      let a = 9, b = 9, ton = 1;
      for (let q = 0; q < 9; q++) {
        const [px, py, t] = p[((Math.floor(y) + ((q / 3) | 0) - 1 + k) % k) * k + ((Math.floor(x) + (q % 3) - 1 + k) % k)];
        let dx = Math.abs(px - x), dy = Math.abs(py - y);
        if (dx > k / 2) dx = k - dx;
        if (dy > k / 2) dy = k - dy;
        const r = Math.hypot(dx, dy);
        if (r < a) { b = a; a = r; ton = t; } else if (r < b) b = r;
      }
      const g = Math.round(255 * ton * (1 - rob * (1 - smoothstep(b - a, 0, 0.2))) * (1 - jedro * (1 - smoothstep(a, 0.16, 0.27)))), q = (j * n + i) * 4;
      d[q] = d[q + 1] = d[q + 2] = g; d[q + 3] = 255;
    }
    const t = new THREE.DataTexture(d, n, n, THREE.RGBAFormat);
    t.wrapS = t.wrapT = THREE.RepeatWrapping;
    t.magFilter = THREE.LinearFilter;
    t.minFilter = THREE.LinearMipmapLinearFilter;
    t.generateMipmaps = true;
    t.anisotropy = hi ? 8 : 2;
    t.needsUpdate = true;
    odpad.push(t);
    return t;
  }

  // Zbiralnik oglišč z barvami; več cevi v eni mreži = en klic izrisa.
  function zbirka() {
    return { pos: [], uv: [], col: [], idx: [], sivi: [] };
  }
  function vGeo(z) {
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.Float32BufferAttribute(z.pos, 3));
    g.setAttribute("uv", new THREE.Float32BufferAttribute(z.uv, 2));
    g.setAttribute("color", new THREE.Float32BufferAttribute(z.col, 3));
    g.setIndex(z.idx);
    g.computeVertexNormals();
    // šiv zaprte cevi (kot 0 = 2π): skupna normala, da ni vidne črte
    const n = g.attributes.normal, a = new THREE.Vector3(), b = new THREE.Vector3();
    for (const [i, j] of z.sivi) {
      a.fromBufferAttribute(n, i).add(b.fromBufferAttribute(n, j)).normalize();
      n.setXYZ(i, a.x, a.y, a.z); n.setXYZ(j, a.x, a.y, a.z);
    }
    return g;
  }
  // Obroči po krivulji: P, smer T, smer okna W (proti gledalcu, brez preskokov), D = T × W, dolžina l.
  function obroci(kr, korak, l0 = 0, najmanj = 6) {
    const L = kr.getLength(), n = Math.max(najmanj, Math.round(L / korak)), out = [];
    let W = null;
    for (let i = 0; i <= n; i++) {
      const P = kr.getPointAt(i / n), T = kr.getTangentAt(i / n).normalize();
      const c = POGLED.clone().addScaledVector(T, -POGLED.dot(T)), moc = c.length();
      if (!W) W = moc > 0.05 ? c.clone() : V(0, 1, 0);
      W.multiplyScalar(0.35).add(c).addScaledVector(T, -W.dot(T)).normalize();
      out.push({ P, T, W: W.clone(), D: T.clone().cross(W), l: l0 + (i / n) * L, t: i / n });
    }
    return out;
  }
  // Cev s steno. Vsak obroč: r (zunaj), ri (znotraj; 0 = brez notranjosti), h (polovični kot okna; 0 = zaprto).
  // barve: zun(o, a), rob(o, q), not(o, a) → Color; konca: prerezana (kolobar) ali zaobljena.
  const _c = new THREE.Color();
  function cevka(z, ob, { nO = 20, nI = 12, zun, rob, not, celica = 18, dz = null, dno = false, konca = ["", ""] }) {
    const votla = ob.some((o) => o.ri > 0), nKap = nO > 7 ? 3 : 1; // kapica tanke žilice je le stožec
    const obs = Math.max(1, Math.round((TAU * ob.reduce((m, o) => Math.max(m, o.r), 0)) / (celica * 4)));
    const dodaj = (o, a, r, c, u, v) => {
      const x = Math.cos(a) * r, y = Math.sin(a) * r;
      z.pos.push(o.P.x + o.W.x * x + o.D.x * y, o.P.y + o.W.y * x + o.D.y * y, o.P.z + o.W.z * x + o.D.z * y);
      z.col.push(c.r, c.g, c.b);
      z.uv.push(u, v);
    };
    const trak = (m, tocka, obrni, cond = null) => {
      const z0 = z.pos.length / 3;
      ob.forEach((o, i) => { for (let j = 0; j <= m; j++) tocka(o, j / m, i); });
      for (let i = 0; i < ob.length - 1; i++) {
        if (cond && !cond(ob[i], ob[i + 1])) continue;
        for (let j = 0; j < m; j++) {
          const a = z0 + i * (m + 1) + j, b = a + 1, c = a + m + 1, d = c + 1;
          if (obrni) z.idx.push(a, c, b, b, c, d); else z.idx.push(a, b, c, b, d, c);
        }
      }
      return z0;
    };
    const kot = (o, q) => o.h + (TAU - 2 * o.h) * q;
    const s0 = trak(nO, (o, q) => { const a = kot(o, q); dodaj(o, a, o.r + (dz ? dz(o, a) : 0), zun(o, a), o.l / (celica * 4), (a / TAU) * obs); }, false);
    ob.forEach((o, i) => { if (!o.h) z.sivi.push([s0 + i * (nO + 1), s0 + i * (nO + 1) + nO]); });
    // notranja stena sega pet obročev čez konec okna, da se skozi konico okna ne vidi ozadje
    const odprto = (a, b) => a.h > 0 || b.h > 0, ok = ob.map((x, i) => ob.slice(Math.max(0, i - 5), i + 6).some((y) => y.h > 0)), blizuOkna = (a, b) => ok[ob.indexOf(a)] && ok[ob.indexOf(b)];
    if (votla) {
      trak(nI, (o, q) => { const a = kot(o, q); dodaj(o, a, o.ri, not(o, a), o.l / (celica * 2.4), (a / TAU) * obs); }, true, dno ? blizuOkna : odprto);
      for (const str of [0, 1]) trak(3, (o, q) => dodaj(o, str ? TAU - o.h : o.h, lerp(o.ri, o.r, q), rob(o, q), 0.5, 0.5), !!str, odprto);
    }
    konca.forEach((vrsta, k) => {
      const o = ob[k ? ob.length - 1 : 0], sg = k ? 1 : -1, m = nO, z0 = z.pos.length / 3;
      if (vrsta === "rez") { // kolobar stene in temna svetlina malo v globini
        const krogi = [[o.r, 1, 0], [lerp(o.ri, o.r, 0.5), 0.5, 0], [o.ri, 0, 0], [o.ri, -1, 0], [o.ri * 0.9, -1, -8], [0.01, -1, -8]];
        for (const [r, q, g] of krogi) for (let j = 0; j <= m; j++) {
          const a = (j / m) * TAU, x = Math.cos(a) * r, y = Math.sin(a) * r, c = q < 0 ? _c.copy(not(o, a)).multiplyScalar(0.35) : rob(o, q);
          z.pos.push(o.P.x + o.W.x * x + o.D.x * y + o.T.x * g * sg, o.P.y + o.W.y * x + o.D.y * y + o.T.y * g * sg, o.P.z + o.W.z * x + o.D.z * y + o.T.z * g * sg);
          z.col.push(c.r, c.g, c.b); z.uv.push(0.5, 0.5);
        }
        for (let i = 0; i < krogi.length - 1; i++) for (let j = 0; j < m; j++) {
          const a = z0 + i * (m + 1) + j, b = a + 1, c = a + m + 1, d = c + 1;
          if (k) z.idx.push(a, b, c, b, d, c); else z.idx.push(a, c, b, b, c, d);
        }
      } else if (vrsta === "zaobli") {
        for (let i = 0; i <= nKap; i++) for (let j = 0; j <= m; j++) {
          const f = (i / nKap) * Math.PI * 0.5, a = (j / m) * TAU, r = Math.max(0.01, o.r * Math.cos(f)), g = o.r * 0.8 * Math.sin(f) * sg, c = zun(o, a);
          const x = Math.cos(a) * r, y = Math.sin(a) * r;
          z.pos.push(o.P.x + o.W.x * x + o.D.x * y + o.T.x * g, o.P.y + o.W.y * x + o.D.y * y + o.T.y * g, o.P.z + o.W.z * x + o.D.z * y + o.T.z * g);
          z.col.push(c.r, c.g, c.b); z.uv.push(0.5, 0.5);
        }
        for (let i = 0; i < nKap; i++) for (let j = 0; j < m; j++) {
          const a = z0 + i * (m + 1) + j, b = a + 1, c = a + m + 1, d = c + 1;
          if (k) z.idx.push(a, b, c, b, d, c); else z.idx.push(a, c, b, b, c, d);
        }
      }
    });
  }
  const krivulja = (t) => new THREE.CatmullRomCurve3(t.map((p) => (Array.isArray(p) ? V(...p) : p)), false, "centripetal");
  // Tanka polna žilica (kapilara) z barvnim prelivom.
  const osi = []; // osi vseh kapilar (za preizkus, da nobena ne seka cevke)
  function zilica(z, t, r, c0, c1, { korak = hi ? 11 : 16, n = hi ? 6 : 4, konca = ["zaobli", "zaobli"] } = {}) {
    const ob = obroci(krivulja(t), korak, 0, n > 3 ? 5 : 3), rf = typeof r === "function" ? r : () => r;
    for (const x of ob) { x.r = rf(x.t); x.ri = 0; x.h = 0; }
    osi.push(ob);
    cevka(z, ob, { nO: n, zun: (x) => _c.copy(c0).lerp(c1, x.t).clone(), konca });
  }
  const primerki = (g, m, sez, barve = null) => {
    const im = new THREE.InstancedMesh(g, m, Math.max(1, sez.length));
    im.count = sez.length;
    sez.forEach((x, i) => {
      o.position.copy(x.p); o.quaternion.copy(x.q || new THREE.Quaternion());
      if (x.s?.isVector3) o.scale.copy(x.s); else o.scale.setScalar(x.s ?? 1);
      o.updateMatrix(); im.setMatrixAt(i, o.matrix);
      if (barve) im.setColorAt(i, barve[i]);
    });
    im.computeBoundingSphere();
    svet.add(im);
    return im;
  };
  const baza = (x, y, z) => new THREE.Quaternion().setFromRotationMatrix(new THREE.Matrix4().makeBasis(x, y, z));

  // ---------- razporeditev ----------
  const G = V(-95, 540, 0), RK = 152; // središče in polmer Bowmanove kapsule (povečano)
  const ZP = V(0.8, 0.6, 0), SP = ZP.clone().negate(); // smeri žilnega in sečnega pola
  const VP = G.clone().addScaledVector(ZP, RK);
  const VRAT = G.clone().addScaledVector(SP, RK + 26);
  const MD = V(46, 660, 0); // macula densa: cevka se dotakne svojega glomerula med arteriolama
  const AFF = krivulja([[512, 640, 60], [400, 668, 92], [270, 612, 100], [150, 596, 74], [78, 612, 44], VP.clone().add(V(2, -8, 18)), G.clone().addScaledVector(ZP, RK * 0.74).add(V(0, 0, 8))]);
  const EFF = krivulja([G.clone().addScaledVector(ZP, RK * 0.74).add(V(0, 0, -8)), VP.clone().add(V(2, 4, -20)), [66, 690, -62], [62, 770, -96], [-10, 838, -120]]);
  const CD = krivulja([[392, 905, -14], [396, 740, -20], [386, 420, -12], [374, 0, 0], [366, -300, 4], [361, -520, 8]]);
  const AI = krivulja([[520, 905, 40], [512, 700, 58], [512, 500, 54], [522, 345, 44]]);
  const VI = krivulja([[628, 345, -40], [618, 520, -58], [612, 720, -60], [618, 905, -48]]);

  // Zvita cevka »zraste« na dolžino L: vozlišča se odrivajo med sabo in od ovir, dokler ni klobčič brez prekrivanja.
  function gladko(t, krat) {
    for (let k = 0; k < krat; k++) {
      const s0 = t.map((p) => p.clone());
      for (let i = 1; i < t.length - 1; i++) t[i].multiplyScalar(0.5).addScaledVector(s0[i - 1], 0.25).addScaledVector(s0[i + 1], 0.25);
    }
    return t;
  }
  function zgosti(t, L, r, meje, ovire, s) {
    seme = s;
    const k = krivulja(t), n = Math.round(L / 17), P = [], p0 = k.getLength() / (n - 1);
    for (let i = 0; i < n; i++) {
      const p = k.getPointAt(i / (n - 1)), f = i > 2 && i < n - 3 ? 9 : 0;
      P.push([p.x + (rnd() - 0.5) * f, p.y + (rnd() - 0.5) * f, p.z + (rnd() - 0.5) * f]);
    }
    const prost = (i) => i > 1 && i < n - 2, raz = r * 2 + 9, KOR = 180;
    for (let it = 0; it < KOR; it++) {
      const cilj = lerp(p0, L / (n - 1), Math.min(1, it / (KOR * 0.6)));
      for (let i = 0; i < n; i++) for (let j = i + 4; j < n; j++) {
        const a = P[i], b = P[j], x = b[0] - a[0], y = b[1] - a[1], z = b[2] - a[2], d2 = x * x + y * y + z * z;
        const m = j - i < 7 ? raz * 0.86 : raz;
        if (d2 >= m * m || d2 < 1e-6) continue;
        const d = Math.sqrt(d2), f = ((m - d) / d) * 0.32;
        if (prost(i)) { a[0] -= x * f; a[1] -= y * f; a[2] -= z * f; }
        if (prost(j)) { b[0] += x * f; b[1] += y * f; b[2] += z * f; }
      }
      for (let i = 2; i < n - 2; i++) for (let c = 0; c < 3; c++) P[i][c] += ((P[i - 1][c] + P[i + 1][c]) / 2 - P[i][c]) * 0.34;
      for (let kr2 = 0; kr2 < 3; kr2++) for (let i = 0; i < n - 1; i++) {
        const a = P[i], b = P[i + 1], x = b[0] - a[0], y = b[1] - a[1], z = b[2] - a[2], d = Math.hypot(x, y, z) || 1e-6, f = ((d - cilj) / d) * 0.5;
        if (prost(i)) { a[0] += x * f; a[1] += y * f; a[2] += z * f; }
        if (prost(i + 1)) { b[0] -= x * f; b[1] -= y * f; b[2] -= z * f; }
      }
      for (let i = 2; i < n - 2; i++) {
        const p = P[i];
        for (const [q, R] of ovire) {
          const x = p[0] - q.x, y = p[1] - q.y, z = p[2] - q.z, d = Math.hypot(x, y, z) || 1, m = R + r + 5;
          if (d < m) { const f = (m - d) / d; p[0] += x * f; p[1] += y * f; p[2] += z * f; }
        }
        // pred odprto kapsulo ostane prosto
        const dx = p[0] - G.x, dy = p[1] - G.y, d = Math.hypot(dx, dy) || 1, m = RK + r + 4;
        if (p[2] > -RK * 0.72 && d < m) { p[0] += (dx / d) * (m - d) * 0.5; p[1] += (dy / d) * (m - d) * 0.5; }
        for (let c = 0; c < 3; c++) p[c] = clamp(p[c], meje[c][0], meje[c][1]);
      }
    }
    return gladko(P.map((p) => V(...p)), 5);
  }
  const vzdolz = (k, R, n) => Array.from({ length: n }, (_, i) => [k.getPointAt(i / (n - 1)), R]);
  const RP = 27, RD = 19;
  // zvitemu delu sledi ravni del, ki sega v zunanjo sredico; šele tam se začne tanki krak
  const kPct = krivulja(zgosti(
    [VRAT.clone().addScaledVector(SP, -12), VRAT.clone().addScaledVector(SP, 34), [-330, 470, 40], [-400, 590, 60], [-350, 740, 40], [-220, 800, 10], [-80, 800, -40], [-190, 760, -130], [-330, 640, -110], [-380, 480, -80], [-300, 385, -30], [-232, 350, 0], [-226, 316, 0]],
    3300, RP, [[-520, 60], [345, 870], [-190, 130]], [[G, RK], ...vzdolz(EFF, 14, 8), [MD, 40]], 11).concat([V(-225, 285, 1), V(-223, 246, 2), V(-221, 206, 2)]));
  const kDct = krivulja(zgosti(
    [MD, [58, 690, 26], [90, 740, 60], [190, 790, 60], [280, 730, 20], [230, 650, -40], [170, 720, -60], [250, 820, -40], [340, 800, -20], [372, 772, -20]],
    1250, RD, [[72, 335], [560, 885], [-120, 120]], [[G, RK], ...vzdolz(AFF, 20, 14), ...vzdolz(EFF, 13, 8), ...vzdolz(CD, 34, 30)], 5));
  const kTanki = krivulja([[-221, 206, 2], [-218, 150, 3], [-212, 60, 4], [-196, -200, 0], [-176, -400, 0], [-132, -492, 0], [-88, -404, 0], [-62, -210, 0], [-36, 0, 0], [-14, 120, 0]]);
  const kDebeli = krivulja([[-14, 120, 0], [8, 220, 0], [48, 360, 4], [80, 480, 6], [76, 580, 4], MD]);

  // ---------- barve in materiali ----------
  const TC = celice(hi ? 256 : 128, 4, 21), TS = celice(hi ? 256 : 128, 5, 33, { jedro: 0, rob: 0.06 });
  const zid = (tex, x = {}) => mat(0xffffff, { vertexColors: true, map: tex, bumpMap: tex, bumpScale: 2.2, sheenColor: B(0xffe6d2), ...x });
  const M = {
    cev: zid(TC), zila: zid(TS, { roughness: 0.34, clearcoat: 0.75, bumpScale: 0.5 }), kap: mat(0xffffff, { vertexColors: true, roughness: 0.32, clearcoat: 0.8 }),
    tuft: mat(0xffffff, { vertexColors: true, roughness: 0.3, clearcoat: 0.9 }), podo: mat(0x9a8fe6, { roughness: 0.42, clearcoat: 0.6 }),
    jedro: mat(0x5d3f97, { roughness: 0.5 }), scetka: mat(0xffd9b8, { roughness: 0.6, clearcoat: 0 }), zrnate: mat(0xe8a13c, { roughness: 0.4 }),
    kaplja: mat(0xffd84a, { roughness: 0.15, clearcoat: 1, emissive: 0xa87a08, emissiveIntensity: 0.75 }),
    voda: mat(0x62c8ff, { roughness: 0.12, clearcoat: 1, emissive: 0x1f7fc0, emissiveIntensity: 0.8 }), kri: mat(0xd02f3c, { roughness: 0.3, clearcoat: 0.9 }),
  };
  // Stena odseka: barva zunaj, na prerezu (svetlejša, temna meja med celicami) in v svetlini.
  const stena = (zu, no, cel) => {
    const Z = B(zu), N = B(no), R0 = Z.clone().lerp(B(0xfff1e2), 0.45), T = Z.clone().multiplyScalar(0.55);
    return { zun: () => Z, not: () => N, celica: cel, rob: (x, q) => { const f = Math.abs(((x.l / cel) % 1) - 0.5) * 2; return _c.copy(q > 0.95 ? Z : R0).lerp(T, smoothstep(f, 0.72, 1) * 0.8).clone(); } };
  };
  const BARVE = {
    pct: stena(0xe88a5c, 0xb9573c, 17), tanki: stena(0xecca92, 0xb08a58, 24), debeli: stena(0xe0a530, 0x9c6c1c, 16),
    dct: stena(0xbdb04a, 0x857a22, 14), zbir: stena(0x45aaa2, 0x1f6664, 19),
  };

  // Okno: gladko se odpre med a in b (µm vzdolž cevke).
  const okno = (l, a, b, H, e = 46) => (l <= a || l >= b ? 0 : H * Math.sqrt(smoothstep(Math.min(l - a, b - l), 0, e)));
  // Najdaljši odseki zvite cevke, ki jih od spredaj nič ne zakriva: tja gredo okna.
  function vidni(ob, r, ostali, st, najvec) {
    const zakrit = ob.map((x, i) => {
      if (x.T.dot(POGLED) ** 2 > 0.55) return true;
      const test = (q, R) => { const d = q.clone().sub(x.P), g = d.dot(POGLED); return g > r && d.addScaledVector(POGLED, -g).length() < R + r * 0.15; };
      return ob.some((y, j) => Math.abs(i - j) * (ob[1].l - ob[0].l) > 80 && test(y.P, r)) || ostali.some(([q, R]) => test(q, R));
    });
    const odseki = [];
    for (let i = 0, z0 = -1; i <= ob.length; i++) {
      if (i < ob.length && !zakrit[i]) { if (z0 < 0) z0 = i; } else if (z0 >= 0) { odseki.push([ob[z0].l + 6, ob[i - 1].l - 6]); z0 = -1; }
    }
    return odseki.filter(([a, b]) => b - a > 84).sort((p, q) => q[1] - q[0] - p[1] + p[0]).slice(0, st)
      .map(([a, b]) => { const s = (a + b) / 2, d = Math.min(b - a, najvec) / 2; return [s - d, s + d]; });
  }

  const mreze = {}, cevi = {}; // cevi[id] = obroči (za tok, kapilare in senčenje)
  const jedra = [], scetka = [];
  const kor = hi ? 8.5 : 14;
  function naredi(id, ob, r, ri, okna, H, stil, { nO = hi ? 16 : 10, nI = hi ? 8 : 5, konca, dod, dno } = {}) {
    for (const x of ob) {
      x.r = typeof r === "function" ? r(x) : r;
      x.ri = typeof ri === "function" ? ri(x) : ri * x.r;
      x.h = okna.reduce((m, [a, b]) => Math.max(m, okno(x.l, a, b, H)), 0);
    }
    cevi[id] = ob;
    const z = zbirka();
    cevka(z, ob, { nO, nI, ...stil, konca, dno });
    dod?.(z);
    // jedra na prerezani steni (v vsaki celici eno, na obeh robovih okna)
    const cel = stil.celica, du = ob[1].l - ob[0].l;
    for (let l = (Math.floor(ob[0].l / cel) + 0.5) * cel; l < ob[ob.length - 1].l; l += cel) {
      const x = ob[clamp(Math.round((l - ob[0].l) / du), 0, ob.length - 1)];
      if (x.h < H * 0.45) continue;
      for (const a of [x.h, TAU - x.h]) {
        const ven = x.W.clone().multiplyScalar(Math.cos(a)).addScaledVector(x.D, Math.sin(a)), deb = x.r - x.ri;
        const q = baza(x.T, ven, x.T.clone().cross(ven));
        jedra.push({ p: x.P.clone().addScaledVector(ven, lerp(x.ri, x.r, 0.55)), q, s: V(Math.min(cel * 0.3, 6), Math.min(deb * 0.32, 4.6), 3.2) });
      }
    }
    return (mreze[id] = z);
  }

  // ---------- Bowmanova kapsula: ista cev, le da je polmer krogla; iz sečnega pola gre naravnost v cevko ----------
  const kapsOb = [];
  {
    const W = POGLED.clone().addScaledVector(SP, -POGLED.dot(SP)).normalize(), D = SP.clone().cross(W), n = hi ? 84 : 36;
    for (let i = 0; i <= n; i++) {
      const f = 0.2 + (i / n) * (Math.PI - 0.2 - 0.05), os = -Math.cos(f) * RK, rk = Math.sin(f) * RK;
      const vrat = smoothstep(f, 2.55, 3.05), r = lerp(rk, Math.max(rk, RP), vrat);
      const P = G.clone().addScaledVector(SP, lerp(os, os + 26, vrat)), c = 0.36 / Math.max(0.01, Math.sin(f));
      kapsOb.push({ P, T: SP, W, D, l: f * RK, t: i / n, r, ri: Math.min(r - 6.5, lerp(r - 7, RP * 0.6, vrat)), h: c < 1 && f < 2.6 ? Math.acos(c) : 0 });
    }
  }
  const kapsZ = zbirka();
  {
    const zu = B(0xe9b79f), pc = B(0xe88a5c), no = B(0xf1c6b4), rb = B(0xfff0e4), rt = B(0xd99a86);
    const m = (x) => smoothstep(x.t, 0.86, 1);
    cevka(kapsZ, kapsOb, { nO: hi ? 32 : 24, nI: hi ? 22 : 16, celica: 30, zun: (x) => _c.copy(zu).lerp(pc, m(x)).clone(), not: (x) => _c.copy(no).lerp(pc, m(x)).clone(), rob: (x, q) => _c.copy(rb).lerp(rt, q < 0.1 || q > 0.9 ? 0.6 : 0).clone() });
  }

  // ---------- cevka ----------
  const ozadje = [[G, RK * 0.9], ...vzdolz(AFF, 16, 20), ...vzdolz(AI, 36, 10)];
  {
    const ob = obroci(kPct, kor), L = ob[ob.length - 1].l;
    const okna = vidni(ob, RP, ozadje, 4, 330).filter(([a]) => a > 40);
    naredi("pct", ob, (x) => lerp(RP, 14, smoothstep(x.l, L - 48, L)), 0.6, okna, 0.98, BARVE.pct, { konca: ["zaobli", "zaobli"], dno: true });
    // ščetkasti rob: mikrovili na notranjem robu prerezane stene in na dnu svetline
    seme = 71;
    for (const x of ob) {
      if (x.h < 0.4) continue;
      for (let k = 0; k < (hi ? 9 : 5); k++) {
        const rob = k < (hi ? 4 : 2), a = rob ? (k % 2 ? x.h + rnd() * 0.12 : TAU - x.h - rnd() * 0.12) : lerp(x.h, TAU - x.h, rnd());
        const ven = x.W.clone().multiplyScalar(Math.cos(a)).addScaledVector(x.D, Math.sin(a));
        scetka.push({ p: x.P.clone().addScaledVector(ven, x.ri - 1.6).addScaledVector(x.T, (rnd() - 0.5) * kor), q: new THREE.Quaternion().setFromUnitVectors(V(0, 1, 0), ven.clone().negate()), s: 0.8 + rnd() * 0.5 });
      }
    }
  }
  {
    const ob = obroci(kTanki, kor);
    const L = ob[ob.length - 1].l;
    naredi("tanki", ob, (x) => 11 + 3 * (1 - smoothstep(x.l, 0, 44)) + 4 * smoothstep(x.l, L - 90, L), (x) => x.r - lerp(5.6, 3.2, smoothstep(x.l, 0, 44)) - 2.5 * smoothstep(x.l, L - 90, L), [[104, 364], [L / 2 - 60, L / 2 + 170]], 1.05, BARVE.tanki, { nO: hi ? 14 : 9, nI: hi ? 8 : 5, konca: ["zaobli", "zaobli"] });
    const o2 = obroci(kDebeli, kor), L2 = o2[o2.length - 1].l;
    naredi("debeli", o2, (x) => 15 + 3 * smoothstep(x.l, 0, 120), 0.56, [[70, 330]], 1, BARVE.debeli, { nO: hi ? 16 : 10, konca: ["zaobli", "zaobli"] });
    // macula densa: gosto zložena jedra na strani žilnega pola
    for (let i = 0; i < 15; i++) {
      const x = o2[clamp(Math.round(((L2 - 62 + i * 4.2) / L2) * (o2.length - 1)), 0, o2.length - 1)];
      for (const k of [-1, 0, 1]) {
        const v = VP.clone().sub(x.P).addScaledVector(POGLED, 46 + k * 16);
        v.addScaledVector(x.T, -v.dot(x.T)).normalize();
        jedra.push({ p: x.P.clone().addScaledVector(v, 13), q: baza(x.T, v, x.T.clone().cross(v)), s: V(1.9, 3.8, 3), md: true });
      }
    }
    const o3 = obroci(kDct, kor), L3 = o3[o3.length - 1].l;
    const cb = BARVE.dct.zun().clone(), cz = BARVE.zbir.zun().clone();
    naredi("dct", o3, RD, 0.64, vidni(o3, RD, ozadje, 3, 230).filter(([a, b]) => a > 60 && b < L3 - 60), 1, { ...BARVE.dct, zun: (x) => _c.copy(cb).lerp(cz, smoothstep(x.l, L3 - 200, L3 - 30)).clone() }, { nO: hi ? 16 : 10, konca: ["zaobli", "zaobli"] });
  }
  // zbiralce: v oknu svetle glavne in temnejše vmesne celice; dva odrezana priključka sosednjih nefronov
  {
    const ob = obroci(CD, kor), L = ob[ob.length - 1].l, Z = B(0x45aaa2), T = B(0x2c7f86);
    const pri = (z) => {
      for (const t of [[[384, 560, -24], [330, 520, -60], [286, 470, -92]], [[388, 300, -14], [436, 262, -46], [470, 214, -70]]]) {
        const k = obroci(krivulja(t), kor);
        for (const x of k) { x.r = 17; x.ri = 10; x.h = 0; }
        cevka(z, k, { nO: hi ? 18 : 10, ...BARVE.zbir, konca: ["", "rez"] });
      }
    };
    naredi("zbir", ob, (x) => 29 + 9 * x.t, 0.66, [[330, L - 160]], 0.92, { ...BARVE.zbir, not: (x, a) => (Math.sin(Math.floor(x.l / 19) * 12.9 + Math.floor((a / TAU) * 11) * 78.2) > 0.62 ? T.clone().multiplyScalar(0.55) : B(0x2b7f7a)), zun: () => Z }, { konca: ["rez", "rez"], dod: pri });
  }

  // ---------- senčenje v globini klobčiča (velja tudi na telefonu, kjer ni GTAO) ----------
  const ovire = [];
  for (const [id, k] of [["pct", 3], ["dct", 3], ["debeli", 4], ["zbir", 5]]) cevi[id].forEach((x, i) => { if (i % (hi ? k : 2) === 0) ovire.push([x.P.x, x.P.y, x.P.z, x.r, x.l, id]); });
  const CE = 80, mrezaO = new Map(); // ovire po celicah 80 µm: vsako oglišče pregleda le sosednje
  for (const q of ovire) { const k = `${Math.floor(q[0] / CE)},${Math.floor(q[1] / CE)},${Math.floor(q[2] / CE)}`; if (!mrezaO.has(k)) mrezaO.set(k, []); mrezaO.get(k).push(q); }
  const okoliO = new Map();
  const okoli = (x, y, z) => {
    const a = Math.floor(x / CE), b = Math.floor(y / CE), c = Math.floor(z / CE), k = (a + 64) * 16384 + (b + 64) * 128 + c + 64;
    let v = okoliO.get(k);
    if (!v) {
      v = [];
      for (let i = -1; i < 2; i++) for (let j = -1; j < 2; j++) for (let m = -1; m < 2; m++) v.push(...(mrezaO.get(`${a + i},${b + j},${c + m}`) || []));
      okoliO.set(k, v);
    }
    return v;
  };
  function osenci(g, id, moc = 1) {
    const p = g.attributes.position, n = g.attributes.normal, c = g.attributes.color, D = 74;
    for (let i = 0; i < p.count; i++) {
      const x = p.getX(i), y = p.getY(i), z = p.getZ(i), nx = n.getX(i), ny = n.getY(i), nz = n.getZ(i);
      let s = 0;
      for (const q of okoli(x, y, z)) {
        const dx = q[0] - x, dy = q[1] - y, dz = q[2] - z;
        if (Math.abs(dx) > D || Math.abs(dy) > D || Math.abs(dz) > D) continue;
        const d = Math.hypot(dx, dy, dz);
        if (d > D || (q[5] === id && d < q[3] * 1.12)) continue;
        s += Math.max(0, (dx * nx + dy * ny + dz * nz) / d) * (1 - d / D);
      }
      const kx = G.x - x, ky = G.y - y, kz = G.z - z, kd = Math.hypot(kx, ky, kz);
      if (id !== "kapsula" && kd < RK + 60) s += 1.5 * Math.max(0, (kx * nx + ky * ny + kz * nz) / kd) * (1 - (kd - RK) / 60);
      const f = 1 / (1 + 0.55 * moc * s);
      c.setXYZ(i, c.getX(i) * f, c.getY(i) * f * (0.94 + 0.06 * f), c.getZ(i) * f * (0.96 + 0.04 * f));
    }
    return g;
  }
  const objekt = (g, m) => { const x = new THREE.Mesh(g, m); svet.add(x); return x; };
  for (const id of Object.keys(mreze)) mreze[id] = objekt(osenci(vGeo(mreze[id]), id), M.cev);
  const kaps = objekt(osenci(vGeo(kapsZ), "kapsula", 0.7), M.cev);

  // ---------- glomerul: zanke kapilar iz žilnega pola, na njih podociti ----------
  const RT = RK * 0.8, pecelj = G.clone().addScaledVector(ZP, RK * 0.66);
  const tuftZ = zbirka(), svetla = B(0xe8454f), temna = B(0xb02a45);
  {
    seme = 37;
    const nZ = hi ? 42 : 28, zl = Math.PI * (3 - Math.sqrt(5));
    for (let i = 0; i < nZ; i++) {
      const y = 1 - ((i + 0.5) / nZ) * 2, f = i * zl, q = Math.sqrt(1 - y * y), d = V(Math.cos(f) * q, y, Math.sin(f) * q);
      if (d.dot(ZP) > 0.8) continue;
      const pr = V(rnd() - 0.5, rnd() - 0.5, rnd() - 0.5).cross(d).normalize(), kr = d.clone().cross(pr), R = RT * (i % 4 === 0 ? 0.74 : 0.93 + rnd() * 0.07);
      const na = (u, v, k) => G.clone().addScaledVector(d.clone().addScaledVector(pr, u).addScaledVector(kr, v).normalize(), R * k);
      const t = [pecelj.clone().addScaledVector(pr, 9), pecelj.clone().lerp(na(-0.28, 0, 0.6), 0.6), na(-0.34, -0.06, 0.86), na(-0.3, 0.16, 1), na(-0.1, -0.02, 1.03), na(0.02, -0.26, 1), na(0.2, -0.1, 1.03), na(0.12, 0.2, 1.02), na(0.36, 0.14, 0.96), pecelj.clone().lerp(na(0.3, 0.1, 0.6), 0.6), pecelj.clone().addScaledVector(pr, -9)];
      zilica(tuftZ, gladko(krivulja(t).getSpacedPoints(26), 2), (s) => 9.4 + Math.sin(s * 17 + i) * 0.8, svetla, temna, { korak: hi ? 11 : 20, n: hi ? 6 : 4, konca: ["", ""] });
    }
  }
  // globina med zankami je temnejša
  const tuftG = vGeo(tuftZ);
  {
    const p = tuftG.attributes.position, c = tuftG.attributes.color, v = new THREE.Vector3();
    for (let i = 0; i < p.count; i++) { const f = 0.3 + 0.7 * smoothstep(v.fromBufferAttribute(p, i).distanceTo(G) / RT, 0.72, 1.02); c.setXYZ(i, c.getX(i) * f, c.getY(i) * f, c.getZ(i) * f); }
  }
  const tuft = objekt(tuftG, M.tuft);
  // Podocit: telo celice in razvejani izrastki, ki objamejo kapilare.
  const podoZ = zbirka(), podoT = [], bela = B(0xffffff), senca = B(0xb9b2e8);
  {
    seme = 91;
    const nP = hi ? 22 : 15, zl = Math.PI * (3 - Math.sqrt(5));
    for (let i = 0; i < nP; i++) {
      const y = 1 - ((i + 0.5) / nP) * 2, f = i * zl + 0.7, q = Math.sqrt(1 - y * y), d = V(Math.cos(f) * q, y, Math.sin(f) * q);
      if (d.dot(ZP) > 0.72 || d.dot(POGLED) < -0.3) continue; // zadaj jih zakrije kapsula
      const pr = V(rnd() - 0.5, rnd() - 0.5, rnd() - 0.5).cross(d).normalize(), kr = d.clone().cross(pr);
      const na = (kot, w, dv) => G.clone().addScaledVector(d.clone().addScaledVector(pr, Math.cos(kot) * w).addScaledVector(kr, Math.sin(kot) * w).normalize(), RT * 1.05 + dv);
      podoT.push({ p: na(0, 0, 13), q: baza(pr, d, pr.clone().cross(d)), s: V(12, 8, 10) });
      const st = 5 + (i % 2);
      for (let k = 0; k < st; k++) {
        const a = (k / st) * TAU + rnd() * 0.5, w = 0.25 + rnd() * 0.07;
        zilica(podoZ, [na(a, 0.03, 12), na(a, w * 0.45, 11), na(a + 0.12, w * 0.8, 8.5), na(a + 0.2, w, 5)], (s) => 3.4 - 2 * s, bela, senca, { korak: hi ? 13 : 24, n: hi ? 4 : 3, konca: ["", "zaobli"] });
        for (const j of [-1, 1]) for (const m of hi ? [0.55, 0.78] : [0.68]) zilica(podoZ, [na(a + 0.08, w * m, 9.5), na(a + 0.08 + j * 0.3, w * m, 7.5), na(a + 0.08 + j * 0.52, w * m * 0.98, 4)], 1.5, bela, senca, { korak: hi ? 13 : 24, n: 3, konca: ["", "zaobli"] });
      }
    }
  }
  const M2 = mat(0x9a8fe6, { vertexColors: true, roughness: 0.42, clearcoat: 0.6 });
  const podo = objekt(vGeo(podoZ), M2);
  const krogG = new THREE.SphereGeometry(1, hi ? 12 : 8, hi ? 8 : 5);
  const podoTel = primerki(krogG, M.podo, podoT);
  // ploščate celice zunanjega lista: jedra na notranji steni kapsule
  const kapsJ = [];
  seme = 15;
  for (let i = 0; i < 46; i++) {
    const x = kapsOb[Math.floor(lerp(0.12, 0.84, rnd()) * (kapsOb.length - 1))], a = lerp(x.h + 0.12, TAU - x.h - 0.12, rnd()), ven = x.W.clone().multiplyScalar(Math.cos(a)).addScaledVector(x.D, Math.sin(a));
    const d = x.P.clone().addScaledVector(ven, x.ri).sub(G).normalize(), t = V(0, 1, 0).cross(d).normalize();
    kapsJ.push({ p: G.clone().addScaledVector(d, RK - 7.5), q: baza(t, d, t.clone().cross(d)), s: V(7, 2, 5) });
  }
  const jedroG = new THREE.SphereGeometry(1, hi ? 7 : 5, hi ? 4 : 3);
  const kapsJed = primerki(jedroG, mat(0xb06f86, { roughness: 0.5 }), kapsJ);

  // ---------- žile ----------
  const RDECA = { zun: () => B(0xc92f3d), not: () => B(0x7d1420), celica: 26, rob: (x, q) => B(q < 0.2 ? 0xffc9b8 : q > 0.8 ? 0xe88a80 : 0xd9545a) };
  const MODRA = { zun: () => B(0x4c63c4), not: () => B(0x25307a), celica: 30, rob: (x, q) => B(q < 0.2 ? 0xd5dcff : 0x8b9be6) };
  const zila = (k, r, ri, okna, stil, { korak = hi ? 8 : 14, ...x } = {}) => {
    const ob = obroci(k, korak), z = zbirka();
    for (const y of ob) { y.r = typeof r === "function" ? r(y.t) : r; y.ri = y.r * ri; y.h = okna.reduce((m, [a, b]) => Math.max(m, okno(y.l, a, b, 0.95)), 0); }
    cevka(z, ob, { nO: hi ? 20 : 12, nI: hi ? 12 : 7, ...stil, ...x });
    return Object.assign(objekt(osenci(vGeo(z), "zila", 0.6), M.zila), { ob });
  };
  const art = zila(AI, 33, 0.66, [[290, 510]], RDECA, { konca: ["rez", "rez"] });
  const ven = zila(VI, 41, 0.84, [[70, 290]], MODRA, { konca: ["rez", "rez"] });
  // gladke mišične celice: obročki po steni arteriol
  const misice = (y) => Math.abs(Math.sin(y.l / 5.2)) * 1.5;
  const aff = zila(AFF, (t) => lerp(19, 14.5, t), 0.6, [[190, 330]], RDECA, { dz: misice, korak: hi ? 4 : 9, nO: hi ? 14 : 9, konca: ["", "zaobli"] });
  const eff = zila(EFF, (t) => 9.5 - 1.5 * t, 0.6, [], RDECA, { dz: misice, korak: hi ? 4 : 9, nO: hi ? 9 : 6, konca: ["", "zaobli"] });
  const mezangij = primerki(krogG, mat(0xe9a79a, { roughness: 0.5 }), [{ p: VP.clone().addScaledVector(ZP, -4), q: new THREE.Quaternion().setFromUnitVectors(V(0, 1, 0), ZP), s: V(31, 9, 31) }]);
  // jukstaglomerulne celice: zrnate celice v steni dovodne arteriole tik pred glomerulom
  const zrn = [];
  for (let i = 0; i < 3; i++) for (let k = 0; k < 6; k++) {
    const y = aff.ob[Math.round((0.79 + i * 0.035) * (aff.ob.length - 1))], a = (k / 6) * TAU + i * 0.5, v = y.W.clone().multiplyScalar(Math.cos(a)).addScaledVector(y.D, Math.sin(a));
    zrn.push({ p: y.P.clone().addScaledVector(v, y.r - 0.5), q: baza(y.T, v, y.T.clone().cross(v)), s: V(8, 5, 8) });
  }
  const zrnate = primerki(krogG, M.zrnate, zrn);

  // ---------- kapilare: mreža okoli zvitih cevk, vzdolž zanke lasnica za lasnico (vasa recta) ----------
  const kapZ = zbirka(), rdeca = B(0xd9404f), modra = B(0x5f62d2);
  {
    const ovij = (ob, a, b, R, val, zac) => {
      const t = [], c = [], n = Math.round((b - a) / (hi ? 10 : 14)), du = ob[1].l - ob[0].l;
      for (let i = 0; i <= n; i++) {
        const l = lerp(a, b, i / n), k = clamp(Math.round((l - ob[0].l) / du), 0, ob.length - 1), x = ob[k];
        const f = Math.PI + (Math.PI - x.h - 0.3) * Math.sin(l / val + zac), v = x.W.clone().multiplyScalar(Math.cos(f)).addScaledVector(x.D, Math.sin(f));
        t.push(x.P.clone().addScaledVector(v, x.r + R)); c.push(k);
      }
      gladko(t, 2);
      // glajenje poreže ovinke: vsako točko vrnemo na površje cevke, da se žilica ne ugrezne v steno
      const d = new THREE.Vector3(), odmik = R + (hi ? 1.2 : 2.2);
      t.forEach((p, i) => {
        let m = null, dm = Infinity;
        for (let k = Math.max(0, c[i] - 3); k <= Math.min(ob.length - 1, c[i] + 3); k++) { const q = p.distanceTo(ob[k].P); if (q < dm) { dm = q; m = ob[k]; } }
        d.copy(p).sub(m.P).addScaledVector(m.T, -d.dot(m.T));
        if (d.length() < m.r + odmik) p.addScaledVector(d.clone().normalize(), m.r + odmik - d.length());
      });
      return t;
    };
    const narisi = (t, R) => zilica(kapZ, t, R, rdeca, modra, { korak: hi ? 20 : 22, n: hi ? 5 : 3 });
    const blizu = (t, q) => t.reduce((m, p) => (p.distanceTo(q) < m.distanceTo(q) ? p : m), t[0]);
    const Lp = cevi.pct[cevi.pct.length - 1].l, Ld = cevi.dct[cevi.dct.length - 1].l, konec = EFF.getPointAt(1);
    // odvodna arteriola: deblo za klobčičem vodi do vasa recta, veje iz njega napajajo oba konca kapilar ob proksimalnem tubulu
    const VR0 = V(-196, 318, -96), deblo = krivulja([konec, [-90, 760, -178], [-120, 560, -196], [-170, 390, -150], VR0]), debloT = deblo.getSpacedPoints(40);
    zilica(kapZ, debloT, (s) => 7.5 - 1.5 * s, rdeca, rdeca, { korak: 17 });
// žilica se izogne cevkam: vsako točko, ki bi bila v steni ali svetlini, porinemo na površje
    const vsi = [cevi.pct, cevi.dct, cevi.tanki, cevi.debeli].flat(), dO = new THREE.Vector3();
    const obidi = (t, R, gl = 0.3) => {
      for (let it = 0; it < 40; it++) for (let i = 1; i < t.length - 1; i++) {
        const p = t[i];
        p.lerp(dO.copy(t[i - 1]).add(t[i + 1]).multiplyScalar(0.5), gl);
        for (const x of vsi) { const m = x.r + R + 1, d = p.distanceTo(x.P); if (d < m && d > 0) p.addScaledVector(dO.copy(p).sub(x.P), (m - d) / d); }
      }
      return t;
    };
    const veja = (q, c, dv, ba, r0 = 6) => zilica(kapZ, obidi(krivulja([q, q.clone().lerp(c, 0.5).add(dv), c]).getSpacedPoints(16), 4.5), (s) => r0 - (r0 - 3.4) * s, ba, ba, { korak: hi ? 11 : 16 });
    // venula zbere kri na sredini proksimalnih in na koncu distalnih kapilar in jo odda veni
    const zb = V(300, 868, -128), zbP = V(-62, 838, -158);
    zilica(kapZ, [VI.getPointAt(0.82), V(500, 850, -120), zb, V(80, 872, -150), zbP], (s) => 13 - 7 * s, modra, modra, { n: hi ? 10 : 6 });
    for (const [R, val, zac] of [[3.6, 62, 0], [3.6, 62, 2.1], [3.2, 74, 4.2]]) {
      const t = ovij(cevi.pct, 60, Lp - 60, R, val, zac), k = t.indexOf(blizu(t, zbP));
      narisi(t.slice(0, k + 1), R); narisi(t.slice(k).reverse(), R);
      for (const q of [t[0], t[t.length - 1]]) veja(blizu(debloT, q), q, V(0, 0, -10), rdeca);
      veja(zbP, t[k], V(0, 6, -6), modra);
    }
    for (const zac of [0.4, 2.6]) {
      const t = ovij(cevi.dct, 50, Ld - 70, 3.4, 48, zac);
      narisi(t, 3.4);
      veja(konec, t[0], V(0, -6, -14), rdeca); veja(zb, t[t.length - 1], V(6, 4, 0), modra);
    }
    // vasa recta: tri lasnice različnih globin s prečkami
    const vr = [];
    for (const [dx, dz, g] of [[-34, 26, -470], [-30, -30, -380], [40, 30, -300], [34, -28, -430]]) {
      const x1 = (y) => lerp(-184, -226, (y + 480) / 780) + dx * (dx < 0 ? 1 : 0.8), x2 = (y) => lerp(-92, 2, (y + 480) / 780) + (dx < 0 ? -dx * 0.95 : -dx * 0.8);
      const t = [VR0.clone()];
      for (let y = 210; y > g + 60; y -= 90) t.push(V(x1(y) + Math.sin(y * 0.03 + dx) * 5, y, dz + Math.cos(y * 0.027) * 5));
      for (let k = 0; k <= 6; k++) { const f = Math.PI * (k / 6); t.push(V(lerp(x1(g), x2(g), (1 - Math.cos(f)) / 2), g + 26 - Math.sin(f) * 44, dz)); }
      for (let y = g + 60; y < 220; y += 90) t.push(V(x2(y) + Math.sin(y * 0.03 + dx) * 5, y, dz + Math.cos(y * 0.03) * 5));
      t.push(V(60, 300, -104));
      zilica(kapZ, obidi(krivulja(t).getSpacedPoints(70), 4.4, 0.02), 4.4, rdeca, modra, { korak: hi ? 17 : 28, n: hi ? 6 : 4 });
      vr.push([x1, x2, dz, g]);
    }
    for (let i = 0; i < 2; i++) for (let y = 150; y > -260; y -= 105) for (const s of [0, 1]) {
      const a = vr[0 + i * 2], b = vr[1 + i * 2], c = rdeca.clone().lerp(modra, s ? 0.8 : 0.22);
      if (y < Math.max(a[3], b[3]) + 60) continue;
      zilica(kapZ, [V(a[s](y), y, a[2]), V((a[s](y) + b[s](y)) / 2 + (i ? 1 : -1) * (s ? -9 : 9), y - 16, 0), V(b[s](y - 30), y - 30, b[2])], 3, c, c);
    }
    zilica(kapZ, [V(60, 300, -104), V(200, 330, -120), V(420, 372, -104), VI.getPointAt(0.1)], (s) => 7 + 5 * s, modra, modra, { n: hi ? 10 : 6 });
  }
  const kap = objekt(vGeo(kapZ), M.kap);
  group.userData.preizkus = { cevi, osi }; // središčnice za test/3d/3d-natancnost.test.js

  const jedraM = primerki(jedroG, M.jedro, jedra.filter((x) => !x.md)), makula = primerki(jedroG, mat(0x4a2f86, { roughness: 0.45 }), jedra.filter((x) => x.md));
  const vili = primerki(new THREE.ConeGeometry(0.75, 5.2, 4, 1, true), M.scetka, scetka);
  jedraM.raycast = vili.raycast = () => {};

  // ---------- meja skorja/sredica ----------
  const meja = new THREE.Mesh(new THREE.PlaneGeometry(1240, 420).rotateX(-Math.PI / 2).translate(65, 285, 0), new THREE.MeshBasicMaterial({ color: 0x9fb4d8, transparent: true, opacity: 0.06, depthWrite: false, side: THREE.DoubleSide }));
  odpad.push(meja.material);
  meja.raycast = () => {};
  svet.add(meja);
  if (typeof document !== "undefined") {
    for (const [txt, y] of [["skorja ↑", 322], ["sredica ↓", 236]]) {
      const cv = document.createElement("canvas");
      cv.width = 512; cv.height = 128;
      const c2 = cv.getContext("2d");
      if (!c2) continue;
      c2.font = "600 52px system-ui, sans-serif"; c2.textAlign = "left"; c2.textBaseline = "middle"; c2.fillStyle = "#b9c6dc";
      c2.fillText(txt, 8, 64);
      const tex = new THREE.CanvasTexture(cv);
      tex.colorSpace = THREE.SRGBColorSpace;
      const sm = new THREE.SpriteMaterial({ map: tex, transparent: true, depthWrite: false });
      odpad.push(sm, tex);
      const sp = new THREE.Sprite(sm);
      sp.center.set(0, 0.5);
      sp.scale.set(0.68, 0.17, 1); // berljivo tudi na telefonu
      sp.position.set((-640 - XC) * S, (y - YC) * S, 0);
      sp.raycast = () => {};
      // od zgoraj ali spodaj bi se napisa prekrila (ocena 18. 11.): pri strmem pogledu zbledita
      sp.onBeforeRender = (r, sc, cam) => {
        const v = cam.getWorldDirection(new THREE.Vector3());
        sm.opacity = 1 - smoothstep(Math.abs(v.y), 0.6, 0.8);
      };
      group.add(sp);
    }
  }

  // ---------- tok: kapljice seča po cevki in zbiralcu, voda nazaj v kri, krvničke po žilah ----------
  const POT = [], VODA = []; // VODA: mesta, kjer voda zapušča cevko (kjer jo stena prepušča)
  // odtok: kolikšen delež primarnega seča je do te točke že zapustil cevko (proksimalni tubul ~67 %, padajoči krak ~15 %, konec distalnega in zbiralce ~17 %)
  const ODTOK = [];
  const dodaj = (ob, voda, delez, od = 0) => ob.forEach((x, i) => {
    if (x.l < od || i % 2) return;
    POT.push(x.P);
    ODTOK.push((ODTOK.length ? ODTOK[ODTOK.length - 1] : 0) + (2 * delez) / ob.length);
    for (let k = 0; k < voda; k++) VODA.push(x);
  });
  for (let i = 0; i < 6; i++) { POT.push(G.clone().addScaledVector(SP, lerp(RK * 0.84, RK + 20, i / 5))); ODTOK.push(0); }
  dodaj(cevi.pct, 3, 0.67); dodaj(cevi.tanki.filter((x) => x.t < 0.5), 1, 0.15); dodaj(cevi.tanki.filter((x) => x.t >= 0.5), 0, 0); dodaj(cevi.debeli, 0, 0); dodaj(cevi.dct.filter((x) => x.t < 0.65), 0, 0); dodaj(cevi.dct.filter((x) => x.t >= 0.65), 1, 0.04); dodaj(cevi.zbir, 1, 0.13, 150);
  const dol = [0];
  for (let i = 1; i < POT.length; i++) dol.push(dol[i - 1] + POT[i].distanceTo(POT[i - 1]));
  const L = dol[dol.length - 1];
  const nK = hi ? 90 : 80, nV = hi ? 100 : 60;
  const kapG = hi ? new THREE.SphereGeometry(1, 8, 5) : new THREE.IcosahedronGeometry(1, 0), pikaG = new THREE.IcosahedronGeometry(1, 0);
  const kaplje = primerki(kapG, M.kaplja, Array.from({ length: nK }, () => ({ p: V(0, 0, 0) })));
  const voda = primerki(pikaG, M.voda, Array.from({ length: nV }, () => ({ p: V(0, 0, 0) })));
  // ista pot skozi steno: bled sij, da oko sledi toku tudi med okni
  const sijM = new THREE.MeshBasicMaterial({ color: 0xffd84a, transparent: true, opacity: 0.13, depthTest: false, depthWrite: false });
  odpad.push(sijM);
  const sij = new THREE.InstancedMesh(pikaG, sijM, nK);
  sij.instanceMatrix = kaplje.instanceMatrix;
  sij.renderOrder = 5;
  sij.frustumCulled = false;
  sij.raycast = () => {};
  svet.add(sij);
  // arterija vodi kri od meje s sredico navzven proti površju ledvice, vena nazaj proti sredici
  const KRI = [AFF, EFF].map((k) => k.getSpacedPoints(40)).flat(), KA = AI.getSpacedPoints(30).reverse(), KV = VI.getSpacedPoints(30).reverse();
  const nKr = hi ? 36 : 20, nZi = hi ? 90 : 60;
  // bikonkaven disk eritrocita
  const krvG = new THREE.LatheGeometry([[0.01, -0.12], [0.72, -0.3], [1, 0], [0.72, 0.3], [0.01, 0.12]].map((p) => new THREE.Vector2(...p)), hi ? 8 : 6);
  const krvnicke = primerki(krvG, M.kri, Array.from({ length: nKr + nZi }, () => ({ p: V(0, 0, 0) })));
  const naPoti = (pts, s) => { const f = clamp(s, 0, 1) * (pts.length - 1), i = Math.min(pts.length - 2, Math.floor(f)); return o.position.copy(pts[i]).lerp(pts[i + 1], f - i); };
  seme = 5;
  const NAK = Array.from({ length: Math.max(nK, nV, nKr + nZi) }, () => [rnd(), rnd(), rnd(), rnd()]);
  const _v = new THREE.Vector3();
  function tok(t) {
    let j = 1;
    const vrsta = Array.from({ length: nK }, (_, i) => ((i / nK + t * 0.012) % 1) * L).sort((a, b) => a - b);
    vrsta.forEach((s, i) => {
      while (j < dol.length - 1 && dol[j] < s) j++;
      o.position.copy(POT[j - 1]).lerp(POT[j], (s - dol[j - 1]) / Math.max(1e-6, dol[j] - dol[j - 1]));
      o.quaternion.identity();
      // prostornina kapljice pada z izgubo vode (v resnici se je vrne okoli 99 %; najmanjša kapljica je zaradi vidnosti povečana)
      o.scale.setScalar(Math.max(3.4, 8.6 * Math.cbrt(Math.max(0, 1 - ODTOK[j]))));
      o.updateMatrix(); kaplje.setMatrixAt(i, o.matrix);
    });
    for (let i = 0; i < nV; i++) {
      const [a, b, c] = NAK[i], f = (b + t * 0.22) % 1, x = VODA[Math.floor(((a + Math.floor(b + t * 0.22) * 0.377) % 1) * VODA.length)];
      const kot = x.h + 0.15 + c * (TAU - 2 * x.h - 0.3);
      _v.copy(x.W).multiplyScalar(Math.cos(kot)).addScaledVector(x.D, Math.sin(kot));
      o.position.copy(x.P).addScaledVector(_v, lerp(x.ri * 0.5, x.r + 9, f));
      o.quaternion.identity(); o.scale.setScalar(3 * Math.sin(Math.PI * f) + 0.01);
      o.updateMatrix(); voda.setMatrixAt(i, o.matrix);
    }
    for (let i = 0; i < nKr + nZi; i++) {
      const [a, b, c, d] = NAK[i];
      if (i < nKr) naPoti(KRI, (i / nKr + t * 0.05) % 1).add(_v.set(b - 0.5, c - 0.5, d - 0.5).multiplyScalar(5));
      else { const A = i % 2; naPoti(A ? KA : KV, (a + t * (A ? 0.09 : 0.05)) % 1).add(_v.set(Math.cos(b * TAU), 0, Math.sin(b * TAU)).multiplyScalar(Math.sqrt(c) * (A ? 14 : 26))); }
      o.rotation.set(a * 6 + t * 0.4, b * 6, c * 6 + t * 0.3);
      o.scale.setScalar(3.9); // prava velikost: premer ~ 7,5 µm
      o.updateMatrix(); krvnicke.setMatrixAt(i, o.matrix);
    }
    for (const x of [kaplje, voda, krvnicke]) { x.instanceMatrix.needsUpdate = true; x.computeBoundingSphere(); }
  }
  tok(0.4);

  // ---------- deli ----------
  const deli = [];
  const del = (id, ime, la, opis, barva, meshes, p, x = {}) => deli.push({ id, ime, la, opis, barva, meshes, tocka: U(p), ...x });
  const naCevi = (id, t) => { const ob = cevi[id], y = ob[Math.round(t * (ob.length - 1))]; return y.P.clone().addScaledVector(y.W, y.r); };
  // točka na najbolj sprednjem delu zvite cevke, da je ne zakrije drug zavoj
  const spredaj = (id) => { const y = cevi[id].reduce((m, x) => (x.h >= m.h - 0.05 && x.P.z > m.P.z ? x : m), cevi[id].find((x) => x.h > 0.6) || cevi[id][0]); return y.P.clone().addScaledVector(y.W, y.r * 0.7); };
  del("glomerul", "Glomerul", "Glomerulus", "Klopčič kapilar, skozi katerih steno se iz krvi precedi voda z drobnimi snovmi; v vseh glomerulih obeh ledvic skupaj nastane na dan okoli 180 litrov primarnega seča.", "#e8454f", [tuft], G.clone().add(V(10, -10, RT)));
  del("podociti", "Podociti", "Podocyti", "Celice z razvejanimi izrastki, ki objamejo kapilare glomerula. Skozi ozke reže med izrastki gredo voda in drobne snovi, krvne celice in velike beljakovine pa ne.", "#9a8fe6", [podo, podoTel], podoT.reduce((m, x) => (x.p.z - Math.hypot(x.p.x - G.x + 50, x.p.y - G.y - 40) > m.z - Math.hypot(m.x - G.x + 50, m.y - G.y - 40) ? x.p : m), podoT[0].p));
  del("kapsula", "Bowmanova kapsula", "Capsula glomeruli", "Dvoslojna čaša okoli glomerula, ki prestreže primarni seč in ga vodi v cevko.", "#f1c6b4", [kaps, kapsJed], G.clone().add(V(-100, 98, 60)));
  del("dovodna", "Dovodna arteriola", "Arteriola glomerularis afferens", "Prinaša kri v glomerul; je širša od odvodne, zato je v glomerulu tlak visok.", "#c92f3d", [aff], AFF.getPointAt(0.45).add(V(0, 0, 18)));
  del("odvodna", "Odvodna arteriola", "Arteriola glomerularis efferens", "Odvaja kri iz glomerula v kapilare okoli cevk.", "#c92f3d", [eff], EFF.getPointAt(0.6), { skrijTocko: true });
  del("makula", "Macula densa in zrnate celice", "Macula densa", "Kjer se cevka dotakne svojega glomerula, gosto zložene celice zaznavajo sol v seču; zrnate celice v steni dovodne arteriole izločajo renin, ki uravnava krvni tlak. Med arteriolama leži zunajglomerulni mezangij.", "#e8a13c", [zrnate, makula, mezangij], AFF.getPointAt(0.83).add(V(0, 0, 20)));
  del("pct", "Proksimalni tubul", "Tubulus proximalis", "Najdaljši del cevke s ščetkastim robom, najprej zvit, nato raven; tu se vrne v kri večina vode, vsa glukoza in aminokisline.", "#e88a5c", [mreze.pct], spredaj("pct"));
  del("tanki", "Henlejeva zanka (tanki del)", "Pars tenuis ansae nephroni", "Tanka zanka, ki se spusti globoko v sredico; v padajočem kraku voda izhaja iz cevke.", "#ecca92", [mreze.tanki], naCevi("tanki", 0.5));
  del("debeli", "Debeli del Henlejeve zanke", "Pars recta tubuli distalis", "Naraščajoči krak, ki črpa sol iz seča, vode pa ne prepušča; tako je sredica slana in lahko izsrka vodo iz zbiralc. Na koncu se vrne k svojemu glomerulu (macula densa).", "#e0a530", [mreze.debeli], naCevi("debeli", 0.4));
  del("dct", "Distalni zviti tubul", "Tubulus contortus distalis", "Zviti del za macula denso; natančno uravna sol in kislost seča.", "#bdb04a", [mreze.dct], spredaj("dct"));
  del("zbiralca", "Zbiralce", "Tubulus colligens", "Vanj se izliva več nefronov; s hormonom ADH telo določi, koliko vode se še vrne v kri. Ostane seč.", "#45aaa2", [mreze.zbir], naCevi("zbir", 0.62));
  del("kapilare", "Peritubularne kapilare in vasa recta", "Vasa peritubularia et vasa recta", "Kapilare okoli cevk sprejmejo vodo in snovi, ki se vrnejo iz seča v kri. Vasa recta imajo v resnici predvsem nefroni ob meji s sredico, model pa oboje pokaže pri enem.", "#d9404f", [kap], V(-226, 60, 26));
  del("zile", "Interlobularna arterija in vena", "Arteria et vena interlobularis", "Žili med ledvičnimi režnjiči: arterija prinaša kri k nefronom, vena jo odvaja.", "#4c63c4", [art, ven], AI.getPointAt(0.55), { skrijTocko: true });
  del("tok", "Primarni seč in seč", "Urina primaria et urina", "Rumene kapljice kažejo pot tekočine; vse manjše so, ker se večina vode vrne v kri (modre kapljice).", "#ffd84a", [kaplje, voda, krvnicke], POT[Math.floor(POT.length * 0.04)], { skrijTocko: true });

  const nadzor = [
    { tip: "stikalo", id: "kapilare", oznaka: "Pokaži kapilare", vrednost: true, ob: (v) => { kap.visible = !!v; } },
  ];
  if (ctx.zacetek && "kapilare" in ctx.zacetek) { const v = /^(1|true|da)$/i.test(String(ctx.zacetek.kapilare)); nadzor[0].vrednost = v; nadzor[0].ob(v); }

  return {
    group,
    get deli() { return kap.visible ? deli : deli.filter((d) => d.id !== "kapilare"); },
    nadzor,
    korak(t) { if (gib) tok(t); },
    pogled: [0.18, 0.12, 1],
    okvir: { sredisce: [0, 0.01, 0], polmer: 0.97 },
    dispose() {
      group.traverse((x) => { x.geometry?.dispose(); if (x.isInstancedMesh) x.dispose(); });
      for (const x of odpad) x.dispose();
    },
  };
}
