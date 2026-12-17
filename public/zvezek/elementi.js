// Zvezek: elementi (funkcija 28 iz seznama 50). Pripravljeni narisi (koordinatni sistem, enotski krog, električni
// krog) in učenčevi shranjeni narisi (izbor z lasom → »Shrani kot element«, strežnik: server/zvezek.js elementi).
// Vstavijo se na sredino vidnega dela strani kot izbor (stran.js vstavi), ki ga učenec premakne ali poveča z lasom.
// Poteze so v točkah strani; levi zgornji kot točk elementa je v (0, 0).
import { KARO } from "./oblike.js";
import { vZapis, izZapisa, MAX_W, MAX_H } from "./poteza.js";
import { okvirIzbora } from "./laso.js";

const K = KARO;
// ravna poteza peresa (r: 1, tanka, grafit) skozi točke
const crta = (...pts) => ({ o: "pero", b: "grafit", d: 0, r: 1, pts: pts.map(([x, y]) => [x, y, 0.5]) });
const krog = (cx, cy, r, n = 72) => crta(...Array.from({ length: n + 1 }, (_, i) => [cx + r * Math.cos((2 * Math.PI * i) / n), cy + r * Math.sin((2 * Math.PI * i) / n)]));
// os s puščico na koncu (x0, y0) → (x1, y1)
function os(x0, y0, x1, y1) {
  const l = Math.hypot(x1 - x0, y1 - y0), ux = (x1 - x0) / l, uy = (y1 - y0) / l, a = 9, b = 5;
  return [crta([x0, y0], [x1, y1]), crta([x1 - ux * a - uy * b, y1 - uy * a + ux * b], [x1, y1], [x1 - ux * a + uy * b, y1 - uy * a - ux * b])];
}
// oznaki osi, kot bi ju napisal z roko
const crkaX = (x, y) => [crta([x - 4, y - 5], [x + 4, y + 5]), crta([x + 4, y - 5], [x - 4, y + 5])];
const crkaY = (x, y) => [crta([x - 4, y - 5], [x, y]), crta([x + 4, y - 5], [x - 3, y + 7])];
const ena = (x, y) => [crta([x - 2, y - 3], [x + 1, y - 6], [x + 1, y + 6])];
const plus = (x, y) => [crta([x - 4, y], [x + 4, y]), crta([x, y - 4], [x, y + 4])];

// Koordinatni sistem: osi čez 12 kvadratkov, izhodišče na sredini, oznaka na vsak kvadratek, enota 1 na obeh oseh.
function koordinatni() {
  const n = 12, s = (n / 2) * K, L = n * K;
  const p = [...os(0, s, L, s), ...os(s, L, s, 0)];
  for (let i = 1; i < n; i++) if (i !== n / 2) p.push(crta([i * K, s - 4], [i * K, s + 4]), crta([s - 4, i * K], [s + 4, i * K]));
  return [...p, ...ena(s + K, s + 16), ...ena(s - 12, s - K), ...crkaX(L - 6, s + 16), ...crkaY(s + 14, 8)];
}
// Enotski krog: osi, krog s polmerom 5 kvadratkov, oznaki 1 na obeh oseh, polmer pod kotom 40° z lokom kota.
function enotski() {
  const n = 14, s = (n / 2) * K, L = n * K, r = 5 * K;
  const fi = (40 * Math.PI) / 180, lok = Array.from({ length: 13 }, (_, i) => [s + 24 * Math.cos((fi * i) / 12), s - 24 * Math.sin((fi * i) / 12)]);
  return [
    ...os(0, s, L, s),
    ...os(s, L, s, 0),
    krog(s, s, r),
    crta([s, s], [s + r * Math.cos(fi), s - r * Math.sin(fi)]),
    crta(...lok),
    crta([s + r, s - 4], [s + r, s + 4]),
    crta([s - 4, s - r], [s + 4, s - r]),
    ...ena(s + r + 8, s + 14),
    ...ena(s - 12, s - r),
    ...crkaX(L - 6, s + 16),
    ...crkaY(s + 14, 8),
  ];
}
// Električni krog: vir (baterija) levo, upor zgoraj, žarnica desno, odprto stikalo spodaj.
function vezje() {
  const W = 12 * K, H = 8 * K, x = 12; // levi rob (plošči baterije segata 12 levo)
  const sy = H / 2, zy = H / 2, zr = 14;
  return [
    crta([x, sy - 6], [x, 0], [x + 5 * K, 0]),
    crta([x + 5 * K, -8], [x + 7 * K, -8], [x + 7 * K, 8], [x + 5 * K, 8], [x + 5 * K, -8]),
    crta([x + 7 * K, 0], [x + W, 0], [x + W, zy - zr]),
    krog(x + W, zy, zr, 48),
    crta([x + W - zr * 0.7, zy - zr * 0.7], [x + W + zr * 0.7, zy + zr * 0.7]),
    crta([x + W + zr * 0.7, zy - zr * 0.7], [x + W - zr * 0.7, zy + zr * 0.7]),
    crta([x + W, zy + zr], [x + W, H], [x + 8 * K, H]),
    crta([x + 8 * K, H], [x + 5.5 * K, H - K]),
    crta([x + 5 * K, H], [x, H], [x, sy + 6]),
    // baterija (galvanski člen): daljša tanka plošča (+) zgoraj, krajša debela (−) spodaj
    crta([x - 12, sy - 6], [x + 12, sy - 6]),
    { ...crta([x - 6, sy + 6], [x + 6, sy + 6]), d: 1 },
    ...plus(x + 20, sy - 14),
  ];
}
export const VGRAJENI = Object.freeze({ koord: koordinatni, krog: enotski, vezje });

