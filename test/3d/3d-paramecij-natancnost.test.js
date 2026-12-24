import test from "node:test";
import assert from "node:assert/strict";
import { IMA_THREE, namestiPlatno } from "./3d-preveri-gradnik.js";

// Accuracy of the Paramecium caudatum model (public/3d/modeli/celice/paramecij.js): sizes in µm, places and numbers.
const skip = IMA_THREE ? false : "three ni nameščen";
const KAKOVOSTI = ["visoka", "nizka"];
const zgradi = async (kakovost = "nizka", zacetek = {}) => {
  namestiPlatno();
  const THREE = await import("three");
  const mod = await import("../../public/3d/modeli/celice/paramecij.js");
  const r = mod.zgradi(THREE, { kakovost, gibanje: false, zacetek });
  r.group.updateMatrixWorld(true);
  return { THREE, r, info: mod.info, P: r.group.userData.preizkus };
};
const del = (r, id) => { const d = r.deli.find((x) => x.id === id); assert.ok(d, `manjka del ${id}`); return d; };
const vidna = (o) => { for (let x = o; x; x = x.parent) if (!x.visible) return false; return true; };
function oglisca(THREE, m, fn, korak = 1) { // vsa oglišča mreže (tudi primerkov) v koordinatah modela
  const p = m.geometry.attributes.position, v = new THREE.Vector3(), M = new THREE.Matrix4();
  for (let i = 0; i < (m.isInstancedMesh ? m.count : 1); i++) {
    if (m.isInstancedMesh) m.getMatrixAt(i, M); else M.identity();
    M.premultiply(m.matrixWorld);
    for (let k = 0; k < p.count; k += korak) fn(v.fromBufferAttribute(p, k).applyMatrix4(M), i);
  }
}

test("3D paramecij: velikost in oblika copata (spredaj top, najširši za sredino, zadaj koničast)", { skip }, async () => {
  const { THREE, r, info, P } = await zgradi("visoka"), um = (info.merilo.m * 1e6) / 2, { O } = P;
  const box = new THREE.Box3(), v = new THREE.Vector3();
  r.nadzor[0].ob("cela");
  for (const id of ["pelikula", "ustna-kotanja"]) for (const m of del(r, id).meshes) if (vidna(m)) oglisca(THREE, m, (p) => box.expandByPoint(p));
  box.getSize(v).multiplyScalar(um);
  assert.ok(v.x > 200 && v.x < 300, `dolžina ${v.x.toFixed(0)} µm`);
  for (const s of [v.y, v.z]) assert.ok(s > 50 && s < 80, `širina ${s.toFixed(0)} µm`);
  const R = (t) => O.R(-0.9 + 1.8 * t) * um;
  let naj = 0; for (let t = 0; t <= 1; t += 0.01) if (R(t) > R(naj)) naj = t;
  assert.ok(naj > 0.5 && naj < 0.7, `najširši pri ${naj}`);
  assert.ok(R(0.03) > 1.4 * R(0.97), "sprednji konec ni bolj top od zadnjega");
  r.dispose();
});

