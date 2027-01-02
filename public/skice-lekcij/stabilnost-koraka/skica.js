// Interaktivna skica lekcije o numeričnem reševanju diferencialnih enačb: y′ = −λy, y(0) = 8 (hlapi v hali).
// Vsak korak metode približek pomnoži s funkcijo stabilnosti R(z), z = hλ, zato so točke 8·Rⁿ natančne.
const { abs, exp } = Math;
const LAMBDA = 0.5;
const Y0 = 8;
const KONEC = 30; // ure na vodoravni osi
const YMIN = -20;
const YMAX = 24;
const METODE = {
  euler: (z) => 1 - z,
  heun: (z) => 1 - z + z ** 2 / 2,
  rk4: (z) => 1 - z + z ** 2 / 2 - z ** 3 / 6 + z ** 4 / 24,
};
const TOCKA = {
  euler: (x, y) => `<circle class="t-euler" cx="${x}" cy="${y}" r="4.5"/>`,
  heun: (x, y) => `<path class="t-heun" d="M${x - 4} ${y - 4}h8v8h-8z"/>`,
  rk4: (x, y) => `<path class="t-rk4" d="M${x} ${y - 5}l5 9h-10z"/>`,
};

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;

const opis = (r) => {
  if (abs(r) < 1e-9) return "takoj 0";
  if (abs(abs(r) - 1) < 1e-9) return r < 0 ? "ne pojemajo, menjajo predznak" : "ne pojemajo";
  return `${abs(r) < 1 ? "pojemajo" : "rastejo"}${r < 0 ? ", menjajo predznak" : ""}`;
};
const stanje = (h) => {
  if (h <= 1) return "Kratek korak: vse tri metode sledijo pravi rešitvi, Euler najslabše, RK4 najbolje.";
  if (h <= 2) return "Približki še pojemajo, vendar je Eulerjeva napaka že velika.";
  if (h < 4) return "Vse tri metode še pojemajo. Euler pa že kaže negativno koncentracijo, ki je v hali ne more biti.";
  if (h === 4) return "Meja za dve metodi: Euler skače med 8 in −8, Heun obstane pri 8.";
  if (METODE.rk4(h * LAMBDA) < 1) return "Euler in Heun rasteta, čeprav hlapi v resnici izginjajo. RK4 še pojema.";
  return "Zdaj rastejo vse tri, tudi RK4. Prava rešitev še vedno mirno ugaša.";
};

/** Opis slike za bralnik zaslona: le krivulje, ki so narisane. */
export const opisSlike = (h, vklopljene) => {
  const imena = { euler: "Eulerjevi", heun: "Heunovi", rk4: "RK4" };
  const deli = vklopljene.map((k) => `${imena[k]} približki: ${opis(METODE[k](h * LAMBDA))}`);
  return `Koncentracija v 30 urah pri koraku ${st(h, 1)} ure. Prava rešitev pojema od 8 proti 0.${deli.length ? ` ${deli.join("; ")}.` : ""}`;
};

export const SKICE = {};

SKICE.metode = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const drs = el.querySelector("input");
  const gumbi = [...el.querySelectorAll("[data-g]")];
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);

  const slika = () => {
    const h = +drs.value;
    const z = h * LAMBDA;
    const W = svg.clientWidth;
    if (W) {
      const H = W < 500 ? 270 : 320;
      const X = (t) => r1(40 + (t / KONEC) * (W - 56));
      const Y = (y) => r1(24 + ((YMAX - y) / (YMAX - YMIN)) * (H - 24 - 30));
      let s = "";
      for (const y of [-20, -10, 10, 20]) s += `<path class="mr" d="M${X(0)} ${Y(y)}H${X(KONEC)}"/>`;
      for (const y of [-20, -10, 0, 10, 20]) s += T(X(0) - 11, Y(y) + 4.5, st(y, 0), "de mu");
      let d = "";
      for (let t = 0; t <= KONEC; t += 0.25) d += `${t ? "L" : "M"}${X(t)} ${Y(Y0 * exp(-LAMBDA * t))}`;
      s += `<path class="os" d="M${X(0)} ${Y(0)}H${X(KONEC)}M${X(0)} ${Y(YMIN)}V${Y(YMAX)}"/>`;
      // Vgnezdeni svg odreže točke zunaj slike.
      const okno = [r1(X(0) - 8), Y(YMAX), r1(X(KONEC) - X(0) + 16), r1(Y(YMIN) - Y(YMAX))];
      s += `<svg x="${okno[0]}" y="${okno[1]}" width="${okno[2]}" height="${okno[3]}" viewBox="${okno.join(" ")}"><path class="prava" d="${d}"/>`;
      for (const g of gumbi) {
        if (g.getAttribute("aria-pressed") !== "true") continue;
        const k = g.dataset.g;
        const r = METODE[k](z);
        let crta = "";
        let tocke = "";
        for (let n = 0; n * h <= KONEC + 1e-9; n++) {
          const x = X(n * h);
          const y = Y(Y0 * r ** n);
          crta += `${n ? "L" : "M"}${x} ${y}`;
          if (h >= 0.8) tocke += TOCKA[k](x, y); // pri zelo kratkem koraku bi se točke zlile
        }
        s += `<path class="c-${k}" d="${crta}"/>${tocke}`;
      }
      s += "</svg>";
      for (const t of [0, 10, 20, 30]) s += T(X(t), Y(YMIN) + 18, t, "sr");
      s += T(X(15), Y(YMIN) + 18, "t (h)", "sr mu") + T(8, 14, "y (mg/m³)", "mu");
      svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
      svg.setAttribute("height", H);
      svg.innerHTML = s;
    }
    const ure = `${st(h, 1)} ure`;
    for (const [k, f] of Object.entries(METODE)) {
      const r = f(z);
      m(`f-${k}`, st(r, 3));
      m(`o-${k}`, opis(r));
      el.querySelector(`[data-m="o-${k}"]`).classList.toggle("pobeg", abs(r) >= 1 - 1e-9);
    }
    m("fp", st(exp(-z), 3));
    m("h", ure);
    drs.setAttribute("aria-valuetext", `korak ${ure}`);
    svg.setAttribute("aria-label", opisSlike(h, gumbi.filter((g) => g.getAttribute("aria-pressed") === "true").map((g) => g.dataset.g)));
    el.querySelector(".stanje").textContent = stanje(h);
  };
  drs.addEventListener("input", slika);
  for (const g of gumbi)
    g.addEventListener("click", () => {
      g.setAttribute("aria-pressed", String(g.getAttribute("aria-pressed") !== "true"));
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
