// Vrne modelom telesa drugo tkivo, ki ga je prvi izvoz izgubil: bele kite na mišicah, sklepni hrustanec na kosteh in
// šive lobanje. Vir (Z-Anatomy) ima material na ploskev, naši GLB pa enega na strukturo; ko je imela mišica več ploskev
// na kiti kot na trebuhu, je bila v aplikaciji cela bela (npr. trapezasta mišica).
//
// Podatek gre v barvo oglišč COLOR_0 (RGBA8), kjer je bila doslej samo siva zapečena okluzija:
//   R = okluzija (nespremenjena), A = 255 osnovno tkivo … 0 drugo tkivo (kita, sklepni hrustanec, zobna korenina),
//   mišice: G, B = prečni koordinati vlaken (128 = sredina; vlakna.py), kosti: G = 255 brez šiva … 0 šiv.
// Oblika, normale in indeksi ostanejo bajt za bajtom isti: v datoteki se zamenjajo samo pogledi medpomnilnika z barvo.
//
// Zagon: python scripts/atlas/telo/izvleci_materiale.py -- <Startup.blend> <mapa>
//        python scripts/atlas/telo/vlakna.py <mapa>
//        node scripts/atlas/telo/drugo_tkivo.mjs <mapa> <misice|okostje> [telo|telo-hd]     (ponovljivo)
//        node scripts/atlas/telo/drugo_tkivo.mjs <mapa> materiali     (popravi material v atlas-strukture.json)
// Mapa <mapa> dobi še izvid-<sistem>-<mapa modelov>.json: delež drugega tkiva po strukturah (za material v atlas-strukture.json).
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { NodeIO } from "@gltf-transform/core";
import { ALL_EXTENSIONS } from "@gltf-transform/extensions";
import { MeshoptDecoder, MeshoptEncoder } from "meshoptimizer";

const KOREN = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..", "..");
const MODELI = path.join(KOREN, "public", "3d", "modeli");
const DRUGO = { misice: /^Tendon/, okostje: /^(Cartilage|Teeth-roots|Dentine)/ };
const SIV = /^Suture/;
// Aponevroza trebušnih mišic: ob sredini (nad premo trebušno mišico) in pod višino črevničnih grebenov je bela kitna
// plošča. V viru ta del nima svojega materiala, zato je meja podana: rob preme trebušne mišice (m od sredine, po višini).
const APONEVROZA = /^(External abdominal oblique|Internal abdominal oblique|Transversus abdominis)/;
const gladko = (a, b, x) => ((x = Math.max(0, Math.min(1, (x - a) / (b - a)))), x * x * (3 - 2 * x));
// Spodaj sega čez ves bok samo pri zunanji poševni; notranja poševna in prečna sta tam mesnati. Prečna je zgoraj mesnata
// tudi za premo trebušno mišico: rob se od popka proti rebrom približa sredini (polmesečasta črta).
const premik = { E: (w, rob) => Math.max(0, rob.y - w[1]) * 0.9, I: () => 0, T: (w, rob) => -Math.min(rob.x - 0.018, Math.max(0, w[1] - rob.y - 0.05) * 0.3) };
const aponevroza = (id, w, rob) => (w[2] > rob.z ? 1 - gladko(rob.x - 0.006, rob.x + 0.012, Math.abs(w[0]) - premik[id[0]](w, rob)) : 0);
// Še dva popravka po anatomiji: široka hrbtna mišica izrašča iz ledvene ovojnice (bel trikotnik od prsnih vretenc do
// medenice; v viru le ozek pas), krojaška mišica pa ima zgoraj samo kratko kito (v viru 15 cm).
const POPRAVKI = [
  [/^Latissimus dorsi/, (w, d) => (w[1] < 1.26 ? Math.max(d, 1 - gladko(-0.008, 0.012, Math.abs(w[0]) - 0.012 - Math.max(0, 1.24 - w[1]) * 0.29)) : d)],
  [/^Sartorius/, (w, d) => (w[1] > 0.6 ? d * gladko(0.905, 0.935, w[1]) : d)],
];
// Vir je imenoval zgornji del trapezaste mišice »ascending« in spodnjega »descending«; pravilno (TA2) je obratno.
const IMENA = {
  "Ascending part of trapezius muscle": "Descending part of trapezius muscle",
  "Descending part of trapezius muscle": "Ascending part of trapezius muscle",
};
const KORAK = 0.0012; // razmik vzorcev na ploskvah vira (m)
const GLADI = 0.0016; // polmer glajenja roba med tkivoma (m)

