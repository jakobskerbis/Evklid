// Interaktivna skica lekcije o prenosnih funkcijah: pola p = −σ ± jω v s⁻¹ in odziv mize na stopnico (končna vrednost
// 5 mm) kot v 3. primeru. Prenihaj in čas vrha sta iz formul lekcije, umiritveni čas je odčitan s krivulje.
const { abs, cos, exp, hypot, max, min, PI, round, sin } = Math;
const KONEC = 5; // mm
const TM = 0.4; // s, širina grafa
const [Y0, Y1] = [-3, 11]; // mm, višina grafa
const [R0, R1, I1] = [-60, 20, 80];

const st = (v, d = 0) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const C = (x1, y1, x2, y2, k) => `<path class="${k}" d="M${r2(x1)} ${r2(y1)}L${r2(x2)} ${r2(y2)}"/>`;

// Delež končne vrednosti ob času t; pri im = 0 je pol dvojni.
export const delez = (re, im, t) => 1 - exp(re * t) * (im ? cos(im * t) - (re / im) * sin(im * t) : 1 - re * t);

// Odmik ovojnice od končne vrednosti (delež): cos ωt + (σ/ω) sin ωt ima amplitudo √(1 + (σ/ω)²).
export const ovojnica = (re, im, t) => (hypot(re, im) / im) * exp(re * t);

// Zadnji čas, ko je krivulja še zunaj pasu ±2 %.
const umiritev = (re, im) => {
  const do_ = 8 / -re;
  const n = 8000;
  let i = n;
  while (i > 0 && abs(delez(re, im, (do_ * i) / n) - 1) <= 0.02) i--;
  return (do_ * (i + 0.5)) / n;
};

export const SKICE = {};

