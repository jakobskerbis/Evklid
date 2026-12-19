// Folio. Izvirne študije na robu lista. V SVG gredo le podatki iz geometrije spodaj.
// En obrat traja 48 risb. Šolski poskusi uporabljajo svoje ure in svoje modele.
const tau = 2 * Math.PI;
const n = (v) => +v.toFixed(2);
const pts = (x, y) => n(x) + " " + n(y);
const ink = "#482f21", red = "#9c4025", wax = "#f6e2b9", gold = "#d5954c", teal = "#668579";
const path = (d, fill = "none", w = 1.4, stroke = ink) =>
  `<path d="${d}" fill="${fill}" stroke="${stroke}" stroke-width="${w}"/>`;
const dot = (x, y, r, fill = wax, w = 1.4) =>
  `<circle cx="${n(x)}" cy="${n(y)}" r="${r}" fill="${fill}" stroke="${ink}" stroke-width="${w}"/>`;
const group = (tr, body) => `<g transform="${tr}">${body}</g>`;
const soft = (body, opacity = .5) => `<g opacity="${opacity}">${body}</g>`;
const seq = (k, fn) => Array.from({ length: k }, (_, i) => fn(i)).join("");
const rule = soft(path("M9 96H233M119 6l1 177M16 95l9-3m-9 3 8 3m202-3-7-3m7 3-7 3M43 165l152 1M63 171l121 1M24 152l-5 8 6-2 2-6 2 7 3-4m174-120 6-8 1 5 6-6", "none", .85, red));
const base = soft(path("M32 172q91-3 171 0m-130 4 91 1m-118 2 58 2m25-2 60-1M90 184h58", "none", 1.1));
const brace = (sign, body) => group(`translate(120 0) scale(${sign} 1)`, body);

// Vijačna ploskev iz platna: dvig in polmer sta odvisna od kota po jadru.
// Vrh in vznožje se vrtita okrog iste osi. Oddaljene krpe rišemo najprej.
function vijak(f) {
  const phase = tau * f;
  const point = (t, a) => {
    const theta = phase + 1.56 * tau * t - .8;
    const r = 3 + a * (25 + 66 * t);
    return [120 + r * Math.cos(theta), 18 + t * 90 + r * .27 * Math.sin(theta), r * Math.sin(theta)];
  };
  const at = (t, a) => { const [x, y] = point(t, a); return pts(x, y); };
  const boat = base + path("M65 148Q120 129 175 148v11Q122 182 65 159Z", gold, 2) +
    path("M65 148Q116 168 175 148Q120 126 65 148Z", wax) +
    path("M66 155q58 23 108-1M72 152v9m8-6v8m9-6v9m9-8v10m9-9v9m10-9v10m9-10v9m10-11v10m9-11v9m9-12v10m9-13v10", "none", 1) +
    path("M87 149l30-37v-5l-36 42zm67 1-32-37v-6l39 42z", "#bd7843") +
    path("M116 149l2-133 4-1 2 134q-3 4-8 0Z", gold, 1.8) + dot(120, 14, 3.2, red);
  const patches = Array.from({ length: 28 }, (_, i) => {
    const t = i / 28, end = (i + 1) / 28, mid = (t + end) / 2;
    const c = point(mid, 1)[2], shade = c < 0;
    const edge = `M${at(t, 1)} Q${at(mid, 1.014)} ${at(end, 1)}`;
    const form = edge + `L${at(end, 0)} L${at(t, 0)}Z`;
    const weave = seq(shade ? 4 : 2, (k) => {
      const r = .95 - k * .083;
      return `M${at(t, r)}L${at(end, r - .065)}`;
    });
    const rib = `M${at(t, 0)}L${at(t, 1)}`;
    const body = path(form, shade ? "#d9b786" : "#f9e8c1", .55, shade ? "#d9b786" : "#f9e8c1") +
      soft(path(weave, "none", .8), .65) + path(edge, "none", 1.9) +
      path(rib, "none", i % 4 === 0 ? 1.45 : .45, i % 4 === 0 ? ink : "#927158") +
      (i === 27 ? path(`M${at(1, 0)}L${at(1, 1)}`, "none", 2) : "");
    return { z: c, body };
  }).sort((a, b) => a.z - b.z);
  const half = (front) => patches.filter((p) => (p.z >= 0) === front).map((p) => p.body).join("");
  const rope = [0, .34, .68, 1].map((t) => "M120 15L" + at(t, 1)).join("");
  return rule + soft(path("M35 21v103m4-99h-8m8 98h-8M48 51l108-22M195 46v62m-5-57h9m-9 53h9", "none", .9)) +
    half(false) + boat + soft(path(rope, "none", 1), .76) + half(true) +
    path("M56 126q-32-3-31-15t16-13m-11 0 11 0-5 8m144 22q20-2 28-14", "none", 1.7, red);
}

