// Interaktivna skica lekcije o asinhronskem stroju: delovna točka po Klossovi enačbi za motor iz Primera 3
// (p = 2, 50 Hz, U = 230 V, R₂' = 0,30 Ω, X = 2,0 Ω). Slip pri danem bremenu je točen koren kvadratne enačbe.
const { PI, sqrt, sin, cos } = Math;
const F = 50;
const NS = 1500;
const OMEGA = 50 * PI;
const X_STR = 2;
const S_OM = 0.3 / X_STR;
const mOm = (u) => (3 * (230 * u) ** 2) / (2 * OMEGA * X_STR);
const navor = (s, u) => (s === 0 ? 0 : (2 * mOm(u)) / (s / S_OM + S_OM / s));

const st = (v, d = 0) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d, useGrouping: false }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

export const SKICE = {};

SKICE.breme = (root) => {
  const el = root.querySelector(".skica");
  const [graf, krog] = el.querySelectorAll(".oder svg");
  const drs = el.querySelector("input");
  const gumb = el.querySelector("button");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let u = 1;

  const risiGraf = (M, s1, s2) => {
    const W = graf.clientWidth;
    const H = 250;
    const X = (n) => 42 + (n / NS) * (W - 42 - 20);
    const Y = (y) => H - 42 - (y / 290) * (H - 42 - 24);
    const pot = (uu) => {
      let d = "";
      for (let i = 0; i <= 300; i++) d += `${i ? "L" : "M"}${r2(X((NS * i) / 300))} ${r2(Y(navor(1 - i / 300, uu)))}`;
      return d;
    };
    let a = "";
    for (const y of [0, 100, 200]) a += `<path class="mr" d="M${X(0)} ${r2(Y(y))}H${r2(X(NS))}"/>` + T(36, Y(y) + 4.5, st(y), "de mu");
    if (u < 1) a += `<path class="prej" d="${pot(1)}"/>`;
    a += `<path class="kr" d="${pot(u)}"/><path class="br" d="M${X(0)} ${r2(Y(M))}H${r2(X(NS))}"/>`;
    a += T(X(0) + 6, M > 235 ? Y(M) + 17 : Y(M) - 7, "breme", "ob");
    a += `<path class="os" d="M${X(0)} ${Y(0)}H${r2(X(NS))}"/>`;
    for (const x of [0, 500, 1000, 1500]) a += T(X(x), Y(0) + 17, st(x), x === NS ? "de" : "sr");
    if (s1 !== null) {
      if (s2 <= 1) a += `<circle class="nest" cx="${r2(X(NS * (1 - s2)))}" cy="${r2(Y(M))}" r="5.5"/>`;
      const x = r2(X(NS * (1 - s1)));
      a += `<path class="pol" d="M${x} ${r2(Y(M))}V${Y(0)}"/><circle class="toc" cx="${x}" cy="${r2(Y(M))}" r="7.5"/>`;
    }
    a += T(8, 14, "navor (N m)", "mu") + T(X(NS), H - 6, "vrtilna frekvenca (min⁻¹)", "de");
    graf.setAttribute("viewBox", `0 0 ${W} ${H}`);
    graf.setAttribute("height", H);
    graf.innerHTML = a;
  };

  const risiKrog = (s) => {
    const W = krog.clientWidth;
    const H = 260;
    const cx = W / 2;
    const cy = 134;
    const R = 78;
    // Polje in rotor se vrtita v smeri urinega kazalca; polje je po obratu spet zgoraj, rotor zaostane za s · 360°.
    const tocka = (kot, r) => [cx + r * sin(kot), cy - r * cos(kot)];
    const zaostanek = -s * 2 * PI;
    let a = `<circle class="stat" cx="${cx}" cy="${cy}" r="${R + 14}"/><circle class="rot" cx="${cx}" cy="${cy}" r="${R}"/>`;
    for (let i = 0; i < 12; i++) {
      const [x, y] = tocka(zaostanek + (i * PI) / 6, R - 9);
      a += `<circle class="palica" cx="${r2(x)}" cy="${r2(y)}" r="${i ? 3.5 : 6.5}"/>`;
    }
    const [rx, ry] = tocka(zaostanek, R - 18);
    a += `<line class="smer" x1="${cx}" y1="${cy}" x2="${r2(rx)}" y2="${r2(ry)}"/>`;
    a += `<path class="polje" d="M${cx} ${cy}V${cy - R + 2}"/><path class="gl-polje" d="M${cx - 8} ${cy - R + 6}h16l-8 -17z"/>`;
    if (s > 0.012) {
      const [lx, ly] = tocka(zaostanek, 40);
      a += `<path class="lok" d="M${cx} ${cy - 40}A40 40 0 ${s > 0.5 ? 1 : 0} 0 ${r2(lx)} ${r2(ly)}"/>`;
    }
    a += T(cx, 24, "polje", "sr k") + T(cx, cy + R + 38, s === 1 ? "rotor miruje" : `rotor zaostane za ${st(s * 360, 1)}°`, "sr k");
    krog.setAttribute("viewBox", `0 0 ${W} ${H}`);
    krog.setAttribute("height", H);
    krog.innerHTML = a;
  };

  const slika = () => {
    const M = +drs.value;
    const om = mOm(u);
    const tece = M <= om;
    // x + 1/x = 2 M_om/M; manjši koren je na stabilnem delu, drugi je njegova obratna vrednost.
    const q = M ? om / M : 0;
    const s1 = !tece ? null : M ? S_OM / (q + sqrt(q * q - 1)) : 0;
    const s2 = !tece ? null : M ? S_OM * (q + sqrt(q * q - 1)) : Infinity;
    risiGraf(M, s1, s2);
    risiKrog(tece ? s1 : 1);
    const n = tece ? NS * (1 - s1) : 0;
    const s = tece ? s1 : 1;
    // Ustavljeni rotor: navor in moč polja sta zagonska.
    const p = s * OMEGA * (tece ? M : navor(1, u));
    m("b", `${M}\u00a0N\u00a0m`);
    m("n", `${st(n)} min⁻¹`);
    m("s", `${st(s * 100, 1)} %`);
    m("f", `${st(s * F, 1)} Hz`);
    m("p", p < 9950 ? `${st(p / 1000, 2)} kW` : `${st(p / 1000, 1)} kW`);
    const mz = navor(1, u);
    el.querySelector(".stanje").textContent = !tece
      ? `Motor omahne in se ustavi: breme ${M}\u00a0N\u00a0m presega omahni navor ${st(om)}\u00a0N\u00a0m.`
      : M === 0
        ? "Brez bremena in trenja bi bil slip 0. Pravi motor ima zaradi trenja vedno majhen slip."
        : M > mz
          ? `Motor teče stabilno. S tem bremenom pa ne bi stekel, ker je zagonski navor le ${st(mz)}\u00a0N\u00a0m.`
          : "Motor teče stabilno in bi s tem bremenom tudi stekel.";
    drs.setAttribute("aria-valuetext", `${M} njutonmetrov`);
    graf.setAttribute("aria-label", `Navorna karakteristika z vrhom ${st(om)} N m in breme ${M}\u00a0N\u00a0m. ` + (tece ? `Delovna točka pri ${st(n)} vrtljajih na minuto.` : "Breme je nad vrhom, delovne točke ni."));
    krog.setAttribute("aria-label", tece ? `Polje je po obratu spet zgoraj, rotor zaostane za ${st(s * 360, 1)} stopinje.` : "Rotor miruje, polje se vrti mimo njega.");
  };
  drs.addEventListener("input", slika);
  gumb.addEventListener("click", () => {
    u = u === 1 ? 0.8 : 1;
    gumb.setAttribute("aria-pressed", String(u < 1));
    slika();
  });

  let sir = 0;
  new ResizeObserver(() => {
    const w = graf.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
