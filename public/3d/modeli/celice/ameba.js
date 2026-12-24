// Ameba (Amoeba proteus): enocelični praživali leze po dnu mlake s širokimi panožicami in z njimi obda plen.
// Pogodba graditelja: docs/3d.md. THREE pride od kompleta; skupni videz celic iz public/3d/celice-videz.js,
// oblika (polje razdalj, mreža, izrez) iz ameba-oblika.js.
//
// Mere (1 enota = 250 µm): lezoča ameba 220–760 µm, jedro ploščato in pogosto vbočeno, premer 22–62 µm (povprečje 38–47 µm)
// (arcella.nl, Amoeba proteus); krčljivi mehurček v povprečju 45 µm (PMC2224347), ob njem plast mešičkov in ena plast
// mitohondrijev (Electron Microscopy of A. proteus, 1968); jedrca v plasti tik pod ovojnico (NIES, Amoebidae);
// kristali triureta: prisekane bipiramide in ploščice (Griffin 1960).
import { videzCelic, BARVE as B } from "../../celice-videz.js";
import { oblikaAmebe, mrezaPloskve, izrezi, pasoviReza, ENOTA, YB, EKTO } from "./ameba-oblika.js";

export const info = {
  id: "celica-ameba",
  naslov: "Ameba",
  podrocje: "celice",
  predmet: "BIO",
  opis: "Ameba je enocelični praživali iz mlak in jarkov, dolg okoli pol milimetra. Leze z izrastki, panožicami, in z njimi obda hrano. Odrezana je sprednja zgornja četrtina, zato se vidi notranjost. Mitohondriji, kristali, lizosomi, membrana in bakterije so narisani povečani, zrnc je veliko manj kot v resnici, požiranje in prebava pa sta pospešena.",
  poskusi: "Pritisni »Pogoltni hrano« in opazuj, kako čaša iz panožice zapre algo v prebavni mehurček.",
  merilo: { m: 2 * ENOTA * 1e-6, oznaka: "500 µm" },
};