test("3D paramecij: migetalke rastejo iz polj pelikule navzven, 10–12 µm, valovanje 27 µm, zadaj daljši čop", { skip }, async () => {
  for (const k of KAKOVOSTI) {
    const { THREE, r, P } = await zgradi(k), { O, cil, UM, V_KINET, ENOTA, repSez, parabola } = P;
    assert.ok(V_KINET >= 80 && V_KINET <= 120, "vrst migetalk ni 80–120");
    const vseh = (V_KINET * O.LOK_VSE) / ENOTA;
    assert.ok(vseh > 5000 && vseh < 14000, `polj pelikule ${vseh.toFixed(0)}`);
    const delez = cil.length / vseh; // delež, naveden v besedilu
    assert.ok(k === "visoka" ? delez > 0.18 && delez < 0.3 : delez > 0.06 && delez < 0.14, `narisan delež migetalk ${delez.toFixed(3)}`);
    const tip = new THREE.Vector3(), sr = new THREE.Vector3();
    for (const c of cil) {
      assert.ok(Math.abs(O.f(c.p.x, c.p.y, c.p.z)) < 1e-3, "migetalka ne raste s površine");
      const u = O.lok(c.p.x) / ENOTA, v = ((c.a / (2 * Math.PI)) * V_KINET + V_KINET) % 1;
      assert.ok(Math.abs((u % 1) - 0.5) < 0.05 && Math.min(v, 1 - v) < 0.51 && O.fVot(c.p.x, c.p.y, c.p.z) > 0.01);
      assert.ok(c.L >= 9.9 * UM && c.L <= 12.1 * UM, `migetalka ${c.L / UM} µm`);
    }
    for (let i = 0; i < cil.length; i += 7) for (const g of [0, 0.12, 0.25, 0.4, 0.6, 0.85]) {
      const M = parabola(cil[i], g); sr.set(0, 0.5, 0.25).applyMatrix4(M); tip.set(0, 1, 1).applyMatrix4(M);
      if (O.fKot(cil[i].p.x, cil[i].p.y, cil[i].p.z) > 0.02) assert.ok(O.f(sr.x, sr.y, sr.z) > 0 && O.f(tip.x, tip.y, tip.z) > 0, `migetalka sega v celico (faza ${g})`);
    }
    // gradient faze vzdolž in okoli celice pri največji širini → valovna dolžina
    const x = 0.15, a = cil.filter((c) => Math.abs(c.x - x) < 0.05 && Math.abs(c.a + 1) < 0.5), A = a[0], vz = a.find((c) => c.i === A.i && c.j !== A.j);
    const naUm = Math.abs((vz.f - A.f) / ((O.lok(vz.x) - O.lok(A.x)) / UM));
    assert.ok(1 / naUm > 27 && 1 / naUm < 45, `vzdolžna valovna dolžina ${(1 / naUm).toFixed(0)} µm (27 µm poševno)`);
    for (const c of repSez) assert.ok(c.L > 1.4 * 11 * UM && c.p.x > 0.85, "čop ni daljši ali ni na zadnjem koncu");
    r.dispose();
  }
});

test("3D paramecij: ustna kotanja teče od levega sprednjega roba do sredine trebuha, votlina se odpre v požiralnik", { skip }, async () => {
  const { THREE, r, P } = await zgradi("visoka"), { O, POT, UM } = P, K = O.kotanja, V = O.votlina;
  assert.ok(K[0].x < -0.75 && K[0].z < -0.05, "kotanja se ne začne spredaj na levi");
  assert.ok(Math.abs(K.at(-1).z) < 0.02 && K.at(-1).y > 0.2 && Math.abs(K.at(-1).x) < 0.15, "kotanja se ne konča na sredini trebuha");
  for (let i = 1; i < K.length; i++) assert.ok(K[i].x > K[i - 1].x && O.kot(K[i].x, K[i].y, Math.min(-1e-9, K[i].z)) < O.kot(K[i - 1].x, K[i - 1].y, K[i - 1].z) + 0.01, "kotanja ne teče poševno nazaj");
  // žleb je res vdrt: površina v kotanji je vsaj 3 µm pod trupom
  for (const i of [6, 9, 12]) { const a = O.kot(K[i].x, K[i].y, K[i].z), p = O.naPovrsini(K[i].x, a); assert.ok(-O.trup(p.x, p.y, p.z) > 3 * UM, `globina ${(-O.trup(p.x, p.y, p.z) / UM).toFixed(1)} µm`); }
  // votlina je votla do celičnih ust (tam ni ne pelikule ne meje endoplazme) in se zoži
  for (const p of V.slice(2)) assert.ok(O.f(p.x, p.y, p.z) > 0, "votlina ni votla");
  assert.ok(V[0].r > 2.5 * V.at(-1).r);
  const C = V.at(-1), T = new THREE.Vector3().subVectors(C, V.at(-2)).normalize(), d = new THREE.Vector3();
  for (const id of ["ustna-votlina", "endoplazma"]) oglisca(THREE, del(r, id).meshes[0], (p) => assert.ok(d.subVectors(p, C).dot(T) < C.r * 0.5 || p.distanceTo(C) > 0.045, `${id} zapira celična usta`));
  assert.ok(POT.getPointAt(0).distanceTo(C) < 20 * UM * 1.05, "prebavni mehurček ne nastane ob požiralniku");
  // ustne migetalke so na steni votline, na levi strani, v treh pasovih
  assert.equal(new Set(P.ustne.map((c) => c.tr)).size, 3);
  for (const c of P.ustne) assert.ok(c.p.z < 0 && Math.abs(O.fVot(c.p.x, c.p.y, c.p.z)) < 0.01);
  r.dispose();
});

