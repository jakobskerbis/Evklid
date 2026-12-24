// Globok del v atlasu telesa (j, 22. 12. 2026: »atlas sam pokaže del«): ko je izbrani del zakrit, deli pred njim postanejo
// prosojno steklo, dokler je izbran; ob preklicu se vse vrne. Isti sklop nariše tudi izbrano skupino (celo srce): njeni
// deli ostanejo v polni barvi, ostalo telo potemni. Deli so sicer v BatchedMesh (en material na razred tkiva), zato se
// stekleni in poudarjeni v njem skrijejo in narišejo posebej z istim pogledom na geometrijo (del.geo, atlas.js pogledDela).
// THREE pride kot argument, da zakrivajo() preizkusi Node (test/3d/3d-atlas-globoko.test.js).

const VZORCEV = 36; // točk na izbranem delu, proti katerim gredo žarki iz kamere
const DOVOLJ_VIDEN = 0.75; // vidna vsaj tri četrtine točk: del ni skrit, pred njim ostane vse, kot je
const ODMIK = 0.002; // 2 mm: površina tik ob izbranem delu (ovojnica, pokostnica) ni »pred« njim le zaradi zaokroževanja

// Točke na sprednji (kameri obrnjeni) strani izbranih delov, enakomerno po trikotnikih.
export function tockePovrsine(THREE, izbrani, kamera, n = VZORCEV) {
  const out = [];
  const naDel = Math.max(1, Math.ceil(n / izbrani.length));
  const korak = Math.max(1, Math.ceil(izbrani.length / n));
  const a = new THREE.Vector3(), b = new THREE.Vector3(), c = new THREE.Vector3(), nor = new THREE.Vector3(), t = new THREE.Vector3();
  for (let i = 0; i < izbrani.length; i += korak) {
    const { geo, m } = izbrani[i];
    const P = geo.attributes.position, I = geo.index;
    const zac = geo.drawRange.start, st = Math.floor(Math.min(geo.drawRange.count, (I ? I.count : P.count) - zac) / 3);
    if (!(st > 0)) continue;
    const og = (j) => (I ? I.getX(zac + j) : zac + j);
    let nasel = 0;
    const poskusov = Math.min(st, naDel * 6);
    for (let k = 0; k < poskusov && nasel < naDel; k++) {
      const tri = Math.floor(((k * 0.6180339887) % 1) * st) * 3; // zlati rez: tudi prvih nekaj je razpršenih
      a.fromBufferAttribute(P, og(tri)).applyMatrix4(m);
      b.fromBufferAttribute(P, og(tri + 1)).applyMatrix4(m);
      c.fromBufferAttribute(P, og(tri + 2)).applyMatrix4(m);
      t.copy(a).add(b).add(c).divideScalar(3);
      nor.copy(b).sub(a).cross(c.sub(a));
      if (nor.dot(a.copy(kamera).sub(t)) <= 0) continue;
      out.push(t.clone());
      nasel++;
    }
  }
  return out;
}

