// Oko krog r7 (ocena r6, 16. dec.: »škripec je bel boben, narastišča premih mišic imajo strgan žagast rob, dvignjen
// rdeč ščit z odsevom, odstopajoč zavihek, sive drobce in luknjo; na telefonu bele in rdeče ploščice; obroč je bel
// poševno brušen plastični pokrov«): node scripts/atlas/oko-r7.mjs [--suho]. Teče po oko-r6.mjs, na oko.glb in
// oko-telefon.glb.
//  1. Vezivna zaplata: v prosti kvadrat atlasa tekstur (baza, orm, normala) se nariše bledo srebrnkasto vezivo z
//     vzporednimi snopiči vlaken (oko_r7_tekstura.py). Nove kite, obroč, škripec in duralna ovojnica jo dobijo v uv.
//  2. Kite premih mišic: sprednji del trebuha (Z-Anatomy, z žagastim koncem debeline 1,3 mm) se ob mišično-kitnem
//     stiku spusti pod beločnico (skrit); iz-pod trebuha izhaja nova ploščata kita (zaprta lupina, debela 0,1–0,4 mm,
//     robovi se stanjšajo v beločnico) do gladke usločene črte narastišča (Tillauxova spirala ostane, kjer je bila).
//     Kita je pahljača do širine NARASTISCE_SIRINA. Dolžina kite KITA_DOLZINA (mm, po anatomiji).
//  3. Škripec: rokav (r6) → majhen odprt hrustančni obroč, os po simetrali smeri trebuha in odbite kite (kita gre
//     skozenj in se v njem obrne), med kito in obročem reža SKRIPEC_REZA.
//  4. Skupni kitni obroč: sprednja ploskev pomaknjena nazaj (debelina OBROC_DEB_R7), uv na zaplato z vlakni, ki
//     tečejo radialno k izvorom mišic. Duralna ovojnica: uv na zaplato z vzdolžnimi vlakni (ni več gladka bela cev).
//  5. Konec živca: oko.json konec.vena (pialna vena ob a. ophthalmici); senčilnik pokrova je v public/3d/organ-zivec.js.
//  6. Okvir: normirni polmer modela (organ.js: največja razdalja od središča škatle) se lahko spremeni; okvir.polmer
//     pogledov se popravi v istem razmerju, da ostane merilo slike enako kot v r6 (r6 ga je po nesreči spremenil).
// Ponovljivo: vozlišča dobijo extras »r7«; skripta zavrne že narejen GLB.
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { spawnSync } from "node:child_process";
import { fileURLToPath } from "node:url";
import { NodeIO } from "@gltf-transform/core";
import { ALL_EXTENSIONS } from "@gltf-transform/extensions";
import * as G from "./zile-mreza.mjs";

const TU = path.dirname(fileURLToPath(import.meta.url));
const MAPA = path.join(TU, "..", "..", "public", "3d", "modeli", "organi-3d");
// dolžine kit premih mišic (mm; Wolff/Duke-Elder: MR 3,7, IR 5,5, LR 8,8, SR 5,8; LR skrajšana, da ostane trebuh viden)
export const KITA_DOLZINA = { "Superior rectus": 5.8, "Inferior rectus": 5.5, "Medial rectus": 3.8, "Lateral rectus": 7.0 };
// širina narastišča (mm; Apt 1980: SR 10,8, IR 9,8, MR 10,3, LR 9,2): kita je pahljača od širine trebuha ob stiku
export const NARASTISCE_SIRINA = { "Superior rectus": 10.8, "Inferior rectus": 9.8, "Medial rectus": 10.3, "Lateral rectus": 9.2 };
export const KITA_DEB = [0.04, 0.22], POD_BELOCNICO = -0.00035; // debelina kite (mm) ob narastišču in pod trebuhom; trebuh pod beločnico (m)
export const SKRIPEC_REZA = 0.00022, SKRIPEC_STENA = 0.00024, SKRIPEC_DOLZINA = 0.0011, OBROC_DEB_R7 = 0.00016;
const PREME = Object.keys(KITA_DOLZINA);
const { v3 } = G;
const suho = process.argv.includes("--suho");
const io = new NodeIO().registerExtensions(ALL_EXTENSIONS);
const smooth = (a, b, x) => { const t = Math.min(1, Math.max(0, (x - a) / (b - a))); return t * t * (3 - 2 * t); };
const DEG = Math.PI / 180;

