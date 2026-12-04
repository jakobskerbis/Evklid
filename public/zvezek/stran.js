// Zvezek: risalni pogon (strani, poteze, povečava in premik, pisalo in prst, radirka, »zadrži za ravno«, ravnilo,
// razveljavi in ponovi). Strani so ena pod drugo (800 × 1120 točk); kamera { x, y, s } preslika točke v zaslon.
// Dve platni velikosti zaslona: osnova (papir, predloga, shranjene poteze; ponovni izris samo vidnih strani in potez)
// in sveže (poteza, ki jo učenec ravno piše). Končana poteza se na osnovo doriše, cel izris samo ob premiku kamere,
// razveljavitvi, brisanju in označevalniku (ta je pod črnilom).
//
// Pisalo in prst (kot public/crnilo.js, ki tega dela ne izvaža; skupna pomožna funkcija je predlagana za poznejši PR):
// - ko naprava enkrat zazna pisalo, prsti 3 dni ne pišejo (isti ključ »evklid.pisalo«), ampak premikajo in povečujejo;
// - dotik dlani pred pisalom se zavrže, prst tik ob pisalu (1,5 s) se prezre;
// - brez pisala piše en prst, dva prsta premikata in povečujeta (drugi prst v prvih 250 ms potezo prekliče);
// - dvojni dotik s prstom (ko piše pisalo) zamenja pero in radirko (Safari dvojnega tapa Apple Pencila ne sporoči).
import { isScratch, scratchVictims } from "../crnilo.js";
import { urediDiagram } from "./diagram.js";
import { mereStrani, FORMATI, barvaHex, OZN_BARVA, TRAK_BARVA, obris, zadene, okvir, zgladi, polmer, razdeli, razrezi, MAX_POTEZ, zapolnljiva, POLNILO_ALFA } from "./poteza.js";
import { KARO, CRTE, delitevX, sredinaX, izhodisce, imaDelitev, crtaDelitve, vrstaPapirja, PREDLOGE_STRANI, delePredloge, napisPredloge, ravnaOblika, daljica, obRavnilu, naRavnilu, pripniKotRavnila, RAVNILO, pripniTocko, MM, SESTILO, KOTOMER, pripniRazpon, obSestilu, rocajSestila, naKotomeru, obKotomeru } from "./oblike.js";
import { izbrane, zEksponenti, okvirIzbora, zankaPri, DOTIK, ROB_IZBORA, premakni, okvirPo, omejiPremik, faktor, naRocaju, vOkvirju, mestoLepljenja } from "./laso.js";
import { vIzboru, premakniOznako } from "./oznake.js";

const PEN_KEY = "evklid.pisalo";
const PEN_DAYS = 3;
const RAZMIK = 28; // med stranmi (točke)
const DRZI_MS = 480; // »zadrži za ravno«
const DRGNI = 60; // radirka zbriše graf Evklida, ko po njem podrgne toliko točk strani (3 kvadratki)
const DOTIK_TOCKE = 12; // dotik na grafu zadene posebno točko do toliko zaslonskih točk stran (ideja 7)
export function pisaloZnano() {
  try {
    return Date.now() - Number(localStorage.getItem(PEN_KEY)) < PEN_DAYS * 864e5;
  } catch {
    return false;
  }
}
// Samo pisalo (ideja 18): učenčeva izbira na tej napravi. »samo«: prst nikoli ne piše (tudi preden naprava zazna
// pisalo), »prst«: prst vedno piše (dlan tik ob pisalu se še vedno prezre); brez izbire velja samodejno (zgoraj).
const NACIN_KEY = "evklid.pisalo.nacin";
const nacinPisala = () => {
  try {
    const n = localStorage.getItem(NACIN_KEY);
    return n === "samo" || n === "prst" ? n : "";
  } catch {
    return "";
  }
};
const zacetnoSamoPisalo = () => (nacinPisala() === "samo" ? true : nacinPisala() === "prst" ? false : pisaloZnano());
const zabeleziPisalo = () => {
  try {
    localStorage.setItem(PEN_KEY, String(Date.now()));
  } catch {}
};
// graf, namig (ideja 3), tabela (ideja 8), naloga (ideja 12) in foto (ideja 13) so okvirji z levim zgornjim kotom (x, y);
// ostali so vrstica s sredino na y (tudi izvoz v PDF, public/zvezek/tisk.js)
export const okvirni = (p) => p.vrsta === "graf" || p.vrsta === "namig" || p.vrsta === "tabela" || p.vrsta === "naloga" || p.vrsta === "foto" || p.vrsta === "vaja";

