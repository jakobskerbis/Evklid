// Zvezek: prepoznava oblik in pripenjanje na karo (čiste funkcije, test/zvezek-geometrija.test.js).
// »Zadrži za ravno« (kot GoodNotes): poteza, pri kateri učenec na koncu pisalo zadrži, postane daljica,
// pravokotnik, trikotnik ali krog (ideja 10 »Zravnaj like«), od funkcije 21 tudi mnogokotnik (4–8 oglišč, tudi
// nagnjen štirikotnik), elipsa (tudi nagnjena) ali puščica (vektor: daljica in konica v eni potezi). Brez zadržanja ostane prostoročna, zato ni lažnih pretvorb. Na karu gredo krajišča na presečišče, ko
// so mu bližje od ¼ kara; daljica se poravna na 0°, 45° ali 90°, ko je kot blizu; pravokotnik gre na črte kara.
// Ravnilo: poteza ob robu ravnila postane daljica vzdolž roba (projekcija).
import { okvir, dolzina, doDaljice } from "./poteza.js";

export const KARO = 20; // ≈ 5 mm pri povečavi 1
export const CRTE = 30; // razmik črt na strani s črtami
export const ROB_X = 20; // levi rob za Evklidov zapis: en kvadratek od roba strani (brez rdeče črte, j 3. 12. 2026)
// Delitev strani (j 3. 12. 2026): levo dve tretjini za besedilo nalog in rezultate, desno tretjina za račune in
// stranske zapiske; črta na karu (28 kar od levega roba strani, desni stolpec 12 kar).
export const DELITEV_X = 560;
// Matematični papirji (funkcija 8 iz seznama 50; strežnik: PREDLOGE v server/zvezek.js). Mali karo (karo) ≈ 5 mm,
// veliki karo (sirok) ≈ 10 mm, milimetrski (mm: 1, 5 in 10 mm), pike na karu (tocke), koordinatni sistem na karu z
// izhodiščem na sredini (koord), dva stolpca na karu (stolpca), črte, prazno.
export const PAPIRJI = ["karo", "sirok", "mm", "tocke", "koord", "stolpca", "crte", "prazno", "cornell", "plan", "lab"];
// Predloge strani (funkcija 25): Cornellovi zapiski (črte, stolpec za vprašanja, povzetek spodaj), tedenski plan učenja
// (tabela dni), laboratorijsko poročilo (razdelki s črtami, meritve na karu). Brez AI, le papir (delePredloge).
export const PREDLOGE_STRANI = ["cornell", "plan", "lab"];
// Kako se na papir postavijo Evklidovi zapisi in kam se pripenja: vsi mrežni papirji kot karo (5 mm; črte velikega
// kara in milimetrskega papirja so na vsakem drugem kvadratku tega koraka), črte in prazno posebej.
// neznan papir (novejša aplikacija) ali brez strani: kot prazno, brez pripenjanja
// Cornell in laboratorijsko poročilo pišeta v vrstice kot črte, tedenski plan kot prazno.
export const vrstaPapirja = (p) => (p === "crte" || p === "cornell" || p === "lab" ? "crte" : p === "prazno" || p === "plan" || !PAPIRJI.includes(p) ? "prazno" : "karo");
// rdeča delitev za stranske račune (DELITEV_X); dva stolpca imata črto na sredini, milimetrski in koordinatni nič
// tabla (ideja 44, širina 3200) je brez delitve: miselni vzorec in skica nista stolpca nalog in računov
export const SIRINA_TABLE = 3200;
export const imaDelitev = (p, W = 800) => W < SIRINA_TABLE && (p === "karo" || p === "sirok" || p === "tocke" || p === "crte");
// x črte, ki deli stran (dva stolpca: sredina; delitev za stranske račune), ali null
export const crtaDelitve = (p, W = 800) => (W >= SIRINA_TABLE ? null : p === "stolpca" ? sredinaX(W) : imaDelitev(p, W) ? delitevX(W) : null);
export const SREDINA_X = 400;
// Delitev in sredina za stran širine W (funkcija 30: velikost strani); pri A4 pokončno DELITEV_X in SREDINA_X.
export const delitevX = (W = 800) => Math.round((W * 0.7) / KARO) * KARO;
export const sredinaX = (W = 800) => Math.round(W / 2 / KARO) * KARO;

