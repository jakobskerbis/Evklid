// Fotografski prikaz poskusa lab-galvanski (galvanski člen): sloji iz scripts/lab-foto/prizor_galvanski.py, krmilnik in
// gradniki v foto.js (docs/laboratorij.md »Fotografski prikaz«). Iz motorja in modela (lab-elektrokemija.js,
// lab-model-elektrokemija.js: GalvanBench) so: kovina in oksidna plast, prevleka izločene kovine, barva raztopine
// (Beer–Lambert), solni most, vezava voltmetra in porabnika, lega gumbov, odčitka, svetenje LED in vrtenje motorčka.
// Desna elektroda je isti sloj kot leva, premaknjen za razdaljo med čašama (ortografska kamera, isti položaj v čaši).
import { s, label } from "./kit.js";
import { eksponent, velikostStevilk } from "./foto.js";

export const OKNA_GALVANSKI = { galvanski: [0, 0, 400, 346] };
const BELO = "fill:#fff;stroke:#23282d;stroke-width:3px;paint-order:stroke;stroke-linejoin:round"; // napis na temnem ohišju
const rgb = (c) => `rgb(${c.map((v) => Math.round(v)).join(",")})`;
export const elektrodaSloj = (kovina, obrusen) => `el-${kovina}${obrusen ? "" : "-oks"}`;

// Vodniki za stanje motorja. Rdeči vodnik voltmetra je v vtičnici V, črni v COM. Porabnik in ampermeter sta zaporedno med
// elektrodama; pozitivni odčitek zahteva, da tok od rdeče elektrode vstopi v vtičnico mA in izstopi iz COM (zato je pri
// zamenjanih vodnikih ampermeter obrnjen skupaj z voltmetrom). Barva: rdeča do vtičnice mA, črna od COM naprej.
export function vodnikiGalvanski(rdeca, breme) {
  const vm = rdeca === 1 ? ["vm-L-crna", "vm-D-rdeca"] : ["vm-L-rdeca", "vm-D-crna"];
  if (!breme || breme === "brez") return vm;
  return [...(rdeca === 1 ? ["br-am-crna", "br-L-crna", "br-D-rdeca"] : ["br-am-rdeca", "br-L-rdeca", "br-D-crna"]), ...vm];
}
// Svetlost lučke na sliki raste s tokom (oko zaznava približno s korenom): 0,1 mA komaj opazno, 2 mA polna slika.
export const svetlostLed = (I) => Math.max(0.15, Math.min(1, Math.sqrt(Math.abs(I) / 0.002)));
export const siceVrsta = (most) => (most === "papir" || most === "suh" ? "trak" : most === "ucev" ? "ucev" : null);

// Motor riše do trikrat na sekundo, spreminjata pa se večinoma le odčitka: če je preostalo stanje isto, zamenja samo besedilo
// na zaslonih (sicer bi telefon vsakič znova sestavil vse sloje, maske in filtre). Vrne true, če je slika že prava.
const kljuc = (st) => JSON.stringify([st.casi.map((b) => [b.kovina, b.obrusen, b.barva, Math.round(b.dep * 50), b.prevleka, b.mehurcki, b.napis, b.konc]), st.most, st.rdeca, st.breme, st.vm.obmocje, st.am?.obmocje, st.sveti, st.vrti, Math.round((st.I || 0) * 2e4)]);
export function osveziGalvanski(svg, st) {
  const g = svg.querySelector(":scope > g.lab-foto");
  if (!g || g.dataset.stanje !== kljuc(st)) return false;
  for (const [ime, m] of [["vm", st.vm], ["am", st.am]]) {
    const z = g.querySelector(`[data-zaslon="${ime}"]`);
    if (z && m) napisiStevilo(z, m.text, m.enota || "V");
  }
  return true;
}

