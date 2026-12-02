// Zvezek: laso (čiste funkcije, test/zvezek-laso.test.js). Učenec z orodjem Laso obkroži zapisano; izbrane poteze gredo
// kot slika na branje (public/zvezek/evklid.js preberi → POST /api/students/:id/calc/read), iz prepisa nastane živ
// predmet Evklida (račun ali graf) ob izboru.
import { okvir, polmer } from "./poteza.js";

// Poteza je izbrana, ko je vsaj ta delež njenih točk v lasu (pol čez rob ne šteje, cela v lasu vedno).
export const DELEZ = 0.6;
// Laso, manjši od tega (slikovne točke zaslona), je dotik: izbere živ predmet pod pisalom, ne potez.
export const DOTIK = 14;

// Ali je točka v mnogokotniku (pravilo lihega števila presečišč; laso se sam zapre med zadnjo in prvo točko).
export function vLasu([x, y], poli) {
  let v = false;
  for (let i = 0, j = poli.length - 1; i < poli.length; j = i++) {
    const [xi, yi] = poli[i], [xj, yj] = poli[j];
    if (yi > y !== yj > y && x < ((xj - xi) * (y - yi)) / (yj - yi) + xi) v = !v;
  }
  return v;
}

// Indeksi potez peresa, ki jih laso zajame (označevalnika ne bere nihče). Hiter izločitveni test z okvirjem lasa.
export function izbrane(poteze, poli, delez = DELEZ) {
  if (!Array.isArray(poli) || poli.length < 3) return [];
  const L = okvir(poli);
  const out = [];
  poteze.forEach((s, k) => {
    if (s.o !== "pero" || !s.pts.length) return;
    const b = s.okvir || okvir(s.pts);
    if (b.x1 < L.x0 || b.x0 > L.x1 || b.y1 < L.y0 || b.y0 > L.y1) return;
    let n = 0;
    for (const p of s.pts) if (vLasu(p, poli)) n++;
    if (n / s.pts.length >= delez) out.push(k);
  });
  return out;
}

// Okvir izbranih potez z debelino črte (točke strani).
export function okvirIzbora(poteze) {
  let x0 = Infinity, y0 = Infinity, x1 = -Infinity, y1 = -Infinity;
  for (const s of poteze) {
    const b = s.okvir || okvir(s.pts);
    const r = polmer(s, 1);
    x0 = Math.min(x0, b.x0 - r);
    y0 = Math.min(y0, b.y0 - r);
    x1 = Math.max(x1, b.x1 + r);
    y1 = Math.max(y1, b.y1 + r);
  }
  return { x0, y0, x1, y1, w: x1 - x0, h: y1 - y0 };
}

// Velikost slike za branje (kot okno »Piši« kalkulatorja, public/crnilo.js exportImage): rob 16 točk, daljša stranica
// največ 1000 slikovnih točk, krajša vsaj 220 (drobna pisava se poveča), povečava vsaj 1,5.
export function merilo(w, h) {
  const k = Math.min(1000 / Math.max(w, h, 1), Math.max(1.5, 220 / Math.max(1, Math.min(w, h))));
  return { k, W: Math.max(1, Math.round(w * k)), H: Math.max(1, Math.round(h * k)) };
}
export const ROB_SLIKE = 16;

// Kam gre rezultat računa: desno od zapisa na isti višini, če je tam dovolj prostora, sicer pod zapisom.
// sirina = ocenjena širina rezultata (točke strani). Vrne levi rob in sredino vrstice.
export function mestoRezultata(ok, sirina, { W = 800, H = 1120, rob = 12 } = {}) {
  const y = (ok.y0 + ok.y1) / 2;
  if (ok.x1 + rob + sirina <= W - rob) return { x: ok.x1 + rob, y };
  const v = Math.max(24, Math.min(ok.h, 80));
  return { x: Math.max(rob, Math.min(ok.x0, W - rob - sirina)), y: Math.min(H - v / 2, ok.y1 + rob + v / 2) };
}

// Kam gre graf: pod zapisom (širina w, višina h), na strani; če pod zapisom ni prostora, nad njim.
export function mestoGrafa(ok, { w = 360, h = 260, W = 800, H = 1120, rob = 12 } = {}) {
  const x = Math.max(rob, Math.min(ok.x0, W - rob - w));
  const y = ok.y1 + rob + h <= H - rob ? ok.y1 + rob : Math.max(rob, ok.y0 - rob - h);
  return { x, y, w, h };
}
