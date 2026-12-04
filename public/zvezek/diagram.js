// Uredi diagram (ideja 43): izbor z lasom (skica sil na telo, škatle in puščice) postane urejen diagram. Brez AI, le
// geometrija iz oblike.js:
//  1. vsaka večja prostoročna poteza peresa postane ravna oblika (pravokotnik, krog, elipsa, mnogokotnik, daljica,
//     puščica), kot pri »Zadrži za ravno«; majhne poteze (črke, oznake F, mg) ostanejo, kot so;
//  2. puščica, narisana v dveh potezah (daljica in konica »V« ob enem koncu), postane ena puščica;
//  3. liki s skoraj enako višino ali navpičnico središča se poravnajo v vrsto ali stolpec;
//  4. konci daljic in puščic se pripnejo na like: blizu središča lika na središče (prijemališče sile), blizu roba na
//     rob (povezovalnik), nato se smer poravna na 0°, 45° ali 90°, ko je blizu.
// Čiste funkcije (preizkusi v test/zvezek-diagram.test.js); stran.js izborDiagram zapiše spremembo v zgodovino.
import { okvir } from "./poteza.js";
import { ravnaOblika, jePuscica, tockePuscice, douglasPeucker, pripniKot, pripniTocko, KARO } from "./oblike.js";

export const DIAGRAM = Object.freeze({ najmanj: 36, poravnaj: 12, pripni: 18, sredina: 0.3 });

const d2 = (p, q) => Math.hypot(q[0] - p[0], q[1] - p[1]);
const xy = (pts) => pts.map(([x, y]) => [x, y]);
const sklenjen = (pts) => pts.length >= 4 && d2(pts[0], pts[pts.length - 1]) <= 1;

// Vrsta že ravne poteze (s.r) iz njenih točk: lik (sklenjen), puščica [A, B, k1, B, k2] ali daljica [A, B].
export function vrstaRavne(pts) {
  if (sklenjen(pts)) return "lik";
  if (pts.length === 5 && d2(pts[1], pts[3]) < 0.01) return "puscica";
  if (pts.length === 2) return "daljica";
  return null;
}

// Presečišče daljice p–q z daljico a–b: parameter t na p–q (0…1) ali null.
function presek(p, q, a, b) {
  const rx = q[0] - p[0], ry = q[1] - p[1], sx = b[0] - a[0], sy = b[1] - a[1];
  const den = rx * sy - ry * sx;
  if (Math.abs(den) < 1e-9) return null;
  const t = ((a[0] - p[0]) * sy - (a[1] - p[1]) * sx) / den;
  const u = ((a[0] - p[0]) * ry - (a[1] - p[1]) * rx) / den;
  return u >= 0 && u <= 1 ? t : null;
}
// Ali je točka znotraj sklenjenega obrisa (soda-liha).
function znotraj([x, y], v) {
  let in_ = false;
  for (let i = 0, j = v.length - 1; i < v.length; j = i++) {
    const [xi, yi] = v[i], [xj, yj] = v[j];
    if (yi > y !== yj > y && x < ((xj - xi) * (y - yi)) / (yj - yi) + xi) in_ = !in_;
  }
  return in_;
}
// Najbližja točka na obrisu in razdalja.
function naObrisu([x, y], v) {
  let naj = null, r = Infinity;
  for (let i = 0; i + 1 < v.length; i++) {
    const a = v[i], b = v[i + 1];
    const dx = b[0] - a[0], dy = b[1] - a[1], l2 = dx * dx + dy * dy;
    const k = l2 ? Math.max(0, Math.min(1, ((x - a[0]) * dx + (y - a[1]) * dy) / l2)) : 0;
    const p = [a[0] + k * dx, a[1] + k * dy];
    const d = Math.hypot(x - p[0], y - p[1]);
    if (d < r) (r = d), (naj = p);
  }
  return { p: naj, r };
}

// Konica »V« (druga poteza) ob koncu daljice A–B: vrne konec, h kateremu kaže, in dolžino kraka, ali null.
export function konicaOb(A, B, glava) {
  const g = xy(glava);
  if (g.length < 3) return null;
  const b = okvir(g);
  const v = douglasPeucker(g, Math.max(2, 0.12 * Math.max(b.w, b.h)));
  if (v.length !== 3) return null;
  const [C, X, E] = v;
  for (const [od, k] of [[A, B], [B, A]]) {
    if (d2(X, k) > Math.max(10, 0.3 * Math.min(d2(X, C), d2(X, E)) + 6)) continue;
    // sintetična puščica v eni potezi: daljica od..k (zgoščena), nato krak, nazaj v vrh in drugi krak
    const L = Array.from({ length: 6 }, (_, i) => [od[0] + ((k[0] - od[0]) * i) / 6, od[1] + ((k[1] - od[1]) * i) / 6]);
    // konica se premakne na konec daljice (ta je lahko pripet na karo)
    const z = [k[0] - X[0], k[1] - X[1]], T = (q) => [q[0] + z[0], q[1] + z[1]];
    const u = jePuscica([...L, k, T(C), k, T(E)]);
    if (u) return { od, do: k, krak: u.krak };
  }
  return null;
}

