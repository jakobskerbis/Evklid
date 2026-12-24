// Interaktivna skica lekcije o drugem zakonu: isti toplotni stroj kot tok energije in kot tok entropije. Vroči rezervoar
// in prejeta toplota sta iz Carnotovega kroga v lekciji (1 mol, 600 K, prostornina se podvoji).
const { abs, log, min } = Math;
const TH = 600;
const QH = (8.314 * TH * log(2)) / 1000; // kJ
const S_NOT = (1000 * QH) / TH; // J/K
const ENOTA = 56; // širina prejetega toka v točkah, na obeh grafih

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
/** Tok navzdol s puščico na koncu. */
const dol = (x, a, b, y1, y2, k) => (b - a < 0.5 ? "" : `<path class="${k}" d="M${r2(x + a)} ${y1}H${r2(x + b)}V${y2 - 10}L${r2(x + (a + b) / 2)} ${y2}L${r2(x + a)} ${y2 - 10}Z"/>`);

export const SKICE = {};

SKICE.bilanca = (root) => {
  const el = root.querySelector(".skica");
  const svgs = [...el.querySelectorAll(".oder svg")];
  const [dE, dT] = ["e", "t"].map((k) => el.querySelector(`[data-d="${k}"]`));
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);

  const graf = (svg, telo) => {
    const W = svg.clientWidth;
    const H = 262;
    const x = W * 0.42;
    const rez = (y, k, ime) => `<rect class="rez ${k}" x="16" y="${y}" width="${r2(W - 32)}" height="28" rx="6"/>` + T(W / 2, y + 19, ime, "sr k");
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = rez(10, "r-top", "vroči rezervoar 600 K") + rez(224, "r-hla", `hladni rezervoar ${dT.value} K`) + telo(x, W);
  };
  const stroj = (x, vrste) =>
    `<rect class="str" x="${r2(x - 62)}" y="98" width="124" height="64" rx="10"/>` + vrste.map((v, i) => T(x, 134.5 + (i - (vrste.length - 1) / 2) * 18, v, i ? "sr k" : "sr")).join("");

  const slika = () => {
    if (!svgs[0].clientWidth) return;
    const eta = +dE.value / 100;
    const tc = +dT.value;
    const w = eta * QH;
    const qc = QH - w;
    const ven = (1000 * qc) / tc;
    let ds = ven - S_NOT;
    if (abs(ds) < 1e-6) ds = 0;
    const meja = 1 - tc / TH;

    graf(svgs[0], (x, W) => {
      const k = ENOTA / QH;
      const hw = w * k;
      const xs = x + 62;
      const xk = W - 14;
      return (
        dol(x, -ENOTA / 2, ENOTA / 2, 38, 96, "tok") +
        T(x + ENOTA / 2 + 9, 62, `toplota ${st(QH, 2)} kJ`) +
        stroj(x, ["stroj"]) +
        (hw < 0.5 ? "" : `<path class="delo" d="M${r2(xs)} ${r2(130 - hw / 2)}H${xk - 12}L${xk} 130L${xk - 12} ${r2(130 + hw / 2)}H${r2(xs)}Z"/>`) +
        T(W - 14, 90, `delo ${st(w, 2)} kJ`, "de") +
        dol(x, (-qc * k) / 2, (qc * k) / 2, 163, 222, "odt") +
        T(x + (qc * k) / 2 + 9, 196, `toplota ${st(qc, 2)} kJ`)
      );
    });

    graf(svgs[1], (x, W) => {
      const k = ENOTA / S_NOT;
      const cel = ven * k;
      const stalen = min(cel, ENOTA);
      const sirina = ds < 0 ? ENOTA : cel;
      const od = -sirina / 2;
      let a =
        dol(x, -ENOTA / 2, ENOTA / 2, 38, 96, "tok") +
        T(x + ENOTA / 2 + 9, 62, `${st(S_NOT, 2)} J/K`) +
        stroj(x, ds > 0 ? ["nastane", `${st(ds, 2)} J/K`] : ds < 0 ? ["ne more odteči", `${st(-ds, 2)} J/K`] : ["stroj"]) +
        `<path class="nic" d="M${r2(x + 62)} 130H${W - 14}"/>` +
        T(W - 14, 90, "z delom 0 J/K", "de") +
        dol(x, od, od + stalen, 163, 222, "odt");
      if (ds > 0) {
        // Nastala entropija: črtast del toka, da se loči tudi brez barve.
        const x1 = x + od + stalen;
        const x2 = x + od + cel;
        a += `<rect class="nov" fill="none" x="${r2(x1)}" y="163" width="${r2(x2 - x1)}" height="58"/>`;
        for (let y = 167; y < 221; y += 7) a += `<path class="crt" d="M${r2(x1)} ${y}H${r2(x2)}"/>`;
      } else if (ds < 0) a += `<rect class="manj" x="${r2(x + od + stalen)}" y="164" width="${r2(ENOTA - stalen)}" height="56"/>`;
      return a + T(x + sirina / 2 + 9, 196, `${st(ven, 2)} J/K`);
    });

    svgs[0].setAttribute("aria-label", `Tok energije: stroj prejme ${st(QH, 2)} kJ toplote, odda ${st(w, 2)} kJ dela in ${st(qc, 2)} kJ toplote.`);
    svgs[1].setAttribute("aria-label", `Tok entropije: iz vročega rezervoarja pride ${st(S_NOT, 2)} J/K, v hladnega odteče ${st(ven, 2)} J/K, z delom nič.`);
    m("e", `${st(100 * eta, 0)} %`);
    m("t", `${tc} K`);
    dE.setAttribute("aria-valuetext", `${st(100 * eta, 0)} odstotkov, delo ${st(w, 2)} kilojoula`);
    dT.setAttribute("aria-valuetext", `${tc} kelvinov`);
    m("m", `${st(100 * meja, 0)} %`);
    m("s", `${ds > 0 ? "+" : ""}${st(ds, 2)} J/K`);
    m("w", ds < 0 ? "ni mogoče" : `${st((tc * ds) / 1000, 2)} kJ`);
    el.querySelector(".stanje").textContent =
      ds === 0
        ? "Reverzibilno: vsa prejeta entropija odteče v hladni rezervoar, nova ne nastane. Več dela ni mogoče dobiti."
        : ds < 0
          ? "Prepovedano: energija se ohrani, oddane toplote pa je premalo, da bi odnesla vso prejeto entropijo."
          : w === 0
            ? "Dela ni: toplota le steče na hladno, entropije pa pri tem nastane največ."
            : "Mogoče, vendar z izgubo: v hladni rezervoar odteče več entropije, kot je pride iz vročega. Razlika nastane v krogu.";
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
