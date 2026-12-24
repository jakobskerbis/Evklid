// Interaktivna skica lekcije o numeričnem integriranju: napaki T_n in S_n za e^x (tabela v Razlagi) in √x (Naloga 3).
// Vse vrednosti so izračunane s formulama iz lekcije in točnim integralom.
const { exp, sqrt, abs, log10, floor, E } = Math;
const N = [1, 2, 4, 8, 16];
const F = {
  exp: { f: exp, I: E - 1, od: -0.02, do_: 0.08, oznake: [0, 0.02, 0.04, 0.06, 0.08], ime: "e na x" },
  koren: { f: sqrt, I: 2 / 3, od: -0.2, do_: 0.05, oznake: [-0.2, -0.15, -0.1, -0.05, 0, 0.05], ime: "koren iz x" },
};

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const nad = (k) => String(k).replace(/[-\d]/g, (c) => (c === "-" ? "⁻" : "⁰¹²³⁴⁵⁶⁷⁸⁹"[c]));
const znan = (v) => {
  const k = floor(log10(v));
  return `${st(v / 10 ** k, 1)} · 10${nad(k)}`;
};

const trapezno = (f, n) => {
  let s = (f(0) + f(1)) / 2;
  for (let i = 1; i < n; i++) s += f(i / n);
  return s / n;
};
const simpson = (f, n) => {
  let s = f(0) + f(1);
  for (let i = 1; i < n; i++) s += (i % 2 ? 4 : 2) * f(i / n);
  return s / (3 * n);
};
/** Premica skozi krajišči pasu, v katerem je x. */
const premica = (f, n, x) => {
  const i = Math.min(floor(x * n), n - 1);
  const u = x * n - i;
  return f(i / n) * (1 - u) + f((i + 1) / n) * u;
};
/** Parabola skozi tri točke para pasov, v katerem je x. */
const parabola = (f, n, x) => {
  const i = 2 * Math.min(floor((x * n) / 2), n / 2 - 1);
  const u = x * n - i - 1;
  const [a, b, c] = [f(i / n), f((i + 1) / n), f((i + 2) / n)];
  return b + ((c - a) / 2) * u + ((a - 2 * b + c) / 2) * u * u;
};

export const SKICE = {};

