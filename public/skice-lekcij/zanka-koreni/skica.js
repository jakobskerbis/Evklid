// Interaktivna skica lekcije o linearnih enačbah višjega reda: zanka z dvema ali tremi RC-členi (RC = 1 ms).
// (λ + 1)ⁿ = −K. Začetek y(0) = 1, drugi odmiki 0, zato je y = e⁻ᵗ · povprečje e^(μt) po vseh n korenih μⁿ = −K.
const { cbrt, cos, exp, sqrt, PI } = Math;
const KONEC = 10; // ms
const YM = 2;
const S = sqrt(3) / 2;

/** Ničle pri n členih: realni in imaginarni del para, realna ničla (samo pri treh). */
const nicle = (n, K) => {
  if (n === 2) return { re: -1, im: sqrt(K) };
  const k = cbrt(K);
  return { re: k === 2 ? 0 : -1 + k / 2, im: S * k, r: -1 - k };
};
const odziv = (n, { re, im, r }, t) => (n === 2 ? exp(re * t) * cos(im * t) : (exp(r * t) + 2 * exp(re * t) * cos(im * t)) / 3);

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const kriz = (x, y, k) => `<path class="${k}" d="M${r1(x - 6)} ${r1(y - 6)}l12 12m0 -12l-12 12"/>`;

const stanje = (n, K, f) => {
  if (n === 2) return `Par se pomika samo navpično, realni del ostane −1. Pri K = ${K} odmik zato zamira enako hitro kot pri vsakem drugem K, le niha drugače hitro.`;
  if (K < 8) return `Par je levo od navpične osi: vsak nihaj je le ${st(f, 2)} prejšnjega, zato odmik zamre.`;
  if (K === 8) return "Par je natanko na navpični osi: nihaji ostajajo enako veliki, vezje trajno niha s približno 276 Hz.";
  return `Par je desno od navpične osi: vsak nihaj je ${st(f, 2)}-kratnik prejšnjega. Nihanje narašča.`;
};

export const SKICE = {};

