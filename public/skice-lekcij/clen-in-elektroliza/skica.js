// Interaktivna skica lekcije o elektrokemiji: Daniellov člen (E = 1,10 V) proti zunanjemu viru z napetostjo U.
// Tok I = (E − U)/R; delo na mol cinka je zFU, razlika do 219 kJ (tabela v lekciji) je toplota; masa po Faradayu.
const { abs, max, min } = Math;
const E = 1.1;
const R = 1; // Ω
const Z = 2;
const F = 96485;
const DH = 219; // kJ/mol, sproščena entalpija reakcije Zn + Cu²⁺
const M_ZN = 65.38;
const M_CU = 63.55;

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const pred = (v, d) => (v > 0 ? "+" : "") + st(v, d);
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const pus = (x1, x2, y) => {
  const s = x2 > x1 ? -6 : 6;
  return `<path class="pus" d="M${r2(x1)} ${y}H${r2(x2)}M${r2(x2 + s)} ${y - 5}L${r2(x2)} ${y}L${r2(x2 + s)} ${y + 5}"/>`;
};

export const SKICE = {};

SKICE.obrat = (root) => {
  const el = root.querySelector(".skica");
  const [svg, svg2] = el.querySelectorAll(".oder svg");
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);

  const slika = () => {
    const W = svg.clientWidth;
    if (!W) return;
    const U = +drs.value;
    const I = r2((E - U) / R);
    const n = (I * 3600) / (Z * F); // mol v eni uri, pozitivno pri praznjenju
    const dZn = -n * M_ZN;
    const delo = (Z * F * U) / 1000;
    const toplota = I >= 0 ? DH - delo : delo - DH;

    // Člen
    const H = 290;
    const L = W * 0.25;
    const D = W * 0.75;
    const b = min(W * 0.2, 84);
    const sr = W / 2;
    let a = "";
    a += `<path class="zica" d="M${r2(L)} 84V32H${r2(sr - 46)}M${r2(sr + 46)} 32H${r2(D)}V84"/><rect class="vir" x="${r2(sr - 46)}" y="16" width="92" height="32" rx="6"/>` + T(sr, 37, `U = ${st(U, 2)} V`, "sr k");
    if (I) {
      const s = I > 0 ? 1 : -1;
      a += T(sr, 68, "e⁻", "sr") + pus(sr - s * 32, sr + s * 32, 77);
    } else a += T(sr, 72, "brez toka", "sr");
    for (const x of [L, D]) a += `<rect class="tek" x="${r2(x - b)}" y="142" width="${r2(2 * b)}" height="74"/>`;
    const m1 = r2(L + b * 0.62);
    const m2 = r2(D - b * 0.62);
    a += `<path class="most" d="M${m1} 176V106H${m2}V176"/><path class="most2" d="M${m1} 177V106H${m2}V177"/>` + T(sr, 97, "solni most", "sr mu");
    for (const x of [L, D]) a += `<path class="cas" d="M${r2(x - b)} 126V216H${r2(x + b)}V126"/>`;
    const elektroda = (x, dm, k) => {
      const p = 10 + dm * 4;
      return `<rect class="${k}" x="${r2(x - p)}" y="84" width="${r2(2 * p)}" height="116" rx="2"/><rect class="prej" x="${r2(x - 10)}" y="84" width="20" height="116" rx="2"/>`;
    };
    a += elektroda(L, dZn, "zn") + elektroda(D, n * M_CU, "cu");
    // Ioni: iz elektrode v raztopino pri oksidaciji, nazaj pri redukciji.
    if (I) {
      const [z1, z2] = [L - 20, L - b + 8];
      const [c1, c2] = [D + 20, D + b - 8];
      a += I > 0 ? pus(z1, z2, 186) + pus(c2, c1, 186) : pus(z2, z1, 186) + pus(c1, c2, 186);
      a += T((z1 + z2) / 2, 173, "Zn²⁺", "sr") + T((c1 + c2) / 2, 173, "Cu²⁺", "sr");
    }
    const vloga = (an) => (I ? (an ? ["anoda", "oksidacija", "an"] : ["katoda", "redukcija", "ka"]) : ["ravnotežje", "", "mu"]);
    [[L, "Zn, pol −", I > 0], [D, "Cu, pol +", I < 0]].forEach(([x, ime, an]) => {
      const [v, r, k] = vloga(an);
      a += T(x, 237, ime, "sr") + T(x, 256, v, `sr k ${k}`) + T(x, 274, r, "sr");
    });
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = a;

    // Energija: delo zFU proti 219 kJ, razlika je toplota.
    const W2 = svg2.clientWidth;
    const X = (v) => 16 + (v / 400) * (W2 - 34);
    let c = "";
    for (const v of [0, 100, 200, 300, 400]) c += `<path class="mr" d="M${r2(X(v))} 20V240"/>` + T(X(v), 258, st(v, 0), v === 400 ? "de" : "sr");
    const vrsta = (y, ime, od, do_, k) => T(16, y, ime, "ob") + `<rect class="${k}" x="${r2(X(od))}" y="${y + 8}" width="${r2(max(X(do_) - X(od), 1.5))}" height="26" rx="2"/>`;
    c += vrsta(30, `${I >= 0 ? "delo, ki ga dobimo" : "delo, ki ga vložimo"}: zFU = ${st(delo, 0)}`, 0, delo, "delo");
    c += vrsta(104, `${I >= 0 ? "reakcija sprosti" : "reakcija shrani"}: ${DH}`, 0, DH, "ent");
    c += vrsta(178, `razlika je toplota: ${st(toplota, 0)}`, min(delo, DH), max(delo, DH), "top");
    svg2.setAttribute("viewBox", `0 0 ${W2} ${H}`);
    svg2.setAttribute("height", H);
    svg2.innerHTML = c;

    const kaj = I > 0 ? "cink je anoda in se tanjša, baker je katoda in se debeli" : I < 0 ? "cink je katoda in se debeli, baker je anoda in se tanjša" : "toka ni, elektrodi se ne spreminjata";
    svg.setAttribute("aria-label", `Člen cink–baker pri napetosti ${st(U, 2)} V: ${kaj}.`);
    svg2.setAttribute("aria-label", `Na mol cinka: električno delo ${st(delo, 0)} kJ, entalpija reakcije ${DH} kJ, oddana toplota ${st(toplota, 0)} kJ.`);
    drs.setAttribute("aria-valuetext", `${st(U, 2)} V`);
    el.querySelectorAll("[data-u]").forEach((g) => g.setAttribute("aria-pressed", String(+g.dataset.u === U)));
    m("u", `${st(U, 2)} V`);
    m("i", `${st(abs(I), 2)} A`);
    m("zn", I ? `${pred(dZn, 2)} g` : "0 g");
    m("wn", I >= 0 ? "Dobljeno delo na mol Zn" : "Vloženo delo na mol Zn");
    m("w", `${st(delo, 0)} kJ`);
    m("q", `${st(toplota, 0)} kJ`);
    el.querySelector(".stanje").textContent =
      U === 0
        ? "Kratek stik: tok je največji, dela ni, vse gre v toploto."
        : I > 0
          ? "Galvanski člen: U < E, cink oddaja elektrone in se raztaplja."
          : I < 0
            ? "Elektroliza: U > E, vir potiska elektrone na cink, zato se ta izloča."
            : "U = E: reverzibilna meja, delo na mol je največje, toka pa ni.";
  };
  drs.addEventListener("input", slika);
  el.querySelectorAll("[data-u]").forEach((g) =>
    g.addEventListener("click", () => {
      drs.value = g.dataset.u;
      slika();
    }),
  );

  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
