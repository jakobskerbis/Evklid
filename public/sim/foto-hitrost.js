// Fotografski prikaz poskusa lab-hitrost (hitrost reakcije): sloji iz scripts/lab-foto/prizor_hitrost.py, krmilnik in
// gradniki v foto.js (docs/laboratorij.md »Fotografski prikaz«). Iz modela (lab-model-reakcije.js) so: masa na tehtnici,
// štoparica, velikost in število koščkov marmorja, pena in mehurčki, motnost raztopine (žveplo) in lega bata v brizgi.
// Magnezij v kislini nariše foto-kovine.js s sloji poskusa lab-kovine; pri peroksidu so njegovi stojalo, brizga in lupa,
// tu se čez bučko položi bučka s peroksidom in katalizatorjem (isti pogled in merilo).
import { s, label } from "./kit.js";
import { visinaIzProstornine, eksponent } from "./foto.js";
import { zaslon, zaslonBesedilo, visinaPene } from "./foto-co2.js";
import { okvirPlasti } from "./foto-kovine.js";

export const OKNA_HITROST = { marmor: [0, 0, 400, 300], dnoM: [192, 8, 200, 92], tio: [0, 0, 400, 300], kriz: [242, 8, 150, 150], p: [0, 0, 400, 300], dnoP: [4, 4, 150, 92] };
const TEMNO = "font-size:13px;fill:#1f2933", PISAVA = "font-size:13px";
export const ZVEPLO = [231, 227, 201]; // koloidno žveplo: bledo rumeno bela motnost (kot risba, osvetljena kot prizor)
// KI: malo joda in trijodida obarva raztopino rumeno (ocena, kot risba); barva pri debelini 40 mm.
export const BARVA_KI = [246, 230, 170];

const lin = (tab, x) => {
  for (let i = 1; i < tab.length; i++) if (tab[i][0] >= x) return tab[i - 1][1] + ((tab[i][1] - tab[i - 1][1]) * (x - tab[i - 1][0])) / (tab[i][0] - tab[i - 1][0] || 1);
  return tab[tab.length - 1][1];
};
// Marmor: sloj je izrisan za 5 g (N koščkov). Pri začetni masi m0 je koščkov sorazmerno manj (n), med reakcijo pa se ne
// spreminja njihovo število, ampak velikost: merilo f ∝ (m/m0)^(1/3), kot površina ∝ (m/m₀)^(2/3) v modelu. Prah je en kupček.
export function prikazMarmorja({ oblika, m0, m }, meta) {
  if (oblika === "prah") return { n: 1, N: 1, f: Math.cbrt(Math.max(0, m) / meta.marmor.masa) };
  const N = meta.marmor.kosci[oblika].n, n = Math.max(1, Math.min(N, Math.round((N * m0) / meta.marmor.masa)));
  return { n, N, f: Math.min(1.1, Math.cbrt((Math.max(0, m) / n) * (N / meta.marmor.masa))) };
}

// Bat, pena in koščki se premikajo počasi: slika se obnovi, ko se kaj vidno spremeni, zasloni pa ob vsakem koraku.
const r2 = (v, k) => (Number.isFinite(v) ? Math.round(v * k) / k : v);
export const kljucHitrosti = (st) =>
  JSON.stringify([st.nacin, st.V, st.tekocina, st.pena && r2(st.pena, 1), st.prelito, st.vata, st.kos && [st.kos.oblika, st.kos.m0, r2(Math.cbrt(st.kos.m / st.kos.m0), 100)], st.mehurcki, r2(-Math.log(Math.max(1e-6, st.vidnost ?? 1)), 20), st.zmes, st.zamasek, r2(st.polozaj, 5), st.batIzpadel, st.kat, st.raztopljen, st.kopel, st.ocala, st.hitrost]);
export function posodobiHitrost(svg, st) {
  const z = svg.querySelector(".lab-hit-stanje");
  if (!z || z._kljuc !== kljucHitrosti(st)) return false;
  z._osvezi?.(st);
  return true;
}
function stanje(o, st, osvezi) {
  const z = s("g", { class: "lab-hit-stanje" }, o.g);
  z._kljuc = kljucHitrosti(st);
  if (osvezi) (z._osvezi = (q) => (z.replaceChildren(), osvezi(z, q))), z._osvezi(st);
}
// Mg v kislini in slika brez slojev tega poskusa: ključ za preskok izrisa.
export const oznaciStanje = (o, st) => stanje(o, st);

