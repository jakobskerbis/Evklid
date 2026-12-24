// Interaktivna skica lekcije o holomorfnih funkcijah: diferenčni količnik (f(z₀ + Δz) − f(z₀)) : Δz v točki z₀ = 2 + i
// za vse smeri koraka Δz = h e^{iθ}. Pri z² je krog okrog 2z₀ s polmerom h, pri konjugiranju enotski krog za vsak h.
const { abs, sin, cos, atan2, hypot, PI, min, round } = Math;
const Z0 = [2, 1];
const H = [0.5, 0.4, 0.3, 0.2, 0.1, 0.05, 0.02, 0.01];

const st = (v, d = 2) => (abs(v) < 0.5 * 10 ** -d ? 0 : v).toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const komp = ([a, b]) => `${st(a)} ${b <= -0.005 ? "−" : "+"} ${st(abs(b))}i`;
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

const F = {
  kvadrat: ([x, y]) => [x * x - y * y, 2 * x * y],
  konj: ([x, y]) => [x, -y],
  abs: ([x, y]) => [x * x + y * y, 0],
};
const kolicnik = (f, h, kot) => {
  const [p, q] = [h * cos(kot), h * sin(kot)];
  const [a, b] = F[f]([Z0[0] + p, Z0[1] + q]);
  const [c, d] = F[f](Z0);
  const [u, v] = [a - c, b - d];
  return [(u * p + v * q) / (h * h), (v * p - u * q) / (h * h)];
};

export const SKICE = {};

