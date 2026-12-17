// Uredi diagram (ideja 43): izbor z lasom (skica sil na telo, škatle in puščice) postane urejen diagram. Brez AI, le
// geometrija iz oblike.js:
//  1. vsaka večja prostoročna poteza peresa postane ravna oblika (pravokotnik, krog, elipsa, mnogokotnik, daljica,
//     puščica), kot pri »Zadrži za ravno«; majhne poteze (črke, oznake F, mg) ostanejo, kot so;
//  2. puščica, narisana v dveh potezah (daljica in konica »V« ob enem koncu), postane ena puščica;
//  3. liki s skoraj enako višino ali navpičnico središča se poravnajo v vrsto ali stolpec;
//  4. konci daljic in puščic se pripnejo na like: rep puščice blizu središča lika na središče (prijemališče sile), konec
//     blizu roba (znotraj ali zunaj) na rob (povezovalnik); nova ravna črta se poravna na 0°, 45° ali 90°, ko je blizu,
//     že ravna (ravnilo, zadrži za ravno) ohrani svoj kot. Črta ob robu lika (oba konca na rob istega lika: tla, ulomkova
//     črta) ostane, kot je.
// Majhne poteze (številke, črke, Δ, 0) ostanejo prostoročne in ne privlačijo puščic: lik mora biti vsaj 2 × 2 kara,
// črta vsaj 2,5 kara dolga.
// Čiste funkcije (preizkusi v test/zvezek-diagram.test.js); stran.js izborDiagram zapiše spremembo v zgodovino.
import { okvir } from "./poteza.js";
import { ravnaOblika, jePuscica, tockePuscice, douglasPeucker, pripniKot, pripniTocko, KARO } from "./oblike.js";

export const DIAGRAM = Object.freeze({ najmanj: 36, lik: 2 * KARO, crta: 2.5 * KARO, poravnaj: 12, pripni: 18, sredina: 0.3 });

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
  const v = douglasPeucker(g, Math.max(3, 0.15 * Math.max(b.w, b.h))); // majhna konica: tresenje roke ni oglišče
  if (v.length !== 3) return null;
  const [C, X, E] = v;
  for (const [od, k] of [[A, B], [B, A]]) {
    if (d2(X, k) > Math.max(10, 0.3 * Math.min(d2(X, C), d2(X, E)) + 6)) continue;
    // sintetična puščica v eni potezi: zadnji del daljice (do 5 krakov: dolga os z majhno konico), nato krak, nazaj v
    // vrh in drugi krak
    const dl = d2(od, k), krak = (d2(X, C) + d2(X, E)) / 2;
    const f = Math.min(1, (5 * krak) / (dl || 1));
    const o2 = [k[0] + (od[0] - k[0]) * f, k[1] + (od[1] - k[1]) * f];
    const L = Array.from({ length: 6 }, (_, i) => [o2[0] + ((k[0] - o2[0]) * i) / 6, o2[1] + ((k[1] - o2[1]) * i) / 6]);
    // konica se premakne na konec daljice (ta je lahko pripet na karo)
    const z = [k[0] - X[0], k[1] - X[1]], T = (q) => [q[0] + z[0], q[1] + z[1]];
    const u = jePuscica([...L, k, T(C), k, T(E)]);
    if (u) return { od, do: k, krak: u.krak };
  }
  return null;
}

