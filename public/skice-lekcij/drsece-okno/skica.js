// Interaktivna skica lekcije o Fourierovi transformaciji: drseče povprečje čez okno T nad brumom cos(ωt), 50 Hz.
// Povprečje je H(ω)·cos(ωt), H = sin(ωT/2)/(ωT/2); desni graf kaže H kot funkcijo frekvence in točko pri 50 Hz.
const { PI, sin, cos, abs, min, max, round } = Math;
const BRUM = 0.05; // nihajev na milisekundo (50 Hz)
const TMAX = 40; // polovica časovne osi v ms
const FMAX = 150; // Hz
const odziv = (f, T) => {
  const z = PI * f * T;
  return abs(z) < 1e-9 ? 1 : sin(z) / z;
};

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;

const stanje = (t, cela, h) => {
  if (cela) return `V oknu ${{ 1: "je natanko 1 nihaj", 2: "sta natanko 2 nihaja", 3: "so natanko 3 nihaji" }[t / 20]}. Vrhovi in doline se izničijo, brum izgine.`;
  if (t < 20) return "Okno zajame manj kot en nihaj. Vrh v sredini prevlada, zato je povprečje na isti strani kot brum.";
  if (h < 0) return `${t < 40 ? "Dolini ob robovih prevladata nad vrhom v sredini." : "Okno je še daljše, a doline spet prevladajo nad vrhovi."} Brum ostane, in to obrnjen: kjer je bil vrh, je zdaj dolina.`;
  return "Vrhovi spet malo prevladajo nad dolinama. Brum se vrne, tokrat neobrnjen in šibkejši.";
};

/** Dolžina okna, ki jo nastavi ročaj, ima isti korak kot drsnik (0,5 ms). */
export const naKorak = (ms, korak) => round(ms / korak) * korak;

export const SKICE = {};

