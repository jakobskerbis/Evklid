// Natančnost modela skeletnega mišičnega vlakna (public/3d/modeli/celice/skeletno-vlakno.js in pomožni moduli skeletno-*.js ob njem):
// mere v µm, drseči filamenti, lega triad, mitohondrijev, jeder in delov živčno-mišičnega stika, napisi, sprostitev pomnilnika.
import { test } from "node:test";
import assert from "node:assert/strict";
import { namestiPlatno } from "./3d-preveri-gradnik.js";
import { mrezeOvojev } from "../../public/3d/ovoji.js";

let THREE = null;
try { THREE = await import("three"); } catch { /* three pride s 3D-paketom */ }
const skip = THREE ? false : "three ni nameščen";
const POGLEDI = ["vlakno", "miofibrila", "sarkomera", "stik"];

async function zgradi(kakovost = "nizka", zacetek = {}) {
  namestiPlatno();
  const m = await import("../../public/3d/modeli/celice/skeletno-vlakno.js"), r = m.zgradi(THREE, { kakovost, gibanje: false, zacetek }), T = r.group.userData.preizkus;
  return { r, T, info: m.info, n: (id) => r.nadzor.find((x) => x.id === id), p: (k) => T.zagotovi(k).preizkus, kos: (k) => T.zagotovi(k) };
}
const vidna = (o) => { for (let x = o; x; x = x.parent) if (!x.visible) return false; return true; };
// vsako oglišče mreže (tudi vseh primerkov) v koordinatah prikaza
function* oglisca(o) {
  const p = o.geometry.attributes.position, v = new THREE.Vector3(), M = new THREE.Matrix4();
  for (let i = 0; i < (o.isInstancedMesh ? o.count : 1); i++) { if (o.isInstancedMesh) o.getMatrixAt(i, M); for (let k = 0; k < p.count; k++) yield v.fromBufferAttribute(p, k).applyMatrix4(M); }
}
const kot = (p) => Math.atan2(p.z, p.y), ros = (p) => Math.hypot(p.y, p.z);
const stevilo = (s) => Number(s.replace(",", "."));

test("skeletno vlakno: ob krčenju pas A ostane 1,6 µm, pas I in cona H se zožita enako kot sarkomera", { skip }, async () => {
  const { n, p, kos, T } = await zgradi("nizka", { pogled: "sarkomera" }), S = p("sarkomera"), KS = 1 / T.PRIKAZI.sarkomera.um, M = new THREE.Matrix4();
  const sirina = (m) => { m.geometry.computeBoundingBox(); return m.geometry.boundingBox.getSize(new THREE.Vector3()).x * m.scale.x / KS; };
  const izmeri = (v) => {
    n("krcenje").ob(v);
    const [a, i, h] = n("pasovi").vrednost().match(/\d+,\d/g).map(stevilo), L = stevilo(n("dolzina").vrednost().match(/\d+,\d/)[0]);
    const xs = []; for (const q of oglisca(S.deb)) xs.push(q.x);
    const zac = []; for (let k = 0; k < S.akt.count; k++) { S.akt.getMatrixAt(k, M); zac.push(Math.abs(M.elements[12])); }
    S.akt.geometry.computeBoundingBox();
    return { a, i, h, L, deb: (Math.max(...xs) - Math.min(...xs)) / KS, tan: S.akt.geometry.boundingBox.max.x / KS, zac: zac.map((x) => x / KS), z: S.zD.position.x / KS, trakA: sirina(S.pasA), trakI: sirina(S.pasI1), H: S.conaH.visible };
  };
  const A = izmeri(0), B = izmeri(1);
  assert.deepEqual([A.L, A.a, A.i, A.h], [2.8, 1.6, 1.2, 0.4]);
  assert.deepEqual([B.L, B.a, B.i, B.h], [2.2, 1.6, 0.6, 0]);
  for (const X of [A, B]) {
    assert.ok(Math.abs(X.deb - 1.6) < 0.02, `debeli filament ${X.deb}`);
    assert.ok(Math.abs(X.tan - 1.2) < 0.03, `tanki filament ${X.tan}`);
    assert.ok(Math.abs(X.z - X.L / 2) < 1e-6, "Z-linija je na koncu sarkomere");
    assert.ok(X.zac.every((x) => Math.abs(x - X.z) < 1e-6), "vsak tanki filament se začne na Z-liniji");
    assert.ok(Math.abs(X.trakA - 1.6) < 0.03 && Math.abs(X.trakI - X.i / 2) < 0.03, `trakova ${X.trakA} ${X.trakI}`);
  }
  assert.equal(A.H, true); assert.equal(B.H, false, "cona H izgine");
  // v goli coni ob M-liniji ni glavic; vsak notranji debeli filament ima šest tankih sosed
  assert.ok(S.gl.every((g) => Math.abs(g.p.x) / KS > 0.08 && Math.abs(g.p.x) / KS < 0.8));
  const d = S.debeli[0].distanceTo(S.debeli.slice(1).reduce((a, b) => (b.distanceTo(S.debeli[0]) < a.distanceTo(S.debeli[0]) ? b : a)));
  const sredinski = S.debeli.reduce((a, b) => (b.length() < a.length() ? b : a));
  assert.equal(S.tanki.filter((t) => t.distanceTo(sredinski) < d * 0.6).length, 6);
  // progavost vlakna: delež pasu A v teksturi × dolžina sarkomere = 1,6 µm v obeh legah
  for (const k of ["vlakno", "miofibrila"]) for (const [v, L] of [[0, 2.8], [1, 2.2]]) {
    const map = kos(k).deli.miofibrile[0][0].material.map; n("krcenje").ob(v);
    const { data, width, height } = map.image; let svetle = 0; for (let j = 0; j < height; j++) if (data[j * width * 4 + 1] > 150) svetle++; // zelena sestavina je velika le v pasu I
    const z = 2 * 0.055; assert.ok(Math.abs((1 - svetle / height) * L - 1.6 - z) < 0.05, `${k} ${v}: pas A ${(1 - svetle / height) * L - z}`);
  }
});

