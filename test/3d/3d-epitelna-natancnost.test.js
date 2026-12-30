import test from "node:test";
import assert from "node:assert/strict";
import { IMA_THREE, namestiPlatno, izmeri } from "./3d-preveri-gradnik.js";

// Accuracy of the small-intestine epithelial cell (public/3d/modeli/celice/epitelna.js): sizes in µm, order of the junctions,
// organelles inside the cytoplasm, sides of the glucose transporters, visible parts and label points in every view.
const skip = IMA_THREE ? false : "three ni nameščen";
const zgradi = async (kakovost = "nizka", zacetek = {}) => {
  namestiPlatno();
  const THREE = await import("three");
  const mod = await import("../../public/3d/modeli/celice/epitelna.js");
  const r = mod.zgradi(THREE, { kakovost, gibanje: false, zacetek });
  r.group.updateMatrixWorld(true);
  return { THREE, r, info: mod.info, P: r.group.userData.preizkus };
};
const KAKOVOSTI = ["nizka", "visoka"];
const vidna = (m) => { for (let x = m; x; x = x.parent) if (!x.visible) return false; return true; };
// every vertex of a mesh in the coordinates of its parent (µm); f(point, instance)
function oglisca(THREE, m, f) {
  const p = m.geometry.attributes.position, M = new THREE.Matrix4(), v = new THREE.Vector3();
  for (let i = 0; i < (m.isInstancedMesh ? m.count : 1); i++) {
    if (m.isInstancedMesh) m.getMatrixAt(i, M);
    for (let k = 0; k < p.count; k++) f(v.fromBufferAttribute(p, k).applyMatrix4(M), i);
  }
}

test("epitelna celica: mere v µm, razmerje stranic, jedro spodaj, Golgijev aparat nad njim", { skip }, async () => {
  const { THREE, r, info, P } = await zgradi("visoka");
  assert.ok(Math.abs((2 / P.MER) - info.merilo.m * 1e6) < 1e-6, "merilo se ne ujema s pomanjšavo");
  const b = new THREE.Box3(); oglisca(THREE, P.mreze.mem, (p) => b.expandByPoint(p));
  const vis = b.max.y - b.min.y, sir = b.max.x - b.min.x;
  assert.ok(vis >= 20 && vis <= 30, `višina ${vis} µm`);
  assert.ok(sir >= 5 && sir <= 9, `širina ${sir} µm`);
  const V = (Math.sqrt(3) / 2) * P.S ** 2 * P.H;
  assert.ok(V > 1000 && V < 1700, `prostornina ${V} µm³`);
  assert.ok(P.J.y < P.H / 2 && P.J.y - P.JB > 1.5, "jedro ni v spodnji polovici");
  const g = new THREE.Box3(); oglisca(THREE, P.mreze.golgi, (p) => g.expandByPoint(p));
  assert.ok(g.min.y > P.J.y + P.JB && g.max.y < P.H - 4, "Golgijev aparat ni nad jedrom");
  assert.ok(2 * P.KR > 4 && 2 * P.KR < 9, `kapilara ${2 * P.KR} µm`);
  assert.ok(P.KC + P.KR < 0 && P.KC + P.KR > -2, "kapilara ni tik pod epitelijem");
  for (const x of P.okP) assert.ok(x.p.y > P.KC + 0.4 * P.KR, "okence ni na strani epitelija");
  r.dispose();
});

