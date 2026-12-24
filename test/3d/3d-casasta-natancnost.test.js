import test from "node:test";
import assert from "node:assert/strict";
import { IMA_THREE, namestiPlatno } from "./3d-preveri-gradnik.js";
import { mrezeOvojev } from "../../public/3d/ovoji.js";

// Accuracy of the goblet cell model: sizes, positions of organelles, packing of mucin granules, exocytosis, neighbours.
// Geometry lives in µm inside `svet` (y = 0 base of the cells, z = 0 plane of the cut).
const skip = IMA_THREE ? false : "three ni nameščen", KAK = ["visoka", "nizka"];
const zgradi = async (kakovost = "nizka", ctx = {}) => {
  namestiPlatno();
  const THREE = await import("three"), mod = await import("../../public/3d/modeli/celice/casasta.js");
  const r = mod.zgradi(THREE, { kakovost, gibanje: false, ...ctx });
  return { THREE, r, info: mod.info, P: r.group.userData.preizkus };
};
const del = (r, id) => { const d = r.deli.find((x) => x.id === id); assert.ok(d, `manjka del ${id}`); return d; };
const nadzor = (r, id) => r.nadzor.find((n) => n.id === id);
// vertices of all meshes of a part in µm
function* tocke(THREE, P, d) {
  const v = new THREE.Vector3(), M = new THREE.Matrix4();
  for (const m of d.meshes) {
    if (!m.isMesh) continue;
    m.updateMatrix();
    const p = m.geometry.attributes.position, n = m.isInstancedMesh ? m.count : 1;
    for (let k = 0; k < n; k++) { M.copy(m.matrix); if (m.isInstancedMesh) { m.getMatrixAt(k, M); M.premultiply(m.matrix); } for (let i = 0; i < p.count; i++) yield v.fromBufferAttribute(p, i).applyMatrix4(M); }
  }
}
const odOsi = (P, p) => Math.hypot(p.x, p.z) / P.valov(Math.atan2(p.z, p.x), p.y); // distance from the axis without the wall ripple
const vJedru = (P, p, m = 0) => { const n = p.clone().sub(P.J), l = n.length(); return l < P.RJ(n.divideScalar(l)) - m; };
const okvir = (THREE, P, d) => { const b = new THREE.Box3(); for (const p of tocke(THREE, P, d)) b.expandByPoint(p); return b; };

test("3D čašasta celica: mere v µm (celica, teka, zrnca, mikrovili) se ujemajo z merilom", { skip }, async () => {
  for (const k of KAK) {
    const { THREE, r, info, P } = await zgradi(k);
    assert.ok(Math.abs(P.svet.scale.x * info.merilo.m * 0.5e6 - 1) < 1e-9, "merilo se ne ujema s pomanjšavo");
    const c = okvir(THREE, P, del(r, "membrana")), v = c.max.y - c.min.y;
    assert.ok(v > 20 && v < 25, `celica je visoka ${v.toFixed(1)} µm`);
    assert.ok(P.rG(14) > 2.2 * P.rG(2) && 2 * P.rG(14) > 6 && 2 * P.rG(14) < 10, "teka ni razširjena nad ozkim dnom");
    // real granule size from the built geometry, not from the packing radius
    const O6 = [[1, 0, 0], [0, 1, 0], [0, 0, 1], [-1, 0, 0], [0, -1, 0], [0, 0, -1]].map((x) => new THREE.Vector3(...x));
    const premeri = P.kosi.filter((q) => !q.rez).map((q) => O6.reduce((s, d) => s + P.polmerZrnca(q, d), 0) / 3);
    const sr = premeri.reduce((a, b) => a + b, 0) / premeri.length;
    assert.ok(sr > 0.8 && sr < 1.2, `povprečni premer zrnca ${sr.toFixed(2)} µm`);
    for (const [, , , l] of P.mvT.slice(0, P.nSosed)) assert.ok(l > 1 && l < 1.6, `mikrovil ${l} µm`);
    for (const [, , , l] of P.mvT.slice(P.nSosed)) assert.ok(l < 0.7, "mikrovil čašaste celice ni kratek");
    assert.ok(P.mvT.length - P.nSosed < 0.08 * P.nSosed, "čašasta celica ima preveč mikrovilov");
    r.dispose();
  }
});

