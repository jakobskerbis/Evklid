// Interaktivni skici lekcije o Maxwellovih enačbah: polnjenje kondenzatorja z okroglima ploščama v praznem prostoru.
// tok: ploskev na mirujoči zanki polmera s; dno v reži zajame premikalni tok I·min(1, s²/R²), stena vreče pa v levi
//      plošči radialni prevodni tok I·(1 − s²/R²). Vsota je I za vsako lego dna.
// energija: S = E × H, H(s) = I s/(2πR²); moč skozi plašč je uI = dW/dt.
const { PI, min, max, round, abs } = Math;
const EPS0 = 8.8541878e-12;
const I0 = 1e-3; // A
const R = 30; // mm
const RAZMIK = 5e-3; // m
const KAPACITETA = (EPS0 * PI * (R / 1000) ** 2) / RAZMIK; // F
const T1 = 5; // µs, polnjenje; praznjenje traja enako dolgo

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const KOT = { d: 0, dol: 90, l: 180, gor: -90 };
/** Puščica s konico v (x, y); dolžina dl, smer d, dol, l ali gor. */
const puscica = (x, y, dl, smer, crta, konica, deb = "") =>
  dl < 1 ? "" : `<g transform="translate(${r1(x)} ${r1(y)}) rotate(${KOT[smer]})"><path class="${crta}" d="M${r1(-dl)} 0H-5"${deb && ` style="stroke-width:${deb}"`}/><path class="${konica}" d="M0 0L-8 4V-4z"/></g>`;

export const SKICE = {};

/** Skupno obema skicama: faze, animacija s premorom in menjava fokusa. */
function ogrodje(root) {
  const el = root.querySelector(".skica");
  const o = {
    el,
    g: (k) => el.querySelector(`[data-g="${k}"]`),
    drs: (k) => el.querySelector(`[data-d="${k}"]`),
    gumb: (k) => el.querySelector(`[data-a="${k}"]`),
    m: (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v),
    mirno: matchMedia("(prefers-reduced-motion: reduce)"),
    faza: "napoved",
    pavza: false,
    nastavi(f) {
      o.faza = f;
      el.dataset.faza = f;
    },
    stanje: (s) => (el.querySelector(".stanje").textContent = s),
  };
  let anim = 0;
  const ustavi = () => cancelAnimationFrame(anim);
  // Gumb za zagon je na telefonu precej pod sliko, zato jo ob zagonu pripeljemo v pogled skupaj z gumbi pod njo.
  const pokazi = () => el.querySelector(".oder").scrollIntoView({ block: "nearest", behavior: o.mirno.matches ? "auto" : "smooth" });
  /** korak(dt) premakne sliko in vrne true, ko je konec; konec(takoj) nariše končno stanje. */
  o.pozeni = (korak, konec, povej, naKoncu) => {
    const koncaj = () => {
      const fokus = root.activeElement === o.gumb("pavza") || root.activeElement === o.gumb("pozeni");
      o.pavza = false;
      o.nastavi("konec");
      konec();
      if (fokus) o.gumb(naKoncu()).focus({ preventScroll: true });
    };
    const teci = () => {
      o.pavza = false;
      let prej = 0;
      const okvir = (t) => {
        if (!el.isConnected) return;
        const dt = prej ? min(0.05, (t - prej) / 1000) : 0;
        prej = t;
        if (korak(dt)) return koncaj();
        anim = requestAnimationFrame(okvir);
      };
      anim = requestAnimationFrame(okvir);
      o.gumb("pavza").textContent = "Ustavi";
      povej();
    };
    if (o.mirno.matches) {
      koncaj();
      return pokazi();
    }
    o.nastavi("tece");
    o.gumb("pavza").onclick = () => {
      if (o.pavza) return teci();
      ustavi();
      o.pavza = true;
      o.gumb("pavza").textContent = "Nadaljuj";
      povej();
    };
    teci();
    pokazi();
    o.gumb("pavza").focus({ preventScroll: true });
  };
  /** Ob spremembi širine nariše znova. */
  o.opazuj = (svg, slika) => {
    let sir = 0;
    new ResizeObserver(() => {
      const w = svg.clientWidth;
      if (w && w !== sir) {
        sir = w;
        slika();
      }
    }).observe(el.querySelector(".oder"));
  };
  return o;
}

