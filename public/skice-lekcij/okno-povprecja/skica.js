// Interaktivna skica lekcije o Fourierovi transformaciji: drseče povprečje bruma cos(2πt/20 ms) čez okno dolžine T.
// Povprečje v oknu s sredino t je sin(x)/x · cos ωt, x = ωT/2 = πT/20 (formula iz 1. razdelka).
const { sin, cos, PI, abs, min, max, round } = Math;
const PERIODA = 20;
const RAZPON = 60; // čas od −60 do 60 ms
const MEJA = 30; // sredina okna od −30 do 30 ms, da je najdaljše okno še na sliki

const st = (v, d) => {
  const s = v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d });
  return /[1-9]/.test(s) ? s.replace("-", "−") : s.replace(/[-−]/, "");
};
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const brum = (t) => cos((2 * PI * t) / PERIODA);
const faktor = (d) => (d === 0 ? 1 : sin((PI * d) / PERIODA) / ((PI * d) / PERIODA));

export const SKICE = {};

SKICE.brum = (root) => {
  const el = root.querySelector(".skica");
  const [potek, krivulja] = el.querySelectorAll(".oder svg");
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let t0 = 0;
  let W = 0;
  const H = 250;
  const X = (t) => 32 + ((t + RAZPON) / (2 * RAZPON)) * (W - 32 - 14);
  const Y = (y) => 100 - y * 72;
  const pot = (f, od, do_, x, y) => {
    let d = "";
    for (let i = 0; i <= 240; i++) {
      const t = od + ((do_ - od) * i) / 240;
      d += `${i ? "L" : "M"}${r2(x(t))} ${r2(y(f(t)))}`;
    }
    return d;
  };

  // Plast s sliko se riše znova, ročaj ostane isti element (sicer bi med potegom izgubil fokus in kazalec).
  potek.innerHTML = `<g></g><g class="rocaj" tabindex="0" role="slider" aria-label="Sredina okna v milisekundah" aria-valuemin="${-MEJA}" aria-valuemax="${MEJA}"><rect class="cilj" x="-24" y="-24" width="48" height="48"/><circle class="gumb" r="15"/><path class="pusc" d="M-4 -5l-5 5l5 5M4 -5l5 5l-5 5"/></g>`;
  const [plast, rocaj] = potek.children;

  const risiPotek = (d) => {
    const f = faktor(d);
    const [l, r] = [t0 - d / 2, t0 + d / 2];
    let s = "";
    for (const y of [-1, 0, 1]) s += `<path class="mr" d="M${X(-RAZPON)} ${Y(y)}H${r2(X(RAZPON))}"/>` + T(26, Y(y) + 4.5, st(y, 0), "de mu");
    const ploskev = (g) => `${pot(g, l, r, X, Y)}L${r2(X(r))} ${Y(0)}L${r2(X(l))} ${Y(0)}Z`;
    s += `<path class="plus" d="${ploskev((t) => max(brum(t), 0))}"/><path class="minus" d="${ploskev((t) => min(brum(t), 0))}"/>`;
    s += `<path class="os" d="M${X(-RAZPON)} ${Y(0)}H${r2(X(RAZPON))}"/><path class="kr" d="${pot(brum, -RAZPON, RAZPON, X, Y)}"/>`;
    s += `<path class="izh" d="${pot((t) => f * brum(t), -RAZPON, RAZPON, X, Y)}"/>`;
    // Znaka + in − v dovolj široke dele okna.
    for (let k = -8; k <= 8; k++) {
      const a = max(l, k * 10 - 5);
      const b = min(r, k * 10 + 5);
      if (X(b) - X(a) > 13) s += T(X((a + b) / 2), Y(k % 2 ? -0.32 : 0.32) + 5, k % 2 ? "−" : "+", "sr k ob");
    }
    s += `<path class="okno" d="M${r2(X(l))} ${Y(1.2)}V${Y(-1.2)}M${r2(X(r))} ${Y(1.2)}V${Y(-1.2)}M${r2(X(t0))} ${Y(0)}V202"/>`;
    s += `<circle class="pika" cx="${r2(X(t0))}" cy="${r2(Y(f * brum(t0)))}" r="6"/>`;
    for (const t of [-60, -40, -20, 0, 20, 40, 60]) s += T(X(t), 246, st(t, 0), "sr");
    s += T(X(RAZPON), 18, "čas v ms", "de mu ob");
    potek.setAttribute("viewBox", `0 0 ${W} ${H}`);
    potek.setAttribute("height", H);
    plast.innerHTML = s;
    rocaj.setAttribute("transform", `translate(${r2(X(t0))} 212)`);
    rocaj.setAttribute("aria-valuenow", String(t0));
    rocaj.setAttribute("aria-valuetext", `sredina okna ${st(t0, 0)} ms, povprečje ${st(f * brum(t0), 3)}`);
  };

  const risiFaktor = (d) => {
    const h = 180;
    const x = (t) => 40 + (t / 60) * (W - 40 - 14);
    const y = (v) => 106 - v * 90;
    let s = "";
    for (const v of [0, 0.5, 1]) s += `<path class="mr" d="M${x(0)} ${y(v)}H${r2(x(60))}"/>` + T(34, y(v) + 4.5, st(v, v % 1 ? 1 : 0), "de mu");
    s += `<path class="os" d="M${x(0)} ${y(0)}H${r2(x(60))}"/><path class="kr" d="${pot(faktor, 0, 60, x, y)}"/>`;
    for (const t of [0, 10, 20, 30, 40, 50, 60]) s += T(x(t), 146, st(t, 0), "sr");
    s += T(x(30), 170, "dolžina okna T (ms)", "sr");
    s += `<path class="okno" d="M${r2(x(d))} ${y(0)}V${r2(y(faktor(d)))}"/><circle class="pika" cx="${r2(x(d))}" cy="${r2(y(faktor(d)))}" r="7"/>`;
    s += T(x(60), y(0.75) + 4.5, "pod osjo: obrnjen brum", "de mu");
    krivulja.setAttribute("viewBox", `0 0 ${W} ${h}`);
    krivulja.setAttribute("height", h);
    krivulja.innerHTML = s;
    krivulja.setAttribute("aria-label", `Faktor v odvisnosti od dolžine okna. Pri ${d} ms je ${st(faktor(d), 3)}; ničle so pri 20, 40 in 60 ms.`);
  };

  const slika = () => {
    if (!W) return;
    const d = +drs.value;
    const f = faktor(d);
    risiPotek(d);
    risiFaktor(d);
    drs.setAttribute("aria-valuetext", `${d} ms`);
    m("t", `${d} ms`);
    m("n", st(d / PERIODA, 2));
    m("f", st(f, 3));
    m("v", st(brum(t0), 3));
    m("p", st(f * brum(t0), 3));
    el.querySelector(".stanje").textContent =
      d % PERIODA === 0
        ? "Brum izgine: v oknu je celo število period."
        : f < 0
          ? `Ostane ${st(abs(f) * 100, 0)} % bruma, a obrnjen: vrhovi so tam, kjer so bile doline.`
          : `Ostane ${st(f * 100, 0)} % bruma, vrhovi so na istem mestu.`;
  };

  const premakni = (t) => {
    t0 = max(-MEJA, min(MEJA, round(t)));
    slika();
  };
  let zamik = null;
  const cas = (e) => {
    const b = potek.getBoundingClientRect();
    return (((e.clientX - b.left) * W) / b.width - 32) / ((W - 46) / (2 * RAZPON)) - RAZPON;
  };
  rocaj.addEventListener("pointerdown", (e) => {
    rocaj.setPointerCapture(e.pointerId);
    zamik = t0 - cas(e);
  });
  rocaj.addEventListener("pointermove", (e) => zamik !== null && premakni(cas(e) + zamik));
  for (const d of ["pointerup", "pointercancel"]) rocaj.addEventListener(d, () => (zamik = null));
  rocaj.addEventListener("keydown", (e) => {
    const k = { ArrowLeft: t0 - 1, ArrowDown: t0 - 1, ArrowRight: t0 + 1, ArrowUp: t0 + 1, PageDown: t0 - 5, PageUp: t0 + 5, Home: -MEJA, End: MEJA }[e.key];
    if (k === undefined) return;
    e.preventDefault();
    premakni(k);
  });
  drs.addEventListener("input", slika);

  new ResizeObserver(() => {
    const w = potek.clientWidth;
    if (w && w !== W) {
      W = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