// Deli iz `kandidati`, ki zakrivajo `izbrani` s položaja `kamera`: Set id-jev (prazen, če je izbrano dovolj vidno).
// del: { row: { id }, geo, m } (geometrija in svetovna matrika). viden(tocka): false = zadetek je v odrezanem delu prereza.
export function zakrivajo(THREE, izbrani, kandidati, kamera, { vzorcev = VZORCEV, tockaVidna = () => true } = {}) {
  const zakriti = new Set();
  const tocke = tockePovrsine(THREE, izbrani, kamera, vzorcev).filter(tockaVidna);
  if (!tocke.length) return zakriti;
  // Vse točke hkrati: oglišča dela enkrat projiciramo v ravnino kamere (u, v, globina), nato za vsak trikotnik preverimo,
  // katere točke leže za njim. Žarek po žarek (Raycaster) je pri vseh plasteh telesa trajal do 0,7 s.
  const sredina = new THREE.Vector3();
  for (const p of tocke) sredina.add(p);
  sredina.divideScalar(tocke.length);
  const gor = Math.abs(sredina.y - kamera.y) > 0.99 * sredina.distanceTo(kamera) ? new THREE.Vector3(0, 0, 1) : new THREE.Vector3(0, 1, 0);
  const vKamero = new THREE.Matrix4().lookAt(kamera, sredina, gor).setPosition(kamera).invert();
  const p3 = new THREE.Vector3();
  const zarki = tocke.map((p) => {
    p3.copy(p).applyMatrix4(vKamero);
    const smer = p.clone().sub(kamera);
    const d = smer.length();
    return { u: p3.x / -p3.z, v: p3.y / -p3.z, z: -p3.z, d, zakrit: false, r: new THREE.Ray(kamera, smer.divideScalar(d || 1)) };
  }).filter((x) => x.z > 0);
  if (!zarki.length) return zakriti;
  const krogla = new THREE.Sphere(), mv = new THREE.Matrix4();
  const pred = [];
  for (const d of kandidati) {
    if (!d.geo.boundingSphere) d.geo.computeBoundingSphere();
    krogla.copy(d.geo.boundingSphere).applyMatrix4(d.m);
    const blizu = krogla.center.distanceTo(kamera) - krogla.radius;
    const moji = zarki.filter((x) => blizu < x.d && x.r.intersectsSphere(krogla));
    if (moji.length && zadene(d, moji)) pred.push(d);
  }
  function zadene(d, moji) {
    const P = d.geo.attributes.position, I = d.geo.index;
    const zac = d.geo.drawRange.start, kon = Math.min(zac + d.geo.drawRange.count, I ? I.count : P.count);
    let lo = Infinity, hi = -1;
    for (let i = zac; i < kon; i++) {
      const o = I ? I.getX(i) : i;
      if (o < lo) lo = o;
      if (o > hi) hi = o;
    }
    if (hi < 0) return false;
    mv.multiplyMatrices(vKamero, d.m);
    const T = new Float32Array((hi - lo + 1) * 3); // u, v, 1/z
    for (let o = lo; o <= hi; o++) {
      p3.fromBufferAttribute(P, o).applyMatrix4(mv);
      const k = (o - lo) * 3, w = p3.z < -1e-4 ? -1 / p3.z : 0; // 0 = za kamero
      T[k] = p3.x * w;
      T[k + 1] = p3.y * w;
      T[k + 2] = w;
    }
    let zadel = false;
    for (let i = zac; i + 2 < kon; i += 3) {
      const a = ((I ? I.getX(i) : i) - lo) * 3, b = ((I ? I.getX(i + 1) : i + 1) - lo) * 3, c = ((I ? I.getX(i + 2) : i + 2) - lo) * 3;
      const wa = T[a + 2], wb = T[b + 2], wc = T[c + 2];
      if (!wa || !wb || !wc) continue;
      const ua = T[a], va = T[a + 1], ub = T[b], vb = T[b + 1], uc = T[c], vc = T[c + 1];
      const pl = (ub - ua) * (vc - va) - (uc - ua) * (vb - va);
      if (!pl) continue;
      const u0 = Math.min(ua, ub, uc), u1 = Math.max(ua, ub, uc), v0 = Math.min(va, vb, vc), v1 = Math.max(va, vb, vc);
      for (const x of moji) {
        if (x.u < u0 || x.u > u1 || x.v < v0 || x.v > v1 || (x.zakrit && zadel)) continue;
        const kb = ((x.u - ua) * (vc - va) - (uc - ua) * (x.v - va)) / pl, kc = ((ub - ua) * (x.v - va) - (x.u - ua) * (vb - va)) / pl;
        if (kb < 0 || kc < 0 || kb + kc > 1) continue;
        const z = 1 / (wa + kb * (wb - wa) + kc * (wc - wa)); // 1/z je v ravnini zaslona linearen
        if (z > x.z - ODMIK || !tockaVidna(x.r.at((x.d * z) / x.z, p3))) continue;
        x.zakrit = zadel = true;
      }
    }
    return zadel;
  }
  if (1 - zarki.filter((x) => x.zakrit).length / zarki.length < DOVOLJ_VIDEN) for (const d of pred) zakriti.add(d.row.id);
  return zakriti;
}

