// Interaktivna skica lekcije o energijskih bilancah: kilogram nasičene pare odriva paro v cevi pred seboj.
// Delo je sila p·A krat dolžina V̂/A, torej p·V̂. Para: parne tabele (nasičena); voda: 20 °C.
const { abs, min, max, round } = Math;
const A = 0.01; // presek cevi v m²
const VODA = { u: 83.9, v: 0.001 }; // kJ/kg, m³/kg
const PARA = { 2: { u: 2529.1, v: 0.8857 }, 5: { u: 2560.7, v: 0.3748 }, 10: { u: 2582.8, v: 0.1944 } };
const POT = 90; // m, konec osi
const SILA = 10; // kN

const racun = (bar) => {
  const { u, v } = PARA[bar];
  const p = bar * 100; // kPa
  const pv = p * v;
  const du = u - VODA.u;
  const neto = pv - p * VODA.v;
  return { F: p * A, l: v / A, pv, du, neto, dh: du + neto };
};

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;

export const SKICE = {};

SKICE.para = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const drs = el.querySelector("input");
  const gumbi = [...el.querySelectorAll("[data-bar]")];
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const H = 390;
  const B = 92; // meja sistema
  const D = 18;
  const YC = 68; // os cevi
  let bar = 5;
  const naMeter = (W) => (W - B - D) / POT;

  const narisi = (s) => {
    const W = svg.clientWidth;
    const { F, l, du, neto } = racun(bar);
    const k = naMeter(W);
    const xc = B + s * l * k;
    const xk = B + l * k;
    const Y = (f) => 254 - (f / SILA) * 100;
    // Generator, cev in kilogram pare, ki izteka.
    let a = `<rect class="skatla" x="6" y="38" width="${B - 6}" height="60" rx="6"/>` + T(12, 72.5, "generator");
    a += `<path class="tok" d="M22 6V28"/><path class="ost" d="M22 38l-4.5 -9h9z"/>` + T(30, 22, "voda") + `<path class="tok" d="M22 130V108"/><path class="ost" d="M22 98l-4.5 9h9z"/>` + T(30, 122, "toplota");
    a += `<rect class="para" x="${B}" y="48" width="${r1(xc - B)}" height="40"/><path class="cev" d="M${B} 48H${W - 4}M${B} 88H${W - 4}"/>`;
    a += `<path class="celo" d="M${r1(xk)} 48V88"/><path class="meja" d="M${B} 30V106"/>` + T(B + 6, 38, "meja sistema");
    if (W - 4 - xc > 118) a += T(W - 8, YC + 4.5, "para pred njo", "de mu");
    // Sila v odvisnosti od poti; ploščina je delo.
    for (const f of [0, 5, 10]) a += `<path class="mr" d="M${B} ${Y(f)}H${W - D}"/>` + T(B - 6, Y(f) + 4.5, f, "de mu");
    a += `<rect class="delo" x="${B}" y="${r1(Y(F))}" width="${r1(xc - B)}" height="${r1(Y(0) - Y(F))}"/><rect class="celo" x="${B}" y="${r1(Y(F))}" width="${r1(xk - B)}" height="${r1(Y(0) - Y(F))}"/>`;
    a += `<path class="zveza" d="M${r1(xc)} 88V${r1(Y(F))}"/>`;
    a += W - xk > 100 ? T(xk + 4, 104, "ves kilogram", "mu ob") : T(xk - 4, 104, "ves kilogram", "de mu ob");
    const zapis = `${st(F, 0)} kN · ${st(s * l, 1)} m`;
    const delo = `≈ ${st(s * F * l, 0)} kJ`;
    if (W - xk > 122) a += T(xk + 10, Y(F / 2) - 3, zapis, "ob") + T(xk + 10, Y(F / 2) + 15, delo, "k ob");
    else a += T(B + 8, Y(F) - 9, `${zapis} <tspan class="k">${delo}</tspan>`, "ob");
    for (let x = 0; x <= 80; x += 20) a += T(B + x * k, 271, x, "sr mu");
    a += T(W - 6, 288, "pot (m)", "de mu") + T(6, 176, "sila", "mu") + T(6, 192, "(kN)", "mu");
    // Kam gre toplota: notranja energija in delo; pod njo kolegov račun.
    const kE = (W - 12) / 2720;
    const xu = 6 + s * du * kE;
    a += T(6, 310, `Toplota za izteklo paro: <tspan class="k">${st(s * (du + neto), 0)} kJ</tspan>`);
    a += `<rect class="para" x="6" y="317" width="${r1(xu - 6)}" height="16"/><rect class="delo" x="${r1(xu)}" y="317" width="${r1(s * neto * kE)}" height="16"/><rect class="celo-stolpec" x="6" y="317" width="${r1((du + neto) * kE)}" height="16"/>`;
    a += T(6, 355, `Samo notranja energija: <tspan class="k">${st(s * du, 0)} kJ</tspan>`);
    a += `<rect class="para" x="6" y="362" width="${r1(xu - 6)}" height="16"/><rect class="celo-stolpec" x="6" y="362" width="${r1(du * kE)}" height="16"/>`;
    a += `<circle class="rocaj" cx="${r1(xc)}" cy="${YC}" r="13"/><path class="puscica" d="M${r1(xc - 3)} ${YC - 4}l-4 4 4 4M${r1(xc + 3)} ${YC - 4}l4 4-4 4"/>`;
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.setAttribute("aria-label", `Pri tlaku ${bar} bar je izteklo ${st(s, 2)} kg pare. Sila ${st(F, 0)} kN na poti ${st(s * l, 1)} m opravi ${st(s * F * l, 0)} kJ dela.`);
    svg.innerHTML = a;
  };

  const slika = () => {
    const s = +drs.value / 100;
    const q = racun(bar);
    m("s", `${st(s, 2)} kg`);
    m("pv", `${st(q.pv, 0)} kJ`);
    m("P", `${st(q.dh / 36, 1)} kW`);
    m("Pu", `${st(q.du / 36, 1)} kW`);
    m("raz", `${st(q.neto / 36, 1)} kW`);
    drs.setAttribute("aria-valuetext", `${st(s, 2)} kilograma, ${st(s * q.pv, 0)} kilojoulov dela`);
    for (const b of gumbi) b.setAttribute("aria-pressed", String(+b.dataset.bar === bar));
    el.querySelector(".stanje").textContent =
      s === 0
        ? "Kilogram je še v generatorju. Para dela še ni opravila."
        : s === 1
          ? `Ves kilogram je zunaj. Paro pred seboj je odrinil za ${st(q.l, 1)} m in ji oddal ${st(q.pv, 0)} kJ.`
          : "Para na izstopu odriva paro pred seboj. Delo raste z vsakim metrom poti.";
    if (svg.clientWidth) narisi(s);
  };
  const nastavi = (v) => {
    drs.value = min(100, max(0, round(v)));
    slika();
  };

  drs.addEventListener("input", slika);
  for (const b of gumbi)
    b.addEventListener("click", () => {
      bar = +b.dataset.bar;
      slika();
    });

  let vlece = null; // odmik prsta od čela pare, da to ob prijemu ne skoči
  const PRIJEM = 26;
  const polozaj = (e) => {
    const r = svg.getBoundingClientRect();
    const dolzina = racun(bar).l * naMeter(r.width);
    return { x: e.clientX - r.left, y: e.clientY - r.top, xc: B + (+drs.value / 100) * dolzina, dolzina };
  };
  const obRocaju = (q) => abs(q.x - q.xc) <= PRIJEM && abs(q.y - YC) <= PRIJEM;
  // Na ročaju prst vleče paro, drugod po sliki navpični poteg pomika stran (touch-action: pan-y).
  svg.addEventListener("touchstart", (e) => obRocaju(polozaj(e.touches[0])) && e.preventDefault(), { passive: false });
  svg.addEventListener("pointerdown", (e) => {
    const q = polozaj(e);
    if (!obRocaju(q)) return;
    vlece = q.x - q.xc;
    svg.setPointerCapture(e.pointerId);
  });
  svg.addEventListener("pointermove", (e) => {
    if (vlece === null) return;
    const q = polozaj(e);
    nastavi(((q.x - vlece - B) / q.dolzina) * 100);
  });
  for (const k of ["pointerup", "pointercancel"]) svg.addEventListener(k, () => (vlece = null));

  slika();
  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