test("epitelna celica: mikrovili imajo prave mere in gostoto, vsak stoji na svoji celici", { skip }, async () => {
  const { r, P } = await zgradi("visoka");
  const vsi = [...P.mvT.bliz, ...P.mvT.zadaj, ...P.mvT.rez, ...P.mvT.spredaj], osrednji = vsi.filter((m) => m.c === 0);
  assert.ok(osrednji.length >= 1700 && osrednji.length <= 3600, `${osrednji.length} mikrovilov`);
  const gostota = osrednji.length / ((Math.sqrt(3) / 2) * P.S ** 2);
  assert.ok(gostota >= 30 && gostota <= 82, `${gostota.toFixed(0)} mikrovilov na µm²`);
  assert.ok(P.MVH >= 1 && P.MVH <= 2, "dolžina mikrovila");
  const opis = r.deli.find((d) => d.id === "mikrovili").opis, n = Number(opis.match(/narisanih (\d+)/)[1]);
  assert.ok(Math.abs(n - osrednji.length) <= 5, "opis navaja napačno število mikrovilov");
  for (const m of [...vsi, ...P.mvT.daljni]) {
    const c = P.CELICE[m.c], d = Math.max(...[0, 1, 2, 3, 4, 5].map((k) => (m.p.x - c.x) * Math.cos(k * Math.PI / 3) + (m.p.z - c.z) * Math.sin(k * Math.PI / 3)));
    assert.ok(d + 0.05 < P.S / 2 - 0.02, "mikrovil sega čez rob celice");
    assert.ok(m.p.y > P.H - 0.25 && m.p.y < P.H + 0.3, "mikrovil ne stoji na vrhu celice");
  }
  assert.ok(P.KOR >= 0.3 && P.KOR <= 1, "koreninica sega v terminalno mrežo");
  r.dispose();
});

test("epitelna celica: stiki si od vrha sledijo tesni, pasasti, dezmosom; reža je v pravih razmerjih", { skip }, async () => {
  const { THREE, r, P } = await zgradi("visoka");
  const obseg = (m) => { const b = new THREE.Box3(); oglisca(THREE, m, (p) => b.expandByPoint(p)); return b; };
  const t = obseg(P.mreze.tesni), a = obseg(P.mreze.pasasti);
  assert.ok(t.max.y < P.H && t.max.y > P.H - 0.4, "tesni stik ni tik pod vrhom");
  assert.ok(a.max.y < t.min.y, "pasasti stik ni pod tesnim");
  assert.ok(Math.max(...P.dezP.map((d) => d.p.y)) < a.min.y, "dezmosomi niso pod pasastim stikom");
  // vsi stiki ležijo ob membrani osrednje celice, znotraj nje
  for (const d of [...P.dezP, ...P.preP]) { const f = P.fCel(d.p); assert.ok(f < -0.05 && f > -0.3, `stik ni ob membrani (${f.toFixed(2)} µm)`); }
  for (const h of P.hemP) assert.ok(h.p.y < 0.25, "hemidezmosom ni na dnu");
  // pogled od blizu je v pravih merah: tesni stik se dotika, pasasti 20 nm, dezmosom 24–30 nm
  const v = P.vrh, sred = (x) => (x[0] + x[1]) / 2;
  for (let i = 0; i < 5; i++) assert.ok(v.rz(v.kY(i)) < 0.002, "membrani se v tesnem stiku ne dotikata");
  assert.ok(v.TS[0] > v.PS[1] && v.PS[0] > v.DS[1], "vrstni red stikov");
  assert.ok(Math.abs(v.rz(sred(v.PS)) - 0.02) < 0.002, "reža pasastega stika");
  assert.ok(v.rz(sred(v.DS)) >= 0.024 && v.rz(sred(v.DS)) <= 0.03, "reža dezmosoma");
  assert.ok(Math.abs(2 * v.r - 0.1) < 0.01 && v.h >= 1 && v.h <= 2, "mere mikrovila od blizu");
  r.deli.length; r.dispose();
});