// Vzorci površine vira po strukturi v prostorski mreži: točka in material (0 osnovno, 1 drugo, 2 šiv), u, v.
function vzorci(T, UV, od, n, vrste, korak = KORAK) {
  const x = [];
  for (let t = od; t < od + n; t++) {
    const o = t * 10;
    const v = vrste[T[o + 9]] ?? 0;
    const a = [T[o], T[o + 1], T[o + 2]], b = [T[o + 3], T[o + 4], T[o + 5]], c = [T[o + 6], T[o + 7], T[o + 8]];
    const d = (p, q) => Math.hypot(p[0] - q[0], p[1] - q[1], p[2] - q[2]);
    const k = Math.min(24, Math.max(1, Math.ceil(Math.max(d(a, b), d(b, c), d(c, a)) / korak)));
    for (let i = 0; i < k; i++)
      for (let j = 0; j < k - i; j++) {
        const u = (i + 1 / 3) / k, w = (j + 1 / 3) / k, z = 1 - u - w;
        x.push(a[0] * z + b[0] * u + c[0] * w, a[1] * z + b[1] * u + c[1] * w, a[2] * z + b[2] * u + c[2] * w, v);
        for (let e = 0; e < 2; e++) x.push(UV ? UV[t * 6 + e] * z + UV[t * 6 + 2 + e] * u + UV[t * 6 + 4 + e] * w : 0);
      }
  }
  return Float32Array.from(x);
}

class Mreza {
  constructor(S, celica, gladi = GLADI) {
    this.g = gladi;
    this.S = S;
    this.c = celica;
    this.m = new Map();
    for (let i = 0; i < S.length; i += 6) {
      const k = this.kljuc(Math.floor(S[i] / celica), Math.floor(S[i + 1] / celica), Math.floor(S[i + 2] / celica));
      const l = this.m.get(k);
      if (l) l.push(i);
      else this.m.set(k, [i]);
    }
  }
  kljuc(x, y, z) {
    return ((x + 4096) * 8192 + (y + 4096)) * 8192 + (z + 4096);
  }
  // Uteženi deleži tkiv okrog točke; polmer se širi, dokler ne zajame vzorca.
  delez(p) {
    const { S, c } = this;
    const q = p.map((v) => Math.floor(v / c));
    for (let r = 1; r <= 8; r++) {
      let najD = Infinity;
      const blizu = [];
      for (let i = -r; i <= r; i++) for (let j = -r; j <= r; j++) for (let k = -r; k <= r; k++) {
        for (const s of this.m.get(this.kljuc(q[0] + i, q[1] + j, q[2] + k)) || []) {
          const d = Math.hypot(S[s] - p[0], S[s + 1] - p[1], S[s + 2] - p[2]);
          if (d < najD) najD = d;
          blizu.push(d, s);
        }
      }
      if (!blizu.length || najD > r * c) continue;
      const v = [0, 0, 0];
      let u1 = 0, u2 = 0;
      for (let i = 0; i < blizu.length; i += 2) {
        const e = Math.exp(-(((blizu[i] - najD) / this.g) ** 2)), s = blizu[i + 1];
        v[S[s + 3]] += e;
        u1 += e * S[s + 4];
        u2 += e * S[s + 5];
      }
      const w = v[0] + v[1] + v[2];
      return { drugo: v[1] / w, siv: v[2] / w, u: u1 / w, v: u2 / w, d: najD };
    }
    return null;
  }
}

