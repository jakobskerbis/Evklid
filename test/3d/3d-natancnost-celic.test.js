import test from "node:test";
import assert from "node:assert/strict";
import { IMA_THREE, namestiPlatno } from "./3d-preveri-gradnik.js";

// Accuracy of the models rebuilt on 2026-12-22: retina, fat cell, xylem and phloem, root hair, heart muscle cell
// (docs/3d.md »Mrežnica, maščobna celica, ksilem in floem, koreninski lasek, srčna mišična celica«).
const skip = IMA_THREE ? false : "three ni nameščen";
const zgradi = async (pot, zac = {}, kakovost = "nizka") => {
  namestiPlatno();
  const THREE = await import("three");
  const mod = await import(`../../public/3d/modeli/${pot}.js`);
  return { THREE, r: mod.zgradi(THREE, { kakovost, gibanje: false, zacetek: zac }), info: mod.info };
};
const del = (r, id) => { const d = r.deli.find((x) => x.id === id); assert.ok(d, `manjka del ${id}`); return d; };

test("3D srčna mišična celica: mere, poravnane Z-linije in jedri v sredini", { skip }, async () => {
  const { THREE, r, info } = await zgradi("celice/srcna-misicna"), { SAR, RD, PR, sled, LEGE, fMreza, jedra, RJ, KAPS } = r.group.userData.preizkus;
  assert.equal(info.merilo.m, 128e-6);
  const um = 60; // 1 enota modela pred pomanjšavo = 60 µm; pomanjšava 0,94 → 128 µm na 2 enoti
  assert.ok(Math.abs((2 * um) / 0.94 - 128) < 0.5, "merilo se ne ujema s pomanjšavo");
  assert.ok(Math.abs(SAR * um - 2.1) < 0.01, "sarkomera ni dolga 2,1 µm");
  assert.ok(2 * RD * um >= 15 && 2 * RD * um <= 30, `premer celice ${2 * RD * um} µm`);
  for (const k of KAPS) assert.ok(2 * k.R * um > 5 && 2 * k.R * um < 9, `kapilara ${2 * k.R * um} µm`);
  const p = new THREE.Vector3();
  // v deblu imajo vse miofibrile isti t pri istem x, torej so Z-linije poravnane
  for (const t of [-0.55, -0.3, -0.12]) for (const [k, s] of LEGE) assert.ok(Math.abs(sled(k, s, t, p).x - t) < 0.06 * SAR, `Z-linija ni poravnana pri t = ${t}`);
  // miofibrile ostanejo v celici in zunaj jeder ter se ne križajo
  for (let t = -0.94; t < PR[1].t1 - 0.05; t += 0.01) {
    let prej = -Infinity;
    for (const k of [0, 1]) for (const [kk, s] of LEGE) {
      if (kk !== k || t > PR[k].t1 - 0.05) continue;
      sled(k, s, t, p);
      assert.ok(fMreza(p.x, p.y, 0) < -0.008, `miofibrila sega iz celice (pramen ${k}, t = ${t.toFixed(2)})`);
      for (const [cx, h] of jedra) assert.ok(((p.x - cx) / h) ** 2 + (p.y / RJ) ** 2 > 1, `miofibrila gre skozi jedro pri t = ${t.toFixed(2)}`);
      if (t < -0.05) { assert.ok(p.y > prej + 0.008, "miofibrili se križata"); prej = p.y; }
    }
  }
  r.dispose();
});

