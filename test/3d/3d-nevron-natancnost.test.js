import test from "node:test";
import assert from "node:assert/strict";
import { IMA_THREE, namestiPlatno } from "./3d-preveri-gradnik.js";

// Accuracy of the neuron model (public/3d/modeli/celice/nevron.js): spinal motor neuron, node of Ranvier, neuromuscular junction.
const skip = IMA_THREE ? false : "three ni nameščen";
const KAKOVOSTI = ["nizka", "visoka"], POGLEDI = ["prerez", "cela", "mielin", "sinapsa"];
async function zgradi(kakovost = "nizka", prikaz = "prerez", gibanje = false) {
  namestiPlatno();
  const THREE = await import("three"), mod = await import("../../public/3d/modeli/celice/nevron.js");
  const r = mod.zgradi(THREE, { kakovost, gibanje, zacetek: { prikaz } });
  return { THREE, r, P: r.group.userData.preizkus, info: mod.info };
}
const del = (r, id) => { const d = r.deli.find((x) => x.id === id); assert.ok(d, `manjka del ${id}`); return d; };
const med = (x, a, b, kaj) => assert.ok(x >= a && x <= b, `${kaj}: ${x.toFixed(4)} ni med ${a} in ${b}`);
// vsa oglišča vseh primerkov mreže
function oglisca(THREE, mesh, f) {
  const p = mesh.geometry.attributes.position, M = new THREE.Matrix4(), v = new THREE.Vector3();
  for (let k = 0; k < (mesh.isInstancedMesh ? mesh.count : 1); k++) {
    if (mesh.isInstancedMesh) mesh.getMatrixAt(k, M);
    for (let i = 0; i < p.count; i++) f(v.fromBufferAttribute(p, i).applyMatrix4(M), k);
  }
}

test("3D nevron: velikosti telesa, jedra, aksona, zažemka in sinapse v µm", { skip }, async () => {
  const { r, P, info } = await zgradi();
  const um = info.merilo.m * 1e6 / 2;
  assert.equal(um, P.UM);
  for (const a of P.RS) med(2 * a * um, 33, 59, "premer telesa");
  med(2 * P.RJ * um, 11, 18, "premer jedra");
  med(2 * P.RA * um, 5, 12, "premer aksona");
  med(P.RA / P.RF, 0.6, 0.75, "razmerje g (akson / vlakno)");
  assert.ok(P.RN < 0.8 * P.RA, "akson je v zažemku zožen");
  med((P.ZAC - P.GRIC[1]) * um, 20, 40, "začetni odsek");
  med(2 * P.RB * um, 2, 5, "premer končiča");
  r.nadzor[0].ob("mielin");
  const umM = r.merilo.m * 1e6 / 2;
  med(2 * P.XZ * umM, 0.8, 1.2, "dolžina zažemka");
  r.nadzor[0].ob("sinapsa");
  const nm = r.merilo.m * 1e9 / 2;
  med(P.SPR * nm, 20, 50.01, "sinaptična špranja");
  med(2 * P.RVEZ * nm, 40, 50, "premer mešička");
  for (const g of P.GUBE) med(g.L * nm, 400, 1000, "globina gube");
  r.dispose();
});

test("3D nevron: dendriti se tanjšajo po Rallovem pravilu in se ne križajo", { skip }, async () => {
  for (const k of KAKOVOSTI) {
    const { r, P } = await zgradi(k), { veje } = P;
    med(new Set(veje.map((w) => w.d)).size, 7, 18, "število glavnih dendritov");
    // sprednja drevesa ostanejo vsako v svojem izseku, da se v privzetem pogledu ne prepletajo
    for (const w of veje) if (w.d < 7 && w.stopnja) for (const p of w.T.slice(1)) {
      const kot = Math.atan2(p.y - P.S.y, p.x - P.S.x) - P.DREVESA[w.d][0] * Math.PI / 180;
      assert.ok(Math.abs(Math.atan2(Math.sin(kot), Math.cos(kot))) < 0.45, `${k}: dendrit ${w.d} sega v izsek sosednjega`);
    }
    let razvejisc = 0;
    for (const w of veje) {
      assert.ok(w.r1 < w.r0, "veja se ne tanjša");
      if (w.otroci.length !== 2) continue;
      razvejisc++;
      const vsota = w.otroci.reduce((a, o) => a + o.r0 ** 1.5, 0);
      assert.ok(Math.abs(vsota / w.r1 ** 1.5 - 1) < 1e-6, "Σ d^1,5 se v razvejišču ne ohrani");
    }
    assert.ok(razvejisc >= 25, `${k}: le ${razvejisc} razvejišč`);
    for (const a of veje) for (const b of veje) if (a.d < b.d) for (let i = 1; i < a.T.length; i++) for (let j = 1; j < b.T.length; j++) {
      if (Math.min(a.stopnja, b.stopnja) === 0) continue;
      assert.ok(a.T[i].distanceTo(b.T[j]) > Math.max(a.R[i], b.R[j]), `${k}: dendrita ${a.d} in ${b.d} se križata`);
    }
    r.dispose();
  }
});

