// Interaktivna skica lekcije o analizi variance: tri skupine po pet trgovin. Učenec premika povprečja skupin in
// množi odklone trgovin od njih; SS_B, SS_W, F in p se izračunajo iz istih petnajstih meritev kot v lekciji.
const { abs, min, max, round } = Math;
const TABELA = { A: [10, 12, 11, 13, 14], B: [14, 15, 13, 17, 16], C: [11, 13, 12, 15, 14] };
const IMENA = Object.keys(TABELA);
const povp = (t) => t.reduce((a, b) => a + b, 0) / t.length;
const POVP = IMENA.map((i) => povp(TABELA[i]));
const ODKLONI = IMENA.map((i, k) => TABELA[i].map((y) => y - POVP[k]));
const N = 15;
const D1 = IMENA.length - 1;
const D2 = N - IMENA.length;
const [MIN, MAX] = [8, 20];
const ALFA = 0.05;
// Pri dveh prostostnih stopnjah v števcu ima porazdelitev F natančen rep P(F ≥ f) = (1 + 2f/d₂)^(−d₂/2).
const rep = (f) => (1 + (D1 * f) / D2) ** (-D2 / 2);
const gostota = (f) => (1 + (D1 * f) / D2) ** (-D2 / 2 - 1);
const KRIT = (D2 / D1) * (ALFA ** (-2 / D2) - 1);

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
/** Toliko decimalk (vsaj d), da izpis vrednosti blizu meje ni enak izpisu meje: 0,0503 in 0,0496 namesto dvakrat 0,050. */
export const decimalk = (v, meja, d) => {
  while (d < 8 && v !== meja && v.toFixed(d) === meja.toFixed(d)) d++;
  return d;
};
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

/** Razcep vsote kvadratov neposredno iz meritev. */
function anova(skupine) {
  const mi = skupine.map(povp);
  const skupno = povp(skupine.flat());
  const ssb = skupine.reduce((s, t, i) => s + t.length * (mi[i] - skupno) ** 2, 0);
  const ssw = skupine.reduce((s, t, i) => s + t.reduce((a, y) => a + (y - mi[i]) ** 2, 0), 0);
  const F = ssb / D1 / (ssw / D2);
  return { skupno, ssb, ssw, F, p: rep(F) };
}

export const SKICE = {};

