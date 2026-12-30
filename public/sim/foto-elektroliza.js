// Fotografski prikaz poskusa lab-elektroliza (Hofmannov aparat): sloji iz scripts/lab-foto/prizor_elektroliza.py, krmilnik in
// gradniki v foto.js (docs/laboratorij.md »Fotografski prikaz«). Iz motorja in modela (lab-elektrokemija.js,
// lab-model-elektrokemija.js: ElektrolizaBench) so: gladini v ceveh in v rezervoarju, barva tekočine (univerzalni indikator),
// klor, mehurčki, pipi, elektrodi, vezava, odčitki napajalnika in ampermetra ter preskus plina s trsko.
// Gladina: slika polnega aparata je odrezana na višini iz modela, pas z meniskom (izrisan pri 25 mL) je premaknjen nanjo.
import { s, label } from "./kit.js";
import { velikostStevilk } from "./foto.js";
import { plamenTrske } from "./foto-co2.js";
import { okvirPlasti } from "./foto-mehurcki.js";

export const OKNA_ELEKTROLIZA = { hofmann: [0, 0, 400, 458], lupa0: [176, 8, 104, 150], lupa1: [288, 8, 104, 150], el0: [176, 184, 104, 92], el1: [288, 184, 104, 92] };
const TEMNO = "font-size:13px;fill:#1f2933", BELO = "font-size:12px;fill:#fff;stroke:#23282d;stroke-width:3px;paint-order:stroke;stroke-linejoin:round";
const MM_CM = 10, NAJMANJ = 0.15; // mL: pod tem je plin le v kapilari pod pipo in gladine v cevi ni videti

// Višina (y v enotah risbe) gladine v cevi pri prostornini plina V [mL] in v rezervoarju pri skupni prostornini obeh cevi.
export const gladinaCevi = (K, V) => K.nic + ((K.pet - K.nic) * V) / 50;
export const gladinaRezervoarja = (K, A, V, { h0, Arez }) => K.nic - ((K.pet - K.nic) / (50 * A.mm_ml)) * (h0 + (V * 1e-6) / Arez) * 1000;
// Sloja vodnikov: + → ampermeter (vtičnica po območju), COM → anoda, katoda → −; i = 0 leva, 1 desna elektroda.
export const vodnikiElektrolize = (katoda, amRange) => [`vod-plus-${amRange === "10" ? "10A" : "mA"}`, `vod-katoda-${katoda === 0 ? "L" : "D"}`, `vod-anoda-${katoda === 0 ? "D" : "L"}`];
// Koliko mehurčkov narišemo pri gostoti toka i [A/cm²] (kot risba v motorju).
export const steviloMehurckov = (i, blizu) => (i > 0 ? Math.round(blizu ? Math.max(2, Math.min(34, 6 + 9 * Math.log10(i / 1e-4))) : Math.max(1, Math.min(16, 3 + 5 * Math.log10(i / 1e-4)))) : 0);

// Motor riše petkrat na sekundo: če se je spremenil le odčitek, zamenja samo besedilo na zaslonih.
const z = (v, k) => Math.round((v || 0) * k);
export const kljuc = (st) => JSON.stringify([st.poln, st.elektrode, st.katoda, st.pipa, st.V.map((v) => z(v, 40)), st.skala.map((v) => z(v, 40)), st.barva, st.barvaS, st.cl.map((v) => z(v, 30)), st.i.map((v) => steviloMehurckov(v, true)), st.polna, st.am.obmocje, st.am.varovalka, z(st.U0, 50), z(st.Ilim, 200), st.vklop && (st.cc ? 2 : 1), st.efekt && z(st.efekt.t, 20), st.hitrost]);
export function posodobiElektrolizo(svg, st) {
  const g = svg.querySelector(":scope > g.lab-foto");
  if (!g || g.dataset.stanje !== kljuc(st)) return false;
  for (const [ime, b] of besedila(st)) g.querySelector(`[data-zaslon="${ime}"]`)?._nastavi(b);
  return true;
}
const besedila = (st) => [["U", st.vklop ? st.Utxt : ""], ["I", st.vklop ? st.Itxt : ""], ["am", st.am.text]];

