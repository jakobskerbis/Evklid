import test from "node:test";
import assert from "node:assert/strict";
import { IMA_THREE, MEJE, izmeri, namestiPlatno } from "./3d-preveri-gradnik.js";

// Accuracy of the models rebuilt on 2026-12-22 (docs/3d.md »Nefron, mitoza, mejoza«).
const skip = IMA_THREE ? false : "three ni nameščen";
const zgradi = async (pot, zac = {}, kakovost = "nizka") => {
  namestiPlatno();
  const THREE = await import("three");
  const mod = await import(`../../public/3d/modeli/${pot}.js`);
  return { THREE, r: mod.zgradi(THREE, { kakovost, gibanje: false, zacetek: zac }) };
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
  for (const [pot, faze] of [["procesi/mitoza", [3.6, 4.5, 5.5, 6.3, 6.9, 7.5, 8.3]], ["procesi/mejoza", [4, 5.5, 6.9, 7.15, 8.9, 9.6, 10.6, 11.2]]]) {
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
  for (const potek of [8.45, 8.6, 8.7]) {
    const { THREE, r } = await zgradi("procesi/mitoza", { potek });
    const k = konci(THREE, mreza(r, "vreteno"));
    assert.ok(k.some((t) => t.x < -0.02) && k.some((t) => t.x > 0.02), "snop ne sega na obe strani brazde");
    const brazda = r.deli.find((d) => d.id === "brazda").meshes[0].geometry.attributes.position;
    let R = Infinity; // notranji polmer krčljivega obroča
    for (let i = 0; i < brazda.count; i++) R = Math.min(R, Math.hypot(brazda.getY(i), brazda.getZ(i)));
    const vRavnini = k.filter((t) => Math.abs(t.x) < 0.03);
    assert.ok(vRavnini.length > 0);
    for (const t of vRavnini) assert.ok(Math.hypot(t.y, t.z) < R, `pri ${potek}: nit gre skozi krčljivi obroč`);
    r.dispose();
  }
});

// jedra: središče in polmer vsake sestavljene ovojnice
function jedra(THREE, r) {
  const ov = mreza(r, "jedro"), m = new THREE.Matrix4(), q = new THREE.Quaternion(), out = [];
  for (let i = 0; ov && i < ov.count; i++) { const c = new THREE.Vector3(), s = new THREE.Vector3(); ov.getMatrixAt(i, m); m.decompose(c, q, s); out.push([c, s.x]); }
  return out;
}

test("3D mitoza in mejoza: kromosomi so v jedru, centrosomi zunaj njega", { skip }, async () => {
  for (const [pot, faze] of [["procesi/mitoza", [3, 3.5, 4, 7.8, 8, 8.5, 9]], ["procesi/mejoza", [3, 3.5, 4, 4.4, 8, 8.3, 11.7, 12]]]) {
    const { THREE, r } = await zgradi(pot);
    const potek = r.nadzor.find((n) => n.id === "potek"), t = new THREE.Vector3(), m = new THREE.Matrix4();
    for (const p of faze) {
      potek.ob(p);
      const J = jedra(THREE, r), odJedra = (v) => Math.min(...J.map(([c, R]) => v.distanceTo(c) - R));
      assert.ok(J.length, `${pot} pri ${p}: jedra ni`);
      const P = mreza(r, "kromosomi").geometry.attributes.position;
      let naj = -Infinity;
      for (let i = 0; i < P.count; i++) naj = Math.max(naj, odJedra(t.fromBufferAttribute(P, i)));
      assert.ok(naj < 0.006, `${pot} pri ${p}: kromosom sega ${naj.toFixed(3)} iz jedra`);
      for (const c of r.deli.find((d) => d.id === "centrosom").meshes.filter((x) => x.count <= 4)) {
        for (let i = 0; i < c.count; i++) { c.getMatrixAt(i, m); assert.ok(odJedra(t.setFromMatrixPosition(m)) > 0.035, `${pot} pri ${p}: centrosom je v jedru`); }
      }
    }
    r.dispose();
  }
});