// --- predloge strani (funkcija 25): skupna geometrija za zaslon (stran.js risiPapir) in tisk (tisk.js svgStrani) ---
export const CORNELL_X = 240; // stolpec za vprašanja in ključne besede (≈ 30 % širine, kot pri Cornellovi metodi)
export const CORNELL_Y = 900; // povzetek spodaj (≈ 20 % višine)
export const PLAN_X = [20, 150, 560, 680, 780]; // dan | snov in cilj | čas | opravljeno
export const PLAN_Y = 90; // vrh tabele; glava 40, nato 7 dni po 130
export const PLAN_KONEC = PLAN_Y + 40 + 7 * 130;
export const LAB_RAZDELKI = [
  [90, "namen"],
  [210, "pripomocki"],
  [330, "postopek"],
  [510, "meritve"], // meritve in graf na karu (Evklidov zapis tudi tu sede na črte po 30 točk, ne na karo)
  [810, "izracun"],
  [960, "ugotovitve"],
];
// Papir nove strani za stranjo s papirjem p (gumb »+«, nova stran za nalogo, polna stran): Cornellovi zapiski se
// nadaljujejo, za tedenskim planom in poročilom pride stran s črtami (ne nov obrazec z naslovom).
export const naslednjiPapir = (p) => (p === "plan" || p === "lab" ? "crte" : p);
// Napisi predlog v jeziku vmesnika: zvezek.js nastavi prevod (ključ → besedilo); brez njega ni napisov.
let prevodNapisa = () => "";
export const nastaviNapisePredlog = (f) => (prevodNapisa = typeof f === "function" ? f : () => "");
export const napisPredloge = (k) => String(prevodNapisa(k) || "");
// Deli predloge p (točke strani): vrstice [x0, x1, y] (tanke črte za pisanje), mreze { x0, y0, x1, y1 } (karo),
// crte [x0, y0, x1, y1] (okvir, močnejše), napisi { x, y, k (ključ napisa), v (velikost), b (krepko), w (največja
// širina: daljši napis se stisne) }. Vse črte vrstic
// so na večkratnikih CRTE (Evklidov zapis sede nanje kot na papirju s črtami).
export function delePredloge(p, { W = 800, H = 1120 } = {}) {
  const vrstice = [], mreze = [], crte = [], napisi = [];
  const napis = (x, y, k, v, b = 0, w = W - ROB_X - x) => napisi.push({ x, y, k, v, b, w });
  const vrsticeMed = (x0, x1, y0, y1) => {
    for (let y = Math.ceil(y0 / CRTE) * CRTE; y <= y1; y += CRTE) vrstice.push([x0, x1, y]);
  };
  if (p === "cornell") {
    napis(ROB_X, 52, "cornell.tema", 13, 0, 56);
    vrstice.push([80, 500, 56], [590, W - ROB_X, 56]);
    napis(520, 52, "datum", 13, 0, 64);
    vrsticeMed(0, W, 4 * CRTE, CORNELL_Y - CRTE);
    vrsticeMed(0, W, CORNELL_Y + CRTE, H - 10);
    crte.push([0, 3 * CRTE, W, 3 * CRTE], [CORNELL_X, 3 * CRTE, CORNELL_X, CORNELL_Y], [0, CORNELL_Y, W, CORNELL_Y]);
    napis(ROB_X, 3 * CRTE - 8, "cornell.vprasanja", 12, 1, CORNELL_X - ROB_X - 8);
    napis(CORNELL_X + 16, 3 * CRTE - 8, "cornell.zapiski", 12, 1);
    napis(ROB_X, CORNELL_Y + 20, "cornell.povzetek", 12, 1);
  } else if (p === "plan") {
    const [xa, , , , xb] = PLAN_X;
    const glava = PLAN_Y + 40, vrsta = 130, konec = glava + 7 * vrsta;
    napis(xa, 52, "plan.naslov", 20, 1, 480);
    napis(520, 52, "plan.teden", 13, 0, 64);
    vrstice.push([590, xb, 56]);
    for (const x of PLAN_X) crte.push([x, PLAN_Y, x, konec]);
    crte.push([xa, PLAN_Y, xb, PLAN_Y], [xa, glava, xb, glava]);
    ["plan.dan", "plan.snov", "plan.cas", "plan.opravljeno"].forEach((k, j) => napis(PLAN_X[j] + 10, glava - 14, k, 13, 1, PLAN_X[j + 1] - PLAN_X[j] - 16));
    for (let d = 0; d < 7; d++) {
      const y = glava + d * vrsta;
      crte.push([xa, y + vrsta, xb, y + vrsta]);
      napis(xa + 10, y + 26, `plan.d${d + 1}`, 14, 1, PLAN_X[1] - xa - 16);
      for (let k = 1; k <= 3; k++) vrstice.push([PLAN_X[1], PLAN_X[3], y + 10 + 30 * k]);
    }
    napis(xa, konec + 26, "plan.opombe", 13, 1);
    vrstice.push([xa, xb, konec + 60]);
  } else if (p === "lab") {
    napis(ROB_X, 40, "lab.naslov", 20, 1, 480);
    napis(520, 40, "lab.ime", 13, 0, 64);
    napis(ROB_X, 76, "lab.vaja", 13, 0, 100);
    napis(520, 76, "datum", 13, 0, 64);
    vrstice.push([590, W - ROB_X, 44], [130, 500, 80], [590, W - ROB_X, 80]);
    LAB_RAZDELKI.forEach(([y0, k], j) => {
      const y1 = LAB_RAZDELKI[j + 1]?.[0] ?? H;
      crte.push([0, y0, W, y0]);
      napis(ROB_X, y0 + 20, `lab.${k}`, 12, 1);
      if (k === "meritve") mreze.push({ x0: ROB_X, y0: Math.ceil((y0 + CRTE) / KARO) * KARO, x1: W - ROB_X, y1: Math.floor((y1 - 10) / KARO) * KARO });
      else vrsticeMed(0, W, y0 + CRTE, Math.min(y1 - CRTE, H - 10));
    });
  }
  return { vrstice, mreze, crte, napisi };
}
export const IZHODISCE = [400, 560];
// izhodišče koordinatnega sistema na sredini strani W × H (na presečišču kara)
export const izhodisce = (W = 800, H = 1120) => [sredinaX(W), Math.round(H / 2 / KARO) * KARO];
export const PRAG_TOCKE = KARO / 4;
export const PRAG_KOTA = 7; // stopinj