// poteze s točkami, premaknjene tako, da je levi zgornji kot točk v (0, 0)
export function vIzhodisce(poteze) {
  let x0 = Infinity, y0 = Infinity;
  for (const s of poteze) for (const [x, y] of s.pts) (x0 = Math.min(x0, x)), (y0 = Math.min(y0, y));
  return poteze.map((s) => {
    const n = { ...s, pts: s.pts.map(([x, y, ...r]) => [x - x0, y - y0, ...r]) };
    for (const k of ["okvir", "_pot", "_vlek"]) delete n[k];
    return n;
  });
}
// izbor z lasom → vsebina elementa za strežnik (trakovi niso del risbe)
// Element je največ velikosti največje strani (brez table): večja risba s table (ideja 44) se pomanjša, ne obreže.
export function zapisElementa(poteze) {
  let p = vIzhodisce(poteze.filter((s) => s.o !== "trak"));
  let w = 0, h = 0;
  for (const s of p) for (const [x, y] of s.pts) (w = Math.max(w, x)), (h = Math.max(h, y));
  const f = Math.min(1, MAX_W / Math.max(1, w), MAX_H / Math.max(1, h));
  if (f < 1) p = p.map((s) => ({ ...s, pts: s.pts.map(([x, y, ...r]) => [x * f, y * f, ...r]) }));
  return { v: 1, poteze: p.map((s) => vZapis(s)) };
}
export const potezeElementa = (vsebina) => (vsebina?.poteze || []).map(izZapisa);
export const potezeVgrajenega = (k) => vIzhodisce(VGRAJENI[k]?.() || []);

// Sličica: risba v platnu (w × h slikovnih točk CSS), na sredini, pomanjšana, ozadje papirja.
export function narisiSlicico(cv, poteze, { risiPotezo, ozadje = "#fffefb", w = 112, h = 84 }) {
  const dpr = Math.min(2, globalThis.devicePixelRatio || 1);
  cv.width = Math.round(w * dpr);
  cv.height = Math.round(h * dpr);
  const g = cv.getContext("2d");
  g.fillStyle = ozadje;
  g.fillRect(0, 0, cv.width, cv.height);
  if (!poteze.length) return;
  const b = okvirIzbora(poteze);
  const f = Math.min((w - 12) / (b.w || 1), (h - 12) / (b.h || 1), 1.2);
  g.setTransform(dpr * f, 0, 0, dpr * f, dpr * (w / 2 - (b.x0 + b.w / 2) * f), dpr * (h / 2 - (b.y0 + b.h / 2) * f));
  for (const s of poteze) risiPotezo(g, s);
}
