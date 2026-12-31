// Interaktivna skica lekcije o interpolaciji in aproksimaciji: pet meritev napetosti iz uvoda, polinom največ četrte stopnje
// skoznje in premica najmanjših kvadratov. Učenec popravi posamezno meritev za največ 10 MPa.
const { round, min, max, abs } = Math;
const MERITVE = [72, 138, 213, 279, 352]; // MPa pri raztezkih 1 … 5 (v tisočinkah)
const VOZLI = [1, 2, 3, 4, 5];
const NAJ = 10;

const st = (v, d = 0) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const r1 = (v) => round(v * 10) / 10 || 0;
const predznak = (v, d = 0) => (v > 0 ? "+" : "") + st(v, d);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

/** Lagrangeov polinom skozi vseh pet točk. */
export const polinom = (y, x) => VOZLI.reduce((s, xi, i) => s + y[i] * VOZLI.reduce((l, xj) => (xj === xi ? l : (l * (x - xj)) / (xi - xj)), 1), 0);
/** Premica najmanjših kvadratov: [začetna vrednost, naklon]. */
const premica = (y) => {
  const n = VOZLI.length;
  const s = (f) => VOZLI.reduce((v, x, i) => v + f(x, y[i]), 0);
  const c1 = (n * s((x, v) => x * v) - s((x) => x) * s((_, v) => v)) / (n * s((x) => x * x) - s((x) => x) ** 2);
  return [(s((_, v) => v) - c1 * s((x) => x)) / n, c1];
};

export const SKICE = {};

