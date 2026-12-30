// Interaktivna skica lekcije Vrtilna količina in vodikov atom: rep radialne funkcije u(ρ) za l = 0 pri izbrani energiji.
// u'' = (1 − ρ₀/ρ)u, u(0) = 0, u'(0) = 1. Rešitev je u = ρ·e^(−ρ)·Σ cₖρᵏ, cₖ₊₁ = (2(k + 1) − ρ₀)/((k + 1)(k + 2))·cₖ.
// Vrsto seštejemo do strojne natančnosti (od nekega člena naprej imajo vsi isti predznak, zato se nič ne krajša), torej je
// beg repa lastnost enačbe. Neodvisna integracija RK4 se s to vrsto ujema na vsaj štiri mesta. E = −13,6 eV·(2/ρ₀)².
const { min, max, round, abs, exp } = Math;
const KONEC = 15; // največji prikazani ρ
const VRH = 0.6; // navpični rob slike
const OD = 1.5;
const DO = 7;
const HITROST = 2.6; // ρ na sekundo

const st = (v, d = 0) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d, useGrouping: false }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const u = (r0, x) => {
  let c = 1;
  let s = 1;
  for (let k = 0; k < 400; k++) {
    c *= ((2 * (k + 1) - r0) * x) / ((k + 1) * (k + 2));
    s += c;
    if (!c || (k > 40 && abs(c) < 1e-17 * abs(s))) break;
  }
  return x * exp(-x) * s;
};
const energija = (r0) => -13.6 * (2 / r0) ** 2;
const pisiE = (r0) => `${st(energija(r0), abs(energija(r0)) < 9.995 ? 2 : 1)} eV`;
const pisiR = (r0) => st(r0, 2).replace(/,?0+$/, "");
/** Točke krivulje do izstopa iz slike, mesto izstopa, smer repa in število ničel do KONEC. */
const krivulja = (r0) => {
  const t = [];
  let izstop = 0;
  let nicle = 0;
  let prej = 1;
  for (let i = 0; i <= 750; i++) {
    const x = (i * KONEC) / 750;
    const y = u(r0, x);
    if (y * prej < 0) {
      nicle++;
      prej = -prej;
    }
    if (izstop) continue;
    t.push([x, max(-VRH, min(VRH, y))]);
    if (abs(y) >= VRH) izstop = x;
  }
  return { r0, t, izstop, nicle, smer: izstop ? (prej > 0 ? "gor" : "dol") : "mir" };
};
const SMER = { gor: "navzgor", dol: "navzdol", mir: "se umiri" };

export const SKICE = {};

