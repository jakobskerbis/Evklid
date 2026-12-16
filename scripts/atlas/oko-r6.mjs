// Oko krog r6 (ocena r5, 9. dec.: »bele cevi kit s kapico, škripec z gumbom, nalepka na beločnici, debel bel torus,
// črna praznina ob živcu«): node scripts/atlas/oko-r6.mjs [--suho]. Teče po oko-r5.mjs, na oko.glb in oko-telefon.glb.
//  1. Kite premih mišic: bela (pečena) kita ostane le v pasu NARASTISCE_PAS ob narastišču na Tillauxovi spirali
//     (ploščata aponevroza) in v pasu IZVOR_PAS ob izvoru na obroču; drugje teksli kite dobijo barvo trebuha iste mišice
//     (oko_r6_tekstura.py). Tako izgine »nalepka« (široka bela kita zunanje preme mišice) in beli kapici na izvorih.
//     Spodnja poševna: bela le ob narastišču na zrklu in na samem izvoru.
//  2. Kita zgornje poševne od škripca do zrkla: okrogla cev → ploščat trak (debelina × SO_PLOSCATO pravokotno na
//     ravnino traku, ki je tangentna na zrklo ob narastišču).
//  3. Škripec: gumb (Z-Anatomy) → majhen hrustančni rokav okoli traku (dolžina SKRIPEC_DOLZINA, stena SKRIPEC_STENA).
//  4. Skupni kitni obroč (anulus Zinni): torus → ploščat vezivni obroč (debelina OBROC_DEB). Notranji rob objame duralno
//     ovojnico živca v ravnini konca živca (brez praznine), zunanji rob seže do izvorov štirih premih mišic, ploskev se
//     med živcem in izvorom vsake mišice nagne do višine njenega izvora (mišice izhajajo iz obroča).
//  5. Konec živca: v oko.json konec.arterija (a. ophthalmica spodaj-zunaj v duralni ovojnici, senčilnik konecGLSL).
// Ponovljivo: vozlišča dobijo extras »r6«; tekstura se prebarva le, če še ni (extras slike r6).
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
export const NARASTISCE_PAS = 0.0006, IZVOR_PAS = 0.0008, PREHOD = 0.00025; // m
export const SO_PLOSCATO = 0.32, SKRIPEC_DOLZINA = 0.0018, SKRIPEC_STENA = 0.00022;
export const OBROC_DEB = 0.0003, OBROC_ROB = 0.0003; // debelina obroča; zunanji rob toliko čez polovico izvora mišice
const PREME = ["Superior rectus", "Inferior rectus", "Medial rectus", "Lateral rectus"];
const { v3 } = G;
const suho = process.argv.includes("--suho");
const io = new NodeIO().registerExtensions(ALL_EXTENSIONS);
const smooth = (a, b, x) => { const t = Math.min(1, Math.max(0, (x - a) / (b - a))); return t * t * (3 - 2 * t); };

const podatki = JSON.parse(fs.readFileSync(path.join(MAPA, "oko.json"), "utf8"));
const konec = podatki.tkiva["živec"].konec;
const A_ZIV = v3.norm(konec.os); // od zrkla nazaj proti vrhu očnice
const Q = konec.sredisce; // ravnina konca živca (oko-r5: v obroču)
const foto = podatki.tkiva["beločnica"].foto;
const C = foto.sredisce, A_OKO = v3.norm(foto.os); // središče zrkla, smer naprej

function baza(pravokotno) {
  const r = Math.abs(pravokotno[0]) < 0.9 ? [1, 0, 0] : [0, 1, 0];
  const u = v3.norm(v3.cross(pravokotno, r));
  return [u, v3.cross(pravokotno, u)];
}

function python(args) {
  const r = spawnSync("python3", ["-I", path.join(TU, "oko_r6_tekstura.py"), ...args], { encoding: "utf8" });
  if (r.stderr) process.stderr.write(r.stderr);
  if (r.status !== 0) throw new Error(`oko_r6_tekstura.py ${args[0]}: izhod ${r.status}`);
}

