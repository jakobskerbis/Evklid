// Interaktivna skica lekcije o Arrheniusovi enačbi: vpliv temperature na število trkov (√T) in na delež trkov z energijo
// vzdolž zveznice vsaj E_c (q = e^(−E_c/RT)). Obe zvezi sta iz izpeljave v lekciji, nič ni ocenjeno na oko.
const { exp, sqrt, round, max, ceil } = Math;
const R = 8.314;
const T1 = 298.15;

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const NAD = "⁰¹²³⁴⁵⁶⁷⁸⁹";
const potenca = (k) => "10" + (k === 1 ? "" : String(k).replace(/\d/g, (c) => NAD[c]));
/** 1,7·10⁻⁹; od 0,01 naprej navaden zapis. */
const delez = (q) => {
  if (q >= 0.01) return st(q, q >= 0.9995 ? 0 : 3);
  let k = 0;
  while (q < 1) (q *= 10), k++;
  if (q >= 9.95) (q /= 10), k--;
  return `${st(q, 1)} · 10⁻${potenca(k).slice(2) || "¹"}`;
};
const OD = { 1: "10", 2: "100", 3: "1000", 4: "10 000", 5: "100 000", 6: "milijona", 7: "10 milijonov", 8: "100 milijonov", 9: "milijarde", 10: "10 milijard", 11: "100 milijard" };

export const SKICE = {};

SKICE.prag = (root) => {
  const el = root.querySelector(".skica");
  const svgs = [...el.querySelectorAll(".oder svg")];
  const dE = el.querySelector('[data-d="e"]');
  const dT = el.querySelector('[data-d="t"]');
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const H = 214;
  const postavi = (svg, W, a) => {
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = a;
  };

  const slika = () => {
    const Ec = +dE.value;
    const t = +dT.value;
    const T2 = t + 273.15;
    const q1 = exp((-Ec * 1000) / (R * T1));
    const q2 = exp((-Ec * 1000) / (R * T2));
    const fZ = sqrt(T2 / T1);
    const fq = q2 / q1;
    // Od 10^k trkov: k izberemo tako, da je pri 25 °C dovolj močnih vsaj 3 in manj kot 30.
    let k = 1;
    while (q1 * 10 ** k < 3) k++;
    const n1 = round(q1 * 10 ** k);
    const n2 = round(q2 * 10 ** k);

    const W = svgs[0].clientWidth;
    if (!W) return;
    const s = (W - 32 - 12) / 2;
    // Največji razmik med pikami, pri katerem gredo vse v okvir (višina 158).
    let g = 22;
    const vVrsti = () => Math.floor((s - 8) / g);
    while (g > 10 && ceil(max(n1, n2) / vVrsti()) * g > 150) g--;
    const stolpcev = vVrsti();
    const okno = (x, n, ime, kl) => {
      let a = `<rect class="okv" x="${r2(x)}" y="26" width="${r2(s)}" height="158" rx="8"/>` + T(x + s / 2, 18, ime, "sr k");
      const x0 = x + (s - (stolpcev - 1) * g) / 2;
      for (let i = 0; i < n; i++) a += `<circle class="pika ${kl}" cx="${r2(x0 + (i % stolpcev) * g)}" cy="${r2(30 + g / 2 + Math.floor(i / stolpcev) * g)}" r="${r2(g * 0.36)}"/>`;
      return a + T(x + s / 2, 204, String(n), "sr k");
    };
    postavi(svgs[0], W, okno(16, n1, "25 °C", "") + okno(28 + s, n2, `${t} °C`, "v"));

    const V = svgs[1].clientWidth;
    const xb = max(2, ceil(fZ * fq + 0.15));
    const X = (v) => 16 + (v / xb) * (V - 32 - 44);
    const vrste = [["število vseh trkov", fZ, "st1"], ["delež dovolj močnih", fq, "st2"], ["hitrost (zmnožek obeh)", fZ * fq, "st2"]];
    let a = "";
    vrste.forEach(([ime, v, kl], i) => {
      const y = 18 + i * 56;
      a += T(16, y, ime) + `<rect class="${kl}" x="16" y="${y + 7}" width="${r2(X(v) - 16)}" height="22" rx="3"/>` + T(X(v) + 6, y + 23, `${st(v, 2)}×`, "k");
    });
    a += `<path class="ena" d="M${r2(X(1))} 24V46M${r2(X(1))} 80V102M${r2(X(1))} 136V176"/><path class="os" d="M16 176H${r2(X(xb))}"/>`;
    for (let v = 0; v <= xb; v++) a += T(X(v), 194, String(v), "sr");
    a += T(X(1), 210, "brez spremembe", "sr mu");
    postavi(svgs[1], V, a);

    const tt = `${t} °C`;
    svgs[0].setAttribute("aria-label", `Dovolj močnih trkov od ${OD[k]}: ${n1} pri 25 °C in ${n2} pri ${tt}.`);
    svgs[1].setAttribute("aria-label", `Od 25 do ${tt}: število trkov ${st(fZ, 2)}-krat, delež dovolj močnih ${st(fq, 2)}-krat, hitrost ${st(fZ * fq, 2)}-krat.`);
    dE.setAttribute("aria-valuetext", `${Ec} kilojoulov na mol`);
    dT.setAttribute("aria-valuetext", tt);
    m("e", `${Ec} kJ/mol`);
    m("t", tt);
    m("t2", tt);
    m("od", `od ${OD[k]} trkov`);
    m("q1", delez(q1));
    m("q2", delez(q2));
    el.querySelector(".stanje").textContent =
      t === 25
        ? "Temperaturi sta enaki, zato se nič ne spremeni."
        : Ec === 0
          ? "Brez praga uspe vsak trk. Hitrost naraste le toliko kot število trkov."
          : fq > 1.5
            ? "Trkov je skoraj enako veliko. Hitrost naraste, ker jih več preseže prag."
            : "Vpliv temperature je majhen: prag je nizek ali segretje majhno.";
  };
  dE.addEventListener("input", slika);
  dT.addEventListener("input", slika);

  let sir = 0;
  new ResizeObserver(() => {
    const w = svgs[0].clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
