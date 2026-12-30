// Interaktivna skica lekcije o numeričnem integriranju: trapezno in Simpsonovo pravilo nad istimi pasovi, napaki v
// logaritemskem merilu. Funkciji sta iz Naloge 1 (gorenje zaboja, MW in minute) in Naloge 3 (√x).
const { exp, sqrt, abs, log2, log10, floor, min } = Math;
const NAJ = 32;
const FUNKCIJE = [
  { f: (t) => t * exp(-t), b: 2, I: 1 - 3 * exp(-2), ymax: 0.42, osY: [0, 0.1, 0.2, 0.3, 0.4], osX: [0, 0.5, 1, 1.5, 2], imeX: "čas (min)", imeY: "moč (MW)" },
  { f: sqrt, b: 1, I: 2 / 3, ymax: 1.1, osY: [0, 0.2, 0.4, 0.6, 0.8, 1], osX: [0, 0.2, 0.4, 0.6, 0.8, 1], imeX: "x", imeY: "√x" },
];
const OPAZI = [
  "<b>Opazi:</b> napaka trapezov se zmanjša približno 4-krat, napaka parabol približno 16-krat. Na drugem grafu imata zato črti različna naklona: to je red metode.",
  "<b>Opazi:</b> obe napaki se zmanjšata le približno 3-krat, parabolam višji red ne pomaga. Koren ima pri 0 neomejene odvode, zato izreka o napaki zanj ne veljata.",
];
const LEGENDA = "<small>Temneje osenčeno na prvem grafu: del ploščine, ki ga trapezi zgrešijo. Drugi graf ima obe osi v logaritemskem merilu: vsaka črta navzdol pomeni desetkrat manjšo napako.</small>";

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const NAD = "⁰¹²³⁴⁵⁶⁷⁸⁹";
const deset = (e) => `10${e < 0 ? "⁻" : ""}${NAD[abs(e)]}`;
const znanstveno = (v) => {
  let e = floor(log10(v));
  if (+(v / 10 ** e).toFixed(1) >= 10) e++;
  return `${st(v / 10 ** e, 1)} · ${deset(e)}`;
};
const krat = (v) => `${st(v, 1)}-krat`;

const trapezno = ({ f, b }, n) => {
  let s = (f(0) + f(b)) / 2;
  for (let i = 1; i < n; i++) s += f((b * i) / n);
  return (s * b) / n;
};
const simpson = ({ f, b }, n) => {
  if (n % 2) return null;
  let s = f(0) + f(b);
  for (let i = 1; i < n; i++) s += (i % 2 ? 4 : 2) * f((b * i) / n);
  return (s * b) / (3 * n);
};

export const SKICE = {};

