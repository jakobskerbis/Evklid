// Listna reža: košček spodnje povrhnjice lista, gledan od zunaj. Prednja ravnina reže eno režo počez po sredini, druga je cela.
// Drsnik »Turgor« režo odpira in zapira. Pogodba graditelja: docs/3d.md. THREE pride od kompleta; videz celic: celice-videz.js.
import { videzCelic, BARVE as B } from "../../celice-videz.js";
import { oblikaZapiralke, gladko, KOT_STIKA, POLREZE, NAJ_ODPRTINA } from "./zapiralka-oblika.js";
import { povrhnjica, gobastoTkivo, celicaV, izReze, KOS, REZE } from "./zapiralka-okolica.js";

const ENOTA = 55; // 1 enota modela = 55 µm
export const info = {
  id: "celica-zapiralka",
  naslov: "Celici zapiralki in listna reža",
  podrocje: "celice",
  predmet: "BIO",
  opis: "Košček spodnje strani lista, obrnjen tako, da je zunanja stran zgoraj. Fižolasti celici zapiralki obdajata listno režo: ko vanju vstopijo kalijevi ioni in voda, nabrekneta, se upogneta narazen in reža se odpre. Zadnja reža je cela, sprednja je prerezana po sredini; pod njo je zračni prostor med celicami gobastega tkiva. Oblike in velikosti ustrezajo listu boba, reži pa sta si bliže kot v resnici. Povečani so ioni, molekule vode, beljakovine v membrani ter debelina membrane in kutikule.",
  poskusi: "Premikaj drsnik »Turgor« in primerjaj vakuoli v prerezu, ko je reža zaprta in ko je odprta.",
  merilo: { m: 2 * ENOTA * 1e-6, oznaka: "110 µm" },
};

