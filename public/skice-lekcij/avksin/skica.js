// Interaktivna skica lekcije o rastlinskih hormonih: ravnotežje IAA med celično steno in citosolom, ko membrano prehaja
// samo HA. Formula iz izreka o ionski pasti, pKa = 4,75 in pH citosola 7,0 kot v Primeru 2.
const { round, ceil, floor } = Math;
const PKA = 4.75;
const PH_N = 7;
const V_STENI = 5; // stalno število pik v steni
const MREZA = 330; // mest v citosolu; pri pH 5,0 je pik 322

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const vsota = (ph) => 1 + 10 ** (ph - PKA);

// Stalen premešan vrstni red mest, da so pike enakomerno raztresene in ob premiku ne skačejo.
const RED = Array.from({ length: MREZA }, (_, i) => i);
for (let i = MREZA - 1, seme = 7; i > 0; i--) {
  seme = (seme * 48271) % 2147483647;
  const j = seme % (i + 1);
  [RED[i], RED[j]] = [RED[j], RED[i]];
}

export const SKICE = {};

SKICE["ionska-past"] = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);

  const slika = () => {
    const W = svg.clientWidth;
    if (!W) return;
    const ph = +drs.value;
    const R = vsota(PH_N) / vsota(ph);
    const x = 1 / vsota(ph);
    const vCelici = round(V_STENI * R);
    const ha = round(V_STENI * x); // ista koncentracija HA na obeh straneh
    const dela = ph < PH_N;

    const YM = 96; // membrana
    const stolpcev = ceil(Math.sqrt((MREZA * (W - 28)) / 190));
    const vrstic = ceil(MREZA / stolpcev);
    const dx = (W - 28) / stolpcev;
    const dy = 190 / vrstic;
    const H = YM + 34 + 190 + 10;
    const pika = (px, py, nevtralna) => `<circle class="${nevtralna ? "ha" : "an"}" cx="${r2(px)}" cy="${r2(py)}" r="${nevtralna ? 4.6 : 4}"/>`;

    let a = `<rect class="stena" x="0" y="0" width="${W}" height="${YM}"/><rect class="citosol" x="0" y="${YM}" width="${W}" height="${H - YM}"/>`;
    a += T(12, 20, `celična stena, pH ${st(ph, 1)}`, "k") + T(12, YM + 24, "citosol, pH 7,0", "k");
    a += T(W - 12, 20, `${V_STENI} pik`, "de") + T(W - 12, YM + 24, `${vCelici} pik`, "de");
    a += `<path class="membrana" d="M0 ${YM}H${W}"/>`;
    for (let i = 0; i < V_STENI; i++) a += pika(20 + i * ((W * 0.5) / V_STENI), 48 + (i % 2) * 18, i < ha);
    for (let i = 0; i < vCelici; i++) {
      const mesto = RED[i];
      a += pika(14 + ((mesto % stolpcev) + 0.5) * dx, YM + 36 + (floor(mesto / stolpcev) + 0.5) * dy, i < ha);
    }
    // Protonska črpalka v membrani: puščica navzven, ko dela, križ, ko stoji.
    const xc = W * 0.8;
    a += `<rect class="crp" x="${r2(xc - 13)}" y="${YM - 13}" width="26" height="26" rx="7"/>`;
    a += dela
      ? `<path class="pus" d="M${r2(xc)} ${YM + 7}V${YM - 32}M${r2(xc - 5)} ${YM - 26}L${r2(xc)} ${YM - 33}L${r2(xc + 5)} ${YM - 26}"/>` + T(xc + 10, YM - 24, "H⁺")
      : `<path class="stoji" d="M${r2(xc - 6)} ${YM - 6}l12 12m0 -12l-12 12"/>` + T(xc, YM - 22, "stoji", "sr");
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.innerHTML = a;

    const rs = st(R, R < 9.95 ? 1 : 0);
    svg.setAttribute("aria-label", `Avksin v steni s pH ${st(ph, 1)} in v citosolu s pH 7,0: v steni 5 pik, v citosolu ${vCelici}.`);
    drs.setAttribute("aria-valuetext", `pH stene ${st(ph, 1)}, razmerje ${rs}`);
    m("ph", st(ph, 1));
    m("x", `${st(100 * x, x < 0.0995 ? 1 : 0)} %`);
    m("y", `${st(100 / vsota(PH_N), 1)} %`);
    m("r", rs);
    el.querySelector(".stanje").textContent = dela
      ? `V citosolu je avksina ${rs}-krat več kot v steni. ${ph < 5.5 ? "Bolj kisla stena past okrepi." : ph > 5.5 ? "Manjša razlika pH past oslabi." : "To je stanje iz Primera 2."}`
      : "Razlike pH ni, zato je avksina na obeh straneh enako: past je izginila.";
    for (const b of el.querySelectorAll("[data-ph]")) b.setAttribute("aria-pressed", String(+b.dataset.ph === ph));
  };

  drs.addEventListener("input", slika);
  for (const b of el.querySelectorAll("[data-ph]"))
    b.addEventListener("click", () => {
      drs.value = b.dataset.ph;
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
