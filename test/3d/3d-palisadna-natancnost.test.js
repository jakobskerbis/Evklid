import test from "node:test";
import assert from "node:assert/strict";
import { IMA_THREE, namestiPlatno } from "./3d-preveri-gradnik.js";
import { CELO, odmakni } from "../../public/3d/modeli/celice/palisadna-oblika.js";

// Accuracy of the palisade mesophyll cell (public/3d/modeli/celice/palisadna.js): sizes in µm, organelles between membrane and
// vacuole, chloroplast positions in strong and weak light, contacts between cells, air spaces, visible parts, dispose.
const skip = IMA_THREE ? false : "three ni nameščen", OBE = ["visoka", "nizka"];
async function zgradi(kakovost = "nizka", zacetek = {}, gibanje = false) {
  namestiPlatno();
  const THREE = await import("three"), mod = await import("../../public/3d/modeli/celice/palisadna.js"), r = mod.zgradi(THREE, { kakovost, gibanje, zacetek });
  r.group.updateMatrixWorld(true);
  return { THREE, r, info: mod.info, P: r.group.userData.preizkus };
}
const viden = (m) => { for (let o = m; o; o = o.parent) if (!o.visible) return false; return true; };
const del = (r, id) => { const d = r.deli.find((x) => x.id === id); assert.ok(d, `manjka del ${id}`); return d; };
// oglišča vidnih mrež dela v µm
function oglisca(THREE, P, d, korak = 1) {
  const out = [], M = new THREE.Matrix4();
  for (const m of d.meshes) {
    if (!viden(m)) continue;
    const p = m.geometry.attributes.position;
    for (let i = 0; i < (m.isInstancedMesh ? m.count : 1); i++) {
      if (m.isInstancedMesh) m.getMatrixAt(i, M); else M.identity();
      for (let k = 0; k < p.count; k += korak) { const v = new THREE.Vector3().fromBufferAttribute(p, k).applyMatrix4(M).divideScalar(P.UM); v.z -= P.ZC; out.push(v); }
    }
  }
  return out;
}
const okvir = (THREE, V) => new THREE.Box3().setFromPoints(V);

test("3D palisadna celica: velikosti celic in organelov v µm", { skip }, async () => {
  for (const k of OBE) {
    const { THREE, r, info, P } = await zgradi(k), v = (id) => okvir(THREE, oglisca(THREE, P, del(r, id))).getSize(new THREE.Vector3());
    assert.ok(Math.abs(info.merilo.m * 1e6 * P.UM - 2) < 1e-6, "merilo se ne ujema z enoto");
    const c = v("stena"); assert.ok(c.y > 60 && c.y < 80 && c.x > 15 && c.x < 20.5, `celica ${c.x.toFixed(1)} × ${c.y.toFixed(1)} µm`);
    assert.ok(2 * P.KLO.A > 4.8 && 2 * P.KLO.A < 7.2 && 2 * P.KLO.C >= 2 && 2 * P.KLO.C <= 3, "kloroplast ni 5–7 × 2–3 µm");
    assert.ok(2 * P.MIT.B >= 0.5 && 2 * P.MIT.B <= 0.8, "mitohondrij ni debel 0,5–0,8 µm");
    assert.ok(2 * P.PER.A >= 0.6 && 2 * P.PER.A <= 1.2, "peroksisom ni velik 0,6–1,2 µm");
    const j = v("jedro"); assert.ok(j.y > 5 && j.y < 8.5 && j.x < 6, `jedro ${j.toArray()}`);
    // mreže se res držijo teh mer
    const klo = del(r, "kloroplast").meshes[0]; klo.geometry.computeBoundingBox(); const g = klo.geometry.boundingBox.getSize(new THREE.Vector3()).divideScalar(P.UM);
    assert.ok(Math.abs(g.x - 2 * P.KLO.A) < 0.3 && Math.abs(g.y - 2 * P.KLO.C) < 0.15, `mreža kloroplasta ${g.toArray()}`);
    for (const z of P.rezi) for (const x of z.kup) assert.ok(x.y1 - x.y0 < 1.6 && x.n >= 2, "granum ni kupček");
    r.dispose();
  }
});

