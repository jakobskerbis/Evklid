// Interaktivna skica lekcije o frekvenčnem odzivu: L(s) = K e^(−sT) / (s (1 + 0,5s)(1 + 0,1s)), čas v minutah (primer 3).
// Rezervi sta iz točnih izrazov (bisekcija), odziv zaprte zanke je izračunan z metodo Runge–Kutta 4 (korak 0,01 min).
const { sqrt, atan, cos, sin, abs, PI, min, max } = Math;
const T1 = 0.5;
const T2 = 0.1;
const CAS = 12;
const DT = 0.01;

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const SPODAJ = (s) => `ω<tspan dy="4" font-size="12">${s}</tspan>`;

const velikost = (K, w) => K / (w * sqrt(1 + (T1 * w) ** 2) * sqrt(1 + (T2 * w) ** 2));
const faza = (w, z) => -PI / 2 - atan(T1 * w) - atan(T2 * w) - w * z;
/** Ničla padajoče funkcije na (0, 100). */
const nicla = (f) => {
  let a = 1e-6;
  let b = 100;
  for (let i = 0; i < 80; i++) {
    const s = (a + b) / 2;
    if (f(s) > 0) a = s;
    else b = s;
  }
  return (a + b) / 2;
};

/** Odziv zaprte zanke z enotsko povratno vezavo na stopnico; zakasnitev z je večkratnik 0,02 min. */
const odziv = (K, z) => {
  const zamik = Math.round(z / DT);
  const y = [0];
  let x = [0, 0, 0];
  const odvod = (v, pov) => [K * (1 - pov), (v[0] - v[1]) / T1, (v[1] - v[2]) / T2];
  const plus = (v, d, h) => v.map((a, i) => a + h * d[i]);
  const prej = (i) => (i <= 0 ? 0 : y[i]);
  for (let i = 0; i < CAS / DT; i++) {
    const a = prej(i - zamik);
    const c = zamik ? prej(i + 1 - zamik) : 0;
    const p = (v, u) => (zamik ? u : v[2]);
    const k1 = odvod(x, p(x, a));
    const x2 = plus(x, k1, DT / 2);
    const k2 = odvod(x2, p(x2, (a + c) / 2));
    const x3 = plus(x, k2, DT / 2);
    const k3 = odvod(x3, p(x3, (a + c) / 2));
    const x4 = plus(x, k3, DT);
    const k4 = odvod(x4, p(x4, c));
    x = x.map((v, j) => v + (DT / 6) * (k1[j] + 2 * k2[j] + 2 * k3[j] + k4[j]));
    y.push(x[2]);
  }
  return y;
};

export const SKICE = {};

