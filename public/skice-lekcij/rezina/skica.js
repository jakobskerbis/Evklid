// Interaktivna skica lekcije o seznamih in nizih: meji rezine s[a:b] sta reza med predali niza "ATGGC".
// Pravilo Pythona za a, b ≥ 0: meji se prirežeta na dolžino niza, pri a ≥ b je rezina prazna.
const S = "ATGGC";
const N = S.length;
const NAJVEC = 7;
const { min, max, round } = Math;

const minus = (v) => String(v).replace("-", "−");
const T = (x, y, s, k = "") => `<text x="${x.toFixed(1)}" y="${y.toFixed(1)}" class="${k}">${s}</text>`;

export const SKICE = {};

SKICE.meji = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const meja = { a: 1, b: 4 };
  const R = 24; // polmer cilja dotika
  let geo = null;

  svg.innerHTML =
    `<g class="predali"></g>` +
    ["a", "b"].map((k) => `<g class="rocaj ${k}" data-k="${k}" tabindex="0" role="slider" aria-label="Rez ${k}" aria-valuemin="0" aria-valuemax="${NAJVEC}"><circle class="prijem" r="${R}"/><circle class="gumb" r="16"/><text class="sr" y="5.5">${k}</text></g>`).join("");
  const predali = svg.querySelector(".predali");
  const rocaji = [...svg.querySelectorAll(".rocaj")];

  const slika = () => {
    const W = svg.clientWidth;
    if (!W) return;
    const u = min(72, (W - 2 * R - 4) / NAJVEC);
    const x0 = (W - u * NAJVEC) / 2;
    const h = min(u, 54);
    const y0 = 80;
    const H = y0 + h + 82;
    geo = { u, x0 };
    const { a, b } = meja;
    const [ya, yb] = [26, H - 28];
    let s = "";
    for (const v of [false, true]) {
      for (let i = 0; i < NAJVEC; i++) {
        const vRezini = i < N && i >= a && i < b;
        if (vRezini !== v) continue;
        s += `<rect class="pr${vRezini ? " v" : ""}${i >= N ? " ni" : ""}" x="${x0 + i * u + 2}" y="${y0}" width="${u - 4}" height="${h}" rx="6"/>`;
      }
    }
    for (let i = 0; i < NAJVEC; i++) {
      const x = x0 + (i + 0.5) * u;
      s += T(x, y0 - 9, i, `sr${i >= N ? " mu" : ""}`);
      if (i < N) s += T(x, y0 + h / 2 + 8, S[i], "sr zn") + T(x, y0 + h + 19, minus(i - N), "sr mu");
    }
    const X = (k) => x0 + meja[k] * u;
    s += `<path class="ra" d="M${X("a")} ${ya}V${y0 + h + 4}"/><path class="rb" d="M${X("b")} ${y0 - 4}V${yb}"/>`;
    predali.innerHTML = s;
    rocaji.forEach((g) => {
      const k = g.dataset.k;
      g.setAttribute("transform", `translate(${X(k)} ${k === "a" ? ya : yb})`);
      g.setAttribute("aria-valuenow", meja[k]);
      g.setAttribute("aria-valuetext", `${k} = ${meja[k]}`);
    });
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);

    const [pa, pb] = [min(a, N), min(b, N)];
    const rez = S.slice(pa, max(pa, pb));
    m("z", `s[${a}:${b}]`);
    m("r", `"${rez}"`);
    m("d", a >= b ? "0" : `${pb} − ${pa} = ${pb - pa}`);
    m("i", `s[${b}]`);
    m("e", b < N ? `"${S[b]}"` : "IndexError");
    // Zapis z negativnima mejama: a ≥ n ga nima, izpuščena desna meja pomeni konec niza.
    m("n", a >= N ? "–" : `s[${a - N}:${b >= N ? "" : b - N}]`);
    el.querySelector(".stanje").textContent =
      a > b
        ? "Levi rez je desno od desnega: rezina je prazna, napake ni."
        : a === b
          ? "Reza sta na istem mestu, med njima ni ničesar: rezina je prazna."
          : a >= N
            ? "Obe meji sta za koncem niza: rezina je prazna, napake ni."
            : b > N
              ? `Meja ${b} je za koncem, zato jo Python prireže na ${N}. Napake ni.`
              : `Med rezoma ${rez.length === 1 ? "je 1 znak" : rez.length === 2 ? "sta 2 znaka" : rez.length < 5 ? `so ${rez.length} znaki` : `je ${rez.length} znakov`}: od mesta ${a} do vključno ${b - 1}.`;
  };
  const nastavi = (k, v) => {
    const nova = max(0, min(NAJVEC, v));
    if (nova === meja[k]) return;
    meja[k] = nova;
    slika();
  };

  for (const g of rocaji) {
    const k = g.dataset.k;
    let vlece = false;
    g.addEventListener("pointerdown", (e) => {
      if (e.button) return;
      vlece = true;
      g.setPointerCapture(e.pointerId);
      e.preventDefault();
      g.focus({ preventScroll: true });
    });
    g.addEventListener("pointermove", (e) => vlece && nastavi(k, round((e.clientX - svg.getBoundingClientRect().left - geo.x0) / geo.u)));
    for (const t of ["pointerup", "pointercancel"]) g.addEventListener(t, () => (vlece = false));
    g.addEventListener("keydown", (e) => {
      const v = { ArrowLeft: meja[k] - 1, ArrowDown: meja[k] - 1, ArrowRight: meja[k] + 1, ArrowUp: meja[k] + 1, Home: 0, End: NAJVEC }[e.key];
      if (v === undefined) return;
      e.preventDefault();
      nastavi(k, v);
    });
  }

  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
