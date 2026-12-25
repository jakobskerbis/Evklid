import test from "node:test";
import assert from "node:assert/strict";
import { IMA_THREE, namestiPlatno } from "./3d-preveri-gradnik.js";

// Accuracy of the rod and cone model (public/3d/modeli/celice/palicica-cepek.js). Lengths in µm, y = 0 is the outer limiting
// membrane; the cut plane is z = 0 and the back half of the cells (z ≤ 0) is shown.
const skip = IMA_THREE ? false : "three ni nameščen";
const zgradi = async (kakovost = "nizka", zacetek = {}) => {
  namestiPlatno();
  const THREE = await import("three");
  const mod = await import("../../public/3d/modeli/celice/palicica-cepek.js");
  const r = mod.zgradi(THREE, { kakovost, gibanje: false, zacetek });
  r.group.updateMatrixWorld(true);
  return { THREE, r, info: mod.info, p: r.group.userData.preizkus };
};
const del = (r, id) => { const d = r.deli.find((x) => x.id === id); assert.ok(d, `manjka del ${id}`); return d; };
// Every vertex of a mesh (all instances) in µm of view P.
function* oglisca(THREE, m, P) {
  const inv = P.m.clone().invert(), M = new THREE.Matrix4(), v = new THREE.Vector3(), a = m.geometry.attributes.position;
  for (let i = 0; i < (m.isInstancedMesh ? m.count : 1); i++) {
    M.identity(); if (m.isInstancedMesh) m.getMatrixAt(i, M);
    M.premultiply(m.matrixWorld).premultiply(inv);
    for (let q = 0; q < a.count; q++) yield [v.fromBufferAttribute(a, q).applyMatrix4(M), i];
  }
}
// Cross-section circle { r, cx } of a profile at height y (last crossing below the outer segment).
const presek = (T, y) => { for (let i = 1; i < T.length; i++) if (T[i].y >= y) { const a = T[i - 1], b = T[i], t = Math.min(1, Math.max(0, (y - a.y) / (b.y - a.y || 1))); return { r: a.r + (b.r - a.r) * t, cx: a.cx + (b.cx - a.cx) * t }; } return T[T.length - 1]; };
const meje = (T, k) => { const L = T.filter((o) => o.k === k); return { r: Math.max(...L.map((o) => o.r)), y0: Math.min(...L.map((o) => o.y)), y1: Math.max(...L.map((o) => o.y)) }; };

test("3D paličica in čepek: mere in lega glede na zunanjo mejno membrano, epitelij in svetlobo", { skip }, async () => {
  const { r, info, p } = await zgradi();
  assert.ok(Math.abs(info.merilo.m * 1e6 - 2 / p.PA.S) < 0.01, "merilo se ne ujema s pomanjšavo");
  const pal = meje(p.Tp, "zpal"), cep = meje(p.Tc, "zcep"), nP = meje(p.Tp, "notranji"), nC = meje(p.Tc, "notranji");
  assert.ok(2 * pal.r >= 1.6 && 2 * pal.r <= 2.4, `zunanji členek paličice ${2 * pal.r} µm`);
  assert.ok(2 * nP.r >= 2 && 2 * nP.r <= 3, `notranji členek paličice ${2 * nP.r} µm`);
  assert.ok(2 * nC.r >= 5.5 && 2 * nC.r <= 7, `notranji členek čepka ${2 * nC.r} µm`);
  // the peripheral cone outer segment is about half as long as that of the rod and tapers
  const razm = (cep.y1 - cep.y0) / (pal.y1 - pal.y0);
  assert.ok(razm > 0.4 && razm < 0.65, `razmerje dolžin ${razm}`);
  assert.ok(p.rCep(cep.y1) < 0.6 * p.rCep(cep.y0), "členek čepka se ne oži");
  // the rod nucleus is smaller and deeper; the cone nucleus lies just under the outer limiting membrane
  const [jP, jC] = p.JEDRI;
  assert.ok(jP.r < jC.r && jP.y + jP.h < jC.y - jC.h + 0.6 && jC.y + jC.h > -2.5 && jC.y + jC.h < 0, "lega jeder");
  // terminals: round 3 µm spherule, 6–10 µm wide pedicle that ends lower
  const kP = meje(p.Tp, "koncic"), kC = meje(p.Tc, "koncic");
  assert.ok(2 * kP.r >= 2.5 && 2 * kP.r <= 3.5 && 2 * kC.r >= 6 && 2 * kC.r <= 10 && kC.y0 < kP.y0, "končiča");
  // the rod tip touches the pigment epithelium without entering it, the cone does not reach it
  const reza = p.peY(p.XP, 0) - pal.y1;
  assert.ok(reza > 0 && reza < 0.6, `konica paličice ${reza} µm pod epitelijem`);
  assert.ok(p.peY(p.XC, 0) - cep.y1 > 3, "čepek sega do epitelija");
  // light comes from below (from the vitreous) and ends in the outer segments
  for (const [x, y0, y1] of p.FA) { const c = x < 0 ? pal : cep; assert.ok(y0 < p.DNO.c.y && y1 > c.y0 && y1 < c.y1, "smer svetlobe"); }
  r.dispose();
});