// Posebej narisani deli: »steklo« (pred izbranim) in »svetlo« (izbrana skupina). ustvariMaterial iz tkiva.js.
// izbrano() → deli, ki naj se vidijo; pred() → vidni deli, ki jih lahko zakrivajo; obSpremembi(id): del spet v BatchedMesh.
export function ustvariGloboko(THREE, { kit, telo, ustvariMaterial, kakovost, izbrano, jeSkupina, pred, tockaVidna, obSpremembi }) {
  const STEKLO = { uAlfa: { value: 0.06 }, uRob: { value: 1 }, uSvetlost: { value: 1 } }; // kot rentgen
  const SVETLO = { uAlfa: { value: 1 }, uRob: { value: 0 }, uSvetlost: { value: 1 }, uObroba: { value: 0.2 } };
  const mreze = new Map(); // id → mreža
  const deliMrez = new Map(); // id → del
  const materiali = new Map(); // vrsta|razred|barva|snopi → material
  let ravnine = null;
  function material(vrsta, d) {
    const k = `${vrsta}|${d.razred}|${d.barva.getHexString()}|${d.row.vl || 16}`;
    let m = materiali.get(k);
    if (!m) {
      m = ustvariMaterial(d.razred, kakovost, vrsta === "steklo" ? STEKLO : SVETLO);
      m.color.copy(d.barva);
      m.userData.uSnopi.value = d.row.vl || 16; // snopi mišice kot v skupini (tkiva.js)
      m.transparent = vrsta === "steklo";
      m.depthWrite = !m.transparent;
      m.opacity = 1;
      m.userData.steklo = m.transparent;
      materiali.set(k, m);
    }
    rezi(m);
    return m;
  }
  function rezi(m) {
    const strani = ravnine || m.userData.dvostransko ? THREE.DoubleSide : THREE.FrontSide;
    if (m.side === strani && m.clippingPlanes === ravnine) return;
    m.side = strani;
    m.clippingPlanes = ravnine;
    m.needsUpdate = true;
  }
  const odstrani = (id) => {
    const o = mreze.get(id);
    if (!o) return;
    mreze.delete(id);
    deliMrez.delete(id);
    telo.remove(o);
    obSpremembi(id);
  };
  // Map del → "steklo" | "svetlo"; prej narisani, ki jih ni več, se vrnejo v telo.
  function nastavi(zdaj) {
    const novi = new Set([...zdaj.keys()].map((d) => d.row.id));
    for (const id of [...mreze.keys()]) if (!novi.has(id)) odstrani(id);
    for (const [d, vrsta] of zdaj) {
      let o = mreze.get(d.row.id);
      const nov = !o;
      if (nov) {
        o = new THREE.Mesh(d.geo);
        o.matrixAutoUpdate = false;
        o.userData.zid = d.row.id;
        telo.add(o);
        mreze.set(d.row.id, o);
        deliMrez.set(d.row.id, d);
      }
      const m = material(vrsta, d);
      const spremenjen = nov || o.material !== m;
      o.material = m;
      o.renderOrder = vrsta === "steklo" ? 1 : 0;
      o.matrix.copy(d.m);
      o.matrixWorldNeedsUpdate = true;
      if (spremenjen) obSpremembi(d.row.id);
    }
  }

  let kader = null; // { poz, c } kamere ob zadnjem izračunu; null = znova, ko kamera miruje
  function osvezi(k) {
    kader = k ? { poz: k.poz, c: k.c } : { poz: kit.camera.position.clone(), c: kit.controls.target.clone() };
    const izb = izbrano();
    const posebej = new Map(jeSkupina() ? izb.map((d) => [d, "svetlo"]) : []);
    if (izb.length) {
      const svoji = new Set(izb), kandidati = pred().filter((d) => !svoji.has(d));
      const zakriti = zakrivajo(THREE, izb, kandidati, kader.poz, { tockaVidna });
      for (const d of kandidati) if (zakriti.has(d.row.id)) posebej.set(d, "steklo");
    }
    nastavi(posebej);
    kit.narisi();
  }
  // Ko učenec telo zavrti, so pred delom drugi deli: znova, ko se kamera ustavi.
  const prejPoz = new THREE.Vector3();
  let miruje = 0;
  kit.naKorak((dt) => {
    if (!izbrano().length) return false;
    const poz = kit.camera.position;
    miruje = !kit.leti && prejPoz.distanceToSquared(poz) < 1e-8 ? miruje + dt : 0;
    prejPoz.copy(poz);
    if (miruje > 0.2 && kameraDrugje(kader, { poz, c: kit.controls.target })) osvezi();
    return false;
  });

  // Preračunaj, ko se 0,2 s nič ne spremeni (tudi drsnik razmika ali prereza).
  function zastarelo() {
    kader = null;
    miruje = 0;
  }

  return {
    osvezi,
    zastarelo,
    // Razmik struktur: lege sledijo delom, zakritost se preračuna, ko se kamera (in drsnik) umiri.
    premakni() {
      for (const d of deliMrez.values()) {
        const o = mreze.get(d.row.id);
        o.matrix.copy(d.m);
        o.matrixWorldNeedsUpdate = true;
      }
      zastarelo();
    },
    get stekleni() {
      return [...mreze].filter(([, o]) => o.material.userData.steklo).map(([id]) => id);
    },
    ima: (id) => mreze.has(id),
    get mreze() {
      return [...mreze.values()];
    },
    // Prerez telesa velja tudi zanje.
    prerez(r) {
      if ((ravnine?.length || 0) === (r?.length || 0)) return;
      ravnine = r;
      for (const m of materiali.values()) rezi(m);
    },
    unici() {
      for (const o of mreze.values()) telo.remove(o);
      mreze.clear();
      for (const m of materiali.values()) m.dispose();
      materiali.clear();
    },
  };
}

// Kdaj je kamera toliko drugje, da je treba zakritost preračunati: zasuk okoli cilja ali bistvena povečava.
export function kameraDrugje(prej, zdaj) {
  if (!prej) return true;
  const a = prej.poz.clone().sub(prej.c), b = zdaj.poz.clone().sub(zdaj.c);
  const [la, lb] = [a.length(), b.length()];
  return a.angleTo(b) > 0.2 || la / lb > 1.4 || lb / la > 1.4 || prej.c.distanceTo(zdaj.c) > 0.25 * lb;
}
