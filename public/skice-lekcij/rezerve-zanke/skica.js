// Interaktivna skica lekcije o frekvenčnem odzivu: zanka za nagib lopatice iz 3. primera z dodano zakasnitvijo,
// L(s) = K·e^(−sτ)/(s(0,1s + 1)(0,02s + 1)). Bode, Nyquist in odziv zaprte zanke kažejo isti rezervi.
const { PI, sin, cos, abs, sqrt, atan, atan2, min, max, log10, exp, log, round, ceil } = Math;
const T1 = 0.1;
const T2 = 0.02;
const TM = 2; // s, časovna os odziva
const KOT = 180 / PI;

const st = (v, d = 0) => (abs(v) < 0.5 * 10 ** -d ? 0 : v).toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const C = (x1, y1, x2, y2, k) => `<path class="${k}" d="M${r2(x1)} ${r2(y1)}L${r2(x2)} ${r2(y2)}"/>`;
const krog = (x, y, k) => `<circle class="${k}" cx="${r2(x)}" cy="${r2(y)}" r="6"/>`;
// Gnezdeni <svg> odreže krivuljo na robu grafa.
const okno = (x, y, w, h, s) => `<svg x="${r2(x)}" y="${r2(y)}" width="${r2(w)}" height="${r2(h)}" viewBox="${r2(x)} ${r2(y)} ${r2(w)} ${r2(h)}" overflow="hidden">${s}</svg>`;
const pot = (toc) => toc.map(([x, y], i) => `${i ? "L" : "M"}${r2(x)} ${r2(y)}`).join("");

const amp = (w, K) => K / (w * sqrt(1 + (w * T1) ** 2) * sqrt(1 + (w * T2) ** 2));
const faza = (w, tau) => -PI / 2 - atan(w * T1) - atan(w * T2) - w * tau;
// Amplituda in faza s frekvenco padata, zato ima vsak pogoj eno samo rešitev.
const nicla = (f) => {
  let [a, b] = [log(1e-3), log(1e4)];
  for (let i = 0; i < 80; i++) f(exp((a + b) / 2)) > 0 ? (a = (a + b) / 2) : (b = (a + b) / 2);
  return exp(a);
};
const rezervi = (K, tau) => {
  const wc = nicla((w) => amp(w, K) - 1);
  const wp = nicla((w) => faza(w, tau) + PI);
  return { wc, wp, fm: PI + faza(wc, tau), gm: 1 / amp(wp, K) };
};

// Tik ob meji bi zaokrožitev na dve mesti skrila, na kateri strani −1 je presečišče.
const mest = (r) => (abs(r.gm - 1) < 0.01 && abs(r.gm - 1) > 1e-6 ? 3 : 2);

/** Zaprta zanka na skok 1: 0,02u' = K(1 − y(t − τ)) − u, 0,1v' = u − v, y' = v; Runge-Kutta s korakom 0,5 ms. */
const odziv = (K, tau) => {
  const h = 0.0005;
  const n = round(TM / h);
  const y = [0];
  const zam = tau / h;
  const nazaj = (i) => {
    const j = i - zam;
    if (j <= 0) return 0;
    const a = ceil(j) - 1;
    return y[a] + (y[a + 1] - y[a]) * (j - a);
  };
  let s = [0, 0, 0];
  const f = ([u, v, x], i, delta) => [(K * (1 - (zam ? nazaj(i + delta) : x)) - u) / T2, (u - v) / T1, v];
  const plus = (a, b, c) => a.map((x, k) => x + c * b[k]);
  for (let i = 0; i < n; i++) {
    const k1 = f(s, i, 0);
    const k2 = f(plus(s, k1, h / 2), i, 0.5);
    const k3 = f(plus(s, k2, h / 2), i, 0.5);
    const k4 = f(plus(s, k3, h), i, 1);
    s = s.map((x, k) => x + (h / 6) * (k1[k] + 2 * k2[k] + 2 * k3[k] + k4[k]));
    y.push(s[2]);
  }
  return y;
};

