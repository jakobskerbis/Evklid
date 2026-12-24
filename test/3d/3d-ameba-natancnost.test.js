import test from "node:test";
import assert from "node:assert/strict";
import { IMA_THREE, namestiPlatno } from "./3d-preveri-gradnik.js";

// Accuracy of the amoeba model (Amoeba proteus, public/3d/modeli/celice/ameba.js): sizes in µm, organelles inside the
// endoplasm, clear ectoplasm, phagocytosis in the right order, contractile vacuole, closed surface. 1 model unit = 250 µm.
const skip = IMA_THREE ? false : "three ni nameščen";
const UM = 250;
const zgradi = async (kakovost, zac = {}, gibanje = false) => {
  namestiPlatno();
  const THREE = await import("three");
  const mod = await import("../../public/3d/modeli/celice/ameba.js");
  const r = mod.zgradi(THREE, { kakovost, gibanje, zacetek: zac });
  r.group.updateMatrixWorld(true);
  return { THREE, r, X: r.group.userData.preizkus, info: mod.info };
};
const nadzor = (r, id) => r.nadzor.find((n) => n.id === id);
const vidna = (o) => { for (let x = o; x; x = x.parent) if (!x.visible) return false; return true; };
// vsa oglišča vidnih mrež dela (tudi vseh primerkov)
function oglisca(THREE, meshes, f) {
  const p = new THREE.Vector3(), M = new THREE.Matrix4();
  for (const m of meshes) {
    if (!vidna(m) || !m.isMesh) continue;
    const a = m.geometry.attributes.position;
    for (let i = 0; i < (m.isInstancedMesh ? m.count : 1); i++) {
      M.copy(m.matrixWorld);
      if (m.isInstancedMesh) { m.getMatrixAt(i, M); if (Math.abs(M.determinant()) < 1e-9) continue; M.premultiply(m.matrixWorld); }
      for (let k = 0; k < a.count; k++) f(p.fromBufferAttribute(a, k).applyMatrix4(M), i, m);
    }
  }
}

