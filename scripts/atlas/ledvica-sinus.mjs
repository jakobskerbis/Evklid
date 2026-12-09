// Ledvični sinus (krog r4): votli sistem (male čašice okoli papil → 3 velike čašice → lijakast meh → sečevod) ter
// ledvična arterija in vena z vejami (segmentne v sinusu, medlobarne v ledvičnih stebrih, ločne ob osnovah piramid)
// zamenjajo mreže »Evklid renal pelvis and calyces«, »Renal artery«, »Renal vein« v ledvica.glb in ledvica-telefon.glb.
// Geometrija: scripts/atlas/ledvica-sinus.py (SDF + marching cubes) iz naslikanih piramid ledvica.json
// (tkiva.skorja.rezPiramide.seznam: vrh = papila) in vrha sečevoda v GLB; tu poenostavitev (meshoptimizer),
// normale in kvantizacija (KHR_mesh_quantization, kot organi.mjs). Teksture pečenja teh delov ne berejo
// (ledvica.json: meh/arterija/vena `orm: false`, `normala: 0`).
// Zagon: node scripts/atlas/ledvica-sinus.mjs [--suho]
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { spawnSync } from "node:child_process";
import { fileURLToPath } from "node:url";
import { NodeIO } from "@gltf-transform/core";
import { ALL_EXTENSIONS } from "@gltf-transform/extensions";
import { MeshoptSimplifier } from "meshoptimizer";
import { preberi } from "./zile-mreza.mjs";

const TU = path.dirname(fileURLToPath(import.meta.url));
const ORGANI = path.join(TU, "..", "..", "public", "3d", "modeli", "organi-3d");
const suho = process.argv.includes("--suho");
const j = JSON.parse(fs.readFileSync(path.join(ORGANI, "ledvica.json"), "utf8"));
const rv = j.prerez.ravnine[0];
const z0 = -rv.d / rv.n[2]; // ravnina n·p + d = 0, n = (0, 0, −1)
// ciljno število trikotnikov (računalnik, telefon)
// krog r5: daljši drevesi (par žil v vsakem stebru) s tanko steno (0,17–0,2 mm) potrebujeta več trikotnikov
const CILJ = { meh: [16000, 6000], arterija: [15000, 11000], vena: [15000, 11000] };

const io = new NodeIO().registerExtensions(ALL_EXTENSIONS);
const doc = await io.read(path.join(ORGANI, "ledvica.glb"));
const uNode = doc.getRoot().listNodes().find((n) => n.getExtras()?.tkivo === "secevod");
const U = preberi(uNode, uNode.getMesh().listPrimitives()[0]).P;

// vrh sečevoda: os iz zgornjih 7 mm (glavna komponenta), središče in polmer sredine stene zgornjega obroča
function vrhSecevoda(P) {
  const T = [];
  for (let i = 0; i < P.length; i += 3) T.push([P[i], P[i + 1], P[i + 2]]);
  const ymax = Math.max(...T.map((p) => p[1]));
  const S = T.filter((p) => p[1] > ymax - 0.007);
  const c = [0, 1, 2].map((k) => S.reduce((s, p) => s + p[k], 0) / S.length);
  let a = [0.7, 0.7, 0]; // potenčna metoda za glavno os
  for (let it = 0; it < 50; it++) {
    const b = [0, 0, 0];
    for (const p of S) {
      const d = [p[0] - c[0], p[1] - c[1], p[2] - c[2]], t = d[0] * a[0] + d[1] * a[1] + d[2] * a[2];
      for (let k = 0; k < 3; k++) b[k] += d[k] * t;
    }
    const l = Math.hypot(...b);
    a = b.map((x) => x / l);
  }
  if (a[1] < 0) a = a.map((x) => -x);
  const t = (p) => (p[0] - c[0]) * a[0] + (p[1] - c[1]) * a[1] + (p[2] - c[2]) * a[2];
  const tm = Math.max(...T.map(t));
  const R = T.filter((p) => t(p) > tm - 0.0004);
  const cc = [0, 1, 2].map((k) => R.reduce((s, p) => s + p[k], 0) / R.length);
  const r = R.map((p) => { const d = [p[0] - cc[0], p[1] - cc[1], p[2] - cc[2]], s = d[0] * a[0] + d[1] * a[1] + d[2] * a[2]; return Math.hypot(d[0] - s * a[0], d[1] - s * a[1], d[2] - s * a[2]); });
  return { c: [cc[0], cc[1], z0], os: [a[0], a[1], 0].map((x) => x / Math.hypot(a[0], a[1])), r: (Math.min(...r) + Math.max(...r)) / 2 };
}
const sec = vrhSecevoda(U);
console.log("[sinus] vrh sečevoda (mm):", sec.c.map((x) => (x * 1000).toFixed(2)).join(", "), "os", sec.os.map((x) => x.toFixed(3)).join(", "), "polmer sredine stene", (sec.r * 1000).toFixed(2));

