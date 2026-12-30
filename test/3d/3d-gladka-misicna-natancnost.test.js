import test from "node:test";
import assert from "node:assert/strict";
import { IMA_THREE, namestiPlatno } from "./3d-preveri-gradnik.js";

// Accuracy of the smooth muscle cell model (public/3d/modeli/celice/gladka-misicna.js): sizes, staggered whole cells,
// oblique net of dense bodies, organelles, contraction with filaments of constant length, membrane domains, visibility.
const skip = IMA_THREE ? false : "three ni nameščen";
const KAKOVOSTI = ["visoka", "nizka"];
const zgradi = async (kakovost, zacetek = {}) => {
  namestiPlatno();
  const THREE = await import("three");
  const mod = await import("../../public/3d/modeli/celice/gladka-misicna.js");
  const r = mod.zgradi(THREE, { kakovost, gibanje: false, zacetek });
  return { THREE, r, info: mod.info, T: r.group.userData.preizkus, ob: (id, v) => r.nadzor.find((n) => n.id === id).ob(v) };
};
// vsa oglišča mreže (tudi primerkov) v koordinatah pogleda
function* oglisca(THREE, m) {
  const p = m.geometry.attributes.position, M = new THREE.Matrix4(), v = new THREE.Vector3();
  for (let i = 0; i < (m.isInstancedMesh ? m.count : 1); i++) { if (m.isInstancedMesh) m.getMatrixAt(i, M); for (let j = 0; j < p.count; j++) yield v.fromBufferAttribute(p, j).applyMatrix4(M); }
}
const okvir = (THREE, m) => { const b = new THREE.Box3(); for (const v of oglisca(THREE, m)) b.expandByPoint(v); return b.getSize(new THREE.Vector3()); };
const dolzine = (THREE, m) => { const M = new THREE.Matrix4(), v = new THREE.Vector3(), L = []; for (let i = 0; i < m.count; i++) { m.getMatrixAt(i, M); L.push(v.setFromMatrixColumn(M, 1).length()); } return L; };

test("3D gladka mišična celica: mere celice in jedra, celica je vretenasta in cela", { skip }, async () => {
  for (const kakovost of KAKOVOSTI) {
    const { THREE, r, info, T } = await zgradi(kakovost), um = info.merilo.m * 1e6 / 2;
    assert.ok(Math.abs(um * T.um - 1) < 1e-9, "merilo se ne ujema z merami delov");
    const c = okvir(THREE, T.memPok), j = okvir(THREE, T.jZun);
    assert.ok(Math.abs(c.x * um - T.DOLZINA) < 0.2 && T.DOLZINA >= 30 && T.DOLZINA <= 200, `dolžina ${c.x * um} µm`);
    assert.ok(Math.abs(c.y * um - T.SIRINA) < 0.8, `širina ${c.y * um} µm`);
    assert.ok(j.x * um > 13 && j.x * um < 20 && j.y * um > 3 && j.y * um < 4, `jedro ${j.x * um} × ${j.y * um} µm`);
    // proti konicama se enakomerno oži in se tam zapre
    let prej = Infinity; for (const x of [0, 0.3, 0.5, 0.7, 0.9, 1]) { const d = T.polmer(T.SRED, x * T.L2, 0) + T.polmer(T.SRED, x * T.L2, Math.PI); assert.ok(d < prej + 0.01, `celica se pri ${x} ne oži`); prej = d; }
    assert.ok(prej < 1e-6, "konica ni zaprta");
    r.dispose();
  }
});