test("3D nevron: organeli so v citoplazmi, Nisslovih telesc v griču in aksonu ni", { skip }, async () => {
  for (const k of KAKOVOSTI) {
    const { THREE, r, P } = await zgradi(k);
    for (const [id, n] of [["nisslova-telesca", 30], ["mitohondriji", 15], ["golgi", 4]]) {
      const m = del(r, id).meshes[0];
      assert.ok(m.isInstancedMesh && m.count >= n, `${k}: ${id} je le ${m.count}`);
      oglisca(THREE, m, (v) => {
        assert.ok(P.fNev(v.x, v.y, 0) < -P.DM, `${k}: ${id} sega skozi membrano`);
        assert.ok(v.distanceTo(P.J) > P.RJ, `${k}: ${id} sega v jedro`);
        if (id === "nisslova-telesca") assert.ok(!(P.sA(v.x, v.y) > P.GRIC[0] && P.nOd(v.x, v.y) < 0.1), `${k}: Nisslovo telesce v aksonskem griču`);
      });
    }
    for (const c of P.vlaknaT) for (const p of c.getPoints(60)) {
      assert.ok(P.fNev(p.x, p.y, 0) < -P.DM * 0.5, `${k}: nevrofilament sega iz celice`);
      assert.ok(p.distanceTo(P.J) > P.RJ, `${k}: nevrofilament gre skozi jedro`);
    }
    r.dispose();
  }
});

test("3D nevron: mielin je med zažemki, zunanji ovoji se končajo najbliže zažemku", { skip }, async () => {
  const { r, P } = await zgradi("nizka", "mielin");
  assert.ok(P.odseki.length >= 3 && P.zazemki.length === P.odseki.length);
  for (const [i, s] of P.zazemki.entries()) {
    assert.ok(P.odseki.every(([a, b]) => s < a || s > b), `zažemek ${i} leži pod mielinom`);
    if (i) assert.ok(s > P.zazemki[i - 1]);
  }
  for (const [a, b] of P.odseki) assert.ok(P.rMiel((a + b) / 2, 0) > 1.3 * P.rAks((a + b) / 2), "sredina odseka nima mielina");
  for (let j = 1; j < P.NL; j++) assert.ok(P.xK(j) < P.xK(j - 1), "notranji ovoj sega bliže zažemku kot zunanji");
  assert.ok(P.xK(P.NL - 1) > P.XZ, "mielin sega v zažemek");
  assert.ok(P.rL(P.NL, 0) < P.rL(P.NL, 0.45) * 0.6, "v zažemku ne sme biti ovojev");
  const { naK, kK } = P.mielin();
  assert.ok(naK.length >= 10 && kK.length >= 10);
  for (const x of naK) assert.ok(Math.abs(x.p.x) <= P.XZ, "natrijev kanalček zunaj zažemka");
  for (const x of kK) assert.ok(Math.abs(x.p.x) > P.xK(0), "kalijev kanalček ni pod mielinom za paranodijem");
  r.dispose();
});

