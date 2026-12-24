// Interaktivna skica lekcije o majhnih nihanjih: dva enaka kosa (m = 10 kg, g/l = 9,0 s⁻²) z vzmetjo. Začetek (x₁, x₂)
// iz mirovanja razstavimo na lastna načina: a = (x₁ + x₂)/2, b = (x₁ − x₂)/2; gibanje je a cos ω₁t ± b cos ω₂t.
const { abs, sqrt, cos, PI, min, max, round } = Math;
const M = 10;
const GL = 9;
const T_MAX = 32;
const X_MAX = 4;
const HITROST = 2;

const st = (v, d = 1) => (abs(v) < 0.5 * 10 ** -d ? 0 : v).toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

export const SKICE = {};

SKICE.zacetek = (root) => {
  const el = root.querySelector(".skica");
  const kosa = el.querySelector('[data-s="kosa"]');
  const ozadje = el.querySelector('[data-s="oz"]');
  const graf = el.querySelector('[data-s="cas"]');
  const rocaji = [...el.querySelectorAll(".rocaj")];
  const drs = el.querySelector("input");
  const pozeni = el.querySelector('[data-g="cas"]');
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);

  const x0 = [4, 0];
  let k = 6.2;
  let t = 0;
  let tece = 0;
  let W = 400;
  let merilo = 9; // točk na centimeter

  const w1 = sqrt(GL);
  const w2 = () => sqrt(GL + (2 * k) / M);
  const deleza = () => [(x0[0] + x0[1]) / 2, (x0[0] - x0[1]) / 2];
  const odmik = (i, cas) => {
    const [a, b] = deleza();
    return a * cos(w1 * cas) + (i ? -1 : 1) * b * cos(w2() * cas);
  };
  /** Ovojnica: |a e^{iω₁t} ± b e^{iω₂t}|. */
  const ovojnica = (i, cas) => {
    const [a, b] = deleza();
    return sqrt(max(0, a * a + b * b + (i ? -2 : 2) * a * b * cos((w2() - w1) * cas)));
  };

  const L = 118;
  const VRH = 20;
  const vpetje = (i) => W / 2 + (i ? 1 : -1) * min(84, W / 4);
  const lega = (i) => {
    const dx = odmik(i, t) * merilo;
    return [vpetje(i) + dx, VRH + sqrt(L * L - dx * dx)];
  };

  const narisiKosa = () => {
    const [p, q] = [lega(0), lega(1)];
    const H = 206;
    kosa.setAttribute("viewBox", `0 0 ${W} ${H}`);
    let a = `<path class="tir" d="M${vpetje(0) - 40} ${VRH}H${vpetje(1) + 40}"/>`;
    [p, q].forEach((c, i) => {
      a += `<path class="mir" d="M${vpetje(i)} ${VRH}V${VRH + L + 24}"/><path class="drog" d="M${vpetje(i)} ${VRH}L${r2(c[0])} ${r2(c[1])}"/>`;
      a += T(vpetje(i), H - 22, `x${i ? "₂" : "₁"} = ${st(odmik(i, t))} cm`, "sr ob");
    });
    const N = 14;
    let d = `M${r2(p[0])} ${r2(p[1])}`;
    for (let j = 1; j < N; j++) {
      const u = 0.2 + (0.6 * (j - 1)) / (N - 2);
      d += `L${r2(p[0] + (q[0] - p[0]) * u)} ${r2(p[1] + (q[1] - p[1]) * u + (j === 1 || j === N - 1 ? 0 : j % 2 ? 7 : -7))}`;
    }
    a += `<path class="vz" d="${d}L${r2(q[0])} ${r2(q[1])}"/>`;
    ozadje.innerHTML = a;
    [p, q].forEach((c, i) => {
      rocaji[i].setAttribute("transform", `translate(${r2(c[0])} ${r2(c[1])})`);
      rocaji[i].setAttribute("aria-valuenow", x0[i]);
      rocaji[i].setAttribute("aria-valuetext", `${st(x0[i])} centimetra na začetku`);
    });
  };

  const narisiGraf = () => {
    const H = 206;
    const X = (s) => 30 + (s / T_MAX) * (W - 30 - 14);
    const sred = [47, 135];
    const Y = (i, v) => sred[i] - (v / X_MAX) * 36;
    let a = "";
    for (let s = 0; s <= T_MAX; s += 8) a += `<path class="mr" d="M${r2(X(s))} 8V174"/>` + T(X(s), 189, st(s, 0), s === T_MAX ? "de" : "sr");
    a += T(X(20), 203, "čas (s)", "sr");
    const crta = (f, i, n) => {
      let d = "";
      for (let j = 0; j <= n; j++) d += `${j ? "L" : "M"}${r2(X((T_MAX * j) / n))} ${r2(Y(i, f((T_MAX * j) / n)))}`;
      return d;
    };
    for (const i of [0, 1]) {
      a += `<path class="os" d="M${X(0)} ${sred[i]}H${X(T_MAX)}"/>`;
      for (const v of [4, 0, -4]) a += T(25, Y(i, v) + 4.5, st(v, 0), "de mu");
      a += `<path class="ov" d="${crta((s) => ovojnica(i, s), i, 200)}"/><path class="ov" d="${crta((s) => -ovojnica(i, s), i, 200)}"/>`;
      a += `<path class="c${i + 1}" d="${crta((s) => odmik(i, s), i, 640)}"/>`;
      a += T(X(T_MAX) - 2, sred[i] - 26, `kos ${i + 1}`, "de k ob");
    }
    a += `<path class="zdaj" d="M${r2(X(t))} 8V174"/>`;
    a += `<circle class="kos k1" cx="${r2(X(t))}" cy="${r2(Y(0, odmik(0, t)))}" r="5"/><rect class="kos k2" x="${r2(X(t) - 5)}" y="${r2(Y(1, odmik(1, t)) - 5)}" width="10" height="10"/>`;
    graf.setAttribute("viewBox", `0 0 ${W} ${H}`);
    graf.innerHTML = a;
    graf.setAttribute("aria-label", `Odmika kosov v 32 sekundah pri začetku ${st(x0[0])} in ${st(x0[1])} centimetra. Ob času ${st(t)} s je amplituda kosa 1 ${st(ovojnica(0, t))}, kosa 2 ${st(ovojnica(1, t))} centimetra.`);
  };

  const opis = () => {
    const [a, b] = deleza().map(abs);
    if (!a && !b) return "Kosa mirujeta. Povleci vsaj enega.";
    if (!b) return `Lastni način (1, 1): vzmet je ves čas nenapeta, krožna frekvenca je ${st(w1, 2)} s⁻¹.`;
    if (!a) return `Lastni način (1, −1): kosa nihata v nasprotnih smereh s krožno frekvenco ${st(w2(), 2)} s⁻¹.`;
    const cas = st(PI / (w2() - w1), 1);
    if (a === b) return `Deleža sta enako velika: amplituda se v celoti preseli z enega kosa na drugega, prvič po ${cas} s.`;
    return `Prisotna sta oba načina: amplituda vsakega kosa se spreminja med ${st(abs(a - b))} in ${st(a + b)} cm.`;
  };

  const slika = () => {
    narisiKosa();
    narisiGraf();
    const [a, b] = deleza();
    drs.value = t;
    drs.setAttribute("aria-valuetext", `${st(t)} sekunde`);
    m("t", `${st(t)} s`);
    m("a", `${st(a, 2)} cm`);
    m("b", `${st(b, 2)} cm`);
    m("o1", `${st(ovojnica(0, t))} cm`);
    m("o2", `${st(ovojnica(1, t))} cm`);
    const s = el.querySelector(".stanje");
    const novo = opis();
    if (s.textContent !== novo) s.textContent = novo;
  };

  const napis = () => (pozeni.textContent = mirno.matches ? "Naprej za 0,5 s" : tece ? "Ustavi" : "Poženi");
  const ustavi = () => {
    cancelAnimationFrame(tece);
    tece = 0;
    napis();
  };
  const teci = () => {
    let prej = performance.now();
    const korak = (zdaj) => {
      if (!el.isConnected) return;
      t = min(T_MAX, t + (min(100, max(0, zdaj - prej)) / 1000) * HITROST);
      prej = zdaj;
      slika();
      if (t >= T_MAX) return ustavi();
      tece = requestAnimationFrame(korak);
    };
    tece = requestAnimationFrame(korak);
    napis();
  };
  pozeni.addEventListener("click", () => {
    if (mirno.matches) {
      ustavi();
      t = t >= T_MAX ? 0 : min(T_MAX, round((t + 0.5) * 10) / 10);
      return slika();
    }
    if (tece) return ustavi();
    if (t >= T_MAX) t = 0;
    teci();
  });
  mirno.addEventListener("change", ustavi);
  drs.addEventListener("input", () => {
    ustavi();
    t = +drs.value;
    slika();
  });
  for (const g of el.querySelectorAll("[data-k]"))
    g.addEventListener("click", () => {
      k = +g.dataset.k;
      el.querySelectorAll("[data-k]").forEach((x) => x.setAttribute("aria-pressed", x === g));
      slika();
    });

  // Nov začetek vedno pomeni t = 0.
  const nastavi = (i, v) => {
    ustavi();
    t = 0;
    x0[i] = max(-X_MAX, min(X_MAX, round(v * 2) / 2));
    slika();
  };
  rocaji.forEach((r, i) => {
    let drzi = false;
    const izKazalca = (e) => {
      const o = kosa.getBoundingClientRect();
      nastavi(i, (((e.clientX - o.left) * W) / o.width - vpetje(i)) / merilo);
    };
    r.addEventListener("pointerdown", (e) => {
      drzi = true;
      r.setPointerCapture(e.pointerId);
      izKazalca(e);
    });
    r.addEventListener("pointermove", (e) => drzi && izKazalca(e));
    for (const d of ["pointerup", "pointercancel"]) r.addEventListener(d, () => (drzi = false));
    r.addEventListener("keydown", (e) => {
      const v = { ArrowLeft: x0[i] - 0.5, ArrowDown: x0[i] - 0.5, ArrowRight: x0[i] + 0.5, ArrowUp: x0[i] + 0.5, Home: -X_MAX, End: X_MAX }[e.key];
      if (v === undefined) return;
      e.preventDefault();
      nastavi(i, v);
    });
  });

  napis();
  let sir = 0;
  new ResizeObserver(() => {
    const w = kosa.clientWidth;
    if (!w || w === sir) return;
    sir = W = w;
    slika();
  }).observe(el.querySelector(".oder"));
};