SKICE.smeri = (root) => {
  const el = root.querySelector(".skica");
  const levo = el.querySelector('[data-s="korak"]');
  const ozadje = el.querySelector('[data-s="oz"]');
  const desno = el.querySelector('[data-s="kol"]');
  const rocaj = el.querySelector(".rocaj");
  const drs = el.querySelector("input");
  const gumbi = [...el.querySelectorAll("[data-f]")];
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let f = "kvadrat";
  let stop = 0;
  let W = 400;
  const V = 300;
  const R = 92;
  const sredisce = () => [W / 2, 156];

  const opis = (h) => {
    if (f !== "kvadrat" && h > 0.1) return "Količniki različnih smeri so daleč narazen. Zmanjšaj korak: se krivulja skrči?";
    if (f === "konj") return "Krog količnikov ostane enako velik pri vsakem koraku. Limite ni, funkcija v tej točki ni odvedljiva.";
    if (f === "abs") return "Krivulja se ne skrči: realna smer gre proti 4, imaginarna proti −2i. Limite ni.";
    return h > 0.05 ? "Količniki ležijo na krogu s polmerom h okrog 4 + 2i. Zmanjšaj korak." : "Vse smeri dajejo skoraj isto število: odvod je 4 + 2i, torej 2z v točki 2 + i.";
  };

  const slika = () => {
    const h = H[+drs.value];
    const kot = (stop * PI) / 180;
    const [cx, cy] = sredisce();
    const naKrogu = (r) => [r2(cx + r * cos(kot)), r2(cy - r * sin(kot))];
    levo.setAttribute("viewBox", `0 0 ${W} ${V}`);
    const konec = naKrogu((h / H[0]) * R);
    const rob = naKrogu(R);
    ozadje.innerHTML =
      `<path class="mr" d="M${cx - R - 28} ${cy}H${cx + R + 28}M${cx} ${cy - R - 28}V${cy + R + 28}"/><circle class="krog" cx="${cx}" cy="${cy}" r="${R}"/>` +
      T(cx + R + 18, cy + 18, "realna") + T(cx + R + 18, cy + 33, "smer") + T(cx, cy - R - 32, "imaginarna smer", "sr") +
      `<path class="zarek" d="M${cx} ${cy}L${rob}"/><path class="kor" d="M${cx} ${cy}L${konec}"/><circle class="sred" cx="${cx}" cy="${cy}" r="4"/>` +
      T(cx - 10, cy + 20, "2 + i", "de ob");
    rocaj.setAttribute("transform", `translate(${rob})`);
    rocaj.setAttribute("aria-valuenow", stop);
    rocaj.setAttribute("aria-valuetext", `${stop} stopinj`);

    // Količniki: 1 enota je na obeh oseh enako dolga.
    const e = min((W - 40) / 7.2, (V - 44) / 7);
    const X = (x) => W / 2 + (x - 2) * e;
    const Y = (y) => 12 + (3.1 - y) * e;
    let a = "";
    for (let x = -1; x <= 5; x++) a += `<path class="${x ? "mr" : "os"}" d="M${r2(X(x))} ${r2(Y(3.1))}V${r2(Y(-3.9))}"/>` + T(X(x), Y(-3.9) + 16, st(x, 0), "sr mu");
    for (let y = -3; y <= 3; y++) a += `<path class="${y ? "mr" : "os"}" d="M${r2(X(-1.5))} ${r2(Y(y))}H${r2(X(5.5))}"/>` + T(X(-1.5) - 6, Y(y) + 4.5, y ? `${abs(y) === 1 ? (y < 0 ? "−" : "") : st(y, 0)}i` : "0", "de mu");
    const tocke = Array.from({ length: 360 }, (_, i) => kolicnik(f, h, (i * PI) / 180));
    const razlika = tocke.reduce((d, p, i) => tocke.slice(i + 1).reduce((n, q) => Math.max(n, hypot(p[0] - q[0], p[1] - q[1])), d), 0);
    a += `<path class="vse" d="M${tocke.map((p) => `${r2(X(p[0]))} ${r2(Y(p[1]))}`).join("L")}Z"/>`;
    const [re, im, q] = [kolicnik(f, h, 0), kolicnik(f, h, PI / 2), kolicnik(f, h, kot)];
    const [ix, iy] = [X(im[0]), Y(im[1])];
    a += `<rect class="ozn" x="${r2(X(re[0]) - 6)}" y="${r2(Y(re[1]) - 6)}" width="12" height="12"/><path class="ozn" d="M${r2(ix)} ${r2(iy - 8)}l8 14h-16z"/>`;
    a += `<circle class="izb" cx="${r2(X(q[0]))}" cy="${r2(Y(q[1]))}" r="6"/>`;
    desno.setAttribute("viewBox", `0 0 ${W} ${V}`);
    desno.innerHTML = a;
    desno.setAttribute("aria-label", `Kompleksna ravnina količnikov pri koraku ${st(h)}: realna smer ${komp(re)}, imaginarna smer ${komp(im)}, največja razlika med smermi ${st(razlika)}.`);
    drs.setAttribute("aria-valuetext", `h = ${st(h)}`);
    m("h", st(h));
    m("kot", `${stop}°`);
    m("q", komp(q));
    m("re", komp(re));
    m("im", komp(im));
    m("d", st(razlika));
    const s = el.querySelector(".stanje");
    const novo = opis(h);
    if (s.textContent !== novo) s.textContent = novo;
  };

  const nastavi = (v) => {
    stop = (((round(v / 5) * 5) % 360) + 360) % 360;
    slika();
  };
  let drzi = false;
  const izKazalca = (e) => {
    const o = levo.getBoundingClientRect();
    const [cx, cy] = sredisce();
    nastavi((atan2(cy - ((e.clientY - o.top) * V) / o.height, ((e.clientX - o.left) * W) / o.width - cx) * 180) / PI);
  };
  rocaj.addEventListener("pointerdown", (e) => {
    drzi = true;
    rocaj.setPointerCapture(e.pointerId);
  });
  rocaj.addEventListener("pointermove", (e) => drzi && izKazalca(e));
  for (const d of ["pointerup", "pointercancel"]) rocaj.addEventListener(d, () => (drzi = false));
  rocaj.addEventListener("keydown", (e) => {
    const v = { ArrowRight: stop + 5, ArrowUp: stop + 5, ArrowLeft: stop - 5, ArrowDown: stop - 5, Home: 0, End: 355 }[e.key];
    if (v === undefined) return;
    e.preventDefault();
    nastavi(v);
  });
  drs.addEventListener("input", slika);
  for (const g of gumbi)
    g.addEventListener("click", () => {
      f = g.dataset.f;
      gumbi.forEach((x) => x.setAttribute("aria-pressed", x === g));
      slika();
    });

  let sir = 0;
  new ResizeObserver(() => {
    const w = levo.clientWidth;
    if (!w || w === sir) return;
    sir = W = w;
    slika();
  }).observe(el.querySelector(".oder"));
};
