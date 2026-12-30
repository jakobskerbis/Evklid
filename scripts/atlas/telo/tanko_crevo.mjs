// Pomočnik za tanko_crevo.py: izvozi trikotnike plasti telesa in vstavi novo črevo v organi.glb ter atlas-strukture.json.
//
// Zagon: node scripts/atlas/telo/tanko_crevo.mjs izvoz <mapa> [organi.glb]    (organi.glb z oglatim črevesom vira, ki pove,
//        kje v trebuhu leži črevo: git show 08fbd431c:public/3d/modeli/telo/organi.glb; brez njega velja sedanje črevo)
//        node scripts/atlas/telo/tanko_crevo.mjs vstavi <mapa>
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { NodeIO } from "@gltf-transform/core";
import { ALL_EXTENSIONS } from "@gltf-transform/extensions";
import { MeshoptDecoder, MeshoptEncoder } from "meshoptimizer";

const D3 = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..", "..", "public", "3d");
const [nacin, mapa, izvirnik] = process.argv.slice(2);
if (!["izvoz", "vstavi"].includes(nacin) || !mapa) throw new Error("Zagon: node scripts/atlas/telo/tanko_crevo.mjs <izvoz|vstavi> <mapa>");
await Promise.all([MeshoptDecoder.ready, MeshoptEncoder.ready]);
const io = new NodeIO().registerExtensions(ALL_EXTENSIONS).registerDependencies({ "meshopt.decoder": MeshoptDecoder, "meshopt.encoder": MeshoptEncoder });
const zid = (n) => n.getExtras().zid || n.getName();

if (nacin === "izvoz") {
  fs.mkdirSync(mapa, { recursive: true });
  for (const s of ["organi", "okostje", "misice", "zile", "sklepi", "zenski"]) {
    const doc = await io.read(s === "organi" && izvirnik ? izvirnik : path.join(D3, "modeli", "telo", `${s}.glb`));
    const kosi = [], kazalo = {};
    let od = 0;
    for (const n of doc.getRoot().listNodes()) {
      const p = n.getMesh()?.listPrimitives()[0];
      if (!p) continue;
      const P = p.getAttribute("POSITION"), I = p.getIndices().getArray(), M = n.getWorldMatrix(), a = new Float32Array(I.length * 3), e = [];
      I.forEach((v, i) => { P.getElement(v, e); for (let k = 0; k < 3; k++) a[i * 3 + k] = M[k] * e[0] + M[4 + k] * e[1] + M[8 + k] * e[2] + M[12 + k]; });
      kazalo[zid(n)] = [od, I.length / 3];
      od += I.length / 3;
      kosi.push(Buffer.from(a.buffer));
    }
    fs.writeFileSync(path.join(mapa, `${s}.bin`), Buffer.concat(kosi));
    fs.writeFileSync(path.join(mapa, `${s}.json`), JSON.stringify(kazalo));
  }
} else {
  const crevo = JSON.parse(fs.readFileSync(path.join(mapa, "crevo.json"), "utf8"));
  const skatla = ({ P }) => {
    const lo = [Infinity, Infinity, Infinity], hi = [-Infinity, -Infinity, -Infinity];
    P.forEach((v, i) => { lo[i % 3] = Math.min(lo[i % 3], v); hi[i % 3] = Math.max(hi[i % 3], v); });
    return { c: lo.map((v, k) => (v + hi[k]) / 2), r: Math.max(...hi.map((v, k) => v - lo[k])) };
  };
  for (const [m, deli] of Object.entries(crevo)) {
    const pot = path.join(D3, "modeli", m, "organi.glb"), doc = await io.read(pot), koren = doc.getRoot();
    const tesce = koren.listNodes().find((n) => zid(n) === "Jejunum");
    for (const id of ["Mesentery", "Ileum", "Jejunum"]) {
      const g = deli[id], { c, r } = skatla(g), s = r / 2, n = g.A.length;
      let node = koren.listNodes().find((x) => zid(x) === id);
      if (!node) {
        node = doc.createNode(`${id}.001`).setExtras({ ...tesce.getExtras(), zid: id });
        node.setMesh(doc.createMesh(`${id}.001`).addPrimitive(tesce.getMesh().listPrimitives()[0].clone()));
        (tesce.getParentNode() || koren.listScenes()[0]).addChild(node);
      }
      const p = node.getMesh().listPrimitives()[0], I = Uint32Array.from(g.I), [nova, st] = MeshoptEncoder.reorderMesh(I, true, true);
      const P = new Int16Array(st * 3), N = new Int16Array(st * 3), B = new Uint8Array(st * 4).fill(255);
      for (let i = 0; i < n; i++) {
        for (let k = 0; k < 3; k++) {
          P[nova[i] * 3 + k] = Math.round(((g.P[i * 3 + k] - c[k]) / s) * 32767);
          N[nova[i] * 3 + k] = Math.round(g.N[i * 3 + k] * 32767);
          B[nova[i] * 4 + k] = Math.round(g.A[i] * 255);
        }
        if (g.T) for (const v of [1, 2]) B[nova[i] * 4 + v] = g.T[i] === v ? 0 : 255; // žile oporka: G = 0 arterija, B = 0 vena (tkiva-vzorci.js)
      }
      for (const [ime, a] of [["POSITION", P], ["NORMAL", N], ["COLOR_0", B]]) p.setAttribute(ime, p.getAttribute(ime).clone().setArray(a));
      p.setIndices(p.getIndices().clone().setArray(Uint16Array.from(I)));
      node.setTranslation(c).setScale([s, s, s]).setRotation([0, 0, 0, 1]);
    }
    for (const a of koren.listAccessors()) if (a.listParents().every((x) => x === koren)) a.dispose();
    await io.write(pot, doc);
    console.log(`${m}/organi.glb: ${fs.statSync(pot).size} B`);
  }
  const pot = path.join(D3, "atlas-strukture.json"), vrstice = JSON.parse(fs.readFileSync(pot, "utf8")).filter((x) => x.id !== "Ileum" && x.id !== "Mesentery");
  const j = vrstice.findIndex((x) => x.id === "Jejunum");
  const lega = (id) => { const { c, r } = skatla(crevo["telo-hd"][id]); return { c: c.map((v) => +v.toFixed(4)), r: +r.toFixed(4) }; };
  vrstice.splice(j, 1, { ...vrstice[j], ...lega("Jejunum") }, { ...vrstice[j], id: "Ileum", ime: "Ileum", ...lega("Ileum") }, { ...vrstice[j], id: "Mesentery", ime: "Mesentery", material: "Mesentery", pot: vrstice.find((x) => x.id === "Mesocolon").pot, ...lega("Mesentery") });
  fs.writeFileSync(pot, JSON.stringify(vrstice));
}