// Nova mreža na mestu stare (isti atributi, tipi, vozlišče): P, F, uv in ao za vsako oglišče, normale iz geometrije.
function zamenjaj(doc, node, star, P, F, uv, ao) {
  const n = P.length;
  const m = { P: P.flat(), F, A: new Map(), zrcaljeno: star.zrcaljeno };
  G.zvari(m);
  const N = G.normaleZvarjenih(m);
  for (const [sem, a] of star.A) {
    const d = [];
    for (let i = 0; i < n; i++) {
      if (sem === "NORMAL") d.push(...N[m.zvar[i]]);
      else if (sem === "TEXCOORD_0") d.push(...uv[i]);
      else if (sem === "COLOR_0") d.push(...ao[i]);
      else d.push(...a.d.slice(0, a.n));
    }
    m.A.set(sem, { n: a.n, d });
  }
  G.zapisi(doc, node, node.getMesh().listPrimitives()[0], m);
}

// Lupina z debelino: mreža točk S[i][j] (i okoli, zaprto; j prečno) premaknjena za ±deb/2 vzdolž normal nrm(i, j);
// zgornja, spodnja ploskev in oba robova (j = 0, j = zadnji). Vrne { P, F, izvor } (izvor: indeks točke v S).
function lupina(S, nrm, deb) {
  const ni = S.length, nj = S[0].length, P = [], F = [], izvor = [];
  const id = (s, i, j) => s * ni * nj + (i % ni) * nj + j;
  for (const s of [1, -1]) for (let i = 0; i < ni; i++) for (let j = 0; j < nj; j++) { P.push(v3.add(S[i][j], v3.mul(nrm(i, j), (s * deb) / 2))); izvor.push([i, j]); }
  for (let i = 0; i < ni; i++) for (let j = 0; j + 1 < nj; j++) {
    const [a, b, c, d] = [id(0, i, j), id(0, i + 1, j), id(0, i + 1, j + 1), id(0, i, j + 1)];
    F.push(a, b, c, a, c, d);
    const [e, f, g, h] = [id(1, i, j), id(1, i + 1, j), id(1, i + 1, j + 1), id(1, i, j + 1)];
    F.push(e, g, f, e, h, g);
  }
  for (const j of [0, nj - 1]) for (let i = 0; i < ni; i++) {
    const [a, b, c, d] = [id(0, i, j), id(0, i + 1, j), id(1, i + 1, j), id(1, i, j)];
    if (j === 0) F.push(a, c, b, a, d, c);
    else F.push(a, b, c, a, c, d);
  }
  // navitje: vsak trikotnik gleda navzven (zgoraj +nrm, spodaj −nrm, robova stran od lupine)
  const ven = (s, i, j) => (j === 0 && s === 2 ? v3.sub(S[i % ni][0], S[i % ni][1]) : j === nj - 1 && s === 2 ? v3.sub(S[i % ni][nj - 1], S[i % ni][nj - 2]) : v3.mul(nrm(i % ni, j), s ? -1 : 1));
  for (let f = 0; f < F.length; f += 3) {
    const [a, b, c] = [P[F[f]], P[F[f + 1]], P[F[f + 2]]];
    const ia = F[f], plast = Math.floor(ia / (ni * nj)), [i, j] = izvor[ia];
    const rob = plast !== Math.floor(F[f + 1] / (ni * nj)) || plast !== Math.floor(F[f + 2] / (ni * nj));
    const e = rob ? ven(2, i, j) : ven(plast, i, j);
    if (v3.dot(v3.cross(v3.sub(b, a), v3.sub(c, a)), e) < 0) { const t = F[f + 1]; F[f + 1] = F[f + 2]; F[f + 2] = t; }
  }
  return { P, F, izvor };
}

