// Interaktivna skica lekcije Fononi: nihanja kot pike v prerezu Debyeve krogle; barva je prispevek nihanja k toplotni
// kapaciteti c(x) = x²eˣ/(eˣ − 1)², x = ħω/(k_B T) = (k/k_D)/(T/Θ). Einsteinov model ima vsa nihanja na lupini θ_E/Θ.
const { min, max, sqrt, exp, log10, PI, sin, cos } = Math;

const r1 = (v) => +v.toFixed(1);
const tri = (v) => v.toLocaleString("sl-SI", { minimumSignificantDigits: 3, maximumSignificantDigits: 3, useGrouping: false });
const dve = (v) => v.toLocaleString("sl-SI", { maximumFractionDigits: v < 0.2 ? 3 : 2 });
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const sirina = (svg) => max(280, svg.clientWidth || 328);

export const SKICE = {};

/** Faze napoved → tece → konec, animacija s premorom, fokus in pogled na sliko. */
function ogrodje(root, { trajanje, naKoncu, slika, povej }) {
  const el = root.querySelector(".skica");
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");
  let anim = 0;
  const o = {
    el,
    u: 0,
    faza: "napoved",
    g: (k) => el.querySelector(`[data-g="${k}"]`),
    gumb: (k) => el.querySelector(`[data-a="${k}"]`),
    drs: (k) => el.querySelector(`[data-d="${k}"]`),
    m: (k, v) => (el.querySelector(`[data-m="${k}"]`).innerHTML = v),
    tece: () => anim !== 0,
    vse() {
      slika();
      povej();
      o.gumb("pavza").textContent = anim ? "Ustavi" : o.faza === "tece" ? "Nadaljuj" : "Ponovi";
      // Izid v ploščicah počaka na konec animacije.
      el.querySelector(".meri").classList.toggle("caka", o.faza === "tece");
      for (const x of el.querySelectorAll(".opazi")) x.classList.toggle("vidno", o.faza === "konec");
    },
    ustavi() {
      cancelAnimationFrame(anim);
      anim = 0;
    },
    pokazi: () => el.querySelector(".oder").scrollIntoView({ block: "start", behavior: mirno.matches ? "auto" : "smooth" }),
    /** Na telefonu dno zaslona pokrivajo krogi lekcije: gumb za zagon dvignemo nadnje. */
    dvigni() {
      const b = o.gumb("vklopi").getBoundingClientRect();
      if (b.bottom > innerHeight - 80) o.pokazi();
    },
    napoved() {
      o.ustavi();
      o.faza = "napoved";
      o.u = 0;
      el.setAttribute("data-napoved", "");
      o.vse();
    },
  };
  const koncaj = () => {
    o.ustavi();
    o.u = trajanje;
    o.faza = "konec";
    naKoncu?.();
    o.vse();
  };
  const teci = () => {
    o.ustavi();
    if (mirno.matches) return koncaj();
    let prej = 0;
    const okvir = (ura) => {
      if (!el.isConnected) return o.ustavi();
      if (prej) o.u = min(trajanje, o.u + min(50, ura - prej) / 1000);
      prej = ura;
      if (o.u >= trajanje) return koncaj();
      slika();
      anim = requestAnimationFrame(okvir);
    };
    anim = requestAnimationFrame(okvir);
    o.vse();
  };
  o.pozeni = () => {
    o.faza = "tece";
    o.u = 0;
    el.removeAttribute("data-napoved");
    o.gumb("pavza").focus({ preventScroll: true });
    teci();
    o.pokazi();
  };
  o.gumb("vklopi").addEventListener("click", o.pozeni);
  o.gumb("pavza").addEventListener("click", () => {
    if (o.tece()) {
      o.ustavi();
      return o.vse();
    }
    if (o.faza === "konec") return o.pozeni();
    teci();
    o.pokazi();
  });
  o.zacni = (svg) => {
    o.vse();
    let sir = 0;
    new ResizeObserver(() => {
      const s = svg.clientWidth;
      if (s && s !== sir) {
        sir = s;
        slika();
      }
    }).observe(el.querySelector(".oder"));
  };
  return o;
}