// st: { casi: [{ kovina, obrusen, barva [r,g,b], dep 0–1, prevleka [r,g,b], mehurcki, napis, konc }], most, rdeca, breme, bremeIme,
//       vm { text, obmocje }, am { text, enota, obmocje } | null, sveti, vrti, I [A] }
// P: plast mehurčkov motorja (plastMehurckov), mehurcki: risalnik mehurčkov motorja.
export function risiGalvanski(o, meta, st, P, mehurcki) {
  const K = meta.sidra.galvanski, g = o.okno("galvanski"), dx = [0, meta.premikD];
  o.g.dataset.stanje = kljuc(st);
  o.slika("galvanski", g);
  o.slika(`vm-${st.vm.obmocje}`, g);
  const zamik = (i, starsi) => s("g", i ? { transform: `translate(${dx[i]} 0)` } : {}, starsi);
  // raztopini: sloj debeline leve čaše na obeh mestih, barva iz modela
  st.casi.forEach((b, i) => {
    const z = zamik(i, g), temno = 1 - Math.min(...b.barva) / 242;
    debelina(o, z, b.barva);
    if (temno > 0.05) o.slika("odsev", z, { opacity: temno.toFixed(3), style: "mix-blend-mode:screen" }); // odboj stekla ni obarvan: pri barvni raztopini ga položimo nazaj
  });
  // porabnik in ampermeter sta za čašama
  if (st.am) {
    o.slika("am", g);
    o.slika(`am-${st.am.obmocje}`, g);
    o.slika("porabnik", g);
    o.slika(`br-${st.breme}`, g);
    if (st.breme === "led" && st.sveti) o.slika("br-led-sveti", g, { opacity: svetlostLed(st.I).toFixed(2) });
    if (st.breme === "motor") o.slika(st.vrti ? "vetr-vrti" : "vetr-stoji", g);
  }
  st.casi.forEach((b, i) => elektroda(o, zamik(i, g), b));
  if (st.most !== "brez") most(o, g, st, dx);
  for (const v of vodnikiGalvanski(st.rdeca, st.breme)) o.slika(`vod-${v}`, g);
  // mehurčki na magneziju (pod gladino, ob elektrodi)
  st.casi.forEach((b, i) => {
    if (b.mehurcki) mehurcki(P.g, { x: K.elDnoL[0] + dx[i], w: (K.elDesno - K.elLevo) * 1.3, y0: K.elDnoL[1] - 2, y1: K.elGladinaL[1] + 3, n: 16, r: [0.5, 1.2], v: 120, key: i });
  });
  zaslon(g, K.vmLcd, "vm", st.vm.text, "V");
  if (st.am) zaslon(g, K.amLcd, "am", st.am.text, st.am.enota);
  if (st.breme === "led" && st.sveti) {
    const fid = o.id("s");
    s("feGaussianBlur", { stdDeviation: 3 }, s("filter", { id: fid, x: -1.5, y: -1.5, width: 4, height: 4 }, o.defs));
    s("circle", { cx: K.led[0], cy: K.led[1], r: 7, fill: "rgb(255,40,20)", opacity: (0.6 * svetlostLed(st.I)).toFixed(2), filter: `url(#${fid})`, style: "mix-blend-mode:screen" }, g);
  }
  // napisi
  [K.casaL, K.casaD].forEach(([x, y], i) => {
    label(o.g, x, y + 13, st.casi[i].napis, "lab-ek-miza");
    label(o.g, x, y + 25, st.casi[i].konc, "lab-ek-miza");
  });
  label(o.g, K.vmVrh[0], K.vmVrh[1] - 9, "voltmeter", "lbl small");
  // vtičnice zakrijejo vtiči, zato so napisane nad njimi (dx, dy od sredine zaslona voltmetra ali ampermetra)
  const vticnica = (lcd, dx, besedilo) => label(o.g, (lcd[0][0] + lcd[1][0]) / 2 + dx, lcd[2][1] + 81, besedilo, "lab-ek-miza").setAttribute("style", BELO);
  vticnica(K.vmLcd, 5, "COM");
  vticnica(K.vmLcd, 28, "V");
  const mostIme = { papir: "papir s KNO₃", suh: "suh papir", ucev: "U-cev s KNO₃" }[st.most];
  if (mostIme) label(o.g, (K.casaL[0] + K.casaD[0]) / 2, st.most === "ucev" ? 190 : 205, mostIme, "lab-ek-miza");
  if (st.am) {
    vticnica(K.amLcd, -19, "mA");
    vticnica(K.amLcd, 13, "COM");
    if (st.breme === "led") label(o.g, K.led[0] + 27, K.led[1] + 13, "+", "lab-ek-miza").setAttribute("style", `${BELO};font-size:14px`);
    label(o.g, K.amVrh[0] + 52, K.amVrh[1] + 10, "ampermeter", "lbl small", "start");
    label(o.g, K.porabnik[0], K.porabnik[1] - 38, st.bremeIme, "lbl small");
  }
  const d = K.merilo20[1] - K.merilo20[0];
  s("line", { x1: 14, y1: 26, x2: 14 + d, y2: 26, class: "lab-scale", style: "stroke:#1f2933" }, o.g);
  s("text", { x: 14 + d / 2, y: 20, class: "lbl small", "text-anchor": "middle" }, o.g, "2 cm");
}

