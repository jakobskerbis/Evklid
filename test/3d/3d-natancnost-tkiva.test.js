import test from "node:test";
import assert from "node:assert/strict";
import { IMA_THREE, namestiPlatno, preveriGradnik } from "./3d-preveri-gradnik.js";

// Accuracy of the models rebuilt after the nephron and cell division: liver lobule, alveoli, photosynthesis,
// protein synthesis, atom cloud (docs/3d.md »Jetrni režnjič, mešički, fotosinteza, sinteza beljakovin, atom«).
const skip = IMA_THREE ? false : "three ni nameščen";
const zgradi = async (pot, zac = {}, kakovost = "nizka", gibanje = false) => {
  namestiPlatno();
  const THREE = await import("three");
  const mod = await import(`../../public/3d/modeli/${pot}.js`);
  return { THREE, r: mod.zgradi(THREE, { kakovost, gibanje, zacetek: zac }) };
};

test("3D prenovljena tkiva in procesi so v mejah pogodbe (trikotniki, klici, polmer)", { skip }, async () => {
  for (const [pot, id] of [["organi/jetrni-reznjic", "organ-jetrni-reznjic"], ["organi/mesicki", "organ-mesicki"], ["procesi/fotosinteza", "fotosinteza"], ["procesi/sinteza-beljakovin", "sinteza-beljakovin"]]) {
    namestiPlatno();
    const napake = await preveriGradnik(await import(`../../public/3d/modeli/${pot}.js`), id);
    assert.deepEqual(napake, [], id);
  }
});

test("3D jetrni režnjič: kri teče od roba v centralno veno, žolč v nasprotni smeri", { skip }, async () => {
  const { r } = await zgradi("organi/jetrni-reznjic"), { potiK, potiB, RH, RCV } = r.group.userData.preizkus;
  const R = (p) => Math.hypot(p.x, p.z);
  assert.ok(potiK.length > 5 && potiB.length > 5);
  for (const p of potiK) assert.ok(R(p[0]) > 0.75 * RH && R(p.at(-1)) < RCV, `kri: ${R(p[0]).toFixed(0)} → ${R(p.at(-1)).toFixed(0)} µm`);
  for (const p of potiB) assert.ok(R(p.at(-1)) > R(p[0]) + 50 && R(p.at(-1)) > 0.75 * RH, `žolč: ${R(p[0]).toFixed(0)} → ${R(p.at(-1)).toFixed(0)} µm`);
  r.dispose();
});

test("3D jetrni režnjič: jetrne celice ne segajo v centralno veno, krvničke in žolč se res premikajo po poteh naprej", { skip }, async () => {
  const { THREE, r } = await zgradi("organi/jetrni-reznjic", {}, "nizka", true), { krvPoti, bilPoti, kri, bil, RCV } = r.group.userData.preizkus;
  const M = new THREE.Matrix4(), v = new THREE.Vector3();
  let naj = Infinity;
  for (const m of r.deli.find((d) => d.id === "hepatociti").meshes.filter((x) => x.isInstancedMesh)) { // brez podlage rezine
    const p = m.geometry.attributes.position;
    for (let k = 0; k < m.count; k++) {
      m.getMatrixAt(k, M);
      for (let i = 0; i < p.count; i++) { v.fromBufferAttribute(p, i).applyMatrix4(M); naj = Math.min(naj, Math.hypot(v.x, v.z)); }
    }
  }
  assert.ok(naj > RCV - 1, `celica sega do ${naj.toFixed(1)} µm od osi vene (stena pri ${RCV})`);
  // nobena Kupfferjeva celica nima središča v jetrni celici (te so v sinusoidu)
  const kup = r.deli.find((d) => d.id === "kupffer").meshes[0], celice = r.deli.find((d) => d.id === "hepatociti").meshes.filter((x) => x.isInstancedMesh);
  assert.equal(kup.count, 14);
  for (let i = 0; i < kup.count; i++) {
    kup.getMatrixAt(i, M); const sred = new THREE.Vector3().setFromMatrixPosition(M);
    for (const m of celice) {
      m.geometry.computeBoundingBox();
      for (let k = 0; k < m.count; k++) { m.getMatrixAt(k, M); assert.ok(!m.geometry.boundingBox.containsPoint(v.copy(sred).applyMatrix4(M.invert())), `Kupfferjeva celica ${i} je v jetrni celici`); }
    }
  }
  for (const [im, poti] of [[kri, krvPoti], [bil, bilPoti]]) {
    // položaj na poti = delež najbližje točke
    const delez = () => poti.map((x, i) => { im.getMatrixAt(i, M); v.setFromMatrixPosition(M); let b = 0, d = Infinity; x.p.forEach((q, k) => { const y = Math.hypot(q.x - v.x, q.z - v.z); if (y < d) { d = y; b = k; } }); return b / x.p.length; });
    r.korak(1, 0.1); const a = delez(); r.korak(2.5, 0.1); const b = delez();
    const premik = a.map((x, i) => b[i] - x).filter((x) => Math.abs(x) > 0.005 && Math.abs(x) < 0.4);
    assert.ok(premik.length > 10 && premik.filter((x) => x > 0).length > 0.9 * premik.length, "tok teče nazaj");
  }
  r.dispose();
});

