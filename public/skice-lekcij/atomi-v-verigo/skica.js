// Interaktivna skica lekcije Molekule in trdna snov: nivoji verige z N atomi (ena orbitala, povezani so le sosedje).
// Energija je merjena od E_a v enotah |β|. Nivoji so ničle Sturmovega zaporedja tridiagonalne matrike, zato ista koda
// velja za enake in izmenične povezave; pri enakih se ujemajo s formulo lekcije 2cos(jπ/(N+1)).
const { abs, min, max, round, floor } = Math;
const NAJ = 60;
const MOCNA = 1.3;
const SIBKA = 0.7;
const ATOMOV_NA_S = 8;
const POLNI_S = 3;

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d, useGrouping: false }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const BETA = "|\u2060β\u2060|"; // brez preloma vrstice
const enot = (v, d) => `${st(v, d)}\u00a0${BETA}`;

/** Nivoji verige od najnižjega do najvišjega. Izmenična veriga (sodo N) se začne in konča z močno povezavo. */
const shramba = new Map();
const nivoji = (N, izmenicna) => {
  const kljuc = `${N}/${izmenicna}`;
  if (!shramba.has(kljuc)) {
    const b2 = Array.from({ length: N - 1 }, (_, i) => (izmenicna ? (i % 2 ? SIBKA : MOCNA) : 1) ** 2);
    const podE = (e) => {
      let q = -e;
      let n = q < 0 ? 1 : 0;
      for (const b of b2) {
        q = -e - b / (abs(q) < 1e-13 ? 1e-13 : q);
        if (q < 0) n++;
      }
      return n;
    };
    const spodaj = Array.from({ length: floor(N / 2) }, (_, j) => {
      let a = -2.01;
      let b = 0;
      for (let k = 0; k < 45; k++) {
        const c = (a + b) / 2;
        if (podE(c) > j) b = c;
        else a = c;
      }
      return (a + b) / 2;
    });
    // Spekter je simetričen okrog E_a; liha veriga ima še nivo natanko pri E_a.
    shramba.set(kljuc, [...spodaj, ...(N % 2 ? [0] : []), ...spodaj.map((e) => -e).reverse()]);
  }
  return shramba.get(kljuc);
};

export const SKICE = {};

