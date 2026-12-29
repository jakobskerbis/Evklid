// Interaktivna skica lekcije o majhnih nihanjih: enaki črpalki (m, k) povezuje cev k_v. Začetna odmika razstavimo na
// načina η₁ = (x_A + x_B)/2 in η₂ = (x_A − x_B)/2; energija načina je stalna, energija črpalke ne.
const { PI, sin, cos, abs, sqrt, min, max, round } = Math;
const MASA = 400; // kg
const TOGOST = 1e6; // N/m
const TM = 1.4; // s, časovna os
const XM = 10; // mm, največji odmik
const POCASI = 10;
const SIR = 28; // px, polovica širine črpalke v slike.html

const st = (v, d = 0) => (abs(v) < 0.5 * 10 ** -d ? 0 : v + 1e-9).toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

/** Začetna odmika v mm, togost cevi v N/m → vse o gibanju; energije v J. */
const gibanje = (xa, xb, kv) => {
  const n = [(xa + xb) / 2, (xa - xb) / 2];
  const w = [sqrt(TOGOST / MASA), sqrt((TOGOST + 2 * kv) / MASA)];
  const eta = (i, t) => n[i] * cos(w[i] * t);
  const v = (i, t) => -n[i] * w[i] * sin(w[i] * t);
  const ena = (x, h) => (0.5 * TOGOST * x * x + 0.5 * MASA * h * h) * 1e-6;
  return {
    n,
    w,
    eta,
    x: (c, t) => eta(0, t) + (c ? -1 : 1) * eta(1, t),
    ovoj: (c, t) => sqrt(max(0, n[0] ** 2 + n[1] ** 2 + (c ? -2 : 2) * n[0] * n[1] * cos((w[1] - w[0]) * t))),
    nacina: [0, 1].map((i) => MASA * w[i] ** 2 * n[i] ** 2 * 1e-6),
    mase: (t) => [ena(eta(0, t) + eta(1, t), v(0, t) + v(1, t)), 0.5 * kv * (2 * eta(1, t)) ** 2 * 1e-6, ena(eta(0, t) - eta(1, t), v(0, t) - v(1, t))],
    tp: w[1] > w[0] ? PI / (w[1] - w[0]) : null,
  };
};

const iz = (n) => `${/^[3-7]$/.test(n) ? "s" : "z"} ${n}`;
const besedilo = (g, z, kv) => {
  if (!z[0] && !z[1]) return "Črpalki mirujeta v ravnovesni legi. Povleci eno od njiju.";
  if (!kv) return "Brez vezi niha vsaka črpalka zase in obdrži svojo energijo. Frekvenci načinov sta enaki.";
  if (!g.n[1]) return "Samo prvi način: črpalki nihata skupaj, cev se ne deformira. Energija se med njima ne seli.";
  if (!g.n[0]) return "Samo drugi način: črpalki nihata nasprotno in enako močno. Energija se med njima ne seli.";
  const [a, b] = z.map((x) => st(abs(x)));
  return `Vzbujena sta oba načina. Po ${st(g.tp, 2)}\u00a0s si črpalki zamenjata amplitudi: A gre ${iz(a)} na ${b}\u00a0mm, B ${iz(b)} na ${a}\u00a0mm.${g.tp > TM ? " Na sliki je šele začetek." : ""}`;
};

export const SKICE = {};

