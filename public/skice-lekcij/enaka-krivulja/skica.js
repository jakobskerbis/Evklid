// Interaktivna skica lekcije o dimenzijski analizi: tok po gladki cevi. Δp/L = λρv²/(2D) z Blasiusovo enačbo
// λ = 0,3164/Re^0,25. Levo ima vsak par tekočina–premer svojo črto, desno je krivulja λ(Re) ena sama.
const { log10, log2, round, min, max, PI } = Math;
const TEK = [
  { ime: "voda", rho: 1000, eta: 1e-3, vmax: 10 },
  { ime: "olje", rho: 870, eta: 0.01, vmax: 10 },
  { ime: "zrak", rho: 1.2, eta: 1.8e-5, vmax: 30 },
];
const CEVI = [25, 50, 100, 250];
// Uvodni tok lekcije: 30 L/min po cevi 25 mm. Drsnik šteje osemnajstine podvojitve Re, zato je k = 0 natanko ta tok.
const V0 = 5e-4 / ((PI * 0.025 ** 2) / 4);
const RE0 = (1000 * V0 * 0.025) / 1e-3;
const KMIN = -48;
const KMAX = 35;
const reK = (k) => RE0 * 2 ** (k / 18);
const lam = (re) => 0.3164 / re ** 0.25;
const hitrost = (t, d, re) => (re * t.eta) / (t.rho * d * 1e-3);
const padec = (t, d, v) => (lam((t.rho * v * d * 1e-3) / t.eta) * t.rho * v * v) / (2 * d * 1e-3);
const kNajv = (t, d) => min(KMAX, Math.floor(18 * log2((t.rho * t.vmax * d * 1e-3) / t.eta / RE0)));

/** Število na tri veljavna mesta z decimalno vejico. */
const st = (x) => {
  const red = Math.floor(log10(x) + 1e-9);
  const e = 10 ** max(0, red - 2);
  const d = max(0, 2 - red);
  return (d ? x : round(x / e) * e).toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace(/\./g, " ");
};
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

export const SKICE = {};

