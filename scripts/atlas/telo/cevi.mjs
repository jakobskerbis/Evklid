// Gladke cevke atlasa telesa (žile, živci, sečevoda, izvodila): mrežo obstoječih delov zamenja z obročki okoli osi, ki jih iz
// vira prebere cevi.py. Obročki so gostejši v ovinkih in redki na ravnih delih, zato je datoteka podobno velika kot prej.
// Imena, vrstni red in lega struktur ostanejo; zapečena senca (COLOR_0) se prenese z najbližjega starega oglišča.
// Zagon: node scripts/atlas/telo/cevi.mjs <osi.json iz cevi.py> [zile|zivcevje|organi]
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { NodeIO } from "@gltf-transform/core";
import { ALL_EXTENSIONS } from "@gltf-transform/extensions";
import { MeshoptDecoder, MeshoptEncoder } from "meshoptimizer";

const MODELI = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..", "..", "public", "3d", "modeli");
// odstopanje poenostavljene osi [m], največji zasuk med obročkoma [°] in stranice obročka po polmeru [m]
export const NATANCNO = {
  telo: { os: 0.0005, delPolmera: 0.3, zasuk: 40, stranic: [[0.0008, 4], [0.0016, 5], [0.003, 6], [0.006, 8], [Infinity, 12]] },
  "telo-hd": { os: 0.00032, delPolmera: 0.24, zasuk: 27, stranic: [[0.0006, 4], [0.0012, 6], [0.003, 8], [0.006, 12], [Infinity, 18]] },
};
const minus = (a, b) => [a[0] - b[0], a[1] - b[1], a[2] - b[2]];
const skalar = (a, b) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
const kriz = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
const enota = (a) => { const d = Math.hypot(...a) || 1; return a.map((x) => x / d); };

// Izbor vzorcev osi [x, y, z, polmer]: Douglas–Peucker (os in polmer), nato še omejitev zasuka med izbranima.
export function poenostaviOs(os, { os: tol, delPolmera, zasuk }) {
  const t = []; // brez vzorcev, ki so tako blizu, da smer obročka ni določena (dvojne točke v viru)
  for (const p of os) if (!t.length || Math.hypot(...minus(p, t[t.length - 1])) > Math.max(5e-5, 0.08 * p[3])) t.push([p[0], p[1], p[2], Math.max(p[3], 0.00015)]); // konica brez debeline bi se pri zapisu zlepila
  if (t.length < 3) return t;
  const smer = t.map((_, i) => enota(minus(t[Math.min(i + 1, t.length - 1)], t[Math.max(i - 1, 0)])));
  const kot = [0];
  for (let i = 1; i < t.length; i++) kot.push(kot[i - 1] + (Math.acos(Math.min(1, skalar(smer[i], smer[i - 1]))) * 180) / Math.PI);
  const ostane = new Set([0, t.length - 1]), sklad = [[0, t.length - 1]];
  while (sklad.length) {
    const [a, b] = sklad.pop();
    if (b - a < 2) continue;
    const u = minus(t[b], t[a]), d2 = skalar(u, u) || 1e-12;
    let naj = 0, kje = -1;
    for (let i = a + 1; i < b; i++) {
      const v = minus(t[i], t[a]), q = Math.max(0, Math.min(1, skalar(v, u) / d2)), r = t[a][3] + q * (t[b][3] - t[a][3]);
      const e = Math.max(Math.hypot(v[0] - q * u[0], v[1] - q * u[1], v[2] - q * u[2]), Math.abs(t[i][3] - r)) / Math.min(tol, Math.max(tol / 3, delPolmera * t[i][3]));
      if (e > naj) (naj = e), (kje = i);
    }
    // debela žila je vidna od blizu in dobi gostejše ovinke, nit živca redkejše
    if (naj <= 1 && kot[b] - kot[a] > zasuk * (t[a][3] > 0.003 ? 0.6 : t[a][3] < 0.0008 ? 1.35 : 1)) kje = kot.findIndex((k, i) => i > a && i < b && k >= (kot[a] + kot[b]) / 2);
    else if (naj <= 1) continue;
    if (kje <= a || kje >= b) kje = (a + b) >> 1;
    ostane.add(kje);
    sklad.push([a, kje], [kje, b]);
  }
  return [...ostane].sort((a, b) => a - b).map((i) => t[i]);
}

