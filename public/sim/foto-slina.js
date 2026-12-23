// Fotografski prikaz poskusa lab-slina (amilaza iz sline razgrajuje škrob): sloji iz scripts/lab-foto/prizor_slina.py,
// krmilnik in gradniki v foto.js (docs/laboratorij.md »Fotografski prikaz«). Iz modela (lab-model-indikatorji.js) so:
// motnost škrobovice v vsaki epruveti (preostali škrob S), gladina (5 mL, po dodani slini 6 mL), barva vsake kapljice
// na ploščici in čas štoparice. V izrisu so kapljice brezbarvne in zaslon prazen.
import { s, label } from "./kit.js";
import { eksponent, velikostStevilk } from "./foto.js";
import { EPRUVETE, JOD_STOPNJE } from "./lab-model-indikatorji.js";

export const OKNA_SLINA = { slina: [0, 0, 400, 238] };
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
  const D = meta.sidra.slina, g = o.okno("slina");
  o.slika("slina", g);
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
  const { razmikX, razmikY } = meta.ploscica, kx = meta.merila.slina;
  const pw = razmikX * kx, ph = razmikY * kx * Math.sin((meta.merila.visinaKamere.slina * Math.PI) / 180);
  const skupine = new Map();
  D.vdolbine.forEach((v, i) => {
    const b = barvaKapljice(st.kapljice, i), k = b.join();
    skupine.has(k) ? skupine.get(k).v.push(v) : skupine.set(k, { b, v: [v] });
  });
  for (const { b, v } of skupine.values()) {
    const id = o.id("k"), fid = o.id("b"), c = s("clipPath", { id }, o.defs);
    v.forEach(([x, y]) => s("rect", { x: x - pw / 2, y: y - ph / 2, width: pw, height: ph }, c));
    const f = s("filter", { id: fid, x: 0, y: 0, width: 1, height: 1, "color-interpolation-filters": "sRGB" }, o.defs);
    const ct = s("feComponentTransfer", {}, f);
    ["R", "G", "B"].forEach((K, i) => s(`feFunc${K}`, { type: "gamma", amplitude: 1, exponent: eksponent(b[i]).toFixed(4), offset: 0 }, ct));
    o.slika("slina-kaplje-debelina", g, { "clip-path": `url(#${id})`, filter: `url(#${fid})`, style: "mix-blend-mode:multiply" });
  }
  o.slika("slina-kaplje-odsev", g, { style: "mix-blend-mode:screen" }); // odsevi luči na gladini kapljic
  // ---- zaslon štoparice (afina preslikava vogalov; enota = 1 mm na zaslonu)
  const [lz, dz, ls] = D.lcd, [w, h] = meta.zaslon;
  const mx = `matrix(${(dz[0] - lz[0]) / w} ${(dz[1] - lz[1]) / w} ${(ls[0] - lz[0]) / h} ${(ls[1] - lz[1]) / h} ${lz[0]} ${lz[1]})`;
  const z = s("text", { transform: mx, x: w / 2, y: h * 0.84, "font-size": h * velikostStevilk("40:00", w - 5, h, 0.95), "text-anchor": "middle", fill: "rgb(24,28,24)", "font-family": "ui-monospace, Menlo, Consolas, monospace", "font-weight": 700, class: "lab-foto-sl-lcd" }, g, zapisCasa(st.t));
  z.dataset.stanje = kljuc(st);
  // ---- napisi: pod vsako čašo, ob vsaki vdolbini (na porcelanu tik pod njo)
  EPRUVETE.forEach((e, i) => {
    label(o.g, D.kopeli[i][0], D.pult + 11, st.napisi[i], "lbl small");
    label(o.g, D.vdolbine[i][0], D.vdolbine[i][1] + 14.5, st.napisi[i], "tick small");
  });
  const d = D.merilo20[1] - D.merilo20[0];
  s("path", { d: `M${392 - d},${226} V230 H392 V226`, class: "lab-scale" }, o.g);
  label(o.g, 388 - d, 230, "2 cm", "tick small", "end");
}