SKICE.pas = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const nivo = el.querySelector('[data-g="nivoji"]');
  const drs = el.querySelector('[data-d="N"]');
  const gumb = (k) => el.querySelector(`[data-a="${k}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");
  const H = 300;
  const Y0 = 154;
  const EY = 48;
  const L = 32;

  let faza = "n1"; // n = napoved, r = teče, k = končano; 1 = razpon, 2 = elektroni
  let N = 4;
  let ugib1 = "";
  let ugib2 = "";
  let izm = false;
  let f = 1; // elektronov na atom
  let poln = 0; // delež že vstavljenih elektronov
  let anim = 0;
  let oceni = false;

  const druga = () => faza[1] === "2";
  const Y = (e) => Y0 - EY * e;
  const razpon = (e) => e[e.length - 1] - e[0];
  /** Razmik med najvišjim zasedenim in najnižjim praznim nivojem; N je večkratnik 4, zato so zasedeni nivoji polni. */
  const reza = (e, delez) => {
    const z = round((e.length * delez) / 2);
    return z < e.length ? e[z] - e[z - 1] : null;
  };
  const jeKovina = () => f < 2 && !(izm && f === 1);

  /** Slika pri N atomih; barva = null pomeni, da elektronov še ni v igri. */
  const narisi = (n, izmenicna, delez, dvojna, meja) => {
    const W = svg.clientWidth || 328;
    const D = 78; // širina desnega stolpca
    const Wf = W - L - D - 18;
    const korak = dvojna ? 4 : 1;
    const X = (i) => L + ((i - 1) * Wf) / NAJ;
    const sir = max(2, (0.78 * korak * Wf) / NAJ);
    const xd = W - D - 4;
    let a = "";
    // Prvih osem atomov verige.
    const da = (W - 60) / 8;
    for (let i = 0; i < 8; i++) a += `<path class="vez" stroke-width="${izmenicna ? (i % 2 ? 1.5 : 6) : 3}" d="M${r1(20 + da * i)} 14h${r1(da)}"/>`;
    for (let i = 0; i < 8; i++) a += `<circle class="atom" cx="${r1(20 + da * i)}" cy="14" r="6.5"/>`;
    a += T(26 + da * 8, 18, "…");
    for (const e of [-2, -1, 0, 1, 2]) a += `<path class="mr" d="M${L} ${Y(e)}H${W - 4}"/>` + T(L - 6, Y(e) + 4.5, st(e, 0), "de mu");
    let zas = "";
    let pra = "";
    for (let i = dvojna ? 4 : 2; i <= n; i += korak) {
      const e = nivoji(i, izmenicna);
      const z = delez === null ? e.length : round((e.length * delez) / 2);
      const x = r1(X(i) + (korak - 1) * (Wf / NAJ) * -0.5);
      e.forEach((v, j) => {
        const d = `M${x} ${r1(Y(v))}h${r1(sir)}`;
        if (j < z) zas += d;
        else pra += d;
      });
    }
    a += `<path class="pra" d="${pra}"/><path class="niv" d="${zas}"/>`;
    if (meja) a += `<path class="meja" d="M${L} ${Y(2) - 1.5}H${W - 4}M${L} ${Y(-2) + 1.5}H${W - 4}"/>` + T(L + 6, Y(2) - 8, izmenicna ? "zunanji meji pasov, razmik 4 |β|" : "meji pasu, razmik 4 |β|", "ob");
    for (const i of [2, 20, 40, 60]) a += T(X(i) + (0.39 * Wf) / NAJ, 270, st(i, 0), "sr mu");
    a += T(L + Wf / 2, 290, "število atomov", "sr mu");
    // Desno: nivoji izbrane verige v večji širini.
    const e = nivoji(n, izmenicna);
    const z = delez === null ? n : round((n * delez) / 2);
    const vel = (s) => s.map((v) => `M${xd} ${r1(Y(v))}h${D}`).join("");
    a += `<path class="pra vel" d="${vel(e.slice(z))}"/><path class="niv vel" d="${vel(e.slice(0, z))}"/>` + T(xd + D / 2, 270, `N = ${n}`, "sr k");
    return { a, e, z, xd, D, izmenicna };
  };

  const oznake = ({ e, z, xd, D, izmenicna }) => {
    const x = xd + D / 2;
    // Napis stoji sredi pasu, pri izmenični verigi ne sme pasti v režo.
    const pol = e.length / 2;
    const zg = izmenicna ? min(z, pol) : z;
    const sp = izmenicna ? max(z, pol) : z;
    let a = "";
    if (z) a += T(x, (Y(e[0]) + Y(e[zg - 1])) / 2 + 4.5, "zasedeno", "sr k ob");
    if (z < e.length) {
      a += T(x, (Y(e[sp]) + Y(e[e.length - 1])) / 2 + 4.5, "prazno", "sr ob");
      const [y1, y2] = [Y(e[z - 1]) - 3, Y(e[z]) + 3];
      if (y1 - y2 > 20) a += `<path class="puscica" d="M${r1(x)} ${r1(y1)}V${r1(y2)}m-4 6l4 -6l4 6M${r1(x - 4)} ${r1(y1 - 6)}l4 6l4 -6"/>` + (jeKovina() ? T(x, (y1 + y2) / 2 + 4.5, "razmik", "sr ob") : T(x + 9, (y1 + y2) / 2 + 4.5, "reža", "to")); // v kovini razmik kratke verige ni reža
    }
    return a;
  };

  /** Skrita slika za tisk: enake povezave, 60 atomov, en elektron na atom. */
  const zaTisk = () => {
    const t = narisi(NAJ, false, 1, false, true);
    el.querySelector('[data-g="tisk"]').innerHTML = t.a + oznake(t);
    m("traz", enot(razpon(t.e), 3));
    m("treza", enot(reza(t.e, 1), 2));
  };

  const slika = () => {
    const d2 = druga();
    const n = round(N);
    const konec2 = faza === "k2";
    const delez = d2 ? (faza === "n2" ? 0 : f * poln) : null;
    const p = narisi(n, d2 && izm, delez, d2, faza === "k1" || d2);
    nivo.innerHTML = p.a + (konec2 ? oznake(p) : "");
    svg.setAttribute("viewBox", `0 0 ${svg.clientWidth || 328} ${H}`);
    svg.setAttribute("aria-label", `Nivoji verige, N = ${n}, razpon ${enot(razpon(p.e), n > 20 ? 3 : 2)}.${konec2 ? ` Zasedenih nivojev je ${p.z}.` : ""}`);
    m("veriga", d2 && izm ? "izmenično 1,3\u00a0β in 0,7\u00a0β" : "vse povezave enake β");
    m("N", st(n, 0));
    m("Nd", st(n, 0));
    m("raz", enot(razpon(p.e), n > 20 ? 3 : 2));
    m("el", d2 ? st(round(n * f * (faza === "n2" ? 1 : poln)), 0) : "–");
    const r = reza(p.e, f);
    m("reza", !d2 ? "–" : !konec2 ? "?" : r === null ? "praznih ni" : enot(r, 2));
    drs.value = n;
    drs.setAttribute("aria-valuetext", `N = ${n}`);
  };

  const RAZPON = { raste: "razpon raste brez meje", meja: "razpon raste, a pod neko mejo", pada: "razpon začne padati" };
  const povej = () => {
    let z;
    if (faza === "n1") z = ugib1 ? `Tvoja napoved: ${RAZPON[ugib1]}. Dodajaj atome.` : "Izberi napoved za razpon.";
    else if (faza[0] === "r") z = !anim ? "Ustavljeno." : faza === "r1" ? "Atomi se dodajajo …" : "Elektroni polnijo nivoje …";
    else if (faza === "k1") {
      z = `Do meje ${enot(4, 0)} manjka še ${enot(4 - razpon(nivoji(N, false)), N > 20 ? 3 : 2)}.`;
      if (oceni) z = `Tvoja napoved: ${RAZPON[ugib1]}. ${ugib1 === "meja" ? "Drži." : "Ne drži."} ${z}`;
    } else if (faza === "n2") z = ugib2 ? `Tvoja napoved: ${ugib2}. Napolni nivoje.` : "Izberi povezave in število elektronov, nato napoved.";
    else {
      const kov = jeKovina();
      const r = reza(nivoji(N, izm), f);
      z = kov ? `Kovina: do praznega nivoja je pri N\u00a0=\u00a0${N} še ${enot(r, 2)}, v zelo dolgi verigi pa gre razmik proti nič.` : f === 2 ? "Izolator v tem modelu: vsi nivoji so zasedeni." : `Izolator: do praznega nivoja je pri N\u00a0=\u00a0${N} razmik ${enot(r, 2)}, tudi v zelo dolgi verigi ostane ${enot(1.2, 1)}.`;
      if (oceni) z = `Tvoja napoved: ${ugib2}. ${(ugib2 === "kovina") === kov ? "Drži." : "Ne drži."} ${z}`;
    }
    el.querySelector(".stanje").textContent = z;
    for (const x of el.querySelectorAll("[data-v]")) x.classList.toggle("skrito", !x.dataset.v.split(" ").includes(faza));
    const opazi = f === 2 ? ["polno"] : !izm ? (f === 1 ? ["delno", "pol"] : ["delno"]) : [f === 1 ? "reza" : "obreza"];
    if (izm) opazi.push("konca"); // konca verige in premik atomov: šele ko je učenec izmenične povezave že napovedal
    for (const o of el.querySelectorAll("[data-o]")) o.classList.toggle("skrito", !opazi.includes(o.dataset.o));
    gumb("dodaj").disabled = !ugib1;
    gumb("napolni").disabled = !ugib2;
    gumb("pavza").textContent = anim ? "Ustavi" : "Nadaljuj";
    for (const [k, v] of [["r", ugib1], ["s", ugib2], ["z", izm ? "1" : "0"], ["f", String(f)]]) for (const b of el.querySelectorAll(`[data-${k}]`)) b.setAttribute("aria-pressed", String(b.dataset[k] === v));
  };
  const vse = () => {
    slika();
    povej();
  };

  const ustavi = () => {
    cancelAnimationFrame(anim);
    anim = 0;
  };
  const nastaviDrsnik = () => {
    drs.min = druga() ? 4 : 2;
    drs.step = druga() ? 4 : 1;
  };
  const koncaj = () => {
    ustavi();
    const imelFokus = root.activeElement === gumb("pavza");
    if (faza === "r1") N = NAJ;
    poln = 1;
    faza = `k${faza[1]}`;
    oceni = true;
    nastaviDrsnik();
    vse();
    // Gumb »Ustavi« izgine: fokus gre na drsnik, ki stoji na istem mestu.
    if (imelFokus) drs.focus({ preventScroll: true });
  };
  const teci = () => {
    ustavi();
    if (mirno.matches) return koncaj();
    let prej = 0;
    const okvir = (t) => {
      if (!el.isConnected) return ustavi();
      const dt = prej ? min(50, t - prej) / 1000 : 0;
      prej = t;
      if (faza === "r1") N = min(NAJ, N + ATOMOV_NA_S * dt);
      else poln = min(1, poln + dt / POLNI_S);
      if (faza === "r1" ? N >= NAJ : poln >= 1) return koncaj();
      slika();
      anim = requestAnimationFrame(okvir);
    };
    anim = requestAnimationFrame(okvir);
    povej();
  };
  const pokazi = () => el.querySelector(".oder").scrollIntoView({ block: "nearest", behavior: mirno.matches ? "auto" : "smooth" });
  const pozeni = (nova) => {
    faza = nova;
    povej();
    gumb("pavza").focus({ preventScroll: true });
    teci();
    pokazi();
  };

  gumb("dodaj").addEventListener("click", () => pozeni("r1"));
  gumb("napolni").addEventListener("click", () => {
    poln = 0;
    pozeni("r2");
  });
  gumb("pavza").addEventListener("click", () => {
    if (!anim) return teci();
    ustavi();
    povej();
  });
  const napoved2 = () => {
    faza = "n2";
    ugib2 = "";
    oceni = false;
    poln = 0;
    N = NAJ;
    nastaviDrsnik();
    vse();
  };
  gumb("naprej").addEventListener("click", () => {
    napoved2();
    pokazi();
    el.querySelector('[data-z][aria-pressed="true"]').focus({ preventScroll: true });
  });
  gumb("znova").addEventListener("click", () => {
    faza = "n1";
    N = 4;
    ugib1 = ugib2 = "";
    izm = oceni = false;
    f = 1;
    nastaviDrsnik();
    vse();
    pokazi();
    el.querySelector("[data-r]").focus({ preventScroll: true });
  });
  for (const b of el.querySelectorAll("[data-r]"))
    b.addEventListener("click", () => {
      ugib1 = b.dataset.r;
      povej();
    });
  for (const b of el.querySelectorAll("[data-s]"))
    b.addEventListener("click", () => {
      ugib2 = b.dataset.s;
      povej();
    });
  // Druge povezave ali drugo število elektronov: najprej nova napoved.
  for (const b of el.querySelectorAll("[data-z]"))
    b.addEventListener("click", () => {
      izm = b.dataset.z === "1";
      napoved2();
    });
  for (const b of el.querySelectorAll("[data-f]"))
    b.addEventListener("click", () => {
      f = +b.dataset.f;
      napoved2();
    });
  drs.addEventListener("input", () => {
    N = +drs.value;
    oceni = false;
    vse();
  });

  zaTisk();
  vse();
  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      zaTisk();
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