test("3D nevron: mešički so v končiču, receptorji na grebenih mišične membrane, aktivne cone nad gubami", { skip }, async () => {
  for (const k of KAKOVOSTI) {
    const { r, P } = await zgradi(k, "sinapsa"), s = P.sinapsa(), vsi = [...s.vez, ...s.dok.map((d) => d.p)];
    assert.ok(vsi.length > 150);
    vsi.forEach((p, i) => {
      assert.ok(P.fT(p.x, p.y, 0) < -P.RVEZ, `${k}: mešiček sega skozi membrano končiča`);
      for (let j = 0; j < i; j++) assert.ok(p.distanceTo(vsi[j]) > 1.6 * P.RVEZ, `${k}: mešička se prekrivata`);
    });
    for (const c of s.mtK) for (const p of c.getSpacedPoints(80)) {
      assert.ok(P.fT(p.x, p.y) < -0.02 && s.mk.every((m) => m(p.x, p.y) > 0.005), `${k}: mikrotubul gre skozi membrano ali mitohondrij`);
      assert.ok(s.vez.every((v) => Math.hypot(v.x - p.x, v.y - p.y) > P.RVEZ + 0.005), `${k}: mikrotubul gre skozi mešiček`);
    }
    assert.ok(s.mtK.every((c) => c.getPoint(1).y < 0.1), `${k}: mikrotubuli se končajo nad mitohondriji`);
    for (const c of s.cs) assert.ok(P.GUBE.some((g) => Math.abs(g.p.x - c.x) < 0.03), `${k}: aktivna cona ni nad gubo`);
    assert.ok(s.rec.length > 60);
    for (const { p } of s.rec) {
      assert.ok(Math.abs(P.fMis(p.x, p.y)) < 0.006, `${k}: receptor ni na mišični membrani`);
      assert.ok(P.fT(p.x, p.y) < 1.6 * P.SPR, `${k}: receptor je globoko v gubi`);
    }
    // širina špranje, izmerjena med membranama na grebenih
    for (const { p } of s.rec) assert.ok(P.fT(p.x, p.y) > 0.7 * P.SPR, `${k}: špranja je preozka`);
    r.dispose();
  }
});

test("3D nevron: impulz teče od sinaps prek zažemkov do mišice, prenašalec se sprosti po vdoru Ca²⁺", { skip }, async () => {
  const { THREE, r, P } = await zgradi("nizka", "prerez", true), M = new THREE.Matrix4(), s = new THREE.Vector3(), signal = r.nadzor.find((n) => n.id === "signal");
  const velikost = (m, i) => { m.getMatrixAt(i, M); return s.setFromMatrixScale(M).x; };
  assert.equal(r.korak(1), false, "brez signala ni risanja");
  signal.ob(); r.korak(10);
  const vrh = P.POT_AP.map(() => [0, 0]);
  for (let t = 0; t < P.KONEC; t += 0.02) { r.korak(10 + t); vrh.forEach((v, i) => { const x = velikost(P.apSij, i); if (x > v[0]) { v[0] = x; v[1] = t; } }); }
  const cas = (kaj) => vrh.filter((_, i) => P.POT_AP[i].kaj === kaj).map((v) => v[1]), z = cas("zazemek");
  assert.equal(z.length, P.zazemki.length);
  assert.ok(Math.max(...cas("sinapsa")) < cas("telo")[0] && cas("telo")[0] < cas("zacetni-odsek")[0] && cas("zacetni-odsek")[0] < z[0]);
  for (let i = 1; i < z.length; i++) assert.ok(z[i] > z[i - 1] + 0.1, "impulz ne skače od zažemka do zažemka po vrsti");
  assert.ok(Math.min(...cas("koncic")) > z.at(-1) && P.T_MIS > Math.max(...cas("koncic")));
  P.POT_AP.filter((a) => a.kaj === "zazemek").forEach((a, i) => assert.ok(a.p.distanceTo(P.aks.at(P.zazemki[i]).P) < 0.01, "blisk ni na zažemku"));
  assert.equal(r.korak(10 + P.KONEC + 1), true); assert.equal(r.korak(20), false, "po koncu signala se risanje ustavi");
  r.nadzor[0].ob("sinapsa"); signal.ob(); r.korak(30);
  const st = P.sinapsa(), prvi = {};
  for (let t = 0; t < 3; t += 0.02) { r.korak(30 + t); for (const k of ["caM", "achM", "recSij"]) if (prvi[k] === undefined && velikost(st[k], 0) > (k === "recSij" ? 0.008 : 0.5)) prvi[k] = t; }
  assert.ok(prvi.caM < prvi.achM && prvi.achM < prvi.recSij, JSON.stringify(prvi));
  r.dispose();
});

