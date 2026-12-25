import test from "node:test";
import assert from "node:assert/strict";
import { IMA_THREE, namestiPlatno, izmeri } from "./3d-preveri-gradnik.js";

// Accuracy of the guard cell model (public/3d/modeli/celice/zapiralka*.js). Reference values: broad bean stoma ≈ 45 × 30 µm, guard cell
// volume +25 % for an aperture of 6 → 12.5 µm (Biophys. J. 2007), vacuole 27 % (closed) → 50 % (open) of the cell (Sci. Rep. 2023).
const skip = IMA_THREE ? false : "three ni nameščen";
const zgradi = async (turgor = 0.85, kakovost = "nizka", zac = {}) => {
  namestiPlatno();
  const THREE = await import("three");
  const mod = await import("../../public/3d/modeli/celice/zapiralka.js");
  const r = mod.zgradi(THREE, { kakovost, gibanje: false, zacetek: { turgor, ...zac } });
  r.group.updateMatrixWorld(true);
  return { THREE, r, info: mod.info, p: r.group.userData.preizkus };
};
const STANJA = [0, 0.3, 0.6, 1];
const del = (r, id) => { const d = r.deli.find((x) => x.id === id); assert.ok(d, `manjka del ${id}`); return d; };
function prostornina(THREE, g) {
  const p = g.attributes.position, ix = g.index, a = new THREE.Vector3(), b = new THREE.Vector3(), c = new THREE.Vector3(); let v = 0;
  for (let i = 0; i < ix.count; i += 3) { a.fromBufferAttribute(p, ix.getX(i)); b.fromBufferAttribute(p, ix.getX(i + 1)); c.fromBufferAttribute(p, ix.getX(i + 2)); v += a.dot(b.cross(c)) / 6; }
  return v;
}
// točke elipsoidnega organela (središče o, osi iz orodja lega, polosi r)
function* tockeElipsoida(THREE, o, r) {
  for (let i = 0; i < 9; i++) for (let j = 0; j < 14; j++) { const t = i / 8 * Math.PI, f = j / 14 * 2 * Math.PI; yield new THREE.Vector3(r[0] * Math.sin(t) * Math.cos(f), r[1] * Math.cos(t), r[2] * Math.sin(t) * Math.sin(f)).applyQuaternion(o.q).add(o.p); }
}
const organel = (p, k, x, g, r, zas) => { const o = p.lega(k, x, g, zas); return { p: o.position.clone(), q: o.quaternion.clone(), r }; };
const organeli = (p, k) => [...k.klo.map((x) => ({ vrsta: "kloroplast", ...organel(p, k, x, p.KLO_G, [p.KLO[1], p.KLO[0], p.KLO[2]], x.zas) })), { vrsta: "jedro", ...organel(p, k, k.jedro, k.jedro.r + 0.35, p.RJ(k)) }];
const vElipsoidu = (THREE, t, o) => { const v = t.clone().sub(o.p).applyQuaternion(o.q.clone().invert()); return (v.x / o.r[0]) ** 2 + (v.y / o.r[1]) ** 2 + (v.z / o.r[2]) ** 2; };
// lastne koordinate reže; za s najbližjega prereza vrne točko v (a, y)
const vReziKos = (THREE, p, k, t) => { const R = p.REZE[k.reza], c = Math.cos(R.kot), s = Math.sin(R.kot), a = t.x - R.x, b = t.z - R.z; return new THREE.Vector3((a * c - b * s) * k.stran, t.y, a * s + b * c); };
// lega točke glede na obris plasti F(s, ψ) v prerezu skozi točko: < 1 znotraj
function delez(THREE, F, t, G = F) { // G: plast, po kateri poiščemo ravnino prereza
  const A = new THREE.Vector3(), B = new THREE.Vector3(); let lo = -0.999, hi = 0.999;
  const stran = (s) => { G(s, 0, A); G(s, Math.PI, B); return (A.x - B.x) * (t.z - B.z) - (A.z - B.z) * (t.x - B.x); }; // predznak: pred ali za ravnino prereza
  for (let i = 0; i < 40; i++) { const m = (lo + hi) / 2; if (stran(m) > 0) lo = m; else hi = m; }
  G(lo, 0, A); G(lo, Math.PI, B); const e = A.clone().sub(B).setY(0), l = e.length(); e.divideScalar(l);
  const C = A.clone().add(B).multiplyScalar(0.5).setY(0), a = (t.x - C.x) * e.x + (t.z - C.z) * e.z, kot = Math.atan2(t.y, a);
  let naj = 1e9, rad = 0; for (let i = 0; i < 180; i++) { F(lo, i / 90 * Math.PI, A); const aa = (A.x - C.x) * e.x + (A.z - C.z) * e.z, k = Math.abs(Math.atan2(Math.sin(Math.atan2(A.y, aa) - kot), Math.cos(Math.atan2(A.y, aa) - kot))); if (k < naj) { naj = k; rad = Math.hypot(aa, A.y); } }
  return Math.hypot(a, t.y) / rad;
}

