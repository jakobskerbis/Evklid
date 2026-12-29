// Interaktivna skica lekcije Harmonski oscilator: ista potencialna krivulja vezi H–Cl, različni izotopi.
// Konstanti sta iz Primera 3 (H³⁵Cl: 2990 in 52 cm⁻¹), izotop ju pomnoži s √ρ in ρ, ρ = μ(H³⁵Cl)/μ. Delež anharmoničnosti
// s vodi od parabole (0) do Morsejeve krivulje (1) pri isti ukrivljenosti dna: De = νe²/(4 s νexe), a = a₁√s.
const { sqrt, exp, log, min, max, round } = Math;
const NU = 2990; // cm⁻¹
const NUX = 52; // cm⁻¹
const A1 = 0.017383; // pm⁻¹, a₁ = √(4πcμ·νexe/ħ), μ = 0,97959 u
const K = (NU * NU * A1 * A1) / (4 * NUX); // V = Kx² pri paraboli
// ρ za ³⁷Cl iz mas 1,007825; 34,968853 in 36,965903 u
const IZOTOPI = { H35: { ime: "H³⁵Cl", ro: 1 }, H37: { ime: "H³⁷Cl", ro: 0.998487 }, D35: { ime: "D³⁵Cl", ro: 0.51438 } };
const DE = (NU * NU) / (4 * NUX);
const VRH = 9700; // cm⁻¹, zgornji rob spodnjega dela slike

const st = (v) => {
  const s = String(round(v));
  return s.length > 4 ? `${s.slice(0, -3)} ${s.slice(-3)}` : s;
};
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const nivo = (v, ro, s) => NU * sqrt(ro) * (v + 0.5) - NUX * ro * s * (v + 0.5) ** 2;
/** Obračališči pri energiji E (v pm). */
const obracalisci = (E, s) => {
  if (s < 1e-6) return [-sqrt(E / K), sqrt(E / K)];
  const q = sqrt((E * s) / DE);
  const a = A1 * sqrt(s);
  return [-log(1 + q) / a, -log(1 - q) / a];
};
const V = (x, s) => (s < 1e-6 ? K * x * x : (DE / s) * (1 - exp(-A1 * sqrt(s) * x)) ** 2);
const navpicna = (x, y1, y2, k) => {
  const z = y2 < y1 ? 1 : -1;
  return `<path class="n${k}" d="M${r1(x)} ${r1(y1)}V${r1(y2 + z * 6)}"/><path class="k${k}" d="M${r1(x)} ${r1(y2)}l-4.5 ${8 * z}h9z"/>`;
};

export const SKICE = {};

