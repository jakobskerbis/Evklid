// Interaktivna skica lekcije o regresiji in korelaciji: pet rastlin koruze (višina, masa) iz 1. točke Razlage.
// Drsnik množi odklone od premice 12 + 3,3x. Odkloni imajo vsoto 0 in so nekorelirani z višino, zato je premica za
// napoved mase pri vsakem množitelju natanko ista, S_yy pa je 3,3² · 4000 + 1240 k².
const { sqrt, min } = Math;
const VISINE = [120, 140, 160, 180, 200];
const ODKLONI = [-8, 6, 20, -26, 8];
const SXX = 4000;
const SXY = 13200;
const B = SXY / SXX;
const A = 12;

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

export const SKICE = {};

SKICE.razpiranje = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);

  const slika = () => {
    const W = svg.clientWidth;
    if (!W) return;
    const k = +drs.value;
    const syy = B * SXY + 1240 * k * k;
    const det = (SXY * SXY) / (SXX * syy);
    const c = SXY / syy;
    const H = 360;
    const dno = 266;
    const D = W - 12;
    const X = (x) => 42 + ((x - 110) / 100) * (D - 42);
    const Y = (y) => dno - ((y - 200) / 700) * (dno - 24);
    let s = "";
    for (const y of [200, 400, 600, 800]) s += `<path class="mr" d="M42 ${r2(Y(y))}H${D}"/>` + T(36, Y(y) + 4.5, y, "de mu");
    let tocke = "";
    VISINE.forEach((x, i) => {
      const f = A + B * x;
      const y = f + k * ODKLONI[i];
      s += `<path class="ost" d="M${r2(X(x))} ${r2(Y(f))}V${r2(Y(y))}"/>`;
      tocke += `<circle class="toc" cx="${r2(X(x))}" cy="${r2(Y(y))}" r="5.5"/>`;
    });
    // Premica x = 160 + c (y − 540), narisana do roba slike.
    const dy = min(45 / c, 340);
    s += `<path class="kr" d="M${r2(X(115))} ${r2(Y(A + B * 115))}L${r2(X(205))} ${r2(Y(A + B * 205))}"/>`;
    s += `<path class="dr" d="M${r2(X(160 - c * dy))} ${r2(Y(540 - dy))}L${r2(X(160 + c * dy))} ${r2(Y(540 + dy))}"/>`;
    s += `<circle class="sred" cx="${r2(X(160))}" cy="${r2(Y(540))}" r="6"/>${tocke}`;
    s += `<path class="os" d="M42 ${dno}H${D}"/>`;
    for (const x of [120, 140, 160, 180, 200]) s += T(X(x), dno + 17, x, "sr");
    s += T(8, 14, "masa (g)", "mu") + T(D, dno + 35, "višina (cm)", "de");
    // Trak: razpršenost mase, razdeljena na pojasnjeni in nepojasnjeni del.
    const sir = D - 8;
    s += T(8, 328, `pojasnjeno ${st(100 * det, 0)} %`, "k") + T(D, 328, `nepojasnjeno ${st(100 - Math.round(100 * det), 0)} %`, "de");
    s += `<rect class="poj" x="8" y="336" width="${r2(sir * det)}" height="18"/><rect class="nep" x="8" y="336" width="${r2(sir)}" height="18"/>`;
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = s;
    svg.setAttribute("aria-label", `Pet rastlin in dve regresijski premici. Odkloni so ${st(k, k % 1 ? 1 : 0)}-kratni, r je ${st(sqrt(det), 2)}, pojasnjene je ${st(100 * det, 0)} % razpršenosti mase.`);
    m("k", `${st(k, k % 1 ? 1 : 0)}-kratni`);
    m("b", `${st(B, 1)} g/cm`);
    m("c", `${st(c, 3)} cm/g`);
    m("r", st(sqrt(det), 3));
    m("d", st(det, 3));
    drs.setAttribute("aria-valuetext", `${st(k, k % 1 ? 1 : 0)}-kratni odkloni`);
    el.querySelector(".stanje").textContent =
      k === 0
        ? "Vse točke so na premici. Samo zdaj sta premici ista in jo smemo obrniti."
        : k < 2.5
          ? "Premici se skoraj prekrivata, a nista isti."
          : k < 5.5
            ? "Modra premica se je zasukala, oranžna je ostala na mestu."
            : k < 6.75
              ? "Korelacija je okrog 0,7, pojasnjena pa je le približno polovica razpršenosti."
              : "Premici sta široko razprti. Obrnjena oranžna bi višino napovedala zelo slabo.";
  };
  drs.addEventListener("input", slika);

  let sirina = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sirina) {
      sirina = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