test("3D gladka mišična celica: sosede so cele, zamaknjene in se tudi skrčene ne prekrivajo", { skip }, async () => {
  const { r, T } = await zgradi("nizka"), { stolpci, SRED, celice, polmer, izboci, vret, um, L2, krci } = T;
  assert.ok(celice.length >= 10 && !celice.includes(SRED));
  for (const c of celice.filter((x) => x.n === 0 && Math.abs(x.m) === 1)) assert.ok(Math.abs(c.f) > 8 * um && Math.abs(c.f) < 20 * um, "soseda ni zamaknjena");
  const vsi = [SRED, ...celice];
  for (const k of [0, 1]) {
    const [, g] = krci(k), R = (c, x, a) => g * polmer(c, x, a) + k * izboci(c, x, a);
    for (const a of vsi) for (const b of vsi) if (a !== b && Math.hypot(a.y - b.y, a.z - b.z) < 0.4) for (let x = a.f - L2; x <= a.f + L2; x += 0.02) {
      if (vret(b, x) <= 0) continue;
      for (let f = 0; f < 6.28; f += 0.2) {
        const ra = R(a, x, f), dy = a.y * g + ra * Math.cos(f) - b.y * g, dz = a.z * g + ra * Math.sin(f) - b.z * g;
        assert.ok(Math.hypot(dy, dz) > R(b, x, Math.atan2(dz, dy)) - 0.02 * um, `krčenje ${k}: celici ${a.m},${a.n} in ${b.m},${b.n} se prekrivata pri x = ${(x / um).toFixed(1)} µm`);
      }
    }
  }
  // presledkovni stiki so tam, kjer je soseda res ob celici
  for (const s of T.psK) { const c = stolpci.find((x) => x.n === 0 && x.m === s.sg), y = c.y - s.sg * polmer(c, s.p.x, s.sg > 0 ? Math.PI : 0); assert.ok(Math.abs(y - s.y.y) < 1.5 * T.GAP, `stik pri ${(s.p.x / um).toFixed(1)} µm se sosede ne dotika (${(Math.abs(y - s.y.y) / um).toFixed(2)} µm)`); }
  r.dispose();
});

test("3D gladka mišična celica: gosta telesca so v poševnih vrstah na 2,2 µm, v celici in zunaj jedra", { skip }, async () => {
  for (const kakovost of KAKOVOSTI) {
    const { r, T } = await zgradi(kakovost), { um, zveze, telesca, ploscice, rob, jh, lega } = T;
    assert.ok(telesca.length > 60 && ploscice.length >= 14 && zveze.length > 100, `${telesca.length}, ${ploscice.length}, ${zveze.length}`);
    const D = zveze.map(([a, b]) => a.p.distanceTo(b.p) / um), sr = D.reduce((x, y) => x + y) / D.length;
    assert.ok(Math.abs(sr - 2.2) < 0.15 && Math.min(...D) > 1.6 && Math.max(...D) < 2.8, `razmik ${sr.toFixed(2)} µm (${Math.min(...D).toFixed(2)}–${Math.max(...D).toFixed(2)})`);
    const koti = zveze.map(([a, b]) => Math.abs(Math.atan2(b.p.y - a.p.y, b.p.x - a.p.x)) * 180 / Math.PI), ks = koti.reduce((x, y) => x + y) / koti.length;
    assert.ok(ks > 8 && ks < 25, `niti niso poševne: ${ks.toFixed(1)}°`);
    assert.ok(zveze.some(([a, b]) => b.p.y > a.p.y + 0.2 * um) && zveze.some(([a, b]) => b.p.y < a.p.y - 0.2 * um), "niti potekajo le v eno smer");
    for (const w of telesca) assert.ok(w.p.y < rob(w.p.x, true) - 0.25 * um && w.p.y > rob(w.p.x, false) + 0.25 * um, "telesce ni v celici");
    // brez prečnih prog: telesca niso poravnana v prečne črte čez celico (sosednji vrsti sta zamaknjeni za pol koraka)
    for (const [a, b] of zveze) assert.ok(b.p.x - a.p.x > 1.4 * um, "telesci sta poravnani prečno");
    for (const k of [0, 1]) for (const w of telesca) { // zunaj jedra tudi v skrčeni celici
      if (Math.abs(w.p.x) > T.HJ) continue;
      const sg = Math.sign(w.p.y), y = lega(w.p, k).y, o = lega(w.p.clone().setY(sg * jh(w.p.x)), k).y;
      assert.ok(sg * (y - o) > 0.2 * um, `krčenje ${k}: telesce sega v jedro`);
    }
    r.dispose();
  }
});

