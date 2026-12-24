// Interaktivna skica lekcije o energijskih bilancah: polnjenje prazne izolirane jeklenke iz omrežja, T2 = κT1.
// Idealni plin; jeklenka 10 L, omrežje 10 bar in 20 °C. Polnjenje se konča, ko se tlaka izenačita.
const { min, round } = Math;
const R = 8.314;
const T1 = 293.15;
const P1 = 1e6; // Pa
const V = 0.01; // m³
const PLINI = {
  kisik: { ime: "kisik", kapa: 1.4 },
  argon: { ime: "argon", kapa: 1.67 },
  co2: { ime: "ogljikov dioksid", kapa: 1.29 },
};

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
// Stalna, enakomerno raztresena mesta delcev (zlati rez), da se slika ob vsakem premiku ne preriše naključno.
const DELCI = Array.from({ length: 44 }, (_, i) => ({ u: (i + 0.5) / 44, v: (i * 0.618034) % 1, a: (i * 0.754878 + 0.1) % 1, b: (i * 0.56984 + 0.3) % 1 }));

/** Stanje, ko je vstopil delež d vsega plina. */
const stanje = (kapa, d) => {
  const T2 = kapa * T1;
  const n = (P1 * V) / (R * T2);
  return { T2, tlak: d * P1, delo: d * n * R * T1, u: (d * n * R * T1) / (kapa - 1), vCevi: (n * R * T1) / P1 };
};
const NAJVEC = (P1 * V) / (PLINI.co2.kapa - 1); // J, največja energija, za merilo stolpcev

export const SKICE = {};