test("3D srčna mišična celica: mitohondriji so v celici in zavzemajo okoli tretjino, stiki so na pravih delih diska", { skip }, async () => {
  const { r } = await zgradi("celice/srcna-misicna"), { fMreza, mitKos, jedra, RJ, stiki, dezm, DISKI, stran, SAR } = r.group.userData.preizkus;
  let ploscina = 0;
  for (const m of mitKos) {
    assert.ok(fMreza(m.p.x, m.p.y, 0) < -0.012, "mitohondrij je zunaj celice");
    for (const [cx, h] of jedra) assert.ok(((m.p.x - cx) / h) ** 2 + (m.p.y / RJ) ** 2 > 1, "mitohondrij je v jedru");
    const b = 0.0082 * m.w; ploscina += (Math.PI * b * 0.0082 + 2 * b * 0.0135) * m.l;
  }
  let celica = 0; const d = 0.01;
  for (let x = -0.98; x < 1.05; x += d) for (let y = -0.5; y < 0.85; y += d) if (fMreza(x, y, 0) < 0 && !jedra.some(([cx, h]) => ((x - cx) / h) ** 2 + (y / RJ) ** 2 < 1)) celica += d * d;
  const delez = ploscina / celica;
  assert.ok(delez > 0.24 && delez < 0.42, `mitohondriji zavzemajo ${(100 * delez).toFixed(0)} % ploskve reza`);
  // presledkovni stiki na vzdolžnih, dezmosomi na prečnih delih stopnic; vsi ležijo na disku
  const odmik = (p) => { const k = DISKI.reduce((a, b) => (b.C.distanceTo(p) < a.C.distanceTo(p) ? b : a)); return [Math.abs(stran(k, p.x, p.y)), Math.abs((p.x - k.C.x) * k.n.x + (p.y - k.C.y) * k.n.y)]; };
  assert.ok(stiki.length >= 20 && dezm.length >= 16);
  for (const s of stiki) assert.ok(odmik(s.p)[1] < 0.63 * SAR, "presledkovni stik ni na vzdolžnem delu");
  for (const s of dezm) { const [f, a] = odmik(s.p); assert.ok(f < 1e-3 && a > 0.75 * SAR, "dezmosom ni na prečnem delu"); }
  r.dispose();
});

test("3D koreninski lasek: zrnca prsti so zunaj celic in se ne prekrivajo, jedro je v celici", { skip }, async () => {
  for (const kakovost of ["visoka", "nizka"]) {
    const { r } = await zgradi("celice/koreninski-lasek", {}, kakovost), { fCel, fVak, zrna, J, ea, eb } = r.group.userData.preizkus;
    assert.ok(zrna.length > 40);
    zrna.forEach((g, i) => {
      assert.ok(fCel(g.x, g.y, 0) > g.r, `${kakovost}: zrno ${i} sega v celico`);
      for (let j = 0; j < i; j++) assert.ok(Math.hypot(g.x - zrna[j].x, g.y - zrna[j].y) > g.r + zrna[j].r, `${kakovost}: zrni ${i} in ${j} se prekrivata`);
    });
    for (let a = 0; a < 6.28; a += 0.2) for (const f of [fCel, (x, y, z) => -fVak(x, y, z)]) assert.ok(f(J.x + Math.cos(a) * eb, J.y + Math.sin(a) * eb, 0) < 0, `${kakovost}: jedro ni v citoplazmi`);
    assert.ok(ea > eb);
    r.dispose();
  }
});

test("3D koreninski lasek: voda gre iz prsti v celico in naprej v skorjo, ionov je v vakuoli več kot v prsti", { skip }, async () => {
  const { r } = await zgradi("celice/koreninski-lasek", {}, "visoka"), { fCel, fVak, poti, ionSez, nZunaj, zrna, SK } = r.group.userData.preizkus;
  for (const { pot } of poti) {
    const T = pot.getSpacedPoints(80), konec = T.at(-1);
    assert.ok(fCel(T[0].x, T[0].y, 0) > 0, "voda se ne začne v prsti");
    assert.ok(T.some((p) => fVak(p.x, p.y, 0) < -0.02), "voda ne gre skozi vakuolo");
    assert.ok(SK.some(([x, y, ax, ay]) => Math.abs(konec.x - x) < ax && Math.abs(konec.y - y) < ay), "voda ne pride v skorjo");
    for (const p of T) assert.ok(!zrna.some((g) => Math.hypot(p.x - g.x, p.y - g.y) < g.r * 0.7), "voda gre skozi zrno");
  }
  const zunaj = ionSez.slice(0, nZunaj), znotraj = ionSez.slice(nZunaj);
  for (const i of znotraj) assert.ok(fVak(i.p.x, i.p.y, i.p.z) < 0);
  for (const i of zunaj) assert.ok(fCel(i.p.x, i.p.y, 0) > 0);
  assert.ok(znotraj.length > 2 * zunaj.length, `${znotraj.length} : ${zunaj.length}`);
  r.dispose();
});