test("3D gladka mišična celica: ob krčenju filamenti drsijo in ne spremenijo dolžine, prostornina ostane, jedro se zguba", { skip }, async () => {
  for (const pogled of ["celica", "izsek"]) {
    const { THREE, r, ob, T } = await zgradi("nizka", { pogled }), { um, zveze, aktM, mioM, LA, LM } = T;
    const vse = () => { const S = []; r.group.traverse((m) => { if (m.isMesh || m.isPoints) for (const a of [m.instanceMatrix || m.geometry.attributes.position, m.isMesh && m.geometry.attributes.normal]) if (a) S.push(a.array.slice()); }); return S; };
    const prej = vse(), L0 = dolzine(THREE, mioM), A0 = dolzine(THREE, aktM), V0 = zveze.map(([a, b]) => a.k.distanceTo(b.k));
    assert.ok(LM / um > 1 && LM / um < 1.8, `miozin ${LM / um} µm`);
    ob("krcenje", 1);
    const L1 = dolzine(THREE, mioM), A1 = dolzine(THREE, aktM), V1 = zveze.map(([a, b]) => a.k.distanceTo(b.k));
    let celih = 0;
    L0.forEach((l, i) => { if (Math.abs(l - LM) < 1e-6 && L1[i] > 0.01 * um && pogled === "celica") assert.ok(Math.abs(L1[i] - LM) < 1e-6, "miozin se je skrajšal"); if (Math.abs(L1[i] - LM) < 1e-6) celih++; });
    if (pogled === "celica") A0.forEach((l, i) => assert.ok(Math.abs(l - LA) < 1e-6 && Math.abs(A1[i] - LA) < 1e-6, "aktin se je skrajšal"));
    assert.ok(celih >= 5, "ni celih filamentov");
    V0.forEach((d, i) => assert.ok(V1[i] < d, "telesci se nista približali"));
    const vs = (L) => L.reduce((a, b) => a + b); assert.ok(vs(V1) < 0.8 * vs(V0), `telesca so narazen ${(vs(V1) / vs(V0)).toFixed(2)} prvotne razdalje`);
    ob("krcenje", 0);
    vse().forEach((a, i) => a.forEach((x, j) => { if (Math.abs(x - prej[i][j]) > 1e-5) assert.fail(`po sprostitvi se mreža ${i} ne vrne`); }));
    r.dispose();
  }
  const { THREE, r, ob, T } = await zgradi("visoka"), um = 1 / T.um, prost = () => { // prostornina zaprte membrane
    const p = T.memPok.geometry.attributes.position, ix = T.memPok.geometry.index, a = new THREE.Vector3(), b = new THREE.Vector3(), c = new THREE.Vector3(); let V = 0;
    for (let i = 0; i < ix.count; i += 3) { a.fromBufferAttribute(p, ix.getX(i)); b.fromBufferAttribute(p, ix.getX(i + 1)); c.fromBufferAttribute(p, ix.getX(i + 2)); V += a.dot(b.cross(c)) / 6; }
    return V;
  };
  const V0 = prost(), j0 = okvir(THREE, T.jZun), d0 = okvir(THREE, T.memPok).x;
  assert.ok(V0 > 0, "membrana gleda navznoter");
  ob("krcenje", 1);
  const j1 = okvir(THREE, T.jZun);
  assert.ok(Math.abs(okvir(THREE, T.memPok).x / d0 - (1 - T.SKRAJSAJ)) < 0.01, "celica se ni skrajšala");
  assert.ok(Math.abs(prost() / V0 - 1) < 0.12, `prostornina ${(prost() / V0).toFixed(2)}`);
  assert.ok(j1.x < 0.65 * j0.x && j1.y * um > j0.y * um * T.krci(1)[1] + 1, "jedro se ni nagrbančilo");
  assert.match(r.nadzor.find((n) => n.id === "dolzina").vrednost(), /^29 µm \(sproščena 50 µm\)$/);
  r.dispose();
});