// Štoparica reže na desetinko (kot prikazovalnik pod sliko), ne zaokrožuje.
const sekunde = (t) => zaslon(Math.floor((t ?? 0) * 10 + 1e-6) / 10, 1);
const napis = (o, x, y, b, cls = "lab-ek-miza", sidro = "middle", slog = TEMNO) => { const e = label(o.g, x, y, b, cls, sidro); e.setAttribute("style", slog); return e; };
function opozorila(o, st, x, y) {
  if (st.hitrost > 1) napis(o, x, y, `čas teče ×${st.hitrost}`, "lab-warn", "start", PISAVA);
  if (!st.ocala) napis(o, x, y + (st.hitrost > 1 ? 17 : 0), "brez zaščitnih očal", "lab-warn", "start", PISAVA);
}
function merilo(o, S, x, y) {
  const d = S.merilo20[1] - S.merilo20[0];
  s("path", { d: `M${x - d},${y} v-4 h${d} v4`, class: "lab-scale", style: "fill:none;stroke:#1f2933" }, o.g);
  napis(o, x - d - 6, y + 1, "2 cm", "lab-ek-miza", "end");
}
// Gladina od zgoraj (kamera nekaj stopinj nad vodoravnico): svetla elipsa z robom meniska.
function gladina(g, cx, y, r, ry, barva = [247, 250, 252], a = 0.28) {
  s("ellipse", { cx, cy: y, rx: r, ry, fill: `rgb(${barva.join(",")})`, "fill-opacity": a, stroke: "rgba(255,255,255,0.6)", "stroke-width": 0.3 }, g);
  s("path", { d: `M${cx - r},${y} A${r},${ry} 0 0 0 ${cx + r},${y}`, fill: "none", stroke: "rgba(40,50,60,0.35)", "stroke-width": 0.25 }, g);
}
// Motnost zaradi sipanja na delcih: neprosojnost je 1 − v^(L/L0), v = vidnost križa iz modela skozi globino raztopine L0 [mm],
// L = pot svetlobe v slikovni točki. Sloj debeline hrani t = e^(−L/Lref), zato je v^(L/L0) = t^k, k = −ln v · Lref/L0.
export const eksponentMotnosti = (vidnost, lref, L0) => (-Math.log(Math.max(1e-6, vidnost)) * lref) / L0;
const prenos = (o, tip, ...atributi) => {
  const id = o.id("n"), fl = s("filter", { id, x: 0, y: 0, width: 1, height: 1, "color-interpolation-filters": "sRGB" }, o.defs);
  for (const a of [tip, ...atributi]) { const ct = s("feComponentTransfer", {}, fl); ["R", "G", "B"].forEach((k) => s(`feFunc${k}`, a, ct)); }
  return `url(#${id})`;
};
const maska = (o, sloj, filter) => {
  const m = o.p.meta.sloji[sloj], id = o.id("m");
  o.slika(sloj, s("mask", { id, maskUnits: "userSpaceOnUse", x: m.x, y: m.y, width: m.w, height: m.h, style: "mask-type:luminance" }, o.defs), { filter });
  return { x: m.x, y: m.y, width: m.w, height: m.h, mask: `url(#${id})` };
};
function motnost(o, g, debelina, k, valj) {
  if (k < 0.005) return;
  let fill = `rgb(${ZVEPLO.join(",")})`;
  if (valj) { // pogled s strani: okrogla bučka je ob robovih temnejša
    const id = o.id("v"), gr = s("linearGradient", { id, x1: 0, x2: 1, y1: 0, y2: 0 }, o.defs);
    for (const [q, f] of [[0, 0.72], [0.22, 0.93], [0.45, 1], [0.75, 0.9], [1, 0.68]]) s("stop", { offset: q, "stop-color": `rgb(${ZVEPLO.map((v) => Math.round(v * f)).join(",")})` }, gr);
    fill = `url(#${id})`;
  }
  s("rect", { ...maska(o, debelina, prenos(o, { type: "gamma", amplitude: 1, exponent: +k.toFixed(4), offset: 0 }, { type: "linear", slope: -1, intercept: 1 })), fill, class: "lab-foto-hit-motnost" }, g);
}
// Barva raztopine čez že narisano bučko in snov v njej (Beer–Lambert, kot Oder.tekocina).
function obarvaj(o, g, debelina, barva) {
  const id = o.id("b"), ct = s("feComponentTransfer", {}, s("filter", { id, x: 0, y: 0, width: 1, height: 1, "color-interpolation-filters": "sRGB" }, o.defs));
  ["R", "G", "B"].forEach((k, i) => s(`feFunc${k}`, { type: "gamma", amplitude: 1, exponent: eksponent(barva[i]).toFixed(4), offset: 0 }, ct));
  o.slika(debelina, g, { filter: `url(#${id})`, style: "mix-blend-mode:multiply" });
}
// Koščki za steklom: iz slike s koščki pokažemo le nje (maska iz sloja »id«: prvih n od N), pomanjšane okoli dna kupčka.
function koscki(o, g, pre, kos, pk, meta, S) {
  const ime = `${pre}-${kos.oblika}`, mi = meta.sloji[`${ime}-id`], Q = meta.marmor, mid = o.id("i"), fid = o.id("j");
  const do_ = kos.oblika === "prah" ? Q.idMax : Q.idMin + ((Q.idMax - Q.idMin) * pk.n) / pk.N;
  const tab = Array.from({ length: 256 }, (_, i) => (i / 255 >= Q.idMin - 0.02 && i / 255 <= do_ ? 1 : 0)).join(" ");
  const fl = s("filter", { id: fid, x: 0, y: 0, width: 1, height: 1, "color-interpolation-filters": "sRGB" }, o.defs), ct = s("feComponentTransfer", {}, fl);
  ["R", "G", "B"].forEach((k) => s(`feFunc${k}`, { type: "discrete", tableValues: tab }, ct));
  // tanke črte na robu stekla (glajenje med 0 in 1) izpadejo; maska sega čez rob koščkov (senca), če sosednjih ne skrivamo
  const q = pre === "dnoM" ? 1 : 0.31, e = 0.6 * q, cez = (pk.n === pk.N ? 1.3 : 0.2) * q;
  s("feMorphology", { operator: "erode", radius: e }, fl); s("feMorphology", { operator: "dilate", radius: e + cez }, fl); s("feGaussianBlur", { stdDeviation: 0.3 * q + cez * 0.5 }, fl);
  o.slika(`${ime}-id`, s("mask", { id: mid, maskUnits: "userSpaceOnUse", x: mi.x, y: mi.y, width: mi.w, height: mi.h, style: "mask-type:luminance" }, o.defs), { filter: `url(#${fid})` });
  const [cx, cy] = kos.oblika === "veliki" && pk.n === 1 ? S.kos1 : kos.oblika === "prah" ? S.dno ?? S.buckaDno : S.kup;
  o.slika(ime, s("g", { mask: `url(#${mid})`, transform: `translate(${cx} ${cy}) scale(${pk.f.toFixed(3)}) translate(${-cx} ${-cy})`, class: "lab-foto-hit-koscki" }, g));
}
// Polovična širina kupčka [mm] za mehurčke.
const polKupcka = (kos, pk, meta) => {
  if (kos.oblika === "prah") return meta.marmor.prah.polmer * pk.f;
  const d = meta.marmor.kosci[kos.oblika].d;
  return Math.min(26, kos.oblika === "veliki" ? (pk.n > 1 ? 14 : 6) : d * 0.55 * Math.sqrt(pk.n) + d / 2) * pk.f;
};

