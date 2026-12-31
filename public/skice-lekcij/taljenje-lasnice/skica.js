// Interaktivna skica lekcije Particijska funkcija: lasnica DNA z enim zaprtim stanjem (energija 0) in g odprtimi (energija ε).
// z = 1 + K, K = g·e^(−ε/RT), delež odprtih f = K/z, C = ε²/(RT²)·f(1 − f); polovica je odprta pri Tm = ε/(R ln g).
const { min, max, round, exp, abs } = Math;
const R = 8.31446;
const EPS = 120000; // J/mol, izmišljen podatek kot v Primeru 3
const T0 = 290;
const T1 = 370;
const HITROST = 12; // K na sekundo

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d, useGrouping: false }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const B = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
/** Širina slike; med odpiranjem lekcije je lahko za hip skoraj nič. */
const sirina = (svg) => max(280, svg.clientWidth || 328);
const NAD = "⁰¹²³⁴⁵⁶⁷⁸⁹";
const eksp = (v) => {
  const [m, e] = v.toExponential(1).split("e");
  const pot = `10${e.replace("+", "").replace("-", "⁻").replace(/\d/g, (c) => NAD[c])}`;
  return m === "1.0" ? pot : `${m.replace(".", ",")}\u2009·\u2009${pot}`;
};
const kelvin = (v) => `${st(v, Number.isInteger(v) ? 0 : 1)} K`;

export const SKICE = {};