export const SKICE = {};

SKICE.lopatica = (root) => {
  const el = root.querySelector(".skica");
  const oder = el.querySelector(".oder");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const vnos = { K: el.querySelector('[data-d="K"]'), tau: el.querySelector('[data-d="tau"]') };
  const L = 42;
  const D = 12;
  const vstavi = (svg, a, W, H, opis) => {
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.setAttribute("aria-label", opis);
    svg.innerHTML = a;
  };

  const bode = (W, K, tau, r) => {
    const X = (w) => L + (log10(w) / 2) * (W - L - D);
    const [a1, a2, f1, f2] = [20, 124, 155, 246]; // zgornji in spodnji rob obeh delov
    const A = (dB) => a1 + ((30 - dB) / 70) * (a2 - a1);
    const F = (v) => f1 + ((-60 - v) / 240) * (f2 - f1);
    const dB = (w) => 20 * log10(amp(w, K));
    const w = Array.from({ length: 201 }, (_, i) => 10 ** (i / 100));
    let s = "";
    for (let d = 0; d < 2; d++) for (let k = 1; k < 10; k++) s += C(X(k * 10 ** d), a1, X(k * 10 ** d), a2, "mr") + C(X(k * 10 ** d), f1, X(k * 10 ** d), f2, "mr");
    for (const v of [20, 0, -20, -40]) s += (v ? C(L, A(v), W - D, A(v), "mr") : "") + T(L - 6, A(v) + 4.5, st(v), "de mu");
    for (const v of [-90, -180, -270]) s += (v + 180 ? C(L, F(v), W - D, F(v), "mr") : "") + T(L - 6, F(v) + 4.5, `${st(v)}°`, "de mu");
    s += C(L, A(0), W - D, A(0), "meja") + C(L, F(-180), W - D, F(-180), "meja");
    s += okno(L, a1, W - L - D, a2 - a1, `<path class="kriv" d="${pot(w.map((x) => [X(x), A(dB(x))]))}"/>`);
    s += okno(L, f1, W - L - D, f2 - f1, `<path class="kriv" d="${pot(w.map((x) => [X(x), F(faza(x, tau) * KOT)]))}"/>`);
    const [xc, xp] = [X(r.wc), X(r.wp)];
    s += C(xc, A(0), xc, F(-180), "pf") + C(xp, A(0), xp, F(-180), "pg");
    s += C(xc, F(-180), xc, F(-180 + r.fm * KOT), "cf") + C(xp, A(0), xp, A(dB(r.wp)), "cg");
    s += krog(xc, A(0), "tf") + krog(xc, F(-180 + r.fm * KOT), "tf") + krog(xp, F(-180), "tg") + krog(xp, A(dB(r.wp)), "tg");
    s += T(4, 13, "|L| [dB]", "mu") + T(4, f1 - 7, "faza", "mu");
    s += T(W - D, 34, `gₘ = ${st(r.gm, mest(r))}`, "de k ng ob") + T(L + 8, f2 - 8, `φₘ = ${st(r.fm * KOT, 1)}°`, "k nf ob");
    for (const x of [1, 10, 100]) s += T(X(x) + (x === 100 ? 4 : 0), f2 + 16, x, x === 100 ? "de mu" : "sr mu");
    s += T((X(10) + X(100)) / 2, f2 + 16, "ω [s⁻¹]", "sr mu");
    vstavi(el.querySelector(".bode svg"), s, W, 268, `Bodejev diagram: amplituda je 1 pri ${st(r.wc, 1)} na sekundo, tam je fazna rezerva ${st(r.fm * KOT, 1)} stopinje; faza −180 stopinj je pri ${st(r.wp, 1)} na sekundo, tam je amplitudna rezerva ${st(r.gm, 2)}.`);
  };

  const nyq = (W, K, tau, r) => {
    const H = 268;
    const e = min((W - 12) / 2.75, (H - 12) / 2.2);
    const X = (v) => W - 6 - max(0, W - 12 - 2.75 * e) / 2 - (0.7 - v) * e;
    const Y = (v) => 6 + (0.85 - v) * e;
    let s = C(6, Y(0), W - 6, Y(0), "os") + C(X(0), 6, X(0), H - 50, "os");
    const p = [];
    for (let i = 0; i <= 700; i++) {
      const w = 10 ** (-0.5 + (3.3 * i) / 700);
      const a = amp(w, K);
      p.push([X(a * cos(faza(w, tau))), Y(a * sin(faza(w, tau)))]);
    }
    s += okno(6, 6, W - 12, H - 12, `<circle class="krog" cx="${r2(X(0))}" cy="${r2(Y(0))}" r="${r2(e)}"/><path class="kriv" d="${pot(p)}"/>`);
    // Puščica v smeri naraščajoče frekvence stoji pri |L| = 0,6, zato je pri vseh nastavitvah na sliki.
    const tocka = (w) => [X(amp(w, K) * cos(faza(w, tau))), Y(amp(w, K) * sin(faza(w, tau)))];
    const wp = nicla((w) => amp(w, K) - 0.6);
    const [[px, py], [qx, qy]] = [tocka(wp), tocka(wp * 1.01)];
    const puscica = `<path class="smer" transform="translate(${r2(px)} ${r2(py)}) rotate(${r2(atan2(qy - py, qx - px) * KOT)})" d="M7 0L-6 -6L-6 6Z"/>`;
    const lok = [];
    for (let i = 0; i <= 40; i++) lok.push([X(0.45 * cos(PI + (r.fm * i) / 40)), Y(0.45 * sin(PI + (r.fm * i) / 40))]);
    const [cx, cy] = [cos(PI + r.fm), sin(PI + r.fm)];
    s += C(X(0), Y(0), X(cx), Y(cy), "pf") + `<path class="cf" d="${pot(lok)}"/>`;
    const presek = -1 / r.gm;
    s += okno(6, 0, W - 12, H, C(X(0), Y(0), X(presek), Y(0), "cg") + krog(X(presek), Y(0), "tg")) + puscica + krog(X(cx), Y(cy), "tf");
    s += `<path class="kriz" d="M${r2(X(-1) - 6)} ${r2(Y(0) - 6)}l12 12m0 -12l-12 12"/>` + T(X(-1) - 10, Y(0) - 11, "−1", "de k nk ob");
    s += T(W - 10, H - 34, `φₘ = ${st(r.fm * KOT, 1)}°`, "de k nf ob") + T(W - 10, H - 14, `−1/gₘ = ${st(presek, mest(r))}`, "de k ng ob");
    s += T(W - 8, Y(0) - 7, "Re", "de mu ob") + T(X(0) + 6, 18, "Im", "mu ob");
    vstavi(el.querySelector(".nyq svg"), s, W, H, `Nyquistov diagram: krivulja seka negativno realno os pri ${st(presek, 2)}, enotski krog pa ${st(abs(r.fm) * KOT, 1)} stopinje ${r.fm < 0 ? "nad" : "pod"} negativno realno osjo.`);
  };

  const casovni = (W, y, opis) => {
    const [g, b] = [10, 132];
    const X = (t) => L + (t / TM) * (W - L - D);
    const Y = (v) => g + ((2.5 - v) / 3) * (b - g);
    let s = "";
    for (const v of [0, 1, 2]) s += (v === 1 ? "" : C(L, Y(v), W - D, Y(v), "mr")) + T(L - 6, Y(v) + 4.5, `${v}°`, "de mu");
    for (const t of [0, 0.5, 1, 1.5, 2]) s += C(X(t), g, X(t), b, "mr") + T(X(t) + (t === 2 ? 6 : 0), b + 16, t === 2 ? "2 s" : st(t, t % 1 ? 1 : 0), `${t === 2 ? "de" : "sr"} mu`);
    s += C(L, Y(1), W - D, Y(1), "krog");
    const toc = [];
    for (let i = 0; i < y.length; i += 5) toc.push([X((i * TM) / (y.length - 1)), Y(max(-50, min(50, y[i])))]);
    s += okno(L, g, W - L - D, b - g, `<path class="kriv" d="${pot(toc)}"/>`);
    vstavi(el.querySelector(".odz svg"), s, W, 154, opis);
  };

  // Zakasnitev do meje je odgovor na napoved, zato jo pokažemo šele, ko učenec prvič premakne τ.
  let poskusil = false;
  const slika = () => {
    const [K, ms] = [+vnos.K.value, +vnos.tau.value];
    const tau = ms / 1000;
    poskusil ||= ms > 0;
    const r = rezervi(K, tau);
    const y = odziv(K, tau);
    const st0 = r.fm * KOT;
    const meja = abs(r.gm - 1) < 0.001;
    const stabilna = !meja && r.fm > 0;
    const presek = st(-1 / r.gm, mest(r));
    const prenihaj = y.reduce((a, v) => max(a, v), 0) - 1;
    m("K", `${K}\u00a0s⁻¹`);
    m("tau", `${ms}\u00a0ms`);
    m("fm", `${st(st0, 1)}°`);
    m("gm", st(r.gm, mest(r)));
    m("wc", `${st(r.wc, 1)} s⁻¹`);
    m("km", `${st(K * r.gm, 1)} s⁻¹`);
    m("se", !poskusil && stabilna ? "napovej" : stabilna ? `${st((r.fm / r.wc) * 1000, 1)} ms` : meja ? "nič" : "–");
    m("mp", !stabilna ? "–" : prenihaj < 0.0005 ? "ga ni" : `${st(prenihaj * 100, 0)} %`);
    const opis = meja
      ? "Meja stabilnosti: krivulja gre skozi −1. Nihanje ne zamre in ne raste."
      : stabilna
        ? `Stabilna: krivulja najbolj levo seka realno os pri ${presek}, desno od −1. ${st0 < 15 ? "Rezerva je majhna, lopatica dolgo niha." : prenihaj < 0.0005 ? "Lopatica cilja ne preseže." : "Lopatica preseže cilj, nato se umiri."}`
        : `Nestabilna: krivulja seka realno os tudi pri ${presek}, levo od −1. Nihanje raste.`;
    if (el.querySelector(".stanje").textContent !== opis) el.querySelector(".stanje").textContent = opis;
    vnos.K.setAttribute("aria-valuetext", `${K} na sekundo`);
    vnos.tau.setAttribute("aria-valuetext", `${ms} milisekund`);
    el.querySelectorAll("[data-p]").forEach((b) => b.setAttribute("aria-pressed", String(b.dataset.p === `${K};${ms}`)));
    const W = oder.clientWidth;
    if (!W) return;
    // Na ozkem zaslonu je eden od diagramov skrit; širino zato izračunamo iz odra.
    const pol = W < 600 ? W : W / 2;
    bode(pol, K, tau, r);
    nyq(pol, K, tau, r);
    casovni(W, y, `Kot lopatice v prvih dveh sekundah po skoku. ${opis}`);
  };

  for (const v of Object.values(vnos)) v.addEventListener("input", slika);
  for (const b of el.querySelectorAll("[data-p]"))
    b.addEventListener("click", () => {
      [vnos.K.value, vnos.tau.value] = b.dataset.p.split(";");
      slika();
    });
  const izbira = [...el.querySelectorAll("[data-v]")];
  for (const b of izbira)
    b.addEventListener("click", () => {
      oder.dataset.vidno = b.dataset.v;
      izbira.forEach((x) => x.setAttribute("aria-pressed", String(x === b)));
    });

  slika();
  let sir = 0;
  new ResizeObserver(() => {
    const w = oder.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(oder);
};