test("3D mešički: krvničke gredo ena za drugo naprej, modre ob arteriji in rdeče ob veni", { skip }, async () => {
  for (const kakovost of ["visoka", "nizka"]) {
    const { THREE, r } = await zgradi("organi/mesicki", {}, kakovost, true), { poti, krv, rbc, kap, artK, venK, zunaj } = r.group.userData.preizkus;
    for (const [ime, k, polmer] of [["arterija", artK, 20], ["vena", venK, 24]]) for (const q of k.getSpacedPoints(120)) assert.ok(zunaj(q) > polmer - 1.5, `${ime} gre skozi steno mešička (${zunaj(q).toFixed(1)} µm od osi)`);
    const razlicne = new Set(poti.map((x) => x.pts.map((p) => p.toArray().map(Math.round).join()).join("|")));
    assert.ok(razlicne.size === poti.length && poti.length >= 5, `${kakovost}: ${razlicne.size} različnih poti od ${poti.length}`);
    for (const x of poti) {
      const u = krv.filter((k) => k.pot === x).map((k) => k.u * x.L).sort((a, b) => a - b);
      assert.ok(u.length >= 3, `${kakovost}: samo ${u.length} krvničk na poti`);
      for (let i = 1; i < u.length; i++) assert.ok(u[i] - u[i - 1] > 8.5, `${kakovost}: krvnički sta ${(u[i] - u[i - 1]).toFixed(1)} µm narazen`);
    }
    const M = new THREE.Matrix4(), lega = (i) => { rbc.getMatrixAt(i, M); return new THREE.Vector3().setFromMatrixPosition(M); };
    r.korak(0, 0.01); const a = krv.map((_, i) => lega(i)), u0 = krv.map((k) => k.u);
    r.korak(0.1, 0.1); let naprej = 0, vseh = 0;
    krv.forEach((k, i) => {
      if (k.u < u0[i]) return; // prešla je na začetek poti ali teče nazaj
      const s = u0[i] * k.pot.L, j = Math.max(1, k.pot.dol.findIndex((d) => d >= s)), t = k.pot.pts[j].clone().sub(k.pot.pts[j - 1]);
      vseh++; if (lega(i).sub(a[i]).dot(t) > 0) naprej++;
    });
    assert.ok(vseh > 0.9 * krv.length && naprej > 0.9 * vseh, `${kakovost}: naprej gre ${naprej} od ${krv.length}`);
    // barva kapilar: ob arteriji več modre kot rdeče, ob veni obratno (r in b v linearnem prostoru)
    const p = kap.geometry.attributes.position, c = kap.geometry.attributes.color, v = new THREE.Vector3();
    const ob = (k) => { const T = k.getPoints(30); let s = 0, n = 0; for (let i = 0; i < p.count; i++) { v.fromBufferAttribute(p, i); if (T.some((q) => q.distanceTo(v) < 45)) { s += c.getX(i) - c.getZ(i); n++; } } return n ? s / n : NaN; };
    assert.ok(ob(artK) < 0 && ob(venK) > 0.4, `${kakovost}: barva ob arteriji ${ob(artK).toFixed(2)}, ob veni ${ob(venK).toFixed(2)}`);
    r.dispose();
  }
});

test("3D mešički: kri teče iz arterije v veno in ves čas po steni, nikoli skozi zrak ali izrez", { skip }, async () => {
  for (const kakovost of ["visoka", "nizka"]) {
    const { r } = await zgradi("organi/mesicki", {}, kakovost), { poti, vMes, hodnik, zunaj, izrez, W, artK, venK } = r.group.userData.preizkus;
    const doZile = (k, p) => Math.min(...k.getPoints(80).map((q) => q.distanceTo(p)));
    assert.ok(poti.length >= 5, "premalo poti");
    for (const x of poti) {
      assert.ok(doZile(artK, x.pts[0]) < 12 && doZile(venK, x.pts.at(-1)) < 12, "pot se ne začne v arteriji ali ne konča v veni");
      assert.ok(x.art < x.ven);
      for (const p of x.pts.slice(2, -2)) {
        const globina = Math.max(-vMes(p), -hodnik(p), zunaj(p)); // > 0: v zraku ali zunaj tkiva
        assert.ok(globina < W, `${kakovost}: kapilara ${globina.toFixed(1)} µm iz stene`);
        assert.ok(izrez(p) < 0, `${kakovost}: krvnička bi letela skozi izrez`);
      }
    }
    r.dispose();
  }
});