test("3D nevron: v vsakem prikazu je vsak del zares viden, točka leži na njem", { skip }, async () => {
  for (const k of KAKOVOSTI) {
    const { THREE, r } = await zgradi(k), zarek = new THREE.Raycaster(), v = new THREE.Vector3();
    for (const prikaz of POGLEDI) {
      r.nadzor[0].ob(prikaz); r.group.updateMatrixWorld(true);
      let trikotnikov = 0, klicev = 0; const mreze = [];
      r.group.traverseVisible((o) => { if (o.isPoints) mreze.push(o); if (!o.isMesh) return; klicev++; trikotnikov += (o.geometry.index?.count ?? o.geometry.attributes.position.count) / 3 * (o.isInstancedMesh ? o.count : 1); mreze.push(o); });
      assert.ok(trikotnikov <= (k === "nizka" ? 60000 : 350000), `${k} ${prikaz}: ${trikotnikov} trikotnikov`);
      assert.ok(klicev <= 60);
      for (const d of r.deli) {
        const t = new THREE.Vector3(...(Array.isArray(d.tocka) ? d.tocka : d.tocka.toArray()));
        const vidne = d.meshes.filter((m) => mreze.includes(m)); assert.ok(vidne.length, `${k} ${prikaz}: del ${d.id} ni prikazan`);
        let naj = 9; for (const m of vidne) oglisca(THREE, m, (p) => { naj = Math.min(naj, p.distanceTo(t)); });
        assert.ok(naj < 0.03, `${k} ${prikaz}: točka dela ${d.id} je ${naj.toFixed(3)} od dela`);
        // prosta pot od točke proti vsaj eni od smeri gledanja
        const prosta = [[-0.3, 0.25, 1], [0.3, 0.25, 1], [0, 0.6, 0.8], [0, 0, 1], [0, -0.4, 1], [-0.9, 0.3, 0.4], [0.9, 0.3, 0.4]].some((s) => {
          v.set(...s).normalize(); zarek.set(t.clone().addScaledVector(v, 0.012), v); return !zarek.intersectObjects(mreze, false).some((h) => !vidne.includes(h.object));
        });
        assert.ok(prosta, `${k} ${prikaz}: del ${d.id} je zakrit`);
      }
    }
    r.dispose();
  }
});

test("3D nevron: dotik povsod zadene del s seznama, tudi med signalom in po njem", { skip }, async () => {
  for (const gibanje of [false, true]) {
    const { THREE, r, P } = await zgradi("nizka", "prerez", gibanje), signal = r.nadzor.find((n) => n.id === "signal"), zarek = new THREE.Raycaster();
    zarek.params.Points.threshold = 0.02;
    const preveri = (oznaka) => {
      r.group.updateMatrixWorld(true);
      const svoje = new Set(r.deli.flatMap((d) => d.meshes)), vidne = []; r.group.traverseVisible((o) => vidne.push(o));
      const S = new THREE.Vector3(...r.pogled()).normalize(), d = S.clone().negate(), U = new THREE.Vector3(0, 1, 0).cross(S).normalize(), W = S.clone().cross(U);
      let zadetkov = 0;
      const poslji = (x, y) => {
        zarek.set(S.clone().multiplyScalar(4).addScaledVector(U, x).addScaledVector(W, y), d);
        const h = zarek.intersectObjects(vidne, false)[0]; if (!h) return;
        zadetkov++; assert.ok(svoje.has(h.object), `${oznaka}: dotik (${x.toFixed(2)}, ${y.toFixed(2)}) zadene mrežo, ki ni v nobenem delu`);
      };
      for (let x = -1.05; x <= 1.05; x += 0.14) for (let y = -1.05; y <= 1.05; y += 0.14) poslji(x, y);
      // še natančno v središča vseh vidnih primerkov signala
      const M = new THREE.Matrix4(), p = new THREE.Vector3(), st = { mielin: P.mielin, sinapsa: P.sinapsa }[r.nadzor[0].vrednost]?.();
      for (const m of st ? [st.na, st.sij, st.ap, st.caM, st.achM, st.recSij] : [P.apSij, P.misSij]) if (m?.visible) for (let i = 0; i < Math.min(20, m.count); i++) { m.getMatrixAt(i, M); p.setFromMatrixPosition(M); poslji(p.dot(U), p.dot(W)); }
      assert.ok(zadetkov > 30, `${oznaka}: le ${zadetkov} zadetkov`);
    };
    let t = 1;
    for (const prikaz of POGLEDI) {
      r.nadzor[0].vrednost = prikaz; r.nadzor[0].ob(prikaz); preveri(`${prikaz} pred signalom`);
      signal.ob(); r.korak(t);
      if (gibanje) for (const u of [0.45, 0.95]) { r.korak(t + u); preveri(`${prikaz} med signalom`); } else preveri(`${prikaz} med signalom`);
      if (gibanje) r.korak((t += 10)); else signal.ob();
      preveri(`${prikaz} po signalu`); t++;
    }
    r.dispose();
  }
});

