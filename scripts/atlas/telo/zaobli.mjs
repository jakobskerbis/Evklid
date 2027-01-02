// Zaobli oglate dele telesa: vir (Z-Anatomy) ima za cel stegnenični kondil le nekaj deset ploskev, zato so bili robovi
// kolena, medenice, lobanje in debelega črevesa na sliki lomljene črte. Razdeli samo robove, ki od gladke površine
// odstopajo za več kot PRAG; nova točka leži na krivulji, ki se v obeh krajiščih dotika ravnine normale (trikotniki PN,
// Vlachos 2001). Ravni deli in ostri robovi (kot normal nad 60°) ostanejo, kot so. Barva (podatek o tkivih) se povpreči.
//
// Zagon: node scripts/atlas/telo/zaobli.mjs <okostje|organi|sklepi> [telo|telo-hd]     (drugi zagon skoraj ničesar ne spremeni)
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { NodeIO } from "@gltf-transform/core";
import { ALL_EXTENSIONS } from "@gltf-transform/extensions";
import { MeshoptDecoder, MeshoptEncoder } from "meshoptimizer";

const MODELI = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..", "..", "public", "3d", "modeli");
// največji dovoljeni odmik roba od gladke površine (m): kosti se gledajo od blizu, vezi so tanke ploščice
export const PRAG = { okostje: { telo: 0.0003, "telo-hd": 0.00015 }, organi: { telo: 0.0003, "telo-hd": 0.0002 }, sklepi: { telo: 0.0005, "telo-hd": 0.0003 } };
const KROGI = 3;
const OSTRO = Math.cos((60 * Math.PI) / 180);
// Ostra konica vira, ki je v anatomiji položna grča (kita velike pritegovalke na notranjem kondilu): [x desno/levo, y, z], polmer (m).
const KONICE = { "Femur.l": [[0.038, 0.4765, -0.0335], 0.0085], "Femur.r": [[-0.038, 0.4765, -0.0335], 0.0085] };
const PREGIB = Math.cos((25 * Math.PI) / 180); // oglišče z različnima normalama je pravi rob: tam se točka ne premakne

/** Trikotniki sosednjih delov v mreži celic: kako daleč sme točka od p v smeri d (dolžina 1), da jih ne prebode. */
export class Sosedje {
  constructor(celica = 0.004) {
    this.c = celica;
    this.t = [];
    this.m = new Map();
  }
  kljuc(x, y, z) { return ((x + 512) * 2048 + (y + 512)) * 2048 + (z + 512); }
  dodaj(id, a, b, c) {
    const n = this.t.push([id, a, b, c]) - 1, lo = [0, 1, 2].map((e) => Math.floor(Math.min(a[e], b[e], c[e]) / this.c)), hi = [0, 1, 2].map((e) => Math.floor(Math.max(a[e], b[e], c[e]) / this.c));
    for (let x = lo[0]; x <= hi[0]; x++) for (let y = lo[1]; y <= hi[1]; y++) for (let z = lo[2]; z <= hi[2]; z++) {
      const k = this.kljuc(x, y, z), l = this.m.get(k);
      if (l) l.push(n);
      else this.m.set(k, [n]);
    }
  }
  // Möller–Trumbore za trikotnike v celicah ob daljici p … p + d · naj; vrne razdaljo do prvega ali Infinity
  razdalja(id, p, d, naj) {
    let prvi = Infinity;
    const q = [0, 1, 2].map((e) => p[e] + d[e] * naj), lo = [0, 1, 2].map((e) => Math.floor(Math.min(p[e], q[e]) / this.c)), hi = [0, 1, 2].map((e) => Math.floor(Math.max(p[e], q[e]) / this.c));
    for (let x = lo[0]; x <= hi[0]; x++) for (let y = lo[1]; y <= hi[1]; y++) for (let z = lo[2]; z <= hi[2]; z++)
      for (const n of this.m.get(this.kljuc(x, y, z)) || []) {
        const [i, a, b, c] = this.t[n];
        if (i === id) continue;
        const u = [b[0] - a[0], b[1] - a[1], b[2] - a[2]], v = [c[0] - a[0], c[1] - a[1], c[2] - a[2]];
        const h = [d[1] * v[2] - d[2] * v[1], d[2] * v[0] - d[0] * v[2], d[0] * v[1] - d[1] * v[0]], det = u[0] * h[0] + u[1] * h[1] + u[2] * h[2];
        if (Math.abs(det) < 1e-14) continue;
        const s = [p[0] - a[0], p[1] - a[1], p[2] - a[2]], f = (s[0] * h[0] + s[1] * h[1] + s[2] * h[2]) / det;
        if (f < 0 || f > 1) continue;
        const g = [s[1] * u[2] - s[2] * u[1], s[2] * u[0] - s[0] * u[2], s[0] * u[1] - s[1] * u[0]], w = (d[0] * g[0] + d[1] * g[1] + d[2] * g[2]) / det;
        if (w < 0 || f + w > 1) continue;
        const r = (v[0] * g[0] + v[1] * g[1] + v[2] * g[2]) / det;
        if (r >= 0 && r <= naj && r < prvi) prvi = r;
      }
    return prvi;
  }
}
const REZA = 0.0004; // toliko (m) zaobljena površina ostane pred sosednjo, da se kost in vez ne prebodeta