const tmp = fs.mkdtempSync(path.join(os.tmpdir(), "ledvica-sinus-"));
fs.writeFileSync(path.join(tmp, "vhod.json"), JSON.stringify({ z0, piramide: j.tkiva.skorja.rezPiramide.seznam, secevod: sec, voksel: 0.00015 }));
// LEDVICA_SINUS_VHOD=<datoteka>: vhod za Python shrani tudi tja (predogled rezine: python3 -I ledvica-sinus.py <vhod> - <slika.png>)
if (process.env.LEDVICA_SINUS_VHOD) fs.copyFileSync(path.join(tmp, "vhod.json"), process.env.LEDVICA_SINUS_VHOD);
// LEDVICA_SINUS_IZHOD=<datoteka>: izhod Pythona shrani tja (ali ga, če obstaja, ponovno uporabi; poskusi poenostavitve)
const shranjen = process.env.LEDVICA_SINUS_IZHOD;
if (!(shranjen && fs.existsSync(shranjen))) {
  const r = spawnSync("python3", ["-I", path.join(TU, "ledvica-sinus.py"), path.join(tmp, "vhod.json"), path.join(tmp, "izhod.json")], { stdio: "inherit" });
  if (r.status !== 0) process.exit(1);
  if (shranjen) fs.copyFileSync(path.join(tmp, "izhod.json"), shranjen);
}
const mreze = JSON.parse(fs.readFileSync(shranjen && fs.existsSync(shranjen) ? shranjen : path.join(tmp, "izhod.json"), "utf8"));
fs.rmSync(tmp, { recursive: true, force: true });
await MeshoptSimplifier.ready;

