// Interaktivna skica lekcije o sevanju: Planckov spekter in klasična (Rayleigh-Jeansova) napoved pri isti temperaturi.
// Učenec spreminja temperaturo in valovno dolžino, pri kateri primerja krivulji. Enote: λ v μm, j_λ v kW/(m² μm).
const { expm1 } = Math;
const C1 = 3.7418e5; // 2πhc²
const C2 = 14388; // hc/k v μm K
const KW = 2898; // μm K
const SIGMA = 5.67e-11; // kW/(m² K⁴)
const T0 = 500;
const LMAX = 20;
const JMAX = 14;
const foton = (l, t) => C2 / (l * t); // hc/λ v enotah kT
export const planck = (l, t) => C1 / (l ** 5 * expm1(foton(l, t)));
const klasicno = (l, t) => (C1 * t) / (C2 * l ** 4);

const st = (v, d = 0) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d });
// Razmerje sega od 1,4 do deset milijard: velika števila gredo v besedo.
const velik = (r) => (r < 9.95 ? st(r, 1) : r < 1000 ? st(r) : r < 1e6 ? `${st(+(r / 1e3).toPrecision(2), r < 9950 ? 1 : 0)} tisoč` : r < 1e9 ? `${st(+(r / 1e6).toPrecision(2), r < 9.95e6 ? 1 : 0)} mio.` : `${st(+(r / 1e9).toPrecision(2), r < 9.95e9 ? 1 : 0)} mrd.`);
const n = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${n(x)}" y="${n(y)}" class="${k}">${s}</text>`;

/** Primerjava ploščine pod vso krivuljo (σT⁴) s 500 K; na sliki je osenčen le pas do 20 μm. */
export const primerjavaPloscin = (t) => {
  const k = (t / T0) ** 4;
  return t === T0 ? "Izhodišče je 500 K." : `Ploščina pod vso krivuljo je ${st(k, k < 9.95 ? 1 : 0)}-krat tolikšna kot pri 500 K.`;
};

export const SKICE = {};

SKICE.spekter = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const dT = el.querySelector('[data-v="T"]');
  const dL = el.querySelector('[data-v="l"]');
  const o = (k, v) => (el.querySelector(`[data-o="${k}"]`).textContent = v);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let W = 0;
  let sledi = false; // po gumbu »λ v vrh« ostane λ v vrhu tudi, ko se spremeni temperatura

  const slika = () => {
    if (!W) return;
    const t = +dT.value;
    const vrh = KW / t;
    if (sledi) dL.value = vrh;
    const l = sledi ? vrh : +dL.value;
    const x0 = 30;
    const x1 = W - 12;
    const yd = 226;
    const X = (v) => x0 + (v / LMAX) * (x1 - x0);
    const Y = (j) => yd - (j / JMAX) * (yd - 30);
    const crta = (f, od) => {
      let d = "";
      for (let i = 0; i <= 260; i++) {
        const v = od * (LMAX / od) ** (i / 260);
        d += `${i ? "L" : "M"}${n(X(v))} ${n(Y(f(v)))}`;
      }
      return d;
    };
    let a = "";
    for (const j of [0, 5, 10]) a += `<path class="mr" d="M${x0} ${n(Y(j))}H${x1}"/>` + T(x0 - 6, Y(j) + 4.5, j, "de mu");
    for (const v of [0, 5, 10, 15, 20]) a += T(X(v), yd + 17, v, "sr mu");
    a += T(4, 14, "j<tspan dy='3' font-size='10'>λ</tspan><tspan dy='-3'> v kW/(m² μm)</tspan>", "mu") + T(x1, yd + 36, "valovna dolžina λ (μm)", "de mu");
    const p = crta((v) => planck(v, t), 0.5);
    a += `<path class="plosc" d="${p}L${n(X(LMAX))} ${yd}L${n(X(0.5))} ${yd}Z"/>`;
    // Klasična krivulja vstopi na sliko tam, kjer pade pod zgornji rob grafa.
    const vstop = ((C1 * t) / (C2 * JMAX)) ** 0.25;
    a += `<path class="prej" d="${crta((v) => planck(v, T0), 0.5)}"/>`;
    a += `<path class="klas" d="${crta((v) => klasicno(v, t), vstop)}"/><path class="planck" d="${p}"/>`;
    a += `<path class="klas-t" d="M${n(X(vstop) - 5)} 37l4 -8l6 7"/>`;
    a += T(X(vstop) + 12, 40, "klasično: v neskončnost", "t-k");
    a += `<path class="os" d="M${x0} 30V${yd}H${x1}"/>`;
    // Opazovana λ: navpičnica s točkama na obeh krivuljah.
    const jp = planck(l, t);
    const jk = klasicno(l, t);
    a += `<path class="sonda" d="M${n(X(l))} ${jk > JMAX ? 30 : n(Y(jk))}V${yd}"/>`;
    if (jk <= JMAX) a += `<rect class="k-t" x="${n(X(l) - 5)}" y="${n(Y(jk) - 5)}" width="10" height="10"/>`;
    a += `<circle class="p-t" cx="${n(X(l))}" cy="${n(Y(jp))}" r="6"/>`;
    a += `<path class="vrh" d="M${n(X(vrh))} ${n(Y(planck(vrh, t)) - 8)}l-5 -8h10z"/>`;
    svg.innerHTML = a;
    svg.setAttribute("aria-label", `Spekter črnega telesa pri ${t} K z vrhom pri ${st(vrh, 1)} μm in klasična napoved, ki proti kratkim valovom raste čez rob slike. Pri ${st(l, 1)} μm je klasična vrednost ${velik(jk / jp)}-krat Planckova.`);

    const x = foton(l, t);
    const r = jk / jp;
    o("T", `${t} K`);
    o("l", `${st(l, 1)} μm`);
    dT.setAttribute("aria-valuetext", `${t} kelvinov`);
    dL.setAttribute("aria-valuetext", `${st(l, 1)} mikrometra`);
    m("vrh", `${st(vrh, 1)} μm`);
    m("j", `${st(SIGMA * t ** 4, 1)} kW/m²`);
    m("x", `${st(x, x < 9.95 ? 2 : 1)} kT`);
    m("r", velik(r));
    el.querySelector('[data-g="vrh"]').setAttribute("aria-pressed", sledi);
    const drugi =
      x < 1
        ? "Foton pri λ stane manj kot kT: krivulji sta blizu."
        : sledi
          ? "V vrhu foton stane skoraj 5 kT, klasična napoved je 29-krat prevelika."
          : x < 3
            ? "Foton pri λ stane nekaj kT: klasična napoved je že občutno prevelika."
            : "Foton pri λ je predrag, zato nastane redko. Klasična napoved tega ne ve.";
    el.querySelector(".stanje").textContent = `${primerjavaPloscin(t)} ${drugi}`;
  };

  dT.addEventListener("input", slika);
  dL.addEventListener("input", () => {
    sledi = false;
    slika();
  });
  el.querySelector('[data-g="vrh"]').addEventListener("click", () => {
    sledi = !sledi;
    slika();
  });
  new ResizeObserver(() => {
    const w = svg.parentNode.clientWidth;
    if (!w || w === W) return;
    W = w;
    svg.setAttribute("viewBox", `0 0 ${W} 270`);
    slika();
  }).observe(svg.parentNode);
};
