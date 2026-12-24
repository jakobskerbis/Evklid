// Interaktivna skica lekcije o kvantni mehaniki: rešitev ψ = sin(kx), k = √(2mE)/ħ, ki je na levi steni nič. Pri izbrani
// energiji jo potegnemo do desne stene; stanje je dovoljeno le, če je tudi tam nič (kL = nπ, E = n²h²/8mL²).
const { sin, sqrt, PI, round, abs } = Math;
const H_P = 6.626e-34;
const C = 2.998e8;
const M = 0.067 * 9.109e-31;
const MEV = 1.602e-22;
const E_MAX = 400;

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
/** Najnižja energija v meV za debelino L v nm. */
const prva = (L) => H_P ** 2 / (8 * M * (L * 1e-9) ** 2) / MEV;

export const SKICE = {};

SKICE.ujemi = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const dE = el.querySelector('[data-d="e"]');
  const dL = el.querySelector('[data-d="l"]');
  const gumb = el.querySelector("button");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let najdene = new Set();
  let vse = false;

  const slika = () => {
    const W = svg.clientWidth;
    if (!W) return;
    const L = +dL.value;
    const E1 = prva(L);
    let E = +dE.value;
    // Drsnik ima korak 1 meV; na dovoljeno energijo se zaskoči, ko je od nje oddaljen največ 1 meV.
    const blizu = Math.max(1, round(sqrt(E / E1)));
    const ujet = abs(E - blizu * blizu * E1) <= 1;
    if (ujet) {
      E = blizu * blizu * E1;
      najdene.add(blizu);
    }
    const n = sqrt(E / E1);
    const konec = ujet ? 0 : sin(n * PI);

    // Levo jama (širina plasti je v merilu), desno lestvica energij.
    const H = 270;
    const xl = 26;
    const xE = W - 74;
    const merilo = (xE - 34 - xl - 14) / 16;
    const xd = xl + L * merilo;
    const y0 = 138;
    const amp = 82;
    const Y = (v) => y0 - amp * v;
    const kl = ujet ? "" : " ne";
    let a = `<rect class="stena" x="${xl - 14}" y="30" width="14" height="208"/><rect class="stena" x="${r2(xd)}" y="30" width="14" height="208"/>`;
    a += `<path class="os" d="M${xl} ${y0}H${r2(xd)}"/><path class="rob" d="M${xl} 30V238M${r2(xd)} 30V238"/>`;
    let d = "";
    for (let i = 0; i <= 240; i++) d += `${i ? "L" : "M"}${r2(xl + ((xd - xl) * i) / 240)} ${r2(Y(sin((n * PI * i) / 240)))}`;
    a += `<path class="kr${kl}" d="${d}"/>`;
    if (!ujet) a += `<path class="raz" d="M${r2(xd)} ${y0}V${r2(Y(konec))}"/>`;
    a += `<circle class="konec" cx="${xl}" cy="${y0}" r="6"/><circle class="konec${kl}" cx="${r2(xd)}" cy="${r2(Y(konec))}" r="6"/>`;
    a += T(xl - 14, 18, ujet ? `val se ujame, n = ${blizu}` : "val se ne ujame", "k");
    a += T((xl + xd) / 2, 258, `L = ${st(L, L % 1 ? 1 : 0)} nm`, "sr");

    const YE = (e) => 238 - (e / E_MAX) * 208;
    a += T(W - 8, 18, "E (meV)", "de") + `<path class="os" d="M${xE} 30V238"/>`;
    for (let e = 0; e <= E_MAX; e += 100) a += `<path class="mr" d="M${xE - 5} ${YE(e)}H${xE}"/>` + T(xE - 8, YE(e) + 4.5, String(e), "de mu");
    for (let i = 1; i * i * E1 <= E_MAX + 1; i++) {
      if (!vse && !najdene.has(i)) continue;
      const y = YE(i * i * E1);
      a += `<path class="niv" d="M${xE} ${r2(y)}H${xE + 22}"/>` + T(xE + 40, y + 4.5, `n = ${i}`, "k").replace("<text", '<text textLength="32" lengthAdjust="spacingAndGlyphs"');
    }
    const ye = r2(YE(E));
    a += `<path class="zdaj" d="M${xE} ${ye}H${xE + 26}"/><path class="kaz" d="M${xE + 26} ${ye}l10 -5v10z"/>`;
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = a;

    svg.setAttribute("aria-label", `Plast ${st(L, 1)} nm, energija ${st(E, 1)} meV: ${ujet ? `v plast gre ${blizu} polvalov, na desni steni je val nič, stanje je dovoljeno` : `v plast gre ${st(n, 2)} polvala, na desni steni val ni nič, stanja ni`}.`);
    dE.setAttribute("aria-valuetext", `${st(E, 1)} milielektronvolta${ujet ? ", dovoljena" : ""}`);
    dL.setAttribute("aria-valuetext", `${st(L, 1)} nanometra`);
    m("e", `${st(E, 1)} meV`);
    m("l", `${st(L, 1)} nm`);
    m("n", ujet ? String(blizu) : st(n, 2));
    m("e1", `${st(E1, 1)} meV`);
    m("s", `${st(((H_P * C) / (3 * E1 * MEV)) * 1e6, 1)} μm`);
    el.querySelector(".stanje").textContent = ujet
      ? `Dovoljeno: val je na obeh stenah nič. To je stanje n = ${blizu}.`
      : E < E1
        ? "Ni dovoljeno: energija je prenizka še za en sam polval."
        : `Ni dovoljeno: na desni steni val ni nič. Takega stanja ni.`;
  };
  dE.addEventListener("input", slika);
  dL.addEventListener("input", () => {
    najdene = new Set();
    slika();
  });
  gumb.addEventListener("click", () => {
    vse = !vse;
    gumb.setAttribute("aria-pressed", String(vse));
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