test("3D mitoza in mejoza: meja trikotnikov velja pri vsaki legi drsnika", { skip }, async () => {
  for (const pot of ["procesi/mitoza", "procesi/mejoza"]) for (const kakovost of ["visoka", "nizka"]) {
    const { r } = await zgradi(pot, {}, kakovost), n = r.nadzor.find((x) => x.id === "potek");
    for (let p = 0; p <= n.max; p += 0.05) {
      n.ob(p);
      const { tri } = izmeri(r.group);
      assert.ok(tri <= MEJE[kakovost], `${pot} ${kakovost} pri ${p.toFixed(2)}: ${tri} trikotnikov`);
    }
    r.dispose();
  }
});

test("3D nefron: podociti in macula densa sta svoja izbirna dela", { skip }, async () => {
  const { r } = await zgradi("organi/nefron");
  const id = r.deli.map((d) => d.id);
  for (const x of ["podociti", "makula", "dovodna", "odvodna", "pct", "dct"]) assert.ok(id.includes(x) && mreza(r, x)?.geometry.attributes.position.count > 0, x);
  assert.equal(new Set(id).size, id.length);
  r.dispose();
});

test("3D nefron: kri teče po arteriji navzven, po veni nazaj proti sredici", { skip }, async () => {
  namestiPlatno();
  const THREE = await import("three"), { zgradi: z } = await import("../../public/3d/modeli/organi/nefron.js");
  const r = z(THREE, { kakovost: "nizka", gibanje: true });
  const kri = mreza(r, "tok") && r.deli.find((d) => d.id === "tok").meshes[2], m = new THREE.Matrix4(), v = new THREE.Vector3();
  const lege = () => Array.from({ length: kri.count }, (_, i) => { kri.getMatrixAt(i, m); return v.setFromMatrixPosition(m).clone(); });
  r.korak(1); const a = lege(); r.korak(1.2); const b = lege();
  const x0 = (id) => { const s = r.deli.find((d) => d.id === "zile").meshes[id]; s.updateWorldMatrix(true, false); return new THREE.Box3().setFromBufferAttribute(s.geometry.attributes.position); };
  for (const [i, smer] of [[0, 1], [1, -1]]) {
    const B = x0(i), d = a.map((p, k) => [p, b[k].y - p.y]).filter(([p, dy]) => B.containsPoint(p) && Math.abs(dy) > 0.1 && Math.abs(dy) < 40);
    assert.ok(d.length > 10 && d.filter(([, dy]) => Math.sign(dy) === smer).length > 0.8 * d.length, `žila ${i}: napačna smer toka`);
  }
  r.dispose();
});

test("3D nefron: cevke se ne prekrivajo, kapilare tečejo po njihovem površju", { skip }, async () => {
  for (const kakovost of ["visoka", "nizka"]) {
    const { r } = await zgradi("organi/nefron", {}, kakovost), { cevi, osi } = r.group.userData.preizkus;
    const vse = Object.entries(cevi).flatMap(([ime, ob]) => ob.map((x) => ({ ime, x })));
    for (const { ime, x } of vse) for (const b of vse) {
      if (ime === b.ime ? b.x.l - x.l < 4 * x.r : !(["pct", "dct"].includes(ime) && ["pct", "dct"].includes(b.ime))) continue;
      const d = x.P.distanceTo(b.x.P) - x.r - b.x.r;
      assert.ok(d > -1, `${kakovost}: ${ime} pri ${Math.round(x.l)} in ${b.ime} pri ${Math.round(b.x.l)} se prekrivata za ${(-d).toFixed(1)} µm`);
    }
    let naj = 0, kje = "";
    for (const ob of osi) for (const y of ob) for (const { ime, x } of vse) {
      const g = x.r - y.P.distanceTo(x.P);
      if (g > naj) { naj = g; kje = `${ime} pri ${Math.round(x.l)}`; }
    }
    assert.ok(naj < 4, `${kakovost}: kapilara gre ${naj.toFixed(1)} µm globoko skozi ${kje}`);
    r.dispose();
  }
});