// Krajišče na najbližje presečišče kara, ko je bližje od praga (v obeh smereh); sicer nespremenjeno.
export function pripniTocko([x, y], korak = KARO, prag = PRAG_TOCKE) {
  const gx = Math.round(x / korak) * korak, gy = Math.round(y / korak) * korak;
  return Math.abs(gx - x) <= prag && Math.abs(gy - y) <= prag ? [gx, gy] : [x, y];
}
// Konec b poravna na večkratnik 45° glede na a, ko je kot znotraj praga (dolžina ostane).
export function pripniKot(a, b, prag = PRAG_KOTA) {
  const dx = b[0] - a[0], dy = b[1] - a[1];
  const l = Math.hypot(dx, dy);
  if (!l) return b;
  const kot = (Math.atan2(dy, dx) * 180) / Math.PI;
  const cilj = Math.round(kot / 45) * 45;
  if (Math.abs(kot - cilj) > prag) return b;
  const r = (cilj * Math.PI) / 180;
  const c = [a[0] + l * Math.cos(r), a[1] + l * Math.sin(r)];
  // 0° in 90° točno (brez ostankov zaokroževanja)
  if (cilj % 90 === 0) return cilj % 180 === 0 ? [c[0], a[1]] : [a[0], c[1]];
  return c;
}

export function douglasPeucker(pts, eps) {
  if (pts.length < 3) return pts.slice();
  let dmax = 0, k = 0;
  const a = pts[0], b = pts[pts.length - 1];
  for (let i = 1; i < pts.length - 1; i++) {
    const d = doDaljice(pts[i][0], pts[i][1], a, b);
    if (d > dmax) {
      dmax = d;
      k = i;
    }
  }
  if (dmax <= eps) return [a, b];
  return [...douglasPeucker(pts.slice(0, k + 1), eps).slice(0, -1), ...douglasPeucker(pts.slice(k), eps)];
}

// Ali je poteza približno daljica: tetiva je skoraj tako dolga kot pot, odmik od tetive majhen.
export function jeDaljica(pts) {
  if (pts.length < 2) return false;
  const a = pts[0], b = pts[pts.length - 1];
  const t = Math.hypot(b[0] - a[0], b[1] - a[1]);
  if (t < 8) return false;
  const odmik = Math.max(...pts.map((p) => doDaljice(p[0], p[1], a, b)));
  return t / dolzina(pts) > 0.9 && odmik <= Math.max(4, 0.08 * t);
}

// Ali je poteza približno pravokotnik s stranicami vzporednimi robovom strani: { x0, y0, x1, y1 } ali null.
export function jePravokotnik(pts) {
  if (pts.length < 8) return null;
  const b = okvir(pts);
  if (b.w < 12 || b.h < 12) return null;
  const pot = dolzina(pts);
  const a = pts[0], z = pts[pts.length - 1];
  if (Math.hypot(z[0] - a[0], z[1] - a[1]) > 0.2 * pot) return null; // ni sklenjena
  if (Math.abs(pot - 2 * (b.w + b.h)) > 0.25 * 2 * (b.w + b.h)) return null; // obseg kot okvir (elipsa je krajša)
  // Večina točk leži blizu robu okvirja (pri elipsi ali trikotniku ne).
  const tol = Math.max(5, 0.12 * Math.min(b.w, b.h));
  const blizu = pts.filter(([x, y]) => Math.min(Math.abs(x - b.x0), Math.abs(x - b.x1), Math.abs(y - b.y0), Math.abs(y - b.y1)) <= tol).length;
  if (blizu / pts.length < 0.85) return null;
  // Oglišča (Douglas–Peucker): 4 vogali (sklenjena poteza ima še ponovljen začetek).
  const v = douglasPeucker(pts, Math.max(4, 0.08 * Math.min(b.w, b.h)));
  if (v.length < 4 || v.length > 7) return null;
  // vogali lika so v vogalih okvirja (trapez, paralelogram in »hiša« niso pravokotnik; funkcija 21)
  const o = ogliscaLika(pts, Math.max(4, 0.06 * Math.max(b.w, b.h)));
  const tolV = Math.max(6, 0.15 * Math.min(b.w, b.h));
  const vogali = [[b.x0, b.y0], [b.x1, b.y0], [b.x1, b.y1], [b.x0, b.y1]];
  if (o.length !== 4 || !vogali.every(([x, y]) => o.some((q) => Math.hypot(q[0] - x, q[1] - y) <= tolV))) return null;
  return { x0: b.x0, y0: b.y0, x1: b.x1, y1: b.y1 };
}

// Sklenjena poteza: konec blizu začetka (≤ 20 % poti).
const sklenjena = (pts) => {
  const a = pts[0], z = pts[pts.length - 1];
  return Math.hypot(z[0] - a[0], z[1] - a[1]) <= 0.2 * dolzina(pts);
};

// Ali je poteza približno trikotnik: tri oglišča (Douglas–Peucker), vse točke blizu stranic. [[x, y] × 3] ali null.
export function jeTrikotnik(pts) {
  if (pts.length < 8) return null;
  const b = okvir(pts);
  if (Math.max(b.w, b.h) < 16 || !sklenjena(pts)) return null;
  const eps = Math.max(4, 0.08 * Math.max(b.w, b.h));
  let v = douglasPeucker(pts, eps);
  // ponovljen začetek in oglišče na stiku začetka s koncem (poteza se začne sredi stranice)
  if (v.length > 1 && Math.hypot(v[0][0] - v[v.length - 1][0], v[0][1] - v[v.length - 1][1]) < 2 * eps) v = v.slice(0, -1);
  const kot = (i) => {
    const [p, q, r] = [v[(i + v.length - 1) % v.length], v[i], v[(i + 1) % v.length]];
    const a1 = Math.atan2(p[1] - q[1], p[0] - q[0]), a2 = Math.atan2(r[1] - q[1], r[0] - q[0]);
    const d = Math.abs(a1 - a2) % (2 * Math.PI);
    return Math.min(d, 2 * Math.PI - d);
  };
  // oglišča s skoraj iztegnjenim kotom (> 160°) niso oglišča
  for (let k = 0; k < 3 && v.length > 3; k++) {
    const i = v.findIndex((_, i) => kot(i) > (160 * Math.PI) / 180);
    if (i < 0) break;
    v = v.filter((_, j) => j !== i);
  }
  if (v.length !== 3) return null;
  const [A, B, C] = v;
  const ploscina = Math.abs((B[0] - A[0]) * (C[1] - A[1]) - (C[0] - A[0]) * (B[1] - A[1])) / 2;
  const obseg = Math.hypot(B[0] - A[0], B[1] - A[1]) + Math.hypot(C[0] - B[0], C[1] - B[1]) + Math.hypot(A[0] - C[0], A[1] - C[1]);
  if (ploscina < 0.02 * obseg * obseg) return null; // presploščen (skoraj daljica)
  const tol = Math.max(5, 0.1 * Math.max(b.w, b.h));
  const odmik = (x, y) => Math.min(doDaljice(x, y, A, B), doDaljice(x, y, B, C), doDaljice(x, y, C, A));
  if (pts.filter(([x, y]) => odmik(x, y) <= tol).length / pts.length < 0.9) return null;
  return v.map(([x, y]) => [x, y]);
}