SKICE.razpolovitev = (root) => {
  const el = root.querySelector(".skica");
  const svgs = [...el.querySelectorAll(".oder svg")];
  const drs = el.querySelector("input");
  const gumbi = [...el.querySelectorAll("button[data-f]")];
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let kljuc = "exp";
  const H = 236;

  const platno = (svg, a, W) => {
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = a;
  };

  const slika = () => {
    const { f, I, od, do_, oznake, ime } = F[kljuc];
    const k = +drs.value;
    const n = N[k];
    const napT = N.map((x) => abs(I - trapezno(f, x)));
    const napS = N.map((x) => (x > 1 ? abs(I - simpson(f, x)) : NaN));

    // Odstopanje približka od funkcije; merilo je pri vseh n enako.
    let W = svgs[0].clientWidth;
    if (!W) return;
    const X = (x) => 48 + x * (W - 48 - 16);
    const Y = (y) => H - 40 - ((y - od) / (do_ - od)) * (H - 40 - 16);
    let a = "";
    for (const y of oznake) a += `<path class="mr" d="M${X(0)} ${r2(Y(y))}H${r2(X(1))}"/>` + T(42, Y(y) + 4.5, st(y, y ? 2 : 0), "de mu");
    const pot = (g) => {
      let d = "";
      // Na kvadratno zgoščeni mreži je strmi začetek pri korenu narisan natančno; vozlišča pasov so vključena.
      const xs = [...Array.from({ length: 401 }, (_, i) => (i / 400) ** 2), ...Array.from({ length: n }, (_, i) => i / n)].sort((p, q) => p - q);
      for (const x of xs) d += `${d ? "L" : "M"}${r2(X(x))} ${r2(Y(g(x) - f(x)))}`;
      return d;
    };
    const dT = pot((x) => premica(f, n, x));
    a += `<path class="pas" d="${dT}Z"/>`;
    for (let i = 1; i < n; i++) a += `<path class="meja" d="M${r2(X(i / n))} ${r2(Y(0) - 5)}V${r2(Y(0) + 5)}"/>`;
    a += `<path class="os" d="M${X(0)} ${r2(Y(0))}H${r2(X(1))}"/><path class="t" d="${dT}"/><path class="s" d="${pot((x) => parabola(f, n, x))}"/>`;
    for (const x of [0, 0.5, 1]) a += T(X(x), H - 22, st(x, x % 1 ? 1 : 0), "sr");
    a += T(X(1), H - 5, "x", "de i");
    platno(svgs[0], a, W);
    svgs[0].setAttribute("aria-label", `Odstopanje približka od funkcije ${ime} pri ${n} pasovih. Premice odstopajo v eno smer, parabole precej manj.`);

    // Napaka v logaritemskem merilu: ravna črta, naklon pokaže red.
    W = svgs[1].clientWidth;
    const U = (i) => 52 + ((i - 1) / 3) * (W - 52 - 48) + 8;
    const V = (v) => 16 + ((-1 - log10(v)) / 6) * (H - 40 - 16);
    a = "";
    for (let e = -1; e >= -7; e--) a += `<path class="mr" d="M52 ${r2(V(10 ** e))}H${W - 16}"/>` + T(46, V(10 ** e) + 4.5, `10${nad(e)}`, "de mu");
    for (let i = 1; i <= 4; i++) a += T(U(i), H - 22, N[i], "sr");
    a += T(W - 16, H - 5, "število pasov n", "de");
    const vrsta = (nap, c, znak) => {
      let d = "";
      let z = "";
      for (let i = 1; i <= k; i++) {
        const [x, y] = [r2(U(i)), r2(V(nap[i]))];
        d += `${d ? "L" : "M"}${x} ${y}`;
        z += znak(x, y);
      }
      return `<path class="${c}" d="${d}"/>${z}`;
    };
    a += vrsta(napT, "t", (x, y) => `<circle class="pt" cx="${x}" cy="${y}" r="5"/>`);
    a += vrsta(napS, "s", (x, y) => `<rect class="ps" x="${x - 5}" y="${y - 5}" width="10" height="10"/>`);
    const [yt, ys] = [V(napT[k]), V(napS[k])];
    a += T(U(k) + 11, (ys - yt < 18 ? yt - 5 : yt) + 4.5, `T<tspan dy="3" font-size="12">${n}</tspan>`, "k ob t-t");
    a += T(U(k) + 11, (ys - yt < 18 ? ys + 5 : ys) + 4.5, `S<tspan dy="3" font-size="12">${n}</tspan>`, "k ob t-s");
    platno(svgs[1], a, W);
    svgs[1].setAttribute("aria-label", `Napaka v logaritemskem merilu do n = ${n}: trapezno ${znan(napT[k])}, Simpsonovo ${znan(napS[k])}.`);

    drs.setAttribute("aria-valuetext", `n = ${n}`);
    for (const x of ["n", "n1", "n2"]) m(x, n);
    m("t", znan(napT[k]));
    m("s", znan(napS[k]));
    m("ft", k > 1 ? `${st(napT[k - 1] / napT[k], 1)}-krat` : "–"); // pri n = 2 učenec šele napoveduje
    m("fs", k > 1 ? `${st(napS[k - 1] / napS[k], 1)}-krat` : "–");
    el.querySelector(".stanje").textContent =
      kljuc === "exp"
        ? k === 1
          ? "Dva pasova: Simpson je že zdaj precej natančnejši."
          : "Trapezno se izboljša približno 4-krat, Simpson približno 16-krat: Simpsonova črta pada dvakrat strmeje."
        : k === 1
          ? "Največje odstopanje je tik ob 0, kjer je graf korena navpičen."
          : "Obe napaki se zmanjšata manj kot 3-krat. Izrek tu ne velja, ker odvodi ob 0 niso omejeni.";
  };

  drs.addEventListener("input", slika);
  for (const g of gumbi)
    g.addEventListener("click", () => {
      kljuc = g.dataset.f;
      for (const x of gumbi) x.setAttribute("aria-pressed", x === g);
      slika();
    });

  let sir = 0;
  new ResizeObserver(() => {
    const w = svgs[0].clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