const vObrisu = (O, t) => { let n = false; O.forEach((a, i) => { const b = O[(i + 1) % O.length]; if (a.y > t.y !== b.y > t.y && t.x < a.x + (b.x - a.x) * (t.y - a.y) / (b.y - a.y)) n = !n; }); return n; };

test("3D zapiralka: merilo, velikost reže in odprtina 0 → 10 µm brez prekrivanja zapiralk", { skip }, async () => {
  const { THREE, r, p, info } = await zgradi(), P = new THREE.Vector3(), Q = new THREE.Vector3();
  assert.ok(Math.abs(info.merilo.m - 2e-6 * p.ENOTA) < 1e-12 && Math.abs(p.kos.scale.x * p.ENOTA - 1) < 1e-9, "merilo se ne ujema z velikostjo");
  let prej = -1, dolz = 0;
  for (const t of [0, 0.05, 0.2, 0.4, 0.6, 0.8, 1]) {
    r.nadzor[0].ob(t);
    p.Z.tocka(0, Math.PI, 0, 1, P); p.Z.tocka(0, Math.PI, 0, -1, Q);
    const w = P.x - Q.x; assert.ok(w >= prej, "odprtina ob višjem turgorju ni širša"); prej = w;
    if (t <= 0.05) assert.ok(w < 0.01, `zaprta reža je široka ${w}`);
    for (let i = -20; i <= 20; i++) for (let j = 0; j < 40; j++) { p.Z.tocka(i / 20, j / 20 * Math.PI, 0, 1, P); assert.ok(P.x > -1e-6, `zapiralka sega čez sredino reže (turgor ${t})`); }
    p.Z.tocka(1, 0, 0, 1, P); p.Z.tocka(-1, 0, 0, 1, Q); if (dolz) assert.ok(Math.abs(P.z - Q.z - dolz) < 0.5, "dolžina kompleksa se spreminja"); dolz = P.z - Q.z;
    const L = p.letG.attributes.position; { let o = 0; const nl = (L.count / 7 - 4) / 3; for (const k of p.KOSI) { const n = 7 * (nl * (k.s1 > 0 ? 1 : 0.5) + 1); for (let i = 0; i < n; i++) assert.ok(vReziKos(THREE, p, k, P.fromBufferAttribute(L, o + i)).x > -1e-3, "letvici kutikule se prekrivata"); o += n; } }
    assert.match(r.nadzor.find((x) => x.id === "reza").vrednost(), w < 0.5 ? /^zaprta/ : w < 4 ? /^priprta/ : /^odprta/);
    assert.equal(r.deli.some((d) => d.id === "reza"), w > 0.5, "zaprta reža nima odprtine");
  }
  assert.ok(prej >= 8 && prej <= 12, `največja odprtina ${prej} µm`);
  assert.ok(dolz >= 42 && dolz <= 48, `dolžina ${dolz}`);
  p.Z.tocka(0, 0, 0, 1, P); assert.ok(2 * P.x > 28 && 2 * P.x < 36, `širina odprte reže ${2 * P.x}`);
  r.dispose();
});