test("3D nevron: neposredna povezava do kateregakoli dela odpre prikaz, v katerem je", { skip }, async () => {
  const { zacetnaIzbira } = await import("../../public/3d/skupine.js"), { THREE, r } = await zgradi(), mod = await import("../../public/3d/modeli/celice/nevron.js"), vsi = new Map();
  for (const p of POGLEDI) { r.nadzor[0].ob(p); for (const d of r.deli) for (const q of [d.id, d.ime]) if (!vsi.has(q)) vsi.set(q, [d.id, p]); }
  r.dispose();
  // dovolj so deli, ki jih v prerezu ni, in dva, ki sta tam
  const povezave = [...vsi].filter(([, [, p]]) => p !== "prerez").map(([q, [id]]) => [q, id]);
  assert.ok(povezave.length >= 20, `le ${povezave.length} povezav`);
  for (const [q, id] of [...povezave, ["mikrovil", "mikrovili"], ["jedrce", "jedrce"], ["Dendriti", "dendriti"]]) {
    const m = mod.zgradi(THREE, { kakovost: "nizka", gibanje: false, zacetek: { del: q } });
    assert.equal(zacetnaIzbira(mod.info.id, m.deli, q), id, `povezava »${q}« odpre ${m.nadzor[0].vrednost}`);
    m.dispose();
  }
  const m = mod.zgradi(THREE, { kakovost: "nizka", gibanje: false, zacetek: { del: "mikrovili", prikaz: "cela" } });
  assert.equal(m.nadzor[0].vrednost, "cela", "izrecno izbran prikaz ima prednost");
  assert.equal(m.group.userData.preizkus.mielin(), null, "povečava se brez potrebe ne zgradi");
  m.dispose();
});

// zaslon ob odprtju: kamera kot v pregledovalniku (računalnik in telefon), vid ≈ enote modela v ravnini cilja
const KAMERE = [{ ime: "računalnik", C: [-0.94, 0.81, 3.37], T: [0, 0, 0] }, { ime: "telefon", C: [-1.11, 1.05, 3.96], T: [0, 0.1, 0] }];
function zaslon(THREE, { C, T }) {
  const c = new THREE.Vector3(...C), S = c.clone().sub(new THREE.Vector3(...T)), D = S.length(); S.normalize();
  const U = new THREE.Vector3(0, 1, 0).cross(S).normalize(), W = S.clone().cross(U), q = new THREE.Vector3();
  return (p) => { q.subVectors(p, c); const k = D / -q.dot(S); return [q.dot(U) * k, q.dot(W) * k]; };
}