// Pas pene med gladino tekočine (y0) in vrhom pene (y1), širok od xa do xb ali (null) do stene bučke: spodnji rob sledi sprednjemu loku gladine, zgornji zadnjemu in je valovit.
function pasPene(xa, xb, cx, y1, y0, r1, r0, sin, k) {
  const n = 24, x = (i) => cx + ((2 * i) / n - 1) * 1.02, tocke = [];
  const lok = (r, i) => Math.sqrt(Math.max(0, 1 - ((2 * i) / n - 1) ** 2)) * r * sin;
  for (let i = 0; i <= n; i++) tocke.push([cx + (x(i) - cx) * r1, y1 - lok(r1, i) * 0.6 - k * (0.5 + 0.45 * Math.sin(i * 2.1) + 0.3 * Math.sin(i * 4.7 + 1))]);
  for (let i = n; i >= 0; i--) tocke.push([cx + (x(i) - cx) * r0, y0 + lok(r0, i)]);
  const niz = (t) => t.map((q) => q.map((v) => v.toFixed(2)).join()).join(" L"), zg = tocke.slice(0, n + 1), sp = tocke.slice(n + 1);
  if (xa == null) return `M${niz(zg)} L${niz(sp)} Z`; // ob steni stožca
  return `M${niz([[xa, zg[0][1]], ...zg, [xb, zg[n][1]], [xb, sp[0][1]], ...sp, [xa, sp[n][1]]])} Z`;
}
// Pena v povečavi dna: isti pas kot na glavni sliki, v merilu povečave.
function penaPovecave(o, w, sloj, { cx, yD, h0, h1, k, kx, polmer, sin }) {
  const m = o.p.meta.sloji[sloj], id = o.id("u"), r = (h) => lin(polmer, h) * kx;
  s("path", { d: pasPene(m.x, m.x + m.w, cx, yD - h1 * k, yD - h0 * k, r(h1), r(h0), sin, k) }, s("clipPath", { id }, o.defs));
  o.slika(sloj, s("g", { "clip-path": `url(#${id})`, class: "lab-foto-hit-pena" }, w));
}
// Pena, ki je šla čez rob: po zunanji steni bučke, čez skledo in ohišje tehtnice na mizo (zato je tehtnica ne tehta več).
// r = zunanji polmer bučke pri višini h; mere tehtnice so iz izrisa (skleda Ø 120 mm, ohišje široko 160 mm).
function prelitaPena(o, g, { cx, yD, yV, yM, k, kx, r }) {
  const H = (yD - yV) / k, sl = s("g", { class: "lab-foto-hit-prelito" }, g), obroba = { stroke: "rgb(112 115 110 / 0.5)", "stroke-width": 0.2 };
  const krog = (x, y, q) => `M${(x - q).toFixed(2)},${y.toFixed(2)}a${q.toFixed(2)},${q.toFixed(2)} 0 1 0 ${(2 * q).toFixed(2)},0a${q.toFixed(2)},${q.toFixed(2)} 0 1 0 ${(-2 * q).toFixed(2)},0`;
  // pot [x, y, polovična širina]: bučka, skleda, čez rob sklede na ohišje, po desni strani ohišja na mizo
  const pot = Array.from({ length: 13 }, (_, i) => { const t = i / 12; return [cx + r(H * (1 - t)) * (0.8 + 0.05 * Math.sin(t * 5)), yD - H * (1 - t) * k, 1.7 + 0.9 * (1 - t) ** 3 + 0.7 * Math.sin(t * 9 + 1)]; });
  pot.push([cx + 45 * kx, yD + 2.6, 1.9], [cx + 58 * kx, yD + 2.2, 1.6], [cx + 60.5 * kx, yD + 4.5, 1.3], [cx + 61.5 * kx, yD + 12.5, 1.5], [cx + 72 * kx, yD + 14, 1.5], [cx + 79.5 * kx, yD + 17, 1.3], [cx + 80.2 * kx, yD + 45, 0.9], [cx + 80.4 * kx, yM + 3, 1.4]);
  const luza = [cx + 87 * kx, yM + 4.6];
  s("ellipse", { cx: luza[0], cy: luza[1], rx: 11 * kx, ry: 2.1, fill: "rgb(226 228 225 / 0.8)", ...obroba }, sl);
  const rob = (z) => pot.map(([x, y, w], i) => {
    const [p, q] = [pot[Math.max(0, i - 1)], pot[Math.min(pot.length - 1, i + 1)]], d = Math.hypot(q[0] - p[0], q[1] - p[1]);
    return `${(x - ((q[1] - p[1]) / d) * w * z).toFixed(2)},${(y + ((q[0] - p[0]) / d) * w * z).toFixed(2)}`;
  });
  s("path", { d: `M${rob(-1).join(" L")} L${rob(1).reverse().join(" L")} Z`, fill: "rgb(222 224 219 / 0.75)" }, sl);
  let d = "", n = 0;
  const u = (f, z = 0) => (n * f + z) % 1; // stalno zaporedje, da slika ne utripa
  for (let i = 1; i < pot.length; i++) {
    const [x0, y0, w0] = pot[i - 1], [x1, y1, w1] = pot[i], l = Math.hypot(x1 - x0, y1 - y0), m = Math.ceil(l * 1.9);
    for (let j = 0; j < m; j++, n++) {
      const t = (j + u(0.31)) / m, z = (u(0.7549) - 0.5) * 2 * (w0 + (w1 - w0) * t), q = 0.35 + 0.5 * u(0.5698, 0.3) ** 2;
      d += krog(x0 + (x1 - x0) * t - ((y1 - y0) / l) * z, y0 + (y1 - y0) * t + ((x1 - x0) / l) * z, q);
    }
  }
  for (let i = 0; i < 34; i++, n++) d += krog(luza[0] + (u(0.7549) - 0.5) * 18 * kx, luza[1] + (u(0.5698) - 0.5) * 2.6, 0.35 + 0.5 * u(0.31));
  s("path", { d, fill: "rgb(240 241 237)", ...obroba }, sl);
}

