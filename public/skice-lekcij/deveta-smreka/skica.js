// Interaktivna skica lekcije o korelaciji in regresiji: osmim smrekam iz uvoda dodamo deveto, ki jo učenec vleče po
// razsevnem grafikonu. Premica osmih ostane narisana, premica devetih, r in Spearmanov koeficient se računajo sproti.
const { abs, min, max, round, sqrt } = Math;
export const SMREKE = [[18, 16], [22, 19], [26, 20], [30, 23], [34, 25], [38, 26], [42, 28], [46, 27]];
const OX = [10, 80]; // cm
const OY = [8, 44]; // m

const st = (v, d = 0) => (abs(v) < 0.5 * 10 ** -d ? 0 : v + 1e-9).toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

/** Pari (x, y) → povprečji, naklon in Pearsonov koeficient. */
export const premica = (t) => {
  const [mx, my] = [0, 1].map((k) => t.reduce((a, q) => a + q[k], 0) / t.length);
  const S = (i, j) => t.reduce((a, q) => a + (q[i] - [mx, my][i]) * (q[j] - [mx, my][j]), 0);
  const b = S(0, 1) / S(0, 0);
  return { b, r: S(0, 1) / sqrt(S(0, 0) * S(1, 1)), y: (x) => my + b * (x - mx) };
};
const rangi = (v) => v.map((a) => v.filter((b) => b < a).length + (v.filter((b) => b === a).length + 1) / 2);
const spearman = (t) => {
  const [x, y] = [0, 1].map((k) => rangi(t.map((q) => q[k])));
  return premica(x.map((a, i) => [a, y[i]])).r;
};
const STARA = premica(SMREKE);

const besedilo = (z, n) => {
  const d = z[1] - STARA.y(z[0]);
  const kot = n.b - STARA.b;
  const visina = `Deveta smreka je ${abs(d) < 0.5 ? `${abs(d) < 0.001 ? "" : "skoraj "}na premici osmih` : `${st(abs(d), 1)} m ${d > 0 ? "nad" : "pod"} premico osmih`}`;
  if (abs(kot) < 1e-9) return `${visina}. Naklon se ne spremeni${abs(d) < 0.5 ? "." : `, premica se le ${d > 0 ? "dvigne" : "spusti"}.`}`;
  if (abs(kot) < 0.03) return `${visina}. Naklon se komaj spremeni.`;
  if (abs(n.b) < 0.03) return `${visina}. Ena sama smreka je premico skoraj poravnala, zveza osmih se v r ne vidi več.`;
  return `${visina}. Premica se je nagnila ${kot > 0 ? "navzgor" : "navzdol"}${n.b < 0 ? " in zdaj pada" : ""}.`;
};

/** Lega smreke na mreži premikov: 1 cm in 0,5 m. */
export const naMrezo = (x, y) => [max(OX[0], min(OX[1], round(x))), max(OY[0], min(OY[1], round(2 * y) / 2))];

export const SKICE = {};