// --- izris ---
function potZaPotezo(s) {
  if (s._pot) return s._pot;
  const p = new Path2D();
  if (s.o === "pero" && !s.r) {
    // Obris s krivuljami skozi razpolovišča: gladek rob brez ostrih vogalov.
    const o = obris(s);
    const n = o.length;
    const sr = (a, b) => [(a[0] + b[0]) / 2, (a[1] + b[1]) / 2];
    const z = sr(o[n - 1], o[0]);
    p.moveTo(z[0], z[1]);
    for (let i = 0; i < n; i++) {
      const m = sr(o[i], o[(i + 1) % n]);
      p.quadraticCurveTo(o[i][0], o[i][1], m[0], m[1]);
    }
    p.closePath();
  } else {
    s.pts.forEach(([x, y], i) => (i ? p.lineTo(x, y) : p.moveTo(x, y)));
    if (s.pts.length === 1) p.lineTo(s.pts[0][0] + 0.01, s.pts[0][1]);
  }
  s._pot = p;
  return p;
}
export const pozabiPot = (s) => {
  delete s._pot;
  s.okvir = okvir(s.pts);
};
// Način E-papir (j 3. 12. 2026, kartica »Da, kot na sliki«): e-bralniki (Boox, …) kažejo le sivine, svetlo sivo
// skoraj izbrišejo. Črnilo je črno (grafit temno siv), označevalnik svetlo siv, kvadratki in črte temnejši, list bel.
// Shranjene barve ostanejo (na barvnem zaslonu se pokažejo kot prej). Izbira je na napravi (zvezek.js).
let epapir = false;
export const nastaviEpapir = (da) => (epapir = !!da);
export const jeEpapir = () => epapir;
const EP_BARVE = { grafit: "#4a4a4a" };
// Barva papirja (funkcija 26): izbira na tej napravi, le na zaslonu (tisk, PDF in prepis rokopisa ostanejo na belem).
// Na temnem papirju se temno črnilo pokaže svetlo (isti odtenek, obrnjena svetlost), shranjene barve ostanejo.
export const BARVE_PAPIRJA = Object.freeze({ kremen: "#fffefb", bel: "#ffffff", rumen: "#fbf3d5", temen: "#1d2330" });
let papir = "kremen";
export const nastaviPapir = (p) => (papir = Object.hasOwn(BARVE_PAPIRJA, p) ? p : "kremen");
export const jePapirTemen = () => papir === "temen" && !epapir;
export const papirZdaj = () => papir;
const svetlo = new Map();
// temno črnilo svetlo za temen papir: svetlost L → max(L, 0,92 − 0,6 L) v prostoru HSL (črno → skoraj belo)
export function crniloNaTemnem(hex) {
  if (svetlo.has(hex)) return svetlo.get(hex);
  const m = /^#?([0-9a-f]{6})$/i.exec(hex || "");
  if (!m) return hex;
  const n = parseInt(m[1], 16);
  const [r, g, b] = [(n >> 16) & 255, (n >> 8) & 255, n & 255].map((v) => v / 255);
  const mx = Math.max(r, g, b), mn = Math.min(r, g, b), l = (mx + mn) / 2, d = mx - mn;
  const s = d === 0 ? 0 : d / (1 - Math.abs(2 * l - 1));
  let h = 0;
  if (d) h = mx === r ? ((g - b) / d + 6) % 6 : mx === g ? (b - r) / d + 2 : (r - g) / d + 4;
  const L = Math.max(l, 0.92 - 0.6 * l);
  const c = (1 - Math.abs(2 * L - 1)) * s, x = c * (1 - Math.abs(((h % 2) + 2) % 2 - 1)), o = L - c / 2;
  const [r1, g1, b1] = h < 1 ? [c, x, 0] : h < 2 ? [x, c, 0] : h < 3 ? [0, c, x] : h < 4 ? [0, x, c] : h < 5 ? [x, 0, c] : [c, 0, x];
  const izhod = `#${[r1, g1, b1].map((v) => Math.round((v + o) * 255).toString(16).padStart(2, "0")).join("")}`;
  svetlo.set(hex, izhod);
  return izhod;
}
const barvaCrnila = (b) => (epapir ? EP_BARVE[b] || "#000" : jePapirTemen() ? crniloNaTemnem(barvaHex(b)) : barvaHex(b));
// Svinčnik (funkcija 20): zrnata sled (vzorec 64 × 64 z naključno prosojnostjo, isti za vsako barvo), nekoliko
// prosojna; vzorec je na kontekst (platno, sličica, okno za povečavo) in barvo.
const zrnje = new WeakMap();
const SVINCNIK_ALFA = 0.85;
function zrnoSvincnika(c, hex) {
  if (typeof c.createPattern !== "function" || typeof document === "undefined") return hex;
  let m = zrnje.get(c);
  if (!m) zrnje.set(c, (m = new Map()));
  if (m.has(hex)) return m.get(hex);
  const N = 64, k = document.createElement("canvas");
  k.width = k.height = N;
  const g = k.getContext("2d");
  let vzorec = hex;
  if (g) {
    const img = g.createImageData(N, N), d = img.data;
    const [r, gg, b] = [1, 3, 5].map((i) => parseInt(hex.slice(i, i + 2), 16) || 0);
    let x = 12345; // stalno seme: enaka sled ob vsakem izrisu
    for (let i = 0; i < d.length; i += 4) {
      x = (x * 1103515245 + 12345) & 0x7fffffff;
      const n = x / 0x7fffffff;
      d[i] = r;
      d[i + 1] = gg;
      d[i + 2] = b;
      d[i + 3] = Math.round(255 * (n < 0.18 ? 0.25 : 0.6 + 0.4 * n));
    }
    g.putImageData(img, 0, 0);
    vzorec = c.createPattern(k, "repeat") || hex;
  }
  m.set(hex, vzorec);
  return vzorec;
}
// zrno ostane pri vsaki povečavi (platno, sličica, gosta zaslonska mreža) okoli 1,5 slikovne točke naprave
function zrnoVMerilu(c, vzorec) {
  if (typeof vzorec === "string" || typeof vzorec.setTransform !== "function" || typeof DOMMatrix !== "function" || typeof c.getTransform !== "function") return vzorec;
  try {
    const m = c.getTransform(), a = Math.hypot(m.a, m.b) || 1;
    vzorec.setTransform(new DOMMatrix().scale(1.5 / a));
  } catch {}
  return vzorec;
}
// e-papir: svinčnik brez zrna in prosojnosti (sivinski zaslon bi zrno pokazal kot pegice)
const svincnik = (s) => s.k === 2 && !epapir;
const crnilo = (c, s) => (svincnik(s) ? zrnoVMerilu(c, zrnoSvincnika(c, barvaCrnila(s.b))) : barvaCrnila(s.b));
export function risiPotezo(c, s) {
  const p = potZaPotezo(s);
  if (s.o === "trak") {
    // trak: neprozoren pas; odprt (dotik) le tanek črtkan obris pasu, da učenec ve, kje je
    c.save();
    c.lineCap = "round";
    c.lineJoin = "round";
    if (s._odkrit) {
      // odprt: črtkan obris pasu (ne črta po sredini, ki bi rešitev prečrtala)
      // pas z zaobljenima koncema: obris sega r čez prvo in zadnjo točko (kot zaprt trak)
      const r = polmer(s);
      const l = Math.hypot(s.pts.at(-1)[0] - s.pts[0][0], s.pts.at(-1)[1] - s.pts[0][1]) || 1;
      const ux = (s.pts.at(-1)[0] - s.pts[0][0]) / l, uy = (s.pts.at(-1)[1] - s.pts[0][1]) / l;
      const a = [s.pts[0][0] - ux * r, s.pts[0][1] - uy * r], b = [s.pts.at(-1)[0] + ux * r, s.pts.at(-1)[1] + uy * r];
      const nx = -uy * r, ny = ux * r;
      c.globalAlpha = 0.9;
      c.strokeStyle = epapir ? "#000" : "#3F6FB5"; // temnejša od mreže karo
      c.lineWidth = 1.5;
      c.setLineDash([5, 4]);
      c.beginPath();
      c.moveTo(a[0] + nx, a[1] + ny);
      c.lineTo(b[0] + nx, b[1] + ny);
      c.lineTo(b[0] - nx, b[1] - ny);
      c.lineTo(a[0] - nx, a[1] - ny);
      c.closePath();
      c.stroke();
    } else {
      c.strokeStyle = epapir ? "#8a8a8a" : TRAK_BARVA;
      c.lineWidth = polmer(s) * 2;
      c.stroke(p);
    }
    c.restore();
  } else if (s.o === "oznacevalec") {
    c.save();
    c.globalAlpha = epapir ? 0.2 : jePapirTemen() ? 0.5 : 0.38;
    c.strokeStyle = epapir ? "#000" : OZN_BARVA;
    c.lineWidth = polmer(s) * 2;
    c.lineCap = s.r ? "butt" : "round";
    c.lineJoin = "round";
    c.stroke(p);
    c.restore();
  } else if (s.r) {
    const a = c.globalAlpha;
    if (s.f === 1 && zapolnljiva(s)) {
      // polnilo (funkcija 21): prosojna barva črte pod obrobo (v e-papirju svetlo siva)
      c.fillStyle = barvaCrnila(s.b);
      c.globalAlpha = a * (epapir ? 0.12 : POLNILO_ALFA);
      c.fill(p);
      c.globalAlpha = a;
    }
    c.strokeStyle = crnilo(c, s);
    if (svincnik(s)) c.globalAlpha = a * SVINCNIK_ALFA;
    c.lineWidth = polmer(s) * 2;
    c.lineCap = "round";
    c.lineJoin = "round";
    c.stroke(p);
    c.globalAlpha = a;
  } else {
    const a = c.globalAlpha;
    c.fillStyle = crnilo(c, s);
    if (svincnik(s)) c.globalAlpha = a * SVINCNIK_ALFA;
    c.fill(p);
    c.globalAlpha = a;
  }
}
// Papir s predlogo; tanke črte imajo 1 slikovno točko zaslona (lw = 1 / povečava).
// mere: [W, H] strani (funkcija 30: velikost in lega strani; privzeto A4 pokončno)
export function risiPapir(c, predloga, lw, okno = null, [W, H] = FORMATI.a4) {
  okno ||= { x0: 0, y0: 0, x1: W, y1: H };
  const temen = jePapirTemen();
  c.fillStyle = epapir ? "#fff" : BARVE_PAPIRJA[papir];
  c.fillRect(0, 0, W, H);
  const x0 = Math.max(0, okno.x0), x1 = Math.min(W, okno.x1), y0 = Math.max(0, okno.y0), y1 = Math.min(H, okno.y1);
  // Črte predloge na cele slikovne točke zaslona (ostre); brez okna (sličica) brez pripenjanja.
  const px = okno.px || ((x) => x), py = okno.py || ((y) => y);
  c.lineWidth = okno.lwMreza || lw;
  const modra = (a) => (epapir ? `rgba(0, 0, 0, ${Math.min(0.85, a * 1.5)})` : temen ? `rgba(150, 180, 230, ${Math.min(0.7, a * 0.85)})` : `rgba(70, 110, 170, ${a})`);
  // mreža s korakom k (navpične in vodoravne črte); pregosta pri majhni povečavi se ne riše
  // Na zaslonu (okno.px) gost kar (3–6 slikovnih točk, od daleč na tabli, ideja 44) da moiré: riše se le vsaka 5. črta.
  const mreza = (k, a, redci = false) => {
    if (k / lw < 3) return;
    if (redci && okno.px && k / lw < 6) k *= 5;
    c.strokeStyle = modra(a);
    c.beginPath();
    for (let x = Math.ceil(x0 / k) * k; x <= x1; x += k) (c.moveTo(px(x), y0), c.lineTo(px(x), y1));
    for (let y = Math.ceil(y0 / k) * k; y <= y1; y += k) (c.moveTo(x0, py(y)), c.lineTo(x1, py(y)));
    c.stroke();
  };
  if (predloga === "karo" || predloga === "koord" || predloga === "stolpca") mreza(KARO, 0.28, true);
  if (predloga === "sirok") mreza(2 * KARO, 0.3, true);
  if (predloga === "mm") (mreza(KARO / 5, 0.12), mreza(KARO, 0.26), mreza(2 * KARO, 0.42));
  if (predloga === "tocke" && KARO / lw >= 6) {
    // pika na vsakem presečišču kara: 2 × 2 slikovni točki zaslona, poravnana na točke naprave (ostra); od daleč
    // (gosto) bledejša. dp: velikost točke naprave, pol: px/py vrneta sredino točke (liha širina črte).
    const dp = okno.dp || lw, zamik = (okno.pol || 0) * dp;
    const n = Math.max(2, Math.round((2 * lw) / dp)), s = n * dp, levo = Math.floor(n / 2) * dp;
    c.fillStyle = modra(KARO / lw >= 12 ? 0.6 : 0.4);
    for (let x = Math.ceil(x0 / KARO) * KARO; x <= x1; x += KARO)
      for (let y = Math.ceil(y0 / KARO) * KARO; y <= y1; y += KARO) c.fillRect(px(x) - zamik - levo, py(y) - zamik - levo, s, s);
  }
  // črte na zaslonu: pregoste (manj kot 4 slikovne točke narazen) od daleč niso več črte, ampak modra ploskev
  if (predloga === "crte" && (!okno.px || CRTE / lw >= 4)) {
    c.strokeStyle = epapir ? "rgba(0, 0, 0, 0.5)" : modra(0.38);
    c.beginPath();
    for (let y = Math.max(3 * CRTE, Math.ceil(y0 / CRTE) * CRTE); y <= y1; y += CRTE) (c.moveTo(x0, py(y)), c.lineTo(x1, py(y)));
    c.stroke();
  }
  if (predloga === "koord") risiOsi(c, lw, W, H);
  if (PREDLOGE_STRANI.includes(predloga)) risiPredlogo(c, predloga, lw, { x0, y0, x1, y1, px, py, modra, lwMreza: okno.lwMreza || lw, temen });
  // delitev strani: stolpec za račune in stranske zapiske (tanka rdeča črta, kot natisnjena; levega roba ni, j 3. 12.);
  // dva stolpca: črta na sredini
  const xd = crtaDelitve(predloga, W);
  if (xd != null && xd >= x0 && xd <= x1) {
    c.strokeStyle = epapir ? "rgba(0, 0, 0, 0.7)" : temen ? "rgba(240, 110, 110, 0.55)" : "rgba(210, 55, 55, 0.38)";
    c.lineWidth = lw;
    c.beginPath();
    c.moveTo(px(xd), y0);
    c.lineTo(px(xd), y1);
    c.stroke();
  }
}
// Predloga strani (funkcija 25, oblike.js delePredloge): karo, vrstice, okvir in napisi v jeziku vmesnika.
function risiPredlogo(c, predloga, lw, { x0, y0, x1, y1, px, py, modra, lwMreza, temen }) {
  const d = delePredloge(predloga);
  c.save();
  for (const m of d.mreze) {
    if (KARO / lw < 3) break;
    const a = Math.max(x0, m.x0), b = Math.min(x1, m.x1), g = Math.max(y0, m.y0), h = Math.min(y1, m.y1);
    if (a > b || g > h) continue;
    c.strokeStyle = modra(0.28);
    c.lineWidth = lwMreza;
    c.beginPath();
    for (let x = Math.ceil(a / KARO) * KARO; x <= b; x += KARO) (c.moveTo(px(x), g), c.lineTo(px(x), h));
    for (let y = Math.ceil(g / KARO) * KARO; y <= h; y += KARO) (c.moveTo(a, py(y)), c.lineTo(b, py(y)));
    c.stroke();
  }
  c.strokeStyle = epapir ? "rgba(0, 0, 0, 0.5)" : modra(0.38);
  c.lineWidth = lwMreza;
  c.beginPath();
  for (const [a, b, y] of d.vrstice) if (y >= y0 && y <= y1 && b >= x0 && a <= x1) (c.moveTo(Math.max(a, x0), py(y)), c.lineTo(Math.min(b, x1), py(y)));
  c.stroke();
  c.strokeStyle = modra(0.62);
  c.lineWidth = Math.max(lw, 1.2);
  c.beginPath();
  for (const [a, g, b, h] of d.crte) {
    if (Math.max(a, b) < x0 || Math.min(a, b) > x1 || Math.max(g, h) < y0 || Math.min(g, h) > y1) continue;
    if (a === b) (c.moveTo(px(a), Math.max(g, y0)), c.lineTo(px(a), Math.min(h, y1)));
    else (c.moveTo(Math.max(a, x0), py(g)), c.lineTo(Math.min(b, x1), py(g)));
  }
  c.stroke();
  c.fillStyle = epapir ? "#000" : temen ? "#a9b9d6" : "#4a6286";
  c.textBaseline = "alphabetic";
  for (const n of d.napisi) {
    const besedilo = napisPredloge(n.k);
    if (!besedilo || n.v / lw < 4 || n.y < y0 || n.y - n.v > y1) continue;
    c.font = `${n.b ? "700 " : ""}${n.v}px system-ui, sans-serif`;
    c.fillText(besedilo, n.x, n.y, n.w); // predolg napis se stisne v svoj stolpec
  }
  c.restore();
}
// Koordinatni sistem (papir koord): osi skozi izhodišče na sredini strani s puščicama ter oznakami x, y in 0 (enoto izbere učenec).
function risiOsi(c, lw, W, H) {
  const [ox, oy] = izhodisce(W, H);
  const puscica = 8;
  c.save();
  c.strokeStyle = c.fillStyle = epapir ? "#000" : jePapirTemen() ? "#a9c1e6" : "#2b4a75";
  c.lineWidth = Math.max(lw, 1.4);
  c.lineCap = "round";
  c.beginPath();
  c.moveTo(KARO, oy), c.lineTo(W - KARO, oy);
  c.moveTo(ox, H - KARO), c.lineTo(ox, KARO);
  c.moveTo(W - KARO - puscica, oy - puscica / 2), c.lineTo(W - KARO, oy), c.lineTo(W - KARO - puscica, oy + puscica / 2);
  c.moveTo(ox - puscica / 2, KARO + puscica), c.lineTo(ox, KARO), c.lineTo(ox + puscica / 2, KARO + puscica);
  c.stroke();
  c.font = "italic 16px 'Times New Roman', serif";
  c.textBaseline = "alphabetic";
  c.fillText("x", W - KARO - 10, oy + 18);
  c.fillText("y", ox + 7, KARO + 12);
  c.font = "14px 'Times New Roman', serif";
  c.fillText("0", ox - 12, oy + 15);
  c.restore();
}
// Cela stran v lokalnih točkah (transformacija je že nastavljena): papir, označevalnik pod črnilom, črnilo.
export function risiStran(c, stran, lw, okno) {
  const [W, H] = mereStrani(stran);
  risiPapir(c, stran.predloga, lw, okno, [W, H]);
  c.save();
  c.beginPath();
  c.rect(0, 0, W, H);
  c.clip();
  const vidna = (s) => {
    if (!okno) return true;
    const b = s.okvir || (s.okvir = okvir(s.pts));
    const r = polmer(s, 1) + 1;
    return !(b.x1 + r < okno.x0 || b.x0 - r > okno.x1 || b.y1 + r < okno.y0 || b.y0 - r > okno.y1);
  };
  // poteze izbora med vlekom (premik, povečava) riše pogon na plasti svežega zapisa
  for (const s of stran.poteze) if (s.o === "oznacevalec" && !s._vlek && vidna(s)) risiPotezo(c, s);
  for (const s of stran.poteze) if (s.o === "pero" && !s._vlek && vidna(s)) risiPotezo(c, s);
  // trakovi čez črnilo (skrijejo rešitev)
  for (const s of stran.poteze) if (s.o === "trak" && vidna(s)) risiPotezo(c, s);
  c.restore();
}
// Sličica strani (traku strani). Stran druge velikosti ali lege (funkcija 30) je v okvirju sličice pomanjšana na
// sredino, s tankim robom (okvir sličice tedaj nima ozadja papirja, zvezek.css canvas[data-format]).
export function narisiSlicico(platno, stran) {
  const dpr = Math.min(2, devicePixelRatio || 1);
  const [W, H] = mereStrani(stran);
  const w = platno.clientWidth || 72, h = platno.clientHeight || Math.round((w * H) / W);
  const k = Math.min(w / W, h / H);
  platno.width = Math.round(w * dpr);
  platno.height = Math.round(h * dpr);
  if (stran?.format && stran.format !== "a4") platno.dataset.format = stran.format;
  else delete platno.dataset.format;
  const c = platno.getContext("2d");
  const x = (w - W * k) / 2, y = (h - H * k) / 2;
  c.setTransform(k * dpr, 0, 0, k * dpr, x * dpr, y * dpr);
  risiStran(c, stran, 1 / (k * dpr));
  if (platno.dataset.format) {
    c.strokeStyle = jePapirTemen() ? "rgba(226, 232, 240, 0.5)" : "rgba(15, 23, 42, 0.3)";
    c.lineWidth = 1 / (k * dpr);
    c.strokeRect(0, 0, W, H);
  }
}

// Izrez dela strani ob = [x0, y0, x1, y1] (oznake zapisov v kazalu, funkcija 23): do sirina × visina točk zaslona.
export function narisiIzrez(platno, stran, ob, { sirina = 220, visina = 72 } = {}) {
  const dpr = Math.min(2, devicePixelRatio || 1);
  const rob = 6;
  const x0 = ob[0] - rob, y0 = ob[1] - rob, rw = ob[2] - ob[0] + 2 * rob, rh = ob[3] - ob[1] + 2 * rob;
  const k = Math.min(sirina / rw, visina / rh, 1);
  platno.style.width = `${Math.round(rw * k)}px`;
  platno.width = Math.max(1, Math.round(rw * k * dpr));
  platno.height = Math.max(1, Math.round(rh * k * dpr));
  const c = platno.getContext("2d");
  c.setTransform(k * dpr, 0, 0, k * dpr, -x0 * k * dpr, -y0 * k * dpr);
  risiStran(c, stran, 1 / (k * dpr), { x0, y0, x1: x0 + rw, y1: y0 + rh });
}

// oder: element, ki ga pogon napolni s platni. strani: [{ id, predloga, razlicica, poteze, predmeti }] (poteze s pts).
// nastavitve(): { orodje: "pero" | "oznacevalec" | "radirka" | "laso", barva, debelina }.
// Živi predmeti Evklida (public/zvezek/evklid.js) so elementi v plasti nad osnovo; pogon jih postavlja ob vsakem izrisu,
// ustvari jih ustvariPredmet(p) → element. Laso: obIzbor({ i, poteze, okvir }) ob izboru, obPredmet(i, p) ob dotiku
// predmeta, obKamera() ob vsakem premiku ali povečavi (okence izbora sledi zapisu).
// Kotomer (ideja 11): polkrog v točkah sveta (polmer KOTOMER.r), središče na (m, m) slike; zunanja skala od desne
// (0°) proti levi, notranja obratno, kot na šolskem kotomeru. Velikost na zaslonu določi postaviKotomer.
const ROB_KOTOMERA = 8;
function svgKotomera() {
  const R = KOTOMER.r, m = R + ROB_KOTOMERA;
  let crte = "", st = "";
  for (let d = 0; d <= 180; d++) {
    const a = (d * Math.PI) / 180, c = Math.cos(a), s = -Math.sin(a);
    const l = d % 10 === 0 ? 12 : d % 5 === 0 ? 8 : 4;
    crte += `M${(m + R * c).toFixed(2)} ${(m + R * s).toFixed(2)}L${(m + (R - l) * c).toFixed(2)} ${(m + (R - l) * s).toFixed(2)}`;
    if (d % 10 === 0) {
      const z = (r, t, k) => `<text x="${(m + r * c).toFixed(2)}" y="${(m + r * s).toFixed(2)}" class="${k}">${t}</text>`;
      st += z(R - 19, d, "zv-k-zunaj") + z(R - 30, 180 - d, "zv-k-znotraj");
    }
  }
  return `<svg viewBox="0 0 ${2 * m} ${m + ROB_KOTOMERA}" aria-hidden="true">
    <path class="zv-k-telo" d="M${m - R} ${m}A${R} ${R} 0 0 1 ${m + R} ${m}Z"/>
    <path class="zv-k-crte" d="${crte}M${m - R} ${m}H${m + R}M${m} ${m}V${m - 10}"/>
    <circle class="zv-k-sredisce" cx="${m}" cy="${m}" r="2"/>${st}
  </svg><span class="zv-k-kot" hidden></span>`;
}