for (const kakovost of ["visoka", "nizka"]) {
  test(`3D ameba (${kakovost}): velikost celice, jedra in mehurčkov v µm`, { skip }, async () => {
    const { THREE, r, X, info } = await zgradi(kakovost);
    assert.equal(info.merilo.m, 2 * UM * 1e-6);
    const b = new THREE.Box3();
    for (const id of ["membrana", "uroid"]) for (const m of r.deli.find((d) => d.id === id).meshes) if (vidna(m)) b.expandByObject(m, true);
    const [dx, dy, dz] = b.getSize(new THREE.Vector3()).toArray().map((x) => x * UM);
    assert.ok(dx > 400 && dx < 760, `dolžina ${dx.toFixed(0)} µm (lezoča ameba 220–760 µm)`);
    assert.ok(dx > 1.3 * dz && dx > 3 * dy, `ni podolgovata in sploščena: ${dx.toFixed(0)} × ${dz.toFixed(0)} × ${dy.toFixed(0)}`);
    const j = new THREE.Box3().setFromObject(r.deli.find((d) => d.id === "jedro").meshes[0], true).getSize(new THREE.Vector3());
    assert.ok(j.x * UM > 38 && j.x * UM < 47, `premer jedra ${(j.x * UM).toFixed(1)} µm (povprečje 38–47)`);
    // vbočena ploščica: na sredi tanjša kot ob robu, premer vsaj dvakrat večji od debeline
    const debelina = (x) => { let y = 0; while (X.fJ(X.J.x + x, y, X.J.z) < 0) y += 5e-4; return 2 * y; };
    assert.ok(debelina(0) < 0.8 * debelina(0.05) && 2 * X.RJ > 2 * debelina(0.05), "jedro ni vbočena ploščica");
    assert.ok(2 * X.RKM * UM >= 35 && 2 * X.RKM * UM <= 50, "krčljivi mehurček (povprečje 45 µm)");
    // jedrca: veliko, v eni plasti tik pod ovojnico
    assert.ok(X.jcSez.length >= 20);
    for (const { p } of X.jcSez) { const g = -X.fJ(p.x, p.y, p.z) * UM; assert.ok(g > 1.5 && g < 6, `jedrce ${g.toFixed(1)} µm pod ovojnico`); }
    r.dispose();
  });

  test(`3D ameba (${kakovost}): organeli so v endoplazmi, ektoplazma in kapice so brez njih`, { skip }, async () => {
    const { THREE, r, X } = await zgradi(kakovost);
    for (const v of ["prerez", "cela"]) {
      nadzor(r, "prikaz").ob(v);
      for (const id of ["mitohondriji", "kristali", "mascobne-kapljice", "lizosomi", "golgi"]) {
        let n = 0;
        oglisca(THREE, r.deli.find((d) => d.id === id).meshes, (p) => {
          n++;
          assert.ok(X.fNot(p.x, p.y, p.z) * UM < 1.6, `${v}: ${id} sega ${(X.fNot(p.x, p.y, p.z) * UM).toFixed(1)} µm v ektoplazmo`);
          assert.ok(X.zunajOrg(p.x, p.y, p.z) * UM > -0.6, `${v}: ${id} sega v jedro ali mehurček`);
        });
        assert.ok(n > 100, `${v}: ${id} manjka`);
      }
    }
    // mehurčki in jedro ne segajo iz celice in se ne prekrivajo
    const K = [...X.PREB, { p: X.kmStanje.p, r: X.RKM }, { p: X.J, r: X.RJ }];
    K.forEach((a, i) => {
      assert.ok(X.fZun(a.p.x, a.p.y, a.p.z) < -0.6 * a.r, `mehurček ${i} je zunaj celice`);
      for (let j = 0; j < i; j++) assert.ok(a.p.distanceTo(K[j].p) > a.r + K[j].r, `mehurčka ${i} in ${j} se prekrivata`);
    });
    // ektoplazma je na konici panožice, ki se izteguje, vsaj dvakrat debelejša kot ob strani
    const debelina = (x, z, ux, uz) => { let s = 0; while (X.fNot(x + ux * s, 0, z + uz * s) < 0) s += 1e-3; const a = s; while (X.fZun(x + ux * s, 0, z + uz * s) < 0) s += 1e-3; return (s - a) * UM; };
    const kap = debelina(0.6, 0.04, 1, 0), stran = debelina(0.6, 0.04, 0, 1);
    assert.ok(stran > 3 && stran < 9 && kap > 2.5 * stran && kap < 35, `kapica ${kap.toFixed(1)} µm, ob strani ${stran.toFixed(1)} µm`);
    // tudi med tokom ostane tovor v endoplazmi in se posamezni mitohondriji ne nakopičijo na konici
    nadzor(r, "prikaz").ob("prerez");
    for (const t of [0, 3, 7, 13]) {
      X.osveziTovor(t);
      for (const id of ["mitohondriji", "kristali"]) oglisca(THREE, [X.mrezeVrst[id][0]], (p) => assert.ok(X.fNot(p.x, p.y, p.z) * UM < 1.6, `${id} v toku sega v ektoplazmo pri t = ${t}`));
      const m = X.mrezeVrst.mitohondriji[0], M = new THREE.Matrix4(), T = [];
      for (let i = 0; i < m.count; i++) { m.getMatrixAt(i, M); if (Math.cbrt(M.determinant()) > 0.3) T.push(new THREE.Vector3().setFromMatrixPosition(M)); }
      for (let i = 0; i < T.length; i++) for (let j = 0; j < i; j++) assert.ok(T[i].distanceTo(T[j]) > 0.012, `mitohondrija se prekrivata pri t = ${t}: ${(T[i].distanceTo(T[j]) * UM).toFixed(1)} µm`);
    }
    r.dispose();
  });

  test(`3D ameba (${kakovost}): celica leži na podlagi, okolica je zunaj nje`, { skip }, async () => {
    const { THREE, r, X } = await zgradi(kakovost);
    let min = Infinity, dotik = 0;
    oglisca(THREE, r.deli.find((d) => d.id === "membrana").meshes.slice(0, 1), (p) => { min = Math.min(min, p.y); if (p.y < X.YT + 0.012) dotik++; });
    assert.ok(min >= X.YT && min - X.YT < 0.012, `najnižja točka ${((min - X.YT) * UM).toFixed(1)} µm nad podlago`);
    assert.ok(dotik > 100, "celica se podlage komaj dotika");
    for (const [ime, m] of [["bakterija", X.bakterije], ["kremenasta alga", X.diatomeje], ["nitasta alga", X.nitasta]]) oglisca(THREE, [m], (p) => { assert.ok(X.fCel(p.x, p.y, p.z) > 0, `${ime} sega v amebo`); assert.ok(p.length() <= 1.1, `${ime} sega iz okvira`); });
    r.dispose();
  });
}