// Uredi izbrane poteze. poteze: poteze strani (z s.pts [x, y, tlak], s.o, s.r …). Vrne { nove, odstrani, spremenjenih }:
// nove ima isto dolžino kot poteze (null za potezo, ki se je zlila v drugo: konica puščice), odstrani so indeksi teh.
export function urediDiagram(poteze, { karo = false } = {}) {
  const P = DIAGRAM;
  // 1. ravne oblike
  const el = poteze.map((s) => {
    if (s.o !== "pero" || !s.pts?.length) return { s, vrsta: null };
    if (s.r) return { s, vrsta: vrstaRavne(s.pts), pts: xy(s.pts) };
    const b = okvir(s.pts);
    if (Math.hypot(b.w, b.h) < P.najmanj || s.pts.length < 4) return { s, vrsta: null, majhna: true };
    const o = ravnaOblika(xy(s.pts), { karo });
    if (!o) return { s, vrsta: null };
    const vrsta = o.vrsta === "puscica" ? "puscica" : o.vrsta === "daljica" ? "daljica" : "lik";
    return { s, vrsta, pts: o.pts, nova: true };
  });
  // 2. puščice iz dveh potez: daljica + majhna poteza »V« ob koncu
  const odstrani = new Set();
  for (const e of el) {
    if (e.vrsta !== "daljica") continue;
    const [A, B] = e.pts;
    let naj = null;
    el.forEach((g, k) => {
      if (g === e || odstrani.has(k) || g.vrsta || g.s.o !== "pero" || !g.s.pts) return;
      const gb = okvir(g.s.pts);
      if (Math.max(gb.w, gb.h) > 0.6 * d2(A, B)) return;
      const u = konicaOb(A, B, g.s.pts);
      const r = u && d2([(gb.x0 + gb.x1) / 2, (gb.y0 + gb.y1) / 2], u.do);
      if (u && (!naj || r < naj.r)) naj = { k, u, r };
    });
    if (!naj) continue;
    odstrani.add(naj.k);
    e.vrsta = "puscica";
    e.pts = tockePuscice(naj.u.od, naj.u.do, naj.u.krak);
    e.nova = true;
  }
  // 3. liki: poravnaj središča v vrsto ali stolpec
  const liki = el.filter((e) => e.vrsta === "lik");
  const sredisce = (e) => {
    const b = okvir(e.pts);
    return [(b.x0 + b.x1) / 2, (b.y0 + b.y1) / 2];
  };
  for (const os of [0, 1]) {
    const ostali = [...liki];
    while (ostali.length) {
      const prvi = ostali.shift();
      const skupina = [prvi, ...ostali.filter((e) => Math.abs(sredisce(e)[os] - sredisce(prvi)[os]) <= P.poravnaj)];
      for (const e of skupina.slice(1)) ostali.splice(ostali.indexOf(e), 1);
      if (skupina.length < 2) continue;
      let cilj = skupina.reduce((v, e) => v + sredisce(e)[os], 0) / skupina.length;
      if (karo) cilj = Math.round(cilj / (KARO / 2)) * (KARO / 2);
      for (const e of skupina) {
        const z = cilj - sredisce(e)[os];
        if (Math.abs(z) < 1e-6) continue;
        e.pts = e.pts.map((p) => (os ? [p[0], p[1] + z] : [p[0] + z, p[1]]));
        e.nova = true;
      }
    }
  }
  // 4. konci daljic in puščic na like
  const pripni = (P0, drugi) => {
    let naj = null;
    for (const l of liki) {
      const b = okvir(l.pts);
      const c = [(b.x0 + b.x1) / 2, (b.y0 + b.y1) / 2];
      const notri = znotraj(P0, l.pts);
      if (notri && d2(P0, c) <= P.sredina * Math.min(b.w, b.h)) return { p: c, sredina: true };
      const o = naObrisu(P0, l.pts);
      if (!notri && o.r > P.pripni) continue;
      // rob: presečišče premice od drugega konca proti P0 z obrisom, najbližje P0 (smer ostane)
      let t = null;
      for (let i = 0; i + 1 < l.pts.length; i++) {
        const x = presek(drugi, P0, l.pts[i], l.pts[i + 1]);
        if (x != null && x > 0 && (t == null || Math.abs(x - 1) < Math.abs(t - 1))) t = x;
      }
      const p = t != null && Math.abs(t - 1) * d2(drugi, P0) <= Math.max(P.pripni, 0.5 * Math.min(b.w, b.h)) ? [drugi[0] + (P0[0] - drugi[0]) * t, drugi[1] + (P0[1] - drugi[1]) * t] : o.p;
      const r = d2(P0, p);
      if (!naj || r < naj.r) naj = { p, r };
    }
    return naj;
  };
  for (const e of el) {
    if (e.vrsta !== "daljica" && e.vrsta !== "puscica") continue;
    let A = e.pts[0], B = e.pts[1];
    const krak = e.vrsta === "puscica" ? d2(e.pts[1], e.pts[2]) : 0;
    const pa = pripni(A, B);
    if (pa) A = pa.p;
    // smer na 0°, 45°, 90° (od pripetega začetka), nato konec na rob lika
    if (!pa || pa.sredina) B = pripniKot(A, B);
    const pb = pripni(B, A);
    if (pb && !pb.sredina) B = pb.p;
    else if (pb?.sredina && !pa) (B = pb.p), (A = pripniKot(B, A));
    if (karo && !pa) A = pripniTocko(A);
    if (d2(A, B) < 4) continue;
    const pts = e.vrsta === "puscica" ? tockePuscice(A, B, Math.min(krak, 0.45 * d2(A, B))) : [A, B];
    if (pts.some((p, k) => d2(p, e.pts[k]) > 1e-6)) (e.pts = pts), (e.nova = true);
  }
  let spremenjenih = odstrani.size;
  const nove = el.map((e, k) => {
    if (odstrani.has(k)) return null;
    if (!e.nova) return e.s;
    spremenjenih++;
    const n = { ...e.s, r: 1, pts: e.pts.map(([x, y]) => [x, y, 0.5]) };
    delete n._pot;
    delete n._vlek;
    n.okvir = okvir(n.pts);
    return n;
  });
  return { nove, odstrani: [...odstrani].sort((a, b) => a - b), spremenjenih };
}
