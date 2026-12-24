// Tkiva v atlasu telesa: kite na mišicah, hrustanec na kosteh in snopi vlaken so zapisani v barvi oglišč (COLOR_0:
// R okluzija, G in B prečni koordinati vlaken ali šiv, A osnovno tkivo); scripts/atlas/telo/drugo_tkivo.mjs.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { NodeIO } from "@gltf-transform/core";
import { ALL_EXTENSIONS } from "@gltf-transform/extensions";
import { MeshoptDecoder } from "meshoptimizer";
import { vzorecTkiva } from "../../public/3d/tkiva-vzorci.js";

const ROOT = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
const vrstice = JSON.parse(fs.readFileSync(path.join(ROOT, "public/3d/atlas-strukture.json"), "utf8"));
// Edine strukture med mišicami, ki so res samo kita ali ovojnica iz veziva.
const SAMO_KITA = /^(Common tendinous ring|Trochlea|Epicranial aponeurosis|Tendon of |Calcaneal tendon|Iliotibial tract|Tendinous arch)/;

async function barve(rel) {
  await MeshoptDecoder.ready;
  const doc = await new NodeIO().registerExtensions(ALL_EXTENSIONS).registerDependencies({ "meshopt.decoder": MeshoptDecoder }).read(path.join(ROOT, "public/3d/modeli", rel));
  const izid = new Map();
  for (const n of doc.getRoot().listNodes()) {
    const c = n.getMesh()?.listPrimitives()[0].getAttribute("COLOR_0");
    if (c) izid.set(n.getExtras()?.zid || n.getName(), c.getArray());
  }
  return izid;
}
const delez = (a, k, pogoj) => {
  let n = 0;
  for (let i = k; i < a.length; i += 4) if (pogoj(a[i])) n++;
  return n / (a.length / 4);
};

test("nobena mišica ni v celoti narisana kot kita (trapezasta mišica, upogibalke prstov ...)", () => {
  const napacne = vrstice.filter((r) => r.sistem === "misice" && r.material === "Tendon" && !SAMO_KITA.test(r.ime)).map((r) => r.id);
  assert.deepEqual(napacne, []);
  for (const id of ["Ascending part of trapezius muscle.l", "Flexor digitorum profundus.r", "Semitendinosus muscle.l"])
    assert.notEqual(vrstice.find((r) => r.id === id)?.material, "Tendon", id);
});

for (const mapa of ["telo", "telo-hd"]) {
  test(`${mapa}: mišice imajo trebuh, kite in snope vlaken; okluzija ostane`, async () => {
    const b = await barve(`${mapa}/misice.glb`);
    for (const ime of ["Ascending part of trapezius muscle", "Long head of biceps brachii", "Rectus femoris muscle", "Palmaris longus muscle"])
      for (const s of [".l", ".r"]) {
        const a = b.get(ime + s);
        assert.ok(a, ime + s);
        assert.ok(delez(a, 3, (x) => x < 60) > 0.03, `${ime + s}: brez kite`);
        assert.ok(delez(a, 3, (x) => x > 200) > 0.1, `${ime + s}: brez trebuha`);
      }
    const brezVlaken = [];
    let temnih = 0;
    for (const r of vrstice) {
      if (r.sistem !== "misice" || !r.vl) continue;
      const a = b.get(r.id);
      let lo = 255, hi = 0;
      for (let i = 1; i < a.length; i += 4) (lo = Math.min(lo, a[i])), (hi = Math.max(hi, a[i]));
      if (hi - lo < 60) brezVlaken.push(`${r.id} ${hi - lo}`);
      if (delez(a, 0, (x) => x < 250) > 0) temnih++;
      assert.ok(r.vl >= 8 && r.vl <= 32, `${r.id}: snopov ${r.vl}`);
    }
    assert.deepEqual(brezVlaken, [], "prečna koordinata vlaken mora segati čez mišico");
    assert.ok(temnih > 200, `zapečena okluzija (R) je ostala: ${temnih} mišic`);
  });

  test(`${mapa}: kosti imajo sklepni hrustanec, lobanja šive, zobje korenine`, async () => {
    const b = await barve(`${mapa}/okostje.glb`);
    for (const id of ["Femur.l", "Humerus.r", "Upper canine.l"]) assert.ok(delez(b.get(id), 3, (x) => x < 60) > 0.02, id);
    assert.ok(delez(b.get("Parietal bone.l"), 1, (x) => x < 60) > 0.1, "šiv temenice");
    assert.ok(delez(b.get("Femur.l"), 3, (x) => x > 200) > 0.4, "stegnenica je večinoma kost");
  });
}

test("vzorci tkiv: telefon ima barve tkiv brez dragih vzorcev organov, GLSL ima parne oklepaje", () => {
  for (const razred of ["misica", "kost", "zob", "koza", "oko", "sluznica", "pljuca"])
    for (const polno of [true, false]) {
      const g = vzorecTkiva(razred, polno);
      assert.equal(!!g, polno || !["sluznica", "pljuca"].includes(razred), `${razred} ${polno}`);
      assert.doesNotMatch(g, /undefined|NaN|\$\{/);
      for (const [o, z] of ["()", "{}", "[]"]) assert.equal(g.split(o).length, g.split(z).length, `${razred}: ${o}${z}`);
    }
  assert.equal(vzorecTkiva("zila", true), "");
  assert.ok(vzorecTkiva("misica", false).length < vzorecTkiva("misica", true).length);
});