SKICE.tok = (root) => {
  const o = ogrodje(root);
  const { el, g, drs, gumb, m } = o;
  const [svg, svgG] = el.querySelectorAll(".oder svg");
  const rocaj = el.querySelector(".rocaj");
  const H = 258;
  const YS = 124;
  const K = 2.5; // točk na mm
  const DEB = 8; // debelina plošče
  let s = 15;
  let p = 0; // lega dna, 0 = ob zanki, 100 = ob desnem robu
  let ugib = 0.5;
  let sUgiba = 0;

  const mere = (W) => {
    const z = 46;
    const c = W * 0.56;
    const pol = min(58, W * 0.13);
    return { z, l: c - pol, d: c + pol, konec: W - 20, c };
  };
  // Dno preskoči plošči: legi v kovini nista zanimivi in bi zakrili dogajanje.
  const lega = (W, q = p) => {
    const M = mere(W);
    const x = M.z + (q / 100) * (M.konec - M.z);
    for (const pl of [M.l, M.d]) if (abs(x - pl) < 15) return pl + (x < pl ? -15 : 15);
    return x;
  };
  const kje = (W, x = lega(W)) => (x < mere(W).l ? "vodnik" : x < mere(W).d ? "reza" : "desno");
  const delez = () => min(1, (s / R) ** 2);
  const premikalni = (k) => (k === "reza" ? delez() : 0);

  const prerez = () => {
    const W = svg.clientWidth;
    const M = mere(W);
    const x = lega(W);
    const r = s * K;
    const kam = kje(W);
    let a = `<path class="zica" d="M0 ${YS}H${r1(M.l)}M${r1(M.d)} ${YS}H${W}"/>`;
    for (const y of [-66, -44, -22, 0, 22, 44, 66]) {
      const not = o.faza !== "napoved" && kam === "reza" && abs(y) < r;
      a += puscica(M.d - DEB / 2 - 2, YS + y, M.d - M.l - DEB - 4, "d", "polje", "poljek", not ? 3 : 1.4);
    }
    // Vreča: zadnji rob zanke, stena, dno.
    a += `<path class="vreca" d="M${M.z} ${YS - r}H${r1(x)}A8 ${r} 0 0 1 ${r1(x)} ${YS + r}H${M.z}A8 ${r} 0 0 1 ${M.z} ${YS - r}z"/>`;
    a += `<ellipse class="dnov" cx="${r1(x)}" cy="${YS}" rx="8" ry="${r}"/>`;
    for (const pl of [M.l, M.d]) a += `<rect class="plosca" x="${r1(pl - DEB / 2)}" y="${YS - R * K}" width="${DEB}" height="${2 * R * K}" rx="2" style="opacity:.75"/>`;
    a += `<ellipse class="zanka" cx="${M.z}" cy="${YS}" rx="8" ry="${r}"/>`;
    a += puscica(26, YS - 12, 20, "d", "tok", "tokk") + T(6, YS - 20, "I", "k") + puscica(W - 4, YS - 12, 20, "d", "tok", "tokk");
    a += T(4, YS - r - 8, `zanka, s = ${s} mm`, "ob");
    a += T(M.d - 12, YS - R * K - 8, "E", "sr k");
    if (r < R * K) {
      let b = "";
      for (const sm of [-1, 1]) {
        b += puscica(M.l - 12, YS + sm * (R * K - 3), 30, sm < 0 ? "gor" : "dol", "tok", "tokk");
        if (x > M.l) b += `<circle class="presek" cx="${r1(M.l)}" cy="${YS + sm * r}" r="5.5"/>`;
        if (x > M.d) b += `<circle class="presek" cx="${r1(M.d)}" cy="${YS + sm * r}" r="5.5"/>`;
      }
      a += `<g class="odg">${b}</g>`;
    }
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("aria-label", `Prerez kondenzatorja. Zanka s polmerom ${s} mm je okoli levega vodnika, dno ploskve je ${LEGE[kam]}.`);
    g("prerez").innerHTML = a;
    rocaj.setAttribute("transform", `translate(${r1(x)} ${YS + r})`);
  };

  const graf = () => {
    const W = svgG.clientWidth;
    const M = mere(W);
    const x = lega(W);
    const Y0 = 100;
    const Y1 = 16;
    const Y = (v) => Y0 - v * (Y0 - Y1);
    const f = delez();
    // Pas za vsako območje: spodaj prevodni, nad njim premikalni tok. Med animacijo le do lege dna.
    const pasovi = (do_) => {
      let b = "";
      for (const [od, do1, k] of [[M.z, M.l, 0], [M.l, M.d, f], [M.d, M.konec, 0]]) {
        const w = min(do_, do1) - od;
        if (w <= 0) continue;
        if (k < 1) b += `<rect class="pprev" x="${r1(od)}" y="${r1(Y(1 - k))}" width="${r1(w)}" height="${r1(Y0 - Y(1 - k))}"/>`;
        if (k > 0) b += `<rect class="pprem" x="${r1(od)}" y="${Y1}" width="${r1(w)}" height="${r1(Y(1 - k) - Y1)}"/>`;
      }
      return b;
    };
    let a = `<path class="mr" d="M${M.z} ${Y1}H${M.konec}M${M.z} ${Y(0.5)}H${M.konec}"/>`;
    a += T(M.z - 6, Y1 + 4.5, "1 mA", "de mu") + T(M.z - 6, Y0 + 4.5, "0", "de mu");
    let b = pasovi(M.konec);
    b += T((M.z + M.l) / 2, 63, "prevodni", "sr bel");
    // Napis se umakne črti z napovedjo.
    const yn = Y(1 - f / 2) + 4.5;
    const precrtan = f > 0.4 && sUgiba === s && abs(Y(1 - ugib) - yn + 4.5) < 11;
    if (f > 0.2) b += T(M.c, precrtan ? Y(1 - ugib) - 6 : yn, "premikalni", "sr bel");
    a += `<g class="odg">${b}</g>`;
    if (o.faza === "tece") a += `<g class="tece">${pasovi(x)}</g>`;
    if (o.faza === "napoved") a += `<g class="navod pred">${T((M.z + M.l) / 2, 63, "?", "sr mu")}</g>`;
    if (o.faza === "napoved" || sUgiba === s) {
      const y = r1(Y(1 - ugib));
      a += `<g class="navod"><path class="ugib" d="M${r1(M.l + 2)} ${y}H${r1(M.d - 2)}"/>${T(M.d + 6, y + (ugib > 0.9 ? -2 : ugib < 0.1 ? 12 : 4.5), "napoved", "ugibt ob")}</g>`;
    }
    a += `<path class="os" d="M${M.z} ${Y0}H${M.konec}"/><path class="os" d="M${r1(M.l)} ${Y0}v6M${r1(M.d)} ${Y0}v6"/>`;
    a += T((M.z + M.l) / 2, 123, "ob vodniku", "sr mu") + T(M.c, 123, "v reži", "sr mu");
    a += `<path class="lega" d="M${r1(x)} ${Y1 - 2}l-6-10h12zM${r1(x)} ${Y0 + 2}l-5 8h10z"/>`;
    svgG.setAttribute("viewBox", `0 0 ${W} 128`);
    svgG.setAttribute("aria-label", o.faza === "konec" ? `Ob vodniku teče skozi ploskev le prevodni tok 1 mA, v reži ${st(1 - f, 2)} mA prevodnega in ${st(f, 2)} mA premikalnega.` : "Osi za tok skozi ploskev. Tokova se pokažeta po napovedi.");
    g("graf").innerHTML = a;
  };

  const LEGE = { vodnik: "ob vodniku", reza: "v reži", desno: "za desno ploščo" };
  const slika = () => {
    const W = svg.clientWidth;
    const kam = W ? kje(W) : "vodnik";
    const d = premikalni(kam);
    m("lega", LEGE[kam]);
    m("s", `${s} mm`);
    m("ug", `${st(ugib, 2)} mA`);
    m("Ip", d < 1 ? `${st(1 - d, 2)} mA` : "0");
    m("Id", d ? `${st(d, 2)} mA` : "0");
    m("I", "1,00 mA");
    m("B", `${st((2e-7 * I0 * 1e9) / (s / 1000), 1)} nT`);
    drs("x").setAttribute("aria-valuetext", LEGE[kam]);
    drs("s").setAttribute("aria-valuetext", `${s} milimetrov`);
    drs("ug").setAttribute("aria-valuetext", `${st(ugib, 2)} miliampera`);
    drs("x").value = p;
    if (!W) return;
    prerez();
    graf();
  };
  const povej = () => {
    const kam = svg.clientWidth ? kje(svg.clientWidth) : "vodnik";
    let t;
    if (o.faza === "napoved") t = `Zanka ima polmer ${s} mm, plošči 30 mm. Kolikšen premikalni tok gre skozi ploskev v reži?`;
    else if (o.faza === "tece") t = o.pavza ? "Ploskev stoji." : "Dno ploskve potuje v režo …";
    else {
      if (kam === "vodnik") t = "Vodnik prebode ploskev, skozi njo teče samo prevodni tok.";
      else if (kam === "reza" && s < R) t = `Skozi dno gre ${st(delez(), 2)} mA premikalnega toka, skozi steno, ki seka levo ploščo, pa ${st(1 - delez(), 2)} mA prevodnega.`;
      else if (kam === "reza") t = "Skozi dno gre ves tok 1,00 mA kot premikalni tok, prevodnega ni.";
      else t = "Dno spet prebode vodnik, premikalnega toka skozenj ni. Skupaj gre skozi ploskev 1,00 mA prevodnega toka.";
      if (sUgiba === s && kam === "reza") t += ` Tvoja napoved: ${st(ugib, 2)} mA.`;
    }
    o.stanje(t);
    drs("x").disabled = drs("s").disabled = o.faza === "tece";
    rocaj.style.display = o.faza === "tece" ? "none" : "";
  };

  const CILJ = () => {
    const M = mere(svg.clientWidth || 328);
    return round((100 * (M.c - M.z)) / (M.konec - M.z));
  };
  const nastaviX = (v) => {
    const prej = kje(svg.clientWidth);
    p = min(100, max(0, v));
    slika();
    if (kje(svg.clientWidth) !== prej) povej();
  };
  drs("x").addEventListener("input", () => nastaviX(+drs("x").value));
  drs("s").addEventListener("input", () => {
    s = +drs("s").value;
    slika();
    povej();
  });
  drs("ug").addEventListener("input", () => {
    ugib = +drs("ug").value;
    slika();
  });
  gumb("pozeni").addEventListener("click", () => {
    sUgiba = s;
    p = 0;
    o.pozeni(
      (dt) => {
        p = min(CILJ(), p + dt * 18);
        slika();
        return p >= CILJ();
      },
      () => {
        p = CILJ();
        slika();
        povej();
      },
      povej,
      () => "nova",
    );
  });
  gumb("nova").addEventListener("click", () => {
    sUgiba = 0;
    p = 0;
    o.nastavi("napoved");
    slika();
    povej();
    drs("s").focus({ preventScroll: true });
  });

  let odmik = null;
  const prijem = (e) => {
    const r = svg.getBoundingClientRect();
    const x = e.clientX - r.left;
    const y = e.clientY - r.top;
    return { x, blizu: o.faza !== "tece" && (x - lega(r.width)) ** 2 + (y - YS - s * K) ** 2 < 26 * 26 };
  };
  svg.addEventListener("touchstart", (e) => prijem(e.touches[0]).blizu && e.preventDefault(), { passive: false });
  svg.addEventListener("pointerdown", (e) => {
    const q = prijem(e);
    if (!q.blizu) return;
    odmik = q.x - lega(svg.clientWidth);
    svg.setPointerCapture(e.pointerId);
  });
  svg.addEventListener("pointermove", (e) => {
    if (odmik === null) return;
    const M = mere(svg.clientWidth);
    nastaviX((100 * (prijem(e).x - odmik - M.z)) / (M.konec - M.z));
  });
  for (const k of ["pointerup", "pointercancel"]) svg.addEventListener(k, () => (odmik = null));

  slika();
  povej();
  o.opazuj(svg, slika);
};