// Študija razmerij odrasle osebe v tuniki. Sled lege rok in nog je v bledem črnilu.
// Vrtišča so v ramenih in kolkih, zato se dolžine udov med fazami ne spreminjajo.
function mera(f) {
  const q = (1 - Math.cos(tau * f)) / 2;
  const arm = path("M12 46q7-3 16 0l17 3 13-1 15 2 4-2 4 1 6 1-2 2-7 1-5 2-16 1-12-1-18 2-14 3Z", "#edcea2", 1.6) +
    path("M14 45l16 1-2 12-15 3Z", teal) + path("M24 47l-3 11m6-10-2 9m9-3 12-2m4 0 15 1m12-2h6", "none", .85);
  const leg = path("M2 91h14l1 28-4 18q3 10-1 23l7 6q0 3-15 2l1-9-3-23 2-13Z", "#dfc090", 1.65) +
    path("M4 132l9 1 1 8-3 18H6l-3-18Z", teal) +
    path("M4 157l8-1 1 5 7 5v2H4Z", "#975234") +
    path("M8 135l-3 9m6-8-5 14m6-10-5 13m0-31 6 1m-2-9-1 6", "none", .85);
  const limbs = (p) => [-1, 1].map((sign) => brace(sign,
    group(`rotate(${n(-22 * p)} 15 52)`, arm) + group(`rotate(${n(-29 * p)} 9 97)`, leg))).join("");
  return rule + base + soft(dot(120, 92, 83, "none", 1.5) + dot(120, 92.4, 81.6, "none", .55) +
    path("M35 21l170-1v148l-169 1ZM34 21l170 147M36 168 205 20M120 8v171M21 52h198M31 130h176", "none", 1, red) +
    path(seq(16, i => `M${34 + i * 11} 20v5M36 ${21 + 9 * i}h4`), "none", .9)) +
    soft(limbs(0) + limbs(1), .36) + limbs(q) +
    path("M114 38v5l-11 3 3 24-1 12-6 25 19 3 3-7 3 7 18-3-7-24-2-12 5-24-12-4-1-7Z", wax, 1.8) +
    path("M109 46l10 12 12-13m-23 7 8 10m12-7-5 9m-15 9 16-2m8-6-4 7m-24 30 6-17m-3 19 8-18m17 18-4-15m8 14-4-14", "none", 1) +
    path("M105 75l29 1 1 6-31-1Z", red) + dot(121, 78, 3, gold, 1) +
    path("M111 28q-1-12 10-10 12 1 8 14l-2 6-6 5-6-3-3-6Z", "#edcea2") +
    path("M111 37q-6-4-3-12 0-8 7-8 3-6 12 0 7 4 5 11 3 8-4 11l-1-13-6-4q-3 5-8 5Z", "#945b36") +
    path("M115 30h2m6 0h2m-5 1-1 4h2m-3 3h4M113 20l-3 6m6-7-3 5m15-3 2 4", "none", 1);
}

function kemija(f) {
  const q = tau * f;
  return rule + base + soft(path("M45 35h66M58 25v141M168 50v125m-29-39h64M20 121l167-61", "none", 1)) +
    path("M59 44v43C48 101 10 151 42 165Q72 172 103 165C133 151 99 108 83 87V44Z", "#faeccd", 2.4) +
    path(`M42 121q18 ${n(Math.cos(q) * 5)} 33 0t27 0q25 40-6 41H47q-28-3-5-41Z`, teal) +
    path("M56 44q13-4 30 0l-1 5H56Zm-5 54-12 21m28-60v30m21 19 9 10", "none", 2.5) +
    path("M84 64l75 29 11 21 5-2-9-26-82-32Z", wax, 2) +
    path("M111 59l42 19-7 19-43-18Z", gold) +
    path("M110 73l11-8m-6 16 13-11m-6 14 12-11m-6 14 11-11m-4 15 10-12M43 142v9l8 6m-2-7 4 2m5 5 11 1", "none", 1.2) +
    path("M144 131l6 34h44l5-34m-60-1q18 5 63 0", "none", 2.4) +
    path("M149 150q9-4 19 0t27 0l-3 13h-40Z", "#c56b3f") +
    seq(7, i => { const t = (f * 2 + i * .29) % 1;
      return dot(72 + 22 * Math.sin(q + i * 2), 155 - 30 * t, 1 + i % 3, wax, 1); }) +
    dot(172, 117 + ((f * 4) % 1) ** 2 * 29, 3, gold);
}