// st: { poln, elektrode "pt"|"grafit", katoda 0|1, pipa [odprta×2], V [mL plina×2], skala [odčitek meniska×2], barva [rgb|null ×2],
//       barvaS, cl [delež Cl₂ ×2], i [gostota toka, preračunana na plin ×2], polna [×2], vklop, cc, U0, Ilim, Utxt, Itxt,
//       am { text, enota, obmocje, varovalka }, efekt { i, k, plin, t [s] } | null, hitrost, aparat { h0, Arez } }
export function risiElektrolizo(o, meta, st, P, mehurcki) {
  const K = meta.sidra.hofmann, A = meta.aparat, g = o.okno("hofmann"), grafit = st.elektrode === "grafit";
  o.g.dataset.stanje = kljuc(st);
  const X = [K.xL, K.xD], pol = [(K.xL + K.xS) / 2, (K.xS + K.xD) / 2], mm = (K.pet - K.nic) / (50 * A.mm_ml);
  const napis = (x, y, b, sidro = "middle", cls = "lab-ek-miza lab-ek-halo", slog = TEMNO, kam = o.g) => { const e = label(kam, x, y, b, cls, sidro); e.setAttribute("style", slog); return e; };
  o.slika("hofmann", g);
  if (grafit) o.slika("h-c", o.mehko("h-c", g, 1));
  // ---- tekočina: levi krak, srednja cev z rezervoarjem, desni krak (vsak s svojo barvo)
  const m = meta.sloji["h-polna"], mc = meta.sloji["h-c-polna"], dno = m.y + m.h, pas = (A.menisk + 0.6) * mm;
  // V spojni cevi barva zvezno preide: srednji stolpec sega PREHOD čez mejo, stranska se čezenj postopno pojavita.
  const PREHOD = 9, meja = [m.x, ...pol, m.x + m.w];
  const prehod = (k) => {
    const id = o.id("q"), gid = o.id("r"), x0 = pol[k / 2] - PREHOD, gr = s("linearGradient", { id: gid, gradientUnits: "userSpaceOnUse", x1: x0, x2: x0 + 2 * PREHOD, y1: 0, y2: 0 }, o.defs);
    [[0, k ? "#000" : "#fff"], [1, k ? "#fff" : "#000"]].forEach(([q, c]) => s("stop", { offset: q, "stop-color": c }, gr));
    s("rect", { x: m.x, y: 0, width: m.w, height: dno, fill: `url(#${gid})` }, s("mask", { id, maskUnits: "userSpaceOnUse", x: m.x, y: 0, width: m.w, height: dno, style: "mask-type:luminance" }, o.defs));
    return s("g", { mask: `url(#${id})` }, g);
  };
  const razlicni = (a, b) => JSON.stringify(a) !== JSON.stringify(b);
  const stolpec = (k, y, barva) => {
    const cez = k === 1 ? st.barva.map((b) => (razlicni(b, st.barvaS) ? PREHOD : 0)) : [0, 0], mehko = k !== 1 && razlicni(barva, st.barvaS), kam = mehko ? prehod(k) : g;
    const x = meja[k] - (k === 1 ? cez[0] : k === 2 && mehko ? PREHOD : 0), w = meja[k + 1] + (k === 1 ? cez[1] : k === 0 && mehko ? PREHOD : 0) - x;
    const del = (polna, y0, y1, x0 = x, x1 = x + w) => y1 > y0 && o.tekocina(polna, "h-debelina", barva, o.izrez(x0, y0, x1 - x0, y1 - y0, kam));
    del("h-polna", y, dno);
    if (grafit) del("h-c-polna", Math.max(y, mc.y + 1), mc.y + mc.h, Math.max(x, mc.x + 0.5), Math.min(x + w, mc.x + mc.w - 0.5));
  };
  // pas z gladino, premaknjen na pravo višino
  const menisk = (sloj, debelina, barva, yS, y, x, w) => o.tekocina(sloj, debelina, barva, s("g", { transform: `translate(0 ${(y - yS).toFixed(2)})` }, o.izrez(x, y - pas, w, pas + 0.5, g)));
  const yC = [0, 1].map((i) => (st.pipa[i] || st.V[i] < NAJMANJ ? null : gladinaCevi(K, st.V[i])));
  const yR = Math.max(K.gladinaRez, gladinaRezervoarja(K, A, st.V[0] + st.V[1], st.aparat));
  if (st.poln) {
    stolpec(1, yR, st.barvaS);
    menisk("h-polna", "h-debelina", st.barvaS, K.gladinaRez, yR, K.xS - (A.rez_ro + 0.5) * mm, (2 * A.rez_ro + 1) * mm);
    [0, 1].forEach((i) => {
      stolpec(i * 2, yC[i] ?? K.pipa, st.barva[i]);
      if (yC[i] == null) return;
      menisk("h-menisk", "h-menisk-debelina", st.barva[i], K.menisk, yC[i], X[i] - (A.ro + 0.5) * mm, (2 * A.ro + 1) * mm);
      if (st.cl[i] > 0.05) s("rect", { x: X[i] - A.ri * mm, y: K.nic - 2 * mm, width: 2 * A.ri * mm, height: Math.max(0, yC[i] - K.nic + 2 * mm), fill: klor(st.cl[i]), style: "mix-blend-mode:multiply" }, g);
    });
  }
  o.slika("h-skala", g);
  X.forEach((x, i) => {
    const l = i === 0;
    const tece = st.pipa[i] || st.efekt?.i === i; // med preskusom plin izteka skozi odprto pipo
    o.slika(tece ? "h-pipi-odprti" : "h-pipi-zaprti", o.izrez(l ? 0 : K.xS, 0, l ? K.xS : 200, 200, g));
    for (let v = 0; v <= 50; v += 10) napis(x + (l ? -1 : 1) * (A.ro * mm + 3), gladinaCevi(K, v), String(v), l ? "end" : "start", undefined, "font-size:11px;fill:#1f2933");
  });
  // ---- mehurčki v ceveh (roj se dviga s ~8 cm/s; v risbi povečani, da se vidijo) in v srednji cevi, ko je krak poln
  const sir = grafit ? 6 : 10, vrhEl = K.elektroda - (grafit ? 9 : 5) * mm;
  [0, 1].forEach((i) => {
    const n = st.poln ? steviloMehurckov(st.i[i], false) : 0, kat = i === st.katoda, vrh = (yC[i] ?? K.pipa + 6) + 2;
    if (n && vrhEl > vrh + 2) mehurcki(P.g, { x: X[i], w: sir * mm, y0: vrhEl, y1: vrh, n, r: kat ? [0.35, 0.7] : [0.5, 1], v: 8 * MM_CM * mm, key: i });
    if (n && st.polna[i]) mehurcki(P.g, { x: K.xS, w: 3, y0: K.spoj, y1: yR + 2, n: Math.ceil(n / 2), r: [0.9, 1.6], v: 14 * MM_CM * mm, key: 3 + i });
  });
  // ---- električni krog: gumb ampermetra, vodniki, zasloni, gumba in lučki napajalnika
  o.slika(`am-${st.am.obmocje}`, g);
  for (const v of vodnikiElektrolize(st.katoda, st.am.obmocje)) o.slika(v, g);
  const T = Object.fromEntries(besedila(st));
  zaslon(g, K.psuZasloni[0], meta.zasloni.psu, "U", T.U, "", "rgb(255,96,72)");
  zaslon(g, K.psuZasloni[1], meta.zasloni.psu, "I", T.I, "", "rgb(84,232,130)");
  zaslon(g, K.amLcd, meta.zasloni.am, "am", T.am, st.am.enota, "rgb(24,28,24)");
  [[K.psuGumbi[0], st.U0 / 12], [K.psuGumbi[1], st.Ilim]].forEach(([[x, y], f]) => {
    const a = ((-135 + 270 * f) * Math.PI) / 180;
    s("line", { x1: x + 2.5 * Math.sin(a), y1: y - 2.5 * Math.cos(a), x2: x + 7.5 * Math.sin(a), y2: y - 7.5 * Math.cos(a), stroke: "#eef1f4", "stroke-width": 1.5, "stroke-linecap": "round" }, g);
  });
  if (st.vklop) lucka(o, g, K.psuLucke[st.cc ? 1 : 0], st.cc ? "rgb(255,90,60)" : "rgb(80,235,120)");
  if (st.efekt) preskus(o, g, st.efekt, X[st.efekt.i], K, mm, napis);
  // ---- povečavi: meniskov s skalo in elektrod
  [0, 1].forEach((i) => {
    lupa(o, meta, st, i, st.poln && yC[i] != null);
    elektroda(o, meta, st, i, P, mehurcki);
  });
  // ---- napisi
  const ime = (i) => (i === st.katoda ? ["katoda", "(−)"] : ["anoda", "(+)"]);
  [[X[0] - 13, "end"], [X[1] + 11, "start"]].forEach(([x, sidro], i) => ime(i).forEach((b, j) => napis(x, 325 + j * 14, b, sidro)));
  napis(OKNA_ELEKTROLIZA.lupa0[0] + 52, 170, "leva cev, 8×");
  napis(OKNA_ELEKTROLIZA.lupa1[0] + 52, 170, "desna cev, 8×");
  [0, 1].forEach((i) => napis(OKNA_ELEKTROLIZA[`el${i}`][0] + 52, 288, `${ime(i).join(" ")}, 4×`));
  if (st.am.varovalka) napis(X[1] + 58, K.amVrh[1] - 8, "varovalka!", "start", "lab-warn lab-ek-halo", "font-size:13px");
  else napis(X[1] + 58, K.amVrh[1] - 8, "ampermeter", "start");
  // vtičnice zakrijejo vtiči, zato so napisane nad njimi (kot pri galvanskem členu)
  const vt = st.am.obmocje === "10" ? "10A" : "mA", yVt = K.amVticnice.COM[1] - 12, malo = BELO.replace("12px", "10.5px");
  napis(K.amVticnice[vt][0] + 2, yVt, vt.replace("10A", "10 A"), "end", "lab-ek-miza", malo);
  napis(K.amVticnice.COM[0] - 1, yVt, "COM", "start", "lab-ek-miza", malo);
  napis(K.psu[0] + 10, K.psuZasloni[0][0][1] - 19, "napajalnik 0–12 V");
  const d = K.merilo50[1] - K.merilo50[0];
  s("path", { d: `M8,452 V456 H${8 + d} V452`, class: "lab-scale", style: "stroke:#1f2933" }, o.g);
  napis(8 + d + 5, 452, "5 cm", "start");
  if (st.hitrost > 1) napis(392, 312, `čas teče ×${st.hitrost}`, "end", "lab-warn lab-ek-halo", "font-size:13px");
}

