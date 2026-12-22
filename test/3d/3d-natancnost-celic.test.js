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