test("3D nevron: ob odprtju noben dendrit ali tuj akson ne sega pred mišico ali njene končiče", { skip }, async () => {
  for (const k of KAKOVOSTI) {
    const { THREE, r } = await zgradi(k), KORAK = 0.02;
    for (const kam of KAMERE) for (const prikaz of ["prerez", "cela"]) {
      r.nadzor[0].ob(prikaz);
      const na = zaslon(THREE, kam), kljuc = (x, y) => `${Math.floor(x / KORAK)},${Math.floor(y / KORAK)}`, zasedeno = new Set();
      // mreža celic, ki jih pokrijejo trikotniki mišice in končičev (z robom ene celice)
      for (const id of ["misicno-vlakno", "sinapticni-koncici"]) for (const m of del(r, id).meshes) {
        if (m.isInstancedMesh) continue;
        const p = m.geometry.attributes.position, I = m.geometry.index, n = I ? I.count : p.count, v = new THREE.Vector3(), t = (i) => na(v.fromBufferAttribute(p, I ? I.getX(i) : i));
        for (let i = 0; i < n; i += 3) {
          const [a, b, c] = [t(i), t(i + 1), t(i + 2)], N = Math.max(1, Math.ceil(Math.max(Math.hypot(a[0] - b[0], a[1] - b[1]), Math.hypot(a[0] - c[0], a[1] - c[1]), Math.hypot(b[0] - c[0], b[1] - c[1])) / KORAK * 1.5));
          for (let e = 0; e <= N; e++) for (let f = 0; f <= N - e; f++) { const g = N - e - f; zasedeno.add(kljuc((a[0] * e + b[0] * f + c[0] * g) / N, (a[1] * e + b[1] * f + c[1] * g) / N)); }
        }
      }
      assert.ok(zasedeno.size > 500);
      for (const id of ["dendriti", "sinapse-drugih"]) for (const m of del(r, id).meshes) oglisca(THREE, m, (v) => {
        const [x, y] = na(v);
        for (const dx of [-KORAK, 0, KORAK]) for (const dy of [-KORAK, 0, KORAK]) assert.ok(!zasedeno.has(kljuc(x + dx, y + dy)), `${k} ${kam.ime} ${prikaz}: ${id} je pred mišico ali tik ob njej (${x.toFixed(2)}, ${y.toFixed(2)})`);
      });
    }
    r.dispose();
  }
});

test("3D nevron: konci dendritov so na zaslonu razmaknjeni od drugih vej (brez navideznih zank)", { skip }, async () => {
  const dolzina = ([x, y], [ax, ay], [bx, by]) => { const dx = bx - ax, dy = by - ay, t = Math.max(0, Math.min(1, ((x - ax) * dx + (y - ay) * dy) / (dx * dx + dy * dy || 1))); return Math.hypot(x - ax - dx * t, y - ay - dy * t); };
  for (const k of KAKOVOSTI) {
    const { THREE, r, P } = await zgradi(k);
    for (let d = 0; d < P.DREVESA.length; d++) assert.ok(P.veje.filter((w) => w.d === d).length >= 4, `${k}: drevo ${d} je skoraj brez vej`);
    for (const kam of KAMERE) {
      const na = zaslon(THREE, kam), Q = P.veje.map((w) => w.T.map(na));
      P.veje.forEach((w, i) => {
        if (w.otroci.length) return;
        const predniki = new Set(); for (let u = w; u; u = u.stars) predniki.add(u);
        P.veje.forEach((e, j) => {
          if (predniki.has(e)) return;
          for (let n = 1; n < Q[j].length; n++) { const reza = dolzina(Q[i].at(-1), Q[j][n - 1], Q[j][n]) - w.R.at(-1) - e.R[n]; assert.ok(reza > 0.02, `${k} ${kam.ime}: konec veje drevesa ${w.d} je ${reza.toFixed(3)} od veje drevesa ${e.d}`); }
        });
      });
    }
    r.dispose();
  }
});

test("3D nevron: dispose sprosti vse geometrije, materiale in primerke", { skip }, async () => {
  const { r } = await zgradi();
  for (const p of POGLEDI) r.nadzor[0].ob(p);
  const cakajo = new Set();
  const spremljaj = (x, ime) => { if (!x || cakajo.has(x)) return; cakajo.add(x); x.addEventListener("dispose", () => cakajo.delete(x)); x.imeTest = ime; };
  r.group.traverse((o) => { spremljaj(o.geometry, "geometrija"); spremljaj(o.material, "material"); if (o.isInstancedMesh) spremljaj(o, "primerki"); });
  assert.ok(cakajo.size > 60);
  r.dispose();
  assert.deepEqual([...cakajo].map((x) => x.imeTest), []);
});