export function zgradi(THREE, ctx = {}) {
  const hi = ctx.kakovost !== "nizka", gib = ctx.gibanje !== false;
  const q = (n) => Math.max(3, Math.round(n * (hi ? 1 : 0.55)));
  const group = new THREE.Group(), deli = [], odpad = [], um = 1 / ENOTA;
  const V = videzCelic(THREE, { hi, odpad }), { sum, fbm } = V;
  const { not, polje, skleda, zlij, gladko } = oblikaAmebe(THREE);
  let seme = 53;
  const rnd = () => ((seme = (seme * 16807) % 2147483647) - 1) / 2147483646;
  const v3 = (x, y, z) => new THREE.Vector3(x, y, z);
  const TAU = Math.PI * 2, dol = (x, y, z) => Math.sqrt(x * x + y * y + z * z); // hitreje od Math.hypot

  // ---------- orodja ----------
  function mat(barva, o = {}) {
    const m = new THREE.MeshPhysicalMaterial(Object.assign({
      color: barva, roughness: 0.5, clearcoat: 0.4, clearcoatRoughness: 0.2,
      sheen: 0.35, sheenColor: new THREE.Color(barva).lerp(new THREE.Color(0xffffff), 0.45).multiplyScalar(0.8), sheenRoughness: 0.45,
    }, o));
    odpad.push(m);
    return m;
  }
  function geometrija(k) {
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.Float32BufferAttribute(k?.pos || [], 3));
    g.setAttribute("normal", new THREE.Float32BufferAttribute(k?.nor || [], 3));
    if (k?.idx) g.setIndex(k.idx);
    return g;
  }
  // zamenja vsebino geometrije (sprosti prejšnje medpomnilnike na grafični kartici)
  function zamenjaj(mesh, g) {
    const s = mesh.geometry; // isti predmet ostane, ker ga lahko uporablja tudi obris izbranega dela
    s.dispose();
    for (const a of ["position", "normal", "color"]) if (g.attributes[a]) s.setAttribute(a, g.attributes[a]);
    s.setIndex(g.index); s.boundingBox = null; s.computeBoundingSphere();
  }
  const o3 = new THREE.Object3D();
  function postavi(m, i, x) {
    o3.position.copy(x.p);
    if (x.r?.isQuaternion) o3.quaternion.copy(x.r); else if (x.r) o3.rotation.copy(x.r); else o3.rotation.set(0, 0, 0);
    if (x.s == null) o3.scale.setScalar(1); else if (typeof x.s === "number") o3.scale.setScalar(x.s); else o3.scale.copy(x.s);
    o3.updateMatrix(); m.setMatrixAt(i, o3.matrix);
  }
  function osveziPrimerke(m, sez) { sez.forEach((x, i) => postavi(m, i, x)); m.instanceMatrix.needsUpdate = true; m.computeBoundingSphere(); m.boundingBox = null; }
  function primerki(geo, material, sez) { const m = new THREE.InstancedMesh(geo, material, Math.max(1, sez.length)); m.count = sez.length; osveziPrimerke(m, sez); return m; }
  const nakljucnaRot = () => new THREE.Euler(rnd() * TAU, rnd() * TAU, rnd() * TAU);
  function preoblikuj(g, f) { const p = g.attributes.position, v = v3(0, 0, 0); for (let i = 0; i < p.count; i++) { f(v.fromBufferAttribute(p, i)); p.setXYZ(i, v.x, v.y, v.z); } g.computeVertexNormals(); return g; }
  function pobarvaj(g, f) { const p = g.attributes.position, a = new Float32Array(p.count * 3), c = new THREE.Color(), v = v3(0, 0, 0); for (let i = 0; i < p.count; i++) { f(c, v.fromBufferAttribute(p, i)); a.set([c.r, c.g, c.b], 3 * i); } g.setAttribute("color", new THREE.BufferAttribute(a, 3)); return g; }

  // ---------- organeli z lastno lego: jedro in mehurčki ----------
  const H = hi ? 0.018 : 0.027, M = hi ? 2 : 1, HF = H / M, ZC = -0.054; // korak mreže; navpična ravnina reza
  const MEM = 0.006; // membrana na prerezu (v resnici okoli 0,01 µm)
  // jedro: vbočena ploščica premera 42 µm, debela 18 µm, leži vodoravno; ravnina reza jo razpolovi
  const J = v3(-0.1, 0, 0.045), RJ = 0.084, TJ = 0.036;
  const fJ = (x, y, z) => { const r = dol(x - J.x, 0, z - J.z), t = TJ * (1 - 0.32 * Math.exp(-((r / 0.036) ** 2))); return dol(Math.max(0, r - RJ + TJ), y - J.y, 0) - t; };
  const KM0 = v3(-0.5, 0, 0.125), RKM = 0.08; // krčljivi mehurček (40 µm) ob zadku, tik ob membrani
  // prebavni mehurčki po starosti: svež z migetalkarjem, prebavljanje alg, zgoščen, ostanki pred iztrebljanjem ob zadku
  const PREB = [[0.1, 0, 0.1, 0.084], [-0.27, 0, 0.165, 0.057], [-0.345, 0, -0.005, 0.044], [-0.7, 0, 0.03, 0.034], [0.08, 0.03, -0.16, 0.05]].map(([x, y, z, r]) => ({ p: v3(x, y, z), r }));

  // ---------- plen in čaša: stanje požiranja P ∈ [0, 1] ----------
  const kon = not.plenilka.P.at(-1), pred = not.plenilka.P.at(-3), D = v3(kon[0] - pred[0], 0, kon[2] - pred[2]).normalize();
  const C0 = v3(0.36, 0, 0.43).addScaledVector(D, 0.176), C1 = v3(0.25, 0, 0.335), RA = 0.056; // alga 28 µm
  const FAZE = [[0, "alga priplava do amebe"], [0.12, "panožica se razširi v čašo in obda algo"], [0.4, "rob čaše se sklene"], [0.55, "prebavni mehurček z algo potuje v celico"], [0.8, "lizosomi dodajo encime, alga se prebavlja"]];
  const cas = { P: 0.36, c: C0.clone(), d: D, th: 1, R: 0.1, w: 0.024, ri: 0.076, alga: v3(0, 0, 0), ra: RA };
  function stanjeCase(P) {
    const g = (a, b) => gladko(a, b, P), notri = g(0.56, 0.8);
    cas.P = P;
    cas.th = P >= 0.55 ? Math.PI : 0.5 + 1.75 * g(0.08, 0.36) + 0.9 * g(0.36, 0.55);
    cas.w = -0.03 + 0.054 * g(0, 0.16); // na začetku čaše še ni
    cas.ri = 0.076 - 0.016 * notri - 0.024 * g(0.84, 1); // voda se iz mehurčka vsrka
    cas.R = cas.ri + 0.024;
    cas.c.copy(C0).lerp(C1, notri);
    cas.alga.copy(cas.c).addScaledVector(D, 0.13 * (1 - g(0, 0.3)));
    cas.ra = RA * (1 - 0.1 * notri - 0.35 * g(0.82, 1));
    if (P > 1) { const k = 1 - g(1, 1.15); cas.ri *= k; cas.ra *= k; if (k < 0.06) cas.w = -1; } // prebavljena snov preide v citoplazmo
  }
  stanjeCase(cas.P);

  // ---------- skupna polja: zunanja ploskev, endoplazma in izrezani organeli ----------
  const KC = 0.05, dc = (x, y, z) => dol(x - cas.c.x, y - cas.c.y, z - cas.c.z);
  const kmStanje = { p: KM0.clone(), r: RKM * 0.95 };
  const fZun = (x, y, z) => polje(x, y, z, 0), fNot = (x, y, z) => polje(x, y, z, EKTO);
  const zCaso = (f, x, y, z) => { const s = cas.w > 0 ? zlij(f, skleda(x, y, z, cas), KC) : f; return Math.max(s, cas.w > 0 ? cas.ri - dc(x, y, z) : -1); };
  const brezPlena = (f, x, y, z) => (cas.w > 0 ? Math.max(f, cas.ri + MEM - dc(x, y, z)) : f);
  const fCel = (x, y, z) => zCaso(fZun(x, y, z), x, y, z), fEnd = (x, y, z) => brezPlena(fNot(x, y, z), x, y, z);
  // organeli, ki jih citoplazma obdaja (> 0 zunaj njih)
  const zunajOrg = (x, y, z) => { let m = Math.min(fJ(x, y, z), dol(x - kmStanje.p.x, y - kmStanje.p.y, z - kmStanje.p.z) - kmStanje.r); for (const { p, r } of PREB) m = Math.min(m, dol(x - p.x, y - p.y, z - p.z) - r); return m; };
  const fCit = (x, y, z) => Math.max(fEnd(x, y, z), -zunajOrg(x, y, z));

  // ---------- mreža: nepremični del in škatli (čaša, krčljivi mehurček), ki se računata sproti ----------
  const dno = (x) => Math.floor(x / H), vrh = (x) => Math.ceil(x / H);
  const skatla = (...kr) => ({ od: [0, 1, 2].map((m) => dno(Math.min(...kr.map(([p, r]) => p.getComponent(m) - r)))), do: [0, 1, 2].map((m) => vrh(Math.max(...kr.map(([p, r]) => p.getComponent(m) + r))) + 1) });
  const SK = skatla([C0, 0.124 + KC], [C1, 0.09 + KC]), KM1 = KM0.clone().add(v3(0, 0, 0.095)), SM = skatla([KM0, RKM + 0.002], [KM1, 0.03]);
  const VSE = { od: [dno(-1), dno(-0.17), dno(-0.75)], do: [vrh(1), vrh(0.42), vrh(0.75)] };
  const kc = Math.round(ZC / H);
  const ravno = (b) => ({ od: [b.od[0] * M, b.od[2] * M], do: [b.do[0] * M, b.do[2] * M] });
  const OBSEG_Y = { od: [VSE.od[0] * M, kc * M], do: [VSE.do[0] * M, VSE.do[2] * M] }, OBSEG_Z = { od: [VSE.od[0] * M, 0], do: [VSE.do[0] * M, VSE.do[1] * M] };
  // pasovi prereza: w = [celica, endoplazma, zunaj organelov, bistra kapica]
  const PASOVI = { mem: [(w) => -w[0] - MEM, (w) => w[0]], ekto: [(w) => w[0] + MEM, (w) => -w[1], (w) => -w[3]], kapica: [(w) => w[0] + MEM, (w) => -w[1], (w) => w[3]], endo: [(w) => w[1], (w) => -w[2]] };
  // trikotniki pasu → geometrija v ravnini reza (os 1: vodoravna, os 2: navpična)
  function izPasu(sez, os, g0 = { pos: [], nor: [] }) {
    for (const [a, b, c, d, e, f] of sez) {
      if (os === 1) g0.pos.push(a, 0, b, e, 0, f, c, 0, d); else g0.pos.push(a, b, ZC, c, d, ZC, e, f, ZC);
      for (let i = 0; i < 3; i++) g0.nor.push(0, os === 1 ? 1 : 0, os === 1 ? 0 : 1);
    }
    return g0;
  }

  // barve endoplazme: zrnata, vijolična; na površini in na prerezu
  const barvaEndo = (temna) => { const a = new THREE.Color(temna ? 0x4a3a9e : 0x6a52c4), b = new THREE.Color(temna ? 0x6a55c6 : 0x8a72e0), f = temna ? 26 : 30; return (c, p) => c.copy(a).lerp(b, 0.5 + 0.5 * sum(p.x * f, p.y * f + 3, p.z * f)); };
  const bRez = barvaEndo(false), bPov = barvaEndo(true);
  const memMat = V.steklo(mat(B.membrana), { a: 0.09, rf: 40, k: 0.7, rob: "#a9c4ff", rk: 1.25, re: 2 });
  const memRobMat = mat(B.dvosloj, { roughness: 0.45 });
  const bistra = (barva, opacity) => { const m = mat(barva, { roughness: 0.3, clearcoat: 0.6, sheen: 0, transparent: true, opacity, depthWrite: false }); m.userData.cv = true; return m; };
  const ektoMat = bistra(0x4fb0d6, 0.42);
  const kapicaMat = bistra(0x6cc8ea, 0.42);
  const casaMat = bistra(0x4fcfc0, 0.45);
  const rezMat = mat(0xffffff, { vertexColors: true, roughness: 0.6, clearcoat: 0.3 });
  const endMat = mat(0xffffff, { vertexColors: true, roughness: 0.55, clearcoat: 0.3 }), panMat = mat(0xffffff, { vertexColors: true, roughness: 0.55, clearcoat: 0.3 }), zadMat = mat(0xffffff, { vertexColors: true, roughness: 0.55, clearcoat: 0.3 });
  const prosojna = () => mat(0x6a55c6, { transparent: true, opacity: 0.2, depthWrite: false, roughness: 0.4 });
  const endCela = prosojna(), panCela = prosojna(), zadCela = prosojna();

  // deli ploskve endoplazme: zadek, panožice, telo
  const razdOs = (c, x, z) => { let m = 1e9; for (const p of c.P) m = Math.min(m, dol(x - p[0], 0, z - p[2]) - p[3]); return m; };
  const razredEndo = (x, y, z) => {
    if (x < -0.62) return "zadek";
    if (x > 0.3) return "panozice";
    const t = razdOs(not.telo, x, z);
    return ["zadnja", "plenilka", "prosta", "kratka"].some((k) => razdOs(not[k], x, z) < t - 0.012) ? "panozice" : "telo";
  };
  // kapica: bistri del med koncem endoplazme in konico (vodilna in kratka panožica sta prerezani)
  const fKapica = (x, z) => Math.min(...["vodilna", "kratka"].map((k) => { const P = not[k].P, a = P.at(-1), b = P.at(-2), ux = a[0] - b[0], uz = a[2] - b[2], l = Math.hypot(ux, uz); return Math.max(Math.hypot(x - a[0], z - a[2]) - 0.24, a[3] * 0.45 - ((x - a[0]) * ux + (z - a[2]) * uz) / l); }));

  const cela = new THREE.Group(), prerez = new THREE.Group(), skupno = new THREE.Group(); // kaj je vidno v katerem prikazu
  cela.visible = false;
  group.add(skupno, prerez, cela);
  const prazna = (material, kam, red = 0) => { const m = new THREE.Mesh(geometrija(), material); m.renderOrder = red; kam.add(m); return m; };

  // -- zunanja ploskev
  const zunS = izrezi(mrezaPloskve(fZun, H, { ...VSE, brez: [SK], hitro: true }), ZC, (x) => (x < -0.62 ? "zadek" : "telo"));
  const zadekMat = memMat.clone(); odpad.push(zadekMat);
  const membrana = new THREE.Mesh(geometrija(zunS.ostane.telo), memMat), memPokrov = new THREE.Mesh(geometrija(zunS.pokrov.telo), memMat);
  const zadek = new THREE.Mesh(geometrija(zunS.ostane.zadek), zadekMat), zadPokrov = new THREE.Mesh(geometrija(zunS.pokrov.zadek), zadekMat);
  membrana.renderOrder = memPokrov.renderOrder = zadek.renderOrder = zadPokrov.renderOrder = 5;
  skupno.add(membrana, zadek); cela.add(memPokrov, zadPokrov);
  const casaMem = prazna(memMat, skupno, 5), casaPokrov = prazna(memMat, cela, 5);
  // -- endoplazma: v prerezu neprozorna, v celi celici prosojna (ista geometrija)
  const SKATLI = [SK, SM], endS = izrezi(mrezaPloskve(fCit, H, { ...VSE, brez: SKATLI, hitro: true }), ZC, razredEndo);
  const endM = {}, endC = {}, endP = {};
  for (const [r, m, mc] of [["telo", endMat, endCela], ["panozice", panMat, panCela], ["zadek", zadMat, zadCela]]) {
    const g = pobarvaj(geometrija(endS.ostane[r]), bPov);
    prerez.add(endM[r] = new THREE.Mesh(g, m)); cela.add(endC[r] = new THREE.Mesh(g, mc), endP[r] = new THREE.Mesh(geometrija(endS.pokrov[r]), mc));
    endC[r].renderOrder = endP[r].renderOrder = 3;
  }
  // -- prerez
  // daleč od roba celice zadošča ena vrednost za 4 × 4 vozlišča: šteje le predznak
  const grobo = (f) => { const m = new Map(), K = 4 * HF; return (u, v) => { const a = Math.floor(u / K + 1e-6), b = Math.floor(v / K + 1e-6), kl = a * 1e4 + b; let c = m.get(kl); if (c === undefined) m.set(kl, (c = f((a + 0.5) * K, (b + 0.5) * K))); return c; }; };
  const gY = grobo((x, z) => fZun(x, 0, z)), gZ = grobo((x, y) => fZun(x, y, ZC)), BLIZU = 4 * HF * 0.71 * 1.5;
  const vrednosti = (g, x, y, z, k) => { if (g > BLIZU) return [g, 1, 1, 1]; const org = zunajOrg(x, y, z); if (g < -BLIZU - EKTO * 2.5 && k > 0) return [g, g + EKTO, org, k]; return [fZun(x, y, z), fNot(x, y, z), org, k]; };
  const vY = (x, z) => vrednosti(gY(x, z), x, 0, z, fKapica(x, z)), vZ = (x, y) => vrednosti(gZ(x, y), x, y, ZC, fKapica(x, ZC));
  const ploskve = { mem: memRobMat, ekto: ektoMat, kapica: kapicaMat, endo: rezMat }, rezM = {};
  {
    const Y = pasoviReza(vY, HF, { ...OBSEG_Y, brez: SKATLI.map(ravno) }, PASOVI), Z = pasoviReza(vZ, HF, OBSEG_Z, PASOVI);
    const g = Object.fromEntries(Object.keys(ploskve).map((k) => [k, izPasu(Z[k], 2, izPasu(Y[k], 1))]));
    for (const k in ploskve) { const G = geometrija(g[k]); if (k === "endo") pobarvaj(G, bRez); prerez.add(rezM[k] = new THREE.Mesh(G, ploskve[k])); }
    rezM.ekto.renderOrder = rezM.kapica.renderOrder = 2;
  }
  // -- škatla s čašo: zunanja ploskev, endoplazma in prerez; vrednosti nepremičnih polj v vozliščih so shranjene
  const pan2 = prazna(panMat, prerez), panC2 = prazna(panCela, cela, 3), casaRez = prazna(casaMat, prerez, 2), casaEkto = prazna(ektoMat, prerez, 2), casaRob = prazna(memRobMat, prerez), endRez2 = prazna(rezMat, prerez);
  const shramba = () => { const m = new Map(); return (f) => (i, j, k = 0) => { const kl = (i + 500) * 1e6 + (j + 500) * 1e3 + k + 500; let v = m.get(kl); if (v === undefined) m.set(kl, (v = f(i, j, k))); return v; }; };
  const sZ = shramba()((i, j, k) => fZun(i * H, j * H, k * H)), sN = shramba()((i, j, k) => fNot(i * H, j * H, k * H)), sY = shramba()((i, j) => [fZun(i * HF, 0, j * HF), fNot(i * HF, 0, j * HF)]);
  function zPokrovom({ ostane: { "": a }, pokrov: { "": b } }) { // cela ploskev v škatli: ostanek prereza in odrezani pokrov
    const n = a.pos.length / 3;
    return b ? { pos: [...a.pos, ...b.pos], nor: [...a.nor, ...b.nor], idx: [...a.idx, ...b.idx.map((i) => i + n)] } : a;
  }
  function osveziCaso() {
    const a = izrezi(mrezaPloskve(fCel, H, { ...SK, vred: (i, j, k) => zCaso(sZ(i, j, k), i * H, j * H, k * H) }), ZC);
    const b = izrezi(mrezaPloskve(fEnd, H, { ...SK, vred: (i, j, k) => brezPlena(sN(i, j, k), i * H, j * H, k * H) }), ZC);
    zamenjaj(casaMem, geometrija(a.ostane[""])); zamenjaj(casaPokrov, geometrija(a.pokrov[""]));
    zamenjaj(pan2, pobarvaj(geometrija(b.ostane[""]), bPov)); zamenjaj(panC2, geometrija(zPokrovom(b)));
    const obseg = (cas.R + cas.w + 0.03) * gladko(0.02, 0.14, cas.P) * (1 - gladko(0.56, 0.68, cas.P)); // stena čaše
    const vr = (x, z) => { const [f, n0] = sY(Math.round(x / HF), Math.round(z / HF)); return [zCaso(f, x, 0, z), brezPlena(n0, x, 0, z), 1, dc(x, 0, z) - obseg]; };
    const Y = pasoviReza(vr, HF, ravno(SK), PASOVI);
    zamenjaj(casaRez, geometrija(izPasu(Y.kapica, 1))); zamenjaj(casaEkto, geometrija(izPasu(Y.ekto, 1))); // v tej škatli je pas »kapica« stena čaše
    zamenjaj(casaRob, geometrija(izPasu(Y.mem, 1))); zamenjaj(endRez2, pobarvaj(geometrija(izPasu(Y.endo, 1)), bRez));
  }
  osveziCaso();
  // -- škatla s krčljivim mehurčkom: citoplazma se umika, ko se mehurček polni
  const km1 = prazna(endMat, prerez), kmC = prazna(endCela, cela, 3), kmRez = prazna(rezMat, prerez), kmEkto = prazna(ektoMat, prerez, 2), kmRob = prazna(memRobMat, prerez);
  const sM = shramba()((i, j, k) => fNot(i * H, j * H, k * H)), sMY = shramba()((i, j) => [fZun(i * HF, 0, j * HF), fNot(i * HF, 0, j * HF)]);
  function osveziMehurcek() {
    const a = izrezi(mrezaPloskve(fCit, H, { ...SM, vred: (i, j, k) => Math.max(sM(i, j, k), -zunajOrg(i * H, j * H, k * H)) }), ZC);
    zamenjaj(km1, pobarvaj(geometrija(a.ostane[""]), bPov)); zamenjaj(kmC, geometrija(zPokrovom(a)));
    const Y = pasoviReza((x, z) => { const [f, n] = sMY(Math.round(x / HF), Math.round(z / HF)); return [f, n, zunajOrg(x, 0, z), 1]; }, HF, ravno(SM), PASOVI);
    zamenjaj(kmRez, pobarvaj(geometrija(izPasu(Y.endo, 1)), bRez)); zamenjaj(kmEkto, geometrija(izPasu(Y.ekto, 1))); zamenjaj(kmRob, geometrija(izPasu(Y.mem, 1)));
  }
  osveziMehurcek();

  // ---------- razporejanje organelov: noben se ne dotika drugega, vsi so v endoplazmi ----------
  const zasedeno = new Map(), RK = 0.04, kljuc = (x, y, z) => x * 73856093 ^ y * 19349663 ^ z * 83492791;
  const celic = (p) => [Math.floor(p.x / RK), Math.floor(p.y / RK), Math.floor(p.z / RK)];
  function prosto(p, r, sloj) { const [a, b, c] = celic(p); for (let i = -1; i < 2; i++) for (let j = -1; j < 2; j++) for (let k = -1; k < 2; k++) for (const [x, y, z, w, s] of zasedeno.get(kljuc(a + i, b + j, c + k)) || []) if (s === sloj && (p.x - x) ** 2 + (p.y - y) ** 2 + (p.z - z) ** 2 < (r + w) ** 2) return false; return true; }
  function zasedi(p, r, sloj) { const k = kljuc(...celic(p)); if (!zasedeno.has(k)) zasedeno.set(k, []); zasedeno.get(k).push([p.x, p.y, p.z, r, sloj]); }
  // tok endoplazme v vodilni in kratki panožici: kar leži v osrednjem pasu, teče proti konici
  const TOK = ["vodilna", "kratka"].map((id) => {
    const P = not[id].P.map((p) => ({ p: v3(p[0], 0, p[2]), r: p[3] - EKTO })), S = [0];
    for (let i = 1; i < P.length; i++) S.push(S[i - 1] + P[i].p.distanceTo(P[i - 1].p));
    const L = S.at(-1) + P.at(-1).r * 0.8;
    const tocka = (s, out) => { let i = 1; while (i < P.length - 1 && S[i] < s) i++; const t = (s - S[i - 1]) / (S[i] - S[i - 1]), a = P[i - 1], b = P[i]; out.p.copy(b.p).sub(a.p); out.n.set(-out.p.z, 0, out.p.x).normalize(); out.p.multiplyScalar(t).add(a.p); out.r = a.r + (b.r - a.r) * Math.min(1, t); return out; };
    return { id, L, s0: id === "vodilna" ? 0.24 : 0.14, tocka };
  });
  const _t = { p: v3(0, 0, 0), n: v3(0, 0, 0), r: 0 };
  const vToku = (x, z, r = 0) => { for (const T of TOK) for (let s = T.s0; s < T.L; s += 0.02) { T.tocka(s, _t); if (Math.hypot(x - _t.p.x, z - _t.p.z) < 0.7 * _t.r + r) return true; } return false; };
  const vSk = (p) => { const i = p.x / H, k = p.z / H; return i > SK.od[0] - 1 && i < SK.do[0] + 1 && k > SK.od[2] - 1 && k < SK.do[2] + 1; };
  // naključno mesto: "rez" ob ploskvi prereza, "volumen" kjerkoli v celici (za prikaz cele celice)
  function mesto(r, kje) {
    for (let t = 0; t < 60; t++) {
      const p = v3(-0.95 + 1.9 * rnd(), 0, -0.7 + 1.4 * rnd());
      if (kje === "volumen") p.y = -0.12 + 0.5 * rnd();
      else if (rnd() < 0.2) { p.y = 0.01 + 0.2 * rnd(); p.z = ZC + r * 0.35 * (rnd() - 0.6); } else { if (p.z < ZC) continue; p.y = r * 0.35 * (rnd() - 0.6); }
      if (fNot(p.x, p.y, p.z) > -r - 0.002 || zunajOrg(p.x, p.y, p.z) < r + 0.002) continue;
      if (Math.hypot(p.x - KM0.x, p.y, p.z - KM0.z) < RKM + 0.034 + r || Math.hypot(p.x - KM1.x, p.y, p.z - KM1.z) < 0.05 + r) continue;
      if (kje === "rez" && (vSk(p) || (p.z > ZC + r && vToku(p.x, p.z, r)))) continue;
      if (kje === "volumen" && Math.hypot(p.x - C1.x, p.y, p.z - C1.z) < 0.09 + r) continue;
      if (!prosto(p, r, kje)) continue;
      zasedi(p, r, kje);
      return p;
    }
    return null;
  }
  // lizosomi ob mehurčkih, v katerih teče prebava
  const lizOb = []; [[0, 7], [1, 8], [2, 4]].forEach(([i, n]) => { for (let k = 0; k < n; k++) { const a = (k + 0.5 * rnd()) / n * TAU, { p, r } = PREB[i]; const x = v3(p.x + Math.cos(a) * (r + 0.0155), 0, p.z + Math.sin(a) * (r + 0.0155)); if (fNot(x.x, 0, x.z) < -0.016 && zunajOrg(x.x, 0, x.z) > 0.0135 && x.z > ZC + 0.014) { lizOb.push({ p: x, s: 0.95 }); zasedi(x, 0.014, "rez"); } } });
  const VRSTE = {}; // id → { rez, cel }: seznam primerkov za prerez in za celo celico
  function posadi(id, n, r, nC, velikost = () => 0.8 + 0.4 * rnd()) {
    const S = { rez: [], cel: [], r };
    for (const [kje, st, kam] of [["rez", n, S.rez], ["volumen", nC, S.cel]]) for (let i = 0; i < st; i++) { const s = velikost(), p = mesto(r * s, kje); if (p) kam.push({ p, r: nakljucnaRot(), s }); }
    return (VRSTE[id] = S);
  }
  const k2 = (n) => Math.round(n * (hi ? 1 : 0.5));
  posadi("golgi", k2(9), 0.024, k2(12), () => 1);
  posadi("lizosomi", k2(20), 0.014, k2(40));
  posadi("kapljice", k2(34), 0.013, k2(60));
  posadi("kristali", k2(120), 0.0125, k2(200));
  posadi("mitohondriji", k2(390), 0.013, k2(520));

  // geometrije organelov
  const mitGeo = () => preoblikuj(new THREE.CapsuleGeometry(0.0048, 0.0145, hi ? 3 : 1, hi ? 8 : 5), (v) => { v.x += 12 * v.y * v.y; });
  // prisekana bipiramida: oblika kristalov triureta
  const kristalGeo = (() => {
    const g = new THREE.LatheGeometry([[0, -0.0085], [0.0022, -0.0085], [0.0066, 0], [0.0022, 0.0085], [0, 0.0085]].map(([x, y]) => new THREE.Vector2(x, y)), 4), p = g.attributes.position, T = [];
    for (let i = 0; i < g.index.count; i += 3) { const t = [0, 1, 2].map((k) => v3(0, 0, 0).fromBufferAttribute(p, g.index.getX(i + k))); if (t[0].distanceTo(t[1]) > 1e-6 && t[1].distanceTo(t[2]) > 1e-6 && t[2].distanceTo(t[0]) > 1e-6) T.push(...t); }
    g.dispose();
    const o = new THREE.BufferGeometry().setFromPoints(T); o.computeVertexNormals(); return o;
  })();
  const golgiGeo = V.zdruzi([-1.5, -0.5, 0.5, 1.5].map((k) => preoblikuj(new THREE.SphereGeometry(1, q(14), q(8)), (v) => { const s = 0.019 - 0.0022 * Math.abs(k); v.set(v.x * s, v.y * 0.0019 + k * 0.0056 - 9 * (v.x * v.x + v.z * v.z) * s * s, v.z * s * 0.8); })));
  const matVrste = {
    mitohondriji: mat(B.mitohondrij, { roughness: 0.32, clearcoat: 0.8, emissive: new THREE.Color(B.mitohondrij).multiplyScalar(0.1) }),
    kristali: mat(0xf2fbff, { roughness: 0.08, clearcoat: 1, flatShading: true, emissive: new THREE.Color(0x9fd0ff).multiplyScalar(0.22) }),
    kapljice: mat(B.mascoba, { roughness: 0.15, clearcoat: 1 }), lizosomi: mat(B.lizosom, { roughness: 0.2, clearcoat: 1 }), golgi: mat(B.golgi, { roughness: 0.32, clearcoat: 0.8 }),
  };
  const krogla = (r, a = 14, b = 10) => new THREE.SphereGeometry(r, q(a), q(b));
  const GEO = { mitohondriji: mitGeo(), kristali: kristalGeo, kapljice: krogla(0.0125, 13, 9), lizosomi: krogla(0.0135, 13, 9), golgi: golgiGeo };
  // mitohondriji in kristali, ki tečejo z endoplazmo v panožici: s vzdolž osi, l prečno, isti pretok za vse na poti
  const TOVOR = { mitohondriji: [], kristali: [] }, tovori = []; // razmik velja tudi čez začetek poti, ko se tovor vrne na vhod
  TOK.forEach((T, ti) => { for (let i = 0; i < k2(ti ? 22 : 64); i++) for (let t = 0; t < 30; t++) { const s = T.s0 + rnd() * (T.L - T.s0), l = (rnd() * 2 - 1) * 0.55; T.tocka(s, _t); const p = _t.p.clone().addScaledVector(_t.n, l * _t.r); if (p.z < ZC + 0.02 || tovori.some((x) => { const d = Math.abs(x.s - s), D0 = T.L - T.s0; return x.T === T && Math.hypot(Math.min(d, D0 - d), (x.l - l) * _t.r) < 0.029; })) continue; const x = { T, s, l, r: nakljucnaRot() }; tovori.push(x); TOVOR[i % 4 ? "mitohondriji" : "kristali"].push(x); break; } });
  const mrezeVrst = {};
  // zadaj, kjer celica ni odrezana, se organeli vidijo skozi ektoplazmo tik pod površino endoplazme
  const POVRSJE = { mitohondriji: [], kristali: [], kapljice: [], lizosomi: [] };
  for (const [id, n] of [["panozice", 210], ["telo", 150]]) V.posej(endM[id], k2(n), (p) => p.y > -0.06 && p.z < ZC - 0.02 && fNot(p.x, p.y, p.z) > -0.004 && prosto(p, 0.0135, "vrh")).forEach(({ p, n }, i) => {
    if (!prosto(p, 0.0135, "vrh")) return;
    zasedi(p, 0.0135, "vrh");
    const vrsta = i % 12 === 0 ? "kapljice" : i % 12 === 6 ? "lizosomi" : i % 4 === 1 ? "kristali" : "mitohondriji", t = v3(rnd() - 0.5, rnd() - 0.5, rnd() - 0.5).cross(n).normalize();
    const kap = vrsta === "kapljice" || vrsta === "lizosomi", c = p.addScaledVector(n, kap ? -0.01 : -0.003);
    if (!kap) for (let g = 0; g < 6 && [-0.0125, 0.0125].some((d) => fNot(c.x + t.x * d, c.y + t.y * d, c.z + t.z * d) > -0.002); g++) c.addScaledVector(n, -0.001); // tudi konca paličice ostaneta v endoplazmi
    POVRSJE[vrsta].push({ p: c, r: new THREE.Quaternion().setFromUnitVectors(v3(0, 1, 0), t), s: 0.9 });
  });
  for (const id in VRSTE) {
    const S = VRSTE[id], tovor = TOVOR[id] || [], a = primerki(GEO[id], matVrste[id], [...S.rez, ...(POVRSJE[id] || []), ...tovor.map(() => ({ p: v3(0, 0, 0), s: 0 }))]), b = primerki(GEO[id], matVrste[id], S.cel);
    prerez.add(a); cela.add(b); mrezeVrst[id] = [a, b];
  }
  // lega v toku: pri vhodu zraste, v konici se tok razcepi na obe strani (vodnjak) in snov se ustavi v ektoplazmi
  function legaToka(T, s0, l, t, out) {
    const D0 = T.L - T.s0, s = T.s0 + (((s0 - T.s0 + t * 0.03) % D0) + D0) % D0, k = gladko(T.L - 0.13, T.L, s);
    T.tocka(s - k * 0.03, _t);
    out.p.copy(_t.p).addScaledVector(_t.n, _t.r * l * (1 + 0.2 * k));
    out.s = gladko(T.s0, T.s0 + 0.05, s) * (1 - gladko(T.L - 0.075, T.L - 0.02, s)) * (out.p.z > ZC + 0.012 ? 1 : 0);
    return out;
  }
  const _l = { p: v3(0, 0, 0), s: 1, r: null };
  function osveziTovor(t) {
    for (const id in TOVOR) { const m = mrezeVrst[id][0], od = VRSTE[id].rez.length + POVRSJE[id].length; TOVOR[id].forEach((x, i) => { legaToka(x.T, x.s, x.l, t, _l); _l.r = x.r; postavi(m, od + i, _l); }); m.instanceMatrix.needsUpdate = true; m.boundingSphere = null; }
  }
  osveziTovor(0);

  // ---------- zrnca (točke): na prerezu, na površini endoplazme pod steklom in v prostornini ----------
  const zrnR = [], zrnC = [];
  for (let i = 0; i < (hi ? 5200 : 1800); i++) { const p = v3(-0.95 + 1.9 * rnd(), 0.0015, ZC + (0.75 - ZC) * rnd()); if (rnd() < 0.12) { p.y = 0.2 * rnd(); p.z = ZC + 0.0015; } if (fNot(p.x, p.y, p.z) < -0.003 && zunajOrg(p.x, p.y, p.z) > 0.004 && !vSk(p)) zrnR.push(p); }
  for (const id of ["panozice", "telo", "zadek"]) V.posej(endM[id], k2(id === "telo" ? 900 : 700), (p) => p.y > -0.09 && p.y !== 0 && fNot(p.x, p.y, p.z) > -0.004).forEach(({ p, n }) => zrnR.push(p.addScaledVector(n, 0.0005)));
  for (let i = 0; i < (hi ? 16000 : 5000); i++) { const p = v3(-0.95 + 1.9 * rnd(), -0.12 + 0.45 * rnd(), -0.7 + 1.4 * rnd()); if (fNot(p.x, p.y, p.z) < -0.004 && zunajOrg(p.x, p.y, p.z) > 0.005) zrnC.push(p); }
  const zrnca = V.pike(zrnR, 0xc9b8ff, 0.0062, 0.6), zrncaC = V.pike(zrnC, 0xb7a4f5, 0.0056, 0.6);
  prerez.add(zrnca); cela.add(zrncaC);
  // zrnca v toku
  const zrnTok = []; for (let i = 0; i < k2(420); i++) { const T = TOK[i % 4 ? 0 : 1]; zrnTok.push({ T, s: T.s0 + rnd() * (T.L - T.s0), l: (rnd() * 2 - 1) * 0.6 }); }
  const tokPike = V.pike(zrnTok.map(() => [0, 0, 0]), 0xf0e6ff, 0.0075, 0.4);
  prerez.add(tokPike);
  function osveziZrnca(t) { const a = tokPike.geometry.attributes.position; zrnTok.forEach((x, i) => { legaToka(x.T, x.s, x.l, t, _l); a.setXYZ(i, _l.p.x, _l.s > 0.3 ? 0.005 : -0.01, _l.p.z); }); a.needsUpdate = true; }
  osveziZrnca(0); tokPike.geometry.computeBoundingSphere(); tokPike.frustumCulled = false;

  // organeli in zrnca v panožici s čašo: kjer pride prebavni mehurček, se umaknejo
  const UMIK = { mitohondriji: [], kristali: [] }, umikP = [];
  for (let i = 0; i < k2(64); i++) for (let t = 0; t < 20; t++) { const p = v3((SK.od[0] + rnd() * (SK.do[0] - SK.od[0])) * H, -0.001, (SK.od[2] + rnd() * (SK.do[2] - SK.od[2])) * H); if (fNot(p.x, 0, p.z) > -0.016 || zunajOrg(p.x, 0, p.z) < 0.016 || !prosto(p, 0.0135, "rez")) continue; zasedi(p, 0.0135, "rez"); UMIK[i % 5 ? "mitohondriji" : "kristali"].push({ p, r: nakljucnaRot() }); break; }
  for (let i = 0; i < k2(1500); i++) { const p = v3((SK.od[0] + rnd() * (SK.do[0] - SK.od[0])) * H, 0.0015, (SK.od[2] + rnd() * (SK.do[2] - SK.od[2])) * H); if (fNot(p.x, 0, p.z) < -0.003 && zunajOrg(p.x, 0, p.z) > 0.004) umikP.push(p); }
  const umikM = Object.entries(UMIK).map(([id, sez]) => { const m = primerki(GEO[id], matVrste[id], sez); mrezeVrst[id].push(m); prerez.add(m); return [m, sez]; });
  const umikPike = V.pike(umikP, 0xc9b8ff, 0.0062, 0.6); prerez.add(umikPike);
  function osveziUmik() {
    const R = cas.ri + MEM;
    for (const [m, sez] of umikM) { sez.forEach((x, i) => { _l.p.copy(x.p); _l.r = x.r; _l.s = gladko(R + 0.012, R + 0.02, dc(x.p.x, 0, x.p.z)); postavi(m, i, _l); }); m.instanceMatrix.needsUpdate = true; m.boundingSphere = null; }
    const a = umikPike.geometry.attributes.position; umikP.forEach((p, i) => a.setY(i, dc(p.x, 0, p.z) > R + 0.004 ? 0.0015 : -0.02)); a.needsUpdate = true;
  }

  // ---------- jedro: dvojna ovojnica, pod njo plast jedrc, v sredini kromatin ----------
  const hJ = hi ? 0.0075 : 0.012, obJ = () => { const a = [J.x - RJ, -TJ - 0.01, J.z - RJ].map((x) => Math.floor(x / hJ) - 1), b = [J.x + RJ, TJ + 0.01, J.z + RJ].map((x) => Math.ceil(x / hJ) + 1); return { od: a, do: b }; };
  const jS = izrezi(mrezaPloskve((x, y, z) => fJ(x, y, z) + 0.0004, hJ, obJ()), ZC), jMat = mat(B.jedro, { roughness: 0.4, clearcoat: 0.6 });
  const jedro = new THREE.Mesh(geometrija(jS.ostane[""]), jMat), jPokrov = new THREE.Mesh(geometrija(jS.pokrov[""]), jMat);
  skupno.add(jedro); cela.add(jPokrov);
  const DO = 0.0055, pasJ = { ovoj: [(w) => -(w[0] + DO), (w) => w[0]], plazma: [(w) => w[0] + DO] }, hR = hJ / 2;
  const dnoR = (x) => Math.floor(x / hR), jy = pasoviReza((x, z) => [fJ(x, 0, z) + 0.0004], hR, { od: [dnoR(J.x - RJ), dnoR(J.z - RJ)], do: [dnoR(J.x + RJ) + 2, dnoR(J.z + RJ) + 2] }, pasJ);
  const jOvoj = new THREE.Mesh(geometrija(izPasu(jy.ovoj, 1)), mat(B.ovojnica, { roughness: 0.4 }));
  const jPlazma = new THREE.Mesh(geometrija(izPasu(jy.plazma, 1)), mat(B.nukleoplazma, { roughness: 0.55 }));
  prerez.add(jOvoj, jPlazma);
  // jedrca: drobna, sploščena, v eni plasti tik pod ovojnico
  const jcSez = [], nJc = k2(44);
  for (let i = 0; i < nJc; i++) { const a = (i + 0.35 * rnd()) / nJc * TAU, R = RJ - 0.0145 - 0.0015 * rnd(); jcSez.push({ p: v3(J.x + Math.cos(a) * R, 0, J.z + Math.sin(a) * R), r: new THREE.Euler(0, -a, 0), s: (hi ? 0.8 : 1.3) + 0.2 * rnd() }); }
  const jedrca = primerki(krogla(0.006, 12, 8).scale(0.8, 0.8, 1), mat(B.jedrce, { roughness: 0.4, clearcoat: 0.6 }), jcSez);
  const kromK = [];
  for (let i = 0; i < (hi ? 40 : 18); i++) {
    const a = rnd() * TAU, r = Math.sqrt(rnd()) * (RJ - 0.032), c = v3(Math.cos(a) * r, 0, Math.sin(a) * r), P = [];
    for (let k = 0; k < 5; k++) { c.add(v3((rnd() - 0.5) * 0.024, 0, (rnd() - 0.5) * 0.024)); if (c.length() > RJ - 0.028) c.setLength(RJ - 0.028); P.push(c.clone().add(J).setY(0.0006 + 0.001 * rnd())); }
    kromK.push(new THREE.CatmullRomCurve3(P));
  }
  const kromatin = V.vlakna(kromK, 0.0017, B.kromatin, { sij: 0.2, seg: hi ? 16 : 7, rad: hi ? 5 : 3 });
  prerez.add(jedrca, kromatin);

  // ---------- krčljivi mehurček z mešički in plastjo mitohondrijev ----------
  const kmMat = V.steklo(mat(B.vakuola), { a: 0.4, rf: 3, k: 0.25, rob: "#b5f4ff", rk: 1.25, difuzno: 0.65, iri: 0.3 });
  const krcljivi = new THREE.Mesh(krogla(1, 44, 30), kmMat); krcljivi.renderOrder = 4; skupno.add(krcljivi);
  const obroc = (n, r) => Array.from({ length: n }, (_, i) => ({ a: (i + 0.6 * rnd()) / n * TAU, v: (rnd() - 0.4) * 0.005, s: 0.8 + 0.4 * rnd(), k: i % 2 ? 0 : r }));
  const OBM = obroc(hi ? 84 : 46, 0.0055), OBT = obroc(hi ? 30 : 24, 0);
  const mesicki = primerki(krogla(0.0034, 10, 7), mat(B.mesicki, { roughness: 0.15, clearcoat: 1 }), OBM.map(() => ({ p: v3(0, 0, 0) })));
  const mitObroc = primerki(GEO.mitohondriji, matVrste.mitohondriji, OBT.map(() => ({ p: v3(0, 0, 0) })));
  skupno.add(mesicki, mitObroc);
  // izločena voda: kapljice, ki ob krčenju stečejo skozi membrano
  const VODA = Array.from({ length: hi ? 16 : 10 }, () => ({ a: (rnd() - 0.5) * 1.1, v: (rnd() - 0.5) * 0.5, d: 0.05 + 0.11 * rnd(), s: 0.6 + 0.6 * rnd() }));
  const voda = primerki(krogla(0.0065, 10, 7), mat(B.mesicki, { roughness: 0.1, clearcoat: 1, transparent: true, opacity: 0.55 }), VODA.map(() => ({ p: v3(0, 0, 0) })));
  voda.visible = false; skupno.add(voda);
  const robMembrane = (() => { let z = KM0.z; while (fZun(KM0.x, 0, z) < 0) z += 0.001; return z; })(); // kjer mehurček pride do membrane
  let zadnjiR = -1;
  const UTRIP0 = 24 * 0.62; // na začetku je mehurček skoraj poln
  function utrip(t) { // počasi se polni, nato se hitro skrči in vodo iztisne skozi membrano (v resnici cikel traja nekaj minut)
    const f = (t / 24) % 1, sistola = f > 0.88, u = sistola ? gladko(0.88, 0.95, f) : 0, poln = 0.022 + (RKM - 0.022) * Math.pow(Math.min(1, f / 0.8), 0.6), r = sistola ? RKM + (0.016 - RKM) * u : Math.max(0.016, poln * gladko(-0.02, 0.05, f));
    kmStanje.r = r;
    kmStanje.p.copy(KM0); kmStanje.p.z = sistola ? Math.max(KM0.z, robMembrane - MEM - r - 0.001) : KM0.z + (robMembrane - MEM - 0.017 - KM0.z) * (1 - gladko(0, 0.12, f));
    kmStanje.p.z = Math.min(kmStanje.p.z, KM1.z);
    krcljivi.position.copy(kmStanje.p); krcljivi.scale.setScalar(r - 0.0006);
    const c = kmStanje.p, nob = r / RKM;
    const vEndo = (x) => gladko(0.004, -0.008, fNot(x.x, x.y, x.z) + 0.006);
    OBM.forEach((m, i) => { const R = r + 0.0045 + m.k; _l.p.set(c.x + Math.cos(m.a) * R, m.v, c.z + Math.sin(m.a) * R); _l.s = m.s * (0.55 + 0.45 * nob) * vEndo(_l.p); _l.r = null; postavi(mesicki, i, _l); });
    OBT.forEach((m, i) => { const R = r + 0.02; _l.p.set(c.x + Math.cos(m.a) * R, m.v, c.z + Math.sin(m.a) * R); _l.s = m.s * (0.35 + 0.5 * nob) * vEndo(_l.p); _l.r = new THREE.Euler(Math.PI / 2, 0, m.a, "XYZ"); postavi(mitObroc, i, _l); });
    mesicki.instanceMatrix.needsUpdate = mitObroc.instanceMatrix.needsUpdate = true; mesicki.boundingSphere = mitObroc.boundingSphere = null;
    voda.visible = f > 0.89;
    if (voda.visible) { const k = gladko(0.89, 1, f); VODA.forEach((m, i) => { _l.p.set(c.x + Math.sin(m.a) * m.d * k, m.v * m.d * k, robMembrane + 0.012 + Math.cos(m.a) * m.d * k); _l.s = m.s * (1 - gladko(0.7, 1, k)); _l.r = null; postavi(voda, i, _l); }); voda.instanceMatrix.needsUpdate = true; voda.boundingSphere = null; }
    if (Math.abs(r - zadnjiR) > 0.0012) { zadnjiR = r; osveziMehurcek(); }
  }

  // ---------- prebavni mehurčki z vsebino ----------
  const prebMat = V.steklo(mat(0xf0dfa0), { a: 0.16, rf: 3, k: 0.3, rob: "#ffe9a0", rk: 1.1, difuzno: 0.4, iri: 0.25 });
  const prebavni = primerki(krogla(1, 32, 22), prebMat, PREB.slice(0, 4).map((x) => ({ p: x.p, s: x.r - 0.0006 }))); prebavni.renderOrder = 4; skupno.add(prebavni);
  const prebC = primerki(krogla(1, 20, 14), prebMat, [{ p: PREB[4].p, s: PREB[4].r }]); prebC.renderOrder = 4; cela.add(prebC);
  // svež mehurček: migetalkar (hruškast, 38 µm, vrste migetalk), prebava se šele začenja
  const migG = pobarvaj(preoblikuj(new THREE.SphereGeometry(1, q(30), q(22)), (v) => { const t = v.y; const r = 0.045 * (1 - 0.22 * t) * (1 + 0.03 * Math.cos(9 * Math.atan2(v.z, v.x))); v.set(v.x * r, t * 0.074, v.z * r); }), (c, p) => c.set(0xd9c39a).lerp(new THREE.Color(0xa98a5c), 0.5 + 0.5 * sum(p.x * 90, p.y * 90, p.z * 90)));
  const migetalkar = new THREE.Group(), migTelo = new THREE.Mesh(migG, mat(0xffffff, { vertexColors: true, roughness: 0.5, clearcoat: 0.5 }));
  const mig = V.posej(migTelo, k2(210)), migetalke = primerki(new THREE.ConeGeometry(0.0011, 0.0095, 3).translate(0, 0.0045, 0), mat(0xf6e7b8, { roughness: 0.4 }), mig.map(({ p, n }) => ({ p, r: new THREE.Quaternion().setFromUnitVectors(v3(0, 1, 0), n) })));
  migetalkar.add(migTelo, migetalke); migetalkar.position.copy(PREB[0].p); migetalkar.rotation.set(1.35, 0.3, 0.75); skupno.add(migetalkar);
  // starejši mehurčki: alge, ki izgubljajo barvo, zgoščeni ostanki
  const hrSez = [], hrB = [];
  const vsebina = (i, n, r, barve) => { const { p, r: R } = PREB[i], T = []; for (let t = 0; t < 900 && T.length < n; t++) { const s = r * (0.8 + 0.4 * rnd()), d = v3(rnd() - 0.5, rnd() - 0.5, rnd() - 0.5).normalize().multiplyScalar((R - s - 0.003) * Math.cbrt(rnd())); if (T.some((x) => x.d.distanceTo(d) < (x.s + s) * 0.92)) continue; T.push({ d, s }); hrSez.push({ p: p.clone().add(d), r: nakljucnaRot(), s }); hrB.push(new THREE.Color(barve[T.length % barve.length])); } };
  vsebina(1, 5, 0.021, [0x6f9a35, 0x86882f, 0x5f8a2c]); vsebina(2, 12, 0.012, [0x7a5a2a, 0x8c6a2f, 0x61451f]); vsebina(3, 14, 0.0085, [0x3d2a18, 0x54391f]);
  const hrana = primerki(preoblikuj(krogla(1, 15, 11), (v) => v.multiplyScalar(1 + 0.16 * sum(v.x * 2 + 3, v.y * 2, v.z * 2))), mat(0xffffff, { roughness: 0.6, clearcoat: 0.25, sheen: 0 }), hrSez);
  hrana.material.userData.cv = true;
  hrB.forEach((c, i) => hrana.setColorAt(i, c)); skupno.add(hrana);
  // zadnjih NOVI lizosomov spremlja novi prebavni mehurček
  const NOVI = 6, lizosomiOb = primerki(GEO.lizosomi, matVrste.lizosomi, [...lizOb, ...Array.from({ length: NOVI }, () => ({ p: v3(0, 0, 0), s: 0 }))]); skupno.add(lizosomiOb);
  function lizosomiNovega() { // iz notranjosti pridejo do mehurčka in se zlijejo z njim
    const k = gladko(0.6, 0.86, cas.P), zlit = gladko(0.88, 0.97, cas.P);
    for (let i = 0; i < NOVI; i++) { const a = Math.atan2(-D.z, -D.x) + (i - (NOVI - 1) / 2) * 0.42, R = cas.ri + MEM + 0.0145 - 0.012 * zlit; _l.p.set(C1.x + Math.cos(a) * (R + 0.05 * (1 - k)), 0, C1.z + Math.sin(a) * (R + 0.05 * (1 - k))); _l.s = 0.9 * gladko(0.6, 0.68, cas.P) * (1 - zlit) * (fNot(_l.p.x, 0, _l.p.z) < -0.014 ? 1 : 0); _l.r = null; postavi(lizosomiOb, lizOb.length + i, _l); }
    lizosomiOb.instanceMatrix.needsUpdate = true; lizosomiOb.boundingSphere = null;
  }

  const _pega = v3(0.62, 0.55, 0.56);
  // ---------- plen: zelena alga z dvema bičkoma, čašastim kloroplastom in očesno pego ----------
  const alga = new THREE.Group(), algaMat = mat(0xffffff, { vertexColors: true, roughness: 0.4, clearcoat: 0.6 });
  const algaTelo = new THREE.Mesh(pobarvaj(krogla(1, 36, 26), (c, p) => { c.set(0x2f9e35).lerp(new THREE.Color(0x57c244), 0.5 + 0.5 * sum(p.x * 5, p.y * 5, p.z * 5)); if (p.y > 0.5 + 0.12 * sum(p.x * 3, p.z * 3, 1)) c.set(0xc9efa8); if (p.distanceTo(_pega) < 0.2) c.set(0xe2561c); }), algaMat);
  const bicki = V.vlakna([-1, 1].map((s) => new THREE.CatmullRomCurve3([v3(0.1 * s, 0.97, 0), v3(0.35 * s, 1.4, 0.1), v3(0.6 * s, 1.75, -0.1), v3(0.62 * s, 2.15, 0.05)])), 0.03, 0xd8f5b0, { seg: hi ? 24 : 10, rad: 5, sij: 0.2 });
  alga.add(algaTelo, bicki); alga.quaternion.setFromUnitVectors(v3(0, 1, 0), D); skupno.add(alga);
  const algaB = algaTelo.geometry.attributes.color.array.slice(), RJAVA = new THREE.Color(0x7a5a24).toArray(); let staro = 0;
  function porjavi(st) { // prebavljena alga porjavi (barve oglišč)
    if (st === staro) return;
    staro = st; const a = algaTelo.geometry.attributes.color;
    for (let i = 0; i < algaB.length; i++) a.array[i] = algaB[i] + (RJAVA[i % 3] - algaB[i]) * 0.85 * st;
    a.needsUpdate = true;
  }
  const prebavljenost = () => gladko(0.82, 1, cas.P);
  function osveziPlen() {
    alga.position.copy(cas.alga); alga.scale.setScalar(cas.ra);
    bicki.scale.setScalar(Math.max(1e-3, 1 - gladko(0.38, 0.5, cas.P))); bicki.visible = cas.P < 0.5; // bička med požiranjem odpadeta
    porjavi(prebavljenost());
    lizosomiNovega(); osveziUmik();
  }

  // ---------- podlaga: dno mlake z bakterijami, kremenastimi algami in nitasto algo ----------
  const YT = -YB - 0.004;
  const pod = (() => {
    const nr = hi ? 34 : 16, na = hi ? 120 : 60, pos = [], col = [], idx = [], c = new THREE.Color(), a0 = new THREE.Color(0x5b5a3c), b0 = new THREE.Color(0x2f3a2c);
    for (let i = 0; i <= nr; i++) for (let j = 0; j < na; j++) {
      const a = (j / na) * TAU, r = (i / nr) * 1.05, x = Math.cos(a) * r, z = Math.sin(a) * r, n = fbm(x * 5 + 2, 1, z * 5);
      pos.push(x, YT - 0.012 * (0.5 + 0.5 * n), z);
      const senca = 0.32 + 0.68 * gladko(-0.03, 0.12, fZun(x, YT + 0.02, z)); // senca pod amebo
      c.copy(b0).lerp(a0, 0.5 + 0.9 * n).multiplyScalar(senca);
      col.push(c.r, c.g, c.b, 0.96 * (1 - gladko(0.62 + 0.1 * sum(Math.cos(a) * 3, Math.sin(a) * 3, 2), 1.03, r)));
    }
    for (let i = 0; i < nr; i++) for (let j = 0; j < na; j++) { const a = i * na + j, b = i * na + (j + 1) % na; idx.push(a, b, a + na, b, b + na, a + na); }
    const g = new THREE.BufferGeometry(); g.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3)); g.setAttribute("color", new THREE.Float32BufferAttribute(col, 4)); g.setIndex(idx); g.computeVertexNormals();
    return new THREE.Mesh(g, mat(0xffffff, { vertexColors: true, transparent: true, depthWrite: false, roughness: 0.8, clearcoat: 0.15 }));
  })();
  pod.renderOrder = -1;
  const naDnu = (r) => { for (;;) { const a = rnd() * TAU, d = Math.sqrt(rnd()) * 0.93, p = v3(Math.cos(a) * d, YT + r, Math.sin(a) * d); if (fZun(p.x, p.y, p.z) > 0.03 && Math.hypot(p.x - C0.x, p.z - C0.z) > 0.2) return p; } };
  const bakterije = primerki(new THREE.CapsuleGeometry(0.0042, 0.011, hi ? 3 : 1, hi ? 8 : 5), mat(0xb9d38a, { roughness: 0.4, clearcoat: 0.7 }), Array.from({ length: hi ? 150 : 56 }, () => ({ p: naDnu(0.0035), r: new THREE.Euler(Math.PI / 2, 0, rnd() * TAU), s: 0.8 + 0.5 * rnd() })));
  // kremenaste alge: čolničaste, zlatorjave, 50 µm, s prečnimi progami in sredinsko režo
  const diaG = pobarvaj(preoblikuj(new THREE.SphereGeometry(1, q(26), q(30)), (v) => { const t = v.y; v.set(v.x * 0.02, t * 0.1, v.z * 0.014); }), (c, p) => { c.set(0xb8862e).multiplyScalar(0.75 + 0.35 * Math.cos(p.y * 520)); if (Math.abs(p.x) < 0.0022) c.set(0xf0dca0); });
  const diatomeje = primerki(diaG, mat(0xffffff, { vertexColors: true, roughness: 0.25, clearcoat: 1 }), [[-0.62, 0.42, 0.7], [0.66, -0.3, -0.5], [0.12, 0.74, 1.9], [-0.75, -0.42, 2.4]].map(([x, z, a], i) => ({ p: v3(x, YT + 0.0135, z), r: new THREE.Euler(-Math.PI / 2, 0, a), s: i % 2 ? 0.8 : 1 })));
  // nitasta alga: niz valjastih celic s kloroplasti
  const NIT = new THREE.CatmullRomCurve3([v3(-0.3, 0, -0.9), v3(0.02, 0, -0.86), v3(0.36, 0, -0.9), v3(0.62, 0, -0.76)]), nitSez = Array.from({ length: 13 }, (_, i) => { const u = (i + 0.5) / 13, t = NIT.getTangentAt(u); return { p: NIT.getPointAt(u).setY(YT + 0.027), r: new THREE.Quaternion().setFromUnitVectors(v3(0, 1, 0), t) }; });
  const nitasta = primerki(pobarvaj(new THREE.CapsuleGeometry(0.027, 0.036, q(5), q(16)), (c, p) => c.set(Math.abs(p.y) < 0.017 ? 0x3c9a3a : 0x9fd07a)), mat(0xffffff, { vertexColors: true, roughness: 0.4, clearcoat: 0.6 }), nitSez);
  skupno.add(pod, bakterije, diatomeje, nitasta);

  // ---------- smer toka: puščici v vodilni panožici, na konici se tok razcepi ----------
  const T0 = TOK[0], naTok = (s, l) => { T0.tocka(s, _t); return _t.p.clone().addScaledVector(_t.n, l * _t.r).setY(0.014); };
  const lokiT = [1, -0.8].map((l) => new THREE.CatmullRomCurve3([[0.3, 0.13], [0.42, 0.13], [0.54, 0.14], [0.6, 0.17], [0.655, 0.36], [0.65, 0.58], [0.6, 0.72], [0.53, 0.76]].map(([s, m]) => naTok(s, l * m))));
  const puscica = mat(0xffffff, { emissive: new THREE.Color(0x9ad8ff).multiplyScalar(0.5), transparent: true, opacity: 0.85, roughness: 0.4 });
  const tok = new THREE.Mesh(V.zdruzi(lokiT.flatMap((k) => { const a = k.getPoint(0.94), t = k.getTangent(0.94); return [new THREE.TubeGeometry(new THREE.CatmullRomCurve3(Array.from({ length: 24 }, (_, i) => k.getPoint(0.94 * i / 23))), q(48), 0.0042, q(8)), new THREE.ConeGeometry(0.0125, 0.032, q(16)).applyQuaternion(new THREE.Quaternion().setFromUnitVectors(v3(0, 1, 0), t)).translate(a.x + t.x * 0.01, a.y, a.z + t.z * 0.01)]; })), puscica);
  prerez.add(tok);

  utrip(UTRIP0); osveziPlen();

  // ---------- deli ----------
  const viden = (m) => { for (let o = m; o; o = o.parent) if (!o.visible) return false; return true; };
  // točka dela: najbližje vidno oglišče (ali primerek) želeni legi
  function najblizje(meshes, [x, y, z]) {
    let m = 1e9; const b = v3(0, 0, 0), a = v3(0, 0, 0), M4 = new THREE.Matrix4();
    for (const w of meshes) {
      if (!w.isMesh || !viden(w)) continue;
      const p = w.geometry.attributes.position, n = w.isInstancedMesh ? w.count : p.count;
      for (let i = 0; i < n; i++) {
        if (w.isInstancedMesh) { w.getMatrixAt(i, M4); if (Math.abs(M4.determinant()) < 1e-12) continue; a.setFromMatrixPosition(M4); } else a.fromBufferAttribute(p, i);
        const d = (a.x - x) ** 2 + (a.y - y) ** 2 + (a.z - z) ** 2;
        if (d < m) { m = d; b.copy(a); }
      }
    }
    return b.toArray();
  }
  // cilj: želena lega [x, y, z] (poišče se najbližje mesto na delu) ali funkcija, ki lego izračuna sproti
  function del(id, ime, opis, barva, meshes, cilj, o = {}) {
    meshes.forEach((m) => { m.userData.del = id; });
    const lege = {};
    deli.push({ id, ime, opis, barva, meshes, ...o, get tocka() { return (typeof cilj === "function" ? cilj() : (lege[cela.visible] ??= najblizje(meshes, cilj))).map((x) => Math.round(x * 1000) / 1000); } });
  }
  const NI_OVOJ = { ovoj: false }; // del leži ob drugih ali jih obdaja kot snov: ob izbiri vsebine se ne skrije
  del("membrana", "Celična membrana", "Tanka prožna ovojnica iz dvosloja maščob z beljakovinami in sluzasto prevleko. Ameba nima celične stene, zato lahko spreminja obliko. Na prerezu je membrana (rožnat rob) narisana močno odebeljena.", B.membranaRob,
    [membrana, memPokrov, casaMem, casaPokrov, rezM.mem, casaRob, kmRob], [0.15, 0.15, -0.12]);
  del("panozice", "Panožice", "Široki izrastki z zaobljeno konico. Z njimi se ameba plazi in obda hrano. Nastanejo, ko zrnata endoplazma steče v novo smer. Ena je v vodi prosta, druge se opirajo na podlago.", "#6a5ac8",
    [endM.panozice, pan2, endC.panozice, endP.panozice, panC2], [-0.42, 0.24, -0.45], NI_OVOJ);
  del("uroid", "Zadnji del (uroid)", "Nagubani zadek lezoče amebe. Tu se čvrsta zunanja plast krči in spet postane tekoča, zato citoplazma steče naprej.", "#8f7fe0",
    [zadek, zadPokrov, endM.zadek, endC.zadek, endP.zadek], [-0.78, 0.06, -0.07], NI_OVOJ);
  del("ektoplazma", "Ektoplazma", "Bistra, bolj čvrsta zunanja plast citoplazme tik pod membrano z gosto mrežo aktinskih vlaken. V njej ni organelov.", "#9fdcf2",
    [rezM.ekto, kmEkto, casaEkto], [0.33, 0, 0.215], NI_OVOJ);
  del("hialina-kapica", "Bistra kapica", "Na konici panožice, ki se izteguje, je ektoplazma najdebelejša in brez zrnc. Tu se tekoča endoplazma obrne k robu in se strdi v čvrsto ektoplazmo.", "#c4f0ff",
    [rezM.kapica], [0.87, 0, 0], NI_OVOJ);
  del("endoplazma", "Endoplazma", "Tekoča zrnata notranjost celice. V njej so jedro, mehurčki in drugi organeli, v lezoči amebi pa se pretaka v panožice.", "#8a72e0",
    [rezM.endo, endRez2, kmRez, endM.telo, km1, endC.telo, endP.telo, kmC, zrnca, umikPike, zrncaC], [0.24, 0, 0.02], NI_OVOJ);
  del("tok-endoplazme", "Tok endoplazme", "Endoplazma teče po sredini panožice naprej, na konici se razcepi na obe strani in se ob robu ustavi. Tako se panožica podaljšuje.", "#d6f0ff",
    [tok, tokPike], lokiT[0].getPoint(0.4).toArray(), NI_OVOJ);
  del("jedro", "Jedro", "Eno samo ploščato, na sredini vbočeno jedro premera okoli 40 µm z DNK in dvojno ovojnico upravlja celico. Pred delitvijo amebe se jedro podvoji: iz ene celice nastaneta dve.", B.jedro,
    [jedro, jPokrov, jOvoj, jPlazma, kromatin], () => (cela.visible ? [J.x + 0.05, TJ * 0.97, J.z] : [J.x, 0, J.z]));
  del("jedrca", "Jedrca", "Ameba ima v jedru veliko drobnih jedrc, razporejenih tik pod jedrno ovojnico. V njih nastajajo deli ribosomov.", B.jedrce, [jedrca], [J.x, 0, J.z + RJ]);
  del("krcljivi-mehurcek", "Krčljivi mehurček", "Krčljiva vakuola zbira vodo, ki z osmozo vdira v celico, in jo iztisne skozi membrano. Vodo dovajajo drobni mešički, energijo pa plast mitohondrijev okoli njih. Cikel je pospešen.", B.vakuola,
    [krcljivi, mesicki, voda], () => [kmStanje.p.x, kmStanje.r - 0.001, kmStanje.p.z]);
  del("prebavni-mehurcki", "Prebavni mehurčki", "Prebavne vakuole s pogoltnjeno hrano. V največji je migetalkar, v starejših so alge izgubile barvo in se zgostile. V mehurčku ob zadku so le še ostanki, ki jih ameba iztrebi.", "#ffe9a0",
    [prebavni, prebC, migTelo, migetalke, hrana], () => [PREB[0].p.x, PREB[0].r, PREB[0].p.z]);
  del("prehranjevalna-casa", "Prehranjevalna čaša", "Panožica se okoli plena razširi v čašo iz bistre ektoplazme. Ko se njen rob sklene, je plen ujet v mehurčku, obdanem z delom celične membrane. To je fagocitoza.", "#8fe0d8",
    [casaRez], () => najblizje([casaRez], [cas.c.x - D.z * cas.R, 0, cas.c.z + D.x * cas.R]), NI_OVOJ);
  del("alga", "Alga (plen)", "Enocelična zelena alga z bičkoma. Ameba jo zazna, obda s čašo, zapre v prebavni mehurček in prebavi.", B.kloroplast,
    [algaTelo, bicki], () => [cas.alga.x, cas.alga.y + cas.ra, cas.alga.z]);
  del("lizosomi", "Lizosomi", "Mehurčki s prebavnimi encimi. Zlijejo se s prebavnim mehurčkom, encimi pa v njem razgradijo hrano.", B.lizosom, [...mrezeVrst.lizosomi, lizosomiOb], [-0.27, 0, 0.23]);
  del("mitohondriji", "Mitohondriji", "Drobne paličice po vsej endoplazmi. S celičnim dihanjem pridobivajo energijo za gibanje, požiranje in črpanje vode. V resnici so dolgi okoli 1 µm, tu so povečani.", B.mitohondrij, [...mrezeVrst.mitohondriji, mitObroc], [0.2, 0, 0.13]);
  del("kristali", "Kristali", "Drobni prozorni kristali v lastnih mehurčkih. Sestavlja jih triuret, dušikova odpadna snov. Pod mikroskopom se močno bleščijo in so prepoznavni znak te amebe.", "#dff3ff", mrezeVrst.kristali, [0.0, 0, 0.17]);
  del("mascobne-kapljice", "Maščobne kapljice", "Zaloga energije, ki nastane po prebavljeni hrani.", B.mascoba, mrezeVrst.kapljice, [0.03, 0, 0.1]);
  del("golgi", "Golgijev aparat", "Kupčki sploščenih cistern. Teh je v amebi veliko; med drugim izdelujejo sluzasto prevleko membrane in pripravljajo lizosome.", B.golgi, mrezeVrst.golgi, [-0.1, 0, 0.17]);
  del("podlaga", "Podlaga", "Dno mlake z bakterijami, zlatorjavimi kremenastimi algami in nitasto zeleno algo. Ameba se nanjo pripne s panožicami in po njej leze nekaj µm na sekundo.", "#7d8a5a", [pod, bakterije, diatomeje, nitasta], [0.1, YT, 0.62], NI_OVOJ);

  // ob odprtju ne utripnejo: del je iz več mrež in bi zasvetila le ena (kvadrati okoli čaše in krčljivega mehurčka)
  for (const d of deli) if (["membrana", "panozice", "uroid", "ektoplazma", "endoplazma", "podlaga"].includes(d.id)) for (const m of d.meshes) m.userData.sij = 0;

  for (const m of [prebavni, krcljivi, rezM.kapica, casaRez]) m.userData.sij = 0.3;

  // ---------- nadzor in gibanje ----------
  const KONEC = 1, CAS = 9, DO_CASE = 0.36; // s: trajanje celega požiranja; privzeto stanje je na pol sklenjena čaša
  let tece = false, nova = false, mirovanje = 0, cakaP = 0, P = DO_CASE; // nova: po prebavi priplava nova alga in nastane nova čaša
  function nastaviP(x) { P = x; stanjeCase(P); osveziCaso(); osveziPlen(); drsnik.vrednost = Math.round(Math.min(1, P) * 100); }
  const drsnik = { tip: "drsnik", id: "potek", oznaka: "Potek požiranja (%)", min: 0, max: 100, korak: 1, vrednost: DO_CASE * 100, ob: (v) => { tece = nova = false; mirovanje = 0; nastaviP(Number(v) / 100); } };
  const prikaz = { tip: "izbira", id: "prikaz", oznaka: "Prikaz", moznosti: [["prerez", "Prerez"], ["cela", "Cela celica"]], vrednost: "prerez", ob: (v) => { prikaz.vrednost = v; cela.visible = v === "cela"; prerez.visible = !cela.visible; } };
  const nadzor = [
    { tip: "gumb", id: "pozri", oznaka: "Pogoltni hrano", ob: () => { mirovanje = 0; nova = false; if (!gib) { nastaviP(P >= 0.8 ? 0 : [0.36, 0.55, 0.8, 1].find((x) => x > P + 0.005)); return; } if (P >= 0.55) nastaviP(0); tece = true; } },
    drsnik,
    { tip: "izpis", id: "korak", oznaka: "Kaj se dogaja", vrednost: () => FAZE.findLast(([p]) => P >= p)[1] },
    prikaz,
  ];
  const zac = ctx.zacetek || {};
  if (Number.isFinite(Number(zac.potek)) && zac.potek != null) drsnik.ob(Math.min(100, Math.max(0, Number(zac.potek))));
  if (zac.prikaz === "cela") prikaz.ob("cela");

  const GLADKO = { tex: "zrna", rf: 260, k: 0.7, ton: 0 };
  V.poliraj(group, deli, {
    membrana: { tex: null, ton: 0.3 }, ektoplazma: { tex: null, ton: 0 }, "hialina-kapica": { tex: null, ton: 0 }, "prehranjevalna-casa": { tex: null, ton: 0 }, "tok-endoplazme": { tex: null, ton: 0 },
    panozice: GLADKO, uroid: GLADKO, endoplazma: { ...GLADKO, k: 0.55 }, jedro: { tex: "gube", rf: 90, k: 1, b: 0.2, ton: 0.4 }, jedrca: { tex: null },
    "krcljivi-mehurcek": { tex: null }, "prebavni-mehurcki": { tex: "zrna", rf: 160, k: 0.8 }, alga: { tex: "zrna", rf: 9, k: 0.6, ton: 0 },
    mitohondriji: { tex: null }, kristali: { tex: null, ton: 0, rough: 0.12 }, "mascobne-kapljice": { tex: null }, lizosomi: { tex: null }, golgi: { tex: null }, podlaga: { tex: "zrna", rf: 40, k: 1, ton: 0.4, cc: 0.35, rough: 0.55, sheen: 0 },
  });
  // odtenek iz učbenika se računa iz povprečja barv oglišč: vedno iz sveže alge, da ni odvisen od vrstnega reda drsnika in stikala
  porjavi(0);
  const ucbenik = V.barveUcbenika(deli, { panozice: "#e9c9a6", uroid: "#dcb48e", ektoplazma: "#f3ead8", "hialina-kapica": "#fff6e4", "prehranjevalna-casa": "#f3dcc0", endoplazma: "#e3c29a", "krcljivi-mehurcek": "#7ccdf0", "prebavni-mehurcki": "#e2b36c", alga: "#35a83a", kristali: "#ffffff", jedrca: "#2f1e80" }), preklopi = ucbenik.ob;
  porjavi(prebavljenost());
  ucbenik.ob = (v) => { porjavi(0); preklopi(v); porjavi(prebavljenost()); };
  nadzor.push(ucbenik);

  group.userData.preizkus = { fCel, fZun, fNot, fCit, zunajOrg, dc, fJ, J, RJ, TJ, PREB, kmStanje, utrip, UTRIP0, cas, nastaviP, C0, C1, D, RKM, ZC, robMembrane, VRSTE, mrezeVrst, TOK, osveziTovor, jcSez, OBM, OBT, bakterije, diatomeje, nitasta, YT, endM, membrana, rezM };
  return {
    group,
    oder: "celica",
    // na pokončnem odru (telefon) gleda bolj od zgoraj
    pogled: (o) => (o?.pokoncno ? [-0.3, 1, 0.55] : [0.06, 0.82, 0.86]),
    okvir: { sredisce: [0.03, 0, 0.02], polmer: 0.85 },
    get deli() { return deli.filter((d) => d.meshes.some(viden) && (d.id !== "prehranjevalna-casa" || casaRez.geometry.attributes.position?.count > 0) && (d.id !== "alga" || P < 1.1)); },
    nadzor,
    korak(t, dt = 0) {
      if (!gib) return false;
      utrip(UTRIP0 + t); osveziTovor(t); osveziZrnca(t);
      const d = Math.min(0.1, Math.max(0, dt));
      if (tece) {
        cakaP += d / CAS; // ploskev se računa znova šele po opaznem premiku
        if (cakaP >= 0.004) {
          const novi = P + cakaP; cakaP = 0;
          if (novi >= 1.15) nastaviP(0); // stari mehurček je prebavljen, priplava nova alga
          else if (nova && P < 0.5 && novi >= DO_CASE) { nastaviP(DO_CASE); tece = nova = false; }
          else if (!nova && novi >= 1) { nastaviP(1); tece = false; mirovanje = 5; }
          else nastaviP(novi);
        }
      } else if (mirovanje > 0 && (mirovanje -= d) <= 0) { mirovanje = 0; tece = nova = true; }
      return true;
    },
    dispose() {
      group.traverse((x) => { x.geometry?.dispose(); if (x.isInstancedMesh) x.dispose(); });
      odpad.forEach((m) => m.dispose());
    },
  };
}
