// Interaktivna skica lekcije o Lagrangeovem formalizmu: kroglica na obroču, ki ga motor vrti okoli navpičnega premera.
// θ'' = sin θ (ω² cos θ − g/R) − c θ'; efektivna potencialna energija V/(mgR) = −cos θ − (p/2) sin² θ, p = ω²R/g.
const { PI, sin, cos, acos, atan2, abs, min, max, round, sqrt } = Math;
const G = 9.81;
const R = 0.1; // m
const DUSENJE = 5; // 1/s
const POCASI = 0.5; // sekund gibanja v eni sekundi prikaza
const ODMIK = (3 * PI) / 180; // začetni odmik od dna
const T_HITRO = 4; // s; tik ob meji se umirja zelo počasi, zato od tega časa naprej isto gibanje predvajamo hitreje
const HITREJE = 10;
const TMAX = 60; // s; varovalka
const ST = 180 / PI;

const omega = (n) => (2 * PI * n) / 60;
const razmerje = (n) => (omega(n) ** 2 * R) / G;
const umiritev = (n) => (razmerje(n) > 1 ? acos(1 / razmerje(n)) : 0);
const V = (th, p) => -cos(th) - 0.5 * p * sin(th) ** 2;

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;

export const SKICE = {};

SKICE.dolini = (root) => {
  const el = root.querySelector(".skica");
  const [svgO, svgG] = el.querySelectorAll(".oder svg");
  const g = (k) => el.querySelector(`[data-g="${k}"]`);
  const drs = (k) => el.querySelector(`[data-d="${k}"]`);
  const gumb = (k) => el.querySelector(`[data-a="${k}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const rocaj = el.querySelector(".rocaj");
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");
  const H = 270;
  const RO = 98; // polmer obroča v točkah
  const YS = 142;

  let napoved = true;
  let n = 140;
  let ugib = 30; // stopinje
  let nUgiba = n; // vrtljaji, za katere velja oddana napoved
  let ocena = ""; // stavek o napovedi, dokler učenec ne spremeni vrtljajev
  let th = umiritev(n);
  let hitrost = 0;
  let cas = 0;
  let anim = 0;
  let pavza = false;

  const naObrocu = (t, W) => [W / 2 + RO * sin(t), YS + RO * cos(t)];

  const obroc = () => {
    const W = svgO.clientWidth;
    const c = W / 2;
    const [x, y] = naObrocu(th, W);
    let a = `<path class="osv" d="M${c} 14V${H - 8}"/><path class="vrti" d="M${c - 17} 22a17 6 0 1 0 34 0m-5 5l5-6 5 6"/>`;
    a += T(c + 28, 21, `${n} na minuto`, "mu");
    a += `<circle class="obroc" cx="${c}" cy="${YS}" r="${RO}"/>`;
    a += `<circle class="sredisce" cx="${c}" cy="${YS}" r="2.5"/>`;
    a += `<g class="pred navod"><circle class="kroglica" cx="${c}" cy="${YS + RO}" r="9"/></g>`;
    a += `<g class="odg">`;
    const e = umiritev(n);
    for (const t of e ? [-e, e] : [0]) {
      const [a1, b1] = naObrocu(t, W);
      a += `<circle class="lega" cx="${r1(a1)}" cy="${r1(b1)}" r="12"/>`;
    }
    if (e) a += `<circle class="grba" cx="${c}" cy="${YS + RO}" r="6"/>`;
    a += `<path class="krak" d="M${c} ${YS}L${r1(x)} ${r1(y)}"/>`;
    if (abs(th) > 0.06) a += `<path class="krak" d="M${c} ${YS + 34}A34 34 0 0 ${th > 0 ? 0 : 1} ${r1(c + 34 * sin(th))} ${r1(YS + 34 * cos(th))}"/>`;
    // Kot je na nasprotni strani kraka, da ga ta ne prečrta.
    a += T(c + (th < 0 ? 12 : -12), YS + 26, `θ = ${st(abs(th) * ST, 0)}°`, `k ob${th < 0 ? "" : " de"}`);
    a += `<circle class="kroglica" cx="${r1(x)}" cy="${r1(y)}" r="9"/></g>`;
    if (anim && cas > T_HITRO) a += T(6, H - 7, `${HITREJE}-krat hitreje`, "mu");
    svgO.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svgO.setAttribute("aria-label", napoved ? `Obroč z navpično osjo, kroglica je na dnu. Napoved je pri ${ugib} stopinjah.` : `Obroč z navpično osjo, kroglica se umiri pri ${st(e * ST, 1)} stopinjah.`);
    g("obroc").innerHTML = a;
    const [ux, uy] = naObrocu(ugib / ST, W);
    rocaj.setAttribute("transform", `translate(${r1(ux)} ${r1(uy)})`);
    rocaj.style.display = napoved || n === nUgiba ? "" : "none";
  };

  const graf = () => {
    const W = svgG.clientWidth;
    const H = W > 0.7 * el.clientWidth ? 215 : 270; // pod obročem je graf nižji, da sta na telefonu vidna oba
    const L = 38;
    const D = 14;
    const p = razmerje(n);
    const X = (d) => L + ((d + 120) / 240) * (W - L - D);
    const Y = (v) => 14 + ((0.4 - v) / 2.5) * (H - 14 - 44);
    let a = "";
    for (const v of [0, -0.5, -1, -1.5]) a += `<path class="mr" d="M${L} ${r1(Y(v))}H${W - D}"/>` + T(L - 6, Y(v) + 4.5, st(v, v % 1 ? 1 : 0), "de mu");
    const dno = Y(-2.1);
    a += `<path class="os" d="M${L} ${r1(dno)}H${W - D}"/>`;
    for (const d of [-90, 0, 90]) a += `<path class="mr" d="M${r1(X(d))} 14V${r1(dno)}"/>` + T(X(d), dno + 17, `${st(d, 0)}°`, "sr");
    a += T(W - D, H - 5, "kot θ", "de mu");
    a += `<g class="pred navod">${T((L + W - D) / 2, Y(-0.7), "Krivulja se pokaže po napovedi.", "sr mu ob")}</g><g class="odg">`;
    let d = "";
    for (let i = -120; i <= 120; i += 2) d += `${d ? "L" : "M"}${r1(X(i))} ${Y(V(i / ST, p)).toFixed(1)}`;
    a += `<path class="krivulja" d="${d}"/>`;
    const e = umiritev(n) * ST;
    const ye = Y(V(e / ST, p));
    const yk = ye + (H < 270 ? 25 : 28);
    for (const t of e ? [-e, e] : [0]) a += `<circle class="lega" cx="${r1(X(t))}" cy="${r1(ye)}" r="11"/>`;
    if (e > 14) a += `<circle class="grba" cx="${r1(X(0))}" cy="${r1(Y(-1))}" r="5.5"/>`;
    // Blizu meje sta dolini tako skupaj, da dobita en sam napis.
    if (e > 22) for (const t of [-e, e]) a += T(X(t), yk, `${st(t, 0)}°`, "k sr ob");
    else a += T(X(0), yk, e ? `±${st(e, 0)}°` : "0°", "k sr ob");
    a += `<circle class="kroglica" cx="${r1(X(th * ST))}" cy="${r1(Y(V(th, p)))}" r="8"/></g>`;
    svgG.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svgG.setAttribute("height", H);
    svgG.setAttribute("aria-label", napoved ? "Osi za efektivno potencialno energijo. Krivulja se pokaže po napovedi." : e ? `Krivulja ima grbino pri 0 in dolini pri ${st(-e, 1)} in ${st(e, 1)} stopinjah.` : "Krivulja ima eno dolino pri 0 stopinjah.");
    g("graf").innerHTML = a;
  };

  const slika = () => {
    const e = umiritev(n) * ST;
    m("n", n);
    m("ug", `${ugib}°`);
    m("w", `${st(omega(n), 2)} s⁻¹`);
    m("p", st(razmerje(n), 2));
    m("dol", e ? "dve" : "ena");
    m("kot", e ? `±${st(e, 1)}°` : "0°");
    drs("n").setAttribute("aria-valuetext", `${n} vrtljajev na minuto`);
    drs("ug").setAttribute("aria-valuetext", `${ugib} stopinj`);
    if (!svgO.clientWidth) return;
    obroc();
    graf();
  };

  // Živo območje se spremeni šele, ko se kroglica umiri, da ga bralnik zaslona ne bere sproti.
  const povej = () => {
    const e = umiritev(n) * ST;
    let s;
    if (napoved) s = `Obroč se bo vrtel s hitrostjo ${n} vrtljajev na minuto. Kje se kroglica umiri?`;
    else if (anim || pavza) s = pavza ? "Ustavljeno." : "Kroglica se umirja …";
    else s = ocena + (e ? `Dno je grbina, zato je kroglica v dolini pri ${st(th < 0 ? -e : e, 1)}°.` : "Dolina je ena sama, na dnu obroča. Kroglica se je vrnila vanjo.");
    el.querySelector(".stanje").textContent = s;
    gumb("pavza").disabled = !anim && !pavza;
    gumb("pavza").textContent = pavza ? "Nadaljuj" : "Ustavi";
  };

  const ustavi = () => {
    cancelAnimationFrame(anim);
    anim = 0;
  };
  const cilj = () => (th < 0 ? -1 : 1) * umiritev(n);
  const koncaj = () => {
    ustavi();
    pavza = false;
    th = cilj();
    hitrost = 0;
    slika();
    povej();
  };
  const korak = (dt) => {
    const w2 = omega(n) ** 2;
    const k = 20;
    for (let i = 0; i < k; i++) {
      hitrost += (dt / k) * (sin(th) * (w2 * cos(th) - G / R) - DUSENJE * hitrost);
      th += (dt / k) * hitrost;
    }
    cas += dt;
  };
  const teci = () => {
    ustavi();
    pavza = false;
    if (mirno.matches) return koncaj();
    let prej = 0;
    const okvir = (t) => {
      if (!el.isConnected) return ustavi();
      const dt = prej ? min(0.04, (t - prej) / 1000) * POCASI : 0;
      for (let i = cas > T_HITRO ? HITREJE : 1; i > 0; i--) korak(dt);
      prej = t;
      if (cas > TMAX || (abs(th - cilj()) < 0.004 && abs(hitrost) < 0.03)) return koncaj();
      slika();
      anim = requestAnimationFrame(okvir);
    };
    anim = requestAnimationFrame(okvir);
    povej();
  };
  /** Kroglico spustimo, kjer je; na dnu ali grbini dobi majhen odmik, sicer se tam ne bi premaknila. */
  const spusti = (stran = th < 0 ? -1 : 1) => {
    if (abs(th) < ODMIK) th = stran * ODMIK;
    cas = 0;
    teci();
  };

  const nastaviN = (v) => {
    if (v === n) return;
    n = v;
    drs("n").value = v;
    ocena = "";
    if (napoved) {
      th = umiritev(n);
      slika();
      povej();
    } else {
      slika();
      spusti();
    }
  };
  const nastaviUgib = (v) => {
    ugib = min(120, max(0, round(v)));
    drs("ug").value = ugib;
    slika();
  };

  drs("n").addEventListener("input", () => nastaviN(+drs("n").value));
  drs("ug").addEventListener("input", () => nastaviUgib(+drs("ug").value));
  for (const b of el.querySelectorAll("[data-n]")) b.addEventListener("click", () => nastaviN(+b.dataset.n));
  // Gumb za zagon je na telefonu precej pod sliko, zato jo ob zagonu pripeljemo v pogled skupaj z gumbi pod njo.
  const pokazi = () => el.querySelector(".oder").scrollIntoView({ block: "nearest", behavior: mirno.matches ? "auto" : "smooth" });
  gumb("zavrti").addEventListener("click", () => {
    napoved = false;
    el.removeAttribute("data-napoved");
    ocena = `Tvoja napoved: ${ugib}°. `;
    nUgiba = n;
    th = hitrost = 0;
    spusti(1);
    pokazi();
    (mirno.matches ? gumb("nova") : gumb("pavza")).focus({ preventScroll: true });
  });
  gumb("pavza").addEventListener("click", () => {
    if (pavza) return teci();
    ustavi();
    pavza = true;
    povej();
  });
  gumb("druga").addEventListener("click", () => {
    ocena = "";
    th = th < 0 ? ODMIK : -ODMIK;
    hitrost = 0;
    spusti();
  });
  gumb("nova").addEventListener("click", () => {
    ustavi();
    pavza = false;
    napoved = true;
    el.setAttribute("data-napoved", "");
    th = umiritev(n);
    hitrost = 0;
    slika();
    povej();
    drs("ug").focus({ preventScroll: true });
  });

  // Črtkani krog sledi prstu po obroču; drugod po sliki poteg pomika stran.
  let vlece = null; // kot med prstom in krogom ob prijemu, da krog ne skoči
  const PRIJEM = 26;
  const polozaj = (e) => {
    const r = svgO.getBoundingClientRect();
    const x = e.clientX - r.left - r.width / 2;
    const y = e.clientY - r.top - YS;
    const kot = atan2(x, y) * ST;
    const blizu = sqrt((x - RO * sin(ugib / ST)) ** 2 + (y - RO * cos(ugib / ST)) ** 2) <= PRIJEM;
    return { kot, blizu: napoved && blizu };
  };
  svgO.addEventListener("touchstart", (e) => polozaj(e.touches[0]).blizu && e.preventDefault(), { passive: false });
  svgO.addEventListener("pointerdown", (e) => {
    const q = polozaj(e);
    if (!q.blizu) return;
    vlece = q.kot - ugib;
    svgO.setPointerCapture(e.pointerId);
  });
  svgO.addEventListener("pointermove", (e) => {
    if (vlece === null) return;
    let k = polozaj(e).kot - vlece;
    if (k < -120) k += 360; // čez vrh obroča
    nastaviUgib(k);
  });
  for (const k of ["pointerup", "pointercancel"]) svgO.addEventListener(k, () => (vlece = null));

  slika();
  povej();
  let sir = 0;
  new ResizeObserver(() => {
    const w = svgO.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