test("3D ameba: požiranje teče v pravem vrstnem redu, plen ves čas ostane v mehurčku", { skip }, async () => {
  const { r, X } = await zgradi("nizka"), { cas } = X, potek = nadzor(r, "potek");
  // smer odprtine čaše: ali je med plenom in vodo pred celico še prosta pot
  const odprta = () => { for (let s = 0; s < 0.2; s += 0.004) if (X.fCel(cas.c.x + X.D.x * s, 0, cas.c.z + X.D.z * s) < 0) return false; return true; };
  const stanja = [];
  for (let v = 0; v <= 100; v += 2) {
    potek.ob(v);
    const a = cas.alga;
    // čaša ali celica nikjer ne sega v algo
    for (let k = 0; k < 24; k++) for (const h of [-0.6, 0, 0.6]) { const u = Math.sqrt(1 - h * h); assert.ok(X.fCel(a.x + Math.cos(k * 0.262) * u * cas.ra, a.y + h * cas.ra, a.z + Math.sin(k * 0.262) * u * cas.ra) > 0, `alga sega v citoplazmo pri ${v} %`); }
    stanja.push({ v, odprta: odprta(), zunaj: X.fZun(a.x, a.y, a.z) > 0, ra: cas.ra, ri: cas.ri });
  }
  const zaprta = stanja.find((s) => !s.odprta), notri = stanja.find((s) => !s.zunaj);
  assert.ok(stanja[0].odprta && stanja[0].zunaj, "na začetku mora biti alga zunaj celice");
  assert.ok(stanja.filter((s) => s.v >= zaprta.v).every((s) => !s.odprta), "čaša se je znova odprla");
  assert.ok(zaprta.v > 36 && zaprta.v < 60 && notri.v > zaprta.v, `čaša se zapre pri ${zaprta.v} %, alga je v celici pri ${notri.v} %`);
  assert.ok(stanja.at(-1).ra < 0.8 * stanja[0].ra && stanja.at(-1).ri < stanja[0].ri, "prebavljena alga in mehurček se ne zmanjšata");
  // čaša obda plen postopoma: na začetku ga objema manj kot pri privzetem stanju
  potek.ob(10); const t0 = cas.th; potek.ob(36); assert.ok(cas.th > t0 + 0.5 && cas.th > 1.9 && cas.th < Math.PI, "privzeto stanje ni skoraj sklenjena čaša");
  // mehurček na koncu leži v endoplazmi
  potek.ob(100); assert.ok(X.fNot(cas.c.x, 0, cas.c.z) < -cas.ri, "novi prebavni mehurček ni v endoplazmi");
  r.dispose();
});

test("3D ameba: krčljivi mehurček se počasi polni, hitro izprazni ob membrani in ima plast mitohondrijev", { skip }, async () => {
  const { THREE, r, X } = await zgradi("nizka", {}, true), R = [];
  for (let i = 0; i <= 120; i++) { X.utrip((i / 120) * 24); R.push(X.kmStanje.r); const s = X.kmStanje; assert.ok(X.robMembrane - (s.p.z + s.r) > 0, "mehurček sega skozi membrano"); }
  const naj = Math.max(...R), vrh = R.lastIndexOf(naj), dno = R.indexOf(Math.min(...R.slice(vrh)), vrh);
  assert.ok(vrh > 0.6 * 120 && dno - vrh < 0.15 * 120, `polnjenje ${vrh}, krčenje ${dno - vrh} od 120 korakov`);
  X.utrip(24 * 0.945); assert.ok((X.robMembrane - X.kmStanje.p.z - X.kmStanje.r) * UM < 4, "ob krčenju mehurček ni ob membrani");
  X.utrip(X.UTRIP0);
  // mešički so tik ob mehurčku, mitohondriji v obroču za njimi
  const mit = r.deli.find((d) => d.id === "mitohondriji").meshes.at(-1), mes = r.deli.find((d) => d.id === "krcljivi-mehurcek").meshes[1], odmik = (m) => { const D = []; oglisca(THREE, [m], (p) => D.push(p.distanceTo(X.kmStanje.p) - X.kmStanje.r)); return D; };
  assert.ok(Math.min(...odmik(mes)) > -5e-4 && Math.min(...odmik(mit)) > 0.008 && Math.max(...odmik(mit)) < 0.034, "plasti ob krčljivem mehurčku niso v pravem redu");
  r.dispose();
});

