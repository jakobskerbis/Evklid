// Interaktivna skica lekcije o Gibbsovi energiji: dolina G(ξ) = ξ·ΔrG° + RT[(1 − ξ)ln(1 − ξ) + ξ ln ξ] za A ⇌ B.
// Tangenta v ξ seka robova pri μ_A = RT ln(1 − ξ) in μ_B = ΔrG° + RT ln ξ, zato je razlika presečišč ravno ΔrG.
const { abs, log, log10, exp, max, min, round } = Math;
const R = 8.314e-3; // kJ/(mol K)
const NACINI = {
  ab: { t: 298.15, d: 2, x: 0.1, a: "A", b: "B", ca: "A", cb: "B" },
  krv: { t: 310.15, d: 1.7, x: 0.5, a: "G6P", b: "F6P", ca: "G", cb: "F" },
};
const YMIN = -9;
const YMAX = 7;

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const pred = (v) => {
  const s = st(v, 1);
  return /^−?0,0$/.test(s) ? "0,0" : v > 0 ? `+${s}` : s;
};
const kol = (v) => st(v, v >= 100 ? 0 : v >= 10 ? 1 : v >= 0.1 ? 2 : v >= 0.01 ? 3 : 4);
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const C = (x1, y1, x2, y2, k) => `<path class="${k}" d="M${r2(x1)} ${r2(y1)}L${r2(x2)} ${r2(y2)}"/>`;
const DRG = "Δ<sub>r</sub><i>G</i>°";
const DG = (st0) => `Δ<tspan dy="3" font-size="10">r</tspan><tspan dy="-3" font-style="italic">G</tspan>${st0 ? "°" : ""}`;
// Puščica od (x1, y1) do (x2, y2), navpična ali vodoravna; pri ničelni dolžini kratka prečka.
const puscica = (x1, y1, x2, y2, k) => {
  const nav = x1 === x2;
  const l = nav ? y2 - y1 : x2 - x1;
  const prec = nav ? `M${r2(x1 - 6)} ${r2(y1)}H${r2(x1 + 6)}` : `M${r2(x1)} ${r2(y1 - 6)}V${r2(y1 + 6)}`;
  if (abs(l) < 3) return `<path class="${k}" d="${prec}"/>`;
  const s = (l > 0 ? -1 : 1) * min(7, abs(l) * 0.6);
  const ost = nav ? `M${r2(x2 - 5)} ${r2(y2 + s)}L${r2(x2)} ${r2(y2)}L${r2(x2 + 5)} ${r2(y2 + s)}` : `M${r2(x2 + s)} ${r2(y2 - 5)}L${r2(x2)} ${r2(y2)}L${r2(x2 + s)} ${r2(y2 + 5)}`;
  return `<path class="${k}" d="${prec}M${r2(x1)} ${r2(y1)}L${r2(x2)} ${r2(y2)}${ost}"/>`;
};

export const SKICE = {};