test("3D fotosinteza: RuBP ima 5 ogljikov in 2 fosfata, 3-PG in G3P po 3 ogljike in 1 fosfat", { skip }, async () => {
  const { r } = await zgradi("procesi/fotosinteza", { pogled: "calvin" }), { formule } = r.group.userData.preizkus;
  const st = (m) => ["C", "O", "P"].map((e) => formule[m].filter((a) => a[0] === e).length);
  assert.deepEqual(st("RUBP"), [5, 11, 2]); // C5H8O11P2 (4−)
  assert.deepEqual(st("PG3"), [3, 7, 1]); // C3H4O7P (3−)
  assert.deepEqual(st("G3P"), [3, 6, 1]); // C3H5O6P (2−)
  for (const m of Object.values(formule)) for (const a of m) if (a[4] !== undefined) {
    const b = m[a[4]], d = Math.hypot(a[1] - b[1], a[2] - b[2], a[3] - b[3]);
    assert.ok(d > 0.75 && d < 1.35, `${a[0]}–${b[0]}: vez ${d.toFixed(2)}`);
  }
  r.dispose();
});

test("3D fotosinteza: v ATP-sintazi se menjavajo podenote α in β, H⁺ potuje z obročem c od podenote a in nazaj k njej", { skip }, async () => {
  const { THREE, r } = await zgradi("procesi/fotosinteza", { pogled: "tilakoida", korak: "5" }, "nizka", true), { os, RC, FA, yM, rotor, potH } = r.group.userData.preizkus.atp;
  const g = r.deli.find((d) => d.id === "atp-sintaza").meshes[0].geometry, p = g.attributes.position, c = g.attributes.color;
  // povprečna barva zunanje strani glave v 60 smereh: šest menjav svetle in temne podenote
  const kosi = Array.from({ length: 60 }, () => [0, 0]);
  for (let i = 0; i < p.count; i++) {
    const x = p.getX(i) - os[0], z = p.getZ(i) - os[2], y = p.getY(i);
    if (Math.abs(y - 0.37) > 0.05 || Math.hypot(x, z) < 0.12 || Math.hypot(x, z) > 0.17) continue;
    const k = kosi[Math.floor(((Math.atan2(z, x) / (2 * Math.PI) + 1) % 1) * 60)];
    k[0] += c.getZ(i) / (c.getX(i) + 1e-6); k[1]++;
  }
  const b = kosi.filter((k) => k[1]).map((k) => k[0] / k[1]), sr = (Math.max(...b) + Math.min(...b)) / 2;
  const menjav = b.filter((x, i) => x > sr !== b[(i + 1) % b.length] > sr).length;
  assert.equal(menjav, 6);
  for (const P of potH) {
    const t = Array.from({ length: P.length / 3 }, (_, i) => new THREE.Vector3(P[i * 3], P[i * 3 + 1], P[i * 3 + 2]));
    const kot = (q) => Math.atan2(q.z - os[2], q.x - os[0]), naObrocu = t.filter((q) => Math.abs(q.y - yM) < 0.03 && Math.abs(Math.hypot(q.x - os[0], q.z - os[2]) - RC) < 0.06);
    let zasuk = 0;
    for (let i = 1; i < naObrocu.length; i++) { const d = kot(naObrocu[i]) - kot(naObrocu[i - 1]); zasuk += Math.atan2(Math.sin(d), Math.cos(d)); }
    assert.ok(t[0].y < yM - 0.1 && t.at(-1).y > yM + 0.1, "H⁺ ne teče iz lumna v stromo");
    for (const q of [naObrocu[0], naObrocu.at(-1)]) assert.ok(Math.cos(kot(q) - FA) > 0.8, "H⁺ ne vstopi ali izstopi pri podenoti a");
    assert.ok(zasuk < -4.5 && zasuk > -6.3, `zasuk ${zasuk.toFixed(1)} rad`);
  }
  const y0 = rotor.rotation.y; r.korak(1, 0.1); // rotation.y raste = kot (x, z) pada, enako kot H⁺
  assert.ok(rotor.rotation.y > y0);
  r.dispose();
});