function preberiGlb(pot) {
  const b = fs.readFileSync(pot);
  const n = b.readUInt32LE(12);
  return { json: JSON.parse(b.subarray(20, 20 + n).toString("utf8")), bin: b.subarray(28 + n, 28 + n + b.readUInt32LE(20 + n)) };
}
function zapisiGlb(pot, json, bin) {
  let j = Buffer.from(JSON.stringify(json), "utf8");
  j = Buffer.concat([j, Buffer.alloc((4 - (j.length % 4)) % 4, 0x20)]);
  const b = Buffer.concat([bin, Buffer.alloc((4 - (bin.length % 4)) % 4)]);
  const g = Buffer.alloc(20);
  g.write("glTF", 0, "latin1");
  g.writeUInt32LE(2, 4);
  g.writeUInt32LE(28 + j.length + b.length, 8);
  g.writeUInt32LE(j.length, 12);
  g.write("JSON", 16, "latin1");
  const h = Buffer.alloc(8);
  h.writeUInt32LE(b.length, 0);
  h.write("BIN\0", 4, "latin1");
  fs.writeFileSync(pot, Buffer.concat([g, j, h, b]));
}

async function datoteka(rel, izvid, T, UV, opis, sirine) {
  const sistem = path.basename(rel, ".glb");
  const pot = path.join(MODELI, rel);
  const doc = await new NodeIO().registerExtensions(ALL_EXTENSIONS).registerDependencies({ "meshopt.decoder": MeshoptDecoder }).read(pot);
  const { json, bin } = preberiGlb(pot);
  // položaji oglišč v prostoru (gltf-transform dekodira meshopt in kvantizacijo)
  const vozlisca = doc.getRoot().listNodes();
  // rob preme trebušne mišice v ravni popka in višina črevničnega grebena (x od sredine, y, z sprednje stene)
  const prema = opis["Rectus abdominis muscle.l"];
  const robPreme = { x: 0, y: 0, z: 0 };
  if (prema) {
    const x = [], y = [];
    let z = Infinity;
    for (let t = prema.od; t < prema.od + prema.n; t++) (x.push(Math.abs(T[t * 10])), y.push(T[t * 10 + 1]), (z = Math.min(z, T[t * 10 + 2])));
    x.sort((a, b) => a - b), y.sort((a, b) => a - b);
    Object.assign(robPreme, { x: x[Math.floor(x.length * 0.97)], y: y[0] + (y.at(-1) - y[0]) * 0.27, z: z - 0.01 });
  }
  const barve = new Map(); // dostopnik barve → { a: Uint8Array, id }
  const nove = []; // deli, ki so si barvo delili, a imajo različno masko: dobijo svoj dostopnik
  let najvecji = 0, brez = 0;
  const bajt = (x) => Math.max(0, Math.min(255, Math.round(x)));
  json.nodes.forEach((nj, ni) => {
    if (nj.mesh === undefined) return;
    const node = vozlisca[ni];
    const id = nj.extras?.zid || nj.name;
    const vir = opis[id];
    const prim = json.meshes[nj.mesh].primitives[0];
    const ai = prim.attributes.COLOR_0;
    if (ai === undefined) return;
    if (!vir) return void brez++;
    const vrste = vir.materiali.map((m) => (SIV.test(m) ? 2 : DRUGO[sistem].test(m) ? 1 : 0));
    // struktura iz samega drugega tkiva (rebrni hrustanec, narastišče): osnovno tkivo je že pravo, maske ni
    const samo = vir.materiali.every((m, i) => vrste[i] === 1 || !m);
    const P = node.getMesh().listPrimitives()[0].getAttribute("POSITION");
    const C = node.getMesh().listPrimitives()[0].getAttribute("COLOR_0");
    const M = node.getWorldMatrix();
    const a = new Uint8Array(P.getCount() * 4).fill(255);
    // drobna mišica (očesna, grlena): glajenje mora biti manjše od njene širine, sicer izgine razlika med snopi
    const sirina = (sirine[id]?.[1] || 1000) / 1000;
    const mr = samo ? null : new Mreza(vzorci(T, UV, vir.od, vir.n, vrste, Math.min(KORAK, sirina / 12)), 0.003, Math.min(GLADI, sirina / 20));
    // Meja s kito je mehka: maska se zgladi čez širši pas kot vlakna (vzorci na večji razdalji, druga mreža).
    const mehko = Math.max(GLADI, Math.min(0.004, sirina / 14));
    const mm = samo || !UV ? mr : new Mreza(vzorci(T, null, vir.od, vir.n, vrste, Math.min(0.0025, sirina / 10)), mehko * 2, mehko);
    const p = [], c = [];
    let s1 = 0, s2 = 0;
    for (let i = 0; i < P.getCount(); i++) {
      C.getElement(i, c);
      a[i * 4] = Math.round(c[0] * 255);
      if (!mr) continue;
      P.getElement(i, p);
      const w = [0, 1, 2].map((k) => M[k] * p[0] + M[4 + k] * p[1] + M[8 + k] * p[2] + M[12 + k]);
      const r = mr.delez(w);
      if (!r) continue;
      if (r.d > najvecji) najvecji = r.d;
      if (mm !== mr) r.drugo = mm.delez(w)?.drugo ?? r.drugo;
      if (APONEVROZA.test(id)) r.drugo = Math.max(r.drugo, aponevroza(id, w, robPreme));
      for (const [re, f] of POPRAVKI) if (re.test(id)) r.drugo = f(w, r.drugo);
      s1 += r.drugo;
      s2 += r.siv;
      if (UV) {
        a[i * 4 + 1] = bajt(128 + r.u);
        a[i * 4 + 2] = bajt(128 + r.v);
      } else a[i * 4 + 1] = 255 - Math.round(r.siv * 255);
      a[i * 4 + 3] = 255 - Math.round(r.drugo * 255);
    }
    // Dela z enako okluzijo sta si doslej delila barvo oglišč (zrcalni par, drobne kosti): z različno masko ne moreta več.
    if (barve.has(ai)) {
      const b = barve.get(ai);
      let r = 0;
      for (let i = 3; i < a.length; i += 4) r += Math.abs(a[i] - b[i]) / 255;
      if (r / P.getCount() > 0.02) nove.push([prim, ai, a]);
    } else barve.set(ai, a);
    const osnovni = vir.materiali.filter((m, i) => m && vrste[i] === 0);
    izvid[id] ||= { osnovno: osnovni[0] || vir.materiali[0] || "", drugo: +(s1 / P.getCount()).toFixed(3), siv: +(s2 / P.getCount()).toFixed(3) };
  });
  // nov BIN: vsi pogledi po vrsti, prepisani samo pogledi z barvo
  const kosi = [];
  let dolzina = 0;
  const dodaj = (b) => {
    const od = dolzina;
    const polni = (4 - (b.length % 4)) % 4;
    kosi.push(b, Buffer.alloc(polni));
    dolzina += b.length + polni;
    return od;
  };
  const poPogledu = new Map();
  for (const [ai, a] of barve) {
    const acc = json.accessors[ai];
    if (!poPogledu.has(acc.bufferView)) poPogledu.set(acc.bufferView, []);
    poPogledu.get(acc.bufferView).push([acc, a]);
  }
  json.bufferViews.forEach((bv, i) => {
    const x = bv.extensions.EXT_meshopt_compression;
    let b = bin.subarray(x.byteOffset || 0, (x.byteOffset || 0) + x.byteLength);
    if (poPogledu.has(i)) {
      const surovo = new Uint8Array(x.count * x.byteStride);
      MeshoptDecoder.decodeGltfBuffer(surovo, x.count, x.byteStride, new Uint8Array(b), x.mode, x.filter);
      if (x.byteStride !== 4) throw new Error(`${rel}: pogled ${i} ni samo barva (korak ${x.byteStride})`);
      for (const [acc, a] of poPogledu.get(i)) surovo.set(a, acc.byteOffset || 0);
      delete x.filter;
      b = Buffer.from(MeshoptEncoder.encodeGltfBuffer(surovo, x.count, x.byteStride, x.mode));
    }
    x.byteOffset = dodaj(Buffer.from(b));
    x.byteLength = b.length;
  });
  for (const [prim, ai, a] of nove) {
    const stari = json.accessors[ai];
    const n = a.length / 4;
    const b = Buffer.from(MeshoptEncoder.encodeGltfBuffer(a, n, 4, "ATTRIBUTES"));
    const nadomestni = json.buffers[1];
    json.bufferViews.push({
      ...json.bufferViews[stari.bufferView], byteOffset: nadomestni.byteLength, byteLength: a.length,
      extensions: { EXT_meshopt_compression: { buffer: 0, byteOffset: dodaj(b), byteLength: b.length, mode: "ATTRIBUTES", byteStride: 4, count: n } },
    });
    nadomestni.byteLength += a.length;
    json.accessors.push({ ...stari, byteOffset: 0, bufferView: json.bufferViews.length - 1 });
    prim.attributes.COLOR_0 = json.accessors.length - 1;
  }
  json.buffers[0].byteLength = dolzina;
  const prej = fs.statSync(pot).size;
  zapisiGlb(pot, json, Buffer.concat(kosi));
  console.log(`${rel}: ${barve.size} delov, brez vira ${brez}, ločena barva ${nove.length}, največji odmik ${(najvecji * 1000).toFixed(1)} mm, ${prej} → ${fs.statSync(pot).size} B`);
}