test("3D čašasta celica: zrnca so v teki, tesno zložena in se ne prekrivajo", { skip }, async () => {
  for (const k of KAK) {
    const { THREE, r, P } = await zgradi(k), { Z, TM, golA, golBk, YG } = P;
    assert.ok(Z.length > 280, `zrnc je ${Z.length}`);
    for (const id of ["zrnca-sluzi", "nezrela-zrnca"]) for (const p of tocke(THREE, P, del(r, id))) {
      assert.ok(p.z <= 0.006, `${k}: zrnce sega čez prerez`);
      // depth under the membrane, measured from the nearest point of the cell outline
      const d = odOsi(P, p); let b = null, m = Infinity; for (const t of P.profil) { const q = (t[0] - d) ** 2 + (t[1] - p.y) ** 2; if (q < m) { m = q; b = t; } }
      const glob = (b[0] - d) * b[2] + (b[1] - p.y) * b[3];
      assert.ok(glob > TM + 0.01, `${k}: zrnce sega v membrano pri y = ${p.y.toFixed(1)} (${glob.toFixed(2)})`);
      if (p.y < YG) assert.ok(Math.hypot(odOsi(P, p) / golA(0), (p.y - YG) / golBk(0)) < 1.01, `${k}: zrnce sega v Golgijev aparat`);
    }
    const v = new THREE.Vector3();
    P.kosi.forEach(({ a }) => {
      for (const b of Z) if (b !== a) assert.ok(a.p.distanceTo(b.p) > 0.55 * (a.r + b.r), `${k}: zrnci se prekrivata`);
    });
    // packing: random points of the theca are mostly inside some granule
    let v1 = 0, n = 0, s = 7; const u = () => ((s = (s * 16807) % 2147483647) - 1) / 2147483646;
    while (n < 1500) { v.set(8 * u() - 4, 11.5 + 9 * u(), -0.3 - 2.6 * u()); if (P.rob(v) < 0.1 || P.ovire.some((o) => o.p.distanceTo(v) < o.r)) continue; n++; if (Z.some((b) => b.p.distanceTo(v) < b.r * 1.08)) v1++; }
    assert.ok(v1 / n > 0.78, `${k}: teka je polna le ${(100 * v1 / n).toFixed(0)} %`);
    r.dispose();
  }
});

test("3D čašasta celica: organeli so v celici, ne segajo v jedro in si sledijo ER, jedro, Golgijev aparat, teka", { skip }, async () => {
  for (const k of KAK) {
    const { THREE, r, P } = await zgradi(k), { TM } = P;
    for (const id of ["jedro", "zrnati-er", "ribosomi", "golgi", "mitohondrij", "keratin", "jedrce"]) for (const p of tocke(THREE, P, del(r, id))) {
      assert.ok(odOsi(P, p) < P.rG(p.y) - TM + 0.005 && p.y > TM, `${k}: ${id} sega iz celice pri y = ${p.y.toFixed(1)}`);
      assert.ok(p.z < 0.03, `${k}: ${id} sega čez prerez`);
      if (!/^jedr/.test(id)) assert.ok(!vJedru(P, p, 0.01), `${k}: ${id} sega v jedro pri y = ${p.y.toFixed(1)}`);
    }
    const g = okvir(THREE, P, del(r, "golgi")), j = okvir(THREE, P, del(r, "jedro")), z = okvir(THREE, P, del(r, "zrnca-sluzi")), m = okvir(THREE, P, del(r, "mitohondrij"));
    assert.ok(j.max.y < g.min.y && z.min.y > j.max.y + 2 && m.min.y < j.min.y, `${k}: napačen vrstni red`);
    assert.equal(P.NG, 7);
    // nucleus: blunt triangle, broad side towards the theca
    const sir = (y0, y1) => { let s = 0; for (const p of tocke(THREE, P, del(r, "jedro"))) if (p.y > y0 && p.y < y1) s = Math.max(s, Math.abs(p.x)); return s; }, h = j.max.y - j.min.y;
    assert.ok(sir(j.max.y - h * 0.3, j.max.y) > 1.6 * sir(j.min.y, j.min.y + h * 0.25), `${k}: jedro ni trikotno`);
    // Golgi cup opens upwards: rim is high and wide, bottom lies on the axis
    let rob = -Infinity, dno = Infinity; for (const p of tocke(THREE, P, del(r, "golgi"))) { if (odOsi(P, p) > 3) rob = Math.max(rob, p.y); if (odOsi(P, p) < 0.3) dno = Math.min(dno, p.y); }
    assert.ok(rob - dno > 2.5, `${k}: Golgijev aparat ni skodelica`);
    r.dispose();
  }
});