test("3D ksilem in floem: celice tkiva se dotikajo, a ne prekrivajo; olesenela vlakna so v ksilemu", { skip }, async () => {
  const { r } = await zgradi("celice/ksilem-floem"), { TKIVO, spredaj, TRAH } = r.group.userData.preizkus;
  const vse = [...Object.values(TKIVO).flat(), ...spredaj.map(([x, q]) => [x, 0, q])];
  assert.ok(TKIVO.lesna.length > 10 && TKIVO.parenhim.length > 10 && TKIVO.floemska.length >= 4);
  vse.forEach((a, i) => { for (let j = 0; j < i; j++) { if (i >= vse.length - 8 && j >= vse.length - 8) continue; const b = vse[j]; assert.ok(Math.hypot(a[0] - b[0], a[1] - b[1]) > a[2] + b[2] - 1e-6, `celici ${i} in ${j} se prekrivata`); } });
  // strnjeno tkivo: vsaka celica v ozadju ima eno sosedo na manj kot 1,2 µm in drugo na manj kot 3,8 µm (1 enota = 150 µm)
  Object.values(TKIVO).flat().forEach((a) => {
    const [g1, g2] = vse.filter((b) => b !== a).map((b) => Math.hypot(a[0] - b[0], a[1] - b[1]) - a[2] - b[2]).sort((x, y) => x - y);
    assert.ok(g1 < 0.008 && g2 < 0.025, `celica lebdi: ${(g1 * 150).toFixed(1)} in ${(g2 * 150).toFixed(1)} µm do sosed`);
  });
  assert.ok(TKIVO.lesna.every((c) => c[0] < 0.08) && TKIVO.floemska.every((c) => c[0] > 0.08));
  // konici zaporednih traheid ležita druga ob drugi in skupaj zapolnita širino celice
  for (const [a, b] of [[0, 1], [2, 3]]) for (let y = TRAH[b][2]; y <= TRAH[a][3]; y += 0.02) {
    const [xa, fa] = TRAH[a], [xb, fb] = TRAH[b], [l, d] = [xa + fa.dx(y), xb + fb.dx(y)].sort((m, n) => m - n), sirina = fa(y) + fb(y);
    assert.ok(Math.abs(d - l - sirina) < 1e-6, `med konicama traheid je reža ali prekrivanje pri y = ${y.toFixed(2)}`);
  }
  r.dispose();
});

test("3D maščobna celica: sosednje celice ne segajo v osrednjo in ostanejo v izrezanem kosu", { skip }, async () => {
  const { THREE, r } = await zgradi("celice/mascobna");
  let S = null; r.group.traverse((o) => { if (o.userData.sosede) S = o.userData.sosede; });
  const { SOS, izhod, RSM, ZUNAJ } = S, d = new THREE.Vector3(), p = new THREE.Vector3();
  assert.equal(SOS.length, 7);
  const robovi = SOS.map((s, i) => { const T = []; for (let a = 0; a < 6.283; a += 0.05) { d.set(Math.cos(a), Math.sin(a), 0); p.copy(d).multiplyScalar(izhod(i, d)[0]).add(s.q); T.push(p.clone()); } return T; });
  robovi.forEach((T, i) => T.forEach((t) => {
    assert.ok(t.length() > RSM + 1, `soseda ${i} sega v osrednjo celico`);
    assert.ok(t.length() < ZUNAJ + 0.01, `soseda ${i} sega iz kosa`);
  }));
  // sosedi se stikata: razdalja med njima je povsod majhna (medceličnina), prekrivata se nikjer
  robovi.forEach((T, i) => { const U = robovi[(i + 1) % 7]; let m = Infinity; for (const a of T) for (const b of U) m = Math.min(m, a.distanceTo(b)); assert.ok(m > 0.3 && m < 4, `sosedi ${i} in ${(i + 1) % 7}: ${m.toFixed(1)} µm`); });
  r.dispose();
});

