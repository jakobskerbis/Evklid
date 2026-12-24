// Prikaz »Živčno-mišični stik«: en živčni končič, prerezan v ravnini z = 0. Končič leži v žlebu vlakna; sinaptična špranja je
// široka okoli 50 nm (tu dvakrat več), mešički merijo 50 nm, gube sarkoleme so globoke do 1 µm in pri človeku posebej
// izrazite. Receptorji za acetilholin so na grebenih gub, napetostni natrijevi kanalčki v globini. Mere v µm, vlakno teče vzdolž x.
import { L0, BARVE_M as C } from "./skeletno-orodja.js";

export const SPR = 0.1, MEM = 0.045; // narisana špranja in debelina membran (v resnici 0,05 in 0,008 µm)

export function prikazStik(THREE, V, T, { hi, B, krc }) {
  const { v3, q, nakljucje, hash, sum, mesano, gladko, mat, rezMat, ploskev, cev, krivulja, zdruzi, barvno, plosca, primerki, tekstura, pasPri, mitoRez } = T;
  const G = new THREE.Group(), rnd = nakljucje(53), PI = Math.PI, W1 = v3(0, 0, 0), XR = 4.15, ZB = 2.3, DNO = -4.3; // polovica odseka, globina, dno sarkoplazme
  const val = (x, y, z) => 0.13 * Math.sin(z * 1.7 + x * 0.6) * gladko(0, -0.5, z); // vse plasti se v globino vijejo enako, zato se ne sekajo
  const naV = (x, y, z, p) => p.set(x + val(x, y, z), y, z);

  // ---------- površina vlakna: žleb z gubami ----------
  const yT = (x) => { const a = Math.abs(x); return 0.72 - 1.5 * gladko(2.75, 1.25, a) + 0.05 * x * x * gladko(2.4, 0, a) + 0.03 * sum(x * 1.4, 1, 3); };
  const nT = (x) => { const d = (yT(x + 0.02) - yT(x - 0.02)) / 0.04, l = Math.hypot(d, 1); return [-d / l, 1 / l]; };
  const GUBE = [], RG = 0.37;
  for (let k = -5; k <= 5; k++) { const x = k * RG + 0.05 * (hash(k, 1, 1) - 0.5), [nx, ny] = nT(x); GUBE.push({ x, nx, ny, h: 0.86 * (1 - 0.055 * Math.abs(k)) * (0.8 + 0.35 * hash(k, 2, 5)), sv: 0.5 * (hash(k, 7, 3) - 0.5), w: 0.05 }); }
  const P = []; // obris sarkoleme: [x, y, vrsta]; vrsta 0 = gladko, 1 = greben, 2 = guba, 3 = dno gube
  {
    const pov = (a, b, n, v) => { for (let i = 0; i < n; i++) { const x = mesano(a, b, i / n); P.push([x, yT(x), v]); } };
    let x0 = -XR;
    for (const g of GUBE) {
      const nG = hi ? 8 : 5, os = (t) => { const d = g.h * t; return [g.x - g.nx * d + g.sv * d * d * 0.6, yT(g.x) - g.ny * d]; }, sir = (t) => g.w * (1 + 0.9 * t * t);
      const [lx, rx] = [g.x - g.w * 1.5, g.x + g.w * 1.5];
      pov(x0, lx, x0 === -XR ? q(20) : hi ? 5 : 3, x0 === -XR ? 0 : 1);
      for (let i = 0; i <= nG; i++) { const t = 0.04 + (0.96 * i) / nG, [a, b] = os(t); P.push([a - sir(t) * g.ny, b - sir(t) * g.nx * -1, i > nG - 2 ? 3 : i < 2 ? 1 : 2]); }
      const [cx, cy] = os(1), w = sir(1); for (let i = 1; i < (hi ? 5 : 3); i++) { const f = PI + (i / (hi ? 5 : 3)) * PI; P.push([cx + Math.cos(f) * w, cy + Math.sin(f) * w, 3]); }
      for (let i = nG; i >= 0; i--) { const t = 0.04 + (0.96 * i) / nG, [a, b] = os(t); P.push([a + sir(t) * g.ny, b + sir(t) * g.nx * -1, i > nG - 2 ? 3 : i < 2 ? 1 : 2]); }
      x0 = rx;
    }
    pov(x0, XR, q(20), 0); P.push([XR, yT(XR), 0]);
  }
  // normala obrisa (iz sarkoplazme ven)
  const NP = P.map((_, i) => { const a = P[Math.max(0, i - 1)], b = P[Math.min(P.length - 1, i + 1)], l = Math.hypot(b[0] - a[0], b[1] - a[1]) || 1; return [-(b[1] - a[1]) / l, (b[0] - a[0]) / l]; });
  const nP = P.length - 1, nZ = hi ? 16 : 6, zP = (v) => -ZB * v;
  const memG = ploskev(nP, nZ, (u, v, p) => { const i = Math.round(u * nP); naV(P[i][0], P[i][1], zP(v), p); }, {});
  { // normale gledajo iz sarkoplazme v špranjo
    const n = memG.attributes.normal, ix = memG.index.array; let s = 0; for (let i = 0; i <= nP; i++) s += n.getX(i * (nZ + 1)) * NP[i][0] + n.getY(i * (nZ + 1)) * NP[i][1];
    if (s < 0) { for (let i = 0; i < ix.length; i += 3) { const t = ix[i]; ix[i] = ix[i + 1]; ix[i + 1] = t; } for (let i = 0; i < n.count; i++) n.setXYZ(i, -n.getX(i), -n.getY(i), -n.getZ(i)); }
  }
  const slM = new THREE.Mesh(memG, mat(C.SARKOLEMA, { roughness: 0.42 }));
  const TRAK = [[0, 0.32, 0x8a3fc0], [0.32, 0.68, 0xffe6ea], [0.68, 1, 0x8a3fc0]];
  const rob = (obr, nor, d, z) => TRAK.map(([a, b, ba]) => barvno(ploskev(obr.length - 1, 1, (u, v, p) => { const i = Math.round(u * (obr.length - 1)), k = d * (v ? b : a); p.set(obr[i][0] - nor[i][0] * k, obr[i][1] - nor[i][1] * k, z); }, { ven: () => W1.set(0, 0, 1)}), ba));
  const slR = new THREE.Mesh(zdruzi(rob(P, NP, MEM, 0.004)), rezMat());
  G.add(slM, slR);

  // ---------- sarkoplazma: ploskev reza in zaprto telo ----------
  const SPOD = Array.from({ length: q(40) + 1 }, (_, i) => { const f = (i / q(40)) * PI, c = Math.cos(f); return [XR * Math.sign(c) * Math.pow(Math.abs(c), 0.32) * (1 - 0.03 * Math.sin(f)), mesano(0.1, DNO, Math.pow(Math.sin(f), 0.32)) + 0.05 * sum(c * 4, 3, 8)]; });
  const OBR = [...P.map(([x, y], i) => [x - NP[i][0] * MEM * 0.9, y - NP[i][1] * MEM * 0.9]), ...SPOD];
  const spMat = mat(0x7462b4, { roughness: 0.8, clearcoat: 0.1 });
  const spG = [plosca(OBR, [], (x, y) => [x, y, 0], [0, 0, 1])];
  const bok = [[XR, yT(XR)], ...SPOD, [-XR, yT(-XR)]];
  spG.push(ploskev(bok.length - 1, q(10), (u, v, p) => { const b = bok[Math.round(u * (bok.length - 1))]; naV(b[0], b[1], zP(v), p); }, { ven: (p) => W1.set(p.x, p.y + 1.2, 0) }));
  spG.push(plosca(OBR, [], (x, y) => naV(x, y, -ZB, v3(0, 0, 0)).toArray(), [0, 0, -1]));
  for (const g of spG) g.deleteAttribute("uv");
  const spM = new THREE.Mesh(zdruzi(spG), spMat);
  G.add(spM);

  // ---------- končič ----------
  const HB = 1.62, XB = 2.02, sred = [0, 0.35], OB = []; // vrh, polovica širine
  { const n = hi ? 46 : 24; for (let i = 0; i <= n; i++) { const x = mesano(-XB, XB, i / n), [nx, ny] = nT(x); OB.push([x + nx * SPR * 0.6, yT(x) + ny * SPR + 0.55 * Math.pow(Math.abs(x) / XB, 14)]); }
    const a = OB[OB.length - 1], m = hi ? 40 : 20; for (let i = 1; i < m; i++) { const f = (i / m) * PI, k = Math.pow(Math.sin(f), 0.8); OB.push([a[0] * Math.cos(f) * (1 + 0.05 * Math.sin(f * 2)), mesano(a[1], HB, k) + 0.04 * sum(f * 3, 2, 2)]); } }
  const nO = OB.length, NO = OB.map((_, i) => { const a = OB[(i + nO - 1) % nO], b = OB[(i + 1) % nO], l = Math.hypot(b[0] - a[0], b[1] - a[1]); return [(b[1] - a[1]) / l, -(b[0] - a[0]) / l]; });
  const zK = (u) => { const f = u * PI / 2; return [Math.cos(f), -1.95 * Math.sin(f)]; }; // zožitev v globino
  const naB = (i, u, k, p) => { const [s, z] = zK(u), b = OB[i % nO], n = NO[i % nO]; return naV((b[0] + n[0] * k) * mesano(s, 1, 0.12 * (1 - u)), sred[1] + (b[1] + n[1] * k - sred[1]) * (b[1] < sred[1] ? mesano(1, s, u * u * u) : s), z, p); };
  const boG = ploskev(q(18), nO, (u, v, p) => naB(Math.round(v * nO), u, 0, p), { zanka: true, ven: (p) => W1.set(p.x - sred[0], p.y - sred[1], 0) });
  const nmMat = mat(C.PLO, { roughness: 0.34 }), boM = new THREE.Mesh(boG, nmMat);
  const zaprt = [...OB, OB[0]], boR = new THREE.Mesh(zdruzi(rob(zaprt, [...NO, NO[0]], MEM, 0.004)), rezMat());
  const boF = new THREE.Mesh(plosca(OB, [], (x, y) => [x, y, 0], [0, 0, 1]), mat(0xc87f2e, { roughness: 0.85, clearcoat: 0.08 }));
  // akson priteče od zgoraj za ravnino reza
  const akK = krivulja([[-0.55, 0.95, -0.75], [-1.15, 1.75, -0.85], [-2.15, 2.45, -0.95], [-3.35, 2.85, -1.0]]), akM = new THREE.Mesh(cev(akK, q(36), (t) => 0.62 - 0.14 * gladko(0, 0.5, t), q(26), { kape: false }), nmMat);
  const akE = (() => { const p = akK.getPointAt(1), t = akK.getTangentAt(1), e = v3(0, 0, 1).cross(t).normalize(), f = t.clone().cross(e), nas = (a, r, d) => p.clone().addScaledVector(e, Math.cos(a) * r).addScaledVector(f, Math.sin(a) * r).addScaledVector(t, d); const g = [barvno(ploskev(1, q(26), (u, v, w) => w.copy(nas(v * PI * 2, u * 0.48, 0)), { zanka: true, ven: () => t }), 0xc87f2e)]; for (let i = 0; i < 9; i++) { const a = i * 2.4, r = 0.13 * Math.sqrt(i); g.push(barvno(ploskev(1, 8, (u, v, w) => w.copy(nas(a, r, 0.006)).addScaledVector(e, Math.cos(v * PI * 2) * u * 0.035).addScaledVector(f, Math.sin(v * PI * 2) * u * 0.035), { zanka: true, ven: () => t }), 0xffe39a)); } return new THREE.Mesh(zdruzi(g), rezMat()); })();
  G.add(boM, boR, boF, akM, akE);

  // aktivna mesta: gostejša membrana nasproti ustij gub, ob njih mešički
  const AZ = GUBE.filter((g) => Math.abs(g.x) < 1.75).map((g) => { const [nx, ny] = nT(g.x); return { x: g.x + nx * (SPR + MEM), y: yT(g.x) + ny * (SPR + MEM), nx, ny }; });
  const azM = primerki(new THREE.CapsuleGeometry(0.026, 0.12, 3, q(10)).rotateZ(PI / 2), mat(0x7a2410, { roughness: 0.4 }), AZ.map((a) => ({ p: [a.x + a.nx * 0.012, a.y + a.ny * 0.012, 0.004], r: [0, 0, Math.atan2(-a.nx, a.ny)] })));
  G.add(azM);
  // mitohondriji v končiču in pod gubami
  const MB = [[-0.62, 0.9, 0.35, 0.5, 0.2], [0.55, 1.12, -0.18, 0.52, 0.2], [1.22, 0.62, 0.7, 0.36, 0.17]], MS = [[-2.75, -0.55, 0.9, 0.42, 0.17], [-1.5, -1.9, 0.08, 0.5, 0.18], [-3.0, -1.6, -0.15, 0.46, 0.17], [3.1, -0.4, -0.7, 0.42, 0.17], [-0.1, -2.05, -0.05, 0.44, 0.17]];
  const mR = [...MB, ...MS].map(([x, y, a, l, w], i) => mitoRez(v3(x, y, 0.004), a, l, w, i));
  const miF = new THREE.Mesh(zdruzi(mR.map((m) => m[1])), rezMat());
  G.add(miF);
  for (const m of mR) m[0].dispose(); // telo za ravnino reza bi bilo skrito v citoplazmi
  // mešički: premer 50 nm, gosti ob aktivnih mestih, redkejši višje
  const vKonc = (x, y, m) => { // v obrisu končiča in vsaj m od njegove membrane
    let n = false;
    for (let i = 0, j = nO - 1; i < nO; j = i++) {
      const [a, b] = OB[i], [c, d] = OB[j], t = Math.min(1, Math.max(0, ((x - a) * (c - a) + (y - b) * (d - b)) / ((c - a) ** 2 + (d - b) ** 2)));
      if (Math.hypot(a + (c - a) * t - x, b + (d - b) * t - y) < m + MEM) return false;
      if (b > y !== d > y && x < ((c - a) * (y - b)) / (d - b) + a) n = !n;
    }
    return n;
  };
  const prost = (x, y, m) => MB.every(([a, b, f, l, w]) => { const dx = x - a, dy = y - b, u = dx * Math.cos(f) + dy * Math.sin(f), v = dy * Math.cos(f) - dx * Math.sin(f); return (u / (l + m)) ** 2 + (v / (w + m)) ** 2 > 1; });
  const ves = [];
  for (let n = 0; ves.length < (hi ? 640 : 360) && n < 40000; n++) {
    let x, y; if (rnd() < 0.88) { const a = AZ[Math.floor(rnd() * AZ.length)], d = 0.045 + 0.42 * Math.pow(rnd(), 1.8), s = (rnd() - 0.5) * (0.2 + d * 0.9); x = a.x + a.nx * d + a.ny * s; y = a.y + a.ny * d - a.nx * s; } else { x = mesano(-XB, XB, rnd()); y = mesano(-0.8, HB, rnd()); }
    if (!vKonc(x, y, 0.03) || !prost(x, y, 0.05) || ves.some((v) => Math.abs(v.x - x) < 0.056 && Math.hypot(v.x - x, v.y - y) < 0.056)) continue;
    ves.push(v3(x, y, 0.022 + 0.01 * rnd()));
  }
  const vesM = V.pike(ves, B.mesicki, 0.03, 0.25, { lovi: true, prag: 0.006 });
  // acetilholin v špranji nasproti aktivnih mest
  const ach = [];
  for (let n = 0; ach.length < (hi ? 260 : 130) && n < 6000; n++) { const a = AZ[Math.floor(rnd() * AZ.length)], x = a.x + (rnd() - 0.5) * 0.26, [nx, ny] = nT(x), d = SPR * (0.22 + 0.62 * rnd()); ach.push(v3(x + nx * d, yT(x) + ny * d, 0.01 + 0.02 * rnd())); }
  const achM = V.pike(ach, "#ffee58", 0.0085, 0.1, { lovi: true, prag: 0.004 });
  G.add(vesM, achM);

  // ---------- receptorji na grebenih, natrijevi kanalčki v globini gub ----------
  const pasRec = (vrste, razmik, zn) => { const out = []; let s = 0; for (let i = 1; i < P.length; i++) { const [a, b] = [P[i - 1], P[i]], l = Math.hypot(b[0] - a[0], b[1] - a[1]); if (!vrste.includes(P[i][2]) || !vrste.includes(a[2])) continue; for (; s < l; s += razmik) for (const z of zn) { const f = s / l, n = [mesano(NP[i - 1][0], NP[i][0], f), mesano(NP[i - 1][1], NP[i][1], f)], p = naV(mesano(a[0], b[0], f), mesano(a[1], b[1], f), z, v3(0, 0, 0)); out.push({ p: p.addScaledVector(v3(n[0], n[1], 0), 0.004), n: v3(n[0], n[1], 0).normalize() }); } s -= l; } return out; };
  const REC = "#2fd6e8", NAK = "#b6e33c", zRec = hi ? [-0.015, -0.2, -0.42, -0.66] : [-0.015], GOR = v3(0, 1, 0);
  const rec = pasRec([1], 0.052, zRec), nak = pasRec([3], 0.06, zRec);
  const pecelj = (r, h) => new THREE.CapsuleGeometry(r, h, 2, hi ? 7 : 5), vP = (sez) => sez.map((e) => ({ p: e.p, q: new THREE.Quaternion().setFromUnitVectors(GOR, e.n) }));
  const recM = primerki(pecelj(0.015, 0.024), mat(REC, { emissive: new THREE.Color(REC).multiplyScalar(0.25) }), vP(rec)), nakM = primerki(pecelj(0.015, 0.012), mat(NAK, { emissive: new THREE.Color(NAK).multiplyScalar(0.2) }), vP(nak));
  G.add(recM, nakM);

  // bazalna lamina v špranji in čez vlakno
  const lamP = Array.from({ length: q(90) + 1 }, (_, i) => { const x = mesano(-XR, XR, i / q(90)), [nx, ny] = nT(x), d = Math.abs(x) < XB ? SPR * 0.5 : mesano(SPR * 0.5, SPR * 0.7, gladko(XB, XB + 0.4, Math.abs(x))); return [x + nx * d, yT(x) + ny * d]; });
  const lamN = lamP.map(([x]) => nT(x)), LD = 0.018;
  const lamM = new THREE.Mesh(zdruzi([
    ploskev(lamP.length - 1, 1, (u, v, p) => { const i = Math.round(u * (lamP.length - 1)), k = LD * (v - 0.5); p.set(lamP[i][0] + lamN[i][0] * k, lamP[i][1] + lamN[i][1] * k, 0.003); }, { ven: () => W1.set(0, 0, 1) }),
    ...[[-XR, -XB - 0.35], [XB + 0.35, XR]].map(([a, b]) => ploskev(q(24), nZ, (u, v, p) => { const x = mesano(a, b, u), [nx, ny] = nT(x), d = SPR * 0.7 + LD * 0.5; naV(x + nx * d, yT(x) + ny * d, zP(v) * 0.94, p); }, { ven: () => W1.set(0, 1, 0) })),
  ]), mat(C.LAMINA, { roughness: 0.6, side: THREE.DoubleSide }));
  G.add(lamM);

  // ---------- končna Schwannova celica prekriva končič ----------
  const SCH = "#7fb7ff", iA = hi ? 47 : 25, iB = nO - 1, deb = (f) => 0.13 + 0.42 * Math.exp(-(((f - 0.36) / 0.16) ** 2)), nS = iB - iA;
  const fS = (i) => (i - iA) / nS, kS = (i) => deb(fS(i)) * gladko(0, 0.06, fS(i)) * gladko(1, 0.94, fS(i));
  const scOb = [], scNot = [];
  for (let i = iA; i <= iB; i++) { const b = OB[i], n = NO[i]; scNot.push([b[0] + n[0] * 0.035, b[1] + n[1] * 0.035]); scOb.push([b[0] + n[0] * (0.035 + kS(i) + 0.01), b[1] + n[1] * (0.035 + kS(i) + 0.01)]); }
  const scMat = mat(SCH, { roughness: 0.4 });
  const jc = Math.round(iA + nS * 0.36), jN = NO[jc], jP = [OB[jc][0] + jN[0] * 0.3, OB[jc][1] + jN[1] * 0.3], jA = Math.atan2(-jN[0], jN[1]);
  const elipsa = ([x, y], a, l, w, n = q(44)) => Array.from({ length: n }, (_, i) => { const f = (i / n) * PI * 2, c = Math.cos(f) * l, s = Math.sin(f) * w; return [x + c * Math.cos(a) - s * Math.sin(a), y + c * Math.sin(a) + s * Math.cos(a)]; });
  const scF = plosca([...scOb, ...scNot.slice().reverse()], [], (x, y) => [x, y, 0.001], [0, 0, 1]); scF.deleteAttribute("uv");
  const scL = ploskev(q(18), nS, (u, v, p) => { const i = iA + Math.round(v * nS); naB(i, u, 0.045 + kS(i) * mesano(1, 0.75, u), p); }, { ven: (p) => W1.set(p.x, p.y - 0.3, 0) }); scL.deleteAttribute("uv");
  const scM = new THREE.Mesh(zdruzi([scF, scL]), scMat);
  // jedri v prerezu: ovojnica, kromatin, jedrce
  const jedroRez = (c, a, l, w, z) => [[1, 0x5a22b8], [0.955, 0xe6d8ff], [0.915, 0x5a22b8], [0.87, 0xa565f0]].map(([k, b], i) => plosca(elipsa(c, a, l - w * (1 - k), w * k), [], (x, y) => [x, y, z + 0.004 * i], [0, 0, 1], b)).concat(Array.from({ length: 9 }, (_, i) => { const f = i * 2.4 + 0.5, r = i ? 0.62 : 0.1; return plosca(elipsa([c[0] + Math.cos(f) * r * l * Math.cos(a) - Math.sin(f) * r * w * Math.sin(a), c[1] + Math.cos(f) * r * l * Math.sin(a) + Math.sin(f) * r * w * Math.cos(a)], f, w * (i ? 0.17 : 0.26), w * (i ? 0.1 : 0.22), 14), [], (x, y) => [x, y, z + 0.018], [0, 0, 1], i ? 0x6d2ad0 : 0x37128c); }));
  const JED = { c: [2.45, -1.93], a: 0.05, l: 1.35, w: 0.42 };
  const scJ = new THREE.Mesh(zdruzi(jedroRez(jP, jA, 0.52, 0.17, 0.005)), rezMat()), jM = new THREE.Mesh(zdruzi(jedroRez(JED.c, JED.a, JED.l, JED.w, 0.005)), rezMat());
  G.add(scM, scJ, jM);

  // ---------- miofibrile pod jedrom, prerezane po dolžini; konca štrlita iz odseka ----------
  const pTex = tekstura(4, 128, (_u, v) => krc.B[pasPri(v * L0, L0)]), mfG = [], RM = 0.42;
  for (const [y, z, k] of [[-2.88, 0, 1], [-3.8, 0, 2], [-3.34, -0.86, 3], [-2.88, -1.7, 4], [-3.8, -1.7, 5]]) {
    const x0 = -4.42 + 0.22 * hash(k, 1, 1), x1 = 4.42 - 0.22 * hash(k, 2, 1), rez = z === 0, uv = (_u, v, p) => [v, p.x / L0 + 0.25], bela = () => 0xffffff, a0 = rez ? PI : 0, a1 = 2 * PI;
    const na = (x, a, r, p) => p.set(x, y + r * Math.cos(a), z + r * Math.sin(a));
    mfG.push(ploskev(1, q(26), (u, v, p) => na(u ? x1 : x0, mesano(a0, a1, v), RM, p), { ven: (p) => W1.set(0, p.y - y, p.z - z), uv, barva: bela }));
    for (const [x, sg] of [[x0, -1], [x1, 1]]) mfG.push(ploskev(1, q(26), (u, v, p) => na(x, mesano(a0, a1, v), u * RM, p), { ven: () => W1.set(sg, 0, 0), uv: () => [0, 0.45], barva: () => 0xd8b0c0 }));
    if (rez) mfG.push(ploskev(1, 1, (u, v, p) => p.set(u ? x1 : x0, y + RM * (2 * v - 1), 0.012), { ven: () => W1.set(0, 0, 1), uv, barva: bela }));
  }
  const mfM = new THREE.Mesh(zdruzi(mfG), mat(0xffffff, { map: pTex, vertexColors: true, roughness: 0.45 }));
  G.add(mfM);

  const sG = GUBE[6], naj = (sez, x) => sez.reduce((a, b) => (Math.abs(b.p.x - x) < Math.abs(a.p.x - x) && b.p.z > -0.05 ? b : a)).p.clone();
  return {
    G, krci: [],
    deli: {
      "motoricna-ploscica": [[boM, boR, boF], v3(-1.35, 0.55, 0)],
      "motoricni-nevron": [[akM, akE], akK.getPointAt(0.7).add(v3(0, 0, 0.5))],
      "sinapticni-mesicki": [[vesM], ves.reduce((a, b) => (Math.hypot(b.x - 0.1, b.y) < Math.hypot(a.x - 0.1, a.y) ? b : a))],
      "aktivna-mesta": [[azM], v3(AZ[2].x, AZ[2].y, 0.03)],
      acetilholin: [[achM], ach[0]],
      "acetilholinski-receptorji": [[recM], naj(rec, 0.2)],
      "natrijevi-kanalcki": [[nakM], naj(nak, sG.x)],
      sarkolema: [[slM, slR], v3(-3.4, yT(-3.4), 0)],
      "bazalna-lamina": [[lamM], v3(...lamP[Math.round(lamP.length * 0.12)], 0.003)],
      "schwannova-celica": [[scM, scJ], v3(...scOb[Math.round(scOb.length * 0.7)], 0.001)],
      mitohondriji: [[miF], v3(MB[0][0], MB[0][1], 0.025)],
      jedra: [[jM], v3(JED.c[0], JED.c[1], 0.02)],
      sarkoplazma: [[spM], v3(3.4, -1.2, 0)],
      miofibrile: [[mfM], v3(-0.4, -2.88, 0.012)],
    },
    preizkus: { P, NP, GUBE, yT, OB, ves, rec, nak, ach, AZ, vKonc, MB, SPR, MEM, JED },
  };
}
