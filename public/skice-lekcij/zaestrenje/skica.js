// Interaktivna skica lekcije o karboksilnih kislinah: Fischerjevo zaestrenje 1 mol alkohola z r mol kisline, K = 4.
// Hitrost je dx/dt = k[(1 − x)(r − x) − x(x − w)/K], w je že odstranjena voda. Enačba ima natančno rešitev:
// (x − x1)/(x − x2) pada eksponentno, x1 je ravnotežna vrednost (manjši koren), x2 večji koren.
const { exp, log, sqrt } = Math;
const K = 4;
const T_MAX = 20;
const KROG = 6.5; // trajanje enega kroga pri enkratnem katalizatorju: razlika do ravnotežja je manjša od debeline črte
const PRAG = 0.6;

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

/** Korena ravnotežne enačbe (K − 1)x² − (K(1 + r) − w)x + Kr = 0. */
const korena = (r, w) => {
  const b = K * (1 + r) - w;
  const d = sqrt(b * b - 4 * (K - 1) * K * r);
  return [(b - d) / (2 * (K - 1)), (b + d) / (2 * (K - 1))];
};
/** Potek po krogih: vsak se začne iz ravnotežja prejšnjega, brez vode. */
const potek = (r, kat, krogov) => {
  const krogi = [];
  let x0 = 0;
  for (let i = 0; i < krogov; i++) {
    const [x1, x2] = korena(r, x0);
    const q0 = (x0 - x1) / (x0 - x2);
    const l = kat * (1 - 1 / K) * (x2 - x1);
    krogi.push({
      od: (i * KROG) / kat,
      do: i === krogov - 1 ? T_MAX : ((i + 1) * KROG) / kat,
      w: x0,
      x1,
      x: (t) => {
        const q = q0 * exp(-l * t);
        return (x1 - q * x2) / (1 - q);
      },
      cas: (x) => log(q0 / ((x - x1) / (x - x2))) / l,
    });
    x0 = x1;
  }
  return krogi;
};

export const SKICE = {};

SKICE.izkoristek = (root) => {
  const el = root.querySelector(".skica");
  const [svg, svg2] = el.querySelectorAll(".oder svg");
  const drs = el.querySelector("input");
  const gVoda = el.querySelector("[data-voda]");
  const gKat = [...el.querySelectorAll("[data-kat]")];
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let kat = 1;
  let voda = false;

  const krivulja = (krogi, X, Y) =>
    krogi
      .map((k, i) => {
        let d = "";
        for (let j = 0; j <= 120; j++) {
          // Gostejše točke na začetku kroga, kjer je krivulja strma.
          const t = (k.do - k.od) * (j / 120) ** 2;
          d += `${i || j ? "L" : "M"}${r2(X(k.od + t))} ${r2(Y(k.x(t)))}`;
        }
        return d;
      })
      .join("");

  const slika = () => {
    const W = svg.clientWidth;
    if (!W) return;
    const r = +drs.value;
    const krogi = potek(r, kat, voda ? 3 : 1);
    const zadnji = krogi[krogi.length - 1];
    const x = zadnji.x1;
    const tPrag = krogi[0].cas(PRAG);

    const H = 232;
    const X = (t) => 38 + (t / T_MAX) * (W - 38 - 16);
    const Y = (v) => H - 42 - v * (H - 42 - 24);
    let a = "";
    for (const v of [0, 0.2, 0.4, 0.6, 0.8, 1]) a += `<path class="mr" d="M38 ${r2(Y(v))}H${r2(X(T_MAX))}"/>` + T(32, Y(v) + 4.5, st(v, 1), "de mu");
    for (const t of [0, 5, 10, 15, 20]) a += T(X(t), Y(0) + 17, st(t, 0), "sr");
    a += T(X(T_MAX), H - 6, "čas (poljubne enote)", "de");
    krogi.slice(1).forEach((k) => (a += `<path class="odvzem" d="M${r2(X(k.od))} ${r2(Y(0))}V${r2(Y(k.w))}"/>`));
    a += `<path class="os" d="M38 ${Y(0)}H${r2(X(T_MAX))}"/>`;
    a += `<path class="prim" d="${krivulja(potek(1, 1, 1), X, Y)}"/><path class="kr" d="${krivulja(krogi, X, Y)}"/>`;
    a += `<circle class="pika" cx="${r2(X(tPrag))}" cy="${r2(Y(PRAG))}" r="4.5"/>`;
    a += T(X(T_MAX), Y(x) - 8, st(x, 3), "de k ob");
    if (x > 0.7) a += T(X(T_MAX), Y(2 / 3) + 18, "primerjava 0,667", "de mu ob");
    if (voda) a += T(X(krogi[kat > 1 ? 2 : 1].od) + 5, Y(0.08), "odvzem vode", "ob");
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = a;

    const W2 = svg2.clientWidth;
    const vrste = [["alkohol", 1 - x], ["kislina", r - x], ["ester", x], ["voda", x - zadnji.w]];
    const S = (v) => (v / 4.2) * (W2 - 78 - 62);
    let b = "";
    vrste.forEach(([ime, n], i) => {
      const y = 22 + i * 48;
      b += T(68, y + 19, ime, i === 2 ? "de k" : "de") + `<rect class="${i === 2 ? "st" : "st2"}" x="76" y="${y}" width="${r2(Math.max(S(n), 1))}" height="28" rx="3"/>` + T(76 + S(n) + 8, y + 19, st(n, 3), "k");
    });
    svg2.setAttribute("viewBox", `0 0 ${W2} ${H}`);
    svg2.setAttribute("height", H);
    svg2.innerHTML = b;

    svg.setAttribute("aria-label", `Množina estra v odvisnosti od časa, r = ${r}, katalizator ${kat}-krat${voda ? ", voda dvakrat odstranjena" : ""}: ustavi se pri ${st(x, 3)} mol.`);
    svg2.setAttribute("aria-label", `Na koncu v molih: ${vrste.map(([ime, n]) => `${ime} ${st(n, 3)}`).join(", ")}.`);
    drs.setAttribute("aria-valuetext", `r = ${r}`);
    gKat.forEach((g) => g.setAttribute("aria-pressed", String(+g.dataset.kat === kat)));
    gVoda.setAttribute("aria-pressed", String(voda));
    m("r", String(r));
    m("x", `${st(100 * x, 1)} %`);
    m("t", st(tPrag, 2));
    m("q", st((x * (x - zadnji.w)) / ((1 - x) * (r - x)), 2));
    el.querySelector(".stanje").textContent = voda
      ? `Po vsakem odvzemu vode reakcija spet steče: ${krogi.map((k) => st(k.x1, 3)).join(" → ")} mol.`
      : r > 1
        ? `Prebitek kisline dvigne ravnotežje na ${st(x, 3)} mol estra.`
        : kat > 1
          ? `Ravnotežje je doseženo ${kat}-krat hitreje, estra pa je spet 0,667 mol.`
          : "Reakcija se ustavi pri dveh tretjinah: 0,667 mol estra.";
  };
  drs.addEventListener("input", slika);
  gKat.forEach((g) => g.addEventListener("click", () => ((kat = +g.dataset.kat), slika())));
  gVoda.addEventListener("click", () => ((voda = !voda), slika()));

  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
