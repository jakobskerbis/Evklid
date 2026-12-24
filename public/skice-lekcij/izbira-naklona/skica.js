// Interaktivna skica lekcije o diferencialnih enačbah: en korak h = 1 za y' = −0,5y, y(0) = 8 (hlapi iz Razlage).
// Učenec sam izbere naklon koraka, nato ga primerja z Eulerjevo, Heunovo in metodo RK4 ter s pravo rešitvijo.
const { exp, abs, min, max, round, hypot } = Math;
const Y0 = 8;
const LAMBDA = 0.5;
const f = (y) => -LAMBDA * y;
const PRAVA = Y0 * exp(-LAMBDA);
const [YA, YB] = [3, 9];
const [Y_MIN, Y_MAX] = [3.5, 8];

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const ind = (c, i) => `${c}<tspan dy="3" font-size="12">${i}</tspan>`;

// Izmerjeni nakloni: [t, y, naklon], iz njih utežen naklon koraka.
const k1 = f(Y0);
const heun2 = f(Y0 + k1);
const rk2 = f(Y0 + k1 / 2);
const rk3 = f(Y0 + rk2 / 2);
const rk4 = f(Y0 + rk3);
const METODE = {
  euler: { nakloni: [[0, Y0, k1]], naklon: k1, opis: "Euler vzame samo začetni naklon −4. Ta je prestrm, ker se redčenje upočasnjuje." },
  heun: { nakloni: [[0, Y0, k1], [1, Y0 + k1, heun2]], naklon: (k1 + heun2) / 2, opis: "Heun povpreči začetni naklon −4 in naklon −2 v Eulerjevi napovedi." },
  rk4: {
    nakloni: [[0, Y0, k1], [0.5, Y0 + k1 / 2, rk2], [0.5, Y0 + rk2 / 2, rk3], [1, Y0 + rk3, rk4]],
    naklon: (k1 + 2 * rk2 + 2 * rk3 + rk4) / 6,
    opis: "RK4 uteži štiri naklone z 1, 2, 2, 1. Srednja imata dvojno težo.",
  },
};

export const SKICE = {};