const podatki = JSON.parse(fs.readFileSync(path.join(MAPA, "oko.json"), "utf8"));
const konec = podatki.tkiva["živec"].konec;
const A_ZIV = v3.norm(konec.os), Q = konec.sredisce;
const foto = podatki.tkiva["beločnica"].foto;
const C = foto.sredisce, A_OKO = v3.norm(foto.os);

function baza(pravokotno) {
  const r = Math.abs(pravokotno[0]) < 0.9 ? [1, 0, 0] : [0, 1, 0];
  const u = v3.norm(v3.cross(pravokotno, r));
  return [u, v3.cross(pravokotno, u)];
}
const [eu, ev] = baza(A_OKO);
const smerIz = (k, az) => v3.add(v3.mul(A_OKO, Math.cos(k)), v3.add(v3.mul(eu, Math.sin(k) * Math.cos(az)), v3.mul(ev, Math.sin(k) * Math.sin(az))));
const kotOd = (p) => Math.acos(Math.max(-1, Math.min(1, v3.dot(v3.norm(v3.sub(p, C)), A_OKO))));
const azimut = (p) => { const d = v3.sub(p, C); return Math.atan2(v3.dot(d, ev), v3.dot(d, eu)); };
const ovij = (a) => Math.atan2(Math.sin(a), Math.cos(a));

// normirni polmer, kot ga računa organ.js (središče škatle vseh mrež, največja razdalja oglišča)
function normiranje(doc) {
  const mn = [Infinity, Infinity, Infinity], mx = [-Infinity, -Infinity, -Infinity], vse = [];
  for (const n of doc.getRoot().listNodes()) {
    if (!n.getMesh()) continue;
    const m = G.preberi(n, n.getMesh().listPrimitives()[0]);
    for (let i = 0; i < m.P.length / 3; i++) { const p = G.pol(m, i); vse.push(p); for (let c = 0; c < 3; c++) { mn[c] = Math.min(mn[c], p[c]); mx[c] = Math.max(mx[c], p[c]); } }
  }
  const s = v3.mul(v3.add(mn, mx), 0.5);
  let r = 0;
  for (const p of vse) r = Math.max(r, v3.dist(p, s));
  return r;
}

// polmer zunanje ploskve beločnice v smeri točke p: žarek od zunaj proti središču, prvi zadetek (kandidati iz predalov
// 2° po kotu in azimutu; sredinske vrednosti predalov bi zgrešile izbokline beločnice ob narastiščih, do 1,3 mm)
function polmerBelocnice(sclera) {
  const pred = new Map(), kl = (k, a) => `${k},${a}`, KOR = 2;
  for (let f = 0; f < sclera.F.length / 3; f++) {
    const t = [0, 1, 2].map((j) => G.pol(sclera, sclera.F[f * 3 + j]));
    const kk = t.map((p) => kotOd(p) / DEG), aa = t.map((p) => azimut(p) / DEG);
    const k0 = Math.floor(Math.min(...kk) / KOR), k1 = Math.floor(Math.max(...kk) / KOR);
    let a0 = Math.min(...aa), a1 = Math.max(...aa);
    if (a1 - a0 > 180 || Math.min(...kk) < 3) { a0 = -180; a1 = 179.9; }
    for (let k = k0; k <= k1; k++) for (let a = Math.floor(a0 / KOR); a <= Math.floor(a1 / KOR); a++) (pred.get(kl(k, a)) || pred.set(kl(k, a), []).get(kl(k, a))).push(f);
  }
  return (p) => {
    const d = v3.norm(v3.sub(p, C)), o = v3.add(C, v3.mul(d, 0.03));
    const zad = G.zarek(sclera, o, v3.mul(d, -1), 1e-7, pred.get(kl(Math.floor(kotOd(p) / DEG / KOR), Math.floor(azimut(p) / DEG / KOR))) || []);
    return zad ? 0.03 - zad.t : 0.0124;
  };
}