SKICE.miza = (root) => {
  const el = root.querySelector(".skica");
  const ravnina = el.querySelector(".ravnina");
  const odziv = el.querySelector(".odziv");
  const ozadje = el.querySelector(".ozadje");
  const roc = el.querySelector(".rocaj");
  const vnos = { re: el.querySelector('[data-d="re"]'), im: el.querySelector('[data-d="im"]') };
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let re = -20;
  let im = 40;
  let e = { x: 1, y: 1, X0: 0, Yo: 0 };

  const nastavi = (a, b) => {
    re = max(R0, min(R1, round(a / 2) * 2)) + 0;
    im = max(0, min(I1, round(b / 2) * 2)) + 0;
    if (!re && !im) im = 2; // dvojni pol v izhodišču nima končne vrednosti
  };

  const slika = () => {
    const W = ravnina.clientWidth;
    const zeta = -re / hypot(re, im);
    const stabilen = re < 0;
    const Mp = im && re <= 0 ? exp((PI * re) / im) : 0;
    const tp = im && re <= 0 ? PI / im : null;
    const ts = stabilen ? umiritev(re, im) : null;
    const par = im ? `${st(re)}\u00a0±\u00a0${st(im)}j` : `${st(re)} (dvojni)`;
    const kratek = im && Mp < 0.001 ? "pod 0,1\u00a0%" : `${st(Mp * 100, 1)}\u00a0%`;

    if (W) {
      const H = 270;
      const [L, D] = [12, W - 12];
      const x = (D - L) / 96; // realna os od −70 do 26
      const X = (v) => L + (v + 70) * x;
      const y = (H - 12) / 190;
      const Y = (v) => 6 + (95 - v) * y;
      e = { x, y, X0: X(0), Yo: Y(0) };
      let s = `<rect class="lev" x="${L}" y="6" width="${r2(X(0) - L)}" height="${H - 12}"/><rect class="des" x="${r2(X(0))}" y="6" width="${r2(D - X(0))}" height="${H - 12}"/>`;
      for (const v of [-60, -40, -20, 20]) s += C(X(v), 6, X(v), H - 6, "mreza");
      for (const v of [-80, -40, 40, 80]) s += C(L, Y(v), D, Y(v), "mreza");
      s += C(L, Y(0), D, Y(0), "os") + C(X(0), 6, X(0), H - 6, "os");
      // Poltrak z enakim prenihajem in navpičnica z enako ovojnico, oboje do roba.
      if (re < 0 && im) {
        const f = min(68 / -re, 93 / im);
        s += `<path class="zar" d="M${r2(X(re * f))} ${r2(Y(im * f))}L${r2(X(0))} ${r2(Y(0))}L${r2(X(re * f))} ${r2(Y(-im * f))}"/>`;
      }
      s += C(X(re), 6, X(re), H - 6, "navp");
      for (const v of [-60, -40, -20, 20]) s += T(X(v), Y(0) + 16, st(v), "sr mu ob");
      for (const v of [-80, -40, 40, 80]) s += T(X(0) + 6, Y(v) + 4.5, `${st(v)}j`, "mu ob");
      s += T(D - 2, Y(0) - 7, "Re s", "de i ob") + T(X(0) + 6, 18, "Im s", "i ob");
      s += T(L + 6, Y(-60) + 4.5, "stabilno", "k ob") + T(D - 4, Y(-60) + 4.5, "nestabilno", "de k ob");
      if (im) s += `<path class="kriz" transform="translate(${r2(X(re))} ${r2(Y(-im))})" d="M-7 -7L7 7M-7 7L7 -7"/>`;
      ravnina.setAttribute("viewBox", `0 0 ${W} ${H}`);
      ravnina.setAttribute("height", H);
      ozadje.innerHTML = s;
      roc.setAttribute("transform", `translate(${r2(X(re))} ${r2(Y(im))})`);

      const [l, d, g, b] = [34, W - 14, 26, H - 34];
      const Xt = (t) => l + (t / TM) * (d - l);
      const Yv = (v) => g + ((Y1 - v) / (Y1 - Y0)) * (b - g);
      // Krivulja, na robu slike odrezana natanko na meji.
      const pot = (f) => {
        const n = 600;
        let out = "";
        let prej = null;
        for (let i = 0; i <= n; i++) {
          const t = (TM * i) / n;
          const v = f(t);
          const not = v >= Y0 && v <= Y1;
          if (prej && not !== prej.not) {
            const zun = not ? prej.v : v;
            const rob = zun > Y1 ? Y1 : Y0;
            const tr = prej.t + ((rob - prej.v) / (v - prej.v)) * (t - prej.t);
            out += `${not ? "M" : "L"}${r2(Xt(tr))} ${r2(Yv(rob))}`;
          }
          if (not) out += `${i ? "L" : "M"}${r2(Xt(t))} ${r2(Yv(v))}`;
          prej = { t, v, not };
        }
        return out;
      };
      let o = "";
      for (const v of [0, 5, 10]) o += C(l, Yv(v), d, Yv(v), "mreza") + T(l - 6, Yv(v) + 4.5, v, "de mu");
      for (const t of [0.1, 0.2, 0.3, 0.4]) o += C(Xt(t), g, Xt(t), b, "mreza") + T(Xt(t), b + 16, st(t, 1), "sr mu");
      o += `<rect class="pas" x="${l}" y="${r2(Yv(KONEC * 1.02))}" width="${d - l}" height="${r2(Yv(KONEC * 0.98) - Yv(KONEC * 1.02))}"/>`;
      if (im) for (const z of [1, -1]) o += `<path class="navp" d="${pot((t) => KONEC * (1 + z * ovojnica(re, im, t)))}"/>`;
      o += `<path class="os" d="M${l} ${g}V${b}M${l} ${r2(Yv(0))}H${d}"/><path class="odz" d="${pot((t) => KONEC * delez(re, im, t))}"/>`;
      if (ts && ts < TM) {
        o += C(Xt(ts), Yv(KONEC) - 14, Xt(ts), Yv(0) + 8, "umi");
        const sr = max(l + 48, min(d - 48, Xt(ts)));
        o += T(sr, Yv(0) + 23, `umirjeno ${st(ts, 2)}\u00a0s`, "sr k ob");
      }
      if (tp && tp <= TM && Mp >= 0.001) {
        const [xv, yv] = [Xt(tp), Yv(KONEC * (1 + Mp))];
        const desno = xv > d - 70;
        o += `<circle class="vrh" cx="${r2(xv)}" cy="${r2(yv)}" r="5.5"/>` + T(xv + (desno ? -4 : 4), yv - 10, `+${kratek}`, `k ob${desno ? " de" : ""}`);
      }
      o += T(4, 14, "odmik [mm]", "mu") + T(d, H - 4, "čas [s]", "de mu");
      odziv.setAttribute("viewBox", `0 0 ${W} ${H}`);
      odziv.setAttribute("height", H);
      odziv.innerHTML = o;
    }

    const cas = (t) => (t > 10 ? `${st(t, 0)}\u00a0s` : `${st(t, t < 0.1 ? 3 : 2)}\u00a0s`);
    const vrh = `${st(KONEC * (1 + Mp), 2)}\u00a0mm`;
    const pocasi = im && PI / im > TM ? " Na sliki je šele začetek." : "";
    const opis = !stabilen
      ? re
        ? `Pola sta desno od imaginarne osi: ${im ? "nihanje raste" : "odmik raste"} čez vse meje, miza se ne umiri.${pocasi}`
        : `Pola sta na imaginarni osi: miza niha med 0 in 10\u00a0mm in se nikoli ne umiri.${pocasi}`
      : im
        ? Mp < 0.001
          ? `Prenihaja skoraj ni, miza se umiri po ${cas(ts)}.`
          : `Miza seže do ${vrh}, to je ${kratek} čez cilj, in se umiri po ${cas(ts)}.`
        : `Pola sta se združila v dvojnega: miza cilja ne preseže, umiri se po ${cas(ts)}.`;
    m("re", `${st(re)}\u00a0s⁻¹`);
    m("im", `${st(im)}\u00a0s⁻¹`);
    m("p", par);
    m("z", re > 0 ? "–" : st(zeta, 3));
    m("tp", tp ? cas(tp) : re > 0 ? "–" : "ni vrha");
    m("mp", re > 0 ? "–" : kratek);
    m("ts", ts ? cas(ts) : "se ne umiri");
    m("oc", stabilen && im ? cas(4 / -re) : "–");
    el.querySelector(".stanje").textContent = opis;
    vnos.re.value = re;
    vnos.im.value = im;
    vnos.re.setAttribute("aria-valuetext", `${st(re)} na sekundo`);
    vnos.im.setAttribute("aria-valuetext", `${st(im)} na sekundo`);
    roc.setAttribute("aria-valuenow", re);
    roc.setAttribute("aria-valuetext", `Pola ${par}. ${opis}`);
    odziv.setAttribute("aria-label", `Odziv mize pri polih ${par}. ${opis}`);
    el.querySelectorAll("button[data-p]").forEach((g) => g.setAttribute("aria-pressed", String(g.dataset.p === `${re};${im}`)));
  };

  for (const v of Object.values(vnos))
    v.addEventListener("input", () => {
      nastavi(+vnos.re.value, +vnos.im.value);
      slika();
    });
  el.querySelectorAll("button[data-p]").forEach((g) =>
    g.addEventListener("click", () => {
      nastavi(...g.dataset.p.split(";").map(Number));
      slika();
    }),
  );

  let zamik = null;
  const kje = (ev) => {
    const o = ravnina.getBoundingClientRect();
    return { x: (ev.clientX - o.left - e.X0) / e.x, y: (e.Yo - (ev.clientY - o.top)) / e.y };
  };
  // Safari na iPhonu za <g> ne upošteva touch-action, zato pomik strani ob prijemu ročaja ustavi šele touchstart.
  roc.addEventListener("touchstart", (ev) => ev.preventDefault(), { passive: false });
  roc.addEventListener("pointerdown", (ev) => {
    const p = kje(ev);
    zamik = { x: re - p.x, y: im - p.y };
    roc.setPointerCapture(ev.pointerId);
  });
  roc.addEventListener("pointermove", (ev) => {
    if (!zamik) return;
    const p = kje(ev);
    nastavi(p.x + zamik.x, p.y + zamik.y);
    slika();
  });
  for (const k of ["pointerup", "pointercancel"]) roc.addEventListener(k, () => (zamik = null));
  roc.addEventListener("keydown", (ev) => {
    const [a, b] = { ArrowLeft: [-2, 0], ArrowRight: [2, 0], ArrowUp: [0, 2], ArrowDown: [0, -2], PageUp: [0, 20], PageDown: [0, -20], Home: [-99, 0], End: [99, 0] }[ev.key] || [];
    if (a === undefined) return;
    ev.preventDefault();
    // Iz lege 0 ± 2j vodi puščica dol čez izhodišče nikamor, zato lega ostane.
    nastavi(re + a, im + b);
    slika();
  });

  let sir = 0;
  new ResizeObserver(() => {
    const w = ravnina.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
