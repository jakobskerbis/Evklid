// Fotografski prikaz poskusa lab-prevodnost (docs/laboratorij.md »Fotografski prikaz«; prizor
// scripts/lab-foto/prizor_prevodnost.py). Snov, lučka, ampermeter in vezava pridejo iz motorja (lab-elektrika.js),
// svetlost lučke, mehurčki in odčitek iz modela (lab-model-elektrika.js: tester()); slike so le podlaga.
import { s, label } from "./kit.js";

export const OKNA_PREVODNOST = { prevodnost: [0, 0, 400, 262] };

// Prosojnost svetečega sloja: model da svetlost b (1 = nazivna, linearno v sevanju). Sloj je izrisan pri nazivni
// svetlosti; ker se plasti mešajo v zaslonskih vrednostih (sRGB), je za sevanje ∝ b prava prosojnost ≈ b^(1/2,2).
export const prosojnostSvetenja = (b) => (b > 1e-4 ? Math.min(1, b) ** (1 / 2.2) : 0);
// Žareča nitka: tudi pri nekaj % nazivne svetlobe je v resnici veliko svetlejša od okolice (zaslon jo pokaže nasičeno), zato je od
// meje vidnosti iz modela (stanje ni »ne«) jasno vidna; razliko med »sveti šibko« in »sveti« pokažeta sij in barva (hladnejša nitka je bolj oranžna).
export const prosojnostNitke = (b, stanje) => (stanje === "ne" ? 0 : 0.5 + 0.5 * prosojnostSvetenja(b));
// Mehurčki elektrolize: plin nastaja sorazmerno s tokom (Faraday); pri ~200 mA jih je največ, pod 1 mA jih
// ni (model: mehurcki = ioni in I > 1 mA). Vmes logaritemsko, da so vidni tudi mehurčki pri nekaj mA (LED).
export const prosojnostMehurckov = (I) => (I > 1e-3 ? Math.min(1, 0.25 + (0.75 * Math.log10(I / 1e-3)) / Math.log10(200)) : 0);
// Vodniki za stanje motorja (am: ampermeter v krogu, obmocje "200m" | "10", tekocina: sponki na ploščicah v čaši).
export function vodnikiPrevodnosti(am, obmocje, tekocina) {
  const v = tekocina ? "tekocina" : "trdno";
  return [`minus-${v}`, `ind-${v}`, ...(am ? [obmocje === "10" ? "plus-A10" : "plus-AmA", "ACOM-ind"] : ["plus-ind"])];
}

// Mehurčki na ploščicah v slani vodi (kot v risbi, a na ploščici, ki jo kamera vidi): vodik na katodi (−, leva), na anodi (+) malo, ker
// se bakrena anoda večinoma raztaplja. Vogali [zgoraj levo, zgoraj desno, spodaj levo] so odčitani s slike vzorec-tekocina: voda v okrogli čaši
// potopljeni del zaradi loma premakne in razširi, zato geometrijski sidri potopL/potopD nista tam, kjer ploščico vidi kamera.
export const PLOSCICI_V_VODI = { L: [[216, 185.5], [230, 187.5], [216, 199.5]], D: [[252.8, 189], [260.2, 187.5], [252.8, 194.5]] };
function mehurckiPloscic(g, delez) {
  for (const [ime, n] of [["L", 40], ["D", 6]]) {
    const [a, b, c] = PLOSCICI_V_VODI[ime], m = Math.round(n * delez ** 2);
    for (let i = 0; i < m; i++) {
      const u = 0.06 + 0.88 * ((i * 0.7549 + 0.21) % 1), v = 0.12 + 0.82 * ((i * 0.5698 + 0.13) % 1), r = 0.4 + 0.6 * ((i * 0.29 + 0.4) % 1);
      s("circle", { cx: (a[0] + (b[0] - a[0]) * u + (c[0] - a[0]) * v).toFixed(2), cy: (a[1] + (b[1] - a[1]) * u + (c[1] - a[1]) * v).toFixed(2), r: r.toFixed(2),
        fill: "rgb(255 255 255 / 0.75)", stroke: "rgb(60 70 80 / 0.7)", "stroke-width": 0.3, class: i % 3 ? "lab-prev-meh" : "lab-prev-meh lab-rise", style: `animation-delay:${((i * 0.47) % 1.4).toFixed(2)}s` }, g);
    }
  }
}

