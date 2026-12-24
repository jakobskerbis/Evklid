// Fotografski prikaz poskusa lab-energija (energija pri reakcijah): sloji iz scripts/lab-foto/prizor_energija.py, krmilnik in
// gradniki v foto.js (docs/laboratorij.md »Fotografski prikaz«). Iz modela (lab-model-reakcije.js) so: posoda, pokrov,
// termometer, gladina v stekleni čaši, odčitek na zaslonu ali stolpec termometra, preostala količina trdne snovi in mehurčki.
import { s, label } from "./kit.js";
import { velikostStevilk } from "./foto.js";

// Levo kalorimeter, na sredini druga snov, desno zgoraj pogled v kalorimeter (brez pokrova), desno spodaj enota digitalnega
// termometra ali povečana lestvica steklenega.
export const OKNA_ENERGIJA = { energija: [0, 0, 400, 300], vrh: [262, 8, 132, 132], lupa: [296, 162, 84, 100] };
const PISAVA = "font-size:13px";

// Najbližja izrisana gladina (mL) v stekleni čaši: 1 mL je 0,22 mm, zato je do 100 mL napaka največ 2,8 mm.
export const najblizjaGladina = (V, gladine) => gladine.reduce((a, g) => (Math.abs(g - V) < Math.abs(a - V) ? g : a));
// Delež zrnc (ali dolžine traku), ki ga pokaže sloj trdne snovi, izrisan za polno maso.
export const delezZrnc = (m, polna) => Math.max(0, Math.min(1, m / polna));
// Isto, zaokroženo na cela zrnca (trak na stotine dolžine): masa v modelu pada proti nič, zadnje zrnce pa mora izginiti.
export const vidniDelez = (vDnu, zrnca) => {
  if (!vDnu) return 0;
  const N = Math.min(zrnca.stevilo[vDnu.vrsta] ?? 100, 300);
  return Math.round(N * delezZrnc(vDnu.m, zrnca.masa[vDnu.vrsta])) / N;
};
// Kaj stoji na sredini: valj z NaOH, tehtalna ladjica ali bireta.
export const srednjiSloj = (st) => (st.proc === "titr" ? "bireta" : st.snov ? "ladjica" : st.dodano ? "valj-prazen" : "valj-poln");
export const kupcekSloj = ({ vrsta, masa }, t = "d") => `en-kup-${vrsta === "mgtrak" ? vrsta : vrsta === "mg" ? `mg-${Math.round(masa * 10)}` : `${vrsta}-${masa}`}-${t}`;

// Slike se zamenjajo le, ko se na njih kaj spremeni; odčitek in stolpec se osvežita posebej (motor riše 10-krat na sekundo).
const kljuc = (st, meta) =>
  JSON.stringify([st.posoda, st.pokrov, st.termometer, st.V > 0 ? najblizjaGladina(st.V, meta.casa.gladine.slice(1)) : 0, st.proc, st.dodano, st.snov, st.mesaj, st.ocala, st.hitrost, st.c, st.mehurcki, st.vDnu && [st.vDnu.vrsta, vidniDelez(st.vDnu, meta.zrnca)]]);
export function posodobiEnergijo(svg, st) {
  const z = svg.querySelector(".lab-en-stanje");
  if (!z?._meta || z._kljuc !== kljuc(st, z._meta)) return false;
  z._osvezi(st);
  return true;
}