const [mapa, sistem, samoMapa] = process.argv.slice(2);
if (!mapa || !(sistem in DRUGO || sistem === "materiali")) throw new Error("Zagon: node scripts/atlas/telo/drugo_tkivo.mjs <mapa> <misice|okostje|materiali> [telo|telo-hd]");
if (sistem === "materiali") {
  // Struktura, ki je imela v seznamu material drugega tkiva (kita, hrustanec), čeprav ima v viru tudi osnovno tkivo.
  const pot = path.join(KOREN, "public", "3d", "atlas-strukture.json");
  const vrstice = JSON.parse(fs.readFileSync(pot, "utf8"));
  let n = 0;
  for (const s of Object.keys(DRUGO)) {
    const izvid = JSON.parse(fs.readFileSync(path.join(mapa, `izvid-${s}-telo-hd.json`), "utf8"));
    for (const r of vrstice) {
      const z = r.sistem === s && izvid[r.id];
      if (!z || !z.osnovno || !DRUGO[s].test(r.material) || DRUGO[s].test(z.osnovno) || z.drugo > 0.97) continue;
      console.log(`${r.id}: ${r.material} → ${z.osnovno}`);
      r.material = z.osnovno;
      n++;
    }
  }
  const vlakna = JSON.parse(fs.readFileSync(path.join(mapa, "misice-vlakna.json"), "utf8"));
  for (const r of vrstice) if (r.sistem === "misice" && IMENA[r.ime] && r.id.startsWith(r.ime)) r.ime = IMENA[r.ime];
  for (const r of vrstice) if (r.sistem === "misice" && vlakna[r.id]) r.vl = vlakna[r.id][2]; // število snopov čez mišico
  fs.writeFileSync(pot, JSON.stringify(vrstice));
  console.log(`${n} struktur popravljenih`);
} else {
  await MeshoptDecoder.ready;
  await MeshoptEncoder.ready;
  const beri = (ime) => {
    const b = fs.readFileSync(path.join(mapa, ime));
    return new Float32Array(b.buffer, b.byteOffset, b.length / 4);
  };
  const T = beri(`${sistem}.bin`);
  const UV = sistem === "misice" ? beri("misice-uv.bin") : null;
  const opis = JSON.parse(fs.readFileSync(path.join(mapa, `${sistem}.json`), "utf8"));
  const sirine = UV ? JSON.parse(fs.readFileSync(path.join(mapa, "misice-vlakna.json"), "utf8")) : {};
  for (const d of samoMapa ? [samoMapa] : ["telo", "telo-hd"]) {
    const izvid = {};
    await datoteka(`${d}/${sistem}.glb`, izvid, T, UV, opis, sirine);
    fs.writeFileSync(path.join(mapa, `izvid-${sistem}-${d}.json`), JSON.stringify(izvid));
  }
}
