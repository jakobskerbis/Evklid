// Interaktivna skica lekcije o tlačnih izgubah: pretok je stalen, učenec spreminja premer cevi in tekočino.
// Iz premera sledijo hitrost, Re, koeficient trenja (64/Re ali Swamee-Jain) in moč QΔp po Darcy-Weisbachu.
const { PI, log, log10, max, min } = Math;
const Q = 0.005; // m³/s
const L = 100; // m
const HRAP = 0.05; // mm
const D0 = 50; // mm, izhodiščna cev iz uvoda lekcije
const DMIN = 40;
const DMAX = 120;
const TEKOCINE = { voda: { rho: 998, mu: 1e-3 }, olje: { rho: 915, mu: 0.06 } };
const VMAX = 5.6; // m/s, najhitrejša puščica na sliki

function racun(D, { rho, mu }) {
  const d = D / 1000;
  const v = (4 * Q) / (PI * d * d);
  const re = (rho * v * d) / mu;
  const lam = re < 2100;
  const f = lam ? 64 / re : 0.25 / log10(HRAP / D / 3.7 + 5.74 / re ** 0.9) ** 2;
  return { v, re, f, lam, prehod: !lam && re < 4000, P: (Q * f * (L / d) * rho * v * v) / 2 };
}
// Premer, pri katerem Re pade na 2100; pri vodi je daleč desno od grafa, zato je tam ves tok turbulenten.
const mejaD = ({ rho, mu }) => (1000 * 4 * Q * rho) / (PI * mu * 2100);

const st = (v, d = 0) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d });
const krat = (r) => `${st(r, r < 9.95 ? 1 : 0)}-krat`;
const vat = (p) => `${st(p < 1000 ? p : Math.round(p / 10) * 10, p < 10 ? 1 : 0)} W`;
const n = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${n(x)}" y="${n(y)}" class="${k}">${s}</text>`;

export const SKICE = {};