test("3D gladka mišična celica: organeli so v citoplazmi ob polih jedra, kromatin je v jedru", { skip }, async () => {
  for (const kakovost of KAKOVOSTI) {
    const { THREE, r, T } = await zgradi(kakovost), { um, jh, HJ, rob, XL, XD, rez, lega } = T;
    const vJedru = (v, m) => Math.abs(v.x) < HJ && Math.abs(v.y) < jh(v.x) + m;
    for (const id of ["mitM", "golM", "erM", "srM"]) for (const v of oglisca(THREE, T[id])) {
      assert.ok(v.x > XL && v.x < XD && v.y < rob(v.x, true) - 0.1 * um && v.y > rob(v.x, false) + 0.1 * um, `${kakovost} ${id}: zunaj celice`);
      assert.ok(!vJedru(v, 0.02 * um), `${kakovost} ${id}: v jedru`);
      assert.ok(v.z < rez(v.x) + 0.45 * um, `${id} lebdi nad rezom`);
    }
    assert.ok(T.mitK.length >= 6 && T.mitK.some((m) => m.x < 0) && T.mitK.some((m) => m.x > 0), `mitohondrijev ${T.mitK.length}`);
    for (const m of T.mitK) assert.ok(Math.abs(m.x) * um > HJ * 0.98 && Math.abs(m.x) < 17, "mitohondrij ni ob polu jedra");
    for (const k of [0, 1]) for (const a of T.mitK) for (const b of T.mitK) if (a !== b) { const p = lega(a.p, k), dx = Math.abs(p.x), dy = p.y, q = lega(b.p, k); assert.ok(Math.abs(Math.abs(q.x) - dx) > (a.l + b.l) * um || Math.sign(a.x) !== Math.sign(b.x) || Math.abs(q.y - dy) > 0.38 * um, `krčenje ${k}: mitohondrija se prekrivata`); }
    for (const v of oglisca(THREE, T.krom)) assert.ok(vJedru(v, 0) && v.z < 0.1 * um && Math.hypot(v.y, v.z) < jh(v.x), `${kakovost}: kromatin sega iz jedra`);
    r.dispose();
  }
});

test("3D gladka mišična celica, izsek: kaveole med ploščicami in nad SR, reža do živca, zožena reža na presledkovnem stiku", { skip }, async () => {
  const { THREE, r, T } = await zgradi("visoka", { pogled: "izsek" }), { um, vrh, omT, odT, ploscice, srP, LM } = T, d = r.deli;
  assert.ok(Math.abs(r.merilo.m * 1e6 / 2 * um - 1) < 1e-9);
  const nase = ploscice.filter((w) => w.i !== 9);
  assert.equal(nase.length, 2);
  for (const c of omT) for (const w of nase) assert.ok(Math.abs(c.x - w.p.x) > 0.17, "kaveola je na gosti ploščici");
  assert.ok(odT.length > 60);
  for (const c of odT) assert.ok(Math.abs(c.y - vrh(c.z)) < 1e-9, "odprtina kaveole ni na membrani");
  assert.ok(new Set(odT.map((c) => c.z.toFixed(3))).size >= 8, "kaveole niso v vrstah");
  for (const P of srP) for (const p of P) assert.ok(p.y < vrh(0) - 0.035 && p.y > vrh(0) - 0.6 * um, "SR ni tik pod kaveolami");
  let naj = Infinity; for (const v of oglisca(THREE, T.zivZun)) naj = Math.min(naj, (v.y - vrh(Math.max(-1, v.z))) / um);
  assert.ok(naj > 0.1 && naj < 0.5, `živec je ${(naj * 1000).toFixed(0)} nm od celice`);
  assert.ok(T.reza((T.PS0 + T.PS1) / 2, 0) < 0.3 * T.reza(0.6, 0) && T.reza(0.6, 0) > 0, "na stiku se reža ne zoži");
  assert.ok(d.some((x) => x.id === "mesicki") && /T-cevk gladka mišična celica nima/.test(d.find((x) => x.id === "sarkoplazemski-retikulum").opis));
  assert.ok(!d.some((x) => x.id === "t-cevke" || x.id === "sarkomera"));
  // vse mreže izseka so v kosu: filamenti ne segajo čez rob, tudi skrčeni
  for (const k of [0, 1]) { r.nadzor.find((n) => n.id === "krcenje").ob(k); const [s] = T.krci(k); for (const m of [T.aktM, T.mioM, T.mitM]) for (const v of oglisca(THREE, m)) assert.ok(Math.abs(v.x) < T.X * s + 0.004, `krčenje ${k}: filament sega iz izseka`); }
  assert.ok(LM / um < 1.8);
  r.dispose();
});

