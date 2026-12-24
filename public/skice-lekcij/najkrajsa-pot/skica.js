// Interaktivna skica lekcije o optimizaciji na grafih: Dijkstrov algoritem kot črnilo, ki teče iz S. Graf in cene so
// iz prvega zgleda lekcije. Razdalje izračuna sam algoritem, čas obarvanja vozlišča je njegova razdalja od S.
const { hypot, min } = Math;
const VOZLISCA = { S: [0, 1.5], A: [2, 3], B: [2, 0], C: [4, 0], T: [6, 1.5] };
// Povezava, cena, mesto napisa (delež dolžine od začetka).
const POVEZAVE = [
  ["S", "A", 4, 0.5],
  ["S", "B", 1, 0.5],
  ["B", "A", null, 0.42],
  ["A", "C", 1, 0.5],
  ["B", "C", 5, 0.5],
  ["A", "T", 6, 0.5],
  ["C", "T", 3, 0.5],
];

const st = (v) => v.toLocaleString("sl-SI", { maximumFractionDigits: 1 });
const f1 = (v) => v.toFixed(1);

const dijkstra = (E) => {
  const D = { S: 0, A: Infinity, B: Infinity, C: Infinity, T: Infinity };
  const pred = {};
  const red = [];
  while (red.length < 5) {
    const u = Object.keys(D).filter((v) => !red.includes(v)).reduce((a, b) => (D[b] < D[a] ? b : a));
    red.push(u);
    for (const [x, y, w] of E) {
      if (x === u && !red.includes(y) && D[u] + w < D[y]) {
        D[y] = D[u] + w;
        pred[y] = u;
      }
    }
  }
  return { D, pred, red };
};

export const SKICE = {};

SKICE.crnilo = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const drs = Object.fromEntries([...el.querySelectorAll("input")].map((x) => [x.dataset.d, x]));
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);

  const slika = () => {
    const W = svg.clientWidth;
    if (!W) return;
    const t = +drs.t.value;
    const w = +drs.w.value;
    const E = POVEZAVE.map(([u, v, c, d]) => [u, v, c ?? w, d]);
    const { D, pred, red } = dijkstra(E);
    const zaprta = red.filter((v) => D[v] <= t);
    const jeZaprto = (v) => D[v] <= t;
    // Začasni D odprtega vozlišča: najboljša pot prek že zaprtih.
    const zacasni = (v) => (jeZaprto(v) ? D[v] : min(Infinity, ...E.filter(([u, y]) => y === v && jeZaprto(u)).map(([u, , c]) => D[u] + c)));

    const r = 18;
    const H = Math.round(min(300, 176 + W * 0.16));
    const sir = min(W, 620);
    const x0 = (W - sir) / 2 + 34;
    const X = (x) => x0 + (x / 6) * (sir - 68);
    const Y = (y) => H - 52 - (y / 3) * (H - 104);
    let pov = "";
    let crn = "";
    let nap = "";
    for (const [u, v, c, d] of E) {
      const [ax, ay, bx, by] = [X(VOZLISCA[u][0]), Y(VOZLISCA[u][1]), X(VOZLISCA[v][0]), Y(VOZLISCA[v][1])];
      const l = hypot(bx - ax, by - ay);
      const [ex, ey] = [(bx - ax) / l, (by - ay) / l];
      const na = (s) => [ax + ex * s, ay + ey * s];
      const [p, q] = [na(r), na(l - r - 3)];
      pov += `<path class="pov" d="M${p.map(f1)}L${q.map(f1)}"/>`;
      const delez = jeZaprto(u) ? (c ? min(1, (t - D[u]) / c) : 1) : 0;
      const k = na(r + (l - 2 * r - 3) * delez);
      if (delez > 0) crn += `<path class="cr${jeZaprto(v) && pred[v] !== u ? " poz" : ""}" d="M${p.map(f1)}L${k.map(f1)}"/>`;
      const krak = (z) => [q[0] - ex * 9 - z * ey * 6, q[1] - ey * 9 + z * ex * 6].map(f1);
      nap += `<path class="pus" d="M${krak(1)}L${q.map(f1)}L${krak(-1)}"/>`;
      const [nx, ny] = na(l * d);
      nap += `<text class="ut sr${u === "B" && v === "A" ? " sp" : ""}" x="${f1(nx)}" y="${f1(ny + 5)}">${c}</text>`;
    }
    let voz = "";
    for (const [v, [x, y]] of Object.entries(VOZLISCA)) {
      const z = jeZaprto(v) ? " z" : "";
      const dv = zacasni(v);
      voz += `<circle class="vz${z}" cx="${f1(X(x))}" cy="${f1(Y(y))}" r="${r}"/><text class="c sr${z}" x="${f1(X(x))}" y="${f1(Y(y) + 5.5)}">${v}</text>`;
      voz += `<text class="sr${z ? " k" : " mu"}" x="${f1(X(x))}" y="${f1(Y(y) + (y > 0 ? -r - 9 : r + 19))}">D = ${dv === Infinity ? "∞" : dv}</text>`;
    }
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = pov + crn + nap + voz;

    const pot = ["T"];
    while (pot[0] !== "S") pot.unshift(pred[pot[0]]);
    const odprta = red.filter((v) => !jeZaprto(v));
    const naj = odprta.length ? odprta.reduce((a, b) => (zacasni(b) < zacasni(a) ? b : a)) : null;
    m("t", st(t));
    m("w", st(w));
    m("z", zaprta.join(", "));
    m("o", naj ? `${naj}: ${zacasni(naj)}` : "ni odprtih");
    m("p", jeZaprto("T") ? pot.join("–") : "še ni znana");
    m("c", jeZaprto("T") ? String(D.T) : "–");
    drs.t.setAttribute("aria-valuetext", `čas ${st(t)}`);
    svg.setAttribute("aria-label", `Graf s petimi vozlišči ob času ${st(t)}. Obarvana so ${zaprta.map((v) => `${v} (${D[v]})`).join(", ")}.`);

    const zadnje = zaprta.at(-1);
    let s = zadnje === "S" ? "Obarvan je le S. Katero vozlišče bo naslednje?" : `Nazadnje se je obarvalo ${zadnje}, ob času ${D[zadnje]}, prek ${pred[zadnje]}.`;
    if (jeZaprto("A")) {
      if (w + 1 < 4) s += ` Ovinek do A prek B (1 + ${w} = ${1 + w}) je boljši od neposredne povezave (4).`;
      else if (w + 1 === 4) s += " Do A sta neposredna povezava in ovinek prek B enako draga (4).";
      else s += ` Neposredna povezava do A (4) je boljša od ovinka prek B (1 + ${w} = ${1 + w}).`;
    }
    el.querySelector(".stanje").textContent = s;
  };
  for (const d of Object.values(drs)) d.addEventListener("input", slika);

  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