for (const kakovost of ["nizka", "visoka"]) test(`3D paličica in čepek (${kakovost}): diski paličice so prosti, gube čepka so celična membrana`, { skip }, async () => {
  const { THREE, r, info, p } = await zgradi(kakovost);
  for (const [P, m, X, T, y] of [[p.PA, p.mrezi.diski, p.XP, p.TpN, p.diskiY], [p.PB, p.mrezi.diskiB, p.XPB, p.TpBN, p.legeB.map((l) => l.p.y)]]) {
    const meja = y.map(() => [Infinity, -Infinity]);
    for (const [v, i] of oglisca(THREE, m, P)) {
      const o = presek(T, v.y);
      assert.ok(o.r - Math.hypot(v.x - X, v.z) > 0.01, `disk ${i} se dotika plazemske membrane`);
      assert.ok(v.z < 1e-4, "disk sega pred prerez");
      meja[i][0] = Math.min(meja[i][0], v.y); meja[i][1] = Math.max(meja[i][1], v.y);
    }
    for (let i = 1; i < meja.length; i++) assert.ok(meja[i][0] > meja[i - 1][1] + 0.01, "diska se dotikata");
  }
  const stevilo = p.diskiY.length + 3; // free discs + three open, still forming discs at the base
  assert.ok(info.opis.includes(`tu jih je ${stevilo}`), `v besedilu ni ${stevilo} diskov`);
  // slits: height where the profile narrows to the bridge; open on −x, closed (smooth wall) on the side of the cilium
  const reze = (T, X, R, y0, y1) => { let n = 0; for (let i = 1; i < T.length; i++) { const a = T[i - 1], b = T[i]; if (a.y > y0 && b.y < y1 && a.r < 0.45 * R(a.y) && b.r < 0.45 * R(b.y) && b.y - a.y > 0.02 && a.r > 0.2) { n++; assert.ok(Math.abs(a.cx + a.r - X - R(a.y)) < 0.08, `stena ob ciliju ni sklenjena`); assert.ok(X + R(a.y) - 2 * a.r - (X - R(a.y)) > R(a.y), "reža ni odprta navzven"); } } return n; };
  assert.equal(reze(p.Tc, p.XC, p.rCep, 7.6, 12.4), p.NG, "gube čepka");
  assert.equal(reze(p.Tp, p.XP, () => 1, 8.2, 16), 3, "odprti diski na dnu paličice");
  // the same number of discs per µm in both cells of the close-up
  assert.ok(Math.abs(p.legeB[1].p.y - p.legeB[0].p.y - p.KB) < 1e-9);
  r.dispose();
});