test("3D čašasta celica: eksocitoza poteka v pravem vrstnem redu in ohrani membrano zrnca", { skip }, async () => {
  const { r, P } = await zgradi("visoka"), d = nadzor(r, "izlocanje"), izpis = nadzor(r, "korak-izlocanja"), A0 = 4 * Math.PI * P.R0 ** 2;
  let prejR = 0, prejV = -Infinity; const koraki = [];
  for (let v = 0; v <= 100; v += 2) {
    d.ob(v); const s = P.stanje(), y0 = P.yVrh(0); koraki.push(izpis.vrednost()[0]);
    if (!s.zlito) { assert.ok(s.yz + P.R0 < y0 - P.TM, "zrnce sega v membrano pred zlitjem"); assert.equal(s.mucin, null); continue; }
    assert.ok(Math.abs(2 * Math.PI * s.R ** 2 * (1 + Math.cos(s.beta)) / A0 - 1) < 1e-6, "ploščina membrane se ne ohrani");
    assert.ok(s.rn >= prejR - 1e-9, "odprtina se oži"); prejR = s.rn;
    const dno = Math.min(...s.obris.map((p) => p[1]));
    if (v >= 30 && v < 60) assert.ok(dno < y0 - 0.4, `pri ${v} % ni jamice`);
    if (v >= 98) assert.ok(dno > y0 - 0.1, "membrana se ne poravna");
    if (s.mucin) {
      const vrh = s.mucin.T.at(-1)[1]; assert.ok(vrh >= prejV - 1e-9, "mucin gre nazaj v celico"); prejV = vrh;
      for (const [q, y] of s.mucin.T) if (y < y0 - 0.05) for (const [m, ym] of s.obris) if (Math.abs(ym - y) < 0.02) assert.ok(q < m + 0.03, `pri ${v} % mucin sega skozi membrano (${q.toFixed(2)} > ${m.toFixed(2)})`);
    }
  }
  assert.ok(prejV > P.yVrh(0) + 1.5, "mucin ne pride iz celice");
  assert.deepEqual([...new Set(koraki)], ["1", "2", "3", "4"]);
  assert.deepEqual(koraki, [...koraki].sort());
  r.dispose();
});

test("3D čašasta celica: sosede se tesno ovijejo okoli čaše in jo nikjer ne prebodejo; mikrovili stojijo na celicah", { skip }, async () => {
  for (const k of KAK) {
    const { r, P } = await zgradi(k);
    for (const [i, c] of P.CELICE.entries()) for (const v of P.VRS) {
      let naj = Infinity, sir = 0;
      if (v.k < 1 || v.s > 0) continue;
      for (let a = 0; a <= 40; a++) { const p = P.tockaCelice(c, v, c.rez ? Math.PI * (1 + a / 40) : a / 20 * Math.PI), d = Math.hypot(p.x, p.z) - P.rG(p.y) * P.valov(Math.atan2(p.z, p.x), p.y); naj = Math.min(naj, d); sir = Math.max(sir, d); }
      assert.ok(naj > 0.05 && naj < 0.2, `${k}: soseda ${i} je pri y = ${v.y.toFixed(1)} oddaljena ${naj.toFixed(2)} µm`);
      if (v.y > 12 && v.y < 16) assert.ok(sir < 6.5, "soseda ob teki ni ožja"); else if (v.y < 3) assert.ok(sir > 6.5, "soseda ob dnu ni širša");
    }
    for (const [x, , z] of [...P.mvT.slice(0, P.nSosed), ...P.mvRez]) assert.ok(P.CELICE.some((c) => P.vCelici(c, x, z, P.H - 0.05, 0.1)), "mikrovil ne stoji na enterocitu");
    for (const [x, , z] of P.mvT.slice(P.nSosed)) assert.ok(z <= -0.06 && Math.hypot(x, z) < P.rG(P.H) - 0.25, "kratek mikrovil ne stoji na čašasti celici");
    r.dispose();
  }
});