test("3D mrežnica: v jamici so samo čepki in nobene žile, na obodu paličice, čepki in žile", { skip }, async () => {
  const obod = await zgradi("organi/mreznica"), pega = await zgradi("organi/mreznica", { mesto: "pega" });
  const id = (r) => r.deli.filter((d) => d.meshes.length).map((d) => d.id);
  for (const x of ["cepki", "palicice", "mreznicne-zile", "mullerjeve-celice"]) assert.ok(id(obod.r).includes(x), `na obodu manjka ${x}`);
  assert.ok(id(pega.r).includes("cepki") && !id(pega.r).includes("palicice") && !id(pega.r).includes("mreznicne-zile"), "v jamici so paličice ali žile");
  obod.r.dispose(); pega.r.dispose();
});

test("3D prenovljene celice: novi deli imajo opis in lego na modelu", { skip }, async () => {
  for (const [pot, ids] of [["celice/srcna-misicna", ["kapilara", "eritrociti", "endomizij"]], ["celice/koreninski-lasek", ["skorja", "ioni"]], ["celice/ksilem-floem", ["lesna-vlakna", "parenhim", "floemska-vlakna"]], ["celice/mascobna", ["sosednje-celice", "ovoj-kapljice"]]]) {
    const { r } = await zgradi(pot);
    for (const i of ids) { const d = del(r, i); assert.ok(d.opis.length > 30 && d.meshes.length && d.tocka.every(Number.isFinite), `${pot}: ${i}`); }
    r.dispose();
  }
});

// ---------- added after review 1 of PR #1613: each of these fails when the model is broken in the described way ----------
const PET = ["organi/mreznica", "celice/mascobna", "celice/ksilem-floem", "celice/koreninski-lasek", "celice/srcna-misicna"];
const viden = (m) => { for (let o = m; o; o = o.parent) if (!o.visible) return false; return true; };
const lega = (THREE, m, i) => { const M = new THREE.Matrix4(); m.getMatrixAt(i, M); return new THREE.Vector3().setFromMatrixPosition(M.premultiply(m.matrixWorld)); };
const tockeDela = function* (THREE, m) { const p = m.geometry.attributes.position, v = new THREE.Vector3(); for (let i = 0; i < p.count; i++) yield v.fromBufferAttribute(p, i).applyMatrix4(m.matrixWorld); };

test("3D prenovljenih pet: vsak našteti del je viden v vsakem prikazu, sprostijo se tudi primerki", { skip }, async () => {
  for (const pot of PET) {
    const { r } = await zgradi(pot);
    for (const n of r.nadzor.filter((x) => x.tip === "izbira")) for (const [v] of n.moznosti) {
      n.ob(v);
      for (const d of r.deli) assert.ok(d.meshes.some(viden), `${pot}, ${n.id} = ${v}: del ${d.id} je na seznamu, a se ne vidi`);
    }
    const primerki = [], sprosceni = new Set();
    r.group.traverse((x) => { if (x.isInstancedMesh) { primerki.push(x); x.addEventListener("dispose", () => sprosceni.add(x)); } });
    r.dispose();
    assert.equal(sprosceni.size, primerki.length, `${pot}: primerki niso sproščeni`);
  }
});

test("3D prenovljenih pet: merilo se ujema z resnično velikostjo znanih delov", { skip }, async () => {
  // [model, part, axis (0 x, 1 y, 2 z), allowed range in µm]
  const MERE = [["organi/mreznica", "pigmentni-epitelij", 1, 9, 16], ["celice/mascobna", "membrana", 0, 90, 130], ["celice/ksilem-floem", "mitohondrij", 1, 1, 5], ["celice/koreninski-lasek", "sosednja-celica", 1, 15, 25], ["celice/srcna-misicna", "eritrociti", 1, 5, 6.5]];
  for (const [pot, id, os, a, b] of MERE) {
    const { THREE, r, info } = await zgradi(pot); r.group.updateMatrixWorld(true);
    const m = del(r, id).meshes[0], M = m.matrixWorld.clone();
    if (m.isInstancedMesh) { m.getMatrixAt(0, M); M.premultiply(m.matrixWorld); }
    m.geometry.computeBoundingBox();
    const s = m.geometry.boundingBox.clone().applyMatrix4(M).getSize(new THREE.Vector3()).toArray()[os] * info.merilo.m * 0.5e6;
    assert.ok(s > a && s < b, `${pot}, ${id}: ${s.toFixed(1)} µm`);
    r.dispose();
  }
});

