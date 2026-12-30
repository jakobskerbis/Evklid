// Mehurčki na fotografskem prikazu (foto-hitrost.js, foto-kovine.js): obris kot na fotografiji in curki s koščkov.
// Ocena: mehurčki so v povečavi široki približno 0,3–1,5 mm, na glavni sliki zaradi vidnosti do 2 mm, in drobnih je največ. Nastajajo na istih mestih površine (jamice, robovi),
// zato se dvigajo v nizih. Hitrost, širino pasu in število da klicatelj (število iz modela: stopnja mehurčenja 0–4).
import { s } from "./kit.js";

// Zamik animacije iz ure: risba se nariše znova večkrat na sekundo, mehurčki pa tečejo gladko naprej.
export const faza = (T, d) => (-((performance.now() / 1000 + d) % T)).toFixed(2);

// Izrez plasti mehurčkov (pravokotnik okna povečave).
export function okvirPlasti(P, x, y, w, hh) {
  const id = `${P.g._uid}-o${x}`;
  P.g._sig.push(`o${x},${y},${w},${hh}`);
  s("rect", { x, y, width: w, height: hh, rx: 8 }, s("clipPath", { id }, P.g));
  const c = s("g", { "clip-path": `url(#${id})` }, P.g);
  c._sig = P.g._sig;
  c._uid = P.g._uid;
  return c;
}

// Prozorna sredina, temen rob (popolni odboj) in majhen odsev luči levo zgoraj.
// rob = kako temen je obris: 1 v povečavi; na glavni sliki je mehurček širok nekaj slikovnih pik, zato je obris šibkejši.
export function okvirMehurckov(P, rob, ...okno) {
  const c = okvirPlasti(P, ...okno), id = `${P.g._uid}f${okno[0]}`;
  c.setAttribute("class", "lab-foto-mehurcki");
  const gr = s("radialGradient", { id: `${id}-mehur`, cx: 0.5, cy: 0.5, r: 0.5, fx: 0.33, fy: 0.3 }, c);
  for (const [q, b, a] of [[0, 255, 0.98], [0.14, 255, 0.9], [0.26, 255, 0.16], [0.62, 240, 0.12], [0.8, 52, 0.45], [0.93, 34, 0.62], [1, 80, 0.25]]) s("stop", { offset: q, "stop-color": `rgb(${b},${b},${b})`, "stop-opacity": b < 100 ? a * rob : a }, gr);
  c._uid = id;
  return c;
}

const V_NIZU = 3; // mehurčkov v skupini: skupina je en premikajoč se element, zato gost curek ne upočasni telefona
// Nizi mehurčkov: n mehurčkov od y0 navzgor do y1 v pasu širine w okoli x. r = [najmanjši, največji] polmer, v = hitrost v
// enotah risbe na sekundo; visina: izvori so tudi do toliko pod y0 (površina traku);
// izvori: natančna mesta x (zrnca), sicer so mesta razporejena po pasu; razprseno: mehurčki nastajajo po vsej višini (prah v kislini), ne le na dnu.
export function mehurcki(c, { x, w, y0, y1, n, r, v, key = 0, visina = 0, razprseno = false, izvori = null }) {
  const d = y1 - y0;
  if (n <= 0 || d > -2) return;
  c._sig?.push([x, w, y0, y1, n, ...r, v, key, visina, +razprseno, ...(izvori || [])].map((q) => Math.round(q * 2)).join());
  const fill = `url(#${c._uid}-mehur)`, u = (i, k) => (((i + 1) * k + key * 0.137) % 1 + 1) % 1, f = (q) => q.toFixed(2);
  const skupin = Math.ceil(n / V_NIZU), mest = razprseno ? skupin : Math.min(izvori?.length || Infinity, Math.max(1, Math.round(skupin / 3)));
  const DVIG = 0.09, del = 1 - DVIG * (V_NIZU - 1); // naslednji v nizu začne višje, zato je pot krajša: nihče ne gre čez y1
  for (let i = 0; i < skupin; i++) {
    const m = i % mest, xm = izvori ? izvori[m] : x + (u(m, 0.6180339) - 0.5) * w, T = ((del * Math.abs(d)) / v) * (0.85 + 0.3 * u(i, 0.7548777));
    const dol = razprseno ? d * 0.6 * u(i, 0.5698403) ** 2 : visina * u(m, 0.5698403), pot = d - dol, F = u(i, 0.8191725);
    const g = s("g", { class: "lab-ek-bub", style: `--d:${f(del * pot)}px;--dx:${f((u(i, 0.29) - 0.5) * Math.min(4, 0.12 * w + 1))}px;--f:${f(F)};animation-duration:${f(T)}s;animation-delay:${faza(T, F * T)}s` }, c);
    for (let j = 0; j < V_NIZU && i * V_NIZU + j < n; j++) {
      // drobnih je največ (kvadrat naključnega števila); v nizu so nad prvim, nikoli pod izvorom
      const q = u(i * V_NIZU + j, 0.4142135), rr = r[0] + q * q * (r[1] - r[0]);
      s("circle", { cx: f(xm + (u(i * 7 + j, 0.7320508) - 0.5) * (razprseno ? 0.2 * w : (izvori ? 2 : 3) * r[1])), cy: f(y0 + dol + pot * DVIG * j), r: f(rr), fill }, g);
    }
  }
}