test("3D čašasta celica: stiki si od vrha sledijo tesni, pasasti, dezmosomi; pod celicami bazalna membrana, vezivo in kapilara", { skip }, async () => {
  const { THREE, r, P } = await zgradi("visoka"), b = (id) => okvir(THREE, P, del(r, id));
  const [t, p, z] = [b("tesni-stiki"), b("pasasti-stik"), b("dezmosomi")];
  assert.ok(t.max.y < P.H && t.min.y > P.H - 1 && p.max.y < t.min.y && z.max.y < p.min.y, "napačen vrstni red stikov");
  for (const q of P.dezT.filter((x) => x.rez)) assert.ok(Math.abs(Math.hypot(q.p.x) - P.notranja(q.p.x < 0 ? Math.PI : 0, q.p.y) + P.GAP / 2) < 0.01, "dezmosom ni med celicama");
  assert.ok(b("bazalna-membrana").max.y <= 0 && b("vezivo").max.y < b("bazalna-membrana").max.y && b("kapilara").max.y < -0.3);
  assert.ok(2 * P.KA >= 5 && 2 * P.KA <= 10, "kapilara nima prave širine");
  assert.ok(b("sluz").min.y > P.yVrh(0), "sluz sega v celico");
  r.dispose();
});

test("3D čašasta celica: v vsakem prikazu so našteti deli vidni, točka leži na delu, izbira ne skrije celice, vse se sprosti", { skip }, async () => {
  for (const k of KAK) {
    const { THREE, r, P } = await zgradi(k), viden = (m) => { for (let o = m; o; o = o.parent) if (!o.visible) return false; return true; }, a = new THREE.Vector3(), tri = [new THREE.Vector3(), new THREE.Vector3(), new THREE.Vector3()], T = new THREE.Triangle(), q = new THREE.Vector3();
    for (const prikaz of ["cela", "kosara", "prerez"]) for (const v of [5, 46, 99]) {
      nadzor(r, "prikaz").ob(prikaz); nadzor(r, "izlocanje").ob(v); r.group.updateMatrixWorld(true);
      const id = r.deli.map((d) => d.id);
      assert.equal(id.includes("jedro"), prikaz !== "cela"); assert.equal(id.includes("zrnca-sluzi"), prikaz === "prerez");
      for (const d of r.deli) {
        const t = P.svet.worldToLocal(a.set(...d.tocka)); let naj = Infinity; const M = new THREE.Matrix4();
        for (const o of d.meshes) o.traverse((m) => {
          if (!m.isMesh || !viden(m)) return;
          const p = m.geometry.attributes.position, ix = m.geometry.index, n = m.isInstancedMesh ? m.count : 1, c = ix ? ix.count : p.count;
          m.updateMatrix(); const L = new THREE.Matrix4().copy(P.svet.matrixWorld).invert().multiply(m.matrixWorld);
          for (let i = 0; i < n; i++) { M.copy(L); if (m.isInstancedMesh) { m.getMatrixAt(i, M); M.premultiply(L); if (q.setFromMatrixPosition(M).distanceTo(t) > 3) continue; } for (let j = 0; j < c; j += 3) { for (let e = 0; e < 3; e++) tri[e].fromBufferAttribute(p, ix ? ix.getX(j + e) : j + e).applyMatrix4(M); if (tri[0].distanceToSquared(t) > 9 && c > 3000) continue; T.set(...tri).closestPointToPoint(t, q); naj = Math.min(naj, q.distanceTo(t)); } }
        });
        assert.ok(naj < 0.12, `${k}, ${prikaz}, ${v} %: točka dela ${d.id} je ${naj.toFixed(2)} µm od dela`);
      }
    }
    for (const d of r.deli) assert.deepEqual(mrezeOvojev(THREE, r.deli, d, { group: r.group }).map((m) => m.userData.del).filter((x) => /membrana|citoplazma|sosed|vezivo|stik/.test(x)), [], `izbira ${d.id} skrije ovoj`);
    const vsi = new Set(), spr = new Set(); r.group.traverse((x) => { if (x.geometry) { vsi.add(x.geometry); vsi.add(x.material); } if (x.isInstancedMesh) vsi.add(x); });
    vsi.forEach((x) => x.addEventListener("dispose", () => spr.add(x))); r.dispose();
    assert.equal(spr.size, vsi.size, `${k}: ni vse sproščeno`);
  }
});