test("3D ploskev iz polja razdalj: trikotniki in normale gledajo ven, notranja ploskev navznoter", { skip }, async () => {
  const THREE = await import("three"), { poljeCelic } = await import("../../public/3d/celice-polje.js");
  const f = (x, y, z) => Math.hypot(x, y, z) - 0.5, A = new THREE.Vector3(), B = new THREE.Vector3(), C = new THREE.Vector3(), N = new THREE.Vector3();
  for (const [noter, sg] of [[false, 1], [true, -1]]) for (const [ime, g] of Object.entries(poljeCelic(THREE).lupinaPolja(f, [-0.6, 0.6, -0.6, 0.6, 0.6], 0.06, noter))) {
    const p = g.attributes.position, n = g.attributes.normal, ix = g.index.array;
    assert.ok(ix.length > 300);
    for (let i = 0; i < ix.length; i += 3) {
      A.fromBufferAttribute(p, ix[i]); B.fromBufferAttribute(p, ix[i + 1]); C.fromBufferAttribute(p, ix[i + 2]);
      assert.ok(Math.abs(A.length() - 0.5) < 0.004, "oglišče ni na ploskvi");
      assert.ok(ime === "zadaj" ? A.z < 1e-6 : A.z > -1e-6, `${ime}: napačna polovica`);
      N.crossVectors(B.clone().sub(A), C.clone().sub(A)); if (N.length() < 1e-7) continue;
      assert.ok(N.dot(A) * sg > 0, `${ime}, noter = ${noter}: trikotnik je obrnjen narobe`);
      assert.ok(N.fromBufferAttribute(n, ix[i]).dot(A) * sg > 0, `${ime}, noter = ${noter}: normala je obrnjena narobe`);
    }
  }
});

test("3D koreninski lasek: organeli ležijo v citoplazmi, ne v vakuoli in ne v steni", { skip }, async () => {
  for (const kakovost of ["visoka", "nizka"]) {
    const { THREE, r } = await zgradi("celice/koreninski-lasek", {}, kakovost), { fCel, fVak, D_MEM, mitSez, ribP, vezSez, golgi, erK, aktK } = r.group.userData.preizkus;
    const T = { mitohondrij: [mitSez.map((x) => x.p), 0.0085], ribosom: [ribP, 0.002], mešiček: [vezSez.map((x) => x.p), 0], er: [erK.flatMap((k) => k.getPoints(80)), 0.002], aktin: [aktK.flatMap((k) => k.getPoints(80)), 0.001] };
    for (const [ime, [tocke, r0]] of Object.entries(T)) for (const p of tocke) {
      assert.ok(fVak(p.x, p.y, p.z) >= r0, `${kakovost}: ${ime} je v vakuoli`);
      assert.ok(fCel(p.x, p.y, p.z) <= -D_MEM, `${kakovost}: ${ime} je v steni ali membrani`);
    }
    // Golgi stacks are wide compared with the cytoplasm layer: every vertex counts, not only the centre
    const M = new THREE.Matrix4(), v = new THREE.Vector3(), g = golgi.geometry.attributes.position;
    for (let i = 0; i < golgi.count; i++) for (let k = 0; k < g.count; k++) {
      golgi.getMatrixAt(i, M); v.fromBufferAttribute(g, k).applyMatrix4(M);
      assert.ok(fVak(v.x, v.y, v.z) > -0.0008 && fCel(v.x, v.y, v.z) < -D_MEM + 0.0008, `${kakovost}: Golgijev aparat sega iz citoplazme`);
    }
    r.dispose();
  }
});

