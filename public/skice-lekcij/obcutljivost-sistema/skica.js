// Interaktivna skica lekcije o numeričnem reševanju sistemov: sistem x + y = 2, x + a·y = 1 + a z rešitvijo (1; 1).
// Signala sta napačna za največ e; paralelogram vseh možnih rešitev, κ(A) in meja napake so izračunani natančno.
const A = [1.01, 1.02, 1.03, 1.05, 1.1, 1.2, 1.5, 2, 3];
const E = [0.005, 0.01, 0.02];
const MEJA = [-3.5, 5.5]; // pri a = 1,01 in e = 0,02 sega rešitev od −3,02 do 5,02

const st = (v, d = 0) => (Math.abs(v) < 0.5 * 10 ** -d ? 0 : v).toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const odstotki = (v) => {
  const p = v * 100;
  const d = p < 1 ? 2 : 1;
  return `${st(p, Math.abs(p - Math.round(p)) < 0.5 * 10 ** -d ? 0 : d)} %`;
};

/** Rešitev sistema x + y = 2 + d1, x + a·y = 1 + a + d2. */
const resi = (a, d1, d2) => {
  const y = 1 + (d2 - d1) / (a - 1);
  return [2 + d1 - y, y];
};

export const SKICE = {};

SKICE.kanala = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const da = el.querySelector('[data-d="a"]');
  const de = el.querySelector('[data-d="e"]');
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);

  const slika = () => {
    const W = svg.clientWidth;
    if (!W) return;
    const H = Math.min(W, 420);
    const a = A[+da.value];
    const e = E[+de.value];
    const R = Math.min(W - 40, H - 64);
    const x0 = (W - R) / 2 + 8;
    const X = (x) => x0 + ((x - MEJA[0]) / (MEJA[1] - MEJA[0])) * R;
    const Y = (y) => H - 40 - ((y - MEJA[0]) / (MEJA[1] - MEJA[0])) * R;
    let s = "";
    for (let v = -3; v <= 5; v++) {
      s += `<path class="${v ? "mr" : "os"}" d="M${r2(X(v))} ${r2(Y(MEJA[0]))}V${r2(Y(MEJA[1]))}M${r2(X(MEJA[0]))} ${r2(Y(v))}H${r2(X(MEJA[1]))}"/>`;
      s += T(X(v), Y(MEJA[0]) + 15, st(v), "sr mu") + T(X(MEJA[0]) - 6, Y(v) + 4.5, st(v), "de mu");
    }
    const ogl = [[-1, -1], [1, -1], [1, 1], [-1, 1]].map(([p, q]) => resi(a, p * e, q * e));
    s += `<path class="obm" d="M${ogl.map(([x, y]) => `${r2(X(x))} ${r2(Y(y))}`).join("L")}Z"/>`;
    // Premica x + b·y = c, obrezana na okvir grafa (b ≥ 1, zato je naklon −1/b med −1 in 0).
    const premica = (b, c) => {
      const [m0, m1] = MEJA;
      const xl = Math.max(m0, c - b * m1);
      const xd = Math.min(m1, c - b * m0);
      return `M${r2(X(xl))} ${r2(Y((c - xl) / b))}L${r2(X(xd))} ${r2(Y((c - xd) / b))}`;
    };
    s += `<path class="kr" d="${premica(1, 2)}"/><path class="nor" d="${premica(a, 1 + a)}"/>`;
    s += `<circle class="res" cx="${r2(X(1))}" cy="${r2(Y(1))}" r="4.5"/>` + T(X(1) + 9, Y(1) - 9, "(1; 1)", "k ob");
    s += T(X(5.3), Y(4.7), "x + y = 2", "de k t-kr ob") + T(X(5.3), Y(4.7) + 19, `x + ${st(a, 2)}y = ${st(1 + a, 2)}`, "de k t-nor ob");
    s += T(X(MEJA[0]), 14, "toluen y (g/m³)", "") + T(X(MEJA[1]), H - 6, "aceton x (g/m³)", "de");
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = s;

    const kapa = ((1 + a) * (1 + a)) / (a - 1);
    const rb = e / (1 + a);
    const rx = kapa * rb;
    const xs = ogl.map((t) => t[0]);
    const lo = Math.min(...xs);
    const hi = Math.max(...xs);
    svg.setAttribute("aria-label", `Premici x + y = 2 in x + ${st(a, 2)}y = ${st(1 + a, 2)} s presečiščem (1; 1). Možne rešitve imajo x med ${st(lo, 2)} in ${st(hi, 2)}.`);
    da.setAttribute("aria-valuetext", st(a, 2));
    de.setAttribute("aria-valuetext", `${st(e, 3)} grama na kubični meter`);
    m("a", st(a, 2));
    m("e", `±${st(e, 3)} g/m³`);
    m("k", st(kapa, Number.isInteger(r2(kapa)) || kapa >= 100 ? 0 : 1));
    m("b", odstotki(rb));
    m("r", odstotki(rx));
    m("x", `${st(lo, 2)} in ${st(hi, 2)}`);
    el.querySelector(".stanje").textContent =
      rx >= 1
        ? "Rezultat je neuporaben: račun lahko pokaže tudi, da acetona ni."
        : rx > 0.1
          ? "Zeleni pas je krajši, vendar napaka rezultata še vedno presega desetino."
          : "Premici se jasno sekata: napaka signala rezultat le malo premakne.";
  };
  da.addEventListener("input", slika);
  de.addEventListener("input", slika);

  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