SKICE.rep = (root) => {
  const el = root.querySelector(".skica");
  const [svg, svgK] = el.querySelectorAll(".oder svg");
  const g = (k) => el.querySelector(`[data-g="${k}"]`);
  const gumb = (k) => el.querySelector(`[data-a="${k}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const drs = el.querySelector('[data-d="r"]');
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");
  const H = 244;
  const SEST = krivulja(6);

  let faza = "napoved";
  let krog = 1; // 1 = 5,9; 2 = 6,1; 3 = prosto
  let k = krivulja(5.9);
  let doRo = 0; // do kod je krivulja že narisana
  let pavza = false;
  let anim = 0;
  let izbira = {};
  let obiskane = new Map();
  let najdene = new Set([6]);

  const nastavi = (f) => {
    faza = f;
    el.dataset.faza = f;
  };
  const mere = (W) => ({ X: (x) => 42 + (x / KONEC) * (W - 60), Y: (y) => 110 - y * (96 / VRH) });
  const lik = (W, kr, dokle, razred, napis) => {
    const { X, Y } = mere(W);
    const t = kr.t.filter(([x]) => x <= dokle);
    if (t.length < 2) return "";
    let a = `<path class="${razred}" d="M${t.map(([x, y]) => `${r1(X(x))} ${r1(Y(y))}`).join("L")}"/>`;
    if (kr.izstop && dokle >= kr.izstop) {
      const s = kr.smer === "gor" ? -1 : 1;
      const x = X(kr.izstop);
      const y = Y(-s * VRH);
      a += `<path class="k${kr.smer}" d="M${r1(x)} ${y + s * 9}l-6 ${-s * 11}h12z"/>`;
      if (napis) a += T(x + (x < 150 ? 12 : -12), y + (s < 0 ? 12 : -2), `ρ₀ = ${pisiR(kr.r0)}`, `t${kr.smer} ob ${x < 150 ? "" : "de"}`);
    } else if (napis && dokle >= KONEC) a += T(X(KONEC), Y(0) - 9, `ρ₀ = ${pisiR(kr.r0)}`, "tmir ob de");
    return a;
  };

  const graf = () => {
    const W = svg.clientWidth;
    if (!W) return;
    const { X, Y } = mere(W);
    let a = "";
    for (const y of [VRH, 0.3, -0.3, -VRH]) a += `<path class="mr" d="M42 ${r1(Y(y))}H${W - 18}"/>` + T(36, Y(y) + 4.5, st(y, 1), "de mu");
    a += T(36, Y(0) + 4.5, "0", "de mu") + `<path class="os" d="M42 ${Y(0)}H${W - 18}M42 ${Y(VRH)}V${Y(-VRH)}"/>`;
    for (const x of [0, 5, 10, 15]) a += `<path class="os" d="M${r1(X(x))} ${Y(-VRH)}v5"/>` + T(X(x), 228, x === 15 ? "ρ = 15" : x, x === 15 ? "mu de" : "mu sr");
    if (krog < 3) {
      a += lik(W, SEST, KONEC, "senca");
      a += T(X(KONEC), Y(0) + 17, "ρ₀ = 6", "mu ob de");
    }
    if (krog === 2) a += lik(W, krivulja(5.9), KONEC, "gor", true);
    if (faza === "napoved") {
      if (krog === 1) a += `<g class="odg">${lik(W, k, KONEC, k.smer, true)}</g>`;
    } else {
      a += lik(W, k, doRo, faza === "tece" ? (krog === 1 ? "gor" : "dol") : k.smer, true);
      if (faza === "tece") a += `<circle class="kaz" cx="${r1(X(doRo))}" cy="${r1(Y(max(-VRH, min(VRH, u(k.r0, doRo)))))}" r="4.5"/>`;
    }
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("aria-label", faza === "napoved" ? "Osi za funkcijo u. Pri ρ₀ = 6 se krivulja za ρ = 10 približa ničli in tam ostane. Nova krivulja se pokaže po napovedi." : `Funkcija u pri ρ₀ = ${pisiR(k.r0)}. ${faza === "tece" ? "Krivulja se riše." : k.izstop ? `Rep pobegne ${SMER[k.smer]}.` : "Rep se umiri pri nič."}`);
    g("graf").innerHTML = a;
  };
  const karta = () => {
    const W = svgK.clientWidth;
    if (!W || krog < 3) return;
    const X = (r) => 14 + ((r - OD) / (DO - OD)) * (W - 28);
    let a = `<path class="os" d="M14 30H${W - 14}"/>`;
    for (const [r, s] of obiskane) if (s !== "mir") a += `<path class="${s} cr" d="M${r1(X(r))} 30v${s === "gor" ? -16 : 16}"/>`;
    for (const r of najdene) a += `<circle class="kmir" cx="${r1(X(r))}" cy="30" r="6"/>`;
    for (let r = 2; r <= 7; r++) a += T(X(r), 66, r, najdene.has(r) ? "tmir sr" : "mu sr");
    a += `<path class="kaz" d="M${r1(X(k.r0))} 11l-5-9h10z"/>`;
    svgK.setAttribute("viewBox", `0 0 ${W} 72`);
    svgK.setAttribute("aria-label", `Zapis preizkušenih vrednosti: ${obiskane.size}. Rep se umiri pri ${[...najdene].sort().join(", ")}.`);
    g("karta").innerHTML = a;
  };
  const slika = () => {
    const znan = faza === "konec";
    m("E", pisiE(k.r0));
    m("rep", znan ? SMER[k.smer] : "?");
    m("nicle", znan ? k.nicle : "?");
    m("najdene", [...najdene].sort().join("; "));
    m("r", st(k.r0, 2));
    drs.value = k.r0;
    drs.setAttribute("aria-valuetext", `${st(k.r0, 2)}, rep ${k.izstop ? `pobegne ${SMER[k.smer]}` : "se umiri"}`);
    graf();
    karta();
  };

  const BES = { nic: "rep se umiri pri nič", malo: "rep se umiri blizu ničle", beg: "rep se vse hitreje oddaljuje", gor: "rep pobegne navzgor", dol: "rep pobegne navzdol" };
  const PRAV = { a: "beg", b: "dol" };
  const sodba = (q) => ` Tvoja napoved: ${BES[izbira[q]]}. ${izbira[q] === PRAV[q] ? "Drži." : "Ne drži."}`;
  const povej = () => {
    let s;
    const q = krog === 1 ? "a" : "b";
    if (faza === "napoved") {
      s = izbira[q] ? "Napoved je oddana. Nariši krivuljo." : krog === 1 ? `Energijo smo znižali z ${pisiE(6)} na ${pisiE(5.9)}.` : `Zdaj je energija previsoka: ${pisiE(6.1)} namesto ${pisiE(6)}.`;
      gumb("pozeni").disabled = !izbira[q];
    } else if (faza === "tece") s = pavza ? "Ustavljeno." : "Krivulja raste od jedra navzven …";
    else if (krog === 1) s = `Do ρ = 5 sta krivulji podobni. Pri ρ = 10 je u = ${st(u(5.9, 10), 3)} namesto ${st(u(6, 10), 3)}, pri ρ = 15 že ${st(u(5.9, 15), 1)}.${sodba("a")}`;
    else if (krog === 2) s = `Rep pobegne navzdol: pri ρ = 15 je u = ${st(u(6.1, 15), 1)}.${sodba("b")}`;
    else if (!k.izstop) s = `Rep se umiri. Energija je ${pisiE(k.r0)}. Število ničel: ${k.nicle}.${najdene.size === 3 ? " Našli smo vse tri vrednosti." : ""}`;
    else s = `Rep pobegne ${SMER[k.smer]}, sliko zapusti pri ρ ≈ ${st(k.izstop, 1)}.`;
    el.querySelector(".stanje").textContent = s.replace(/ ([=≈]) /g, "\u00a0$1\u00a0");
    m("naloga", krog === 1 ? "Napovej, kaj naredi rep, če energijo zgrešimo le malo." : krog === 2 ? "Napovej še, kaj naredi rep, če energijo zgrešimo v drugo smer." : "Poišči še drugi dve vrednosti med 1,5 in 7, pri katerih se rep umiri. Kje iskati, pove smer bega.");
    for (const [n, v] of [["k1", krog === 1], ["k2", krog === 2], ["prosto", krog === 3], ["karta", krog === 3]]) el.querySelector(`[data-k="${n}"]`).hidden = !v;
    gumb("naprej").hidden = krog === 3;
    gumb("naprej").textContent = krog === 1 ? "Zgreši še v drugo smer" : "Poišči druge energije";
    gumb("vse").hidden = najdene.size === 3;
    el.querySelector(".opazi").classList.toggle("vidno", najdene.size === 3);
    for (const b of el.querySelectorAll("[data-q]")) b.setAttribute("aria-pressed", String(izbira[b.dataset.q] === b.dataset.v));
  };

  const koncaj = () => {
    const fokus = root.activeElement === gumb("pavza") || root.activeElement === gumb("pozeni");
    doRo = KONEC;
    pavza = false;
    obiskane.set(k.r0, k.smer);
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
      const dt = prej ? min(0.05, (t - prej) / 1000) : 0;
      prej = t;
      doRo += dt * HITROST;
      if (doRo >= (k.izstop || KONEC)) return koncaj();
      graf();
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
    doRo = 0;
    nastavi("tece");
    slika();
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
  const izberi = (r0) => {
    k = krivulja(round(max(OD, min(DO, r0)) * 100) / 100);
    doRo = KONEC;
    obiskane.set(k.r0, k.smer);
    if (!k.izstop) najdene.add(k.r0);
    slika();
    povej();
  };
  gumb("naprej").addEventListener("click", () => {
    krog++;
    if (krog === 2) {
      k = krivulja(6.1);
      nastavi("napoved");
      slika();
      povej();
      el.querySelector('[data-q="b"]').focus({ preventScroll: true });
    } else {
      obiskane.set(6, "mir");
      povej(); // najprej pokaži karto, da ima širino
      izberi(5);
      drs.focus({ preventScroll: true });
      pokazi();
    }
  });
  drs.addEventListener("input", () => izberi(+drs.value));
  for (const b of el.querySelectorAll("[data-p]")) b.addEventListener("click", () => izberi(k.r0 + +b.dataset.p));
  gumb("vse").addEventListener("click", () => {
    izberi(4);
    izberi(2);
    drs.focus({ preventScroll: true });
    pokazi();
  });
  gumb("nova").addEventListener("click", () => {
    krog = 1;
    k = krivulja(5.9);
    izbira = {};
    obiskane = new Map();
    najdene = new Set([6]);
    nastavi("napoved");
    slika();
    povej();
    el.querySelector("[data-q]").focus({ preventScroll: true });
    pokazi();
  });

  povej();
  slika();
  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