SKICE.polnjenje = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg.il");
  const drs = el.querySelector("input");
  const gumbi = [...el.querySelectorAll("[data-plin]")];
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let plin = "kisik";

  const narisi = (t, d) => {
    const W = svg.clientWidth;
    if (!W) return;
    const s = min(1.5, W / 326);
    const x0 = (W - 326 * s) / 2;
    const X = (x) => x0 + x * s;
    const top = 30;
    const Hj = 110 * s;
    const hc = 50 * s;
    const yc = top + (Hj - hc) / 2;
    const xj = X(220);
    const wj = 100 * s;
    const xv = X(206);
    const dolzina = ((t.vCevi / V) * wj * Hj) / hc; // enaka ploščina na liter kot v jeklenki
    const xb = xv - dolzina * (1 - d);
    let a = `<defs><pattern id="pj-crte" width="7" height="7" patternUnits="userSpaceOnUse" patternTransform="rotate(45)"><path class="crta" d="M0 0V7"/></pattern></defs>`;
    a += `<rect class="izol" x="${r1(xj - 1)}" y="${top - 1}" width="${r1(wj + 2)}" height="${r1(Hj + 2)}" rx="9"/>`;
    a += `<rect class="hl" x="${r1(xb)}" y="${r1(yc)}" width="${r1(xv - xb)}" height="${r1(hc)}"/>`;
    if (d > 0) a += `<rect class="vr" x="${r1(xj)}" y="${top}" width="${r1(wj)}" height="${r1(Hj)}" rx="8" opacity="${r1(0.3 + 0.7 * d)}"/>`;
    for (const c of DELCI) {
      const znotraj = c.u > 1 - d;
      const x = znotraj ? xj + 8 + c.a * (wj - 16) : xv - (1 - d - c.u) * dolzina;
      const y = znotraj ? top + 8 + c.b * (Hj - 16) : yc + 6 + c.v * (hc - 12);
      a += `<circle class="${znotraj ? "d-vr" : "d-hl"}" cx="${r1(x)}" cy="${r1(y)}" r="${znotraj ? 3 : 2.6}"/>`;
    }
    // cev, ventil, jeklenka
    a += `<path class="stena" d="M${r1(X(24))} ${r1(yc)}H${r1(xv)}M${r1(X(24))} ${r1(yc + hc)}H${r1(xv)}"/>`;
    a += `<rect class="stena" x="${r1(xj)}" y="${top}" width="${r1(wj)}" height="${r1(Hj)}" rx="8"/>`;
    const ym = yc + hc / 2;
    a += `<path class="stena" d="M${r1(xv)} ${r1(yc)}L${r1(xj)} ${r1(yc + hc)}V${r1(yc)}L${r1(xv)} ${r1(yc + hc)}Z"/>`;
    a += `<rect class="bat" x="${r1(xb - 8)}" y="${r1(yc + 2)}" width="8" height="${r1(hc - 4)}"/>`;
    a += `<path class="sila" d="M${r1(xb - 34)} ${r1(ym)}H${r1(xb - 18)}"/><path class="konica" d="M${r1(xb - 9)} ${r1(ym)}l-11 -7v14z"/>`;
    a += T(X(24), yc - 10, "omrežje: 10 bar, 20 °C") + T(xj + wj / 2, 16, "jeklenka 10 L", "sr");
    a += T(xj + wj, top + Hj + 22, d > 0 ? `${st(t.tlak / 1e5, 1)} bar, ${st(t.T2 - 273.15, 0)} °C` : "prazna", "de k");
    // energija: kar je plin prinesel, je zdaj notranja energija v jeklenki
    const y1 = top + Hj + 58;
    const E = (j) => (j / NAJVEC) * (W - 4);
    a += T(2, y1 - 8, "Plin je prinesel:");
    a += `<rect class="bu" x="2" y="${r1(y1)}" width="${r1(E(t.u))}" height="24"/><rect class="bw" x="${r1(2 + E(t.u))}" y="${r1(y1)}" width="${r1(E(t.delo))}" height="24"/>`;
    a += `<path class="os" d="M2 ${r1(y1 - 3)}V${r1(y1 + 27)}"/>`;
    const y2 = y1 + 48;
    a += `<rect class="bu" x="2" y="${r1(y2 - 11)}" width="12" height="12"/>` + T(20, y2, "notranja energija");
    a += `<rect class="bw" x="152" y="${r1(y2 - 11)}" width="12" height="12"/>` + T(170, y2, "pretočno delo");
    a += T(2, y2 + 26, `V jeklenki je notranje energije <tspan class="k">${st((t.u + t.delo) / 1000, 1)} kJ</tspan>.`);
    const H = r1(y2 + 34);
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = a;
  };

  const slika = () => {
    const d = +drs.value / 100;
    const { ime, kapa } = PLINI[plin];
    const t = stanje(kapa, d);
    narisi(t, d);
    const c = st(t.T2 - 273.15, 0);
    gumbi.forEach((g) => g.setAttribute("aria-pressed", String(g.dataset.plin === plin)));
    m("d", `${round(100 * d)} %`);
    m("T", d > 0 ? `${c} °C` : "ni plina");
    m("p", `${st(t.tlak / 1e5, 1)} bar`);
    m("u", `${st(t.u / 1000, 1)} kJ`);
    m("w", `${st(t.delo / 1000, 1)} kJ`);
    drs.setAttribute("aria-valuetext", `vstopilo je ${round(100 * d)} % plina`);
    svg.setAttribute("aria-label", `Jeklenka, plin ${ime}, vstopilo je ${round(100 * d)} %. ${d > 0 ? `V jeklenki je ${st(t.tlak / 1e5, 1)} bar in ${c} °C.` : "Jeklenka je prazna."} Prinesena notranja energija ${st(t.u / 1000, 1)} kJ, pretočno delo ${st(t.delo / 1000, 1)} kJ.`);
    el.querySelector(".stanje").textContent =
      d === 0
        ? "Jeklenka je prazna, ves plin je še v cevi pri 20 °C."
        : `κ = ${st(kapa, 2)}: T₂ = ${st(kapa, 2)} · 293 K ≈ ${st(t.T2, 0)} K, to je ${c} °C. ${d === 1 ? "Tlaka sta enaka, polnjenje je končano." : "Brez pretočnega dela bi ostalo 20 °C."}`;
  };
  drs.addEventListener("input", slika);
  gumbi.forEach((g) =>
    g.addEventListener("click", () => {
      plin = g.dataset.plin;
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
