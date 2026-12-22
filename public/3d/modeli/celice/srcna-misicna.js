// Srčna mišična celica v tkivu: razvejane, prečno progaste celice z osrednjimi jedri, povezane s stopničastimi
// interkalarnimi diski; med njimi vezivo (endomizij) in kapilare. Vodoravna vrsta celic je prerezana z ravnino z = 0,
// celici nad in pod njo sta celi. Celica nastane iz polja razdalj (celice-polje.js). Pogodba graditelja: docs/3d.md.
import { videzCelic, BARVE as Bc } from "../../celice-videz.js";
import { poljeCelic } from "../../celice-polje.js";

export const info = {
  id: "celica-srcna-misicna",
  naslov: "Srčna mišična celica",
  podrocje: "celice",
  predmet: "BIO",
  opis: "Razvejana prečno progasta celica z enim ali dvema jedroma v sredini, polna miofibril in mitohondrijev. S sosedami je povezana z interkalarnimi diski, zato se srce krči kot celota. Srednja vrsta celic je prerezana, sosednji celici sta celi; med njimi tečejo kapilare.",
  poskusi: "Poišči interkalarni disk in preberi, kako se utrip prenese na sosednjo celico.",
  merilo: { m: 128e-6, oznaka: "128 µm" },
};

export function zgradi(THREE, ctx = {}) {
  const hi = ctx.kakovost !== "nizka";
  const q = (n) => Math.max(3, Math.round(n * (hi ? 1 : 0.55)));
  const gib = ctx.gibanje !== false;
  const group = new THREE.Group();
  const odpad = [];
  let deli = [];
  const V = videzCelic(THREE, { hi, odpad });
  const { zlij, grad, naPloskev, zapomni, lupinaPolja, obris, naGlobino } = poljeCelic(THREE);

  // ---------- orodja (kot v zivalska.js) ----------
  let seme = 7;
  const rnd = () => ((seme = (seme * 16807) % 2147483647) - 1) / 2147483646;
  const hash = (x, y, z) => { const s = Math.sin(x * 127.1 + y * 311.7 + z * 74.7) * 43758.5453; return s - Math.floor(s); };
  function sum(x, y, z) { // gladek 3D šum vrednosti, -1 … 1
    const xi = Math.floor(x), yi = Math.floor(y), zi = Math.floor(z);
    const xf = x - xi, yf = y - yi, zf = z - zi;
    const u = xf * xf * (3 - 2 * xf), v = yf * yf * (3 - 2 * yf), w = zf * zf * (3 - 2 * zf);
    const l = (a, b, t) => a + (b - a) * t;
    const h = (a, b, c) => hash(xi + a, yi + b, zi + c);
    return 2 * l(l(l(h(0, 0, 0), h(1, 0, 0), u), l(h(0, 1, 0), h(1, 1, 0), u), v),
      l(l(h(0, 0, 1), h(1, 0, 1), u), l(h(0, 1, 1), h(1, 1, 1), u), v), w) - 1;
  }
  const fbm = (x, y, z) => sum(x, y, z) * 0.6 + sum(x * 2.1, y * 2.1, z * 2.1) * 0.3 + sum(x * 4.3, y * 4.3, z * 4.3) * 0.1;
  function mat(barva, o = {}) {
    const m = new THREE.MeshPhysicalMaterial(Object.assign({
      color: barva, roughness: 0.4, clearcoat: 0.8, clearcoatRoughness: 0.3,
      sheen: 0.5, sheenColor: new THREE.Color(0xffffff), sheenRoughness: 0.5,
    }, o));
    odpad.push(m);
    return m;
  }
  // Združi geometrije (z index ali brez) v eno; po želji pobarva vsako z barvo oglišč.
  function zdruzi(geos, barve) {
    const pos = [], nor = [], col = [], uv = [], idx = [];
    const zUv = geos.every((g) => g.attributes.uv);
    let off = 0;
    geos.forEach((g, i) => {
      const p = g.attributes.position, n = g.attributes.normal, t = g.attributes.uv;
      const c = barve ? new THREE.Color(barve[i]) : null;
      for (let k = 0; k < p.count; k++) {
        pos.push(p.getX(k), p.getY(k), p.getZ(k));
        nor.push(n.getX(k), n.getY(k), n.getZ(k));
        if (c) col.push(c.r, c.g, c.b);
        if (zUv) uv.push(t.getX(k), t.getY(k));
      }
      if (g.index) for (let k = 0; k < g.index.count; k++) idx.push(g.index.getX(k) + off);
      else for (let k = 0; k < p.count; k++) idx.push(k + off);
      off += p.count;
      g.dispose();
    });
    const out = new THREE.BufferGeometry();
    out.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3));
    out.setAttribute("normal", new THREE.Float32BufferAttribute(nor, 3));
    if (barve) out.setAttribute("color", new THREE.Float32BufferAttribute(col, 3));
    if (zUv) out.setAttribute("uv", new THREE.Float32BufferAttribute(uv, 2));
    out.setIndex(idx);
    return out;
  }
  function del(id, ime, opis, barva, meshes, tocka, seznam = deli) {
    meshes.forEach((m) => { m.userData.del = id; });
    seznam.push({ id, ime, opis, barva, meshes, tocka: tocka.map((x) => Math.round(x * 1000) / 1000) });
  }
  // Tekstura iz funkcije f(u, v) → [r, g, b, a] (0 … 255).
  function tekstura(w, h, f, barvna = true) {
    const d = new Uint8Array(w * h * 4);
    for (let j = 0; j < h; j++) for (let i = 0; i < w; i++) {
      const c = f((i + 0.5) / w, (j + 0.5) / h), k = (j * w + i) * 4;
      d[k] = c[0]; d[k + 1] = c[1]; d[k + 2] = c[2]; d[k + 3] = c.length > 3 ? c[3] : 255;
    }
    const t = new THREE.DataTexture(d, w, h, THREE.RGBAFormat);
    t.wrapS = t.wrapT = THREE.RepeatWrapping;
    t.magFilter = THREE.LinearFilter;
    t.minFilter = THREE.LinearMipmapLinearFilter;
    t.generateMipmaps = true;
    if (barvna) t.colorSpace = THREE.SRGBColorSpace;
    t.needsUpdate = true;
    odpad.push(t);
    return t;
  }
  const o = new THREE.Object3D(), cc = new THREE.Color();
  const v3 = (x, y, z) => new THREE.Vector3(x, y, z);
  const gladko = (a, b, x) => { const t = Math.min(1, Math.max(0, (x - a) / (b - a))); return t * t * (3 - 2 * t); };
  const hex = (a) => { const c = new THREE.Color(a); return [c.r * 255, c.g * 255, c.b * 255]; };
  const mesano = (a, b, t) => a + (b - a) * t;
  function geom(pos, nor, idx, { uv, col } = {}) {
    for (let i = 0; i < idx.length; i += 3) { // zavoj vsakega trikotnika se ravna po normali
      const [a, b, c] = [idx[i] * 3, idx[i + 1] * 3, idx[i + 2] * 3], u = [0, 1, 2].map((k) => pos[b + k] - pos[a + k]), w = [0, 1, 2].map((k) => pos[c + k] - pos[a + k]);
      const n = [0, 1, 2].map((k) => nor[a + k] + nor[b + k] + nor[c + k]);
      if ((u[1] * w[2] - u[2] * w[1]) * n[0] + (u[2] * w[0] - u[0] * w[2]) * n[1] + (u[0] * w[1] - u[1] * w[0]) * n[2] < 0) { idx[i + 1] = c / 3; idx[i + 2] = b / 3; }
    }
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3)); g.setAttribute("normal", new THREE.Float32BufferAttribute(nor, 3));
    if (uv) g.setAttribute("uv", new THREE.Float32BufferAttribute(uv, 2));
    if (col) g.setAttribute("color", new THREE.Float32BufferAttribute(col, 3));
    g.setIndex(idx);
    return g;
  }

  const SAR = 2.1 / 60; // dolžina sarkomere v enotah (1 enota = 60 µm)
  const telo = new THREE.Group(), KOS = new THREE.Vector3(-0.02, -0.05, 0.06), MER = 0.94; // telo: vse, kar utripa; kos tkiva pomanjšamo in poravnamo na sredino
  const kos = new THREE.Group(); kos.scale.setScalar(MER); kos.position.copy(KOS); kos.add(telo);
  group.add(kos);

  // ---------- teksture ----------
  const pas = (v) => { // ena sarkomera, v od Z do Z
    const x = v * 2.1, dc = Math.abs(x - 1.05);
    if (x < 0.07 || x > 2.03) return "z";
    if (dc < 0.8) return dc < 0.04 ? "m" : dc < 0.1 ? "h" : "a";
    return "i";
  };
  // barve, ki jih skupna paleta nima (pas A = miozin magenta, pas I = aktin mentol; enako kot pri skeletnem vlaknu)
  const DISK = "#f1ecff", STIK = "#41e0e8", DEZ = "#6a2fd0", SOS = "#c25866", TC = "#f4f6ff", KAP = "#f2a3ab", ERI = "#c8202c", VEZ = "#e9d9c0";
  const BP = { z: hex(0x2a1a6e), m: hex(0x6e1a48), h: hex(0xe872a8), a: hex(0xc2306e), i: hex(0xf4b9c4) };
  const mfTex = tekstura(4, 128, (_u, v) => BP[pas(v)]);
  const progeTex = tekstura(32, 64, (u, v) => { // zunanjost celice: progavost rahlo proseva skozi sarkolemo
    const k = { z: 0.7, a: 0.86, m: 0.9, h: 0.9, i: 1.04 }[pas(v)], n = 0.95 + 0.05 * sum(u * 20, v * 2, 4), b = Math.min(255, 238 * k * n);
    return [b, b, b];
  });
  // SR okoli miofibril: vzdolžne cevke, ob Z-liniji končne cisterne (diade s T-cevko)
  const srTex = tekstura(64, 128, (u, v) => {
    const d = Math.min(v, 1 - v);
    if (d < 0.035) return [0, 0, 0, 0];
    if (d < 0.09) return [255, 255, 255, 255];
    return Math.abs(Math.sin(u * Math.PI * 4 + 0.5 * Math.sin(v * 19))) > 0.8 || (Math.abs(v - 0.5) < 0.05 && hash(Math.floor(u * 14), 3, 1) > 0.4) ? [255, 255, 255, 255] : [0, 0, 0, 0];
  }, false);
  srTex.minFilter = THREE.LinearFilter; srTex.generateMipmaps = false;
  const pikeTex = tekstura(128, 128, (u, v) => { // prečni prerez: miofibrile in med njimi mitohondriji
    const fu = (u * 13) % 1 - 0.5, fv = (v * 13 + (Math.floor(u * 13) % 2) * 0.5) % 1 - 0.5;
    if (fu * fu + fv * fv < 0.12) return hex(0xc2306e);
    const gu = (u * 13 + 0.5) % 1 - 0.5, gv = (v * 13 + 0.5 + (Math.floor(u * 13 + 0.5) % 2) * 0.5) % 1 - 0.5;
    if (gu * gu + gv * gv < 0.03) return hex(0xe29424);
    return hex(0x3d3180);
  });

  // ---------- potek celic: dva pramena, v deblu skupaj, nato vsak v svojo vejo ----------
  // t = dolžina vzdolž osi (v deblu t = x), zato so Z-linije vseh miofibril poravnane.
  const X0 = -0.98, RD = 0.2, RV = 0.142, ROB = 0.017; // začetek kosa, polmera debla in vej, pas pod membrano brez miofibril
  const TOC = [
    [[X0, -0.1], [-0.6, -0.1], [-0.2, -0.1], [0.04, -0.104], [0.24, -0.135], [0.5, -0.19], [0.76, -0.225], [1.02, -0.24]],
    [[X0, 0.1], [-0.6, 0.1], [-0.2, 0.1], [0.04, 0.106], [0.22, 0.16], [0.39, 0.29], [0.53, 0.47], [0.66, 0.68]],
  ];
  const PR = TOC.map((T) => {
    const k = new THREE.CatmullRomCurve3(T.map(([x, y]) => v3(x, y, 0)), false, "centripetal"), n = 72;
    k.arcLengthDivisions = 400;
    const L = k.getLength(), P = [], N = [];
    for (let i = 0; i <= n; i++) { const p = k.getPointAt(i / n), t = k.getTangentAt(i / n); P.push(p); N.push(v3(-t.y, t.x, 0).normalize()); }
    return { L, P, N, n, t1: X0 + L };
  });
  const os = (k, t, out, nor) => { const a = PR[k], u = Math.min(a.n - 1e-6, Math.max(0, ((t - X0) / a.L) * a.n)), i = Math.floor(u), f = u - i; out.copy(a.P[i]).lerp(a.P[i + 1], f); if (nor) nor.copy(a.N[i]).lerp(a.N[i + 1], f).normalize(); return out; };
  const polmer = (t) => mesano(RD / 2, RV, gladko(-0.02, 0.3, t));
  // najbližja točka na osi pramena k: [razdalja v ravnini, t]
  const blizu = (k, x, y) => BLIZU[k](x, y), BLIZU = [0, 1].map((k) => zapomni((x, y) => najblizja(k, x, y)));
  function najblizja(k, x, y) {
    const a = PR[k].P; let m = 1e9, tm = 0, bl = 0;
    for (let i = 0; i < a.length; i++) { const p = a[i], d = (x - p.x) * (x - p.x) + (y - p.y) * (y - p.y); if (d < m) { m = d; bl = tm = i; } } // najbližje oglišče, nato le sosednja odseka
    for (let i = Math.max(0, bl - 1); i < Math.min(a.length - 1, bl + 1); i++) {
      const p = a[i], r = a[i + 1], ux = r.x - p.x, uy = r.y - p.y, f = Math.min(1, Math.max(0, ((x - p.x) * ux + (y - p.y) * uy) / (ux * ux + uy * uy))), d = (x - p.x - ux * f) ** 2 + (y - p.y - uy * f) ** 2;
      if (d < m) { m = d; tm = i + f; }
    }
    return [Math.sqrt(m), X0 + (tm / PR[k].n) * PR[k].L];
  }
  const X_VEJ = -0.1; // od tu naprej štejeta veji
  const NERAVNO = zapomni((x, y) => 0.008 * fbm(x * 5 + 11, y * 5, 0) + 0.007 * sum(x * 2.1, y * 2.1 + 3, 0));
  function fMreza(x, y, z) { // vse prerezane celice skupaj
    const neravno = NERAVNO(x, y), dx = Math.max(0, x - 0.02);
    let f = Math.sqrt(y * y + z * z + dx * dx) - RD;
    if (x > -0.42) for (let k = 0; k < 2; k++) { const [d, t] = blizu(k, x, y); f = zlij(f, Math.sqrt(d * d + z * z) - polmer(t) * mesano(0.18, 1, gladko(-0.38, 0.06, t)), 0.07); }
    return f + neravno;
  }

  // ---------- interkalarni diski: stopničasta meja (stopnica = dve sarkomeri) ----------
  const KOR = 0.074, stopnica = (s) => SAR * Math.tanh(6 * Math.sin((Math.PI * s) / KOR));
  const diskNa = (k, t) => { const C = v3(0, 0, 0), e1 = v3(0, 0, 0); os(k, t, C, e1); if (t < -0.2) C.y = 0; return { k, t, C, e1, n: v3(e1.y, -e1.x, 0) }; };
  const dkA = diskNa(0, -0.63), dkB = diskNa(0, 0.665), dkD = diskNa(1, 0.61), DISKI = [dkA, dkB, dkD];
  const stran = (dk, x, y) => { const a = x - dk.C.x, b = y - dk.C.y; return a * dk.n.x + b * dk.n.y - stopnica(a * dk.e1.x + b * dk.e1.y); };
  const veja = (x, y) => (blizu(0, x, y)[0] < blizu(1, x, y)[0] ? dkB : dkD);
  const KON = [v3(0, 0, 0), v3(0, 0, 0)], KN = [v3(0, 0, 0), v3(0, 0, 0)];
  for (const k of [0, 1]) os(k, PR[k].t1 - 0.03, KON[k], KN[k]);
  const zaKoncem = (k, x, y) => (x - KON[k].x) * KN[k].y - (y - KON[k].y) * KN[k].x;
  // celice: srednja, leva soseda, soseda v spodnji in v zgornji veji
  const fSred = (x, y, z) => Math.max(fMreza(x, y, z), x < 0 ? -stran(dkA, x, y) : stran(veja(x, y), x, y));
  const fLeva = (x, y, z) => Math.max(fMreza(x, y, z), stran(dkA, x, y), X0 + 0.02 - x);
  const fVeja = (dk) => (x, y, z) => Math.max(fMreza(x, y, z), veja(x, y) === dk ? -stran(dk, x, y) : 0.2, zaKoncem(dk.k, x, y));
  const CEL = [
    { f: fSred, M: [-0.74, 0.8, -0.44, 0.66, 0.27] },
    { f: fLeva, M: [-1.06, -0.52, -0.29, 0.29, 0.27] },
    { f: fVeja(dkB), M: [0.5, 1.1, -0.48, 0.02, 0.22] },
    { f: fVeja(dkD), M: [0.26, 0.92, 0.26, 0.82, 0.22] },
  ];
  const H3 = hi ? 0.02 : 0.037, H2 = hi ? 0.0105 : 0.021;
  // uv površine: v = dolžina v sarkomerah, u = obseg
  function uvPovrsine(g, tNa) { const p = g.attributes.position, u = g.attributes.uv; for (let i = 0; i < p.count; i++) { const [t, a] = tNa(p.getX(i), p.getY(i), p.getZ(i)); u.setXY(i, a * 2, t / SAR); } return g; }
  const tMreze = (x, y, z) => { if (x < X_VEJ) return [x, Math.atan2(z, y) / Math.PI]; const a = blizu(0, x, y), b = blizu(1, x, y), m = a[0] < b[0] ? a : b; return [m[1], Math.atan2(z, m[0]) / Math.PI]; };
  // Rob ob disku je oster: oglišča mreže tik ob njem gredo točno na črto diska, sicer bi bil v pogledu cele celice nazobčan.
  function naCrtoDiska(g) {
    const p = g.attributes.position, n = g.attributes.normal, a = v3(0, 0, 0), e = 1e-3;
    for (let i = 0; i < p.count; i++) {
      a.fromBufferAttribute(p, i);
      const dk = DISKI.reduce((u, w) => (w.C.distanceToSquared(a) < u.C.distanceToSquared(a) ? w : u)), r = Math.abs(a.z) < 1e-6;
      if (dk.C.distanceTo(a) > 0.32 || Math.abs(fMreza(a.x, a.y, a.z)) > H3 * 0.7) continue;
      const odDisk = () => { const s = stran(dk, a.x, a.y), gx = (stran(dk, a.x + e, a.y) - s) / e, gy = (stran(dk, a.x, a.y + e) - s) / e, q2 = gx * gx + gy * gy; return [s, gx / q2, gy / q2, Math.abs(s) / Math.sqrt(q2)]; };
      if (odDisk()[3] > H3 * 0.6) continue;
      for (let k = 0; k < 5; k++) { const [s, gx, gy] = odDisk(); a.x -= s * gx; a.y -= s * gy; naPloskev(fMreza, a, 0, r, 1); }
      if (r) a.z = 0;
      p.setXYZ(i, a.x, a.y, a.z); grad(fMreza, a.x, a.y, a.z, a).normalize(); n.setXYZ(i, a.x, a.y, a.z);
    }
  }
  for (const c of CEL) { const g = lupinaPolja(c.f, c.M, H3); naCrtoDiska(g.zadaj); naCrtoDiska(g.spredaj); c.zadaj = uvPovrsine(g.zadaj, tMreze); c.spredaj = uvPovrsine(g.spredaj, tMreze); c.O = obris(c.f, c.M, H2); }

  // ---------- sarkolema ----------
  const slMat = mat("#c8404e", { map: progeTex, roughness: 0.48 }), sosMat = mat("#d08a90", { map: progeTex, roughness: 0.48 });
  const memZadaj = new THREE.Mesh(CEL[0].zadaj, slMat), memPokrov = new THREE.Mesh(CEL[0].spredaj, slMat);
  const sosZadaj = new THREE.Mesh(zdruzi(CEL.slice(1).map((c) => c.zadaj)), sosMat), sosPokrov = new THREE.Mesh(zdruzi(CEL.slice(1).map((c) => c.spredaj)), sosMat);
  // plasti na ploskvi reza: [globina od, do, barva]; dvosloj: temni glavi, svetla sredica
  const D_MEM = 0.0085;
  function plasti(c, pasovi, z) {
    const pos = [], nor = [], col = [], idx = [];
    for (const [d0, d1, barva] of pasovi) {
      const A = naGlobino(c.f, c.O, d0), B = naGlobino(c.f, c.O, d1), off = pos.length / 3;
      cc.set(barva);
      A.forEach((a, i) => { for (const t of [a, B[i]]) { pos.push(t.x, t.y, z); nor.push(0, 0, 1); col.push(cc.r, cc.g, cc.b); } });
      for (let i = 0; i < A.length - 1; i++) { const a = off + i * 2; idx.push(a, a + 2, a + 1, a + 1, a + 2, a + 3); }
    }
    return geom(pos, nor, idx, { col });
  }
  const DVO = [[0, 0.0028, 0x7a4fd6], [0.0028, 0.0058, 0xefeaff], [0.0058, D_MEM, 0x7a4fd6]];
  const rezMat = mat(0xffffff, { vertexColors: true, roughness: 0.5, clearcoat: 0.4, side: THREE.DoubleSide }); rezMat.userData.rez = true;
  const zdruziB = (geos) => { const col = []; geos.forEach((g) => col.push(...g.attributes.color.array)); const g = zdruzi(geos); g.setAttribute("color", new THREE.Float32BufferAttribute(col, 3)); return g; };
  const memRob = new THREE.Mesh(plasti(CEL[0], DVO, 0.0012), rezMat);
  const sosRob = new THREE.Mesh(zdruziB(CEL.slice(1).map((c) => plasti(c, DVO, 0.0012))), rezMat);
  telo.add(memZadaj, memPokrov, sosZadaj, sosPokrov, memRob, sosRob);

  // ---------- jedri v sredini debla ----------
  const jedra = [[-0.43, 0.098], [-0.17, 0.09], [-0.86, 0.085]], RJ = 0.047; // x, polovica dolžine; tretje je v levi sosedi
  const vJ = (x, y, z, m = 0) => jedra.some(([cx, h]) => ((x - cx) / (h + m)) ** 2 + (y / (RJ + m)) ** 2 + (z / (RJ + m)) ** 2 < 1);
  const ELIPSA = (h, r, n) => { const T = []; for (let i = 0; i <= n; i++) { const a = (i / n) * Math.PI * 2, k = 1 + 0.03 * sum(Math.cos(a) * 2 + h * 40, Math.sin(a) * 2, 1); T.push([Math.cos(a) * h * k, Math.sin(a) * r * k]); } return T; };
  const jGeo = [], jIn = [], jRob = [], jcGeo = [], krG = [];
  for (const [cx, h] of jedra) {
    const lup = (k, a0, notri) => { const g = new THREE.SphereGeometry(1, q(40), q(22), a0, Math.PI).scale(h * k, RJ * k, RJ * k); if (notri) { const ix = g.index.array; for (let i = 0; i < ix.length; i += 3) { const a = ix[i]; ix[i] = ix[i + 1]; ix[i + 1] = a; } const n = g.attributes.normal; for (let i = 0; i < n.count; i++) n.setXYZ(i, -n.getX(i), -n.getY(i), -n.getZ(i)); } return g.translate(cx, 0, 0); };
    jGeo.push(lup(1, Math.PI, false)); jIn.push(lup(0.93, Math.PI, true));
    const Z = ELIPSA(h, RJ, q(80)), pos = [], nor = [], col = [], idx = [];
    for (const [k0, k1, b] of [[1.02, 0.985, 0x6b2fd0], [0.985, 0.955, 0xe2d4ff], [0.955, 0.915, 0x6b2fd0]]) {
      const off = pos.length / 3; cc.set(b);
      Z.forEach(([x, y]) => { for (const k of [k0, k1]) { pos.push(cx + x * k, y * k, 0.0025); nor.push(0, 0, 1); col.push(cc.r, cc.g, cc.b); } });
      for (let i = 0; i < Z.length - 1; i++) { const a = off + i * 2; idx.push(a, a + 2, a + 1, a + 1, a + 2, a + 3); }
    }
    jRob.push(geom(pos, nor, idx, { col }));
    jcGeo.push(new THREE.SphereGeometry(0.013, q(14), q(10)).translate(cx + 0.02, 0.006, -0.012));
    for (let i = 0; i < 6; i++) { // kromatin: zvite niti ob ovojnici
      const pts = []; let a = rnd() * 6.28, b = -0.2 - rnd() * 1.1;
      for (let j = 0; j < 7; j++) { a += (rnd() - 0.35) * 1.1; b = Math.min(-0.15, Math.max(-1.4, b + (rnd() - 0.5) * 0.7)); const r = 0.62 + rnd() * 0.2; pts.push(v3(cx + Math.cos(a) * Math.cos(b) * h * r, Math.sin(a) * Math.cos(b) * RJ * r, Math.sin(b) * RJ * r)); }
      krG.push(new THREE.TubeGeometry(new THREE.CatmullRomCurve3(pts), q(24), 0.0026, q(6), false));
    }
  }
  const jMat = mat(Bc.jedro, { roughness: 0.3 });
  const jedroM = new THREE.Mesh(zdruzi(jGeo), jMat), jedroRob = new THREE.Mesh(zdruziB(jRob), rezMat);
  const nukM = new THREE.Mesh(zdruzi(jIn), mat(0xa565f0, { roughness: 0.6, clearcoat: 0.3 }));
  const nitM = new THREE.Mesh(zdruzi([...jcGeo, ...krG]), mat(0x5a1fb4, { roughness: 0.45, clearcoat: 0.5 }));
  telo.add(jedroM, jedroRob, nukM, nitM);

  // ---------- sarkoplazma: ploskev reza ----------
  const spG = CEL.map((c, i) => {
    const s = new THREE.Shape(naGlobino(c.f, c.O, D_MEM - 0.0005).map((p) => new THREE.Vector2(p.x, p.y)));
    if (i < 2) for (const [cx, h] of i ? jedra.slice(2) : jedra.slice(0, 2)) s.holes.push(new THREE.Path(ELIPSA(h, RJ, q(80)).slice(0, -1).map(([x, y]) => new THREE.Vector2(cx + x * 0.99, y * 0.99))));
    return new THREE.ShapeGeometry(s).translate(0, 0, 0.0006);
  });
  const prerez = new THREE.Mesh(zdruzi(spG), mat(0x4a3a9c, { roughness: 0.85, clearcoat: 0.04, sheen: 0.35, sheenColor: new THREE.Color(0x8d7ee0) }));
  telo.add(prerez);

  // ---------- miofibrile: gosto druga ob drugi, ob jedrih se razmaknejo, v razvejitvi gredo v obe veji ----------
  // sled(k, s, t): točka pramena k na prečni legi s ∈ (−1, 1); nor = prečna smer
  const _n = v3(0, 0, 0);
  function sled(k, s, t, out, nor) {
    os(k, t, out, _n);
    out.addScaledVector(_n, s * (polmer(t) - ROB * mesano(0.5, 1, gladko(-0.02, 0.3, t))) + (k ? -1 : 1) * ROB * 0.5 * (1 - gladko(-0.02, 0.3, t)));
    for (const [cx, h] of jedra) { // odmik okoli jedra in ob njegovih polih
      const u = Math.abs(t - cx) / (h * 1.55); if (u >= 1) continue;
      const r = (RJ + 0.009) * Math.pow(1 - u * u, 1.2), W = RD - ROB, y = Math.min(W, Math.abs(out.y)), r2 = Math.min(r, W * 0.6);
      out.y = Math.sign(out.y || 1) * (r2 + (y * (W - r2)) / W);
    }
    if (nor) nor.copy(_n);
    return out;
  }
  const NL = 5, LEGE = []; // pet miofibril na pramen, med njimi vrste mitohondrijev
  for (let k = 0; k < 2; k++) for (let i = 0; i < NL; i++) LEGE.push([k, -1 + (2 * i + 1) / NL]);
  const _p = v3(0, 0, 0), _a = v3(0, 0, 0), _b = v3(0, 0, 0);
  const odDiska = (k, s, t) => { sled(k, s, t, _p); return Math.min(...DISKI.map((d) => (d === dkA || d.k === k ? Math.abs(stran(d, _p.x, _p.y)) : 9))); };
  // ali točke [k, s, t] ležijo na isti strani vsakega diska in vsaj m od njegove črte (tudi ob vzdolžnih delih stopnic)
  const istaStran = (k, T, m) => DISKI.every((d) => d !== dkA && d.k !== k ? true : T.every(([x, y]) => stran(d, x, y) * stran(d, T[0][0], T[0][1]) > 0 && Math.min(...[[m, 0], [-m, 0], [0, m], [0, -m]].map(([a, b]) => stran(d, x + a, y + b) * Math.sign(stran(d, x, y)))) > 0));
  // odseki t brez diskov
  function odseki(k, s, rob) {
    const t0 = X0 + 0.022, t1 = PR[k].t1 - 0.032, d = SAR / 8, out = []; let z = null;
    for (let t = t0; t <= t1 + d / 2; t += d) { const ok = odDiska(k, s, t) > rob; if (ok && z === null) z = t; if ((!ok || t + d > t1 + d / 2) && z !== null) { if (t - z > d * 3) out.push([z, t - (ok ? 0 : d)]); z = null; } }
    return out;
  }
  // vzdolžni trak z izbočenim prerezom; sirina(t) = polovica širine, vis = izboklina iz ploskve reza
  function vlakno(k, s, ta, tb, sirina, vis, nA, dz = 0) {
    const n = Math.max(2, Math.ceil((tb - ta) / (hi ? 0.021 : 0.05))), pos = [], nor = [], uv = [], idx = [], N = v3(0, 0, 0);
    for (let i = 0; i <= n; i++) {
      const t = mesano(ta, tb, i / n), e = 0.004;
      sled(k, s, t - e, _a); sled(k, s, t + e, _b); sled(k, s, t, _p);
      N.set(-(_b.y - _a.y), _b.x - _a.x, 0).normalize();
      const w = sirina(t);
      for (let j = 0; j <= nA; j++) { const a = (j / nA) * Math.PI, c = Math.cos(a), h = Math.sin(a); pos.push(_p.x + N.x * w * c, _p.y + N.y * w * c, dz + vis * h); _a.set(N.x * c * vis, N.y * c * vis, h * w).normalize(); nor.push(_a.x, _a.y, _a.z); uv.push(j / nA, t / SAR); }
    }
    for (let i = 0; i < n; i++) for (let j = 0; j < nA; j++) { const a = i * (nA + 1) + j, b = a + nA + 1; idx.push(a, b, a + 1, a + 1, b, b + 1); }
    return geom(pos, nor, idx, { uv });
  }
  const razmak = (t) => ((2 * (polmer(t) - ROB)) / NL); // razdalja med osmi miofibril
  const stisk = (t) => { let k = 1; for (const [cx, h] of jedra) { const u = Math.abs(t - cx) / (h * 1.55); if (u < 1) k = Math.min(k, 1 - 0.33 * Math.pow(1 - u * u, 1.2)); } return k; };
  const sirF = (t) => razmak(t) * 0.33 * stisk(t);
  const mfG = [], srG = [];
  for (const [k, s] of LEGE) for (const [a, b] of odseki(k, s, 0.0085)) mfG.push(vlakno(k, s, a, b, sirF, 0.0095, hi ? 6 : 3));
  const mfM = new THREE.Mesh(zdruzi(mfG), mat(0xffffff, { map: mfTex, roughness: 0.45, clearcoat: 0.5, sheen: 0.3 }));
  // sarkoplazemski retikulum: prikazan le okoli nekaj miofibril, da so druge vidne
  const SRL = [[1, LEGE[8][1], -0.585, 0.02], [0, LEGE[1][1], -0.3, 0.33], [1, LEGE[6][1], 0.2, 0.52]];
  for (const [k, s, a, b] of SRL) srG.push(vlakno(k, s, Math.ceil(a / SAR) * SAR, Math.floor(b / SAR) * SAR, (t) => sirF(t) * 1.2, 0.0128, hi ? 8 : 5));
  const srM = new THREE.Mesh(zdruzi(srG), mat(Bc.ger, { alphaMap: srTex, alphaTest: 0.5, roughness: 0.35, clearcoat: 0.7, side: THREE.DoubleSide }));
  telo.add(mfM, srM);

  // ---------- T-cevke: ob vsaki Z-liniji od sarkoleme navznoter ----------
  const tcG = [], tcPoti = [];
  for (const [k, smer] of [[0, -1], [1, 1], [0, 1], [1, -1]]) for (let i = Math.ceil((X0 + 0.04) / SAR); i * SAR < PR[k].t1 - 0.05; i++) {
    const t = i * SAR, notranja = (k ? -1 : 1) === smer;
    if (notranja && t < 0.3) continue; // v deblu ima vsak pramen le en zunanji rob
    if (odDiska(k, smer * 0.9, t) < 0.03 || odDiska(k, smer * 0.3, t) < 0.03) continue;
    let gl = notranja ? 0.5 : 1.1 + 0.5 * hash(i, k, 4);
    const pts = [], doDiska = (g) => { const T = []; for (let j = 0; j <= 10; j++) { sled(k, smer * (1 - (g * j) / 10), t, _p); T.push([_p.x, _p.y]); } return istaStran(k, T, 0.0085); };
    while (gl > 0.25 && !doDiska(gl)) gl -= 0.1; // ob vzdolžnem delu stopnice se cevka konča pred diskom
    if (gl <= 0.25) continue;
    sled(k, smer, t, _p, _n); naPloskev(fMreza, _p.addScaledVector(_n, smer * 0.01), -0.001, true, 4); pts.push(_p.clone().setZ(0.006));
    for (let j = 0; j <= 3; j++) pts.push(sled(k, smer * (0.97 - (gl * j) / 3), t, v3(0, 0, 0)).setZ(0.0112));
    tcPoti.push({ k, t, pts });
    tcG.push(new THREE.TubeGeometry(new THREE.CatmullRomCurve3(pts), hi ? 9 : 4, 0.0017, hi ? 5 : 3, false));
  }
  const tCev = new THREE.Mesh(zdruzi(tcG), mat(TC, { roughness: 0.3, clearcoat: 0.7 }));
  telo.add(tCev);

  // ---------- mitohondriji: v vrstah med miofibrilami in ob polih jeder ----------
  const mitKos = [];
  const obrisMit = (m) => { const c = Math.cos(m.a), s = Math.sin(m.a), T = [[m.p.x, m.p.y]]; for (let i = 0; i < 12; i++) { const a = (i / 12) * Math.PI * 2, u = (Math.cos(a) * 0.0082 + Math.sign(Math.round(Math.cos(a) * 9)) * 0.00675) * m.l, v = Math.sin(a) * 0.0082 * m.w; T.push([m.p.x + u * c - v * s, m.p.y + u * s + v * c]); } return T; };
  for (let k = 0; k < 2; k++) for (let i = 0; i <= NL; i++) {
    const s = -1 + (2 * i) / NL, rob = i === 0 || i === NL;
    for (let j = Math.ceil((X0 + 0.04) / SAR); (j + 1) * SAR < PR[k].t1 - 0.04; j++) {
      const t = (j + 0.5) * SAR;
      if ((k ? i === 0 : i === NL) && t < 0.08) { if (k) continue; } // sredinska vrsta debla šteje enkrat
      const ss = k === 0 && i === NL && t < 0.08 ? 1 : s * (rob ? 0.985 : 1);
      if (odDiska(k, ss, t) < 0.021) continue;
      sled(k, ss, t - 0.006, _a); sled(k, ss, t + 0.006, _b); sled(k, ss, t, _p);
      if (vJ(_p.x, _p.y, 0, 0.012) || fMreza(_p.x, _p.y, 0) > -0.015) continue;
      const sir = Math.min(1.25, (razmak(t) * stisk(t)) / 0.0365);
      const m = { p: v3(_p.x, _p.y, 0.001), a: Math.atan2(_b.y - _a.y, _b.x - _a.x) + (hash(j, i, k) - 0.5) * 0.16, l: 0.92 + 0.3 * hash(j, i, k + 5), w: sir * (0.88 + 0.22 * hash(j, k, i)) };
      for (let n = 0; n < 4 && !istaStran(k, obrisMit(m), 0.006); n++) m.l *= 0.82; // ob disku krajši
      if (istaStran(k, obrisMit(m), 0.006)) mitKos.push(m);
    }
  }
  for (const [cx, h] of jedra) for (const sg of [-1, 1]) for (let n = 0; n < 9; n++) { // sarkoplazma ob polih jedra
    const x = cx + sg * (h + 0.012 + rnd() * h * 0.42), u = Math.abs(x - cx) / (h * 1.55), ym = (RJ + 0.009) * Math.pow(Math.max(0, 1 - u * u), 1.2) - 0.008, y = (rnd() * 2 - 1) * ym;
    if (ym < 0.006 || x < X0 + 0.04 || vJ(x, y, 0, 0.012) || mitKos.some((m) => Math.hypot((m.p.x - x) * 0.6, m.p.y - y) < 0.0135)) continue;
    mitKos.push({ p: v3(x, y, 0.001), a: (rnd() - 0.5) * 0.9, l: 0.7 + rnd() * 0.3, w: 0.95 });
  }
  const mitM = new THREE.InstancedMesh(new THREE.CapsuleGeometry(0.0082, 0.0135, hi ? 3 : 1, hi ? 10 : 5), mat(Bc.mitohondrij, { roughness: 0.36 }), mitKos.length);
  mitKos.forEach((m, i) => {
    o.position.copy(m.p); o.rotation.set(0, 0, m.a - Math.PI / 2); o.scale.set(m.w, m.l, 1.1); o.updateMatrix(); mitM.setMatrixAt(i, o.matrix);
    const k = 0.84 + 0.26 * hash(m.p.x * 41, m.p.y * 37, 2); mitM.setColorAt(i, cc.setRGB(k, k * 0.96, k * 0.92));
  });
  telo.add(mitM);

  // ---------- glikogen: zrnca v sarkoplazmi med miofibrilami ----------
  const glT = [];
  for (let n = 0; glT.length < (hi ? 1500 : 450) && n < 20000; n++) {
    const k = rnd() < 0.5 ? 0 : 1, t = X0 + 0.03 + rnd() * (PR[k].L - 0.07), i = Math.floor(rnd() * (NL + 1)), s = -1 + (2 * i) / NL + (rnd() - 0.5) * 0.12;
    sled(k, s, t, _p);
    if (fMreza(_p.x, _p.y, 0) > -0.011 || vJ(_p.x, _p.y, 0, 0.004) || odDiska(k, s, t) < 0.012) continue;
    glT.push(v3(_p.x, _p.y, 0.0035 + rnd() * 0.003));
  }
  const glikogen = V.pike(glT, Bc.glikogen, 0.0045, 0.35, { lovi: true });
  telo.add(glikogen);

  // ---------- interkalarni disk na ploskvi reza in obroč na površini ----------
  const diskG = [], stiki = [], dezm = [];
  for (const dk of DISKI) {
    const na = (s, z = 0) => v3(dk.C.x, dk.C.y, z).addScaledVector(dk.e1, s).addScaledVector(dk.n, stopnica(s));
    const meja = (sg) => { let a = 0, b = 0.26; for (let i = 0; i < 22; i++) { const m = (a + b) / 2, p = na(m * sg); if (fMreza(p.x, p.y, 0) < 0) a = m; else b = m; } return a * sg; };
    const s0 = meja(-1), s1 = meja(1), nS = hi ? 150 : 64, pts = [];
    for (let i = 0; i <= nS; i++) pts.push(na(mesano(s0, s1, i / nS), 0.0035));
    // stopnice so strme: točke enakomerno po dolžini, da ima trak povsod enako debelino
    const kr = new THREE.CatmullRomCurve3(pts), T = kr.getSpacedPoints(nS);
    const trak = (w, vis, z) => {
      const pos = [], nor = [], idx = [], nA = hi ? 6 : 3;
      T.forEach((p, i) => { _a.subVectors(T[Math.min(nS, i + 1)], T[Math.max(0, i - 1)]).normalize(); const nx = -_a.y, ny = _a.x; for (let j = 0; j <= nA; j++) { const a = (j / nA) * Math.PI, c = Math.cos(a), h = Math.sin(a); pos.push(p.x + nx * w * c, p.y + ny * w * c, z + vis * h); _b.set(nx * c * vis, ny * c * vis, h * w).normalize(); nor.push(_b.x, _b.y, _b.z); } });
      for (let i = 0; i < nS; i++) for (let j = 0; j < nA; j++) { const a = i * (nA + 1) + j, b = a + nA + 1; idx.push(a, b, a + 1, a + 1, b, b + 1); }
      return geom(pos, nor, idx, { uv: new Array((pos.length / 3) * 2).fill(0) });
    };
    diskG.push(trak(0.0062, 0.0115, 0));
    // obroč okoli celice: iz ravnine reza v globino in naprej na sprednjo stran
    const ob = [], nO = hi ? 170 : 72;
    for (let i = 0; i < nO; i++) { const a = (i / nO) * Math.PI * 2, c = Math.cos(a), h = Math.sin(a); let l = 0, m = 0.28; for (let j = 0; j < 18; j++) { const r = (l + m) / 2, p = na(c * r); if (fMreza(p.x, p.y, h * r) < 0) l = r; else m = r; } ob.push(na(c * l, h * l)); }
    dk.obroc = ob;
    // presledkovni stiki na vzdolžnih, dezmosomi na prečnih delih stopnic
    for (let j = -4; j <= 4; j++) {
      const sS = j * KOR, sD = (j + 0.5) * KOR;
      if (sS > s0 + 0.012 && sS < s1 - 0.012) for (const f of [-0.62, 0, 0.62]) stiki.push({ p: na(sS, 0.0118).addScaledVector(dk.n, SAR * f), a: Math.atan2(dk.n.y, dk.n.x) });
      for (const f of [-0.42, 0.42]) { const x = sD + f * KOR * 0.62; if (x > s0 + 0.01 && x < s1 - 0.01) dezm.push({ p: na(x, 0.0075), a: Math.atan2(dk.n.y, dk.n.x) }); }
    }
  }
  const obrG = (od, doK) => DISKI.map((dk) => { const n = dk.obroc.length, T = []; for (let i = od * n; i <= doK * n; i++) T.push(dk.obroc[((i % n) + n) % n]); return new THREE.TubeGeometry(new THREE.CatmullRomCurve3(T), T.length * 2, 0.0065, q(6), false); });
  const dMat = mat(DISK, { roughness: 0.3, clearcoat: 0.9 });
  const diski = new THREE.Mesh(zdruzi(diskG), dMat), obroci = new THREE.Mesh(zdruzi(obrG(0.5, 1)), dMat), obrociPok = new THREE.Mesh(zdruzi(obrG(0, 0.5)), dMat);
  const primerki = (g, m, sez) => { const im = new THREE.InstancedMesh(g, m, sez.length); sez.forEach((x, i) => { o.position.copy(x.p); o.rotation.set(0, 0, x.a); o.scale.setScalar(1); o.updateMatrix(); im.setMatrixAt(i, o.matrix); }); return im; };
  const stikM = primerki(new THREE.CapsuleGeometry(0.0036, 0.011, 2, q(8)).rotateZ(Math.PI / 2), mat(STIK, { roughness: 0.25, clearcoat: 1, emissive: new THREE.Color(STIK).multiplyScalar(0.25) }), stiki);
  const dezM = primerki(new THREE.CylinderGeometry(0.0046, 0.0046, 0.017, q(12)).rotateZ(Math.PI / 2), mat(DEZ, { roughness: 0.35, clearcoat: 0.8 }), dezm);
  telo.add(diski, obroci, obrociPok, stikM, dezM);

  // ---------- lega kapilar in celih sosednjih celic: kapilara leži v reži med njima in se obeh le dotika ----------
  const RK = 0.058, REZA = 0.005; // zunanji polmer kapilare (premer 7 µm) in reža za vezivo
  const KAPS = [
    [[-0.95, 0.258], [-0.6, 0.26], [-0.25, 0.262], [0.02, 0.29], [0.2, 0.42], [0.36, 0.62], [0.46, 0.84]],
    [[-0.95, -0.262], [-0.55, -0.262], [-0.15, -0.27], [0.15, -0.325], [0.45, -0.405], [0.75, -0.45], [0.92, -0.47]],
  ].map((T) => ({ R: RK, kr: new THREE.CatmullRomCurve3(T.map(([x, y]) => naPloskev(fMreza, v3(x, y, 0), RK * 1.05 + REZA, true, 6))) }));
  const obKapilari = (T, R, m) => { // os sosednje celice odmakne od osi kapilare
    const K = KAPS[m].kr.getPoints(120), d0 = R * 1.05 + RK * 1.05 + REZA;
    return T.map(([x, y]) => { const c = v3(x, y, 0); for (let i = 0; i < 6; i++) { const b = K.reduce((a, e) => (e.distanceTo(c) < a.distanceTo(c) ? e : a)); c.sub(b).setLength(d0).add(b); } return c; });
  };

  // ---------- celi sosednji celici nad in pod prerezano vrsto ----------
  const CELE = [
    { T: [[-0.93, 0.46], [-0.6, 0.475], [-0.3, 0.485], [-0.02, 0.53], [0.16, 0.66], [0.28, 0.88]], R: 0.15, d: [0.56] },
    { T: [[-0.84, -0.475], [-0.5, -0.485], [-0.1, -0.505], [0.3, -0.565], [0.62, -0.64]], R: 0.155, d: [0.33] },
  ];
  const celG = [], celKap = [];
  for (const [m, c] of CELE.entries()) {
    const kr = new THREE.CatmullRomCurve3(obKapilari(c.T, c.R, m)), L = kr.getLength(), nS = hi ? 60 : 26, nR = hi ? 36 : 18, pos = [], nor = [], uv = [], idx = [];
    c.kr = kr; c.L = L;
    const na = (u, a, out) => { kr.getPointAt(Math.min(1, Math.max(0, u)), _a); const t = kr.getTangentAt(Math.min(1, Math.max(0, u)), _b), r = c.R * (1 + 0.05 * fbm(u * 6 + c.R * 90, Math.cos(a) * 1.4, Math.sin(a) * 1.4)); return out.set(_a.x - t.y * Math.cos(a) * r, _a.y + t.x * Math.cos(a) * r, Math.sin(a) * r); };
    c.na = na;
    for (let i = 0; i <= nS; i++) for (let j = 0; j <= nR; j++) {
      const u = i / nS, a = (j / nR) * Math.PI * 2, p = na(u, a, v3(0, 0, 0)), d1 = na(u + 0.004, a, v3(0, 0, 0)).sub(na(u - 0.004, a, v3(0, 0, 0))), d2 = na(u, a + 0.02, v3(0, 0, 0)).sub(na(u, a - 0.02, v3(0, 0, 0)));
      const n = d2.cross(d1).normalize(); if (n.dot(v3(0, 0, 0).subVectors(p, kr.getPointAt(u))) < 0) n.negate();
      pos.push(p.x, p.y, p.z); nor.push(n.x, n.y, n.z); uv.push((j / nR) * 4, (u * L) / SAR);
    }
    for (let i = 0; i < nS; i++) for (let j = 0; j < nR; j++) { const a = i * (nR + 1) + j, b = a + nR + 1; idx.push(a, b, a + 1, a + 1, b, b + 1); }
    celG.push(geom(pos, nor, idx, { uv }));
    for (const u of [0, 1]) { // prečno prerezana konca
      const po = [], no = [], u2 = [], ix = [], t = kr.getTangentAt(u).multiplyScalar(u ? 1 : -1), s = kr.getPointAt(u);
      po.push(s.x, s.y, 0); no.push(t.x, t.y, 0); u2.push(0.5, 0.5);
      for (let j = 0; j <= nR; j++) { const a = (j / nR) * Math.PI * 2, p = na(u, a, v3(0, 0, 0)); po.push(p.x, p.y, p.z); no.push(t.x, t.y, 0); u2.push(0.5 + Math.cos(a) * 0.5, 0.5 + Math.sin(a) * 0.5); if (j) { ix.push(0, j, j + 1); } }
      celKap.push(geom(po, no, ix, { uv: u2 }));
    }
    for (const u of c.d) { const T = []; for (let j = 0; j < 120; j++) { const a = (j / 120) * Math.PI * 2, du = stopnica(Math.cos(a) * c.R) / L; T.push(na(u + du, a, v3(0, 0, 0))); } diskG.push(new THREE.TubeGeometry(new THREE.CatmullRomCurve3(T, true), hi ? 170 : 80, 0.0065, q(6), true)); }
  }
  const obrociCelih = new THREE.Mesh(zdruzi(diskG.slice(DISKI.length)), dMat);
  const celeM = new THREE.Mesh(zdruzi(celG), sosMat);
  // prečna konca prerezanih sosed (polkrog za ploskvijo reza, spredaj pokrov)
  const polKap = (sp) => [[v3(X0 + 0.019, 0, 0), v3(-1, 0, 0), RD], [KON[0], v3(KN[0].y, -KN[0].x, 0), RV], [KON[1], v3(KN[1].y, -KN[1].x, 0), RV]].map(([c, n, r]) => {
    const e = v3(-n.y, n.x, 0), nk = q(28), pos = [c.x + n.x * 0.001, c.y + n.y * 0.001, 0], nor = [n.x, n.y, 0], uv = [0.5, 0.5], idx = [];
    for (let j = 0; j <= nk; j++) { const a = (j / nk) * Math.PI * (sp ? 1 : -1), k = Math.cos(a), h = Math.sin(a); let l = 0, m = r * 1.4; for (let i = 0; i < 16; i++) { const x = (l + m) / 2; if (fMreza(c.x + e.x * k * x - n.x * 0.004, c.y + e.y * k * x - n.y * 0.004, h * x) < 0) l = x; else m = x; } pos.push(c.x + e.x * k * l + n.x * 0.001, c.y + e.y * k * l + n.y * 0.001, h * l); nor.push(n.x, n.y, 0); uv.push(0.5 + k * 0.5, 0.5 + h * 0.5); if (j) { idx.push(0, j, j + 1); } }
    return geom(pos, nor, idx, { uv });
  });
  const kapMat = mat(0xffffff, { map: pikeTex, roughness: 0.7, clearcoat: 0.15, side: THREE.DoubleSide });
  const sosKonci = new THREE.Mesh(zdruzi([...celKap, ...polKap(false)]), kapMat), kapPokrov = new THREE.Mesh(zdruzi(polKap(true)), kapMat);
  telo.add(obrociCelih, celeM, sosKonci, kapPokrov);

  // ---------- kapilari med celicami, prerezani po dolžini, z rdečimi krvničkami drugo za drugo ----------
  const kapZ = [], kapN = [], kapR = [], kapS = [], endJ = [], eri = [];
  KAPS.forEach((c, m) => {
    const kr = c.kr, L = kr.getLength(), n = hi ? 70 : 30, nA = hi ? 12 : 7;
    const pol = (u) => c.R * (1 + 0.04 * sum(u * 9 + m * 7, 1, 2));
    const zleb = (kf, a0, a1, noter) => { const pos = [], nor = [], idx = []; for (let i = 0; i <= n; i++) { const u = i / n, p = kr.getPointAt(u), t = kr.getTangentAt(u), r = pol(u) * kf; for (let j = 0; j <= nA; j++) { const a = mesano(a0, a1, j / nA), k = Math.cos(a), h = Math.sin(a), g = noter ? -1 : 1; pos.push(p.x - t.y * k * r, p.y + t.x * k * r, h * r); nor.push(-t.y * k * g, t.x * k * g, h * g); } } for (let i = 0; i < n; i++) for (let j = 0; j < nA; j++) { const a = i * (nA + 1) + j, b = a + nA + 1; idx.push(a, b, a + 1, a + 1, b, b + 1); } return geom(pos, nor, idx, { uv: new Array((pos.length / 3) * 2).fill(0) }); };
    kapZ.push(zleb(1, Math.PI, Math.PI * 2, false)); kapN.push(zleb(0.91, Math.PI, Math.PI * 2, true)); kapS.push(zleb(1, 0, Math.PI, false));
    for (const sg of [-1, 1]) { const pos = [], nor = [], idx = []; for (let i = 0; i <= n; i++) { const u = i / n, p = kr.getPointAt(u), t = kr.getTangentAt(u), r = pol(u); for (const k of [1, 0.91]) { pos.push(p.x - t.y * sg * r * k, p.y + t.x * sg * r * k, 0.0008); nor.push(0, 0, 1); } } for (let i = 0; i < n; i++) { const a = i * 2; idx.push(a, a + 2, a + 1, a + 1, a + 2, a + 3); } kapR.push(geom(pos, nor, idx, { uv: new Array((pos.length / 3) * 2).fill(0) })); }
    for (const [u, sg] of m ? [[0.2, -1], [0.58, 1], [0.87, -1]] : [[0.12, 1], [0.44, -1], [0.79, 1]]) { const p = kr.getPointAt(u), t = kr.getTangentAt(u); endJ.push({ p: v3(p.x - t.y * sg * c.R * 0.9, p.y + t.x * sg * c.R * 0.9, 0), a: Math.atan2(t.y, t.x) }); }
    for (let d = 0.05; d < L - 0.05; d += 0.09 + 0.05 * rnd()) { const p = kr.getPointAt(d / L), t = kr.getTangentAt(d / L); eri.push({ p: v3(p.x, p.y, -0.004), a: Math.atan2(t.y, t.x) + (rnd() - 0.5) * 0.5, r: 0.046 }); }
  });
  const kapZid = new THREE.Mesh(zdruzi(kapZ), mat(KAP, { roughness: 0.45, clearcoat: 0.6 })), kapNot = new THREE.Mesh(zdruzi(kapN), mat(0xb8505c, { roughness: 0.5, clearcoat: 0.5 }));
  const kapRob = new THREE.Mesh(zdruzi(kapR), mat(0xffd3d6, { roughness: 0.5 })), kapPok = new THREE.Mesh(zdruzi(kapS), kapZid.material);
  const endM = primerki(new THREE.SphereGeometry(1, q(18), q(12)).scale(0.05, 0.0125, 0.03), mat(Bc.jedro, { roughness: 0.35 }), endJ);
  // eritrocit: vbokla ploščica, v kapilari rahlo upognjena
  const eG = new THREE.LatheGeometry([[0, -0.32], [0.3, -0.36], [0.6, -0.52], [0.84, -0.5], [0.97, -0.28], [1, 0], [0.97, 0.28], [0.84, 0.5], [0.6, 0.52], [0.3, 0.36], [0, 0.32]].map(([r, y]) => new THREE.Vector2(Math.max(1e-4, r), y * 0.62)), hi ? 28 : 12);
  { const p = eG.attributes.position; for (let i = 0; i < p.count; i++) p.setY(i, p.getY(i) + 0.32 * p.getX(i) * p.getX(i)); eG.computeVertexNormals(); }
  { const n = eG.attributes.normal, nT = eG.parameters.points.length, z = n.count - nT, a = new THREE.Vector3(), b = new THREE.Vector3(); for (let i = 0; i < nT; i++) { a.fromBufferAttribute(n, i).add(b.fromBufferAttribute(n, z + i)).normalize(); n.setXYZ(i, a.x, a.y, a.z); n.setXYZ(z + i, a.x, a.y, a.z); } } // brez vidnega šiva
  const eriM = new THREE.InstancedMesh(eG, mat(ERI, { roughness: 0.3, clearcoat: 0.8 }), eri.length);
  eri.forEach((e, i) => { o.position.copy(e.p); o.rotation.set(0, 0, e.a - Math.PI / 2); o.scale.setScalar(e.r); o.updateMatrix(); eriM.setMatrixAt(i, o.matrix); });
  telo.add(kapZid, kapNot, kapRob, kapPok, endM, eriM);

  // ---------- endomizij: tanka kolagenska vlakna med celicami in kapilarama ----------
  const vez = [];
  for (let i = 0; i < (hi ? 120 : 40); i++) {
    const c = CELE[i % 2], u = 0.03 + rnd() * 0.9, a0 = (i % 2 ? 1 : -1) > 0 ? 0 : Math.PI, a = a0 + (rnd() - 0.5) * 2.2, pts = [];
    const du = (0.05 + rnd() * 0.12) * (rnd() < 0.5 ? -1 : 1), da = (rnd() - 0.5) * 1.6;
    for (let j = 0; j < 5; j++) { const p = c.na(Math.min(1, Math.max(0, u + (du * j) / 4)), a + (da * j) / 4, v3(0, 0, 0)), s = c.kr.getPointAt(Math.min(1, Math.max(0, u + (du * j) / 4))); p.sub(s).multiplyScalar(1.02 + 0.03 * rnd()).add(s); pts.push(p); }
    vez.push(new THREE.CatmullRomCurve3(pts));
  }
  const vezM = V.vlakna(vez, () => 0.0012 + rnd() * 0.0014, VEZ, { seg: hi ? 14 : 6, rad: hi ? 4 : 3, sij: 0.12 });
  telo.add(vezM);

  // beljakovine v sarkolemi
  const nadS = (t) => ({ p: t.p.addScaledVector(t.n, 0.001), n: t.n });
  const beljS = V.beljakovine(V.posej(memZadaj, hi ? 420 : 90, (p) => p.z < -0.02).map(nadS), Bc.beljakovine, 0.0042, { visina: 1.4 });
  telo.add(beljS);

  // ---------- deli ----------
  const ob = (k, s, t, z = 0.01) => { sled(k, s, t, _p); return [_p.x, _p.y, z]; };
  del("sarkolema", "Sarkolema", "Celična membrana srčne mišične celice (v prerezu dvosloj, debelina povečana); skozi njo vstopajo kalcijevi ioni, ki sprožijo vsako krčenje.", "#b8424f", [memZadaj, memPokrov, memRob, beljS], naPloskev(fMreza, v3(-0.3, -0.2, 0), -0.004, true, 4).setZ(0.0012).toArray());
  del("sarkoplazma", "Sarkoplazma", "Citoplazma celice z glikogenom in mioglobinom; zapolnjuje prostor med miofibrilami in ob polih jeder.", "#5b4bb0", [prerez], [jedra[1][0] + jedra[1][1] + 0.014, 0, 0.001]);
  del("jedro", "Jedro", "Eno ali dve jedri ležita v sredini celice (pri skeletni mišici so ob robu); celice srca se po rojstvu skoraj ne delijo več.", Bc.jedro, [jedroM, jedroRob], [jedra[0][0], RJ * 0.97, 0.0025]);
  del("nukleoplazma", "Nukleoplazma", "Notranjost jedra z dednim zapisom (DNK).", "#a565f0", [nukM, nitM], [jedra[1][0] - 0.03, 0, -0.04]);
  del("miofibrile", "Miofibrile", "Niti iz zaporedja sarkomer s temnimi in svetlimi pasovi; zato je celica prečno progasta kot skeletna mišica.", "#c2306e", [mfM], ob(0, LEGE[2][1], 0.44));
  del("sarkoplazemski-retikulum", "Sarkoplazemski retikulum", "Mreža cevk okoli miofibril, ki hrani kalcijeve ione; ob vsakem utripu jih sprosti in sproži krčenje, nato jih načrpa nazaj. Narisan je le okoli nekaj miofibril.", Bc.ger, [srM], ob(1, LEGE[8][1], -0.3, 0.0128));
  del("t-cevke", "T-cevke (prečne cevke)", "Vdolbine sarkoleme ob Z-linijah, ki električni signal hitro prenesejo v notranjost celice do sarkoplazemskega retikuluma.", TC, [tCev], ob(0, -0.7, -8 * SAR, 0.0135));
  del("glikogen", "Glikogen", "Zrnca shranjenega sladkorja med miofibrilami; srce ga porabi, ko mu za trenutek zmanjka kisika ali glukoze iz krvi.", Bc.glikogen, [glikogen], glT[0].toArray());
  del("mitohondriji", "Mitohondriji", "Zavzemajo okoli tretjino celice, ker srce dela vse življenje brez počitka in potrebuje veliko ATP.", Bc.mitohondrij, [mitM], mitKos.reduce((a, b) => (b.p.distanceTo(v3(0.2, -0.08, 0)) < a.p.distanceTo(v3(0.2, -0.08, 0)) ? b : a)).p.clone().setZ(0.01).toArray());
  del("presledkovni-stiki", "Presledkovni stiki", "Kanalčki v interkalarnem disku, skozi katere ioni neposredno prehajajo v sosednjo celico; zato se električni signal takoj razširi naprej.", STIK, [stikM], stiki[Math.floor(stiki.length * 0.2)].p.toArray());
  del("dezmosomi", "Dezmosomi", "Gumbasti stiki v interkalarnem disku, ki sosednji celici trdno spnejo, da se pri močnem krčenju ne razmakneta.", DEZ, [dezM], dezm[2].p.clone().setZ(0.0135).toArray());
  del("interkalarni-disk", "Interkalarni disk", "Stopničasta meja med sosednjima celicama. Dezmosomi in fascia adherens (pritrdišče aktinskih vlaken) celici trdno spnejo, skozi presledkovne stike pa teče električni signal, zato se mreža celic krči kot celota.", DISK, [diski, obroci, obrociPok, obrociCelih], dkA.obroc[0].clone().setZ(0.006).toArray());
  del("sosednje-celice", "Sosednje celice", "Srčne mišične celice so razvejane in povezane v mrežo; ko se vzburi ena, se signal razširi na vse.", SOS, [sosZadaj, sosPokrov, sosRob, sosKonci, kapPokrov, celeM], CELE[0].na(0.35, Math.PI / 2, v3(0, 0, 0)).toArray());
  del("kapilara", "Kapilara", "Najtanjša žila s steno iz ene plasti celic endotelija. Vsaka srčna mišična celica ima ob sebi približno eno kapilaro, zato kisik do mitohondrijev potuje le nekaj mikrometrov.", KAP, [kapZid, kapNot, kapRob, kapPok, endM], KAPS[1].kr.getPointAt(0.2).add(v3(0, -RK * 0.95, 0.001)).toArray());
  del("eritrociti", "Rdeče krvničke", "Skozi kapilaro potujejo druga za drugo in oddajajo kisik, ki ga srčna mišica porablja brez prestanka.", ERI, [eriM], eri[Math.floor(eri.length * 0.7)].p.clone().setZ(0.02).toArray());
  del("endomizij", "Endomizij", "Tanka plast veziva s kolagenskimi vlakni, ki ovija vsako celico, jo povezuje s kapilarami in prenaša silo krčenja.", VEZ, [vezM], vez[3].getPoint(0.5).toArray());

  deli.forEach((d) => { d.tocka = d.tocka.map((x, i) => Math.round((x * MER + KOS.getComponent(i)) * 1000) / 1000); });

  // ---------- nadzor in utrip ----------
  let utrip = true;
  const SAMO_CELA = [memPokrov, sosPokrov, obrociPok, kapPokrov, kapPok], SAMO_PREREZ = [memRob, sosRob, prerez, beljS, mfM, srM, tCev, mitM, glikogen, diski, stikM, dezM, jedroRob, nukM, nitM, jedroM, kapNot, kapRob, eriM];
  const pokazi = (cela) => { SAMO_CELA.forEach((m) => { m.visible = cela; }); SAMO_PREREZ.forEach((m) => { m.visible = !cela; }); };
  pokazi(false);
  const nadzor = [
    { tip: "izbira", id: "prikaz", oznaka: "Prikaz", moznosti: [["prerez", "Prerez"], ["cela", "Cela celica"]], vrednost: "prerez", ob: (v) => pokazi(v === "cela") },
    { tip: "stikalo", id: "utrip", oznaka: "Utripanje", vrednost: true, ob: (v) => { utrip = !!v; if (!utrip) telo.scale.set(1, 1, 1); } },
  ];
  const z = ctx.zacetek || {};
  for (const n of nadzor) if (n.ob && z[n.id] !== undefined) { n.vrednost = z[n.id]; n.ob(z[n.id]); }

  // rahle razlike v svetlosti med ponovljenimi deli
  group.traverse((m) => {
    if (!m.isInstancedMesh || m.instanceColor) return;
    for (let i = 0; i < m.instanceMatrix.count; i++) { const k = 0.88 + 0.2 * hash(i * 1.37, m.instanceMatrix.count * 0.11, 7); m.setColorAt(i, cc.setRGB(k, k, k)); }
  });

  V.poliraj(group, deli, {
    sarkolema: { tex: "fino", rf: 90, k: 0.7 },
    sarkoplazma: { tex: "fino", rf: 120, k: 1.1, b: 0.24, lisa: 0.2, f: 10 },
    jedro: { tex: "zrna", rf: 200, k: 1, lisa: 0.1, f: 20 },
    nukleoplazma: { tex: "fino", rf: 240, k: 0.9, lisa: 0.15, f: 20 },
    miofibrile: { tex: "vlakna", rf: 260, k: 0.5, ton: 0.3 },
    "sarkoplazemski-retikulum": { tex: "fino", rf: 300, k: 0.6 },
    mitohondriji: { tex: "gube", rf: 400, k: 0.8 },
    "interkalarni-disk": { tex: "fino", rf: 200, k: 0.5 },
    "presledkovni-stiki": { tex: null },
    "sosednje-celice": { tex: "fino", rf: 90, k: 0.7 },
    kapilara: { tex: "zrna", rf: 70, k: 0.6 }, eritrociti: { tex: null }, endomizij: { tex: null },
  });
  // stikalo »Barve kot v učbeniku« (po poliranju, da shrani končne barve)
  nadzor.push(V.barveUcbenika(deli, {
    sarkolema: "#e8809a", sarkoplazma: "#f5d6b8", miofibrile: "#e07a8a", "sarkoplazemski-retikulum": "#35c4b0", "t-cevke": "#f8de72",
    glikogen: "#f2ecd6", "interkalarni-disk": "#5e40bd", "presledkovni-stiki": "#35c4dc", dezmosomi: "#2f1e80", "sosednje-celice": "#e8a0b4",
    kapilara: "#f0b0b0", eritrociti: "#d03a3a", endomizij: "#efe3cc",
  }));

  group.userData.preizkus = { eri, tcPoti, obrisMit, SAR, RD, RV, PR, sled, LEGE, fMreza, stran, DISKI, stiki, dezm, mitKos, jedra, RJ, KAPS, CELE, KON };

  return {
    group,
    // seznam delov kaže le dele, ki so v trenutnem prikazu vidni
    get deli() { return deli.filter((d) => d.meshes.some((m) => m.visible)); },
    nadzor,
    oder: "celica",
    pogled: [-0.16, 0.2, 0.965],
    korak(t) {
      if (!gib || !utrip) return;
      const f = Math.pow(Math.max(0, Math.sin(t * Math.PI * 2 * 1.1)), 3), s = 1 - 0.05 * f, g = 1 / Math.sqrt(s);
      telo.scale.set(s, g, g);
    },
    dispose() {
      group.traverse((x) => { x.geometry?.dispose(); if (x.isInstancedMesh) x.dispose(); });
      odpad.forEach((m) => m.dispose());
    },
  };
}