// varjenje (marching cubes ima skupna oglišča; varimo vseeno do 1 µm), poenostavitev, stiskanje oglišč, normale
function obdelaj(m, cilj, odprta = false) {
  const P = m.P, F = m.F;
  const kljuc = new Map(), pos = [], map = new Uint32Array(P.length / 3);
  for (let i = 0; i < P.length / 3; i++) {
    const k = `${Math.round(P[i * 3] * 1e6)},${Math.round(P[i * 3 + 1] * 1e6)},${Math.round(P[i * 3 + 2] * 1e6)}`;
    if (!kljuc.has(k)) (kljuc.set(k, pos.length / 3), pos.push(P[i * 3], P[i * 3 + 1], P[i * 3 + 2]));
    map[i] = kljuc.get(k);
  }
  // izrojeni trikotniki (oglišče marching cubes točno na vozlišču mreže: po varjenju dve enaki oglišči) in podvojeni
  // trikotniki odpadejo, sicer so v robovih s tremi ploskvami
  const ost = [], videni = new Set();
  for (let t = 0; t < F.length; t += 3) {
    const a = map[F[t]], b = map[F[t + 1]], c = map[F[t + 2]];
    if (a === b || b === c || a === c) continue;
    const k = [a, b, c].sort((x, y) => x - y).join(",");
    if (videni.has(k)) continue;
    videni.add(k); ost.push(a, b, c);
  }
  const idx = Uint32Array.from(ost);
  const posF = new Float32Array(pos);
  // poenostavitev lahko v tankih stenah pusti rob s tremi ploskvami: poskusimo več ciljev in vzamemo prvega brez njih
  const vec2 = (I) => { const r = new Map(); for (let t = 0; t < I.length; t += 3) for (let k = 0; k < 3; k++) { const a = I[t + k], b = I[t + ((k + 1) % 3)], e = a < b ? a * 1e7 + b : b * 1e7 + a; r.set(e, (r.get(e) || 0) + 1); } return [...r.values()].filter((x) => x > 2).length; };
  let nov = null, najm = Infinity;
  if (process.env.LEDVICA_SINUS_IZHOD) { const r = new Map(); for (let t = 0; t < idx.length; t += 3) for (let k = 0; k < 3; k++) { const a = idx[t + k], b = idx[t + ((k + 1) % 3)], e = a < b ? a * 1e7 + b : b * 1e7 + a; r.set(e, (r.get(e) || 0) + 1); } for (const [e, n] of r) if (n > 2) { const a = Math.floor(e / 1e7); console.log("[sinus]   rob s", n, "ploskvami pri (mm)", [0, 1, 2].map((k) => (posF[a * 3 + k] * 1000).toFixed(2)).join(", ")); } }
  // napaka 0,003 (relativno) lahko ustavi poenostavitev pod ciljem – tedaj so vsi cilji enaki: poskusimo še 0,002, 0,0045
  for (const napaka of [0.003, 0.002, 0.0045]) {
    for (const f of [1, 0.97, 1.03, 0.94, 1.06, 0.91, 1.09, 0.88, 1.12, 1.16, 1.2, 1.25, 0.85, 0.82, 1.3, 1.35, 1.4]) {
      for (const zast of [[], ["LockBorder"]]) {
        const [kand] = MeshoptSimplifier.simplify(idx, posF, 3, Math.min(idx.length, Math.round(Math.min(cilj * f, 19900)) * 3), napaka, zast);
        const v = vec2(kand);
        if (v < najm) (najm = v, nov = kand);
        if (!v) break;
      }
      if (!najm) break;
    }
    if (!najm) break;
  }
  if (odprta) {
    // konec meha v svetlini sečevoda je odprt: ploskve z vsemi oglišči pod ravnino 2,2 mm pod vrhom sečevoda odpadejo
    // (rob luknje leži v steni sečevoda, pregledovalnik obris skleni brez obrobe)
    const c0 = sec.c.map((x, k) => x - sec.os[k] * 0.0022), pod = (v) => (posF[v * 3] - c0[0]) * sec.os[0] + (posF[v * 3 + 1] - c0[1]) * sec.os[1] + (posF[v * 3 + 2] - c0[2]) * sec.os[2] < 0;
    const ost = [];
    for (let t = 0; t < nov.length; t += 3) if (!(pod(nov[t]) && pod(nov[t + 1]) && pod(nov[t + 2]))) ost.push(nov[t], nov[t + 1], nov[t + 2]);
    nov = Uint32Array.from(ost);
    // rob odprtine redčimo (vsako drugo oglišče zanke se zlije s sosedom), dokler ima zanka več kot 20 robov
    for (let krog = 0; krog < 3; krog++) {
      const st = new Map(), kl = (a, b) => (a < b ? a * 1e7 + b : b * 1e7 + a);
      for (let t = 0; t < nov.length; t += 3) for (let k = 0; k < 3; k++) { const a = nov[t + k], b = nov[t + ((k + 1) % 3)], e = kl(a, b); const x = st.get(e); st.set(e, x ? null : [a, b]); }
      const nasl = new Map();
      for (const v of st.values()) if (v) nasl.set(v[0], v[1]);
      if (nasl.size <= 20) break; // krog r5: ≤ 20 (izhodišče preveri-mreze: 20 odprtih robov)
      const zac = nasl.keys().next().value, zanka = [zac];
      for (let v = nasl.get(zac); v !== zac && v != null && zanka.length <= nasl.size; v = nasl.get(v)) zanka.push(v);
      if (zanka.length !== nasl.size) break; // več zank ali neurejen rob: ne redčimo
      const prej = new Map();
      for (let i = 1; i + 1 < zanka.length; i += 2) prej.set(zanka[i], zanka[i - 1]);
      const ost2 = [];
      for (let t = 0; t < nov.length; t += 3) {
        const a = prej.get(nov[t]) ?? nov[t], b = prej.get(nov[t + 1]) ?? nov[t + 1], c = prej.get(nov[t + 2]) ?? nov[t + 2];
        if (a !== b && b !== c && a !== c) ost2.push(a, b, c);
      }
      if (vec2(ost2)) break; // zlitje bi dalo rob s tremi ploskvami: obdržimo prejšnji rob
      nov = Uint32Array.from(ost2);
    }
  }
  if (najm && odprta) {
    // odprta mreža (meh, odprt v sečevod): ploskve ob robovih s tremi ploskvami odpadejo (nekaj odprtih robov več)
    const st = new Map(), kl = (a, b) => (a < b ? a * 1e7 + b : b * 1e7 + a);
    for (let t = 0; t < nov.length; t += 3) for (let k = 0; k < 3; k++) { const e = kl(nov[t + k], nov[t + ((k + 1) % 3)]); st.set(e, (st.get(e) || 0) + 1); }
    const ost = [];
    for (let t = 0; t < nov.length; t += 3) if (![0, 1, 2].some((k) => st.get(kl(nov[t + k], nov[t + ((k + 1) % 3)])) > 2)) ost.push(nov[t], nov[t + 1], nov[t + 2]);
    nov = Uint32Array.from(ost);
  }
  // stiskanje
  const upor = new Int32Array(posF.length / 3).fill(-1), P2 = [];
  const I2 = new Uint32Array(nov.length);
  for (let i = 0; i < nov.length; i++) {
    const v = nov[i];
    if (upor[v] < 0) (upor[v] = P2.length / 3, P2.push(posF[v * 3], posF[v * 3 + 1], posF[v * 3 + 2]));
    I2[i] = upor[v];
  }
  const robovi = new Map();
  for (let t = 0; t < I2.length; t += 3) for (let k = 0; k < 3; k++) { const a = I2[t + k], b = I2[t + ((k + 1) % 3)], e = a < b ? `${a},${b}` : `${b},${a}`; robovi.set(e, (robovi.get(e) || 0) + 1); }
  console.log(`[sinus]   robov z > 2 ploskvama: ${[...robovi.values()].filter((x) => x > 2).length}, odprtih: ${[...robovi.values()].filter((x) => x === 1).length}`);
  const N = new Float32Array(P2.length);
  for (let t = 0; t < I2.length; t += 3) {
    const [a, b, c] = [I2[t], I2[t + 1], I2[t + 2]];
    const e1 = [0, 1, 2].map((k) => P2[b * 3 + k] - P2[a * 3 + k]), e2 = [0, 1, 2].map((k) => P2[c * 3 + k] - P2[a * 3 + k]);
    const n = [e1[1] * e2[2] - e1[2] * e2[1], e1[2] * e2[0] - e1[0] * e2[2], e1[0] * e2[1] - e1[1] * e2[0]];
    for (const v of [a, b, c]) for (let k = 0; k < 3; k++) N[v * 3 + k] += n[k];
  }
  for (let i = 0; i < N.length; i += 3) {
    const l = Math.hypot(N[i], N[i + 1], N[i + 2]) || 1;
    N[i] /= l; N[i + 1] /= l; N[i + 2] /= l;
  }
  return { P: P2, N, I: I2 };
}