// Obarvana debelina raztopine: t^(−ln c · delež) po kanalih, pomnoženo s sliko pod njo; maska omeji na del pred kovino ali mostom.
// Sloja »el-pot« in »pot-…« imata pot svetlobe le do elektrode ali mostu (izris z lomom).
function debelina(o, g, barva, sloj = "debelina", maska) {
  const fid = o.id("b"), ct = s("feComponentTransfer", {}, s("filter", { id: fid, x: 0, y: 0, width: 1, height: 1, "color-interpolation-filters": "sRGB" }, o.defs));
  ["R", "G", "B"].forEach((k, i) => s(`feFunc${k}`, { type: "gamma", amplitude: 1, exponent: eksponent(barva[i]).toFixed(4), offset: 0 }, ct));
  o.slika(sloj, s("g", { style: "mix-blend-mode:multiply", ...(maska ? { mask: `url(#${maska})` } : {}) }, g), { filter: `url(#${fid})` });
}
// Maska iz sloja: »luminance« (potopljeni del, bel na črnem) ali »alpha« (obris predmeta).
function maska(o, ime, vrsta) {
  const m = o.p.meta.sloji[ime], id = o.id("m");
  o.slika(ime, s("mask", { id, maskUnits: "userSpaceOnUse", x: m.x, y: m.y, width: m.w, height: m.h, style: `mask-type:${vrsta}` }, o.defs));
  return id;
}

function elektroda(o, g, b) {
  const ime = elektrodaSloj(b.kovina, b.obrusen), potop = maska(o, "el-potop", "luminance");
  o.slika(ime, g);
  if (b.dep > 0.02) { // izločena kovina na potopljenem delu: bela hrapava ploskev × barva prevleke
    const p = s("g", { mask: `url(#${potop})`, opacity: (0.92 * b.dep).toFixed(3) }, g), i = s("g", { style: "isolation:isolate" }, p), m = o.p.meta.sloji["el-bela"];
    o.slika("el-bela", i);
    s("rect", { x: m.x, y: m.y, width: m.w, height: m.h, fill: rgb(b.prevleka), mask: `url(#${maska(o, "el-bela", "alpha")})`, style: "mix-blend-mode:multiply" }, i);
  }
  debelina(o, g, b.barva, "el-pot", potop);
  o.slika("odsev", s("g", { mask: `url(#${maska(o, ime, "alpha")})`, style: "mix-blend-mode:screen" }, g)); // odboj stekla pred elektrodo
}

function most(o, g, st, dx) {
  const ime = `most-${st.most}`, potop = maska(o, `potop-${siceVrsta(st.most)}`, "luminance"), obris = maska(o, ime, "alpha");
  o.slika(ime, g);
  const [levo, desno] = [o.p.meta.sidra.galvanski.casaL[0], o.p.meta.sidra.galvanski.casaD[0]], sred = (levo + desno) / 2, vrsta = siceVrsta(st.most);
  // pot do mostu je v enem sloju za obe čaši, zato vsaka polovica dobi barvo svoje raztopine; maska in odboj veljata v koordinatah okna
  st.casi.forEach((b, i) => {
    const t = i ? { transform: `translate(${dx[i]} 0)` } : {}, z = o.izrez(i ? sred : 0, 0, i ? 400 - sred : sred, 346, g);
    z.setAttribute("style", "mix-blend-mode:multiply");
    debelina(o, z, b.barva, `pot-${vrsta}`, potop);
    o.slika("odsev", s("g", { mask: `url(#${obris})`, style: "mix-blend-mode:screen" }, g), t);
  });
}

// Besedilo v ravnini zaslona (afina preslikava vogalov levo zgoraj, desno zgoraj, levo spodaj); enota desno spodaj.
const LCD = [52, 24];
function napisiStevilo(e, text, enota) {
  const t = String(text ?? "").replace(".", ",").replace("-", "−"), sir = enota.length > 1 ? 36 : 41, fs = LCD[1] * velikostStevilk(t, sir, LCD[1], 0.72);
  if (e.textContent === t) return;
  e.textContent = t;
  for (const [k, v] of [["x", sir + 1], ["y", (LCD[1] / 2 + fs * 0.36).toFixed(2)], ["font-size", fs.toFixed(2)]]) e.setAttribute(k, v);
}
function zaslon(g, [lz, dz, ls], ime, text, enota) {
  const [w, hh] = LCD, m = `matrix(${(dz[0] - lz[0]) / w} ${(dz[1] - lz[1]) / w} ${(ls[0] - lz[0]) / hh} ${(ls[1] - lz[1]) / hh} ${lz[0]} ${lz[1]})`;
  const a = { class: "lab-gal-lcd", transform: m, "text-anchor": "end", fill: "rgb(24,28,24)", "font-family": "ui-monospace, Menlo, Consolas, monospace", "font-weight": 700 };
  napisiStevilo(s("text", { ...a, "data-zaslon": ime }, g), text, enota);
  s("text", { ...a, x: w - 1.5, y: hh - 3.5, "font-size": 7 }, g, enota);
}