// st (vsi načini): { nacin, V (mL v bučki), kopel (°C) | null, ocala, hitrost, mehurcki 0–4 }
// marmor: { tekocina, pena (mL), prelito, vata, kos { oblika, m0, m } | null, masa (niz) | null, cas (s) | null }
export function risiMarmor(o, meta, st, P, mehurcki) {
  const S = meta.sidra.marmor, k = meta.merila.marmor, kx = meta.merila.vodoravno.marmor, F = meta.bucka, el = (meta.merila.visinaKamere.marmor * Math.PI) / 180;
  const g = o.okno("marmor"), [cx, yD] = S.buckaDno, poln = st.V > 0, kos = st.kos && st.kos.m > 1e-4 ? st.kos : null, pk = kos && prikazMarmorja(kos, meta);
  const hh = poln ? visinaIzProstornine(F.VodH, st.V) : 0, yL = yD - hh * k;
  o.slika("marmor", g);
  if (poln) o.slika("m-polna", o.mehko("m-polna", g));
  if (kos) koscki(o, g, "m", kos, pk, meta, S);
  const hp = poln ? visinaPene(F, st.V, Math.min(120, st.pena || 0), null) : 0;
  if (hp - hh > 0.6) {
    const m = meta.sloji["m-pena"], id = o.id("p"), r = (h) => lin(F.polmer, h) * kx;
    s("path", { d: pasPene(m.x, m.x + m.w, cx, yD - hp * k, yL, r(hp), r(hh), Math.sin(el), k) }, s("clipPath", { id }, o.defs));
    o.slika("m-pena", o.mehko("m-pena", s("g", { "clip-path": `url(#${id})`, class: "lab-foto-hit-pena" }, g)));
  }
  if (poln && st.vata) o.slika("m-vata", o.mehko("m-vata", g));
  if (st.prelito) prelitaPena(o, g, { cx, yD, yV: S.buckaVrh[1], yM: S.pult, k, kx, r: (h) => (lin(F.polmer, h) + 2) * kx });
  if (kos && st.mehurcki) {
    const w = 2 * polKupcka(kos, pk, meta) * kx;
    mehurcki(P.g, { x: cx, w, y0: yD - 2, y1: yL + 1, n: [0, 3, 8, 15, 26][st.mehurcki], r: [0.35, 0.9], v: 150 * k, key: 3 });
  }
  napis(o, S.tehtnica[0], 292, "tehtnica 0,01 g");
  napis(o, S.stoparica[0], 292, "štoparica");
  if (st.kopel) napis(o, 8, 52, `vodna kopel ${st.kopel} °C (ni na sliki)`, "lab-ek-miza", "start");
  opozorila(o, st, 8, 16);
  merilo(o, S, 394, 291);
  // ---- dno bučke s koščki, povečano
  if (kos) {
    const D = meta.sidra.dnoM, kd = meta.merila.dnoM, w = o.okno("dnoM"), [ox, oy, ow, oh] = o.okna.dnoM;
    o.slika("dnoM", w);
    koscki(o, w, "dnoM", kos, pk, meta, D);
    if (hp - hh > 0.6) penaPovecave(o, w, "dnoM-pena", { cx: D.dno[0], yD: D.dno[1], h0: hh, h1: hp, k: kd, kx: meta.merila.vodoravno.dnoM, polmer: F.polmer, sin: Math.sin((meta.merila.visinaKamere.dnoM * Math.PI) / 180) });
    w.okvir();
    napis(o, ox + ow, oy + oh + 14, `dno bučke, ${String(kd / k).replace(".", ",")}×`, "lbl", "end", PISAVA);
    if (st.mehurcki) mehurcki(okvirPlasti(P, ox, oy, ow, oh), { x: ox + D.kup[0], w: 2 * polKupcka(kos, pk, meta) * meta.merila.vodoravno.dnoM, y0: oy + D.kup[1] - 6, y1: oy + D.dno[1] - hh * kd + 2, n: [0, 4, 9, 16, 28][st.mehurcki], r: [0.8, 2.4], v: 40 * kd, key: 9 });
  }
  stanje(o, st, (z, q) => {
    zaslonBesedilo(z, S.lcdTehtnica, meta.zasloni.tehtnica, q.masa ?? "", "g", "lab-foto-hit-lcd");
    zaslonBesedilo(z, S.lcdStoparica, meta.zasloni.stoparica, sekunde(q.cas), "s", "lab-foto-hit-lcd");
  });
}

