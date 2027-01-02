// Interaktivna skica lekcije Kvantni plini: 57 neodvisnih delcev v kocki s periodičnimi robnimi pogoji.
// Energije stanj so ε₁(nx² + ny² + nz²) s celimi nx, ny, nz, ε₁ = h²/(2mL²) ∝ V^(−2/3); najnižja je 0.
// Zasedenosti so povprečja iz porazdelitve v lekciji, μ določa zahteva, da je njihova vsota N.
const { min, max, round, floor, exp, sqrt, PI } = Math;
const N = 57;
const ZETA = 2.6123753;
const TC = (n) => (n / ZETA) ** (2 / 3) / PI; // k_B T_c v enotah ε₁, zelo velik plin z enako gostoto
const EF = ((3 * N) / (4 * PI)) ** (2 / 3); // ε_F v enotah ε₁, zelo velik plin fermionov z enakim spinom
const VMIN = 2 ** -1.5; // tu so prečke dvakrat bolj narazen
const SEKUND = 7;
const VRSTA = 22; // točk na ε₁ pri začetni prostornini
const NARISANIH = 10; // najvišja prečka na sliki pri začetni prostornini

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d, useGrouping: false });
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const sirina = (svg) => max(280, svg.clientWidth || 328);

/** Prečke do energije m: [energija v ε₁, število stanj]. */
const precke = (m) => {
  const k = floor(sqrt(m));
  const ena = Array(m + 1).fill(0);
  for (let i = -k; i <= k; i++) ena[i * i]++;
  const krat = (a) => a.map((_, e) => ena.reduce((s, g, i) => (g && i <= e ? s + g * a[e - i] : s), 0));
  return krat(krat(ena)).map((g, e) => [e, g]).filter((p) => p[1]);
};
const PRECKE = precke(130);

/** Povprečno število delcev na vsaki prečki pri k_B T = t (v enotah ε₁). */
const zasedenost = (t, bozoni, n = N, lestvica = PRECKE) => {
  if (t < 0.004) {
    let se = n;
    return lestvica.map(([, g]) => {
      const d = bozoni ? se : min(g, se);
      se -= d;
      return d;
    });
  }
  const pri = (x) => lestvica.map(([e, g]) => g / (bozoni ? exp(e / t) * (1 + 1 / x) - 1 : exp((e - x) / t) + 1));
  // Bozoni: iščemo zasedenost najnižjega stanja, 0 < x ≤ n. Fermioni: iščemo μ.
  let [a, b] = bozoni ? [1e-9, n] : [-60 * t - 60, 60];
  for (let i = 0; i < 70; i++) {
    const s = (a + b) / 2;
    if (pri(s).reduce((u, v) => u + v, 0) > n) b = s;
    else a = s;
  }
  return pri((a + b) / 2);
};
const energija = (z) => z.reduce((s, v, i) => s + v * PRECKE[i][0], 0) / N;
/** Povprečja zaokrožena na cele krogce, da je vsota natanko N (največji ostanki). */
const celi = (z) => {
  const c = z.map((v) => floor(v + 1e-9));
  const po = z.map((v, i) => [v - c[i], i]).sort((p, q) => q[0] - p[0]);
  let se = N - c.reduce((s, v) => s + v, 0);
  for (const [, i] of po) if (se-- > 0) c[i]++;
  return c;
};
/** Vrstni red, v katerem se polnijo stanja iste prečke; vsaka razporeditev, ki jo načelo dovoli, je enako verjetna. */
const vrstni = (g, bozoni, seme) => {
  let s = seme;
  const nak = () => (s = (s * 16807) % 2147483647) / 2147483647;
  if (!bozoni) {
    const p = Array.from({ length: g }, (_, i) => i);
    for (let i = g - 1; i > 0; i--) {
      const j = floor(nak() * (i + 1));
      [p[i], p[j]] = [p[j], p[i]];
    }
    return p;
  }
  const n = Array(g).fill(0);
  return Array.from({ length: N }, (_, k) => {
    let r = nak() * (k + g);
    let i = 0;
    while (i < g - 1 && (r -= n[i] + 1) >= 0) i++;
    n[i]++;
    return i;
  });
};
const RED = new Map();
const red = (i, bozoni) => {
  const k = `${i}${bozoni}`;
  if (!RED.has(k)) RED.set(k, vrstni(PRECKE[i][1], bozoni, 7919 * (i + 3) + 11));
  return RED.get(k);
};
const velik = (x) => max(0, 1 - x ** 1.5); // delež N₀/N zelo velikega plina
const delez57 = (x) => zasedenost(x * TC(N), true)[0] / N;
let tisoci = null; // krivulja za 5700 delcev, izračunana enkrat
const delez5700 = () => {
  const n = 100 * N;
  const l = precke(900);
  return (tisoci ||= Array.from({ length: 31 }, (_, i) => [i / 20, zasedenost((i / 20) * TC(n), true, n, l)[0] / n]));
};