SKICE.napaka = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const [slikaG, rocajiG] = svg.querySelectorAll("g[data-g]");
  const gumb = (g) => el.querySelector(`button[data-g="${g}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let d = [0, 0, 0, 0, 0];

  const H = 526;
  const X = (x) => 40 + (x / 6.25) * (svg.clientWidth - 40 - 8);
  const Y = (y) => 24 + ((800 - y) / 1050) * 296;
  const SRED = 440; // višina popravka 0
  const KORAK = 4.2; // slikovnih pik na MPa pri popravku
  const V = (v) => SRED - v * KORAK;

  const krivulja = (y) => {
    let a = "";
    for (let i = 0; i <= 120; i++) a += `${i ? "L" : "M"}${r2(X(i / 20))} ${r2(Y(polinom(y, i / 20)))}`;
    return a;
  };
  const crta = ([a, b]) => `M${r2(X(0))} ${r2(Y(a))}L${r2(X(6))} ${r2(Y(a + 6 * b))}`;

  rocajiG.innerHTML = VOZLI.map(
    (x) => `<g class="prijem" tabindex="0" role="slider" aria-orientation="vertical" aria-valuemin="${-NAJ}" aria-valuemax="${NAJ}" aria-label="Popravek meritve pri raztezku ${x} v MPa"><circle r="22" fill="transparent"/><circle class="krog" r="12"/><path class="pus" d="M-3.5 -2.5L0 -6L3.5 -2.5M-3.5 2.5L0 6L3.5 2.5"/></g>`
  ).join("");

  const slika = () => {
    if (!svg.clientWidth) return;
    const y = MERITVE.map((v, i) => v + d[i]);
    const c = premica(y);
    const c0 = premica(MERITVE);
    const desno = X(6.25);
    let a = "";
    for (const v of [-200, 0, 200, 400, 600, 800]) a += `<path class="${v ? "mr" : "os"}" d="M${X(0)} ${r2(Y(v))}H${r2(desno)}"/>` + T(34, Y(v) + 4.5, st(v), "de mu");
    for (const x of [0, 6]) a += `<path class="meja" d="M${r2(X(x))} ${Y(800)}V${Y(-250)}"/>`;
    a += `<path class="prej" d="${krivulja(MERITVE)}"/><path class="prej" d="${crta(c0)}"/>`;
    a += `<path class="pre" d="${crta(c)}"/><path class="pol" d="${krivulja(y)}"/>`;
    y.forEach((v, i) => (a += `<circle class="toc" cx="${r2(X(VOZLI[i]))}" cy="${r2(Y(v))}" r="4.5"/>`));
    for (const x of [0, 6]) {
      const p = Y(polinom(y, x));
      const q = Y(c[0] + c[1] * x);
      a += `<path class="polk" d="M${r2(X(x))} ${r2(p - 6)}l6 6l-6 6l-6 -6Z"/><circle class="prek" cx="${r2(X(x))}" cy="${r2(q)}" r="5"/>`;
    }
    a += T(6, 13, "napetost (MPa)", "mu");
    // Imeni v prostih kotih grafa z vzorcem črte, da ju ne prekrije nobena lega krivulj.
    const lx = X(0) + 14;
    a += `<path class="pol" d="M${r2(lx)} ${Y(700)}h26"/>` + T(lx + 33, Y(700) + 4.5, "polinom največ 4. stopnje", "k ob");
    a += `<path class="pre" d="M${r2(lx)} ${Y(620)}h26"/>` + T(lx + 33, Y(620) + 4.5, "premica", "k ob");
    for (const x of [0, 1, 2, 3, 4, 5, 6]) a += T(X(x), Y(-250) + 15, x, "sr");
    a += T(desno, Y(-250) + 31, "raztezek (v tisočinkah)", "de mu");
    a += T(6, V(NAJ) - 23, "popravek meritve (MPa)", "mu");
    VOZLI.forEach((x, i) => {
      a += `<path class="tir" d="M${r2(X(x))} ${V(NAJ)}V${V(-NAJ)}"/><path class="os" d="M${r2(X(x) - 8)} ${SRED}h16"/>`;
      a += T(X(x), H - 10, predznak(d[i]), "sr k");
    });
    a += T(34, V(NAJ) + 4.5, "+10", "de mu") + T(34, SRED + 4.5, "0", "de mu") + T(34, V(-NAJ) + 4.5, "−10", "de mu");
    svg.setAttribute("viewBox", `0 0 ${svg.clientWidth} ${H}`);
    svg.setAttribute("height", H);
    slikaG.innerHTML = a;
    [...rocajiG.children].forEach((g, i) => {
      g.setAttribute("transform", `translate(${r2(X(VOZLI[i]))} ${r2(V(d[i]))})`);
      g.setAttribute("aria-valuenow", d[i]);
      g.setAttribute("aria-valuetext", `${predznak(d[i])} MPa, meritev je ${st(y[i])} MPa`);
    });

    const premik = {};
    for (const x of [0, 6]) {
      const p = polinom(y, x);
      const q = c[0] + c[1] * x;
      premik[`p${x}`] = r1(p - polinom(MERITVE, x));
      premik[`q${x}`] = r1(q - c0[0] - c0[1] * x);
      m(`p${x}`, st(r1(p)));
      m(`q${x}`, st(r1(q), 1));
    }
    for (const k of ["p0", "p6", "q0", "q6"]) m(`d${k}`, `premik ${premik[k] ? predznak(premik[k], k[0] === "q" ? 1 : 0) : "0"}`);
    const spremenjene = VOZLI.filter((_, i) => d[i]);
    const i = spremenjene[0] - 1;
    const kaj =
      spremenjene.length === 1
        ? `Meritev pri ${spremenjene[0]} je za ${abs(d[i])} MPa ${d[i] > 0 ? "višja" : "nižja"}.`
        : `Popravljene so meritve pri ${spremenjene.slice(0, -1).join(", ")} in ${spremenjene.at(-1)}.`;
    el.querySelector(".stanje").textContent = spremenjene.length
      ? `${kaj} Napoved pri 6 se po polinomu premakne za ${predznak(premik.p6)} MPa, po premici za ${premik.q6 ? predznak(premik.q6, 1) : "0"} MPa.`
      : "Meritve so take kot v tabeli. Polinom pri 6 napove 482 MPa, premica 421,1 MPa.";
    gumb("zacetek").disabled = !spremenjene.length;
  };

  const nastavi = (i, v) => {
    const n = min(NAJ, max(-NAJ, round(v))) || 0;
    if (n === d[i]) return;
    d[i] = n;
    slika();
  };
  const kje = (e) => {
    const r = svg.getBoundingClientRect();
    const k = svg.clientWidth / r.width;
    return { x: (e.clientX - r.left) * k, y: (e.clientY - r.top) * k };
  };
  let vlece = null;
  // touch-action na delih SVG ne zadošča: brez tega brskalnik poteg s prstom prekine in pomakne stran.
  rocajiG.addEventListener("touchstart", (e) => e.preventDefault(), { passive: false });
  rocajiG.addEventListener("pointerdown", (e) => {
    if (!e.target.closest(".prijem") || vlece) return;
    // Prijemne ploskve sosednjih krogov se na ozkem zaslonu dotikajo: velja najbližji.
    const q = kje(e);
    const r = VOZLI.map((x, i) => (X(x) - q.x) ** 2 + (V(d[i]) - q.y) ** 2);
    const i = r.indexOf(min(...r));
    vlece = { id: e.pointerId, i, dy: V(d[i]) - q.y };
    rocajiG.setPointerCapture(e.pointerId);
    rocajiG.children[i].focus({ preventScroll: true });
    e.preventDefault();
  });
  rocajiG.addEventListener("pointermove", (e) => {
    if (vlece?.id === e.pointerId) nastavi(vlece.i, (SRED - kje(e).y - vlece.dy) / KORAK);
  });
  const spusti = (e) => vlece?.id === e.pointerId && (vlece = null);
  rocajiG.addEventListener("pointerup", spusti);
  rocajiG.addEventListener("pointercancel", spusti);
  rocajiG.addEventListener("keydown", (e) => {
    const i = [...rocajiG.children].indexOf(e.target.closest(".prijem"));
    const k = { ArrowUp: 1, ArrowRight: 1, ArrowDown: -1, ArrowLeft: -1, PageUp: 5, PageDown: -5, Home: -2 * NAJ, End: 2 * NAJ }[e.key];
    if (i < 0 || !k) return;
    e.preventDefault();
    nastavi(i, d[i] + k);
  });
  gumb("izmenicno").addEventListener("click", () => {
    d = [NAJ, -NAJ, NAJ, -NAJ, NAJ];
    slika();
  });
  gumb("zacetek").addEventListener("click", () => {
    d = [0, 0, 0, 0, 0];
    slika();
  });

  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