test("3D srčna mišična celica: T-cevke so ob Z-linijah, cevke in mitohondriji ne segajo čez interkalarni disk, krvničke gredo skozi kapilaro", { skip }, async () => {
  const { THREE, r } = await zgradi("celice/srcna-misicna"), { SAR, tcPoti, mitKos, obrisMit, DISKI, stran, eri, KAPS } = r.group.userData.preizkus;
  const cezDisk = (T) => DISKI.some((d) => { if (T.every(([x, y]) => Math.hypot(x - d.C.x, y - d.C.y) > 0.25)) return false; const s = T.map(([x, y]) => Math.sign(stran(d, x, y))); return s.some((x) => x !== s[0]); });
  assert.ok(tcPoti.length > 90, `T-cevk je ${tcPoti.length}`);
  for (const { k, t, pts } of tcPoti) {
    assert.ok(Math.abs(t / SAR - Math.round(t / SAR)) < 1e-6, "T-cevka ni ob Z-liniji");
    if (t < -0.12) for (const p of pts.slice(1)) assert.ok(Math.abs(p.x / SAR - Math.round(p.x / SAR)) < 0.06, "T-cevka ne leži na Z-liniji");
    assert.ok(!cezDisk(new THREE.CatmullRomCurve3(pts).getPoints(30).map((p) => [p.x, p.y])), `T-cevka pramena ${k} gre čez disk pri t = ${t.toFixed(2)}`);
  }
  for (const m of mitKos) assert.ok(!cezDisk(obrisMit(m)), "mitohondrij sega čez disk");
  for (const e of eri) assert.ok(2 * e.r * 60 > 5 && 2 * e.r * 60 < 8 && e.r < KAPS[0].R * 0.9, "krvnička nima prave velikosti");
  r.dispose();
});

test("3D ksilem in floem: voda teče navzgor, sladkorji navzdol; sitaste cevi nimajo jedra", { skip }, async () => {
  namestiPlatno();
  const THREE = await import("three"), r = (await import("../../public/3d/modeli/celice/ksilem-floem.js")).zgradi(THREE, { kakovost: "nizka", gibanje: true });
  for (const [tok, id, smer] of [["voda", "tok-vode", 1], ["sladkorji", "tok-sladkorjev", -1]]) {
    r.nadzor.find((n) => n.id === "tok").ob(tok);
    const m = del(r, id).meshes[0], y = (t) => { r.korak(t); r.group.updateMatrixWorld(true); return Array.from({ length: m.count }, (_, i) => lega(THREE, m, i).y); };
    const a = y(1), b = y(1.05), v = a.map((x, i) => (b[i] - x) * smer).filter((d) => Math.abs(d) < 0.5 && Math.abs(d) > 1e-7);
    assert.ok(v.length > 10 && v.filter((d) => d > 0).length > 0.8 * v.length, `${id}: tok gre v napačno smer`);
  }
  const { spredaj } = r.group.userData.preizkus, spremljevalke = [spredaj[5], spredaj[7]];
  const jedro = del(r, "jedro").meshes[0].geometry.attributes.position; // v koordinatah modela pred zasukom prizora
  for (let i = 0; i < jedro.count; i++) assert.ok(spremljevalke.some(([c, q]) => Math.abs(jedro.getX(i) - c) < q), "jedro je zunaj celice spremljevalke");
  r.dispose();
});

test("3D maščobna celica: jedro je med kapljico in membrano, kapilari obdržita premer, zamenjane geometrije se sprostijo", { skip }, async () => {
  const { THREE, r } = await zgradi("celice/mascobna"), dr = r.nadzor.find((n) => n.id === "mascoba");
  let G = null; r.group.traverse((o) => { if (o.userData.sosede) G = o; });
  const { S, mere, KAP_S, RSM } = G.userData.sosede, geometrije = () => { const T = new Set(); r.group.traverse((x) => x.geometry && T.add(x.geometry)); return T; };
  for (const v of [10, 45, 100]) {
    const prej = geometrije(), sproscene = new Set(); prej.forEach((g) => g.addEventListener("dispose", () => sproscene.add(g)));
    dr.ob(v); r.group.updateMatrixWorld(true);
    const zdaj = geometrije(); prej.forEach((g) => assert.ok(zdaj.has(g) || sproscene.has(g), `${v} %: stara geometrija ni sproščena`));
    const { Rd, Rc } = mere(), vG = (p) => G.worldToLocal(p.clone());
    for (const m of del(r, "jedro").meshes) if (!m.isInstancedMesh) for (const p of tockeDela(THREE, m)) { const q = vG(p).length(); assert.ok(q > Rd - 0.3 && q < Rc + 4, `${v} %: jedro pri ${q.toFixed(1)} µm (kapljica ${Rd.toFixed(1)}, celica ${Rc.toFixed(1)})`); }
    const C = KAP_S.map((c) => c.clone().setLength(c.length() - RSM + Rc)), kap = del(r, "kapilara").meshes.find((m) => m.userData.kapilara);
    let naj = 0; for (const p of tockeDela(THREE, kap)) { const q = vG(p), d = Math.min(...C.map((c) => Math.hypot(q.x - c.x, q.y - c.y))); naj = Math.max(naj, d); }
    assert.ok(Math.abs(naj - 3.9) < 0.6, `${v} %: polmer kapilare ${naj.toFixed(1)} µm`);
    for (const m of del(r, "sosednje-celice").meshes) for (const p of tockeDela(THREE, m)) { const q = vG(p); assert.ok(q.length() > Rc + 0.3, `${v} %: soseda sega v celico`); assert.ok(C.every((c) => Math.hypot(q.x - c.x, q.y - c.y) > 4.2), `${v} %: soseda sega v kapilaro`); }
  }
  assert.ok(S > 0);
  r.dispose();
});