// Stiki: kjer se konec ene cevke nadaljuje v drugo (npr. zunanja črevnična → stegenska arterija), imata v viru različna
// polmera in na stiku je stopnica. Konca premaknemo na skupno točko in polmera na dolžini nekaj premerov zlijemo.
// Os debla se pri tem premakne največ za NAJ_PREMIK, priključene veje se premaknejo z njo (priklopiVeje).
export const NAJ_PREMIK = 0.0012;
export function zlijStike(osi) {
  const konci = [], prej = new Map();
  for (const [ime, nizi] of Object.entries(osi)) for (const n of nizi) {
    prej.set(n, { ime, os: n.map((p) => [...p]) });
    if (n.length < 4) continue;
    konci.push({ ime, n, z: 1, p: n[0], t: enota(minus(n[0], n[3])) }, { ime, n, z: -1, p: n[n.length - 1], t: enota(minus(n[n.length - 1], n[n.length - 4])) });
  }
  const pari = [];
  konci.forEach((a, i) => konci.slice(i + 1).forEach((b) => {
    const d = Math.hypot(...minus(a.p, b.p)), r = Math.max(a.p[3], b.p[3]), r2 = Math.min(a.p[3], b.p[3]);
    if (a.n !== b.n && d < 1.2 * r && r2 > 0.55 * r && skalar(a.t, b.t) < -0.75 && !leviDesni(a, b)) pari.push([d, a, b]);
  }));
  const vzeti = new Set();
  let stikov = 0;
  for (const [, a, b] of pari.sort((x, y) => x[0] - y[0])) {
    if (vzeti.has(a) || vzeti.has(b)) continue;
    vzeti.add(a).add(b);
    stikov++;
    const cilj = a.p.map((x, e) => (x + b.p[e]) / 2), dolz = 8 * cilj[3];
    for (const k of [a, b]) {
      const d = cilj.map((x, e) => x - k.p[e]);
      let pot = 0;
      for (let i = k.z > 0 ? 0 : k.n.length - 1, j = i; i >= 0 && i < k.n.length; j = i, i += k.z) {
        pot += Math.hypot(...minus(k.n[i], k.n[j]));
        const celota = Math.min(dolz, 0.6 * dolzina(k.n)), u = Math.max(0, 1 - pot / celota), w = u * u * (3 - 2 * u);
        if (!w) break;
        k.n[i] = k.n[i].map((x, e) => x + d[e] * w);
      }
    }
    // pregib na stiku: glajenje obeh osi skozi skupno točko (skrajni vzorci mirujejo), nato skupna smer konca
    const [A, B] = [a, b].map((k) => { let v = 0; while (v < k.n.length - 2 && Math.hypot(...minus(k.n[k.z > 0 ? v : k.n.length - 1 - v], cilj)) < dolz / 2) v++; return Array.from({ length: v + 1 }, (_, i) => (k.z > 0 ? i : k.n.length - 1 - i)); });
    const niz = [...A.toReversed().map((i) => [a.n, i]), ...B.slice(1).map((i) => [b.n, i])];
    const zacetna = niz.map(([n, i]) => [...n[i]]);
    for (let krog = 0; krog < 60; krog++) {
      const x = niz.map(([n, i]) => n[i]);
      niz.forEach(([n, i], j) => { if (j && j < niz.length - 1) n[i] = n[i].map((v, e) => 0.5 * v + 0.25 * (x[j - 1][e] + x[j + 1][e])); });
      niz.forEach(([n, i], j) => { // debelo deblo se ne sme odmakniti od svojih vej in sosedov
        const o = zacetna[j], d = minus(n[i], o), l = Math.hypot(...d), naj = Math.min(NAJ_PREMIK, 0.4 * o[3]);
        if (l > naj) n[i] = [...o.slice(0, 3).map((x, e) => x + (d[e] * naj) / l), n[i][3]];
      });
      b.n[B[0]] = [...a.n[A[0]]];
    }
    const t = enota(minus(b.n[B[1]], a.n[A[1]])), nasprotno = t.map((x) => -x); // od cevke a proti b
    if (a.z > 0) a.n.zacetek = nasprotno; else a.n.konec = t;
    if (b.z > 0) b.n.zacetek = t; else b.n.konec = nasprotno;
  }
  priklopiVeje(prej);
  return stikov;
}
// Leva in desna ledvična vena se obe izlivata v votlo veno in nista ena cev; čez sredino telesa gredo le parni deli ob x = 0.
const stran = (ime) => (/\.l\b|^left\b/i.test(ime) ? -1 : /\.r\b|^right\b/i.test(ime) ? 1 : 0);
const leviDesni = (a, b) => stran(a.ime) * stran(b.ime) < 0 && Math.abs(a.p[0] + b.p[0]) / 2 > 0.004;
const vrsta = (ime) => (/vein|ven(a|ous)|cava|sinus/i.test(ime) ? "v" : /arter|aort|trunk|arch/i.test(ime) ? "a" : "");

