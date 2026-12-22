import test from "node:test";
import assert from "node:assert/strict";
import { IMA_THREE, namestiPlatno } from "./3d-preveri-gradnik.js";

// Accuracy of the models rebuilt on 2026-12-22 (docs/3d.md »Nefron, mitoza, mejoza«).
const skip = IMA_THREE ? false : "three ni nameščen";
const zgradi = async (pot, zac = {}) => {
  namestiPlatno();
  const THREE = await import("three");
  const mod = await import(`../../public/3d/modeli/${pot}.js`);
  return { THREE, r: mod.zgradi(THREE, { kakovost: "nizka", gibanje: false, zacetek: zac }) };
};
const mreza = (r, id) => r.deli.find((d) => d.id === id)?.meshes[0];
// both ends of every visible microtubule segment
function konci(THREE, vreteno) {
  const m = new THREE.Matrix4(), out = [];
  for (let i = 0; i < vreteno.count; i++) {
    vreteno.getMatrixAt(i, m);
    for (const y of [-0.5, 0.5]) out.push(new THREE.Vector3(0, y, 0).applyMatrix4(m));
  }
  return out;
}
// signed distance to the nearest membrane vertex along its normal (> 0: outside the cell)
function najboljZunaj(THREE, membrana, tocke) {
  const p = membrana.geometry.attributes.position, n = membrana.geometry.attributes.normal, range = membrana.geometry.drawRange;
  const idx = [...new Set(Array.from(membrana.geometry.index.array).slice(range.start, Number.isFinite(range.count) ? range.start + range.count : undefined))];
  const v = new THREE.Vector3(), w = new THREE.Vector3();
  let naj = -Infinity;
  for (const t of tocke) {
    let d = Infinity, s = 0;
    for (const i of idx) {
      v.fromBufferAttribute(p, i);
      const q = v.distanceToSquared(t);
      if (q < d) { d = q; s = w.fromBufferAttribute(n, i).dot(v.sub(t).negate()); }
    }
    naj = Math.max(naj, s);
  }
  return naj;
}

test("3D mitoza in mejoza: niti vretena ne prebodejo membrane", { skip }, async () => {
  for (const [pot, faze] of [["procesi/mitoza", [3.6, 4.5, 5.5, 6.3, 6.9, 7.5, 8.3]], ["procesi/mejoza", [4, 5.5, 6.9, 7.3, 8.9, 9.6, 10.6, 11.2]]]) {
    for (const p of faze) {
      const { THREE, r } = await zgradi(pot, { potek: p });
      const vreteno = mreza(r, "vreteno");
      assert.ok(vreteno?.count > 6, `${pot} pri ${p}: vretena ni`);
      const d = najboljZunaj(THREE, mreza(r, "membrana"), konci(THREE, vreteno));
      assert.ok(d < 0.004, `${pot} pri ${p}: nit sega ${d.toFixed(3)} iz celice`);
      r.dispose();
    }
  }
});

test("3D mitoza: med citokinezo ostane skozi brazdo ozek snop mikrotubulov", { skip }, async () => {
  const { THREE, r } = await zgradi("procesi/mitoza", { potek: 8.45 });
  const k = konci(THREE, mreza(r, "vreteno"));
  assert.ok(k.some((t) => t.x < -0.02) && k.some((t) => t.x > 0.02), "snop ne sega na obe strani brazde");
  const brazda = r.deli.find((d) => d.id === "brazda").meshes[0].geometry.attributes.position;
  let R = 0;
  for (let i = 0; i < brazda.count; i++) R = Math.max(R, Math.hypot(brazda.getY(i), brazda.getZ(i)));
  const vRavnini = k.filter((t) => Math.abs(t.x) < 0.03);
  assert.ok(vRavnini.length > 0);
  for (const t of vRavnini) assert.ok(Math.hypot(t.y, t.z) < R, "nit gre skozi krčljivi obroč");
});

test("3D nefron: podociti in macula densa sta svoja izbirna dela", { skip }, async () => {
  const { r } = await zgradi("organi/nefron");
  const id = r.deli.map((d) => d.id);
  for (const x of ["podociti", "makula", "dovodna", "odvodna", "pct", "dct"]) assert.ok(id.includes(x), x);
  assert.equal(new Set(id).size, id.length);
});
