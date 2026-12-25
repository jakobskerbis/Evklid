// Interaktivna skica lekcije o sistemih diferencialnih enačb: x′ = −x + 2y, y′ = 2x − y (podjetji A in B).
// Začetek (x₀, y₀) = a(1, 1) + b(1, −1); rešitev je a·eᵗ(1, 1) + b·e⁻³ᵗ(1, −1).
const { abs, atan2, exp, hypot, max, min, PI, round } = Math;
const R = 6; // fazna ravnina sega od −6 do 6
const NAJ = 3; // največji začetni odmik
const KORAK = 0.5;

const st = (v, d = 2) => (abs(v) < 0.5 / 10 ** d ? 0 : v).toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const kr = (v) => v.toLocaleString("sl-SI").replace("-", "−"); // začetek je večkratnik 0,5
const okl = (v) => (st(v)[0] === "−" ? `(${st(v)})` : st(v));
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;

const stanje = (a, b) => {
  if (!a && !b) return "Obe podjetji sta natanko po načrtu in taki ostaneta.";
  if (!a) return "Začetek je na premici y = −x. Dela ob (1, 1) ni, zato se obe odstopanji umirita. Najmanjši premik s premice to pokvari.";
  const kam = `obe odstopanji ${a > 0 ? "rasteta nad načrt" : "padata pod načrt"}`;
  if (!b) return `Začetek je na premici y = x. Dela ob (1, −1) ni, točka ostane na premici: ${kam}.`;
  return `Del ob (1, −1) hitro izgine, del ob (1, 1) pa raste. Zato na koncu ${kam}.`;
};

export const SKICE = {};