// Ali je poteza približno krog: { x, y, r } ali null. Središče in polmer po najmanjših kvadratih (Kåsa), točke
// enakomerno okrog središča (elipsa, jajce in lok niso krog).
export function jeKrog(pts) {
  if (pts.length < 12) return null;
  const b = okvir(pts);
  if (Math.min(b.w, b.h) < 12 || !sklenjena(pts)) return null;
  if (b.w / b.h > 1.3 || b.h / b.w > 1.3) return null;
  // x² + y² + Dx + Ey + F = 0 (normalne enačbe, točke premaknjene v središče okvirja zaradi natančnosti)
  const cx0 = (b.x0 + b.x1) / 2, cy0 = (b.y0 + b.y1) / 2;
  let sxx = 0, sxy = 0, syy = 0, sx = 0, sy = 0, sxz = 0, syz = 0, sz = 0;
  const n = pts.length;
  for (const [px, py] of pts) {
    const x = px - cx0, y = py - cy0, z = x * x + y * y;
    sxx += x * x, sxy += x * y, syy += y * y, sx += x, sy += y, sxz += x * z, syz += y * z, sz += z;
  }
  const M = [[sxx, sxy, sx], [sxy, syy, sy], [sx, sy, n]], R = [-sxz, -syz, -sz];
  const det = (m) => m[0][0] * (m[1][1] * m[2][2] - m[1][2] * m[2][1]) - m[0][1] * (m[1][0] * m[2][2] - m[1][2] * m[2][0]) + m[0][2] * (m[1][0] * m[2][1] - m[1][1] * m[2][0]);
  const d = det(M);
  if (!d) return null;
  const [D, E, F] = [0, 1, 2].map((k) => det(M.map((vr, i) => vr.map((v, j) => (j === k ? R[i] : v)))) / d);
  const x = cx0 - D / 2, y = cy0 - E / 2, r = Math.sqrt(D * D / 4 + E * E / 4 - F);
  if (!Number.isFinite(r) || r < 6) return null;
  const razdalje = pts.map(([px, py]) => Math.hypot(px - x, py - y));
  if (Math.max(...razdalje.map((v) => Math.abs(v - r))) > Math.max(2.5, 0.12 * r)) return null;
  // mnogokotnik (kvadrat, šestkotnik, osemkotnik) ima ravne stranice: pri odmiku eps ga Douglas–Peucker opiše z
  // njegovimi oglišči, krog pa potrebuje vsaj π / acos(1 − eps / r) oglišč
  const eps = Math.max(1.5, 0.05 * r);
  const v = douglasPeucker(pts, eps);
  const najmanj = Math.ceil(Math.PI / Math.acos(Math.max(-1, 1 - eps / r)));
  if (v.length - 1 < najmanj - 1) return null;
  // obkroži skoraj vse: koti točk pokrijejo vsaj 330°
  const koti = pts.map(([px, py]) => Math.atan2(py - y, px - x)).sort((p, q) => p - q);
  let vrzel = 2 * Math.PI - (koti[koti.length - 1] - koti[0]);
  for (let i = 1; i < koti.length; i++) vrzel = Math.max(vrzel, koti[i] - koti[i - 1]);
  if (vrzel > Math.PI / 6) return null;
  return { x, y, r };
}
const TOCK_KROGA = 72;

// Oglišča sklenjenega lika (Douglas–Peucker): brez ponovljenega začetka in brez skoraj iztegnjenih kotov (> 160°).
function ogliscaLika(pts, eps) {
  let v = douglasPeucker(pts, eps);
  if (v.length > 1 && Math.hypot(v[0][0] - v[v.length - 1][0], v[0][1] - v[v.length - 1][1]) < 2 * eps) v = v.slice(0, -1);
  const kot = (i) => {
    const [p, q, r] = [v[(i + v.length - 1) % v.length], v[i], v[(i + 1) % v.length]];
    const a1 = Math.atan2(p[1] - q[1], p[0] - q[0]), a2 = Math.atan2(r[1] - q[1], r[0] - q[0]);
    const d = Math.abs(a1 - a2) % (2 * Math.PI);
    return Math.min(d, 2 * Math.PI - d);
  };
  for (let k = 0; k < 8 && v.length > 3; k++) {
    const i = v.findIndex((_, i) => kot(i) > (160 * Math.PI) / 180);
    if (i < 0) break;
    v = v.filter((_, j) => j !== i);
  }
  return v.map(([x, y]) => [x, y]);
}