test("skeletno vlakno: mere vlakna, sploščena jedra tik pod sarkolemo in ločene miofibrile", { skip }, async () => {
  for (const kakovost of ["visoka", "nizka"]) {
    const { r, p, kos, info } = await zgradi(kakovost), V = p("vlakno"), D = kos("vlakno").deli;
    assert.equal(info.merilo.m, 100e-6); assert.ok(Math.abs(kos("vlakno").kos.scale.x * 50 - 1) < 1e-9, "50 µm na enoto");
    assert.ok(2 * V.R >= 30 && 2 * V.R <= 60, "človeško vlakno");
    assert.ok(V.J.length >= 5, "mnogo jeder");
    const jM = D.jedra[0][0], naJ = jM.geometry.attributes.position.count / V.J.length, os = V.J.map(() => ({ x: [9e9, -9e9], r: [9e9, -9e9] }));
    let i = 0; for (const q of oglisca(jM)) {
      const j = Math.floor(i++ / naJ), a = kot(q), ro = ros(q);
      assert.ok(ro < V.rS(q.x, a) - V.D && ro > 14.5, `jedro ${j} pri polmeru ${ro.toFixed(2)} µm`);
      os[j].x = [Math.min(os[j].x[0], q.x), Math.max(os[j].x[1], q.x)]; os[j].r = [Math.min(os[j].r[0], ro), Math.max(os[j].r[1], ro)];
    }
    for (const o of os) { const l = o.x[1] - o.x[0], d = o.r[1] - o.r[0]; assert.ok(l > 8 && l < 15 && d > 1 && d < 3 && l / d > 4, `jedro ${l.toFixed(1)} × ${d.toFixed(1)} µm`); }
    // miofibrile: 1–2 µm, ne sekajo se in ostanejo v vlaknu
    assert.ok(V.CEL.length > 250, "vlakno je polno miofibril");
    for (const c of V.CEL) {
      const pr = [0, 0.5, 1, 1.5, 2, 2.5].map((a) => c.r(a) + c.r(a + Math.PI)), s = pr.reduce((a, b) => a + b) / pr.length; assert.ok(s > 0.9 && s < 2.2, `miofibrila ${s.toFixed(2)} µm`);
      for (let k = 0; k < 24; k++) { const a = (k / 24) * 2 * Math.PI, y = c.y + Math.cos(a) * c.r(a), z = c.z + Math.sin(a) * c.r(a); assert.ok(Math.hypot(y, z) <= V.R_MF + 0.05); for (const e of V.CEL) if (e !== c && Math.hypot(y - e.y, z - e.z) < 2) assert.ok(Math.hypot(y - e.y, z - e.z) > e.r(Math.atan2(z - e.z, y - e.y)) - 0.02, "miofibrili se sekata"); }
    }
    r.dispose();
  }
});