const t0 = TC(N);
/** Naloge: vrsta delcev, začetek in konec (k_B T v enotah začetnega ε₁, prostornina v enotah začetne). */
const NALOGE = {
  bozoni: { b: true, od: [1.5 * t0, 1], do: [0.5 * t0, 1] },
  fermioni: { b: false, od: [1.5 * t0, 1], do: [0, 1] },
  stisk: { b: true, od: [1.2 * t0, 1], do: [1.2 * t0, VMIN] },
};
const UVOD = {
  bozoni: "57 bozonov ohladimo z 1,5\u00a0T<sub>c</sub> na 0,5\u00a0T<sub>c</sub>.",
  fermioni: "57 fermionov z enakim spinom ohladimo skoraj do absolutne ničle.",
  stisk: "57 bozonov pri stalni temperaturi 1,2\u00a0T<sub>c</sub> stisnemo na 0,35 prostornine. Prečke se razmaknejo na dvojno razdaljo.",
};

export const SKICE = {};

SKICE.lestvica = (root) => {
  const el = root.querySelector(".skica");
  const svgL = el.querySelector('[data-s="lestvica"]');
  const svgG = el.querySelector('[data-s="graf"]');
  const g = (k) => el.querySelector(`[data-g="${k}"]`);
  const gumb = (k) => el.querySelector(`[data-a="${k}"]`);
  const drs = (k) => el.querySelector(`[data-d="${k}"]`);
  const oznaka = (k) => el.querySelector(`[data-l="${k}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).innerHTML = v);
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");

  let naloga = "bozoni";
  let bozoni = true;
  let faza = "napoved"; // napoved, tece, konec
  let [t, V] = NALOGE.bozoni.od;
  let u = 0; // del poti med začetkom in koncem naloge
  let ugib = 28;
  let premaknjen = false;
  let oddano = null; // napoved končane naloge, dokler učenec ne premakne drsnika
  let anim = 0;
  const videne = new Set();

  const f = (v = V) => v ** (-2 / 3); // ε₁ glede na začetno
  const prosto = () => videne.size === 3;
  const meja = () => (bozoni ? TC(N) : EF) * f();
  const zPrecke = () => PRECKE[ugib][0];

  const lestvica = (W, tt, VV) => {
    const z = zasedenost(tt / f(VV), bozoni);
    const c = celi(z);
    const L = 52;
    const D = W - 62;
    const DNO = 272;
    const korak = VRSTA * f(VV);
    const vrh = floor(NARISANIH / f(VV) + 1e-9);
    let s = T(L - 8, 14, "ε/ε₁", "de mu") + T(W - 4, 14, "delcev / stanj", "de mu");
    let na = 0;
    PRECKE.forEach(([e, st_], i) => {
      if (e > vrh) return;
      na += c[i];
      const y = DNO - e * korak;
      const sir = (D - L) / st_;
      s += `<path class="os" d="${Array.from({ length: st_ }, (_, j) => `M${r1(L + j * sir + min(2, sir * 0.12))} ${r1(y)}h${r1(sir - 2 * min(2, sir * 0.12))}`).join("")}"/>`;
      const izbran = !bozoni && faza !== "tece" && (faza === "napoved" || oddano) && i === (oddano ? oddano.ugib : ugib);
      if (izbran) s += `<rect class="ug navod" x="${L - 29}" y="${r1(y - 11)}" width="25" height="18" rx="6"/>`;
      s += T(L - 10, y + 3, e, izbran ? "de k" : "de");
      s += T(W - 4, y + 3, `<tspan class="k">${c[i]}</tspan> / ${st_}`, "de");
      const polno = Array(st_).fill(0);
      for (const j of red(i, bozoni).slice(0, c[i])) polno[j]++;
      const vv = max(1, floor((sir - 1) / 7.2)); // krogcev v vrsti nad enim stanjem
      const vrst = max(...polno.map((n) => Math.ceil(n / vv)));
      const dy = min(6.6, (korak - 7) / max(1, vrst - 0.5));
      polno.forEach((n, j) => {
        for (let k = 0; k < n; k++) {
          const v = min(vv, n);
          s += `<circle class="${bozoni ? "bz" : "fr"}" cx="${r1(L + (j + 0.5) * sir + ((k % vv) - (v - 1) / 2) * 7.2)}" cy="${r1(y - 4.6 - floor(k / vv) * dy)}" r="3.1"/>`;
        }
      });
    });
    s += T((L + D) / 2, 30, N > na ? `višje od slike: ${N - na}` : "višje od slike: 0", "sr mu");
    // Toplotna energija v istem merilu kot prečke.
    const h = tt * VRSTA;
    s += `<path class="top" d="M10 ${DNO}V${r1(DNO - h)}M5 ${DNO}h10M5 ${r1(DNO - h)}h10"/>` + T(2, DNO + 18, `k<tspan dy="3" font-size="10">B</tspan><tspan dy="-3">T</tspan>`, "topt");
    s += T((L + D) / 2, DNO + 18, "črtica = stanje, krogec = delec", "sr mu");
    return s;
  };

  const narisiLestvico = () => {
    const W = sirina(svgL);
    const cilj = NALOGE[naloga].do;
    svgL.setAttribute("viewBox", `0 0 ${W} 296`);
    // Tisk pokaže končno stanje, pred napovedjo na zaslonu je začetno.
    g("lestvica").innerHTML = faza === "napoved" ? `<g class="pred navod">${lestvica(W, t, V)}</g><g class="odg">${lestvica(W, ...cilj)}</g>` : lestvica(W, t, V);
    const kdo = bozoni ? "bozonov" : "fermionov";
    let opis = `Lestvica stanj s 57 delci, začetno stanje. Prečke z energijami 0, 1, 2, 3, 4, 5, 6, 8, 9, 10 imajo 1, 6, 12, 8, 6, 24, 24, 12, 30 in 24 stanj.`;
    const opisKonca = (tt, VV) => {
      const c = celi(zasedenost(tt / f(VV), bozoni));
      return `Lestvica s 57 delci. Število ${kdo} na prečkah od najnižje navzgor: ${c.slice(0, 7).join("; ")}; višje ${c.slice(7).reduce((s, v) => s + v, 0)}.`;
    };
    if (faza === "tece") opis = "Lestvica stanj, delci se prerazporejajo.";
    if (faza === "konec") opis = opisKonca(t, V);
    svgL.setAttribute("aria-label", opis);
    svgL.dataset.opisTisk = opisKonca(...cilj); // skice-tisk.cjs ga v tisku zapiše namesto aria-label
  };

  const narisiGraf = () => {
    const W = sirina(svgG);
    const L = 42;
    const D = W - 14;
    const DNO = 160;
    const xM = bozoni ? 1.5 : 0.7;
    const yM = bozoni ? 1 : 1.4;
    const X = (x) => L + ((D - L) * x) / xM;
    const Y = (y) => DNO - (140 * y) / yM;
    const pot = (od, do_, fn, n = 60) => Array.from({ length: n + 1 }, (_, i) => od + ((do_ - od) * i) / n).map((x, i) => `${i ? "L" : "M"}${r1(X(x))} ${r1(Y(fn(x)))}`).join("");
    let s = "";
    for (let i = 0; i <= (bozoni ? 5 : 7); i++) {
      const y = i * 0.2;
      s += `<path class="mr" d="M${L} ${r1(Y(y))}H${D}"/>`;
      if (bozoni || i % 2 === 0) s += T(L - 6, Y(y) + 4.5, st(y, 1), "de mu");
    }
    for (let i = 0; i <= (bozoni ? 3 : 7); i += bozoni ? 1 : 2) s += T(X(bozoni ? i / 2 : i / 10), DNO + 18, st(bozoni ? i / 2 : i / 10, 1), "sr mu");
    s += T((L + D) / 2, DNO + 35, bozoni ? `T/T<tspan dy="3" font-size="10">c</tspan>` : `T/T<tspan dy="3" font-size="10">F</tspan>`, "sr mu");
    const merilo = bozoni ? TC(N) : EF;
    const x = (tt, VV) => tt / f(VV) / merilo;
    const cilj = x(...NALOGE[naloga].do);
    const zdaj = x(t, V);
    const prava = bozoni ? delez57 : (v) => energija(zasedenost(v * EF, false)) / EF;
    const odgovor = (a, tocka) => {
      let o = bozoni ? `<path class="vel" d="${pot(max(a, 0), 1, velik)}${a < 1.5 ? `L${r1(X(1.5))} ${DNO}` : ""}"/>` : `<path class="vel" d="${pot(max(a, 0), 0.7, (v) => 1.5 * v, 1)}"/>`;
      if (bozoni && a <= 0) o += `<path class="vec" d="${delez5700().map(([p, q], i) => `${i ? "L" : "M"}${r1(X(p))} ${r1(Y(q))}`).join("")}"/>`;
      o += `<path class="kri" d="${pot(max(a, 0), xM, prava, 40)}"/>`;
      return `${o}<circle class="tck" cx="${r1(X(tocka))}" cy="${r1(Y(prava(tocka)))}" r="5"/>`;
    };
    if (faza === "napoved") s += `<g class="odg">${odgovor(0, cilj)}</g>`;
    else if (faza === "tece") s += odgovor(max(zdaj, 1e-3), zdaj);
    else s += odgovor(0, min(zdaj, xM));
    const karo = bozoni && (faza !== "konec" || oddano);
    oznaka("karo").hidden = !karo;
    if (karo) {
      const px = X(cilj);
      const py = Y((oddano ? oddano.ugib : ugib) / N);
      s += `<path class="karo navod" d="M${r1(px)} ${r1(py - 7)}l7 7l-7 7l-7 -7z"/>`;
    }
    s += `<path class="os" d="M${L} ${DNO}H${D}"/>`;
    svgG.setAttribute("viewBox", `0 0 ${W} 200`);
    g("graf").innerHTML = s;
    let opis = bozoni ? "Osi: delež bozonov v najnižjem stanju proti T/Tc." : "Osi: energija na delec proti T/TF.";
    const opisKonca = (v) => (bozoni ? `Delež v najnižjem stanju pri T/Tc = ${st(v, 2)}: 57 delcev ${st(prava(v), 2)}, zelo velik plin ${st(velik(v), 2)}.` : `Energija na delec pri T/TF = ${st(v, 2)} je ${st(prava(v), 2)} Fermijeve energije, po klasični enačbi ${st(1.5 * v, 2)}.`);
    if (faza === "konec") opis = opisKonca(zdaj);
    svgG.setAttribute("aria-label", opis);
    svgG.dataset.opisTisk = opisKonca(cilj);
  };

  const slika = () => {
    const stanje_ = faza === "napoved" ? NALOGE[naloga].do : [t, V]; // tisk
    const z = zasedenost(stanje_[0] / f(stanje_[1]), bozoni);
    const razmerje = stanje_[0] / ((bozoni ? TC(N) : EF) * f(stanje_[1]));
    m("imeT", bozoni ? "T/T<sub>c</sub>" : "T/T<sub>F</sub>");
    m("razT", st(razmerje, 2));
    m("n0", st(z[0], 1));
    m("imeV", bozoni ? "V najnižjem stanju, zelo velik plin" : "Klasična energija na delec, ³⁄₂ k<sub>B</sub>T");
    m("vel", bozoni ? `${st(100 * velik(razmerje), 0)} %` : `${st(1.5 * stanje_[0], 2)} ε₁`);
    m("en", `${st(energija(z) * f(stanje_[1]), 2)} ε₁`);
    m("uvod", faza === "konec" && !oddano ? `57 ${bozoni ? "bozonov" : "fermionov z enakim spinom"} pri razmerah, ki jih izbereš z drsniki.` : UVOD[naloga]);
    m("vpr", naloga === "fermioni" ? "do katere prečke bodo segali?" : "koliko jih bo v najnižjem stanju?");
    m("ug", naloga === "fermioni" ? `prečka ${zPrecke()}` : `${ugib} od 57`);
    m("T", `${st(t, 2)} ε₁`);
    m("V", st(V, 2));
    drs("ug").max = naloga === "fermioni" ? 9 : N;
    drs("ug").value = ugib;
    drs("ug").setAttribute("aria-valuetext", naloga === "fermioni" ? `prečka z energijo ${zPrecke()}` : `${ugib} od 57 delcev`);
    drs("T").value = t;
    drs("T").setAttribute("aria-valuetext", `toplotna energija ${st(t, 2)} epsilon ena`);
    drs("V").value = V;
    drs("V").setAttribute("aria-valuetext", `${st(V, 2)} začetne prostornine`);
    oznaka("T").hidden = faza !== "konec";
    oznaka("V").hidden = oznaka("vrsta").hidden = faza !== "konec" || !prosto();
    for (const x of el.querySelectorAll("[data-b]")) {
      x.hidden = (x.dataset.b === "1") !== bozoni;
    }
    for (const b of el.querySelectorAll("[data-v]")) b.setAttribute("aria-pressed", String((b.dataset.v === "b") === bozoni));
    narisiLestvico();
    narisiGraf();
  };

  const povej = () => {
    let s;
    const z = zasedenost(t / f(), bozoni);
    if (faza === "napoved") s = premaknjen ? (naloga === "fermioni" ? `Tvoja napoved: do prečke ${zPrecke()}.` : `Tvoja napoved: ${ugib} od 57 v najnižjem stanju.`) : "Napoved nastavi z drsnikom.";
    else if (faza === "tece") s = !anim ? "Ustavljeno." : naloga === "stisk" ? "Stiskamo pri stalni temperaturi …" : "Ohlajamo …";
    else if (oddano && !bozoni) s = `Tvoja napoved: prečka ${PRECKE[oddano.ugib][0]}. ${oddano.ugib === 5 ? "Drži." : "Ne drži."} Polna so vsa stanja do prečke 5, višja so prazna.`;
    else if (oddano) {
      const v = 100 * velik(t / meja());
      const blizu = Math.abs(oddano.ugib - z[0]) <= 4;
      const kotVelik = Math.abs(oddano.ugib - (v * N) / 100) <= 2.5;
      s = `Tvoja napoved: ${oddano.ugib}. ${blizu ? "Dobro." : kotVelik ? "Tako bi bilo v zelo velikem plinu." : "Ne drži."} V najnižjem stanju je povprečno ${st(z[0], 1)} od 57 bozonov, torej ${st((100 * z[0]) / N, 0)} %.`;
    } else s = bozoni ? `V najnižjem stanju je povprečno ${st(z[0], 1)} od 57 bozonov.` : `Energija na delec je ${st(energija(z) * f(), 2)} ε₁, pri T = 0 pa bi bila ${st(energija(zasedenost(0, false)) * f(), 2)} ε₁.`;
    el.querySelector(".stanje").textContent = s;
    gumb("vklopi").disabled = !premaknjen;
    gumb("pavza").textContent = anim ? "Ustavi" : faza === "tece" ? "Nadaljuj" : "Ponovi";
    for (const b of el.querySelectorAll("[data-p]")) b.setAttribute("aria-pressed", String(b.dataset.p === naloga));
    el.querySelector(".opazi").classList.toggle("vidno", faza === "konec");
    const kaj = oddano ? naloga : bozoni ? "krivulja" : "tlak";
    for (const o of el.querySelectorAll("[data-o]")) o.classList.toggle("vidno", o.dataset.o === kaj);
  };
  const vse = () => {
    slika();
    povej();
  };

  const ustavi = () => {
    cancelAnimationFrame(anim);
    anim = 0;
  };
  const naPot = (k) => {
    u = k;
    const { od, do: cilj } = NALOGE[naloga];
    t = od[0] + (cilj[0] - od[0]) * u;
    // Prečke naj se razmikajo enakomerno.
    V = (f(od[1]) + (f(cilj[1]) - f(od[1])) * u) ** -1.5;
  };
  const koncaj = () => {
    ustavi();
    naPot(1);
    faza = "konec";
    videne.add(naloga);
    vse();
  };
  const teci = () => {
    ustavi();
    if (mirno.matches) return koncaj();
    let prej = 0;
    const okvir = (ura) => {
      if (!el.isConnected) return ustavi();
      if (prej) naPot(min(1, u + min(50, ura - prej) / 1000 / SEKUND));
      prej = ura;
      if (u >= 1) return koncaj();
      slika();
      anim = requestAnimationFrame(okvir);
    };
    anim = requestAnimationFrame(okvir);
    vse();
  };
  const pokazi = () => el.querySelector(".oder").scrollIntoView({ block: "start", behavior: mirno.matches ? "auto" : "smooth" });
  const izNapovedi = () => {
    bozoni = NALOGE[naloga].b;
    faza = "tece";
    naPot(0);
    el.removeAttribute("data-napoved");
  };
  const novaNapoved = (k) => {
    ustavi();
    naloga = k;
    bozoni = NALOGE[k].b;
    faza = "napoved";
    naPot(0);
    oddano = null;
    premaknjen = false;
    ugib = k === "fermioni" ? 0 : 28;
    el.setAttribute("data-napoved", "");
    vse();
    pokazi();
  };

  gumb("vklopi").addEventListener("click", () => {
    oddano = { ugib };
    izNapovedi();
    gumb("pavza").focus({ preventScroll: true });
    teci();
    pokazi();
  });
  gumb("pavza").addEventListener("click", () => {
    if (anim) {
      ustavi();
      return povej();
    }
    if (faza === "konec") {
      oddano ||= { ugib };
      izNapovedi();
    }
    teci();
    pokazi();
  });
  gumb("nova").addEventListener("click", () => {
    novaNapoved(naloga);
    drs("ug").focus({ preventScroll: true });
  });
  for (const b of el.querySelectorAll("[data-p]")) b.addEventListener("click", () => novaNapoved(b.dataset.p));
  drs("ug").addEventListener("input", () => {
    ugib = +drs("ug").value;
    premaknjen = true;
    vse();
  });
  // Na telefonu dno zaslona pokrivajo krogi lekcije: gumb za zagon dvignemo nadnje.
  drs("ug").addEventListener("change", () => {
    if (gumb("vklopi").getBoundingClientRect().bottom > innerHeight - 80) pokazi();
  });
  const sprosti = (fn) => () => {
    fn();
    if (oddano) ugib = oddano.ugib;
    oddano = null;
    vse();
  };
  drs("T").addEventListener("input", sprosti(() => (t = +drs("T").value)));
  drs("V").addEventListener("input", sprosti(() => (V = +drs("V").value)));
  for (const b of el.querySelectorAll("[data-v]")) b.addEventListener("click", sprosti(() => (bozoni = b.dataset.v === "b")));

  vse();
  let sir = 0;
  new ResizeObserver(() => {
    const s = svgG.clientWidth;
    if (s && s !== sir) {
      sir = s;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