SKICE.rezervi = (root) => {
  const el = root.querySelector(".skica");
  const [sn, so] = el.querySelectorAll(".oder svg");
  const dk = el.querySelector('[data-d="k"]');
  const dt = el.querySelector('[data-d="t"]');
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const H = 322;

  const nyquist = (K, z, wc, wp) => {
    const W = sn.clientWidth;
    const e = min((W - 16) / 3.6, 92);
    const x0 = W / 2 + 0.55 * e;
    const y0 = 112;
    const X = (v) => x0 + v * e;
    const Y = (v) => y0 - v * e;
    const L = (w) => [velikost(K, w) * cos(faza(w, z)), velikost(K, w) * sin(faza(w, z))];
    let d = "";
    for (let i = 0; i <= 700; i++) {
      const [a, b] = L(0.08 * 10 ** ((i / 700) * 3));
      d += `${i ? "L" : "M"}${r2(X(a))} ${r2(Y(b))}`;
    }
    const c = L(wc);
    const p = L(wp);
    let a = "";
    for (const v of [-2, -1, 1]) if (X(v) > 14) a += `<path class="mr" d="M${r2(X(v))} 0V${H}"/>` + T(X(v) - 5, Y(0) + 17, v === -1 ? "" : st(v, 0), "de mu");
    for (const v of [-2, -1, 1]) a += `<path class="mr" d="M0 ${r2(Y(v))}H${W}"/>` + T(X(0) + 5, Y(v) + 14, `${st(v, 0)} j`, "mu ob");
    a += `<path class="os" d="M0 ${Y(0)}H${W}M${r2(X(0))} 0V${H}"/>` + T(W - 4, Y(0) - 7, "Re", "de mu") + T(X(0) + 6, 13, "Im", "mu");
    a += `<circle class="krog" cx="${r2(X(0))}" cy="${Y(0)}" r="${r2(e)}"/>`;
    // Fazna rezerva: kot med negativno realno osjo in točko pri presečni frekvenci (pozitiven pod osjo).
    const kot = PI + faza(wc, z);
    if (abs(kot) > 0.03) {
      const r = 0.55 * e;
      a += `<path class="rez" d="M${r2(X(0))} ${Y(0)}L${r2(X(c[0]))} ${r2(Y(c[1]))}M${r2(X(0) - r)} ${Y(0)}A${r2(r)} ${r2(r)} 0 0 ${kot > 0 ? 0 : 1} ${r2(X(0) - r * cos(kot))} ${r2(Y(0) + r * sin(kot))}"/>`;
    }
    a += `<path class="kr" d="${d}"/>`;
    // Smer naraščajoče frekvence.
    const ws = 0.62 * wc;
    const s1 = L(ws);
    const s2 = L(ws * 1.02);
    const smer = (Math.atan2(-(s2[1] - s1[1]), s2[0] - s1[0]) * 180) / PI;
    if (Y(s1[1]) < H - 8 && X(s1[0]) > 8) a += `<path class="smer" d="M9 0L-6 -6.5L-6 6.5Z" transform="translate(${r2(X(s1[0]))} ${r2(Y(s1[1]))}) rotate(${r2(smer)})"/>`;
    a += `<path class="krit" d="M${r2(X(-1) - 7)} ${Y(0) - 7}l14 14m0 -14l-14 14"/>`;
    a += `<circle class="pika" cx="${r2(X(c[0]))}" cy="${r2(Y(c[1]))}" r="5.5"/><circle class="pika" cx="${r2(X(p[0]))}" cy="${r2(Y(p[1]))}" r="5.5"/>`;
    const levo = p[0] < -1;
    a += T(X(-1) + (levo ? 8 : -8), Y(0) - 13, "−1", `k t-krit ob${levo ? "" : " de"}`);
    a += T(X(p[0]) + (levo ? -4 : 4), Y(0) - 13, SPODAJ("π"), `k ob${levo ? " de" : ""}`);
    a += T(X(1.16 * c[0]) - 3, Y(1.16 * c[1]) + (c[1] > 0 ? -2 : 12), SPODAJ("c"), "k ob de");
    sn.setAttribute("viewBox", `0 0 ${W} ${H}`);
    sn.setAttribute("height", H);
    sn.innerHTML = a;
  };

  const cas = (K, z) => {
    const W = so.clientWidth;
    const X = (t) => 34 + (t / CAS) * (W - 34 - 14);
    const Y = (y) => H - 42 - ((y + 0.5) / 3) * (H - 42 - 22);
    let a = "";
    for (const y of [0, 1, 2]) a += `<path class="mr" d="M34 ${r2(Y(y))}H${W - 14}"/>` + T(28, Y(y) + 4.5, st(y, 0), "de mu");
    for (const t of [0, 3, 6, 9, 12]) a += T(X(t), H - 24, st(t, 0), "sr mu");
    a += `<path class="os" d="M34 22V${H - 42}H${W - 14}"/><path class="krog" d="M34 ${r2(Y(1))}H${W - 14}"/>`;
    a += T(W - 14, H - 6, "čas (min)", "de") + T(8, 14, "gladina; črtkano želena", "mu");
    const y = odziv(K, z);
    // Kar sega čez graf, odrežemo na robu (presečišče z robom med sosednjima točkama).
    let d = "";
    const v = (u) => max(-0.5, min(2.5, u));
    for (let i = 4; i < y.length; i += 4) {
      const [a0, a1] = [y[i - 4], y[i]];
      if (v(a0) === v(a1) && a0 !== a1) continue;
      const t = (u) => i - 4 + (a0 === a1 ? 0 : (4 * (v(u) - a0)) / (a1 - a0));
      const konec = a0 === a1 ? i : t(a1);
      if (!d || v(y[i - 4]) !== a0) d += `M${r2(X(t(a0) * DT))} ${r2(Y(v(a0)))}`;
      d += `L${r2(X(konec * DT))} ${r2(Y(v(a1)))}`;
    }
    a += `<path class="kr" d="${d}"/>`;
    so.setAttribute("viewBox", `0 0 ${W} ${H}`);
    so.setAttribute("height", H);
    so.innerHTML = a;
  };

  const slika = () => {
    if (!sn.clientWidth) return;
    const K = +dk.value;
    const z = +dt.value;
    const wc = nicla((w) => velikost(K, w) - 1);
    const wp = nicla((w) => faza(w, z) + PI);
    const rez = 180 + (faza(wc, z) * 180) / PI;
    const oj = 1 / velikost(K, wp);
    // Pri K = 12 brez zakasnitve gre krivulja natanko skozi −1.
    const meja = abs(oj - 1) < 1e-6;
    const stabilna = oj > 1 && !meja;
    nyquist(K, z, wc, wp);
    cas(K, z);
    const kaj = meja ? "na meji stabilnosti" : stabilna ? "stabilna" : "nestabilna";
    const kapa = PI + faza(wc, 0);
    m("k", `${st(K, K % 1 ? 1 : 0)} min⁻¹`);
    m("t", `${st(z, 2)} min`);
    m("f", `${st(meja ? 0 : rez, 1)}°`);
    m("r", st(oj, 2));
    m("w", st(wc, 2));
    m("m", K < 12 ? `${st(kapa / wc, 2)} min` : "ni je");
    dk.setAttribute("aria-valuetext", `K = ${st(K, K % 1 ? 1 : 0)}, zanka je ${kaj}`);
    dt.setAttribute("aria-valuetext", `T = ${st(z, 2)} minute, zanka je ${kaj}`);
    sn.setAttribute("aria-label", `Nyquistov diagram odprte zanke: realno os seka pri ${st(-1 / oj, 2)}; fazna rezerva ${st(meja ? 0 : rez, 1)} stopinje.`);
    so.setAttribute("aria-label", `Odziv zaprte zanke na stopnico, zanka je ${kaj}.`);
    el.querySelector(".stanje").textContent = meja
      ? "Na meji: krivulja gre skozi −1, nihanje niti ne zamira niti ne raste."
      : !stabilna
        ? "Nestabilna: krivulja je objela točko −1, nihanje raste."
        : rez < 15
          ? "Stabilna, a tik ob točki −1: nihanje zamira zelo počasi."
          : rez < 45
            ? "Stabilna: točka −1 ostane zunaj krivulje, odziv nekajkrat zaniha in se umiri."
            : "Stabilna z veliko rezervo: odziv se umiri skoraj brez nihanja.";
  };
  dk.addEventListener("input", slika);
  dt.addEventListener("input", slika);

  let sir = 0;
  new ResizeObserver(() => {
    const w = sn.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