// Ali je poteza približno mnogokotnik s 4–8 oglišči (nagnjen štirikotnik, peterokotnik, šestkotnik …): oglišča ali
// null. Vse točke blizu stranic, nobena stranica ni drobna (krivulja ni mnogokotnik z mnogo kratkimi stranicami).
export function jeMnogokotnik(pts) {
  if (pts.length < 12) return null;
  const b = okvir(pts);
  if (Math.max(b.w, b.h) < 24 || Math.min(b.w, b.h) < 8 || !sklenjena(pts)) return null;
  const eps = Math.max(4, 0.06 * Math.max(b.w, b.h));
  const v = ogliscaLika(pts, eps);
  if (v.length < 4 || v.length > 8) return null;
  const n = v.length;
  const str = v.map((p, i) => Math.hypot(v[(i + 1) % n][0] - p[0], v[(i + 1) % n][1] - p[1]));
  // konec mora biti res pri začetku (»4« ali »A« v eni potezi nista lik s stranico, ki je ni)
  const vrzel = Math.hypot(pts[0][0] - pts[pts.length - 1][0], pts[0][1] - pts[pts.length - 1][1]);
  if (vrzel > Math.max(2 * eps, 0.3 * Math.min(...str))) return null;
  const obseg = str.reduce((a, c) => a + c, 0);
  if (Math.min(...str) < Math.max(8, 0.5 * (obseg / n) * (n > 5 ? 0.6 : 0.5))) return null;
  const tol = Math.max(4, 0.07 * Math.max(b.w, b.h));
  const odmik = (x, y) => Math.min(...v.map((p, i) => doDaljice(x, y, p, v[(i + 1) % n])));
  const odmiki = pts.map(([x, y]) => odmik(x, y));
  if (odmiki.filter((d) => d <= tol).length / pts.length < 0.9) return null;
  // stranice so ravne: povprečen odmik od njih je majhen (krog ali elipsa ima loke med oglišči, odmik ~⅓ eps)
  if (odmiki.reduce((a, d) => a + d, 0) / pts.length > Math.max(0.25 * eps, 1.2)) return null;
  // obseg lika je blizu dolžini poteze (ni spirala ali dvojna zanka)
  if (Math.abs(dolzina(pts) - obseg) > 0.25 * obseg) return null;
  return ravneStranice(pts, v);
}

// Stranice lika iz točk poteze (premica skozi točke vsake stranice, brez konca ob ogliščih), smer blizu 0°, 45° ali
// 90° se poravna; oglišča so presečišča sosednjih premic (skoraj vzporedni sosednji stranici: prvotno oglišče).
function ravneStranice(pts, v) {
  const n = v.length;
  const premice = v.map((A, i) => {
    const B = v[(i + 1) % n], l = Math.hypot(B[0] - A[0], B[1] - A[1]);
    const t = pts.filter(([x, y]) => {
      if (Math.min(Math.hypot(x - A[0], y - A[1]), Math.hypot(x - B[0], y - B[1])) < 0.15 * l) return false;
      const d = doDaljice(x, y, A, B);
      return v.every((P, j) => j === i || doDaljice(x, y, P, v[(j + 1) % n]) >= d);
    });
    let cx, cy, kot;
    if (t.length >= 3) {
      cx = t.reduce((a, p) => a + p[0], 0) / t.length;
      cy = t.reduce((a, p) => a + p[1], 0) / t.length;
      let sxx = 0, syy = 0, sxy = 0;
      for (const [x, y] of t) (sxx += (x - cx) ** 2), (syy += (y - cy) ** 2), (sxy += (x - cx) * (y - cy));
      kot = 0.5 * Math.atan2(2 * sxy, sxx - syy);
    } else [cx, cy, kot] = [(A[0] + B[0]) / 2, (A[1] + B[1]) / 2, Math.atan2(B[1] - A[1], B[0] - A[0])];
    const st = (kot * 180) / Math.PI, cilj = Math.round(st / 45) * 45;
    if (Math.abs(st - cilj) <= PRAG_KOTA) kot = (cilj * Math.PI) / 180;
    return { cx, cy, dx: Math.cos(kot), dy: Math.sin(kot) };
  });
  return v.map((P, i) => {
    const a = premice[(i + n - 1) % n], b = premice[i];
    const det = a.dx * b.dy - a.dy * b.dx;
    if (Math.abs(det) < 0.2) return P;
    const s = ((b.cx - a.cx) * b.dy - (b.cy - a.cy) * b.dx) / det;
    const Q = [a.cx + s * a.dx, a.cy + s * a.dy];
    // presečišče daleč od narisanega oglišča (ostra konica): prvotno oglišče
    return Math.hypot(Q[0] - P[0], Q[1] - P[1]) > 0.25 * Math.hypot(b.cx - a.cx, b.cy - a.cy) + 6 ? P : Q;
  });
}