const klor = (x) => `rgb(${[238 - 20 * x, 242 - 8 * x, 200 - 50 * x].map(Math.round).join(" ")} / ${(0.22 + 0.4 * Math.min(1, x)).toFixed(2)})`; // rumeno zelen plin

// Menisk s skalo, 34 enot na mL: menisk miruje na sredini okna, razdelki po 0,1 mL se premikajo.
function lupa(o, meta, st, i, plin) {
  const L = meta.sidra.lupa, w = o.okno(`lupa${i}`), k = meta.merila.lupa * meta.aparat.mm_ml, v = plin ? st.skala[i] : 0;
  if (!st.poln) o.slika("lupa-prazna", w);
  else o.tekocina(plin ? "lupa" : "lupa-polna", plin ? "lupa-debelina" : "lupa-polna-debelina", st.barva[i], w);
  if (plin && st.cl[i] > 0.05) s("rect", { x: L.levoZnotraj, y: 0, width: L.desnoZnotraj - L.levoZnotraj, height: L.vidna - 10, fill: klor(st.cl[i]), style: "mix-blend-mode:multiply" }, w);
  const r = L.desno - 5, W = L.desno - L.levo;
  for (let n = Math.max(0, Math.ceil((v - 2.3) * 10)); n <= Math.min(500, Math.floor((v + 2.3) * 10)); n++) {
    const y = L.vidna + (n / 10 - v) * k, cel = n % 10 === 0;
    s("line", { x1: r - (cel ? 0.5 : n % 5 === 0 ? 0.25 : 0.15) * W, y1: y, x2: r, y2: y, stroke: "rgb(22,24,30)", "stroke-width": cel ? 1.5 : 1.1 }, w);
    if (cel && y > 9 && y < 141) label(w, L.levo + 3, y, String(n / 10), "lab-ek-miza lab-ek-halo", "start").setAttribute("style", "font-size:15px"); // ob levi steni, da ne pokrije meniska
  }
  w.okvir();
}

