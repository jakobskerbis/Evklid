// Interaktivna skica lekcije o interpolaciji in aproksimaciji: učenec eni od petih meritev palice iz uvoda doda napako
// in primerja odziv Lagrangeovega polinoma in premice najmanjših kvadratov. Obe napovedi sta vsoti »utež · meritev«.
const XI = [1, 2, 3, 4, 5];
const YI = [72, 138, 213, 279, 352];
const X6 = 6;

const st = (v, d = 0) => (Math.abs(v) < 0.5 * 10 ** -d ? 0 : v).toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const predznak = (v, d = 0) => (v > 0 ? "+" : "") + st(v, d);
const krajse = (v) => st(v, Math.abs(v - Math.round(v)) < 1e-9 ? 0 : 1);
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

/** Lagrangeov bazni polinom L_i(x). */
const utezPolinoma = (i, x) => XI.reduce((p, xj, j) => (j === i ? p : (p * (x - xj)) / (XI[i] - xj)), 1);
/** Utež i-te meritve v premici najmanjših kvadratov: 1/N + (x − x̄)(x_i − x̄) / Σ(x_j − x̄)². */
const SREDINA = XI.reduce((a, b) => a + b) / XI.length;
const RAZPRSENOST = XI.reduce((s, x) => s + (x - SREDINA) ** 2, 0);
const utezPremice = (i, x) => 1 / XI.length + ((x - SREDINA) * (XI[i] - SREDINA)) / RAZPRSENOST;
const vsota = (utez, y, x) => y.reduce((s, v, i) => s + v * utez(i, x), 0);

export const SKICE = {};

SKICE.palica = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const drs = el.querySelector("input");
  const gumbi = [...el.querySelectorAll("[data-i]")];
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let izb = 2;

  const slika = () => {
    const W = svg.clientWidth;
    if (!W) return;
    const d = +drs.value;
    const y = YI.map((v, i) => (i === izb ? v + d : v));
    const H = W < 500 ? 300 : 340;
    const X = (x) => 44 + (x / X6) * (W - 44 - 74);
    const Y = (v) => H - 42 - ((v + 50) / 650) * (H - 42 - 24);
    const pot = (utez, yy) => {
      let s = "";
      for (let i = 0; i <= 120; i++) s += `${i ? "L" : "M"}${r2(X((X6 * i) / 120))} ${r2(Y(vsota(utez, yy, (X6 * i) / 120)))}`;
      return s;
    };
    const p = vsota(utezPolinoma, y, X6);
    const k = vsota(utezPremice, y, X6);
    let a = "";
    for (let v = 0; v <= 600; v += 100) a += `<path class="mr" d="M${X(0)} ${r2(Y(v))}H${r2(X(X6))}"/>` + T(38, Y(v) + 4.5, st(v), "de mu");
    a += `<path class="os" d="M${X(0)} ${r2(Y(0))}H${r2(X(X6))}"/><path class="meja" d="M${r2(X(X6))} ${r2(Y(0))}V${r2(Y(600))}"/>`;
    if (d) {
      a += `<path class="prej" d="${pot(utezPolinoma, YI)}"/><path class="prej" d="${pot(utezPremice, YI)}"/>`;
      a += `<path class="skok" d="M${r2(X(X6))} ${r2(Y(vsota(utezPolinoma, YI, X6)))}V${r2(Y(p))}"/>`;
    }
    a += `<path class="kr" d="${pot(utezPremice, y)}"/><path class="nor" d="${pot(utezPolinoma, y)}"/>`;
    y.forEach((v, i) => (a += `<circle class="${i === izb ? "izb" : "tocka"}" cx="${r2(X(XI[i]))}" cy="${r2(Y(v))}" r="${i === izb ? 6 : 4.5}"/>`));
    a += `<circle class="t-nor" cx="${r2(X(X6))}" cy="${r2(Y(p))}" r="4.5"/><circle class="t-kr" cx="${r2(X(X6))}" cy="${r2(Y(k))}" r="4.5"/>`;
    // Napisa ob desnem robu se ne smeta prekrivati, tudi ko se napovedi skoraj ujemata.
    const sredina = (Y(p) + Y(k)) / 2;
    const razmik = Math.max(9, Math.abs(Y(p) - Y(k)) / 2);
    const gor = p >= k ? -1 : 1;
    a += T(X(X6) + 10, sredina + gor * razmik + 4.5, "polinom", "k t-nor") + T(X(X6) + 10, sredina - gor * razmik + 4.5, "premica", "k t-kr");
    for (let x = 0; x <= X6; x++) a += T(X(x), H - 26, st(x), "sr");
    a += T(8, 14, "napetost (MPa)", "mu") + T(X(X6), H - 7, "raztezek (v tisočinkah)", "de");
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = a;

    const up = utezPolinoma(izb, X6);
    const uk = utezPremice(izb, X6);
    svg.setAttribute("aria-label", `Pet meritev napetosti, polinom in premica. Pri raztezku 6 napove polinom ${st(p)}, premica ${st(k, 1)} MPa.`);
    gumbi.forEach((g, i) => g.setAttribute("aria-pressed", String(i === izb)));
    drs.setAttribute("aria-valuetext", `${predznak(d)} MPa`);
    m("d", `${predznak(d)} MPa`);
    m("p", `${st(p)} MPa`);
    m("k", `${st(k, 1)} MPa`);
    m("up", krajse(up));
    m("uk", krajse(uk));
    el.querySelector(".stanje").textContent = d
      ? `Napaka ${predznak(d)} MPa pri raztezku ${XI[izb]}: napoved polinoma se spremeni za ${predznak(up * d)} MPa, napoved premice za ${predznak(uk * d, Number.isInteger(r2(uk * d)) ? 0 : 1)} MPa.`
      : "Brez dodane napake: polinom napove 482 MPa, premica 421,1 MPa.";
  };
  drs.addEventListener("input", slika);
  gumbi.forEach((g, i) =>
    g.addEventListener("click", () => {
      izb = i;
      slika();
    }),
  );

  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