// Ali je poteza približno elipsa (tudi nagnjena): { x, y, a, b, kot } ali null. Smer osi iz kovariance točk (glavne
// osi), polosi iz okvirja v tej smeri; točke morajo ležati blizu elipse in jo obkrožiti (lok ali jajce ne).
export function jeElipsa(pts) {
  if (pts.length < 16 || !sklenjena(pts)) return null;
  const n = pts.length;
  const mx = pts.reduce((s, p) => s + p[0], 0) / n, my = pts.reduce((s, p) => s + p[1], 0) / n;
  let sxx = 0, syy = 0, sxy = 0;
  for (const [x, y] of pts) (sxx += (x - mx) ** 2), (syy += (y - my) ** 2), (sxy += (x - mx) * (y - my));
  const kot = 0.5 * Math.atan2(2 * sxy, sxx - syy);
  const c = Math.cos(kot), sn = Math.sin(kot);
  const uv = pts.map(([x, y]) => [(x - mx) * c + (y - my) * sn, -(x - mx) * sn + (y - my) * c]);
  const u0 = Math.min(...uv.map((p) => p[0])), u1 = Math.max(...uv.map((p) => p[0]));
  const v0 = Math.min(...uv.map((p) => p[1])), v1 = Math.max(...uv.map((p) => p[1]));
  const a = (u1 - u0) / 2, b = (v1 - v0) / 2;
  if (Math.min(a, b) < 6) return null;
  const cu = (u0 + u1) / 2, cv = (v0 + v1) / 2;
  const r = uv.map(([u, v]) => Math.hypot((u - cu) / a, (v - cv) / b));
  if (Math.max(...r.map((q) => Math.abs(q - 1))) > 0.22) return null;
  if (r.filter((q) => Math.abs(q - 1) <= 0.12).length / n < 0.9) return null;
  const koti = uv.map(([u, v]) => Math.atan2((v - cv) / b, (u - cu) / a)).sort((p, q) => p - q);
  let vrzel = 2 * Math.PI - (koti[n - 1] - koti[0]);
  for (let i = 1; i < n; i++) vrzel = Math.max(vrzel, koti[i] - koti[i - 1]);
  if (vrzel > Math.PI / 5) return null;
  // povprečna razdalja točk od elipse (približno), za primerjavo z mnogokotnikom
  const odmik = (r.reduce((s, q) => s + Math.abs(q - 1), 0) / n) * Math.sqrt(a * b);
  return { x: mx + cu * c - cv * sn, y: my + cu * sn + cv * c, a, b, kot, odmik };
}

// Ali je poteza puščica (vektor) v eni potezi: daljica od A do B, nato krak konice, nazaj v B in drugi krak.
// { od, do, krak } ali null (krak: povprečna dolžina krakov).
export function jePuscica(pts) {
  if (pts.length < 8 || sklenjena(pts)) return null;
  const b = okvir(pts);
  const v = douglasPeucker(pts, Math.max(3, 0.04 * Math.max(b.w, b.h)));
  if (v.length < 5 || v.length > 6) return null;
  // [A, B, C, B', D] (ali z enim odvečnim ogliščem ob B')
  const [A, B, C] = v;
  const D = v[v.length - 1], B2 = v.length === 6 ? (Math.hypot(v[3][0] - B[0], v[3][1] - B[1]) < Math.hypot(v[4][0] - B[0], v[4][1] - B[1]) ? v[3] : v[4]) : v[3];
  const d = (p, q) => Math.hypot(q[0] - p[0], q[1] - p[1]);
  const L = d(A, B);
  if (L < 24) return null;
  const kc = d(B, C), kd = d(B2, D);
  if (d(B, B2) > Math.max(6, 0.35 * Math.min(kc, kd))) return null;
  if (Math.min(kc, kd) < Math.max(5, 0.06 * L) || Math.max(kc, kd) > 0.6 * L) return null;
  // kraka gresta nazaj proti A (kot z daljico 12°–70°), vsak na svojo stran daljice
  const kot = (p, q) => {
    const a1 = Math.atan2(A[1] - B[1], A[0] - B[0]), a2 = Math.atan2(q[1] - p[1], q[0] - p[0]);
    const x = Math.abs(a1 - a2) % (2 * Math.PI);
    return (Math.min(x, 2 * Math.PI - x) * 180) / Math.PI;
  };
  const kc1 = kot(B, C), kd1 = kot(B2, D);
  if (kc1 < 12 || kc1 > 70 || kd1 < 12 || kd1 > 70) return null;
  const stran = (q) => Math.sign((B[0] - A[0]) * (q[1] - A[1]) - (B[1] - A[1]) * (q[0] - A[0]));
  if (stran(C) === stran(D)) return null;
  return { od: [A[0], A[1]], do: [B[0], B[1]], krak: (kc + kd) / 2 };
}
const KOT_KONICE = (28 * Math.PI) / 180;
// Točke puščice za risanje z ravno črto: A, B, krak, B, krak.
export function tockePuscice(A, B, krak) {
  const l = Math.hypot(B[0] - A[0], B[1] - A[1]) || 1;
  const k = Math.max(8, Math.min(krak, 0.4 * l));
  const smer = Math.atan2(A[1] - B[1], A[0] - B[0]);
  const krakT = (z) => [B[0] + k * Math.cos(smer + z), B[1] + k * Math.sin(smer + z)];
  return [A, B, krakT(KOT_KONICE), B, krakT(-KOT_KONICE)];
}
const ploscinaLika = (v) => Math.abs(v.reduce((s, p, i) => s + p[0] * v[(i + 1) % v.length][1] - v[(i + 1) % v.length][0] * p[1], 0)) / 2;

