// Interaktivna skica lekcije o Fourierovih vrstah: napetost stikala (24 V eno milisekundo, 0 V naslednjo) kot vsota
// 12 + Σ 48/(nπ)·sin(nπt), n lih, t v ms. Učenec vklaplja harmonike in opazuje Gibbsov vrh ob preklopu.
const { PI, sin, abs, max } = Math;

const STOLPCEV = 6;
const MEJA = 26.148; // limita vrha: 24 V + 8,95 % skoka
const amp = (k) => 48 / ((2 * k + 1) * PI); // k-ti lihi harmonik, n = 2k + 1

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;

/** Vsota 12 V in vklopljenih harmonikov (k = 0 je 500 Hz) ob času t v ms. */
export const vsotaPri = (vklop, t) => {
  let s = 12;
  for (const k of vklop) s += amp(k) * sin((2 * k + 1) * PI * t);
  return s;
};
const KORAK = 0.0005; // ms
// Čas, ko je vsota okoli točke (t, u) nad 24 V.
const nad24 = (vklop, t, u) => {
  if (u <= 24) return { t, u, od: t, do: t };
  let a = t;
  let b = t;
  while (vsotaPri(vklop, a) > 24) a -= KORAK;
  while (vsotaPri(vklop, b) > 24) b += KORAK;
  return { t, u, od: a, do: b };
};
/** Najvišja točka cele periode. Vsak lihi harmonik je zrcalen okoli 0,5 in 1,5 ms, zato zadošča prva polovica obeh polperiod. */
export const najdiVrh = (vklop) => {
  let t = 0;
  let u = vsotaPri(vklop, 0);
  for (const zac of [0, 1])
    for (let x = zac + KORAK; x <= zac + 0.5 + KORAK / 2; x += KORAK) {
      const y = vsotaPri(vklop, x);
      if (y > u + 1e-9) [t, u] = [x, y];
    }
  return nad24(vklop, t, u);
};
/** Najvišji vrh nad 24 V, ki je viden na povečavi (prvih 0,3 ms), ali null; dvig čez desni rob ni vrh. */
export const vrhPovecave = (vklop) => {
  let vrh = null;
  let [prej, zdaj] = [vsotaPri(vklop, 0), vsotaPri(vklop, KORAK)];
  for (let i = 1; i * KORAK <= 0.3 + KORAK / 2; i++) {
    const nasl = vsotaPri(vklop, (i + 1) * KORAK);
    if (zdaj > 24 && zdaj > prej && zdaj >= nasl && !(vrh?.u >= zdaj)) vrh = { t: i * KORAK, u: zdaj };
    [prej, zdaj] = [zdaj, nasl];
  }
  return vrh && nad24(vklop, vrh.t, vrh.u);
};

export const SKICE = {};