SKICE.korak = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector("svg");
  const gumbi = [...el.querySelectorAll("button[data-k]")];
  const gPrava = el.querySelector("button[data-prava]");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  svg.innerHTML =
    '<g></g><g class="prijem" tabindex="0" role="slider" aria-orientation="vertical" aria-label="Približek po eni uri"><circle r="24" fill="transparent"/><circle class="krog" r="13"/><path class="pus" d="M-4 -3L0 -7L4 -3M-4 3L0 7L4 3"/></g>';
  const [risba, rocaj] = svg.children;
  rocaj.setAttribute("aria-valuemin", Y_MIN);
  rocaj.setAttribute("aria-valuemax", Y_MAX);

  let metoda = "euler"; // null: naklon je izbral učenec
  let y1 = Y0 + k1;
  let vidna = false;
  let g = null;

  const slika = () => {
    const W = svg.clientWidth;
    if (!W) return;
    const H = 340;
    const X = (t) => 40 + (t / 1.25) * (W - 40 - 14);
    const Y = (y) => H - 40 - ((y - YA) / (YB - YA)) * (H - 40 - 22);
    g = { Y, ky: Y(0) - Y(1) };
    let a = "";
    for (let y = YA; y <= YB; y++) a += `<path class="mr" d="M${X(0)} ${r2(Y(y))}H${r2(X(1.25))}"/>` + T(33, Y(y) + 4.5, y, "de mu");
    const daljica = (t, y, k, l, c) => {
      const [dx, dy] = [X(1) - X(0), -k * g.ky];
      const s = l / hypot(dx, dy);
      return `<path class="${c}" d="M${r2(t ? X(t) - dx * s : X(t))} ${r2(t ? Y(y) - dy * s : Y(y))}L${r2(X(t) + dx * s)} ${r2(Y(y) + dy * s)}"/>`;
    };
    for (let i = 0; i <= 5; i++) for (let y = 3.5; y <= 8.5; y += 1) a += daljica(0.125 + i * 0.2, y, f(y), 9, "polje");
    a += `<path class="os" d="M${X(0)} 22V${H - 40}H${r2(X(1.25))}"/><path class="mr" d="M${r2(X(1))} 22V${H - 40}"/>`;
    for (const t of [0, 0.5, 1]) a += T(X(t), H - 22, st(t, t % 1 ? 1 : 0), "sr");
    a += T(X(1.25), H - 5, "čas (h)", "de") + T(8, 13, "koncentracija y (mg/m³)", "mu");
    if (vidna) {
      let d = "";
      for (let i = 0; i <= 60; i++) d += `${i ? "L" : "M"}${r2(X((i / 60) * 1.25))} ${r2(Y(Y0 * exp((-LAMBDA * i * 1.25) / 60)))}`;
      a += `<path class="prava" d="${d}"/>`;
    }
    a += `<path class="korak" d="M${X(0)} ${r2(Y(Y0))}L${r2(X(1))} ${r2(Y(y1))}"/>`;
    if (metoda) {
      const n = METODE[metoda].nakloni;
      n.forEach(([t, y]) => {
        if (t) a += `<path class="pot" d="M${X(0)} ${r2(Y(Y0))}L${r2(X(t))} ${r2(Y(y))}"/>`;
      });
      n.forEach(([t, y, k], i) => {
        a += daljica(t, y, k, t ? 20 : 30, "nak");
        const spodaj = i === 1;
        const [x, yy, c] = t === 0 ? [X(0) + 22, Y(y) - 4, ""] : spodaj ? [X(t) - 8, Y(y) + 26, "de"] : t === 1 ? [X(t) - 8, Y(y) + 26, "de"] : [X(t) + 16, Y(y) - 8, ""];
        a += T(x, yy, `${ind("k", i + 1)}<tspan dy="-3"> = ${st(k, k % 1 ? (k * 4) % 1 ? 3 : 2 : 0)}</tspan>`, `ob t-k ${c}`);
      });
    }
    a += `<circle class="pika" cx="${X(0)}" cy="${r2(Y(Y0))}" r="5"/>`;
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    risba.innerHTML = a;
    rocaj.setAttribute("transform", `translate(${r2(X(1))} ${r2(Y(y1))})`);

    const d = metoda === "rk4" ? 4 : 2;
    const napaka = abs(y1 - PRAVA);
    rocaj.setAttribute("aria-valuenow", r2(y1));
    rocaj.setAttribute("aria-valuetext", `${st(y1, d)} miligrama na kubični meter, naklon ${st(y1 - Y0, d)}`);
    svg.setAttribute("aria-label", `Korak od koncentracije 8 do ${st(y1, d)} po eni uri${vidna ? `; prava vrednost je ${st(PRAVA, 4)}` : ""}.`);
    m("k", st(y1 - Y0, d));
    m("y", st(y1, d));
    m("e", vidna ? st(napaka, napaka < 0.01 ? 4 : 2) : "skrita");
    for (const x of gumbi) x.setAttribute("aria-pressed", x.dataset.k === metoda);
    gPrava.textContent = vidna ? "Skrij pravo rešitev" : "Pokaži pravo rešitev";
    el.querySelector(".stanje").textContent = metoda
      ? METODE[metoda].opis
      : !vidna
        ? "Tvoja napoved. Naklon naj bo nekje med začetnim in končnim."
        : napaka < 0.05
          ? "Zelo blizu: tvoj naklon je skoraj povprečni naklon prave rešitve na tem koraku."
          : y1 < PRAVA
            ? "Prestrmo: koncentracija v resnici pada vse počasneje."
            : "Prepoložno: na začetku koraka koncentracija pada hitreje.";
  };

  const nastavi = (y) => {
    metoda = null;
    y1 = min(Y_MAX, max(Y_MIN, round(y * 20) / 20));
    slika();
  };
  let vleka = null;
  rocaj.addEventListener("pointerdown", (ev) => {
    if (vleka || ev.button) return;
    ev.preventDefault();
    rocaj.setPointerCapture(ev.pointerId);
    rocaj.focus({ preventScroll: true });
    vleka = { id: ev.pointerId, y: ev.clientY, y1 };
  });
  rocaj.addEventListener("pointermove", (ev) => {
    if (vleka?.id === ev.pointerId) nastavi(vleka.y1 - (ev.clientY - vleka.y) / abs(g.ky));
  });
  const konec = (ev) => vleka?.id === ev.pointerId && (vleka = null);
  rocaj.addEventListener("pointerup", konec);
  rocaj.addEventListener("pointercancel", konec);
  rocaj.addEventListener("keydown", (ev) => {
    const d = { ArrowUp: 0.05, ArrowRight: 0.05, ArrowDown: -0.05, ArrowLeft: -0.05, PageUp: 0.5, PageDown: -0.5 }[ev.key];
    if (d) nastavi(y1 + d);
    else if (ev.key === "Home") nastavi(Y_MIN);
    else if (ev.key === "End") nastavi(Y_MAX);
    else return;
    ev.preventDefault();
  });
  for (const b of gumbi)
    b.addEventListener("click", () => {
      metoda = b.dataset.k;
      y1 = Y0 + METODE[metoda].naklon;
      slika();
    });
  gPrava.addEventListener("click", () => {
    vidna = !vidna;
    slika();
  });

  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(svg.parentElement);
};