// Prosti konec veje, ki je v viru segal v deblo ali se ga dotikal: gre z deblom in se konča v njem, da kapica ne štrli ven.
function priklopiVeje(prej) {
  const vse = [...prej].map(([n, { ime, os }]) => {
    const s = [0, 1, 2].map((e) => os.reduce((m, p) => [Math.min(m[0], p[e]), Math.max(m[1], p[e])], [Infinity, -Infinity]));
    return { n, os, vrsta: vrsta(ime), s, R: Math.max(...os.map((p) => p[3])) };
  });
  const premiki = [];
  for (const v of vse) for (const z of [1, -1]) {
    if (v.os.length < 3 || (z > 0 ? v.n.zacetek : v.n.konec)) continue;
    const p = v.os[z > 0 ? 0 : v.os.length - 1], r = p[3];
    let naj = 0.5 * r, kje = null;
    for (const d of vse) {
      if (d === v || d.vrsta !== v.vrsta || d.s.some(([a, b], e) => p[e] < a - 2 * d.R - r || p[e] > b + 2 * d.R + r)) continue;
      d.os.forEach((c, i) => { const l = Math.hypot(...minus(p, c)) - c[3]; if (c[3] > 0.8 * r && l < naj) (naj = l), (kje = { d, i }); });
    }
    if (kje) premiki.push({ v, z, ...kje });
  }
  // najprej debla, nato veje: premik debla je takrat že znan
  for (const { v, z, d, i } of premiki.sort((a, b) => b.v.R - a.v.R)) {
    const e0 = z > 0 ? 0 : v.n.length - 1, p = v.n[e0], c = d.n[i], r = p[3], q = minus(p, c), l = Math.hypot(...q) || 1e-9;
    const meja = r < 0.7 * c[3] ? Math.min(r, 0.003) : Math.min(0.25 * r, NAJ_PREMIK), cilj = Math.min(l, Math.max(0, c[3] - 1.05 * r, l - meja)); // enako debeli žili se le stakneta
    const nov = c.slice(0, 3).map((x, e) => x + (q[e] * cilj) / l), pr = minus(nov, p), dolz = Math.min(0.6 * dolzina(v.n), Math.max(6 * r, 4 * Math.hypot(...pr)));
    let pot = 0;
    for (let k = e0, j = k; k >= 0 && k < v.n.length; j = k, k += z) {
      pot += Math.hypot(...minus(v.os[k], v.os[j]));
      const u = Math.max(0, 1 - pot / dolz), w = u * u * (3 - 2 * u);
      if (!w) break;
      v.n[k] = [...v.n[k].slice(0, 3).map((x, e) => x + pr[e] * w), v.n[k][3]];
    }
  }
}
const dolzina = (n) => n.reduce((v, p, i) => v + (i ? Math.hypot(...minus(p, n[i - 1])) : 0), 0);