SKICE.brum = (root) => {
  const el = root.querySelector(".skica");
  const svgs = [...el.querySelectorAll(".oder svg")];
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const H = 250;
  const L = 34;
  const D = 18;
  const Xt = (t, W) => L + ((t + TMAX) / (2 * TMAX)) * (W - L - D);
  const Y = (v) => 30 + ((1.15 - v) / 2.3) * (H - 30 - 40);

  const krivulja = (f, X, od, do_, n) => {
    let d = "";
    for (let i = 0; i <= n; i++) {
      const t = od + ((do_ - od) * i) / n;
      d += `${i ? "L" : "M"}${r1(X(t))} ${Y(f(t)).toFixed(1)}`;
    }
    return d;
  };
  const vstavi = (svg, a, W, opis) => {
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.setAttribute("aria-label", opis);
    svg.innerHTML = a;
  };

  const vCasu = (t, h) => {
    const W = svgs[0].clientWidth;
    const X = (x) => Xt(x, W);
    const c = (x) => cos(2 * PI * BRUM * x);
    let a = "";
    for (const v of [-1, 0, 1]) a += `<path class="mr" d="M${L} ${r1(Y(v))}H${W - D}"/>` + T(L - 6, Y(v) + 4.5, st(v, 0), "de mu");
    a += `<rect class="okno" x="${r1(X(-t / 2))}" y="${r1(Y(1.15))}" width="${r1(X(t / 2) - X(-t / 2))}" height="${r1(Y(-1.15) - Y(1.15))}"/>`;
    const ploscina = (g) => `${krivulja(g, X, -t / 2, t / 2, 200)}L${r1(X(t / 2))} ${r1(Y(0))}L${r1(X(-t / 2))} ${r1(Y(0))}Z`;
    a += `<path class="plus" d="${ploscina((x) => max(0, c(x)))}"/><path class="minus" d="${ploscina((x) => min(0, c(x)))}"/>`;
    a += `<path class="brum" d="${krivulja(c, X, -TMAX, TMAX, 320)}"/><path class="izhod" d="${krivulja((x) => h * c(x), X, -TMAX, TMAX, 320)}"/>`;
    a += `<circle class="tocka" cx="${r1(X(0))}" cy="${r1(Y(h))}" r="6"/>`;
    for (const s of [-1, 1]) {
      const x = r1(X((s * t) / 2));
      const y = r1(Y(-0.72));
      a += `<circle class="rocaj" cx="${x}" cy="${y}" r="11"/><path class="puscica" d="M${r1(x - s * 2)} ${r1(y - 4.5)}l${s * 4.5} 4.5l${-s * 4.5} 4.5"/>`;
    }
    a += `<path class="os" d="M${L} ${r1(Y(-1.15))}H${W - D}"/>`;
    for (const x of [-40, -20, 0, 20, 40]) a += T(X(x) + (x === 40 ? 4 : 0), Y(-1.15) + 17, st(x, 0), "sr");
    a += T(W - D, H - 6, "t (ms)", "de mu");
    a += `<path class="brum" d="M${L} 14h20"/>` + T(L + 25, 18.5, "brum") + `<path class="izhod" d="M${L + 78} 14h20"/>` + T(L + 103, 18.5, "povprečje", "k");
    vstavi(svgs[0], a, W, `Brum in okno od ${st(-t / 2, 2)} do ${st(t / 2, 2)} ms. Povprečje niha s faktorjem ${st(h, 3)}.`);
  };

  const vSpektru = (t, h) => {
    const W = svgs[1].clientWidth;
    const X = (f) => L + (f / FMAX) * (W - L - D);
    let a = "";
    for (const v of [-1, 0, 1]) a += `<path class="mr" d="M${L} ${r1(Y(v))}H${W - D}"/>` + T(L - 6, Y(v) + 4.5, st(v, 0), "de mu");
    a += `<path class="os" d="M${L} ${r1(Y(0))}H${W - D}"/>`;
    a += `<path class="nav" d="M${r1(X(50))} ${r1(Y(1.15))}V${r1(Y(-1.15))}"/>` + T(X(50) + 7, Y(-0.95), "brum: 50 Hz", "ob");
    a += `<path class="odziv" d="${krivulja((f) => odziv(f / 1000, t), X, 0, FMAX, 400)}"/>`;
    for (let k = 1; (1000 * k) / t <= FMAX; k++) a += `<circle class="nicla" cx="${r1(X((1000 * k) / t))}" cy="${r1(Y(0))}" r="3.6"/>`;
    a += `<path class="krak" d="M${r1(X(50))} ${r1(Y(0))}V${r1(Y(h))}"/><circle class="tocka" cx="${r1(X(50))}" cy="${r1(Y(h))}" r="7"/>`;
    a += T(X(50) + 12, Y(h) + (h < 0 ? 20 : -10), st(h, 3), "k ob");
    for (const f of [0, 50, 100, 150]) a += T(X(f) + (f === 150 ? 2 : 0), Y(-1.15) + 17, f, "sr");
    a += `<path class="os" d="M${L} ${r1(Y(-1.15))}H${W - D}"/>` + T(W - D, H - 6, "frekvenca (Hz)", "de mu") + T(6, 18.5, "faktor H", "mu");
    vstavi(svgs[1], a, W, `Odziv okna po frekvenci od 0 do 150 Hz; prva ničla je pri ${st(1000 / t, 1)} Hz, pri 50 Hz je faktor ${st(h, 3)}.`);
  };

  const slika = () => {
    const t = +drs.value;
    const cela = t % 20 === 0;
    const h = cela ? 0 : odziv(BRUM, t);
    m("T", `${st(t, t % 1 ? 1 : 0)} ms`);
    m("per", st(t * BRUM, 3).replace(/0$/, ""));
    m("f", cela ? "0" : st(h, 3));
    m("ost", cela ? "nič" : `${st(abs(h) * 100, 0)} %${h < 0 ? ", obrnjen" : ""}`);
    m("nic", `${st(1000 / t, 1)} Hz`);
    drs.setAttribute("aria-valuetext", `${st(t, t % 1 ? 1 : 0)} milisekund`);
    el.querySelector(".stanje").textContent = stanje(t, cela, h);
    if (!svgs[0].clientWidth) return;
    vCasu(t, h);
    vSpektru(t, h);
  };
  const nastavi = (t) => {
    drs.value = t;
    slika();
  };

  drs.addEventListener("input", slika);
  for (const b of el.querySelectorAll("button[data-t]")) b.addEventListener("click", () => nastavi(b.dataset.t));

  // Rob okna sledi prstu; okno ostane simetrično okoli časa 0.
  const svg = svgs[0];
  let vlece = null; // odmik prsta od roba v točkah, da okno ob prijemu ne skoči
  const polozaj = (e) => {
    const r = svg.getBoundingClientRect();
    const sredina = L + (r.width - L - D) / 2;
    const rob = (+drs.value / 2 / (2 * TMAX)) * (r.width - L - D);
    return { d: abs(e.clientX - r.left - sredina), y: e.clientY - r.top, rob, naMs: (2 * TMAX) / (r.width - L - D) };
  };
  const PRIJEM = 24;
  const obRobu = (q) => abs(q.d - q.rob) <= PRIJEM;
  const premakni = (e) => {
    const q = polozaj(e);
    nastavi(naKorak((q.d - vlece) * q.naMs * 2, +drs.step));
  };
  // Na ročaju prst premika okno v vse smeri, drugod po sliki navpični poteg pomika stran (touch-action: pan-y).
  svg.addEventListener(
    "touchstart",
    (e) => {
      const q = polozaj(e.touches[0]);
      if (obRobu(q) && abs(q.y - Y(-0.72)) <= PRIJEM) e.preventDefault();
    },
    { passive: false },
  );
  svg.addEventListener("pointerdown", (e) => {
    const q = polozaj(e);
    if (e.pointerType === "touch" && !obRobu(q)) return;
    vlece = obRobu(q) ? q.d - q.rob : 0;
    svg.setPointerCapture(e.pointerId);
    // Ob prijemu roba se nič ne nariše na novo: odstranjeni ročaj ne bi več dobil dogodka touchstart.
    if (!obRobu(q)) premakni(e);
  });
  svg.addEventListener("pointermove", (e) => vlece !== null && premakni(e));
  for (const k of ["pointerup", "pointercancel"]) svg.addEventListener(k, () => (vlece = null));

  slika();
  let sir = 0;
  new ResizeObserver(() => {
    const w = svgs[0].clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