test("3D zapiralka: ob nabrekanju zraste celica (za 20–45 %), vakuola pa od ≈ 1/4 na ≈ 1/2 celice", { skip }, async () => {
  const { THREE, r, p } = await zgradi(0, "visoka"), v = {};
  for (const t of [0, 1]) { r.nadzor[0].ob(t); v[t] = [Math.abs(prostornina(THREE, p.citPl.g)), prostornina(THREE, p.vakPl.g)]; }
  const rast = v[1][0] / v[0][0] - 1, d0 = v[0][1] / v[0][0], d1 = v[1][1] / v[1][0];
  assert.ok(rast > 0.2 && rast < 0.45, `rast ${rast.toFixed(2)}`);
  assert.ok(d0 > 0.18 && d0 < 0.32, `zaprta: vakuola ${d0.toFixed(2)}`);
  assert.ok(d1 > 0.4 && d1 < 0.6, `odprta: vakuola ${d1.toFixed(2)}`);
  // zaprta: mehurčki z ozkimi vratovi; odprta: ena sama vakuola
  const k = p.KOSI[2], A = new THREE.Vector3(), B = new THREE.Vector3(), debelina = (s) => { p.Z.vakuola(s, 0, k, A); p.Z.vakuola(s, Math.PI, k, B); return A.distanceTo(B); };
  r.nadzor[0].ob(0); const z = [debelina(0.36), debelina(0.54), debelina(0.72)];
  assert.ok(z[1] < 0.35 * Math.min(z[0], z[2]), `vakuola v zaprti zapiralki ni razdeljena: ${z}`);
  r.nadzor[0].ob(1); assert.ok(debelina(0.54) > 3, "vakuola v odprti zapiralki ni enotna");
  r.dispose();
});

test("3D zapiralka: stena je debelejša ob reži, vlakna so obroči v steni", { skip }, async () => {
  const { THREE, r, p } = await zgradi(), A = new THREE.Vector3(), B = new THREE.Vector3();
  const d = (psi) => { p.Z.tocka(0, psi, 0, 1, A); p.Z.tocka(0, psi, 1, 1, B); return A.distanceTo(B); };
  assert.ok(d(0) > 0.3 && d(0) < 1, `hrbtna stena ${d(0)}`);
  assert.ok(d(Math.PI) > 2 * d(0) && d(2.3) > 3 * d(0) && d(-2.3) > 3 * d(0) && d(2.3) < 4, "stena ob reži ni odebeljena");
  const f = del(r, "mikrofibrile").meshes[0].geometry.attributes.position; let naj = 0;
  const F = (k) => (s, psi, o) => p.Z.tocka(s, psi, 0, 1, o);
  for (let i = 0; i < f.count; i += 7) { A.fromBufferAttribute(f, i); const k = p.KOSI.find((q) => { const t = vReziKos(THREE, p, q, A); return t.x >= -0.3 && Math.abs(t.z) < 23 && Math.hypot(t.x, t.z) < 24; }); naj = Math.max(naj, Math.abs(delez(THREE, F(k), vReziKos(THREE, p, k, A)) - 1)); }
  assert.ok(naj < 0.09, `vlakno je ${naj} stran od stene`);
  r.dispose();
});