SKICE.razstavitev = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const g = (k) => el.querySelector(`[data-g="${k}"]`);
  const drs = el.querySelector("input");
  const rocaj = g("zac");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let zac = { x: 3, y: 1 };
  let W = 0;
  const e = () => (W - 24) / (2 * R); // pik na enoto
  const X = (v) => r1(W / 2 + v * e());
  const Y = (v) => r1(W / 2 - v * e());

  /** Puščica iz izhodišča do (x, y); zelo kratka ostane brez konice. */
  const puscica = (x, y, k, crtkana) => {
    const d = hypot(x, y) * e();
    if (d < 1) return "";
    const kot = r1((atan2(-y, x) * 180) / PI);
    const c = min(9, d * 0.6);
    return `<g transform="translate(${X(0)} ${Y(0)}) rotate(${kot})"><path class="${k}${crtkana ? " crt" : ""}" d="M0 0H${r1(d - (crtkana ? 2 : 0))}"/><path class="${k}" d="M${r1(d - c)} ${r1(-c * 0.6)}L${r1(d)} 0L${r1(d - c)} ${r1(c * 0.6)}"/></g>`;
  };

  const slika = () => {
    const t = +drs.value;
    const a0 = (zac.x + zac.y) / 2;
    const b0 = (zac.x - zac.y) / 2;
    const del = (s) => [a0 * exp(s), b0 * exp(-3 * s)];
    const tocka = (s) => {
      const [p, q] = del(s);
      return [p + q, p - q];
    };
    const [a, b] = del(t);
    const [x, y] = tocka(t);
    if (W) {
      g("okno").setAttribute("d", `M${X(-R)} ${Y(R)}H${X(R)}V${Y(-R)}H${X(-R)}Z`);
      let s = "";
      for (const v of [-6, -4, -2, 2, 4, 6]) s += `<path class="mr" d="M${X(v)} ${Y(-R)}V${Y(R)}M${X(-R)} ${Y(v)}H${X(R)}"/>`;
      s += `<path class="smer" d="M${X(-R)} ${Y(-R)}L${X(R)} ${Y(R)}M${X(-R)} ${Y(R)}L${X(R)} ${Y(-R)}"/>`;
      s += `<path class="os" d="M${X(-R)} ${Y(0)}H${X(R)}M${X(0)} ${Y(-R)}V${Y(R)}"/>`;
      for (const v of [-4, -2, 2, 4]) s += T(X(v), Y(0) + 16, st(v, 0), "sr mu ob") + T(X(0) - 6, Y(v) + 4.5, st(v, 0), "de mu ob");
      s += T(X(R) - 4, Y(0) - 7, "x", "i de k ob") + T(X(0) + 8, Y(R) + 12, "y", "i k ob");
      s += T(X(-4.9), Y(-5.6), "y = x", "mu ob") + T(X(4.9), Y(-5.6), "y = −x", "de mu ob");
      const pot = (od, do_) => {
        let d = "";
        for (let i = 0; i <= 60; i++) {
          const [u, v] = tocka(od + ((do_ - od) * i) / 60);
          d += `${i ? "L" : "M"}${X(u)} ${Y(v)}`;
        }
        return d;
      };
      s += `<g clip-path="url(#okno)"><path class="prih" d="${pot(t, 3)}"/><path class="pot" d="${pot(0, t)}"/>`;
      if (a0) {
        // Konica na prihodnjem delu poti pokaže smer gibanja.
        const c = min(0.95, t + 0.25);
        const [u, v] = tocka(c);
        const [u2, v2] = tocka(c + 0.01);
        if (c > t) s += `<path class="pus" transform="translate(${X(u)} ${Y(v)}) rotate(${r1((atan2(v - v2, u2 - u) * 180) / PI)})" d="M-6 -5L1 0L-6 5"/>`;
      }
      if (a0 && b0) s += `<path class="dop" d="M${X(a)} ${Y(a)}L${X(x)} ${Y(y)}L${X(b)} ${Y(-b)}"/>`;
      s += puscica(a, a, "pu1") + puscica(b, -b, "pu2", true);
      if (a0) s += `<circle class="zac1" cx="${X(a0)}" cy="${Y(a0)}" r="4"/>`;
      if (b0) s += `<circle class="zac2" cx="${X(b0)}" cy="${Y(-b0)}" r="4"/>`;
      s += `<circle class="zdaj" cx="${X(x)}" cy="${Y(y)}" r="6.5"/></g>`;
      svg.setAttribute("viewBox", `0 0 ${W} ${W}`);
      svg.setAttribute("height", W);
      g("slika").innerHTML = s;
      rocaj.setAttribute("transform", `translate(${X(zac.x)} ${Y(zac.y)})`);
    }
    rocaj.setAttribute("aria-valuenow", zac.x);
    rocaj.setAttribute("aria-valuetext", `x = ${kr(zac.x)}, y = ${kr(zac.y)}`);
    drs.setAttribute("aria-valuetext", `${st(t)} leta, x = ${st(x)}, y = ${st(y)}`);
    m("t", `${st(t)} leta`);
    m("a0", st(a0));
    m("b0", st(b0));
    m("fa", `× ${st(exp(t))}`);
    m("fb", `× ${st(exp(-3 * t))}`);
    m("a", st(a));
    m("b", st(b));
    m("x", `x = ${st(a)} + ${okl(b)} ≈ ${st(x)}`);
    m("y", `y = ${st(a)} − ${okl(b)} ≈ ${st(y)}`);
    el.querySelector(".stanje").textContent = stanje(a0, b0) + (max(abs(x), abs(y)) > R ? " Točka je že zunaj slike." : "");
    g("nazaj").disabled = zac.x === 3 && zac.y === 1;
  };

  const nastavi = (x, y) => {
    const v = (q) => min(NAJ, max(-NAJ, round(q / KORAK) * KORAK)) || 0;
    if (v(x) === zac.x && v(y) === zac.y) return;
    zac = { x: v(x), y: v(y) };
    slika();
  };
  const kje = (ev) => {
    const r = svg.getBoundingClientRect();
    const k = W / r.width;
    return { x: ((ev.clientX - r.left) * k - W / 2) / e(), y: (W / 2 - (ev.clientY - r.top) * k) / e() };
  };
  let vlece = null;
  // touch-action za dele SVG ni zanesljiv: brez tega bi poteg s prstom pomaknil stran.
  rocaj.addEventListener("touchstart", (ev) => ev.preventDefault(), { passive: false });
  rocaj.addEventListener("pointerdown", (ev) => {
    if (vlece) return;
    const q = kje(ev);
    vlece = { id: ev.pointerId, dx: zac.x - q.x, dy: zac.y - q.y };
    rocaj.setPointerCapture(ev.pointerId);
    rocaj.focus({ preventScroll: true });
    ev.preventDefault();
  });
  rocaj.addEventListener("pointermove", (ev) => {
    if (vlece?.id !== ev.pointerId) return;
    const q = kje(ev);
    nastavi(q.x + vlece.dx, q.y + vlece.dy);
  });
  const spusti = (ev) => vlece?.id === ev.pointerId && (vlece = null);
  rocaj.addEventListener("pointerup", spusti);
  rocaj.addEventListener("pointercancel", spusti);
  rocaj.addEventListener("keydown", (ev) => {
    const k = { ArrowUp: [0, 1], ArrowDown: [0, -1], ArrowRight: [1, 0], ArrowLeft: [-1, 0] }[ev.key];
    if (!k) return;
    ev.preventDefault();
    nastavi(zac.x + k[0] * KORAK, zac.y + k[1] * KORAK);
  });
  drs.addEventListener("input", slika);
  g("nazaj").addEventListener("click", () => nastavi(3, 1));

  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== W) {
      W = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