test("3D paličica in čepek: cilij ima 9 dvojčkov brez osrednjega para in leži ob strani", { skip }, async () => {
  const { THREE, r, p } = await zgradi("visoka", { prikaz: "povecava" });
  for (const [X, e] of [[p.XPB, 0.6], [p.XCB, 0.97]]) {
    const koti = [];
    for (const [v] of oglisca(THREE, p.mrezi.cilB, p.PB)) if (v.y > 0.1 && v.y < 0.7 && Math.hypot(v.x - X - e, v.z) < 0.2) {
      const d = Math.hypot(v.x - X - e, v.z);
      assert.ok(d > 0.05, "mikrotubul v sredini cilija");
      assert.ok(d < 0.15, "mikrotubul sega iz cilija");
      koti.push((Math.atan2(v.z, v.x - X - e) + 2 * Math.PI) % (2 * Math.PI));
    }
    // n-fold symmetry of the ring: the ninth harmonic of the vertex angles is by far the strongest
    const moc = (n) => Math.hypot(koti.reduce((q, f) => q + Math.cos(n * f), 0), koti.reduce((q, f) => q + Math.sin(n * f), 0)) / koti.length;
    assert.ok(koti.length > 100, "cilij je prazen");
    for (let n = 1; n < 18; n++) if (n !== 9) assert.ok(moc(9) > 0.12 && moc(9) > 4 * moc(n), `cilij ni devetkraten (${n})`);
  }
  assert.ok(p.ZC.p.e > 0.4 && p.ZC.c.e > 0.6, "cilij ni ob strani");
  r.dispose();
});

for (const kakovost of ["nizka", "visoka"]) test(`3D paličica in čepek (${kakovost}): organeli ostanejo v citoplazmi, kromatin v jedru`, { skip }, async () => {
  const { THREE, r, p } = await zgradi(kakovost);
  const vCelici = (v) => [p.TpN, p.TcN].some((T) => { const o = presek(T, v.y); return Math.hypot(v.x - o.cx, v.z) < o.r; });
  for (const [ime, L] of Object.entries({ mitohondriji: p.mrezi.mitM, er: [p.mrezi.er], golgi: [p.mrezi.golgi], ribosomi: [p.mrezi.rib], mesicki: [p.mrezi.mes] })) for (const m of L) for (const [v] of oglisca(THREE, m, p.PA)) {
    assert.ok(vCelici(v), `${ime} sega iz celice pri ${v.toArray().map((x) => x.toFixed(2))}`);
    assert.ok(v.z < 0.08, `${ime} sega pred prerez`);
    for (const j of p.JEDRI) assert.ok(((v.x - j.x) / j.r) ** 2 + ((v.y - j.y) / j.h) ** 2 + (v.z / j.r) ** 2 > 1, `${ime} v jedru`);
  }
  for (const m of [p.mrezi.krom, p.mrezi.jedrce]) for (const [v] of oglisca(THREE, m, p.PA)) assert.ok(p.JEDRI.some((j) => ((v.x - j.x) / (j.r - 0.1)) ** 2 + ((v.y - j.y) / (j.h - 0.1)) ** 2 + (v.z / (j.r - 0.1)) ** 2 < 1), "kromatin zunaj jedra");
  // mitochondria fill most of the ellipsoid in the cut plane, more in the cone (Hoang 2002: 74–85 % and 54–66 % of the volume)
  const delez = (T, c, y0, y1) => { let vse = 0, mito = 0; const s = 0.04, L = p.mito.filter((m) => m.z === 0 && Math.sign(m.x) === Math.sign(c)); for (let y = y0; y < y1; y += s) { const o = presek(T, y); for (let x = o.cx - o.r; x < o.cx + o.r; x += s) { vse++; if (L.some((m) => { const d = Math.max(0, Math.abs(y - m.y) - m.L / 2 + m.r); return Math.hypot(x - m.x, d) < m.r; })) mito++; } } return mito / vse; };
  const dC = delez(p.TcN, p.XC, 3.1, 6), dP = delez(p.TpN, p.XP, 3.4, 6.4);
  assert.ok(dC > 0.6 && dC < 0.86, `mitohondriji čepka ${dC.toFixed(2)}`);
  assert.ok(dP > 0.4 && dP < 0.67 && dP < dC, `mitohondriji paličice ${dP.toFixed(2)}`);
  assert.ok(Math.min(...p.mito.map((m) => m.y - m.L / 2)) > Math.max(...p.ER.map((e) => e[1])) - 0.35, "elipsoid ni nad mioidom");
  r.dispose();
});