test("3D palisadna celica: kloroplastov je 80–120, zavzemajo okoli šestine celice, vakuola okoli polovico ali več", { skip }, async () => {
  for (const k of OBE) {
    const { r, P } = await zgradi(k), K = P.stanje.filter((d) => d.vrsta === "k"), n = K.reduce((a, d) => a + (d.ravnina ? 1 : 2), 0);
    assert.ok(n >= 80 && n <= 120, `kloroplastov je ${n}`);
    let V = 0, Vv = 0; const w = P.MT.nf + 1; // polna in vakuolna prostornina iz mreže (divergenca)
    const pr = (g) => { const T = P.MT.P.map((p, i) => p.clone().addScaledVector(P.MT.N[i], -g(i))); let s = 0; for (let i = 0; i < P.MT.ns; i++) for (let j = 0; j < P.MT.nf; j++) { const a = T[i * w + j], b = T[(i + 1) * w + j], c = T[(i + 1) * w + j + 1], d = T[i * w + j + 1]; s += a.dot(d.clone().cross(b)) / 6 + d.dot(c.clone().cross(b)) / 6; } return 2 * Math.abs(s); };
    V = pr(() => 0); Vv = pr((i) => P.globine[i]);
    const kv = K.reduce((a, d) => a + (d.ravnina ? 1 : 2) * (4 / 3) * Math.PI * P.KLO.A * P.KLO.B * P.KLO.C * d.vel ** 3, 0) / V;
    assert.ok(kv > 0.12 && kv < 0.2, `kloroplasti zavzemajo ${(100 * kv).toFixed(1)} %`);
    assert.ok(Vv / V > 0.45 && Vv / V < 0.85, `vakuola zavzema ${((100 * Vv) / V).toFixed(1)} %`);
    r.dispose();
  }
});

test("3D palisadna celica: organeli so med membrano in tonoplastom, v obeh svetlobah", { skip }, async () => {
  for (const k of OBE) for (const stanje of ["mocna", "sibka"]) {
    const { THREE, r, P } = await zgradi(k, { svetloba: stanje }), korak = k === "visoka" ? 9 : 2, l = new THREE.Vector3();
    for (const id of ["kloroplast", "grana", "skrob", "mitohondrij", "peroksisom", "jedro", "ribosomi", "er", "citoskelet"]) for (const v of oglisca(THREE, P, del(r, id), korak)) {
      let naj = Infinity, g = 0, kk = 0;
      for (let i = 0; i < P.MT.P.length; i++) { l.subVectors(v, P.MT.P[i]); const d = -l.dot(P.MT.N[i]); if (d < -1 || d > 7) continue; const s = l.lengthSq() - d * d; if (s < naj) { naj = s; g = d; kk = i; } }
      assert.ok(naj < 1.5, `${id}: oglišče ni ob steni`);
      assert.ok(g > P.MEM - 0.04, `${id} (${k}, ${stanje}) sega v steno ali membrano: globina ${g.toFixed(2)} µm`);
      if (v.z < -0.4) assert.ok(g < P.globine[kk] + 0.12, `${id} (${k}, ${stanje}) sega v vakuolo: ${g.toFixed(2)} > ${P.globine[kk].toFixed(2)} µm`);
      assert.ok(v.z < 0.06, `${id} sega čez ravnino reza`);
    }
    r.dispose();
  }
});

test("3D palisadna celica: organeli se ne prekrivajo", { skip }, async () => {
  for (const k of OBE) for (const svetloba of ["mocna", "sibka"]) {
    const { THREE, r, P } = await zgradi(k, { svetloba }), E = P.stanje.map((d) => { const o = P.glavna.okvir(d.s, d.fi); return { d, o, c: o.p.clone().addScaledVector(o.n, -d.d) }; }), v = new THREE.Vector3();
    let najv = 0;
    for (const a of E) for (const b of E) {
      if (a === b || a.c.distanceTo(b.c) > a.d.A + b.d.A) continue;
      for (let i = 0; i < 60; i++) { // točke na elipsoidu a proti elipsoidu b
        const y = 1 - (2 * (i + 0.5)) / 60, q = Math.sqrt(1 - y * y), f = i * 2.39996;
        v.copy(a.c).addScaledVector(a.o.t, a.d.A * a.d.vel * q * Math.cos(f)).addScaledVector(a.o.b, a.d.B * a.d.vel * q * Math.sin(f)).addScaledVector(a.o.n, a.d.C * a.d.vel * y).sub(b.c);
        const e = Math.sqrt((v.dot(b.o.t) / b.d.A / b.d.vel) ** 2 + (v.dot(b.o.b) / b.d.B / b.d.vel) ** 2 + (v.dot(b.o.n) / b.d.C / b.d.vel) ** 2);
        najv = Math.max(najv, 1 - e);
        assert.ok(e > 0.93, `${a.d.vrsta} in ${b.d.vrsta} se prekrivata (${k}, ${svetloba}, ${e.toFixed(2)})`);
      }
    }
    r.dispose();
  }
});

