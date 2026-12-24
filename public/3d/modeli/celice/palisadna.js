// Palisadna celica v listu: prerezana stebričasta celica pod povrhnjico, ob njej prerezana in cele sosede, spodaj gobasto tkivo.
// Pogodba graditelja: docs/3d.md. THREE pride od kompleta; skupni videz celic iz public/3d/celice-videz.js, oblike iz
// palisadna-oblika.js. Vse mere v tej datoteki so v µm (1 enota modela = 60 µm), v enote jih pretvori mreza3/primerki.
//
// Viri mer: palisadne celice sončnih listov so ozki stebri, kloroplasti se v njih premikajo malo (Davis idr. 2011; Higa in Wada 2016);
// kloroplast 5–7 µm, mitohondrij 0,5–0,8 µm, peroksisom 0,6–1,2 µm (PMC167093); 80–120 kloroplastov na celico mezofila
// (Crumpton-Taylor idr. 2012), okoli 16 % prostornine celice (BioNumbers 104369); vakuola blizu 80 % (Winter idr. 1994);
// 40–60 gran na kloroplast s premerom 0,3–0,6 µm (Staehelin 2003); stena okoli 0,1–0,3 µm (tu 0,5 µm, da je vidna).
import { videzCelic, BARVE as B } from "../../celice-videz.js";
import { TAU, S_KAPA, nakljucno, gladko, oblikaCelice, ploskevMreze, obroci, odmakni, prekrivanja, prerezanKloroplast, povrhnjicnaCelica, izboklina, gibljivTonoplast, CELO } from "./palisadna-oblika.js";

export const info = {
  id: "celica-palisadna",
  naslov: "Palisadna celica",
  podrocje: "celice",
  predmet: "BIO",
  opis: "Stebričasta celica pod zgornjo povrhnjico lista, polna kloroplastov, kjer poteka največ fotosinteze. Košček lista je prerezan: srednja in leva celica kažeta notranjost, desna in zadnji sta celi, pod njimi so celice gobastega tkiva in zračni prostori. Velikosti celic in kloroplastov so v pravem razmerju; stena, membrana, kanalčki, ribosomi in molekule plinov so povečani, da so vidni.",
  poskusi: "Tapni kloroplast in opazuj, kje v celici ležijo kloroplasti. Nato preklopi svetlobo na »Šibka«: kateri se premaknejo?",
  merilo: { m: 120e-6, oznaka: "120 µm" },
};

const UM = 1 / 60, ZC = 8; // µm → enote; prizor je zamaknjen, da je v sredini okvira
const STENA = 0.5, MEM = 0.7, KLO = { A: 2.8, B: 2.3, C: 1.1, d: 2.2 }, MIT = { A: 0.95, B: 0.36, C: 0.36, d: 2.0 }, PER = { A: 0.5, B: 0.5, C: 0.5, d: 2.0 };
const JED = { A: 3.5, B: 3.3, C: 2.3, d: 3.35 }, TON = 1.1; // jedro; globina tonoplasta tam, kjer ni organelov
const YV = 38.5, YD = -27.5, RAZ = 19.5, REZ_CIT = -0.32; // vrh in dno palisadnih celic, razmik osi, ploskev citoplazme v rezu