function sestilo(f) {
  const a = tau * f, cx = 114, cy = 104, r = 64;
  const x = cx + r * Math.cos(a), y = cy + r * Math.sin(a);
  // Togi kraki se zavrtijo okrog igle. Razdalji med sklepom in konicama sta ves čas enaki.
  const hx = cx + 32 * Math.cos(a) + 48 * Math.sin(a), hy = cy + 32 * Math.sin(a) - 48 * Math.cos(a);
  const leg = (px, py, col) => group(`translate(${pts(hx, hy)}) rotate(${n(Math.atan2(hx - px, py - hy) * 180 / Math.PI)})`,
    path(`M-4 0L-2 48 0 ${n(Math.hypot(hx - px, hy - py))} 4 47 4 0Z`, col, 1.65) + path("M-1 6v32m-2 5h6", "none", 1));
  return rule + base + soft(dot(cx, cy, r, "none", 1) + dot(cx, cy, r - 2, "none", .65) +
    path("M50 40h128v128H50ZM50 40l128 128M50 168l128-128M114 28v152M38 104h154", "none", .95, red)) +
    path(`M178 104A64 64 0 ${Number(f > .5)} 1 ${pts(x, y)}`, "none", 2.4, red) +
    path(`M${cx} ${cy}L${pts(x, y)}`, "none", .85) + leg(cx, cy, gold) + leg(x, y, teal) +
    dot(hx, hy, 8, "#e5ba72", 2) + dot(hx, hy, 3, ink) + dot(cx, cy, 2.2, red) +
    path("M185 128l22-8 1 6 7-10m-15 13 16-5m-29 12h26", "none", 1.3, red);
}

const risarji = { vijak, mera, kemija, sestilo };
export function motiv(key) {
  const k = String(key).toUpperCase();
  if (/^(KEM|CHEM)/.test(k)) return "kemija";
  if (/^(BIO|NAR|ANAT)/.test(k)) return "mera";
  if (/^(FIZ|PHY|TEH)/.test(k)) return "vijak";
  return "sestilo";
}
export function studija(ime, frame = 0) {
  const f = Number.isFinite(frame) ? ((Math.floor(frame) % 48 + 48) % 48) / 48 : 0;
  const paint = Object.hasOwn(risarji, ime) ? risarji[ime] : sestilo;
  return `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 240 192" fill="none" stroke-linecap="round" stroke-linejoin="round" focusable="false" aria-hidden="true">${paint(f)}</svg>`;
}

// En kratek gib kot pri risbi na dveh filmskih sličicah. Skritega pogleda ne animiramo.
export function ozivi(slot, key) {
  if (!slot?.isConnected || slot.firstChild) return;
  const ime = motiv(key);
  slot.innerHTML = studija(ime);
  const mir = matchMedia("(prefers-reduced-motion: reduce)");
  const kontrast = matchMedia("(forced-colors: active)");
  const poceni = () => document.documentElement.classList.contains("lite") || kontrast.matches;
  if (mir.matches || poceni() || !slot.getClientRects().length) return;
  const start = performance.now();
  let prev = 0;
  function tick() {
    if (!slot.isConnected || mir.matches || document.hidden || poceni() || !slot.getClientRects().length) return;
    const rect = slot.getBoundingClientRect();
    if (rect.bottom < 0 || rect.top > window.innerHeight) return;
    const f = Math.floor((performance.now() - start) * .012);
    if (f !== prev) slot.innerHTML = studija(ime, Math.min(f, 48));
    prev = f;
    if (f < 48) setTimeout(tick, 84);
  }
  setTimeout(tick, 84);
}