SKICE.ojacenje = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const drs = el.querySelector("input");
  const gumbi = [...el.querySelectorAll("[data-n]")];
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let n = 3;

  const ravnina = (z, w) => {
    const u = w < 340 ? 23 : 26;
    const x0 = r1(w * 0.6);
    const y0 = 24 + 5.4 * u;
    const X = (v) => r1(x0 + v * u);
    const Y = (v) => r1(y0 - v * u);
    const zg = Y(5.4);
    const sp = Y(-5.4);
    let s = `<rect class="levo" x="8" y="${zg}" width="${r1(x0 - 8)}" height="${r1(sp - zg)}"/>`;
    for (const v of [-4, -2, 2, 4]) s += `<path class="mr" d="M8 ${Y(v)}H${w - 8}"/>`;
    for (const v of [-4, -2, 2]) s += `<path class="mr" d="M${X(v)} ${zg}V${sp}"/>`;
    s += `<path class="os" d="M8 ${y0}H${w - 8}M${x0} ${zg}V${sp}"/>`;
    s += T(12, zg + 16, "levo: zamira", "mu") + T(w - 10, zg + 16, "desno: narašča", "de mu ob");
    const meja = nicle(n, 27);
    for (const p of [1, -1]) s += `<path class="pot" d="M${X(-1)} ${y0}L${X(meja.re)} ${Y(p * meja.im)}"/>`;
    if (n === 3) {
      s += `<path class="pot" d="M${X(-1)} ${y0}H${X(-4)}"/>`;
      for (const p of [1, -1]) s += `<circle class="prag" cx="${x0}" cy="${Y(p * sqrt(3))}" r="5"/>` + T(x0 + 14, Y(p * sqrt(3)) + (p > 0 ? 16 : -7), "K = 8", "k ob");
    }
    for (const v of [-4, -2, 2]) s += T(X(v), y0 + 17, st(v, 0), "sr mu ob");
    for (const v of [-4, -2, 2, 4]) s += T(x0 - 7, Y(v) + 4.5, `${st(v, 0)}i`, "de mu ob");
    for (const p of [1, -1]) s += kriz(X(z.re), Y(p * z.im), "par");
    if (n === 3) s += kriz(X(z.r), y0, "rea");
    return { s: s + T(8, 14, "Ničle v kompleksni ravnini", "k"), h: sp + 8 };
  };

  const graf = (z, w, h) => {
    const X = (t) => r1(34 + (t / KONEC) * (w - 50));
    const Y = (y) => r1(24 + ((YM - y) / (2 * YM)) * (h - 24 - 32));
    el.querySelector('[data-g="okno"]').setAttribute("d", `M${X(0)} ${Y(YM)}H${X(KONEC)}V${Y(-YM)}H${X(0)}Z`);
    let s = "";
    for (const v of [-2, -1, 1, 2]) s += `<path class="mr" d="M${X(0)} ${Y(v)}H${X(KONEC)}"/>`;
    for (const v of [-2, -1, 0, 1, 2]) s += T(X(0) - 8, Y(v) + 4.5, st(v, 0), "de mu");
    s += `<path class="os" d="M${X(0)} ${Y(0)}H${X(KONEC)}M${X(0)} ${Y(-YM)}V${Y(YM)}"/>`;
    const pot = (f) => {
      let d = "";
      // Vrednosti omejimo malo zunaj okna, da pot nima velikanskih števil.
      for (let i = 0; i <= 250; i++) d += `${i ? "L" : "M"}${X(i / 25)} ${Y(Math.max(-9, Math.min(9, f(i / 25))))}`;
      return d;
    };
    const A = n === 2 ? 1 : 2 / 3;
    s += `<g clip-path="url(#okno)">`;
    for (const p of [1, -1]) s += `<path class="ovo" d="${pot((t) => p * A * exp(z.re * t))}"/>`;
    s += `<path class="odz" d="${pot((t) => odziv(n, z, t))}"/></g>`;
    for (const t of [0, 2, 4, 6, 8, 10]) s += T(X(t), Y(-YM) + 17, t, "sr mu");
    return s + T(X(KONEC), Y(-YM) + 31, "čas (ms)", "de mu") + T(8, 14, "Odmik napetosti na izhodu", "k");
  };

  const slika = () => {
    const K = +drs.value;
    const z = nicle(n, K);
    const T0 = (2 * PI) / z.im;
    const f = exp(z.re * T0);
    const W = svg.clientWidth;
    if (W) {
      const ob = W >= 600; // na širokem zaslonu ravnina in odziv drug ob drugem
      const w = ob ? r1(W * 0.46) : W;
      const p = ravnina(z, w);
      const H = ob ? p.h : p.h + 12 + 210;
      svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
      svg.setAttribute("height", H);
      el.querySelector('[data-g="slika"]').innerHTML = `${p.s}<g transform="translate(${ob ? w + 8 : 0} ${ob ? 0 : p.h + 12})">${graf(z, ob ? W - w - 8 : W, ob ? H : 210)}</g>`;
    }
    const par = `${st(z.re, 2)} ± ${st(z.im, 2)}i`;
    m("K", K);
    m("par", par);
    m("rea", n === 3 ? st(z.r, 2) : "je ni");
    m("per", `${st(T0, 2)} ms`);
    m("fak", st(f, f < 0.1 ? 3 : 2));
    const s = stanje(n, K, f);
    el.querySelector(".stanje").textContent = s;
    drs.setAttribute("aria-valuetext", `K = ${K}, par ničel ${par}`);
    svg.setAttribute("aria-label", `${n === 2 ? "Dva člena" : "Trije členi"}, ojačenje ${K}. Par ničel ${par}${n === 3 ? `, realna ničla ${st(z.r, 2)}` : ""}. ${s}`);
  };
  drs.addEventListener("input", slika);
  for (const g of gumbi)
    g.addEventListener("click", () => {
      n = +g.dataset.n;
      for (const h of gumbi) h.setAttribute("aria-pressed", String(h === g));
      slika();
    });

  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