SKICE.napaka = (root) => {
  const el = root.querySelector(".skica");
  const svgs = [...el.querySelectorAll(".oder svg")];
  const drs = el.querySelector("input");
  const pol = el.querySelector('[data-g="pol"]');
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const H = 244;
  let g = 0;
  // Že preizkusena števila pasov: napake se na drugem grafu odkrivajo sproti, da ima učenec kaj napovedati.
  const videni = FUNKCIJE.map(() => new Set([2, 4]));

  const napaki = (n) => {
    const F = FUNKCIJE[g];
    const s = simpson(F, n);
    return { t: abs(F.I - trapezno(F, n)), s: s === null ? null : abs(F.I - s) };
  };

  const graf = (svg, a, ime) => {
    svg.setAttribute("viewBox", `0 0 ${svg.clientWidth} ${H}`);
    svg.setAttribute("height", H);
    svg.setAttribute("aria-label", ime);
    svg.innerHTML = a;
  };

  const levi = (n) => {
    const F = FUNKCIJE[g];
    const W = svgs[0].clientWidth;
    const X = (x) => 38 + (x / F.b) * (W - 38 - 14);
    const Y = (y) => H - 40 - (y / F.ymax) * (H - 40 - 26);
    const h = F.b / n;
    const pot = (f, od, do_, kosov) => {
      let d = "";
      for (let i = 0; i <= kosov; i++) {
        // Gosteje ob levem robu, kjer je koren najbolj strm.
        const x = od + (do_ - od) * (i / kosov) ** 2;
        d += `${i ? "L" : "M"}${r2(X(x))} ${r2(Y(f(x)))}`;
      }
      return d;
    };
    let a = "";
    for (const y of F.osY) a += `<path class="mr" d="M${X(0)} ${r2(Y(y))}H${r2(X(F.b))}"/>` + T(32, Y(y) + 4.5, st(y, y ? 1 : 0), "de mu");
    let lom = "";
    for (let i = n; i >= 0; i--) lom += `L${r2(X(i * h))} ${r2(Y(F.f(i * h)))}`;
    a += `<path class="trap" d="M${r2(X(F.b))} ${Y(0)}${lom}L${X(0)} ${Y(0)}Z"/>`;
    a += `<path class="vrzel" d="${pot(F.f, 0, F.b, 160)}${lom}Z"/>`;
    let pasovi = "";
    for (let i = 1; i <= n; i++) pasovi += `M${r2(X(i * h))} ${Y(0)}V${r2(Y(F.f(i * h)))}`;
    a += `<path class="pas" d="${pasovi}"/><path class="lom" d="M${lom.slice(1)}"/>`;
    a += `<path class="kr" d="${pot(F.f, 0, F.b, 160)}"/>`;
    // Parabola skozi tri točke vsakega para pasov; pri lihem n zadnji pas ostane brez para.
    let par = "";
    for (let i = 0; i + 2 <= n; i += 2) {
      const [y0, y1, y2] = [0, 1, 2].map((j) => F.f((i + j) * h));
      par += pot((x) => {
        const u = x / h - i - 1;
        return y1 + ((y2 - y0) / 2) * u + ((y0 - 2 * y1 + y2) / 2) * u * u;
      }, i * h, (i + 2) * h, 24);
    }
    a += `<path class="par" d="${par}"/>`;
    if (n <= 16) for (let i = 0; i <= n; i++) a += `<circle class="toc" cx="${r2(X(i * h))}" cy="${r2(Y(F.f(i * h)))}" r="${n > 8 ? 2.5 : 3.5}"/>`;
    a += `<path class="os" d="M${X(0)} ${Y(0)}H${r2(X(F.b))}"/>`;
    for (const x of F.osX) a += T(X(x), Y(0) + 17, st(x, x % 1 ? 1 : 0), "sr");
    a += T(6, 14, F.imeY, "mu") + T(X(F.b), H - 6, F.imeX, "de mu");
    const lx = X(F.b) - 128;
    a += `<path class="lom" d="M${r2(lx)} ${Y(F.ymax * 0.28)}h24"/>` + T(lx + 31, Y(F.ymax * 0.28) + 4.5, "trapezi", "k ob");
    a += `<path class="par" d="M${r2(lx)} ${Y(F.ymax * 0.16)}h24"/>` + T(lx + 31, Y(F.ymax * 0.16) + 4.5, "parabole", "k ob");
    graf(svgs[0], a, `Krivulja, pod njo ${n} trapezov${n % 2 ? "; zadnji pas nima para za parabolo" : ` in parabole nad pari pasov`}.`);
  };

  const desni = (n) => {
    const W = svgs[1].clientWidth;
    const X = (k) => 44 + ((log2(k) + 0.15) / 5.3) * (W - 44 - 12);
    const Y = (e) => 26 + ((-log10(e)) / 7) * (H - 40 - 26);
    let a = "";
    for (let e = 0; e >= -7; e--) a += `<path class="mr" d="M44 ${r2(Y(10 ** e))}H${W - 12}"/>` + T(38, Y(10 ** e) + 4.5, e ? deset(e) : "1", "de mu");
    for (const k of [1, 2, 4, 8, 16, 32]) a += T(X(k), H - 23, k, "sr");
    const vsi = [...videni[g]].sort((p, q) => p - q).map((k) => ({ k, ...napaki(k) }));
    const spojena = (kljuc) => vsi.filter((v) => v[kljuc] !== null).map((v, i) => `${i ? "L" : "M"}${r2(X(v.k))} ${r2(Y(v[kljuc]))}`).join("");
    a += `<path class="lom" d="${spojena("t")}"/><path class="par" d="${spojena("s")}"/>`;
    const krog = (k, e, r) => `<circle class="zt" cx="${r2(X(k))}" cy="${r2(Y(e))}" r="${r}"/>`;
    const romb = (k, e, r) => `<path class="zs" d="M${r2(X(k))} ${r2(Y(e) - r)}l${r} ${r}l${-r} ${r}l${-r} ${-r}Z"/>`;
    for (const v of vsi) a += krog(v.k, v.t, 3) + (v.s === null ? "" : romb(v.k, v.s, 4));
    const z = napaki(n);
    a += krog(n, z.t, 6.5) + (z.s === null ? "" : romb(n, z.s, 8));
    a += `<path class="os" d="M44 ${Y(1e-7)}H${W - 12}"/>` + T(6, 14, "napaka", "mu") + T(W - 12, H - 6, "število pasov n", "de mu");
    a += krog(1.15, 10 ** -5.4, 5) + T(X(1.15) + 12, Y(10 ** -5.4) + 4.5, "trapezi", "k ob") + romb(1.15, 10 ** -6.3, 6) + T(X(1.15) + 12, Y(10 ** -6.3) + 4.5, "parabole", "k ob");
    graf(svgs[1], a, `Napaki v logaritemskem merilu za n = ${vsi.map((v) => v.k).join(", ")}.`);
  };

  const slika = () => {
    if (!svgs[0].clientWidth) return;
    const n = +drs.value;
    const F = FUNKCIJE[g];
    videni[g].add(n);
    levi(n);
    desni(n);
    const z = napaki(n);
    m("n", n);
    m("t", `${st(trapezno(F, n), 5)}`);
    m("s", z.s === null ? "n ni sod" : `${st(simpson(F, n), 5)}`);
    m("et", znanstveno(z.t));
    m("es", z.s === null ? "–" : znanstveno(z.s));
    drs.setAttribute("aria-valuetext", `${n}`);
    pol.disabled = 2 * n > NAJ;
    let s;
    if (n % 2) s = `Pri n = ${n} Simpsonovo pravilo ne gre: ${n === 1 ? "en pas nima para" : "zadnji pas ostane brez para"}. Število pasov mora biti sodo.`;
    else {
      const p = napaki(n / 2);
      s = `Pol manjši korak kot pri n = ${n / 2}: napaka trapezov je manjša ${krat(p.t / z.t)}, `;
      s += p.s === null ? `za parabole pa primerjave ni, ker ${n / 2} ni sodo število.` : `napaka parabol ${krat(p.s / z.s)}.`;
    }
    el.querySelector(".stanje").textContent = s;
    el.querySelector(".opazi").innerHTML = OPAZI[g] + LEGENDA.replace("</small>", g ? "</small>" : " Vrednosti in napaki so v MW·min.</small>");
  };

  drs.addEventListener("input", slika);
  pol.addEventListener("click", () => {
    drs.value = min(NAJ, 2 * drs.value);
    slika();
  });
  const izbira = [...el.querySelectorAll("button[data-f]")];
  izbira.forEach((b, i) =>
    b.addEventListener("click", () => {
      g = i;
      izbira.forEach((x, j) => x.setAttribute("aria-pressed", j === i));
      drs.value = 4;
      slika();
    })
  );

  let sir = 0;
  new ResizeObserver(() => {
    const w = svgs[0].clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