// Cev okoli osi: obročki brez zvijanja (vzporedni prenos), konca sta zaobljena. faza zasuka obročke, da se veji z istim začetkom ne zlepita. Vrne { P, N, I } v metrih.
export function cev(os, stranic, { zacetek, konec } = {}, faza = 0) {
  const n = os.length, P = [], N = [], I = [], k = stranic;
  const smer = os.map((_, i) => enota(minus(os[Math.min(i + 1, n - 1)], os[Math.max(i - 1, 0)])));
  if (zacetek) smer[0] = zacetek;
  if (konec) smer[n - 1] = konec;
  let a = enota(kriz(smer[0], Math.abs(smer[0][1]) < 0.8 ? [0, 1, 0] : [1, 0, 0]));
  const obroc = (c, t, r, dvig, kos) => { // kos: naklon normale proti smeri osi (kapica)
    const b = kriz(t, a), z = P.length / 3;
    for (let j = 0; j < k; j++) {
      const f = (2 * Math.PI * j) / k + faza, e = [0, 1, 2].map((q) => Math.cos(f) * a[q] + Math.sin(f) * b[q]);
      P.push(...c.slice(0, 3).map((x, q) => x + e[q] * r * Math.sqrt(1 - kos * kos) + t[q] * dvig));
      N.push(...e.map((x, q) => x * Math.sqrt(1 - kos * kos) + t[q] * kos));
    }
    return z;
  };
  const pas = (x, y) => { for (let j = 0; j < k; j++) { const q = (j + 1) % k; I.push(x + j, x + q, y + q, x + j, y + q, y + j); } };
  const vrh = (c, t, r, s) => (P.push(...c.slice(0, 3).map((x, q) => x + s * t[q] * r)), N.push(...t.map((x) => x * s)), P.length / 3 - 1);
  const visina = (r) => Math.min(0.8 * r, 0.0012); // debela žila ima nizko kapico, ne krogle
  const h0 = visina(os[0][3]), h1 = visina(os[n - 1][3]), zac = vrh(os[0], smer[0], h0, -1);
  let prej = obroc(os[0], smer[0], os[0][3], -0.56 * h0, -0.6);
  for (let j = 0; j < k; j++) I.push(zac, prej + ((j + 1) % k), prej + j);
  for (let i = 0; i < n; i++) {
    const p = skalar(a, smer[i]);
    a = enota(a.map((x, q) => x - p * smer[i][q]));
    const z = obroc(os[i], smer[i], os[i][3], 0, 0);
    pas(prej, z);
    prej = z;
  }
  const kap = obroc(os[n - 1], smer[n - 1], os[n - 1][3], 0.56 * h1, 0.6);
  pas(prej, kap);
  const kon = vrh(os[n - 1], smer[n - 1], h1, 1);
  for (let j = 0; j < k; j++) I.push(kon, kap + j, kap + ((j + 1) % k));
  return { P, N, I };
}

