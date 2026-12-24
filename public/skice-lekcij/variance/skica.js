// Interaktivna skica lekcije o analizi variance: tri skupine po pet sadik (podatki iz razlage). Povprečja in raztros
// učenec spreminja, srednja kvadrata in F so izračunani iz meritev, p-vrednost je pri 2 in 12 stopnjah natančna.
const { max, min, round } = Math;
const IMENA = ["A", "B", "C"];
const ZACETEK = [12, 15, 13];
const ODKLONI = [-2, -1, 0, 1, 2]; // meritve v razlagi: povprečje in ±1, ±2
const K = 3;
const N = K * ODKLONI.length;
const F_KRIT = 3.89;
const [OD, DO] = [6, 20];
const [YA, YB] = [0, 26];

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const st0 = (v) => st(v, v % 1 ? 1 : 0);
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const pov = (a) => a.reduce((s, x) => s + x, 0) / a.length;

const anova = (skupine) => {
  const skupno = pov(skupine.flat());
  const msb = skupine.reduce((s, g) => s + g.length * (pov(g) - skupno) ** 2, 0) / (K - 1);
  const msw = skupine.reduce((s, g) => s + g.reduce((v, y) => v + (y - pov(g)) ** 2, 0), 0) / (N - K);
  const F = msb / msw;
  return { skupno, msb, msw, F, p: (1 + ((K - 1) * F) / (N - K)) ** (-(N - K) / 2) };
};

export const SKICE = {};

SKICE["dva-vira"] = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const ozadje = svg.querySelector(".ozadje");
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const mu = [...ZACETEK];
  const H = 270;
  const Y = (y) => H - 34 - ((y - YA) / (YB - YA)) * (H - 34 - 24);
  let W = 0;
  const X = (i) => 40 + ((i + 0.5) / K) * (W - 40 - 12);

  const rocaji = IMENA.map((ime, i) => {
    const g = document.createElementNS("http://www.w3.org/2000/svg", "g");
    g.setAttribute("class", "rocaj");
    for (const [k, v] of Object.entries({ tabindex: 0, role: "slider", "aria-label": `Povprečje skupine ${ime}`, "aria-orientation": "vertical", "aria-valuemin": OD, "aria-valuemax": DO })) g.setAttribute(k, v);
    g.innerHTML = '<rect class="prijem" x="-38" y="-22" width="92" height="44"/><path class="pov" d="M-26 0H26"/><circle class="gumb" cx="32" cy="0" r="10"/>';
    svg.append(g);
    const nastavi = (v) => {
      mu[i] = max(OD, min(DO, round(v * 2) / 2));
      slika();
    };
    let zamik = null;
    const visina = (e) => {
      const r = svg.getBoundingClientRect();
      return YA + ((H - 34 - ((e.clientY - r.top) / r.height) * H) / (H - 34 - 24)) * (YB - YA);
    };
    g.addEventListener("pointerdown", (e) => {
      g.setPointerCapture(e.pointerId);
      zamik = mu[i] - visina(e);
    });
    g.addEventListener("pointermove", (e) => zamik !== null && nastavi(visina(e) + zamik));
    for (const k of ["pointerup", "pointercancel"]) g.addEventListener(k, () => (zamik = null));
    g.addEventListener("keydown", (e) => {
      const d = { ArrowUp: 0.5, ArrowRight: 0.5, ArrowDown: -0.5, ArrowLeft: -0.5, PageUp: 2, PageDown: -2, Home: OD - mu[i], End: DO - mu[i] }[e.key];
      if (d === undefined) return;
      e.preventDefault();
      nastavi(mu[i] + d);
    });
    return g;
  });

  const slika = () => {
    if (!W) return;
    const c = +drs.value;
    const skupine = mu.map((v) => ODKLONI.map((o) => v + c * o));
    const { skupno, msb, msw, F, p } = anova(skupine);
    let a = "";
    for (const y of [0, 5, 10, 15, 20, 25]) a += `<path class="mr" d="M40 ${r2(Y(y))}H${W - 12}"/>` + T(33, Y(y) + 4.5, y, "de mu");
    a += T(8, 14, "višina (cm)", "mu");
    a += `<path class="skupno" d="M40 ${r2(Y(skupno))}H${W - 12}"/>`;
    skupine.forEach((g, i) => {
      a += `<path class="razpon" d="M${r2(X(i))} ${r2(Y(g[0]))}V${r2(Y(g[4]))}"/>`;
      for (const y of g) a += `<circle class="pika" cx="${r2(X(i))}" cy="${r2(Y(y))}" r="4.5"/>`;
      a += T(X(i), H - 10, `${IMENA[i]}: ${st0(mu[i])} cm`, "sr k");
      rocaji[i].setAttribute("transform", `translate(${r2(X(i))} ${r2(Y(mu[i]))})`);
      rocaji[i].setAttribute("aria-valuenow", mu[i]);
      rocaji[i].setAttribute("aria-valuetext", `${st0(mu[i])} cm`);
    });
    ozadje.innerHTML = a;
    const enota = max(msb, msw);
    el.querySelector(".med").style.width = `${(100 * msb) / enota}%`;
    el.querySelector(".znotraj").style.width = `${(100 * msw) / enota}%`;
    m("r", `${st(c, c % 0.5 ? 2 : c % 1 ? 1 : 0)}\u00a0×\u00a0začetni`);
    m("b", st(msb, 2));
    m("w", st(msw, 2));
    m("f", st(F, 2));
    m("p", p < 0.001 ? "< 0,001" : st(p, 3));
    m("s", `${st(skupno, 2)} cm`);
    drs.setAttribute("aria-valuetext", `${st(c, 2)}-kratnik`);
    el.querySelector(".stanje").textContent =
      msb < 1e-9
        ? "Povprečja so enaka: med skupinami ni razpršenosti, F je 0."
        : F >= F_KRIT
          ? `F presega 3,89: H₀ zavrnemo. Povprečja se razlikujejo bolj, kot bi pričakovali po naključju.`
          : `F je pod 3,89: H₀ ne zavrnemo. ${F < 1 ? "Razlike povprečij so manjše od običajnega nihanja." : "Tolikšne razlike lahko nastanejo tudi po naključju."}`;
  };
  drs.addEventListener("input", slika);
  el.querySelector("button").addEventListener("click", () => {
    ZACETEK.forEach((v, i) => (mu[i] = v));
    drs.value = 1;
    slika();
  });

  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (!w || w === W) return;
    W = w;
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    slika();
  }).observe(el.querySelector(".oder"));
};