/** Zaobli eno mrežo. P, N: Float32Array (3 na oglišče), I: indeksi, B: barve (4 na oglišče) ali null, prag v enotah P,
 *  omeji(sredina, odmik) → delež odmika, ki ne prebode sosednjega dela (privzeto cel). */
export function zaobliMrezo({ P, N, B, I }, prag, krogi = KROGI, omeji = () => 1) {
  for (let krog = 0; krog < krogi; krog++) {
    const n = P.length / 3;
    // oglišča na istem mestu (šiv normal ali barve) dobijo skupno normalo, da se šiv ne razpre
    const mesto = new Int32Array(n), kljuci = new Map(), S = [];
    for (let i = 0; i < n; i++) {
      const k = `${Math.round(P[i * 3] * 1e5)},${Math.round(P[i * 3 + 1] * 1e5)},${Math.round(P[i * 3 + 2] * 1e5)}`;
      let m = kljuci.get(k);
      if (m === undefined) kljuci.set(k, (m = S.length / 3)), S.push(0, 0, 0);
      mesto[i] = m;
      for (let e = 0; e < 3; e++) S[m * 3 + e] += N[i * 3 + e];
    }
    const oster = new Uint8Array(S.length / 3);
    for (let m = 0; m < S.length; m += 3) {
      const d = Math.hypot(S[m], S[m + 1], S[m + 2]) || 1;
      for (let e = 0; e < 3; e++) S[m + e] /= d;
    }
    for (let i = 0; i < n; i++) {
      const m = mesto[i] * 3;
      if (N[i * 3] * S[m] + N[i * 3 + 1] * S[m + 1] + N[i * 3 + 2] * S[m + 2] < PREGIB) oster[mesto[i]] = 1;
    }
    // Razdeli se le rob, ki si ga delita natanko dva prava trikotnika: na odprtem ali nemnogoternem robu vira in ob
    // izrojenem trikotniku bi razdelitev podvojila napako ali odprla razpoko.
    const kljucRoba = (a, b) => (a < b ? a * 4194304 + b : b * 4194304 + a), delitve = new Map();
    for (let t = 0; t < I.length; t += 3) {
      const v = [I[t], I[t + 1], I[t + 2]], d = [1, 2].map((k) => [0, 1, 2].map((e) => P[v[k] * 3 + e] - P[v[0] * 3 + e]));
      const [x, y] = d, naj = Math.max(...d.map((q) => Math.hypot(...q)), Math.hypot(...x.map((q, e) => q - y[e])));
      const izrojen = Math.hypot(x[1] * y[2] - x[2] * y[1], x[2] * y[0] - x[0] * y[2], x[0] * y[1] - x[1] * y[0]) < naj * naj * 0.02;
      for (let k = 0; k < 3; k++) {
        const r = kljucRoba(mesto[v[k]], mesto[v[(k + 1) % 3]]);
        delitve.set(r, (delitve.get(r) || 0) + (izrojen ? 100 : 1));
      }
    }
    // odmik sredine roba od gladke krivulje, za rob med mestoma a in b (enak z obeh strani)
    const robovi = new Map();
    const odmik = (i, j) => {
      let a = mesto[i], b = mesto[j];
      if (a > b) [a, b, i, j] = [b, a, j, i];
      const k = a * 4194304 + b;
      let o = robovi.get(k);
      if (o !== undefined) return o;
      o = null;
      const x = a * 3, y = b * 3;
      if (a !== b && delitve.get(k) === 2 && S[x] * S[y] + S[x + 1] * S[y + 1] + S[x + 2] * S[y + 2] > OSTRO) {
        const d = [0, 1, 2].map((e) => P[j * 3 + e] - P[i * 3 + e]);
        const u = oster[a] ? 0 : d[0] * S[x] + d[1] * S[x + 1] + d[2] * S[x + 2];
        const v = oster[b] ? 0 : -(d[0] * S[y] + d[1] * S[y + 1] + d[2] * S[y + 2]);
        const q = [0, 1, 2].map((e) => -(u * S[x + e] + v * S[y + e]) / 8);
        if (Math.hypot(...q) > prag) {
          const f = omeji([0, 1, 2].map((e) => (P[i * 3 + e] + P[j * 3 + e]) / 2), q);
          o = q.map((x) => x * f);
        }
      }
      robovi.set(k, o);
      return o;
    };
    const nP = Array.from(P), nN = Array.from(N), nB = B && Array.from(B), nI = [], sredine = new Map();
    const sredina = (i, j, o) => {
      const k = i < j ? i * 4194304 + j : j * 4194304 + i;
      let s = sredine.get(k);
      if (s !== undefined) return s;
      s = nP.length / 3;
      sredine.set(k, s);
      const v = [0, 1, 2].map((e) => N[i * 3 + e] + N[j * 3 + e]), d = Math.hypot(...v) || 1;
      for (let e = 0; e < 3; e++) nP.push((P[i * 3 + e] + P[j * 3 + e]) / 2 + o[e]), nN.push(v[e] / d);
      if (B) for (let e = 0; e < 4; e++) nB.push((B[i * 4 + e] + B[j * 4 + e]) / 2);
      return s;
    };
    const kv = (a, b) => (nP[a * 3] - nP[b * 3]) ** 2 + (nP[a * 3 + 1] - nP[b * 3 + 1]) ** 2 + (nP[a * 3 + 2] - nP[b * 3 + 2]) ** 2;
    for (let t = 0; t < I.length; t += 3) {
      let v = [I[t], I[t + 1], I[t + 2]];
      let s = v.map((a, k) => { const b = v[(k + 1) % 3], o = odmik(a, b); return o ? sredina(a, b, o) : -1; });
      const m = s.filter((x) => x >= 0).length;
      if (!m) nI.push(...v);
      else if (m === 3) nI.push(v[0], s[0], s[2], s[0], v[1], s[1], s[2], s[1], v[2], s[0], s[1], s[2]);
      else {
        // zavrti: pri enem razdeljenem robu je to prvi, pri dveh je nerazdeljen zadnji
        while (m === 1 ? s[0] < 0 : s[2] >= 0) (v = [v[1], v[2], v[0]]), (s = [s[1], s[2], s[0]]);
        if (m === 1) nI.push(v[0], s[0], v[2], s[0], v[1], v[2]);
        else {
          nI.push(s[0], v[1], s[1]);
          if (kv(s[0], v[2]) < kv(v[0], s[1])) nI.push(v[0], s[0], v[2], s[0], s[1], v[2]);
          else nI.push(v[0], s[0], s[1], v[0], s[1], v[2]);
        }
      }
    }
    const dodano = nI.length > I.length;
    P = Float32Array.from(nP), N = Float32Array.from(nN), I = Uint32Array.from(nI);
    if (B) B = Float32Array.from(nB);
    if (!dodano) break;
  }
  return { P, N, B, I };
}