function python(skripta, args) {
  const r = spawnSync("python3", ["-I", path.join(TU, skripta), ...args], { encoding: "utf8" });
  if (r.stderr) process.stderr.write(r.stderr);
  if (r.status !== 0) throw new Error(`${skripta}: izhod ${r.status}`);
}

// zaprta lupina iz zgornje in spodnje mreže točk T[i][j], B[i][j] (i prečno, j vzdolž; robovi se zašijejo). Navitje
// po smeri navzven: zgornja ploskev stran od središča zrkla C, spodnja proti njemu, robovi stran od notranjosti mreže.
function zaprtaLupina(T, B) {
  const ni = T.length, nj = T[0].length, P = [], F = [], st = [];
  for (const [s, M] of [[0, T], [1, B]]) for (let i = 0; i < ni; i++) for (let j = 0; j < nj; j++) { P.push(M[i][j]); st.push([s, i, j]); }
  const id = (s, i, j) => s * ni * nj + i * nj + j;
  const kvad = (a, b, c, d, ven) => {
    for (const [x, y, z] of [[a, b, c], [a, c, d]]) {
      const n = v3.cross(v3.sub(P[y], P[x]), v3.sub(P[z], P[x]));
      const e = ven(v3.mul(v3.add(v3.add(P[x], P[y]), P[z]), 1 / 3));
      if (v3.len(n) < 1e-16) continue;
      if (v3.dot(n, e) < 0) F.push(x, z, y); else F.push(x, y, z);
    }
  };
  const radialno = (p) => v3.sub(p, C);
  const sredina = (i, j) => v3.mul(v3.add(T[i][j], B[i][j]), 0.5);
  for (let i = 0; i + 1 < ni; i++) for (let j = 0; j + 1 < nj; j++) {
    kvad(id(0, i, j), id(0, i + 1, j), id(0, i + 1, j + 1), id(0, i, j + 1), radialno);
    kvad(id(1, i, j), id(1, i, j + 1), id(1, i + 1, j + 1), id(1, i + 1, j), (p) => v3.mul(radialno(p), -1));
  }
  for (const [i, i2] of [[0, 1], [ni - 1, ni - 2]]) for (let j = 0; j + 1 < nj; j++) kvad(id(0, i, j), id(0, i, j + 1), id(1, i, j + 1), id(1, i, j), () => v3.sub(sredina(i, j), sredina(i2, j)));
  for (const [j, j2] of [[0, 1], [nj - 1, nj - 2]]) for (let i = 0; i + 1 < ni; i++) kvad(id(0, i, j), id(1, i, j), id(1, i + 1, j), id(0, i + 1, j), () => v3.sub(sredina(i, j), sredina(i, j2)));
  return { P, F, st };
}

// doda mrežo { P, F, uv, ao } k obstoječi mreži m (normale iz lastne geometrije, gladke)
function dodaj(m, P, F, uv, ao) {
  const nov = { P: P.flat(), F, A: new Map() };
  G.zvari(nov);
  const N = G.normaleZvarjenih(nov);
  const o = m.P.length / 3;
  for (let i = 0; i < P.length; i++) {
    m.P.push(...P[i]);
    for (const [sem, a] of m.A) {
      if (sem === "NORMAL") a.d.push(...N[nov.zvar[i]]);
      else if (sem === "TEXCOORD_0") a.d.push(...uv[i]);
      else if (sem === "COLOR_0") a.d.push(...ao[i].slice(0, a.n));
      else a.d.push(...a.d.slice(0, a.n));
    }
  }
  for (const f of F) m.F.push(f + o);
}