SKICE.energija = (root) => {
  const o = ogrodje(root);
  const { el, g, drs, gumb, m } = o;
  const [svg, svgG] = el.querySelectorAll(".oder svg");
  const H = 276;
  const YS = 138;
  const RP = 78; // polmer plošče v točkah
  const SMERI = { vzdolz: "od leve plošče proti desni", noter: "s strani proti osi", ven: "od osi navzven" };
  let krog = 0; // 0 = polnjenje, 1 = praznjenje
  let t = 0; // µs
  let ugib = "";

  const naboj = (v) => (v <= T1 ? v : 2 * T1 - v) * 1e-6 * I0;
  const napetost = (v) => naboj(v) / KAPACITETA;
  const energija = (v) => naboj(v) ** 2 / (2 * KAPACITETA);
  /** Praznimo: v drugem krogu, od trenutka obrata naprej. */
  const prazni = () => krog === 1 && (o.faza !== "konec" || t > T1);
  const moc = (v, pr) => (pr ? -1 : 1) * napetost(v) * I0;

  const reza = () => {
    const W = svg.clientWidth;
    const c = W / 2;
    const l = c - min(100, W * 0.27);
    const d = 2 * c - l;
    const pr = prazni();
    // V tisku in pred prvo napovedjo je odgovor (.odg) narisan za poln kondenzator.
    const del = napetost(o.faza === "napoved" && !krog ? T1 : t) / napetost(T1);
    const pol = napetost(t) / napetost(T1);
    let a = `<path class="zica" d="M0 ${YS}H${r1(l)}M${r1(d)} ${YS}H${W}"/>`;
    for (const pl of [l, d]) a += `<rect class="plosca" x="${r1(pl - 5)}" y="${YS - RP}" width="10" height="${2 * RP}" rx="2"/>`;
    const sm = pr ? "l" : "d";
    for (const x of [6, W - 26]) a += puscica(pr ? x : x + 20, YS - 13, 20, sm, "tok", "tokk");
    a += T(8, YS - 22, "I", "k") + T(l - 12, YS - RP + 14, "+", "k de") + T(d + 12, YS - RP + 14, "−", "k");
    // Pred prvo napovedjo puščice povedo smer, ki jo bo polje imelo; v izpraznjenem kondenzatorju polja ni.
    if (pol > 0.005 || o.faza !== "konec") for (const y of [-64, -13, 13, 64]) a += puscica(d - 7, YS + y, d - l - 14, "d", "polje", "poljek", r1(1 + 2 * pol));
    a += T(l + 14, YS - 68, "E", "k ob");
    // H kroži okoli osi: ob polnjenju zgoraj iz risbe (pika), spodaj vanjo (križec).
    for (const x of [l + 24, d - 24])
      for (const y of [-38, 38]) {
        const ven = y < 0 !== pr;
        a += `<circle class="mag" cx="${r1(x)}" cy="${YS + y}" r="8"/>`;
        a += ven ? `<circle class="magp" cx="${r1(x)}" cy="${YS + y}" r="2.8"/>` : `<path class="magx" d="M${r1(x - 4)} ${YS + y - 4}l8 8m0-8l-8 8"/>`;
      }
    a += T(l + 24, YS - 18, "H", "sr k ob");
    let b = "";
    const razmik = (d - l) / 5;
    for (const x of [c - razmik, c, c + razmik])
      for (const s of [-1, 1])
        for (const [q, y0] of [[1, RP], [0.5, RP / 2]]) {
          const dl = 48 * q * del;
          const smer = s < 0 !== pr ? "dol" : "gor";
          // Ob robu puščica stoji zunaj (noter) oziroma se zunaj konča (ven).
          const y = YS + s * (pr ? y0 + dl : y0);
          b += puscica(x, y, dl, smer, "en", "enk");
        }
    if (del > 0.02) b += T(c + razmik + 12, YS - RP - 16, "S", "ent ob");
    a += `<g class="odg">${b}</g><g class="tece">${b}</g>`;
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("aria-label", `Prerez kondenzatorja. E kaže od leve plošče proti desni, H kroži okoli osi. ${o.faza === "napoved" ? "Smer energijskega toka se pokaže po napovedi." : `Energijski tok S je radialen in kaže ${pr ? "od osi navzven" : "proti osi"}.`}`);
    g("reza").innerHTML = a;
  };

  const graf = () => {
    const W = svgG.clientWidth;
    const HG = W > 0.7 * el.clientWidth ? 210 : H; // pod prerezom je graf nižji, da sta na telefonu vidna oba
    const L = 40;
    const D = 14;
    const X = (v) => L + (v / (2 * T1)) * (W - L - D);
    const Y = (w) => HG / 2 - w * (HG / 2 - 42);
    let a = "";
    for (const w of [1, 0.5, -0.5, -1]) a += `<path class="mr" d="M${L} ${Y(w)}H${W - D}"/>` + T(L - 6, Y(w) + 4.5, st(w, w % 1 ? 1 : 0), "de mu");
    a += T(L, 18, "moč skozi plašč [W]", "mu") + T(L - 6, Y(0) + 4.5, "0", "de mu") + T(L + 6, Y(-1) - 24, "pod osjo energija", "mu") + T(L + 6, Y(-1) - 8, "odteka", "mu");
    const lik = (od, do_) => {
      const w = (v) => (od < T1 ? moc(v, false) : moc(v, true));
      const crta = `${r1(X(od))} ${r1(Y(w(od)))}L${r1(X(do_))} ${r1(Y(w(do_)))}`;
      return `<path class="delo" d="M${r1(X(od))} ${Y(0)}L${crta}V${Y(0)}z"/><path class="moc" d="M${crta}"/>`;
    };
    // Kar je že izmerjeno, ostane; naslednji del se riše z animacijo.
    const prvi = krog ? lik(0, T1) : "";
    const cel = krog ? lik(T1, 2 * T1) : lik(0, T1);
    a += `${prvi}<g class="odg">${cel}</g>`;
    if (o.faza === "tece") a += `<g class="tece">${lik(krog ? T1 : 0, max(t, 0.01 + (krog ? T1 : 0)))}</g>`;
    if (o.faza !== "napoved") {
      a += `<circle class="enk" cx="${r1(X(t))}" cy="${r1(Y(moc(t, prazni())))}" r="5"/>`;
    }
    a += `<path class="os" d="M${L} ${Y(0)}H${W - D}"/>`;
    // Desna oznaka je nad osjo, ker se pod njo tam konča premica praznjenja.
    a += T(X(5), Y(0) + 17, "5", "sr mu ob") + T(X(10), Y(0) - 7, "10 μs", "de mu ob");
    if (!krog || o.faza === "napoved") a += T(X(krog ? 7.5 : 2.2), Y(krog ? -0.5 : 0.5) + 4.5, "?", "sr mu pred navod");
    svgG.setAttribute("viewBox", `0 0 ${W} ${HG}`);
    svgG.setAttribute("height", HG);
    svgG.setAttribute("aria-label", o.faza === "napoved" ? "Osi za moč skozi plašč. Krivulja se pokaže po napovedi." : krog ? "Moč med polnjenjem raste do 1 W, ob obratu toka skoči na −1 W in se vrne na nič." : "Moč med polnjenjem enakomerno raste od 0 do 1 W.");
    g("moc").innerHTML = a;
  };

  const slika = () => {
    // V tisku odgovor velja za konec polnjenja.
    const v = o.faza === "napoved" && !krog ? T1 : t;
    m("tt", `${st(t, 1)} μs`);
    for (const [k, w] of [["u0", t], ["u", v]]) m(k, `${st(napetost(w), 0)} V`);
    for (const [k, w] of [["W0", t], ["W", v]]) m(k, `${st(energija(w) * 1e6, 2)} μJ`);
    const P = moc(v, prazni());
    m("P", abs(P) < 0.005 ? "0" : `${st(P, 2)} W`);
    m("opazi", krog
      ? "ob praznjenju ima E isto smer, H pa nasprotno, zato se obrne tudi S. Energija odteče skozi plašč, po isti poti, po kateri je prišla."
      : "energija ne pride v prostor skozi plošči, čeprav se tok konča na njiju. Priteče s strani, skozi plašč. Ploščina pod premico je energija polja: 2,50 μJ.");
    drs("t").value = t;
    drs("t").setAttribute("aria-valuetext", `${st(t, 1)} mikrosekunde`);
    if (!svg.clientWidth) return;
    reza();
    graf();
  };
  const povej = () => {
    let s;
    const prav = krog ? "ven" : "noter";
    if (o.faza === "napoved") s = krog ? "Tok smo obrnili, kondenzator se bo praznil. V katero smer zdaj teče energija?" : "Kondenzator je prazen. V katero smer bo tekla energija, ko vklopimo tok?";
    else if (o.faza === "tece") s = o.pavza ? "Ustavljeno." : krog ? "Kondenzator se prazni …" : "Kondenzator se polni …";
    else s = `Tvoja napoved: ${SMERI[ugib]}. ${ugib === prav ? "Drži: energija" : "Energija"} ${krog ? "je med praznjenjem tekla" : "teče"} ${SMERI[prav]}, skozi plašč ${krog ? "ven" : "v prostor med ploščama"}.`;
    o.stanje(s);
    for (const b of el.querySelectorAll("[data-v]")) b.setAttribute("aria-pressed", b.dataset.v === ugib);
    gumb("pozeni").disabled = !ugib;
    gumb("pozeni").textContent = krog ? "Izprazni" : "Vklopi tok";
    gumb("obrni").hidden = krog === 1;
  };
  const zacni = (k) => {
    krog = k;
    t = k * T1;
    ugib = "";
    o.nastavi("napoved");
    drs("t").max = (k + 1) * T1;
    slika();
    povej();
    el.querySelector("[data-v]").focus({ preventScroll: true });
  };

  for (const b of el.querySelectorAll("[data-v]"))
    b.addEventListener("click", () => {
      ugib = b.dataset.v;
      povej();
    });
  drs("t").addEventListener("input", () => {
    t = +drs("t").value;
    slika();
  });
  gumb("pozeni").addEventListener("click", () => {
    const cilj = (krog + 1) * T1;
    o.pozeni(
      (dt) => {
        t = min(cilj, t + dt);
        slika();
        return t >= cilj;
      },
      () => {
        // Brez animacije se po praznjenju ustavimo malo za obratom, da so puščice vidne.
        t = krog && o.mirno.matches ? T1 + 1 : cilj;
        slika();
        povej();
      },
      povej,
      () => (krog ? "nova" : "obrni"),
    );
  });
  gumb("obrni").addEventListener("click", () => zacni(1));
  gumb("nova").addEventListener("click", () => zacni(0));

  slika();
  povej();
  o.opazuj(svg, slika);
};