/** Zgladi okolico točke c: oglišča proti povprečju sosedov, nato nove normale tega območja. */
function zgladiKonico({ P, N, I }, c, r) {
  const n = P.length / 3, mesto = new Int32Array(n), kljuci = new Map();
  for (let i = 0; i < n; i++) {
    const k = `${Math.round(P[i * 3] * 1e5)},${Math.round(P[i * 3 + 1] * 1e5)},${Math.round(P[i * 3 + 2] * 1e5)}`;
    if (!kljuci.has(k)) kljuci.set(k, i);
    mesto[i] = kljuci.get(k);
  }
  const utez = (i) => { const d = Math.hypot(P[i * 3] - c[0], P[i * 3 + 1] - c[1], P[i * 3 + 2] - c[2]) / r; return d < 1 ? (1 - d * d) ** 2 : 0; };
  const W = Float32Array.from({ length: n }, (_, i) => utez(i)), sosedi = new Map();
  for (let t = 0; t < I.length; t++) {
    const a = mesto[I[t]], b = mesto[I[t - (t % 3) + ((t + 1) % 3)]];
    for (const [x, y] of [[a, b], [b, a]]) if (W[x]) sosedi.set(x, (sosedi.get(x) || new Set()).add(y));
  }
  for (let k = 0; k < 40; k++) {
    const novo = [];
    for (const [a, s] of sosedi) for (let e = 0; e < 3; e++) { let v = 0; for (const b of s) v += P[b * 3 + e]; novo.push([a * 3 + e, P[a * 3 + e] + (v / s.size - P[a * 3 + e]) * 0.6 * W[a]]); }
    for (const [i, v] of novo) P[i] = v;
  }
  const S = new Float32Array(n * 3);
  for (let i = 0; i < n; i++) for (let e = 0; e < 3; e++) P[i * 3 + e] = P[mesto[i] * 3 + e];
  for (let t = 0; t < I.length; t += 3) {
    const [a, b, d] = [I[t] * 3, I[t + 1] * 3, I[t + 2] * 3], u = [0, 1, 2].map((e) => P[b + e] - P[a + e]), v = [0, 1, 2].map((e) => P[d + e] - P[a + e]);
    const f = [u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0]];
    for (const x of [a, b, d]) for (let e = 0; e < 3; e++) S[mesto[x / 3] * 3 + e] += f[e];
  }
  for (let i = 0; i < n; i++) if (W[i] > 0.05) { const m = mesto[i] * 3, d = Math.hypot(S[m], S[m + 1], S[m + 2]) || 1; for (let e = 0; e < 3; e++) N[i * 3 + e] = S[m + e] / d; }
}