function zamenjaj(doc, node, star, P, F, uv, ao) {
  const m = { P: [], F: [], A: new Map([...star.A].map(([s, a]) => [s, { n: a.n, d: [] }])), zrcaljeno: star.zrcaljeno };
  dodaj(m, P, F, uv, ao);
  G.zvari(m);
  G.zapisi(doc, node, node.getMesh().listPrimitives()[0], m);
}

async function obdelaj(ime) {
  const doc = await io.read(path.join(MAPA, ime));
  const vozli = doc.getRoot().listNodes().filter((n) => n.getMesh());
  const najdi = (re) => vozli.find((n) => re.test(n.getName()));
  const obroc = najdi(/^Common tendinous ring/), skripec = najdi(/^Trochlea/), ovoj = najdi(/^Dural sheath/), so = najdi(/^Superior oblique/);
  if (obroc.getExtras()?.r7) { console.log(`${ime}: r7 že narejen`); return null; }
  if (!obroc.getExtras()?.r6) throw new Error(`${ime}: najprej oko-r6.mjs`);
  const R0 = normiranje(doc);
  const rd = (n) => G.preberi(n, n.getMesh().listPrimitives()[0]);
  const Ws = (m) => Array.from({ length: m.P.length / 3 }, (_, i) => G.pol(m, i));
  const rS = polmerBelocnice(rd(najdi(/^sclera/)));

  // 1. zaplata veziva v atlasu
  const mat = so.getMesh().listPrimitives()[0].getMaterial();
  const tx = { baza: mat.getBaseColorTexture(), orm: mat.getOcclusionTexture() || mat.getMetallicRoughnessTexture(), normala: mat.getNormalTexture() };
  const tmp = fs.mkdtempSync(path.join(os.tmpdir(), "oko-r7-"));
  const vhod = { izhodi: {}, mreze: [], kakovost: ime.includes("telefon") ? 82 : 88 };
  for (const [k, t] of Object.entries(tx)) { vhod[k] = path.join(tmp, `${k}.webp`); vhod.izhodi[k] = path.join(tmp, `${k}-nova.webp`); fs.writeFileSync(vhod[k], t.getImage()); }
  for (const n of vozli) { const m = rd(n); vhod.mreze.push({ uv: m.A.get("TEXCOORD_0").d, F: m.F }); }
  fs.writeFileSync(path.join(tmp, "v.json"), JSON.stringify(vhod));
  python("oko_r7_tekstura.py", [path.join(tmp, "v.json"), path.join(tmp, "z.json")]);
  const Z = JSON.parse(fs.readFileSync(path.join(tmp, "z.json"), "utf8"));
  for (const [k, t] of Object.entries(tx)) t.setImage(fs.readFileSync(vhod.izhodi[k])).setMimeType("image/webp");
  const rob = 2.5, pol = Math.floor(Z.n / 2); // teksli od roba zaplate; leva polovica kite mišic, desna tkivo »kita«
  const cl = (x) => Math.min(1, Math.max(0, x));
  const uvM = (s, t) => [(Z.x0 + rob + (pol - 2 * rob) * cl(s)) / Z.W, (Z.y0 + rob + (Z.n - 2 * rob) * cl(t)) / Z.H];
  const uvZ = (s, t) => [(Z.x0 + pol + rob + (Z.n - pol - 2 * rob) * cl(s)) / Z.W, (Z.y0 + rob + (Z.n - 2 * rob) * cl(t)) / Z.H];

  // 2. kite premih mišic
  for (const ime_ of PREME) {
    const n = najdi(new RegExp(`^${ime_}`)), m = rd(n), W = Ws(m);
    const L = KITA_DOLZINA[ime_] / 1000;
    const k = W.map(kotOd), kmin = Math.min(...k);
    const R = rS(smerIz(kmin + 2 * DEG, azimut(W[k.indexOf(kmin)])));
    const lok = (kk) => (kk - kmin) * R; // m od najbolj sprednje točke mišice
    // os mišice: azimut in širina v pasovih vzdolž
    const pas = (a0, a1) => {
      const I = W.map((_, i) => i).filter((i) => lok(k[i]) >= a0 && lok(k[i]) < a1);
      const sr = v3.norm(I.reduce((s, i) => v3.add(s, v3.norm(v3.sub(W[i], C))), [0, 0, 0]));
      const azS = azimut(v3.add(C, sr));
      const rel = I.map((i) => ovij(azimut(W[i]) - azS)).sort((x, y) => x - y);
      const q = (f) => rel[Math.floor(f * (rel.length - 1))];
      return { az: azS + (q(0.03) + q(0.97)) / 2, pol: ((q(0.97) - q(0.03)) / 2) * Math.sin(kmin + (a0 + a1) / 2 / R) * R };
    };
    const spredaj = pas(0, 0.0006), stik = pas(L - 0.0004, L + 0.0004);
    // a) trebuh pred stikom se spusti pod beločnico
    let pod = 0;
    for (let i = 0; i < W.length; i++) {
      const a = lok(k[i]);
      const w = 1 - smooth(L - 0.0012, L + 0.0006, a);
      if (w <= 0) continue;
      const d = v3.norm(v3.sub(W[i], C)), rr = rS(W[i]), h = v3.dist(W[i], C) - rr;
      const h2 = h * (1 - w) + Math.min(h, POD_BELOCNICO) * w;
      const p = v3.add(C, v3.mul(d, rr + h2));
      for (let c = 0; c < 3; c++) m.P[i * 3 + c] = p[c];
      if (w > 0.99) pod++;
    }
    G.zvari(m);
    const N = G.normaleZvarjenih(m);
    for (let i = 0; i < W.length; i++) if (lok(k[i]) < L + 0.0007) G.nastaviAtribut(m, "NORMAL", i, N[m.zvar[i]]);
    // b) nova ploščata kita: u prečno (−1..1), v vzdolž od narastišča (0) do pod trebuh (1)
    const NU = ime.includes("telefon") ? 11 : 17, NV = ime.includes("telefon") ? 12 : 22;
    const dolg = L + 0.0008, usloc = 0.0007; // robova narastišča 0,7 mm bolj zadaj (usločena črta)
    const k0 = kmin + 0.00025 / R; // sredina žagastega konca
    const polStik = stik.pol * 0.9, polIns = Math.max(polStik, NARASTISCE_SIRINA[ime_] / 2000);
    const T = [], B = [], uv = [];
    for (let iu = 0; iu < NU; iu++) {
      const u = -1 + (2 * iu) / (NU - 1), vT = [], vB = [];
      for (let jv = 0; jv < NV; jv++) {
        const v = Math.pow(jv / (NV - 1), 1.25); // gosteje ob narastišču
        const s = v * dolg;
        const kk = k0 + (usloc * u * u * (1 - smooth(0, 0.6, v)) + s) / R;
        const pol = polIns + (polStik - polIns) * smooth(0, 1, s / L);
        const az = spredaj.az + ovij(stik.az - spredaj.az) * smooth(0, 1, s / L) + (u * pol) / (R * Math.sin(kk));
        const d = smerIz(kk, az), rr = rS(v3.add(C, v3.mul(d, R)));
        const prof = Math.max(0, 1 - u * u);
        const deb = (KITA_DEB[0] + (KITA_DEB[1] - KITA_DEB[0]) * smooth(0.1, 0.8, v)) / 1000;
        // robovi 12 µm nad beločnico (čist rob brez prepletanja globine), sredina se od narastišča položno dvigne
        const vrh = 0.000012 + (0.00008 + deb) * prof * (0.15 + 0.85 * smooth(0, 0.0016, s));
        vT.push(v3.add(C, v3.mul(d, rr + vrh)));
        vB.push(v3.add(C, v3.mul(d, rr - 0.0001)));
      }
      T.push(vT);
      B.push(vB);
    }
    const lup = zaprtaLupina(T, B);
    const uvK = lup.st.map(([s, i, j]) => uvM(i / (NU - 1), j / (NV - 1)));
    const ao = lup.st.map(([s, i]) => { const a = 0.86 + 0.14 * Math.sqrt(Math.max(0, 1 - (-1 + (2 * i) / (NU - 1)) ** 2)); return [a, a, a, 1]; });
    dodaj(m, lup.P, lup.F, uvK, ao);
    G.zvari(m);
    G.zapisi(doc, n, n.getMesh().listPrimitives()[0], m);
    n.setExtras({ ...(n.getExtras() || {}), r7: 1, kita: { dolzina: KITA_DOLZINA[ime_], sirinaNarastisca: +(2 * polIns * 1000).toFixed(2) } });
    console.log(`  ${ime_}: kita ${KITA_DOLZINA[ime_]} mm, narastišče ${(2 * polIns * 1000).toFixed(1)} mm (mišica ${(2 * spredaj.pol * 1000).toFixed(1)} mm), ${pod} oglišč trebuha pod beločnico`);
  }

  // 3. škripec: majhen odprt obroč okoli kite zgornje poševne
  const mSk = rd(skripec), WSk = Ws(mSk);
  const c = WSk.reduce((s, p) => v3.add(s, v3.mul(p, 1 / WSk.length)), [0, 0, 0]);
  const WSO = Ws(rd(so));
  const okoli = WSO.filter((p) => { const d = v3.dist(p, c); return d > 0.0015 && d < 0.004; });
  // dve skupini (trebuh, odbita kita): najbolj oddaljena para točk določi smeri
  let p1 = okoli[0];
  for (const p of okoli) if (v3.dist(p, c) > v3.dist(p1, c)) p1 = p;
  const d1 = v3.norm(v3.sub(p1, c));
  const g1 = okoli.filter((p) => v3.dot(v3.norm(v3.sub(p, c)), d1) > 0.3), g2 = okoli.filter((p) => v3.dot(v3.norm(v3.sub(p, c)), d1) < -0.3);
  const tez = (g) => g.reduce((s, p) => v3.add(s, v3.mul(p, 1 / g.length)), [0, 0, 0]);
  const dA = v3.norm(v3.sub(tez(g1), c)), dB = g2.length ? v3.norm(v3.sub(tez(g2), c)) : v3.mul(dA, -1);
  const os_ = v3.norm(v3.sub(dA, dB)); // skozi obroč: od ene strani na drugo
  const rez = WSO.filter((p) => Math.abs(v3.dot(v3.sub(p, c), os_)) < 0.0003 && v3.dist(p, c) < 0.003);
  const c0 = rez.length ? tez(rez) : c;
  const [bu0, bv0] = baza(os_);
  let ex = [1, 0];
  { // glavna os preseka kite (PCA 2D)
    let sxx = 0, sxy = 0, syy = 0;
    for (const p of rez) { const d = v3.sub(p, c0), x = v3.dot(d, bu0), y = v3.dot(d, bv0); sxx += x * x; sxy += x * y; syy += y * y; }
    const th = 0.5 * Math.atan2(2 * sxy, sxx - syy);
    ex = [Math.cos(th), Math.sin(th)];
  }
  const bu = v3.norm(v3.add(v3.mul(bu0, ex[0]), v3.mul(bv0, ex[1]))), bv = v3.cross(os_, bu);
  let a = 0, b = 0;
  for (const p of rez) { const d = v3.sub(p, c0); a = Math.max(a, Math.abs(v3.dot(d, bu))); b = Math.max(b, Math.abs(v3.dot(d, bv))); }
  a += SKRIPEC_REZA + SKRIPEC_STENA / 2; b += SKRIPEC_REZA + SKRIPEC_STENA / 2;
  const NI = 40, NJ = 14, Pr = [], Fr = [], uvR = [];
  for (let i = 0; i < NI; i++) {
    const fi = (2 * Math.PI * i) / NI;
    const pot = v3.add(c0, v3.add(v3.mul(bu, a * Math.cos(fi)), v3.mul(bv, b * Math.sin(fi))));
    const nrm = v3.norm(v3.add(v3.mul(bu, Math.cos(fi) / a), v3.mul(bv, Math.sin(fi) / b)));
    for (let j = 0; j < NJ; j++) {
      const th = (2 * Math.PI * j) / NJ;
      Pr.push(v3.add(pot, v3.add(v3.mul(nrm, (SKRIPEC_STENA / 2) * Math.cos(th)), v3.mul(os_, (SKRIPEC_DOLZINA / 2) * Math.sin(th)))));
      uvR.push(uvZ(Math.abs(Math.sin(th)) * 0.9 + 0.05, i / NI));
    }
  }
  for (let i = 0; i < NI; i++) for (let j = 0; j < NJ; j++) {
    const id = (ii, jj) => (ii % NI) * NJ + (jj % NJ);
    Fr.push(id(i, j), id(i + 1, j), id(i + 1, j + 1), id(i, j), id(i + 1, j + 1), id(i, j + 1));
  }
  // navitje navzven od krožnice preseka
  for (let f = 0; f < Fr.length; f += 3) {
    const [p, q, r] = [Pr[Fr[f]], Pr[Fr[f + 1]], Pr[Fr[f + 2]]];
    const i = Math.floor(Fr[f] / NJ), fi = (2 * Math.PI * i) / NI;
    const pot = v3.add(c0, v3.add(v3.mul(bu, a * Math.cos(fi)), v3.mul(bv, b * Math.sin(fi))));
    if (v3.dot(v3.cross(v3.sub(q, p), v3.sub(r, p)), v3.sub(p, pot)) < 0) { const t = Fr[f + 1]; Fr[f + 1] = Fr[f + 2]; Fr[f + 2] = t; }
  }
  zamenjaj(doc, skripec, mSk, Pr, Fr, uvR, Pr.map(() => [0.92, 0.92, 0.92, 1]));
  skripec.setExtras({ ...(skripec.getExtras() || {}), r7: 1 });
  console.log(`  škripec: odprt obroč ${(2 * (a + SKRIPEC_STENA / 2) * 1000).toFixed(2)} × ${(2 * (b + SKRIPEC_STENA / 2) * 1000).toFixed(2)} mm, dolžina ${(SKRIPEC_DOLZINA * 1000).toFixed(1)} mm, ${Pr.length} oglišč`);

  // 4. obroč: tanjši (sprednja ploskev nazaj), radialna vlakna; ovojnica: vzdolžna vlakna
  const [qu, qv] = baza(A_ZIV);
  const polar = (p) => { const d = v3.sub(p, Q); return { s: v3.dot(d, A_ZIV), r: Math.hypot(v3.dot(d, qu), v3.dot(d, qv)), f: Math.atan2(v3.dot(d, qv), v3.dot(d, qu)) }; };
  const mOb = rd(obroc), WOb = Ws(mOb);
  // pari sprednje in zadnje ploskve: isti kot in polmer (oko-r6 lupina premakne le vzdolž osi živca)
  const PQ = WOb.map(polar), pari = [];
  PQ.forEach((q, i) => {
    const I = [i];
    PQ.forEach((w, j) => { if (j !== i && Math.abs(ovij(w.f - q.f)) < 1e-3 && Math.abs(w.r - q.r) < 2e-6) I.push(j); });
    if (I.length > 1 && Math.min(...I) === i) pari.push(I);
  });
  let rMin = Infinity, rMax = 0, prem = 0;
  for (const q of PQ) { rMin = Math.min(rMin, q.r); rMax = Math.max(rMax, q.r); }
  // ob živcu se premakne sprednja ploskev nazaj (zadnja ostane za pokrovom živca), zunaj zadnja naprej (sprednja ostane
  // ob izvorih mišic, ki so v r6 stisnjene nanjo)
  for (const I of pari) {
    const s = I.map((i) => PQ[i].s), sMax = Math.max(...s), sMin = Math.min(...s), deb = sMax - sMin;
    const u = Math.min(1, Math.max(0, (PQ[I[0]].r - rMin) / (rMax - rMin))), g = smooth(0.15, 0.45, u);
    const red = deb - Math.min(deb, OBROC_DEB_R7 * (1 - 0.6 * u)); // proti zunanjemu robu tanjši (brez brušenega roba)
    I.forEach((i, k) => {
      const t = (s[k] - sMin) / (deb || 1); // 0 sprednja, 1 zadnja ploskev
      const p = v3.add(WOb[i], v3.mul(A_ZIV, red * ((1 - t) * (1 - g) - t * g)));
      for (let c3 = 0; c3 < 3; c3++) mOb.P[i * 3 + c3] = p[c3];
      prem++;
    });
  }
  WOb.forEach((p, i) => { const q = polar(p); G.nastaviAtribut(mOb, "TEXCOORD_0", i, uvZ(Math.abs(q.f) / Math.PI, (q.r - rMin) / (rMax - rMin))); });
  G.zvari(mOb);
  const NOb = G.normaleZvarjenih(mOb);
  for (let i = 0; i < WOb.length; i++) G.nastaviAtribut(mOb, "NORMAL", i, NOb[mOb.zvar[i]]);
  G.zapisi(doc, obroc, obroc.getMesh().listPrimitives()[0], mOb);
  obroc.setExtras({ ...(obroc.getExtras() || {}), r7: 1 });
  const mOv = rd(ovoj), WOv = Ws(mOv), sOv = WOv.map((p) => polar(p).s), s0 = Math.min(...sOv), s1 = Math.max(...sOv);
  WOv.forEach((p, i) => G.nastaviAtribut(mOv, "TEXCOORD_0", i, uvZ(Math.abs(polar(p).f) / Math.PI, (sOv[i] - s0) / (s1 - s0))));
  G.zapisi(doc, ovoj, ovoj.getMesh().listPrimitives()[0], mOv);
  ovoj.setExtras({ ...(ovoj.getExtras() || {}), r7: 1 });
  console.log(`  obroč: ${prem} oglišč v parih, debelina ${(OBROC_DEB_R7 * 1000).toFixed(2)} mm; ovojnica z vzdolžnimi vlakni`);

  G.brezSirot(doc);
  const R1 = normiranje(doc);
  if (!suho) await io.write(path.join(MAPA, ime), doc);
  fs.rmSync(tmp, { recursive: true, force: true });
  let tri = 0;
  for (const n of doc.getRoot().listNodes()) if (n.getMesh()) for (const p of n.getMesh().listPrimitives()) tri += p.getIndices().getCount() / 3;
  console.log(`${ime}: normirni polmer ${(R0 * 1000).toFixed(3)} → ${(R1 * 1000).toFixed(3)} mm, trikotnikov ${tri}`);
  return { tri, razmerje: R0 / R1 };
}