test("3D palisadna celica: močna svetloba – kloroplasti ob stranskih stenah; šibka – del na vrhu in dnu, večina ostane ob straneh", { skip }, async () => {
  const { r, P } = await zgradi("nizka", {}, true), prek = () => { let n = 0, vsi = 0; for (const d of P.stanje) if (d.vrsta === "k") { const t = d.ravnina ? 1 : 2; vsi += t; if (Math.abs(P.glavna.okvir(d.s, d.fi).n.y) > 0.75) n += t; } return [n, vsi]; };
  assert.equal(prek()[0], 0, "v močni svetlobi so kloroplasti na vrhu ali dnu");
  const sv = r.nadzor.find((n) => n.id === "svetloba"); sv.ob("sibka");
  for (let i = 0; i < 90; i++) r.korak(i * 0.05, 0.05);
  const [n, vsi] = prek(); assert.ok(n >= 8 && n < vsi * 0.3, `na vrhu in dnu je ${n} od ${vsi}`);
  sv.ob("mocna"); for (let i = 0; i < 90; i++) r.korak(5 + i * 0.05, 0.05);
  assert.equal(prek()[0], 0, "kloroplasti se ne vrnejo");
  r.dispose();
});

test("3D palisadna celica: sosede se dotikajo le ponekod in se ne prekrivajo; lamela in kanalčki so na stiku", { skip }, async () => {
  const { THREE, r, P } = await zgradi("visoka"), C = [P.glavna, P.leva, P.desna, ...P.zadnji], v = new THREE.Vector3();
  for (const a of C) for (let i = 0; i <= 60; i++) for (let j = 0; j < 60; j++) { a.tocka(i / 60, (j / 60) * 2 * Math.PI, v); for (const b of C) if (b !== a) assert.ok(!b.znotraj(v, 0.1), "palisadni celici se prekrivata"); assert.ok(!P.vGobi(v, -0.6), "gobasta celica sega v palisadno"); assert.ok(v.y < P.EY0, "celica sega v povrhnjico"); }
  const st = P.lamT.filter((k) => k[3] < 0.32).length / P.lamT.length;
  assert.ok(st > 0.15 && st < 0.85, `stik z levo sosedo obsega ${(100 * st).toFixed(0)} % višine`);
  assert.ok(P.plT.length >= 4);
  for (const p of P.plT) { const k = P.lamT.reduce((a, b) => (Math.abs(b[0] - p.y) < Math.abs(a[0] - p.y) ? b : a)); assert.ok(k[3] < 0.4, "plazmodezma ni na stiku sten"); assert.ok(p.x - P.LPL / 2 < k[1] - P.STENA && p.x + P.LPL / 2 > k[2] + P.STENA, "plazmodezma ne gre skozi obe steni"); }
  for (const g of P.GOB) assert.ok(C.some((c) => { for (let i = 0; i <= 40; i++) for (let j = 0; j < 40; j++) if (P.vGobi(c.tocka(0.8 + 0.2 * i / 40, (j / 40) * 2 * Math.PI, v), 0.6)) return true; return false; }), "gobasto tkivo se ne dotika palisadnega");
  // povrhnjica nad celicami, kutikula nad povrhnjico
  const pov = okvir(THREE, oglisca(THREE, P, del(r, "povrhnjica"))), kut = okvir(THREE, oglisca(THREE, P, del(r, "kutikula")));
  assert.ok(pov.min.y > P.YV && kut.max.y > pov.max.y && kut.max.y - pov.max.y < 2, "vrstni red kutikula – povrhnjica – palisadno tkivo");
  r.dispose();
});

test("3D palisadna celica: molekule CO₂ ostanejo v zraku med celicami", { skip }, async () => {
  for (const k of OBE) {
    const { THREE, r, P } = await zgradi(k, {}, true);
    assert.ok(P.zrak.length >= 15);
    for (let t = 0; t < 40; t += 1.7) { r.korak(t, 0.016); for (const v of oglisca(THREE, P, del(r, "co2"), 3)) assert.ok(!P.vCelici(v, 0) && !P.vGobi(v, 0), `molekula je v celici (t = ${t.toFixed(1)})`); }
    r.dispose();
  }
});