for (const kakovost of KAKOVOSTI) test(`epitelna celica (${kakovost}): organeli so v citoplazmi, zunaj jedra in se ne križajo`, { skip }, async () => {
  const { THREE, r, P } = await zgradi(kakovost), { mreze } = P;
  for (const id of ["zer", "gladki", "golgi", "mitCel", "mitRez", "lizosomi", "ribosomi", "keratin", "tesni", "pasasti", "termMreza", "dezmosomi", "presledkovni"]) {
    let najF = -9, najZ = -9, vJ = 0;
    oglisca(THREE, mreze[id], (p) => { najF = Math.max(najF, P.fCel(p)); najZ = Math.max(najZ, p.z); if (P.vJedru(p, -0.25)) vJ++; });
    assert.ok(najF < -0.07, `${id} sega iz citoplazme (${najF.toFixed(3)} µm)`);
    assert.ok(najZ < 0.06, `${id} štrli pred ravnino reza (${najZ.toFixed(3)} µm)`);
    assert.equal(vJ, 0, `${id} sega v jedro`);
  }
  oglisca(THREE, mreze.jedro, (p) => assert.ok(P.fCel(p) < -0.8, "jedro sega predaleč"));
  const os = (m, s0) => [-1, -0.5, 0, 0.5, 1].map((t) => new THREE.Vector3(0.09 * (0.8 * t) ** 2, 0.8 * t, 0).multiplyScalar(s0).applyQuaternion(m.q).add(m.p));
  const M = [...P.mitP, ...P.mitC].map((m) => ({ T: os(m, m.s), r: P.MR * m.s }));
  assert.ok(M.length >= (kakovost === "visoka" ? 35 : 20), `le ${M.length} mitohondrijev`);
  for (let i = 0; i < M.length; i++) for (let j = 0; j < i; j++) for (const a of M[i].T) for (const b of M[j].T) assert.ok(a.distanceTo(b) > 0.93 * (M[i].r + M[j].r), "mitohondrija se križata");
  for (const k of P.gerK) for (const p of k.getPoints(24)) for (const m of M) for (const a of m.T) assert.ok(p.distanceTo(a) > m.r, "gladki ER gre skozi mitohondrij");
  for (const l of P.lizP) for (const m of M) for (const a of m.T) assert.ok(l.p.distanceTo(a) > m.r + 0.2 * l.s, "lizosom je v mitohondriju");
  // zgornji mikrometer (terminalna mreža) je brez organelov
  for (const id of ["mitCel", "mitRez", "gladki", "lizosomi", "zer", "golgi"]) oglisca(THREE, mreze[id], (p) => assert.ok(p.y < P.H - 1, `${id} je v terminalni mreži`));
  r.dispose();
});

test("epitelna celica: sosede so sklenjene šestkotne celice, ki se ne prekrivajo in so povsod blizu", { skip }, async () => {
  const { THREE, r, P } = await zgradi("nizka"), p = new THREE.Vector3();
  P.CELICE.forEach((c, i) => {
    const g = P.steber(c, 0).cel, n = g.attributes.position, ix = g.index.array, robovi = new Map(), kl = (a) => [0, 1, 2].map((k) => Math.round(n.array[3 * a + k] * 1e4)).join();
    for (let t = 0; t < ix.length; t += 3) for (let k = 0; k < 3; k++) { const a = kl(ix[t + k]), b = kl(ix[t + (k + 1) % 3]); if (a === b) continue; const q = a < b ? `${a}|${b}` : `${b}|${a}`; robovi.set(q, (robovi.get(q) || 0) + 1); }
    assert.equal([...robovi.values()].filter((x) => x % 2).length, 0, `celica ${i} ni sklenjena`);
    let V = 0; const a = new THREE.Vector3(), b = new THREE.Vector3(), d = new THREE.Vector3();
    for (let t = 0; t < ix.length; t += 3) V += a.fromBufferAttribute(n, ix[t]).dot(b.fromBufferAttribute(n, ix[t + 1]).cross(d.fromBufferAttribute(n, ix[t + 2]))) / 6;
    assert.ok(V > 1000, `normale celice ${i} ne gledajo navzven (${V.toFixed(0)})`);
    P.CELICE.forEach((c2, j) => { if (i !== j) for (let k = 0; k < n.count; k++) { p.fromBufferAttribute(n, k); assert.ok(P.fCel(p, c2) > 0, `celici ${i} in ${j} se prekrivata`); } });
    g.dispose();
  });
  for (let y = 0.5; y < P.H; y += 0.5) assert.ok(P.reza(y) <= 0.35, "reža je preširoka");
  assert.ok(P.reza(P.H - 0.4) < 0.5 * P.reza(12) && P.reza(2) > 2 * P.reza(12), "reža se pri tesnem stiku ne zoži ali pri dnu ne razširi");
  r.dispose();
});

