// Zvezek: izris strani in potez (iz stran.js, razdelitev velikih datotek): pot poteze, E-papir in barva papirja,
// črnilo na temnem papirju, svinčnik, papir s predlogo in osmi, cela stran, sličica in izrez. Risalni pogon
// (stran.js ustvariPogon) in drugi moduli to uvažajo prek stran.js (ponovni izvoz), zato se uvozi niso spremenili.
import { obris, okvir, barvaHex, polmer, TRAK_BARVA, OZN_BARVA, zapolnljiva, POLNILO_ALFA, FORMATI, mereStrani, obseg, jeNeskoncna, obmocjeCrnila, okvirCrnila } from "./poteza.js";
import { KARO, CRTE, PREDLOGE_STRANI, crtaDelitve, delePredloge, napisPredloge, izhodisce } from "./oblike.js";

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
export let epapir = false;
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
// ob: obseg neskončne table [x0, y0, x1, y1] (lahko z negativnim izhodiščem; brez: [0, 0, W, H]). Papir in mreža se
// rišeta le v preseku obsega in okna (tabla je lahko 32000 × 32000 točk: nič sorazmernega z obsegom); mreža je pripeta
// na točko 0 strani, zato se ob rasti ne premakne. Osi (koord) in delitev ostanejo v začetnem [W, H].
export function risiPapir(c, predloga, lw, okno = null, [W, H] = FORMATI.a4, ob = null) {
  const nesk = !!ob;
  const [X0, Y0, X1, Y1] = ob || [0, 0, W, H];
  okno ||= { x0: X0, y0: Y0, x1: X1, y1: Y1 };
  const temen = jePapirTemen();
  const x0 = Math.max(X0, okno.x0), x1 = Math.min(X1, okno.x1), y0 = Math.max(Y0, okno.y0), y1 = Math.min(Y1, okno.y1);
  c.fillStyle = epapir ? "#fff" : BARVE_PAPIRJA[papir];
  if (x1 > x0 && y1 > y0) c.fillRect(x0, y0, x1 - x0, y1 - y0);
  // Črte predloge na cele slikovne točke zaslona (ostre); brez okna (sličica) brez pripenjanja.
  const px = okno.px || ((x) => x), py = okno.py || ((y) => y);
  c.lineWidth = okno.lwMreza || lw;
  const modra = (a) => (epapir ? `rgba(0, 0, 0, ${Math.min(0.85, a * 1.5)})` : temen ? `rgba(150, 180, 230, ${Math.min(0.7, a * 0.85)})` : `rgba(70, 110, 170, ${a})`);
  // mreža s korakom k (navpične in vodoravne črte); pregosta pri majhni povečavi se ne riše
  // Na zaslonu (okno.px) gost kar (3–6 slikovnih točk, od daleč na tabli, ideja 44) da moiré: riše se le vsaka 5. črta.
  const mreza = (k, a, redci = false) => {
    // neskončna tabla od daleč (kar pod 3 slikovne točke): ostane vsaka 5. črta, da se na veliki tabli vidi, kje si
    if (k / lw < 3 && !(redci && nesk && okno.px && (5 * k) / lw >= 3)) return;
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
  // črte na zaslonu: pregoste (manj kot 4 slikovne točke narazen) od daleč niso več črte, ampak modra ploskev; enako
  // na neskončni tabli brez okna (sličica: obseg ima lahko več kot 1000 vrstic)
  if (predloga === "crte" && ((!okno.px && !nesk) || CRTE / lw >= 4)) {
    c.strokeStyle = epapir ? "rgba(0, 0, 0, 0.5)" : modra(0.38);
    c.beginPath();
    // neskončna tabla brez zgornjega roba (tabla raste tudi navzgor)
    for (let y = Math.max(nesk ? -Infinity : 3 * CRTE, Math.ceil(y0 / CRTE) * CRTE); y <= y1; y += CRTE) (c.moveTo(x0, py(y)), c.lineTo(x1, py(y)));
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
// Neskončna tabla: papir in črnilo v njenem obsegu (obseg, lahko negativne koordinate).
export function risiStran(c, stran, lw, okno) {
  risiPapir(c, stran.predloga, lw, okno, mereStrani(stran), jeNeskoncna(stran) ? obseg(stran) : null);
  risiCrnilo(c, stran, okno);
}
// Črnilo strani (brez papirja), izrezano na obseg; okno: le poteze v njem (brez: vse).
function risiCrnilo(c, stran, okno) {
  const [X0, Y0, X1, Y1] = obseg(stran);
  c.save();
  c.beginPath();
  c.rect(X0, Y0, X1 - X0, Y1 - Y0);
  c.clip();
  const vidna = (s) => {
    if (okno?.skrij?.(s)) return false; // plast »svinčnik« skrita (ideja 49): le na zaslonu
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
// Raven podrobnosti (načrt neskoncna-tabla-nacrt.md, korak 6): neskončna tabla z vsaj `potez` potezami se pri povečavi
// pod `povecava` ne riše več poteza za potezo (Path2D vsake poteze v vsakem okvirju), ampak iz predizrisane slike črnila:
// območje je okvir potez z robom `rob` (v obsegu), ne ves obseg, da je slika čim ostrejša; največ `px` slikovnih točk po
// daljši stranici (na telefonu `pxTelefon`; 2048 × 2048 je 16 MB, pod mejo platna na iOS). Slika se uporabi le, ko je
// dovolj ostra (`ostrina`: slikovne točke zaslona na slikovno točko slike, sicer poteza za potezo). Slika se ob novi
// potezi v območju dopolni, ob vsaki drugi spremembi (razveljavi, laso, radirka, barva, trak, papir, obseg, poteza
// zunaj območja) pa izriše na novo. Meritev: test/zvezek-meritev-izrisa.mjs.
export const LOD = Object.freeze({ povecava: 0.35, potez: 200, px: 2048, pxTelefon: 1024, slik: 2, ostrina: 1.5, rob: 200 });
const naTelefonu = () => {
  try {
    return Math.min(screen.width, screen.height) < 600;
  } catch {
    return false;
  }
};
// Slika črnila strani st za raven podrobnosti (ali null, ko je ni mogoče uporabiti: izbor med vlekom se riše posebej;
// slika bi bila pri povečavi zaslona kz (slikovne točke zaslona na točko strani) premalo ostra: kz > LOD.ostrina · k).
// slike: Map stran → { cv, ob (območje slike), k, risane, trak, kljuc } (največ LOD.slik, najstarejša se sprosti).
export function slikaCrnila(slike, st, kz = 0) {
  const p = st.poteze;
  let odkritih = 0;
  for (const s of p) {
    if (s._vlek) return null;
    if (s._odkrit) odkritih++;
  }
  const ob = obseg(st), kljuc = `${papir}|${epapir}|${odkritih}|${ob.join(",")}`;
  let L = slike.get(st);
  if (L) {
    slike.delete(st);
    slike.set(st, L); // nazadnje uporabljena na konec
    let enake = L.kljuc === kljuc && p.length >= L.risane.length;
    for (let j = 0; enake && j < L.risane.length; j++) enake = p[j] === L.risane[j];
    const nove = enake ? p.slice(L.risane.length) : null;
    // nova poteza peresa v območju slike gre na vrh (označevalnik je pod črnilom, trak nad njim: tedaj na novo)
    const vSliki = (s) => {
      const b = s.okvir || okvir(s.pts || []), r = polmer(s, 1) + 1;
      return b.x0 - r >= L.ob[0] && b.y0 - r >= L.ob[1] && b.x1 + r <= L.ob[2] && b.y1 + r <= L.ob[3];
    };
    if (nove && !L.trak && nove.every((s) => s.o === "pero" && vSliki(s))) {
      if (kz > LOD.ostrina * L.k) return null;
      for (const s of nove) risiPotezo(L.c, s);
      L.risane = p.slice();
      return L;
    }
  }
  const b = okvirCrnila({ ...st, predmeti: [] }) || ob;
  const [X0, Y0, X1, Y1] = [Math.max(ob[0], b[0] - LOD.rob), Math.max(ob[1], b[1] - LOD.rob), Math.min(ob[2], b[2] + LOD.rob), Math.min(ob[3], b[3] + LOD.rob)];
  const W = Math.max(1, X1 - X0), H = Math.max(1, Y1 - Y0);
  const naj = naTelefonu() ? LOD.pxTelefon : LOD.px, k = Math.min(naj / W, naj / H);
  // premalo ostra: poteza za potezo (prejšnja slika te strani se ne izriše na novo)
  if (kz > LOD.ostrina * k) return null;
  if (!L) {
    const cv = document.createElement("canvas");
    L = { cv, c: cv.getContext("2d") };
    slike.set(st, L);
    for (const [s, l] of slike) if (slike.size > LOD.slik && s !== st) (slike.delete(s), (l.cv.width = l.cv.height = 0));
  }
  const w = Math.max(1, Math.ceil(W * k)), h = Math.max(1, Math.ceil(H * k));
  if (L.cv.width !== w || L.cv.height !== h) (L.cv.width = w), (L.cv.height = h);
  L.c.setTransform(1, 0, 0, 1, 0, 0);
  L.c.clearRect(0, 0, w, h);
  L.c.setTransform(k, 0, 0, k, -X0 * k, -Y0 * k);
  risiCrnilo(L.c, st, null);
  Object.assign(L, { kljuc, risane: p.slice(), trak: p.some((s) => s.o === "trak"), k, ob: [X0, Y0, X1, Y1] });
  return L;
}
// Sprosti sliko črnila strani st (brez: vse) in njen pomnilnik (iOS).
export function sprostiSlike(slike, st = undefined) {
  for (const [s, l] of slike) if (st === undefined || s === st) (slike.delete(s), (l.cv.width = l.cv.height = 0));
}
// Slika črnila L (slikaCrnila) na kontekst c strani: le vidni del okna (cele slikovne točke slike); slika pokriva
// območje črnila L.ob.
export function narisiSlikoCrnila(c, L, okno) {
  const [A0, B0] = L.ob;
  const a = Math.max(0, Math.floor((okno.x0 - A0) * L.k)), b = Math.max(0, Math.floor((okno.y0 - B0) * L.k));
  const x1 = Math.min(L.cv.width, Math.ceil((okno.x1 - A0) * L.k)), y1 = Math.min(L.cv.height, Math.ceil((okno.y1 - B0) * L.k));
  if (x1 > a && y1 > b) c.drawImage(L.cv, a, b, x1 - a, y1 - b, A0 + a / L.k, B0 + b / L.k, (x1 - a) / L.k, (y1 - b) / L.k);
}

// Tabla iz kosov od daleč (zvezek-kosi.js, kosi-vse.js obrisiKosov): okvirji črnila nenaloženih kosov iz kazala, rahlo
// osenčeni čez papir (stran → [[x0, y0, x1, y1] …]; le stran v urejevalniku, ne kopije za tisk ali sličico).
export const obrisiKosov = new WeakMap();
export function risiObriseKosov(c, st, okno) {
  const obrisi = obrisiKosov.get(st);
  if (!obrisi?.length) return;
  c.save();
  c.fillStyle = epapir ? "rgba(0, 0, 0, 0.12)" : jePapirTemen() ? "rgba(226, 232, 240, 0.14)" : "rgba(15, 23, 42, 0.08)";
  for (const [x0, y0, x1, y1] of obrisi) if (!okno || !(x1 < okno.x0 || x0 > okno.x1 || y1 < okno.y0 || y0 > okno.y1)) c.fillRect(x0, y0, x1 - x0, y1 - y0);
  c.restore();
}

// Sličica strani (traku strani). Stran druge velikosti ali lege (funkcija 30) je v okvirju sličice pomanjšana na
// sredino, s tankim robom (okvir sličice tedaj nima ozadja papirja, zvezek.css canvas[data-format]).
// Neskončna tabla: okvir črnila (z robom, vsaj kot stran A4 ležeče; poteza.js obmocjeCrnila), ne ves obseg (načrt,
// priloga F). Pri več kot SLICICA_POTEZ potezah se izris predpomni do naslednje spremembe (iste poteze, isto platno).
export const SLICICA_POTEZ = 1500;
const slicice = new WeakMap(); // stran → { kljuc, risane, cv }
export function narisiSlicico(platno, stran) {
  const dpr = Math.min(2, devicePixelRatio || 1);
  const [X0, Y0, X1, Y1] = jeNeskoncna(stran) ? obmocjeCrnila(stran, { rob: 40, min: [800, 600] }) : obseg(stran), W = X1 - X0, H = Y1 - Y0;
  const w = platno.clientWidth || 72, h = platno.clientHeight || Math.round((w * H) / W);
  const k = Math.min(w / W, h / H);
  platno.width = Math.round(w * dpr);
  platno.height = Math.round(h * dpr);
  if (stran?.format && stran.format !== "a4") platno.dataset.format = stran.format;
  else delete platno.dataset.format;
  const c = platno.getContext("2d");
  const p = stran?.poteze || [];
  // napisi predloge so v jeziku vmesnika (oblike.js nastaviNapisePredlog): drug jezik, nova sličica
  const napisi = PREDLOGE_STRANI.includes(stran?.predloga) ? delePredloge(stran.predloga).napisi.map((n) => napisPredloge(n.k)).join("|") : "";
  const kljuc = `${platno.width}x${platno.height}|${stran?.predloga}|${papir}|${epapir}|${X0},${Y0},${X1},${Y1}|${(stran?.predmeti || []).length}|${napisi}`;
  const prej = p.length > SLICICA_POTEZ ? slicice.get(stran) : null;
  if (prej && prej.kljuc === kljuc && prej.risane.length === p.length && prej.risane.every((s, j) => s === p[j] && !s._odkrit === prej.zaprti[j])) {
    c.setTransform(1, 0, 0, 1, 0, 0);
    c.clearRect(0, 0, platno.width, platno.height);
    c.drawImage(prej.cv, 0, 0);
    platno.dataset.predpomnjena = "1";
    return;
  }
  delete platno.dataset.predpomnjena;
  const x = (w - W * k) / 2, y = (h - H * k) / 2;
  c.setTransform(k * dpr, 0, 0, k * dpr, (x - X0 * k) * dpr, (y - Y0 * k) * dpr);
  risiStran(c, stran, 1 / (k * dpr));
  if (platno.dataset.format) {
    c.strokeStyle = jePapirTemen() ? "rgba(226, 232, 240, 0.5)" : "rgba(15, 23, 42, 0.3)";
    c.lineWidth = 1 / (k * dpr);
    c.strokeRect(X0, Y0, W, H);
  }
  if (p.length > SLICICA_POTEZ) {
    const cv = slicice.get(stran)?.cv || document.createElement("canvas");
    [cv.width, cv.height] = [platno.width, platno.height];
    cv.getContext("2d").drawImage(platno, 0, 0);
    slicice.set(stran, { kljuc, risane: p.slice(), zaprti: p.map((s) => !s._odkrit), cv });
  } else slicice.delete(stran);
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
