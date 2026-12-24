// Prostor organa (public/3d/organ-prostor.js): mere iz JSON organa (ravnine prereza, točke, okvir) so v metrih v
// koordinatah GLB. Model se ob nalaganju prestavi v središče svoje škatle; če naknadna obdelava mreže škatlo premakne
// (dograjen aortni lok je središče srca premaknil za 5,5 mm v globino), se rez ne sme premakniti z njo.
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { NodeIO } from "@gltf-transform/core";
import { ALL_EXTENSIONS } from "@gltf-transform/extensions";
import { MeshoptDecoder } from "meshoptimizer";
import * as THREE from "three";
import { prostorOrgana, brezPregrad, zarekPoBlokih } from "../../public/3d/organ-prostor.js";
import { analiziraj } from "../../scripts/atlas/preveri-mreze.mjs";

const KOREN = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
const ORGANI = path.join(KOREN, "public", "3d", "modeli", "organi-3d");

test("prostor organa: ravnina in točka v metrih GLB sta neodvisni od središča škatle in polmera", () => {
  const n = [0.2, -0.3, -1], d = 0.004;
  const l = Math.hypot(...n);
  const tocke = [[0.01, 0.02, -0.03], [0, 0, 0.004], [-0.05, 0.08, 0.02]];
  for (const [c, r] of [[[0, 0, 0], 0.1], [[0.00177, 0.00892, -0.00557], 0.12], [[-0.02, 0.01, 0.03], 0.07]]) {
    const pr = prostorOrgana(c, r);
    const rav = pr.ravnina(n, d);
    assert.ok(Math.abs(Math.hypot(...rav.n) - 1) < 1e-12);
    for (const p of tocke) {
      const q = pr.tocka(p); // kjer je oglišče GLB v enotah modela
      const vModelu = (rav.n[0] * q[0] + rav.n[1] * q[1] + rav.n[2] * q[2] + rav.d) * r; // razdalja do ravnine, nazaj v metrih
      const vGLB = (n[0] * p[0] + n[1] * p[1] + n[2] * p[2] + d) / l;
      assert.ok(Math.abs(vModelu - vGLB) < 1e-12, `razdalja do ravnine ${vModelu} ≠ ${vGLB} pri središču ${c}`);
    }
    // sprejme tudi { x, y, z } (THREE.Vector3)
    assert.deepEqual(prostorOrgana({ x: c[0], y: c[1], z: c[2] }, r).tocka(tocke[0]), pr.tocka(tocke[0]));
  }
});

test("organ.js mere iz JSON pretvarja s prostorom organa (ne samo z merilom)", () => {
  const src = fs.readFileSync(path.join(KOREN, "public", "3d", "organ.js"), "utf8");
  assert.match(src, /prostor\.ravnina\(r\.n, r\.d/);
  assert.match(src, /prostor\.tocka\(d\.tocka\)/);
  // okvir: središče v metrih GLB (privzeto središče škatle), po potrebi premaknjeno na ravnino reza, nato prostor.tocka
  assert.match(src, /o\.sredisce \|\| prostor\.sredisce/);
  assert.match(src, /sredisce: prostor\.tocka\(c\)/);
  assert.doesNotMatch(src, /r\.d \|\| 0\) \* s\b/);
  assert.doesNotMatch(src, /\.map\(\(\w+\) => \w+ \* s\)/, "mera v metrih pomnožena samo z merilom");
});

// Oglišča vozlišč v svetovnih koordinatah GLB.
async function oglisca(datoteka, imena) {
  await MeshoptDecoder.ready;
  const io = new NodeIO().registerExtensions(ALL_EXTENSIONS).registerDependencies({ "meshopt.decoder": MeshoptDecoder });
  const doc = await io.read(datoteka);
  const out = [];
  const el = [0, 0, 0];
  for (const node of doc.getRoot().listNodes()) {
    const mesh = node.getMesh();
    if (!mesh || (imena && !imena.includes(node.getName()))) continue;
    const M = node.getWorldMatrix();
    for (const p of mesh.listPrimitives()) {
      const pos = p.getAttribute("POSITION");
      for (let i = 0; i < pos.getCount(); i++) {
        pos.getElement(i, el);
        out.push([M[0] * el[0] + M[4] * el[1] + M[8] * el[2] + M[12], M[1] * el[0] + M[5] * el[1] + M[9] * el[2] + M[13], M[2] * el[0] + M[6] * el[1] + M[10] * el[2] + M[14]]);
      }
    }
  }
  return out;
}
const delezPred = (tocke, r) => {
  const l = Math.hypot(...r.n);
  return tocke.filter((p) => (r.n[0] * p[0] + r.n[1] * p[1] + r.n[2] * p[2] + (r.d || 0)) / l > 0).length / tocke.length;
};