// st: { posoda "stiropor"|"casa", pokrov, termometer "digitalni"|"stekleni", odcitek (niz), Tstolpec (°C), V (mL v kalorimetru), proc,
//       dodano (druga snov je že v kalorimetru), snov { vrsta "NaOH"|"NH4NO3"|"CaCl2"|"mg"|"mgtrak", masa (g), ime } | null (kaj čaka na ladjici),
//       vDnu { vrsta, m (g) } | null (še neraztopljena snov v kalorimetru), c (mol/L), mesaj, mehurcki 0–3, ocala, hitrost }
export function risiEnergijo(o, meta, st) {
  const S = meta.sidra.energija, Q = meta.sidra.vrh, g = o.okno("energija"), dig = st.termometer === "digitalni", t = dig ? "d" : "s";
  const casa = st.posoda === "casa", sloj = (ime, rob = 1.5) => o.slika(ime, o.mehko(ime, g, rob));
  // sosednji sliki (posoda, sredina) se prekrivata in se zlijeta čez nekaj enot, da se meja med njima ne vidi
  const zlij = (ime, levo, desno) => {
    const m = meta.sloji[ime], mid = o.id("z"), gid = o.id("p");
    const gr = s("linearGradient", { id: gid, gradientUnits: "userSpaceOnUse", x1: m.x, x2: m.x + m.w, y1: 0, y2: 0 }, o.defs);
    for (const [q, b] of [[0, 0], [levo / m.w, 1], [1 - desno / m.w, 1], [1, 0]]) s("stop", { offset: q.toFixed(4), "stop-color": b ? "#fff" : "#000" }, gr);
    const mk = s("mask", { id: mid, maskUnits: "userSpaceOnUse", x: m.x, y: m.y, width: m.w, height: m.h }, o.defs);
    s("rect", { x: m.x, y: m.y, width: m.w, height: m.h, fill: `url(#${gid})` }, mk);
    o.slika(ime, s("g", { mask: `url(#${mid})` }, g));
  };
  o.slika("energija", g);
  // sredina je izrisana ob lončku iz stiropora, zato je posoda nad njo
  const sr = srednjiSloj(st);
  if (sr !== "valj-poln" || !dig || casa) zlij(`en-${sr}-${t}`, 5, 5);
  if (casa) sloj(`en-${sr}-pult-${t}`, 5); // senca steklene čaše je drugačna od sence lončka
  if (casa || !st.pokrov || !dig) zlij(`en-${st.posoda}-${st.pokrov ? "p" : "o"}-${t}`, 2, 5);
  if (casa && st.V > 0) sloj(`en-voda-${najblizjaGladina(st.V, meta.casa.gladine.slice(1))}-${t}`, 3);
  if (sr === "bireta") sloj("en-konica", 1);
  if (sr === "ladjica" && !st.dodano) sloj(kupcekSloj(st.snov, casa ? `pult-${t}` : t));
  if (!dig) zlij("en-brez-enote", 5, 0);

  // ---- pogled v kalorimeter od zgoraj: dno, gladina in še neraztopljena snov (toliko zrnc, kolikor je mase)
  const w = o.okno("vrh"), osn = `vrh-${st.posoda}`;
  o.slika(st.V > 0 ? `${osn}-voda` : osn, w);
  const vr = st.vDnu?.vrsta, f = vidniDelez(st.vDnu, meta.zrnca);
  if (f > 0) {
    const mid = o.id("i"), fid = o.id("j"), mi = meta.sloji[`vrh-id-${vr}`], thr = meta.zrnca.idMax * f + 0.5 / 255;
    const fl = s("filter", { id: fid, x: 0, y: 0, width: 1, height: 1, "color-interpolation-filters": "sRGB" }, o.defs), ct = s("feComponentTransfer", {}, fl);
    ["R", "G", "B"].forEach((k) => s(`feFunc${k}`, { type: "linear", slope: -255, intercept: +(255 * thr).toFixed(3) }, ct));
    // maska sega malo čez rob zrnca (njegova senca na dnu) in je mehka
    s("feMorphology", { operator: "dilate", radius: vr === "mg" ? 0.2 : 0.5 }, fl); s("feGaussianBlur", { stdDeviation: 0.35 }, fl);
    o.slika(`vrh-id-${vr}`, s("mask", { id: mid, maskUnits: "userSpaceOnUse", x: mi.x, y: mi.y, width: mi.w, height: mi.h }, o.defs), { filter: `url(#${fid})` });
    o.slika(`${osn}-${vr}`, s("g", { mask: `url(#${mid})` }, w));
  }
  if (st.mehurcki > 0) mehurckiVrh(w, Q, vr, f, st.mehurcki);
  w.okvir();
  const napis = (x, y, b, cls = "lbl", sidro = "middle", slog = PISAVA) => { const e = label(o.g, x, y, b, cls, sidro); e.setAttribute("style", slog); return e; };
  napis(394, OKNA_ENERGIJA.vrh[1] + 146, st.pokrov ? "od zgoraj, brez pokrova" : "pogled od zgoraj", "lbl", "end");

  // ---- odčitek
  const stanje = s("g", { class: "lab-en-stanje" }, o.g);
  if (dig) {
    const [lz, dz, ls] = S.lcd, [lw, lh] = meta.zaslon;
    const mx = `matrix(${(dz[0] - lz[0]) / lw} ${(dz[1] - lz[1]) / lw} ${(ls[0] - lz[0]) / lh} ${(ls[1] - lz[1]) / lh} ${lz[0]} ${lz[1]})`;
    const a = { class: "lab-en-lcd", transform: mx, fill: "rgb(24,28,24)", "font-family": "ui-monospace, Menlo, Consolas, monospace", "font-weight": 700, "text-anchor": "end" };
    const z = s("text", { ...a, x: lw - 13, y: lh * 0.82, "font-size": lh * velikostStevilk("-88,8", lw - 17, lh, 0.9) }, stanje);
    s("text", { ...a, class: "", x: lw - 2, y: lh * 0.82, "font-size": 8 }, stanje, "°C");
    stanje._osvezi = (q) => (z.textContent = q.V > 0 ? q.odcitek : "");
  } else {
    const [tx, y0] = S.termo0, k = meta.termometer.mmNaK, nic = meta.termometer.nic;
    // stolpec je viden nad pokrovom ali robom lončka; v stekleni čaši od gladine navzgor
    const spodaj = casa ? (st.V > 0 ? y0 + nic - 3 - (st.V * 1000) / (Math.PI * (meta.casa.notranjiPremer / 2) ** 2) : S.termoBucka) : st.pokrov ? S.vrhStiropor : S.robStiropor;
    const stolpec = s("line", { x1: tx, x2: tx, y1: spodaj, y2: spodaj, stroke: "#c4161c", "stroke-width": 1.7 }, stanje);
    const [lx, ly, lw, lh] = OKNA_ENERGIJA.lupa, L = o.okno("lupa"), kL = 11, c = s("g", {}, L);
    s("line", { x1: tx + 3, y1: 0, x2: lx, y2: ly + lh / 2, class: "lab-tit-sight" }, stanje);
    const crta = stanje.lastChild;
    L.okvir();
    napis(394, ly + lh + 12, "povečano", "lbl", "end");
    stanje._osvezi = (q) => {
      const T = Number.isFinite(q.Tstolpec) ? q.Tstolpec : 20, y = y0 - T * k;
      stolpec.setAttribute("y2", Math.min(spodaj, y).toFixed(2));
      crta.setAttribute("y1", y.toFixed(2));
      c.replaceChildren();
      s("rect", { x: 0, y: 0, width: lw, height: lh, fill: "#d9dcdc" }, c);
      s("rect", { x: 14, y: 0, width: 58, height: lh, fill: "#f3f5f4" }, c);
      s("rect", { x: 20, y: lh / 2, width: 7, height: lh / 2, fill: "#c4161c" }, c);
      s("path", { d: `M20,0 V${lh} M27,0 V${lh}`, fill: "none", stroke: "#b9c0c2", "stroke-width": 0.6 }, c);
      for (let q2 = Math.ceil((T - 5) * 2); q2 <= (T + 5) * 2; q2++) {
        const yy = lh / 2 - (q2 / 2 - T) * kL;
        s("line", { x1: 30, y1: yy, x2: q2 % 2 ? 36 : q2 % 10 ? 41 : 45, y2: yy, stroke: "#1f2933", "stroke-width": 0.9 }, c);
        if (q2 % 10 === 0 && yy > 8 && yy < lh - 4) s("text", { x: 48, y: yy + 4.6, "font-size": 13, "font-weight": 600, fill: "#1f2933" }, c, String(q2 / 2));
      }
    };
  }
  stanje._meta = meta;
  stanje._kljuc = kljuc(st, meta);
  stanje._osvezi(st);

  // ---- mešanje, napisi, merilo
  if (st.mesaj && st.V > 0) {
    const [rx, ry] = casa ? S.rocajCasa : S.rocaj;
    s("path", { d: `M${rx},${ry - 34} v22 M${rx - 3.5},${ry - 29} l3.5,-6 l3.5,6 M${rx - 3.5},${ry - 17} l3.5,6 l3.5,-6`, fill: "none", stroke: "#1b4f8f", "stroke-width": 2, "stroke-linecap": "round", "stroke-linejoin": "round" }, g);
  }
  const yN = S.pult + 18, temno = `${PISAVA};fill:#1f2933`;
  napis(S.os, yN, casa ? "steklena čaša 400 mL" : "lonček iz stiropora", "lab-ek-miza", "middle", temno);
  const NaOH = `NaOH ${String(st.c).replace(".", ",")} mol/L`;
  napis(S.valj[0] + (sr === "bireta" ? 4 : 0), yN, sr === "ladjica" ? (st.dodano ? "prazna ladjica" : st.snov.ime) : sr === "valj-prazen" ? "prazen valj" : NaOH, "lab-ek-miza", "middle", temno);
  if (!st.ocala && sr === "bireta") { napis(8, 34, "brez zaščitnih", "lab-warn", "start"); napis(8, 49, "očal", "lab-warn", "start"); }
  else if (!st.ocala) napis(8, 34, "brez zaščitnih očal", "lab-warn", "start");
  if (st.hitrost > 1) napis(8, 16, `čas teče ×${st.hitrost}`, "lab-warn", "start");
  const d = S.merilo50[1] - S.merilo50[0];
  s("path", { d: `M${394 - d},${291} v-4 h${d} v4`, class: "lab-scale", style: "fill:none;stroke:#1f2933" }, o.g);
  napis(394 - d - 6, 292, "5 cm", "lab-ek-miza", "end", temno);
}