test("3D mrežnica: jedra so v svojih slojih, v jamici ni paličice", { skip }, async () => {
  for (const mesto of ["obrobje", "pega"]) {
    const { THREE, r } = await zgradi("organi/mreznica", { mesto }), { Y, S, YC } = r.group.userData.preizkus; r.group.updateMatrixWorld(true);
    for (const [id, zg, sp] of [["zunanji-jedrni-sloj", "olm", "onl"], ["notranji-jedrni-sloj", "opl", "inl"], ["ganglijske-celice", "ipl", "gcl"]]) for (const m of del(r, id).meshes.filter((x) => x.isInstancedMesh)) for (let i = 0; i < m.count; i++) {
      const p = lega(THREE, m, i), x = p.x / S, y = p.y / S + YC, z = p.z / S;
      assert.ok(y < Y(zg, x, z) + 1 && y > Y(sp, x, z) - 1, `${mesto}: jedro sloja ${id} je na y = ${y.toFixed(0)} (sloj ${Y(sp, x, z).toFixed(0)} … ${Y(zg, x, z).toFixed(0)})`);
    }
    assert.equal(del(r, "veriga-cutnic").meshes.length, mesto === "pega" ? 1 : 2, `${mesto}: v verigi je napačno število čutnic`);
    r.dispose();
  }
});

// ---------- added after review 2 of PR #1613 ----------
test("3D prenovljene celice: v pogledu cele celice se da vsak našteti del res videti (ni za neprozorno steno)", { skip }, async () => {
  for (const pot of ["celice/srcna-misicna", "celice/koreninski-lasek", "celice/ksilem-floem"]) {
    const { THREE, r } = await zgradi(pot, { prikaz: "cela" }), zarek = new THREE.Raycaster(), M = new THREE.Matrix4(), smer = new THREE.Vector3();
    r.group.updateMatrixWorld(true);
    const ovire = []; r.group.traverse((o) => { if (o.isMesh && viden(o) && !(o.material.transparent && o.material.opacity < 0.75)) { o.material.side = THREE.DoubleSide; ovire.push(o); } });
    const SMERI = []; for (const x of [-1, 0, 1]) for (const y of [-1, 0, 1]) for (const z of [-1, 0, 1]) if (x || y || z) SMERI.push(new THREE.Vector3(x, y, z).normalize());
    const seVidi = (m) => {
      const p = m.geometry.attributes.position, n = 60, N = m.isInstancedMesh ? m.count : 1;
      for (let i = 0; i < n; i++) {
        M.copy(m.matrixWorld); if (m.isInstancedMesh) { m.getMatrixAt(Math.floor((i * N) / n), M); M.premultiply(m.matrixWorld); }
        const t = new THREE.Vector3().fromBufferAttribute(p, Math.floor(((i * 0.618034) % 1) * p.count)).applyMatrix4(M);
        for (const s of SMERI) {
          zarek.set(t.clone().addScaledVector(s, 4), smer.copy(s).negate()); zarek.far = 4 - 0.004;
          if (!zarek.intersectObjects(ovire.filter((o) => o !== m), false).length) return true;
        }
      }
      return false;
    };
    for (const d of r.deli) assert.ok(d.meshes.some((m) => m.isMesh && viden(m) && seVidi(m)), `${pot}: del ${d.id} je na seznamu, a ga v celi celici ni mogoče videti`);
    r.dispose();
  }
});

