// Interaktivna skica lekcije o sinhronskem stroju: kazalčni diagram generatorja iz Primera 2 (20 MVA, 10,5 kV, X_s = 6 Ω)
// na togem omrežju. Račun je točen: E sin δ = P X_s/(3U), Q = 3U(E cos δ − U)/X_s, I = (E − U)/(jX_s).
const { sqrt, hypot, asin, PI, abs } = Math;
const U = 10.5 / sqrt(3); // kV
const XS = 6;
const IN = 20 / (3 * U); // kA
const E0 = hypot(U + XS * IN * 0.6, XS * IN * 0.8);
const TOK = 4 / IN; // enot slike na kA: nazivni tok je dolg 4

const st = (v, d = 0) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d, useGrouping: false }).replace(/^-(?=[0,]*$)/, "").replace("-", "−");
const r2 = (v) => +v.toFixed(2);

export const SKICE = {};

SKICE.rocici = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const drs = (k) => el.querySelector(`[data-d="${k}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);

  const slika = () => {
    const P = +drs("p").value;
    const E = (E0 * +drs("e").value) / 100;
    const y = (P * XS) / (3 * U);
    const tece = abs(y) < E;
    const x = tece ? sqrt(E * E - y * y) : 0;
    const Q = (3 * U * (x - U)) / XS;
    const ix = y / XS;
    const iy = -(x - U) / XS;
    const I = hypot(ix, iy);

    const W = svg.clientWidth;
    if (!W) return;
    const k = W / 18.2;
    const H = r2(15.6 * k + 24);
    const X = (v) => r2((v + 3.8) * k);
    const Y = (v) => r2(20 + (8.6 - v) * k);
    const T = (a, b, s, c = "") => `<text x="${r2(a)}" y="${r2(b)}" class="${c}">${s}</text>`;
    const puscica = (x1, y1, x2, y2, c) => {
      const [a, b, c1, d] = [X(x1), Y(y1), X(x2), Y(y2)];
      const l = hypot(c1 - a, d - b);
      if (l < 3) return "";
      const [ux, uy] = [(c1 - a) / l, (d - b) / l];
      const g = Math.min(11, l * 0.6);
      return `<line class="${c}" x1="${a}" y1="${b}" x2="${r2(c1 - ux * g * 0.8)}" y2="${r2(d - uy * g * 0.8)}"/><polygon class="${c}" points="${r2(c1)},${r2(d)} ${r2(c1 - ux * g - uy * 5.5)},${r2(d - uy * g + ux * 5.5)} ${r2(c1 - ux * g + uy * 5.5)},${r2(d - uy * g - ux * 5.5)}"/>`;
    };

    let a = `<path class="os" d="M${X(-3.6)} ${Y(0)}H${X(14.2)}M${X(0)} ${Y(8.4)}V${Y(-6.8)}"/>`;
    a += `<path class="meja" d="M${X(U)} ${Y(7.7)}V${Y(-6.5)}"/>`;
    a += T(X(U) - 7, Y(-6.5), "podvzbujen", "de mu ob") + T(X(U) + 7, Y(-6.5), "nadvzbujen", "mu ob");
    a += `<path class="lp" d="M${X(-3.6)} ${Y(y)}H${X(14.2)}"/>`;
    // Lok stalnega vzbujanja od −90° do 90°, odrezan na rob slike.
    const vrh = Math.min(E, 8.3);
    const dno = Math.min(E, 5.6);
    const re = r2(E * k);
    a += `<path class="le" d="M${X(sqrt(E * E - vrh * vrh))} ${Y(vrh)}A${re} ${re} 0 0 1 ${X(sqrt(E * E - dno * dno))} ${Y(-dno)}"/>`;
    a += T(X(-3.6), Y(y) - 6, "stalna P", "ob");
    a += puscica(0, 0, U, 0, "u");
    if (tece) {
      a += puscica(0, 0, ix * TOK, iy * TOK, "i") + puscica(U, 0, x, y, "x") + puscica(0, 0, x, y, "e");
      const d = asin(y / E);
      if (abs(d) > 0.12) {
        const r = 2.2;
        a += `<path class="lok" d="M${X(r)} ${Y(0)}A${r2(r * k)} ${r2(r * k)} 0 0 ${d > 0 ? 0 : 1} ${X(r * Math.cos(d))} ${Y(r * Math.sin(d))}"/>`;
        // Prehitevajoč tok teče med U in E, zato δ odmaknemo proti E.
        const kot = d > 0 && iy > 0.15 ? d * 0.78 : d / 2;
        a += T(X(2.85 * Math.cos(kot)), Y(2.85 * Math.sin(kot)) + 5, "δ", "sr n ob");
      }
      // Napis E na zunanji strani kazalca, stran od padca napetosti.
      const zg = y >= 0 ? 1 : -1;
      a += T(X(x * 0.62 - (zg * y * 0.55) / E), Y(y * 0.62 + (zg * x * 0.75) / E) + 5, "E", "sr n e ob");
      if (hypot(x - U, y) > 1.6) a += T(X((U + x) / 2 + 0.35), Y(y / 2) + ((x - U) * y >= 0 ? 18 : -6), "jXₛI", "n x ob");
      // Napis I ob sredini kazalca, stran od U.
      if (I * TOK > 0.8) {
        const g = 0.8 / I;
        if (ix > 0 && iy > 0 && I * TOK < 2.6) a += T(X(1), Y(-1) + 5, "I", "sr n i ob");
        else a += T(X(ix * TOK * 0.65 + iy * g), Y(iy * TOK * 0.65 - ix * g) + 5, "I", "sr n i ob");
      }
    }
    a += T(X(U * 0.82), Y(0) + (y >= 0 ? 18 : -8), "U", "sr n u ob");
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = a;

    const stopinje = (asin(y / E) * 180) / PI;
    const zP = P > 0 ? "Generator" : P < 0 ? "Motor" : "Prazni tek";
    m("p", `${st(P)} MW`);
    m("e", `${st(E, 2)} kV`);
    m("d", tece ? `${st(stopinje, 1)}°` : "–");
    m("qi", !tece ? "Jalova moč" : Q >= 0 ? "Jalova moč: oddaja" : "Jalova moč: porablja");
    m("q", tece ? `${st(abs(Q), 1)} Mvar` : "–");
    m("i", tece ? `${st(I * 1000)} A` : "–");
    m("m", `${st((3 * E * U) / XS, 1)} MW`);
    el.querySelector(".stanje").textContent = !tece
      ? "Stroj izpade iz sinhronizma: krožni lok ne doseže črte stalne moči."
      : `${zP}, ${Q >= 0 ? "nadvzbujen" : "podvzbujen"}.` +
        (I > IN * 1.002 ? ` Tok presega nazivnih ${st(IN * 1000)} A, trajno obratovanje ni dopustno.` : P ? ` Izkorišča ${st((abs(y) / E) * 100)} % največje moči.` : " Tok je samo jalov.");
    drs("p").setAttribute("aria-valuetext", `${st(P)} megavatov`);
    drs("e").setAttribute("aria-valuetext", `${st(E, 2)} kilovolta`);
    svg.setAttribute("aria-label", tece ? `Kazalčni diagram: U = ${st(U, 2)} kV, E = ${st(E, 2)} kV pod kotom ${st(stopinje, 1)} stopinje.` : `Krožni lok s polmerom ${st(E, 2)} kV ne doseže črte stalne moči.`);
  };
  el.querySelectorAll("input").forEach((d) => d.addEventListener("input", slika));

  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
