// Prikaz »Miofibrila«: nekaj miofibril tik pod sarkolemo, tri sarkomere dolgih. Okoli njih mreža sarkoplazemskega retikuluma s
// končnimi cisternami, med njima T-cevka (triada) na vsaki meji pasov A in I, torej dve na sarkomero. Mere v µm, os miofibril = x.
import { L0, POLA, BARVE_M as C } from "./skeletno-orodja.js";

export function prikazTriada(THREE, V, T, { hi, B, krc }) {
  const { v3, q, nakljucje, hash, sum, mesano, mat, rezMat, ploskev, cev, krivulja, zdruzi, barvno, primerki, mnogokotniki, tekstura, pasPri, copic, mitoRez, hex } = T;
  const G = new THREE.Group(), rnd = nakljucje(97), krci = [], PI = Math.PI, W1 = v3(0, 0, 0), XM = 1.5 * L0; // Z-linije pri ±0,5 in ±1,5 L0
  const SRED = [-L0, 0, L0]; // sredine sarkomer

  // ---------- miofibrile: 1,2 µm debele, stopničasto odprte proti gledalcu ----------
  const RAZ = 1.52, MREZA = [];
  for (let i = -5; i <= 5; i++) for (let j = -4; j <= 4; j++) MREZA.push([-0.65 + j * RAZ * 0.866, RAZ * (i + (Math.abs(j) % 2) / 2) - 0.75]);
  const VSE = mnogokotniki(MREZA, { razmak: RAZ, reza: 0.17 }), naj = (y, z) => VSE.reduce((a, b) => (Math.hypot(b.y - y, b.z - z) < Math.hypot(a.y - y, a.z - z) ? b : a));
  // [y, z, desni konec, od katere do katere sarkomere sega SR]
  const CEL = [[0.67, 0, L0 + 0.35, [0, 2]], [0.67, -1.5, XM - 0.75, [0, 3]], [-0.65, 0.77, XM - 0.75, [0, 3]], [-0.65, -0.75, XM - 0.75, [0, 3]], [-0.65, -2.27, XM - 0.75, [0, 3]], [-1.97, 1.5, XM - 0.75, null], [-1.97, 0, XM - 0.75, null], [-1.97, -1.5, XM - 0.75, null]]
    .map(([y, z, xE, sr]) => ({ ...naj(y, z), xE, sr }));
  const XL = -XM + 0.75, M = hi ? 28 : 14;
  const pTex = tekstura(16, 256, (u, v) => { const b = krc.B[pasPri(v * krc.L, krc.L)], k = 0.94 + 0.1 * hash(Math.floor(u * 16), 2, 4); return [b[0] * k, b[1] * k, b[2] * k]; });
  krci.push(() => pTex.userData.osvezi());
  const kTex = tekstura(128, 128, (u, v) => {
    const x = u * 8, y = (v * 7) / 0.875, j = Math.round(y), i = Math.round(x - (j % 2) * 0.5), dx = x - i - (j % 2) * 0.5, dy = (y - j) * 0.866, d = Math.hypot(dx, dy);
    if (d < 0.22) return hex(0xff7fb4);
    if (d > 0.46 && Math.abs(Math.sin(Math.atan2(dy, dx) * 3)) > 0.85) return hex(0x8fe6c6);
    return hex(0x8c2450);
  });
  const naC = (c, x, a, zam, p) => { const r = c.r(a, zam); return p.set(x, c.y + Math.cos(a) * r, c.z + Math.sin(a) * r); };
  const telo = CEL.map((c) => ploskev(1, M, (u, v, p) => naC(c, mesano(XL, c.xE, u), v * PI * 2, 0, p), { zanka: true, ven: (p) => W1.set(0, p.y - c.y, p.z - c.z), uv: (_u, v, p) => [v * 2, p.x / L0 + 0.5] }));
  const konci = CEL.flatMap((c) => [[XL, -1], [c.xE, 1]].map(([x, sg]) => ploskev(1, M, (u, v, p) => (u ? naC(c, x, v * PI * 2, 0, p) : p.set(x, c.y, c.z)), { zanka: true, ven: () => W1.set(sg, 0, 0), uv: (_u, _v, p) => [(p.y - c.y) * 0.8, (p.z - c.z) * 0.8] })));
  const mfM = new THREE.Mesh(zdruzi(telo), mat(0xffffff, { map: pTex, roughness: 0.45, clearcoat: 0.5, sheen: 0.3 })), koMat = mat(0xffffff, { map: kTex, roughness: 0.6, clearcoat: 0.3 });
  koMat.userData.rez = true;
  const koM = new THREE.Mesh(zdruzi(konci), koMat), [debM, tanM] = copic(CEL[0], CEL[0].xE, { raz: 0.19, rD: 0.036, rT: 0.017, dolz: 0.95 });
  G.add(mfM, koM, debM, tanM);

  // ---------- premik ob krčenju ----------
  // m = sredina sarkomere: deli ob pasu A ostanejo enako daleč od nje. Z = Z-linija: cevke v pasu I se skrajšajo.
  const oznaci = (g, m, vrsta) => { const n = g.attributes.position.count, A = new Float32Array(n * 2); for (let i = 0; i < n; i++) { A[i * 2] = m; A[i * 2 + 1] = vrsta; } g.userData.m = A; return g; };
  const POL_I = L0 / 2 - POLA, CIST = 0.2; // polovica pasu I; do sem od meje A–I sega triada
  const premakni = (x, m, vrsta, s) => (vrsta ? m + ((x - m) * ((L0 * s) / 2 - POLA - CIST)) / (POL_I - CIST) / s : m + (x - m) / s);
  function sestavi(geos, material) {
    const A = geos.flatMap((g) => Array.from(g.userData.m)), g = zdruzi(geos), p0 = g.attributes.position.array.slice();
    krci.push((s) => { const p = g.attributes.position; for (let i = 0; i < p.count; i++) p.setX(i, premakni(p0[i * 3], A[i * 2], A[i * 2 + 1], s)); p.needsUpdate = true; g.computeBoundingSphere(); g.boundingBox = null; });
    return new THREE.Mesh(g, material);
  }

  // ---------- sarkoplazemski retikulum in T-cevke ----------
  const obroc = (c, x, hx, hr, zam, valov, n = hi ? 40 : 16, m = hi ? 8 : 4) => ploskev(n, m, (u, v, p) => { const a = u * PI * 2, b = v * PI * 2, k = 1 + valov * Math.sin(a * 9 + x * 7); naC(c, x + hx * k * Math.sin(b), a, zam + hr * k * Math.cos(b), p); }, { zanka: true, ven: (p) => { const a = Math.atan2(p.z - c.z, p.y - c.y), r = Math.hypot(p.y - c.y, p.z - c.z) - c.r(a, zam); return W1.set(p.x - x, r * Math.cos(a), r * Math.sin(a)); } });
  // vzdolžna cevka po površini miofibrile: kot(x) se vije, sosednji cevki se stikata in delata mrežo z luknjami
  const cevka = (c, xa, xb, kotF, r, zam, n = hi ? 18 : 8, m = hi ? 5 : 3) => ploskev(n, m, (u, v, p) => { const x = mesano(xa, xb, u), a = kotF(x), b = v * PI * 2, rr = c.r(a, zam); naC(c, x, a + (r * Math.cos(b)) / rr, zam + r * Math.sin(b), p); }, { zanka: true, ven: (p) => { const a = kotF(p.x), rr = c.r(a, zam); return W1.set(0, p.y - c.y - Math.cos(a) * rr, p.z - c.z - Math.sin(a) * rr); } });
  const srG = [], ciG = [], tG = [], TRI = [], zam = 0.065, NC = hi ? 16 : 10;
  for (const c of CEL) {
    if (!c.sr) continue;
    for (let k = c.sr[0]; k <= Math.min(2, c.sr[1]); k++) {
      const m = SRED[k], zadnja = k === c.sr[1]; // od zadnje sarkomere le še triada, na kateri se mreža konča
      for (const s of zadnja ? [-1] : [-1, 1]) {
        const x0 = m + s * POLA; if (x0 > c.xE - 0.12 || x0 < XL + 0.12) continue;
        TRI.push({ x: x0, m, c });
        for (const [d, sirina] of [[-0.115, 0.068], [0.115, 0.068]]) ciG.push(oznaci(obroc(c, x0 + d, sirina, 0.06, zam + 0.012, 0.13), m, 0));
        tG.push(oznaci(obroc(c, x0, 0.03, 0.036, zam + 0.012, 0), m, 0));
      }
      if (zadnja) continue;
      const A = PI / NC, mreza = (x, j, f0, per) => ((j + 0.5) / NC) * PI * 2 + (j % 2 ? 1 : -1) * A * 0.86 * Math.cos(((x - f0) / per) * PI * 2) + 0.05 * Math.sin(x * 9 + j);
      for (let j = 0; j < NC; j++) srG.push(oznaci(cevka(c, Math.max(XL + 0.05, m - POLA + 0.14), m + POLA - 0.14, (x) => mreza(x, j, m, 0.56), 0.036, zam), m, 0));
      for (const d of [-0.055, 0.055]) srG.push(oznaci(obroc(c, m + d, 0.032, 0.03, zam, 0.1, hi ? 40 : 16, hi ? 5 : 3), m, 0)); // okence v sredini (fenestrirani obroč)
      const Z = m + L0 / 2;
      if (k + 1 < c.sr[1] || Z + POL_I < c.xE) for (let j = 0; j < NC; j++) srG.push(oznaci(cevka(c, Z - POL_I + CIST - 0.04, Z + POL_I - CIST + 0.04, (x) => mreza(x, j, Z, 0.44), 0.036, zam, hi ? 13 : 6), Z, 1));
    }
  }
  // sarkolema: ukrivljena plošča nad miofibrilami; T-cevke so njene vdolbine
  const SAR = { x0: XL - 0.1, x1: 1.72, z0: -2.75, z1: 0.62, y: 2.2, d: 0.1 }, yS = (x, z) => SAR.y - (z + 0.6) * (z + 0.6) * 0.075 + 0.02 * sum(x * 1.3, z * 1.3, 2);
  const ODP = [];
  for (const m of SRED) for (const s of [-1, 1]) for (const z of [-1.52, 0]) { const x = m + s * POLA; if (x > SAR.x0 + 0.2 && x < SAR.x1 - 0.1) ODP.push({ x, m, z: z - 0.02 * s }); }
  const lijG = [];
  for (const e of ODP) {
    const c = CEL[e.z < -1 ? 1 : 0], dno = c.y + c.r(0, zam + 0.03), y0 = yS(e.x, e.z);
    // lijak: ustje na sarkolemi, ožji del do obroča okoli miofibrile
    tG.push(oznaci(ploskev(hi ? 12 : 6, hi ? 12 : 6, (u, v, p) => { const y = mesano(y0 + 0.012, dno, u), b = v * PI * 2, r = 0.036 + 0.075 * Math.pow(1 - u, 5); p.set(e.x + r * Math.cos(b), y, e.z + r * Math.sin(b)); }, { zanka: true, ven: (p) => W1.set(p.x - e.x, 0, p.z - e.z) }), e.m, 0));
    lijG.push(oznaci(new THREE.TorusGeometry(0.105, 0.026, hi ? 8 : 4, hi ? 20 : 10).rotateX(PI / 2).translate(e.x, y0 + 0.012, e.z), e.m, 0));
    lijG.push(oznaci(ploskev(1, hi ? 16 : 8, (u, v, p) => p.set(e.x + u * 0.1 * Math.cos(v * PI * 2), y0 + 0.02, e.z + u * 0.1 * Math.sin(v * PI * 2)), { zanka: true, ven: () => W1.set(0, 1, 0) }), e.m, 0));
  }
  // povezave T-cevk v isti ravnini med sosednjimi miofibrilami: ena mreža po vsem vlaknu
  for (const t of TRI) for (const u of TRI) if (u.x === t.x && u.c.i > t.c.i && Math.hypot(u.c.y - t.c.y, u.c.z - t.c.z) < RAZ * 1.2) { const a = Math.atan2(u.c.z - t.c.z, u.c.y - t.c.y) + 0.12, p = naC(t.c, t.x, a, zam, v3(0, 0, 0)), r = naC(u.c, t.x, a + PI - 0.24, zam, v3(0, 0, 0)); tG.push(oznaci(cev(krivulja([p, p.clone().lerp(r, 0.5), r]), 2, 0.032, hi ? 6 : 4, { kape: false }), t.m, 0)); }
  const srMat = mat(B.ger, { roughness: 0.32 }), ciM = sestavi(ciG, mat(0x2f7fe0, { roughness: 0.3 })), srM = sestavi(srG, srMat), tM = sestavi(tG, mat(C.TC, { roughness: 0.3, emissive: new THREE.Color(0x2a2d38) }));
  G.add(srM, ciM, tM);
  const slMat = mat(C.SARKOLEMA, { roughness: 0.42 }), nX = hi ? 70 : 30, nZ = hi ? 34 : 14, sx = (u) => mesano(SAR.x0, SAR.x1, u), sz = (v) => mesano(SAR.z0, SAR.z1, v);
  const slM = new THREE.Mesh(zdruzi([0, 1].map((sp) => ploskev(nX, nZ, (u, v, p) => p.set(sx(u), yS(sx(u), sz(v)) - sp * SAR.d, sz(v)), { ven: () => W1.set(0, sp ? -1 : 1, 0) }))), slMat);
  const TRAK = [[0, 0.34, 0x8a3fc0], [0.34, 0.66, 0xffe6ea], [0.66, 1, 0x8a3fc0]], robG = [];
  for (const [d0, d1, b] of TRAK) {
    for (const [z, sg] of [[SAR.z1, 1], [SAR.z0, -1]]) robG.push(barvno(ploskev(nX, 1, (u, v, p) => p.set(sx(u), yS(sx(u), z) - SAR.d * (v ? d1 : d0), z), { ven: () => W1.set(0, 0, sg) }), b));
    for (const [x, sg] of [[SAR.x1, 1], [SAR.x0, -1]]) robG.push(barvno(ploskev(nZ, 1, (u, v, p) => p.set(x, yS(x, sz(u)) - SAR.d * (v ? d1 : d0), sz(u)), { ven: () => W1.set(sg, 0, 0) }), b));
  }
  const slR = new THREE.Mesh(zdruzi(robG), rezMat()), lijM = sestavi(lijG, mat(0x7a2f9a, { roughness: 0.4 }));
  const belj = []; for (let n = 0; belj.length < (hi ? 90 : 34) && n < 900; n++) { const x = mesano(SAR.x0 + 0.1, SAR.x1 - 0.1, rnd()), z = mesano(SAR.z0 + 0.1, SAR.z1 - 0.08, rnd()); if (ODP.every((e) => Math.hypot(e.x - x, e.z - z) > 0.26)) belj.push({ p: v3(x, yS(x, z) + 0.01, z), n: v3(0, 1, 0) }); }
  const beljM = V.beljakovine(belj, B.beljakovine, 0.045, { visina: 1.2 });
  G.add(slM, slR, lijM, beljM);

  // ---------- mitohondriji: v pasu I ob Z-liniji med miofibrilami, večji pod sarkolemo (prerezana) ----------
  const mit = [], stik = [];
  for (const a of CEL) for (const b of CEL) for (const c of CEL) if (a.i < b.i && b.i < c.i && [[a, b], [b, c], [a, c]].every(([p, r]) => Math.hypot(p.y - r.y, p.z - r.z) < RAZ * 1.15)) stik.push({ y: (a.y + b.y + c.y) / 3, z: (a.z + b.z + c.z) / 3 });
  for (const t of stik) for (const Z of [-L0 / 2, L0 / 2]) for (const s of [-1, 1]) mit.push({ x: Z + s * 0.3, ...t, r: 0.14, l: 0.26 });
  // v žlebih, ki gledajo proti gledalcu
  for (const [i, j] of [[0, 2], [2, 5], [5, 6]]) for (const Z of [-L0 / 2, L0 / 2]) for (const s of [-1, 1]) {
    const c = CEL[i], d = CEL[j], y = (c.y + d.y) / 2, z = (c.z + d.z) / 2, n = v3(0, d.z - c.z, -(d.y - c.y)).normalize(); if (n.z < 0 || (n.y < 0 && Math.abs(n.z) < 0.2)) n.negate();
    let k = 0; const pr = 0.17; for (; k < 1.2; k += 0.02) { const Y = y + n.y * k, Z2 = z + n.z * k; if ([c, d].every((e) => Math.hypot(Y - e.y, Z2 - e.z) - e.r(Math.atan2(Z2 - e.z, Y - e.y), e.sr ? 0.14 : 0.01) > pr)) break; }
    mit.push({ x: Z + s * 0.31, y: y + n.y * k, z: z + n.z * k, r: pr, l: 0.27 });
  }
  const mitM = primerki(new THREE.CapsuleGeometry(1, 1.4, hi ? 6 : 2, hi ? 16 : 7).rotateZ(PI / 2), mat(B.mitohondrij, { roughness: 0.36 }), mit.map((m) => ({ p: [m.x, m.y, m.z], s: [m.l / 1.7, m.r, m.r] })));
  const POD = [[v3(-2.05, 1.71, 0.52), 0.02, 0.62, 0.22], [v3(0.05, 1.71, 0.52), -0.03, 0.6, 0.21]].map(([p, a, l, w], i) => mitoRez(p, a, l, w, i));
  const podM = new THREE.Mesh(zdruzi(POD.map((p) => p[0])), mitM.material), podR = new THREE.Mesh(zdruzi(POD.map((p) => p[1])), rezMat());
  G.add(mitM, podM, podR);

  // ---------- glikogen in kalcijevi ioni ----------
  const glT = [];
  for (let n = 0; glT.length < (hi ? 420 : 160) && n < 9000; n++) { const c = CEL[Math.floor(rnd() * CEL.length)], a = rnd() * PI * 2, p = naC(c, mesano(XL, c.xE, rnd()), a, (c.sr ? 0.15 : 0.03) + rnd() * 0.05, v3(0, 0, 0)); if (CEL.every((e) => Math.hypot(p.y - e.y, p.z - e.z) > e.r(Math.atan2(p.z - e.z, p.y - e.y), e.sr ? 0.13 : 0.02)) && p.y < 1.6) glT.push(p); }
  const glM = V.pike(glT, B.glikogen, 0.0105, 0.35, { lovi: true, prag: 0.006 });
  G.add(glM);
  // ob dražljaju se skozi kanalčke končnih cistern sprostijo med filamente; na začetku so shranjeni v cisternah
  const ca = [];
  for (const t of TRI) for (let i = 0; i < (hi ? 34 : 14); i++) { const a = rnd() * PI * 2, d = rnd() < 0.5 ? -0.115 : 0.115; ca.push({ m: t.m, od: naC(t.c, t.x + d, a, zam, v3(0, 0, 0)), doK: naC(t.c, t.m + (rnd() * 2 - 1) * 0.72, a + (rnd() - 0.5) * 0.3, 0.14 + 0.06 * rnd(), v3(0, 0, 0)) }); }
  const caM = V.pike(ca.map((e) => e.od), "#eaff6a", 0.022, 0.3, { lovi: true, prag: 0.006 });
  caM.visible = false;
  krci.push((s) => { const f = Math.min(1, (1 - s) / 0.09), p = caM.geometry.attributes.position; caM.visible = f > 0.05; ca.forEach((e, i) => { W1.copy(e.od).lerp(e.doK, f); p.setXYZ(i, premakni(W1.x, e.m, 0, s), W1.y, W1.z); }); p.needsUpdate = true; caM.geometry.boundingSphere = null; });
  G.add(caM);
  const caT = ca.reduce((n, e, i) => (e.doK.z + e.od.z > ca[n].doK.z + ca[n].od.z ? i : n), 0);

  const tr = TRI.find((t) => t.c === CEL[2] && Math.abs(t.x - POLA) < 0.01), kot0 = 0.75, naT = (x, m, vr, z2) => () => { const p = naC(CEL[2], x, kot0, z2, v3(0, 0, 0)); p.x = premakni(x, m, vr, krc.s); return p; };
  return {
    G, krci,
    deli: {
      sarkolema: [[slM, slR, lijM, beljM], v3(-0.4, yS(-0.4, 0.1), 0.1)],
      miofibrile: [[mfM, koM], naC(CEL[5], 0.5, 0.9, 0, v3(0, 0, 0))],
      filamenti: [[debM, tanM], v3(CEL[0].xE + 0.35, CEL[0].y, CEL[0].z + 0.4)],
      "sarkoplazemski-retikulum": [[srM], naT(0.055, 0, 0, zam + 0.03)],
      "koncne-cisterne": [[ciM], naT(tr.x + 0.115, 0, 0, zam + 0.07)],
      "t-cevke": [[tM], naT(tr.x, 0, 0, zam + 0.045)],
      mitohondriji: [[mitM, podM, podR], v3(-2.05, 1.71, 0.54)],
      glikogen: [[glM], glT.reduce((a, b) => (b.z > a.z ? b : a))],
      "kalcijevi-ioni": [[caM], () => { const p = caM.geometry.attributes.position; return v3(p.getX(caT), p.getY(caT), p.getZ(caT)); }],
    },
    preizkus: { CEL, TRI, ca, mit, premakni, ciM, tM, srM, ODP, SAR, yS, zam },
  };
}