// Vodik pri magneziju, gledano od zgoraj: mehurčki nastajajo nad kovino in na gladini počijo.
function mehurckiVrh(w, Q, vrsta, f, n) {
  const mirno = typeof matchMedia === "function" && matchMedia("(prefers-reduced-motion: reduce)").matches;
  const R = Q.polmer * (vrsta === "mgtrak" ? 0.75 * Math.sqrt(f) + 0.1 : 0.7), [cx, cy] = Q.sredina;
  for (let i = 0; i < [0, 14, 30, 54][n]; i++) {
    const a = 2 * Math.PI * ((i * 0.7549) % 1), r = R * Math.sqrt(((i * 0.5698) % 1) + 0.02), q = 0.7 + ((i * 0.37) % 1) * 1.5;
    const c = s("circle", { cx: cx + r * Math.cos(a), cy: cy + r * Math.sin(a), r: q, fill: "rgb(255,255,255)", "fill-opacity": 0.35, stroke: "#fff", "stroke-width": 0.5, "stroke-opacity": 0.9 }, w);
    if (!mirno) s("animate", { attributeName: "r", values: `0;${q.toFixed(2)};${(q * 1.15).toFixed(2)};0`, keyTimes: "0;0.7;0.95;1", dur: `${(0.7 + ((i * 0.29) % 1) * 0.9).toFixed(2)}s`, begin: `${(-((i * 0.53) % 1) * 1.6).toFixed(2)}s`, repeatCount: "indefinite" }, c);
  }
}