SKICE.cev = (root) => {
  const el = root.querySelector(".skica");
  const q = (s) => el.querySelector(s);
  const m = (k, v) => (q(`[data-m="${k}"]`).textContent = v);
  const prizor = q(".prizor");
  const crpalki = [...el.querySelectorAll(".crpalka")];
  const vnos = { t: q('[data-d="t"]'), kv: q('[data-d="kv"]') };
  const igraj = q("[data-igraj]");
  const z = [10, 0];
  let t = 0;
  let ura = 0;
  let g;
  let W = 0;

  const mm = () => min(2.6 * (W / 328), 5);
  const sredina = (c) => W * (c ? 0.72 : 0.28);
  const Yv = 40;

  const vzmet = (x1, x2, k, sir) => {
    const n = 5;
    const rob = 7;
    const d = (x2 - x1 - 2 * rob) / (2 * n);
    let s = `M${r2(x1)} ${Yv}h${rob}`;
    for (let i = 0; i < 2 * n; i++) s += `L${r2(x1 + rob + d * (i + 0.5))} ${Yv + (i % 2 ? 9 : -9)}`;
    return `<path class="${k}" style="stroke-width:${sir}" d="${s}L${r2(x2 - rob)} ${Yv}H${r2(x2)}"/>`;
  };
  const narisiPrizor = () => {
    const kv = +vnos.kv.value;
    const x = [0, 1].map((c) => g.x(c, t));
    const X = x.map((v, c) => sredina(c) + v * mm());
    let s = `<path class="stena" d="M4 10V72M${r2(W - 4)} 10V72"/>` + vzmet(4, X[0] - SIR, "vzmet", 1.7) + vzmet(X[1] + SIR, W - 4, "vzmet", 1.7);
    s += kv ? vzmet(X[0] + SIR, X[1] - SIR, "cev", r2(1.6 + kv * 11)) : `<path class="cev ni" style="stroke-width:1.6" d="M${r2(X[0] + SIR)} ${Yv}H${r2(X[1] - SIR)}"/>`;
    for (const c of [0, 1]) {
      s += `<path class="ravn" d="M${r2(sredina(c))} 68V84"/><path class="stena ${c ? "cb" : "ca"}" style="stroke-width:3" d="M${r2(sredina(c))} 76H${r2(X[c])}"/>`;
      s += T(sredina(c), 101, `${c ? "B" : "A"}: ${st(x[c], 1)} mm`, "sr k");
      crpalki[c].setAttribute("transform", `translate(${r2(X[c])} ${Yv})`);
    }
    s += T(W / 2, 90, kv ? "cev" : "brez cevi", "sr mu");
    q(".ozadje").innerHTML = s;
  };

  // Dve vrstici s skupno časovno osjo, pod njima energijski trak. Mirni del se riše ob spremembi začetka, živi ob času.
  const L = 34;
  const D = 14;
  const VR = [40, 102];
  const Xt = (s, w) => L + (s / TM) * (w - L - D);
  const plosci = [
    { svg: q(".po-c"), f: (i, s) => g.x(i, s), ovoj: (i, s) => g.ovoj(i, s), ime: ["odmik A", "odmik B"], c: ["a", "b"] },
    { svg: q(".po-n"), f: (i, s) => g.eta(i, s), ime: ["1. način: skupaj", "2. način: nasprotno"], c: ["1", "2"] },
  ];
  const krivulja = (f, i, w) => {
    let d = "";
    for (let k = 0; k <= 420; k++) d += `${k ? "L" : "M"}${r2(Xt((TM * k) / 420, w))} ${r2(VR[i] - 2 * f((TM * k) / 420))}`;
    return d;
  };
  const mirno = (p) => {
    const w = p.svg.clientWidth;
    let s = "";
    for (let k = 0; k <= 7; k++) s += `<path class="mr" d="M${r2(Xt(k / 5, w))} 18V124"/>` + (k < 7 ? T(Xt(k / 5, w), 138, st(k / 5, k ? 1 : 0), "sr mu") : "");
    s += T(w - 4, 138, "1,4 s", "de mu");
    for (const i of [0, 1]) {
      s += `<path class="mr" d="M${L} ${VR[i]}H${w - D}"/>` + T(L - 5, VR[i] - 12, "10", "de mu") + T(L - 5, VR[i] + 4.5, "0", "de mu") + T(L - 5, VR[i] + 21, "−10", "de mu");
      if (p.ovoj && g.n[0] && g.n[1]) for (const pr of [1, -1]) s += `<path class="ovoj" d="${krivulja((u) => pr * p.ovoj(i, u), i, w)}"/>`;
      s += `<path class="pot c${p.c[i]}" d="${krivulja((u) => p.f(i, u), i, w)}"/>`;
      s += T(w - D, VR[i] - 25, `${p.ime[i]} [mm]`, "de k ob");
    }
    p.svg.setAttribute("viewBox", `0 0 ${w} 188`);
    p.svg.setAttribute("height", 188);
    p.svg.querySelector(".mirno").innerHTML = s;
  };
  const trak = (w, deli) => {
    const vse = deli.reduce((a, d) => a + d.e, 0);
    const [x0, sir] = [16, w - 32];
    let s = `<rect x="${x0}" y="147" width="${sir}" height="18" style="fill:none" class="mr"/>`;
    let x = x0;
    deli.forEach((d) => {
      const b = vse ? (d.e / vse) * sir : 0;
      if (b > 0.5) s += `<rect class="${d.k}" x="${r2(x)}" y="147" width="${r2(max(0.5, b - 1.5))}" height="18"/>`;
      x += b;
    });
    deli.forEach((d, i) => {
      const [tx, a] = i === 0 ? [x0, ""] : i === deli.length - 1 ? [x0 + sir, "de"] : [x0 + sir / 2, "sr"];
      s += T(tx, 181, `${d.ime} ${st(d.e, 1)} J`, `k ${a}`);
    });
    return s;
  };
  const zivo = () => {
    const [ea, ec, eb] = g.mase(t);
    const deli = [
      [{ ime: "A", e: ea, k: "fa" }, { ime: "cev", e: ec, k: "fc" }, { ime: "B", e: eb, k: "fb" }],
      [{ ime: "1. način", e: g.nacina[0], k: "f1" }, { ime: "2. način", e: g.nacina[1], k: "f2" }],
    ];
    plosci.forEach((p, j) => {
      const w = p.svg.clientWidth;
      const x = r2(Xt(t, w));
      let s = `<path class="zdaj" d="M${x} 18V63M${x} 82V124"/>`; // vrzel za napis spodnje vrstice
      for (const i of [0, 1]) s += `<circle class="tocka f${p.c[i]}" cx="${x}" cy="${r2(VR[i] - 2 * p.f(i, t))}" r="5"/>`;
      p.svg.querySelector(".zivo").innerHTML = s + trak(w, deli[j]);
      p.svg.setAttribute("aria-label", `${j ? "Načina" : "Črpalki"} ob času ${st(t, 2)} s: ${deli[j].map((d) => `${d.ime} ${st(d.e, 1)} J`).join(", ")}.`);
    });
    m("t", `${st(t, 2)}\u00a0s`);
    vnos.t.value = t;
    vnos.t.setAttribute("aria-valuetext", `${st(t, 2)} sekunde`);
    narisiPrizor();
  };

  const slika = () => {
    const kv = +vnos.kv.value;
    g = gibanje(z[0], z[1], kv * 1e6);
    const oba = g.n[0] && g.n[1] && kv;
    m("kv", `${st(kv, 3)}\u00a0MN/m`);
    vnos.kv.setAttribute("aria-valuetext", `${st(kv, 3)} meganewtona na meter`);
    m("f1", `${st(g.w[0] / 2 / PI, 2)} Hz`);
    m("f2", `${st(g.w[1] / 2 / PI, 2)} Hz`);
    m("tp", oba ? `${st(g.tp, 2)} s` : "ni selitve");
    m("E", `${st(g.nacina[0] + g.nacina[1], 1)} J`);
    const b = besedilo(g, z, kv);
    if (q(".stanje").textContent !== b) q(".stanje").textContent = b;
    el.querySelectorAll("[data-z]").forEach((x) => x.setAttribute("aria-pressed", String(x.dataset.z === z.join(";"))));
    crpalki.forEach((c, i) => {
      c.setAttribute("aria-valuenow", z[i]);
      c.setAttribute("aria-valuetext", `${st(z[i])} milimetrov`);
    });
    W = prizor.clientWidth;
    if (!W) return;
    prizor.setAttribute("viewBox", `0 0 ${W} 112`);
    prizor.setAttribute("height", 112);
    plosci.forEach(mirno);
    zivo();
  };

  const ustavi = () => {
    cancelAnimationFrame(ura);
    ura = 0;
    igraj.textContent = "Spusti";
  };
  const zacni = () => {
    if (t >= TM) t = 0;
    let prej = null;
    const korak = (zdaj) => {
      if (!el.isConnected) return ustavi();
      if (prej !== null) t = min(TM, t + min(zdaj - prej, 100) / 1000 / POCASI);
      prej = zdaj;
      if (W) zivo();
      if (t >= TM) return ustavi();
      ura = requestAnimationFrame(korak);
    };
    igraj.textContent = "Ustavi";
    ura = requestAnimationFrame(korak);
  };
  const zacetek = (a, b) => {
    ustavi();
    t = 0;
    [z[0], z[1]] = [a, b].map((v) => max(-XM, min(XM, round(v))));
    slika();
  };

  igraj.addEventListener("click", () => (ura ? ustavi() : zacni()));
  vnos.t.addEventListener("input", () => {
    ustavi();
    t = +vnos.t.value;
    zivo();
  });
  vnos.kv.addEventListener("input", slika);
  for (const b of el.querySelectorAll("[data-z]")) b.addEventListener("click", () => zacetek(...b.dataset.z.split(";").map(Number)));

  let prijem = null;
  crpalki.forEach((c, i) => {
    const premakni = (v) => zacetek(i ? z[0] : v, i ? v : z[1]);
    // Safari na iPhonu za <g> ne upošteva touch-action, zato pomik strani ob prijemu ustavi šele touchstart.
    c.addEventListener("touchstart", (e) => e.preventDefault(), { passive: false });
    c.addEventListener("pointerdown", (e) => {
      ustavi();
      prijem = { x: e.clientX, z: g.x(i, t) };
      c.setPointerCapture(e.pointerId);
    });
    c.addEventListener("pointermove", (e) => prijem && premakni(prijem.z + (e.clientX - prijem.x) / mm()));
    for (const k of ["pointerup", "pointercancel"]) c.addEventListener(k, () => (prijem = null));
    c.addEventListener("keydown", (e) => {
      const d = { ArrowLeft: -1, ArrowDown: -1, ArrowRight: 1, ArrowUp: 1, PageUp: 5, PageDown: -5, Home: -99, End: 99 }[e.key];
      if (!d) return;
      e.preventDefault();
      premakni(z[i] + d);
    });
  });

  slika();
  let sir = 0;
  new ResizeObserver(() => {
    const w = prizor.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(q(".oder"));
};