SKICE.dolina = (root) => {
  const el = root.querySelector(".skica");
  const [dol, les] = el.querySelectorAll(".oder svg");
  const risba = dol.querySelector('[data-r="risba"]');
  const roc = { x: dol.querySelector('[data-r="x"]'), b: dol.querySelector('[data-r="b"]') };
  const vnos = Object.fromEntries([...el.querySelectorAll("input")].map((x) => [x.dataset.d, x]));
  const gumb = (g) => el.querySelector(`[data-g="${g}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let nacin = "ab";
  let { x: xi, d } = NACINI.ab;
  let tek = 0;
  let mere = null; // geometrija za vlečenje

  const RT = () => R * NACINI[nacin].t;
  const dno = () => 1 / (1 + exp(d / RT()));
  const xln = (v) => (v > 0 ? v * log(v) : 0);
  const G = (x) => x * d + RT() * (xln(1 - x) + xln(x));

  const slika = () => {
    const W = dol.clientWidth;
    if (!W) return;
    const n = NACINI[nacin];
    const rt = RT();
    const xe = dno();
    const K = exp(-d / rt);
    const Q = xi / (1 - xi);
    const naDnu = abs(xi - xe) < 1e-9;
    const g = naDnu ? 0 : d + rt * log(Q); // −∞ in +∞ pri čistih snoveh
    const smer = naDnu ? 0 : g < 0 ? 1 : -1;

    // Dolina
    const H = 330;
    const L = 34;
    const D = W - 92;
    const X = (x) => L + x * (D - L);
    const Y = (v) => 30 + ((YMAX - v) / (YMAX - YMIN)) * (H - 76);
    const Yo = (v) => max(Y(YMAX), min(Y(YMIN), Y(v)));
    mere = { X, Y, L, D };
    let a = "";
    for (const v of [-8, -4, 0, 4]) a += C(L, Y(v), D, Y(v), "mreza") + T(L - 6, Y(v) + 4, st(v, 0), "de mu");
    for (const v of [0, 0.5, 1]) a += C(X(v), Y(YMIN), X(v), Y(YMIN) + 5, "os") + T(X(v), Y(YMIN) + 19, st(v, v % 1 ? 1 : 0), "sr mu");
    a += `<path class="os" d="M${L} ${r2(Y(YMAX))}V${r2(Y(YMIN))}H${r2(D)}V${r2(Y(YMAX))}"/>` + T((L + D) / 2, H - 6, `ξ (delež ${n.b})`, "sr mu");
    a += C(X(0), Y(0), X(1), Y(d), "brez");
    // Puščici ob robu: razlika višin krajišč in razlika presečišč tangente.
    const x0 = D + 32;
    const x1 = D + 70;
    a += C(D, Y(0), x0 + 6, Y(0), "pom0") + C(D, Y(d), x0 + 6, Y(d), "pom0") + puscica(x0, Y(0), x0, Y(d), "p0") + T(x0, 18, DG(1), "sr k");
    const ma = xi < 1 ? rt * log(1 - xi) : -99;
    const mb = xi > 0 ? d + rt * log(xi) : -99;
    if (ma > YMIN) a += C(L, Y(ma), x1 + 6, Y(ma), "pom");
    if (mb > YMIN) a += C(D, Y(mb), x1 + 6, Y(mb), "pom");
    a += puscica(x1, Yo(ma), x1, Yo(mb), "p1") + T(x1, 18, DG(0), "sr k t1");
    let pot = "";
    for (let i = 0; i <= 120; i++) {
      const x = (1 - Math.cos((i / 120) * Math.PI)) / 2;
      pot += `${i ? "L" : "M"}${r2(X(x))} ${r2(Y(G(x)))}`;
    }
    a += `<path class="dolina" d="${pot}"/>`;
    // Tangenta, odrezana na spodnjem robu.
    if (xi === 0 || xi === 1) a += C(X(xi), Y(G(xi)), X(xi), Y(YMIN), "tan");
    else {
      const k = mb - ma;
      const xl = ma < YMIN ? (YMIN - ma) / k : 0;
      const xd = mb < YMIN ? (YMIN - ma) / k : 1;
      a += C(X(xl), Y(ma + k * xl), X(xd), Y(ma + k * xd), "tan");
    }
    a += `<circle class="dno" cx="${r2(X(xe))}" cy="${r2(Y(G(xe)))}" r="4.5"/>`;
    a += T(X(xe), Y(G(xe)) + 28, "dno", "sr k ob");
    a += `<circle class="dno" cx="${r2(X(0))}" cy="${r2(Y(0))}" r="4"/>` + T(X(0) + 7, Y(0) - 12, `čisti ${n.a}`, "ob") + T(X(1) - 14, Y(d) - 14, `čisti ${n.b}`, "de ob");
    dol.setAttribute("viewBox", `0 0 ${W} ${H}`);
    dol.setAttribute("height", H);
    risba.innerHTML = a;
    roc.x.setAttribute("transform", `translate(${r2(X(xi))} ${r2(Y(G(xi)))})`);
    roc.b.setAttribute("transform", `translate(${r2(X(1))} ${r2(Y(d))})`);
    const stalna = nacin === "krv";
    roc.b.style.display = stalna ? "none" : "";
    vnos.d.disabled = stalna;

    // Zmes (20 delcev) in logaritemska lestvica Q
    const V = les.clientWidth;
    const stB = round(20 * xi);
    const kor = min(30, (V - 32) / 10);
    const zx = (V - 9 * kor) / 2;
    let b = "";
    for (let i = 0; i < 20; i++) {
      const jeB = i >= 20 - stB;
      const cx = zx + (i % 10) * kor;
      const cy = 20 + (i > 9 ? 28 : 0);
      b += `<circle class="${jeB ? "db" : "da"}" cx="${r2(cx)}" cy="${cy}" r="11"/>` + T(cx, cy + 4.5, jeB ? n.cb : n.ca, "sr k");
    }
    b += T(V / 2, 80, `od 20 delcev: ${20 - stB} × ${n.a}, ${stB} × ${n.b}`, "sr mu");
    const Z = (q) => 26 + ((max(-2.6, min(2.6, log10(q))) + 2.6) / 5.2) * (V - 52);
    const yo = 150;
    b += C(14, yo, V - 14, yo, "os");
    for (const q of [0.01, 0.1, 1, 10, 100]) b += C(Z(q), yo - 4, Z(q), yo + 4, "os") + T(Z(q), yo + 52, st(q, q < 0.1 ? 2 : q < 1 ? 1 : 0), "sr mu");
    const xk = Z(K);
    const xq = xi === 0 ? 16 : xi === 1 ? V - 16 : Z(Q);
    const nalepka = (x, y, s, k) => T(max(44, min(V - 44, x)), y, s, `sr k ob ${k}`);
    b += `<path class="kk" d="M${r2(xk)} ${yo - 3}l-7 -12h14z"/>` + nalepka(xk, yo - 21, `K = ${kol(K)}`, "");
    b += puscica(xq, yo, xk, yo, "p1");
    b += `<path class="qq" d="M${r2(xq)} ${yo + 4}l-7 12h14z"/>` + nalepka(xq, yo + 31, xi === 1 ? "Q → ∞" : xi === 0 ? "Q = 0" : `Q = ${kol(Q)}`, "t1");
    les.setAttribute("viewBox", `0 0 ${V} 214`);
    les.setAttribute("height", 214);
    les.innerHTML = b;

    const gs = g === -Infinity ? "−∞" : g === Infinity ? "+∞" : `${pred(g)} kJ/mol`;
    const ds = `${pred(d)}\u00a0kJ/mol`;
    const xs = st(xi, 3);
    const qs = xi === 1 ? "→ ∞" : xi === 0 ? "0" : kol(Q);
    les.setAttribute("aria-label", `Zmes: ${20 - stB} delcev ${n.a}, ${stB} delcev ${n.b}. Q ${qs}, K ${kol(K)}.`);
    roc.x.setAttribute("aria-valuenow", r2(xi));
    roc.x.setAttribute("aria-valuetext", `ξ ${xs}, naklon ${gs}`);
    roc.b.setAttribute("aria-valuenow", d);
    roc.b.setAttribute("aria-valuetext", ds);
    vnos.x.value = xi;
    vnos.d.value = d;
    vnos.x.setAttribute("aria-valuetext", `${xs}, naklon ${gs}`);
    vnos.d.setAttribute("aria-valuetext", ds);
    m("x", xs);
    m("d", ds);
    m("g0", ds);
    m("g", gs);
    m("q", qs);
    m("k", kol(K));
    for (const k of ["ab", "krv"]) gumb(k).setAttribute("aria-pressed", String(k === nacin));
    const kljub = smer === 1 && d > 0.05 ? `, čeprav je ${DRG} pozitivna` : smer === -1 && d < -0.05 ? `, čeprav je ${DRG} negativna` : "";
    el.querySelector(".stanje").innerHTML = naDnu
      ? `Dno doline: naklon je 0 in Q = K = ${kol(K)}. ${DRG} je ${abs(d) < 0.05 ? "tu nič le zato, ker je K = 1" : `še vedno ${ds}`}.`
      : xi === 0
        ? `V zmesi je samo ${n.a}: Q = 0 in dolina se začne navpično navzdol. Nekaj ${n.b} nastane vedno.`
        : xi === 1
          ? `V zmesi je samo ${n.b}: naklon je neskončen, zato se nekaj ${n.b} vedno pretvori nazaj v ${n.a}.`
          : smer === 1
            ? `Naklon je negativen, Q < K: nastaja ${n.b}${kljub}.`
            : `Naklon je pozitiven, Q > K: ${n.b} se pretvarja nazaj v ${n.a}${kljub}.`;
  };

  const ustavi = () => {
    cancelAnimationFrame(tek);
    tek = 0;
  };
  // Dno skoraj nikoli ni na lestvici koraka: najbližja lega pomeni natanko dno.
  const nastaviX = (v) => {
    ustavi();
    v = max(0, min(1, round(v * 200) / 200));
    xi = abs(v - dno()) <= 0.0025 ? dno() : v;
    slika();
  };
  const nastaviD = (v) => {
    ustavi();
    const prej = abs(xi - dno()) < 1e-9;
    d = max(-6, min(6, round(v * 10) / 10)) + 0;
    if (prej) xi = round(xi * 200) / 200;
    if (abs(xi - dno()) <= 0.0025) xi = dno();
    slika();
  };
  vnos.x.addEventListener("input", () => nastaviX(+vnos.x.value));
  vnos.d.addEventListener("input", () => nastaviD(+vnos.d.value));

  const vleci = (r, premik) => {
    let zamik = null;
    const kje = (e) => {
      const o = dol.getBoundingClientRect();
      return { x: e.clientX - o.left, y: e.clientY - o.top };
    };
    // touch-action na delih SVG ne zadošča: brez tega brskalnik poteg s prstom prekine in pomakne stran.
    r.addEventListener("touchstart", (e) => e.preventDefault(), { passive: false });
    r.addEventListener("pointerdown", (e) => {
      const p = kje(e);
      const s = r.transform.baseVal.consolidate().matrix;
      zamik = { x: s.e - p.x, y: s.f - p.y };
      r.setPointerCapture(e.pointerId);
      ustavi();
    });
    r.addEventListener("pointermove", (e) => {
      if (!zamik) return;
      const p = kje(e);
      premik(p.x + zamik.x, p.y + zamik.y);
    });
    for (const k of ["pointerup", "pointercancel"]) r.addEventListener(k, () => (zamik = null));
  };
  vleci(roc.x, (x) => nastaviX((x - mere.L) / (mere.D - mere.L)));
  vleci(roc.b, (_, y) => nastaviD(YMAX - ((y - mere.Y(YMAX)) / (mere.Y(YMIN) - mere.Y(YMAX))) * (YMAX - YMIN)));

  const tipke = (r, vrednost, nastavi, korak, velik, lo, hi) =>
    r.addEventListener("keydown", (e) => {
      const p = { ArrowRight: korak, ArrowUp: korak, ArrowLeft: -korak, ArrowDown: -korak, PageUp: velik, PageDown: -velik }[e.key];
      if (p) nastavi(vrednost() + p);
      else if (e.key === "Home") nastavi(lo);
      else if (e.key === "End") nastavi(hi);
      else return;
      e.preventDefault();
    });
  tipke(roc.x, () => round(xi * 200) / 200, nastaviX, 0.005, 0.05, 0, 1);
  tipke(roc.b, () => d, nastaviD, 0.1, 1, -6, 6);

  gumb("teci").addEventListener("click", () => {
    ustavi();
    const od = xi;
    const cilj = dno();
    if (matchMedia("(prefers-reduced-motion: reduce)").matches || abs(od - cilj) < 1e-9) {
      xi = cilj;
      return slika();
    }
    let t0 = 0;
    const korak = (t) => {
      t0 ||= t;
      const s = (t - t0) / 1500;
      xi = s >= 1 ? cilj : cilj + (od - cilj) * (exp(-5 * s) - exp(-5)) / (1 - exp(-5));
      slika();
      tek = s >= 1 ? 0 : requestAnimationFrame(korak);
    };
    tek = requestAnimationFrame(korak);
  });
  for (const k of ["ab", "krv"])
    gumb(k).addEventListener("click", () => {
      ustavi();
      nacin = k;
      ({ x: xi, d } = NACINI[k]);
      slika();
    });

  let sir = 0;
  new ResizeObserver(() => {
    const s = dol.clientWidth;
    if (s && s !== sir) {
      sir = s;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