test("3D paličica in čepek: sinapse – ena vdrtina v paličici, okoli dvajset v čepku, triade so prav razporejene", { skip }, async () => {
  const { THREE, r, p } = await zgradi("visoka");
  const cele = (c) => p.VDRT[c].reduce((a, v) => a + (v.z === 0 ? 1 : 2), 0);
  assert.equal(cele("p"), 1); assert.ok(cele("c") >= 18 && cele("c") <= 45, `vdrtin v čepku ${cele("c")}`);
  assert.equal(p.TRAK.filter((t) => t.c === "p").length, 1);
  for (const t of p.TRAK) {
    const T = t.c === "p" ? p.TpN : p.TcN;
    for (const [y, z] of [[t.y0, t.z0], [t.y0 + t.h, (t.z0 + t.z1) / 2]]) { const o = presek(T, y); assert.ok(Math.hypot(t.x - o.cx, z) < o.r && y > p.dno(t.c, t.x, z), "trak ni v končiču"); }
    assert.ok(p.mesT[0].filter((m) => Math.hypot(m[0] - t.x, m[2] - (t.z0 + t.z1) / 2) < 0.7).length >= 8, "ob traku ni mešičkov");
  }
  // vesicles above the membrane; processes of other neurons only outside it, in the cleft
  for (const m of p.mesT.flat()) assert.ok(m[1] - p.RV > p.dno(m[0] < -1.5 ? "p" : "c", m[0], m[2]), "mešiček v špranji");
  const vrh = { p: [-Infinity, -Infinity], c: [-Infinity, -Infinity] }, C = p.mrezi.dend.geometry.attributes.color; let i = 0;
  for (const [v] of oglisca(THREE, p.mrezi.dend, p.PA)) {
    const c = v.x < -1.5 ? "p" : "c", D = p.DNO[c], zelena = C.getY(i) > C.getX(i); i++;
    if (v.y > D.y) assert.ok(v.y < p.dno(c, v.x, v.z), `izrastek prebada membrano pri ${v.toArray().map((x) => x.toFixed(2))}`);
    vrh[c][zelena ? 0 : 1] = Math.max(vrh[c][zelena ? 0 : 1], v.y);
  }
  for (const c of ["p", "c"]) assert.ok(vrh[c][1] > p.DNO[c].y + 0.05 && vrh[c][0] > vrh[c][1] + 0.08, "horizontalna izrastka ne segata globlje od bipolarnega");
  r.dispose();
});

