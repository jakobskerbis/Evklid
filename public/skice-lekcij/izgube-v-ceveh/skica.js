// Interaktivna skica lekcije o tlačnih izgubah: uganka z začetka lekcije (100 m jeklene cevi, voda, 5 L/s). Učenec
// izbere, ali ob širjenju cevi ostane enak pretok ali enaka hitrost. Izguba: Darcy-Weisbach s f po Swamee-Jainu.
const { PI, log10 } = Math;
const L = 100;
const RO = 998;
const MU = 0.001;
const EPS = 0.05e-3;
const G = 9.81;
const Q0 = 0.005;
const D0 = 0.05;

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const tri = (v) => st(v, v < 10 ? 2 : v < 100 ? 1 : 0);

const hitrost = (Q, D) => (4 * Q) / (PI * D * D);
const V0 = hitrost(Q0, D0);
const tok = (nacin, D) => {
  const v = nacin === "q" ? hitrost(Q0, D) : V0;
  const Q = (PI * D * D * v) / 4;
  const Re = (RO * v * D) / MU;
  const f = 0.25 / log10(EPS / D / 3.7 + 5.74 / Re ** 0.9) ** 2;
  const dp = (f * L * RO * v * v) / (2 * D);
  return { v, Q, f, dp, h: dp / (RO * G), P: Q * dp };
};
const ZAC = tok("q", D0);

export const SKICE = {};

SKICE.premer = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const drs = el.querySelector("input");
  const gumbi = [...el.querySelectorAll("[data-n]")];
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let nacin = "q";

  const slika = () => {
    const mm = +drs.value;
    const D = mm / 1000;
    const t = tok(nacin, D);
    const W = svg.clientWidth;
    if (W) {
      const H = 290;
      const Y0 = 206; // zgornji rob cevi = gladina ob iztoku
      const X = (x) => 46 + (x / L) * (W - 46 - 30);
      const Y = (h) => Y0 - (h / 16) * 170;
      const deb = 0.44 * mm; // 50 mm → 22 px, 100 mm → 44 px
      let a = "";
      for (const h of [0, 4, 8, 12, 16]) a += `<path class="mr" d="M${X(0) - 8} ${r2(Y(h))}H${r2(X(L) + 8)}"/>` + T(X(0) - 13, Y(h) + 4.5, h, "de mu");
      a += T(8, 16, "tlak nad iztokom (m vode)", "mu");
      a += `<rect class="voda" x="${X(0) - 8}" y="${Y0}" width="${r2(X(L) - X(0) + 16)}" height="${deb}"/>`;
      for (const x of [0, 25, 50, 75, 100]) {
        const y = Y(t.h * (1 - x / L));
        a += `<rect class="voda" x="${r2(X(x) - 5)}" y="${r2(y)}" width="10" height="${r2(Y0 - y + 1)}"/>`;
        a += `<path class="stek" d="M${r2(X(x) - 5)} ${Y0}V${Y(16)}M${r2(X(x) + 5)} ${Y0}V${Y(16)}"/>`;
      }
      let zg = `M${X(0) - 8} ${Y0}`;
      for (const x of [0, 25, 50, 75, 100]) zg += `H${r2(X(x) - 5)}M${r2(X(x) + 5)} ${Y0}`;
      a += `<path class="stena" d="${zg}H${r2(X(L) + 8)}M${X(0) - 8} ${Y0 + deb}H${r2(X(L) + 8)}"/>`;
      a += `<path class="prej" d="M${X(0)} ${r2(Y(ZAC.h))}L${r2(X(L))} ${Y0}"/>`;
      a += `<path class="crta" d="M${X(0)} ${r2(Y(t.h))}L${r2(X(L))} ${Y0}"/>`;
      a += T(X(0) + 12, Y(t.h) - 7, `${tri(t.h)} m`, "k ob");
      const dol = t.v * 26;
      const ym = Y0 + deb / 2;
      for (const x of [12.5, 62.5]) {
        const x0 = X(x) - dol / 2;
        a += `<path class="pus" d="M${r2(x0)} ${r2(ym)}h${r2(dol)}m-6 -5l6 5l-6 5"/>`;
      }
      a += T(X(0) - 8, H - 12, "črpalka", "mu") + T(X(L) + 8, H - 12, "iztok, 100 m", "mu de");
      svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
      svg.setAttribute("height", H);
      svg.innerHTML = a;
    }
    const kaj = nacin === "q" ? "isti pretok" : "ista hitrost";
    svg.setAttribute("aria-label", `Cev s premerom ${mm} mm, ${kaj}: tlak vzdolž 100 m enakomerno pada s ${tri(t.h)} m vode na 0. Hitrost je ${st(t.v, 2)} m/s.`);
    drs.setAttribute("aria-valuetext", `${mm} mm`);
    m("d", `${mm} mm`);
    m("q", `${st(t.Q * 1000, 1)} L/s`);
    m("v", `${st(t.v, 2)} m/s`);
    m("p", `${tri(t.dp / 1000)} kPa`);
    m("w", `${tri(t.P)} W`);
    const krat = (v) => st(v, v < 9.95 ? 2 : 1);
    el.querySelector(".stanje").textContent =
      mm === 50
        ? "Začetna cev, 50 mm. Zdaj jo razširi."
        : `Izguba je ${krat(ZAC.dp / t.dp)}-krat manjša kot pri 50\u00a0mm. L/D prispeva faktor ${krat(D / D0)}, v² faktor ${krat((V0 / t.v) ** 2)} in f faktor ${krat(ZAC.f / t.f)}.`;
  };
  drs.addEventListener("input", slika);
  for (const g of gumbi)
    g.addEventListener("click", () => {
      nacin = g.dataset.n;
      for (const x of gumbi) x.setAttribute("aria-pressed", String(x === g));
      slika();
    });

  slika();
  let sir = svg.clientWidth;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