// tio: { zmes (kislina je v bučki), vidnost križa 0–1, cas }
export function risiTiosulfat(o, meta, st) {
  const S = meta.sidra.tio, k = meta.merila.tio, kx = meta.merila.vodoravno.tio, F = meta.bucka, el = (meta.merila.visinaKamere.tio * Math.PI) / 180;
  const g = o.okno("tio"), [cx, yD] = S.buckaDno, kM = eksponentMotnosti(st.vidnost ?? 1, F.lref, F.gladina[55]);
  o.slika("tio", g);
  if (st.V > 0) {
    const h = visinaIzProstornine(F.VodH, st.V), y = yD - h * k, m = meta.sloji["t-polna"], polna = st.zmes; // izris je pri 55 mL
    const r = lin(F.polmer, h) * kx, ry = r * Math.sin(el), c = o.mehko("t-polna", polna ? g : o.izrez(m.x, y, m.w, m.y + m.h - y, g));
    o.slika("t-polna", c);
    motnost(o, c, "t-debelina", kM, true);
    // odsevi na steklu ostanejo pred motno raztopino
    if (kM > 0.005) s("rect", { ...maska(o, "t-polna", prenos(o, { type: "linear", slope: 6, intercept: -5 })), fill: "#fff", "fill-opacity": 0.8 }, c);
    if (!polna) gladina(g, cx, y, r, ry);
  }
  if (st.zmes) o.slika("t-valj-prazen", o.mehko("t-valj-prazen", g));
  napis(o, S.valj[0] - 16, 292, st.zmes ? "prazen valj" : "5 mL HCl", "lab-ek-miza", "start");
  napis(o, cx + 4, 292, "list s križem");
  napis(o, S.stoparica[0], 292, "štoparica");
  if (st.kopel) napis(o, 8, 16, `vodna kopel ${st.kopel} °C (ni na sliki)`, "lab-ek-miza", "start");
  opozorila(o, st, 8, st.kopel ? 33 : 16);
  merilo(o, S, 394, 291);
  // ---- pogled od zgoraj skozi raztopino
  const w = o.okno("kriz"), [ox, oy, ow, oh] = o.okna.kriz;
  o.slika(st.V > 0 ? "kriz" : "kriz-prazen", w);
  if (st.V > 0) {
    motnost(o, w, "kriz-maska", kM);
    // ob poševni steni je pot skozi raztopino krajša, a tja se siplje svetloba iz cele raztopine: krak križa ob robu ne ostane viden dlje kot sredina
    const { sredina: [x, y], polmer } = meta.sidra.kriz, id = o.id("k"), gr = s("radialGradient", { id }, o.defs), a = 1 - (st.vidnost ?? 1);
    for (const [q, f] of [[0.6, 0], [0.82, 0.85], [0.96, 0.85], [1, 0]]) s("stop", { offset: q, "stop-color": `rgb(${ZVEPLO.join(",")})`, "stop-opacity": (f * a).toFixed(3) }, gr);
    s("circle", { cx: x, cy: y, r: polmer * 1.02, fill: `url(#${id})` }, w);
  }
  w.dataset.motnost = (1 - (st.vidnost ?? 1)).toFixed(3); // delež, za katerega je križ zakrit
  w.okvir();
  napis(o, ox + ow, oy + oh + 14, "pogled od zgoraj", "lbl", "end", PISAVA);
  stanje(o, st, (z, q) => zaslonBesedilo(z, S.lcdStoparica, meta.zasloni.stoparica, sekunde(q.cas), "s", "lab-foto-hit-lcd"));
}

