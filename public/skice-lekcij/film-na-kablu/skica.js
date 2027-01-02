// Interaktivna skica lekcije Linearna vezja: vir U in R₁ = 20 MΩ, vzporedno film R in kabel s kapacitivnostjo 100 pF/m.
// Kabel je en sam kondenzator (upornost žice je zanemarljiva proti R_Th), zato je τ = R_Th·C premo sorazmerna z dolžino.
// Enote: V, MΩ, m, ms (MΩ · pF = µs).
const { min, max, exp, log, abs } = Math;
const R1 = 20;
const CM = 100; // pF na meter
const KONEC = 20; // ms
const SEKUND = 6;
const UVRH = 16;

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d, useGrouping: false });
const r1 = (v) => +v.toFixed(1);
const B = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const sirina = (svg) => max(280, svg.clientWidth || 328);

const PREJ = { U: 10, R: 30, l: 2.5 };
const NALOGE = {
  vir: { ...PREJ, U: 20 },
  film: { ...PREJ, R: 80 },
  kabel: { ...PREJ, l: 5 },
};
const KAJ = { vir: "vir ima 20\u00a0V", film: "film ima 80\u00a0MΩ", kabel: "kabel je dolg 5\u00a0m" };
const rth = (p) => (R1 * p.R) / (R1 + p.R);
const konc = (p) => (p.U * p.R) / (R1 + p.R);
const tau = (p) => (rth(p) * CM * p.l) / 1000;
const potek = (uk, ta) => (t) => (ta > 0 ? uk * (1 - exp(-t / ta)) : uk);

export const SKICE = {};

