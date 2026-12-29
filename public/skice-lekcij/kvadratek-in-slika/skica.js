// Interaktivna skica lekcije o holomorfnih funkcijah: droben kvadratek s črko F okoli z₀ in njegova slika pri z², z̄ in
// |z|². Desno okno je izsek ravnine w okoli f(z₀) v istem merilu, zato se raztezek vidi neposredno. Slika je točna
// (preslikana je vsaka točka), raztezka in smeri v tabeli pa sta iz parcialnih odvodov f_x in f_y v z₀.
const { abs, atan2, ceil, floor, hypot, max, min, PI, round } = Math;
const POL = 0.25; // polovica stranice
const VID = 2.6; // polovica okna
const MEJA = 2; // do kod seže z₀

// f(x, y) in parcialna odvoda (f_x, f_y) kot pari [u, v].
const FUNKCIJE = {
  kvadrat: { ime: "z²", f: (x, y) => [x * x - y * y, 2 * x * y], d: (x, y) => [[2 * x, 2 * y], [-2 * y, 2 * x]] },
  konj: { ime: "z̄", f: (x, y) => [x, -y], d: () => [[1, 0], [0, -1]] },
  abs2: { ime: "|z|²", f: (x, y) => [x * x + y * y, 0], d: (x, y) => [[2 * x, 0], [2 * y, 0]] },
};
// Kvadratek in črka v lastnih koordinatah od −1 do 1.
const ROB = [[-1, -1], [1, -1], [1, 1], [-1, 1], [-1, -1]];
const CRKA = [[[-0.35, -0.6], [-0.35, 0.6], [0.45, 0.6]], [[-0.35, 0.05], [0.25, 0.05]]];

const st = (v, d = 0) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const krajse = (v) => st(abs(v) < 5e-9 ? 0 : v, 2).replace(/,?0+$/, (r) => (r.startsWith(",") ? "" : r.replace(/0+$/, "")));
const r1 = (v) => +v.toFixed(1);
const na01 = (v) => round(v * 10) / 10 + 0;
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const stevilo = (a, b) => {
  [a, b] = [a, b].map((v) => round(v * 100) / 100 + 0);
  if (!b) return krajse(a);
  const im = `${abs(b) === 1 ? "" : krajse(abs(b))}i`;
  return a ? `${krajse(a)} ${b < 0 ? "−" : "+"} ${im}` : `${b < 0 ? "−" : ""}${im}`;
};
const kotSt = (r) => st(round((r * 1800) / PI) / 10, Number.isInteger(round((r * 1800) / PI) / 10) ? 0 : 1) + "°";

export const SKICE = {};