SKICE.lasnica = (root) => {
  const el = root.querySelector(".skica");
  const svgS = el.querySelector('[data-s="stolpci"]');
  const svgG = el.querySelector('[data-s="graf"]');
  const g = (k) => el.querySelector(`[data-g="${k}"]`);
  const gumb = (k) => el.querySelector(`[data-a="${k}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const drsnik = el.querySelector('[data-d="g"]');
  const rocaj = el.querySelector(".rocaj");
  const vrednost = rocaj.querySelector(".vrednost");
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");

  let lg = 19; // log₁₀ g
  let napoved = true;
  let p = T0; // napovedana temperatura
  let T = 0; // temperatura na sliki
  let premaknjen = false;
  let oddano = null; // { lg, p }
  let t = T1; // do kod je že segreto
  let anim = 0;
  const videni = new Set();

  const eden = (x) => exp(-EPS / (R * x));
  const Kje = (x, l = lg) => 10 ** l * eden(x);
  const delez = (x, l = lg) => 1 / (1 + 1 / Kje(x, l));
  const C = (x, l = lg) => ((EPS * EPS) / (R * x * x)) * delez(x, l) * (1 - delez(x, l)); // J/(mol K)
  const Tm = (l = lg) => EPS / (R * l * Math.LN10);
  const konec = () => !anim && t >= T1;
  const zdaj = () => (napoved ? p : t < T1 ? t : T);
  const veljavna = () => oddano && oddano.lg === lg;
  const stStanj = () => eksp(10 ** lg);

  /** Dvajset verig: zaprta je lasnica z zanko, odprta je raztegnjena. */
  const verige = (W, odprtih) => {
    const korak = (W - 16) / 20;
    let s = "";
    for (let i = 0; i < 20; i++) {
      const x = r1(8 + korak * (i + 0.5));
      s += i < odprtih ? `<path class="v1" d="M${x} 168c-7 -5 7 -9 0 -14s7 -9 0 -14"/>` : `<path class="v0" d="M${r1(x - 2)} 168V153c-5 -5 -2 -11 2 -11s7 6 2 11V168"/>`;
    }
    return s;
  };

  const narisiStolpce = () => {
    const W = sirina(svgS);
    const DNO = 108;
    const EN = 26;
    const Y = (v) => DNO - EN * v;
    const L = 26;
    const sir = W - L - 8;
    const sr = [0.13, 0.46, 0.83].map((k) => L + sir * k);
    const b = min(54, sir * 0.17);
    const x = napoved ? T : zdaj();
    const K = Kje(x);
    let s = "";
    for (let v = 0; v <= 3; v++) s += `<path class="mr" d="M${L} ${Y(v)}H${W - 8}"/>` + B(L - 7, Y(v) + 4.5, v, "de mu");
    s += `<rect class="zap" x="${r1(sr[0] - b / 2)}" y="${Y(1)}" width="${r1(b)}" height="${EN}"/>` + B(sr[0], Y(1) - 7, "1", "sr ob k");
    let c = "";
    for (let i = 0; i < 24; i++) c += `M${r1(sr[1] - sir * 0.16 + (sir * 0.32 * i) / 23)} ${DNO}v-3`;
    s += `<path class="crtice" d="${c}"/>` + B(sr[1], DNO - 46, stStanj(), "sr ob k") + B(sr[1], DNO - 29, "stolpcev,", "sr ob");
    s += `<g class="odg">${B(sr[1], DNO - 11, `vsak ${eksp(eden(x))}`, "sr ob")}</g><g class="pred navod">${B(sr[1], DNO - 11, "skoraj 0", "sr ob")}${B(sr[2], Y(1), "?", "sr k ob")}</g>`;
    const vrh = min(3.35, 1 + K);
    let z = `<rect class="zap" x="${r1(sr[2] - b / 2)}" y="${Y(1)}" width="${r1(b)}" height="${EN}"/><rect class="odp" x="${r1(sr[2] - b / 2)}" y="${r1(Y(vrh))}" width="${r1(b)}" height="${r1(EN * (vrh - 1))}"/>`;
    if (1 + K > 3.35) z += `<path class="rez" d="M${r1(sr[2] - b / 2 - 4)} ${Y(2.75)}l${r1(b / 2 + 4)} -6l${r1(b / 2 + 4)} 6"/>`;
    z += B(sr[2], Y(vrh) - 6, `z = ${1 + K < 100 ? st(1 + K, 2) : eksp(1 + K)}`, "sr ob k");
    s += `<g class="odg">${z}</g><path class="os" d="M${L} ${DNO}H${W - 8}"/>`;
    s += ["zaprto", "odprta", "vsi skupaj"].map((n, i) => B(sr[i], DNO + 17, n, "sr mu")).join("");
    // Pred napovedjo verige kažejo, kaj iščemo: odprto polovico.
    s += `<g class="pred navod">${verige(W, 10)}</g><g class="odg">${verige(W, round(20 * delez(x)))}</g>`;
    svgS.setAttribute("viewBox", `0 0 ${W} 174`);
    svgS.setAttribute("aria-label", napoved ? "Stolpec zaprtega stanja ima višino 1, stolpci odprtih stanj so posamič skoraj nič. Od dvajsetih verig je na sliki odprtih deset: to iščemo." : konec() ? `Pri ${kelvin(x)} je skupna višina stolpcev z ${1 + K < 100 ? st(1 + K, 2) : eksp(1 + K)}, od dvajsetih verig je odprtih ${round(20 * delez(x))}.` : "Stolpci stanj med segrevanjem");
    g("stolpci").innerHTML = s;
  };

  const narisiGraf = () => {
    const W = sirina(svgG);
    const L = 26;
    const X = (v) => L + ((W - L - 18) * (v - T0)) / (T1 - T0);
    const DNO = 135;
    const Y = (v) => DNO - 22 * v;
    const pot = (l, do_) => {
      let d = "";
      for (let v = T0; v < do_; v++) d += `${d ? "L" : "M"}${r1(X(v))} ${Y(C(v, l) / 1000).toFixed(1)}`;
      return `${d}${d ? "L" : "M"}${r1(X(do_))} ${Y(C(do_, l) / 1000).toFixed(1)}`;
    };
    const n = zdaj();
    let s = "";
    for (let v = 0; v <= 5; v++) s += `<path class="mr" d="M${L} ${Y(v)}H${r1(X(T1))}"/>` + B(L - 7, Y(v) + 4.5, v, "de mu");
    for (let v = T0; v <= T1; v += 20) s += `<path class="mr" d="M${r1(X(v))} ${DNO}V${Y(5)}"/>` + B(X(v), DNO + 17, v, "sr mu");
    s += B((L + X(T1)) / 2, DNO + 34, "temperatura (K)", "sr mu");
    if (videni.has(19) && lg !== 19) s += `<g class="navod"><path class="prej" d="${pot(19, T1)}"/></g>`;
    s += `<path class="os navod" d="M${r1(X(n))} ${DNO}V${Y(5)}"/>`;
    const cas = !napoved && t < T1;
    let o = `<path class="c" d="${pot(lg, cas ? t : T1)}"/>`;
    const x = napoved ? T : n;
    if (!cas) o += `<path class="tm" d="M${r1(X(Tm()))} ${DNO}V${Y(5)}"/>` + B(X(Tm()), 14, `T<tspan dy="3" font-size="10">m</tspan>`, "sr k");
    o += `<circle class="pika" cx="${r1(X(x))}" cy="${r1(Y(C(x) / 1000))}" r="6"/>`;
    s += `<g class="odg">${o}</g>`;
    if (!napoved && veljavna()) {
      const xp = X(oddano.p);
      const d = xp - X(Tm());
      // Napis »napoved« se umakne napisu T_m.
      const desno = !cas && abs(d) < 45 ? d >= 0 : xp < W / 2;
      const tx = !cas && abs(d) < 14 ? X(Tm()) + (desno ? 14 : -14) : xp + (desno ? -2 : 2);
      s += `<g class="navod"><path class="naps" d="M${r1(xp)} 20V${DNO}"/>${B(tx, 14, "napoved", `k napt${desno ? "" : " de"}`)}</g>`;
    }
    // Napis pride na vrh, da ga črta napovedi ne prečrta.
    if (videni.has(19) && lg !== 19) s += `<g class="navod">${B(lg > 19 ? X(T1) - 4 : L + 6, Y(5) + 14, "črtkano: g = 10¹⁹", lg > 19 ? "mu ob de" : "mu ob")}</g>`;
    svgG.setAttribute("viewBox", `0 0 ${W} 223`);
    svgG.setAttribute("aria-label", !napoved && konec() ? `Toplotna kapaciteta ima vrh pri približno ${st(Tm(), 0)} K, visok je ${st(C(Tm()) / 1000, 2)} kJ/(mol K).` : "Graf toplotne kapacitete");
    g("graf").innerHTML = s;
    // Gumb ostane isti element: menjata se le lega in število, sicer bi se poteg s prstom prekinil.
    rocaj.setAttribute("transform", `translate(${r1(min(W - 54, max(54, X(n))))} 197)`);
    rocaj.classList.toggle("skrit", !napoved && !konec());
    rocaj.setAttribute("aria-valuenow", r1(n));
    rocaj.setAttribute("aria-valuetext", napoved || !konec() ? kelvin(r1(n)) : `${kelvin(n)}, odprtih ${st(100 * delez(n), 1)} %`);
    vrednost.textContent = kelvin(r1(n));
  };

  const slika = () => {
    const x = napoved ? T : zdaj();
    const K = Kje(x);
    m("g", stStanj());
    m("g2", stStanj());
    m("T", kelvin(t < T1 ? round(x) : x));
    m("en", eksp(eden(x)));
    m("K", K < 0.01 || K >= 100 ? eksp(K) : st(K, K < 0.1 ? 3 : 2));
    m("z", 1 + K < 100 ? st(1 + K, 2) : eksp(1 + K));
    m("f", `${st(100 * delez(x), 1)} %`);
    m("C", `${st(C(x) / 1000, 2)}`);
    drsnik.value = lg;
    drsnik.setAttribute("aria-valuetext", stStanj());
    el.querySelector('[data-l="stanja"]').hidden = ![19, 20, 18].every((l) => videni.has(l));
    narisiStolpce();
    narisiGraf();
  };

  const povej = () => {
    let z;
    if (napoved) z = premaknjen ? `Tvoja napoved: ${kelvin(p)}. Zdaj segrevaj.` : "Povleci oranžni gumb ali ga premakni s puščicama levo in desno.";
    else if (!konec()) z = anim ? "Temperatura narašča …" : "Ustavljeno.";
    else {
      z = `Polovica verig je odprta pri ${kelvin(r1(Tm()))}.`;
      if (veljavna()) {
        const d = oddano.p - Tm();
        z = `Tvoja napoved: ${kelvin(oddano.p)}. ${abs(d) <= 2 ? "Zelo blizu." : d > 0 ? "Previsoko." : "Prenizko."} ${z}`;
      }
    }
    el.querySelector(".stanje").textContent = z;
    gumb("vklopi").disabled = !premaknjen;
    gumb("pavza").textContent = anim ? "Ustavi" : t < T1 ? "Nadaljuj" : "Ponovi";
    for (const b of el.querySelectorAll("[data-p]")) b.setAttribute("aria-pressed", String(+b.dataset.p === lg));
    const vrsta = [18, 19, 20].includes(lg) ? String(lg) : "drugo";
    el.querySelector(".opazi").classList.toggle("vidno", !napoved && konec());
    for (const o of el.querySelectorAll("[data-o]")) o.classList.toggle("vidno", o.dataset.o === vrsta);
  };
  const vse = () => {
    slika();
    povej();
  };

  const ustavi = () => {
    cancelAnimationFrame(anim);
    anim = 0;
  };
  const koncaj = () => {
    ustavi();
    t = T1;
    T = Tm();
    videni.add(lg);
    vse();
  };
  const teci = () => {
    ustavi();
    if (mirno.matches) return koncaj();
    let prej = 0;
    const okvir = (ura) => {
      if (!el.isConnected) return ustavi();
      if (prej) t = min(T1, t + (HITROST * min(50, ura - prej)) / 1000);
      prej = ura;
      if (t >= T1) return koncaj();
      slika();
      anim = requestAnimationFrame(okvir);
    };
    anim = requestAnimationFrame(okvir);
    vse();
  };
  const pokazi = () => el.querySelector(".oder").scrollIntoView({ block: "start", behavior: mirno.matches ? "auto" : "smooth" });

  const novaNapoved = () => {
    ustavi();
    napoved = true;
    premaknjen = false;
    oddano = null;
    p = T0;
    t = T1;
    T = Tm();
    el.setAttribute("data-napoved", "");
    vse();
    pokazi();
  };

  gumb("vklopi").addEventListener("click", () => {
    napoved = false;
    oddano = { lg, p };
    el.removeAttribute("data-napoved");
    t = T0;
    gumb("pavza").focus({ preventScroll: true });
    teci();
    pokazi();
  });
  gumb("pavza").addEventListener("click", () => {
    if (anim) {
      ustavi();
      return vse();
    }
    if (t >= T1) t = T0;
    teci();
    pokazi();
  });
  gumb("nova").addEventListener("click", () => {
    novaNapoved();
    rocaj.focus({ preventScroll: true });
  });
  for (const b of el.querySelectorAll("[data-p]"))
    b.addEventListener("click", () => {
      lg = +b.dataset.p;
      novaNapoved();
    });
  drsnik.addEventListener("input", () => {
    lg = r1(+drsnik.value);
    koncaj();
  });

  // Gumb pod grafom: pred segrevanjem je to napoved, potem temperatura na obeh slikah.
  const nastavi = (v) => {
    if (!napoved && !konec()) return;
    v = min(T1, max(T0, round(v)));
    if (napoved) {
      p = v;
      premaknjen = true;
      return vse();
    }
    T = v;
    slika();
  };
  let zamik = null;
  const lega = (e) => {
    const r = svgG.getBoundingClientRect();
    return ((e.clientX - r.left) / (r.width - 44)) * (T1 - T0);
  };
  rocaj.addEventListener("touchstart", (e) => e.preventDefault(), { passive: false });
  rocaj.addEventListener("pointerdown", (e) => {
    if (!napoved && !konec()) return;
    zamik = lega(e) - zdaj();
    rocaj.setPointerCapture(e.pointerId);
  });
  rocaj.addEventListener("pointermove", (e) => {
    if (zamik !== null) nastavi(lega(e) - zamik);
  });
  for (const d of ["pointerup", "pointercancel"]) rocaj.addEventListener(d, () => (zamik = null));
  rocaj.addEventListener("keydown", (e) => {
    const n = zdaj();
    const k = { ArrowUp: n + 1, ArrowRight: n + 1, ArrowDown: n - 1, ArrowLeft: n - 1, PageUp: n + 10, PageDown: n - 10, Home: T0, End: T1 }[e.key];
    if (k === undefined) return;
    e.preventDefault();
    nastavi(k);
  });

  T = Tm();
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