export function zgradi(THREE, ctx = {}) {
  const hi = ctx.kakovost !== "nizka", gib = ctx.gibanje !== false, h = (a, b) => (hi ? a : b);
  const group = new THREE.Group(), deli = [], odpad = [], V = videzCelic(THREE, { hi, odpad }), rnd = nakljucno(4711);
  const v3 = (x = 0, y = 0, z = 0) => new THREE.Vector3(x, y, z), o = new THREE.Object3D(), M4 = new THREE.Matrix4(), _p = v3(), _q = v3();
  const vSvet = (p) => v3(p.x, p.y, p.z + ZC).multiplyScalar(UM);
  function mat(barva, ost = {}) {
    const m = new THREE.MeshPhysicalMaterial({ color: barva, roughness: 0.5, clearcoat: 0.4, clearcoatRoughness: 0.2, sheen: 0.35, sheenColor: new THREE.Color(barva).lerp(new THREE.Color(0xffffff), 0.4).multiplyScalar(0.7), sheenRoughness: 0.45, ...ost });
    odpad.push(m);
    return m;
  }
  // material, ki ga poliraj in »Barve kot v učbeniku« pustita pri miru (ozadja in jedra v sosednjem tkivu)
  const matStalen = (barva, ost) => { const m = mat(barva, ost); m.userData.rez = true; return m; };
  const matRez = (ost = {}) => { const m = mat(0xffffff, { vertexColors: true, roughness: 0.75, clearcoat: 0.06, sheen: 0, side: THREE.DoubleSide, ...ost }); m.userData.rez = true; return m; };
  const mreza3 = (g, m) => { const x = new THREE.Mesh(g.translate(0, 0, ZC).scale(UM, UM, UM), m); group.add(x); return x; };
  // primerki: [{ p, x, y, z (osi), s }] v µm; geometrija v lokalnih µm
  function primerki(g, m, sez) {
    const im = new THREE.InstancedMesh(g.scale(UM, UM, UM), m, Math.max(1, sez.length));
    im.count = sez.length; postavi(im, sez); group.add(im);
    return im;
  }
  function postavi(im, sez) {
    sez.forEach((a, i) => { M4.makeBasis(a.x, a.y, a.z).scale(_p.setScalar(a.s ?? 1)).setPosition(_q.set(a.p.x, a.p.y, a.p.z + ZC).multiplyScalar(UM)); im.setMatrixAt(i, M4); });
    im.instanceMatrix.needsUpdate = true; im.boundingSphere = null; im.boundingBox = null;
  }
  function del(id, ime, opis, barva, meshes, tocka, ost = {}) {
    meshes.forEach((m) => { m.userData.del = id; });
    deli.push({ id, ime, opis, barva, meshes, tocka: vSvet(tocka).toArray().map((x) => Math.round(x * 1000) / 1000), ...ost });
  }
  // Trak v ravnini reza med dvema zankama točk; plasti [[t0, t1, barva]] od A (0) do B (1). osvezi(A, B) ga premakne.
  function trak(A0, B0, plasti) {
    const T = [...new Set(plasti.flatMap(([a, b]) => [a, b]))].sort((a, b) => a - b), n = A0.length, pos = new Float32Array(T.length * n * 3), nor = [], col = [], idx = [];
    for (const t of T) { const c = plasti.find(([a, b]) => t >= a - 1e-6 && t <= b + 1e-6)[2]; for (let i = 0; i < n; i++) { nor.push(0, 0, 1); col.push(c.r, c.g, c.b); } }
    for (let j = 0; j < T.length - 1; j++) for (let i = 0; i < n - 1; i++) { const a = j * n + i, b = a + n; idx.push(a, a + 1, b, b, a + 1, b + 1); }
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.BufferAttribute(pos, 3)); g.setAttribute("normal", new THREE.Float32BufferAttribute(nor, 3)); g.setAttribute("color", new THREE.Float32BufferAttribute(col, 3)); g.setIndex(idx);
    g.userData.osvezi = (A, Bz, k = 1, dz = 0) => { T.forEach((t, j) => A.forEach((a, i) => { const b = Bz[i], m = (j * n + i) * 3; pos[m] = (a.x + (b.x - a.x) * t) * k; pos[m + 1] = (a.y + (b.y - a.y) * t) * k; pos[m + 2] = (a.z + (b.z - a.z) * t + dz) * k; })); g.attributes.position.needsUpdate = true; g.boundingSphere = null; };
    // isti premik po globinah a in b (µm pod steno) vzdolž zanke Z v ravnini z, brez novih predmetov
    g.userData.globini = (Z, a, b, z) => {
      for (let j = 0; j < T.length; j++) for (let i = 0; i < n; i++) { const k = Z[i], d = a[i] + (b[i] - a[i]) * T[j], m = (j * n + i) * 3; pos[m] = (k.p.x - k.n.x * d) * UM; pos[m + 1] = (k.p.y - k.n.y * d) * UM; pos[m + 2] = (z + ZC) * UM; }
      g.attributes.position.needsUpdate = true; g.boundingSphere = g.boundingBox = null;
    };
    g.userData.osvezi(A0, B0);
    return g;
  }
  const bela = new THREE.Color(0xffffff), C = (x) => new THREE.Color(x);
  const plStena = (b) => { const c = C(b); return [[0, 0.22, c.clone().multiplyScalar(0.62)], [0.3, 0.5, c.clone().lerp(bela, 0.12)], [0.58, 0.68, c.clone().multiplyScalar(0.86)], [0.76, 1, c.clone().lerp(bela, 0.22)]]; };
  const plDvosloj = (b) => { const c = C(b); return [[0, 0.24, c.clone().multiplyScalar(0.58)], [0.38, 0.62, c.clone().lerp(bela, 0.42)], [0.76, 1, c.clone().multiplyScalar(0.58)]]; };
  const zdruzi = (G) => (G.length === 1 ? G[0] : V.zdruzi(G));
  // združi geometrije z barvami oglišč
  function zdruziBarvne(G) {
    const out = new THREE.BufferGeometry(), idx = []; let off = 0;
    for (const k of ["position", "normal", "color"]) out.setAttribute(k, new THREE.Float32BufferAttribute(G.flatMap((g) => Array.from(g.attributes[k].array)), 3));
    for (const g of G) { for (const i of g.index.array) idx.push(i + off); off += g.attributes.position.count; g.dispose(); }
    out.setIndex(idx);
    return out;
  }

  // ---------- palisadne celice: srednja (0), leva in desna v isti vrsti, dve v vrsti za njimi ----------
  const HS = RAZ / 2 - 0.125, stik = (...k) => k.map((a) => [(a * Math.PI) / 180, HS]), zz = -RAZ * Math.sin(Math.PI / 3);
  const cel = (x, z, f, R, dotiki, dy = 0) => oblikaCelice(THREE, { x, z, y0: YD + dy, y1: YV, R, f, dotiki });
  const glavna = cel(0, 0, 0.6, 9.95, stik(0, 180, 240, 300, 60, 120));
  const leva = cel(-RAZ, 0, 2.9, 10, stik(0, 300, 60), 1.8), desna = cel(RAZ, 0, 4.4, 9.8, stik(180, 240, 120), 0.8);
  const zadnji = [cel(-RAZ / 2, zz, 1.7, 9.7, stik(0, 60, 120, 240, 300), 1.2), cel(RAZ / 2, zz, 5.6, 9.75, stik(180, 60, 120, 240, 300), -0.6)];
  const CELE = [desna, ...zadnji], vCelici = (p, m) => [glavna, leva, ...CELE].some((c) => c.znotraj(p, m));

  // ---------- razporeditev organelov ob steni srednje celice (zadnja polovica; sprednja je zrcalna) ----------
  const LEVO = Math.PI, DESNO = TAU, SJ = 0.4; // jedro ob levi steni, prerezano skozi sredino
  const BOK0 = S_KAPA + 0.012, BOK1 = 1 - BOK0; // pas stranskih sten (brez vrha in dna)
  const klo = (s, fi, ravnina) => ({ vrsta: "k", s, fi, ravnina, ...KLO, s0: BOK0, s1: BOK1 });
  const jedro0 = { vrsta: "j", s: SJ, fi: LEVO, ravnina: true, miruje: true, ...JED, s0: 0, s1: 1 };
  let mocna = [jedro0];
  for (let i = 0; i < 9; i++) mocna.push(klo(BOK0 + (BOK1 - BOK0) * (i + 0.5 * rnd()) / 8.6, DESNO, true));
  for (let i = 0; i < 9; i++) { const s = BOK0 + (BOK1 - BOK0) * (i + 0.5 * rnd()) / 8.6; if (Math.abs(s - SJ) > 0.05) mocna.push(klo(s, LEVO, true)); }
  for (let i = 0; i < 40; i++) mocna.push(klo(BOK0 + (BOK1 - BOK0) * ((i * 0.618034) % 1), LEVO + 0.35 + (Math.PI - 0.7) * ((i + 0.5) / 40), false));
  const izloci = (D) => { for (let k = 0; k < 4; k++) { const x = prekrivanja(THREE, glavna, D); if (!x.size) return D; D = D.filter((_, i) => !x.has(i)); odmakni(THREE, glavna, D, { krogov: 30 }); } return D; };
  odmakni(THREE, glavna, mocna, { krogov: 90 });
  mocna = izloci(mocna);
  // mitohondriji in peroksisomi v vrzelih med kloroplasti
  {
    const drobni = [], zasedeno = mocna.map((d) => [glavna.naGlobini(d.s, d.fi, 2, v3()), d.B]), nM = h(30, 18), nP = h(16, 9);
    for (let i = 0; i < nM + nP; i++) {
      const M = i < nM, r = M && i < 6; let naj = null, nd = -99;
      for (let k = 0; k < 60; k++) {
        const d = { vrsta: M ? "m" : "p", s: BOK0 + (BOK1 - BOK0) * rnd(), fi: r ? (i % 2 ? LEVO : DESNO) : LEVO + 0.15 + rnd() * (Math.PI - 0.3), ravnina: r, ...(M ? MIT : PER), s0: BOK0 - 0.03, s1: BOK1 + 0.03 };
        const p = glavna.naGlobini(d.s, d.fi, 2, _p); let m = 9;
        for (const [q, r1] of zasedeno) m = Math.min(m, p.distanceTo(q) - r1);
        const oc = m < d.B + 0.2 ? m - 9 : -m; if (oc > nd) { nd = oc; naj = d; } // tik ob kloroplastu, a ne v njem
      }
      drobni.push(naj); zasedeno.push([glavna.naGlobini(naj.s, naj.fi, 2, v3()), naj.B]);
    }
    mocna.push(...drobni);
    odmakni(THREE, glavna, mocna, { krogov: 90 });
    mocna = izloci(mocna);
    // mitohondrij v rezu ne sme stati na poti kloroplastom, ki v šibki svetlobi zdrsnejo mimo (levo po eden, desno po dva na konec)
    mocna = mocna.filter((d) => { if (d.vrsta !== "m" || !d.ravnina) return true; const R = mocna.filter((x) => x.vrsta === "k" && x.ravnina && x.fi === d.fi), nad = R.filter((x) => x.s < d.s).length; return Math.min(nad, R.length - nad) >= (d.fi === DESNO ? 2 : 1); });
  }
  // Šibka svetloba: del kloroplastov z bokov zdrsne na vrh in dno (periklinalni steni), kolikor jih je tam prostora.
  const sibka = mocna.map((d) => ({ ...d }));
  for (const vrh of [true, false]) {
    const od = (d) => (vrh ? d.s : 1 - d.s), naj = (f) => mocna.map((d, i) => [d, i]).filter(([d]) => d.vrsta === "k" && f(d)).sort((a, b) => od(a[0]) - od(b[0])).map(([, i]) => i);
    const L = naj((d) => d.ravnina && d.fi === LEVO), D = naj((d) => d.ravnina && d.fi === DESNO), Z = naj((d) => !d.ravnina).slice(0, 4).sort((a, b) => mocna[a].fi - mocna[b].fi);
    const daj = (i, s, fi) => Object.assign(sibka[i], { s: vrh ? s : 1 - s, fi, s0: vrh ? 0 : 1 - S_KAPA * 0.8, s1: vrh ? S_KAPA * 0.8 : 1 });
    daj(L[0], 0.075, LEVO); daj(D[0], 0, DESNO); daj(D[1], 0.075, DESNO);
    Z.forEach((i, k) => daj(i, 0.075, LEVO + (Math.PI * (k + 0.5)) / 4));
  }
  odmakni(THREE, glavna, sibka, { krogov: 120 });
  { // organeli, ki bi se le neznatno zamaknili, ostanejo na mestu: premikajo se samo tisti, ki se zares
    const odmik = (d, i) => { const k = glavna.okvir(d.s, d.fi); return Math.hypot((d.s - mocna[i].s) * k.ds, (d.fi - mocna[i].fi) * k.df); };
    sibka.forEach((d, i) => { if (odmik(d, i) < 0.25) Object.assign(d, { s: mocna[i].s, fi: mocna[i].fi, miruje: true }); });
    odmakni(THREE, glavna, sibka, { krogov: 60 });
  }
  const stanje = mocna.map((d) => ({ ...d })), GIB = stanje.map((d, i) => Math.abs(d.s - sibka[i].s) + Math.abs(d.fi - sibka[i].fi) > 1e-9);
  // Organel, ki stoji ob poti prerezanega kloroplasta (ta drsi le po ravnini reza), se mu med prehodom umakne in se vrne.
  stanje.forEach((d, i) => { if (!GIB[i] && !d.ravnina) GIB[i] = stanje.some((x, j) => x.ravnina && sibka[j].s !== mocna[j].s && d.s > Math.min(mocna[j].s, sibka[j].s) && d.s < Math.max(mocna[j].s, sibka[j].s) && Math.abs(x.fi - d.fi) * glavna.okvir(d.s, d.fi).df < d.B + x.B); });
  // Vmesne lege: med potjo okoli vogala se kloroplasti izognejo drug drugemu in mirujočim organelom.
  const ODSEKOV = 8, POT = [mocna];
  for (let q = 1; q < ODSEKOV; q++) { // vsak odsek nadaljuje iz prejšnjega (že razmaknjenega) proti končni legi
    const p = POT[q - 1], t = 1 / (ODSEKOV - q + 1), D = p.map((d, i) => ({ ...d, s: d.s + (sibka[i].s - d.s) * t, fi: d.fi + (sibka[i].fi - d.fi) * t, s0: 0, s1: 1, miruje: !GIB[i] }));
    odmakni(THREE, glavna, D, { krogov: 60 }); POT.push(D);
  }
  POT.push(sibka);
  let cilj = 0, delez = 0, cela = false;
  // Lega delca na steni celice c; zrcali: sprednja polovica (−z), presukaj: razporeditev, zrcaljena levo–desno.
  function lega(c, d, { zrcali = false, presukaj = false } = {}) {
    let fi = presukaj ? 3 * Math.PI - d.fi : d.fi; if (zrcali) fi = -fi;
    const k = c.okvir(d.s, fi), y = k.n, x = k.t, z = v3().crossVectors(x, y);
    return { p: k.p.addScaledVector(y, -d.d), x, y, z, s: d.vel || 1 };
  }
  // v ravnini reza kaže lokalna os z proti gledalcu
  const legaReza = (c, d, m = {}) => { const a = lega(c, d, m); a.p.z = c.z; a.y.z = 0; a.y.normalize(); a.x.set(a.y.y, -a.y.x, 0); a.z.set(0, 0, 1); return a; };

  // ---------- stene ----------
  const NS = h(72, 30), NF = h(40, 14), polna = (c) => c.mreza(h(56, 20), h(40, 14)); // cel krog
  const steklo = (barva, rob, a) => V.steklo(mat(barva), { a, rob, rk: 0.95, re: 2.2, k: 0.3, rf: 30 });
  const zelenoSteklo = steklo("#9fce5a", "#a9e05a", 0.12);
  const MG = glavna.mreza(NS, NF, LEVO, DESNO), ML = leva.mreza(NS, NF, LEVO, DESNO), MGs = glavna.mreza(NS, NF, 0, Math.PI), MLs = leva.mreza(NS, NF, 0, Math.PI), MC = CELE.map(polna);
  const stena = mreza3(ploskevMreze(THREE, MG, () => 0), zelenoSteklo), stenaPokrov = mreza3(ploskevMreze(THREE, MGs, () => 0), zelenoSteklo);
  // zanka reza: od vrha po desni steni do dna in po levi nazaj
  const NZ = h(150, 40), zanka = (c, gosto = []) => { const Z = [], L = [...Array(NZ).keys()].map((i) => i / NZ).concat(gosto).sort((a, b) => b - a); for (let i = 0; i <= NZ; i++) Z.push([i / NZ, DESNO]); for (const s of L) Z.push([s, LEVO]); return Z.map(([s, fi]) => { const k = c.okvir(s, fi); k.n.z = 0; k.n.normalize(); return { s, fi, p: k.p.setZ(c.z), n: k.n }; }); };
  const DSJ = JED.A / glavna.okvir(SJ, LEVO).ds, ZG = zanka(glavna, [-1, -0.98, -0.93, -0.84, 0.84, 0.93, 0.98, 1].map((u) => SJ + u * DSJ)), ZL = zanka(leva), na = (Z, d, z = 0) => Z.map((k, i) => v3(k.p.x - k.n.x * (typeof d === "function" ? d(k, i) : d), k.p.y - k.n.y * (typeof d === "function" ? d(k, i) : d), z));
  const rezMat = matRez();
  const stenaRez = mreza3(trak(na(ZG, 0), na(ZG, STENA), plStena(B.stena)), rezMat);
  const membrana = mreza3(trak(na(ZG, STENA), na(ZG, MEM), plDvosloj(B.dvosloj)), matRez());

  // ---------- citoplazma in vakuola srednje celice ----------
  // Globina tonoplasta: tik nad kloroplasti in drugimi organeli se izboči v vakuolo, med njimi je plast citoplazme tanka.
  const REZERVA = h(0.18, 0.44), izbocine = (D, c = glavna) => D.map((d) => { const k = c.okvir(d.s, d.fi); return { d, k, P: k.p.clone().addScaledVector(k.n, -d.d) }; });
  function globinaTon(p, n, I, g = TON) {
    for (let i = 0; i < I.length; i++) g = izboklina(I[i], p.x, p.y, p.z, n.x, n.y, n.z, g, TON, REZERVA);
    return g;
  }
  // Ozka vrzel med jedrom in sosednjim organelom v rezu: citoplazma jo zapolni, tonoplast se čeznjo napne (brez ostre zareze).
  const noviOkvir = () => ({ p: v3(), t: v3(), b: v3(), n: v3() }), nova = (d) => ({ d, k: noviOkvir(), P: v3() });
  const osveziIzb = (x, c = glavna) => { c.okvir(x.d.s, x.d.fi, x.k); x.P.copy(x.k.p).addScaledVector(x.k.n, -x.d.d); return x; };
  const MOST = [-1, 1].map(() => nova({ vrsta: "most", s: 0, fi: LEVO, A: 1, B: 2.4, C: 0, d: 0 })), dsJ = glavna.okvir(SJ, LEVO).ds;
  function mostova() { // vrne število potrebnih; prvi so v MOST
    let n = 0;
    for (let sm = -1; sm <= 1; sm += 2) {
      let s = null; for (let i = 0; i < stanje.length; i++) { const d = stanje[i]; if (d.ravnina && d.fi === LEVO && d.vrsta !== "j" && (d.s - SJ) * sm > 0 && (!s || (d.s - s.s) * sm < 0)) s = d; }
      if (!s) continue;
      const a = SJ * dsJ + sm * JED.A, b = s.s * dsJ - sm * s.A, vrzel = (b - a) * sm, k = 1 - gladko(4, 7, vrzel); if (k <= 0) continue;
      const vrh = s.d + s.C * 0.8, x = MOST[n++], m = x.d; m.s = (a + b) / 2 / dsJ; m.A = Math.max(0, vrzel) / 2 + 1.3; m.C = k * vrh * 0.45; m.d = TON + (vrh * 0.55 - TON) * k;
      osveziIzb(x);
    }
    return n;
  }
  // Ozadje za kloroplasti gledamo skozi vakuolo, zato je turkizno kot v levi celici; vijolična citoplazma je vidna v rezu.
  const citMat = matStalen(C(B.vakuola).multiplyScalar(0.55), { roughness: 0.55, clearcoat: 0.25, emissive: C(B.vakuola).multiplyScalar(0.05) });
  const citoplazma = mreza3(ploskevMreze(THREE, MG, () => MEM + 0.01, true), citMat);
  const MT = glavna.mreza(h(144, 60), h(64, 26), LEVO, DESNO);
  const vakMat = mat(C(B.vakuola).multiplyScalar(0.6), { roughness: 0.3, clearcoat: 0.5, clearcoatRoughness: 0.1, sheen: 0, transparent: true, opacity: 0.16, depthWrite: false });
  vakMat.userData.skozi = true; // tap skozi vakuolo doseže kloroplast za njo
  const gVak = ploskevMreze(THREE, MT, () => TON, true), vakuola = mreza3(gVak, vakMat); vakuola.renderOrder = 2; vakuola.userData.sij = 0; // brez uvodnega sija: prekril bi kloroplaste za vakuolo
  // v rezu: citoplazma je 0,3 µm pod robom stene in tonoplasta; na mestu jedra ima odprtino
  const jedroG = (k, sg, ton) => { if (k.fi !== LEVO) return 1; const u = Math.abs(k.s - SJ) / DSJ; return u < 1 ? JED.d + sg * JED.C * Math.sqrt(1 - u * u) : Math.min(ton - 0.1, JED.d - (JED.d - 1) * gladko(1, 1.4, u)); };
  // Globine tonoplasta v zanki reza: mirujoči organeli enkrat (osnova), premikajoči se in mostova ob vsakem koraku.
  const gibljive = [], vRavnini = []; // izbokline organelov, ki se premikajo: vse in le tiste v ravnini reza
  stanje.forEach((d, i) => { if (GIB[i]) { const x = nova(d); gibljive.push(x); if (d.ravnina) vRavnini.push(x); } });
  const zrcalne = gibljive.filter((x) => !x.d.ravnina).map((x) => ({ izvor: x.d, ...nova({ ...x.d }) })), AKT = []; // sprednja polovica ob rezu
  const GT0 = Float64Array.from(ZG, ((I) => (k) => globinaTon(k.p, k.n, I))(izbocine(stanje.filter((d, i) => d.ravnina && !GIB[i])))), GT = new Float64Array(ZG.length), GT1 = new Float64Array(ZG.length), GJ = new Float64Array(ZG.length);
  function osveziRez(m) {
    for (let i = 0; i < ZG.length; i++) {
      const { p, n } = ZG[i]; let g = globinaTon(p, n, vRavnini, GT0[i]);
      for (let k = 0; k < m; k++) g = izboklina(MOST[k], p.x, p.y, p.z, n.x, n.y, n.z, g, TON, REZERVA);
      GT[i] = g; GT1[i] = g + DTON; GJ[i] = jedroG(ZG[i], 1, g);
    }
  }
  const DTON = 0.2;
  for (const x of gibljive) osveziIzb(x);
  osveziRez(mostova());
  const bCit = C("#6a55bd"), citPl = [[0, 0.45, bCit.clone().multiplyScalar(0.92)], [0.55, 1, bCit]], tonPl = [[0, 0.3, C("#1c93ac")], [0.45, 0.75, C("#8ff0ff")], [0.85, 1, C("#1c93ac")]];
  const gCitA = trak(na(ZG, MEM, REZ_CIT), na(ZG, (k, i) => jedroG(k, -1, GT[i]), REZ_CIT), citPl), gCitB = trak(na(ZG, (k, i) => jedroG(k, 1, GT[i]), REZ_CIT), na(ZG, (k, i) => GT[i], REZ_CIT), citPl), gTon = trak(na(ZG, (k, i) => GT[i]), na(ZG, (k, i) => GT[i] + DTON), tonPl);
  const citRezA = mreza3(gCitA, matRez()), citRezB = mreza3(gCitB, citRezA.material), tonoplast = mreza3(gTon, matRez({ roughness: 0.25, clearcoat: 0.8 }));
  const tonop = gibljivTonoplast(MT, gVak, { TON, REZERVA, UM, ZC }), globine = tonop.globine, obRezu = (d) => !d.ravnina && Math.abs(Math.sin(d.fi)) < 0.6;
  { const M = stanje.filter((_, i) => !GIB[i]); tonop.osnova(izbocine([...M, ...M.filter(obRezu).map((d) => ({ ...d, fi: -d.fi }))])); }
  function osveziTonoplast() {
    let n = 0; const m = mostova();
    for (let i = 0; i < gibljive.length; i++) AKT[n++] = osveziIzb(gibljive[i]);
    for (let i = 0; i < m; i++) AKT[n++] = MOST[i];
    for (let i = 0; i < zrcalne.length; i++) { const x = zrcalne[i]; if (obRezu(x.izvor)) { x.d.s = x.izvor.s; x.d.fi = -x.izvor.fi; AKT[n++] = osveziIzb(x); } }
    tonop.osvezi(AKT, n);
    osveziRez(m);
    gCitB.userData.globini(ZG, GJ, GT, REZ_CIT); gTon.userData.globini(ZG, GT, GT1, 0);
  }
  osveziTonoplast();

  // ---------- kloroplasti ----------
  const celKloroplast = (n, preprost = false) => { const g = hi ? new THREE.IcosahedronGeometry(1, n) : new THREE.SphereGeometry(1, preprost ? 10 : 14, preprost ? 2 : 4); g.deleteAttribute("uv"); return g.scale(KLO.A, KLO.C, KLO.B); };
  const kloMat = mat(B.kloroplast, { roughness: 0.34, clearcoat: 0.8, clearcoatRoughness: 0.12 });
  const izbor = (f) => stanje.filter((d) => d.vrsta === "k" && f(d));
  stanje.forEach((d, i) => { d.vel = mocna[i].vel = sibka[i].vel = d.vrsta === "k" ? 0.93 + 0.07 * rnd() : d.vrsta === "j" ? 1 : 0.85 + 0.15 * rnd(); });
  const zadajL = () => izbor((d) => !d.ravnina).map((d) => lega(glavna, d));
  const spredajL = () => [...izbor((d) => !d.ravnina).map((d) => lega(glavna, d, { zrcali: true })), ...izbor((d) => d.ravnina).map((d) => legaReza(glavna, d))];
  const kloroplasti = primerki(celKloroplast(4), kloMat, zadajL()), kloSpredaj = primerki(celKloroplast(4), kloMat, spredajL());
  const RB = { kloroplast: "#2f9a35", ovoj: "#155a20", stroma: "#a9dd72", grana: "#16702a", skrob: "#fbf6e2" };
  const rezi = [71, 239].map((seme) => prerezanKloroplast(THREE, { ...KLO, seme, hi, barve: RB })), kloRezMat = matRez({ side: THREE.FrontSide, roughness: 0.42, clearcoat: 0.6 }), granaMat = matRez({ side: THREE.FrontSide }), skrobMat = matRez({ side: THREE.FrontSide, roughness: 0.35, clearcoat: 0.7 });
  const lepiRezi = rezi.map((r) => zdruziBarvne([r.telo.clone(), r.grana.clone(), r.skrob.clone()])); // za levo celico v enem kosu
  const vRezu = (v) => izbor((d) => d.ravnina).filter((_, i) => i % 2 === v).map((d) => legaReza(glavna, d));
  const kloRez = rezi.map((r, v) => ["telo", "grana", "skrob"].map((k, i) => primerki(r[k], [kloRezMat, granaMat, skrobMat][i], vRezu(v))));

  // ---------- mitohondriji (v rezu s kristami) in peroksisomi ----------
  const mitCel = new THREE.CapsuleGeometry(MIT.B, 2 * (MIT.A - MIT.B), h(4, 2), h(10, 6)).rotateZ(Math.PI / 2); mitCel.deleteAttribute("uv");
  const mitMat = mat(B.mitohondrij, { roughness: 0.36, clearcoat: 0.8 }), vrste = (v, r) => stanje.filter((d) => d.vrsta === v && !!d.ravnina === r);
  const mitohondriji = primerki(mitCel, mitMat, vrste("m", false).map((d) => lega(glavna, d))), mitRezG = (() => {
    const pol = new THREE.CapsuleGeometry(MIT.B, 2 * (MIT.A - MIT.B), h(4, 2), h(14, 8)).rotateZ(Math.PI / 2), p = pol.attributes.position; pol.deleteAttribute("uv");
    for (let i = 0; i < p.count; i++) if (p.getZ(i) > -0.12) p.setZ(i, -0.12); // spodnja polovica, prerez je poglobljen
    pol.computeVertexNormals();
    const oval = (d, z, b) => { const s = new THREE.Shape(), a = MIT.A - MIT.B, r = MIT.B - d; s.absarc(a, 0, r, -Math.PI / 2, Math.PI / 2, false); s.absarc(-a, 0, r, Math.PI / 2, 1.5 * Math.PI, false); return [s, z, b]; };
    const kos = [pol], bar = [B.mitohondrij], [zun] = oval(0, 0), [zno] = oval(0.075, 0); zun.holes.push(zno);
    const rob = new THREE.ExtrudeGeometry(zun, { depth: 0.12, bevelEnabled: false, curveSegments: h(7, 4) }).translate(0, 0, -0.12), dno = new THREE.ShapeGeometry(oval(0.07, 0)[0], h(7, 4)).translate(0, 0, -0.1);
    kos.push(rob, dno); bar.push("#c2741a", "#8a4312");
    for (let i = 0; i < 6; i++) { const x = -0.68 + i * 0.27, r = 0.255 * Math.min(1, Math.sqrt(Math.max(0, 1 - Math.max(0, (Math.abs(x) - 0.59) / 0.285) ** 2))); kos.push(new THREE.BoxGeometry(0.075, r * 1.5, 0.1).translate(x, (i % 2 ? 1 : -1) * r * 0.25, -0.05)); bar.push(B.krista); }
    return V.zdruzi(kos.map((g) => { g.deleteAttribute("uv"); return g; }), bar);
  })();
  const mitRez = primerki(mitRezG, matRez({ side: THREE.FrontSide }), vrste("m", true).map((d) => legaReza(glavna, d)));
  const peroksisomi = primerki(new THREE.IcosahedronGeometry(PER.A, h(3, 1)), mat(B.peroksisom, { roughness: 0.4, clearcoat: 0.6 }), vrste("p", false).map((d) => lega(glavna, d)));
  const spredajDrobno = (v) => stanje.filter((d) => d.vrsta === v).map((d) => (d.ravnina ? legaReza(glavna, d) : lega(glavna, d, { zrcali: true })));
  const mitSpredaj = primerki(mitCel.clone().scale(1 / UM, 1 / UM, 1 / UM), mitMat, spredajDrobno("m")), perSpredaj = primerki(new THREE.IcosahedronGeometry(PER.A, h(2, 1)), peroksisomi.material, spredajDrobno("p"));

  // ---------- jedro, prerezano z isto ravnino ----------
  const LJ = legaReza(glavna, jedro0), jT = (g) => mreza3(g.applyMatrix4(new THREE.Matrix4().makeBasis(LJ.x, LJ.y, LJ.z).setPosition(LJ.p)), null);
  const polJ = (k, spredaj, noter) => { const g = new THREE.SphereGeometry(1, h(36, 18), h(24, 12), spredaj ? 0 : Math.PI, Math.PI); g.deleteAttribute("uv"); g.scale(JED.A * k, JED.C * k, JED.B * k); if (noter) { const x = g.index.array; for (let i = 0; i < x.length; i += 3) [x[i], x[i + 1]] = [x[i + 1], x[i]]; } g.computeVertexNormals(); return g; };
  const KN = 0.9, krogJ = (k) => { const T = [], n = h(72, 40); for (let i = 0; i <= n; i++) { const a = -(i / n) * TAU; T.push(v3(JED.A * k * Math.cos(a), JED.C * k * Math.sin(a), 0)); } return T; };
  const jMat = mat(B.jedro, { roughness: 0.32, clearcoat: 0.6 }), jZun = jT(polJ(1, false)), jSpredaj = jT(polJ(1, true)), jNotri = jT(polJ(KN, false, true));
  jZun.material = jSpredaj.material = jMat; jNotri.material = mat(B.nukleoplazma, { roughness: 0.6, clearcoat: 0.3 });
  const bO = C(B.ovojnica), jRobG = trak(krogJ(1), krogJ(KN), [[0, 0.3, bO.clone().multiplyScalar(0.6)], [0.38, 0.6, C(B.nukleoplazma).lerp(bela, 0.4)], [0.7, 1, bO.clone().multiplyScalar(0.6)]]);
  { // pore: na prerezu ovojnice svetle prekinitve
    const c = jRobG.attributes.color, n = h(73, 41), sv = C("#efe2ff"); for (let k = 0; k < c.count; k++) if ((k % n) % h(9, 8) === 4) c.setXYZ(k, sv.r, sv.g, sv.b);
  }
  const jRob = jT(jRobG); jRob.material = matRez();
  const pore = [], por = v3();
  for (let i = 0; i < h(70, 26); i++) { const a = i * 2.39996, y = 1 - (2 * (i + 0.5)) / h(70, 26), r = Math.sqrt(1 - y * y); por.set(r * Math.cos(a), y, r * Math.sin(a)); if (por.z < -0.18) { const n = v3(por.x / JED.A, por.y / JED.C, por.z / JED.B).normalize(); pore.push(v3(por.x * JED.A, por.y * JED.C, por.z * JED.B).addScaledVector(n, 0.01)); } }
  const poreM = jT(V.zdruzi(pore.map((p) => { const g = new THREE.TorusGeometry(0.16, 0.055, h(5, 3), h(10, 6)), n = v3(p.x / JED.A ** 2, p.y / JED.C ** 2, p.z / JED.B ** 2).normalize(); g.applyQuaternion(new THREE.Quaternion().setFromUnitVectors(v3(0, 0, 1), n)).translate(p.x, p.y, p.z); return g; })));
  poreM.material = mat(B.ovojnica, { roughness: 0.4 });
  const jedrce = jT(new THREE.IcosahedronGeometry(0.85, h(5, 2)).translate(0.75, 0.15, -0.75)); jedrce.geometry.deleteAttribute("uv"); jedrce.material = mat(B.jedrce, { roughness: 0.55 });
  const krK = []; // kromatin: zvite niti v nukleoplazmi, le za ravnino reza in zunaj jedrca
  for (let i = 0; i < h(16, 8); i++) {
    const T = [], c = v3((rnd() - 0.5) * 4.6, (rnd() - 0.5) * 2.6, -0.3 - rnd() * 2);
    for (let k = 0; k < 6; k++) {
      c.add(v3((rnd() - 0.5) * 1.5, (rnd() - 0.5) * 1.1, (rnd() - 0.5) * 1)); const p = c.clone(); p.z = Math.min(-0.2, p.z);
      const l = Math.hypot(p.x / JED.A, p.y / JED.C, p.z / JED.B); if (l > 0.78) p.multiplyScalar(0.78 / l); if (p.z > -0.2) p.z = -0.2;
      const j = _q.set(0.75, 0.15, -0.75), l2 = p.distanceTo(j); if (l2 < 1.15) p.sub(j).setLength(1.15).add(j).setZ(Math.min(-0.2, p.z)); T.push(p);
    }
    krK.push(new THREE.CatmullRomCurve3(T));
  }
  const kromatin = V.vlakna(krK, 0.09, B.kromatin, { sij: 0.25, seg: h(26, 12), rad: h(5, 3) }), jedroMat = kromatin.material; kromatin.geometry.applyMatrix4(new THREE.Matrix4().makeBasis(LJ.x, LJ.y, LJ.z).setPosition(LJ.p)); mreza3(kromatin.geometry, jedroMat); const kromM = group.children[group.children.length - 1];

  // ---------- tanka plast citoplazme ob membrani: mikrotubuli, ER, ribosomi ----------
  const poStenah = (T, d) => new THREE.CatmullRomCurve3(T.map(([s, fi]) => glavna.naGlobini(s, fi, d, v3()))), zunajJedra = (s, fi, m = 0.6) => { const p = glavna.naGlobini(s, fi, 2, v3()), j = LJ.p; return Math.hypot((p.x - j.x) / (JED.A + m), (p.y - j.y) / (JED.A + m), (p.z - j.z) / (JED.B + m)) > 1; };
  const D_MT = 0.78, D_ER = 0.96, vlakna = (K, r, barva, ost) => { const m = V.vlakna(K, r, barva, ost); return mreza3(m.geometry, m.material); };
  const mtK = [];
  for (let i = 0; i < h(52, 16); i++) { // prečni obroči tik pod membrano (vodijo nalaganje celuloze)
    const s = 0.15 + 0.7 * (i + rnd() * 0.7) / h(52, 16), f0 = LEVO + 0.06 + rnd() * 1.2, L = 0.8 + rnd() * 1.5, T = [];
    for (let k = 0; k <= 9; k++) T.push([s + 0.006 * Math.sin(k * 0.7 + i), Math.min(DESNO - 0.04, f0 + (L * k) / 9)]);
    mtK.push(poStenah(T, D_MT));
  }
  const citoskelet = vlakna(mtK, 0.05, B.citoskelet, { sij: 0.45, seg: h(24, 12), rad: 3 });
  const erT = [], erK = [], vez = new Set();
  for (let t = 0; erT.length < h(130, 60) && t < 4000; t++) { const s = 0.06 + rnd() * 0.88, fi = LEVO + 0.06 + rnd() * (Math.PI - 0.12), p = glavna.naGlobini(s, fi, D_ER, v3()); if (erT.every((a) => a.p.distanceTo(p) > 2.5)) erT.push({ s, fi, p }); }
  erT.forEach((a, i) => erT.map((b, j) => [a.p.distanceTo(b.p), j]).filter(([d, j]) => j !== i && d < 5.5).sort((x, y) => x[0] - y[0]).slice(0, 3).forEach(([, j]) => {
    const kl = Math.min(i, j) + "-" + Math.max(i, j), b = erT[j]; if (vez.has(kl)) return; vez.add(kl);
    const us = (rnd() - 0.5) * 0.012, uf = (rnd() - 0.5) * 0.08, T = []; for (let k = 0; k <= 4; k++) { const u = k / 4, w = 4 * u * (1 - u); T.push([a.s + (b.s - a.s) * u + us * w, Math.min(DESNO - 0.04, Math.max(LEVO + 0.04, a.fi + (b.fi - a.fi) * u + uf * w))]); }
    erK.push(poStenah(T, D_ER));
  }));
  const er = vlakna(erK, 0.09, B.zer, { sij: 0.16, seg: h(8, 5), rad: h(4, 3) });
  const ribP = [];
  for (let t = 0; ribP.length < h(900, 200) && t < 9000; t++) { const s = 0.04 + rnd() * 0.92, fi = LEVO + 0.04 + rnd() * (Math.PI - 0.08); if (zunajJedra(s, fi)) ribP.push(glavna.naGlobini(s, fi, 0.82 + rnd() * 0.24, v3())); }
  const E = { x: v3(1, 0, 0), y: v3(0, 1, 0), z: v3(0, 0, 1) }, ribosomi = primerki(h(new THREE.IcosahedronGeometry(0.085, 0), new THREE.TetrahedronGeometry(0.12, 0)), mat(B.ribosomi, { roughness: 0.28, clearcoat: 0.9, emissive: C(B.ribosomi).multiplyScalar(0.22) }), ribP.map((p) => ({ p, ...E, s: 0.8 + rnd() * 0.4 })));

  // ---------- stik z levo sosedo: srednja lamela in plazmodezme ----------
  const xStik = -RAZ / 2, reza = (y) => [-(RAZ - leva.polmer(1, 0, y)), -glavna.polmer(-1, 0, y)], lamT = [];
  for (let y = YD + 9; y <= YV - 7; y += h(0.4, 0.8)) { const [a, b] = reza(y); lamT.push([y, a, b, b - a]); }
  const jeStik = (k) => k[3] < 0.32, lamG = (() => {
    const pos = [], nor = [], col = [], idx = [], c1 = C("#d9a441"), c2 = C("#f3cf7a"); let n = 0;
    for (let i = 0; i < lamT.length - 1; i++) { const a = lamT[i], b = lamT[i + 1]; if (a[3] > 0.45 || b[3] > 0.45) continue; for (const [y, x0, x1] of [a, b]) for (const [x, c] of [[x0, c1], [(x0 + x1) / 2, c2], [x1, c1]]) { pos.push(x, y, 0); nor.push(0, 0, 1); col.push(c.r, c.g, c.b); } for (const k of [0, 1]) idx.push(n + k, n + k + 1, n + k + 3, n + k + 3, n + k + 1, n + k + 4); n += 6; }
    const g = new THREE.BufferGeometry(); g.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3)); g.setAttribute("normal", new THREE.Float32BufferAttribute(nor, 3)); g.setAttribute("color", new THREE.Float32BufferAttribute(col, 3)); g.setIndex(idx); return g;
  })();
  const lamela = mreza3(lamG, matRez()), plT = [];
  { // skupine kanalčkov (polja pikenj) na mestih, kjer se steni dotikata
    const pasovi = []; let zac = null; for (const k of lamT) { if (jeStik(k)) zac ??= k[0]; else if (zac !== null) { pasovi.push([zac, k[0]]); zac = null; } } if (zac !== null) pasovi.push([zac, lamT[lamT.length - 1][0]]);
    for (const [a, b] of pasovi) for (let y = a + 1.6; y < b - 1.2; y += 6.5) for (let k = 0; k < 4; k++) if (y + k * 0.42 < b - 0.4) plT.push(v3((reza(y)[0] + reza(y)[1]) / 2, y + k * 0.42, 0));
  }
  const LPL = 2 * MEM + 0.45, plazmodezme = primerki(new THREE.CylinderGeometry(0.085, 0.085, LPL, h(10, 6), 1, true).rotateZ(Math.PI / 2), mat("#ff7ad9", { roughness: 0.35, emissive: C("#ff7ad9").multiplyScalar(0.22) }), plT.map((p) => ({ p, ...E })));

  // ---------- sosednje palisadne celice ----------
  const NAZAJ = 2.3; // neprozoren tonoplast z vakuolo za kloroplasti: celice niso prazne cevi
  const sosMat = matStalen("#1d6a6c", { roughness: 0.55, clearcoat: 0.25 }), sosStena = mreza3(zdruzi([ploskevMreze(THREE, ML, () => 0), ...MC.map((m) => ploskevMreze(THREE, m, () => 0))]), zelenoSteklo);
  const sosOzadje = mreza3(zdruzi(MC.map((m) => ploskevMreze(THREE, m, () => NAZAJ))), sosMat);
  const sosVak = mreza3(ploskevMreze(THREE, ML, () => NAZAJ, true), matStalen(C(B.vakuola).multiplyScalar(0.62), { roughness: 0.55, clearcoat: 0.25, emissive: C(B.vakuola).multiplyScalar(0.05) }));
  const sosRez = mreza3(zdruziBarvne([trak(na(ZL, 0), na(ZL, STENA), plStena(B.stena)), trak(na(ZL, STENA), na(ZL, MEM), plDvosloj(B.dvosloj))]), matRez());
  const vLevi = vRavnini.filter((x) => x.d.vrsta === "k").map((x) => ({ izvor: x.d, ...nova({ ...x.d }) })), GL0 = Float64Array.from(ZL, ((I) => (k) => globinaTon(k.p, k.n, I, NAZAJ))(izbocine(stanje.filter((d, i) => d.ravnina && d.vrsta === "k" && !GIB[i]).map((d) => ({ ...d, fi: 3 * Math.PI - d.fi })), leva))), GL = new Float64Array(ZL.length), GL1 = new Float64Array(ZL.length), GLM = new Float64Array(ZL.length).fill(MEM);
  function levoTon() {
    for (let i = 0; i < vLevi.length; i++) { const x = vLevi[i]; x.d.s = x.izvor.s; x.d.fi = 3 * Math.PI - x.izvor.fi; osveziIzb(x, leva); }
    for (let i = 0; i < ZL.length; i++) { GL[i] = globinaTon(ZL[i].p, ZL[i].n, vLevi, GL0[i]); GL1[i] = GL[i] + DTON; }
  }
  levoTon();
  const gCitL = trak(na(ZL, MEM, REZ_CIT), na(ZL, (k, i) => GL[i], REZ_CIT), citPl), gTonL = trak(na(ZL, (k, i) => GL[i]), na(ZL, (k, i) => GL[i] + DTON), tonPl), sosCit = mreza3(gCitL, matRez()), sosTon = mreza3(gTonL, sosCit.material);
  const levaPokrov = mreza3(ploskevMreze(THREE, MLs, () => 0), sosStena.material), levaOzadje = mreza3(ploskevMreze(THREE, MLs, () => NAZAJ), sosMat);
  const PRESUK = { zrcali: false, presukaj: true };
  const sosL = () => [...izbor((d) => !d.ravnina).map((d) => lega(leva, d, PRESUK)), ...CELE.flatMap((c, i) => izbor(() => true).flatMap((d) => (d.ravnina ? [lega(c, d, { presukaj: i % 2 === 0 })] : [lega(c, d, { presukaj: i % 2 === 0 }), lega(c, d, { presukaj: i % 2 === 0, zrcali: true })])))];
  const levaL = () => [...izbor((d) => !d.ravnina).map((d) => lega(leva, d, { zrcali: true, presukaj: true })), ...izbor((d) => d.ravnina).map((d) => legaReza(leva, d, PRESUK))];
  const sosKloMat = mat(B.kloroplast, { roughness: 0.4, clearcoat: 0.6 }), sosKlo = primerki(celKloroplast(2, true), sosKloMat, sosL()), levaKlo = primerki(celKloroplast(2, true), sosKloMat, levaL());
  const sosKloRez = lepiRezi.map((g, v) => primerki(g, kloRezMat, izbor((d) => d.ravnina).filter((_, i) => i % 2 === v).map((d) => legaReza(leva, d, PRESUK))));

  // ---------- gobasto tkivo: rogljate celice, ki se palisadnih dotikajo le s krajci ----------
  const GOB = [ // središče, osnovni polmer, krajci [točka, širina]
    { c: v3(-13, -39.5, -5.5), r: 7, k: [[v3(-19.5, -25.75, 0), 0.5], [v3(-1.6, -27.6, -1.5), 0.42], [v3(-27.5, -43, -9), 0.6], [v3(-8, -50, 3), 0.6], [v3(-11, -44, -19), 0.55]] },
    { c: v3(17, -40.5, -6), r: 7.2, k: [[v3(19.5, -26.75, 0), 0.5], [v3(28.5, -44, -2), 0.6], [v3(12, -51.5, 0), 0.6], [v3(11, -41, 8), 0.5], [v3(11.6, -28.2, -16), 0.42]] },
    { c: v3(1.5, -42, -21), r: 6.6, k: [[v3(-9.75, -26.35, zz), 0.45], [v3(9.4, -46, -13), 0.42], [v3(-4, -52, -20), 0.6], [v3(12, -47, -26), 0.5]] },
  ];
  const gobR = (g, d) => { let r = g.r; for (const [T, w] of g.k) { const e = _q.subVectors(T, g.c), l = e.length(), k = Math.acos(Math.min(1, Math.max(-1, e.dot(d) / l))); r += (l - g.r) * Math.exp(-((k / w) ** 2)); } return r; };
  const gobP = (g, th, fi, d = 0) => { const s = v3(Math.sin(th) * Math.cos(fi), Math.cos(th), Math.sin(th) * Math.sin(fi)), p = g.c.clone().addScaledVector(s, gobR(g, s)); return d ? p.addScaledVector(gobN(g, th, fi), -d) : p; };
  const gobN = (g, th, fi) => { const e = 0.02, a = gobP(g, th + e, fi).sub(gobP(g, th - e, fi)), b = gobP(g, th, fi + e).sub(gobP(g, th, fi - e)); return b.cross(a).normalize(); };
  const gobMreza = (g, d) => { const nt = h(28, 12), nf = h(40, 17), O = []; for (let i = 0; i <= nt; i++) { const th = Math.max(1e-4, Math.min(Math.PI - 1e-4, (i / nt) * Math.PI)), T = []; for (let j = 0; j < nf; j++) T.push(gobP(g, th === 1e-4 || i === nt ? th : th, (j / nf) * TAU, i === 0 || i === nt ? 0 : d)); O.push(T); } if (d) for (const i of [0, nt]) for (const p of O[i]) p.y += i ? d : -d; return obroci(THREE, O); };
  const gobKlo = [];
  GOB.forEach((g) => {
    const L = [];
    for (let t = 0; t < 1400 && L.length < h(46, 34); t++) {
      const th = Math.acos(1 - 2 * rnd()), fi = rnd() * TAU; if (Math.sin(th) < 0.12) continue;
      const n = gobN(g, th, fi), p = gobP(g, th, fi).addScaledVector(n, -KLO.d); if (L.some((x) => x.p.distanceTo(p) < 4.9)) continue;
      const x = v3(0, 1, 0).cross(n).normalize(), z = v3().crossVectors(x, n); L.push({ p, x, y: n, z, s: 0.9 });
    }
    gobKlo.push(...L);
  });
  const gobStena = mreza3(zdruzi(GOB.map((g) => gobMreza(g, 0))), zelenoSteklo), gobOzadje = mreza3(zdruzi(GOB.map((g) => gobMreza(g, NAZAJ))), sosMat), gobKloM = primerki(celKloroplast(2, true), mat("#58b63c", { roughness: 0.4, clearcoat: 0.6 }), gobKlo);
  const vGobi = (p, m) => GOB.some((g) => { const d = p.clone().sub(g.c), l = d.length(); return l < gobR(g, d.normalize()) + m; });

  // ---------- zgornja povrhnjica s kutikulo ----------
  const EY0 = YV + 0.25, EY1 = 51, EZ = -27, val = (a, f) => (z) => a * (1 - Math.cos(z * 0.42)) * Math.sin(f + z * 0.05), meja = (x0, a, f) => { const w = val(a, f); return (z) => x0 + w(z); };
  const mejaZ = (x, z) => 0.5 * Math.sin(x * 0.3) * (Math.abs(z) < 13.5 ? (z / 13.5) ** 2 : 1 - ((Math.abs(z) - 13.5) / 13.5) ** 2);
  const EP = [
    { xL: meja(-30, 0, 0), xR: meja(4 - 0.1, 1.1, 1), z0: 0, z1: -13.4, prerezana: true }, { xL: meja(4 + 0.1, 1.1, 1), xR: meja(30, 0, 0), z0: 0, z1: -13.4, prerezana: true },
    { xL: meja(-30, 0, 0), xR: meja(-9.1, 1, 2.2), z0: -13.6, z1: EZ }, { xL: meja(-8.9, 1, 2.2), xR: meja(30, 0, 0), z0: -13.6, z1: EZ },
  ].map((e) => ({ ...e, y0: EY0, y1: EY1, zv: mejaZ }));
  const eN = { nk: h(4, 1), nz: h(12, 5) }, VRH = 0.9, epB = "#a9c0ea", eD = 0.45, epi = (e, d, dv) => povrhnjicnaCelica(THREE, e, d, dv, eN);
  const povrhnjica = mreza3(zdruzi(EP.map((e) => obroci(THREE, epi(e, 0, 0), false, CELO))), mat(epB, { roughness: 0.42, clearcoat: 0.6 }));
  const prednji = EP.slice(0, 2), obE = (e, d, dv, z = 0) => { const T = epi(e, d, dv)[0].map((p) => v3(p.x, p.y, z)); T.push(T[0].clone()); return T.reverse(); };
  const epRez = mreza3(zdruziBarvne(prednji.flatMap((e) => [trak(obE(e, 0, 0), obE(e, eD, VRH), plStena("#c3d3f2")), trak(obE(e, eD, VRH), obE(e, eD + 0.2, VRH + 0.2), plDvosloj(B.dvosloj)), trak(obE(e, eD + 0.2, VRH + 0.2, REZ_CIT), obE(e, 1.15, VRH + 0.7, REZ_CIT), citPl)])), matRez());
  const epVak = mreza3(zdruzi(prednji.map((e) => obroci(THREE, epi(e, 1.15, VRH + 0.7), true, CELO))), matStalen("#5f8fc0", { roughness: 0.7, clearcoat: 0.1, emissive: C("#5f8fc0").multiplyScalar(0.06) }));
  const epJed = primerki(new THREE.SphereGeometry(1, h(22, 12), h(16, 8)).scale(3.1, 1.5, 2.8), matStalen(B.jedro, { roughness: 0.34, clearcoat: 0.6 }), [{ p: v3(-14, EY0 + 2.7, -5), ...E }, { p: v3(19, EY0 + 2.7, -6), ...E }]);
  // kutikula: zvezna voščena plast, ki se ob stikih celic rahlo ugrezne med njiju
  const jarek = (x, z) => { let g = 0; for (const e of [EP[0], EP[2]]) if ((z > -13.5 - mejaZ(x, -13.5)) === (e === EP[0])) g = Math.max(g, Math.exp(-(((x - e.xR(z)) / 0.8) ** 2))); return 0.42 * Math.max(g, Math.exp(-(((z + 13.5 - mejaZ(x, -13.5)) / 0.8) ** 2))); };
  const kutikula = (() => {
    const nx = h(70, 28), nz = h(24, 9), pos = [], idx = [], X = (i) => -30 + (60 * i) / nx, Zk = (j) => EZ * (j / nz), n = (nx + 1) * (nz + 1), KUT = 1;
    for (const s of [1, 0]) for (let i = 0; i <= nx; i++) for (let j = 0; j <= nz; j++) pos.push(X(i), EY1 + (s ? KUT - jarek(X(i), Zk(j)) * 0.7 : 0.01 - jarek(X(i), Zk(j))), Zk(j));
    const id = (i, j) => i * (nz + 1) + j; for (let i = 0; i < nx; i++) for (let j = 0; j < nz; j++) { const a = id(i, j), b = id(i + 1, j), c = id(i + 1, j + 1), d = id(i, j + 1); idx.push(a, b, d, b, c, d, n + a, n + d, n + b, n + b, n + d, n + c); }
    // robovi z lastnimi oglišči (ostra normala)
    const rob = (P) => { const o1 = pos.length / 3; for (const [x, z] of P) { pos.push(x, EY1 + 1 - jarek(x, z) * 0.7, z, x, EY1 + 0.01 - jarek(x, z), z); } for (let k = 0; k < P.length - 1; k++) { const a = o1 + 2 * k; idx.push(a, a + 1, a + 2, a + 2, a + 1, a + 3); } };
    const Ix = [...Array(nx + 1).keys()], Iz = [...Array(nz + 1).keys()]; rob(Ix.map((i) => [X(i), 0])); rob(Iz.map((j) => [30, Zk(j)])); rob(Ix.map((i) => [X(nx - i), EZ])); rob(Iz.map((j) => [-30, Zk(nz - j)]));
    const g = new THREE.BufferGeometry(); g.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3)); g.setIndex(idx); g.computeVertexNormals(); return mreza3(g, mat("#e6b52e", { roughness: 0.25, clearcoat: 1 }));
  })();

  // ---------- zrak med celicami: molekule CO₂ se neurejeno gibljejo (močno povečane) ----------
  const zrak = [], prost = (p, m) => p.y < YV - 2 && !vCelici(p, m) && !vGobi(p, 2.8 * m); // odmik gobastih celic je po polmeru, na pobočjih krajcev je pravi manjši
  for (let t = 0; t < 9000 && zrak.length < h(60, 20); t++) {
    const p = v3(-27 + 54 * rnd(), -51 + 26 * rnd() * (rnd() < 0.3 ? 3 : 1), -24 + 27 * rnd()); if (!prost(p, 1.1)) continue;
    const f = [rnd() * 6, rnd() * 6, rnd() * 6], w = [0.5 + rnd() * 0.5, 0.5 + rnd() * 0.5, 0.5 + rnd() * 0.5]; let a = 3;
    const pot = (u, am, out) => out.set(p.x + am * Math.sin(w[0] * u + f[0]), p.y + am * Math.sin(w[1] * u + f[1]), p.z + am * Math.sin(w[2] * u + f[2]));
    for (; a > 0.2; a *= 0.7) { let ok = true; const K5 = [-1, -0.5, 0, 0.5, 1]; for (const x of K5) for (const y of K5) for (const z of K5) if (ok && !prost(_p.set(p.x + a * x, p.y + a * y, p.z + a * z), 0.85)) ok = false; if (ok) break; }
    if (a <= 0.2) a = 0;
    if (zrak.every((k) => k.p.distanceTo(p) > 2.2)) zrak.push({ p, a, pot, os: v3(rnd() - 0.5, rnd() - 0.5, rnd() - 0.5).normalize(), f: rnd() * 6 });
  }
  const co2 = primerki(V.zdruzi([new THREE.SphereGeometry(0.3, h(9, 5), h(6, 4)), new THREE.SphereGeometry(0.27, h(9, 5), h(6, 4)).translate(0.44, 0, 0), new THREE.SphereGeometry(0.27, h(9, 5), h(6, 4)).translate(-0.44, 0, 0)], ["#6b7280", "#ff4d42", "#ff4d42"]), mat(0xffffff, { vertexColors: true, roughness: 0.3, clearcoat: 0.8, emissive: 0x2a0d0b }), zrak.map((k) => ({ p: k.p, ...E })));
  function postaviZrak(t) {
    zrak.forEach((k, i) => { k.pot(t, k.a, _p); o.position.set(_p.x, _p.y, _p.z + ZC).multiplyScalar(UM); o.quaternion.setFromAxisAngle(k.os, k.f + t * 0.6); o.updateMatrix(); co2.setMatrixAt(i, o.matrix); });
    co2.instanceMatrix.needsUpdate = true;
  }
  postaviZrak(0); co2.computeBoundingSphere();

  // ---------- svetloba: premik kloroplastov ----------
  // Ustavljen pregledovalnik ne kliče koraka: tedaj (in ob izključenem gibanju) preklop takoj pokaže končno stanje.
  let zadnjiKorak = -Infinity; const ura = () => globalThis.performance?.now() ?? Date.now(), tece = () => gib && ura() - zadnjiKorak < 400;
  const PREMIK = 3; // s; v resnici traja več deset minut
  // Katera mreža kaže kateri organel v kateri celici. Vrstni red je enak kot v seznamih zgoraj; matrike mirujočih se ne spreminjajo.
  const PREMIKI = [], VSI = stanje.map((_, i) => i), zadnjiD = VSI.filter((i) => !stanje[i].ravnina), rezD = VSI.filter((i) => stanje[i].ravnina), po = (v) => (i) => stanje[i].vrsta === v;
  const vir = (im, sez) => { const L = []; sez.forEach(([i, c, rez, zrcali, presukaj], n) => { if (GIB[i]) L.push({ n, i, c, rez, zrcali, presukaj }); }); if (L.length) PREMIKI.push({ im, L }); };
  {
    const zk = zadnjiD.filter(po("k")), rk = rezD.filter(po("k")), vsi = VSI.filter(po("k")), pol = (v) => rk.filter((_, i) => i % 2 === v), G = (L, rez, zr, c = glavna, pr = false) => L.map((i) => [i, c, rez, zr, pr]);
    vir(kloroplasti, G(zk, false, false)); vir(kloSpredaj, [...G(zk, false, true), ...G(rk, true, false)]); kloRez.forEach((r, v) => r.forEach((m) => vir(m, G(pol(v), true, false))));
    vir(mitohondriji, G(zadnjiD.filter(po("m")), false, false)); vir(mitRez, G(rezD.filter(po("m")), true, false)); vir(peroksisomi, G(zadnjiD.filter(po("p")), false, false));
    for (const [m, v] of [[mitSpredaj, "m"], [perSpredaj, "p"]]) vir(m, VSI.filter(po(v)).map((i) => (stanje[i].ravnina ? [i, glavna, true, false, false] : [i, glavna, false, true, false])));
    vir(sosKlo, [...G(zk, false, false, leva, true), ...CELE.flatMap((c, q) => vsi.flatMap((i) => (stanje[i].ravnina ? [[i, c, false, false, q % 2 === 0]] : [[i, c, false, false, q % 2 === 0], [i, c, false, true, q % 2 === 0]])))]);
    vir(levaKlo, [...G(zk, false, true, leva, true), ...G(rk, true, false, leva, true)]); sosKloRez.forEach((m, v) => vir(m, G(pol(v), true, false, leva, true)));
  }
  const OK = noviOkvir(), OBJEM = new THREE.Sphere(v3(), 3), delo = { korakov: 0, leg: 0, get vrst() { return tonop.stevec.vrst; }, vseh: 0, vrstVseh: (MT.ns + 1) * stanje.length };
  delo.vseh = PREMIKI.reduce((a, x) => a + x.im.count, 0);
  function postaviLego(im, x) { // matrika primerka neposredno v polje, enaka kot postavi(lega) oziroma postavi(legaReza)
    const d = stanje[x.i], fi0 = x.presukaj ? 3 * Math.PI - d.fi : d.fi, k = x.c.okvir(d.s, x.zrcali ? -fi0 : fi0, OK), a = im.instanceMatrix.array, m = 16 * x.n, s = d.vel, X = k.t, Y = k.n;
    const px = k.p.x - Y.x * d.d, py = k.p.y - Y.y * d.d, pz = x.rez ? x.c.z : k.p.z - Y.z * d.d;
    let xx = X.x, xy = X.y, xz = X.z, yx = Y.x, yy = Y.y, yz = Y.z;
    if (x.rez) { const l = Math.sqrt(yx * yx + yy * yy) || 1; yx /= l; yy /= l; yz = 0; xx = yy; xy = -yx; xz = 0; }
    a[m] = xx * s; a[m + 1] = xy * s; a[m + 2] = xz * s; a[m + 4] = yx * s; a[m + 5] = yy * s; a[m + 6] = yz * s;
    a[m + 8] = (xy * yz - xz * yy) * s; a[m + 9] = (xz * yx - xx * yz) * s; a[m + 10] = (xx * yy - xy * yx) * s;
    a[m + 12] = px * UM; a[m + 13] = py * UM; a[m + 14] = (pz + ZC) * UM;
  }
  function premakni(t) {
    delez = t; delo.korakov++;
    const o0 = Math.min(ODSEKOV - 1, Math.floor(t * ODSEKOV)), u = t * ODSEKOV - o0;
    for (let i = 0; i < stanje.length; i++) if (GIB[i]) { const d = stanje[i], a = POT[o0][i], b = POT[o0 + 1][i]; d.s = a.s + (b.s - a.s) * u; d.fi = a.fi + (b.fi - a.fi) * u; }
    const konec = t === 0 || t === 1;
    for (let q = 0; q < PREMIKI.length; q++) {
      const { im, L } = PREMIKI[q]; delo.leg += L.length;
      for (let i = 0; i < L.length; i++) postaviLego(im, L[i]);
      im.instanceMatrix.needsUpdate = true; im.boundingBox = null; im.boundingSphere = konec ? null : OBJEM; // med premikom krogla okoli vsega modela, da je risar ne računa za vsako sličico
    }
    levoTon(); gCitL.userData.globini(ZL, GLM, GL, REZ_CIT); gTonL.userData.globini(ZL, GL, GL1, 0);
    osveziTonoplast(); if (konec) osveziTocke();
  }

  // ---------- deli ----------
  const rezT = (s, fi, d) => { const k = legaReza(glavna, { s, fi, d }); return k.p; };
  del("stena", "Celična stena", "Tanka in prožna primarna stena iz celuloze; prepušča vodo, svetlobo in pline ter ohranja obliko stebra. Resnična debelina je le nekaj desetink mikrometra, tu je povečana.", B.stena, [stena, stenaPokrov, stenaRez], rezT(0.7, DESNO, 0.25));
  del("srednja-lamela", "Srednja lamela", "Plast iz pektina, ki zlepi steni sosednjih celic tam, kjer se dotikata; drugod je med celicama ozek prostor z zrakom.", "#d9a441", [lamela], (() => { const k = lamT.filter(jeStik); const m = k[k.length >> 1]; return v3((m[1] + m[2]) / 2, m[0], 0); })());
  del("plazmodezme", "Plazmodezme", "Kanalčki skozi steni in srednjo lamelo, ki povezujejo citoplazmi sosednjih celic; po njih potujejo sladkorji in signali. V resnici so široki le okoli 0,05 µm.", "#ff7ad9", [plazmodezme], plT[plT.length >> 1]);
  del("membrana", "Celična membrana", "Tanka meja žive snovi tik ob steni; nadzira, katere snovi vstopajo v celico in izstopajo iz nje. Debelina membrane je povečana.", B.dvosloj, [membrana], rezT(0.62, DESNO, 0.6));
  del("citoplazma", "Citoplazma", "Tanka plast žive snovi med steno in vakuolo. V njej ležijo kloroplasti in drugi organeli.", "#6a55bd", [citoplazma, citRezA, citRezB], rezT(0.04, DESNO, 1).setZ(REZ_CIT));
  del("vakuola", "Vakuola", "Velik osrednji mehur s celičnim sokom, ki zavzema večinoma okoli tri četrtine celice (v modelu manj, okoli polovico) in kloroplaste potisne ob steno; s pritiskom vode (turgorjem) drži celico napeto.", B.vakuola, [vakuola], v3());
  del("tonoplast", "Tonoplast", "Membrana, ki obdaja vakuolo in uravnava prehajanje snovi v celični sok; nad kloroplasti se izboči v vakuolo.", "#3fd2e6", [tonoplast], v3());
  del("jedro", "Jedro", "Hrani DNK z navodili za delovanje celice. Vakuola ga potisne ob steno.", B.jedro, [jZun, jNotri, jSpredaj], LJ.p.clone().setZ(-JED.B * KN));
  del("jedrna-ovojnica", "Jedrna ovojnica in pore", "Dvojna membrana okoli jedra; skozi pore (svetle prekinitve v prerezu) potujejo snovi med jedrom in citoplazmo.", B.ovojnica, [jRob, poreM], LJ.p.clone().addScaledVector(LJ.y, -JED.C * 0.95));
  del("jedrce", "Jedrce", "Gosto območje v jedru, kjer nastajajo deli ribosomov.", B.jedrce, [jedrce], LJ.p.clone().addScaledVector(LJ.x, 0.75).addScaledVector(LJ.y, 0.15).setZ(0.05));
  del("kromatin", "Kromatin", "Niti DNK, navite okoli beljakovin; v njih so zapisana navodila za vse beljakovine celice.", B.kromatin, [kromM], krK[0].getPoint(0.5).applyMatrix4(new THREE.Matrix4().makeBasis(LJ.x, LJ.y, LJ.z).setPosition(LJ.p)));
  del("kloroplast", "Kloroplast", "Lečast zelen organel s klorofilom, v katerem poteka fotosinteza. V celici jih je okoli 90, v eni plasti ob steni: tako CO₂ iz zraka med celicami do njih potuje le kratko pot.", B.kloroplast, [kloroplasti, kloSpredaj, ...kloRez.map((r) => r[0])], v3(), { ovoj: false });
  del("grana", "Grana (kupčki tilakoid)", "Zloženi sploščeni membranski mešički s klorofilom, ki lovijo svetlobo; sosednja grana povezujejo tilakoide strome. V enem kloroplastu je okoli 40 do 60 gran, tu so v prerezu vidna le nekatera.", B.tilakoid, kloRez.map((r) => r[1]), v3(), { ovoj: false });
  del("skrob", "Škrobna zrna", "Kloroplast podnevi del nastalega sladkorja shrani kot škrob; ponoči ga celica razgradi in porabi ali pošlje v druge dele rastline.", "#f3ead2", kloRez.map((r) => r[2]), v3(), { ovoj: false });
  del("mitohondrij", "Mitohondrij", "Pri celičnem dihanju sprošča energijo iz sladkorja, ki ga izdelajo kloroplasti; dela podnevi in ponoči. V prerezu so vidne gube notranje membrane (kriste). Mitohondrijev je v pravi celici več kot v modelu.", B.mitohondrij, [mitohondriji, mitRez, mitSpredaj], v3(), { ovoj: false });
  del("peroksisom", "Peroksisom", "Mehurček z encimi ob kloroplastih in mitohondrijih; skupaj z njimi predela stranske snovi fotosinteze (fotorespiracija) in razgradi vodikov peroksid.", B.peroksisom, [peroksisomi, perSpredaj], v3(), { ovoj: false });
  del("er", "Endoplazemski retikulum", "Mreža membranskih cevk v tanki plasti citoplazme ob membrani; v njej nastajajo beljakovine in maščobe.", B.zer, [er], erK[0].getPoint(0.5), { ovoj: false });
  del("ribosomi", "Ribosomi", "Drobna zrnca, ki po navodilih iz DNK sestavljajo beljakovine, med njimi encime za fotosintezo. Narisani so nekajkrat večji.", B.ribosomi, [ribosomi], ribP[0], { ovoj: false });
  del("citoskelet", "Citoskelet (mikrotubuli)", "Cevke iz beljakovin tik pod membrano; ležijo prečno in usmerjajo nalaganje celuloze v steno, zato celica raste v dolžino.", B.citoskelet, [citoskelet], mtK[0].getPoint(0.5), { ovoj: false });
  del("sosednje-celice", "Sosednje palisadne celice", "Palisadne celice stojijo tesno ena ob drugi kot kole v ograji in se dotikajo le ponekod; med njimi so ozki medcelični prostori z zrakom, ki prinaša CO₂.", "#8fcf5a", [sosStena, sosOzadje, sosVak, sosRez, sosCit, sosTon, sosKlo, ...sosKloRez, levaPokrov, levaOzadje, levaKlo], lega(leva, { s: 0.5, fi: 1.5 * Math.PI, d: NAZAJ }).p, { ovoj: false });
  del("povrhnjica", "Zgornja povrhnjica", "Plast tesno sklenjenih celic, ki varuje list. Nima kloroplastov in je prozorna, zato svetloba pride do palisadnih celic.", epB, [povrhnjica, epRez, epVak, epJed], v3(-29.7, 45, -7), { ovoj: false });
  del("kutikula", "Kutikula", "Voščena plast na povrhnjici, ki zmanjša izhlapevanje vode iz lista.", "#e6b52e", [kutikula], v3(0, EY1 + 1, -7), { ovoj: false });
  del("gobasto-tkivo", "Celice gobastega tkiva", "Nepravilne celice z manj kloroplasti, ki se dotikajo le s krajci; med njimi so veliki zračni prostori, po katerih se plini širijo po listu.", "#7cbf4c", [gobStena, gobOzadje, gobKloM], gobP(GOB[0], 1.6, 1.4), { ovoj: false });
  del("co2", "Ogljikov dioksid med celicami", "Molekule CO₂ pridejo skozi listne reže in se po zračnih prostorih širijo do palisadnih celic, kjer jih porabi fotosinteza. Molekule so močno povečane.", "#ff6a5e", [co2], zrak[0].pot(0, zrak[0].a, v3()), { ovoj: false });
  const DEL = Object.fromEntries(deli.map((d) => [d.id, d])), tocka = (id, p) => { DEL[id].tocka = vSvet(p).toArray().map((x) => Math.round(x * 1000) / 1000); };
  // Lege oznak, ki so odvisne od premika kloroplastov ali prikaza.
  function osveziTocke() {
    const naj = (L, y = 4) => L.reduce((a, b) => (Math.abs(b.p.y - y) < Math.abs(a.p.y - y) ? b : a)), R = vRezu(0), k = naj(R), r = rezi[0], sv = (x, y, z) => k.p.clone().addScaledVector(k.x, x * k.s).addScaledVector(k.y, y * k.s).setZ(z);
    if (cela) { const a = naj(spredajL().filter((x) => x.p.z > 3)); tocka("kloroplast", a.p.clone().addScaledVector(a.y, KLO.C)); } else { const a = naj(zadajL()); tocka("kloroplast", a.p.clone().addScaledVector(a.y, -KLO.C)); }
    const g = r.kup[r.kup.length >> 1]; tocka("grana", sv(g.x, (g.y0 + g.y1) / 2, 0)); tocka("skrob", sv(r.zrna[0][0], r.zrna[0][1], 0.02));
    const m = cela ? spredajDrobno("m").filter((x) => x.p.z > 2) : vrste("m", false).map((d) => lega(glavna, d)); { const a = naj(m); tocka("mitohondrij", a.p.clone().addScaledVector(a.y, cela ? MIT.C : -MIT.C)); }
    const p = cela ? spredajDrobno("p").filter((x) => x.p.z > 2) : vrste("p", false).map((d) => lega(glavna, d)); { const a = naj(p); tocka("peroksisom", a.p.clone().addScaledVector(a.y, cela ? PER.C : -PER.C)); }
    const i = Math.round(NZ * 0.55); tocka("tonoplast", na([ZG[i]], GT[i] + DTON / 2)[0]);
    const w = MT.nf + 1, q0 = Math.round(MT.ns * 0.6) * w + (MT.nf >> 1); tocka("vakuola", cela ? glavna.naGlobini(0.03, 1.8, NAZAJ, v3()) : MT.P[q0].clone().addScaledVector(MT.N[q0], -globine[q0]));
    tocka("stena", cela ? glavna.tocka(0.6, 1.8, v3()) : rezT(0.7, DESNO, 0.25)); tocka("citoplazma", rezT(0.04, DESNO, 1).setZ(REZ_CIT));
  }
  osveziTocke();

  // ---------- nadzor ----------
  const celaOzadje = mreza3(zdruzi([ploskevMreze(THREE, MG, () => NAZAJ), ploskevMreze(THREE, MGs, () => NAZAJ)]), sosMat); celaOzadje.userData.del = "vakuola"; DEL.vakuola.meshes.push(celaOzadje);
  const LE_REZ = [stenaRez, membrana, citoplazma, citRezA, citRezB, vakuola, tonoplast, ...kloRez.flat(), mitRez, jZun, jNotri, jRob, poreM, jedrce, kromM, citoskelet, er, ribosomi, lamela, plazmodezme, sosVak, sosRez, sosCit, sosTon, ...sosKloRez], LE_CELA = [stenaPokrov, kloSpredaj, mitSpredaj, perSpredaj, levaPokrov, levaOzadje, levaKlo, celaOzadje];
  function prikazi(v) { cela = v === "cela"; for (const m of LE_REZ) m.visible = !cela; for (const m of LE_CELA) m.visible = cela; jSpredaj.visible = false; osveziTocke(); }
  prikazi("prerez");
  const nadzor = [
    { tip: "izbira", id: "prikaz", oznaka: "Prikaz", moznosti: [["prerez", "Prerez"], ["cela", "Cela celica"]], vrednost: "prerez", ob: prikazi },
    { tip: "izbira", id: "svetloba", oznaka: "Svetloba", moznosti: [["mocna", "Močna"], ["sibka", "Šibka"]], vrednost: "mocna", ob: (v) => { cilj = v === "sibka" ? 1 : 0; if (!tece()) premakni(cilj); } },
    { tip: "izpis", id: "kje", oznaka: "Kloroplasti", vrednost: () => (cilj ? "Nekaj se jih pomakne na vrh in dno, da ujamejo več svetlobe. V ozki visoki celici je tam malo prostora, zato je premik majhen; v nižjih celicah senčnih listov je večji." : "Ob stranskih stenah, delno drug v senci drugega. Vrh in dno sta prosta, svetloba prodre globlje v list.") },
  ];
  for (const n of nadzor) { const v = ctx.zacetek?.[n.id]; if (n.ob && n.moznosti.some(([k]) => k === v)) { n.vrednost = v; n.ob(v); } }

  // ---------- skupni videz ----------
  const zr = (f, k, ost = {}) => ({ tex: "zrna", rf: f / UM, k, ...ost }); // f = gostota reliefa na µm
  const videzKlo = zr(2.6, 0.6, { b: 0.45 }); // zrnat videz kloroplasta: grana prosevajo kot temnejše pike
  V.poliraj(group, deli, {
    citoplazma: { tex: "fino", rf: 1.5 / UM, k: 1, b: 0.24 }, vakuola: { tex: null, ton: 0, rough: 0.2, cc: 0.5, ccr: 0.1, sheen: 0 },
    jedro: zr(1.8, 1.1, { b: 0.2 }), "jedrna-ovojnica": { tex: null }, jedrce: zr(3, 1.2), kloroplast: videzKlo, mitohondrij: { tex: "gube", rf: 4 / UM, k: 0.8, b: 0.2 }, peroksisom: zr(4, 0.8), ribosomi: { tex: null }, plazmodezme: { tex: null },
    "sosednje-celice": videzKlo, "gobasto-tkivo": videzKlo, povrhnjica: { tex: "fino", rf: 0.8 / UM, k: 0.8, b: 0.12, rough: 0.4 }, kutikula: { tex: "fino", rf: 0.7 / UM, k: 0.8, b: 0.1, rough: 0.2, cc: 1 }, co2: { tex: null },
  });
  { // rahle razlike v svetlosti ponovljenih delov
    const c = new THREE.Color(); group.traverse((m) => { if (m.isInstancedMesh && m !== co2) for (let i = 0; i < m.instanceMatrix.count; i++) { const k = 0.86 + 0.24 * V.hash(i * 1.37, m.instanceMatrix.count * 0.11, 7); m.setColorAt(i, c.setRGB(k, k, k)); } });
  }
  nadzor.push(V.barveUcbenika(deli, { vakuola: "#4aa6d8", "sosednje-celice": "#35a83a", "gobasto-tkivo": "#4fb04a", er: "#4f95e8", povrhnjica: "#cfe0f2", kutikula: "#e8c65a", grana: "#1f7d2c", skrob: "#f2ecd6" }));

  group.userData.preizkus = { UM, ZC, glavna, leva, desna, zadnji, GOB, gobR, MT, KLO, MIT, PER, JED, LJ, STENA, MEM, TON, YV, YD, EY0, EY1, lamT, plT, LPL, zrak, krK, rezi, vCelici, vGobi, get stanje() { return stanje; }, get globine() { return globine; }, delo, get delez() { return delez; }, get levaGlobine() { return GL; }, ZL, NAZAJ, get rezTon() { return ZG.map((k, i) => ({ s: k.s, fi: k.fi, g: GT[i] })); }, epVak };

  return {
    group,
    oder: "celica",
    okvir: ({ pokoncno } = {}) => ({ sredisce: [0, pokoncno ? 0.126 : 0, 0], polmer: pokoncno ? 0.89 : 0.95 }), // na telefonu nižje, pod gumbi orodne vrstice
    pogled: [-0.42, 0.2, 0.89], // rahlo z leve in od zgoraj: v rez, cela desna soseda ne zakrije srednje celice
    // seznam kaže le dele, ki so v trenutnem prikazu vidni
    get deli() { return deli.filter((d) => d.meshes.some((m) => m.visible)); },
    nadzor,
    // tap v notranjost skozi vakuolo, kjer za njo ni organela, izbere vakuolo
    izberi(id, hit) { return hit && id === "citoplazma" && hit.object === citoplazma ? "vakuola" : id; },
    korak(t, dt) {
      if (!gib || !Number.isFinite(t)) return false;
      zadnjiKorak = ura();
      if (delez !== cilj) { const d = Math.min(0.1, Math.max(0, dt || 0)) / PREMIK; premakni(cilj > delez ? Math.min(cilj, delez + d) : Math.max(cilj, delez - d)); }
      postaviZrak(t);
    },
    dispose() {
      group.traverse((x) => { x.geometry?.dispose(); if (x.isInstancedMesh) x.dispose(); });
      odpad.forEach((m) => m.dispose());
    },
  };
}