test("skeletno vlakno: dve T-cevki na sarkomero na meji pasov A in I, cisterni ob njiju, mitohondriji v pasu I", { skip }, async () => {
  const { n, p, kos, T } = await zgradi("nizka", { pogled: "miofibrila" }), Q = p("miofibrila"), V = p("vlakno");
  for (const t of V.TC) assert.ok(Math.abs(Math.abs(t.x - t.m) - 0.8) < 1e-9, "T-cevka na meji A–I");
  for (const { c, od, doK } of V.PLASC) assert.ok(doK - od >= 1 && c.xE > od * 2.8);
  assert.equal(V.TC.length, V.PLASC.reduce((s, e) => s + 2 * (e.doK - e.od), 0), "dve na sarkomero");
  // cela sarkomera v sredini prikaza ima natanko dve triadi na miofibrilo s SR
  for (const c of new Set(Q.TRI.map((t) => t.c))) if (c.sr[1] > 1) assert.deepEqual(Q.TRI.filter((t) => t.c === c && t.m === 0).map((t) => Math.round(t.x * 100)).sort((a, b) => a - b), [-80, 80]);
  // ob krčenju triada ostane 0,8 µm od sredine sarkomere (izmerjeno na mreži cevke)
  for (const v of [0, 1]) {
    n("krcenje").ob(v); const s = T.krc.s, xs = [];
    for (const q of oglisca(Q.tM)) if (Math.abs(q.x * s) < 1.1) xs.push(Math.abs(q.x * s));
    assert.ok(xs.length > 50 && Math.min(...xs) > 0.68 && Math.max(...xs) < 0.92, `T-cevka ${Math.min(...xs)}–${Math.max(...xs)} µm`);
    const cs = []; for (const q of oglisca(Q.ciM)) if (Math.abs(q.x * s) < 1.1) cs.push(Math.abs(q.x * s));
    assert.ok(cs.some((x) => x < 0.7) && cs.some((x) => x > 0.9), "cisterna na vsaki strani cevke");
    assert.equal(kos("miofibrila").deli["kalcijevi-ioni"][0][0].visible, v === 1, "kalcij steče šele ob krčenju");
  }
  // medmiofibrilni mitohondriji: ob Z-liniji, med miofibrilami in ne v njih
  const med = V.mit.filter((m) => m.tip !== "rob" && m.x < V.XF - 0.5); assert.ok(med.length > 40);
  for (const m of med) { const d = Math.abs(m.x - Math.round(m.x / 2.8) * 2.8); assert.ok(d > 0.1 && d < 1.2, `mitohondrij ${d.toFixed(2)} µm od Z-linije`); }
  for (const m of V.mit) if (m.tip !== "rob") for (const c of V.CEL) assert.ok(Math.hypot(m.y - c.y, m.z - c.z) > c.r(Math.atan2(m.z - c.z, m.y - c.y)) + m.r * 0.9, "mitohondrij ne leži v miofibrili");
});