// Ravna oblika iz poteze: { vrsta: "daljica" | "pravokotnik" | "trikotnik" | "krog" | "mnogokotnik" | "elipsa" |
// "puscica", pts: [[x, y], …] } ali null.
// karo: pripni na presečišča oziroma črte kara.
export function ravnaOblika(pts, { karo = false } = {}) {
  const p = pts.map(([x, y]) => [x, y]);
  // krog najprej (jePravokotnik bi sprejel majhen krog), nato trikotnik (majhen trikotnik bi bil »pravokotnik«)
  const k = jeKrog(p);
  if (k) {
    let { x, y, r } = k;
    // na karu središče na presečišče in polmer na cele kvadratke, ko sta blizu
    if (karo) {
      [x, y] = pripniTocko([x, y]);
      const rk = Math.round(r / KARO) * KARO;
      if (rk && Math.abs(rk - r) <= Math.min(PRAG_TOCKE, 0.08 * r)) r = rk;
    }
    return { vrsta: "krog", pts: Array.from({ length: TOCK_KROGA + 1 }, (_, i) => [x + r * Math.cos((i / TOCK_KROGA) * 2 * Math.PI), y + r * Math.sin((i / TOCK_KROGA) * 2 * Math.PI)]) };
  }
  const t = jeTrikotnik(p);
  if (t) {
    // na karu oglišča na presečišča, razen če bi se trikotnik sesedel (dve oglišči v isto presečišče)
    const pp = karo ? t.map((o) => pripniTocko(o)) : t;
    const ploscina = ([A, B, C]) => Math.abs((B[0] - A[0]) * (C[1] - A[1]) - (C[0] - A[0]) * (B[1] - A[1])) / 2;
    const v = ploscina(pp) >= 0.5 * ploscina(t) ? pp : t;
    return { vrsta: "trikotnik", pts: [...v, v[0]] };
  }
  const r = jePravokotnik(p);
  if (r) {
    let { x0, y0, x1, y1 } = r;
    if (karo) {
      x0 = Math.round(x0 / KARO) * KARO;
      y0 = Math.round(y0 / KARO) * KARO;
      x1 = Math.max(x0 + KARO, Math.round(x1 / KARO) * KARO);
      y1 = Math.max(y0 + KARO, Math.round(y1 / KARO) * KARO);
    }
    return { vrsta: "pravokotnik", pts: [[x0, y0], [x1, y0], [x1, y1], [x0, y1], [x0, y0]] };
  }
  // elipsa ali mnogokotnik: srednje velika elipsa ima pri tresoči roki 6–8 »oglišč«, pravilen šestkotnik je skoraj
  // elipsa; ko ustrezata oba, zmaga tisti, ki se točkam bolje prilega
  const e = jeElipsa(p);
  let m = jeMnogokotnik(p);
  if (m && e) {
    const odmikLika = p.reduce((s, [x, y]) => s + Math.min(...m.map((q, i) => doDaljice(x, y, q, m[(i + 1) % m.length]))), 0) / p.length;
    if (e.odmik <= odmikLika) m = null;
  }
  if (m) {
    // na karu vsa oglišča na presečišča ali nobeno (sicer stranice niso več vzporedne), lik se ne sme sesesti
    const pp = m.map((o) => pripniTocko(o));
    const vsa = karo && pp.every((q, i) => q[0] !== m[i][0] || q[1] !== m[i][1] || (q[0] % KARO === 0 && q[1] % KARO === 0));
    const v = vsa && ploscinaLika(pp) >= 0.7 * ploscinaLika(m) && new Set(pp.map(String)).size === pp.length ? pp : m;
    return { vrsta: "mnogokotnik", pts: [...v, v[0]] };
  }
  if (e && !m) {
    let { x, y, a, b, kot } = e;
    // skoraj vodoravna ali navpična elipsa se poravna (osi vzporedni robovom strani)
    const st = ((kot * 180) / Math.PI + 180) % 90;
    if (st <= PRAG_KOTA || st >= 90 - PRAG_KOTA) kot = Math.round(kot / (Math.PI / 2)) * (Math.PI / 2);
    if (karo) {
      [x, y] = pripniTocko([x, y]);
      const na = (r) => {
        const rk = Math.round(r / KARO) * KARO;
        return rk && Math.abs(rk - r) <= Math.min(PRAG_TOCKE, 0.1 * r) ? rk : r;
      };
      if (kot % (Math.PI / 2) === 0) (a = na(a)), (b = na(b));
    }
    const c = Math.cos(kot), sn = Math.sin(kot);
    return {
      vrsta: "elipsa",
      pts: Array.from({ length: TOCK_KROGA + 1 }, (_, i) => {
        const t = (i / TOCK_KROGA) * 2 * Math.PI, u = a * Math.cos(t), w = b * Math.sin(t);
        return [x + u * c - w * sn, y + u * sn + w * c];
      }),
    };
  }
  const u = jePuscica(p);
  if (u) {
    const [A, B] = daljica(u.od, u.do, { karo });
    return { vrsta: "puscica", pts: tockePuscice(A, B, u.krak) };
  }
  if (!jeDaljica(p)) return null;
  return { vrsta: "daljica", pts: daljica(p[0], p[p.length - 1], { karo }) };
}
// Daljica od a do b s pripenjanjem (tudi ko učenec po prepoznavi še premika konec).
export function daljica(a, b, { karo = false } = {}) {
  const A = karo ? pripniTocko(a) : a;
  let B = pripniKot(A, b);
  if (karo) B = pripniTocko(B);
  return [A, B];
}