const LUPINA = 1309 / 1861; // θ_E/Θ za diamant iz Primera 2
/** Prispevek enega nihanja v enotah k_B. */
const prispevek = (x) => (x < 1e-4 ? 1 : x > 700 ? 0 : (x * x * exp(-x)) / (1 - exp(-x)) ** 2);
/** C/3R v Debyevem modelu: 3t³ ∫ x² c(x) dx od 0 do 1/t, Simpsonovo pravilo. */
const debye = (t) => {
  const b = min(1 / t, 60);
  const n = 400;
  let s = 0;
  for (let i = 0; i <= n; i++) {
    const x = (b * i) / n;
    s += (i % n ? (i % 2 ? 4 : 2) : 1) * x * x * prispevek(x);
  }
  return (t ** 3 * s * b) / n;
};
const einstein = (t) => prispevek(LUPINA / t);
const KAPACITETA = { debye, einstein };
const NALOGE = {
  nizka: { model: "debye", od: 0.1 },
  okrog: { model: "debye", od: 1 },
  lupina: { model: "einstein", od: 0.1 },
};
const SEKUND = 6;
const naDrsniku = (i) => 0.05 * 30 ** (i / 60); // T/Θ od 0,05 do 1,5
/** Razred razmerja, ki ustreza odgovorom na gumbih. */
const razred = (r) => (r < 1.4 ? "1" : r < 2.9 ? "2" : r < 5.7 ? "4" : r < 20 ? "8" : "50");

