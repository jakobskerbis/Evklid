// Interaktivna skica lekcije o alkoholih, etrih in aminih: ekstrakcija amina, vodena s pH (podatki iz Primera 3).
// f = 1/(1 + 10^(pKa − pH)), D = P·f, delež v organski fazi pri enakih prostorninah D/(D + 1).
const { round, min } = Math;
const PKA = 9.7;
const P_AMIN = 80;
const P_ETER = 300;
const N = 20; // znakov na snov, vsak pomeni 5 %
const ETER = P_ETER / (P_ETER + 1);

const f = (ph) => 1 / (1 + 10 ** (PKA - ph));
const organska = (ph) => {
  const D = P_AMIN * f(ph);
  return D / (D + 1);
};
const NAD = { "-": "⁻", 0: "⁰", 1: "¹", 2: "²", 3: "³", 4: "⁴", 5: "⁵", 6: "⁶", 7: "⁷", 8: "⁸", 9: "⁹" };
const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const stevilo = (v) => {
  if (v >= 0.001) return st(v, v >= 10 ? 1 : v >= 0.9995 ? 2 : v >= 0.9 ? 4 : v >= 0.1 ? 3 : 4);
  const [m, e] = v.toExponential(1).split("e");
  return `${m.replace(".", ",")} · 10${[...String(+e)].map((c) => NAD[c]).join("")}`;
};
const odst = (v) => (v < 0.0005 ? "pod 0,1 %" : `${st(100 * v, 1)} %`);
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

export const SKICE = {};

SKICE.lijak = (root) => {
  const el = root.querySelector(".skica");
  const [svgL, svgG] = el.querySelectorAll(".oder svg");
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const H = 284;

  const lij = (ph) => {
    const W = svgL.clientWidth;
    if (!W) return;
    const sr = W / 2;
    const s = min(140, sr - 14); // polovična širina
    const vrh = 24;
    const meja = 122;
    const dno = 236;
    let a = `<path class="org" d="M${sr - s} ${vrh}H${sr + s}V${meja}H${sr - s}Z"/><path class="voda" d="M${sr - s} ${meja}H${sr + s}V${dno - 18}L${sr + 9} ${dno + 20}V${H - 6}H${sr - 9}V${dno + 20}L${sr - s} ${dno - 18}Z"/>`;
    a += `<path class="steklo" d="M${sr - s} 8V${dno - 18}L${sr - 9} ${dno + 20}V${H - 4}M${sr + s} 8V${dno - 18}L${sr + 9} ${dno + 20}V${H - 4}M${sr - s} ${meja}H${sr + s}"/>`;
    a += T(sr, vrh + 15, "eter (zgoraj)", "sr k") + T(sr, meja + 16, "voda (spodaj)", "sr k");
    // Amin levo, nečistoča desno; v vsaki polovici mreža 5 × 4.
    const korak = (s - 12) / 5;
    const mesto = (i, x0, y0) => [x0 + (i % 5) * korak + korak / 2, y0 + Math.floor(i / 5) * 18];
    const amin = (x, y, nabit) => (a += `<circle class="am${nabit ? " nab" : ""}" cx="${r2(x)}" cy="${y}" r="7"/>` + (nabit ? T(x, y + 4.5, "+", "plus") : ""));
    const eter = (x, y) => (a += `<path class="et" d="M${r2(x)} ${y - 7}l7 13h-14Z"/>`);
    const zg = round(N * organska(ph));
    const prostih = round((N - zg) * f(ph));
    for (let i = 0; i < N; i++) {
      if (i < zg) amin(...mesto(i, sr - s + 6, vrh + 30), false);
      else amin(...mesto(i - zg, sr - s + 6, meja + 31), i - zg >= prostih);
      eter(...mesto(i, sr + 6, vrh + 30)); // v vodi ostane 0,3 % nečistoče, manj kot en znak
    }
    svgL.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svgL.setAttribute("height", H);
    svgL.innerHTML = a;
  };

  const graf = (ph) => {
    const W = svgG.clientWidth;
    if (!W) return;
    const X = (x) => 60 + ((x - 1) / 12) * (W - 60 - 16);
    const Y = (y) => 222 - y * 182;
    const pot = (g) => Array.from({ length: 241 }, (_, i) => `${i ? "L" : "M"}${r2(X(1 + i / 20))} ${r2(Y(g(1 + i / 20)))}`).join("");
    let a = "";
    for (const y of [0, 0.5, 1]) a += `<path class="mr" d="M${X(1)} ${Y(y)}H${r2(X(13))}"/>` + T(48, Y(y) + 4.5, `${100 * y} %`, "de mu");
    for (const x of [1, 3, 5, 7, 9, 11, 13]) a += `<path class="mr" d="M${r2(X(x))} ${Y(0)}v5"/>` + T(X(x), Y(0) + 19, String(x), "sr");
    a += `<path class="dr" d="M${X(1)} ${r2(Y(ETER))}H${r2(X(13))}"/><path class="kr" d="${pot(organska)}"/>`;
    a += T(X(1) + 6, Y(1) - 8, "nečistoča", "") + T(X(6.6), Y(0.28), "amin", "de k");
    a += `<path class="vod" d="M${r2(X(PKA))} ${Y(0)}V${Y(0.86)}"/>` + T(X(PKA) + 5, Y(0.1), "pKₐ = 9,7", "");
    a += `<path class="vod" d="M${r2(X(ph))} ${Y(0)}V${r2(Y(organska(ph)))}"/><circle class="to" cx="${r2(X(ph))}" cy="${r2(Y(organska(ph)))}" r="7.5"/>`;
    a += T(X(7), H - 8, "pH vodne faze", "sr");
    svgG.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svgG.setAttribute("height", H);
    svgG.innerHTML = a;
  };

  const slika = () => {
    const ph = +drs.value;
    const o = organska(ph);
    lij(ph);
    graf(ph);
    drs.setAttribute("aria-valuetext", `pH ${st(ph, 1)}`);
    m("ph", st(ph, 1));
    m("f", stevilo(f(ph)));
    m("d", stevilo(P_AMIN * f(ph)));
    m("o", odst(o));
    m("n", odst(ETER));
    el.querySelector(".stanje").textContent =
      o < 0.05
        ? "Amin je kot sol v vodi, nečistoča v etru: odlij etrno fazo in nečistoče se znebiš."
        : o < 0.45
          ? "Amin se začenja seliti v eter, čeprav je v vodi še skoraj ves protoniran."
          : o < 0.55
            ? "Tu je amina v etru približno polovica: D je blizu 1."
            : o < 0.95
              ? "Večina amina je že v etru, vendar bi ga z vodo še precej izgubili."
              : "Amin je skoraj ves v etru. Če je bila nečistoča prej odstranjena, dobiš čist amin.";
    svgL.setAttribute("aria-label", `Lij ločnik pri pH ${st(ph, 1)}: v zgornji etrni fazi je ${odst(o)} amina in ${odst(ETER)} nečistoče, preostalo je v vodi.`);
    svgG.setAttribute("aria-label", `Delež amina v etrni fazi raste s pH v obliki črke S; delež nečistoče je pri vsakem pH enak. Točka: pH ${st(ph, 1)}, ${odst(o)}.`);
  };
  drs.addEventListener("input", slika);

  let sir = 0;
  new ResizeObserver(() => {
    const w = svgL.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