async function datoteka(mapa, sistem, osi) {
  const pot = path.join(MODELI, mapa, `${sistem}.glb`), q = NATANCNO[mapa];
  const io = new NodeIO().registerExtensions(ALL_EXTENSIONS).registerDependencies({ "meshopt.decoder": MeshoptDecoder, "meshopt.encoder": MeshoptEncoder });
  const doc = await io.read(pot), prej = fs.statSync(pot).size;
  let t0 = 0, t1 = 0, zamenjanih = 0;
  for (const node of doc.getRoot().listNodes()) {
    const prim = node.getMesh()?.listPrimitives()[0], nizi = osi[node.getExtras().zid];
    if (!prim) continue;
    const aP = prim.getAttribute("POSITION"), aN = prim.getAttribute("NORMAL"), aB = prim.getAttribute("COLOR_0"), aI = prim.getIndices();
    t0 += aI.getCount() / 3;
    if (!nizi) { t1 += aI.getCount() / 3; continue; }
    const s = node.getScale()[0], T = node.getTranslation(), stari = [], barve = [];
    for (let i = 0; i < aP.getCount(); i++) stari.push(aP.getElement(i, []).map((x, e) => x * s + T[e])), aB && barve.push(aB.getElement(i, []));
    const P = [], N = [], I = [];
    const videne = new Set(); // vir ima nekatere veje podvojene
    for (const niz of nizi) {
      const os = poenostaviOs(niz, q), kljuc = [niz[0], niz[niz.length >> 1], niz[niz.length - 1]].map((p) => p.slice(0, 3).map((x) => Math.round(x * 1e4)).sort().join()).sort().join("|");
      if (os.length < 2 || videne.has(kljuc)) continue;
      videne.add(kljuc);
      const c = cev(os, q.stranic.find(([r]) => Math.max(...os.map((p) => p[3])) <= r)[1], niz, 0.37 * videne.size), z = P.length / 3;
      for (const x of c.P) P.push(x);
      for (const x of c.N) N.push(x);
      for (const x of c.I) I.push(x + z);
    }
    // stara in nova oblika morata ležati na istem mestu: razlika škatel je lahko le zaradi gladkejših ovinkov in kapic
    const skatla = (x) => [0, 1, 2].map((e) => x.reduce((m, p) => [Math.min(m[0], p[e]), Math.max(m[1], p[e])], [Infinity, -Infinity]));
    const nove = Array.from({ length: P.length / 3 }, (_, i) => P.slice(i * 3, i * 3 + 3)), A = skatla(stari), B = skatla(nove);
    const razlika = Math.max(...A.flatMap((x, e) => [Math.abs(x[0] - B[e][0]), Math.abs(x[1] - B[e][1])]));
    if (razlika > 0.015) { console.log(`${mapa}/${sistem} ${node.getExtras().zid}: razlika ${(razlika * 1000).toFixed(1)} mm, ostane stara mreža`); t1 += aI.getCount() / 3; continue; }
    const sr = B.map(([x, y]) => (x + y) / 2), m = Math.max(...B.map(([x, y]) => (y - x) / 2));
    const [rm, n] = MeshoptEncoder.reorderMesh(Uint32Array.from(I), true, true), I2 = Uint32Array.from(I, (x) => rm[x]);
    const nP = new Int16Array(n * 3), nN = new Int16Array(n * 3), nB = aB && new Uint8Array(n * aB.getElementSize());
    nove.forEach((p, i) => {
      if (rm[i] === 0xffffffff) return;
      for (let e = 0; e < 3; e++) (nP[rm[i] * 3 + e] = Math.round(((p[e] - sr[e]) / m) * 32767)), (nN[rm[i] * 3 + e] = Math.round(N[i * 3 + e] * 32767));
      if (!nB) return;
      let naj = Infinity, k = 0;
      for (let j = 0; j < stari.length; j++) { const d = (stari[j][0] - p[0]) ** 2 + (stari[j][1] - p[1]) ** 2 + (stari[j][2] - p[2]) ** 2; if (d < naj) (naj = d), (k = j); }
      barve[k].forEach((x, e) => (nB[rm[i] * barve[k].length + e] = Math.round(x * 255)));
    });
    node.setTranslation(sr).setScale([m, m, m]);
    prim.setAttribute("POSITION", aP.clone().setArray(nP)).setAttribute("NORMAL", aN.clone().setArray(nN));
    if (nB) prim.setAttribute("COLOR_0", aB.clone().setArray(nB));
    prim.setIndices(aI.clone().setArray(n > 65534 ? I2 : Uint16Array.from(I2)));
    t1 += I.length / 3;
    zamenjanih++;
  }
  for (const a of doc.getRoot().listAccessors()) if (a.listParents().every((x) => x === doc.getRoot())) a.dispose();
  await io.write(pot, doc);
  console.log(`${mapa}/${sistem}.glb: ${zamenjanih} delov, ${t0} → ${t1} trikotnikov, ${prej} → ${fs.statSync(pot).size} B`);
}

if (process.argv[1] === fileURLToPath(import.meta.url)) {
  const [vir, samo] = process.argv.slice(2);
  if (!vir) throw new Error("Zagon: node scripts/atlas/telo/cevi.mjs <osi.json> [zile|zivcevje|organi]");
  const osi = JSON.parse(fs.readFileSync(vir, "utf8"));
  await Promise.all([MeshoptDecoder.ready, MeshoptEncoder.ready]);
  for (const sistem of samo ? [samo] : Object.keys(osi)) console.log(`${sistem}: ${zlijStike(osi[sistem])} stikov`);
  for (const sistem of samo ? [samo] : Object.keys(osi)) for (const mapa of ["telo", "telo-hd"]) await datoteka(mapa, sistem, osi[sistem]);
}
