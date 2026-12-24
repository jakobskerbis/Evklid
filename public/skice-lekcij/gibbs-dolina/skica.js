// Interaktivna skica lekcije o Gibbsovi energiji: G(ξ) za A ⇌ B pri 25 °C z ΔrG° = +2 kJ/mol (števila iz lekcije).
// Učenec spreminja sestavo; naklon tangente je ΔrG = ΔrG° + RT ln Q s Q = ξ/(1 − ξ).
const { exp, log, abs, hypot, max, min } = Math;
const RT = 2.479;
const G0 = 2;
const K = exp(-G0 / RT);
const RAVNOTEZJE = K / (1 + K);

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const zPredznakom = (v, d) => (abs(v) < 0.5 * 10 ** -d ? st(0, d) : (v > 0 ? "+" : "") + st(v, d));
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const xlnx = (x) => (x > 0 ? x * log(x) : 0);
const G = (x) => G0 * x + RT * (xlnx(x) + xlnx(1 - x));
const naklon = (x) => G0 + RT * log(x / (1 - x));

export const SKICE = {};

SKICE.sestava = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector("svg");
  const drs = el.querySelector("input");
  const gumb = el.querySelector("button");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let xi = 0.5;
  let korak = 0;
  let W = 0;
  const L = 44;
  const D = 58;
  const X = (x) => L + x * (W - L - D);

  const slika = () => {
    W = svg.clientWidth;
    if (!W) return;
    const H = 298;
    const Y = (g) => 28 + ((2.5 - g) / 4) * 210;
    const g = naklon(xi);
    const mirno = abs(g) < 0.05;
    let a = "";
    for (const y of [-1, 0, 1, 2]) a += `<path class="mr" d="M${X(0)} ${r2(Y(y))}H${r2(X(1))}"/>` + T(L - 8, Y(y) + 4.5, st(y, 0), "de mu");
    a += T(8, 15, "G [kJ]", "mu");
    // Razlika višin krajišč: kota ob desnem robu.
    a += `<path class="daljica" d="M${X(0)} ${r2(Y(0))}L${r2(X(1))} ${r2(Y(G0))}"/>`;
    const k = X(1) + 14;
    a += `<path class="kota" d="M${r2(X(1))} ${r2(Y(0))}H${r2(k + 5)}M${r2(k)} ${r2(Y(0))}V${r2(Y(G0))}M${r2(k - 5)} ${r2(Y(G0))}H${r2(k + 5)}"/>` + T(k + 6, Y(1) - 2, "Δ<tspan dy=\"3\" font-size=\"12\">r</tspan><tspan dy=\"-3\">G°</tspan>") + T(k + 6, Y(1) + 15, `+${G0}`, "k");
    let d = "";
    for (let i = 0; i <= 200; i++) d += `${i ? "L" : "M"}${r2(X(i / 200))} ${r2(Y(G(i / 200)))}`;
    a += `<path class="kr" d="${d}"/>`;
    a += `<circle class="dno" cx="${r2(X(RAVNOTEZJE))}" cy="${r2(Y(G(RAVNOTEZJE)))}" r="6"/>` + T(X(RAVNOTEZJE), Y(-1.5) + 6, "ravnotežje, Q = K", "sr t-kr ob");
    // Tangenta stalne dolžine; puščica kaže, kam teče reakcija (po dolini navzdol).
    const px = X(xi);
    const py = Y(G(xi));
    const dx = X(1) - X(0);
    const dy = (-g / 4) * 210;
    const n = hypot(dx, dy);
    const [ux, uy] = [dx / n, dy / n];
    a += `<path class="pu" d="M${r2(px - 46 * ux)} ${r2(py - 46 * uy)}L${r2(px + 46 * ux)} ${r2(py + 46 * uy)}"/>`;
    if (!mirno) {
      const s = g > 0 ? -1 : 1;
      const [kx, ky] = [px + s * 50 * ux, py + s * 50 * uy];
      const krilo = (p) => `${r2(kx - s * 11 * ux + p * 7 * uy)} ${r2(ky - s * 11 * uy - p * 7 * ux)}`;
      a += `<path class="pu" d="M${krilo(1)}L${r2(kx)} ${r2(ky)}L${krilo(-1)}"/>`;
    }
    a += `<circle class="tocka" cx="${r2(px)}" cy="${r2(py)}" r="9"/>`;
    // Sestava zmesi: trak pod isto osjo.
    const t = Y(-1.5) + 26;
    const v = 24;
    const meja = X(0) + (1 - xi) * dx;
    a += `<rect class="a" x="${r2(X(0))}" y="${r2(t)}" width="${r2(meja - X(0))}" height="${v}"/><rect class="b" x="${r2(meja)}" y="${r2(t)}" width="${r2(X(1) - meja)}" height="${v}"/>`;
    const pas = (x0, x1, s) => (x1 - x0 > 58 ? T((x0 + x1) / 2, t + 17, s, "sr k") : "");
    a += pas(X(0), meja, `A ${st((1 - xi) * 100, 0)} %`) + pas(meja, X(1), `B ${st(xi * 100, 0)} %`) + T(L - 8, t + 17, "zmes", "de mu");
    a += T(X(0), Y(0) - 10, "čisti A", "ob") + T(X(1) + 10, Y(G0) - 9, "čisti B");
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = a;

    const kam = mirno ? "ravnotežje" : g > 0 ? "nastaja A" : "nastaja B";
    svg.setAttribute("aria-label", `Dolina G(ξ) z dnom pri ${st(RAVNOTEZJE, 2)}. Izbran doseg ${st(xi, 2)}, naklon ${zPredznakom(g, 1)} kJ/mol, ${kam}.`);
    drs.setAttribute("aria-valuetext", `doseg ${st(xi, 2)}, ${kam}`);
    m("x", st(xi, 2));
    m("g0", `+${st(G0, 1)} kJ/mol`);
    m("g", `${zPredznakom(g, 1)} kJ/mol`);
    m("q", st(xi / (1 - xi), 2));
    m("k", st(K, 2));
    el.querySelector(".stanje").textContent = mirno
      ? "Dno doline: naklon je 0 in Q = K. Sestava se ne spreminja več."
      : g > 0
        ? "Q > K, naklon je pozitiven: reakcija teče v levo, nastaja A."
        : "Q < K, naklon je negativen: reakcija teče v desno, nastaja B, čeprav je razlika višin pozitivna.";
  };
  const nastavi = (x) => {
    xi = min(0.98, max(0.02, x));
    drs.value = String(xi);
    slika();
  };
  const ustavi = () => cancelAnimationFrame(korak);

  drs.addEventListener("input", () => {
    ustavi();
    nastavi(+drs.value);
  });
  gumb.addEventListener("click", () => {
    ustavi();
    if (matchMedia("(prefers-reduced-motion: reduce)").matches) return nastavi(RAVNOTEZJE);
    const od = xi;
    let zacetek = 0;
    const kader = (t) => {
      zacetek ||= t;
      const s = min(1, (t - zacetek) / 1200);
      nastavi(RAVNOTEZJE + (od - RAVNOTEZJE) * (1 - s) ** 3);
      if (s < 1) korak = requestAnimationFrame(kader);
    };
    korak = requestAnimationFrame(kader);
  });
  const izMiske = (e) => {
    ustavi();
    nastavi(Math.round(((e.clientX - svg.getBoundingClientRect().left - X(0)) / (X(1) - X(0))) * 100) / 100);
  };
  // Dotik: navpični poteg ostane drsenje strani, zato se točka premakne šele ob vodoravnem potegu ali dotiku na mestu.
  let zacetekX = 0;
  svg.addEventListener("pointerdown", (e) => {
    zacetekX = e.clientX;
    svg.setPointerCapture(e.pointerId);
  });
  svg.addEventListener("pointermove", (e) => svg.hasPointerCapture(e.pointerId) && abs(e.clientX - zacetekX) > 4 && izMiske(e));
  svg.addEventListener("click", izMiske);

  let sir = 0;
  new ResizeObserver(() => {
    if (svg.clientWidth && svg.clientWidth !== sir) {
      sir = svg.clientWidth;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
