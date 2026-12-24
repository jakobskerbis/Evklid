// Interaktivna skica lekcije o snovnih bilancah: sinteza metanola z reciklom in izpustom (Primer 3).
// Svež plin 100 kmol/h: 32 CO, 64 H2, 4 CH4; v enem prehodu reagira 20 % CO; p je delež plina iz ločilnika, ki gre v izpust.
const { max } = Math;
const CO = 32;
const METAN = 4;
const X = 0.2;
const MEJA_METANA = 0.12;
// Izpust, pri katerem je metana na vstopu v reaktor natanko 12 %: M = 0,36 N / 0,88 in pM = 4.
const PN = METAN / ((3 * MEJA_METANA) / (1 - MEJA_METANA));
const P0 = (PN * X) / (CO - (1 - X) * PN);
const IZPUSTI = [0.02, 0.03, 0.04, 0.05, 0.06, P0, 0.1, 0.15, 0.2, 0.3, 0.5, 0.75, 1];

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;

/** Vsi tokovi v kmol/h pri deležu izpusta p. N je CO, M metan na vstopu v reaktor; vodika je povsod dvakrat toliko kot CO. */
const naprava = (p) => {
  const N = CO / (1 - (1 - p) * (1 - X));
  const M = METAN / p;
  const izLocilnika = 3 * (1 - X) * N + M;
  return { N, M, reaktor: 3 * N + M, izLocilnika, izpust: p * izLocilnika, recikel: (1 - p) * izLocilnika, metanol: X * N, x: M / (3 * N + M), xs: (X * N) / CO };
};

export const SKICE = {};