// Radirka (funkcija 2): polmer v slikovnih točkah zaslona za majhno, srednjo (prej edina) in veliko.
export const RADIRKA_PX = [5, 9, 18];

// Odložišče lasa (kopiraj, izreži, prilepi; funkcija 1): poteze s pts, okvir izvirnika. Ostane, dokler je stran odprta
// (tudi v drugem zvezku), ne gre na strežnik.
let odlozisce = null;
export const imaOdlozisce = () => !!odlozisce?.poteze.length;

export function ustvariPogon(oder, { strani, samoBranje = false, nastavitve, obSpremembi = () => {}, obStrani = () => {}, obZgodovini = () => {}, obDvojniDotik = () => {}, ustvariPredmet = null, obIzbor = () => {}, obPredmet = () => {}, obDotikGrafa = () => false, obKamera = () => {}, obPokaziPredmete = () => {}, obPrazenDotik = () => {}, obTrak = () => {}, obKretnjaZgodovine = () => {}, obRadirkaOzn = () => {} }) {
  oder.classList.add("zv-oder");
  oder.innerHTML = `<canvas class="zv-osnova" aria-hidden="true"></canvas><div class="zv-predmeti"></div><canvas class="zv-sveze" aria-hidden="true"></canvas><div class="zv-ravnilo" hidden></div><div class="zv-sestilo" hidden></div><div class="zv-kotomer" hidden></div>`;
  const [osnova, sveze] = oder.querySelectorAll("canvas");
  const ravniloEl = oder.querySelector(".zv-ravnilo");
  const sestiloEl = oder.querySelector(".zv-sestilo");
  const kotomerEl = oder.querySelector(".zv-kotomer");
  kotomerEl.innerHTML = svgKotomera();
  const plastPredmetov = oder.querySelector(".zv-predmeti");
  const elementi = new Map(); // predmet → element
  let izbor = null; // { i, poteze, okvir }
  const co = osnova.getContext("2d");
  const cs = sveze.getContext("2d");
  let dpr = Math.min(3, devicePixelRatio || 1);
  let vw = 0, vh = 0;
  const kam = { x: 0, y: 0, s: 1 };
  let prilegaj = 1; // povečava »cela širina strani«
  let tekoca = -1;
  for (const s of strani) {
    for (const p of s.poteze) p.okvir ||= okvir(p.pts);
    s.predmeti ||= [];
  }

  // --- kamera ---
  const vSvet = (sx, sy) => [sx / kam.s + kam.x, sy / kam.s + kam.y];
  const tockaDogodka = (e) => {
    const r = oder.getBoundingClientRect();
    return [e.clientX - r.left, e.clientY - r.top];
  };
  // Razpored strani (funkcija 30: velikost in lega strani): strani so ena pod drugo, vsaka na sredini najširše; mere(i)
  // je [W, H] strani i, oy(i) in ox(i) njen levi zgornji kot v svetu. Točke strani i so (wx − ox(i), wy − oy(i)).
  // Razpored se izračuna enkrat in velja, dokler se strani ne dodajo, odstranijo, premaknejo ali zamenjajo
  // (pozabiRazpored); oy, ox in stranNaY so tedaj O(1) oziroma O(log n) tudi pri 150 straneh.
  const mere = (i) => mereStrani(strani[i]);
  let raz = null; // { n, y: [vrh strani …, konec], w: [širina strani …], W: najširša }
  const razpored = () => {
    if (raz && raz.n === strani.length) return raz;
    const y = [], w = [];
    let vrh = 0, W = 0;
    for (const st of strani) {
      const [a, b] = mereStrani(st);
      y.push(vrh);
      w.push(a);
      vrh += b + RAZMIK;
      W = Math.max(W, a);
    }
    y.push(vrh);
    return (raz = { n: strani.length, y, w, W: W || FORMATI.a4[0] });
  };
  const pozabiRazpored = () => (raz = null);
  // Po dodani, odstranjeni ali zamenjani strani (strani so se že spremenile): ko se spremeni najširša stran, se vse
  // strani premaknejo za pol razlike; pogled in pripomočki (ravnilo, šestilo, kotomer) gredo z njimi, prileganje
  // širini se preračuna, lastna povečava učenca ostane.
  function poSpremembiStrani(w0) {
    pozabiRazpored();
    const d = (sirinaVseh() - w0) / 2;
    if (!d) return false;
    kam.x += d;
    for (const o of [ravnilo, sestilo, kotomer]) if (o) o.x += d;
    const s0 = kam.s, prilegan = Math.abs(s0 - prilegaj) <= prilegaj * 0.01;
    const sredina = vSvet(vw / 2, vh / 2);
    velikost();
    if (!prilegan) {
      kam.s = s0;
      kam.x = sredina[0] - vw / 2 / kam.s;
      kam.y = sredina[1] - vh / 2 / kam.s;
      omeji();
      narisi();
    }
    postaviRavnilo();
    return true;
  }
  const sirinaVseh = () => razpored().W;
  // širina, ki ji se prilega povečava: najširša stran brez table (ideja 44: tabla v zvezku A4 strani ne pomanjša na
  // četrtino; na tabli se piše s povečavo strani A4); zvezek samih tabel kot A4
  const sirinaPrileganja = () => {
    const r = razpored();
    return Math.max(0, ...r.w.filter((w, i) => strani[i]?.format !== "tabla")) || FORMATI.a4[0];
  };
  // najmanjša povečava: pol prileganja, a vsaj toliko, da se vidi vsa najširša stran (cela tabla)
  const najmanjPovecava = () => Math.min(prilegaj * 0.5, (0.95 * vw) / sirinaVseh(), strani.some((st) => st.format === "tabla") ? (0.95 * vh) / FORMATI.tabla[1] : Infinity);
  const oy = (i) => razpored().y[Math.max(0, Math.min(i, strani.length))];
  const ox = (i) => {
    const r = razpored();
    return i >= 0 && i < r.n ? (r.W - r.w[i]) / 2 : 0;
  };
  // stran, v katere pas (z razmikom pod njo) pade višina wy; -1 nad prvo, strani.length pod zadnjo
  const stranNaY = (wy) => {
    if (wy < 0) return -1;
    const y = razpored().y;
    if (wy >= y[y.length - 1]) return strani.length;
    let lo = 0, hi = y.length - 2;
    while (lo < hi) {
      const m = (lo + hi + 1) >> 1;
      if (y[m] <= wy) lo = m;
      else hi = m - 1;
    }
    return lo;
  };
  const stranPri = (wx, wy) => {
    const i = stranNaY(wy);
    if (i < 0 || i >= strani.length) return -1;
    const [W, H] = mere(i), x = wx - ox(i);
    if (x < -40 || x > W + 40 || wy - oy(i) > H + 10) return -1;
    return i;
  };
  const visina = () => oy(strani.length) - RAZMIK;
  let predstavitev = -1; // predstavitev (ideja 42): stran, prilegana zaslonu (kamera se ne omejuje)
  let predPredstavitvijo = null; // povečava pred predstavitvijo (glede na prilegaj), vrne se ob koncu
  function omeji() {
    if (predstavitev >= 0) return void predstavi_(predstavitev);
    kam.s = Math.max(najmanjPovecava(), Math.min(6, kam.s));
    const ws = vw / kam.s, hs = vh / kam.s, W = sirinaVseh();
    kam.x = ws >= W ? -(ws - W) / 2 : Math.max(-ws * 0.4, Math.min(W - ws * 0.6, kam.x));
    kam.y = Math.max(-hs * 0.5, Math.min(visina() - hs * 0.5, kam.y));
  }
  // cela stran i na zaslonu, na sredini (brez meje povečave: pokončna stran na ležečem zaslonu)
  function predstavi_(i) {
    if (i >= strani.length) i = predstavitev = strani.length - 1; // stran izbrisana med predstavitvijo
    const [W, H] = mere(i);
    kam.s = Math.min(vw / W, vh / H) * 0.97;
    kam.x = ox(i) - (vw / kam.s - W) / 2;
    kam.y = oy(i) - (vh / kam.s - H) / 2;
  }
  function velikost() {
    const r = oder.getBoundingClientRect();
    const sredina = vw ? vSvet(vw / 2, vh / 2) : null;
    vw = Math.max(1, r.width);
    vh = Math.max(1, r.height);
    dpr = Math.min(3, devicePixelRatio || 1);
    for (const c of [osnova, sveze]) {
      c.width = Math.round(vw * dpr);
      c.height = Math.round(vh * dpr);
    }
    const rob = vw < 600 ? 8 : 24;
    const prej = prilegaj;
    prilegaj = Math.min(1.5, (vw - 2 * rob) / sirinaPrileganja());
    if (!sredina && strani[0]?.format === "tabla") {
      // tabla (ideja 44): odpre se na sredini s povečavo strani A4 na tem zaslonu (pisava enako velika), ne cela
      const [W, H] = mere(0);
      kam.s = prilegaj;
      kam.x = ox(0) + (W - vw / kam.s) / 2;
      kam.y = oy(0) + (H - vh / kam.s) / 2;
    } else if (!sredina) {
      kam.s = prilegaj;
      kam.x = -(vw / kam.s - sirinaVseh()) / 2;
      kam.y = -rob / kam.s;
    } else {
      kam.s *= prilegaj / prej;
      kam.x = sredina[0] - vw / 2 / kam.s;
      kam.y = sredina[1] - vh / 2 / kam.s;
    }
    omeji();
    narisi();
  }
  let rafId = 0;
  const narisiKmalu = () => {
    if (!rafId) rafId = requestAnimationFrame(() => ((rafId = 0), narisi()));
  };
  const transformacija = (c, i = 0) => c.setTransform(dpr * kam.s, 0, 0, dpr * kam.s, (ox(i) - kam.x) * kam.s * dpr, (oy(i) - kam.y) * kam.s * dpr);
  function narisi() {
    co.setTransform(1, 0, 0, 1, 0, 0);
    co.clearRect(0, 0, osnova.width, osnova.height);
    const [x0, y0] = vSvet(0, 0);
    const [x1, y1] = vSvet(vw, vh);
    const lw = 1 / kam.s;
    for (let i = Math.max(0, stranNaY(y0)), y = oy(i); i < strani.length && y <= y1; y += mere(i)[1] + RAZMIK, i++) {
      const [W, H] = mere(i), x = ox(i);
      transformacija(co, i);
      // senca pod stranjo
      // na e-papirju namesto sence tanek črn rob
      co.fillStyle = epapir ? "#000" : "rgba(15, 23, 42, 0.10)";
      if (epapir) co.fillRect(-lw, -lw, W + 2 * lw, H + 2 * lw);
      else co.fillRect(2 * lw, 3 * lw, W, H);
      // Ena (pri dpr ≥ 2 dve) slikovni točki naprave; liha širina gre na sredino točke (+0,5).
      const k = kam.s * dpr;
      const sir = Math.max(1, Math.round(dpr * 0.75));
      const pol = sir % 2 ? 0.5 : 0;
      const px = (u) => (Math.round((u + x - kam.x) * k - pol) + pol) / k - x + kam.x;
      const py = (v) => (Math.round((v + y - kam.y) * k - pol) + pol) / k - y + kam.y;
      risiStran(co, strani[i], lw, { x0: x0 - x, x1: x1 - x, y0: y0 - y, y1: y1 - y, px, py, lwMreza: sir / k, dp: 1 / k, pol });
    }
    risiSvezo();
    postaviRavnilo();
    postaviPredmete();
    obKamera();
    oder.dataset.kamera = `${kam.x.toFixed(2)},${kam.y.toFixed(2)},${kam.s.toFixed(4)}`; // za preizkuse in iskanje napak
    const t = Math.max(0, Math.min(strani.length - 1, stranNaY(vSvet(vw / 2, vh / 2)[1])));
    if (t !== tekoca) {
      tekoca = t;
      obStrani(t);
    }
  }
  function dorisi(i, s) {
    transformacija(co, i);
    co.save();
    co.beginPath();
    co.rect(0, 0, ...mere(i));
    co.clip();
    risiPotezo(co, s);
    co.restore();
  }
  function risiSvezo() {
    cs.setTransform(1, 0, 0, 1, 0, 0);
    cs.clearRect(0, 0, sveze.width, sveze.height);
    if (izbor && strani[izbor.i]) risiIzbor();
    if (aktivna?.radirka && aktivna.zadnjaRadirka) {
      // krog radirke (njena velikost) pod pisalom
      const [x, y] = aktivna.zadnjaRadirka;
      transformacija(cs, aktivna.i);
      cs.save();
      cs.lineWidth = 1.2 / kam.s;
      // radirka samo za označevalnik: črtkan rob (viden tudi na e-papirju, kjer ni barv)
      if (aktivna.ozn) cs.setLineDash([4 / kam.s, 3 / kam.s]);
      cs.strokeStyle = jePapirTemen() ? "rgba(226, 232, 240, 0.7)" : "rgba(15, 23, 42, 0.55)";
      // radirka samo za označevalnik (funkcija 29): rumenkasto polnilo
      cs.fillStyle = aktivna.ozn ? "rgba(250, 204, 21, 0.3)" : jePapirTemen() ? "rgba(255, 255, 255, 0.12)" : "rgba(255, 255, 255, 0.35)";
      cs.beginPath();
      cs.arc(x, y, (aktivna.rZaslon ?? RADIRKA_PX[1]) / kam.s, 0, 2 * Math.PI);
      cs.fill();
      cs.stroke();
      cs.restore();
    }
    if (povecava && strani[povecava.i]) risiPovecavo();
    if (!aktivna || aktivna.radirka || aktivna.vlek) return;
    if (aktivna.laso) return risiLaso(aktivna);
    if (!aktivna.s.pts.length) return;
    transformacija(cs, aktivna.i);
    delete aktivna.s._pot;
    risiPotezo(cs, aktivna.s);
  }
  // Okno za povečavo (funkcija 17): okvir na strani, kamor gre zapis iz okna (modri pravokotnik, rahlo obarvan).
  let povecava = null; // { i, x, y, w, h } v točkah strani
  let povecavaDotik = null; // (i, x, y): kratek dotik strani, ko je okno odprto, postavi okvir
  function risiPovecavo() {
    const b = povecava;
    transformacija(cs, b.i);
    cs.save();
    cs.fillStyle = "rgba(37, 99, 235, 0.06)";
    cs.fillRect(b.x, b.y, b.w, b.h);
    cs.lineWidth = 1.5 / kam.s;
    cs.strokeStyle = "rgba(37, 99, 235, 0.8)";
    cs.strokeRect(b.x, b.y, b.w, b.h);
    cs.restore();
  }
  // Laso: črtkana sled; izbor: izbrane poteze poudarjene in črtkan okvir okoli njih.
  function risiLaso(a) {
    if (a.pts.length < 2) return;
    transformacija(cs, a.i);
    cs.save();
    cs.setLineDash([6 / kam.s, 5 / kam.s]);
    cs.lineWidth = 1.6 / kam.s;
    cs.strokeStyle = "#1E7F4F";
    cs.fillStyle = "rgba(30, 127, 79, 0.06)";
    cs.beginPath();
    a.pts.forEach(([x, y], k) => (k ? cs.lineTo(x, y) : cs.moveTo(x, y)));
    cs.closePath();
    cs.fill();
    cs.stroke();
    cs.restore();
  }
  function risiIzbor() {
    transformacija(cs, izbor.i);
    const v = aktivna?.vlek?.v;
    // med vlekom: poteze na novem mestu (na osnovi so skrite) in okvir po premiku
    if (v) for (const s of premakni(izbor.poteze, v)) risiPotezo(cs, s);
    const b = v ? okvirPo(izbor.okvir, v) : izbor.okvir;
    const r = ROB_IZBORA;
    cs.save();
    cs.fillStyle = "rgba(30, 127, 79, 0.08)";
    cs.fillRect(b.x0 - r, b.y0 - r, b.w + 2 * r, b.h + 2 * r);
    cs.setLineDash([6 / kam.s, 5 / kam.s]);
    cs.lineWidth = 1.6 / kam.s;
    cs.strokeStyle = "#1E7F4F";
    cs.strokeRect(b.x0 - r, b.y0 - r, b.w + 2 * r, b.h + 2 * r);
    // ročaj za povečavo v spodnjem desnem kotu
    if (!samoBranje) {
      cs.setLineDash([]);
      cs.fillStyle = "#fff";
      cs.beginPath();
      cs.arc(b.x1 + r, b.y1 + r, 7 / kam.s, 0, 2 * Math.PI);
      cs.fill();
      cs.stroke();
    }
    cs.restore();
  }

  // --- živi predmeti (plast elementov nad osnovo) ---
  function postaviPredmete() {
    if (!ustvariPredmet) return;
    const [, y0] = vSvet(0, 0);
    const [, y1] = vSvet(vw, vh);
    const videni = new Set();
    strani.forEach((st, i) => {
      const vrh = oy(i), levo = ox(i);
      for (const p of st.predmeti || []) {
        videni.add(p);
        let el = elementi.get(p);
        // zapis po kvadratkih (evklid.js izrisiRacun): vse njegove vrstice (dataset.vrh, vis)
        const vis = p.vrsta === "racun" ? Number(el?.dataset.vis) || 0 : 0;
        // namig: skrit element nima višine, zato velikodušna ocena (do 8 vrstic)
        // natisnjen zapis (funkcija 31): višina izrisa (sistem v več vrsticah), sicer ena vrstica KaTeX
        const h = p.vrsta === "graf" || p.vrsta === "tabela" || p.vrsta === "naloga" || p.vrsta === "foto" || p.vrsta === "vaja" ? p.h : p.vrsta === "namig" ? el?.offsetHeight || (p.v || 24) * 10 : p.vrsta === "tisk" ? el?.offsetHeight || p.v * 1.3 : vis || (p.v || 24) * 2.1;
        const top = vrh + (okvirni(p) ? p.y : vis ? Number(el.dataset.vrh) : p.y - h / 2);
        const vidno = top + h >= y0 - 50 && top <= y1 + 50;
        // Element (in izris grafa) nastane šele, ko je predmet blizu vidnega dela (pomnilnik platen na iPadu).
        if (!el && !vidno) continue;
        if (!el) {
          el = ustvariPredmet(p);
          el.classList.add("zv-predmet");
          el.dataset.vrsta = p.vrsta;
          elementi.set(p, el);
          plastPredmetov.append(el);
        }
        el.hidden = !vidno;
        if (!vidno) continue;
        const sx = (levo + p.x - kam.x) * kam.s;
        const sy = (vrh + p.y - kam.y) * kam.s;
        el.style.transform = `translate(${sx.toFixed(2)}px, ${sy.toFixed(2)}px) scale(${kam.s.toFixed(4)})${okvirni(p) ? "" : " translateY(-50%)"}`;
      }
    });
    for (const [p, el] of elementi) if (!videni.has(p)) (el.remove(), elementi.delete(p));
  }
  let skrito = false; // Evklidovi zapisi skriti: ne vidijo se in jih radirka ter laso ne zadeneta
  // Ali je točka (x, y) strani v predmetu p (z robom rob točk strani). tesno (radirka): pri računu samo pas znakov
  // (≈ 0,8 velikosti pisave KaTeX), da radirka ob zapisu v vrstici nad ali pod rezultatom tega ne zbriše.
  // okvirni(p): modul zgoraj
  function vPredmetu(p, x, y, rob, { tesno = false } = {}) {
    if (skrito && p.vrsta !== "tisk") return false;
    const el = elementi.get(p);
    const w = okvirni(p) ? p.w : (el?.offsetWidth || 80);
    // rezultat je v pisavi roke 1,32-krat večji od p.v (zvezek.css)
    // zapis po kvadratkih (evklid.js izrisiRacun): vidni pas vrstice kara; radirka malo ožje, laso malo širše
    const vis = p.vrsta === "racun" ? Number(el?.dataset.vis) || 0 : 0;
    if (vis) {
      // rob po višini ene vrstice (ne vseh vrstic prelomljenega zapisa)
      const ch = Number(el.dataset.ch) || vis;
      const u = tesno ? -0.1 * ch : 0.25 * ch;
      const top = Number(el.dataset.vrh) - u;
      return x >= p.x - rob && x <= p.x + w + rob && y >= top - rob && y <= top + vis + 2 * u + rob;
    }
    const h = p.vrsta === "graf" || p.vrsta === "tabela" || p.vrsta === "naloga" || p.vrsta === "foto" || p.vrsta === "vaja" ? p.h : p.vrsta === "namig" ? el?.offsetHeight || (p.v || 24) * 4 : p.vrsta === "oznaka" || p.vrsta === "povezava" ? p.v : p.vrsta === "tisk" ? (el?.offsetHeight || p.v * 1.3) * (tesno ? 0.85 : 1) : (p.v || 24) * (tesno ? 1.05 : 2.1);
    const top = okvirni(p) ? p.y : p.y - h / 2;
    return x >= p.x - rob && x <= p.x + w + rob && y >= top - rob && y <= top + h + rob;
  }
  // Predmet pod točko strani i (dotik z lasom).
  function predmetPri(i, x, y) {
    const st = strani[i];
    for (let k = (st?.predmeti || []).length - 1; k >= 0; k--) if (vPredmetu(st.predmeti[k], x, y, 8)) return st.predmeti[k];
    return null;
  }

  // --- zgodovina (razveljavi / ponovi) ---
  function razveljavi() {
    const v = zgodovina.pop();
    if (v) (naprej.push(v), uporabi(v, true));
  }
  function ponovi() {
    const v = naprej.pop();
    if (v) (zgodovina.push(v), uporabi(v, false));
  }
  const zgodovina = [];
  const naprej = [];
  function zapisi(v) {
    zgodovina.push(v);
    if (zgodovina.length > 200) zgodovina.shift();
    naprej.length = 0;
    obZgodovini();
  }
  function uporabi(v, nazaj) {
    prekliciVlek();
    const p = v.stran.poteze;
    const q = v.stran.predmeti;
    // zamenjane [stara, nova]: premik, povečava, barva izbora (poteza ostane na svojem mestu v vrstnem redu)
    for (const [stara, nova] of v.zamenjane || []) {
      const k = p.indexOf(nazaj ? nova : stara);
      if (k >= 0) p[k] = nazaj ? stara : nova;
    }
    if (nazaj) {
      for (const s of v.dodane) p.splice(p.indexOf(s), 1);
      for (const [k, s] of v.odstranjene) p.splice(k, 0, s);
      for (const o of v.pDodani || []) q.splice(q.indexOf(o), 1);
      for (const [k, o] of v.pOdstranjeni || []) q.splice(k, 0, o);
    } else {
      for (const [, s] of [...v.odstranjene].reverse()) p.splice(p.indexOf(s), 1);
      if (v.dodaneNa) v.dodane.forEach((s, j) => p.splice(v.dodaneNa[j], 0, s)); // naraščajoča mesta: isti vrstni red
      else for (const s of v.dodane) p.push(s);
      for (const [, o] of [...(v.pOdstranjeni || [])].reverse()) q.splice(q.indexOf(o), 1);
      for (const o of v.pDodani || []) q.push(o);
    }
    // skriti Evklidovi zapisi: ob spremembi predmeta (razveljavi, ponovi) se pokažejo, da se nič ne zgodi nevidno
    if (skrito && [...(v.pDodani || []), ...(v.pOdstranjeni || []).map(([, o]) => o)].some((o) => o.vrsta !== "tisk")) obPokaziPredmete();
    pocistiIzbor();
    narisi();
    obSpremembi(v.stran);
    obZgodovini();
  }

  // --- vnos ---
  let nacin = nacinPisala();
  let penOnly = zacetnoSamoPisalo();
  let penZapisan = -Infinity;
  let lastPen = -Infinity;
  const kazalci = new Map(); // id → { x, y, tip }
  // Dotik z več prsti (funkcija 6 iz seznama 50): kratek dotik z dvema prstoma razveljavi, s tremi ponovi.
  // { t0, max: največ prstov hkrati, premik: kak prst se je premaknil }; prekine ga pisalo ali miška.
  let niz = null;
  let kapalkaCb = null; // kapalka (funkcija 7): naslednji dotik vzame barvo
  const NIZ_MS = 400, NIZ_PREMIK = 20, NIZ_RAZMIK = 12, NIZ_SKUPAJ = 150, NIZ_PO_PISALU = 600;
  let penGor = -Infinity; // zadnji dvig pisala (dlan po dolgi potezi pride šele po njem)
  const razmikPrstov = () => {
    const [a, b] = [...kazalci.values()].filter((k) => k.tip === "touch");
    return a && b ? Math.hypot(a.x - b.x, a.y - b.y) : 0;
  };
  const dotiki = () => [...kazalci.values()].filter((k) => k.tip === "touch").length;
  let aktivna = null; // { id, tip, i, s, surove, radirka, t0, ravna, ob, drzi, drziTocka, zbrisane }
  let kretnja = null; // { ids, prej }
  let ravnilo = null; // { x, y, kot } v točkah sveta (ne strani)
  let sestilo = null; // { x, y, r } (ideja 11)
  let kotomer = null; // { x, y, kot }
  // Premik pripomočka s prsti: cilj (ravnilo, kotomer ali šestilo), nacin »razpon« pri ročaju šestila.
  let ravniloVlek = null; // { ids, prej, surovKot, cilj, nacin, surov }
  let zadnjiDotik = null;
  const nast = () => nastavitve();
  const naKaru = (i) => vrstaPapirja(strani[i]?.predloga) === "karo";
  const lokalno = (e, i) => {
    const [x, y] = vSvet(...tockaDogodka(e));
    return [x - ox(i), y - oy(i)];
  };

  function zacniPotezo(e, tip, radirka) {
    const [wx, wy] = vSvet(...tockaDogodka(e));
    const i = stranPri(wx, wy);
    if (i < 0) return false;
    const n = nast();
    const orodje = radirka ? "radirka" : n.orodje;
    // Vlek izbora (funkcija 1), le z lasom (kot v GoodNotes; pero v izboru piše naprej): iz okvirja premakne, z ročaja
    // zunaj spodnjega desnega kota poveča ali pomanjša. Znotraj samih potez vedno premik (majhen izbor na telefonu).
    if (izbor?.i === i && orodje === "laso") {
      const [x, y] = [wx - ox(i), wy - oy(i)];
      const b = izbor.okvir;
      const tol = (tip === "touch" ? 22 : 14) / kam.s;
      const vPotezah = x >= b.x0 && x <= b.x1 && y >= b.y0 && y <= b.y1;
      const nacin = !vPotezah && naRocaju(b, x, y, tol) ? "povecaj" : vOkvirju(b, x, y, 4 / kam.s) ? "premik" : null;
      if (nacin) {
        for (const s of izbor.poteze) s._vlek = true;
        aktivna = { id: e.pointerId, tip, i, t0: performance.now(), surove: [], vlek: { nacin, poteze: izbor.poteze, zacetek: [x, y], v: { ox: b.x0, oy: b.y0, f: 1, dx: 0, dy: 0 } } };
        obIzbor(null); // okence se skrije med vlekom
        narisi();
        return true;
      }
    }
    if (orodje === "laso") {
      pocistiIzbor();
      const [x, y] = [wx - ox(i), wy - oy(i)];
      aktivna = { id: e.pointerId, tip, i, t0: performance.now(), laso: true, pts: [[x, y]], surove: [] };
      risiSvezo();
      return true;
    }
    pocistiIzbor();
    aktivna = { id: e.pointerId, tip, i, t0: performance.now(), surove: [], radirka: orodje === "radirka", zbrisane: [], zbrisaniP: [], ravna: null, ob: false };
    // Radirka (funkcija 2): velikost (slikovne točke zaslona) in ali briše le del poteze; novi kosi te poteze radirke
    // funkcija 29: ozn = briše le poteze označevalnika (črnilo, trak in Evklidov zapis ostanejo)
    if (aktivna.radirka) Object.assign(aktivna, { del: !!n.radirkaDel, ozn: !!n.radirkaOzn, rZaslon: RADIRKA_PX[n.radirkaV] ?? RADIRKA_PX[1], kosi: new Set() });
    if (!aktivna.radirka) {
      const o = orodje === "oznacevalec" ? "oznacevalec" : orodje === "trak" ? "trak" : "pero";
      aktivna.s = { o, b: o === "pero" ? n.barva : o === "trak" ? "trak" : "rumena", d: n.debelina, ...(o !== "trak" && n.sirina ? { w: n.sirina } : {}), ...(o === "pero" && n.vrsta ? { k: n.vrsta } : {}), pts: [] };
      // trak: raven pas od začetka do pisala (vodoraven, ko je skoraj vodoraven), brez glajenja in pripomočkov
      if (o === "trak") Object.assign(aktivna, { ravna: "trak" });
      aktivna.s.r = o === "trak" ? 1 : undefined;
      if (!aktivna.s.r) delete aktivna.s.r;
      // Ob ravnilu: poteza gre vzdolž roba. Ob šestilu: lok na njegovem razponu. Iz središča kotomera: poltrak pod celo
      // stopinjo.
      if (ravnilo && obRavnilu([[wx, wy]], ravnilo, 22 / kam.s)) aktivna.ob = true;
      else if (sestilo && obSestilu([[wx, wy]], sestilo, 22 / kam.s)) aktivna.ob = "sestilo";
      else if (kotomer && obKotomeru([[wx, wy]], kotomer, 22 / kam.s)) aktivna.ob = "kotomer";
    }
    dodaj(e);
    return true;
  }
  function dodaj(e) {
    const a = aktivna;
    const evs = e.getCoalescedEvents?.() || [];
    for (const ev of evs.length ? evs : [e]) {
      const [x, y] = lokalno(ev, a.i);
      if (a.vlek) {
        if (!izbor) continue; // izbor je med vlekom izginil (vlek se prekliče)
        const b = izbor.okvir, g = a.vlek;
        const [W, H] = mere(a.i);
        const v = g.nacin === "povecaj" ? { ...g.v, f: faktor(b, x, y, { W, H }) } : { ...g.v, dx: x - g.zacetek[0], dy: y - g.zacetek[1] };
        g.v = omejiPremik(b, v, { W, H });
        continue;
      }
      if (a.laso) {
        const z = a.pts[a.pts.length - 1];
        if (Math.hypot(x - z[0], y - z[1]) >= 1.5 / kam.s) a.pts.push([x, y]);
        continue;
      }
      if (a.radirka) {
        // hiter vlek: vmesne točke na razmiku manj od polmera, da radirka ne preskoči dela poteze
        const z = a.zadnjaRadirka, r = (a.rZaslon ?? RADIRKA_PX[1]) / kam.s;
        const n = z ? Math.min(200, Math.floor(Math.hypot(x - z[0], y - z[1]) / (0.8 * r))) : 0;
        for (let k = 1; k <= n; k++) brisiPri(a.i, z[0] + ((x - z[0]) * k) / (n + 1), z[1] + ((y - z[1]) * k) / (n + 1));
        brisiPri(a.i, x, y);
        continue;
      }
      const p = a.tip === "pen" ? (ev.pressure > 0 ? ev.pressure : 0.5) : 0.5;
      const zad = a.surove[a.surove.length - 1];
      if (zad && Math.hypot(x - zad[0], y - zad[1]) < 0.35 / Math.max(0.5, kam.s)) continue;
      a.surove.push([x, y, p]);
      if (a.ravna === "trak") {
        const [x0, y0] = a.surove[0];
        const vodoravno = Math.abs(y - y0) < 0.15 * Math.abs(x - x0);
        a.s.pts = [[x0, y0, 0.5], [x, vodoravno ? y0 : y, 0.5]];
      } else if (a.ravna === "daljica") {
        const [A, B] = daljica(a.s.pts[0], [x, y], { karo: naKaru(a.i) });
        a.s.pts = [[...A, 0.5], [...B, 0.5]];
      } else if (a.ravna) {
        // pravokotnik, trikotnik in krog ostanejo, kot so bili prepoznani
      } else if (a.ob && !(a.ob === "sestilo" ? sestilo : a.ob === "kotomer" ? kotomer : ravnilo)) {
        // pripomoček je med potezo izginil (izklopljen): poteza ostane, kot je bila
      } else if (a.ob) {
        const svet = a.surove.map(([u, v]) => [u + ox(a.i), v + oy(a.i)]);
        let d;
        if (a.ob === "sestilo") d = obSestilu(svet, sestilo, Infinity);
        else if (a.ob === "kotomer") {
          const k = obKotomeru(svet, kotomer, Infinity);
          d = k.pts;
          pokaziKot(k.stopinje);
        } else d = obRavnilu(svet, ravnilo, Infinity);
        a.s.r = 1;
        a.s.pts = d.map(([u, v]) => [u - ox(a.i), v - oy(a.i), 0.5]);
      } else {
        const g = a.tip === "pen" ? zgladi(a.s.pts[a.s.pts.length - 1], x, y) : zgladi(a.s.pts[a.s.pts.length - 1], x, y, 0.3);
        a.s.pts.push([g[0], g[1], p]);
      }
      // Zadrži za ravno: časovnik se ponastavi ob vsakem opaznem premiku (2,5 točke zaslona).
      if (!a.ravna && !a.ob) {
        const sx = x * kam.s, sy = y * kam.s;
        if (!a.drziTocka || Math.hypot(sx - a.drziTocka[0], sy - a.drziTocka[1]) > 2.5) {
          a.drziTocka = [sx, sy];
          clearTimeout(a.drzi);
          a.drzi = setTimeout(zravnaj, DRZI_MS);
        }
      }
    }
    risiSvezo();
  }
  function zravnaj() {
    const a = aktivna;
    if (!a || a.laso || a.radirka || a.ravna || a.ob || a.surove.length < 4) return;
    const o = ravnaOblika(a.surove, { karo: naKaru(a.i) });
    if (!o) return;
    a.ravna = o.vrsta;
    a.s.r = 1;
    a.s.pts = o.pts.map(([x, y]) => [x, y, 0.5]);
    oder.classList.add("zv-pripeto");
    setTimeout(() => oder.classList.remove("zv-pripeto"), 260);
    risiSvezo();
  }
  // Radirka obriše, kar zadane, kot na papirju: poteze in tudi Evklidov zapis. Rezultat izgine ob dotiku, graf (velik,
  // učenec v njem tudi piše) šele, ko radirka po njem podrgne vsaj DRGNI točk strani v potezi radirke, ki ni zbrisala
  // nobene učenčeve poteze (brisanje oznake v grafu ne zbriše grafa).
  function brisiPri(i, x, y) {
    const a = aktivna;
    const st = strani[i];
    const r = (a.rZaslon ?? RADIRKA_PX[1]) / kam.s;
    let spremenjeno = false;
    for (let k = st.poteze.length - 1; k >= 0; k--) {
      const s = st.poteze[k];
      if (a.ozn && s.o !== "oznacevalec") {
        // zadela je le črnilo: ob koncu poteze kratko obvestilo, da radirka briše le označevalnik
        if (!a.crnilo && zadene(s, x, y, r)) a.crnilo = true;
        continue;
      }
      if (a.del) {
        // le del poteze: poteza se zamenja s kosi zunaj radirke (na istem mestu v vrstnem redu)
        let kosi = razrezi(s, x, y, r);
        if (!kosi) continue;
        // ob polni strani (strežnik sprejme največ MAX_POTEZ potez) se zbriše cela poteza namesto razreza
        if (kosi.length > 1 && st.poteze.length - 1 + kosi.length > MAX_POTEZ) kosi = [];
        a.prvotne ||= st.poteze.slice();
        st.poteze.splice(k, 1, ...kosi);
        if (a.kosi.has(s)) a.kosi.delete(s); // kos, ki je nastal med to potezo radirke
        else a.zbrisane.push(s);
        for (const n of kosi) a.kosi.add(n);
        spremenjeno = true;
        continue;
      }
      if (zadene(s, x, y, r)) {
        a.prvotne ||= st.poteze.slice();
        st.poteze.splice(k, 1);
        a.zbrisane.push(s);
        spremenjeno = true;
      }
    }
    const zadnja = a.zadnjaRadirka;
    a.zadnjaRadirka = [x, y];
    for (let k = a.ozn ? -1 : (st.predmeti || []).length - 1; k >= 0; k--) {
      const p = st.predmeti[k];
      // naloga (ideja 12), naloga s fotografije (ideja 13) in vaja (funkcija 14) čez celo širino strani: radirka jih ne
      // zbriše (odstranijo se z brisanjem strani)
      if (p.vrsta === "naloga" || p.vrsta === "foto" || p.vrsta === "vaja") continue;
      // graf in tabela (ideja 8) se zbrišeta šele, ko radirka po njima podrgne (ne ob brisanju zapisa ob njima)
      const drgni = p.vrsta === "graf" || p.vrsta === "tabela";
      if (!vPredmetu(p, x, y, drgni ? 0 : r, { tesno: true })) continue;
      if (drgni) {
        if (a.zbrisane.length) continue;
        a.drgnjenje ||= new Map();
        const pot = (a.drgnjenje.get(p) || 0) + (zadnja ? Math.hypot(x - zadnja[0], y - zadnja[1]) : 0);
        a.drgnjenje.set(p, pot);
        if (pot < DRGNI) continue;
      }
      a.prvotniP ||= st.predmeti.slice();
      st.predmeti.splice(k, 1);
      a.zbrisaniP.push(p);
      spremenjeno = true;
    }
    if (spremenjeno) narisiKmalu();
  }
  function koncajPotezo(preklici = false) {
    const a = aktivna;
    aktivna = null;
    if (!a) return;
    clearTimeout(a.drzi);
    if (a.ob === "kotomer") pokaziKot(null);
    const st = strani[a.i];
    if (a.vlek) return koncajVlek(a, preklici);
    if (a.laso) return koncajLaso(a, preklici);
    if (a.radirka) {
      // preklicana radirka (drugi prst takoj za prvim, dlan pred pisalom, pointercancel): zbrisano se vrne
      if (preklici) {
        if (a.prvotne) st.poteze.splice(0, st.poteze.length, ...a.prvotne);
        if (a.prvotniP) st.predmeti.splice(0, st.predmeti.length, ...a.prvotniP);
        return narisi();
      }
      if (a.zbrisane.length || a.zbrisaniP.length) {
        // Prvotni indeksi (posnetek pred brisanjem), naraščajoče: vstavljanje po vrsti vrne prvotni vrstni red.
        const odstranjene = a.zbrisane.map((s) => [a.prvotne.indexOf(s), s]).sort((p, q) => p[0] - q[0]);
        const pOdstranjeni = a.zbrisaniP.map((p) => [a.prvotniP.indexOf(p), p]).sort((p, q) => p[0] - q[0]);
        // delna radirka: kosi, ki so ostali (razveljavi jih odstrani in vrne cele poteze)
        // (dodaneNa: njihova mesta, da jih »ponovi« vrne na isto mesto v vrstnem redu, ne na vrh)
        const dodane = a.kosi ? st.poteze.filter((s) => a.kosi.has(s)) : [];
        const dodaneNa = dodane.map((s) => st.poteze.indexOf(s));
        zapisi({ stran: st, dodane, dodaneNa, odstranjene, pDodani: [], pOdstranjeni });
        obSpremembi(st);
      } else if (a.ozn && a.crnilo) obRadirkaOzn();
      risiSvezo();
      return;
    }
    if (preklici || !a.s.pts.length) return risiSvezo();
    const s = a.s;
    pozabiPot(s);
    // okno za povečavo (funkcija 17): kratek dotik na stran postavi okvir tja (pika ne nastane)
    if (povecava && povecavaDotik && s.o !== "trak" && kratekDotik(a)) {
      povecavaDotik(a.i, s.pts[0][0], s.pts[0][1]);
      return risiSvezo();
    }
    // Dotik traku (funkcija 3): z orodjem »Trak« ga odpre ali zapre (prekratek trak ne nastane); s peresom zaprt trak
    // odpre, na odprtem pa pero piše (pika, decimalna vejica pod trakom ostane), zapre ga orodje »Trak« ali prst.
    // Kratek dotik peresa ali označevalnika na zaprt trak (do 500 ms) ga vedno odpre, da pod trakom ne ostane skrita pika.
    const kratekTrak = s.o === "trak" && Math.hypot(s.pts[1][0] - s.pts[0][0], s.pts[1][1] - s.pts[0][1]) * kam.s < 12;
    if (kratekTrak || kratekDotik(a, 500)) {
      if (preklopiTrak(a.i, s.pts[0][0], s.pts[0][1], { leZaprte: !kratekTrak })) return risiSvezo();
      if (kratekTrak) return risiSvezo();
      // skrit rezultat (funkcija 5): dotik ga pokaže, pika ne nastane
      if (skritRezultat(a.i, s.pts[0][0], s.pts[0][1], true)) return risiSvezo();
    }
    // Dotik s peresom na obkrožen zapis (sklenjena poteza): krog postane laso in izbere, kar je v njem; pika ostane
    // nenarisana, krog izgine (razveljavi ga vrne).
    if (s.o === "pero" && !s.r && tapPeresa(a)) {
      const z = zankaPri(st.poteze, s.pts[0][0], s.pts[0][1], 10 / kam.s);
      if (z) {
        const krog = st.poteze[z.k];
        const poteze = z.kateri.map((k) => st.poteze[k]);
        st.poteze.splice(z.k, 1);
        zapisi({ stran: st, dodane: [], odstranjene: [[z.k, krog]] });
        narisi();
        obSpremembi(st);
        izbor = { i: a.i, poteze, okvir: okvirIzbora(poteze) };
        risiSvezo();
        obIzbor(izbor);
        return;
      }
    }
    // Dotik na grafu (točke na grafu, ideja 7): blizu ničle, presečišča ali teme označi točko, pika ostane nenarisana.
    if (s.o === "pero" && !s.r && kratekDotik(a)) {
      const [x, y] = s.pts[0];
      const p = predmetPri(a.i, x, y);
      if (p?.vrsta === "graf" && obDotikGrafa(a.i, p, x - p.x, y - p.y, DOTIK_TOCKE / kam.s)) return risiSvezo();
    }
    // Počečkaj za brisanje (samo prostoročno pero): poteze, ki jih čečka prečka, izginejo, čečka tudi.
    if (s.o === "pero" && !s.r && isScratch(s.pts)) {
      const zrtve = scratchVictims(st.poteze.map((p) => ({ tool: p.o === "pero" ? "pen" : "hl", pts: p.pts })), { pts: s.pts });
      if (zrtve.length) {
        const odstranjene = zrtve.map((k) => [k, st.poteze[k]]);
        for (const [k] of [...odstranjene].reverse()) st.poteze.splice(k, 1);
        zapisi({ stran: st, dodane: [], odstranjene });
        narisi();
        obSpremembi(st);
        return;
      }
    }
    // Zelo dolga poteza (več kot ~4000 točk) gre na strežnik kot več zaporednih potez (meja strežnika).
    const deli = razdeli(s);
    for (const d of deli) {
      pozabiPot(d);
      st.poteze.push(d);
    }
    zapisi({ stran: st, dodane: deli, odstranjene: [] });
    risiSvezo();
    // označevalnik pod črnilom; zaprt trak (funkcija 3) ostane nad novim zapisom
    if (s.o === "trak") obTrak("nov");
    if (s.o === "oznacevalec" || st.poteze.some((t) => t.o === "trak" && !t._odkrit)) narisi();
    else for (const d of deli) dorisi(a.i, d);
    obSpremembi(st);
  }
  // Trak pod točko (zadnji, ki je zgoraj): odpre ali zapre se le na tej napravi, ne shrani se (ob odprtju so zaprti).
  function preklopiTrak(i, x, y, { leZaprte = false } = {}) {
    const st = strani[i];
    if (!st) return false;
    for (let k = st.poteze.length - 1; k >= 0; k--) {
      const s = st.poteze[k];
      // dotik zadene trak vsaj 12 zaslonskih točk od sredine (tanek trak na telefonu)
      if (s.o === "trak" && !(leZaprte && s._odkrit) && zadene(s, x, y, Math.max(2, 12 - polmer(s) * kam.s) / kam.s)) {
        s._odkrit = !s._odkrit;
        narisi();
        obTrak(s._odkrit ? "odprt" : "zaprt");
        return true;
      }
    }
    return false;
  }
  // Skrit rezultat (funkcija 5) pod točko: obPredmet ga pokaže.
  // pisalo (tesno): le na samem »= ?«, da pika ali vejica tik ob njem ostane zapis; prst malo širše
  function skritRezultat(i, x, y, tesno = false) {
    const pr = strani[i]?.predmeti || [];
    let p = null;
    for (let k = pr.length - 1; k >= 0 && !p; k--) if (pr[k].vrsta === "racun" && pr[k].sk === 1 && vPredmetu(pr[k], x, y, tesno ? 2 : 8, { tesno })) p = pr[k];
    if (!p) return false;
    obPredmet(i, p);
    return true;
  }
  // Poteza je dotik pisala (ali miške, ne prsta): kratka in na zaslonu manjša od 6 točk, da pika ali vejica ob krogu
  // ostane zapis.
  function tapPeresa(a) {
    return a.tip !== "touch" && kratekDotik(a);
  }
  function kratekDotik(a, ms = 300) {
    const b = okvir(a.s.pts);
    return performance.now() - a.t0 < ms && Math.max(b.w, b.h) * kam.s < 6;
  }
  // Laso: kratka sled je dotik (predmet pod njo se odpre za urejanje), daljša izbere poteze peresa v njej.
  function koncajLaso(a, preklici) {
    if (preklici) return risiSvezo();
    const ob = okvir(a.pts);
    if (Math.max(ob.w, ob.h) * kam.s < DOTIK) {
      risiSvezo();
      const p = predmetPri(a.i, a.pts[0][0], a.pts[0][1]);
      if (p) obPredmet(a.i, p);
      else obPrazenDotik(a.i, a.pts[0][0], a.pts[0][1]); // prazno mesto: »Prilepi«, ko je kaj v odložišču
      return;
    }
    const st = strani[a.i];
    const kateri = zEksponenti(st.poteze, izbrane(st.poteze, a.pts));
    if (!kateri.length) {
      const p = predmetPri(a.i, (ob.x0 + ob.x1) / 2, (ob.y0 + ob.y1) / 2);
      risiSvezo();
      if (p) obPredmet(a.i, p);
      return;
    }
    const poteze = kateri.map((k) => st.poteze[k]);
    izbor = { i: a.i, poteze, okvir: okvirIzbora(poteze) };
    risiSvezo();
    obIzbor(izbor);
  }
  // Konec vleka izbora: poteze se zamenjajo s premaknjenimi (en korak zgodovine), izbor ostane na njih.
  function koncajVlek(a, preklici) {
    const st = strani[a.i];
    for (const s of a.vlek.poteze) delete s._vlek;
    const v = a.vlek.v;
    const nic = Math.abs(v.dx) * kam.s < 2 && Math.abs(v.dy) * kam.s < 2 && Math.abs(v.f - 1) < 0.01;
    if (preklici || nic || !izbor || !st) {
      narisi();
      if (izbor) obIzbor(izbor);
      return;
    }
    zamenjajIzbor(st, premakni(izbor.poteze, v), { oznake: true });
  }
  // Poteze izbora zamenja z novimi (premik, barva): en korak zgodovine, izbor gre na nove.
  // oznake: oznake zapisov v izboru (funkcija 23) gredo s premikom in povečavo v istem koraku zgodovine
  function zamenjajIzbor(st, nove, { oznake = false } = {}) {
    const zamenjane = [];
    izbor.poteze.forEach((s, k) => {
      const j = st.poteze.indexOf(s);
      if (j < 0) return;
      st.poteze[j] = nove[k];
      zamenjane.push([s, nove[k]]);
    });
    if (!zamenjane.length) return;
    const poteze = zamenjane.map(([, n]) => n);
    const pOdstranjeni = [], pDodani = [];
    if (oznake) {
      const nov = okvirIzbora(poteze);
      (st.predmeti || []).forEach((p, k) => {
        if (!vIzboru(p, izbor.okvir)) return;
        const q = premakniOznako(p, izbor.okvir, nov);
        st.predmeti[k] = q;
        pOdstranjeni.push([k, p]);
        pDodani.push(q);
      });
    }
    zapisi({ stran: st, dodane: [], odstranjene: [], zamenjane, ...(pDodani.length ? { pOdstranjeni, pDodani } : {}) });
    izbor = { i: izbor.i, poteze, okvir: okvirIzbora(poteze) };
    narisi();
    obSpremembi(st);
    obIzbor(izbor);
  }
  // Doda poteze na stran i (prilepi): en korak zgodovine, nove so izbrane.
  function dodajIzbor(i, nove) {
    const st = strani[i];
    if (!st || !nove.length) return false;
    st.poteze.push(...nove);
    zapisi({ stran: st, dodane: nove, odstranjene: [] });
    izbor = { i, poteze: nove, okvir: okvirIzbora(nove) };
    narisi();
    obSpremembi(st);
    obIzbor(izbor);
    return true;
  }
  // Vlek izbora se prekliče, ko izbor izgine (razveljavi, brisanje, menjava orodja, menjava ali brisanje strani).
  function prekliciVlek() {
    if (!aktivna?.vlek) return;
    const a = aktivna;
    aktivna = null;
    for (const s of a.vlek.poteze) delete s._vlek;
    narisi();
  }
  function pocistiIzbor() {
    prekliciVlek();
    if (!izbor) return;
    izbor = null;
    risiSvezo();
    obIzbor(null);
  }

  // Kretnja: en prst premika, dva premikata in povečujeta okoli sredine.
  const sredinaKretnje = (ids) => {
    const ps = ids.map((id) => kazalci.get(id)).filter(Boolean);
    const cx = ps.reduce((a, p) => a + p.x, 0) / ps.length, cy = ps.reduce((a, p) => a + p.y, 0) / ps.length;
    const d = ps.length > 1 ? Math.hypot(ps[0].x - ps[1].x, ps[0].y - ps[1].y) : 0;
    return { cx, cy, d, n: ps.length };
  };
  function zacniKretnjo(id) {
    if (!kretnja) kretnja = { ids: [] };
    if (!kretnja.ids.includes(id)) kretnja.ids.push(id);
    kretnja.ids = kretnja.ids.slice(-2);
    kretnja.prej = sredinaKretnje(kretnja.ids);
  }
  function premakniKretnjo() {
    const z = sredinaKretnje(kretnja.ids);
    const p = kretnja.prej;
    if (z.n !== p.n) return void (kretnja.prej = z);
    const [wx, wy] = vSvet(p.cx, p.cy);
    if (z.n > 1 && p.d > 0) kam.s *= z.d / p.d;
    omejiPovecavo();
    kam.x = wx - z.cx / kam.s;
    kam.y = wy - z.cy / kam.s;
    omeji();
    kretnja.prej = z;
    narisiKmalu();
  }
  const omejiPovecavo = () => (kam.s = Math.max(najmanjPovecava(), Math.min(6, kam.s)));

  // Ravnilo in kotomer s prsti: en prst premika, dva vrtita (pripne na 15°). Šestilo: prst na središču ga premakne
  // (na karu na presečišče), prst na ročaju spremeni razpon (na cel milimeter).
  function premakniRavnilo() {
    const v = ravniloVlek, c = v.cilj;
    const z = sredinaKretnje(v.ids);
    const p = v.prej;
    if (z.n !== p.n) return void (v.prej = { ...z, kot: koti(v.ids) });
    if (v.nacin === "razpon") {
      const [x, y] = vSvet(z.cx, z.cy);
      c.r = pripniRazpon(Math.hypot(x - c.x, y - c.y));
    } else if (v.nacin === "sestilo") {
      v.surov.x += (z.cx - p.cx) / kam.s;
      v.surov.y += (z.cy - p.cy) / kam.s;
      const i = stranPri(v.surov.x, v.surov.y);
      const na = i >= 0 && naKaru(i);
      const [x, y] = na ? pripniTocko([v.surov.x - ox(i), v.surov.y - oy(i)]) : [v.surov.x, v.surov.y];
      [c.x, c.y] = na ? [x + ox(i), y + oy(i)] : [x, y];
    } else {
      c.x += (z.cx - p.cx) / kam.s;
      c.y += (z.cy - p.cy) / kam.s;
      if (z.n > 1) {
        const k = koti(v.ids);
        v.surovKot += k - p.kot;
        c.kot = pripniKotRavnila(v.surovKot);
        z.kot = k;
      }
    }
    v.prej = { ...z, kot: z.kot ?? p.kot };
    postaviRavnilo();
  }
  const koti = (ids) => {
    const [a, b] = ids.map((id) => kazalci.get(id));
    return a && b ? Math.atan2(b.y - a.y, b.x - a.x) : 0;
  };
  function postaviRavnilo() {
    postaviSestilo();
    postaviKotomer();
    ravniloEl.hidden = !ravnilo;
    if (!ravnilo) return;
    const s = kam.s;
    const w = RAVNILO.dolzina * s, h = RAVNILO.sirina * s;
    const cx = (ravnilo.x - kam.x) * s, cy = (ravnilo.y - kam.y) * s;
    Object.assign(ravniloEl.style, { width: `${w}px`, height: `${h}px`, transform: `translate(${cx - w / 2}px, ${cy - h / 2}px) rotate(${ravnilo.kot}rad)` });
    const mm = (KARO / 5) * s;
    ravniloEl.style.setProperty("--zv-mm", `${mm}px`); // 1 mm na zaslonu (oznake na ravnilu)
    ravniloEl.style.setProperty("--zv-mal", `${mm < 3 ? mm * 5 : mm}px`); // pri majhni povečavi samo pol centimetra

  }

  const decVejica = (() => {
    try {
      return (1.5).toLocaleString(document.documentElement.lang || "sl").includes(",");
    } catch {
      return true;
    }
  })();
  function postaviSestilo() {
    sestiloEl.hidden = !sestilo;
    if (!sestilo) return;
    const s = kam.s, r = sestilo.r, rob = SESTILO.rob / s; // ročaj ostane dosegljiv tudi pri majhni povečavi
    const w = 2 * (r + rob) * s;
    const cx = (sestilo.x - kam.x) * s, cy = (sestilo.y - kam.y) * s;
    Object.assign(sestiloEl.style, { width: `${w}px`, height: `${w}px`, transform: `translate(${cx - w / 2}px, ${cy - w / 2}px)` });
    const cm = (r / (10 * MM)).toFixed(1).replace(".", decVejica ? "," : ".");
    if (sestiloEl.dataset.r !== `${r},${s}`) {
      sestiloEl.dataset.r = `${r},${s}`;
      const m = r + rob, k = rob * 0.45;
      sestiloEl.innerHTML = `<svg viewBox="${-m} ${-m} ${2 * m} ${2 * m}" aria-hidden="true">
        <circle class="zv-s-krog" r="${r}" vector-effect="non-scaling-stroke"/>
        <line class="zv-s-krak" x1="0" y1="0" x2="${r}" y2="0" vector-effect="non-scaling-stroke"/>
        <circle class="zv-s-sredisce" r="${k * 0.5}"/><circle class="zv-s-rocaj" cx="${r}" r="${k}"/>
      </svg><span class="zv-s-razpon" style="left:${50 + (r / 2 / m) * 50}%">${cm} cm</span>`;
    }
    sestiloEl.dataset.razpon = cm;
  }
  function postaviKotomer() {
    kotomerEl.hidden = !kotomer;
    if (!kotomer) return;
    const s = kam.s, m = KOTOMER.r + ROB_KOTOMERA;
    const cx = (kotomer.x - kam.x) * s, cy = (kotomer.y - kam.y) * s;
    Object.assign(kotomerEl.style, {
      width: `${2 * m * s}px`,
      height: `${(m + ROB_KOTOMERA) * s}px`,
      transformOrigin: `${m * s}px ${m * s}px`,
      transform: `translate(${cx - m * s}px, ${cy - m * s}px) rotate(${kotomer.kot}rad)`,
    });
  }
  // Med risanjem iz središča kotomera: stopinje ob konici kotomera (na papirju jih učenec prebere s skale).
  function pokaziKot(st) {
    const el = kotomerEl.querySelector(".zv-k-kot");
    el.hidden = st === null;
    if (st !== null) el.textContent = `${st}°`;
    // oznaka se vrti s kotomerom: obrnjen kotomer (spodaj navzgor) jo obrne nazaj pokonci
    const k = (((kotomer?.kot || 0) % (2 * Math.PI)) + 2 * Math.PI) % (2 * Math.PI);
    el.style.transform = `translateX(-50%)${k > Math.PI / 2 && k < (3 * Math.PI) / 2 ? " rotate(180deg)" : ""}`;
    kotomerEl.dataset.kot = st ?? "";
  }

  function dol(e) {
    const tip = e.pointerType || "mouse";
    const zdaj = performance.now();
    const [x, y] = tockaDogodka(e);
    // kapalka (funkcija 7): dotik vzame barvo poteze peresa pod njim (prazno mesto: null); nič se ne nariše
    // dlan (samo pisalo ali takoj po pisalu) in desni gumb miške kapalke ne porabita
    const dlan = tip === "touch" && (penOnly || zdaj - lastPen < 1500);
    if (kapalkaCb && !samoBranje && !kazalci.size && !dlan && !(tip !== "touch" && e.button > 0)) {
      e.preventDefault();
      const cb = kapalkaCb;
      kapalkaCb = null;
      const [wx, wy] = vSvet(x, y);
      const i = stranPri(wx, wy);
      const pot = i >= 0 ? strani[i].poteze : [];
      let b = null;
      for (let k = pot.length - 1; k >= 0 && !b; k--) if (pot[k].o === "pero" && zadene(pot[k], wx - ox(i), wy - oy(i), 8 / kam.s)) b = pot[k].b;
      return void cb(b);
    }
    if (tip === "pen") {
      lastPen = zdaj;
      if (!samoBranje && ((!penOnly && nacin !== "prst") || zdaj - penZapisan > 60000)) {
        if (nacin !== "prst") penOnly = true; // samodejno vklopljeno (nastavitve zvezka to pokažejo)
        penZapisan = zdaj;
        zabeleziPisalo();
      }
      // Dlan se je dotaknila pred pisalom: njena poteza se zavrže, pisalo ima prednost.
      if (aktivna?.tip === "touch") koncajPotezo(true);
    }
    if (tip === "touch" && !penOnly && !samoBranje && zdaj - lastPen < 1500) return; // dlan ob pisalu
    kazalci.set(e.pointerId, { x, y, tip, t: zdaj, x0: x, y0: y });
    if (tip !== "touch") niz = null;
    // dlan ob pisalu (med pisanjem ali takoj po njem) ni dotik za razveljavi
    else if (dotiki() === 1) niz = zdaj - Math.max(lastPen, penGor) > NIZ_PO_PISALU && aktivna?.tip !== "pen" ? { t0: zdaj, max: 1, premik: false } : null;
    else if (niz) {
      niz.max = Math.max(niz.max, dotiki());
      // pravi dotik: prsti pristanejo skoraj hkrati (dlan se spušča počasi, prst za prstom)
      if (zdaj - niz.t0 > NIZ_SKUPAJ) niz.premik = true;
      if (dotiki() === 2) niz.d0 = razmikPrstov();
    }
    try {
      oder.setPointerCapture(e.pointerId);
    } catch {}
    e.preventDefault();
    const piseTa = !samoBranje && (tip === "pen" || tip === "mouse" ? e.button === 0 || e.button === 5 : !penOnly);
    if (tip === "touch" && aktivna?.tip === "touch") {
      // Drugi prst: na začetku poteze (ali radirke) je to kretnja (poteza se prekliče, radirka vrne zbrisano), pozneje
      // se prezre.
      if (zdaj - aktivna.t0 < 250 || (!aktivna.vlek && !aktivna.radirka && aktivna.surove.length < 6)) {
        const prvi = aktivna.id;
        koncajPotezo(true);
        zacniKretnjo(prvi);
        zacniKretnjo(e.pointerId);
      } else if (niz) niz.premik = true; // poteza teče naprej: ni dotik za razveljavi
      return;
    }
    if (aktivna || ravniloVlek) niz && (niz.premik = true); // radirka ali ravnilo s prsti
    if (aktivna) return;
    if (ravniloVlek && tip === "touch") {
      ravniloVlek.ids = [...ravniloVlek.ids, e.pointerId].slice(-2);
      ravniloVlek.prej = { ...sredinaKretnje(ravniloVlek.ids), kot: koti(ravniloVlek.ids) };
      return;
    }
    // Samo pisalo: dlan je na strani pred pisalom (kretnja samih dotikov); pisalo ne gre v kretnjo, ampak piše.
    if (kretnja && tip === "pen" && kretnja.ids.every((id) => kazalci.get(id)?.tip === "touch")) kretnja = null;
    if (kretnja) return zacniKretnjo(e.pointerId);
    if (tip === "touch") {
      const w = vSvet(x, y), rob = SESTILO.rob / kam.s;
      const d = (p) => Math.hypot(w[0] - p[0], w[1] - p[1]);
      // majhen šestilo: ročaj in središče se prekrivata, zato prime bližji od obeh
      const dR = sestilo ? d(rocajSestila(sestilo)) : Infinity, dS = sestilo ? d([sestilo.x, sestilo.y]) : Infinity;
      // iz središča kotomera prst nariše krak (ne premakne kotomera)
      const vKotomeru = kotomer && naKotomeru(w, kotomer) && d([kotomer.x, kotomer.y]) > rob;
      const cilj = Math.min(dR, dS) <= rob ? (dR < dS ? [sestilo, "razpon"] : [sestilo, "sestilo"]) : vKotomeru ? [kotomer] : ravnilo && naRavnilu(w, ravnilo) ? [ravnilo] : null;
      if (cilj) {
        ravniloVlek = { ids: [e.pointerId], cilj: cilj[0], nacin: cilj[1] || null, surovKot: cilj[0].kot ?? 0, surov: { x: cilj[0].x, y: cilj[0].y } };
        ravniloVlek.prej = { ...sredinaKretnje(ravniloVlek.ids), kot: 0 };
        return;
      }
    }
    if (piseTa && zacniPotezo(e, tip === "pen" ? "pen" : tip, e.button === 5 || (e.buttons & 32) === 32)) return;
    zacniKretnjo(e.pointerId);
  }
  function premik(e) {
    const k = kazalci.get(e.pointerId);
    if (!k) return;
    [k.x, k.y] = tockaDogodka(e);
    if (niz && k.tip === "touch" && Math.hypot(k.x - k.x0, k.y - k.y0) > NIZ_PREMIK) niz.premik = true;
    // hitra majhna povečava: razmik med prstoma se spremeni (vsak prst se premakne malo)
    if (niz?.d0 && dotiki() >= 2 && Math.abs(razmikPrstov() - niz.d0) > NIZ_RAZMIK) niz.premik = true;
    if (aktivna?.id === e.pointerId) return dodaj(e);
    if (ravniloVlek?.ids.includes(e.pointerId)) return premakniRavnilo();
    if (kretnja?.ids.includes(e.pointerId)) premakniKretnjo();
  }
  function gor(e) {
    const k = kazalci.get(e.pointerId);
    if (k?.tip === "pen") penGor = performance.now();
    if (niz && e.type !== "pointerup") niz.premik = true; // pointercancel (sistemska kretnja) ni dotik
    kazalci.delete(e.pointerId);
    if (aktivna?.id === e.pointerId) koncajPotezo(e.type === "pointercancel" && aktivna.tip === "touch");
    if (ravniloVlek?.ids.includes(e.pointerId)) {
      ravniloVlek.ids = ravniloVlek.ids.filter((i) => i !== e.pointerId);
      if (!ravniloVlek.ids.length) ravniloVlek = null;
      else ravniloVlek.prej = { ...sredinaKretnje(ravniloVlek.ids), kot: 0 };
    }
    if (kretnja?.ids.includes(e.pointerId)) {
      kretnja.ids = kretnja.ids.filter((i) => i !== e.pointerId);
      if (!kretnja.ids.length) {
        kretnja = null;
        narisi();
      } else kretnja.prej = sredinaKretnje(kretnja.ids);
    }
    // Zadnji prst kratkega dotika z dvema ali tremi prsti: razveljavi ali ponovi (premik ali pinch ne šteje).
    if (k?.tip === "touch" && niz && !dotiki()) {
      const v = niz;
      niz = null;
      if (!samoBranje && e.type === "pointerup" && Math.max(lastPen, penGor) < v.t0 && !v.premik && (v.max === 2 || v.max === 3) && performance.now() - v.t0 < NIZ_MS) {
        const nazaj = v.max === 2;
        if (nazaj ? zgodovina.length : naprej.length) {
          (nazaj ? razveljavi : ponovi)();
          obKretnjaZgodovine(nazaj ? "razveljavi" : "ponovi");
        } else obKretnjaZgodovine(nazaj ? "nicNazaj" : "nicNaprej");
        return void (zadnjiDotik = null);
      }
    }
    // Dotik na trak ga odpre, ko dotik ne piše: prst ob »Samo pisalo«, branje (tudi miška na računalniku).
    if (k && (samoBranje || (k.tip === "touch" && penOnly)) && e.type === "pointerup" && performance.now() - k.t < 300 && Math.hypot(k.x - k.x0, k.y - k.y0) < 14 && !kazalci.size) {
      const [wx, wy] = vSvet(k.x, k.y);
      const i = stranPri(wx, wy);
      if (i >= 0 && (preklopiTrak(i, wx - ox(i), wy - oy(i)) || skritRezultat(i, wx - ox(i), wy - oy(i)))) return void (zadnjiDotik = null);
      // okno za povečavo (funkcija 17): dotik s prstom na stran postavi okvir tja
      if (i >= 0 && povecava && povecavaDotik && !samoBranje) return void ((zadnjiDotik = null), povecavaDotik(i, wx - ox(i), wy - oy(i)));
    }
    // Dvojni dotik s prstom, ko piše pisalo: zamenja pero in radirko.
    if (k?.tip === "touch" && penOnly && !samoBranje && e.type === "pointerup") {
      const zdaj = performance.now();
      // le na napravi, ki je pisalo že videla (»Samo pisalo« brez pisala dvojni dotik ne zamenja orodja)
      const tap = (lastPen > -Infinity || pisaloZnano()) && zdaj - lastPen > 500 && zdaj - k.t < 300 && Math.hypot(k.x - k.x0, k.y - k.y0) < 14 && !kazalci.size;
      if (!tap) zadnjiDotik = null;
      else if (zadnjiDotik && zdaj - zadnjiDotik.t < 400 && Math.hypot(k.x - zadnjiDotik.x, k.y - zadnjiDotik.y) < 48) {
        zadnjiDotik = null;
        obDvojniDotik();
      } else zadnjiDotik = { t: zdaj, x: k.x, y: k.y };
    }
  }
  function kolesce(e) {
    e.preventDefault();
    const [x, y] = tockaDogodka(e);
    if (e.ctrlKey || e.metaKey) {
      const [wx, wy] = vSvet(x, y);
      kam.s *= Math.exp(-e.deltaY * 0.01);
      omejiPovecavo();
      kam.x = wx - x / kam.s;
      kam.y = wy - y / kam.s;
    } else {
      const f = e.deltaMode === 1 ? 16 : e.deltaMode === 2 ? vh : 1;
      kam.x += (e.deltaX * f) / kam.s;
      kam.y += (e.deltaY * f) / kam.s;
    }
    omeji();
    narisiKmalu();
  }
  oder.addEventListener("pointerdown", dol);
  oder.addEventListener("pointermove", premik);
  oder.addEventListener("pointerup", gor);
  oder.addEventListener("pointercancel", gor);
  oder.addEventListener("lostpointercapture", (e) => kazalci.has(e.pointerId) && gor(e));
  oder.addEventListener("wheel", kolesce, { passive: false });
  oder.addEventListener("contextmenu", (e) => e.preventDefault());
  const ro = new ResizeObserver(() => velikost());
  ro.observe(oder);
  velikost();

  return {
    narisi,
    // pisalo je na strani ali je bilo pravkar (dotik dlani ob pisalu ni dotik drsnika)
    peroNedavno: () => aktivna?.tip === "pen" || performance.now() - lastPen < 1500,
    get tekoca() {
      return tekoca;
    },
    // ali je pogled na vrhu strani i (dotik sličice tekoče strani: na vrhu odpre možnosti, sicer skoči na vrh)
    naVrhuStrani: (i) => Math.abs(kam.y - (oy(i) - (vw < 600 ? 8 : 24) / kam.s)) * kam.s < 24,
    // y: mesto na strani (oznaka zapisa, funkcija 23), ki naj bo v zgornji tretjini zaslona
    // predstavitev (ideja 42): i = stran čez cel zaslon; null konča (povečava kot pred predstavitvijo)
    predstavi(i) {
      if (i == null) {
        if (predstavitev < 0) return;
        predstavitev = -1;
        velikost();
        // povečava kot pred predstavitvijo (glede na širino strani na novi velikosti zaslona)
        if (predPredstavitvijo) kam.s = prilegaj * predPredstavitvijo.s;
        predPredstavitvijo = null;
        omeji();
        narisi();
        return;
      }
      if (!strani[i]) return;
      if (predstavitev < 0) predPredstavitvijo = { s: kam.s / prilegaj };
      predstavitev = i;
      velikost();
    },
    pojdiNaStran(i, y = null) {
      kam.y = oy(i) - (vw < 600 ? 8 : 24) / kam.s + (Number.isFinite(y) ? Math.max(0, y - vh / 3 / kam.s) : 0);
      omeji();
      narisi();
    },
    dodajStran(stran, i) {
      if (izbor) pocistiIzbor(); // izbor.i bi kazal na drugo stran
      if (aktivna) koncajPotezo(true);
      for (const p of stran.poteze) p.okvir ||= okvir(p.pts);
      stran.predmeti ||= [];
      const w0 = sirinaVseh();
      strani.splice(i, 0, stran);
      // nova najširša stran (funkcija 30): prileganje širini se preračuna
      if (!poSpremembiStrani(w0)) narisi();
    },
    // funkcija 9: stran z mesta i na mesto j (zgodovina kaže na predmet strani, zato ostane pravilna)
    premakniStran(i, j) {
      if (izbor) pocistiIzbor();
      if (aktivna) koncajPotezo(true); // poteza se ne konča na drugi strani
      const [st] = strani.splice(i, 1);
      strani.splice(j, 0, st);
      pozabiRazpored();
      omeji();
      narisi();
    },
    odstraniStran(i) {
      if (izbor) pocistiIzbor();
      const w0 = sirinaVseh();
      const [st] = strani.splice(i, 1);
      for (const seznam of [zgodovina, naprej]) for (let k = seznam.length - 1; k >= 0; k--) if (seznam[k].stran === st) seznam.splice(k, 1);
      obZgodovini();
      if (poSpremembiStrani(w0)) return;
      omeji();
      narisi();
    },
    zamenjajStran(i, stran) {
      for (const p of stran.poteze) p.okvir ||= okvir(p.pts);
      stran.predmeti ||= [];
      if (izbor?.i === i || aktivna?.vlek) pocistiIzbor();
      const st = strani[i];
      for (const seznam of [zgodovina, naprej]) for (let k = seznam.length - 1; k >= 0; k--) if (seznam[k].stran === st) seznam.splice(k, 1);
      const w0 = sirinaVseh();
      strani[i] = stran;
      obZgodovini();
      if (!poSpremembiStrani(w0)) narisi();
    },
    // Živi predmeti: dodaj, zamenjaj (urejen prepis), odstrani; vse gre v zgodovino (Razveljavi in Ponovi).
    get samoPisalo() {
      return penOnly;
    },
    // Pisanje (ideja 18, v nastavitvah zvezka): »samo« pisalo, »prst« tudi prst, "" samodejno; izbira ostane na napravi.
    get nacinPisanja() {
      return nacin;
    },
    nastaviNacinPisanja(n) {
      nacin = n === "samo" || n === "prst" ? n : "";
      try {
        if (nacin) localStorage.setItem(NACIN_KEY, nacin);
        else localStorage.removeItem(NACIN_KEY);
      } catch {}
      penOnly = nacin === "samo" || (nacin === "" && (pisaloZnano() || lastPen > -Infinity));
      return penOnly;
    },
    skrijPredmete(da) {
      skrito = !!da;
      // natisnjen zapis (funkcija 31) je učenčev, ne Evklidov: ostane viden (zvezek.css .zv-skriti)
      plastPredmetov.classList.toggle("zv-skriti", skrito);
      return skrito;
    },
    dodajPredmet(i, p) {
      const st = strani[i];
      if (!st) return;
      if (skrito && p.vrsta !== "oznaka" && p.vrsta !== "povezava" && p.vrsta !== "tisk") obPokaziPredmete(); // oznaka in povezava ne razkrijeta skritih Evklidovih zapisov
      st.predmeti.push(p);
      zapisi({ stran: st, dodane: [], odstranjene: [], pDodani: [p], pOdstranjeni: [] });
      narisi();
      obSpremembi(st);
    },
    // več predmetov naenkrat (ocene vseh korakov izpeljave): en korak zgodovine
    dodajPredmete(i, ps) {
      const st = strani[i];
      if (!st || !ps.length) return;
      if (skrito) obPokaziPredmete();
      st.predmeti.push(...ps);
      zapisi({ stran: st, dodane: [], odstranjene: [], pDodani: [...ps], pOdstranjeni: [] });
      narisi();
      obSpremembi(st);
    },
    zamenjajPredmet(star, nov) {
      if (skrito && nov.vrsta !== "tisk") obPokaziPredmete();
      const st = strani.find((s) => s.predmeti.includes(star));
      if (!st) return;
      const k = st.predmeti.indexOf(star);
      st.predmeti.splice(k, 1);
      st.predmeti.push(nov);
      zapisi({ stran: st, dodane: [], odstranjene: [], pDodani: [nov], pOdstranjeni: [[k, star]] });
      narisi();
      obSpremembi(st);
    },
    // Pretvori rokopis (funkcija 31): poteze rokopisa na strani i zamenjajo predmeti ps (en ali več); en korak
    // zgodovine (Razveljavi vrne rokopis). Poteze, ki jih na strani ni več, se preskočijo. Vrne število odstranjenih.
    zamenjajPotezeSPredmetom(i, stare, ps) {
      const st = strani[i];
      if (!st) return 0;
      prekliciVlek();
      const odstranjene = stare.map((s) => [st.poteze.indexOf(s), s]).filter(([k]) => k >= 0).sort((a, b) => a[0] - b[0]);
      for (const [k] of [...odstranjene].reverse()) st.poteze.splice(k, 1);
      st.predmeti.push(...ps);
      zapisi({ stran: st, dodane: [], odstranjene, pDodani: [...ps], pOdstranjeni: [] });
      if (izbor?.i === i && izbor.poteze.some((s) => stare.includes(s))) pocistiIzbor();
      narisi();
      obSpremembi(st);
      return odstranjene.length;
    },
    odstraniPredmet(p) {
      const st = strani.find((s) => s.predmeti.includes(p));
      if (!st) return;
      const k = st.predmeti.indexOf(p);
      st.predmeti.splice(k, 1);
      zapisi({ stran: st, dodane: [], odstranjene: [], pDodani: [], pOdstranjeni: [[k, p]] });
      narisi();
      obSpremembi(st);
    },
    // Element predmeta (po izrisu se lahko spremeni širina; za postavitev in preizkuse).
    elementPredmeta: (p) => elementi.get(p) || null,
    // predmeti strani i se izrišejo znova (spremenljivke na strani: spremenjeno »a = …«)
    osveziPredmete(i) {
      const st = strani[i];
      if (!st) return;
      for (const p of st.predmeti || []) {
        const el = elementi.get(p);
        if (el) (el.remove(), elementi.delete(p));
      }
      narisi();
    },
    // --- okno za povečavo (funkcija 17) ---
    // okvir { i, x, y, w, h } (točke strani i) ali null; nariše se na plasti svežega zapisa
    nastaviPovecavo(b, obDotik = povecavaDotik) {
      povecava = b && strani[b.i] ? { ...b } : null;
      povecavaDotik = povecava ? obDotik : null;
      risiSvezo();
    },
    // levi zgornji kot vidnega dela strani pod vrhom zaslona: { i, x, y } (točke strani) ali null
    vidnoZgoraj() {
      const [wx, wy] = vSvet(Math.min(vw / 2, 24), 24);
      const [, sy] = vSvet(vw / 2, vh / 3);
      const n = Math.max(0, Math.min(strani.length - 1, stranNaY(Math.min(wy, sy))));
      const i = stranPri(Math.max(ox(n), Math.min(ox(n) + mere(n)[0], wx)), Math.min(wy, sy));
      const j = i >= 0 ? i : Math.max(0, Math.min(strani.length - 1, tekoca));
      return { i: j, x: Math.max(0, wx - ox(j)), y: Math.max(0, Math.min(mere(j)[1], wy - oy(j))) };
    },
    // Kamera pokaže okvir b strani i nad spodnjim robom (spodaj: višina okna povečave na zaslonu).
    pokazi(i, b, spodaj = 0) {
      if (!strani[i]) return;
      const rob = 12;
      const zg = (oy(i) + b.y - kam.y) * kam.s, sp = (oy(i) + b.y + b.h - kam.y) * kam.s;
      if (sp > vh - spodaj - rob) kam.y += (sp - (vh - spodaj - rob)) / kam.s;
      else if (zg < rob) kam.y -= (rob - zg) / kam.s;
      const le = (ox(i) + b.x - kam.x) * kam.s, de = (ox(i) + b.x + b.w - kam.x) * kam.s;
      if (de > vw - rob) kam.x += (de - (vw - rob)) / kam.s;
      else if (le < rob) kam.x -= (rob - le) / kam.s;
      omeji();
      narisi();
    },
    // Doda poteze na stran i (pisanje v oknu povečave): en korak zgodovine na potezo, brez izbora.
    dodajPoteze(i, nove) {
      const st = strani[i];
      if (!st || !nove.length || samoBranje) return false;
      if (st.poteze.length + nove.length > MAX_POTEZ) return false;
      for (const s of nove) pozabiPot(s);
      st.poteze.push(...nove);
      zapisi({ stran: st, dodane: nove, odstranjene: [] });
      narisi();
      obSpremembi(st);
      return true;
    },
    // Elementi (funkcija 28): poteze (levi zgornji kot točk v 0, 0) na sredino vidnega dela strani i, na kvadratek in
    // na strani; en korak zgodovine, vstavljene so izbrane (premik in povečava z lasom). false: ni prostora.
    vstavi(i, poteze) {
      const st = strani[i];
      if (!st || !poteze.length || samoBranje || st.poteze.length + poteze.length > MAX_POTEZ) return false;
      const nove = poteze.map((s) => ({ ...s, pts: s.pts.map((p) => [...p]) }));
      const b = okvirIzbora(nove);
      const [cx, cy] = vSvet(vw / 2, vh / 2);
      // sredina vidnega dela na strani i (med stranema: na njen rob)
      const [W, H] = mere(i);
      const sx = cx - ox(i), sy = Math.max(0, Math.min(H, cy - oy(i)));
      const v = omejiPremik(b, { ox: b.x0, oy: b.y0, f: 1, dx: Math.round((sx - b.w / 2) / KARO) * KARO, dy: Math.round((sy - b.h / 2) / KARO) * KARO }, { W, H });
      // ob robu strani premik omeji rob črte: navzdol na kvadratek, da točke ostanejo na mreži
      v.dx = Math.max(0, Math.floor(v.dx / KARO) * KARO);
      v.dy = Math.max(0, Math.floor(v.dy / KARO) * KARO);
      return dodajIzbor(i, premakni(nove, v));
    },
    // Okvir na zaslonu (glede na oder) za okvir v točkah strani i.
    naZaslonu(i, b) {
      return { x: (ox(i) + b.x0 - kam.x) * kam.s, y: (oy(i) + b.y0 - kam.y) * kam.s, w: b.w * kam.s, h: b.h * kam.s, vw, vh };
    },
    get izbor() {
      return izbor;
    },
    pocistiIzbor,
    // --- urejanje izbora (funkcija 1) ---
    izborKopiraj() {
      if (!izbor) return false;
      odlozisce = { poteze: izbor.poteze.map((s) => ({ ...s, pts: s.pts.map((p) => [...p]) })), okvir: { ...izbor.okvir } };
      return true;
    },
    izborIzbrisi() {
      const st = izbor && strani[izbor.i];
      if (!st) return false;
      const odstranjene = izbor.poteze.map((s) => [st.poteze.indexOf(s), s]).filter(([k]) => k >= 0).sort((p, q) => p[0] - q[0]);
      if (!odstranjene.length) return void pocistiIzbor();
      for (const [k] of [...odstranjene].reverse()) st.poteze.splice(k, 1);
      // oznake zapisov v izboru (funkcija 23) gredo z izbrisanim zapisom (Razveljavi vrne oboje)
      const pOdstranjeni = (st.predmeti || []).map((p, k) => [k, p]).filter(([, p]) => vIzboru(p, izbor.okvir));
      for (const [k] of [...pOdstranjeni].reverse()) st.predmeti.splice(k, 1);
      zapisi({ stran: st, dodane: [], odstranjene, ...(pOdstranjeni.length ? { pOdstranjeni, pDodani: [] } : {}) });
      pocistiIzbor();
      narisi();
      obSpremembi(st);
      return true;
    },
    // Polnilo (funkcija 21): sklenjeni ravni liki v izboru dobijo polnilo; če ga imajo že vsi, ga izgubijo. Vrne
    // število spremenjenih likov (0: v izboru ni sklenjenega ravnega lika).
    izborZapolni() {
      const st = izbor && strani[izbor.i];
      if (!st) return 0;
      const liki = izbor.poteze.filter(zapolnljiva);
      if (!liki.length) return 0;
      const zapolni = liki.some((s) => s.f !== 1);
      const nove = izbor.poteze.map((s) => {
        if (!zapolnljiva(s)) return s;
        const n = { ...s };
        delete n._pot;
        if (zapolni) n.f = 1;
        else delete n.f;
        return n;
      });
      zamenjajIzbor(st, nove);
      return liki.length;
    },
    // Uredi diagram (ideja 43): skica v izboru postane urejen diagram (diagram.js). Konice puščic, narisane posebej, se
    // zlijejo s puščico (izbrišejo); vse je en korak zgodovine. Vrne število spremenjenih potez; 0 brez sprememb, -1
    // ko so v izboru liki ali puščice, a je diagram že urejen.
    izborDiagram() {
      const st = izbor && strani[izbor.i];
      if (!st) return 0;
      const { nove, odstrani, spremenjenih, oblik } = urediDiagram(izbor.poteze, { karo: naKaru(izbor.i) });
      if (!spremenjenih) return oblik ? -1 : 0;
      const zamenjane = [], odstranjene = [];
      izbor.poteze.forEach((s, k) => {
        const j = st.poteze.indexOf(s);
        if (j < 0) return;
        if (odstrani.includes(k)) odstranjene.push([j, s]);
        else if (nove[k] !== s) zamenjane.push([s, nove[k]]);
      });
      odstranjene.sort((p, q) => p[0] - q[0]);
      for (const [s, n] of zamenjane) st.poteze[st.poteze.indexOf(s)] = n;
      for (const [, s] of [...odstranjene].reverse()) st.poteze.splice(st.poteze.indexOf(s), 1);
      zapisi({ stran: st, dodane: [], odstranjene, zamenjane });
      const poteze = nove.filter(Boolean).filter((s) => st.poteze.includes(s));
      izbor = poteze.length ? { i: izbor.i, poteze, okvir: okvirIzbora(poteze) } : null;
      narisi();
      obSpremembi(st);
      obIzbor(izbor);
      return spremenjenih;
    },
    izborPobarvaj(barva) {
      const st = izbor && strani[izbor.i];
      if (!st) return false;
      const nove = izbor.poteze.map((s) => {
        const n = { ...s, b: barva };
        delete n._pot;
        return n;
      });
      zamenjajIzbor(st, nove);
      return true;
    },
    imaOdlozisce,
    steviloOdlozisca: () => odlozisce?.poteze.length || 0,
    // Prilepi na stran i: na (x, y) (levi zgornji kot) ali zamaknjeno ob izvirniku. Vrne false, ko ni kaj prilepiti.
    prilepi(i, x = null, y = null) {
      if (!odlozisce?.poteze.length || !strani[i]) return false;
      const [W, H] = mere(i);
      const v = mestoLepljenja(odlozisce.okvir, x, y, { W, H });
      return dodajIzbor(i, premakni(odlozisce.poteze, v));
    },
    razveljavi,
    ponovi,
    // kapalka (funkcija 7): naslednji dotik strani vrne barvo poteze peresa pod njim (ali null); null prekliče
    kapalka(cb) {
      kapalkaCb = cb;
      oder.classList.toggle("zv-kapalka", !!cb);
      if (!cb) return;
      const prej = cb;
      kapalkaCb = (b) => (oder.classList.remove("zv-kapalka"), prej(b));
    },
    lahkoRazveljavi: () => zgodovina.length > 0,
    lahkoPonovi: () => naprej.length > 0,
    preklopiRavnilo() {
      if (ravnilo) ravnilo = null;
      else {
        const [x, y] = vSvet(vw / 2, vh / 2);
        ravnilo = { x, y, kot: 0 };
      }
      postaviRavnilo();
      return !!ravnilo;
    },
    get ravnilo() {
      return ravnilo;
    },
    // Šestilo in kotomer (ideja 11): vklop sredi zaslona, izklop.
    preklopiSestilo() {
      if (sestilo) sestilo = null;
      else {
        const [x, y] = vSvet(vw / 2, vh / 2);
        sestilo = { x, y, r: SESTILO.r };
      }
      postaviRavnilo();
      return !!sestilo;
    },
    preklopiKotomer() {
      if (kotomer) kotomer = null;
      else {
        const [x, y] = vSvet(vw / 2, vh / 2);
        kotomer = { x, y: y + KOTOMER.r / 2, kot: 0 };
      }
      postaviRavnilo();
      return !!kotomer;
    },
    get sestilo() {
      return sestilo;
    },
    get kotomer() {
      return kotomer;
    },
    unici() {
      ro.disconnect();
      cancelAnimationFrame(rafId);
      if (aktivna) clearTimeout(aktivna.drzi);
    },
  };
}