test("epitelna celica: glukoza vstopi zgoraj in izstopi spodaj, 2 Na⁺ na glukozo, črpalke so ob strani", { skip }, async () => {
  const { THREE, r, P } = await zgradi("nizka", { pot: true });
  for (const p of P.naMv) assert.ok(p.y > P.H + 0.2 && p.y < P.H + 0.3 + P.MVH, "SGLT1 ni na mikrovilu");
  for (const g of P.glt) assert.ok(g.p.y < 0.3 && Math.abs(g.p.x) < P.S / 2, "GLUT2 ni na spodnji membrani");
  for (const c of P.crp) { assert.ok(c.p.y < P.H - 2 && c.p.y > 1, "črpalka ni na stranski membrani"); assert.ok(Math.abs(P.fCel(new THREE.Vector3(c.p.x, c.p.y, 0))) < 0.15, "črpalka ni v membrani"); }
  for (const k of P.potG) { const a = k.getPoint(0), b = k.getPoint(1); assert.ok(a.y > P.H + P.MVH && b.y < P.KC + P.KN && Math.abs(b.y - P.KC) < P.KN, "glukoza ne gre iz črevesa v kapilaro"); }
  for (const k of P.potN) { const a = k.getPoint(0), b = k.getPoint(1); assert.ok(a.y > P.H + P.MVH, "Na⁺ ne vstopi zgoraj"); assert.ok(Math.abs(P.fCel(new THREE.Vector3(b.x, b.y, 0))) < 0.3 && b.y > 5, "Na⁺ ne konča v medceličnem prostoru"); }
  for (const k of P.potK) { const a = k.getPoint(0), b = k.getPoint(1); assert.ok(P.fCel(new THREE.Vector3(a.x, a.y, 0)) > -0.1 && P.fCel(new THREE.Vector3(b.x, b.y, 0)) < -0.8, "K⁺ ne gre v celico"); }
  assert.equal(P.mreze.natM.count, 2 * P.mreze.gluM.count, "na glukozo ne prideta 2 Na⁺");
  r.dispose();
});