// st: { mat, ime, tekocina, ind "zarnica"|"led", b, stanje, am, obmocje, varovalka, I [A], odcitek (niz za zaslon), magnet, privlaci, mehurcki }
export function risiPrevodnost(o, meta, st) {
  const K = meta.sidra.prevodnost, g = o.okno("prevodnost");
  o.slika("prevodnost", g);
  if (st.am) o.slika(`gumb-${st.obmocje === "10" ? "10" : "200m"}`, g);
  const ind = st.ind === "led" ? "led" : "zarnica";
  o.slika(`ind-${ind}`, g);
  const sv = ind === "led" ? prosojnostSvetenja(st.b) : prosojnostNitke(st.b, st.stanje);
  if (sv > 0) o.slika(`ind-${ind}-sveti`, g, { opacity: sv.toFixed(3) });
  if (st.tekocina) {
    o.slika("vzorec-tekocina", o.mehko("vzorec-tekocina", g, 10, 5));
    if (st.mehurcki) mehurckiPloscic(g, prosojnostMehurckov(st.I));
  } else {
    o.slika(`vzorec-${st.mat}`, o.mehko(`vzorec-${st.mat}`, g, 6, 3));
    if (st.magnet) o.slika(st.privlaci ? "magnet-privlaci" : "magnet-blizu", g);
  }
  for (const v of vodnikiPrevodnosti(st.am, st.obmocje, st.tekocina)) o.slika(`vod-${v}`, g);
  if (st.tekocina) o.slika("sponke-tekocina", g);
  // zaslon ampermetra: besedilo v ravnini zaslona (afina preslikava vogalov levo zgoraj, desno zgoraj, levo spodaj)
  if (st.am && st.odcitek) {
    const [lz, dz, ls] = K.amLcd, [w, hh] = meta.zasloni.am;
    const m = `matrix(${(dz[0] - lz[0]) / w} ${(dz[1] - lz[1]) / w} ${(ls[0] - lz[0]) / hh} ${(ls[1] - lz[1]) / hh} ${lz[0]} ${lz[1]})`;
    s("text", { class: "lab-prev-lcd", transform: m, x: w - 3, y: hh * 0.8, "font-size": hh * 0.82, "text-anchor": "end", fill: "rgb(24,28,24)", "font-family": "ui-monospace, Menlo, Consolas, monospace", "font-weight": 700 }, g,
      String(st.odcitek).replace(".", ","));
  }
  // sij lučke (zaslonsko mešanje; jakost iz modela)
  if (sv > 0.05) {
    const fid = o.id("s"), [x, y] = ind === "led" ? K.led : K.nitka, k = Math.min(1, st.b);
    s("feGaussianBlur", { stdDeviation: ind === "led" ? 3 : 5 }, s("filter", { id: fid, x: -1.5, y: -1.5, width: 4, height: 4 }, o.defs));
    s("circle", { cx: x, cy: y, r: ind === "led" ? 3 + 7 * sv : 5 + 12 * k, fill: ind === "led" ? "rgb(255,40,20)" : `rgb(255,${Math.round(150 + 64 * Math.sqrt(k))},${Math.round(60 + 80 * Math.sqrt(k))})`, opacity: (ind === "led" ? 0.2 + 0.5 * sv : 0.3 + 0.35 * k).toFixed(2), filter: `url(#${fid})`, style: "mix-blend-mode:screen" }, g);
  }
  // napisi
  label(o.g, K.bat[0], K.bat[1] + 12, "baterija 4,5 V", "lbl small");
  label(o.g, K.am[0], K.am[1] + 12, "ampermeter", "lbl small");
  if (!st.am) label(o.g, K.am[0], K.am[1] + 23, "ni v krogu", "tick small");
  if (st.am && st.varovalka) label(o.g, K.am[0], K.am[1] + 25, "pregorela varovalka", "lab-warn small");
  label(o.g, K.lucka[0], K.lucka[1] + 12, ind === "led" ? "LED in upor 150 Ω" : "žarnica 3,8 V", "lbl small");
  label(o.g, K.vzorec[0], st.tekocina || st.magnet ? 246 : K.stikL[1] + 22, st.ime, "lbl small"); // tik pod vzorcem, pri tekočini pod čašo, pri magnetu pod njim
  const d = K.merilo50[1] - K.merilo50[0];
  s("line", { x1: 392 - d, y1: 250, x2: 392, y2: 250, class: "lab-scale" }, o.g);
  s("text", { x: 392 - d / 2, y: 244, class: "lbl small", "text-anchor": "middle" }, o.g, "5 cm");
}