// Ravnilo: { x, y } središče, kot v radianih, dolžina in širina (v točkah strani).
export const RAVNILO = { dolzina: 640, sirina: 64 };
// Robova ravnila kot daljici (zgornji, spodnji glede na smer ravnila).
export function robovaRavnila(rv) {
  const c = Math.cos(rv.kot), s = Math.sin(rv.kot);
  const hl = (rv.dolzina ?? RAVNILO.dolzina) / 2, hs = (rv.sirina ?? RAVNILO.sirina) / 2;
  const tocka = (u, v) => [rv.x + u * c - v * s, rv.y + u * s + v * c];
  return [
    [tocka(-hl, -hs), tocka(hl, -hs)],
    [tocka(-hl, hs), tocka(hl, hs)],
  ];
}
// Ali je točka na ravnilu (za premik s prsti).
export function naRavnilu([x, y], rv, rob = 0) {
  const c = Math.cos(rv.kot), s = Math.sin(rv.kot);
  const u = (x - rv.x) * c + (y - rv.y) * s, v = -(x - rv.x) * s + (y - rv.y) * c;
  return Math.abs(u) <= (rv.dolzina ?? RAVNILO.dolzina) / 2 + rob && Math.abs(v) <= (rv.sirina ?? RAVNILO.sirina) / 2 + rob;
}
// Poteza ob robu ravnila: daljica vzdolž bližjega roba od prve do zadnje projekcije točk; null, ko se začne dlje od praga.
export function obRavnilu(pts, rv, prag = 18) {
  if (!pts.length) return null;
  const [x, y] = pts[0];
  const robova = robovaRavnila(rv).map(([a, b]) => ({ a, b, d: doDaljice(x, y, a, b) }));
  const r = robova[0].d <= robova[1].d ? robova[0] : robova[1];
  if (r.d > prag) return null;
  const dx = r.b[0] - r.a[0], dy = r.b[1] - r.a[1];
  const l2 = dx * dx + dy * dy;
  let t0 = Infinity, t1 = -Infinity;
  for (const p of pts) {
    const k = ((p[0] - r.a[0]) * dx + (p[1] - r.a[1]) * dy) / l2;
    t0 = Math.min(t0, k);
    t1 = Math.max(t1, k);
  }
  const at = (k) => [r.a[0] + k * dx, r.a[1] + k * dy];
  // Smer poteze ohranimo (začetek pri prvi točki).
  const k0 = ((pts[0][0] - r.a[0]) * dx + (pts[0][1] - r.a[1]) * dy) / l2;
  return Math.abs(k0 - t0) <= Math.abs(k0 - t1) ? [at(t0), at(t1)] : [at(t1), at(t0)];
}
// Kot ravnila ob vrtenju: pripne na večkratnik 15°, ko je blizu (±3°).
export function pripniKotRavnila(kot) {
  const st = (kot * 180) / Math.PI;
  const c = Math.round(st / 15) * 15;
  return Math.abs(st - c) <= 3 ? (c * Math.PI) / 180 : kot;
}

// Šestilo in kotomer (ideja 11). Mere v točkah sveta; 1 mm = KARO / 5 (kvadratek 5 mm).
export const MM = KARO / 5;
export const SESTILO = { r: 30 * MM, rob: 22 }; // privzet razpon 3 cm; rob: dosežek prsta v točkah zaslona
export const KOTOMER = { r: 40 * MM }; // polkrog s polmerom 4 cm
// Razpon šestila na cel milimeter, najmanj 2 mm.
export const pripniRazpon = (r) => Math.max(2 * MM, Math.round(r / MM) * MM);
// Poteza ob šestilu: začne se blizu kroga z razponom šestila; postane lok na tem krogu od prvega kota v smeri, kamor
// je šlo pisalo (skupni zasuk, največ cel krog). [[x, y], …] ali null.
export function obSestilu(pts, s, prag = 18) {
  if (!pts.length || Math.abs(Math.hypot(pts[0][0] - s.x, pts[0][1] - s.y) - s.r) > prag) return null;
  const a0 = Math.atan2(pts[0][1] - s.y, pts[0][0] - s.x);
  let a = a0, zasuk = 0;
  for (const [x, y] of pts.slice(1)) {
    if (Math.hypot(x - s.x, y - s.y) < 1e-6) continue;
    const b = Math.atan2(y - s.y, x - s.x);
    let d = b - a;
    d -= 2 * Math.PI * Math.round(d / (2 * Math.PI));
    zasuk += d;
    a = b;
  }
  zasuk = Math.max(-2 * Math.PI, Math.min(2 * Math.PI, zasuk));
  const n = Math.max(2, Math.ceil(Math.abs(zasuk) / (Math.PI / 90)) + 1); // točka na 2°
  return Array.from({ length: n }, (_, i) => {
    const t = a0 + (zasuk * i) / (n - 1);
    return [s.x + s.r * Math.cos(t), s.y + s.r * Math.sin(t)];
  });
}
// Ročaj šestila (konica s svinčnikom) je desno od središča na razponu.
export const rocajSestila = (s) => [s.x + s.r, s.y];
// Kotomer { x, y, kot }: središče na sredini osnovnice, osnovnica v smeri kot, polkrog nad njo. Stopinje od osnovnice
// v nasprotni smeri urinega kazalca (kot na papirju), 0–360.
function vKotomer([x, y], k) {
  const c = Math.cos(k.kot), s = Math.sin(k.kot);
  return [(x - k.x) * c + (y - k.y) * s, -(x - k.x) * s + (y - k.y) * c];
}
export function kotKotomera(p, k) {
  const [u, v] = vKotomer(p, k);
  const st = (Math.atan2(-v, u) * 180) / Math.PI;
  return st < 0 ? (st + 360) % 360 : st;
}
export function naKotomeru(p, k, rob = 0) {
  const [u, v] = vKotomer(p, k);
  return v <= rob && Math.hypot(u, v) <= KOTOMER.r + rob;
}
// Poteza iz središča kotomera: poltrak pod celo stopinjo (smer najdaljše točke), dolg do nje.
// { pts: [[x, y], [x, y]], stopinje } ali null, ko se ne začne pri središču.
export function obKotomeru(pts, k, prag = 18) {
  if (!pts.length || Math.hypot(pts[0][0] - k.x, pts[0][1] - k.y) > prag) return null;
  let z = pts[0], dz = 0;
  for (const p of pts) {
    const d = Math.hypot(p[0] - k.x, p[1] - k.y);
    if (d > dz) (z = p), (dz = d);
  }
  if (dz < 1) return { pts: [[k.x, k.y], [k.x, k.y]], stopinje: null };
  const st = Math.round(kotKotomera(z, k)) % 360;
  const a = k.kot - (st * Math.PI) / 180;
  return { pts: [[k.x, k.y], [k.x + dz * Math.cos(a), k.y + dz * Math.sin(a)]], stopinje: st };
}