test("3D paličica in čepek: v temi ioni vstopajo in je glutamata veliko, na svetlobi obratno", { skip }, async () => {
  const { THREE, r, p } = await zgradi("nizka");
  const osv = r.nadzor.find((n) => n.id === "osvetlitev"), pr = r.nadzor.find((n) => n.id === "prikaz"), nap = r.nadzor.find((n) => n.id === "napetost");
  const mV = () => Number(nap.vrednost().match(/−(\d+)/)[1]);
  const vClenku = () => { let n = 0; for (const [m, P, L] of [[p.ioniA, p.PA, [[p.XP, () => 0.95, 8.4, 17], [p.XC, (y) => p.rCep(y) - 0.05, 7.7, 12]]], [p.ioniB, p.PB, [[p.XPB, () => 0.95, 1, 3.3], [p.XCB, (y) => p.rCepB(y) - 0.05, 1, 3.3]]]]) for (const [v] of oglisca(THREE, m, P)) if (L.some(([x, R, a, b]) => v.y > a && v.y < b && Math.abs(v.x - x) < R(v.y))) n++; return n; };
  const glu = () => { const d = r.deli.find((x) => x.id === "glutamat"); return d.meshes.filter((m) => m.visible).reduce((a, m) => a + m.geometry.attributes.position.count, 0); };
  const vidniFotoni = () => { let n = 0; r.group.traverseVisible((o) => { if (o.isPoints && o.material.size === 0.1) n++; }); return n; };
  osv.ob("tema"); const tema = [vClenku(), glu(), mV(), vidniFotoni()];
  osv.ob("svetloba"); const luc = [vClenku(), glu(), mV(), vidniFotoni()];
  assert.ok(tema[0] >= 15 && luc[0] === 0, `ionov v členkih ${tema[0]} → ${luc[0]}`);
  assert.ok(luc[1] > 0 && luc[1] < tema[1] / 4, `glutamat ${tema[1]} → ${luc[1]}`);
  assert.ok(luc[2] > tema[2] + 15, "ni hiperpolarizacije");
  assert.deepEqual([tema[3], luc[3]], [0, 1]);
  // channels of the rod sit only in the plasma membrane, not in the discs
  for (const [x, y] of p.KAN.A) if (x < 0) assert.ok(Math.abs(Math.abs(x - p.XP) - 0.965) < 1e-6 && y > 8.2, "kanalček ni v plazemski membrani");
  pr.ob("povecava"); assert.ok(r.merilo.m < 1e-5); pr.ob("prerez"); assert.equal(r.merilo.m, 44e-6);
  r.dispose();
});

test("3D paličica in čepek: sosednje celice in Müllerjevo tkivo ne segajo v čutnici in druga v drugo", { skip }, async () => {
  const { THREE, r, p } = await zgradi("nizka");
  assert.ok(p.sosedi.length >= 12, "premalo paličic okoli čepka");
  p.sosedi.forEach((a, i) => { for (const b of p.sosedi.slice(i + 1)) assert.ok(Math.hypot(a[0] - b[0], a[1] - b[1]) > 2.4, "paličici se prekrivata"); });
  const telesa = [...p.SPREDAJ.map(([, , [x, y]]) => [x, y, p.zS]), ...p.TELZ];
  telesa.forEach((a, i) => { for (const b of telesa.slice(i + 1)) assert.ok(Math.hypot(a[0] - b[0], a[1] - b[1], a[2] - b[2]) > 1.97 * p.RS, `telesi ${a} in ${b} se prekrivata`); });
  for (const [ime, m] of [["sosednja čutnica", p.mrezi.sosede], ["Müllerjevo tkivo", p.mrezi.glia3]]) for (const [v] of oglisca(THREE, m, p.PA)) for (const T of [p.Tp, p.Tc]) {
    if (v.y < T[0].y || v.y > T[T.length - 1].y) continue;
    const o = presek(T, v.y);
    assert.ok(Math.hypot(v.x - o.cx, v.z) > o.r - 0.02, `${ime} sega v čutnico pri ${v.toArray().map((x) => x.toFixed(2))}`);
  }
  r.dispose();
});