test("3D palisadna celica: vsak našteti del se vidi, oznaka leži na njem, izbira ne skrije tkiva, vse se sprosti", { skip }, async () => {
  const { mrezeOvojev } = await import("../../public/3d/ovoji.js");
  for (const k of OBE) for (const prikaz of ["prerez", "cela"]) for (const svetloba of ["mocna", "sibka"]) {
    const { THREE, r, P } = await zgradi(k, { prikaz, svetloba }), zarek = new THREE.Raycaster(), ovire = [], SM = [];
    r.group.traverse((o) => { if (o.isMesh) { for (const a of [o.geometry.attributes.position.array, o.geometry.attributes.normal.array]) assert.ok(a.every(Number.isFinite), "neveljavna koordinata"); if (viden(o) && !o.material.transparent) ovire.push(o); } });
    for (const x of [-1, -0.4, 0, 0.4, 1]) for (const y of [-1, -0.3, 0.3, 1]) for (const z of [-1, 0.4, 1]) SM.push(new THREE.Vector3(x, y, z).normalize());
    assert.equal(r.deli.length, prikaz === "cela" ? 10 : 24);
    for (const d of r.deli) {
      const t = new THREE.Vector3(...d.tocka); let b = Infinity;
      for (const v of oglisca(THREE, P, d)) { v.z += P.ZC; b = Math.min(b, v.multiplyScalar(P.UM).distanceTo(t)); }
      assert.ok(b < (["kutikula", "povrhnjica"].includes(d.id) ? 0.08 : 0.03), `${d.id} (${k}, ${prikaz}): oznaka je ${(b / P.UM).toFixed(1)} µm od dela`);
      const drugo = ovire.filter((o) => !d.meshes.includes(o));
      assert.ok(SM.some((s) => { zarek.set(t.clone().addScaledVector(s, 3), s.clone().negate()); zarek.far = 3 - 0.006; return !zarek.intersectObjects(drugo, false).length; }), `${d.id} (${k}, ${prikaz}, ${svetloba}) ni viden`);
    }
    const tkivo = new Set(["sosednje-celice", "gobasto-tkivo", "povrhnjica", "kutikula", "kloroplast"].flatMap((id) => del(r, id).meshes));
    for (const d of r.deli) assert.ok(!mrezeOvojev(THREE, r.deli, d, { group: r.group }).some((m) => tkivo.has(m)), `izbira dela ${d.id} skrije tkivo`);
    let odprto = 0; const vsi = new Set(); r.group.traverse((o) => { if (o.geometry) vsi.add(o.geometry); if (o.isInstancedMesh) vsi.add(o); if (o.material) vsi.add(o.material); });
    for (const x of vsi) { odprto++; x.addEventListener("dispose", function f() { x.removeEventListener("dispose", f); odprto--; }); }
    r.dispose(); assert.equal(odprto, 0, `nesproščenih virov: ${odprto}`);
  }
});

test("3D palisadna celica: tonoplast ob jedru nima ostre zareze, zadnja stena povrhnjice je gladka", { skip }, async () => {
  for (const k of OBE) {
    for (const svetloba of ["mocna", "sibka"]) {
      const { r, P } = await zgradi(k, { svetloba }), j = P.stanje.find((d) => d.vrsta === "j"), ds = P.glavna.okvir(j.s, j.fi).ds;
      for (const sm of [-1, 1]) {
        const s = P.stanje.filter((d) => d !== j && d.ravnina && d.fi === j.fi && (d.s - j.s) * sm > 0).sort((a, b) => (a.s - b.s) * sm)[0];
        if (((s.s - j.s) * sm) * ds - j.A - s.A > 3.5) continue; // širša vrzel ni zareza
        const G = P.rezTon.filter((t) => t.fi === j.fi && (t.s - j.s) * (t.s - s.s) < 0).map((t) => t.g);
        assert.ok(G.length > 1 && Math.min(...G) > 0.4 * (s.d + s.C), `${k}, ${svetloba}: zareza ob jedru do globine ${Math.min(...G).toFixed(2)} µm`);
      }
      r.dispose();
    }
    const { THREE, r, P } = await zgradi(k), g = P.epVak.geometry, p = g.attributes.position, n = g.attributes.normal;
    // zadnja celica povrhnjice: zadnjih CELO obročev je zadnja stena, zadnji obroč je njeno središče
    let obroc = 0; while (Math.hypot(p.getX(p.count - 1 - obroc) - p.getX(p.count - 1), p.getY(p.count - 1 - obroc) - p.getY(p.count - 1)) < 1e-6) obroc++;
    const od = p.count - obroc * CELO, N = (i) => new THREE.Vector3().fromBufferAttribute(n, i);
    const sirina = new THREE.Box3();
    let zMin = Infinity, zMax = -Infinity;
    for (let i = p.count - obroc; i < p.count; i++) { zMin = Math.min(zMin, p.getZ(i)); zMax = Math.max(zMax, p.getZ(i)); }
    for (let i = od; i < p.count; i++) { sirina.expandByPoint(new THREE.Vector3().fromBufferAttribute(p, i)); assert.ok(N(i).dot(N(od)) > 0.999, `${k}: guba na zadnji steni povrhnjice`); }
    assert.ok(obroc > 10 && sirina.max.x - sirina.min.x > 15 * P.UM, "zadnja stena povrhnjice ni najdena");
    assert.ok(zMax - zMin < 1e-6, `${k}: središče zadnje stene povrhnjice ni ena točka`);
    r.dispose();
  }
});