// Uredi izbrane poteze. poteze: poteze strani (z s.pts [x, y, tlak], s.o, s.r …). Vrne { nove, odstrani, spremenjenih, oblik }:
// nove ima isto dolžino kot poteze (null za potezo, ki se je zlila v drugo: konica puščice), odstrani so indeksi teh.
export function urediDiagram(poteze, { karo = false } = {}) {
  const P = DIAGRAM;
  // 1. ravne oblike
  const dovolj = (vrsta, pts) => {
    if (vrsta === "lik") {
      // upor (60 × 16) da, ničla (20 × 30) ne: daljša stranica vsaj 2 kara, krajša vsaj pol kara
      const b = okvir(pts);
      return Math.max(b.w, b.h) >= P.lik && Math.min(b.w, b.h) >= P.lik / 4;
    }
    return !!vrsta && d2(pts[0], pts[1]) >= P.crta;
  };
  const el = poteze.map((s) => {
    if (s.o !== "pero" || !s.pts?.length) return { s, vrsta: null };
    if (s.r) {
      const pts = xy(s.pts), vrsta = vrstaRavne(pts);
      return dovolj(vrsta, pts) ? { s, vrsta, pts, ravna: true } : { s, vrsta: null, ravna: true };
    }
    const b = okvir(s.pts);
    if (Math.hypot(b.w, b.h) < P.najmanj || s.pts.length < 4) return { s, vrsta: null };
    const o = ravnaOblika(xy(s.pts), { karo });
    if (!o) return { s, vrsta: null };
    const vrsta = o.vrsta === "puscica" ? "puscica" : o.vrsta === "daljica" ? "daljica" : "lik";
    // majhna (številka 1, ničla, Δ): ostane prostoročna, a lahko postane konica puščice (korak 2)
    if (!dovolj(vrsta, o.pts)) return { s, vrsta: null };
    return { s, vrsta, pts: o.pts, nova: true };
  });
  // 2. puščice iz dveh potez: daljica + majhna poteza »V« ob koncu
  const odstrani = new Set();
  // kandidati za konico: okvir enkrat (polna stran ima do 6000 potez)
  const kandidati = [];
  el.forEach((g, k) => {
    if (!g.vrsta && !g.ravna && g.s.o === "pero" && g.s.pts?.length >= 3) kandidati.push({ g, k, gb: okvir(g.s.pts) });
  });
  const blizu = (gb, P0) => {
    const r = 10 + Math.max(gb.w, gb.h);
    return P0[0] >= gb.x0 - r && P0[0] <= gb.x1 + r && P0[1] >= gb.y0 - r && P0[1] <= gb.y1 + r;
  };
  for (const e of el) {
    if (e.vrsta !== "daljica") continue;
    const [A, B] = e.pts;
    let naj = null;
    for (const { g, k, gb } of kandidati) {
      if (g === e || odstrani.has(k) || (!blizu(gb, A) && !blizu(gb, B))) continue;
      if (Math.max(gb.w, gb.h) > 0.6 * d2(A, B)) continue;
      const u = konicaOb(A, B, g.s.pts);
      const r = u && d2([(gb.x0 + gb.x1) / 2, (gb.y0 + gb.y1) / 2], u.do);
      if (u && (!naj || r < naj.r)) naj = { k, u, r };
    }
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
  // Na karu se ne poravnava: liki so že pripeti na črte (premik za manj kot kvadratek bi jih snel z mreže). Liki, ki se
  // dotikajo ali prekrivajo (klanec in klada na njem), se ne premikajo. Skupine po urejenih središčih (sosedi v pragu),
  // zato je drugi pritisk brez spremembe in vrstni red potez ne vpliva.
  const dotika = (a, b) => {
    const p = okvir(a.pts), q = okvir(b.pts);
    return p.x0 <= q.x1 + 2 && q.x0 <= p.x1 + 2 && p.y0 <= q.y1 + 2 && q.y0 <= p.y1 + 2;
  };
  const prosti = karo ? [] : liki.filter((e) => !liki.some((f) => f !== e && dotika(e, f)));
  for (const os of [0, 1]) {
    const urejeni = [...prosti].sort((a, b) => sredisce(a)[os] - sredisce(b)[os]);
    for (let i = 0; i < urejeni.length; ) {
      let j = i + 1;
      while (j < urejeni.length && sredisce(urejeni[j])[os] - sredisce(urejeni[j - 1])[os] <= P.poravnaj) j++;
      const skupina = urejeni.slice(i, j);
      i = j;
      if (skupina.length < 2) continue;
      const cilj = skupina.reduce((v, e) => v + sredisce(e)[os], 0) / skupina.length;
      for (const e of skupina) {
        const z = cilj - sredisce(e)[os];
        if (Math.abs(z) < 1e-6) continue;
        e.pts = e.pts.map((p) => (os ? [p[0], p[1] + z] : [p[0] + z, p[1]]));
        e.nova = true;
      }
    }
  }
  // 4. konci daljic in puščic na like
  // { p, sredina, lik } ali null. sredina: le rep puščice (prijemališče sile), ne daljica (ulomkova črta v liku).
  const pripni = (P0, drugi, { rep = false, razen = null } = {}) => {
    let naj = null;
    for (const l of liki) {
      if (l === razen) continue;
      const b = okvir(l.pts);
      const c = [(b.x0 + b.x1) / 2, (b.y0 + b.y1) / 2];
      const notri = znotraj(P0, l.pts);
      if (rep && notri && d2(P0, c) <= P.sredina * Math.min(b.w, b.h)) return { p: c, sredina: true, lik: l };
      const o = naObrisu(P0, l.pts);
      if (o.r > P.pripni) continue; // konec daleč od roba (tudi znotraj lika): ostane
      // zunaj: presečišče premice od drugega konca proti P0 z obrisom, najbližje P0 (smer ostane); znotraj ali brez
      // presečišča: najbližja točka roba
      let p = o.p;
      if (!notri) {
        let t = null;
        for (let i = 0; i + 1 < l.pts.length; i++) {
          const x = presek(drugi, P0, l.pts[i], l.pts[i + 1]);
          if (x != null && x > 0 && (t == null || Math.abs(x - 1) < Math.abs(t - 1))) t = x;
        }
        if (t != null && Math.abs(t - 1) * d2(drugi, P0) <= P.pripni) p = [drugi[0] + (P0[0] - drugi[0]) * t, drugi[1] + (P0[1] - drugi[1]) * t];
      }
      const r = d2(P0, p);
      if (!naj || r < naj.r) naj = { p, r, lik: l };
    }
    return naj;
  };
  for (const e of el) {
    if (e.vrsta !== "daljica" && e.vrsta !== "puscica") continue;
    let A = e.pts[0], B = e.pts[1];
    const puscica = e.vrsta === "puscica";
    const krak = puscica ? d2(e.pts[1], e.pts[2]) : 0;
    const pa = pripni(A, B, { rep: puscica });
    const pb0 = pripni(B, A);
    // črta ob robu ali čez lik (oba konca na rob istega lika): tla, stranica, ulomkova črta; ostane
    if (pa && pb0 && !pa.sredina && pa.lik === pb0.lik) continue;
    if (pa) A = pa.p;
    // smer na 0°, 45°, 90° (od pripetega začetka) le pri novi ravni črti, nato konec na rob lika
    if (!e.ravna && (!pa || pa.sredina)) B = pripniKot(A, B);
    // konica sile iz središča ne gre na rob istega telesa (kratka sila mg bi se skrajšala)
    const pb = pripni(B, A, { razen: pa?.sredina ? pa.lik : null });
    if (pb) B = pb.p;
    if (karo && !pa && !e.ravna) A = pripniTocko(A);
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
  // oblik: koliko likov, daljic in puščic je v izboru (0 in nič spremenjenega: ni česa urediti; sicer je že urejen)
  const oblik = el.filter((e) => e.vrsta).length;
  return { nove, odstrani: [...odstrani].sort((a, b) => a - b), spremenjenih, oblik };
}
