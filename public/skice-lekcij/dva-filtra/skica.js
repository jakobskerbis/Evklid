// Interaktivna skica lekcije Izmenični tok: dva filtra RC zapored pri ωRC = 1. Druga stopnja ima upor kR in kondenzator C/k,
// zato je njena mejna frekvenca ista. Amplitudi v ustaljenem stanju: med filtroma √2·k/(2k + 1), na izhodu k/(2k + 1);
// z idealnim ojačevalnikom vmes 1/√2 in 1/2. Potek, tudi prehodni pojav ob priključitvi, dá diferencialna enačba vezja.
const { min, max, cos, abs, PI, SQRT2 } = Math;
const PERIOD = 8;
const PRIKLOP = 2; // po toliko periodah priključimo drugi filter (kondenzator je prazen)
const NA = 60; // korakov na periodo
const SEKUND = 8;
const KJI = [1, 2, 3, 5, 7, 10, 20, 30, 50, 70, 100];

const st = (v, d = 2) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d, useGrouping: false }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const B = (x, y, s, c = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${c}">${s}</text>`;
const sirina = (svg) => max(280, svg.clientWidth || 328);

const sred = (k) => (k ? (SQRT2 * k) / (2 * k + 1) : 1 / SQRT2);
const izhod = (k) => (k ? k / (2 * k + 1) : 1 / 2);

/** Napetosti [med filtroma, na izhodu] po korakih; k = 0 pomeni ojačevalnik. Metoda Runge-Kutta 4. reda. */
const POTEKI = new Map();
const potek = (k) => {
  if (POTEKI.has(k)) return POTEKI.get(k);
  const h = (2 * PI) / NA;
  const breme = k ? 1 / k : 0;
  const od = (f, a, b, s) => [cos(f) - a - (s ? breme * (a - b) : 0), s ? a - b : 0];
  let a = 0.5; // prvi filter je že ustaljen
  let b = 0;
  const v = [[a, b]];
  for (let i = 0; i < PERIOD * NA; i++) {
    const f = i * h;
    const s = i >= PRIKLOP * NA;
    const p = od(f, a, b, s);
    const q = od(f + h / 2, a + (h / 2) * p[0], b + (h / 2) * p[1], s);
    const r = od(f + h / 2, a + (h / 2) * q[0], b + (h / 2) * q[1], s);
    const z = od(f + h, a + h * r[0], b + h * r[1], s);
    a += (h / 6) * (p[0] + 2 * q[0] + 2 * r[0] + z[0]);
    b += (h / 6) * (p[1] + 2 * q[1] + 2 * r[1] + z[1]);
    v.push([a, b]);
  }
  POTEKI.set(k, v);
  return v;
};

const VPR = {
  enaka: "filtra sta enaka, po priključitvi je na izhodu 0,33. Kolikšen del vhodne amplitude je tedaj med njima?",
  velika: "kolikokrat večjo impedanco naj ima druga stopnja, da bo izhod zaokroženo 0,50?",
  ojac: "kolikšen del bo na izhodu, če je med enakima filtroma ojačevalnik z ojačenjem 1?",
};

export const SKICE = {};

SKICE.filtra = (root) => {
  const el = root.querySelector(".skica");
  const svgV = el.querySelector('[data-s="vezje"]');
  const svgG = el.querySelector('[data-s="graf"]');
  const g = (x) => el.querySelector(`[data-g="${x}"]`);
  const gumb = (x) => el.querySelector(`[data-a="${x}"]`);
  const drs = (x) => el.querySelector(`[data-d="${x}"]`);
  const oznaka = (x) => el.querySelector(`[data-l="${x}"]`);
  const m = (x, v) => (el.querySelector(`[data-m="${x}"]`).textContent = v);
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");

  let naloga = "enaka";
  let faza = "napoved"; // napoved, tece, konec
  let t = 0; // periode
  let ik = 0;
  let ugib = null; // napovedani delež (enaka, ojac) ali k (velika)
  let premaknjen = false; // drsnik k po poskusu
  let anim = 0;

  const k = () => (naloga === "velika" ? KJI[ik] : naloga === "ojac" ? 0 : 1);
  const kraj = (n) => (n > 1 ? `${n}-krat večja` : "enaka");
  const med = () => naloga === "enaka"; // tu napoveduje napetost med filtroma, drugje izhod
  const doseze = () => izhod(k()) >= 0.495;

  const narisiVezje = () => {
    const W = sirina(svgV);
    const Z = 42;
    const S = 94;
    const xR = [W * 0.21, W * 0.71];
    const xA = W * 0.37;
    const xI = W * 0.87;
    const y = 68;
    const s1 = W * 0.42;
    const s2 = W * 0.49;
    const oj = naloga === "ojac";
    const sklenjeno = faza === "konec" || (faza === "tece" && t >= PRIKLOP);
    const kond = (x) => `<path class="zica" d="M${r1(x)} ${Z}V${y - 4}M${r1(x)} ${y + 4}V${S}"/><path class="pl" d="M${r1(x - 10)} ${y - 4}h20M${r1(x - 10)} ${y + 4}h20"/>`;
    const stik = (z) => `<path class="zica" d="M${r1(s1)} ${Z}L${z ? `${r1(s2)} ${Z}` : `${r1(s2 - 3)} ${Z - 12}`}"/>`;
    let s = `<path class="zica" d="M10 ${Z}H${r1(xR[0] - 20)}M${r1(xR[0] + 20)} ${Z}H${r1(s1)}M${r1(s2)} ${Z}H${r1(xR[1] - 20)}M${r1(xR[1] + 20)} ${Z}H${W - 10}M10 ${S}H${W - 10}"/>${kond(xA)}${kond(xI)}`;
    s += sklenjeno ? stik(true) : `<g class="navod">${stik(false)}</g><g class="tisk">${stik(true)}</g>`;
    for (const x of xR) s += `<rect class="el" x="${r1(x - 20)}" y="${Z - 7}" width="40" height="14"/>`;
    for (const x of [10, W - 10]) s += `<circle class="el" cx="${x}" cy="${Z}" r="3.5"/><circle class="el" cx="${x}" cy="${S}" r="3.5"/>`;
    if (oj) s += `<path class="el" d="M${r1(W * 0.525)} ${Z - 13}l24 13l-24 13z"/>` + B(W * 0.525 + 8, Z + 4.5, "1", "sr k");
    const n = k();
    const skrij = naloga === "velika" && faza === "napoved" && ugib === null;
    s += B(xR[0], 26, "R", "sr") + B(xA + 14, y + 5, "C") + B(xR[1], 26, skrij ? "? · R" : n > 1 ? `${n} R` : "R", `sr ${n > 1 ? "k" : ""}`) + B(xI - 14, y + 5, skrij ? "C / ?" : n > 1 ? `C/${n}` : "C", `de ${n > 1 ? "k" : ""}`);
    s += B(6, 16, "vhod 1", "mu");
    const stev = (a, b) => (a ? B(xA, 16, a, "sr st") : "") + (b ? B(xI, 16, b, "sr it") : "");
    s += faza === "tece" ? stev(t < PRIKLOP ? st(sred(0)) : "", "") : `<g class="odg">${stev(st(sred(n)), st(izhod(n)))}</g>`;
    if (faza === "napoved") s += `<g class="navod">${med() ? stev("?", st(izhod(1))) : stev("", "?")}</g>`;
    svgV.setAttribute("viewBox", `0 0 ${W} 104`);
    const opisKonca = ` Amplituda med filtroma je ${st(sred(n))}, na izhodu ${st(izhod(n))} vhodne.`;
    let opis = `Vezje: prvi filter z uporom R in kondenzatorjem C, stikalo, ${oj ? "ojačevalnik z ojačenjem 1, " : ""}drugi filter${n > 1 && !skrij ? ` z uporom ${n} R in kondenzatorjem C/${n}` : ""}.`;
    svgV.dataset.opisTisk = opis + opisKonca; // skice-tisk.cjs ga v tisku zapiše namesto aria-label
    if (faza === "konec") opis += opisKonca;
    svgV.setAttribute("aria-label", opis);
    g("vezje").innerHTML = s;
  };

  const narisiGraf = () => {
    const W = sirina(svgG);
    const L = 40;
    const D = W - 14;
    const X = (p) => L + ((D - L) * p) / PERIOD;
    const Y = (u) => 82 - 72 * u;
    const v = potek(k());
    const crta = (fn, od, do_) => {
      let d = "";
      for (let i = od * NA; i <= do_ * NA; i++) d += `${d ? "L" : "M"}${r1(X(i / NA))} ${r1(Y(fn(i)))}`;
      return d;
    };
    let s = "";
    for (const u of [-1, -0.5, 0, 0.5, 1]) s += `<path class="mr" d="M${L} ${Y(u)}H${D}"/>` + B(L - 6, Y(u) + 4.5, st(u, 1), "de mu");
    for (let p = 0; p <= PERIOD; p += 2) s += B(X(p), 172, p, "sr mu");
    s += B((L + D) / 2, 189, "čas (periode)", "sr mu") + `<path class="os" d="M${L} ${Y(0)}H${D}"/><path class="skl" d="M${r1(X(PRIKLOP))} ${Y(1)}V${Y(-1)}"/>`;
    const do_ = faza === "tece" ? t : PERIOD;
    s += `<path class="vh" d="${crta((i) => cos((2 * PI * i) / NA), 0, do_)}"/>`;
    const nap = naloga === "velika" ? 0.5 : ugib;
    if (nap !== null) s += `<path class="${naloga === "velika" ? "cilj" : "nap"} navod" d="M${r1(X(PRIKLOP))} ${r1(Y(nap))}H${D}M${r1(X(PRIKLOP))} ${r1(Y(-nap))}H${D}"/>`;
    s += `<g class="odg"><path class="sre" d="${crta((i) => v[i][0], 0, do_)}"/>${do_ > PRIKLOP ? `<path class="izh" d="${crta((i) => v[i][1], PRIKLOP, do_)}"/>` : ""}</g>`;
    svgG.setAttribute("viewBox", `0 0 ${W} 196`);
    let opis = "Graf napetosti v odvisnosti od časa, osem period. Vhod niha z amplitudo 1.";
    const opisKonca = ` Med filtroma je amplituda najprej 0,71, po priključitvi drugega filtra ${st(sred(k()))}; na izhodu je na koncu ${st(izhod(k()))}.`;
    svgG.dataset.opisTisk = opis + opisKonca;
    if (faza === "tece") opis = "Graf napetosti se izrisuje.";
    if (faza === "konec") opis += opisKonca;
    svgG.setAttribute("aria-label", opis);
    g("graf").innerHTML = s;
  };

  const slika = () => {
    const velika = naloga === "velika";
    m("vpr", VPR[naloga]);
    m("kje", med() ? "Med filtroma" : "Izhod");
    m("ug", ugib === null ? "?" : st(ugib));
    m("k", velika && faza === "napoved" && ugib === null ? "?" : kraj(KJI[ik]));
    m("leg", velika ? "črtkano: cilj 0,50" : "oranžno: napoved");
    if (!velika) {
      drs("ug").value = ugib ?? 0;
      drs("ug").setAttribute("aria-valuetext", ugib === null ? "še ni izbrano" : `${st(ugib)} vhodne amplitude`);
    }
    drs("k").value = ik;
    drs("k").setAttribute("aria-valuetext", velika && ugib === null ? "še ni izbrano" : kraj(KJI[ik]));
    oznaka("ug").hidden = velika;
    oznaka("k").hidden = !velika || faza === "tece";
    narisiVezje();
    narisiGraf();
  };

  const povej = () => {
    const o = izhod(k());
    let s;
    if (faza === "napoved") {
      if (ugib === null) s = "Napoved nastavi z drsnikom.";
      else s = naloga === "velika" ? `Tvoja napoved: ${kraj(ugib)}.` : `Tvoja napoved: ${st(ugib)}.`;
    } else if (faza === "tece") s = !anim ? "Ustavljeno." : t < PRIKLOP ? "Dela samo prvi filter …" : "Drugi filter je priključen …";
    else if (naloga === "velika") {
      s = `${premaknjen ? `Impedanca ${kraj(KJI[ik])}` : `Tvoja napoved: ${kraj(KJI[ik])}`}. Na izhodu je ${st(o)}. ${doseze() ? "Cilj je dosežen." : "Ni še dovolj, premakni drsnik."}`;
    } else {
      const prav = med() ? sred(1) : o;
      const nicNovega = med() && abs(ugib - sred(0)) <= 0.021;
      s = `Tvoja napoved: ${st(ugib)}. ${abs(ugib - prav) <= 0.021 ? "Drži." : nicNovega ? "Toliko je bilo, dokler je delal samo prvi filter." : "Ne drži."} ${med() ? "Med filtroma" : "Na izhodu"} je ${st(prav)}.`;
    }
    const st_ = el.querySelector(".stanje");
    if (st_.textContent !== s) st_.textContent = s;
    gumb("vklopi").disabled = ugib === null;
    gumb("pavza").textContent = anim ? "Ustavi" : faza === "tece" ? "Nadaljuj" : "Ponovi";
    for (const b of el.querySelectorAll("[data-p]")) b.setAttribute("aria-pressed", String(b.dataset.p === naloga));
    // Dokler učenec še išče dovolj veliko impedanco, »Opazi« ostane skrit.
    el.querySelector(".opazi").classList.toggle("vidno", faza === "konec" && (naloga !== "velika" || doseze()));
    for (const x of el.querySelectorAll("[data-o]")) x.classList.toggle("vidno", x.dataset.o === naloga);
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
    t = PERIOD;
    faza = "konec";
    vse();
  };
  const teci = () => {
    ustavi();
    if (mirno.matches) return koncaj();
    let prej = 0;
    const okvir = (ura) => {
      if (!el.isConnected) return ustavi();
      if (prej) t = min(PERIOD, t + (PERIOD * min(50, ura - prej)) / 1000 / SEKUND);
      prej = ura;
      if (t >= PERIOD) return koncaj();
      anim = requestAnimationFrame(okvir);
      vse();
    };
    anim = requestAnimationFrame(okvir);
    vse();
  };
  const pokazi = () => el.querySelector(".oder").scrollIntoView({ block: "start", behavior: mirno.matches ? "auto" : "smooth" });
  const zacni = () => {
    faza = "tece";
    t = 0;
    el.removeAttribute("data-napoved");
    teci();
    pokazi();
  };
  const novaNapoved = (n) => {
    ustavi();
    naloga = n;
    faza = "napoved";
    t = 0;
    ik = 0;
    ugib = null;
    premaknjen = false;
    el.setAttribute("data-napoved", "");
    vse();
    el.querySelector(".glava").scrollIntoView({ block: "start", behavior: mirno.matches ? "auto" : "smooth" });
  };

  gumb("vklopi").addEventListener("click", () => {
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
    drs(naloga === "velika" ? "k" : "ug").focus({ preventScroll: true });
  });
  for (const b of el.querySelectorAll("[data-p]"))
    b.addEventListener("click", (e) => {
      novaNapoved(b.dataset.p);
      if (e.detail === 0) drs(naloga === "velika" ? "k" : "ug").focus({ preventScroll: true }); // izbira s tipkovnico: naprej na drsnik
    });
  drs("ug").addEventListener("input", () => {
    ugib = +drs("ug").value;
    vse();
  });
  drs("k").addEventListener("input", () => {
    ik = +drs("k").value;
    if (faza === "napoved") ugib = KJI[ik];
    else premaknjen = true;
    vse();
  });
  // Na telefonu dno zaslona pokrivajo krogi lekcije: gumb za zagon dvignemo nadnje.
  for (const d of ["ug", "k"])
    drs(d).addEventListener("change", () => {
      if (faza === "napoved" && gumb("vklopi").getBoundingClientRect().bottom > innerHeight - 80) pokazi();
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