test("skeletno vlakno: satelitska celica je med sarkolemo in bazalno lamino, kapilara zunaj vlakna", { skip }, async () => {
  for (const kakovost of ["visoka", "nizka"]) {
    const { r, p, kos } = await zgradi(kakovost), V = p("vlakno"), D = kos("vlakno").deli;
    for (const m of D["satelitska-celica"][0]) for (const q of oglisca(m)) { const a = kot(q), ro = ros(q); assert.ok(ro > V.rS(q.x, a) - 0.02 && ro < V.rL(q.x, a) + 0.02, `satelitska celica pri ${ro.toFixed(2)}, sarkolema ${V.rS(q.x, a).toFixed(2)}, lamina ${V.rL(q.x, a).toFixed(2)}`); }
    for (const q of oglisca(D.kapilara[0][0])) assert.ok(ros(q) > V.R + 0.2 && Math.hypot(q.y - V.SOS.y, q.z - V.SOS.z) > V.SOS.R, "kapilara teče med vlaknoma");
    assert.ok(2 * V.KAP.R >= 4 && 2 * V.KAP.R <= 8, "premer kapilare");
    const os = Array.from({ length: 200 }, (_, i) => V.kapK.getPointAt(i / 199));
    for (const q of oglisca(D.eritrociti[0][0])) assert.ok(Math.min(...os.map((o) => o.distanceTo(q))) < V.KAP.r + 0.05 || q.x < V.KAP.XL + 2.5 || q.x > V.KAP.XD - 2.5, "krvnička je v svetlini");
    for (const g of V.GUMBI) assert.ok(2 * g.lx >= 3 && 2 * g.lx <= 4.5 && Math.hypot(g.x - V.NMJ.x, 18 * (g.a - V.NMJ.a)) < 13, "gumbi 3–4 µm na ploščici");
    r.dispose();
  }
});

test("skeletno vlakno: živčno-mišični stik ima mešičke v končiču, receptorje na grebenih in kanalčke v dnu gub", { skip }, async () => {
  const { p, kos } = await zgradi("visoka", { pogled: "stik" }), S = p("stik"), vOB = (x, y) => { let n = false; for (let i = 0, j = S.OB.length - 1; i < S.OB.length; j = i++) { const [a, b] = S.OB[i], [c, d] = S.OB[j]; if ((b > y) !== (d > y) && x < ((c - a) * (y - b)) / (d - b) + a) n = !n; } return n; };
  assert.ok(S.ves.length > 300);
  for (const v of S.ves) assert.ok(vOB(v.x, v.y) && S.OB.every(([x, y]) => Math.hypot(x - v.x, y - v.y) > S.MEM + 0.02), "mešiček je v končiču");
  for (let i = 0; i < S.ves.length; i++) for (let j = 0; j < i; j++) assert.ok(Math.hypot(S.ves[i].x - S.ves[j].x, S.ves[i].y - S.ves[j].y) > 0.05, "mešička 50 nm se ne prekrivata");
  const ob = (x, y) => S.AZ.some((a) => Math.hypot(a.x - x, a.y - y) < 0.4), stej = [0, 0, 0, 0]; // [prostor ob aktivnih mestih, drugje, mešički ob njih, drugje]
  for (let x = -2; x < 2; x += 0.04) for (let y = -1; y < 1.7; y += 0.04) if (S.vKonc(x, y, 0.03) && S.MB.every(([a, b, , l]) => Math.hypot(x - a, y - b) > l)) stej[ob(x, y) ? 0 : 1]++;
  for (const v of S.ves) if (S.MB.every(([a, b, , l]) => Math.hypot(v.x - a, v.y - b) > l)) stej[ob(v.x, v.y) ? 2 : 3]++;
  const gostota = (stej[2] / stej[0]) / (stej[3] / stej[1]); assert.ok(gostota > 1.8, `ob aktivnih mestih so mešički le ${gostota.toFixed(2)}-krat gostejši`);
  assert.ok(S.GUBE.length >= 8 && S.GUBE.every((g) => g.h > 0.4 && g.h <= 1.05), "gube do 1 µm");
  // vsako aktivno mesto leži nasproti ustju gube, čez špranjo
  for (const a of S.AZ) assert.ok(S.GUBE.some((g) => Math.abs(Math.hypot(a.x - g.x, a.y - S.yT(g.x)) - S.SPR - S.MEM) < 0.03));
  const glob = (q) => S.yT(q.x) - q.y, kGubi = (q) => S.GUBE.reduce((a, g) => (Math.abs(q.x - g.x) < Math.abs(q.x - a.x) ? g : a));
  for (const e of S.rec) if (e.p.z > -0.05) assert.ok(glob(e.p) < 0.4 * kGubi(e.p).h, `receptor ${glob(e.p).toFixed(2)} µm globoko`);
  for (const e of S.nak) if (e.p.z > -0.05) { const g = kGubi(e.p), dno = Math.hypot(e.p.x - g.x, e.p.y - S.yT(g.x)); assert.ok(dno > 0.55 * g.h, `kanalček ${dno.toFixed(2)} µm od ustja`); }
  for (const a of S.ach) assert.ok(!vOB(a.x, a.y) && glob(a) < 0.02, "acetilholin je v špranji");
  // miofibrile so odmaknjene pod jedro
  let jd = 9, vrhMf = -9; for (const q of oglisca(kos("stik").deli.jedra[0][0])) jd = Math.min(jd, q.y);
  for (const q of oglisca(kos("stik").deli.miofibrile[0][0])) if (q.z > -0.1) vrhMf = Math.max(vrhMf, q.y);
  assert.ok(vrhMf < jd, `vrh miofibrile ${vrhMf}, dno jedra ${jd}`);
});