SKICE.krogla = (root) => {
  let naloga = "nizka";
  let model = "debye";
  let od = NALOGE.nizka.od;
  let drsnik = 20;
  let ugib = "";
  let oddano = "";
  const videne = new Set();
  const prosto = () => videne.size === 3;
  const samostojno = () => o.faza === "konec" && !oddano; // po vseh nalogah: temperaturo določa drsnik
  const zdaj = () => (samostojno() ? od : od * 0.5 ** (o.u / SEKUND));

  /** Pike po obročih enake oddaljenosti od središča: [k/k_D, [[x, y] …]]. */
  const obroci = (() => {
    const N = 11.5;
    const m = new Map();
    for (let i = -12; i <= 12; i++)
      for (let j = -12; j <= 12; j++) {
        const q = i * i + j * j;
        if (q > N * N) continue;
        if (!m.has(q)) m.set(q, []);
        m.get(q).push([i / 12, j / 12]);
      }
    const lupina = Array.from({ length: 48 }, (_, i) => [LUPINA * cos((2 * PI * i) / 48), LUPINA * sin((2 * PI * i) / 48)]);
    return { debye: [...m].map(([q, t]) => [sqrt(q) / 12, t]), einstein: [[LUPINA, lupina]] };
  })();

  const krogla = (W, t) => {
    const R = min(W * 0.3, 140);
    const [cx, cy] = [W / 2, R + 26];
    const pot = (p) => p.map(([x, y]) => `M${r1(cx + x * R)} ${r1(cy + y * R)}h.01`).join("");
    const pike = obroci[model];
    const deb = (R / 12) * 0.62;
    let s = `<g stroke-width="${r1(deb)}"><path class="pik" d="${pot(pike.flatMap((q) => q[1]))}"/>`;
    for (const [k, p] of pike) {
      const c = prispevek(k / t);
      if (c > 0.004) s += `<path class="vzb" opacity="${c.toFixed(3)}" d="${pot(p)}"/>`;
    }
    s += `</g><circle class="deb${model === "debye" ? "" : " mimo"}" cx="${r1(cx)}" cy="${r1(cy)}" r="${r1(R)}"/>`;
    s += `<circle class="kt" cx="${r1(cx)}" cy="${r1(cy)}" r="${r1(t * R)}"/>`;
    s += `<rect class="pod" x="0" y="0" width="${W}" height="20"/>`;
    return { s: s + T(W / 2, 15, `T = ${dve(t)} Θ`, "sr k"), H: r1(2 * R + 38) };
  };

  const slika = () => {
    const svg = o.el.querySelector('[data-s="krogla"]');
    const W = sirina(svg);
    const t = zdaj();
    const a = krogla(W, t);
    svg.setAttribute("viewBox", `0 0 ${W} ${a.H}`);
    svg.setAttribute("height", a.H);
    o.g("krogla").innerHTML = o.faza === "napoved" ? `<g class="pred navod">${a.s}</g><g class="odg">${krogla(W, od / 2).s}</g>` : a.s;
    const kaj = model === "debye" ? "Prerez Debyeve krogle z nihanji." : "Prerez lupine, na kateri so vsa nihanja Einsteinovega modela.";
    const opis = (q) => `${kaj} Temperatura je ${dve(q)} Debyeve. Nihanje na robu Debyeve krogle prispeva ${tri(prispevek(1 / q))} k_B.`;
    const opisE = (q) => `${kaj} Temperatura je ${dve(q)} Debyeve. Vsako nihanje prispeva ${tri(prispevek(LUPINA / q))} k_B.`;
    const op = model === "debye" ? opis : opisE;
    svg.setAttribute("aria-label", o.faza === "konec" ? op(t) : o.faza === "tece" ? `${kaj} Temperatura pada.` : `${kaj} Začetna temperatura je ${dve(od)} Debyeve.`);
    svg.dataset.opisTisk = op(od / 2);

    const sv = o.el.querySelector('[data-s="graf"]');
    const Wg = sirina(sv);
    const [L, D, G, DNO] = [56, Wg - 12, 22, 142];
    const X = (v) => L + ((D - L) * log10(v / 0.04)) / log10(1.6 / 0.04);
    const Y = (v) => G - ((DNO - G) * log10(v)) / 4;
    let s = "";
    for (const y of [1, 0.1, 0.01, 0.001, 0.0001]) s += `<path class="mr" d="M${L} ${r1(Y(y))}H${D}"/>` + T(L - 6, Y(y) + 4.5, y.toLocaleString("sl-SI", { maximumFractionDigits: 4 }), "de mu");
    for (const x of [0.05, 0.1, 0.2, 0.5, 1]) s += `<path class="mr" d="M${r1(X(x))} ${G}V${DNO}"/>` + T(X(x), DNO + 17, x.toLocaleString("sl-SI"), "sr mu");
    s += T(4, 13, "C/3R", "mu") + T(D, DNO + 34, "T/Θ", "de mu");
    const krivulja = (m, x0, x1) => {
      const n = 50;
      const p = Array.from({ length: n + 1 }, (_, i) => x0 * (x1 / x0) ** (i / n)).filter((x) => KAPACITETA[m](x) >= 0.0001);
      return `<path class="${m === "debye" ? "kri" : "kre"}" d="${p.map((x, i) => `${i ? "L" : "M"}${r1(X(x))} ${r1(Y(KAPACITETA[m](x)))}`).join("")}"/>`;
    };
    const pika = (x) => `<circle class="${model === "debye" ? "tck" : "tce"}" cx="${r1(X(x))}" cy="${r1(Y(max(0.0001, KAPACITETA[model](x))))}" r="5"/>`;
    if (prosto() && o.faza === "konec") s += krivulja("debye", 0.04, 1.6) + krivulja("einstein", 0.047, 1.6);
    else for (const k of videne) if (k !== naloga || o.faza === "konec") s += krivulja(NALOGE[k].model, NALOGE[k].od / 2, NALOGE[k].od);
    if (o.faza === "napoved") s += `<g class="pred navod">${pika(od)}</g><g class="odg">${krivulja(model, od / 2, od)}${pika(od)}${pika(od / 2)}</g>`;
    else if (samostojno()) s += pika(t);
    else s += (t < od * 0.999 ? krivulja(model, t, od) : "") + pika(od) + pika(t);
    sv.setAttribute("viewBox", `0 0 ${Wg} 178`);
    o.g("graf").innerHTML = s;
    const C = KAPACITETA[model];
    const izid = `Graf v logaritemskem merilu. C/3R je ${tri(C(od))} pri ${dve(od)} Θ in ${tri(C(od / 2))} pri ${dve(od / 2)} Θ.`;
    sv.setAttribute("aria-label", o.faza === "konec" ? izid : `Graf v logaritemskem merilu. C/3R je na začetku ${tri(C(od))}.`);
    sv.dataset.opisTisk = izid;

    o.m("t1", `C/3R pri ${dve(od)} Θ`);
    o.m("c1", tri(C(od)));
    o.m("t2", `C/3R pri ${dve(od / 2)} Θ`);
    o.m("c2", tri(C(od / 2)));
    o.m("raz", tri(C(od) / C(od / 2)));
    o.m("T", `${dve(od)} Θ`);
    o.drs("T").value = drsnik;
    o.drs("T").setAttribute("aria-valuetext", `${dve(od)} Debyeve temperature`);
    o.m("uvod", { nizka: "Debyev kristal ohladimo z 0,1 Θ na 0,05 Θ.", okrog: "Debyev kristal ohladimo s Θ na 0,5 Θ.", lupina: "Vsa nihanja imajo zdaj isto frekvenco. Kristal ohladimo z 0,1 Θ na 0,05 Θ." }[naloga || "nizka"]);
    o.el.querySelector('[data-l="prosto"]').hidden = !(prosto() && o.faza === "konec");
    o.el.querySelector('[data-l="odprto"]').hidden = prosto();
  };

  const sodba = (r) => {
    if (oddano === razred(r)) return "Drži.";
    if (naloga === "nizka" && oddano === "2") return "Ne drži, tako bi bilo, če bi bila kapaciteta sorazmerna s T.";
    if (naloga === "nizka" && oddano === "4") return "Ne drži, 4-krat manj je vzbujenih pik v prerezu, ne v krogli.";
    if (naloga === "okrog" && oddano === "8") return "Ne drži, osemkratni padec velja le pri nizki temperaturi.";
    if (naloga === "lupina" && oddano === "8") return "Ne drži, tako je v Debyevem modelu.";
    return "Ne drži.";
  };
  const povej = () => {
    const r = KAPACITETA[model](od) / KAPACITETA[model](od / 2);
    const gumb = o.el.querySelector(`[data-u="${ugib}"]`);
    let s;
    if (o.faza === "napoved") s = ugib ? `Tvoja napoved: ${gumb.textContent}.` : "Izberi napoved.";
    else if (o.faza === "tece") s = o.tece() ? "Ohlajamo …" : "Ustavljeno.";
    else if (samostojno()) s = `Pri polovični temperaturi bi bila kapaciteta ${tri(r)}-krat manjša.`;
    else s = `${sodba(r)} Kapaciteta je ${tri(r)}-krat manjša.`;
    o.el.querySelector(".stanje").textContent = s;
    o.gumb("vklopi").disabled = !ugib;
    for (const b of o.el.querySelectorAll("[data-u]")) b.setAttribute("aria-pressed", String(b.dataset.u === ugib));
    for (const b of o.el.querySelectorAll("[data-p]")) b.setAttribute("aria-pressed", String(!samostojno() && b.dataset.p === naloga));
    for (const b of o.el.querySelectorAll("[data-n]")) b.setAttribute("aria-pressed", String(b.dataset.n === model));
    for (const x of o.el.querySelectorAll("[data-o]")) x.classList.toggle("vidno", x.dataset.o === (samostojno() ? "prosto" : naloga));
    o.gumb("pavza").hidden = samostojno();
  };

  const o = ogrodje(root, { trajanje: SEKUND, slika, povej, naKoncu: () => {
    videne.add(naloga);
    drsnik = Math.round((60 * log10(od / 0.05)) / log10(30));
  } });
  const izberi = (k) => {
    naloga = k;
    ({ model, od } = NALOGE[k]);
    ugib = oddano = "";
    o.napoved();
    o.pokazi();
  };
  for (const b of o.el.querySelectorAll("[data-u]"))
    b.addEventListener("click", () => {
      ugib = b.dataset.u;
      o.vse();
      o.dvigni();
    });
  o.gumb("vklopi").addEventListener("click", () => (oddano = ugib), { capture: true });
  o.gumb("nova").addEventListener("click", () => {
    izberi(naloga);
    o.el.querySelector("[data-u]").focus({ preventScroll: true });
  });
  for (const b of o.el.querySelectorAll("[data-p]")) b.addEventListener("click", () => izberi(b.dataset.p));
  const sam = (fn) => () => {
    oddano = ugib = "";
    fn();
    od = naDrsniku(drsnik);
    o.vse();
  };
  o.drs("T").addEventListener("input", sam(() => (drsnik = +o.drs("T").value)));
  for (const b of o.el.querySelectorAll("[data-n]")) b.addEventListener("click", sam(() => (model = b.dataset.n)));
  o.zacni(o.el.querySelector('[data-s="krogla"]'));
};