async function obdelaj(ime) {
  const doc = await io.read(path.join(MAPA, ime));
  const vozli = doc.getRoot().listNodes().filter((n) => n.getMesh());
  const najdi = (re) => vozli.find((n) => re.test(n.getName()));
  const obroc = najdi(/^Common tendinous ring/), skripec = najdi(/^Trochlea/), ovoj = najdi(/^Dural sheath/);
  const so = najdi(/^Superior oblique/), io_ = najdi(/^Inferior oblique/);
  const misice = vozli.filter((n) => /^(Superior|Inferior|Medial|Lateral) (rectus|oblique) muscle/.test(n.getName()));
  if (obroc.getExtras()?.r6) return console.log(`${ime}: r6 že narejen`);
  const mat = misice[0].getMesh().listPrimitives()[0].getMaterial();
  const tex = mat.getBaseColorTexture();
  const tmp = fs.mkdtempSync(path.join(os.tmpdir(), "oko-r6-"));
  const slika = path.join(tmp, "baza.webp");
  fs.writeFileSync(slika, tex.getImage());

  const M = new Map(misice.map((n) => [n, G.preberi(n, n.getMesh().listPrimitives()[0])]));
  const uvOf = (m) => m.A.get("TEXCOORD_0").d;
  fs.writeFileSync(path.join(tmp, "v.json"), JSON.stringify({ slika, mreze: misice.map((n) => ({ ime: n.getName(), uv: uvOf(M.get(n)) })) }));
  python(["vzorci", path.join(tmp, "v.json"), path.join(tmp, "k.json")]);
  const KITA = JSON.parse(fs.readFileSync(path.join(tmp, "k.json"), "utf8"));

  const Ws = (m) => Array.from({ length: m.P.length / 3 }, (_, i) => G.pol(m, i));
  const Wsk = Ws(G.preberi(skripec, skripec.getMesh().listPrimitives()[0]));
  const T = Wsk.reduce((s, p) => v3.add(s, v3.mul(p, 1 / Wsk.length)), [0, 0, 0]); // težišče starega škripca
  const R = 0.012; // za pretvorbo kota v lok (mm)
  const kotOd = (p) => Math.acos(Math.max(-1, Math.min(1, v3.dot(v3.norm(v3.sub(p, C)), A_OKO))));
  const [eu, ev] = baza(A_OKO);
  const azimut = (p) => { const d = v3.sub(p, C); return Math.atan2(v3.dot(d, ev), v3.dot(d, eu)); };

  // 1. dovoljena bela kita za vsako oglišče
  const izvori = new Map();
  const mreze = [];
  for (const n of misice) {
    const m = M.get(n), W = Ws(m), K = KITA[n.getName()], ime_ = n.getName();
    const s = W.map((p) => v3.dot(v3.sub(p, Q), A_ZIV));
    const smax = Math.max(...s);
    const dov = new Array(W.length).fill(0);
    const preMa = PREME.some((x) => ime_.startsWith(x));
    // narastišče: prednji rob kite na zrklu po azimutnih predalih (usločeno narastišče)
    const dmin = Math.min(...W.filter((p, i) => K[i] > 0.4).map((p) => v3.dist(p, C))); // zrklo ni krogla: polmer pod kito
    const naZrklu = W.map((p, i) => K[i] > 0.4 && v3.dist(p, C) < dmin + 0.0015);
    const PRED = 32, th = new Array(PRED).fill(Infinity);
    let a0 = Infinity, a1 = -Infinity;
    W.forEach((p, i) => { if (naZrklu[i]) { const a = azimut(p); a0 = Math.min(a0, a); a1 = Math.max(a1, a); } });
    const predal = (p) => Math.max(0, Math.min(PRED - 1, Math.floor(((azimut(p) - a0) / (a1 - a0 || 1)) * PRED)));
    W.forEach((p, i) => { if (naZrklu[i]) th[predal(p)] = Math.min(th[predal(p)], kotOd(p)); });
    for (let k = 0; k < PRED; k++) if (!isFinite(th[k])) th[k] = Math.min(...th.filter(isFinite));
    if (process.env.OKO_R6_DBG) console.log(ime_, "naZrklu", naZrklu.filter(Boolean).length, "kita>0.4", K.filter((x) => x > 0.4).length, "/", K.length, "dC min", Math.min(...W.map((p) => v3.dist(p, C))).toFixed(5), "th", th.slice(0, 4).map((x) => x.toFixed(3)));
    W.forEach((p, i) => {
      let d = 1;
      if (n === so) d = v3.dist(p, T) < v3.dist(p, Q) ? 1 : 0; // kita zgornje poševne od škripca naprej ostane
      else if (n === io_) d = 1 - smooth(0.0004, 0.0004 + PREHOD, v3.dist(p, C) - dmin); // ob zrklu
      else if (preMa && naZrklu[i] !== undefined) d = 1 - smooth(NARASTISCE_PAS, NARASTISCE_PAS + PREHOD, (kotOd(p) - th[predal(p)]) * R);
      if (n !== so && n !== io_) d = Math.max(d, smooth(smax - IZVOR_PAS - PREHOD, smax - IZVOR_PAS, s[i])); // izvor premih na obroču
      if (n === io_) { // izvor spodnje poševne: najbolj oddaljeni konec od zrkla
        const dmax = Math.max(...W.map((q) => v3.dist(q, C)));
        d = Math.max(d, smooth(dmax - IZVOR_PAS - PREHOD, dmax - IZVOR_PAS, v3.dist(p, C)));
      }
      dov[i] = +d.toFixed(3);
    });
    mreze.push({ ime: ime_, uv: uvOf(m), F: m.F, dovoljeno: dov });
    // izvor preme mišice (za obroč): težišče oglišč zadnjih 1,2 mm
    if (preMa) {
      const zad = W.filter((p, i) => s[i] > smax - 0.0012);
      const c = zad.reduce((t, p) => v3.add(t, v3.mul(p, 1 / zad.length)), [0, 0, 0]);
      let r = 0;
      for (const p of zad) r = Math.max(r, v3.dist(p, c));
      izvori.set(ime_, { c, r });
    }
  }
  const nova = path.join(tmp, "nova.webp");
  fs.writeFileSync(path.join(tmp, "p.json"), JSON.stringify({ slika, izhod: nova, mreze, kakovost: ime.includes("telefon") ? 82 : 88 }));
  python(["prebarvaj", path.join(tmp, "p.json")]);
  const pred = tex.getImage().length;
  tex.setImage(fs.readFileSync(nova)).setMimeType("image/webp");
  console.log(`${ime}: tekstura ${pred} → ${tex.getImage().length} B`);

  // 2. kita zgornje poševne → ploščat trak
  const mSO = M.get(so), WSO = Ws(mSO), KSO = KITA[so.getName()];
  // kita po zvarjenih ogliščih (dvojniki ob šivu uv imajo različen uv, premakniti se morajo skupaj)
  const kZv = new Map();
  WSO.forEach((_, i) => kZv.set(mSO.zvar[i], Math.max(kZv.get(mSO.zvar[i]) ?? 0, KSO[i])));
  const kita = WSO.map((p, i) => kZv.get(mSO.zvar[i]) > 0.4 && v3.dist(p, T) < v3.dist(p, Q));
  const dminSO = Math.min(...WSO.map((p) => v3.dist(p, C)));
  const naZ = WSO.filter((p, i) => kita[i] && v3.dist(p, C) < dminSO + 0.001);
  const I = naZ.reduce((t, p) => v3.add(t, v3.mul(p, 1 / naZ.length)), [0, 0, 0]); // narastišče
  const smer = v3.norm(v3.sub(I, T));
  const nTrak = v3.norm(v3.sub(v3.sub(I, C), v3.mul(smer, v3.dot(v3.sub(I, C), smer)))); // normala traku (radialno)
  const L = v3.dist(I, T), KORAK = 0.0004, nb = Math.ceil(L / KORAK) + 4;
  const sred = Array.from({ length: nb }, () => [0, 0, 0, 0]);
  const tOf = (p) => v3.dot(v3.sub(p, T), smer);
  const bin = (t) => Math.max(0, Math.min(nb - 1, Math.round(t / KORAK) + 2));
  WSO.forEach((p, i) => { if (kita[i]) { const b = sred[bin(tOf(p))]; b[0] += p[0]; b[1] += p[1]; b[2] += p[2]; b[3]++; } });
  const os_ = sred.map((b) => (b[3] ? [b[0] / b[3], b[1] / b[3], b[2] / b[3]] : null));
  for (let k = 0; k < nb; k++) if (!os_[k]) os_[k] = os_.slice(0, k).reverse().find(Boolean) || os_.find(Boolean);
  const wTrak0 = v3.norm(v3.cross(smer, nTrak));
  let polS = 0, polD = 0;
  for (let i = 0; i < WSO.length; i++) {
    if (!kita[i]) continue;
    const p = WSO[i], t = tOf(p);
    const c = os_[bin(t)];
    const d = v3.sub(p, c), dn = v3.dot(d, nTrak);
    // ploščenje: od 0,6 mm za škripcem do 1 mm pred zrklom (tam kita že leži na beločnici)
    const f = smooth(0.0002, 0.0008, t) * smooth(0.0002, 0.001, v3.dist(p, C) - dminSO);
    const k = 1 - (1 - SO_PLOSCATO) * f;
    const np_ = v3.add(c, v3.add(v3.sub(d, v3.mul(nTrak, dn)), v3.mul(nTrak, dn * k)));
    for (let c3 = 0; c3 < 3; c3++) mSO.P[i * 3 + c3] = np_[c3];
    if (t > 0.0006 && t < 0.0018) { polD = Math.max(polD, Math.abs(dn * k)); polS = Math.max(polS, v3.len(v3.sub(d, v3.mul(nTrak, dn)))); }
  }
  // ploščenje ne sme zliti različnih oglišč v isto (varjenje 0,5 µm bi odprlo luknjo v mreži): trk → zamik 2 µm vzdolž traku
  const kljuc = (i) => [0, 1, 2].map((c) => Math.round(mSO.P[i * 3 + c] * 2e6)).join(",");
  const zasedeno = new Map();
  for (let i = 0; i < WSO.length; i++) {
    const star = WSO[i].map((x) => Math.round(x * 2e6)).join(",");
    for (let k = 0; k < 20; k++) {
      const kl = kljuc(i), prej = zasedeno.get(kl);
      if (prej === undefined || prej === star) { zasedeno.set(kl, star); break; }
      for (let c = 0; c < 3; c++) mSO.P[i * 3 + c] += wTrak0[c] * 2e-6;
    }
  }
  const N = G.normaleZvarjenih(G.zvari(mSO));
  for (let i = 0; i < WSO.length; i++) if (kita[i]) G.nastaviAtribut(mSO, "NORMAL", i, N[mSO.zvar[i]]);
  G.zapisi(doc, so, so.getMesh().listPrimitives()[0], mSO);
  so.setExtras({ ...(so.getExtras() || {}), r6: 1 });
  console.log(`  kita zgornje poševne: dolžina ${(L * 1000).toFixed(1)} mm, presek ob škripcu ${(2 * polS * 1000).toFixed(2)} × ${(2 * polD * 1000).toFixed(2)} mm`);

  // 3. škripec → hrustančni rokav okoli traku ob t = 0
  const mSk = G.preberi(skripec, skripec.getMesh().listPrimitives()[0]);
  // barva: en sam teksel duralne ovojnice (ovojnica ima stalen uv), ao srednji iz ovojnice – enakomerno vezivo brez vzorca
  const mOv = G.preberi(ovoj, ovoj.getMesh().listPrimitives()[0]);
  const uvOv = mOv.A.get("TEXCOORD_0").d.slice(0, 2);
  const aoV = mOv.A.get("COLOR_0").d.filter((_, k) => k % 4 === 0).sort((x, y) => x - y);
  const aoOv = [aoV[Math.floor(aoV.length * 0.6)], aoV[Math.floor(aoV.length * 0.6)], aoV[Math.floor(aoV.length * 0.6)], 1];
  const c0 = os_[bin(0.0004)];
  const wTrak = v3.norm(v3.cross(smer, nTrak));
  const NI = 28, NJ = 7;
  const S = [];
  for (let i = 0; i < NI; i++) {
    const fi = (2 * Math.PI * i) / NI, row = [];
    for (let j = 0; j < NJ; j++) {
      const t = -SKRIPEC_DOLZINA / 2 + (SKRIPEC_DOLZINA * j) / (NJ - 1) + 0.0004;
      const zr = 0.00008 + 0.00016 * Math.sin((Math.PI * j) / (NJ - 1)); // zaobljena konca rokava (brez škatle), sredi izbočen
      const a = polS + zr + SKRIPEC_STENA / 2, b = polD + zr + SKRIPEC_STENA / 2;
      row.push(v3.add(v3.add(c0, v3.mul(smer, t - 0.0004)), v3.add(v3.mul(wTrak, a * Math.cos(fi)), v3.mul(nTrak, b * Math.sin(fi)))));
    }
    S.push(row);
  }
  const nrmSk = (i) => { const fi = (2 * Math.PI * i) / NI; return v3.norm(v3.add(v3.mul(wTrak, Math.cos(fi) / (polS + 0.0004)), v3.mul(nTrak, Math.sin(fi) / (polD + 0.0004)))); };
  // lupina po j (vzdolž) zaprta po i: rob j = 0 / zadnji sta konca rokava
  const Lsk = lupina(S, (i) => nrmSk(i), SKRIPEC_STENA);
  zamenjaj(doc, skripec, mSk, Lsk.P, Lsk.F, Lsk.P.map(() => uvOv), Lsk.P.map(() => aoOv));
  skripec.setExtras({ ...(skripec.getExtras() || {}), r6: 1 });
  console.log(`  škripec: ${Wsk.length} → ${Lsk.P.length} oglišč (rokav ${(SKRIPEC_DOLZINA * 1000).toFixed(1)} mm)`);

  // 4. skupni kitni obroč → ploščat obroč od ovojnice do izvorov premih mišic
  const mOb = G.preberi(obroc, obroc.getMesh().listPrimitives()[0]), WOb = Ws(mOb);
  const Wov = Ws(G.preberi(ovoj, ovoj.getMesh().listPrimitives()[0]));
  const [bu, bv] = baza(A_ZIV);
  const polar = (p) => { const d = v3.sub(p, Q); return { s: v3.dot(d, A_ZIV), r: Math.hypot(v3.dot(d, bu), v3.dot(d, bv)), f: Math.atan2(v3.dot(d, bv), v3.dot(d, bu)) }; };
  let rIn = 0;
  for (const p of Wov) { const q = polar(p); if (q.s > -0.0005 && q.s < 0.0002) rIn = Math.max(rIn, q.r); }
  rIn -= 0.00005; // malo v ovojnico: brez reže
  const kotne = [...izvori.values()].map(({ c, r }) => { const q = polar(c); return { f: q.f, r: q.r + 0.5 * r + OBROC_ROB, s: q.s }; });
  const vzorec = (fi, kl) => { // kotna interpolacija (periodična, utež cos²)
    let sw = 0, sv = 0;
    for (const k of kotne) { let d = Math.abs(fi - k.f) % (2 * Math.PI); d = Math.min(d, 2 * Math.PI - d); const w = Math.pow(Math.max(1e-3, Math.cos(Math.min(d, Math.PI / 2 - 1e-3))), 6); sw += w; sv += w * k[kl]; }
    return sv / sw;
  };
  const NA = 72, NR = 6, Sob = [];
  for (let i = 0; i < NA; i++) {
    const fi = -Math.PI + (2 * Math.PI * i) / NA, rOut = Math.max(rIn + 0.0012, vzorec(fi, "r")), sOut = vzorec(fi, "s"), row = [];
    for (let j = 0; j < NR; j++) {
      const u = j / (NR - 1), r = rIn + (rOut - rIn) * u, s = sOut * smooth(0, 1, u) - OBROC_DEB / 2 + 0.00007; // zadnja ploskev 0,02 mm za pokrovom živca
      row.push(v3.add(Q, v3.add(v3.mul(A_ZIV, s), v3.add(v3.mul(bu, r * Math.cos(fi)), v3.mul(bv, r * Math.sin(fi))))));
    }
    Sob.push(row);
  }
  const Lob = lupina(Sob, () => A_ZIV, OBROC_DEB);
  // konci premih mišic, ki segajo čez sprednjo ploskev obroča (nazaj), se stisnejo vanjo: mišice izhajajo iz obroča,
  // njihove kapice ne gledajo skozi obroč (temni ovali od zadaj)
  const sSprednja = (f, r) => { const rOut = Math.max(rIn + 0.0012, vzorec(f, "r")), u = Math.min(1, Math.max(0, (r - rIn) / (rOut - rIn))); return vzorec(f, "s") * smooth(0, 1, u) - OBROC_DEB + 0.00007; };
  for (const n of misice.filter((x) => PREME.some((y) => x.getName().startsWith(y)))) {
    const m = M.get(n);
    let k = 0;
    for (let i = 0; i < m.P.length / 3; i++) {
      const p = G.pol(m, i), q = polar(p), s0 = sSprednja(q.f, q.r);
      if (q.s <= s0) continue;
      const np_ = v3.add(p, v3.mul(A_ZIV, s0 + (q.s - s0) * 0.08 - q.s));
      for (let c = 0; c < 3; c++) m.P[i * 3 + c] = np_[c];
      k++;
    }
    if (k) { G.zvari(m); G.zapisi(doc, n, n.getMesh().listPrimitives()[0], m); n.setExtras({ ...(n.getExtras() || {}), r6: 1 }); }
    console.log(`  ${n.getName()}: ${k} oglišč izvora stisnjenih na obroč`);
  }
  zamenjaj(doc, obroc, mOb, Lob.P, Lob.F, Lob.P.map(() => uvOv), Lob.P.map(() => aoOv));
  obroc.setExtras({ ...(obroc.getExtras() || {}), r6: 1 });
  console.log(`  obroč: ${WOb.length} → ${Lob.P.length} oglišč, notranji polmer ${(rIn * 1000).toFixed(2)} mm, izvori ${kotne.map((k) => `${(k.r * 1000).toFixed(1)}/${(k.s * 1000).toFixed(1)}`).join(" ")} mm (r/s)`);

  // a. ophthalmica ob koncu živca: spodaj-zunaj (smer od zgornje k spodnji premi + k zunanji premi), v ravnini pokrova
  const tez = (re) => { const n = misice.find((x) => re.test(x.getName())), W = Ws(M.get(n)); return W.reduce((t, p) => v3.add(t, v3.mul(p, 1 / W.length)), [0, 0, 0]); };
  const dol = v3.sub(tez(/^Inferior rectus/), tez(/^Superior rectus/)), ven = v3.sub(tez(/^Lateral rectus/), tez(/^Medial rectus/));
  const sm = v3.add(v3.norm(dol), v3.mul(v3.norm(ven), 0.6));
  smerArterije = v3.norm(v3.sub(sm, v3.mul(A_ZIV, v3.dot(sm, A_ZIV))));
  G.brezSirot(doc);
  if (!suho) await io.write(path.join(MAPA, ime), doc);
  fs.rmSync(tmp, { recursive: true, force: true });
  let tri = 0;
  for (const n of doc.getRoot().listNodes()) if (n.getMesh()) for (const p of n.getMesh().listPrimitives()) tri += p.getIndices().getCount() / 3;
  return tri;
}

let smerArterije = null;
const tri = {};
for (const [k, ime] of [["racunalnik", "oko.glb"], ["telefon", "oko-telefon.glb"]]) { const t = await obdelaj(ime); if (t) tri[k] = t; }
if (!suho && tri.racunalnik && tri.telefon) {
  podatki.trikotniki = tri;
  konec.arterija = { smer: smerArterije.map((x) => +x.toFixed(4)), r: 0.8, velikost: 0.12, barva: "#9b2a22" };
  fs.writeFileSync(path.join(MAPA, "oko.json"), JSON.stringify(podatki, null, 1) + "\n");
  console.log("trikotniki", tri);
}