SKICE.kvadratek = (root) => {
  const el = root.querySelector(".skica");
  const izvirnik = el.querySelector(".izvirnik");
  const preslikan = el.querySelector(".preslikan");
  const ozadje = el.querySelector(".ozadje");
  const roc = el.querySelector(".rocaj");
  const lik = roc.querySelector(".lik");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let [x, y] = [2, 1];
  let vrsta = "kvadrat";
  let e = { k: 1 };
  let narisan = 0; // merilo, pri katerem je narisan lik v ročaju

  const L = 30;
  const DN = 24;
  // Mreža celih števil okna s središčem (a, b); oznake so zunaj okvira, da jih kvadratek ne prekrije.
  const mreza = (W, k, a, b) => {
    const w = W - L - 10;
    const X = (u) => L + (u - a + VID) * k;
    const Y = (v) => 8 + (VID - v + b) * k;
    let s = `<rect class="okno" x="${L}" y="8" width="${r1(w)}" height="${r1(w)}"/>`;
    for (let u = ceil(a - VID) + 0; u <= floor(a + VID); u++) s += `<path class="${u ? "mreza" : "os"}" d="M${r1(X(u))} 8V${r1(8 + w)}"/>` + T(X(u), 8 + w + 16, st(u), "sr mu");
    for (let v = ceil(b - VID) + 0; v <= floor(b + VID); v++) s += `<path class="${v ? "mreza" : "os"}" d="M${L} ${r1(Y(v))}H${r1(L + w)}"/>` + T(L - 5, Y(v) + 4.5, v ? `${v === 1 ? "" : v === -1 ? "−" : st(v)}i` : "0", "de mu");
    return { s, X, Y };
  };
  // Lomljenka v koordinatah kvadratka → pot; `kam` vrne točko na zaslonu.
  const pot = (toc, kam, n) => {
    const out = [];
    for (let i = 1; i < toc.length; i++)
      for (let j = i > 1 ? 1 : 0; j <= n; j++) out.push(kam(toc[i - 1][0] + ((toc[i][0] - toc[i - 1][0]) * j) / n, toc[i - 1][1] + ((toc[i][1] - toc[i - 1][1]) * j) / n));
    return `M${out.map(([p, q]) => `${r1(p)} ${r1(q)}`).join("L")}`;
  };
  const narisi = (kam, n, ploska) =>
    `<path class="polje${ploska ? " ploska" : ""}" d="${pot(ROB, kam, n)}Z"/><path class="crka" d="${CRKA.map((c) => pot(c, kam, n)).join("")}"/>` +
    `<path class="desno" d="${pot([[-1, -1], [1, -1]], kam, n)}"/><path class="gor" d="${pot([[-1, -1], [-1, 1]], kam, n)}"/>`;

  const opis = (dolzina, kot) => {
    const nic = !x && !y;
    if (vrsta === "konj") return "Slika je enako velik kvadrat, a prezrcaljen: črka F je obrnjena in oranžna stranica kaže navzdol. Zato z̄ ni holomorfna.";
    if (vrsta === "abs2")
      return nic
        ? "V točki 0 enačbi veljata in odvod je 0, v okolici pa ne. Zato |z|² ni holomorfna niti v 0."
        : "Slika je sploščena v daljico na realni osi. Obe stranici padeta na isto premico, zato |z|² tu ni odvedljiva.";
    if (nic) return "V točki 0 je odvod 0. Sliki korakov iz 0 imata nasprotni smeri (90° postane 180°), celota ni podobna kvadratu.";
    if (hypot(x, y) < 0.75) return "Blizu 0 je odvod majhen in kvadratek zanj ni dovolj droben: slika je vidno popačena.";
    return `Slika je skoraj kvadrat, zavrten za ${kotSt(abs(kot))}${kot < 0 ? " v smeri urnega kazalca" : ""} in raztegnjen približno s faktorjem ${st(dolzina, 2)}.`;
  };

  const slika = () => {
    const F = FUNKCIJE[vrsta];
    const [a, b] = F.f(x, y);
    const [fx, fy] = F.d(x, y);
    const korak = (v) => (hypot(...v) ? `${st(hypot(...v), 2)}; ${kotSt(atan2(v[1] + 0, v[0]))}` : "0; brez smeri");
    const cr = abs(fx[0] - fy[1]) < 1e-9 && abs(fx[1] + fy[0]) < 1e-9;
    const besedilo = opis(hypot(...fx), atan2(fx[1], fx[0]));
    m("z", stevilo(x, y));
    m("ime", F.ime);
    m("w", stevilo(a, b));
    m("fx", korak(fx));
    m("fy", korak(fy));
    m("cr", cr ? (vrsta === "abs2" ? "veljata le v 0" : "veljata") : "ne veljata");
    m("hol", vrsta === "kvadrat" ? "povsod" : "nikjer");
    const stanje = el.querySelector(".stanje");
    if (stanje.textContent !== besedilo) stanje.textContent = besedilo;
    roc.setAttribute("aria-valuenow", x);
    roc.setAttribute("aria-valuetext", `z₀ = ${stevilo(x, y)}, slika ${stevilo(a, b)}. ${besedilo}`);
    el.querySelectorAll("button[data-f]").forEach((g) => g.setAttribute("aria-pressed", String(g.dataset.f === vrsta)));
    el.querySelectorAll("button[data-z]").forEach((g) => g.setAttribute("aria-pressed", String(g.dataset.z === `${x};${y}`)));

    const W = izvirnik.clientWidth;
    if (!W) return;
    const k = (W - L - 10) / (2 * VID);
    const H = r1(8 + W - L - 10 + DN);
    e = { k };
    for (const g of [izvirnik, preslikan]) {
      g.setAttribute("viewBox", `0 0 ${W} ${H}`);
      g.setAttribute("height", H);
    }
    const z = mreza(W, k, 0, 0);
    ozadje.innerHTML = z.s;
    // Med potegom se lik ne nariše na novo: odstranjeni element pod prstom ne bi več dobival dogodkov.
    if (narisan !== k) lik.innerHTML = narisi((p, q) => [p * POL * k, -q * POL * k], 1);
    narisan = k;
    roc.setAttribute("transform", `translate(${r1(z.X(x))} ${r1(z.Y(y))})`);
    const w = mreza(W, k, a, b);
    preslikan.innerHTML = w.s + narisi((p, q) => {
      const [u, v] = F.f(x + p * POL, y + q * POL);
      return [w.X(u), w.Y(v)];
    }, 16, vrsta === "abs2");
    preslikan.setAttribute("aria-label", `Slika kvadratka okoli ${stevilo(a, b)} v ravnini w. ${besedilo}`);
  };
  const nastavi = (a, b) => {
    x = na01(max(-MEJA, min(MEJA, a)));
    y = na01(max(-MEJA, min(MEJA, b)));
    slika();
  };

  el.querySelectorAll("button[data-f]").forEach((g) => g.addEventListener("click", () => ((vrsta = g.dataset.f), slika())));
  el.querySelectorAll("button[data-z]").forEach((g) => g.addEventListener("click", () => nastavi(...g.dataset.z.split(";").map(Number))));

  let zacetek = null;
  // Safari na iPhonu za <g> ne upošteva touch-action, zato pomik strani ob prijemu ročaja ustavi šele touchstart.
  roc.addEventListener("touchstart", (ev) => ev.preventDefault(), { passive: false });
  roc.addEventListener("pointerdown", (ev) => {
    zacetek = { px: ev.clientX, py: ev.clientY, x, y };
    roc.setPointerCapture(ev.pointerId);
  });
  roc.addEventListener("pointermove", (ev) => {
    if (zacetek) nastavi(zacetek.x + (ev.clientX - zacetek.px) / e.k, zacetek.y - (ev.clientY - zacetek.py) / e.k);
  });
  for (const k of ["pointerup", "pointercancel"]) roc.addEventListener(k, () => (zacetek = null));
  roc.addEventListener("keydown", (ev) => {
    const s = { ArrowLeft: [-0.1, 0], ArrowRight: [0.1, 0], ArrowUp: [0, 0.1], ArrowDown: [0, -0.1] }[ev.key];
    if (!s) return;
    ev.preventDefault();
    nastavi(x + s[0], y + s[1]);
  });

  let sir = 0;
  new ResizeObserver(() => {
    const w = izvirnik.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
  slika();
};