test("3D prenovljenih pet: izbira dela ne skrije plasti ali tkiva, ki ga ne ovija", { skip }, async () => {
  const { mrezeOvojev } = await import("../../public/3d/ovoji.js");
  const NIKOLI = [["organi/mreznica", ["notranji-jedrni-sloj", "zunanji-jedrni-sloj"]], ["celice/ksilem-floem", ["parenhim", "lesna-vlakna"]]];
  for (const kakovost of ["visoka", "nizka"]) for (const [pot, ids] of NIKOLI) for (const mesto of pot.includes("mrez") ? ["obrobje", "pega"] : [""]) {
    const { THREE, r } = await zgradi(pot, {}, kakovost); if (mesto) r.nadzor.find((n) => n.id === "mesto").ob(mesto);
    r.group.updateMatrixWorld(true);
    const deli = r.deli, plasti = ids.map((id) => [id, new Set(deli.find((d) => d.id === id).meshes)]);
    for (const d of deli) {
      const skrite = mrezeOvojev(THREE, deli, d, { group: r.group });
      for (const [id, M] of plasti) if (d.id !== id) assert.ok(!skrite.some((m) => M.has(m)), `${pot} ${mesto}: izbira dela ${d.id} skrije ${id}`);
    }
    r.dispose();
  }
});

test("3D maščobna celica: sosedi se ovijeta okoli kapilare v vsej dolžini, koordinate so veljavne", { skip }, async () => {
  for (const kakovost of ["visoka", "nizka"]) {
    const { THREE, r } = await zgradi("celice/mascobna", {}, kakovost); let G; r.group.traverse((o) => { if (o.userData.sosede) G = o; });
    const { KAP_S, mere, RSM } = G.userData.sosede, V = [0, 1, 2].map(() => new THREE.Vector3()), t = new THREE.Vector3();
    for (const s of [10, 100]) {
      r.nadzor[0].ob(s);
      const C = KAP_S.map((c) => c.clone().setLength(c.length() - RSM + mere().Rc)); let naj = Infinity;
      for (const m of del(r, "sosednje-celice").meshes) {
        const p = m.geometry.attributes.position, ix = m.geometry.index?.array, n = ix ? ix.length : p.count;
        assert.ok(p.array.every(Number.isFinite), "neveljavna koordinata");
        for (let i = 0; i < n; i += 3) {
          V.forEach((v, k) => v.fromBufferAttribute(p, ix ? ix[i + k] : i + k));
          if (C.every((c) => V.every((v) => Math.hypot(v.x - c.x, v.y - c.y) > 25))) continue;
          for (let a = 0; a <= 10; a++) for (let b = 0; b <= 10 - a; b++) {
            t.set(0, 0, 0).addScaledVector(V[0], a / 10).addScaledVector(V[1], b / 10).addScaledVector(V[2], (10 - a - b) / 10);
            if (t.z < -40.5 || t.z > -6.4) continue; // the capillary is 34 µm long
            for (const c of C) naj = Math.min(naj, Math.hypot(t.x - c.x, t.y - c.y));
          }
        }
      }
      assert.ok(naj > 4.3 && naj < 6, `${kakovost}, ${s} %: soseda je ${naj.toFixed(2)} µm od osi kapilare (stena 3,9 µm)`);
    }
    r.dispose();
  }
});

test("3D mrežnica: lekciji in naloga simulacije navajata gumba z istim imenom kot model", { skip }, async () => {
  const { readFileSync } = await import("node:fs"), { r } = await zgradi("organi/mreznica");
  const imena = r.nadzor.find((n) => n.id === "mesto").moznosti.map(([, ime]) => ime); r.dispose();
  for (const pot of ["content/lessons/BIO-SS-3/cutila.md", "content/lessons/BIO-OS-8/cutila.md", "public/sim/katalog.js"]) {
    const navedki = readFileSync(new URL(`../../${pot}`, import.meta.url), "utf8").match(/»[^«»]*rumen[ae] peg[ae][^«»]*«/gi) || [];
    assert.ok(navedki.length, `${pot}: gumb mrežnice ni omenjen`);
    for (const n of navedki) assert.ok(imena.includes(n.slice(1, -1)), `${pot}: gumba ${n} v modelu ni`);
  }
});