SKICE.vzvod = (root) => {
  const el = root.querySelector(".skica");
  const q = (s) => el.querySelector(s);
  const m = (k, v) => (q(`[data-m="${k}"]`).textContent = v);
  const graf = q(".graf");
  const rocaj = q(".deveta");
  const videno = { blizu: false, dalec: false };
  const z = [32, 23];
  let W = 0;
  let H = 0;

  const L = 34;
  const X = (x) => L + ((x - OX[0]) / (OX[1] - OX[0])) * (W - L - 14);
  const Y = (y) => H - 42 - ((y - OY[0]) / (OY[1] - OY[0])) * (H - 42 - 24);

  const narisi = (n) => {
    let s = "";
    for (let x = 10; x <= 80; x += 10) s += `<path class="mr" d="M${r2(X(x))} 24V${H - 42}"/>` + T(X(x), H - 25, x, "sr mu");
    for (let y = 8; y <= 40; y += 8) s += `<path class="mr" d="M${L} ${r2(Y(y))}H${W - 14}"/>` + T(L - 6, Y(y) + 5, y, "de mu");
    s += T(4, 14, "višina [m]", "mu") + T(W - 14, H - 7, "premer [cm]", "de mu");
    const crta = (p, k) => `<path class="${k}" d="M${r2(X(OX[0]))} ${r2(Y(p.y(OX[0])))}L${r2(X(OX[1]))} ${r2(Y(p.y(OX[1])))}"/>`;
    s += crta(n, "nova") + crta(STARA, "stara");
    s += `<path class="odmik" d="M${r2(X(z[0]))} ${r2(Y(STARA.y(z[0])))}V${r2(Y(z[1]))}"/>`;
    for (const [x, y] of SMREKE) s += `<circle class="drevo" cx="${r2(X(x))}" cy="${r2(Y(y))}" r="5"/>`;
    // Napis stoji proč od premice in osmih točk: nad premico zgoraj, pod njo desno, pri desnem robu spodaj ali levo.
    const [zx, zy] = [X(z[0]), Y(z[1])];
    const nad = z[1] > STARA.y(z[0]) + 0.25;
    const ob = !nad && (zx + 128 < W ? 74 : zy + 46 < H - 42 ? 0 : -74);
    const nx = max(L + 52, min(W - 56, zx + (ob || 0)));
    s += T(nx, ob ? min(zy + 5, H - 48) : nad && zy > 74 ? zy - 32 : zy + 46, `${st(z[0])} cm, ${st(z[1], z[1] % 1 ? 1 : 0)} m`, "sr k t9 ob");
    q(".ozadje").innerHTML = s;
    rocaj.setAttribute("transform", `translate(${r2(X(z[0]))} ${r2(Y(z[1]))})`);
  };

  const slika = () => {
    const t = [...SMREKE, z];
    const n = premica(t);
    const odmik = STARA.y(z[0]) - z[1];
    if (abs(z[0] - 32) <= 3 && odmik >= 7) videno.blizu = true;
    if (z[0] >= 62 && odmik >= 15) videno.dalec = true;
    m("r", st(n.r, 3));
    m("rs", st(spearman(t), 3));
    m("b", st(n.b, 3));
    m("y", `${st(n.y(40), 1)} m`);
    const b = besedilo(z, n);
    if (q(".stanje").textContent !== b) q(".stanje").textContent = b;
    const konec = videno.blizu && videno.dalec;
    q(".opazi").classList.toggle("skrit", !konec);
    q(".caka").hidden = konec;
    for (const g of el.querySelectorAll("[data-z]")) g.setAttribute("aria-pressed", String(g.dataset.z === z.join(";")));
    rocaj.setAttribute("aria-valuenow", z[0]);
    rocaj.setAttribute("aria-valuetext", `premer ${st(z[0])} cm, višina ${st(z[1], 1)} m, r = ${st(n.r, 3)}`);
    W = graf.clientWidth;
    if (!W) return;
    H = W < 560 ? 310 : 380;
    graf.setAttribute("viewBox", `0 0 ${W} ${H}`);
    graf.setAttribute("height", H);
    narisi(n);
  };
  const premakni = (x, y) => {
    const n = naMrezo(x, y);
    if (n[0] === z[0] && n[1] === z[1]) return;
    [z[0], z[1]] = n;
    slika();
  };

  for (const g of el.querySelectorAll("[data-z]")) g.addEventListener("click", () => premakni(...g.dataset.z.split(";").map(Number)));

  let prijem = null;
  // Safari na iPhonu za <g> ne upošteva touch-action, zato pomik strani ob prijemu ustavi šele touchstart.
  rocaj.addEventListener("touchstart", (e) => e.preventDefault(), { passive: false });
  rocaj.addEventListener("pointerdown", (e) => {
    prijem = { x: e.clientX, y: e.clientY, z: [...z] };
    rocaj.setPointerCapture(e.pointerId);
  });
  rocaj.addEventListener("pointermove", (e) => {
    if (prijem) premakni(prijem.z[0] + (e.clientX - prijem.x) / (X(1) - X(0)), prijem.z[1] + (e.clientY - prijem.y) / (Y(1) - Y(0)));
  });
  for (const k of ["pointerup", "pointercancel"]) rocaj.addEventListener(k, () => (prijem = null));
  rocaj.addEventListener("keydown", (e) => {
    const d = { ArrowLeft: [-1, 0], ArrowRight: [1, 0], ArrowDown: [0, -0.5], ArrowUp: [0, 0.5], PageDown: [0, -4], PageUp: [0, 4], Home: [-99, 0], End: [99, 0] }[e.key];
    if (!d) return;
    e.preventDefault();
    premakni(z[0] + d[0], z[1] + d[1]);
  });

  slika();
  let sir = 0;
  new ResizeObserver(() => {
    const w = graf.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(q(".oder"));
};
