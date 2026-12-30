// Fotografski prikaz poskusa lab-hitrost (hitrost reakcije): sloji iz scripts/lab-foto/prizor_hitrost.py, krmilnik in
// gradniki v foto.js (docs/laboratorij.md »Fotografski prikaz«). Iz modela (lab-model-reakcije.js) so: masa na tehtnici,
// štoparica, velikost in število koščkov marmorja, pena in mehurčki, motnost raztopine (žveplo) in lega bata v brizgi.
// Magnezij v kislini nariše foto-kovine.js s sloji poskusa lab-kovine; pri peroksidu so njegovi stojalo, brizga in lupa,
// tu se čez bučko položi bučka s peroksidom in katalizatorjem (isti pogled in merilo).
import { s, label } from "./kit.js";
import { prednalozi, visinaIzProstornine, eksponent } from "./foto.js";
import { zaslon, zaslonBesedilo, visinaPene } from "./foto-co2.js";
import { mehurcki, okvirMehurckov } from "./foto-mehurcki.js";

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
// valj: [x levega roba, x desnega roba] bučke pri pogledu s strani
function motnost(o, g, debelina, k, valj, barva = ZVEPLO) {
  if (k < 0.005) return;
  let fill = `rgb(${barva.join(",")})`;
  if (valj) { // pogled s strani: okrogla bučka je ob robovih temnejša
    const id = o.id("v"), gr = s("linearGradient", { id, gradientUnits: "userSpaceOnUse", x1: valj[0], x2: valj[1], y1: 0, y2: 0 }, o.defs);
    for (const [q, f] of [[0, 0.72], [0.22, 0.93], [0.45, 1], [0.75, 0.9], [1, 0.68]]) s("stop", { offset: q, "stop-color": `rgb(${barva.map((v) => Math.round(v * f)).join(",")})` }, gr);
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
// Oba robova sta iz lokov posameznih mehurčkov (Ø 1–2,4 mm), ne ravna črta.
function pasPene(xa, xb, cx, y1, y0, r1, r0, sin, k) {
  const lok = (r, x) => Math.sqrt(Math.max(0, 1 - ((x - cx) / r) ** 2)) * r * sin, f = (v) => v.toFixed(2);
  const rob = (r, z, y) => { // z = 1: od leve proti desni po vrhu, −1: nazaj po dnu
    const od = cx - z * r * 1.02, dolz = 2.04 * r;
    let x = od, d = "", i = 0;
    for (let s = 0; s < dolz; i++) {
      const w = Math.min(dolz - s, k * (1 + 1.4 * ((i * 0.618 + 0.3) % 1)));
      s += w; x = od + z * s;
      d += ` A${f(w * 0.62)},${f(w * 0.62)} 0 0 1 ${f(x)},${f(y(x))}`;
    }
    return [`${f(od)},${f(y(od))}`, d, `${f(x)},${f(y(x))}`];
  };
  const zg = rob(r1, 1, (x) => y1 - lok(r1, x) * 0.6 - k * (0.5 + 0.45 * Math.sin((x - cx) / (4 * k)) + 0.3 * Math.sin((x - cx) / (1.8 * k) + 1)));
  const sp = rob(r0, -1, (x) => y0 + lok(r0, x) + k * 0.35 * Math.sin((x - cx) / (2.3 * k)));
  if (xa == null) return `M${zg[0]}${zg[1]} L${sp[0]}${sp[1]} Z`; // ob steni stožca
  const y = (niz) => niz.split(",")[1];
  return `M${xa},${y(zg[0])} L${zg[0]}${zg[1]} L${xb},${y(zg[2])} L${xb},${y(sp[0])} L${sp[0]}${sp[1]} L${xa},${y(sp[2])} Z`;
}
// Pena v povečavi dna: isti pas kot na glavni sliki, v merilu povečave.
function penaPovecave(o, w, sloj, { cx, yD, h0, h1, k, kx, polmer, sin }) {
  const m = o.p.meta.sloji[sloj], id = o.id("u"), r = (h) => lin(polmer, h) * kx;
  s("path", { d: pasPene(m.x, m.x + m.w, cx, yD - h1 * k, yD - h0 * k, r(h1), r(h0), sin, k) }, s("clipPath", { id }, o.defs));
  o.slika(sloj, s("g", { "clip-path": `url(#${id})`, class: "lab-foto-hit-pena" }, w));
}
// Prah v kislini: plin dviga zrnca, zato je tekočina mlečna, dokler prah burno reagira (ocena: pri najmočnejšem mehurčenju
// in 5 g prahu se skozi 40 mm vidi še 5 %; koščki ležijo na dnu in tekočine ne zmotnijo).
const KREDA = [232, 231, 226];
export const motnostPrahu = (kos, mehurcki, masa) => (kos?.oblika === "prah" ? 3 * (mehurcki / 4) * Math.min(1, kos.m / masa) ** 0.5 : 0);

// Ko gre pena čez rob, se vata prepoji in sesede. Čez rob gre lahko že sekundo ali dve po dodanem prahu (5 g, 2 mol/L), zato se sloja (13 kB) z njim naložita vnaprej in vrat bučke ni za hip prazen.
export const slojiPrelitja = (st) => ({ vata: st.prelito ? "m-vata-mokra" : "m-vata", vnaprej: st.kos?.oblika === "prah" || st.pena > 20 ? ["m-vata-mokra", "m-prelito"] : [] });

const PRELITO_OD = 10; // levi rob prelite pene ob gladini, v enotah risbe desno od osi bučke: mehurčkov za peno ni videti
// st (vsi načini): { nacin, V (mL v bučki), kopel (°C) | null, ocala, hitrost, mehurcki 0–4 }
// marmor: { tekocina, pena (mL), prelito, vata, kos { oblika, m0, m } | null, masa (niz) | null, cas (s) | null }
export function risiMarmor(o, meta, st, P) {
  const S = meta.sidra.marmor, k = meta.merila.marmor, kx = meta.merila.vodoravno.marmor, F = meta.bucka, el = (meta.merila.visinaKamere.marmor * Math.PI) / 180;
  const g = o.okno("marmor"), [cx, yD] = S.buckaDno, poln = st.V > 0, kos = st.kos && st.kos.m > 1e-4 ? st.kos : null, pk = kos && prikazMarmorja(kos, meta);
  const hh = poln ? visinaIzProstornine(F.VodH, st.V) : 0, yL = yD - hh * k;
  o.slika("marmor", g);
  if (poln) o.slika("m-polna", o.mehko("m-polna", g));
  const rob = (x, q) => [x - F.polmer[0][1] * q, x + F.polmer[0][1] * q];
  const kM = kos ? motnostPrahu(kos, st.mehurcki || 0, meta.marmor.masa) : 0;
  if (kos) koscki(o, g, "m", kos, pk, meta, S);
  motnost(o, g, "m-debelina", kM, rob(cx, kx), KREDA);
  const hp = poln ? visinaPene(F, st.V, Math.min(120, st.pena || 0), null) : 0;
  if (hp - hh > 0.6) {
    const m = meta.sloji["m-pena"], id = o.id("p"), r = (h) => lin(F.polmer, h) * kx;
    s("path", { d: pasPene(m.x, m.x + m.w, cx, yD - hp * k, yL, r(hp), r(hh), Math.sin(el), k) }, s("clipPath", { id }, o.defs));
    o.slika("m-pena", o.mehko("m-pena", s("g", { "clip-path": `url(#${id})`, class: "lab-foto-hit-pena" }, g)));
  }
  const { vata, vnaprej } = slojiPrelitja(st);
  prednalozi(o.p, vnaprej);
  if (poln && st.vata) o.slika(vata, o.mehko(vata, g));
  // pena čez rob teče po bučki in čez skledo na ohišje tehtnice, zato tega dela tehtnica ne tehta več
  if (st.prelito) o.slika("m-prelito", s("g", { class: "lab-foto-hit-prelito" }, g));
  if (kos && st.mehurcki) {
    const w = 2 * polKupcka(kos, pk, meta) * kx;
    mehurcki(okvirMehurckov(P, 0.55, 0, 0, st.prelito ? cx + PRELITO_OD : 400, 300), { x: cx, w, y0: yD - 2, y1: yL + 1, n: [0, 12, 36, 80, 150][st.mehurcki], r: [0.3, 0.85], v: 150 * k, key: 3, razprseno: kos.oblika === "prah" });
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
    motnost(o, w, "dnoM-debelina", kM, rob(D.dno[0], meta.merila.vodoravno.dnoM), KREDA);
    if (hp - hh > 0.6) penaPovecave(o, w, "dnoM-pena", { cx: D.dno[0], yD: D.dno[1], h0: hh, h1: hp, k: kd, kx: meta.merila.vodoravno.dnoM, polmer: F.polmer, sin: Math.sin((meta.merila.visinaKamere.dnoM * Math.PI) / 180) });
    w.okvir();
    napis(o, ox + ow, oy + oh + 14, `dno bučke, ${String(kd / k).replace(".", ",")}×`, "lbl", "end", PISAVA);
    if (st.mehurcki) mehurcki(okvirMehurckov(P, 0.8, ox, oy, ow, oh), { x: ox + D.kup[0], w: 2 * polKupcka(kos, pk, meta) * meta.merila.vodoravno.dnoM, y0: oy + D.kup[1] - 6, y1: oy + D.dno[1] - hh * kd + 2, n: [0, 12, 40, 90, 170][st.mehurcki], r: [0.5, 2.3], v: 40 * kd, key: 9, razprseno: kos.oblika === "prah" });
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
    motnost(o, c, "t-debelina", kM, [cx - F.polmer[0][1] * kx, cx + F.polmer[0][1] * kx]);
    // odsevi na steklu ostanejo pred motno raztopino
    if (kM > 0.005) {
      const id = o.id("t"), H = [0, 4, h * 0.5, h], rob = (z) => H.map((q) => `${(cx + z * lin(F.polmer, q) * kx).toFixed(2)},${(yD - q * k).toFixed(2)}`); // le na bučki, ne na listu
      s("path", { d: `M${rob(-1).join(" L")} L${rob(1).reverse().join(" L")} Z` }, s("clipPath", { id }, o.defs));
      s("rect", { ...maska(o, "t-polna", prenos(o, { type: "linear", slope: 6, intercept: -5 })), fill: "#fff", "fill-opacity": 0.8 }, s("g", { "clip-path": `url(#${id})` }, c));
    }
    if (!polna) gladina(g, cx, y, r, ry);
    else if (kM > 0.05) gladina(g, cx, y, r, ry, ZVEPLO.map((v) => v + 10), Math.min(0.85, kM)); // na motni raztopini je gladina svetlejša od telesa
  }
  if (st.zmes) o.slika("t-valj-prazen", o.mehko("t-valj-prazen", g));
  napis(o, S.valj[0] - 16, 292, st.zmes ? "prazen valj" : "merilni valj", "lab-ek-miza", "start");
  if (!st.zmes) { // brezbarvna kislina se v valju komaj vidi: črtica kaže gladino
    const [x, y] = S.kislina;
    s("path", { d: `M${x + 2},${y} h7`, style: "stroke:#1f2933;stroke-width:1;fill:none" }, o.g);
    napis(o, x + 11, y + 4, "5 mL HCl", "lab-ek-miza", "start", "font-size:12px;fill:#1f2933");
  }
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
    // steklo vratu je nad raztopino, zato ostane jasno; obroč se začne zunaj odprtine, da v njej ne ostane sled križa
    const rv = meta.sidra.kriz.vrat, q = o.id("r"), krog = (r) => `M${x - r},${y} a${r},${r} 0 1 0 ${2 * r},0 a${r},${r} 0 1 0 ${-2 * r},0`;
    s("path", { d: krog(rv + 5.6) + krog(rv + 0.7), "clip-rule": "evenodd" }, s("clipPath", { id: q }, o.defs));
    if (kM > 0.005) o.slika("kriz", s("g", { "clip-path": `url(#${q})`, opacity: 0.75 }, w));
  }
  w.dataset.motnost = (1 - (st.vidnost ?? 1)).toFixed(3); // delež, za katerega je križ zakrit
  w.okvir();
  napis(o, ox + ow, oy + oh + 14, "pogled od zgoraj", "lbl", "end", PISAVA);
  stanje(o, st, (z, q) => zaslonBesedilo(z, S.lcdStoparica, meta.zasloni.stoparica, sekunde(q.cas), "s", "lab-foto-hit-lcd"));
}

// Višini gladine in vrha pene nad dnom bučke [mm] pri V mL raztopine in pena mL pene.
export const visiniPene = (F, { V, pena }) => [visinaIzProstornine(F.VodH, V), visinaPene(F, V, Math.min(120, pena || 0), null)];

// h2o2 (čez risiKovine): { zamasek, kat, raztopljen (KI), pena (mL), barva }; K = meta poskusa kovine
export function risiPeroksid(o, meta, st, K, P) {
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
  if (st.kat && st.mehurcki) mehurcki(okvirMehurckov(P, 0.55, 0, 0, 400, 300), { x, w: 34, y0: S.buckaDno - 1, y1: S.buckaDno - h * K.merila.kovine + 1, n: [0, 14, 48, 110, 170][st.mehurcki], r: [0.3, 0.85], v: 120, key: 3, razprseno: !!st.raztopljen });
  if (st.kat) {
    const w = o.okno("dnoP"), [ox, oy, ow, oh] = o.okna.dnoP, kd = meta.merila.dnoP, D = meta.sidra.p.dno;
    const d = plast(w);
    o.slika(vidna ? `dnoP-${st.kat}` : "dnoP", d);
    if (st.barva) obarvaj(o, d, "dnoP-debelina", st.barva);
    const [h0, h1] = visiniPene(meta.bucka, st);
    if (st.pena > 2) penaPovecave(o, w, "dnoP-pena", { cx: D[0], yD: D[1], h0, h1, k: kd, kx: meta.merila.vodoravno.dnoP, polmer: meta.bucka.polmer, sin: Math.sin((meta.merila.visinaKamere.dnoP * Math.PI) / 180) });
    w.okvir();
    label(w.zunaj, ow + 5, 32, "dno bučke, 4×", "lbl small", "start"); // desno od okna: pod njim je cevka
    if (st.mehurcki) mehurcki(okvirMehurckov(P, 0.8, ox, oy, ow, oh), { x: ox + D[0], w: 110, y0: oy + D[1] - 4, y1: oy + D[1] - h * kd + 2, n: [0, 14, 55, 130, 210][st.mehurcki], r: [0.5, 2.2], v: 40 * kd, key: 9, razprseno: !!st.raztopljen });
  }
  stanje(o, st);
}