test("3D zapiralka: organeli so v citoplazmi (med membrano in vakuolo) in se ne prekrivajo pri nobenem turgorju", { skip }, async () => {
  for (const kakovost of ["visoka", "nizka"]) {
    const { THREE, r, p } = await zgradi(0, kakovost), T = new THREE.Vector3();
    for (const t of STANJA) {
      r.nadzor[0].ob(t);
      for (const [ki, k] of p.KOSI.entries()) {
        if (k.s1 > 0) assert.ok(k.klo.length >= 8 && k.klo.length <= 15, `${k.klo.length} kloroplastov`);
        assert.ok(k.s1 < 1 || k.mit.length > 1.2 * k.klo.length, "mitohondrijev ni več kot kloroplastov");
        const O = organeli(p, k), vsi = [...O, ...k.mit.map((x) => { const o = organel(p, k, x, 0.38, [0.31 * x.v, 0.31 * x.v, 0.31 * x.v], x.zas); return { vrsta: "mitohondrij", ...o, mit: x.v }; })];
        const mem = (s, psi, o) => p.Z.tocka(s, psi, 2, 1, o), ravnina = (s, psi, o) => p.Z.tocka(s, psi, 0, 1, o);
        for (const a of vsi) {
          const pts = a.mit ? [-0.8, 0, 0.8].map((z) => new THREE.Vector3(0, 0, z * a.mit).applyQuaternion(a.q).add(a.p)) : [...tockeElipsoida(THREE, a, a.r)];
          for (const q of pts) {
            if (!a.mit && k.s1 === 0 && q.z > 0) continue; // odrezana polovica
            assert.ok(delez(THREE, mem, vReziKos(THREE, p, k, q), ravnina) < 1.03, `${a.vrsta} sega čez membrano (turgor ${t}, kos ${ki})`);
            for (const b of O) if (b !== a && !(b.p.equals(a.p))) assert.ok(vElipsoidu(THREE, q, b) > 1, `${a.vrsta} in ${b.vrsta} se prekrivata (turgor ${t}, kos ${ki})`);
          }
        }
        // oglišča vakuole niso v nobenem organelu
        for (let i = 0; i <= 60; i++) for (let j = 0; j < 40; j++) { const s = (k.s0 + (k.s1 - k.s0) * i / 60) * p.Z.KONEC_V; p.Z.vakuola(s, j / 20 * Math.PI, k, T); p.vKos(k, T); for (const b of O) assert.ok(vElipsoidu(THREE, T, b) > 0.98, `vakuola seka ${b.vrsta} (turgor ${t}, kos ${ki}, s ${s.toFixed(2)})`); for (const b of vsi) if (b.mit) { const v = T.clone().sub(b.p).applyQuaternion(b.q.clone().invert()); v.z = Math.max(0, Math.abs(v.z) - 0.5 * b.mit); assert.ok(v.length() > 0.8 * 0.31 * b.mit, `vakuola seka mitohondrij (turgor ${t}, kos ${ki})`); } }
      }
    }
    r.dispose();
  }
});

test("3D zapiralka: kalijevi ioni in voda ob odpiranju vstopijo v vakuoli zapiralk", { skip }, async () => {
  const { THREE, r, p } = await zgradi(0), M = new THREE.Matrix4(), T = new THREE.Vector3(), delezi = {};
  for (const id of ["kalij", "voda"]) for (const t of [0, 1]) {
    r.nadzor[0].ob(t); const m = del(r, id).meshes[0]; let noter = 0;
    for (let i = 0; i < m.count; i++) { m.getMatrixAt(i, M); T.setFromMatrixPosition(M); const k = p.KOSI[T.x < 0 ? 0 : 1]; if (vObrisu(Array.from({ length: 120 }, (_, j) => p.Z.vakuola(0, j / 60 * Math.PI, k, new THREE.Vector3())), T)) noter++; }
    delezi[id + t] = noter / m.count;
  }
  assert.ok(delezi.kalij0 < 0.3 && delezi.voda0 < 0.4, JSON.stringify(delezi));
  assert.ok(delezi.kalij1 === 1 && delezi.voda1 === 1, JSON.stringify(delezi));
  r.dispose();
});

test("3D zapiralka: povrhnjica se tesno prilega zapiralkama, gobasto tkivo se dotika in pušča zračni prostor", { skip }, async () => {
  const { THREE, r, p } = await zgradi(0), T = new THREE.Vector3(), Q = new THREE.Vector3();
  for (const t of STANJA) {
    r.nadzor[0].ob(t);
    for (const pl of [p.vrh, p.dno]) pl.V.forEach((v, i) => {
      T.fromBufferAttribute(pl.g.attributes.position, i);
      for (const x of v.v) {
        const k = { reza: x.k, stran: x.stran }, q = vReziKos(THREE, p, k, T);
        if (x.d === 0) { p.Z.tocka(x.s, (pl === p.vrh ? 1 : -1) * 0.61, 0, 1, Q); assert.ok(q.distanceTo(Q) < 0.05, `vrzel ${q.distanceTo(Q)} µm med povrhnjico in zapiralko (turgor ${t})`); }
        else assert.ok(delez(THREE, (s, psi, o) => p.Z.tocka(s, psi, 0, 1, o), q) > 0.985 || Math.abs(q.z) > 22.5, `povrhnjica sega v zapiralko (turgor ${t})`);
      }
    });
  }
  const d = new THREE.Vector3();
  for (const a of p.celice) {
    // ne prekrivajo se: nobena točka površine ni v drugi celici; vsaka se dotika vsaj ene druge
    let stik = false;
    for (let i = 0; i < 300; i++) {
      const y = 1 - 2 * (i + 0.5) / 300, f = i * 2.39996, h = Math.sqrt(1 - y * y); d.set(h * Math.cos(f), y, h * Math.sin(f));
      if (a.c.z === 0 && d.z > 0) continue;
      T.copy(d).multiplyScalar(a.r(d)).add(a.c);
      assert.ok(T.y <= p.KOS.dno + 1e-6, "gobasta celica sega v povrhnjico");
      for (const b of p.celice) if (b !== a) { Q.copy(T).sub(b.c); const l = Q.length(); if (l > 20) continue; const m = l - b.r(Q.divideScalar(l)); assert.ok(m > -0.05, `celici gobastega tkiva se prekrivata za ${-m} µm`); if (m < 0.02) stik = true; }
      for (const R of p.REZE) if (T.y > -16) assert.ok(Math.hypot(T.x - R.x, T.z - R.z) > 3, "pod režo ni zračnega prostora");
    }
    assert.ok(stik || !a.v, "gobasta celica visi v zraku");
  }
  r.dispose();
});