const izid = {};
for (const [k, ime] of [["racunalnik", "oko.glb"], ["telefon", "oko-telefon.glb"]]) { const r = await obdelaj(ime); if (r) izid[k] = r; }
if (!suho && izid.racunalnik && izid.telefon) {
  podatki.trikotniki = { racunalnik: izid.racunalnik.tri, telefon: izid.telefon.tri };
  for (const p of Object.values(podatki.pogledi)) {
    if (!p.okvir) continue;
    if (p.okvir.polmer) p.okvir.polmer = +(p.okvir.polmer * izid.racunalnik.razmerje).toFixed(4);
    if (p.okvir.polmerTelefon) p.okvir.polmerTelefon = +(p.okvir.polmerTelefon * izid.telefon.razmerje).toFixed(4);
  }
  // konec živca: drobna vena mehke ovojnice ob arteriji (organ-zivec.js, zasuk za kot okoli osi živca)
  // tkivo »kita« (obroč, škripec, ovojnica): mat vezivo namesto sijoče bele plastike (ocena r6)
  Object.assign(podatki.tkiva.kita, { barva: "#e8e1d4", hrap: 0.5, lak: 0.18, sijaj: 0.25 });
  konec.vena = { kot: 38, r: 0.72, velikost: 0.085, barva: "#3c2a4a" };
  fs.writeFileSync(path.join(MAPA, "oko.json"), JSON.stringify(podatki, null, 1) + "\n");
  console.log("trikotniki", podatki.trikotniki);
}