async function datoteka(rel, prag) {
  const pot = path.join(MODELI, rel);
  const io = new NodeIO().registerExtensions(ALL_EXTENSIONS).registerDependencies({ "meshopt.decoder": MeshoptDecoder, "meshopt.encoder": MeshoptEncoder });
  const doc = await io.read(pot);
  // sosedje: kosti in vezi skupaj, organi med seboj
  const sosedje = new Sosedje(), pri = path.basename(rel) === "organi.glb" ? ["organi"] : ["okostje", "sklepi"];
  for (const d of pri) {
    const dd = await io.read(path.join(MODELI, path.dirname(rel), `${d}.glb`));
    for (const n of dd.getRoot().listNodes()) {
      const p = n.getMesh()?.listPrimitives()[0];
      if (!p) continue;
      const a = p.getAttribute("POSITION"), s = n.getScale()[0], T = n.getTranslation(), t = [], I = p.getIndices().getArray();
      for (let i = 0; i < a.getCount(); i++) t.push(a.getElement(i, []).map((x, e) => x * s + T[e]));
      for (let i = 0; i < I.length; i += 3) sosedje.dodaj(n.getExtras().zid, t[I[i]], t[I[i + 1]], t[I[i + 2]]);
    }
  }
  const prej = fs.statSync(pot).size;
  let t0 = 0, t1 = 0;
  for (const node of doc.getRoot().listNodes()) {
    const prim = node.getMesh()?.listPrimitives()[0];
    if (!prim) continue;
    const aP = prim.getAttribute("POSITION"), aN = prim.getAttribute("NORMAL"), aB = prim.getAttribute("COLOR_0"), aI = prim.getIndices();
    if (prim.listAttributes().length !== (aB ? 3 : 2)) throw new Error(`${node.getName()}: nepričakovan podatek na ogliščih`);
    const beri = (a, k) => { const x = new Float32Array(a.getCount() * k), e = []; for (let i = 0; i < a.getCount(); i++) a.getElement(i, e), x.set(e.slice(0, k), i * k); return x; };
    const s = node.getScale()[0];
    if (aB && aB.getElementSize() !== 4) throw new Error(`${node.getName()}: barva ni RGBA`);
    const m = { P: beri(aP, 3), N: beri(aN, 3), B: aB && beri(aB, 4), I: aI.getArray() };
    const konica = KONICE[node.getExtras().zid];
    if (konica) zgladiKonico(m, konica[0].map((x, e) => (x - node.getTranslation()[e]) / s), konica[1] / s);
    const id = node.getExtras().zid, T = node.getTranslation();
    const r = zaobliMrezo(m, prag / s, KROGI, (p, o) => {
      const l = Math.hypot(...o), pot = l * s;
      const d = sosedje.razdalja(id, p.map((x, e) => x * s + T[e]), o.map((x) => x / l), pot + REZA);
      return d === Infinity ? 1 : Math.max(0, Math.min(1, (d - REZA) / pot));
    });
    t0 += aI.getCount() / 3;
    t1 += r.I.length / 3;
    if (r.I.length === aI.getCount()) continue;
    // izboklina sme čez prejšnjo škatlo kvantizacije: merilo vozlišča se poveča, točke pa ustrezno zmanjšajo
    let naj = 1;
    for (const x of r.P) naj = Math.max(naj, Math.abs(x));
    node.setScale(node.getScale().map((x) => x * naj));
    const [rm, n] = MeshoptEncoder.reorderMesh(r.I, true, true);
    const zlozi = (x, k, T, m) => { const y = new T(n * k); for (let i = 0; i < rm.length; i++) if (rm[i] !== 0xffffffff) for (let e = 0; e < k; e++) y[rm[i] * k + e] = Math.round(x[i * k + e] * m); return y; };
    // enaki deli (zrcalni par) si dostopnike delijo, zato dobi spremenjeni del svoje
    prim.setAttribute("POSITION", aP.clone().setArray(zlozi(r.P, 3, Int16Array, 32767 / naj)));
    prim.setAttribute("NORMAL", aN.clone().setArray(zlozi(r.N, 3, Int16Array, 32767)));
    if (aB) prim.setAttribute("COLOR_0", aB.clone().setArray(zlozi(r.B, 4, Uint8Array, 255)));
    prim.setIndices(aI.clone().setArray(n > 65534 ? r.I : Uint16Array.from(r.I)));
  }
  for (const a of doc.getRoot().listAccessors()) if (a.listParents().every((x) => x === doc.getRoot())) a.dispose();
  await io.write(pot, doc);
  console.log(`${rel}: ${t0} → ${t1} trikotnikov, ${prej} → ${fs.statSync(pot).size} B`);
}

if (process.argv[1] === fileURLToPath(import.meta.url)) {
  const [sistem, samoMapa] = process.argv.slice(2);
  if (!(sistem in PRAG)) throw new Error("Zagon: node scripts/atlas/telo/zaobli.mjs <okostje|organi|sklepi> [telo|telo-hd]");
  await Promise.all([MeshoptDecoder.ready, MeshoptEncoder.ready]);
  for (const d of samoMapa ? [samoMapa] : ["telo", "telo-hd"]) await datoteka(`${d}/${sistem}.glb`, PRAG[sistem][d]);
}
