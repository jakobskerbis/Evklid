// Interaktivna skica lekcije o korelaciji in regresiji: sedem let (padavine, širina letnice) iz 1. točke Razlage.
// Učenec premico nastavi z ročajema; vsote so izračunane iz istih podatkov kot v lekciji (S_yy = 1,60, najmanj 0,48).
const { abs, min, max, round } = Math;
const TOCKE = [[150, 1.4], [200, 1.4], [250, 2.2], [300, 1.8], [350, 2.4], [400, 2], [450, 2.8]];
const SX = 300;
const SYY = 1.6;
const XL = 110;
const XD = 490;
const KORAK = 0.02;
const OD = 0.8;
const DO = 3.2;

const st = (v, d) => (abs(v) < 0.5 * 10 ** -d ? 0 : v).toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

export const SKICE = {};

SKICE.premica = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const rocaj = (ime) =>
    `<g class="prijem" tabindex="0" role="slider" aria-orientation="vertical" aria-valuemin="${OD}" aria-valuemax="${DO}" aria-label="${ime}"><circle r="24" fill="transparent"/><circle class="krog" r="13"/><path class="pus" d="M-4 -3L0 -7L4 -3M-4 3L0 7L4 3"/></g>`;
  svg.innerHTML = `<g></g>${rocaj("Levi konec premice")}${rocaj("Desni konec premice")}`;
  const slikaG = svg.firstChild;
  const rocaja = [...svg.querySelectorAll(".prijem")];
  const kon = [2, 2]; // višini premice pri XL in XD
  let g = null;

  const slika = () => {
    const W = svg.clientWidth;
    if (!W) return;
    const H = 330;
    const X = (x) => 40 + ((x - 80) / 440) * (W - 40 - 10);
    const Y = (y) => H - 44 - ((y - 0.6) / 2.8) * (H - 44 - 24);
    g = { ky: Y(0) - Y(1) };
    const b = (kon[1] - kon[0]) / (XD - XL);
    const a = kon[0] - b * XL;
    const f = (x) => a + b * x;
    let s = "";
    for (const y of [1, 1.5, 2, 2.5, 3]) s += `<path class="mr" d="M40 ${r2(Y(y))}H${W - 10}"/>` + T(34, Y(y) + 4.5, st(y, 1), "de mu");
    let sse = 0;
    let vsota = 0;
    let navor = 0;
    let daljice = "";
    let tocke = "";
    for (const [x, y] of TOCKE) {
      const e = y - f(x);
      sse += e * e;
      vsota += e;
      navor += (x - SX) * e;
      const h = abs(e) * g.ky;
      s += `<rect class="kv${e < 0 ? " neg" : ""}" x="${r2(x < SX ? X(x) : X(x) - h)}" y="${r2(min(Y(y), Y(f(x))))}" width="${r2(h)}" height="${r2(h)}"/>`;
      daljice += `<path class="ost" d="M${r2(X(x))} ${r2(Y(y))}V${r2(Y(f(x)))}"/>`;
      tocke += `<circle class="toc" cx="${r2(X(x))}" cy="${r2(Y(y))}" r="5.5"/>`;
    }
    s += `<path class="kr" d="M${r2(X(XL))} ${r2(Y(kon[0]))}L${r2(X(XD))} ${r2(Y(kon[1]))}"/>${daljice}${tocke}`;
    s += `<path class="os" d="M40 ${H - 44}H${W - 10}"/>`;
    for (const x of [100, 200, 300, 400, 500]) s += T(X(x), H - 27, x, "sr");
    s += T(8, 14, "širina letnice (mm)", "mu") + T(W - 10, H - 7, "padavine (mm)", "de");
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    slikaG.innerHTML = s;
    rocaja.forEach((r, i) => {
      r.setAttribute("transform", `translate(${r2(X(i ? XD : XL))} ${r2(Y(kon[i]))})`);
      r.setAttribute("aria-valuenow", r2(kon[i]));
      r.setAttribute("aria-valuetext", `${st(kon[i], 2)} mm, vsota kvadratov ${st(sse, 2)}`);
    });
    m("sse", st(sse, 2));
    m("e", st(vsota, 2));
    m("p", `${st(a, 2)} ${b < 0 ? "−" : "+"} ${st(abs(b), 4)}x`);
    m("r", st(1 - sse / SYY, 2));
    const visina = abs(vsota) < 0.02 ? "" : vsota > 0 ? "v povprečju leži prenizko" : "v povprečju leži previsoko";
    const strmina = abs(navor) < 2 ? "" : navor > 0 ? "je premalo strma" : "je prestrma";
    el.querySelector(".stanje").textContent =
      sse < 0.485
        ? "Zaokroženo je to najmanjša možna vsota, 0,48. Zadnje točke ta premica ne zadene."
        : `Vsota se še lahko zmanjša: premica ${[visina, strmina].filter(Boolean).join(" in ") || "je že skoraj prava"}.`;
  };

  const nastavi = (i, y) => {
    kon[i] = min(DO, max(OD, round(y / KORAK) * KORAK));
    slika();
  };
  rocaja.forEach((r, i) => {
    let vleka = null;
    r.addEventListener("pointerdown", (ev) => {
      if (ev.button) return;
      ev.preventDefault();
      r.setPointerCapture(ev.pointerId);
      r.focus({ preventScroll: true });
      vleka = { id: ev.pointerId, y: ev.clientY, v: kon[i] };
    });
    r.addEventListener("pointermove", (ev) => vleka?.id === ev.pointerId && nastavi(i, vleka.v - (ev.clientY - vleka.y) / g.ky));
    const konec = (ev) => vleka?.id === ev.pointerId && (vleka = null);
    r.addEventListener("pointerup", konec);
    r.addEventListener("pointercancel", konec);
    r.addEventListener("keydown", (ev) => {
      const d = { ArrowUp: 1, ArrowRight: 1, ArrowDown: -1, ArrowLeft: -1, PageUp: 10, PageDown: -10 }[ev.key];
      if (!d) return;
      ev.preventDefault();
      nastavi(i, kon[i] + d * KORAK);
    });
  });
  const premica = (a, b) => {
    kon[0] = a + b * XL;
    kon[1] = a + b * XD;
    slika();
  };
  el.querySelector('[data-g="krajni"]').addEventListener("click", () => premica(0.7, 1.4 / 300));
  el.querySelector('[data-g="naj"]').addEventListener("click", () => premica(0.8, 0.004));

  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