export function zgradi(THREE, ctx = {}) {
  const hi = ctx.kakovost !== "nizka", TAU = Math.PI * 2, PI = Math.PI;
  const group = new THREE.Group(), kos = new THREE.Group(), odpad = [], vsiDeli = [];
  kos.scale.setScalar(1 / ENOTA); kos.position.set(0, 18 / ENOTA, 38 / ENOTA);
  group.add(kos);
  const V = videzCelic(THREE, { hi, odpad });
  let seme = 37;
  const rnd = () => ((seme = (seme * 16807) % 2147483647) - 1) / 2147483646;
  const hash = (x, y, z) => { const s = Math.sin(x * 127.1 + y * 311.7 + z * 74.7) * 43758.5453; return s - Math.floor(s); };
  function sum(x, y, z) { // gladek 3D šum vrednosti, -1 … 1
    const xi = Math.floor(x), yi = Math.floor(y), zi = Math.floor(z), xf = x - xi, yf = y - yi, zf = z - zi;
    const u = xf * xf * (3 - 2 * xf), v = yf * yf * (3 - 2 * yf), w = zf * zf * (3 - 2 * zf), l = (a, b, t) => a + (b - a) * t, h = (a, b, c) => hash(xi + a, yi + b, zi + c);
    return 2 * l(l(l(h(0, 0, 0), h(1, 0, 0), u), l(h(0, 1, 0), h(1, 1, 0), u), v), l(l(h(0, 0, 1), h(1, 0, 1), u), l(h(0, 1, 1), h(1, 1, 1), u), v), w) - 1;
  }
  function mat(barva, o = {}) {
    const m = new THREE.MeshPhysicalMaterial(Object.assign({ color: barva, roughness: 0.55, clearcoat: 0.35, clearcoatRoughness: 0.22, sheen: 0.35, sheenColor: new THREE.Color(barva).lerp(new THREE.Color(0xffffff), 0.45).multiplyScalar(0.8), sheenRoughness: 0.45 }, o));
    odpad.push(m);
    return m;
  }
  const matRez = (o = {}) => { const m = mat(0xffffff, Object.assign({ vertexColors: true, roughness: 0.55, clearcoat: 0.35, clearcoatRoughness: 0.3, sheen: 0.2, side: THREE.DoubleSide }, o)); m.userData.rez = true; return m; };
  const barva = (c, k = 0) => (k < 0 ? new THREE.Color(c).multiplyScalar(1 + k) : new THREE.Color(c).lerp(new THREE.Color(0xffffff), k));

  // ---------- zbiralnik trikotnikov z barvami oglišč (ploskve prereza) ----------
  function zbir() {
    const pos = [], nor = [], col = [], idx = [];
    const v = (p, n, c) => { pos.push(p.x, p.y, p.z); nor.push(n.x, n.y, n.z); col.push(c.r, c.g, c.b); return pos.length / 3 - 1; };
    return {
      // zvezdasta ploskev okoli središča; P: točke po obodu
      ploskev(c0, P, n, c, cs = c) { const o = v(c0, n, cs), T = P.map((p) => v(p, n, c)); for (let i = 0; i < T.length; i++) idx.push(o, T[i], T[(i + 1) % T.length]); },
      // trak med krivuljama A in B s plastmi [[delež, barva], …]
      trak(A, B, n, plasti, sklenjen = false) {
        const R = plasti.map(([f, c]) => A.map((p, i) => v(p.clone().lerp(B[i], f), n, c))), N = A.length;
        for (let j = 0; j + 1 < R.length; j++) for (let i = 0; i < (sklenjen ? N : N - 1); i++) { const k = (i + 1) % N; idx.push(R[j][i], R[j][k], R[j + 1][i], R[j][k], R[j + 1][k], R[j + 1][i]); }
      },
      geo() {
        // vrstni red oglišč naj se ujema z normalo
        const a = new THREE.Vector3(), b = new THREE.Vector3();
        for (let i = 0; i < idx.length; i += 3) {
          const [p, q, r] = [idx[i] * 3, idx[i + 1] * 3, idx[i + 2] * 3];
          a.set(pos[q] - pos[p], pos[q + 1] - pos[p + 1], pos[q + 2] - pos[p + 2]); b.set(pos[r] - pos[p], pos[r + 1] - pos[p + 1], pos[r + 2] - pos[p + 2]);
          a.cross(b); if (a.x * nor[p] + a.y * nor[p + 1] + a.z * nor[p + 2] < 0) { const t = idx[i + 1]; idx[i + 1] = idx[i + 2]; idx[i + 2] = t; }
        }
        const g = new THREE.BufferGeometry();
        g.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3)); g.setAttribute("normal", new THREE.Float32BufferAttribute(nor, 3)); g.setAttribute("color", new THREE.Float32BufferAttribute(col, 3));
        g.setIndex(idx);
        return g;
      },
    };
  }
  const zamenjaj = (m, g) => { m.geometry.dispose(); m.geometry = g; };
  const mreza = (material, red = 0) => { const m = new THREE.Mesh(new THREE.BufferGeometry(), material); m.renderOrder = red; kos.add(m); return m; };
  const _p = new THREE.Vector3(), ob = new THREE.Object3D(), M4 = new THREE.Matrix4(), GOR = new THREE.Vector3(0, 1, 0), NAPREJ = new THREE.Vector3(0, 0, 1);

  // ---------- celici zapiralki ----------
  const Z = oblikaZapiralke(THREE);
  let tau = 0.85, prerez = true;
  if (ctx.zacetek && Number.isFinite(+ctx.zacetek.turgor)) tau = Math.min(1, Math.max(0, +ctx.zacetek.turgor));
  // štirje kosi: polovici prerezane reže (s ≤ 0) in celi zapiralki druge reže
  const KOSI = [
    { reza: 0, stran: -1, s0: -1, s1: 0, jedro: { s: -0.36, psi: 1.35, r: 2.4 }, rezani: [-1.0] },
    { reza: 0, stran: 1, s0: -1, s1: 0, jedro: { s: 0, psi: 0.75, r: 2.4 }, rezani: [-1.15] },
    { reza: 1, stran: -1, s0: -1, s1: 1, jedro: { s: 0.02, psi: 1.45, r: 2.4 }, rezani: [] },
    { reza: 1, stran: 1, s0: -1, s1: 1, jedro: { s: -0.04, psi: 1.45, r: 2.4 }, rezani: [] },
  ];
  const vKos = (k, p) => izReze(REZE[k.reza], p); // iz koordinat reže v koordinate koščka
  const O = { p: new THREE.Vector3(), n: new THREE.Vector3(), t: new THREE.Vector3() };

  // Kloroplasti (≈ 10 na celico, 3,7 × 3,6 × 1,9 µm) in mitohondriji: lega (s, ψ) na membrani; pri nobenem turgorju se ne prekrivajo.
  const KLO = [0.95, 1.85, 1.8], KLO_G = 1.4; // polosi (debelina, prečno, vzdolž) in globina središča pod membrano, µm
  const STANJA = [0, 0.5, 1];
  const legaPri = (k, s, psi) => STANJA.map((t) => { Z.nastavi(t); Z.okvir(s, psi, k.stran, O); return O.p.clone().addScaledVector(O.n, -KLO_G); });
  const razmik = (a, b) => Math.min(...a.map((p, i) => p.distanceTo(b[i])));
  for (const k of KOSI) {
    const celo = k.s1 > 0;
    k.klo = k.rezani.map((psi) => ({ s: 0, psi, rez: true, L: legaPri(k, 0, psi), m: new THREE.Vector3() }));
    const LJ = legaPri(k, k.jedro.s, k.jedro.psi), n = celo ? 10 : 4 + k.rezani.length;
    for (let t = 0; t < 6000 && k.klo.length < n; t++) {
      const s = celo ? -0.6 + 1.2 * rnd() : -0.6 + 0.48 * rnd(), psi = t % 3 ? 1.6 * rnd() : -1.6 + 1.6 * rnd(), L = legaPri(k, s, psi);
      if (razmik(L, LJ) < 4.9 || k.klo.some((x) => razmik(L, x.L) < 4.1)) continue;
      k.klo.push({ s, psi, L, m: new THREE.Vector3(), zas: rnd() * 0.8 - 0.4 });
    }
    k.mit = [];
    for (let t = 0; t < 6000 && k.mit.length < (celo ? 26 : 13) * (hi ? 1 : 0.6); t++) {
      const s = celo ? -0.66 + 1.32 * rnd() : -0.66 + 0.58 * rnd(), psi = 3.3 * rnd() - 1.65, L = legaPri(k, s, psi);
      if (razmik(L, LJ) < 4 || k.klo.some((x) => razmik(L, x.L) < 2.9) || k.mit.some((x) => razmik(L, x.L) < 1.6)) continue;
      k.mit.push({ s, psi, L, zas: rnd() * 6, v: 0.8 + rnd() * 0.35 });
    }
    k.kan = [];
    for (let i = 0; i < (hi ? 46 : 11) * (celo ? 2 : 1); i++) k.kan.push({ s: celo ? -0.85 + 1.7 * rnd() : -0.85 + 0.8 * rnd(), psi: -1.9 + 3.8 * rnd() });
    if (!celo) for (let i = 0; i < 11; i++) k.kan.push({ s: 0, psi: -1.9 + 0.38 * i, rez: true });
  }

  // Ploskve (s, ψ): ena mreža za vse kose; ψ je sklenjen, zato na sosednjih ogliščih ni šiva.
  const NS = hi ? 88 : 36, NP = hi ? 40 : 20;
  function ploskev(F, { sMax = 1, noter = false, pokrov = false } = {}) {
    const vrst = KOSI.map((k) => ({ k, n: k.s1 > 0 ? NS : NS / 2 })), nV = vrst.reduce((a, x) => a + (x.n + 1) * NP, 0), pos = new Float32Array(nV * 3), kosi = [];
    let o = 0;
    for (const { k, n } of vrst) { kosi.push({ k, n, o, s: (i) => (k.s0 + (k.s1 - k.s0) * i / n) * sMax }); o += (n + 1) * NP; }
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.BufferAttribute(pos, 3)); g.setAttribute("normal", new THREE.BufferAttribute(new Float32Array(nV * 3), 3));
    const indeks = (izberi) => {
      const ix = [];
      for (const { k, n, o: a0 } of kosi) {
        const f = (k.stran < 0) !== noter;
        const t3 = (a, b, c) => (f ? ix.push(a, b, c) : ix.push(a, c, b));
        for (let i = 0; i < n; i++) for (let j = 0; j < NP; j++) { if (!izberi(j)) continue; const a = a0 + i * NP + j, b = a0 + i * NP + (j + 1) % NP, c = a + NP, d = b + NP; t3(a, c, b); t3(b, c, d); }
        if (pokrov) for (const [i, z] of [[0, 1], [n, -1]]) if (k.s1 > 0 || i === 0) for (let j = 1; j + 1 < NP; j++) { const a = a0 + i * NP; if (z < 0) t3(a, a + j, a + j + 1); else t3(a, a + j + 1, a + j); }
      }
      return ix;
    };
    g.setIndex(indeks(() => true));
    const osvezi = () => {
      for (const { k, n, o: a0, s } of kosi) for (let i = 0; i <= n; i++) for (let j = 0; j < NP; j++) { F(s(i), j / NP * TAU, k, _p); vKos(k, _p); const q = 3 * (a0 + i * NP + j); pos[q] = _p.x; pos[q + 1] = _p.y; pos[q + 2] = _p.z; }
      g.attributes.position.needsUpdate = true; g.computeVertexNormals(); g.computeBoundingSphere(); g.boundingBox = null;
    };
    return { g, osvezi, indeks };
  }
  const plast = (p) => (s, psi, k, out) => Z.tocka(s, psi, p, k.stran, out);
  const VENT = 1.95; // |ψ|, od katerega je stena odebeljena (stran ob reži)
  const zunaj = ploskev(plast(0)), citPl = ploskev(plast(2), { sMax: Z.KONEC, noter: true, pokrov: true }), vakPl = ploskev((s, psi, k, out) => Z.vakuola(s, psi, k, out), { sMax: Z.KONEC_V, pokrov: true });
  const vStrani = (j) => { const a = (j + 0.5) / NP * TAU, b = a > PI ? TAU - a : a; return b > VENT; };
  // steklena stena in odebeljena stran ob reži si delita oglišča in normale (zunaj.g ima vse trikotnike, ni v prizoru)
  const delStene = (f) => { const g = new THREE.BufferGeometry(); g.setAttribute("position", zunaj.g.attributes.position); g.setAttribute("normal", zunaj.g.attributes.normal); g.setIndex(zunaj.indeks(f)); return g; };
  const gHrbet = delStene((j) => !vStrani(j)), gVent = delStene(vStrani);
  const ZID = "#86c63e", ZID_T = "#c9d873";
  const stenaMat = V.steklo(mat(0x8fd04a), { a: 0.1, rob: "#b9ee7e", rk: 0.6, rf: 12 / ENOTA, k: 0.7 / ENOTA });
  const stena = new THREE.Mesh(gHrbet, stenaMat); stena.renderOrder = 3;
  const vent = new THREE.Mesh(gVent, mat(ZID_T, { roughness: 0.45, clearcoat: 0.5 }));
  const citoplazma = new THREE.Mesh(citPl.g, mat(0x3f5a2c, { roughness: 0.6, clearcoat: 0.3 }));
  const vakuola = new THREE.Mesh(vakPl.g, mat(new THREE.Color(B.vakuola).multiplyScalar(0.8), { roughness: 0.2, clearcoat: 1, clearcoatRoughness: 0.06 }));
  kos.add(stena, vent, citoplazma, vakuola);
  // skupna stena na koncih, kjer se zapiralki stikata
  const konci = mreza(matRez());
  const krog = (F, n0 = 72) => { const T = [], n = hi ? n0 : Math.max(12, Math.round(n0 * 0.5)); for (let i = 0; i < n; i++) T.push(F(i / n * TAU)); return T; };
  function postaviKonce() {
    const G = zbir();
    for (const [r, s] of [[0, -1], [1, -1], [1, 1]]) {
      const v = (p) => izReze(REZE[r], p), T = krog((psi) => v(Z.tocka(s, psi, 0, 1, new THREE.Vector3()))), c = T.reduce((a, p) => a.add(p), new THREE.Vector3()).divideScalar(T.length);
      const n = izReze({ ...REZE[r], x: 0, z: 0 }, new THREE.Vector3(1, 0, 0));
      G.ploskev(c, T, n, barva(ZID, -0.25));
    }
    zamenjaj(konci, G.geo());
  }

  // ---------- organeli v zapiralkah ----------
  const kloGeo = new THREE.IcosahedronGeometry(1, hi ? 3 : 1);
  { // zelene pege: skladi tilakoid (grana) in svetlejša stroma
    const p = kloGeo.attributes.position, col = [], c = new THREE.Color();
    for (let i = 0; i < p.count; i++) { const g = 0.5 + 0.5 * sum(p.getX(i) * 4 + 5, p.getY(i) * 3, p.getZ(i) * 4); c.set(0x5fd04a).lerp(new THREE.Color(0x1f8a30), gladko(0.45, 0.66, g)); col.push(c.r, c.g, c.b); }
    kloGeo.setAttribute("color", new THREE.Float32BufferAttribute(col, 3));
  }
  const kloMat = mat(0xffffff, { vertexColors: true, roughness: 0.4, clearcoat: 0.7, clearcoatRoughness: 0.12 });
  const celiKlo = KOSI.flatMap((k) => k.klo.filter((x) => !x.rez).map((x) => ({ k, x }))), vsiMit = KOSI.flatMap((k) => k.mit.map((x) => ({ k, x }))), vsiKan = KOSI.flatMap((k) => k.kan.map((x) => ({ k, x })));
  const kloroplasti = new THREE.InstancedMesh(kloGeo, kloMat, celiKlo.length);
  const mitGeo = new THREE.CapsuleGeometry(0.31, 1.0, hi ? 4 : 1, hi ? 10 : 6);
  const mitohondriji = new THREE.InstancedMesh(mitGeo, mat(B.mitohondrij, { roughness: 0.35, clearcoat: 0.8 }), vsiMit.length);
  const kanalcki = V.beljakovine(vsiKan.map(() => ({ p: new THREE.Vector3(), n: GOR })), B.beljakovine, 0.3, { visina: 1.5, razp: 0.2 });
  // jedra: tri cela, eno prerezano (polovica za ravnino reza)
  const jMat = mat(B.jedro, { roughness: 0.35, clearcoat: 0.6 });
  const jedra = new THREE.InstancedMesh(new THREE.SphereGeometry(1, hi ? 32 : 18, hi ? 22 : 12), jMat, 3);
  const POL = new THREE.SphereGeometry(1, hi ? 24 : 14, hi ? 22 : 12, PI, PI);
  const polJedra = new THREE.Mesh(POL.clone(), jMat);
  const REZANI = KOSI.flatMap((k) => k.klo.filter((x) => x.rez).map((x) => ({ k, x })));
  const polKlo = new THREE.InstancedMesh(POL.clone(), mat(0x3fae40, { roughness: 0.4, clearcoat: 0.7 }), REZANI.length);
  POL.dispose();
  kos.add(kloroplasti, mitohondriji, kanalcki, jedra, polJedra, polKlo);
  // organel na membrani: središče v globini g pod njo; osi: x prečno, y normala, z vzdolž celice
  const osX = new THREE.Vector3();
  function lega(k, x, g, zas = 0) {
    Z.okvir(x.s, x.psi, k.stran, O);
    O.p.addScaledVector(O.n, -g);
    vKos(k, O.p); const r = { ...REZE[k.reza], x: 0, z: 0 }; izReze(r, O.n); izReze(r, O.t);
    osX.crossVectors(O.n, O.t).normalize();
    ob.position.copy(O.p); ob.quaternion.setFromRotationMatrix(M4.makeBasis(osX, O.n, O.t)); if (zas) ob.rotateY(zas); ob.scale.set(1, 1, 1);
    return ob;
  }
  const RJ = (k) => [k.jedro.r * 1.05, k.jedro.r, k.jedro.r * 1.3];
  function postaviOrganele() {
    for (const k of KOSI) for (const x of k.klo) Z.tocka(x.s, x.psi, 2, k.stran, x.m);
    celiKlo.forEach(({ k, x }, i) => { lega(k, x, KLO_G, x.zas); ob.scale.set(KLO[1], KLO[0], KLO[2]); ob.updateMatrix(); kloroplasti.setMatrixAt(i, ob.matrix); });
    vsiMit.forEach(({ k, x }, i) => { lega(k, x, 0.38, x.zas); ob.rotateX(PI / 2); ob.scale.setScalar(x.v); ob.updateMatrix(); mitohondriji.setMatrixAt(i, ob.matrix); });
    vsiKan.forEach(({ k, x }, i) => { lega(k, x, -Z.MEMBRANA / 2); if (x.rez) ob.position.z += 0.12; ob.updateMatrix(); kanalcki.setMatrixAt(i, ob.matrix); });
    let j = 0;
    for (const k of KOSI) { lega(k, k.jedro, k.jedro.r + 0.35); ob.scale.set(...RJ(k)); ob.updateMatrix(); if (k.jedro.s === 0) { polJedra.position.copy(ob.position); polJedra.quaternion.copy(ob.quaternion); polJedra.scale.copy(ob.scale); k.jp = ob.position.clone(); k.jq = ob.quaternion.clone(); } else jedra.setMatrixAt(j++, ob.matrix); }
    REZANI.forEach(({ k, x }, i) => { lega(k, x, KLO_G); ob.scale.set(KLO[1], KLO[0], KLO[2]); ob.updateMatrix(); polKlo.setMatrixAt(i, ob.matrix); x.p = ob.position.clone(); x.q = ob.quaternion.clone(); });
    for (const m of [kloroplasti, mitohondriji, kanalcki, jedra, polKlo]) { m.instanceMatrix.needsUpdate = true; m.computeBoundingSphere(); m.boundingBox = null; }
  }

  // ---------- celulozne mikrofibrile (snopi, povečani): obroči okoli celice, ki se žarkasto razhajajo od reže ----------
  const obroci = KOSI.flatMap((k) => { const n = (hi ? 13 : 7) * (k.s1 > 0 ? 2 : 1), a = []; for (let i = 0; i < n; i++) a.push({ k, s: -0.95 + (k.s1 > 0 ? 1.9 : 0.95) * (i + (k.s1 > 0 ? 0.5 : 0.4)) / n }); return a; });
  const NO = hi ? 40 : 20, NR = hi ? 4 : 3, RO = 0.13, fibPos = new Float32Array(obroci.length * NO * NR * 3), fibG = new THREE.BufferGeometry();
  { const ix = []; for (let r = 0; r < obroci.length; r++) for (let j = 0; j < NO; j++) for (let a = 0; a < NR; a++) { const f = (jj, aa) => r * NO * NR + (jj % NO) * NR + aa % NR, p = f(j, a), q1 = f(j + 1, a), w = f(j, a + 1), z = f(j + 1, a + 1); if (obroci[r].k.stran > 0) ix.push(p, w, q1, q1, w, z); else ix.push(p, q1, w, q1, z, w); }
    fibG.setAttribute("position", new THREE.BufferAttribute(fibPos, 3)); fibG.setAttribute("normal", new THREE.BufferAttribute(new Float32Array(fibPos.length), 3)); fibG.setIndex(ix); }
  const mikrofibrile = new THREE.Mesh(fibG, mat("#e6f5a8", { roughness: 0.4, clearcoat: 0.4 }));
  kos.add(mikrofibrile);
  function postaviVlakna() {
    const T = Array.from({ length: NO }, () => new THREE.Vector3()), e = new THREE.Vector3(), t = new THREE.Vector3(), n = new THREE.Vector3(), c = new THREE.Vector3();
    obroci.forEach(({ k, s }, r) => {
      c.set(0, 0, 0); for (let j = 0; j < NO; j++) { Z.tocka(s, j / NO * TAU, 0, k.stran, T[j]); c.addScaledVector(T[j], 1 / NO); }
      for (let j = 0; j < NO; j++) {
        e.subVectors(T[(j + 1) % NO], T[(j + NO - 1) % NO]).normalize(); n.subVectors(T[j], c); t.crossVectors(e, n).normalize(); n.crossVectors(t, e).normalize(); if (n.dot(_p.subVectors(T[j], c)) < 0) n.negate();
        for (let a = 0; a < NR; a++) { const f = a / NR * TAU; _p.copy(T[j]).addScaledVector(n, RO * (Math.cos(f) - 0.45)).addScaledVector(t, RO * Math.sin(f) * k.stran); vKos(k, _p); const q = 3 * ((r * NO + j) * NR + a); fibPos[q] = _p.x; fibPos[q + 1] = _p.y; fibPos[q + 2] = _p.z; }
      }
    });
    fibG.attributes.position.needsUpdate = true; fibG.computeVertexNormals(); fibG.computeBoundingSphere(); fibG.boundingBox = null;
  }

  // ---------- kutikula: zunanji letvici nad režo in plast na zunanji steni ----------
  const KUT = "#f0c23a", D_KUT = 0.8; // debelina kutikule v prerezu (povečana)
  const PROFIL = [[1.97, 0, 0], [2.03, 0.55, 0.05], [2.09, 1.25, 0.45], [2.14, 1.7, 1.15], [2.2, 1.2, 1.0], [2.26, 0.5, 0.45], [2.34, 0, 0]]; // ψ na steni, odmik navzven, odmik proti reži
  function letvicaV(s, i, k, out) {
    const [psi, a, b] = PROFIL[i], f = 1 - 0.35 * s * s;
    Z.tocka(s, psi, 0, 1, out); const x = out.x, z = out.z;
    Z.tocka(s, 0, 0, 1, _p); const ox = _p.x, oz = _p.z; Z.tocka(s, PI, 0, 1, _p); // smer proti reži v ravnini prereza
    const dx = _p.x - ox, dz = _p.z - oz, l = Math.hypot(dx, dz);
    return out.set(Math.max(0.06 * (1 - s * s), x + b * f * dx / l) * k.stran, out.y + a * f * 0.9 - 0.04, z + b * f * dz / l);
  }
  const NL = hi ? 72 : 36, NQ = PROFIL.length, letG = new THREE.BufferGeometry(), letKosi = [];
  { let o = 0; const ix = [];
    for (const k of KOSI) { const n = k.s1 > 0 ? NL : NL / 2; letKosi.push({ k, n, o }); for (let i = 0; i < n; i++) for (let j = 0; j + 1 < NQ; j++) { const a = o + i * NQ + j, b = a + 1, c = a + NQ, d = c + 1; if (k.stran < 0) ix.push(a, c, b, b, c, d); else ix.push(a, b, c, b, d, c); } o += (n + 1) * NQ; }
    letG.setAttribute("position", new THREE.BufferAttribute(new Float32Array(o * 3), 3)); letG.setAttribute("normal", new THREE.BufferAttribute(new Float32Array(o * 3), 3)); letG.setIndex(ix); }
  const letvici = new THREE.Mesh(letG, mat(KUT, { roughness: 0.3, clearcoat: 0.8 }));
  kos.add(letvici);
  const _l = new THREE.Vector3();
  function postaviLetvici() {
    const p = letG.attributes.position;
    for (const { k, n, o } of letKosi) for (let i = 0; i <= n; i++) for (let j = 0; j < NQ; j++) { letvicaV(k.s0 + (k.s1 - k.s0) * i / n, j, k, _l); vKos(k, _l); p.setXYZ(o + i * NQ + j, _l.x, _l.y, _l.z); }
    p.needsUpdate = true; letG.computeVertexNormals(); letG.computeBoundingSphere(); letG.boundingBox = null;
  }

  // ---------- povrhnjica ----------
  const P = povrhnjica(THREE, Z), HV = hi ? 0.62 : 1.45, HD = hi ? 1.1 : 2.4, vrh = P.plosca(HV, 1), dno = P.plosca(HD, -1);
  const ZELENA = barva("#9fd05a"), odt = (id) => new THREE.Color().setHSL(0.62 + 0.07 * hash(id, 3, 1), 0.5, 0.56 + 0.09 * hash(id, 7, 5));
  function pobarvaj(pl, h) { const c = new Float32Array(pl.V.length * 3), t = new THREE.Color(); pl.V.forEach((v, i) => { const e = Math.min(v.eb, ...v.v.map((x) => 1.7 * x.d)); t.copy(odt(v.id)).multiplyScalar(0.72 + 0.28 * gladko(0, 5, e)).lerp(ZELENA, 1 - gladko(0.35, Math.max(1.1, 1.3 * h), e)); c.set([t.r, t.g, t.b], 3 * i); }); pl.g.setAttribute("color", new THREE.BufferAttribute(c, 3)); }
  pobarvaj(vrh, HV); pobarvaj(dno, HD);
  const povMat = mat(0xffffff, { vertexColors: true, roughness: 0.5, clearcoat: 0.35 });
  const vrhM = new THREE.Mesh(vrh.g, povMat), dnoM = new THREE.Mesh(dno.g, povMat);
  kos.add(vrhM, dnoM);
  const stikM = mreza(mat(0x8fbf50, { roughness: 0.6, side: THREE.DoubleSide })); // stena povrhnjičnih celic ob zapiralkah
  function postaviStik() {
    const pos = [], idx = [], N = hi ? 60 : 30, M = 6;
    for (const k of KOSI) { const n = k.s1 > 0 ? N : N / 2, o = pos.length / 3; for (let i = 0; i <= n; i++) for (let j = 0; j <= M; j++) { Z.tocka(k.s0 + (k.s1 - k.s0) * i / n, KOT_STIKA * (2 * j / M - 1), 0, 1, _p); _p.x = (_p.x + 0.05) * k.stran; vKos(k, _p); pos.push(_p.x, _p.y, _p.z); if (i < n && j < M) { const a = o + i * (M + 1) + j, b = a + 1, c = a + M + 1, d = c + 1; idx.push(a, b, c, b, d, c); } } }
    const g = new THREE.BufferGeometry(); g.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3)); g.setIndex(idx); g.computeVertexNormals(); zamenjaj(stikM, g);
  }
  // Prerezi povrhnjičnih celic na štirih ploskvah koščka. t teče po robu, y navzgor.
  const STENA_P = 0.45, FAZE = { z1: ["x", 1], z0: ["x", -1], x1: ["z", 1], x0: ["z", -1] };
  const celRez = mreza(matRez()), kutRez = mreza(matRez({ roughness: 0.35, clearcoat: 0.7 })), celRezS = mreza(matRez()), kutRezS = mreza(matRez({ roughness: 0.35, clearcoat: 0.7 }));
  const interp = (T) => (t) => { let i = 0; while (i < T.length - 2 && T[i + 1][0] < t) i++; const [a, b] = [T[i], T[i + 1]], f = Math.min(1, Math.max(0, (t - a[0]) / Math.max(1e-6, b[0] - a[0]))); return a[1] + (b[1] - a[1]) * f; };
  const sp = (x, p) => Math.sign(x) * Math.pow(Math.abs(x), p);
  let praznine = []; // vakuole povrhnjičnih celic na sprednji ploskvi: tam so ioni, ko je reža zaprta
  function rezPovrhnjice(ime, G, K) {
    const [os, sm] = FAZE[ime], n = os === "x" ? new THREE.Vector3(0, 0, sm) : new THREE.Vector3(sm, 0, 0), fiks = KOS[ime];
    const v = (t, y, o) => (os === "x" ? new THREE.Vector3(t, y, fiks + sm * o) : new THREE.Vector3(fiks + sm * o, y, t));
    const tocke = (pl) => pl.robovi[ime].map((i) => { const p = pl.g.attributes.position; return [os === "x" ? p.getX(i) : p.getZ(i), p.getY(i), pl.V[i]]; });
    const zg = tocke(vrh), sp0 = tocke(dno), odseki = [];
    // odseka levo in desno od prerezane reže
    const vrzel = zg.findIndex((a, i) => i + 1 < zg.length && a[2].v.some((x) => x.d === 0) && zg[i + 1][2].v.some((x) => x.d === 0) && zg[i + 1][0] - a[0] > 5);
    if (vrzel >= 0) { odseki.push([zg.slice(0, vrzel + 1), null, -1]); odseki.push([zg.slice(vrzel + 1), 1, null]); } else odseki.push([zg, null, null]);
    for (const [T, ds, dd] of odseki) {
      const Ty = interp(T), By = interp(sp0), t0 = T[0][0], t1 = T[T.length - 1][0];
      // rob ob zapiralki sledi njeni hrbtni steni
      const stik = (st) => { const N = []; for (let i = 0; i <= 20; i++) { Z.tocka(0, KOT_STIKA * (2 * i / 20 - 1), 0, st, _p); N.push([_p.y, _p.x]); } return interp(N); };
      const levo = ds ? stik(ds) : () => t0, desno = dd ? stik(dd) : () => t1;
      const obris = (L, R, z, d, o, N = 56) => krog((f) => { // zaobljen lik med levo in desno steno, dnom in vrhom
        const a = sp(Math.cos(f), 0.36), b = sp(Math.sin(f), 0.36), ym = (By((L(0) + R(0)) / 2) + Ty((L(0) + R(0)) / 2)) / 2; let t = (L(ym) + R(ym)) / 2 + a * ((R(ym) - L(ym)) / 2 - d), y = 0;
        for (let q = 0; q < 2; q++) { const lo = By(t) + STENA_P + d * 0.8, up = Ty(t) - D_KUT - z - d * 0.8; y = lo + (up - lo) * (b + 1) / 2; t = L(y) + d + (R(y) - L(y) - 2 * d) * (a + 1) / 2; }
        return v(t, y, o);
      }, N);
      // stena: cela ploskev
      const A = [], C = [], D = [], n0 = Math.max(8, Math.round((t1 - t0) / (hi ? 0.7 : 1.6))), rob = (t, yy) => Math.min(desno(yy), Math.max(levo(yy), t));
      for (let i = 0; i <= n0; i++) { const t = t0 + (t1 - t0) * i / n0, y1 = Ty(t); A.push(v(t, By(t), 0)); C.push(v(t, y1, 0)); D.push(v(rob(t, y1 - D_KUT), y1 - D_KUT, 0.03)); }
      // ob zapiralki so spodnji in zgornji rob ter vmesne točke na njeni steni
      const Mv = ds || dd ? (hi ? 8 : 5) : 2, plasti = []; for (let j = 0; j <= Mv; j++) plasti.push(A.map((a, i) => { const y = a.y + (C[i].y - a.y) * j / Mv, t = os === "x" ? a.x : a.z; return v(i === 0 ? levo(y) : i === n0 ? desno(y) : rob(t, y), y, 0); }));
      const cz = barva("#a7cf6a"); for (let j = 0; j < Mv; j++) G.trak(plasti[j], plasti[j + 1], n, [[0, cz], [1, cz]]);
      K.trak(D, C.map((p) => p.clone().addScaledVector(n, 0.03)), n, [[0, barva(KUT, -0.12)], [1, barva(KUT, 0.12)]]);
      // celice: meja je tam, kjer se zamenja pripadnost
      const meje = [t0]; for (let i = 0; i + 1 < T.length; i++) if (T[i][2].id !== T[i + 1][2].id) meje.push(T[i][2].e < T[i + 1][2].e ? T[i][0] : T[i + 1][0]); meje.push(t1);
      for (let i = 0; i + 1 < meje.length; i++) {
        const a = meje[i], b = meje[i + 1]; if (b - a < 2.2) continue;
        const L = i === 0 && ds ? levo : () => a, R = i + 2 === meje.length && dd ? desno : () => b, sred = (a + b) / 2, sy = (By(sred) + Ty(sred)) / 2, c0 = v(sred, sy, 0);
        const id = T.find((x) => x[0] >= sred)[2].id, c1 = odt(id);
        G.ploskev(c0.clone().addScaledVector(n, 0.05), obris(L, R, 0.7, STENA_P, 0.05), n, barva(B.dvosloj)); // membrana
        G.ploskev(c0.clone().addScaledVector(n, 0.08), obris(L, R, 0.7, STENA_P + 0.3, 0.08), n, barva("#8a78d8"));
        const vak = obris(L, R, 0.7, STENA_P + 1.15, 0.12), sv = barva("#8fcbe8"), te = barva("#5b9fd0"); G.ploskev(c0.clone().addScaledVector(n, 0.12), vak, n, te, sv);
        if (ime === "z1") praznine.push({ L, R, By, Ty, id, sred });
        if (b - a > 17 && c1) { // jedro v tanki plasti citoplazme ob steni
          const tj = a + (b - a) * (0.35 + 0.3 * hash(id, 1, 2)), yj = By(tj) + STENA_P + 2.7, e = (r1, r2, o) => krog((f) => v(tj + r1 * Math.cos(f), yj + r2 * Math.sin(f), o), 36);
          G.ploskev(v(tj, yj, 0.15), e(4.2, 2.35, 0.15), n, barva("#8a78d8")); G.ploskev(v(tj, yj, 0.18), e(3.5, 1.75, 0.18), n, barva(B.ovojnica)); G.ploskev(v(tj, yj, 0.21), e(3.2, 1.45, 0.21), n, barva(B.nukleoplazma, -0.15)); G.ploskev(v(tj - 0.8, yj + 0.1, 0.24), krog((f) => v(tj - 0.8 + 0.7 * Math.cos(f), yj + 0.1 + 0.6 * Math.sin(f), 0.24), 20), n, barva(B.jedrce));
        }
      }
    }
  }

  // ---------- prerez zapiralk v ravnini z = 0 ----------
  const zidRez = mreza(matRez()), ventRez = mreza(matRez()), membrana = mreza(matRez()), citRez = mreza(matRez()), vakRez = mreza(matRez({ roughness: 0.25, clearcoat: 0.8 })), jedRez = mreza(matRez()), kloRez = mreza(matRez()), skrob = mreza(mat(0xffffff, { vertexColors: true, roughness: 0.35, clearcoat: 0.6 }));
  // prerezan kloroplast: ovojnica, stroma, skladi tilakoid (grana) in škrobna zrna; p, q: lega in zasuk, r: polosi
  const GRANE = [[-0.62, 0.05], [-0.3, -0.38], [0.02, 0.42], [0.3, -0.45], [0.62, 0.1]], SKROB = [[-0.22, 0.12, 0.3, 0.3], [0.32, 0.12, 0.24, 0.26]];
  function kloroplastRez(G, S, p, q, r, zs, o = 0.15) {
    const v = (a, b, z) => { const t = new THREE.Vector3(a * r[1], b * r[0], 0).applyQuaternion(q).add(p); t.z = z; return t; };
    const el = (a, b, ra, rb, z, m = 28) => krog((f) => v(a + ra * Math.cos(f), b + rb * Math.sin(f), z), m);
    G.ploskev(v(0, 0, o), el(0, 0, 1, 1, o, 36), NAPREJ, barva(B.tilakoid, -0.15)); G.ploskev(v(0, 0, o + 0.03), el(0, 0, 0.93, 0.87, o + 0.03, 36), NAPREJ, barva("#8fdc6a"));
    if (hi || r === KLO) for (const [a, b] of GRANE) for (let i = -1; i <= 1; i++) { const h = 0.09, w = 0.13, y = b + i * 0.21; if ((Math.abs(a) + w) ** 2 + (Math.abs(y) + h) ** 2 > 0.8) continue; G.ploskev(v(a, y, o + 0.05), [v(a - w, y - h * 0.7, o + 0.05), v(a + w, y - h * 0.7, o + 0.05), v(a + w, y + h * 0.7, o + 0.05), v(a - w, y + h * 0.7, o + 0.05)], NAPREJ, barva(B.tilakoid)); }
    for (const [a, b, ra, rb] of SKROB) if (zs > 0.02) S.ploskev(v(a, b, o + 0.16), el(a, b, ra * zs, rb * zs * 1.6, o + 0.08, 24), NAPREJ, barva("#e2d5ae"), barva("#fffaf0"));
  }
  const vakSred = [new THREE.Vector3(), new THREE.Vector3()], vakRob = [[], []];
  function postaviRez() {
    const [Gz, Gv, Gm, Gc, Gk, Gj, Gh, Gs, Gku, Gce] = Array.from({ length: 10 }, zbir);
    praznine = [];
    rezPovrhnjice("z1", Gce, Gku);
    const N = hi ? 96 : 56, lok = (a, b, n, F) => Array.from({ length: n + 1 }, (_, i) => F(a + (b - a) * i / n));
    const stPl = (c) => [[0, barva(c, 0.12)], [0.3, barva(c)], [0.55, barva(c, 0.18)], [0.8, barva(c)], [1, barva(c, -0.18)]];
    KOSI.slice(0, 2).forEach((k, i) => {
      const T = (p, z) => (psi) => Z.tocka(0, psi, p, k.stran, new THREE.Vector3()).setZ(z), c = T(0, 0)(0).add(T(0, 0)(PI)).multiplyScalar(0.5);
      Gz.trak(lok(-VENT, VENT, N, T(1, 0.02)), lok(-VENT, VENT, N, T(0, 0.02)), NAPREJ, stPl(ZID));
      Gv.trak(lok(VENT, TAU - VENT, N / 2, T(1, 0.02)), lok(VENT, TAU - VENT, N / 2, T(0, 0.02)), NAPREJ, stPl(ZID_T));
      Gm.trak(krog(T(2, 0.1), N), krog(T(1, 0.1), N), NAPREJ, [[0, barva(B.dvosloj, -0.35)], [0.35, barva(B.dvosloj, 0.3)], [0.65, barva(B.dvosloj, 0.3)], [1, barva(B.dvosloj, -0.35)]], true);
      Gc.ploskev(c.clone().setZ(0.04), krog(T(2, 0.04), N), NAPREJ, barva("#8a78d8"));
      vakRob[i] = krog((psi) => Z.vakuola(0, psi, k, new THREE.Vector3()).setZ(0.12), N);
      vakSred[i].set(0, 0, 0); for (const p of vakRob[i]) vakSred[i].addScaledVector(p, 1 / vakRob[i].length);
      const C = vakSred[i], K = (f, z) => vakRob[i].map((p) => p.clone().sub(C).multiplyScalar(f).add(C).setZ(z));
      Gk.ploskev(C.clone().setZ(0.1), K(1.0, 0.1), NAPREJ, barva("#0f7f95")); Gk.ploskev(C.clone().setZ(0.13), K(0.93, 0.13), NAPREJ, barva("#35bccf"), barva("#7fe0ea"));
      // kutikula na zunanji steni in ob robu reže
      Gku.trak(lok(KOT_STIKA, 1.75, 40, T(0, 0.05)), lok(KOT_STIKA, 1.75, 40, (psi) => { const p = T(0, 0.05)(psi), q = T(1, 0.05)(psi); return p.add(q.sub(p).multiplyScalar(0.45 / q.length())); }), NAPREJ, [[0, barva(KUT, 0.1)], [1, barva(KUT, -0.1)]]);
      const L = PROFIL.map((_, j) => letvicaV(0, j, k, new THREE.Vector3()).setZ(0.05)); Gku.ploskev(L.reduce((a, p) => a.add(p), new THREE.Vector3()).divideScalar(L.length), L, NAPREJ, barva(KUT));
      if (k.jp) {
        const [ra, rb] = RJ(k), el = (f, z, a = 0, b = 0) => krog((t) => new THREE.Vector3(a + ra * f * Math.cos(t), b + rb * f * Math.sin(t), 0).applyQuaternion(k.jq).add(k.jp).setZ(z), 48), s0 = (z, a = 0, b = 0) => new THREE.Vector3(a, b, 0).applyQuaternion(k.jq).add(k.jp).setZ(z);
        Gj.ploskev(s0(0.15), el(1, 0.15), NAPREJ, barva(B.ovojnica)); Gj.ploskev(s0(0.18), el(0.95, 0.18), NAPREJ, barva(B.dvosloj, 0.1)); Gj.ploskev(s0(0.2), el(0.91, 0.2), NAPREJ, barva(B.ovojnica)); Gj.ploskev(s0(0.22), el(0.86, 0.22), NAPREJ, barva(B.nukleoplazma, -0.05));
        for (let h = 0; h < 11; h++) { const f = h * 2.4, m = 0.35 + 0.9 * Math.sqrt(h / 11) * 0.95, a = ra * 0.62 * m * Math.cos(f), b = rb * 0.62 * m * Math.sin(f); Gj.ploskev(s0(0.24, a, b), el(0.13 + 0.05 * hash(h, 1, 1), 0.24, a, b).filter((_, x) => x % 4 === 0), NAPREJ, barva(B.kromatin)); }
        Gj.ploskev(s0(0.27, 0.35, 0.1), el(0.27, 0.27, 0.35, 0.1), NAPREJ, barva(B.jedrce));
      }
      // škrob se na svetlobi, ko se reža odpira, razgrajuje
      for (const x of k.klo) if (x.rez) kloroplastRez(Gh, Gs, x.p, x.q, KLO, 1 - 0.65 * tau);
    });
    [[zidRez, Gz], [ventRez, Gv], [membrana, Gm], [citRez, Gc], [vakRez, Gk], [jedRez, Gj], [kloRez, Gh], [skrob, Gs], [kutRez, Gku], [celRez, Gce]].forEach(([m, G]) => zamenjaj(m, G.geo()));
  }

  // ---------- gobasto tkivo: steklena stena, kloroplasti ob njej in notranjost z vakuolo ----------
  const KLO_M = [1.05, 2.1, 2.0], celice = gobastoTkivo(THREE, rnd, sum), gobRezani = [], GLOB = 2.6;
  const naCelici = (C, d, g, out) => out.copy(d).multiplyScalar(C.r(d) - g).add(C.c);
  function lupineCelic(g) {
    const pos = [], nor = [], idx = [], nu = hi ? 26 : 10, nv = hi ? 17 : 7, d = new THREE.Vector3();
    for (const C of celice) {
      const pol = C.c.z === 0, o = pos.length / 3;
      for (let j = 0; j <= nv; j++) for (let i = 0; i <= nu; i++) { const f = (pol ? PI : 0) + i / nu * (pol ? PI : TAU), t = j / nv * PI; d.set(Math.sin(t) * Math.cos(f), Math.cos(t), Math.sin(t) * Math.sin(f)); if (pol && (i === 0 || i === nu)) d.z = 0; naCelici(C, d, g, _p); pos.push(_p.x, _p.y, _p.z); if (i < nu && j < nv) { const a = o + j * (nu + 1) + i, b = a + 1, c = a + nu + 1, e = c + 1; if (j) idx.push(a, b, c); if (j < nv - 1) idx.push(b, e, c); } }
      const G = new THREE.BufferGeometry(); G.setAttribute("position", new THREE.Float32BufferAttribute(pos.slice(3 * o), 3)); G.setIndex(idx.filter((x) => x >= o).map((x) => x - o)); G.computeVertexNormals();
      const N = G.attributes.normal, w = nu + 1;
      if (!pol) for (let j = 0; j <= nv; j++) { const a = j * w, b = a + nu; _p.fromBufferAttribute(N, a).add(new THREE.Vector3().fromBufferAttribute(N, b)).normalize(); N.setXYZ(a, _p.x, _p.y, _p.z); N.setXYZ(b, _p.x, _p.y, _p.z); }
      for (let i = 0; i <= nu; i++) { N.setXYZ(i, 0, 1, 0); N.setXYZ(nv * w + i, 0, -1, 0); }
      for (let i = 0; i < N.count; i++) nor.push(N.getX(i), N.getY(i), N.getZ(i));
      G.dispose();
    }
    const G = new THREE.BufferGeometry(); G.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3)); G.setAttribute("normal", new THREE.Float32BufferAttribute(nor, 3)); G.setIndex(idx);
    return G;
  }
  const gobStena = new THREE.Mesh(lupineCelic(0), V.steklo(mat(0x6cc84a), { a: 0.2, rob: "#a5e070", rk: 0.8, rf: 10 / ENOTA, k: 0.9 / ENOTA }));
  gobStena.renderOrder = 2;
  const gobNoter = new THREE.Mesh(lupineCelic(GLOB), mat(0x4f9a58, { roughness: 0.5 }));
  const gobKlo = [];
  { const d = new THREE.Vector3(), u = new THREE.Vector3(), w = new THREE.Vector3(), a = new THREE.Vector3(), b = new THREE.Vector3(), c = new THREE.Vector3();
    for (const C of celice) {
      const moji = [], pol = C.c.z === 0;
      const poskusi = (dir, rez) => {
        d.copy(dir); const r = C.r(d);
        u.set(0, 1, 0).cross(d); if (u.lengthSq() < 0.01) u.set(1, 0, 0); if (rez) u.set(0, 0, 1); u.normalize(); w.crossVectors(d, u);
        const e = 0.08, f = (m, k, out) => { out.copy(d).addScaledVector(m, k).normalize(); return out.multiplyScalar(C.r(out)); };
        const n = f(u, e, a).clone().sub(f(u, -e, b)).cross(f(w, e, a).clone().sub(f(w, -e, c))).normalize(); if (n.dot(d) < 0) n.negate(); if (rez) { n.z = 0; n.normalize(); }
        const p = d.clone().multiplyScalar(r).add(C.c).addScaledVector(n, -1.55);
        if (n.dot(d) < 0.8 || moji.some((x) => x.distanceTo(p) < 4.3) || (!rez && pol && p.z > -2.6)) return;
        // os z organela: v prerezu pravokotno na ravnino, drugod poljubno po steni
        const z = rez ? new THREE.Vector3(0, 0, 1) : u.clone(), q = new THREE.Quaternion().setFromRotationMatrix(M4.makeBasis(new THREE.Vector3().crossVectors(n, z).normalize(), n, z.sub(n.clone().multiplyScalar(z.dot(n))).normalize()));
        moji.push(p); (rez ? gobRezani : gobKlo).push({ p, q });
      };
      if (pol) for (let i = 0; i < 9; i++) { const f = i * 0.7 + C.faza; poskusi(a.set(Math.cos(f), Math.sin(f), 0).clone(), true); }
      for (let t = 0; t < 400 && moji.length < (hi ? 26 : 12) * (pol ? 0.8 : 1); t++) { const y = 2 * rnd() - 1, f = rnd() * TAU, h = Math.sqrt(1 - y * y); const dir = new THREE.Vector3(h * Math.cos(f), y, h * Math.sin(f)); if (pol && dir.z > 0) dir.z *= -1; if (C.ravnine.some(([m, dd]) => dir.dot(m) > 0.05 && dd / dir.dot(m) < C.R * 1.02)) continue; poskusi(dir, false); }
    } }
  const gobKloG = new THREE.IcosahedronGeometry(1, hi ? 1 : 0), gobKloM = new THREE.InstancedMesh(gobKloG, mat(0x3fae40, { roughness: 0.4, clearcoat: 0.7 }), gobKlo.length + gobRezani.length);
  gobKlo.concat(gobRezani.map((x) => ({ ...x, rez: true }))).forEach((x, i) => { ob.position.copy(x.p); ob.quaternion.copy(x.q); ob.scale.set(KLO_M[1], KLO_M[0], x.rez ? 0.001 : KLO_M[2]); ob.updateMatrix(); gobKloM.setMatrixAt(i, ob.matrix); });
  const gobRez = mreza(matRez());
  { const G = zbir(); for (const C of celice) if (C.c.z === 0) { const K = (g, o) => krog((f) => naCelici(C, new THREE.Vector3(Math.cos(f), Math.sin(f), 0), g, new THREE.Vector3()).setZ(o), 64), c = (o) => C.c.clone().setZ(o); G.ploskev(c(0), K(0, 0), NAPREJ, barva("#7fb545")); G.ploskev(c(0.04), K(0.45, 0.04), NAPREJ, barva(B.dvosloj)); G.ploskev(c(0.07), K(0.75, 0.07), NAPREJ, barva("#8a78d8")); G.ploskev(c(0.11), K(GLOB + 0.15, 0.11), NAPREJ, barva("#2ea3b6"), barva("#7fd8e2")); } zamenjaj(gobRez, G.geo()); }
  const gobKloRez = mreza(matRez()), gobSkrob = mreza(skrob.material);
  { const G = zbir(), S = zbir(); for (const x of gobRezani) kloroplastRez(G, S, x.p, x.q, KLO_M, 0.8); zamenjaj(gobKloRez, G.geo()); zamenjaj(gobSkrob, S.geo()); }
  const GOBASTO = [gobStena, gobNoter, gobKloM, gobRez, gobKloRez, gobSkrob];
  kos.add(gobStena, gobNoter, gobKloM);

  // ---------- odprtina: prosojna ploskev zraka v najožjem delu reže ----------
  const reza = mreza(mat(0x7ec8ff, { transparent: true, opacity: 0.18, depthWrite: false, side: THREE.DoubleSide, roughness: 0.2, emissive: new THREE.Color(0x12334d) }), 1);
  reza.material.userData.rez = true;
  function postaviRezo() {
    reza.visible = Z.st.w > 0.5;
    const pos = [], idx = [], N = 40;
    REZE.forEach((R, r) => { const n = r ? N : N / 2, o = pos.length / 3; for (let i = 0; i <= n; i++) for (const st of [-1, 0, 1]) { Z.tocka(-1 + 2 * i / N, PI, 0, 1, _p); _p.x *= st; izReze(R, _p); pos.push(_p.x, _p.y, _p.z); } for (let i = 0; i < n; i++) { for (const a of [o + 3 * i, o + 3 * i + 1]) idx.push(a, a + 3, a + 1, a + 1, a + 3, a + 4); } });
    const g = new THREE.BufferGeometry(); g.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3)); g.setIndex(idx); g.computeVertexNormals(); zamenjaj(reza, g);
  }

  // ---------- kalijevi ioni in voda na ravnini prereza ----------
  const RK = 0.42, delci = [];
  { const zas = [];
    for (let i = 0; i < 30; i++) {
      const voda = i % 4 === 3, kos1 = i % 3 === 2 ? 1 : 0; // desna celica ima v prerezu jedro in manj prostora
      let naj = null;
      for (let t = 0; t < 60; t++) { // enakomerno razporejeni
        const c = { f: Math.sqrt(rnd()) * 0.86, psi: rnd() * TAU, t: 0.06 + 0.88 * rnd(), y: 0.12 + 0.76 * rnd() };
        const d = Math.min(9, ...zas.filter((x) => x.kos === kos1).map((x) => Math.min(6 * Math.hypot(x.f * Math.cos(x.psi) - c.f * Math.cos(c.psi), x.f * Math.sin(x.psi) - c.f * Math.sin(c.psi)), Math.hypot((x.t - c.t) * 12, (x.y - c.y) * 12))));
        if (!naj || d > naj.d) naj = { ...c, d };
      }
      zas.push({ ...naj, kos: kos1 }); delci.push({ voda, kos: kos1, ...naj, stalno: i < 5, prag: Math.floor(i / 6) / 5 });
    } }
  const kalij = new THREE.InstancedMesh(new THREE.IcosahedronGeometry(RK, hi ? 3 : 1), mat("#ff8a3c", { roughness: 0.3, clearcoat: 0.8, emissive: new THREE.Color("#ff8a3c").multiplyScalar(0.15) }), delci.filter((d) => !d.voda).length);
  const vodaG = V.zdruzi([new THREE.SphereGeometry(0.42, hi ? 16 : 7, hi ? 12 : 5), ...[-1, 1].map((s) => new THREE.SphereGeometry(0.25, hi ? 12 : 5, hi ? 8 : 4).translate(0.36 * s, -0.28, 0))], ["#ff4a3d", "#ffffff", "#ffffff"]);
  const voda = new THREE.InstancedMesh(vodaG, mat(0xffffff, { vertexColors: true, roughness: 0.3, clearcoat: 0.8 }), delci.filter((d) => d.voda).length);
  kos.add(kalij, voda);
  function postaviDelce() {
    let a = 0, b = 0;
    for (const d of delci) {
      // zunaj: v sosednji povrhnjični celici tik ob zapiralki; noter: v vakuoli zapiralke
      const st = KOSI[d.kos].stran, S = praznine.filter((p) => (st < 0 ? p.sred < 0 : p.sred > 0)).sort((p, q) => Math.abs(p.sred) - Math.abs(q.sred))[0];
      const N = vakRob[d.kos].length, j = Math.floor(d.psi / TAU * N) % N, C = vakSred[d.kos], noter = new THREE.Vector3().copy(vakRob[d.kos][j]).sub(C); noter.multiplyScalar(d.f * Math.max(0.05, 1 - 1.0 / Math.max(1.01, noter.length()))).add(C);
      const L0 = S.L(0) + 2.6, R0 = S.R(0) - 2.6, t = st < 0 ? Math.max(L0, R0 - 15 * d.t) : Math.min(R0, L0 + 15 * d.t), lo = S.By(t) + 5.8, up = S.Ty(t) - 3.6, u = 0.12 + d.prag * 0.62;
      const f = d.stalno ? 1 : gladko(u, u + 0.16, tau); // prag: ioni vstopajo drug za drugim; nekaj jih je v zapiralki vedno
      ob.position.set(t, lo + (up - lo) * d.y, 0).lerp(noter, f).setZ(0.45); ob.scale.setScalar(1); ob.rotation.set(0, 0, d.voda ? d.psi : 0); ob.updateMatrix();
      if (d.voda) voda.setMatrixAt(b++, ob.matrix); else kalij.setMatrixAt(a++, ob.matrix);
    }
    for (const m of [kalij, voda]) { m.instanceMatrix.needsUpdate = true; m.computeBoundingSphere(); m.boundingBox = null; }
  }

  // ---------- posodobitev ob spremembi turgorja ----------
  function posodobi() {
    Z.nastavi(tau);
    postaviOrganele(); // najprej lege kloroplastov, ker se jim vakuola umakne
    for (const p of [zunaj, citPl, vakPl, vrh, dno]) p.osvezi();
    for (const g of [gHrbet, gVent]) { g.computeBoundingSphere(); g.boundingBox = null; }
    postaviKonce(); postaviVlakna(); postaviLetvici(); postaviStik(); postaviRez(); postaviRezo(); postaviDelce();
    for (const d of vsiDeli) d.tocka = d.kje();
  }

  // ---------- deli ----------
  kos.updateMatrixWorld(true); group.updateMatrixWorld(true);
  const lokalno = (p) => group.worldToLocal(kos.localToWorld(p.clone())).toArray().map((x) => Math.round(x * 1e4) / 1e4);
  const naPrimerku = (m, i = 0) => () => { m.getMatrixAt(i, M4); return lokalno(new THREE.Vector3().setFromMatrixPosition(M4)); };
  function del(id, ime, opis, bar, meshes, kje, o = {}) { const v = o.vidno; delete o.vidno; meshes.forEach((m) => { m.userData.del = id; }); const d = { id, ime, opis, barva: bar, meshes, tocka: [0, 0, 0], ...o }; Object.defineProperty(d, "kje", { value: kje }); Object.defineProperty(d, "vidno", { value: v || (() => true) }); vsiDeli.push(d); }
  const naRezi = (r, st, s, psi, p) => () => lokalno(izReze(REZE[r], Z.tocka(s, psi, p, st, new THREE.Vector3())));
  del("zapiralki", "Celici zapiralki", "Fižolasti celici okoli reže. Ko se napolnita z vodo, nabrekneta in se podaljšata; ker sta na koncih zrasli, se upogneta narazen in reža se odpre.", ZID, [stena, konci, zidRez], naRezi(1, 1, 0.1, 1.3, 0));
  del("reza", "Listna reža", "Odprtina med zapiralkama: skozi njo v list vstopa ogljikov dioksid, izhajata pa vodna para in kisik.", "#7ec8ff", [reza], () => lokalno(new THREE.Vector3(REZE[1].x, 0, REZE[1].z)), { ovoj: false, vidno: () => reza.visible });
  del("notranja-stena", "Odebeljena stena ob reži", "Stena ob reži je debelejša od hrbtne in se teže raztegne. Skupaj z obroči celuloznih vlaken in zraslima koncema poskrbi, da se nabrekla zapiralka upogne stran od reže.", ZID_T, [vent, ventRez], naRezi(1, -1, 0.1, 2.7, 0));
  del("mikrofibrile", "Celulozna vlakna", "Snopi celuloznih vlaken v steni obdajajo zapiralko kot obroči. Zato se ob nabrekanju skoraj ne odebeli, ampak podaljša. Vlakna so v resnici veliko tanjša in gostejša.", "#e6f5a8", [mikrofibrile], () => lokalno(new THREE.Vector3().fromArray(fibPos, 3 * ((obroci.length - 7) * NO + Math.round(NO / 5)) * NR)));
  del("kutikula", "Kutikula", "Voščena plast na zunanji steni povrhnjice, ki zmanjšuje izhlapevanje vode. Nad režo tvori ozki letvici, ki jo dodatno zožita. V prerezu je narisana debelejša, kot je.", KUT, [letvici, kutRez, kutRezS], () => lokalno(letvicaV(0, 3, KOSI[0], new THREE.Vector3())), { ovoj: false });
  del("kloroplasti", "Kloroplasti", "Zapiralka ima približno deset majhnih kloroplastov, celice povrhnjice okoli nje pa jih nimajo ali imajo le redke drobne. V prerezu so vidni skladi tilakoid.", B.kloroplast, [kloroplasti, polKlo, kloRez], naPrimerku(kloroplasti, celiKlo.findIndex(({ k, x }) => k.reza === 1 && x.psi > 1)));
  del("skrobna-zrna", "Škrobna zrna", "Zaloga škroba v kloroplastih. Ko se reža zjutraj odpira, se škrob v zapiralkah razgrajuje, zato so zrna manjša.", B.skrob, [skrob], () => { const x = REZANI[0].x, [a, b] = SKROB[0]; return lokalno(new THREE.Vector3(a * KLO[1], b * KLO[0], 0).applyQuaternion(x.q).add(x.p).setZ(0.31)); });
  del("jedro", "Jedro", "Vsaka zapiralka ima jedro z DNK, ki upravlja njeno delovanje. Leži približno na sredini celice.", B.jedro, [jedra, polJedra, jedRez], () => lokalno(KOSI[1].jp.clone().setZ(0.22)));
  del("mitohondriji", "Mitohondriji", "Zapiralki imata veliko mitohondrijev. Ti s celičnim dihanjem dajejo ATP, ki poganja črpalke v membrani.", B.mitohondrij, [mitohondriji], naPrimerku(mitohondriji, vsiMit.findIndex(({ k, x }) => k.reza === 1 && x.psi > 0.8 && x.psi < 1.9)));
  del("vakuola", "Vakuola", "Ko v vakuolo vstopijo kalijevi ioni (K⁺), za njimi z osmozo priteče voda in turgor naraste. V odprti zapiralki je ena velika vakuola, v zaprti pa je manjša in razdeljena na povezane mehurčke.", "#22b5c9", [vakuola, vakRez], () => lokalno(vakSred[0].clone().setZ(0.13)));
  del("citoplazma", "Citoplazma", "Tanka plast žive snovi med membrano in vakuolo, v kateri ležijo jedro, kloroplasti in mitohondriji.", "#8a78d8", [citoplazma, citRez], () => { Z.tocka(0, 0.05, 2, -1, _p); return lokalno(_p.setX(_p.x + 0.4).setZ(0.04)); });
  del("membrana", "Celična membrana", "Tanka meja žive snovi tik pod steno zapiralke. Debelina membrane je povečana.", B.dvosloj, [membrana], () => { Z.tocka(0, 0.2, 2, -1, _p); const a = _p.clone(); Z.tocka(0, 0.2, 1, -1, _p); return lokalno(a.add(_p).multiplyScalar(0.5).setZ(0.1)); });
  del("kanalcki", "Črpalke in kanalčki", "Beljakovine v membrani, močno povečane. Protonske črpalke s porabo ATP potiskajo ione H⁺ iz celice; zato skozi kanalčke vstopajo ioni K⁺, voda pa jim sledi z osmozo.", B.beljakovine, [kanalcki], naPrimerku(kanalcki, vsiKan.findIndex(({ x }) => x.rez && Math.abs(x.psi) < 0.5)));
  del("kalij", "Kalijevi ioni", "Kroglice kažejo ione K⁺, močno povečane in le na prerezu. Ko se reža odpira, prehajajo iz okolice v vakuoli zapiralk, ko se zapira, pa nazaj.", "#ff8a3c", [kalij], naPrimerku(kalij));
  del("voda", "Voda", "Molekule vode, močno povečane in le na prerezu. Voda z osmozo sledi kalijevim ionom v zapiralki ali iz njiju.", "#5fb8ff", [voda], naPrimerku(voda));
  del("povrhnjica", "Povrhnjične celice", "Ploščate celice v obliki sestavljanke se tesno prilegajo in ščitijo list. V njih je velika vakuola, kloroplastov skoraj nimajo.", "#a9b8ea", [vrhM, dnoM, stikM, celRez, celRezS], () => { let i = 0, m = 1e9; vrh.V.forEach((t, j) => { const d = Math.hypot(t.x + 22, t.z + 40); if (d < m) { m = d; i = j; } }); return lokalno(new THREE.Vector3().fromBufferAttribute(vrh.g.attributes.position, i)); }, { ovoj: false });
  del("gobasto-tkivo", "Celice gobastega tkiva", "Rahlo razporejene celice s kloroplasti, ki v listu ležijo nad spodnjo povrhnjico (tu pod njo, ker je košček obrnjen). Zračni prostor med njimi je povezan z listno režo, zato ogljikov dioksid pride do vsake celice.", "#6cc84a", GOBASTO, () => lokalno(celice[0].c.clone().setZ(0.11)), { ovoj: false, vidno: () => prerez });

  for (const m of [stena, vent, citoplazma, vakuola, mikrofibrile, letvici, kloroplasti, jedra]) m.userData.sij = 0.25; // namig ob odprtju naj ne prekrije notranjosti
  // stranske ploskve se s turgorjem ne spreminjajo
  Z.nastavi(tau); for (const p of [vrh, dno]) p.osvezi();
  { const G = zbir(), K = zbir(); for (const f of ["x0", "x1", "z0"]) rezPovrhnjice(f, G, K); zamenjaj(celRezS, G.geo()); zamenjaj(kutRezS, K.geo()); }
  posodobi();

  const nadzor = [
    { tip: "drsnik", id: "turgor", oznaka: "Turgor", min: 0, max: 1, korak: 0.01, vrednost: tau, ob: (v) => { const t = Math.min(1, Math.max(0, +v)); if (t !== tau) { tau = t; posodobi(); } } },
    { tip: "izpis", id: "reza", oznaka: "Reža", vrednost: () => { const w = Z.st.w; return w < 0.5 ? "zaprta (večina K⁺ je zunaj zapiralk)" : `${w < 4 ? "priprta" : "odprta"}, široka ≈ ${w.toFixed(1).replace(".", ",")} µm`; } },
    { tip: "izbira", id: "prikaz", oznaka: "Prikaz", moznosti: [["prerez", "Košček lista"], ["povrhnjica", "Samo povrhnjica"]], vrednost: "prerez", ob: (v) => { prerez = v !== "povrhnjica"; for (const m of GOBASTO) m.visible = prerez; } },
  ];
  if (ctx.zacetek?.prikaz) { nadzor[2].vrednost = ctx.zacetek.prikaz === "povrhnjica" ? "povrhnjica" : "prerez"; nadzor[2].ob(nadzor[2].vrednost); }

  // ---------- skupni videz ----------
  const rf = (o) => ({ ...o, rf: o.rf / ENOTA, k: o.k / ENOTA, ...(o.f ? { f: o.f / ENOTA } : {}) }); // geometrija je v µm
  V.poliraj(group, vsiDeli, {
    "notranja-stena": rf({ tex: "vlakna", rf: 120, k: 1, b: 0.25 }), kloroplasti: rf({ tex: "zrna", rf: 260, k: 0.9, b: 0.2 }), jedro: rf({ tex: "zrna", rf: 160, k: 1.2, b: 0.22 }),
    mitohondriji: rf({ tex: "gube", rf: 320, k: 0.9, b: 0.22 }), vakuola: { ...rf({ tex: "zrna", rf: 40, k: 0.5, b: 0.08 }), rough: 0.18, cc: 0.9, ccr: 0.06 }, citoplazma: rf({ tex: "fino", rf: 120, k: 1, b: 0.24 }),
    mikrofibrile: { tex: null }, povrhnjica: { ...rf({ tex: "gube", rf: 40, k: 0.7, b: 0.14 }), ton: 0.5, rough: 0.42, cc: 0.5 }, kutikula: { ...rf({ tex: "zrna", rf: 140, k: 0.6 }), rough: 0.28, cc: 1 },
    "gobasto-tkivo": rf({ tex: "zrna", rf: 160, k: 0.7 }), kalij: { tex: null }, voda: { tex: null }, kanalcki: { tex: null }, "skrobna-zrna": { tex: null },
  });
  nadzor.push(V.barveUcbenika(vsiDeli, { zapiralki: "#5c9e2e", "notranja-stena": "#a9c25a", kanalcki: "#c0569a", mikrofibrile: "#d8e6a0", reza: "#7ec8ff", povrhnjica: "#dfe8d2", kutikula: "#f2d24a", "gobasto-tkivo": "#7cc85a", kalij: "#f08030" }));

  group.userData.preizkus = { ENOTA, Z, KOSI, KLO, KLO_G, RJ, kos, vKos, lega, celice, delci, POLREZE, NAJ_ODPRTINA, celicaV, REZE, KOS, zunaj, vakPl, citPl, letG, vrh, dno, kloroplasti, mitohondriji, kalij, turgor: () => tau };
  return {
    group,
    oder: "celica",
    pogled: [-0.3, 0.95, 0.85],
    get deli() { return vsiDeli.filter((d) => d.vidno()); },
    nadzor,
    dispose() {
      group.traverse((x) => { x.geometry?.dispose(); if (x.isInstancedMesh) x.dispose(); });
      odpad.forEach((m) => m.dispose());
    },
  };
}