// Elektroda od blizu (4×): v levi cevi zrcaljena, ker je spojna cev na drugi strani. Vodikovi mehurčki so drobnejši in jih je več.
function elektroda(o, meta, st, i, P, mehurcki) {
  const E = meta.sidra.el, w = o.okno(`el${i}`), [x0, y0, W, H] = o.okna[`el${i}`], g = s("g", i ? {} : { transform: `translate(${2 * E.elektroda[0]} 0) scale(-1 1)` }, w);
  const grafit = st.elektrode === "grafit", ime = `el-${grafit ? "c" : "pt"}`, k = meta.merila.el;
  if (st.poln) o.tekocina(ime, "el-debelina", st.barva[i], g);
  else o.slika(`${ime}-suha`, g);
  const n = st.poln ? steviloMehurckov(st.i[i], true) : 0;
  if (n) mehurcki(okvirPlasti(P, x0, y0, W, H), { x: x0 + E.elektroda[0], w: (grafit ? 6 : 10) * k, y0: y0 + E.elektroda[1] - (grafit ? 7 : 3) * k, y1: y0 - 6, n, r: i === st.katoda ? [0.6, 1.4] : [1.1, 2.4], v: 8 * MM_CM * k, key: 5 + i });
  w.okvir();
}

// Preskus plina: trska (tleča ali goreča) ali vlažen lakmusov papir pri ustju cevi nad pipo.
function preskus(o, g, e, x, K, mm, napis) {
  const l = e.i === 0 ? -1 : 1, y = K.konica - 5, t = e.t;
  if (e.k === "lakmus") {
    // pinceta drži papirček od zgoraj
    for (const d of [-1, 1]) s("path", { d: `M${x + d * 0.7},${y - 13} L${x + d * 1.6 + 9 * l},${y - 40} L${x + 15 * l},${y - 58}`, fill: "none", stroke: d < 0 ? "#6d767e" : "#a9b2ba", "stroke-width": 1.5, "stroke-linejoin": "round", "stroke-linecap": "round" }, g);
    s("rect", { x: x - 3, y: y - 16, width: 6, height: 17, rx: 0.6, fill: e.plin === "Cl2" ? (t < 0.8 ? "#d9707a" : "#f1ebe2") : "#5c7fb8", stroke: "rgb(40 50 60 / 0.4)", "stroke-width": 0.5 }, g);
    return;
  }
  const id = o.id("l"), gr = s("linearGradient", { id, x1: 0, y1: 0, x2: 0, y2: 1 }, o.defs);
  [[0, "#d9b27c"], [1, "#a97c46"]].forEach(([q, c]) => s("stop", { offset: q, "stop-color": c }, gr));
  s("path", { d: `M${x + l},${y - 1.3} L${x + 38 * l},${y - 19.5} L${x + 38.8 * l},${y - 16.6} L${x + l},${y + 1.3} Z`, fill: `url(#${id})` }, g);
  s("path", { d: `M${x + l},${y - 1.3} L${x + 8 * l},${y - 5} L${x + 8 * l},${y - 2} L${x + l},${y + 1.3} Z`, fill: "#2a2320" }, g);
  const gori = e.k === "goreca" || e.plin === "O2", moc = e.plin === "O2" ? 1.35 : e.plin === "Cl2" ? 0.6 : 1;
  if (e.k === "goreca" && e.plin === "H2" && t < 0.45) { // vodik ob plamenu poči: kratek bled plamen
    const fid = o.id("p");
    s("feGaussianBlur", { stdDeviation: 1.6 }, s("filter", { id: fid, x: -0.6, y: -0.6, width: 2.2, height: 2.2 }, o.defs));
    s("ellipse", { cx: x, cy: y, rx: 7 + 14 * t, ry: 6 + 9 * t, fill: "rgb(190,212,255)", opacity: (0.85 * (1 - t / 0.45)).toFixed(2), filter: `url(#${fid})`, style: "mix-blend-mode:screen" }, g);
  }
  plamenTrske(o, g, { trska: [x + l, y] }, mm * moc, mm * moc, gori ? { t } : { t, out: true, faza: 0.5 + t });
  if (e.k === "goreca" && e.plin === "H2") napis(x + 10 * l, y - 27, "pok!", l < 0 ? "end" : "start", "lab-warn lab-ek-halo", "font-size:13px;font-weight:800");
}