test("3D sinteza beljakovin: razprti del DNK je ves čas znotraj polimeraze, sproščanje počisti vse", { skip }, async () => {
  const { THREE, r } = await zgradi("procesi/sinteza-beljakovin", {}, "nizka"), { razprti, polMesh } = r.group.userData.preizkus;
  const b = new THREE.Box3();
  for (const korak of [1, 2]) {
    r.nadzor.find((n) => n.id === "korak").ob(korak); r.korak(1, 0.1);
    r.group.updateMatrixWorld(true); b.setFromObject(polMesh, true);
    const x = razprti();
    assert.ok(x.length >= 7, `razprtih ${x.length}`);
    for (const q of x) assert.ok(q > b.min.x && q < b.max.x, `korak ${korak}: par pri ${q.toFixed(2)} zunaj ${b.min.x.toFixed(2)}–${b.max.x.toFixed(2)}`);
  }
  // kader je stalen in zajame tudi ribosom z mRNA, čeprav se model odpre pri jedru
  const { sredisce, polmer } = r.okvir;
  r.nadzor.find((n) => n.id === "korak").ob(6); r.korak(1, 0.1); r.group.updateMatrixWorld(true);
  const sr = new THREE.Vector3(...sredisce), ribosom = r.deli.filter((d) => ["mala-podenota", "velika-podenota", "mrna"].includes(d.id)).flatMap((d) => d.meshes);
  assert.ok(ribosom.length >= 3);
  for (const m of ribosom) { b.setFromObject(m, true); for (const y of [b.min.y, b.max.y]) assert.ok(Math.abs(y - sr.y) < polmer, `y = ${y.toFixed(2)} je zunaj kadra`); }
  let brez = 0; const im = [];
  r.group.traverse((o) => { if (o.isInstancedMesh) { brez++; o.addEventListener("dispose", () => im.push(o)); } });
  r.dispose();
  assert.equal(im.length, brez);
});

test("3D atom: prerez oblaka ne dobi polnega sija namiga in proti robu izgine", { skip }, async () => {
  const { r } = await zgradi("kemija/atom", { Z: "26", prikaz: "oblak" });
  const m = r.deli.find((d) => d.id === "prerez").meshes[0], p = m.geometry.attributes.position, c = m.geometry.attributes.color;
  assert.equal(m.userData.sij, 0);
  // svetlost sledi radialni porazdelitvi: 3 kolobarji pri Fe (4s nima svojega vrha), 2 pri O
  const vrhov = (g) => { const a = g.attributes.color; let n = 0; for (let i = 1; i < 120; i++) if (a.getW(i) > a.getW(i - 1) && a.getW(i) >= a.getW(i + 1)) n++; return n; };
  assert.equal(vrhov(m.geometry), 3);
  assert.match(r.deli.find((d) => d.id === "prerez").opis, /zunanja ima malo elektronov.*Kolobarja lupine K ne vidiš/);
  const kisik = (await zgradi("kemija/atom", { Z: "8", prikaz: "oblak" })).r;
  assert.doesNotMatch(kisik.deli.find((d) => d.id === "prerez").opis, /lupine K ne vidiš/);
  kisik.dispose();
  // v klinu med ploskvama ni nobene pike
  const kp = (i) => Math.atan2(p.getX(i), p.getZ(i)), n1 = 121, dno = 19 * n1; // prvi dve ploskvi sta navpični
  const f1 = kp(60), f2 = kp(dno + 60), sred = Math.atan2(Math.sin(f1) + Math.sin(f2), Math.cos(f1) + Math.cos(f2)), pol = Math.abs(Math.atan2(Math.sin(f1 - sred), Math.cos(f1 - sred)));
  let vKlinu = 0, vseh = 0;
  r.group.traverse((o) => {
    if (!o.isPoints || o.parent.isPoints || o.geometry.attributes.position.count < 20) return;
    const q = o.geometry.attributes.position;
    for (let i = 0; i < q.count; i++) { vseh++; const d = Math.atan2(q.getX(i), q.getZ(i)) - sred; if (q.getY(i) > 1e-3 && Math.abs(Math.atan2(Math.sin(d), Math.cos(d))) < pol - 1e-3) vKlinu++; }
  });
  assert.ok(vseh > 500 && vKlinu === 0, `${vKlinu} pik od ${vseh} v izrezu`);
  let naj = 0;
  for (let i = 0; i < p.count; i++) naj = Math.max(naj, Math.hypot(p.getX(i), p.getY(i), p.getZ(i)));
  for (let i = 0; i < p.count; i++) if (Math.hypot(p.getX(i), p.getY(i), p.getZ(i)) > naj - 1e-4) assert.ok(c.getW(i) < 0.01);
  r.dispose();
});