const IMENA = { meh: "meh", arterija: "arterija", vena: "vena" };
for (const [datoteka, ti] of [["ledvica.glb", 0], ["ledvica-telefon.glb", 1]]) {
  const d = ti === 0 ? doc : await io.read(path.join(ORGANI, datoteka));
  const buf = d.getRoot().listBuffers()[0];
  for (const [ime, tkivo] of Object.entries(IMENA)) {
    const node = d.getRoot().listNodes().find((n) => n.getExtras()?.tkivo === tkivo);
    const m = obdelaj(mreze[ime], CILJ[ime][ti], ime === "meh");
    const lo = [1e9, 1e9, 1e9], hi = [-1e9, -1e9, -1e9];
    for (let i = 0; i < m.P.length; i++) (lo[i % 3] = Math.min(lo[i % 3], m.P[i])), (hi[i % 3] = Math.max(hi[i % 3], m.P[i]));
    const c = lo.map((x, k) => (x + hi[k]) / 2), h = Math.max(...lo.map((x, k) => (hi[k] - x) / 2));
    const n = m.P.length / 3;
    const qP = new Int16Array(n * 3), qN = new Int8Array(n * 3), uv = new Uint16Array(n * 2), col = new Uint8Array(n * 4).fill(255);
    for (let i = 0; i < n * 3; i++) {
      qP[i] = Math.round(((m.P[i] - c[i % 3]) / h) * 32767);
      qN[i] = Math.round(m.N[i] * 127);
    }
    const prim = node.getMesh().listPrimitives()[0];
    if (ime === "meh" && !node.getExtras().izvozSkatla) {
      // škatla izvoženega meha (GLB): ledvica-piramide.mjs iz nje preračuna koordinate izpisa izvoza (Blender → GLB)
      const { P } = preberi(node, prim), l = [1e9, 1e9, 1e9], v = [-1e9, -1e9, -1e9];
      for (let i = 0; i < P.length; i++) (l[i % 3] = Math.min(l[i % 3], P[i])), (v[i % 3] = Math.max(v[i % 3], P[i]));
      node.setExtras({ ...node.getExtras(), izvozSkatla: [...l, ...v].map((x) => +x.toFixed(7)) });
    }
    const stari = prim.listAttributes().concat([prim.getIndices()]);
    prim.setAttribute("POSITION", d.createAccessor().setType("VEC3").setArray(qP).setNormalized(true).setBuffer(buf));
    prim.setAttribute("NORMAL", d.createAccessor().setType("VEC3").setArray(qN).setNormalized(true).setBuffer(buf));
    prim.setAttribute("TEXCOORD_0", d.createAccessor().setType("VEC2").setArray(uv).setNormalized(true).setBuffer(buf));
    prim.setAttribute("COLOR_0", d.createAccessor().setType("VEC4").setArray(col).setNormalized(true).setBuffer(buf));
    prim.setIndices(d.createAccessor().setType("SCALAR").setArray(n > 65535 ? m.I : Uint16Array.from(m.I)).setBuffer(buf));
    for (const a of stari) if (a && a.listParents().length <= 1) a.dispose();
    node.setTranslation(c).setRotation([0, 0, 0, 1]).setScale([h, h, h]);
    console.log(`[sinus] ${datoteka} ${ime}: ${m.I.length / 3} trikotnikov, ${n} oglišč`);
  }
  if (!suho) {
    await io.write(path.join(ORGANI, datoteka), d);
    console.log(`[sinus] ${datoteka}: ${fs.statSync(path.join(ORGANI, datoteka)).size} B`);
  }
}