// Primerjava stanja vseh premičnih mrež (matrike primerkov, lege in normale oglišč).
function posnetek(r) {
  const out = [];
  r.group.traverse((m) => { if (m.isMesh && m.userData.del !== "co2") out.push([m.userData.del, Float32Array.from(m.isInstancedMesh ? m.instanceMatrix.array : m.geometry.attributes.position.array), m.isInstancedMesh ? null : Float32Array.from(m.geometry.attributes.normal.array)]); });
  return out;
}
function enako(A, B, opis) {
  assert.equal(A.length, B.length);
  A.forEach(([id, p, n], i) => { for (const [x, y] of [[p, B[i][1]], [n, B[i][2]]]) if (x) for (let k = 0; k < x.length; k++) if (Math.abs(x[k] - y[k]) > 2e-3) assert.fail(`${opis}: ${id} se razlikuje (${x[k]} : ${y[k]})`); });
}

test("3D palisadna celica: korak premika kloroplastov dela malo, brez novih predmetov in brez celotne gradnje", { skip }, async () => {
  for (const k of OBE) {
    namestiPlatno();
    const THREE0 = await import("three"), mod = await import("../../public/3d/modeli/celice/palisadna.js"), st = { novih: 0, normal: 0 };
    const THREE = { ...THREE0 }; // štejemo ustvarjanje predmetov; razred se obnaša enako
    for (const ime of ["Vector3", "Matrix4", "Quaternion", "Sphere", "Box3", "BufferGeometry", "BufferAttribute"]) THREE[ime] = class extends THREE0[ime] { constructor(...a) { super(...a); st.novih++; } };
    const cvn = THREE0.BufferGeometry.prototype.computeVertexNormals; THREE0.BufferGeometry.prototype.computeVertexNormals = function () { st.normal++; return cvn.call(this); };
    try {
      const r = mod.zgradi(THREE, { kakovost: k, gibanje: true }), P = r.group.userData.preizkus, svetloba = r.nadzor.find((n) => n.id === "svetloba"), D = P.delo;
      assert.ok(st.novih > 1000, "števec novih predmetov ne deluje");
      const zacetek = posnetek(r); let t = 0; r.korak(t, 0);
      svetloba.ob("sibka"); assert.equal(P.delez, 0, "med predvajanjem premik ni postopen");
      for (let i = 0; i < 178; i++) {
        const prej = { ...st, leg: D.leg, vrst: D.vrst }; r.korak((t += 1 / 60), 1 / 60);
        if (P.delez === 1) break;
        assert.equal(st.novih, prej.novih, `${k}: korak ustvarja nove predmete`); assert.equal(st.normal, prej.normal, `${k}: korak računa vse normale`);
        assert.ok(D.leg - prej.leg > 0 && D.leg - prej.leg < D.vseh / 3, `${k}: korak premakne ${D.leg - prej.leg} od ${D.vseh} primerkov`);
        assert.ok(D.vrst - prej.vrst > 0 && D.vrst - prej.vrst < D.vrstVseh / 10, `${k}: korak izračuna ${D.vrst - prej.vrst} od ${D.vrstVseh} vrst tonoplasta (vrste × organeli)`);
      }
      assert.ok(P.delez > 0.9 && P.delez < 1);
      const korakov = D.korakov; for (let i = 0; i < 12; i++) r.korak((t += 1 / 60), 1 / 60);
      assert.equal(P.delez, 1); const po = D.korakov; assert.ok(po - korakov <= 5); r.korak((t += 1 / 60), 1 / 60); assert.equal(D.korakov, po, "po koncu premika se še računa");
      // postopni premik se konča v istem stanju kot neposredna gradnja in se vrne v začetno
      const nov = mod.zgradi(THREE, { kakovost: k, gibanje: false, zacetek: { svetloba: "sibka" } }); enako(posnetek(r), posnetek(nov), `${k}, šibka`); nov.dispose();
      svetloba.ob("mocna"); for (let i = 0; i < 40; i++) r.korak((t += 0.1), 0.1); enako(posnetek(r), zacetek, `${k}, nazaj v močno`);
      r.dispose();
    } finally { THREE0.BufferGeometry.prototype.computeVertexNormals = cvn; }
  }
});

