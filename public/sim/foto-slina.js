// Fotografski prikaz poskusa lab-slina (amilaza iz sline razgrajuje škrob): sloji iz scripts/lab-foto/prizor_slina.py,
// krmilnik in gradniki v foto.js (docs/laboratorij.md »Fotografski prikaz«). Iz modela (lab-model-indikatorji.js) so:
// motnost škrobovice v vsaki epruveti (preostali škrob S), gladina (5 mL, po dodani slini 6 mL), barva vsake kapljice
// na ploščici in čas štoparice. V izrisu so kapljice brezbarvne in zaslon prazen.
import { s, label } from "./kit.js";
import { eksponent, velikostStevilk } from "./foto.js";
import { EPRUVETE, JOD_STOPNJE } from "./lab-model-indikatorji.js";

// Zgoraj epruvete v kopelih, spodaj povečana ploščica: vsaka vdolbina je točno pod svojo epruveto, zato napis med
// oknoma velja za oboje. Fotografija je višja od risbe (400 × 238), zato motor v tem prikazu zamenja viewBox.
export const OKNA_SLINA = { slina: [0, 0, 400, 182], ploscica: [0, 187, 400, 88] };
export const VISINA_SLINA = OKNA_SLINA.ploscica[1] + OKNA_SLINA.ploscica[3] + 38; // pod ploščico sta dve vrstici razlage
// Velikost napisov v enotah risbe: na telefonu (390 px) je slika široka ~300 px, torej 15 enot ≈ 11 px.
export const PISAVA_SLINA = 15;
export const zapisCasa = (t) => `${Math.floor(t / 60)}:${String(Math.floor(t % 60)).padStart(2, "0")}`;

// Delež prelivanja med izrisi z 0, 1 in 5 % škroba: neprosojnost motne plasti je 1 − e^(−kS), k = sipanje 1 % škrobovice
// [1/mm] · notranji premer epruvete. Vrne { a1, a5 }: prosojnost sloja 1 % čez 0 % in sloja 5 % čez 1 %.
export function deleziSkroba(S, { mu, premer }) {
  const e = (x) => Math.exp(-mu * premer * x);
  if (S <= 1) return { a1: (1 - e(Math.max(0, S))) / (1 - e(1)), a5: 0 };
  return { a1: 1, a5: Math.min(1, (e(1) - e(S)) / (e(1) - e(5))) };
}
// Barva kapljice v vdolbini i: zadnja meritev iz modela; pred prvo je v vdolbinah samo jodovica (kot v risbi).
export const barvaKapljice = (kapljice, i) => kapljice?.[i]?.rgb || JOD_STOPNJE[3][2];

// Ključ stanja: motor med tekom štoparice riše 5-krat na sekundo; slike se zamenjajo le, ko se na njih kaj spremeni.
const kljuc = (st) => JSON.stringify([st.slina, st.skrob, st.S?.map((v) => Math.round(v * 50)), st.kapljice?.map((k) => k.rgb)]);
// Samo čas na zaslonu, če je vse drugo na fotografiji že prav; false = treba je narisati na novo.
export function posodobiSlino(svg, st) {
  const z = svg.querySelector(".lab-foto-sl-lcd");
  if (!z || z.dataset.stanje !== kljuc(st)) return false;
  z.textContent = zapisCasa(st.t);
  return true;
}