SKICE.trgovine = (root) => {
  const el = root.querySelector(".skica");
  const g = (k) => el.querySelector(`[data-g="${k}"]`);
  const svg = g("slika").ownerSVGElement;
  const test = g("test");
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let mu = [...POVP];
  let c = 1;

  const rocajiG = g("rocaji");
  rocajiG.innerHTML = IMENA.map(
    (i) =>
      `<g class="prijem" tabindex="0" role="slider" aria-orientation="vertical" aria-valuemin="${MIN}" aria-valuemax="${MAX}" aria-label="Povprečje skupine ${i}"><circle r="22" fill="transparent"/><circle class="krog" r="12"/><path class="pus" d="M-3.5 -2.5L0 -6L3.5 -2.5M-3.5 2.5L0 6L3.5 2.5"/></g>`,
  ).join("");
  const rocaji = [...rocajiG.children];

  const H = 300;
  const Y = (y) => H - 28 - (y / 28) * (H - 28 - 10);
  const L = 30;
  const stolpec = () => (svg.clientWidth - L - 6) / 3;
  const sredina = (i) => L + stolpec() * (i + 0.5) - 12;

  const risi = () => {
    const W = svg.clientWidth;
    if (!W) return;
    const skupine = ODKLONI.map((o, i) => o.map((e) => mu[i] + c * e));
    const a = anova(skupine);
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    const pol = min(34, stolpec() / 2 - 19);
    let s = "";
    for (let y = 0; y <= 28; y += 4) s += `<path class="mr" d="M${L} ${r2(Y(y))}H${W - 6}"/>` + T(L - 6, Y(y) + 4.5, y, "de mu");
    s += `<path class="os" d="M${L} ${Y(0)}H${W - 6}"/><path class="sk" d="M${L} ${r2(Y(a.skupno))}H${W - 6}"/>`;
    skupine.forEach((t, i) => {
      const x = sredina(i);
      const xl = r2(x - pol - 6);
      let pike = "";
      t.forEach((y, j) => {
        const px = r2(x + (j - 2) * (pol / 2.6));
        s += `<path class="od" d="M${px} ${r2(Y(mu[i]))}V${r2(Y(y))}"/>`;
        pike += `<circle class="t" cx="${px}" cy="${r2(Y(y))}" r="4.5"/>`;
      });
      const xr = x + pol + 14;
      s += `<path class="raz" d="M${xl} ${r2(Y(a.skupno))}V${r2(Y(mu[i]))}"/><path class="pov" d="M${xl} ${r2(Y(mu[i]))}H${r2(xr)}"/>${pike}`;
      s += T(L + stolpec() * (i + 0.5), H - 8, `<tspan class="k">${IMENA[i]}</tspan>: ${st(mu[i], 1)}`, "sr");
      rocaji[i].setAttribute("transform", `translate(${r2(xr)} ${r2(Y(mu[i]))})`);
      rocaji[i].setAttribute("aria-valuenow", mu[i].toFixed(1));
      rocaji[i].setAttribute("aria-valuetext", st(mu[i], 1));
    });
    g("slika").innerHTML = s;
    risiTest(a);

    const dp = decimalk(a.p, ALFA, 3);
    const pBes = a.p < 0.001 ? "< 0,001" : st(a.p, dp);
    m("c", st(c, 1));
    m("b", st(a.ssb, 2));
    m("w", st(a.ssw, 2));
    m("f", st(a.F, decimalk(a.F, KRIT, 2)));
    m("p", pBes);
    drs.setAttribute("aria-valuetext", `${st(c, 1)}-krat`);
    const ista = mu.every((v, i) => abs(v - POVP[i]) < 1e-9);
    el.querySelector(".stanje").textContent =
      a.ssb < 1e-9
        ? "Vsa povprečja so enaka, zato je F = 0 in p = 1. Domneve H₀ ne zavrnemo, naj bodo odkloni še tako majhni."
        : a.p <= ALFA
          ? "Domnevo H₀ zavrnemo: razlike med povprečji so velike v primerjavi z nihanjem znotraj skupin."
          : `${ista ? "Povprečja so ista kot v tabeli, a domneve" : "Domneve"} H₀ ne zavrnemo: tudi če velja, dobimo vsaj tolikšen F v ${st(100 * a.p, dp - 2)}\u00a0% poskusov.`;
  };

  const risiTest = (a) => {
    const W = test.clientWidth;
    test.setAttribute("viewBox", `0 0 ${W} ${H}`);
    test.setAttribute("height", H);
    const [l, d] = [12, W - 12];
    const delez = a.ssb / (a.ssb + a.ssw);
    const xm = l + delez * (d - l);
    let s = T(l, 16, `Vsota kvadratov, med skupinami ${delez > 0.995 ? "več kot 99" : st(100 * delez, 0)} %`);
    s += `<rect class="kb" x="${l}" y="24" width="${r2(xm - l)}" height="30"/><rect class="kw" x="${r2(xm)}" y="24" width="${r2(d - xm)}" height="30"/><rect class="rob" x="${l}" y="24" width="${d - l}" height="30"/>`;
    if (delez > 0) s += `<path class="os" d="M${r2(xm)} 24V54"/>`;
    if (xm - l > 38) s += T((l + xm) / 2, 43.5, "SS<tspan dy=\"3\" style=\"font-size:11px\">B</tspan>", "sr k");
    if (d - xm > 38) s += T((d + xm) / 2, 43.5, "SS<tspan dy=\"3\" style=\"font-size:11px\">W</tspan>", "sr k");
    // Gostota porazdelitve F(2, 12); vrednosti zunaj osi pokaže puščica ob desnem robu.
    const FM = 8;
    const X = (f) => l + (f / FM) * (d - l);
    const G = (v) => H - 28 - v * (H - 28 - 108);
    const F = min(a.F, FM);
    const dF = decimalk(a.F, KRIT, 2);
    const kr = (od) => {
      let p = "";
      for (let i = 0; i <= 80; i++) {
        const f = od + ((FM - od) * i) / 80;
        p += `${i ? "L" : "M"}${r2(X(f))} ${r2(G(gostota(f)))}`;
      }
      return p;
    };
    s += `<path fill="url(#rs-crte)" d="${kr(F)}V${G(0)}H${r2(X(F))}Z"/><path class="gost" d="${kr(0)}"/><path class="os" d="M${l} ${G(0)}H${d}"/>`;
    for (let f = 0; f <= FM; f += 2) s += T(X(f), H - 10, f, "sr mu");
    s += `<path class="mej" d="M${r2(X(KRIT))} ${G(0)}V${G(0.5)}"/>` + T(X(KRIT) + (a.F > KRIT ? -5 : 5), G(0.5) + 9, `meja ${st(KRIT, dF)}`, a.F > KRIT ? "ob de" : "ob");
    s += `<path class="ef" d="M${r2(X(F))} ${G(0)}V${G(1)}"/>`;
    if (a.F > FM) s += `<path class="ef" d="M${r2(d - 18)} ${G(0.7)}H${d - 2}M${d - 8} ${G(0.7) - 6}L${d - 2} ${G(0.7)}L${d - 8} ${G(0.7) + 6}"/>`;
    const desno = X(F) > W / 2;
    s += T(X(F) + (desno ? 4 : -4), G(1) - 7, `<tspan font-style="italic">F</tspan> = ${st(a.F, dF)}`, `k ob ${desno ? "de" : ""}`);
    test.innerHTML = s;
  };

  const nastavi = (i, v) => {
    mu[i] = min(MAX, max(MIN, round(v * 10) / 10));
    risi();
  };
  const vrednost = (e) => {
    const r = svg.getBoundingClientRect();
    return (Y(0) - ((e.clientY - r.top) * H) / r.height) / (Y(0) - Y(1));
  };
  let vlece = null;
  // touch-action na delih SVG ne zadošča: brez tega brskalnik poteg s prstom prekine in pomakne stran.
  rocajiG.addEventListener("touchstart", (e) => e.preventDefault(), { passive: false });
  rocajiG.addEventListener("pointerdown", (e) => {
    const i = rocaji.indexOf(e.target.closest(".prijem"));
    if (i < 0 || vlece || e.button) return;
    vlece = { id: e.pointerId, i, d: mu[i] - vrednost(e) };
    rocajiG.setPointerCapture(e.pointerId);
    rocaji[i].focus({ preventScroll: true });
    e.preventDefault();
  });
  rocajiG.addEventListener("pointermove", (e) => vlece?.id === e.pointerId && nastavi(vlece.i, vrednost(e) + vlece.d));
  const spusti = (e) => vlece?.id === e.pointerId && (vlece = null);
  rocajiG.addEventListener("pointerup", spusti);
  rocajiG.addEventListener("pointercancel", spusti);
  rocajiG.addEventListener("keydown", (e) => {
    const i = rocaji.indexOf(e.target.closest(".prijem"));
    const k = { ArrowUp: 0.1, ArrowRight: 0.1, ArrowDown: -0.1, ArrowLeft: -0.1, PageUp: 1, PageDown: -1, Home: -20, End: 20 }[e.key];
    if (i < 0 || !k) return;
    e.preventDefault();
    nastavi(i, mu[i] + k);
  });
  drs.addEventListener("input", () => {
    c = +drs.value;
    risi();
  });
  g("enaka").addEventListener("click", () => {
    const v = round(povp(mu) * 10) / 10;
    mu = mu.map(() => v);
    risi();
  });
  g("zacetek").addEventListener("click", () => {
    mu = [...POVP];
    c = 1;
    drs.value = 1;
    risi();
  });

  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      risi();
    }
  }).observe(el.querySelector(".oder"));
};
