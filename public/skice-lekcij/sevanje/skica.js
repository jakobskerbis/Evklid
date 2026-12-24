// Interaktivna skica lekcije o sevanju: Planckov spekter črnega telesa od 300 do 6000 K v logaritemskih oseh. Vidni
// delež (0,4 do 0,7 μm) je izračunan z natančno vrsto za integral Planckovega zakona.
const { exp, log10, max, PI, round } = Math;
const SIGMA = 5.67e-8;
const KOZA = 306;
const C2 = 14388; // hc/k v μm K

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T_ = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const tri = (v) => st(v, v < 10 ? 2 : v < 100 ? 1 : 0);

/** Spektralna gostota toka v W/(m² μm), λ v μm. */
const planck = (l, T) => 3.7418e8 / (l ** 5 * (exp(C2 / (l * T)) - 1));
/** Delež toka pri valovnih dolžinah, krajših od l. */
const delezDo = (l, T) => {
  const x = C2 / (l * T);
  let s = 0;
  for (let n = 1; n <= 60; n++) s += exp(-n * x) * (x ** 3 / n + (3 * x * x) / n ** 2 + (6 * x) / n ** 3 + 6 / n ** 4);
  return (15 / PI ** 4) * s;
};
/** Razmerje na tri veljavna mesta, tisočice s presledkom. */
const razmerje = (v) => (v < 1000 ? tri(v) : st(+v.toPrecision(3), 0).replaceAll(".", "\u202f"));
const vat = (j) => (j < 1000 ? `${tri(j)} W/m²` : j < 1e6 ? `${tri(j / 1e3)} kW/m²` : `${tri(j / 1e6)} MW/m²`);

export const SKICE = {};

SKICE.vidno = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const drs = el.querySelector("input");
  const gumbi = [...el.querySelectorAll("[data-t]")];
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let T = KOZA;

  const slika = () => {
    const vrh = 2898 / T;
    const j = SIGMA * T ** 4;
    const delez = delezDo(0.7, T) - delezDo(0.4, T);
    const vrhS = st(vrh, vrh < 5 ? 2 : 1);
    const W = svg.clientWidth;
    if (W) {
      const H = 310;
      const [xa, xb, ya, yb] = [log10(0.2), log10(50), -1, 9.5];
      const X = (l) => 44 + ((log10(l) - xa) / (xb - xa)) * (W - 44 - 16);
      const Yl = (e) => H - 44 - ((max(e, ya) - ya) / (yb - ya)) * (H - 44 - 40);
      const Y = (v) => Yl(v > 0 ? log10(v) : -99);
      const pot = (t, od, do_) => {
        let d = "";
        for (let i = 0; i <= 240; i++) {
          const l = od * (do_ / od) ** (i / 240);
          const v = planck(l, t);
          if (v < 0.1) continue;
          d += `${d ? "L" : "M"}${r2(X(l))} ${r2(Y(v))}`;
        }
        return d;
      };
      let a = `<rect class="pas" x="${r2(X(0.4))}" y="${Yl(yb)}" width="${r2(X(0.7) - X(0.4))}" height="${r2(Yl(ya) - Yl(yb))}"/>`;
      for (const [e, s] of [[0, "1"], [2, "100"], [4, "10⁴"], [6, "10⁶"], [8, "10⁸"]]) a += `<path class="mr" d="M44 ${r2(Yl(e))}H${W - 16}"/>` + T_(39, Yl(e) + 4.5, s, "de mu");
      const del = pot(T, 0.4, 0.7);
      if (del) a += `<path class="del" d="${del}V${Yl(ya)}H${del.slice(1).split(" ")[0]}Z"/>`;
      a += `<path class="os" d="M44 ${Yl(ya)}H${W - 16}"/>`;
      for (const l of [0.2, 0.5, 1, 2, 5, 10, 20, 50]) a += `<path class="os" d="M${r2(X(l))} ${Yl(ya)}v5"/>` + T_(X(l), Yl(ya) + 19, st(l, l < 1 ? 1 : 0), "sr");
      a += T_(8, 14, "gostota toka, W/(m² μm)", "mu") + T_(X((0.4 * 0.7) ** 0.5), 34, "vidno", "sr") + T_(W - 16, H - 6, "valovna dolžina λ (μm)", "de mu");
      a += `<path class="prej" d="${pot(KOZA, 0.2, 50)}"/>`;
      if (T > 450) a += T_(X(14), Yl(-0.6), "koža", "sr");
      const y = Y(planck(vrh, T));
      a += `<path class="meja" d="M${r2(X(vrh))} ${r2(y)}V${Yl(ya)}"/><path class="kr" d="${pot(T, 0.2, 50)}"/><circle class="vrh" cx="${r2(X(vrh))}" cy="${r2(y)}" r="6"/>`;
      a += T_(X(vrh) + 8, y - 9, `vrh ${vrhS} μm`, "k ob");
      svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
      svg.setAttribute("height", H);
      svg.innerHTML = a;
    }
    const delS = delez < 1e-4 ? "pod 0,01 %" : `${st(delez * 100, delez < 0.01 ? 2 : 1)} %`;
    svg.setAttribute("aria-label", `Spekter črnega telesa pri ${T} K: vrh je pri ${vrhS} μm, vidni delež sevanja ${delS}.`);
    drs.value = round((100 * log10(T / 300)) / log10(20));
    drs.setAttribute("aria-valuetext", `${T} K`);
    for (const g of gumbi) g.setAttribute("aria-pressed", String(+g.dataset.t === T));
    m("t", `${st(T, 0)} K`);
    m("l", `${vrhS} μm`);
    m("j", vat(j));
    m("d", delS);
    m("w", j * delez < 0.01 ? "skoraj nič" : vat(j * delez));
    const r = T / KOZA;
    const primerjava = T === KOZA ? "" : ` Temperatura je ${tri(r)}-krat tolikšna kot pri koži, tok pa približno ${razmerje(r ** 4)}-krat tolikšen.`;
    el.querySelector(".stanje").textContent =
      (T < 800
        ? "Telo seva samo nevidno: v vidni pas ne pride skoraj nič."
        : T < 1300
          ? "Telo žari rdeče, čeprav je vrh daleč v infrardečem."
          : vrh > 0.7
            ? "Telo močno sveti, večina sevanja pa je še vedno infrardeča."
            : "Vrh je v vidnem pasu, vendar večina sevanja še vedno ni vidna.") + primerjava;
  };
  drs.addEventListener("input", () => {
    T = round((300 * 20 ** (drs.value / 100)) / 10) * 10;
    slika();
  });
  for (const g of gumbi)
    g.addEventListener("click", () => {
      T = +g.dataset.t;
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