SKICE.harmoniki = (root) => {
  const el = root.querySelector(".skica");
  const svgs = [...el.querySelectorAll(".oder svg")];
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const H = 250;
  let vklop = new Set([0, 1, 2]);
  let zadnji = 2; // harmonik, ki je na levem grafu narisan še posebej
  const sledi = new Map(); // N → vrh vsote prvih N harmonikov

  const vsota = (t) => vsotaPri(vklop, t);
  // Prvih N brez lukenj? Vrne N, sicer 0.
  const prvih = () => (vklop.size && max(...vklop) === vklop.size - 1 ? vklop.size : 0);

  const krivulja = (f, X, Y, od, do_, n) => {
    let d = "";
    for (let i = 0; i <= n; i++) {
      const t = od + ((do_ - od) * i) / n;
      d += `${i ? "L" : "M"}${X(t).toFixed(1)} ${Y(f(t)).toFixed(1)}`;
    }
    return d;
  };
  const vstavi = (svg, a, W, opis) => {
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.setAttribute("aria-label", opis);
    svg.innerHTML = a;
  };

  const cela = (opis) => {
    const W = svgs[0].clientWidth;
    const X = (t) => 36 + (t / 2) * (W - 36 - 16);
    const Y = (u) => 26 + ((30 - u) / 36) * (H - 26 - 40);
    let a = "";
    for (const u of [0, 12, 24]) a += `<path class="mr" d="M${X(0)} ${r1(Y(u))}H${r1(X(2))}"/>` + T(30, Y(u) + 4.5, u, "de mu");
    a += `<path class="prava" d="M${X(0)} ${r1(Y(24))}H${r1(X(1))}V${r1(Y(0))}H${r1(X(2))}"/>`;
    if (zadnji !== null) a += `<path class="en" d="${krivulja((t) => 12 + amp(zadnji) * sin((2 * zadnji + 1) * PI * t), X, Y, 0, 2, 240)}"/>`;
    a += `<path class="vsota" d="${krivulja(vsota, X, Y, 0, 2, 900)}"/>`;
    a += `<rect class="izrez" x="${X(0)}" y="${r1(Y(28.5))}" width="${r1(X(0.3) - X(0))}" height="${r1(Y(20) - Y(28.5))}"/>`;
    a += `<circle class="sred" cx="${r1(X(1))}" cy="${r1(Y(12))}" r="4.5"/>` + T(X(1) + 9, Y(12) - 7, "sredina skoka", "ob");
    a += `<path class="os" d="M${X(0)} ${r1(Y(-6))}H${r1(X(2))}"/>`;
    for (const t of [0, 0.5, 1, 1.5, 2]) a += T(X(t), Y(-6) + 17, st(t, t % 1 ? 1 : 0), "sr");
    a += T(6, 14, "u (V)", "mu") + T(X(2), H - 6, "t (ms)", "de mu");
    if (zadnji !== null) a += `<path class="en" d="M${r1(X(1.06))} ${r1(Y(27))}h22"/>` + T(X(1.06) + 28, Y(27) + 4.5, `samo ${500 * (2 * zadnji + 1)} Hz`, "ob");
    a += `<path class="prava" d="M${r1(X(1.06))} ${r1(Y(23.4))}h22"/>` + T(X(1.06) + 28, Y(23.4) + 4.5, "napetost stikala", "ob");
    vstavi(svgs[0], a, W, opis);
  };

  const povecava = (v, opis) => {
    const W = svgs[1].clientWidth;
    const X = (t) => 36 + (t / 0.3) * (W - 36 - 16);
    const Y = (u) => 26 + ((28.5 - u) / 8.5) * (H - 26 - 40);
    let a = "";
    for (const u of [20, 22, 24, 26, 28]) a += `<path class="mr" d="M${X(0)} ${r1(Y(u))}H${r1(X(0.3))}"/>` + T(30, Y(u) + 4.5, u, "de mu");
    a += `<path class="prava" d="M${X(0)} ${r1(Y(20))}V${r1(Y(24))}H${r1(X(0.3))}"/><path class="meja" d="M${X(0)} ${r1(Y(MEJA))}H${r1(X(0.3))}"/>`;
    const od = v.od;
    const do_ = Math.min(v.do, 0.3);
    if (do_ > od) a += `<path class="nad" d="${krivulja((t) => max(24, vsota(t)), X, Y, od, do_, 80)}L${r1(X(do_))} ${r1(Y(24))}L${r1(X(od))} ${r1(Y(24))}Z"/>`;
    // Kjer je vsota pod spodnjim robom povečave, je krivulja prekinjena.
    let d = "";
    let pero = "M";
    for (let i = 0; i <= 600; i++) {
      const u = vsota(i / 2000);
      if (u >= 20) d += `${pero}${X(i / 2000).toFixed(1)} ${Y(u).toFixed(1)}`;
      pero = u >= 20 ? "L" : "M";
    }
    a += `<path class="vsota" d="${d}"/>`;
    for (const s of sledi.values()) if (s.t <= 0.3) a += `<circle class="sled" cx="${r1(X(s.t))}" cy="${r1(Y(s.u))}" r="3.6"/>`;
    if (v.u > 24 && v.t <= 0.3) a += `<circle class="vrh" cx="${r1(X(v.t))}" cy="${r1(Y(v.u))}" r="6"/>`;
    a += T(X(0.3), Y(MEJA) - 22, "višina, ki ostane: 26,1 V", "de ob k");
    a += T(X(0.3), Y(21.2), "napetost stikala: 24 V", "de ob mu");
    a += `<path class="os" d="M${X(0)} ${r1(Y(20))}H${r1(X(0.3))}"/>`;
    for (const t of [0, 0.1, 0.2, 0.3]) a += T(X(t), Y(20) + 17, st(t, t ? 1 : 0), "sr");
    a += T(6, 14, "u (V)", "mu") + T(X(0.3), H - 6, "t (ms)", "de mu");
    vstavi(svgs[1], a, W, opis);
  };

  const stolpci = el.querySelector(".stolpci");
  const gumbi = Array.from({ length: STOLPCEV }, (_, k) => {
    const b = document.createElement("button");
    b.type = "button";
    b.innerHTML = `<i style="height:${r1((amp(k) / amp(0)) * 66)}px"></i><span>${500 * (2 * k + 1)}</span><span>${st(amp(k), k ? 2 : 1)}</span>`;
    b.setAttribute("aria-label", `${500 * (2 * k + 1)} hertzov, amplituda ${st(amp(k), k ? 2 : 1)} volta`);
    b.addEventListener("click", () => {
      vklop.has(k) ? vklop.delete(k) : vklop.add(k);
      zadnji = k;
      const n = prvih();
      if (n) drs.value = n;
      slika();
    });
    stolpci.append(b);
    return b;
  });

  const besedilo = (n, v) => {
    if (!vklop.size) return "Brez harmonikov ostane samo povprečje, 12 V.";
    if (n === 1) return "En sam sinus: vrh je širok in sredi ravnega dela, preklopa skoraj ni videti.";
    if (n && n < 8) return `Vrh je že bliže preklopu. Dodajaj naprej in glej, ali se zniža.`;
    if (n) return `Vrh je ozek in tik ob preklopu, visok pa še vedno ${st(v.u, 1)} V. Več členov ga ne odpravi.`;
    const manjka = [];
    for (let k = 0; k < max(...vklop); k++) if (!vklop.has(k)) manjka.push(500 * (2 * k + 1));
    if (manjka[0] === 500) return "Brez osnovnega nihanja 500 Hz ni več stikala: ostane samo hitrejše valovanje okoli 12 V.";
    const seznam = manjka.length > 1 ? `${manjka.slice(0, -1).join(", ")} in ${manjka.at(-1)}` : manjka[0];
    return `${manjka.length > 1 ? "Manjkajo harmoniki" : "Manjka harmonik"} ${seznam} Hz. Nižji ko je izklopljeni harmonik, bolj se oblika pokvari.`;
  };

  const slika = () => {
    const n = prvih();
    const v = najdiVrh(vklop);
    const blizu = vrhPovecave(vklop);
    if (n) sledi.set(n, v);
    const cez = v.u > 24;
    m("n", n ? (n === 1 ? "samo prvi" : `prvih ${n}`) : vklop.size ? `po izbiri (${vklop.size})` : "nobeden");
    m("vrh", `${st(v.u, 1)} V`);
    m("pres", cez ? `${st(((v.u - 24) / 24) * 100, 1)} %` : "ni ga");
    m("cas", cez ? `${st(v.do - v.od, 3)} ms` : "–");
    m("sred", `${st(abs(vsota(0.5) - 24), 2)} V`);
    gumbi.forEach((b, k) => b.setAttribute("aria-pressed", String(vklop.has(k))));
    drs.setAttribute("aria-valuetext", el.querySelector('[data-m="n"]').textContent);
    el.querySelector(".stanje").textContent = besedilo(n, v);
    if (!svgs[0].clientWidth) return;
    cela(`Ena perioda napetosti stikala in vsota: vklopljenih harmonikov je ${vklop.size}, najvišja vrednost ${st(v.u, 1)} V.`);
    povecava(blizu || v, blizu ? `Vrh vsote je ${st(blizu.t, 3)} ms po preklopu, visok ${st(blizu.u, 1)} V; meja višine je 26,1 V.` : "V prvih 0,3 ms vrha nad 24 V ni.");
  };

  drs.addEventListener("input", () => {
    vklop = new Set(Array.from({ length: +drs.value }, (_, k) => k));
    zadnji = +drs.value <= STOLPCEV ? +drs.value - 1 : null;
    slika();
  });

  slika();
  let sir = 0;
  new ResizeObserver(() => {
    const w = svgs[0].clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