test("3D ameba: ploskev je sklenjena in gladka tudi na meji gibljive škatle, normale gledajo ven", { skip }, async () => {
  for (const [v, plast] of [[0, "celica"], [36, "celica"], [60, "celica"], [90, "celica"], [36, "endoplazma"], [90, "endoplazma"]]) {
    const { THREE, r, X } = await zgradi("nizka", { prikaz: "cela", potek: v }), polje = plast === "celica" ? X.fCel : X.fCit, robovi = new Map(), n = new THREE.Vector3(), p = new THREE.Vector3();
    const kl = (q) => [q.x, q.y, q.z].map((x) => Math.round(x * 2e4)).join(), O = [];
    const mreze = (id) => r.deli.find((d) => d.id === id).meshes, zadek = mreze("uroid");
    for (const m of plast === "celica" ? [...mreze("membrana"), ...zadek.slice(0, 2)] : [...mreze("endoplazma"), ...mreze("panozice"), ...zadek.slice(2)]) {
      if (!vidna(m) || !m.isMesh || !m.geometry.index) continue;
      const a = m.geometry.attributes, ix = m.geometry.index.array;
      for (let i = 0; i < ix.length; i += 3) {
        const T = [0, 1, 2].map((k) => new THREE.Vector3().fromBufferAttribute(a.position, ix[i + k])), K = T.map(kl);
        if (new Set(K).size < 3) continue;
        for (let k = 0; k < 3; k++) { const [x, y] = [K[k], K[(k + 1) % 3]], g = x < y ? x + "|" + y : y + "|" + x; robovi.set(g, (robovi.get(g) || 0) + (x < y ? 1 : -1)); }
      }
      for (let i = 0; i < a.position.count; i += 7) { p.fromBufferAttribute(a.position, i); n.fromBufferAttribute(a.normal, i); O.push(polje(p.x + n.x * 0.01, p.y + n.y * 0.01, p.z + n.z * 0.01) > polje(p.x - n.x * 0.01, p.y - n.y * 0.01, p.z - n.z * 0.01)); }
    }
    const odprti = [...robovi.values()].filter((x) => x !== 0).length;
    assert.ok(robovi.size > 5000 && odprti / robovi.size < 0.002, `${plast}, potek ${v}: ${odprti} odprtih robov od ${robovi.size}`);
    assert.ok(O.filter((x) => !x).length / O.length < 0.005, "normale ne gledajo ven");
    r.dispose();
  }
});

test("3D ameba: seznam delov sledi prikazu, točke ležijo na vidnih delih, dispose sprosti vse", { skip }, async () => {
  for (const kakovost of ["visoka", "nizka"]) {
    const { THREE, r } = await zgradi(kakovost);
    const preveri = (kje) => { r.group.updateMatrixWorld(true); for (const d of r.deli) { assert.ok(d.meshes.some(vidna), `${kje}: ${d.id} ni viden`); const t = new THREE.Vector3(...d.tocka); let m = Infinity; oglisca(THREE, d.meshes, (p) => { m = Math.min(m, p.distanceTo(t)); }); if (d.id !== "tok-endoplazme") assert.ok(m < 0.02, `${kje}: točka ${d.id} je ${(m * UM).toFixed(1)} µm od dela`); } return r.deli.map((d) => d.id); };
    const a = preveri("prerez");
    for (const id of ["hialina-kapica", "ektoplazma", "jedrca", "prehranjevalna-casa", "alga", "uroid", "kristali", "podlaga"]) assert.ok(a.includes(id), `manjka ${id}`);
    nadzor(r, "potek").ob(80); assert.ok(!preveri("po požiranju").includes("prehranjevalna-casa"), "čaše po požiranju ni več");
    nadzor(r, "prikaz").ob("cela"); const c = preveri("cela");
    assert.ok(!c.includes("jedrca") && !c.includes("ektoplazma") && c.includes("jedro") && c.includes("krcljivi-mehurcek"));
    const viri = new Set(), sproscen = new Set();
    r.group.traverse((o) => { for (const x of [o.geometry, o.material, o.isInstancedMesh ? o : null]) if (x) { viri.add(x); x.addEventListener("dispose", () => sproscen.add(x)); } });
    r.dispose();
    assert.equal(sproscen.size, viri.size, "dispose ne sprosti vseh geometrij, materialov in primerkov");
  }
});

test("3D ameba: gumb požene celotno požiranje in potem nastane nova čaša", { skip }, async () => {
  const { r, X } = await zgradi("nizka", {}, true);
  nadzor(r, "pozri").ob();
  let t = 0, naj = 0; const P = [];
  for (; t < 30; t += 0.05) { r.korak(t, 0.05); P.push(X.cas.P); naj = Math.max(naj, X.cas.P); }
  assert.ok(P.includes(1), "požiranje se ne konča");
  assert.equal(X.cas.P, 0.36, "po prebavi ne nastane nova čaša"); assert.ok(naj < 1.16);
  const m = await zgradi("nizka");
  assert.equal(m.r.korak(1, 0.1), false, "brez gibanja se model ne premika");
  nadzor(m.r, "pozri").ob(); assert.ok(m.X.cas.P > 0.36, "gumb brez gibanja ne pokaže naslednje faze");
  r.dispose(); m.r.dispose();
});

