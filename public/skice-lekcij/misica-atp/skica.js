// Interaktivna skica lekcije o bioenergetiki: mišica porablja ATP, kreatin-kinaza drži ravnotežje
// fosfokreatin + ADP ⇌ kreatin + ATP. Začetne vrednosti in ΔG°′ so iz uvodne tabele in Primera 4 (298 K).
const { exp, log, min, max } = Math;
const RT = 2.478;
const K = exp(12.6 / RT);
const DG0 = -30.5;
const ATP0 = 8.2;
const PCR0 = 33;
const CR0 = 9;
const PI0 = 4;
const ADP0 = (CR0 * ATP0) / (PCR0 * K);
const ADENIN = ATP0 + ADP0;
const KREATIN = PCR0 + CR0;

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const mest = (v) => (v < 1 ? 3 : 1);
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

/** Koncentracije (mmol/L), ko je porabljenih w mmol/L ATP. */
export const stanje = (w, kinaza) => {
  let atp;
  let pcr = PCR0;
  const poraba = kinaza ? w : min(w, ATP0);
  if (kinaza) {
    // Skupnih prenosljivih fosfatov (ATP + PCr) je za porabo manj; ravnotežje poišče bisekcija.
    const skupaj = ATP0 + PCR0 - w;
    let a = max(0, skupaj - KREATIN);
    let b = min(ADENIN, skupaj);
    for (let i = 0; i < 80; i++) {
      const t = (a + b) / 2;
      const p = skupaj - t;
      if (t * (KREATIN - p) < K * (ADENIN - t) * p) a = t;
      else b = t;
    }
    atp = a;
    pcr = skupaj - a;
  } else atp = ATP0 - poraba;
  if (atp < 1e-9) atp = 0;
  const adp = ADENIN - atp;
  const pi = PI0 + poraba;
  return { atp, adp, pcr, cr: KREATIN - pcr, pi, dg: atp ? DG0 + RT * log((adp * pi * 1e-3) / atp) : null };
};

export const SKICE = {};

SKICE.naloga = (root) => {
  const el = root.querySelector(".skica");
  const [svgC, svgG] = el.querySelectorAll(".oder svg");
  const drs = el.querySelector("input");
  const gumb = el.querySelector("button");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const mir = stanje(0, true);
  let kinaza = true;

  const okvir = (svg, W, H, a) => {
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = a;
  };

  const stolpci = (s, W) => {
    const H = 226;
    const Y = (v) => H - 28 - (v / 45) * (H - 28 - 18);
    let a = "";
    for (const v of [10, 20, 30, 40]) a += `<path class="mr" d="M34 ${r2(Y(v))}H${W - 10}"/>` + T(28, Y(v) + 4.5, String(v), "de mu");
    a += T(28, Y(0) + 4.5, "0", "de mu");
    const kje = [
      ["ATP", "atp"],
      ["ADP", "adp"],
      ["PCr", "pcr"],
      ["Cr", "cr"],
      ["P<tspan dy=\"3\" style=\"font-size:12px\">i</tspan>", "pi"],
    ];
    const korak = (W - 44) / kje.length;
    const sir = min(44, korak * 0.62);
    kje.forEach(([ime, k], i) => {
      const x = 34 + korak * (i + 0.5);
      a += `<rect class="${k === "atp" ? "atp" : "drugi"}" x="${r2(x - sir / 2)}" y="${r2(Y(s[k]))}" width="${r2(sir)}" height="${r2(Y(0) - Y(s[k]))}"/>`;
      a += `<rect class="prej" x="${r2(x - sir / 2 - 3)}" y="${r2(Y(mir[k]))}" width="${r2(sir + 6)}" height="${r2(Y(0) - Y(mir[k]))}"/>`;
      // Napis stoji nad višjim od obeh okvirov, da ga črtkana črta ne seka.
      a += T(x, Y(max(s[k], mir[k])) - 6, st(s[k], s[k] && k === "adp" ? mest(s[k]) : 1), "sr k ob");
      a += T(x, H - 10, ime, "sr");
    });
    a += `<path class="os" d="M34 ${Y(0)}H${W - 10}"/>`;
    okvir(svgC, W, H, a);
  };

  const lestvica = (s, W) => {
    const H = 72;
    const X = (g) => 20 + ((g + 65) / 40) * (W - 40);
    let a = "";
    for (const g of [-60, -50, -40, -30]) a += `<path class="mr" d="M${r2(X(g))} 26V48"/>` + T(X(g), 65, st(g, 0), "sr mu");
    a += `<rect class="trak" x="20" y="32" width="${W - 40}" height="10" rx="5"/>`;
    a += `<path class="prej" d="M${r2(X(mir.dg))} 24V50"/>`;
    if (s.dg !== null) {
      const x = X(min(-25, s.dg));
      a += `<circle class="zdaj" cx="${r2(x)}" cy="37" r="9"/>` + T(max(24, min(W - 24, x)), 17, st(s.dg, 1), "sr k");
    }
    okvir(svgG, W, H, a);
  };

  const slika = () => {
    const W = svgC.clientWidth;
    if (!W) return;
    const w = +drs.value;
    const s = stanje(w, kinaza);
    stolpci(s, W);
    lestvica(s, W);
    m("w", `${st(w, 1)} mmol/L`);
    m("t", `${st(s.atp, 1)} mmol/L`);
    m("d", `${st(s.adp, mest(s.adp))} mmol/L`);
    m("p", `${st(s.pcr, 1)} mmol/L`);
    m("g", s.dg === null ? "ni ATP" : `${st(s.dg, 1)} kJ/mol`);
    drs.setAttribute("aria-valuetext", `${st(w, 1)} milimola na liter`);
    svgC.setAttribute("aria-label", `Koncentracije v mmol/L: ATP ${st(s.atp, 1)}, ADP ${st(s.adp, mest(s.adp))}, fosfokreatin ${st(s.pcr, 1)}, kreatin ${st(s.cr, 1)}, fosfat ${st(s.pi, 1)}.`);
    svgG.setAttribute("aria-label", s.dg === null ? "ATP ni več." : `ΔG hidrolize ATP je ${st(s.dg, 1)} kJ/mol, v mirovanju ${st(mir.dg, 1)}.`);
    el.querySelector(".stanje").textContent = !w
      ? "Mirovanje: ATP je daleč od ravnotežja."
      : !kinaza
        ? s.atp
          ? "Brez kreatin-kinaze gre vsa poraba neposredno iz zaloge ATP."
          : `ATP je zmanjkalo pri porabi ${st(ATP0, 1)} mmol/L, čeprav je fosfokreatina še ${st(PCR0, 0)} mmol/L.`
        : s.atp > 0.95 * ATP0
          ? "ATP skoraj miruje, izginja fosfokreatin."
          : "Fosfokreatin je skoraj porabljen, zato začne padati tudi ATP.";
  };
  drs.addEventListener("input", slika);
  gumb.addEventListener("click", () => {
    kinaza = !kinaza;
    gumb.setAttribute("aria-pressed", String(kinaza));
    gumb.textContent = kinaza ? "Kreatin-kinaza dela" : "Kreatin-kinaza ne dela";
    slika();
  });

  let sir = 0;
  new ResizeObserver(() => {
    const w = svgC.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
