// Interaktivna skica lekcije o limitnih izrekih: povprečje n neodvisnih eksponentnih časov s pričakovano vrednostjo
// 2 ms (Primer 4). Vsota je porazdeljena Erlangovo, zato so gostota in verjetnosti natančne, ne simulirane.
const { exp, log, sqrt, PI, min, max } = Math;
const MU = 2;
const N = [1, 2, 3, 4, 5, 8, 10, 16, 25, 30, 50, 64, 100];
const EPS = 0.5;
const Z = 1.5;
const REP_NORMALNE = 0.0668; // 1 − Φ(1,5), vrednost iz lekcije

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

/** Gostota vsote n eksponentnih spremenljivk s pričakovano vrednostjo 1. */
const erlang = (n, x) => {
  if (x < 0) return 0;
  if (n === 1) return exp(-x);
  if (x === 0) return 0;
  let l = (n - 1) * log(x) - x;
  for (let i = 2; i < n; i++) l -= log(i);
  return exp(l);
};
/** P(vsota > x) za isto vsoto. */
export const rep = (n, x) => {
  if (x <= 0) return 1;
  let clen = exp(-x);
  let s = clen;
  for (let i = 1; i < n; i++) s += clen *= x / i;
  return s;
};
const gostotaPovprecja = (n, t) => (n / MU) * erlang(n, (n * t) / MU);
const gostotaZ = (n, z) => sqrt(n) * erlang(n, n + z * sqrt(n));
const normalna = (z) => exp((-z * z) / 2) / sqrt(2 * PI);

export const SKICE = {};

SKICE.oblika = (root) => {
  const el = root.querySelector(".skica");
  const svgs = [...el.querySelectorAll(".oder svg")];
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);

  const graf = (svg, { xa, xb, ymax, oznakeX, oznakeY, imeX }, telo) => {
    const W = svg.clientWidth;
    if (!W) return;
    const H = 196;
    const X = (x) => 38 + ((x - xa) / (xb - xa)) * (W - 38 - 14);
    const Y = (y) => H - 40 - (y / ymax) * (H - 40 - 26);
    let a = "";
    for (const y of oznakeY) a += `<path class="mr" d="M${X(xa)} ${r2(Y(y))}H${r2(X(xb))}"/>` + T(32, Y(y) + 4.5, st(y, y % 1 ? 1 : 0), "de mu");
    const pot = (f, od, do_) => {
      let d = "";
      for (let i = 0; i <= 300; i++) {
        const x = od + ((do_ - od) * i) / 300;
        d += `${i ? "L" : "M"}${r2(X(x))} ${r2(Y(f(x)))}`;
      }
      return d;
    };
    const pas = (f, od, do_) => `<path class="pas" d="${pot(f, od, do_)}L${r2(X(do_))} ${Y(0)}L${r2(X(od))} ${Y(0)}Z"/>`;
    a += telo({ X, Y, pot, pas });
    a += `<path class="os" d="M${X(xa)} ${Y(0)}H${r2(X(xb))}"/>`;
    for (const x of oznakeX) a += T(X(x), Y(0) + 17, st(x, 0), "sr");
    a += T(8, 14, "gostota", "mu") + T(X(xb), H - 6, imeX, "de");
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = a;
  };

  const slika = () => {
    const n = N[+drs.value];
    const odklon = MU / sqrt(n);
    const blizu = rep(n, (n * (MU - EPS)) / MU) - rep(n, (n * (MU + EPS)) / MU);
    const desno = rep(n, n + Z * sqrt(n));
    graf(svgs[0], { xa: 0, xb: 6, ymax: 2.1, oznakeX: [0, 1, 2, 3, 4, 5, 6], oznakeY: [0, 0.5, 1, 1.5, 2], imeX: "povprečje (ms)" }, ({ X, Y, pot, pas }) => {
      const f = (t) => gostotaPovprecja(n, t);
      return pas(f, MU - EPS, MU + EPS) + `<path class="meja" d="M${r2(X(MU))} ${Y(0)}V${Y(2.1)}"/><path class="kr" d="${n === 1 ? `M${X(0)} ${Y(0)}L${pot(f, 0, 6).slice(1)}` : pot(f, 0, 6)}"/>` + T(X(MU) + 16, Y(1.75) + 4, "pričakovana vrednost 2", "ob");
    });
    // Leva meja: vsota ni negativna, zato je z ≥ −√n.
    const zl = max(-3, -sqrt(n));
    graf(svgs[1], { xa: -3, xb: 4, ymax: 1.05, oznakeX: [-3, -2, -1, 0, 1, 2, 3, 4], oznakeY: [0, 0.5, 1], imeX: `standardizirano povprečje <tspan class="i">z</tspan>` }, ({ X, Y, pot, pas }) => {
      const f = (z) => gostotaZ(n, z);
      return (
        pas(f, Z, 4) +
        `<path class="meja" d="M${r2(X(Z))} ${Y(0)}V${Y(0.42)}"/>` +
        T(X(Z), Y(0.42) - 6, `<tspan class="i">z</tspan> = 1,5`, "sr ob") +
        `<path class="nor" d="${pot(normalna, -3, 4)}"/>` +
        `<path class="kr" d="M${r2(X(zl))} ${Y(0)}L${pot(f, zl, 4).slice(1)}"/>`
      );
    });
    const opis = n === 1 ? "en zahtevek" : `povprečje ${n} zahtevkov`;
    svgs[0].setAttribute("aria-label", `Gostota v milisekundah, ${opis}: odklon od 2 ms je ${st(odklon, 2)} ms.`);
    svgs[1].setAttribute("aria-label", `Standardizirana gostota, ${opis}, in normalna krivulja. Desno od 1,5 je ploščina ${st(desno, 3)}, pri normalni ${st(REP_NORMALNE, 3)}.`);
    drs.setAttribute("aria-valuetext", `n = ${n}`);
    m("n", String(n));
    m("r", `2 : √${n}`);
    m("o", `${st(odklon, 2)} ms`);
    m("b", st(blizu, 3));
    m("p", st(desno, 3));
    m("q", st(REP_NORMALNE, 3));
    el.querySelector(".stanje").textContent =
      n === 1
        ? "En sam čas: gostota pada od 0 naprej, normalni krivulji ni podobna."
        : n < 10
          ? "Nastal je hrib, vendar je nesimetričen: vrh je levo od sredine, desni rep pa je dolg."
          : n < 50
            ? "Podobno normalni krivulji, vrh pa je še nekoliko levo od sredine."
            : "Krivulji se skoraj prekrivata, čeprav posamezni časi ostanejo eksponentni.";
  };
  drs.addEventListener("input", slika);

  let sir = 0;
  new ResizeObserver(() => {
    const w = svgs[0].clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