// Višini gladine in vrha pene nad dnom bučke [mm] pri V mL raztopine in pena mL pene.
export const visiniPene = (F, { V, pena }) => [visinaIzProstornine(F.VodH, V), visinaPene(F, V, Math.min(120, pena || 0), null)];

// h2o2 (čez risiKovine): { zamasek, kat, raztopljen (KI), pena (mL), barva }; K = meta poskusa kovine
export function risiPeroksid(o, meta, st, K, P, mehurcki) {
  o.n = 500; // v istem svg je že oder poskusa kovine, ki svoje id-je šteje od 0
  const g = o.okno("p"), S = K.sidra.kovine, ime = st.zamasek ? "p-zaprta" : "p-odprta", vidna = st.kat && st.kat !== "brez" && !st.raztopljen;
  // osamljena plast le pri obarvani raztopini (množenje slik)
  const plast = (kam) => (st.barva ? s("g", { style: "isolation:isolate" }, kam) : kam), c = plast(o.mehko(ime, g, 4));
  o.slika(ime, c);
  if (vidna) o.slika(`p-${st.kat}`, o.mehko(`p-${st.kat}`, c));
  if (st.barva) obarvaj(o, c, `${ime}-debelina`, st.barva);
  if (st.pena > 2) {
    // izrisana pena iz bučke na tehtnici (ista bučka in naklon kamere), pomanjšana na merilo tega pogleda
    const id = o.id("e"), M = meta.sidra.marmor.buckaDno, q = meta.merila.p / meta.merila.marmor, F = meta.bucka, kP = K.merila.kovine, r = (h) => lin(F.polmer, h) * K.merila.vodoravno.kovine;
    const [h0, h1] = visiniPene(F, st);
    s("path", { d: pasPene(null, null, S.os, S.buckaDno - h1 * kP, S.buckaDno - h0 * kP, r(h1), r(h0), Math.sin((meta.merila.visinaKamere.p * Math.PI) / 180), kP) }, s("clipPath", { id }, o.defs));
    o.slika("m-pena", s("g", { "clip-path": `url(#${id})`, class: "lab-foto-hit-pena" }, g), { transform: `translate(${S.os} ${S.buckaDno}) scale(${q}) translate(${-M[0]} ${-M[1]})` });
  }
  const h = visinaIzProstornine(K.bucka.VodH, st.V), x = S.kovina[0];
  if (st.kat && st.mehurcki) mehurcki(P.g, { x, w: 34, y0: S.buckaDno - 1, y1: S.buckaDno - h * K.merila.kovine + 1, n: [0, 2, 6, 12, 20][st.mehurcki], r: [0.35, 0.9], v: 120, key: 3 });
  if (st.kat) {
    const w = o.okno("dnoP"), [ox, oy, ow, oh] = o.okna.dnoP, kd = meta.merila.dnoP, D = meta.sidra.p.dno;
    const d = plast(w);
    o.slika(vidna ? `dnoP-${st.kat}` : "dnoP", d);
    if (st.barva) obarvaj(o, d, "dnoP-debelina", st.barva);
    const [h0, h1] = visiniPene(meta.bucka, st);
    if (st.pena > 2) penaPovecave(o, w, "dnoP-pena", { cx: D[0], yD: D[1], h0, h1, k: kd, kx: meta.merila.vodoravno.dnoP, polmer: meta.bucka.polmer, sin: Math.sin((meta.merila.visinaKamere.dnoP * Math.PI) / 180) });
    w.okvir();
    label(w.zunaj, 75, 13, "dno bučke, 4×", "lbl small");
    if (st.mehurcki) mehurcki(okvirPlasti(P, ox, oy, ow, oh), { x: ox + D[0], w: 110, y0: oy + D[1] - 4, y1: oy + D[1] - h * kd + 2, n: [0, 3, 8, 15, 24][st.mehurcki], r: [0.7, 2.2], v: 40 * kd, key: 9 });
  }
  stanje(o, st);
}