for (const kakovost of ["nizka", "visoka"]) test(`3D paličica in čepek (${kakovost}): deli na seznamu se vidijo, točke ležijo na njih, normale gledajo ven, vse se sprosti`, { skip }, async () => {
  const { THREE, r, p } = await zgradi(kakovost);
  const vidna = (o) => { for (; o; o = o.parent) if (!o.visible) return false; return true; };
  const rc = new THREE.Raycaster(); rc.params.Points.threshold = 0.02;
  const pr = r.nadzor.find((n) => n.id === "prikaz"), osv = r.nadzor.find((n) => n.id === "osvetlitev"), stevila = {};
  for (const v of ["prerez", "cela", "povecava"]) for (const s of ["tema", "svetloba"]) {
    pr.ob(v); osv.ob(s); r.group.updateMatrixWorld(true);
    stevila[v] = r.deli.length;
    const P = v === "povecava" ? p.PB : p.PA, vse = []; r.group.traverseVisible((o) => { if (o.isMesh) vse.push(o); });
    for (const d of r.deli) {
      const T = new THREE.Vector3(...d.tocka).applyMatrix4(P.m.clone().invert());
      let naj = Infinity;
      for (const m of d.meshes) if (vidna(m)) for (const [q] of oglisca(THREE, m, P)) naj = Math.min(naj, q.distanceTo(T));
      assert.ok(naj * P.S < 0.05, `${v}: točka dela ${d.id} je ${(naj * P.S).toFixed(3)} od dela`);
      if (kakovost === "visoka" || s === "svetloba") continue;
      // seen from at least one of the directions a user takes, some point of the part is not covered by another part
      const tocke = [new THREE.Vector3(...d.tocka)];
      for (const m of d.meshes) if (vidna(m)) { const L = [...oglisca(THREE, m, P)].map(([q]) => q.clone()); if (!L.length) continue; const V = []; for (const [q] of oglisca(THREE, m, P)) V.push(q.clone().applyMatrix4(P.m)); for (let i = 0; i < 12; i++) tocke.push(V[Math.floor((i / 12) * V.length)]); }
      const smeri = [[-0.3, 0.12, 0.95], [0.4, 0.5, 0.8], [0, -0.5, 0.9], [-0.9, 0.2, 0.5], [0.2, 0.6, -0.8]].map((a) => new THREE.Vector3(...a).normalize());
      const vidi = tocke.some((t) => smeri.some((n) => { rc.set(t.clone().addScaledVector(n, 3), n.clone().negate()); const h = rc.intersectObjects(vse, false).filter((x) => x.object.material.transparent !== true)[0]; return !h || h.distance > 3 - 0.012 || d.meshes.includes(h.object); }));
      assert.ok(vidi, `${v}: del ${d.id} se ne vidi`);
    }
  }
  assert.ok(stevila.cela < stevila.prerez && !r.deli.some((d) => d.id === "jedro"), "v povečavi in na celih celicah so na seznamu skriti deli");
  pr.ob("prerez");
  for (const id of ["jedro", "mitohondriji", "sinapticni-trak", "pigmentni-epitelij", "fagosom", "mullerjeve-celice"]) del(r, id);
  // closed surfaces: triangle winding agrees with outward normals (epithelium seen also from below)
  const a = new THREE.Vector3(), b = new THREE.Vector3(), c = new THREE.Vector3(), pe = p.mrezi.pe.geometry, box = pe.boundingBox || (pe.computeBoundingBox(), pe.boundingBox);
  let V = 0; const ix = pe.index, q = pe.attributes.position;
  for (let i = 0; i < ix.count; i += 3) { a.fromBufferAttribute(q, ix.getX(i)); b.fromBufferAttribute(q, ix.getX(i + 1)); c.fromBufferAttribute(q, ix.getX(i + 2)); V += a.dot(b.cross(c)) / 6; }
  const s = box.getSize(new THREE.Vector3()); assert.ok(V > 0.8 * s.x * s.y * s.z && V < s.x * s.y * s.z, "površina epitelija ni sklenjena");
  const geo = new Set(), mat = new Set(), prim = new Set(); let spr = 0;
  r.group.traverse((o) => { if (o.isSprite) return; if (o.geometry) { for (const t of Object.values(o.geometry.attributes)) for (const x of t.array) assert.ok(Number.isFinite(x), "neveljavna koordinata"); geo.add(o.geometry); } if (o.material) mat.add(o.material); if (o.isInstancedMesh) prim.add(o); });
  for (const x of [...geo, ...mat, ...prim]) x.addEventListener("dispose", () => spr++);
  r.dispose();
  assert.equal(spr, geo.size + mat.size + prim.size, "dispose ne sprosti vsega");
});
