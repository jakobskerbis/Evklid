// Interaktivna skica lekcije o slučajnih vektorjih: tabela 3 × 2 s stalnimi robovi plošče A. Prosti sta le dve
// verjetnosti, P(0, 1) in P(1, 1). Računamo v stotinah (cela števila), zato sta K = 0 in neodvisnost preverjena natančno.
const { sqrt, min, max } = Math;
const RX = [50, 30, 20];
const RY = [60, 40];
const EX = 0.7;
const EY = 0.4;
const SIGMA = sqrt(0.61 * 0.24); // σ(X)·σ(Y)

const st = (v, d = 2) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

export const SKICE = {};

SKICE.utezi = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const [da, db] = el.querySelectorAll("input");
  const gumbi = [...el.querySelectorAll("button")];
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);

  const slika = () => {
    const zgoraj = [+da.value, +db.value];
    zgoraj.push(RY[1] - zgoraj[0] - zgoraj[1]);
    const p = [RX.map((r, i) => r - zgoraj[i]), zgoraj]; // p[y][x] v stotinah
    const kovarianca = (zgoraj[1] + 2 * zgoraj[2] - 28) / 100;
    const neodvisni = p.every((v, y) => v.every((q, x) => q * 100 === RX[x] * RY[y]));

    const W = svg.clientWidth;
    if (!W) return;
    const H = 300;
    const korak = min(150, (W - 130) / 2.7);
    const x0 = (W - 2 * korak) / 2 - 10;
    const X = (x) => x0 + x * korak;
    const Y = (y) => 188 - y * 112;
    const k = min(66, korak * 0.62);
    const levo = X(-0.5);
    const desno = X(2.45);
    const tl = max(4, levo - 70);
    const td = min(W - 6, desno + 70);
    let a = `<path class="sred" d="M${r2(X(EX))} 22V244M${r2(levo)} ${r2(Y(EY))}H${r2(desno)}"/>`;
    a += T(levo + 6, 34, "−", "znak sr") + T(desno - 6, 34, "+", "znak sr") + T(levo + 6, 242, "+", "znak sr") + T(desno - 6, 242, "−", "znak sr");
    for (const y of [0, 1]) {
      for (const x of [0, 1, 2]) {
        const q = p[y][x] / 100;
        const rp = k * sqrt((RX[x] * RY[y]) / 1e4);
        if (q) a += `<circle class="utez" cx="${r2(X(x))}" cy="${Y(y)}" r="${r2(k * sqrt(q))}"/>`;
        a += `<circle class="prod" cx="${r2(X(x))}" cy="${Y(y)}" r="${r2(rp)}"/>`;
        // V majhen krog število ne gre: stoji pod njim.
        a += T(X(x), k * sqrt(q) < 19 ? Y(y) + rp + 17 : Y(y) + 5, st(q), "sr v ob");
      }
      a += T(tl, Y(y) + 5, `Y = ${y}`) + T(td, Y(y) + 5, st(RY[y] / 100), "de k");
    }
    for (const x of [0, 1, 2]) a += T(X(x), 266, `X = ${x}`, "sr") + T(X(x), 286, st(RX[x] / 100), "sr k");
    a += T(td, 14, "vsota", "de mu") + T(tl, 286, "vsota", "mu");
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = a;
    svg.setAttribute("aria-label", `Uteži za Y = 0: ${p[0].map((q) => st(q / 100)).join("; ")}. Uteži za Y = 1: ${p[1].map((q) => st(q / 100)).join("; ")}. Kovarianca ${st(kovarianca)}.`);

    m("a", st(zgoraj[0] / 100));
    m("b", st(zgoraj[1] / 100));
    da.setAttribute("aria-valuetext", st(zgoraj[0] / 100));
    db.setAttribute("aria-valuetext", st(zgoraj[1] / 100));
    m("k", st(kovarianca));
    m("r", st(kovarianca / SIGMA));
    m("d", zgoraj.map((q, i) => st(q / RX[i])).join("; "));
    m("n", neodvisni ? "da" : "ne");
    for (const g of gumbi) g.setAttribute("aria-pressed", String(g.dataset.p === `${zgoraj[0]} ${zgoraj[1]}`));
    el.querySelector(".stanje").textContent = neodvisni
      ? "Neodvisni: vsaka utež je produkt svojih robov, zato je K = 0."
      : kovarianca === 0
        ? "Našel si jo: K = 0, uteži pa niso produkti robov. Nekorelirani, vendar odvisni."
        : kovarianca > 0
          ? "Odvisni: pretehtata polji +, odmika imata pretežno enak predznak."
          : "Odvisni: pretehtata polji −, odmika imata pretežno nasproten predznak.";
  };
  // Tretja verjetnost zgornje vrstice mora ostati med 0 in 0,20, zato se drugi drsnik po potrebi umakne.
  const uskladi = (premaknjen, drugi) => {
    const v = +premaknjen.value;
    drugi.value = min(+drugi.max, max(20 - v, 0, min(40 - v, +drugi.value)));
    slika();
  };
  da.addEventListener("input", () => uskladi(da, db));
  db.addEventListener("input", () => uskladi(db, da));
  for (const g of gumbi) g.addEventListener("click", () => {
    [da.value, db.value] = g.dataset.p.split(" ");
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