function lucka(o, g, [x, y], barva) {
  const fid = o.id("s");
  s("feGaussianBlur", { stdDeviation: 1.5 }, s("filter", { id: fid, x: -1.5, y: -1.5, width: 4, height: 4 }, o.defs));
  s("circle", { cx: x, cy: y, r: 3.2, fill: barva, opacity: 0.6, filter: `url(#${fid})`, style: "mix-blend-mode:screen" }, g);
  s("circle", { cx: x, cy: y, r: 1.6, fill: barva }, g);
}

// Besedilo v ravnini zaslona (afina preslikava vogalov: levo zgoraj, desno zgoraj, levo spodaj; w × h v mm).
function zaslon(g, [lz, dz, ls], [w, h], ime, text, enota, barva) {
  const a = { transform: `matrix(${(dz[0] - lz[0]) / w} ${(dz[1] - lz[1]) / w} ${(ls[0] - lz[0]) / h} ${(ls[1] - lz[1]) / h} ${lz[0]} ${lz[1]})`, "text-anchor": "end", fill: barva, "font-family": "ui-monospace, Menlo, Consolas, monospace", "font-weight": 700, class: "lab-el-zaslon" };
  const sir = w - 6 - (enota ? 5 * enota.length : 0), e = s("text", { ...a, "data-zaslon": ime }, g);
  e._nastavi = (b) => {
    const t = String(b ?? "").replace(".", ",").replace("-", "−"), fs = h * velikostStevilk(t, sir, h, 0.78);
    if (e.textContent === t && t) return;
    e.textContent = t;
    for (const [k, v] of [["x", sir + 2.5], ["y", (h / 2 + fs * 0.36).toFixed(2)], ["font-size", fs.toFixed(2)]]) e.setAttribute(k, v);
  };
  e._nastavi(text);
  if (enota) s("text", { ...a, x: w - 1.5, y: h - 3.5, "font-size": 7 }, g, enota);
}