test("3D gladka mišična celica: vsak del na seznamu se v svojem pogledu res vidi, napis leži na njem, sprostitev pomnilnika", { skip }, async () => {
  for (const kakovost of KAKOVOSTI) for (const zacetek of [{}, { prikaz: "cela" }, { krcenje: 1 }, { pogled: "izsek" }, { pogled: "izsek", krcenje: 1 }]) {
    const { THREE, r } = await zgradi(kakovost, zacetek), opis = `${kakovost} ${JSON.stringify(zacetek)}`;
    r.group.updateMatrixWorld(true);
    const smer = new THREE.Vector3(...r.pogled({ pokoncno: false })).normalize(), rc = new THREE.Raycaster(), mreze = [], c = new THREE.Vector3();
    for (const d of r.deli) for (const m of d.meshes) if (m.visible && !m.isPoints) { m.geometry.computeBoundingSphere(); mreze.push(m); }
    assert.equal(r.deli.length, zacetek.pogled ? 17 : zacetek.prikaz ? 4 : 22, opis);
    for (const d of r.deli) {
      c.set(...d.tocka);
      let naj = Infinity; const v = new THREE.Vector3();
      for (const m of d.meshes) if (m.visible) for (const p of oglisca(THREE, m)) naj = Math.min(naj, v.copy(p).applyMatrix4(m.matrixWorld).distanceTo(c));
      assert.ok(naj < 0.075, `${opis}: točka dela ${d.id} je ${naj.toFixed(3)} od dela`);
      const tarce = [c.clone()]; for (const m of d.meshes) if (m.visible) { let i = 0; const n = m.geometry.attributes.position.count * (m.isInstancedMesh ? m.count : 1), k = Math.max(1, Math.floor(n / 120)); for (const p of oglisca(THREE, m)) if (i++ % k === 0) tarce.push(p.clone().applyMatrix4(m.matrixWorld)); }
      const vidna = tarce.some((t) => { rc.set(t.clone().addScaledVector(smer, 4), smer.clone().negate()); const h = rc.intersectObjects(mreze, false).find((x) => !x.object.material.transparent || x.object.userData.del === d.id); return !h || h.object.userData.del === d.id || h.distance > 4 - 1e-3; });
      assert.ok(vidna, `${opis}: del ${d.id} se od spredaj ne vidi`);
    }
    const G = new Set(), I = new Set(); r.group.traverse((m) => { if (m.geometry) { G.add(m.geometry); m.geometry.addEventListener("dispose", () => G.delete(m.geometry)); } if (m.isInstancedMesh) { I.add(m); m.addEventListener("dispose", () => I.delete(m)); } if (m.material) { I.add(m.material); m.material.addEventListener("dispose", () => I.delete(m.material)); } });
    r.dispose();
    assert.equal(G.size + I.size, 0, `${opis}: ostane ${G.size} geometrij in ${I.size} primerkov ali materialov`);
  }
});