test("3D paramecij: organeli so ves čas v endoplazmi, za ravnino reza in se ne prekrivajo", { skip }, async () => {
  for (const k of KAKOVOSTI) {
    const { THREE, r, P } = await zgradi(k), { O, KM, R_KM, MI, R_MI, UM, POT, velikostDV, legaDV, N_DV, jedroD } = P;
    const f = (p) => O.fEndo(p.x, p.y, p.z);
    const [makro] = del(r, "makronukleus").meshes, jedro = [];
    oglisca(THREE, makro, (p) => { jedro.push(p.clone()); assert.ok(f(p) < -0.004, "makronukleus sega iz endoplazme"); });
    oglisca(THREE, del(r, "mikronukleus").meshes[0], (p) => { assert.ok(f(p) < -0.004 && p.z < 0, "mikronukleus ni v endoplazmi"); assert.ok(jedroD(p) > -0.002, "jedri se prekrivata"); });
    assert.equal(del(r, "mikronukleus").meshes.length, 1); // P. caudatum ima en sam mikronukleus
    assert.ok(jedro.some((p) => p.distanceTo(MI) < R_MI + 1.5 * UM), "mikronukleus ni ob makronukleusu");
    assert.ok(Math.abs((2 * R_MI) / UM - 8) < 0.1);
    for (const m of del(r, "mitohondriji").meshes) oglisca(THREE, m, (p) => { assert.ok(f(p) < 0 && p.z < 0, "mitohondrij sega iz endoplazme"); assert.ok(KM.every((K) => p.distanceTo(K) > R_KM) && p.distanceTo(MI) > R_MI, "mitohondrij je v organelu"); }, 3);
    for (const p of P.zrnca) assert.ok(f(p) < 0 && p.z < 0 && jedroD(p) > 0, "zrnce ni v endoplazmi");
    for (let t = 0; t < 150; t += 2.5) {
      P.korak(t);
      const M = Array.from({ length: N_DV }, (_, i) => { const s = legaDV(i, t); return { s, p: POT.getPointAt(s), r: velikostDV(s) }; });
      M.forEach((m, i) => {
        assert.ok(m.p.z < -m.r + 0.002, `mehurček sega čez rez pri ${m.s.toFixed(2)}`);
        if (m.s < 0.95) assert.ok(f(m.p) < -m.r + 0.001, `mehurček sega v skorjo pri ${m.s.toFixed(2)}`); // na koncu se zlije s površino
        for (const j of jedro) assert.ok(j.distanceTo(m.p) > m.r, `mehurček v jedru pri ${m.s.toFixed(2)}`);
        for (const K of KM) assert.ok(K.distanceTo(m.p) > m.r + R_KM, `mehurček v krčljivem mehurčku pri ${m.s.toFixed(2)}`);
        for (let j = 0; j < i; j++) assert.ok(M[j].p.distanceTo(m.p) > m.r + M[j].r - 0.002, `mehurčka se prekrivata pri ${m.s.toFixed(2)} in ${M[j].s.toFixed(2)}`);
      });
      for (const b of P.bakP) assert.ok(O.f(b.x, b.y, b.z) > 0.004, "bakterija v celici");
      if (t % 25 === 0) for (const m of del(r, "krcljivi-mehurcek").meshes) oglisca(THREE, m, (p) => assert.ok(f(p) < 0.0005 && p.z < 0.0005, "krčljivi mehurček ali kanalček sega iz endoplazme"));
    }
    r.dispose();
  }
});

test("3D paramecij: krčljiva mehurčka ob hrbtu spredaj in zadaj utripata izmenično, kanalčki se polnijo ob praznem mehurčku", { skip }, async () => {
  const { r, P } = await zgradi(), { KM, R_KM, UM, stanjeKM, kanali, PORE, O } = P;
  assert.ok(Math.abs((2 * R_KM) / UM - 13) < 0.1 && KM.length === 2);
  assert.ok(KM[0].x < -0.4 && KM[1].x > 0.4 && KM.every((K) => K.y < O.osY(K.x) - 0.02), "mehurčka nista spredaj in zadaj ob hrbtu");
  for (const j of [0, 1]) { const n = kanali.filter((k) => k.j === j).length; assert.ok(n >= 5 && n <= 10, `kanalčkov ${n}`); }
  for (const p of PORE) assert.ok(Math.abs(O.f(p.p.x, p.p.y, p.p.z)) < 1e-3, "pora ni na površini");
  let naj = 0;
  for (let g = 0; g < 1; g += 0.02) {
    const [r1, w1] = stanjeKM(g), [r2] = stanjeKM(g + 0.5); naj = Math.max(naj, r1);
    assert.ok(!(r1 > 0.9 * R_KM && r2 > 0.9 * R_KM), "mehurčka sta polna hkrati");
    if (r1 > 0.95 * R_KM) assert.ok(w1 < 0.2, "ob polnem mehurčku so kanalčki polni");
    if (r1 < 0.27 * R_KM) assert.ok(w1 > 0.8, "ob praznem mehurčku so kanalčki prazni");
  }
  assert.ok(Math.abs(naj - R_KM) < 1e-3);
  // prebavni mehurček se najprej skrči (zakisanje) in nato spet zraste
  assert.ok(P.polmerDV(0.25) < 0.75 * P.polmerDV(0.02) && P.polmerDV(0.62) > 1.2 * P.polmerDV(0.25));
  r.dispose();
});