test("3D zapiralka: pogledi, točke delov, meje in sprostitev pomnilnika", { skip }, async () => {
  for (const [kakovost, meja] of [["visoka", 350000], ["nizka", 60000]]) {
    const { THREE, r, p } = await zgradi(0.85, kakovost), a = new THREE.Vector3(), M = new THREE.Matrix4();
    for (const prikaz of ["prerez", "povrhnjica"]) for (const t of STANJA) {
      r.nadzor[0].ob(t); r.nadzor.find((x) => x.id === "prikaz").ob(prikaz); r.group.updateMatrixWorld(true);
      const m = izmeri(r.group); assert.ok(m.tri <= meja && m.klici <= 60 && m.polmer <= 1.1, JSON.stringify(m));
      assert.equal(r.deli.some((d) => d.id === "gobasto-tkivo"), prikaz === "prerez");
      r.group.traverse((x) => { if (x.isMesh && !x.visible) assert.ok(!r.deli.some((d) => d.meshes.includes(x)), "skrita mreža na seznamu"); });
      for (const d of r.deli) {
        let b = 9;
        for (const x of d.meshes) { const g = x.geometry.attributes.position; for (let i = 0; i < (x.isInstancedMesh ? x.count : 1); i++) { M.copy(x.matrixWorld); if (x.isInstancedMesh) { x.getMatrixAt(i, M); M.premultiply(x.matrixWorld); } for (let q = 0; q < g.count; q++) { a.fromBufferAttribute(g, q).applyMatrix4(M); assert.ok(Number.isFinite(a.x + a.y + a.z), `NaN v ${d.id}`); b = Math.min(b, a.distanceTo(new THREE.Vector3(...d.tocka))); } } }
        assert.ok(b < 0.05, `točka dela ${d.id} je ${b.toFixed(3)} od dela (${kakovost}, ${prikaz}, ${t})`);
      }
    }
    // zunanje ploskve gledajo navzven, notranja obloga navznoter
    assert.ok(prostornina(THREE, p.vakPl.g) > 0 && prostornina(THREE, p.citPl.g) < 0, "normale so obrnjene");
    const N = p.vrh.g.attributes.normal; let gor = 0; for (let i = 0; i < N.count; i++) gor += N.getY(i) > 0 ? 1 : 0; assert.ok(gor > 0.99 * N.count, "povrhnjica gleda navznoter");
    const vse = new Set(), prost = new Set(); r.group.traverse((x) => { for (const y of [x.geometry, x.material, x.isInstancedMesh ? x : null]) if (y) { vse.add(y); y.addEventListener("dispose", () => prost.add(y)); } });
    r.dispose(); assert.equal([...vse].filter((x) => !prost.has(x)).length, 0, "dispose ne sprosti vsega");
  }
});

test("listna reža: stara povezava prikaz=cela še vedno odpre cel košček lista", { skip }, async () => {
  const { r } = await zgradi(0.85, "nizka", { prikaz: "cela" });
  assert.equal(r.nadzor.find((x) => x.id === "prikaz").vrednost, "prerez");
  assert.ok(r.deli.some((d) => d.id === "gobasto-tkivo"));
  r.dispose();
});