SKICE.izpust = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg.il");
  const drs = el.querySelector("input");
  const gumbi = [...el.querySelectorAll("[data-meja]")];
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let meja = "naprava";

  const narisi = (t) => {
    const W = svg.clientWidth;
    if (!W) return;
    const H = 268;
    const y = 104; // os zgornje veje
    const yr = 200; // os recikla
    const xm = max(92, W * 0.25);
    const xr1 = max(147, W * 0.47);
    const xr = [xr1, xr1 + max(58, W * 0.15)];
    const xl = [W - max(66, W * 0.17) - 8, W - 8];
    const sl = (xl[0] + xl[1]) / 2;
    const xi = (xm + sl) / 2 + W * 0.06;
    const s = (tok) => max(1.2, tok * 0.05);
    const pas = (d, vse, metan) => `<path class="plin" stroke-width="${r1(s(vse))}" d="${d}"/>` + (metan > 0 ? `<path class="inert" stroke-width="${r1(max(1, metan * 0.05))}" d="${d}"/>` : "");
    const smer = (x, yy, kot) => `<path class="smer" transform="translate(${r1(x)} ${r1(yy)}) rotate(${kot})" d="M7 0L-6 -7V7Z"/>`;
    const recMetan = (1 - METAN / t.M) * t.M;
    let a = "";
    a += pas(`M0 ${y}H${r1(xm)}`, 100, METAN) + smer(xm * 0.42, y, 0);
    if (t.recikel > 0.01) {
      a += pas(`M${r1(xi)} ${yr}H${r1(xm)}V${y}`, t.recikel, recMetan) + smer((xi + xm) / 2, yr, 180) + smer(xm, (y + yr) / 2 + 6, -90);
    }
    a += pas(`M${r1(sl)} ${y}V${yr}H${r1(xi)}`, t.izLocilnika, t.M) + smer(sl, (y + yr) / 2 + 12, 90);
    a += pas(`M${r1(xi)} ${yr}V${H - 6}`, t.izpust, METAN) + smer(xi, H - 11, 90);
    a += pas(`M${r1(xm)} ${y}H${r1(xr[0])}`, t.reaktor, t.M) + smer((xm + xr[0]) / 2 + 6, y, 0);
    a += pas(`M${r1(xr[1])} ${y}H${r1(xl[0])}`, t.izLocilnika + t.metanol, t.M);
    a += `<path class="met" d="M${r1(sl)} ${y}V26"/>` + smer(sl, 26, -90);
    a += `<circle class="nap" cx="${r1(xm)}" cy="${y}" r="19"/>` + T(xm, y + 5, "M", "sr k");
    for (const [[x1, x2], ime] of [[xr, "reaktor"], [xl, "ločilnik"]]) a += `<rect class="nap" x="${r1(x1)}" y="${y - 24}" width="${r1(x2 - x1)}" height="48" rx="6"/>` + T((x1 + x2) / 2, y + 5, ime, "sr k");
    const okvir = { naprava: [xm - 28, 44, W - 2, 234], mesanje: [xm - 26, y - 26, xm + 26, y + 26 + 12], reaktor: [xr[0] - 7, y - 32, xr[1] + 7, y + 32] }[meja];
    a += `<rect class="meja" x="${r1(okvir[0])}" y="${okvir[1]}" width="${r1(okvir[2] - okvir[0])}" height="${okvir[3] - okvir[1]}" rx="10"/>`;
    a += T(2, y - 28, "svež plin", "ob") + T(2, y - 12, "100", "k ob");
    const xn = (xm + xr[0]) / 2 + 2;
    a += T(xn, y - 46, "v reaktor", "sr ob") + T(xn, y - 30, st(t.reaktor, 0), "sr k ob");
    a += T(sl - 12, 18, "metanol", "de ob") + T(sl - 12, 35, st(t.metanol, 1), "de k ob");
    a += T(xm + 28, yr - 22, `recikel <tspan class="k">${st(t.recikel, 0)}</tspan>`, "ob");
    a += T(xi + 14, H - 8, `izpust <tspan class="k">${st(t.izpust, 1)}</tspan>`, "ob");
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = a;
  };

  const slika = () => {
    const p = IZPUSTI[+drs.value];
    const t = naprava(p);
    narisi(t);
    const odst = `${st(100 * p, p === P0 ? 1 : 0)} %`;
    const rec = 1 - p;
    const [opis, co, me] = {
      naprava: ["Mejo prečkajo svež plin, metanol in izpust.", [CO, p * (1 - X) * t.N, X * t.N], [METAN, METAN, 0]],
      mesanje: ["Mejo prečkajo svež plin, recikel in tok v reaktor.", [CO + rec * (1 - X) * t.N, t.N, 0], [METAN + rec * t.M, t.M, 0]],
      reaktor: ["Mejo prečkata tok v reaktor in tok iz njega.", [t.N, (1 - X) * t.N, X * t.N], [t.M, t.M, 0]],
    }[meja];
    m("cap", `${opis} Preizkus: vstop = izstop + poraba.`);
    el.querySelector("tbody").innerHTML = [["CO", co], ["metan", me]].map(([ime, v]) => `<tr><th scope="row">${ime}</th>${v.map((x) => `<td>${st(x, 1)}</td>`).join("")}</tr>`).join("");
    gumbi.forEach((g) => g.setAttribute("aria-pressed", String(g.dataset.meja === meja)));
    m("p", odst);
    m("x", `${st(100 * t.x, 1)} %`);
    m("xs", `${st(100 * t.xs, 1)} %`);
    m("me", st(t.metanol, 1));
    m("n", st(t.reaktor, 0));
    drs.setAttribute("aria-valuetext", `izpust ${odst}`);
    svg.setAttribute("aria-label", `Shema naprave z reciklom, izpust ${odst}: v reaktor ${st(t.reaktor, 0)}, recikel ${st(t.recikel, 0)}, izpust ${st(t.izpust, 1)}, metanol ${st(t.metanol, 1)} kmol/h. ${opis}`);
    el.querySelector(".stanje").textContent =
      p === 1
        ? "Recikla ni: skupna pretvorba je enaka pretvorbi v enem prehodu, 20 %."
        : p === P0
          ? "Natanko na dovoljeni meji: 12 % metana na vstopu v reaktor."
          : t.x > MEJA_METANA
            ? "Metanola je več, a je metana v reaktorju nad dovoljeno mejo 12 %."
            : "Metana je pod mejo 12 %, z izpustom pa izgubljamo več CO in vodika.";
  };
  drs.addEventListener("input", slika);
  gumbi.forEach((g) =>
    g.addEventListener("click", () => {
      meja = g.dataset.meja;
      slika();
    }),
  );

  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