test("skeletno vlakno: napisi so na vidnih delih, vse je v okviru, nič ni obrnjeno navznoter", { skip }, async () => {
  for (const kakovost of ["visoka", "nizka"]) {
    const { r, n } = await zgradi(kakovost), zarek = new THREE.Raycaster(), M = new THREE.Matrix4(), T = new THREE.Triangle(), c = new THREE.Vector3(), v = new THREE.Vector3();
    for (const pogled of POGLEDI) for (const krc of pogled === "stik" ? [0] : [0, 1]) {
      n("pogled").ob(pogled); n("krcenje").ob(krc); r.group.updateMatrixWorld(true);
      const D = r.deli, kam = new THREE.Vector3(...r.pogled()).normalize().multiplyScalar(4), naslov = `${kakovost} ${pogled} ${krc}`;
      let naj = 0, tri = 0, klici = 0;
      r.group.traverseVisible((o) => {
        if (!o.isMesh && !o.isPoints) return;
        const g = o.geometry; klici++; if (o.isMesh) tri += ((g.index ? g.index.count : g.attributes.position.count) / 3) * (o.isInstancedMesh ? o.count : 1);
        for (const A of Object.values(g.attributes)) assert.ok(A.array.every(Number.isFinite), `${naslov}: neveljavna koordinata`);
        for (const q of oglisca(o)) naj = Math.max(naj, v.copy(q).applyMatrix4(o.matrixWorld).length());
      });
      assert.ok(naj <= 1.1 && klici <= 60 && tri <= (kakovost === "visoka" ? 350000 : 60000), `${naslov}: polmer ${naj.toFixed(3)}, klicev ${klici}, trikotnikov ${tri}`);
      for (const d of D) {
        const P = new THREE.Vector3(...d.tocka); let odmik = 9;
        for (const o of d.meshes) {
          if (!vidna(o)) continue; const g = o.geometry, p = g.attributes.position, I = g.index; g.boundingSphere || g.computeBoundingSphere();
          for (let i = 0; i < (o.isInstancedMesh ? o.count : 1); i++) {
            M.copy(o.matrixWorld); if (o.isInstancedMesh) { o.getMatrixAt(i, M); M.premultiply(o.matrixWorld); }
            if (o.isInstancedMesh && c.copy(g.boundingSphere.center).applyMatrix4(M).distanceTo(P) - g.boundingSphere.radius * M.getMaxScaleOnAxis() > 0.012) continue;
            const Q = P.clone().applyMatrix4(M.clone().invert());
            if (o.isPoints) { for (let k = 0; k < p.count; k++) odmik = Math.min(odmik, c.fromBufferAttribute(p, k).applyMatrix4(M).distanceTo(P)); continue; }
            for (let k = 0; k < (I ? I.count : p.count) && odmik > 0.001; k += 3) { const e = (j) => (I ? I.getX(k + j) : k + j); T.a.fromBufferAttribute(p, e(0)); T.b.fromBufferAttribute(p, e(1)); T.c.fromBufferAttribute(p, e(2)); T.closestPointToPoint(Q, c); odmik = Math.min(odmik, c.applyMatrix4(M).distanceTo(P)); }
          }
        }
        assert.ok(odmik < 0.012, `${naslov}/${d.id}: napis ${odmik.toFixed(3)} od dela`);
        const smer = kam.clone().sub(P).normalize(); zarek.set(P.clone().addScaledVector(smer, 0.012), smer);
        const zid = zarek.intersectObjects(D.filter((e) => e !== d).flatMap((e) => e.meshes).filter((m) => m.isMesh && vidna(m) && !m.material.transparent), false)[0];
        assert.ok(!zid, `${naslov}/${d.id}: napis je skrit`);
        if (!krc) assert.ok(!mrezeOvojev(THREE, D, d, { group: r.group }).some((m) => D.find((e) => e.id === "miofibrile")?.meshes.includes(m)), `${naslov}: izbira ${d.id} skrije miofibrile`);
      }
    }
    // zaprta telesa gledajo navzven: predznačena prostornina je pozitivna
    const T2 = r.group.userData.preizkus, telesa = { vlakno: ["jedra", "satelitska-celica"], miofibrila: ["koncne-cisterne", "sarkoplazemski-retikulum"], sarkomera: ["titin", "miozin", "aktin"], stik: ["aktivna-mesta"] };
    for (const [k, ids] of Object.entries(telesa)) for (const id of ids) {
      const g = T2.zagotovi(k).deli[id][0][0].geometry, p = g.attributes.position, I = g.index.array, kosi = id === "jedra" ? 8 : 1, na = I.length / kosi, a = new THREE.Vector3(), b = new THREE.Vector3(), t = new THREE.Vector3();
      for (let j = 0; j < kosi; j++) { const s = new THREE.Vector3(); for (let i = j * na; i < (j + 1) * na; i++) s.add(a.fromBufferAttribute(p, I[i])); s.divideScalar(na); let V = 0; for (let i = j * na; i < (j + 1) * na; i += 3) V += a.fromBufferAttribute(p, I[i]).sub(s).dot(b.fromBufferAttribute(p, I[i + 1]).sub(s).cross(t.fromBufferAttribute(p, I[i + 2]).sub(s))); assert.ok(V > 0, `${kakovost} ${k}/${id} ${j}: obrnjeno navznoter`); }
    }
    r.dispose();
  }
});