test("vsak organ s prerezom: ravnina gre skozi model", async () => {
  for (const f of fs.readdirSync(ORGANI).filter((x) => x.endsWith(".json"))) {
    const j = JSON.parse(fs.readFileSync(path.join(ORGANI, f), "utf8"));
    if (!j.prerez?.ravnine) continue;
    const t = await oglisca(path.join(ORGANI, f.replace(".json", ".glb")));
    for (const r of j.prerez.ravnine) {
      const d = delezPred(t, r);
      assert.ok(d > 0.1 && d < 0.9, `${f}: ravnina prereza je izven modela (delež ${d.toFixed(2)})`);
    }
  }
});

test("pregrada na stiku: par nasprotno navitih trikotnikov z istimi oglišči odpade, drugo ostane", () => {
  // dva tetraedra s skupno ploskvijo (0, 1, 2): vsak je zaprt, skupna ploskev je v obeh, nasprotno navita
  const p = Float32Array.from([0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, /* drugi */ 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, -1]);
  const idx = Uint32Array.from([0, 2, 1, 0, 1, 3, 1, 2, 3, 2, 0, 3, /* drugi */ 4, 5, 6, 4, 7, 5, 5, 7, 6, 6, 7, 4]);
  const nov = brezPregrad(p, idx);
  assert.equal(nov.length, idx.length - 6);
  assert.deepEqual([...nov], [0, 1, 3, 1, 2, 3, 2, 0, 3, 4, 7, 5, 5, 7, 6, 6, 7, 4]);
  const r = analiziraj(Float64Array.from(p), nov);
  assert.equal(r.odprtiRobovi, 0, "unija brez pregrade mora ostati zaprta");
  // enako navit dvojnik (ista ploskev dvakrat) ni pregrada
  assert.equal(brezPregrad(p.slice(0, 12), Uint32Array.from([0, 1, 2, 0, 1, 2])), null);
  assert.equal(brezPregrad(p.slice(0, 12), idx.slice(0, 12)), null);
});

test("žarek po blokih (tkivo.naRezu) vrne iste zadetke kot pregled vseh trikotnikov, tudi pri obeh straneh", () => {
  const g = new THREE.TorusKnotGeometry(1, 0.3, 200, 24); // 9600 trikotnikov, žarek jih seka do 6-krat
  for (const side of [THREE.FrontSide, THREE.DoubleSide]) {
    const m = new THREE.Mesh(g, new THREE.MeshBasicMaterial({ side }));
    m.position.set(0.2, -0.1, 0.3);
    m.rotation.set(0.3, 0.5, 0.1);
    m.scale.setScalar(1.3);
    m.updateMatrixWorld(true);
    let zadetih = 0;
    for (let i = 0; i < 400; i++) {
      const k = i * 2.399963, y = 1 - (2 * (i + 0.5)) / 400, r = Math.sqrt(1 - y * y), izvor = new THREE.Vector3(5 * r * Math.cos(k), 5 * y, 5 * r * Math.sin(k));
      const cilj = new THREE.Vector3(Math.sin(i), Math.cos(i * 1.7), Math.sin(i * 0.7)), rc = new THREE.Raycaster(izvor, cilj.sub(izvor).normalize());
      const vsi = [], bloki = [];
      m.raycast(rc, vsi);
      zarekPoBlokih.call(m, rc, bloki, THREE.Mesh.prototype.raycast);
      const kl = (h) => h.map((x) => `${x.faceIndex}:${x.distance.toFixed(9)}`).sort();
      assert.deepEqual(kl(bloki), kl(vsi));
      zadetih += vsi.length;
    }
    assert.ok(zadetih > 200, `zadetkov ${zadetih}`);
    assert.equal(m.geometry, g, "geometrija mreže ostane");
  }
});