// st: { slina (dodana), skrob (%), S: [preostali škrob v % za vsako epruveto] | null, kapljice: [{ rgb }] | null, t [s], napisi: [6] }
export function risiSlina(o, meta, st) {
  const D = meta.sidra.slina, K = meta.sidra.ploscica, g = o.okno("slina"), gp = o.okno("ploscica");
  o.slika("slina", g);
  o.slika("slina-ploscica", gp);
  // ---- epruvete: pred slino 5 mL škrobovice (1 % je v osnovni sliki), po njej 6 mL z motnostjo iz modela
  if (!st.slina) {
    if (st.skrob > 1) o.slika("slina-5-5", o.mehko("slina-5-5", g), { opacity: deleziSkroba(st.skrob, meta.skrob).a5 });
  } else {
    const k = o.mehko("slina-6-0", g), m = meta.sloji["slina-6-0"];
    o.slika("slina-6-0", k);
    const meje = D.kopeli.map(([x], i) => (i ? (x + D.kopeli[i - 1][0]) / 2 : m.x)).concat(m.x + m.w);
    st.S.forEach((S, i) => {
      const { a1, a5 } = deleziSkroba(S, meta.skrob), id = o.id("e");
      if (a1 < 0.004) return;
      s("rect", { x: meje[i], y: m.y, width: meje[i + 1] - meje[i], height: m.h }, s("clipPath", { id }, o.defs));
      const clip = { "clip-path": `url(#${id})` };
      if (a5 < 1) o.slika("slina-6-1", k, { ...clip, opacity: a1.toFixed(3) });
      if (a5 > 0) o.slika("slina-6-5", k, { ...clip, opacity: a5.toFixed(3) });
    });
  }
  // ---- kapljice: barva iz modela je barva plasti v sredini vdolbine (Lref), proti robu je plast tanjša in svetlejša
  const pw = meta.ploscica.razmikX * meta.merila.ploscica, od = meta.sloji["slina-kaplje-debelina"];
  const skupine = new Map();
  K.vdolbine.forEach((v, i) => {
    const b = barvaKapljice(st.kapljice, i), k = b.join();
    skupine.has(k) ? skupine.get(k).v.push(v) : skupine.set(k, { b, v: [v] });
  });
  for (const { b, v } of skupine.values()) {
    const id = o.id("k"), fid = o.id("b"), c = s("clipPath", { id }, o.defs);
    v.forEach(([x]) => s("rect", { x: x - pw / 2, y: od.y, width: pw, height: od.h }, c));
    const f = s("filter", { id: fid, x: 0, y: 0, width: 1, height: 1, "color-interpolation-filters": "sRGB" }, o.defs);
    const ct = s("feComponentTransfer", {}, f);
    ["R", "G", "B"].forEach((K, i) => s(`feFunc${K}`, { type: "gamma", amplitude: 1, exponent: eksponent(b[i]).toFixed(4), offset: 0 }, ct));
    o.slika("slina-kaplje-debelina", gp, { "clip-path": `url(#${id})`, filter: `url(#${fid})`, style: "mix-blend-mode:multiply" });
  }
  o.slika("slina-kaplje-odsev", gp, { style: "mix-blend-mode:screen" }); // odsevi luči na gladini kapljic
  // ---- zaslon štoparice (afina preslikava vogalov; enota = 1 mm na zaslonu)
  const [lz, dz, ls] = D.lcd, [w, h] = meta.zaslon;
  const mx = `matrix(${(dz[0] - lz[0]) / w} ${(dz[1] - lz[1]) / w} ${(ls[0] - lz[0]) / h} ${(ls[1] - lz[1]) / h} ${lz[0]} ${lz[1]})`;
  const z = s("text", { transform: mx, x: w / 2, y: h * 0.84, "font-size": h * velikostStevilk("40:00", w - 5, h, 0.95), "text-anchor": "middle", fill: "rgb(24,28,24)", "font-family": "ui-monospace, Menlo, Consolas, monospace", "font-weight": 700, class: "lab-foto-sl-lcd" }, g, zapisCasa(st.t));
  z.dataset.stanje = kljuc(st);
  // ---- napisi: med čašo in vdolbino pod njo (en napis za oboje); merili, ker sta okni različno povečani
  const pis = { style: `font-size:${PISAVA_SLINA}px` };
  EPRUVETE.forEach((e, i) => napis(o.g, D.kopeli[i][0], D.pult + 17, st.napisi[i], "lbl", "middle", pis));
  const merilo = (x, y, [a, b], besedilo) => {
    s("path", { d: `M${x - (b - a) / 2},${y - 3} v3 h${b - a} v-3`, class: "lab-scale", style: "fill:none;stroke:#1f2933" }, o.g);
    napis(o.g, x, y - 9, besedilo, "lbl", "middle", { style: `font-size:${PISAVA_SLINA - 1}px;font-weight:500` });
  };
  const pod = OKNA_SLINA.ploscica[1] + OKNA_SLINA.ploscica[3];
  napis(o.g, 200, pod + 14, "ploščica z jodovico: zadnje kapljice", "tick", "middle", { style: `font-size:${PISAVA_SLINA}px` });
  napis(o.g, 200, pod + 31, "kuh. = prekuhana slina, brez = brez sline (obe 37 °C)", "tick", "middle", { style: `font-size:${PISAVA_SLINA}px` });
  merilo(366, 25, D.merilo20, "2 cm");
  merilo(343, OKNA_SLINA.ploscica[1] + 84, K.merilo10, "1 cm");
}
const napis = (g, x, y, besedilo, cls, sidro, extra) => {
  const e = label(g, x, y, besedilo, cls, sidro);
  for (const [k, v] of Object.entries(extra)) e.setAttribute(k, v);
  return e;
};
