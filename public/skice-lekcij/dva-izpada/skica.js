// Interaktivna skica lekcije o slučajnih vektorjih: strežnika stojita 10 % in q % časa, učenec premika prekrivanje
// izpadov p (v odstotkih časa). Robni verjetnosti se ne spremenita, skupna porazdelitev in ρ se.
const { abs, min, max, round, sqrt } = Math;
const PX = 10; // %, izpad prvega strežnika

const st = (v, d = 0) => (abs(v) < 0.5 * 10 ** -d ? 0 : v + 1e-9).toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const spr = (v) => (abs(v) < 0.005 ? "±0" : (v > 0 ? "+" : "") + st(v, 2));
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${y}" class="${k}">${s}</text>`;

/** Prekrivanje p in izpad drugega strežnika q (v %) → verjetnosti celic, kovarianca, ρ ter E in D števila izpadlih. */
const vektor = (p, q) => {
  const [x, y, o] = [PX / 100, q / 100, p / 100];
  const K = o - x * y;
  const [dx, dy] = [x * (1 - x), y * (1 - y)];
  return { p11: o, p10: x - o, p01: y - o, p00: 1 - x - y + o, K, rho: K / sqrt(dx * dy), E: x + y, D: dx + dy + 2 * K };
};

const besedilo = (p, q) => {
  const neodv = (PX * q) / 100;
  if (p === 0) return "Izpada se nikoli ne prekrivata in stran ves čas dela. Tako je, če strežnika na primer ugašamo izmenično.";
  if (p === PX) return q === PX ? "Strežnika stojita vedno hkrati. Drugi strežnik proti izpadu ne pomaga." : "Kadar stoji prvi, stoji tudi drugi. Drugi strežnik proti izpadu prvega ne pomaga.";
  if (p === neodv) return `Strežnika sta neodvisna: v vsaki celici je produkt robnih verjetnosti, za oba izpada 0,10 · ${st(q / 100, 2)} = ${st(p / 100, 2)}.`;
  return `Izpada se prekrivata ${p < neodv ? "redkeje" : "pogosteje"} kot pri neodvisnih strežnikih: stran ne dela ${p} % časa namesto ${neodv} %.`;
};
const OPAZI = {
  10: `<b>Opazi:</b> vsote v tabeli in povprečje 0,20 so ostali enaki, disperzija pa je med skrajnima legama zrasla z 0,16 na 0,36. Koeficient ρ gre le od −0,11 do 1. Do −1 ne pride, ker prekrivanje ne more biti manjše od nič. <span class="navod"><b>Zdaj napovej:</b> ali bo ρ še dosegel 1, če drugi strežnik stoji 30 % časa? Izberi 30 % in preizkusi.</span>`,
  30: "<b>Opazi:</b> zdaj gre ρ le od −0,22 do 0,51. Enice ne doseže, ker drugi strežnik stoji dlje kot prvi in izpada ne moreta sovpasti. Robni porazdelitvi torej omejita, kateri ρ so sploh mogoči.",
};

export const SKICE = {};