test("3D paramecij: trihociste stojijo pravokotno v ektoplazmi, dolge 3,7 µm; izstreljene so 6- do 8-krat daljše in zunaj", { skip }, async () => {
  for (const k of KAKOVOSTI) {
    const { THREE, r, P } = await zgradi(k), { O, triSez, izSez, UM } = P, n = new THREE.Vector3();
    const [m] = del(r, "trihociste").meshes; m.geometry.computeBoundingBox();
    const L = m.geometry.boundingBox.max.y - m.geometry.boundingBox.min.y;
    assert.ok(Math.abs(L / UM - 3.7) < 0.05);
    assert.ok(triSez.length > (k === "visoka" ? 180 : 80), `trihocist ${triSez.length}`);
    for (const t of triSez) {
      O.grad(O.f, t.p.x, t.p.y, 0, n).setZ(0).normalize(); assert.ok(n.dot(t.n) > 0.95, "trihocista ni pravokotna na površino") /* v ravnini reza */;
      for (const s of [-0.5, 0.5]) { const q = t.p.clone().addScaledVector(t.n, s * L); assert.ok(O.f(q.x, q.y, 0) < 0 && O.fEndo(q.x, q.y, 0) > -0.002, "trihocista sega iz ektoplazme"); }
    }
    for (const s of izSez) { assert.ok(s.s.y / L >= 5.9 && s.s.y / L <= 8.2, `podaljšanje ${s.s.y / L}`); assert.ok(O.f(s.p.x, s.p.y, s.p.z) > 0); }
    r.dispose();
  }
});

test("3D paramecij: vsak prikaz navaja le dele, ki se res vidijo; točke ležijo na delih; dispose sprosti vse", { skip }, async () => {
  for (const k of KAKOVOSTI) for (const prikaz of ["prerez", "cela", "prosojna"]) {
    const { THREE, r } = await zgradi(k, { prikaz }), rc = new THREE.Raycaster(), D = [];
    assert.equal(r.nadzor[0].vrednost, prikaz);
    const ids = r.deli.map((d) => d.id);
    assert.equal(ids.includes("makronukleus"), prikaz !== "cela"); assert.equal(ids.includes("trihociste"), prikaz === "prerez");
    for (const id of ["pelikula", "migetalke", "ustna-kotanja", "citoprokt", "izstreljene-trihociste"]) assert.ok(ids.includes(id), `${prikaz}: ni dela ${id}`);
    for (const x of [-1, 0, 1]) for (const y of [-1, 0, 1]) for (const z of [-1, 0, 1]) if (x || y || z) D.push(new THREE.Vector3(x, y, z).normalize());
    const neprozorne = []; r.group.traverse((o) => { if (o.isMesh && vidna(o) && !o.material.transparent) neprozorne.push(o); });
    for (const d of r.deli) {
      const T = new THREE.Vector3(...d.tocka); let b = 9;
      for (const m of d.meshes) if (vidna(m)) oglisca(THREE, m, (p) => { b = Math.min(b, p.distanceTo(T)); });
      assert.ok(b < 0.03, `${k} ${prikaz}: točka dela ${d.id} je ${b.toFixed(3)} od dela`);
      // vsaj iz ene od 26 smeri je do točke prost pogled
      const prost = D.some((s) => { rc.set(T.clone().addScaledVector(s, 3), s.clone().negate()); const h = rc.intersectObjects(neprozorne, false)[0]; return !h || h.distance > 2.96 || h.object.userData.del === d.id; });
      assert.ok(prost, `${k} ${prikaz}: del ${d.id} je zakrit`);
    }
    const G = new Set(), M = new Set(), I = new Set(); r.group.traverse((o) => { if (o.geometry) G.add(o.geometry); if (o.material) M.add(o.material); if (o.isInstancedMesh) I.add(o); });
    let n = 0; for (const x of [...G, ...M, ...I]) x.addEventListener("dispose", function f() { n++; x.removeEventListener("dispose", f); });
    r.dispose();
    assert.equal(n, G.size + M.size + I.size, "dispose ni sprostil vsega");
  }
});