SKICE.izotop = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const g = el.querySelector('[data-g="slika"]');
  const gumb = (k) => el.querySelector(`[data-a="${k}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");
  const H = 352;

  let faza = "napoved";
  let krog = 1; // 1 = parabola, 2 = Morse, 3 = prosto
  let iz = "H35"; // trenutna molekula
  let ro = 1;
  let s = 0;
  let cas = 0;
  let pavza = false;
  let anim = 0;
  let izbira = {};

  const slika = () => {
    // Primerjalna molekula je H³⁵Cl na isti krivulji; med menjavo je že zraven, trenutna pa se od nje oddaljuje.
    const druga = iz !== "H35";
    const G = (v, r = ro) => nivo(v, r, s);
    const morse = s === 1;
    const vred = (r) => ({ G0: st(G(0, r)), p1: st(G(1, r) - G(0, r)), p2: morse ? st(G(2, r) - G(0, r)) : "ni dovoljen", D0: morse ? st(DE - G(0, r)) : "ni mogoč" });
    const zdaj = vred(ro);
    const prej = vred(1);
    for (const k of ["G0", "p1", "p2", "D0"]) {
      m(k, zdaj[k]);
      m(`r${k}`, druga && (morse || k === "G0" || k === "p1") ? `H³⁵Cl: ${prej[k]}` : "");
    }
    m("ime", IZOTOPI[druga ? iz : "D35"].ime);
    const W = svg.clientWidth;
    if (!W) return;
    const L = 44;
    const X = (x) => L + ((x + 33) / 88) * (W - L - 8);
    const Y0 = 238;
    const Y1 = 62;
    const Y = (e) => Y0 - (e / VRH) * (Y0 - Y1);
    const YD = 26;
    const krivulja = (q) => {
      const [x1, x2] = obracalisci(VRH, q);
      let d = "";
      for (let i = 0; i <= 80; i++) {
        const x = x1 + (i / 80) * (x2 - x1);
        d += `${i ? "L" : "M"}${r1(X(x))} ${r1(Y(V(x, q)))}`;
      }
      return d;
    };
    const nivoji = (r, k, napisi) => {
      let a = "";
      for (let v = 0; v < 6; v++) {
        const e = G(v, r);
        if (e > VRH - 250) break;
        const [x1, x2] = obracalisci(e, s);
        a += `<path class="n${k}" d="M${r1(X(x1))} ${r1(Y(e))}H${r1(X(x2))}"/>`;
        if (napisi) a += T(X(x2) + 9, Y(e) + 4.5, v ? `${v}` : "v = 0", `t${k[0]} ob${faza === "napoved" && k === "h" ? " navod" : ""}`); // v tisku ostanejo le oznake drugega izotopa
      }
      return a;
    };
    let a = "";
    for (const e of [0, 2000, 4000, 6000, 8000]) a += `<path class="mr" d="M${L} ${r1(Y(e))}H${W - 8}"/>` + T(L - 6, Y(e) + 4.5, st(e), "de mu");
    // Rob doline je visoko nad sliko, zato je os med njima prekinjena.
    if (morse) a += `<path class="rob" d="M${L} ${YD}H${W - 8}"/>` + T(L + 4, YD - 7, `rob doline, ${st(DE)}`, "k") + `<path class="os" d="M${L - 6} 47l12-5m-12 11l12-5"/>` + T(L + 12, 52, "os je prekinjena", "mu");
    else if (!s) a += T(X(0), YD + 14, "parabola raste brez meje", "sr mu");
    if (s > 0) a += `<path class="krivs" d="${krivulja(0)}"/>`;
    a += `<path class="kriv" d="${krivulja(s)}"/>`;

    const puscici = (r, k, dx, xr) => {
      let b = navpicna(X(dx), Y(G(0, r)), Y(G(1, r)), k);
      if (morse) b += `<path class="mr" d="M${r1(X(obracalisci(G(0, r), s)[1]))} ${r1(Y(G(0, r)))}H${r1(X(xr))}"/>` + navpicna(X(xr), Y(G(0, r)), YD + 1, k);
      return b;
    };
    const DNO = 330;
    const F = (f) => L + ((f - 1800) / 1400) * (W - L - 14);
    const crta = (r, k) => {
      const f = G(1, r) - G(0, r);
      const x = F(f);
      return k === "h" ? `<path class="nh" d="M${r1(x)} ${DNO}v-32"/>` + T(x - 5, DNO - 21, st(f), "th ob de") : `<path class="nd" d="M${r1(x)} ${DNO}v-41"/>` + T(x, DNO - 46, st(f), "td sr ob");
    };
    const drugaSlika = (r) => nivoji(r, "d", true) + puscici(r, "d", 3, 51) + crta(r, "d");
    a += nivoji(1, druga ? "hs" : "h", !druga) + puscici(1, "h", -3, 44);
    if (morse) a += T(X(44) - 7, Y(2300) + 4.5, "D₀", "de k ob");
    a += T(L, 263, "infrardeči spekter, prehod 0 → 1", "mu");
    if (s > 0) {
      const x = F(NU);
      a += `<path class="krivs" d="M${r1(x)} ${DNO}v-32"/>` + T(x + 5, DNO - 21, "parab.", "mu ob");
    }
    a += crta(1, "h");
    if (faza === "napoved" && krog === 1) a += `<g class="odg">${drugaSlika(IZOTOPI.D35.ro)}</g>`;
    else if (druga) a += drugaSlika(ro);
    a += `<path class="os" d="M${L} ${DNO}H${W - 8}"/>`;
    for (const f of [2000, 2400, 2800, 3200]) a += `<path class="os" d="M${r1(F(f))} ${DNO}v5"/>` + T(F(f) + (f === 3200 ? 6 : 0), DNO + 18, st(f), f === 3200 ? "de mu" : "sr mu");
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("aria-label", `${s ? "Morsejeva krivulja" : "Parabola"} z nivoji. Molekula ${IZOTOPI[iz].ime}: najnižji nivo ${zdaj.G0}, črta 0–1 pri ${zdaj.p1} recipročnih centimetrih${morse ? `, razcep ${zdaj.D0}` : ""}.`);
    g.innerHTML = a;
  };

  const PRAV = { kriv: "0", nivo: "-1", crta: "-1", mcrta: "-1", razcep: "1" };
  const KAJ = { kriv: "parabola", nivo: "najnižji nivo", crta: "črta", mcrta: "črta H³⁵Cl", razcep: "energija razcepa" };
  const sodba = (q) => {
    const prav = q.filter((k) => izbira[k] === PRAV[k]);
    const nar = q.filter((k) => izbira[k] !== PRAV[k]).map((k) => KAJ[k]);
    return nar.length ? ` Tvoja napoved drži ${prav.length}-krat od ${q.length}; ne drži: ${nar.join(", ")}.` : " Tvoja napoved v celoti drži.";
  };
  const povej = () => {
    const q = krog === 1 ? ["kriv", "nivo", "crta"] : ["mcrta", "razcep"];
    const manjka = q.some((k) => !izbira[k]);
    gumb("pozeni").disabled = manjka;
    gumb("pozeni").textContent = krog === 1 ? "Zamenjaj izotop" : "Zamenjaj krivuljo in izotop";
    let t;
    if (faza === "napoved") t = manjka ? (krog === 1 ? "Izberi vse tri napovedi." : "Izberi obe napovedi.") : "Napoved je oddana.";
    else if (faza === "tece") t = pavza ? "Ustavljeno." : krog === 2 && s < 1 ? "Parabola prehaja v Morsejevo krivuljo …" : "Vodik zamenjujemo z devterijem …";
    else if (krog === 1) t = `Parabola je ista. Najnižji nivo se je spustil s 1495 na 1072, črta pri paraboli pa premaknila z 2990 na 2144 cm⁻¹.${sodba(q)}`;
    else if (krog === 2) t = `Črta H³⁵Cl je pri 2886 namesto 2990 cm⁻¹. Za razcep potrebuje H³⁵Cl 41 499, D³⁵Cl pa 41 916 cm⁻¹.${sodba(q)}`;
    else t = iz === "H35" ? "Molekula H³⁵Cl. Z njo primerjamo drugi dve." : iz === "H37" ? "Zamenjava klora komaj spremeni reducirano maso, zato se črta premakne le za približno 2 cm⁻¹." : `Zamenjava vodika reducirano maso skoraj podvoji, premik je velik. Črta D³⁵Cl je pri paraboli pri 2144, pri Morsejevi krivulji pri 2091 cm⁻¹.`;
    el.querySelector(".stanje").textContent = t;
    m("naloga", krog === 1 ? "Napovej, kaj se premakne." : krog === 2 ? "Parabolo zdaj zamenjamo z Morsejevo krivuljo, ki ima rob. Napovej še dvoje." : "Izberi molekulo in krivuljo. Kolikšen premik da zamenjava klora in kolikšen zamenjava vodika?");
    el.querySelector('[data-k="k1"]').hidden = krog !== 1;
    el.querySelector('[data-k="k2"]').hidden = krog !== 2;
    el.querySelector('[data-k="prosto"]').hidden = krog !== 3;
    gumb("naprej").hidden = krog === 3;
    gumb("naprej").textContent = krog === 1 ? "Naprej: Morsejeva krivulja" : "Preizkusi sam";
    for (const b of el.querySelectorAll("[data-q]")) b.setAttribute("aria-pressed", String(izbira[b.dataset.q] === b.dataset.v));
    for (const b of el.querySelectorAll("[data-i]")) b.setAttribute("aria-pressed", String(b.dataset.i === iz));
    for (const b of el.querySelectorAll("[data-c]")) b.setAttribute("aria-pressed", String(+b.dataset.c === s));
  };
  const nastavi = (f) => {
    faza = f;
    el.dataset.faza = f;
  };

  const DOLGO = 4; // s za en prehod
  const gladko = (u) => u * u * (3 - 2 * u);
  /** Stanje ob času t: v drugem krogu najprej krivulja, nato izotop. */
  const obCasu = (t) => {
    const u = krog === 1 ? 1 : min(1, t / DOLGO);
    const w = min(1, max(0, (krog === 1 ? t : t - DOLGO - 1) / DOLGO));
    s = krog === 1 ? 0 : u === 1 ? 1 : gladko(u);
    iz = w > 0 ? "D35" : "H35";
    ro = 1 + (IZOTOPI.D35.ro - 1) * gladko(w);
    return w === 1;
  };
  const koncaj = () => {
    const fokus = root.activeElement === gumb("pavza") || root.activeElement === gumb("pozeni");
    obCasu(99);
    pavza = false;
    if (krog === 2) el.querySelector(".opazi").classList.add("vidno");
    nastavi("konec");
    slika();
    povej();
    if (fokus) gumb("naprej").focus({ preventScroll: true });
  };
  const teci = () => {
    pavza = false;
    gumb("pavza").textContent = "Ustavi";
    let prej = 0;
    const okvir = (t) => {
      if (!el.isConnected) return;
      const star = s;
      cas += prej ? min(0.05, (t - prej) / 1000) : 0;
      prej = t;
      if (obCasu(cas)) return koncaj();
      slika();
      if (star < 1 && s === 1) povej();
      anim = requestAnimationFrame(okvir);
    };
    anim = requestAnimationFrame(okvir);
    povej();
  };
  /** Na telefonu je gumb za zagon precej pod sliko: ob zagonu jo pripeljemo v pogled skupaj z gumbi pod njo. */
  const pokazi = () => el.querySelector(".oder").scrollIntoView({ block: "nearest", behavior: mirno.matches ? "auto" : "smooth" });

  for (const b of el.querySelectorAll("[data-q]"))
    b.addEventListener("click", () => {
      izbira[b.dataset.q] = b.dataset.v;
      povej();
    });
  gumb("pozeni").addEventListener("click", () => {
    if (mirno.matches) {
      koncaj();
      return pokazi();
    }
    cas = 0;
    nastavi("tece");
    teci();
    pokazi();
    gumb("pavza").focus({ preventScroll: true });
  });
  gumb("pavza").addEventListener("click", () => {
    if (pavza) return teci();
    cancelAnimationFrame(anim);
    pavza = true;
    gumb("pavza").textContent = "Nadaljuj";
    povej();
  });
  const zacni = (k) => {
    krog = k;
    iz = "H35";
    ro = 1;
    s = 0;
    nastavi("napoved");
    slika();
    povej();
    el.querySelector(k === 1 ? '[data-q="kriv"]' : '[data-q="mcrta"]').focus({ preventScroll: true });
  };
  gumb("naprej").addEventListener("click", () => {
    if (krog === 1) return zacni(2);
    krog = 3;
    slika();
    povej();
    el.querySelector('[data-i="H35"]').focus({ preventScroll: true });
  });
  gumb("nova").addEventListener("click", () => {
    izbira = {};
    el.querySelector(".opazi").classList.remove("vidno");
    zacni(1);
  });
  for (const b of el.querySelectorAll("[data-i]"))
    b.addEventListener("click", () => {
      iz = b.dataset.i;
      ro = IZOTOPI[iz].ro;
      slika();
      povej();
    });
  for (const b of el.querySelectorAll("[data-c]"))
    b.addEventListener("click", () => {
      s = +b.dataset.c;
      slika();
      povej();
    });

  slika();
  povej();
  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