test("skeletno vlakno: dispose sprosti vse prikaze, barve učbenika veljajo tudi v prikazih, odprtih pozneje", { skip }, async () => {
  const { r, n, T } = await zgradi("nizka");
  n("ucbenik").ob(true); n("krcenje").ob(1);
  for (const k of POGLEDI) n("pogled").ob(k);
  const prej = {}, barva = () => { const m = r.deli.find((d) => d.id === "miozin").meshes[0].material; return m.color.getHexString(); };
  n("pogled").ob("sarkomera"); prej.u = barva(); assert.ok(Math.abs(T.zagotovi("sarkomera").preizkus.stanje.h) < 1e-9, "prikaz, odprt med krčenjem, je skrčen");
  n("ucbenik").ob(false); assert.notEqual(barva(), prej.u, "barve učbenika zajamejo sarkomero");
  const cakajo = new Set(), skupaj = new Set();
  r.group.traverse((o) => { for (const x of [o.geometry, ...[o.material].flat(), o.isInstancedMesh ? o : null, ...[o.material].flat().map((m) => m?.map)]) if (x && !skupaj.has(x) && !(o.isSprite && x === o.geometry)) { skupaj.add(x); cakajo.add(x); x.addEventListener("dispose", () => cakajo.delete(x)); } });
  assert.ok(skupaj.size > 100); r.dispose();
  assert.equal(cakajo.size, 0, `nesproščeno: ${[...cakajo].map((x) => x.type || x.constructor.name).join(", ")}`);
});

test("skeletno vlakno: meja za dotik zajame vsa oglišča tudi po krčenju", { skip }, async () => {
  const { r, n } = await zgradi("nizka");
  const p = new THREE.Vector3();
  for (const k of POGLEDI) {
    n("pogled").ob(k);
    for (const o of r.deli.flatMap((d) => d.meshes)) if (o.isMesh && !o.isInstancedMesh) o.geometry.computeBoundingSphere(); // kot jo izračuna prvi dotik
    for (const krc of [1, 0]) {
      n("krcenje").ob(krc);
      for (const d of r.deli) for (const o of d.meshes) {
        const s = o.isMesh && !o.isInstancedMesh && o.geometry.boundingSphere, a = o.geometry.attributes.position;
        if (!s) continue;
        for (let i = 0; i < a.count; i++) assert.ok(p.fromBufferAttribute(a, i).distanceTo(s.center) <= s.radius + 1e-4, `${k}/${d.id}: oglišče zunaj meje (krčenje ${krc})`);
      }
    }
  }
  r.dispose();
});