SKICE.cev = (root) => {
  const el = root.querySelector(".skica");
  const [cev, graf] = el.querySelectorAll(".oder svg");
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let vrsta = "voda";

  const vstavi = (svg, W, H, a, opis) => {
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("aria-label", opis);
    svg.innerHTML = a;
  };

  // Prerez in vzdolžni prerez v istem merilu (1 px = 1 mm); puščice so hitrosti po preseku.
  const slikaCevi = (D, s) => {
    const W = cev.clientWidth;
    const y0 = 82;
    const r = D / 2;
    const x1 = 146;
    const x2 = W - 12;
    let a = `<circle class="stena" cx="76" cy="${y0}" r="${r + 3}"/><circle class="tek" cx="76" cy="${y0}" r="${r}"/>`;
    a += `<rect class="stena" x="${x1}" y="${y0 - r - 6}" width="${x2 - x1}" height="${D + 12}"/><rect class="tek" x="${x1}" y="${y0 - r}" width="${x2 - x1}" height="${D}"/>`;
    if (D !== D0) a += `<circle class="prej" cx="76" cy="${y0}" r="${D0 / 2}"/><path class="prej" d="M${x1} ${y0 - D0 / 2}H${x2}M${x1} ${y0 + D0 / 2}H${x2}"/>`;
    const merilo = (x2 - x1 - 16) / VMAX;
    const xz = x1 + 8;
    const u = (z) => s.v * (s.lam ? 2 * (1 - z * z) : 1.224 * (1 - Math.abs(z)) ** (1 / 7)) * merilo;
    let rob = "";
    for (let i = -40; i <= 40; i++) rob += `${rob ? "L" : "M"}${n(xz + u(i / 40))} ${n(y0 + (i / 40) * r)}`;
    a += `<path class="profil" d="${rob}"/><path class="os" d="M${xz} ${y0 - r}V${y0 + r}"/>`;
    for (const z of [-0.75, -0.375, 0, 0.375, 0.75]) {
      const k = xz + u(z);
      const y = y0 + z * r;
      const g = min(5, u(z) / 2);
      a += `<path class="pus" d="M${xz} ${n(y)}H${n(k)}m${n(-g)} ${n(-g * 0.7)}L${n(k)} ${n(y)}l${n(-g)} ${n(g * 0.7)}"/>`;
    }
    a += T(76, 170, `D = ${D} mm`, "sr k") + T((x1 + x2) / 2, 170, `v = ${st(s.v, 2)} m/s`, "sr k t-m");
    vstavi(cev, W, 176, a, `Cev s premerom ${D} mm; povprečna hitrost je ${st(s.v, 2)} m/s, profil hitrosti je ${s.lam ? "parabola" : "raven, ob steni strm"}.`);
  };

  const slikaGrafa = (D, s, tek) => {
    const W = graf.clientWidth;
    const x0 = 48;
    const x1 = W - 14;
    const yd = 194;
    const X = (d) => x0 + (log(d / DMIN) / log(DMAX / DMIN)) * (x1 - x0);
    const Y = (p) => yd - (log10(p / 5) / log10(6000 / 5)) * (yd - 10);
    const M = mejaD(tek);
    const pas = M < DMAX;
    let a = "";
    if (pas) {
      a += `<rect class="pas" x="${x0}" y="10" width="${n(X(M) - x0)}" height="${yd - 10}"/><path class="meja" d="M${n(X(M))} 10V${yd}"/>`;
      a += `<text transform="translate(${n((x0 + X(M)) / 2 + 4)} ${yd - 8}) rotate(-90)" class="ob">prehodno</text>` + T(X(78), yd - 8, "laminarno", "sr");
    } else a += T(X(60), yd - 8, "turbulentno", "sr");
    for (const p of [10, 100, 1000]) a += `<path class="mr" d="M${x0} ${n(Y(p))}H${x1}"/>` + T(x0 - 6, Y(p) + 4.5, st(p), "de mu");
    for (const d of [40, 50, 60, 80, 100, 120]) a += `<path class="mr" d="M${n(X(d))} 10V${yd}"/>` + T(X(d), yd + 17, d, "sr mu");
    a += T(x0 - 6, 14, "P (W)", "de mu") + T(x1 + 6, 226, "premer D (mm)", "de mu") + `<path class="os" d="M${x0} 10V${yd}H${x1}"/>`;
    const veja = (od, do_, k) => {
      let d = "";
      for (let i = 0; i <= 40; i++) {
        const z = od * (do_ / od) ** (i / 40);
        d += `${i ? "L" : "M"}${n(X(z))} ${n(Y(racun(z, tek).P))}`;
      }
      return `<path class="moc ${k}" d="${d}"/>`;
    };
    if (pas) a += veja(DMIN, M - 1e-6, "ocena") + veja(M + 1e-6, DMAX, "");
    else a += veja(DMIN, DMAX, "");
    const P0 = racun(D0, tek).P;
    a += `<path class="peta" d="M${n(X(D0))} ${n(Y(P0))}L${n(X(DMAX))} ${n(Y(P0 * (D0 / DMAX) ** 5))}"/>`;
    if (D !== D0) a += `<circle class="t0" cx="${n(X(D0))}" cy="${n(Y(P0))}" r="4.5"/>`;
    // Vrednost izhodišča izpišemo le, kadar je gibljiva točka dovolj daleč, da se napisa ne prekrijeta.
    if (D < 44 || D > 64) a += T(X(D0) + 9, Y(P0) - 7, vat(P0), "ob mu");
    a += `<circle class="t1" cx="${n(X(D))}" cy="${n(Y(s.P))}" r="7"/>`;
    const ob = D > 96;
    a += T(ob ? min(X(D) + 4, W - 24) : X(D) + 11, max(Y(s.P) - (ob ? 14 : 8), 14), vat(s.P), `k ob t-m${ob ? " sr" : ""}`);
    vstavi(graf, W, 230, a, `Moč za trenje v odvisnosti od premera. Pri ${D} mm je ${vat(s.P)}, pri 50 mm ${vat(P0)}.`);
  };

  const slika = () => {
    if (!cev.clientWidth) return;
    const tek = TEKOCINE[vrsta];
    const D = +drs.value;
    const s = racun(D, tek);
    const z = racun(D0, tek);
    slikaCevi(D, s);
    slikaGrafa(D, s, tek);
    el.querySelector("output").textContent = `${D} mm`;
    drs.setAttribute("aria-valuetext", `${D} milimetrov`);
    el.querySelectorAll("[data-t]").forEach((b) => b.setAttribute("aria-pressed", b.dataset.t === vrsta));
    m("v", `${st(s.v, 2)} m/s`);
    m("re", `${st(s.re < 10000 ? s.re : Math.round(s.re / 1000) * 1000).replace(".", "\u202f")}, ${s.lam ? "laminarno" : s.prehod ? "prehodno" : "turbulentno"}`);
    m("f", st(s.f, 4));
    m("p", vat(s.P));
    const sirsa = D > D0;
    const k = (r) => krat(max(r, 1 / r));
    const prvi =
      D === D0
        ? `Izhodišče: ${vat(s.P)} pri 50 mm.`
        : `Cev je ${st(max(D / D0, D0 / D), 2).replace(/,?0+$/, "")}-krat ${sirsa ? "širša" : "ožja"}: hitrost je ${k(s.v / z.v)}, moč ${k(s.P / z.P)} ${sirsa ? "manjša" : "večja"}.`;
    const drugi = s.lam
      ? "Tok je laminaren, f je obratno sorazmeren z Re."
      : s.prehod
        ? "Prehodno območje: tok je nezanesljiv in moč je le ocena. Projektant se mu izogne."
        : D === D0
          ? "Tok je turbulenten."
          : "Tok ostaja turbulenten, f se skoraj ne spremeni.";
    el.querySelector(".stanje").textContent = `${prvi} ${drugi}`;
  };

  drs.addEventListener("input", slika);
  el.querySelectorAll("[data-t]").forEach((b) =>
    b.addEventListener("click", () => {
      vrsta = b.dataset.t;
      slika();
    }),
  );
  let sir = 0;
  new ResizeObserver(() => {
    const w = cev.clientWidth;
    if (!w || w === sir) return;
    sir = w;
    slika();
  }).observe(el.querySelector(".oder"));
};