SKICE.kabel = (root) => {
  const el = root.querySelector(".skica");
  const svgV = el.querySelector('[data-s="vezje"]');
  const svgG = el.querySelector('[data-s="graf"]');
  const g = (k) => el.querySelector(`[data-g="${k}"]`);
  const gumb = (k) => el.querySelector(`[data-a="${k}"]`);
  const drs = (k) => el.querySelector(`[data-d="${k}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");

  let naloga = "vir";
  let par = { ...NALOGE.vir };
  let faza = "napoved"; // napoved, tece, konec
  let t = 0;
  let ug = { pu: null, pt: null };
  let oddano = false; // napoved velja za prikazano nalogo
  let anim = 0;
  const videne = new Set();
  const prosto = () => faza === "konec" && videne.size === 3;

  const vezje = (W, par, skl) => {
    const ZG = 34;
    const SP = 100;
    const xV = 26;
    const xR = W * 0.3;
    const xF = W * 0.5;
    const xK = W * 0.58;
    const dK = W * 0.06 * par.l;
    const xC = xK + W * 0.015 + 8;
    const xM = W - 22;
    const sr = 67;
    const sp = (k) => (par[k] !== PREJ[k] ? "sp" : "");
    let s = `<path class="zica" d="M${xV} ${sr - 13}V${ZG}H40M60 ${ZG}H${r1(xR - 24)}M${r1(xR + 24)} ${ZG}H${xM}V${sr - 13}M${xV} ${sr + 13}V${SP}H${xM}V${sr + 13}M${r1(xF)} ${ZG}V${SP}M40 ${ZG}L${skl ? `60 ${ZG}` : `58 ${ZG - 12}`}"/>`;
    s += `<circle class="el" cx="${xV}" cy="${sr}" r="13"/>${B(xV, sr + 4.5, "+", "sr k")}<circle class="el" cx="${xM}" cy="${sr}" r="13"/>${B(xM, sr + 4.5, "V", "sr k")}`;
    s += `<rect class="el" x="${r1(xR - 24)}" y="${ZG - 7}" width="48" height="14"/><rect class="el" x="${r1(xF - 7)}" y="${sr - 18}" width="14" height="36"/>`;
    s += `<rect class="kab" x="${r1(xK)}" y="${ZG - 6}" width="${r1(dK)}" height="12" rx="6"/>`;
    s += `<path class="zica zem" d="M${r1(xC)} ${ZG + 6}V${sr - 4}M${r1(xC)} ${sr + 4}V${SP}"/><path class="pl" d="M${r1(xC - 9)} ${sr - 4}h18M${r1(xC - 9)} ${sr + 4}h18"/>`;
    s += B(xV + 18, sr + 4.5, `${st(par.U, 0)}\u00a0V`, sp("U")) + B(xR, 16, "20\u00a0MΩ", "sr");
    s += B(xF - 12, sr - 2, "film", "de mu") + B(xF - 12, sr + 14, `${st(par.R, 0)}\u00a0MΩ`, `de ${sp("R")}`);
    s += B(xK, 16, `kabel ${st(par.l, 1)}\u00a0m`, sp("l"));
    s += `<g class="odg">${B(xC + 14, sr + 4.5, `${st(CM * par.l, 0)}\u00a0pF`, sp("l"))}</g>`;
    return s;
  };
  const narisiVezje = () => {
    const W = sirina(svgV);
    // Tisk pokaže izhodišče.
    g("vezje").innerHTML = faza === "napoved" ? `<g class="navod">${vezje(W, par, false)}</g><g class="tisk">${vezje(W, PREJ, true)}</g>` : vezje(W, par, true);
    svgV.setAttribute("viewBox", `0 0 ${W} 112`);
    const opis = (q) => `Vezje: vir ${st(q.U, 0)}\u00a0V, stikalo, upor 20\u00a0MΩ, nato vzporedno film ${st(q.R, 0)}\u00a0MΩ in kabel dolžine ${st(q.l, 1)}\u00a0m do idealnega voltmetra.`;
    svgV.setAttribute("aria-label", opis(par));
    svgV.dataset.opisTisk = opis(PREJ); // skice-tisk.cjs ga v tisku zapiše namesto aria-label
  };

  const narisiGraf = () => {
    const W = sirina(svgG);
    const L = 34;
    const D = W - 18;
    const DNO = 164;
    const X = (x) => L + ((D - L) * x) / KONEC;
    const Y = (u) => DNO - (154 * u) / UVRH;
    const pot = (fn, do_ = KONEC) => {
      const n = max(1, Math.ceil(do_ * 6));
      return Array.from({ length: n + 1 }, (_, i) => `${i ? "L" : "M"}${r1(X((do_ * i) / n))} ${r1(Y(fn((do_ * i) / n)))}`).join("");
    };
    let s = "";
    for (let u = 0; u <= UVRH; u += 4) s += `<path class="mr" d="M${L} ${r1(Y(u))}H${D}"/>` + B(L - 7, Y(u) + 4.5, u, "de mu");
    for (let x = 0; x <= KONEC; x += 5) s += `<path class="mr" d="M${r1(X(x))} ${DNO}V${Y(UVRH)}"/>` + B(X(x), DNO + 17, x, "sr mu");
    s += B((L + D) / 2, DNO + 32, "čas po sklenitvi stikala (ms)", "sr mu");
    s += `<path class="os" d="M${L} ${DNO}H${D}"/><path class="prej" d="${pot(potek(konc(PREJ), tau(PREJ)))}"/>`;
    const fn = potek(konc(par), tau(par));
    // Tisk pokaže vse tri spremembe hkrati.
    if (faza === "napoved") {
      const ena = (p) => `<path class="kri" d="${pot(potek(konc(p), tau(p)))}"/>`;
      s += `<g class="tisk">${Object.values(NALOGE).map(ena).join("")}${B(D, Y(12) - 6, "vir 20\u00a0V", "de k ob")}${B(D, Y(8) - 6, "film 80\u00a0MΩ", "de k ob")}${B(X(7.4), Y(2.4), "kabel 5\u00a0m", "k ob")}</g>`;
    }
    if (faza === "konec") {
      const [uk, ta] = [konc(par), tau(par)];
      s += `<path class="kon" d="M${L} ${r1(Y(uk))}H${D}M${r1(X(ta))} ${DNO}V${r1(Y(fn(ta)))}"/>`;
    }
    if (faza !== "napoved") s += `<path class="kri" d="${pot(fn, faza === "tece" ? t : KONEC)}"/>`;
    if (faza === "napoved" || oddano) {
      const { pu, pt } = ug;
      if (pu !== null && pt !== null) s += `<path class="nap navod" d="${pot(potek(pu, pt))}"/><path class="karo navod" d="M${r1(X(pt))} ${r1(Y(potek(pu, pt)(pt)) - 7)}l7 7l-7 7l-7 -7z"/>`;
      else if (pu !== null) s += `<path class="nap navod" d="M${L} ${r1(Y(pu))}H${D}"/>`;
      else if (pt !== null) s += `<path class="nap navod" d="M${r1(X(pt))} ${DNO}V${Y(UVRH)}"/>`;
    }
    if (faza === "tece") s += `<circle class="tck" cx="${r1(X(t))}" cy="${r1(Y(fn(t)))}" r="5"/>`;
    if (faza === "konec") s += `<circle class="tck" cx="${r1(X(tau(par)))}" cy="${r1(Y(fn(tau(par))))}" r="5"/>`;
    svgG.setAttribute("viewBox", `0 0 ${W} 200`);
    g("graf").innerHTML = s;
    let opis = "Graf napetosti v odvisnosti od časa. Izhodišče: končna napetost 6,0\u00a0V, 63\u00a0% po 3,0\u00a0ms.";
    if (faza === "tece") opis = "Graf napetosti v odvisnosti od časa se izrisuje.";
    if (faza === "konec") opis = `Končna napetost ${st(konc(par), 1)}\u00a0V, 63\u00a0% po ${st(tau(par), 1)}\u00a0ms. Izhodišče: 6,0\u00a0V in 3,0\u00a0ms.`;
    svgG.setAttribute("aria-label", opis);
    const vrsta = (ime, q) => `${ime}: ${st(konc(q), 1)}\u00a0V, 63\u00a0% po ${st(tau(q), 1)}\u00a0ms`;
    svgG.dataset.opisTisk = `Graf napetosti v odvisnosti od časa, končne napetosti in časi. ${vrsta("Izhodišče", PREJ)}. ${vrsta("Vir 20\u00a0V", NALOGE.vir)}. ${vrsta("Film 80\u00a0MΩ", NALOGE.film)}. ${vrsta("Kabel 5\u00a0m", NALOGE.kabel)}.`;
  };

  const slika = () => {
    const uk = konc(par);
    const ta = tau(par);
    m("kaj", KAJ[naloga]);
    m("pu", ug.pu === null ? "?" : `${st(ug.pu, 1)}\u00a0V`);
    m("pt", ug.pt === null ? "?" : `${st(ug.pt, 1)}\u00a0ms`);
    drs("pu").value = ug.pu ?? 0;
    drs("pt").value = ug.pt ?? 0;
    drs("pu").setAttribute("aria-valuetext", ug.pu === null ? "še ni izbrano" : `${st(ug.pu, 1)} volta`);
    drs("pt").setAttribute("aria-valuetext", ug.pt === null ? "še ni izbrano" : `${st(ug.pt, 1)} milisekunde`);
    m("cas", faza === "tece" ? `${st(t, 1)}\u00a0ms: ${st(potek(uk, ta)(t), 1)}\u00a0V` : "");
    m("leg", faza === "napoved" ? "tri spremembe, vsaka zase" : `zdajšnja nastavitev${faza === "konec" ? "; pika je pri 63\u00a0%" : ""}`);
    m("U", `${st(par.U, 0)}\u00a0V`);
    m("R", `${st(par.R, 0)}\u00a0MΩ`);
    m("l", `${st(par.l, 1)}\u00a0m`);
    for (const [k, e] of [["U", "voltov"], ["R", "megaohmov"], ["l", "metra"]]) {
      drs(k).value = par[k];
      drs(k).setAttribute("aria-valuetext", `${st(par[k], k === "l" ? 1 : 0)} ${e}`);
    }
    m("uk", `${st(uk, 1)}\u00a0V`);
    m("rth", `${st(rth(par), 1)}\u00a0MΩ`);
    m("tau", `${st(ta, 1)}\u00a0ms`);
    m("t5", uk > 5 + 1e-9 ? `${st(ta * log(uk / (uk - 5)), 1)}\u00a0ms` : "ne doseže");
    el.querySelector('[data-l="nap"]').hidden = faza !== "napoved" && !oddano;
    el.querySelector('[data-l="prosto"]').hidden = !prosto();
    el.querySelector(".meri").hidden = faza !== "konec";
    narisiVezje();
    narisiGraf();
  };

  const povej = () => {
    const uk = konc(par);
    const ta = tau(par);
    let s;
    if (faza === "napoved") {
      const { pu, pt } = ug;
      s = pu !== null && pt !== null ? `Tvoja napoved: ${st(pu, 1)}\u00a0V in ${st(pt, 1)}\u00a0ms.` : pu === null && pt === null ? "Nastavi oba drsnika." : pu === null ? "Nastavi še končno napetost." : "Nastavi še čas.";
    } else if (faza === "tece") s = anim ? "Kabel se polni …" : "Ustavljeno.";
    else if (oddano) {
      // Količina, ki se ne spremeni, drži samo natanko: »malo hitreje« pri večji napetosti je ravno napačna predstava.
      const blizu = (n, prav, prej) => abs(n - prav) <= (abs(prav - prej) < 0.01 ? 0.01 : 0.51);
      const dU = blizu(ug.pu, uk, konc(PREJ));
      const dT = blizu(ug.pt, ta, tau(PREJ));
      s = `Tvoja napoved: ${st(ug.pu, 1)}\u00a0V in ${st(ug.pt, 1)}\u00a0ms. ${dU && dT ? "Oboje drži." : dU ? "Napetost drži, čas ne." : dT ? "Čas drži, napetost ne." : "Ne drži."} Dobimo ${st(uk, 1)}\u00a0V in ${st(ta, 1)}\u00a0ms.`;
    } else s = `Končna napetost ${st(uk, 1)}\u00a0V, 63\u00a0% po ${st(ta, 1)}\u00a0ms.`;
    el.querySelector(".stanje").textContent = s;
    gumb("vklopi").disabled = ug.pu === null || ug.pt === null;
    gumb("pavza").textContent = anim ? "Ustavi" : faza === "tece" ? "Nadaljuj" : "Ponovi";
    for (const b of el.querySelectorAll("[data-p]")) b.setAttribute("aria-pressed", String(b.dataset.p === naloga && (faza === "napoved" || oddano)));
    el.querySelector(".opazi").classList.toggle("vidno", faza === "konec");
    const kaj = oddano ? naloga : "prosto";
    // O dolžini kabla govori šele, ko je učenec to nalogo že rešil.
    for (const o of el.querySelectorAll("[data-o]")) o.classList.toggle("vidno", o.dataset.o === kaj || (o.dataset.o === "model" && videne.has("kabel")));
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
    t = KONEC;
    faza = "konec";
    if (oddano) videne.add(naloga);
    vse();
  };
  const teci = () => {
    ustavi();
    if (mirno.matches) return koncaj();
    let prej = 0;
    const okvir = (ura) => {
      if (!el.isConnected) return ustavi();
      if (prej) t = min(KONEC, t + (KONEC * min(50, ura - prej)) / 1000 / SEKUND);
      prej = ura;
      if (t >= KONEC) return koncaj();
      slika();
      anim = requestAnimationFrame(okvir);
    };
    anim = requestAnimationFrame(okvir);
    vse();
  };
  const pokazi = () => el.querySelector(".delo").scrollIntoView({ block: "start", behavior: mirno.matches ? "auto" : "smooth" });
  const zacni = () => {
    faza = "tece";
    t = 0;
    el.removeAttribute("data-napoved");
    teci();
    pokazi();
  };
  const novaNapoved = (k) => {
    ustavi();
    naloga = k;
    par = { ...NALOGE[k] };
    faza = "napoved";
    t = 0;
    oddano = false;
    ug = { pu: null, pt: null };
    el.setAttribute("data-napoved", "");
    vse();
    el.querySelector(".glava").scrollIntoView({ block: "start", behavior: mirno.matches ? "auto" : "smooth" });
  };

  gumb("vklopi").addEventListener("click", () => {
    oddano = true;
    el.removeAttribute("data-napoved");
    gumb("pavza").focus({ preventScroll: true });
    zacni();
  });
  gumb("pavza").addEventListener("click", () => {
    if (anim) {
      ustavi();
      return povej();
    }
    if (faza === "konec") return zacni();
    teci();
    pokazi();
  });
  gumb("nova").addEventListener("click", () => {
    novaNapoved(naloga);
    drs("pu").focus({ preventScroll: true });
  });
  for (const b of el.querySelectorAll("[data-p]"))
    b.addEventListener("click", (e) => {
      novaNapoved(b.dataset.p);
      if (e.detail === 0) drs("pu").focus({ preventScroll: true }); // izbira s tipkovnico: naprej na drsnik
    });
  for (const k of ["pu", "pt"]) {
    drs(k).addEventListener("input", () => {
      ug[k] = +drs(k).value;
      vse();
    });
    // Na telefonu dno zaslona pokrivajo krogi lekcije: gumb za zagon dvignemo nadnje.
    drs(k).addEventListener("change", () => {
      if (gumb("vklopi").getBoundingClientRect().bottom > innerHeight - 80) pokazi();
    });
  }
  for (const k of ["U", "R", "l"])
    drs(k).addEventListener("input", () => {
      par[k] = +drs(k).value;
      oddano = false;
      vse();
    });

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