test("3D čašasta celica: predvajanje premika izločanje, drsnik ga ustavi, pri zmanjšanem gibanju miruje", { skip }, async () => {
  const { r } = await zgradi("nizka", { gibanje: true }), d = nadzor(r, "izlocanje"), a = d.vrednost;
  for (let i = 0; i < 12; i++) r.korak(i * 0.1, 0.1);
  assert.ok(d.vrednost > a); d.ob(20); assert.equal(nadzor(r, "predvajaj").vrednost, false); assert.equal(r.korak(2, 0.1), false); assert.equal(d.vrednost, 20);
  r.dispose();
  const m = (await zgradi("nizka")).r; assert.equal(m.korak(1, 0.1), false); assert.equal(nadzor(m, "izlocanje").vrednost, a); m.dispose();
});

test("3D čašasta celica: ves cikel predvajanja je seznam delov stalen, izločanje pa ima viden del in točko na njem", { skip }, async () => {
  for (const k of KAK) for (const prikaz of ["prerez", "kosara", "cela"]) {
    const { THREE, r, P } = await zgradi(k, { gibanje: true }), d = nadzor(r, "izlocanje"), t = new THREE.Vector3(), q = new THREE.Vector3(), T = new THREE.Triangle(), o3 = [q.clone(), q.clone(), q.clone()];
    nadzor(r, "prikaz").ob(prikaz); d.ob(0); nadzor(r, "predvajaj").ob(true);
    const seznam = () => r.deli.map((x) => x.id).join(), prvi = seznam(), vidna = new Set();
    assert.equal(prvi.includes("eksocitoza"), prikaz !== "kosara");
    for (let i = 0; i < 150; i++) { // 0,1 s na korak, cikel traja okoli 11 s
      r.korak(i * 0.1, 0.1); vidna.add(d.vrednost);
      const kje = `${k}, ${prikaz}, ${d.vrednost} %`, s = P.stanje();
      assert.equal(seznam(), prvi, `${kje}: seznam delov se spremeni`);
      if (s.zlito && s.naslednje > 0.02) assert.ok(s.yz + P.R0 < Math.min(...s.obris.map((p) => p[1])) - P.TM, `${kje}: naslednje zrnce sega v membrano`);
      const e = r.deli.find((x) => x.id === "eksocitoza");
      if (!e) continue;
      P.svet.worldToLocal(t.set(...e.tocka)); let naj = Infinity;
      for (const x of e.meshes) if (x.visible) x.traverse((m) => {
        if (!m.isMesh || !m.visible || m.material.opacity < 0.3) return; // komaj vidna mreža ne šteje
        m.updateMatrix(); const M = x === m ? m.matrix : (x.updateMatrix(), x.matrix.clone().multiply(m.matrix)), p = m.geometry.attributes.position, ix = m.geometry.index;
        for (let j = 0; j < ix.count; j += 3) { o3.forEach((v, n) => v.fromBufferAttribute(p, ix.getX(j + n)).applyMatrix4(M)); naj = Math.min(naj, T.set(...o3).closestPointToPoint(t, q).distanceTo(t)); }
      });
      assert.ok(naj < 0.12, `${kje}: točka je ${naj.toFixed(2)} µm od dobro vidnega dela izločanja`);
    }
    assert.ok([[0, 5], [45, 55], [96, 100]].every(([a, b]) => [...vidna].some((x) => x >= a && x <= b)), "predvajanje ne obišče vsega cikla");
    r.dispose();
  }
});
