// Zvezek: prepoznava oblik in pripenjanje na karo (čiste funkcije, test/zvezek-geometrija.test.js).
// »Zadrži za ravno« (kot GoodNotes): poteza, pri kateri učenec na koncu pisalo zadrži, postane daljica ali
// pravokotnik. Brez zadržanja ostane prostoročna, zato ni lažnih pretvorb. Na karu gredo krajišča na presečišče, ko
// so mu bližje od ¼ kara; daljica se poravna na 0°, 45° ali 90°, ko je kot blizu; pravokotnik gre na črte kara.
// Ravnilo: poteza ob robu ravnila postane daljica vzdolž roba (projekcija).
import { okvir, dolzina, doDaljice } from "./poteza.js";

export const KARO = 20; // ≈ 5 mm pri povečavi 1
export const CRTE = 30; // razmik črt na strani s črtami
export const ROB_X = 20; // levi rob za Evklidov zapis: en kvadratek od roba strani (brez rdeče črte, j 3. 12. 2026)
// Delitev strani (j 3. 12. 2026): levo dve tretjini za besedilo nalog in rezultate, desno tretjina za račune in
// stranske zapiske; črta na karu (28 kar od levega roba strani, desni stolpec 12 kar).
export const DELITEV_X = 560;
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
  return { x0: b.x0, y0: b.y0, x1: b.x1, y1: b.y1 };
}

// Ravna oblika iz poteze: { vrsta: "daljica" | "pravokotnik", pts: [[x, y], …] } ali null.
// karo: pripni na presečišča oziroma črte kara.
export function ravnaOblika(pts, { karo = false } = {}) {
  const p = pts.map(([x, y]) => [x, y]);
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