for (const kakovost of KAKOVOSTI) test(`epitelna celica (${kakovost}): v vsakem pogledu so našteti le vidni deli, točke ležijo na njih`, { skip }, async () => {
  const { THREE, r } = await zgradi(kakovost), izbira = r.nadzor.find((n) => n.id === "prikaz"), pot = r.nadzor.find((n) => n.id === "pot");
  const meja = kakovost === "visoka" ? 350000 : 60000, T = new THREE.Vector3(), a = new THREE.Vector3(), M = new THREE.Matrix4(), tr = new THREE.Triangle(), c = new THREE.Vector3(), rc = new THREE.Raycaster();
  const stevila = {};
  for (const [v, p] of [["prerez", false], ["prerez", true], ["cela", false], ["vrh", false]]) {
    izbira.ob(v); pot.ob(p); r.group.updateMatrixWorld(true);
    const x = izmeri(r.group), ime = `${v}${p ? " s potjo" : ""}`;
    assert.ok(x.tri <= meja && x.klici <= 60 && x.polmer <= 1.1, `${ime}: ${JSON.stringify(x)}`);
    const deli = r.deli; stevila[ime] = deli.length;
    const mreze = []; r.group.traverse((m) => { if (m.isMesh && vidna(m)) { if (m.isInstancedMesh) m.computeBoundingSphere(); mreze.push(m); } });
    const smer = new THREE.Vector3(...r.pogled()).normalize();
    for (const d of deli) {
      const svoje = d.meshes.filter((m) => m.isMesh && vidna(m));
      assert.ok(svoje.length, `${ime}: ${d.id} je na seznamu, a skrit`);
      T.set(...d.tocka); let naj = 9;
      for (const m of svoje) {
        const g = m.geometry, n = g.index ? g.index.count : g.attributes.position.count, ix = (i) => (g.index ? g.index.getX(i) : i), P0 = [], n0 = m.isInstancedMesh ? m.count : 1;
        g.computeBoundingSphere();
        for (let i = 0; i < n0; i++) {
          if (m.isInstancedMesh) { m.getMatrixAt(i, M); M.premultiply(m.matrixWorld); } else M.copy(m.matrixWorld);
          if (a.copy(g.boundingSphere.center).applyMatrix4(M).distanceTo(T) > g.boundingSphere.radius * M.getMaxScaleOnAxis() + 0.03) continue;
          for (let k = 0; k < g.attributes.position.count; k++) (P0[k] ||= new THREE.Vector3()).fromBufferAttribute(g.attributes.position, k).applyMatrix4(M);
          for (let k = 0; k < n; k += 3) { tr.set(P0[ix(k)], P0[ix(k + 1)], P0[ix(k + 2)]); naj = Math.min(naj, tr.closestPointToPoint(T, c).distanceTo(T)); }
        }
      }
      assert.ok(naj < 0.012, `${kakovost}, ${ime}: točka dela ${d.id} je ${naj.toFixed(3)} od dela`);
      // del je viden: vsaj iz ene smeri od spredaj ga pred točko ne zakrije drug del
      let viden = false;
      for (const [dx, dy] of [[0, 0], [0.25, 0], [-0.25, 0], [0, 0.4], [0, -0.35], [0.5, 0.2], [-0.5, -0.2], [0.35, -0.35], [0, 0.9]]) {
        const s = smer.clone().add(new THREE.Vector3(dx, dy, 0)).normalize();
        for (const [ox, oy] of [[0, 0], [0.004, 0], [-0.004, 0], [0, 0.004], [0, -0.004]]) {
          const o = T.clone().add(new THREE.Vector3(ox, oy, 0)).addScaledVector(s, 3); rc.set(o, s.clone().negate());
          const z = rc.intersectObjects(mreze, false)[0]; if (z && svoje.includes(z.object)) { viden = true; break; }
        }
        if (viden) break;
      }
      assert.ok(viden, `${kakovost}, ${ime}: del ${d.id} je zakrit`);
    }
  }
  assert.equal(stevila["prerez s potjo"] - stevila.prerez, 6, "deli poti glukoze");
  assert.ok(stevila.prerez >= 24 && stevila.cela >= 6 && stevila.vrh >= 10, JSON.stringify(stevila));
  r.dispose();
});

test("epitelna celica: dispose sprosti vse geometrije, materiale in primerke; brez neveljavnih koordinat; brez gibanja miruje", { skip }, async () => {
  const { r } = await zgradi("nizka", { pot: true }), viri = new Set(), sprosceni = new Set();
  r.group.traverse((o) => {
    if (o.geometry) { viri.add(o.geometry); for (const a of Object.values(o.geometry.attributes)) for (const x of a.array) assert.ok(Number.isFinite(x), "neveljavna koordinata"); }
    if (o.material) viri.add(o.material);
    if (o.isInstancedMesh) viri.add(o);
  });
  for (const v of viri) v.addEventListener("dispose", () => sprosceni.add(v));
  const prej = r.group.userData.preizkus.mreze.gluM.instanceMatrix.array.slice();
  assert.equal(r.korak(3, 0.1), false); assert.deepEqual(r.group.userData.preizkus.mreze.gluM.instanceMatrix.array, prej); assert.equal(r.group.rotation.y, 0);
  r.dispose();
  assert.equal(sprosceni.size, viri.size, "vsi viri niso sproščeni");
});