SKICE.prekrivanje = (root) => {
  const el = root.querySelector(".skica");
  const q$ = (s) => el.querySelector(s);
  const m = (k, v) => (q$(`[data-m="${k}"]`).textContent = v);
  const trak = q$(".trak");
  const os = q$(".os");
  const rocaj = q$(".izpad");
  const videno = { 10: null, 30: null }; // preizkušeni razpon prekrivanja pri vsakem q
  let p = 1;
  let q = 10;
  let W = 0;

  const enota = () => (W - 32) / (PX + q); // px na odstotek časa
  const X = (v) => 16 + v * enota();

  const narisi = () => {
    trak.setAttribute("viewBox", `0 0 ${W} 136`);
    trak.setAttribute("height", 136);
    // Izpad prvega je [q, q + 10], izpad drugega [p, p + q]: prekrivata se natanko p odstotkov.
    q$(".ozadje").innerHTML = `<rect class="fx" x="${r2(X(q))}" y="8" width="${r2(PX * enota())}" height="42" rx="7"/>` + T(16, 34, `1. strežnik: ${PX} %`, "k") + T(16, 126, `2. strežnik: ${q} %`, "k");
    rocaj.setAttribute("transform", `translate(${r2(X(p))} 0)`);
    rocaj.firstElementChild.setAttribute("width", r2(q * enota()));
    const [a, b] = [r2(X(q)), r2(X(q + p))];
    const s = X(p + q / 2);
    q$(".ospredje").innerHTML =
      (p ? `<path class="fo" d="M${a} 8H${b}V50H${a}ZM${a} 58H${b}V104H${a}Z"/>` : "") +
      `<path class="rob" d="M${a} 4V110M${b} 4V110"/><path class="pusc" d="M${r2(s - 14)} 81H${r2(s + 14)}M${r2(s - 8)} 75L${r2(s - 14)} 81L${r2(s - 8)} 87M${r2(s + 8)} 75L${r2(s + 14)} 81L${r2(s + 8)} 87"/>` +
      T(min(W - 46, max(X(q + p / 2), 176)), 126, `oba: ${p} %`, "k sr to");
  };
  const narisiOs = (v) => {
    const R = (r) => W / 2 + r * (W / 2 - 24);
    const [r0, r1] = videno[q].map((x) => vektor(x, q).rho);
    let s = `<path class="mr" d="M${r2(R(-1))} 34H${r2(R(1))}"/>`;
    for (const r of [-1, -0.5, 0, 0.5, 1]) s += `<path class="mr" d="M${r2(R(r))} 27V41"/>` + T(R(r), 59, st(r, r % 1 ? 1 : 0), "sr mu");
    s += `<rect class="pas" x="${r2(R(r0))}" y="28" width="${r2(max(0.1, R(r1) - R(r0)))}" height="12"/>`;
    if (videno[q][0] === 0) s += `<path class="meja" d="M${r2(R(r0))} 24V44"/>`;
    if (videno[q][1] === PX) s += `<path class="meja" d="M${r2(R(r1))} 24V44"/>`;
    s += `<circle class="kaz" cx="${r2(R(v.rho))}" cy="34" r="8"/>` + T(min(R(v.rho), W - 46), 17, `ρ = ${st(v.rho, 2)}`, "k sr");
    os.setAttribute("viewBox", `0 0 ${W} 66`);
    os.setAttribute("height", 66);
    os.innerHTML = s;
    os.setAttribute("aria-label", `Korelacijski koeficient na osi od −1 do 1: ${st(v.rho, 2)}.`);
  };

  const slika = () => {
    const v = vektor(p, q);
    const prej = videno[q] || [p, p];
    videno[q] = [min(prej[0], p), max(prej[1], p)];
    for (const [c, z] of [["00", 1], ["01", -1], ["10", -1], ["11", 1]]) {
      m(`p${c}`, st(v[`p${c}`], 2));
      m(`d${c}`, spr(z * v.K));
    }
    m("s0", st(1 - q / 100, 2));
    m("s1", st(q / 100, 2));
    m("oba", `${p} % časa`);
    m("pog", st(p / PX, 1));
    m("E", st(v.E, 2));
    m("D", st(v.D, 2));
    const b = besedilo(p, q);
    if (q$(".stanje").textContent !== b) q$(".stanje").textContent = b;
    const konec = videno[q][0] === 0 && videno[q][1] === PX;
    q$('[data-m="opazi"]').innerHTML = OPAZI[q];
    q$(".opazi").classList.toggle("skrit", !konec);
    q$(".caka").hidden = konec;
    for (const g of el.querySelectorAll("[data-p]")) {
      g.setAttribute("aria-pressed", String(q === 10 && +g.dataset.p === p));
    }
    for (const g of el.querySelectorAll("[data-q]")) g.setAttribute("aria-pressed", String(+g.dataset.q === q));
    rocaj.setAttribute("aria-valuenow", p);
    rocaj.setAttribute("aria-valuetext", `oba strežnika stojita ${p} % časa, ρ = ${st(v.rho, 2)}`);
    W = trak.clientWidth;
    if (!W) return;
    narisi();
    narisiOs(v);
  };
  const premakni = (v) => {
    const n = max(0, min(PX, round(v)));
    if (n === p) return;
    p = n;
    slika();
  };

  for (const g of el.querySelectorAll("[data-p]")) g.addEventListener("click", () => ([p, q] = [+g.dataset.p, 10], slika()));
  for (const g of el.querySelectorAll("[data-q]"))
    g.addEventListener("click", () => {
      if (+g.dataset.q === q) return;
      q = +g.dataset.q;
      p = (PX * q) / 100; // začnemo pri neodvisnosti
      slika();
    });

  let prijem = null;
  // Safari na iPhonu za <g> ne upošteva touch-action, zato pomik strani ob prijemu ustavi šele touchstart.
  rocaj.addEventListener("touchstart", (e) => e.preventDefault(), { passive: false });
  rocaj.addEventListener("pointerdown", (e) => {
    prijem = { x: e.clientX, p };
    rocaj.setPointerCapture(e.pointerId);
  });
  rocaj.addEventListener("pointermove", (e) => prijem && premakni(prijem.p + (e.clientX - prijem.x) / enota()));
  for (const k of ["pointerup", "pointercancel"]) rocaj.addEventListener(k, () => (prijem = null));
  rocaj.addEventListener("keydown", (e) => {
    const d = { ArrowLeft: -1, ArrowDown: -1, ArrowRight: 1, ArrowUp: 1, PageUp: 5, PageDown: -5, Home: -99, End: 99 }[e.key];
    if (!d) return;
    e.preventDefault();
    premakni(p + d);
  });

  slika();
  let sir = 0;
  new ResizeObserver(() => {
    const w = trak.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(q$(".oder"));
};