test("3D palisadna celica: ob ustavljenem predvajanju ali brez gibanja preklop svetlobe takoj pokaže končno stanje", { skip }, async () => {
  const prej = Object.getOwnPropertyDescriptor(globalThis, "performance"); let ura = 1000;
  Object.defineProperty(globalThis, "performance", { value: { now: () => ura }, configurable: true, writable: true });
  try {
    for (const gibanje of [true, false]) {
      const { r, P } = await zgradi("nizka", {}, gibanje), ob = (v) => r.nadzor.find((n) => n.id === "svetloba").ob(v);
      ob("sibka"); assert.equal(P.delez, 1, "korak še ni bil klican");
      r.korak(0, 0); ura += 16; ob("mocna"); assert.equal(P.delez, gibanje ? 1 : 0);
      r.korak(0.1, 0.1); if (gibanje) assert.ok(P.delez < 1 && P.delez > 0.9);
      ura += 2000; ob("mocna"); assert.equal(P.delez, 0, "ustavljeno sredi premika"); ob("sibka"); assert.equal(P.delez, 1, "ustavljeno predvajanje");
      r.dispose();
    }
  } finally { Object.defineProperty(globalThis, "performance", prej); }
});

test("3D palisadna celica: med premikom kloroplasti ne prebodejo stene ali tonoplasta in se ne prekrivajo; leva celica v rezu nima izbokline brez organela", { skip }, async () => {
  for (const k of OBE) {
    const { THREE, r, P } = await zgradi(k, {}, true), l = new THREE.Vector3(); let t = 0;
    P.ZL.forEach((z, i) => { if (P.levaGlobine[i] > P.NAZAJ + 0.3) assert.ok(P.stanje.some((d) => d.vrsta === "k" && d.ravnina && Math.abs(3 * Math.PI - d.fi - z.fi) < 0.01 && Math.abs(d.s - z.s) < 0.08), `${k}: izboklina brez kloroplasta v levi celici`); }); r.korak(0, 0); r.nadzor.find((n) => n.id === "svetloba").ob("sibka");
    for (const cilj of [0.2, 0.4, 0.6, 0.8]) {
      while (P.delez < cilj) r.korak((t += 0.05), 0.05);
      for (const id of ["kloroplast", "mitohondrij", "peroksisom"]) for (const v of oglisca(THREE, P, del(r, id), k === "visoka" ? 23 : 3)) {
        let naj = Infinity, g = 0, kk = 0;
        for (let i = 0; i < P.MT.P.length; i++) { l.subVectors(v, P.MT.P[i]); const d = -l.dot(P.MT.N[i]); if (d < -1 || d > 7) continue; const s = l.lengthSq() - d * d; if (s < naj) { naj = s; g = d; kk = i; } }
        assert.ok(g > P.MEM - 0.04, `${id} (${k}, ${cilj}) sega v steno: ${g.toFixed(2)} µm`);
        if (v.z < -0.4) assert.ok(g < P.globine[kk] + 0.15, `${id} (${k}, ${cilj}) sega v vakuolo: ${g.toFixed(2)} > ${P.globine[kk].toFixed(2)} µm`);
      }
      // enaka mera dosega dveh elipsoidov kot pri razporejanju; merjeno je pred prvim odmikom
      const { najvec } = odmakni(THREE, P.glavna, P.stanje.map((d) => ({ ...d, s0: 0, s1: 1, miruje: false })), { krogov: 1, rezerva: 0 });
      assert.ok(najvec < 0.25, `${k}, ${cilj}: organela se prekrivata za ${najvec.toFixed(2)} µm`);
    }
    r.dispose();
  }
});
