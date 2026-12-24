// Interaktivna skica lekcije o trifaznem transformatorju: enaka transformatorja 400 kVA, 20/0,4 kV, u_k = 4 %.
// Prvi ima urni indeks 5. Razlika kazalcev je 2 U_f sin(Δ/2), izravnalni tok pa δ/(u_k + u_k) nazivnih tokov.
const { sqrt, sin, cos, abs, PI, min } = Math;
const UF = 400 / sqrt(3);
const IN = 400 / (sqrt(3) * 0.4);
const UK = 0.04;
const PRVI = 5;
const H = 290;

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const IME = (n) => `U<tspan dy="4" font-size="12">${n}</tspan>`;

export const SKICE = {};

SKICE.povezava = (root) => {
  const el = root.querySelector(".skica");
  const [su, sc] = el.querySelectorAll(".oder svg");
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);

  const ura = (n) => {
    const W = su.clientWidth;
    const x0 = W / 2;
    const y0 = H / 2;
    const R = min(118, W / 2 - 26);
    const D = R - 18;
    const t = (h, r) => [x0 + r * sin((h * PI) / 6), y0 - r * cos((h * PI) / 6)];
    const kazalec = (h, r, p, g) => {
      const [x, y] = t(h, r);
      const [a, b] = t(h, r - 12);
      return `<path class="${p}" d="M${r2(x0)} ${y0}L${r2(a)} ${r2(b)}"/><path class="${g}" d="M0 -13L6 0L-6 0Z" transform="translate(${r2(a)} ${r2(b)}) rotate(${h * 30})"/>`;
    };
    let a = `<circle class="rob" cx="${r2(x0)}" cy="${y0}" r="${r2(R)}"/>`;
    for (let h = 0; h < 12; h++) {
      const [x, y] = t(h, R + 13);
      a += T(x, y + 5, h || 12, `sr${h === n || h === PRVI ? " k" : " mu"}`);
    }
    a += kazalec(0, 0.62 * D, "p0", "g0");
    a += kazalec(PRVI, D, "p1", "g1") + kazalec(n, D, "p2", "g2");
    if (n !== PRVI) {
      const [x1, y1] = t(PRVI, D);
      const [x2, y2] = t(n, D);
      a += `<path class="raz" d="M${r2(x1)} ${r2(y1)}L${r2(x2)} ${r2(y2)}"/>`;
    }
    a += `<circle class="g0" cx="${r2(x0)}" cy="${y0}" r="4"/>`;
    // Imena ob kazalcih, odmaknjena stran od drugega kazalca.
    const ime = (h, r, stran, s, k) => {
      const [x, y] = t(h, r);
      const f = (h * PI) / 6;
      return T(x + 16 * stran * cos(f), y + 16 * stran * sin(f) + 5, s, `sr ob k ${k}`);
    };
    const d = (n - PRVI + 12) % 12;
    const s1 = d && d < 6 ? -1 : 1;
    a += ime(PRVI, 0.62 * D, s1, IME("1"), "g1") + ime(n, 0.62 * D, -s1, IME("2"), "g2");
    a += ime(0, 0.42 * D, n === 11 || n === 10 ? 1 : -1, IME("A"), "g0");
    su.setAttribute("viewBox", `0 0 ${W} ${H}`);
    su.setAttribute("height", H);
    su.innerHTML = a;
  };

  const potek = (n) => {
    const W = sc.clientWidth;
    const X = (k) => 46 + (k / 360) * (W - 46 - 14);
    const Y = (u) => 132 - (u / 700) * 112;
    const pot = (f) => {
      let d = "";
      for (let k = 0; k <= 360; k += 3) d += `${k ? "L" : "M"}${r2(X(k))} ${r2(Y(f(k)))}`;
      return d;
    };
    const u = (h) => (k) => UF * sqrt(2) * sin(((k - 30 * h) * PI) / 180);
    let a = "";
    for (const v of [-600, -300, 0, 300, 600]) a += `<path class="${v ? "mr" : "os"}" d="M46 ${r2(Y(v))}H${W - 14}"/>` + T(40, Y(v) + 4.5, st(v, 0), "de mu");
    for (const k of [0, 90, 180, 270, 360]) a += T(k === 360 ? W - 8 : X(k), 258, `${k}°`, k === 360 ? "de mu" : "sr mu");
    a += T(W - 14, 280, "ωt", "de");
    if (n !== PRVI) a += `<path class="raz" d="${pot((k) => u(n)(k) - u(PRVI)(k))}"/>`;
    a += `<path class="p1" d="${pot(u(PRVI))}"/><path class="p2" d="${pot(u(n))}"/>`;
    sc.setAttribute("viewBox", `0 0 ${W} ${H}`);
    sc.setAttribute("height", H);
    sc.innerHTML = a;
  };

  const slika = () => {
    if (!su.clientWidth) return;
    const n = +drs.value;
    const ur = min(abs(n - PRVI), 12 - abs(n - PRVI));
    const delta = 2 * sin((ur * PI) / 12);
    const krat = delta / (2 * UK);
    ura(n);
    potek(n);
    m("i", String(n));
    m("z", `${ur * 30}°`);
    m("u", `${st(delta * UF, 0)} V`);
    m("n", n === PRVI ? "0" : `${st(krat, 1)}-kratnik`);
    m("a", `${st((krat * IN) / 1000, 1)} kA`);
    const vezave = n % 2 ? "Dy, Yd, Yz" : "Yy, Dd, Dz";
    drs.setAttribute("aria-valuetext", `indeks ${n}, izravnalni tok je ${st(krat, 1)}-kratnik nazivnega`);
    su.setAttribute("aria-label", `Ura s kazalcema: prvi kaže na 5, drugi na ${n || 12}; kot med njima je ${ur * 30} stopinj.`);
    sc.setAttribute("aria-label", `Časovna poteka faznih napetosti z zamikom ${ur * 30} stopinj; efektivna razlika je ${st(delta * UF, 0)} voltov.`);
    el.querySelector(".stanje").textContent =
      n === PRVI
        ? "Napetosti se ujemata, razlike ni: transformatorja smemo povezati."
        : n % 2
          ? `Indeks ${n} je lih (${vezave}). Povezava šele po zamenjavi zunanjih priključkov, ki indeksa uskladi.`
          : `Indeks ${n} je sod (${vezave}). Povezava ni mogoča: zamenjava zunanjih priključkov parnosti ne spremeni.`;
  };
  drs.addEventListener("input", slika);

  let sir = 0;
  new ResizeObserver(() => {
    const w = su.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