SKICE.cev = (root) => {
  const el = root.querySelector(".skica");
  const svgs = [...el.querySelectorAll(".oder svg")];
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let t = 0;
  let d = 25;
  let k = 0;
  let omejeno = "";
  const sled = new Map(); // zadnja točka vsakega že obiskanega toka

  const graf = (svg, { xa, xb, ya, yb, osX, osY, imeX }, telo) => {
    const W = svg.clientWidth;
    if (!W) return;
    const H = 240;
    const X = (x) => 46 + ((x - xa) / (xb - xa)) * (W - 46 - 14);
    const Y = (y) => H - 40 - ((y - ya) / (yb - ya)) * (H - 40 - 12);
    let a = "";
    for (const [y, s] of osY) a += `<path class="mr" d="M${X(xa)} ${r2(Y(y))}H${r2(X(xb))}"/>` + T(40, Y(y) + 4.5, s, "de mu");
    for (const [x, s] of osX) a += `<path class="mr" d="M${r2(X(x))} ${Y(ya)}V${Y(yb)}"/>` + T(X(x), Y(ya) + 17, s, "sr");
    a += telo(X, Y) + `<path class="os" d="M${X(xa)} ${Y(ya)}H${r2(X(xb))}"/>` + T(X(xb), H - 6, imeX, "de");
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = a;
  };

  const slika = () => {
    const tek = TEK[t];
    const re = reK(k);
    const v = hitrost(tek, d, re);
    const p = padec(tek, d, v);
    const zadeto = k === 0 && !(t === 0 && d === 25);
    const tocke = [...sled].filter(([kljuc]) => kljuc !== `${t}/${d}`).map(([, s]) => s);
    sled.set(`${t}/${d}`, { re, v, p });

    const crta = (X, Y, tk, dd, razred) => {
      const kraj = (kk) => {
        const vv = hitrost(tk, dd, reK(kk));
        return `${r2(X(log10(vv)))} ${r2(Y(log10(padec(tk, dd, vv))))}`;
      };
      return `<path class="${razred}" d="M${kraj(KMIN)}L${kraj(kNajv(tk, dd))}"/>`; // potenčna zveza je na logaritemskih oseh premica
    };
    graf(svgs[0], { xa: -2, xb: 2, ya: -3, yb: 5, osX: [[-2, "0,01"], [-1, "0,1"], [0, "1"], [1, "10"], [2, "100"]], osY: [[-2, "0,01"], [0, "1"], [2, "100"], [4, "10⁴"]], imeX: "hitrost v (m/s)" }, (X, Y) => {
      let a = "";
      for (const tk of TEK) for (const dd of CEVI) a += crta(X, Y, tk, dd, "vse");
      a += crta(X, Y, tek, d, "kr");
      for (const s of tocke) a += `<circle class="sled" cx="${r2(X(log10(s.v)))}" cy="${r2(Y(log10(s.p)))}" r="5"/>`;
      return a + `<circle class="toc" cx="${r2(X(log10(v)))}" cy="${r2(Y(log10(p)))}" r="8"/>` + T(X(-1.9), Y(4.45), `${tek.ime}, ${d} mm`, "k ob");
    });
    graf(svgs[1], { xa: 3.55, xb: 5.1, ya: 0, yb: 0.05, osX: [[log10(5000), "5000"], [4, "10 000"], [log10(25000), "25 000"], [5, "10⁵"]], osY: [[0, "0"], [0.01, "0,01"], [0.02, "0,02"], [0.03, "0,03"], [0.04, "0,04"], [0.05, "0,05"]], imeX: "Reynoldsovo število Re" }, (X, Y) => {
      let pot = "";
      for (let i = 0; i <= 80; i++) {
        const x = log10(reK(KMIN)) + ((log10(reK(KMAX)) - log10(reK(KMIN))) * i) / 80;
        pot += `${i ? "L" : "M"}${r2(X(x))} ${r2(Y(lam(10 ** x)))}`;
      }
      let a = `<path class="kr" d="${pot}"/>`;
      for (const s of tocke) a += `<circle class="sled" cx="${r2(X(log10(s.re)))}" cy="${r2(Y(lam(s.re)))}" r="5"/>`;
      const cx = r2(X(log10(RE0)));
      const cy = r2(Y(lam(RE0)));
      a += `<circle class="toc" cx="${r2(X(log10(re)))}" cy="${r2(Y(lam(re)))}" r="8"/><circle class="cilj" cx="${cx}" cy="${cy}" r="13"/>`;
      return a + T(cx, cy + 34, "voda, 25 mm, 1,02 m/s", "sr ob");
    });

    const hv = `${st(v)} m/s`;
    svgs[0].setAttribute("aria-label", `Padec tlaka v odvisnosti od hitrosti, dvanajst črt. Izbrano: ${tek.ime}, ${d} mm, ${hv}, ${st(p)} Pa/m.`);
    svgs[1].setAttribute("aria-label", `Ena krivulja koeficienta trenja. Točka je pri Re ${st(re)}, λ = ${st(lam(re))}.`);
    drs.max = kNajv(tek, d);
    drs.value = k;
    drs.setAttribute("aria-valuetext", `${hv}, Re ${st(re)}`);
    m("v", hv);
    m("tok", `${tek.ime}, ${d} mm`);
    m("p", `${st(p)} Pa/m`);
    m("re", st(re));
    m("l", st(lam(re)));
    el.querySelectorAll("[data-t]").forEach((b) => b.setAttribute("aria-pressed", +b.dataset.t === t));
    el.querySelectorAll("[data-d]").forEach((b) => b.setAttribute("aria-pressed", +b.dataset.d === d));
    const p0 = padec(TEK[0], 25, V0);
    el.querySelector(".stanje").textContent = zadeto
      ? `Zadeto: Re in λ sta enaka kot na začetku. Padec tlaka na meter je ${p < p0 ? `${st(p0 / p)}-krat manjši` : `${st(p / p0)}-krat večji`}.`
      : omejeno || (k === 0 ? "Izhodišče: voda v cevi 25 mm. Točka stoji v krogcu." : `Re je ${k > 0 ? "večji" : "manjši"} kot v krogcu, zato je λ ${k > 0 ? "manjši" : "večji"}. Hitrost ${k > 0 ? "zmanjšaj" : "povečaj"}.`);
  };

  /** Ob menjavi tekočine ali cevi hitrost ostane, če enačba tam še velja; sicer gre na najbližjo mejo. */
  const menjava = (novT, novD) => {
    const v = hitrost(TEK[t], d, reK(k));
    t = novT;
    d = novD;
    const zelen = round(18 * log2((TEK[t].rho * v * d * 1e-3) / TEK[t].eta / RE0));
    k = max(KMIN, min(kNajv(TEK[t], d), zelen));
    omejeno = k === zelen ? "" : `Pri prejšnji hitrosti bi bil Re ${k < zelen ? "prevelik" : "premajhen"} za Blasiusovo enačbo, zato se je hitrost ${k < zelen ? "zmanjšala" : "povečala"}. Zdaj poišči krogec.`;
    slika();
  };
  el.querySelectorAll("[data-t]").forEach((b) => b.addEventListener("click", () => menjava(+b.dataset.t, d)));
  el.querySelectorAll("[data-d]").forEach((b) => b.addEventListener("click", () => menjava(t, +b.dataset.d)));
  drs.addEventListener("input", () => {
    k = +drs.value;
    omejeno = "";
    slika();
  });

  let sir = 0;
  new ResizeObserver(() => {
    const w = svgs[0].clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