test("3D ameba: barva alge je odvisna le od stanja, ne od vrstnega reda drsnika in stikala", { skip }, async () => {
  const shramba = Object.getOwnPropertyDescriptor(globalThis, "localStorage"), S = new Map();
  Object.defineProperty(globalThis, "localStorage", { configurable: true, writable: true, value: { getItem: (k) => S.get(k) ?? null, setItem: (k, v) => S.set(k, String(v)), removeItem: (k) => S.delete(k) } });
  try {
    const stanja = new Map(), vrstni = [["p36", "u1", "p100", "p36"], ["p100", "u1", "p36", "p100"], ["u1", "p100", "u0", "u1", "p36"], ["p90", "u1", "u0", "p100", "u1", "p90", "u0", "p36"]];
    // zacetek: model odprt pri različnem poteku, stikalo je bilo lahko vklopljeno že ob prejšnjem obisku
    for (const potek of [36, 90, 100]) for (const prej of [false, true]) for (const koraki of vrstni) {
      S.clear(); if (prej) S.set("evklid.3d.ucbenik", "1");
      const { r, X } = await zgradi("nizka", { potek }), telo = r.deli.find((d) => d.id === "alga").meshes[0], uc = r.nadzor.find((n) => n.tip === "stikalo");
      let u = prej;
      const preveri = (kje) => {
        const a = telo.geometry.attributes.color, m = telo.material.color, v = [0, 0, 0];
        for (let i = 0; i < a.count; i++) { v[0] += a.getX(i) * m.r / a.count; v[1] += a.getY(i) * m.g / a.count; v[2] += a.getZ(i) * m.b / a.count; }
        const kl = `${Math.round(X.cas.P * 100)} ${u}`, prva = stanja.get(kl) || v; stanja.set(kl, prva);
        assert.ok(v.every((y, i) => Math.abs(y - prva[i]) < 1e-3), `${kje}: ${kl}: ${v.map((y) => y.toFixed(2))} namesto ${prva.map((y) => y.toFixed(2))}`);
      };
      preveri(`odprto pri ${potek}`);
      for (const k of koraki) { if (k[0] === "p") nadzor(r, "potek").ob(Number(k.slice(1))); else { u = k === "u1"; uc.ob(u); } preveri(`${potek} ${prej} ${koraki.join(" ")}, po ${k}`); }
      r.dispose();
    }
    assert.equal(stanja.size, 6);
    const [sveza, stara] = [stanja.get("36 true"), stanja.get("100 true")];
    assert.ok(sveza[1] > 0.3 && sveza[1] < 0.5 && stara[1] < 0.5 * sveza[1], "sveža alga je učbeniško zelena, prebavljena temnejša");
  } finally { if (shramba) Object.defineProperty(globalThis, "localStorage", shramba); else delete globalThis.localStorage; }
});

test("3D ameba: prehranjevalna čaša je na seznamu natanko takrat, ko je narisana (vsak potek 0–100)", { skip }, async () => {
  for (const kakovost of ["visoka", "nizka"]) {
    const { THREE, r } = await zgradi(kakovost), casa = r.deli.find((d) => d.id === "prehranjevalna-casa").meshes, vidni = [];
    for (let v = 0; v <= 100; v++) {
      nadzor(r, "potek").ob(v);
      const narisana = casa.some((m) => vidna(m) && m.geometry.attributes.position?.count > 0), d = r.deli.find((x) => x.id === "prehranjevalna-casa");
      assert.equal(!!d, narisana, `${kakovost}, potek ${v}: na seznamu ${!!d}, narisana ${narisana}`);
      if (!d) continue;
      vidni.push(v); const t = new THREE.Vector3(...d.tocka); let m = Infinity; oglisca(THREE, d.meshes, (p) => { m = Math.min(m, p.distanceTo(t)); });
      assert.ok(m < 0.005, `${kakovost}, potek ${v}: točka ni na čaši`);
    }
    assert.ok(vidni[0] <= 12 && vidni.at(-1) >= 58 && vidni.at(-1) < 70 && vidni.length === vidni.at(-1) - vidni[0] + 1, `čaša je narisana pri ${vidni[0]}–${vidni.at(-1)}`);
    r.dispose();
  }
});
