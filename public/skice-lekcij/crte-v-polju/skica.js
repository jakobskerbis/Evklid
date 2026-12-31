// Interaktivna skica lekcije Spin in večelektronski atomi: Zeemanov razcep štirih črt v šibkem polju.
// Premik črte je (g'M' − gM)·μB·B/h, črtica = zgornji nivo; g po Landéju iz L, S, J, zato se ujemajo z lekcijo.
const { abs, min, max, round } = Math;
const MUB = 13.9962; // GHz/T
const OBSEG = 40; // GHz, polovica osi spektra
const ENOTA = 19; // točk na μB·(1 T) v nivojski shemi

const st = (v, d = 0) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d, useGrouping: false }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const pol = (v) => (v % 1 ? `${v < 0 ? "−" : ""}${abs(2 * v)}/2` : st(v));
const razl = (v) => (v > 0 ? "+" : "") + st(v);

/** Landéjev faktor; pri J = 0 razcepa ni. */
const lande = ([L, S, J]) => (J ? 1 + (J * (J + 1) + S * (S + 1) - L * (L + 1)) / (2 * J * (J + 1)) : 0);
// gor in dol: [L, S, J]
const CRTE = {
  d1: { gor: [1, 0.5, 0.5], dol: [0, 0.5, 0.5], tg: "²P~1/2", td: "²S~1/2", ime: "natrij D<sub>1</sub>, 589,592 nm", golo: "natrij D1, 589,592 nm" },
  d2: { gor: [1, 0.5, 1.5], dol: [0, 0.5, 0.5], tg: "²P~3/2", td: "²S~1/2", ime: "natrij D<sub>2</sub>, 588,995 nm", golo: "natrij D2, 588,995 nm" },
  cd: { gor: [2, 0, 2], dol: [1, 0, 1], tg: "¹D~2", td: "¹P~1", ime: "kadmij, 643,847 nm", golo: "kadmij, 643,847 nm" },
  fe: { gor: [2, 2, 0], dol: [1, 2, 1], tg: "⁵D~0", td: "⁵P~1", ime: "železo, 630,25 nm", golo: "železo, 630,25 nm" },
};
const G = { "2/3": 2 / 3, "4/3": 4 / 3 };
const zapisG = (g) => Object.keys(G).find((k) => abs(G[k] - g) < 1e-9) || st(g, g % 1 ? 1 : 0);
const podnivoji = (J) => Array.from({ length: 2 * J + 1 }, (_, i) => J - i);
for (const c of Object.values(CRTE)) {
  c.gg = lande(c.gor);
  c.gd = lande(c.dol);
  c.prehodi = podnivoji(c.gor[2])
    .flatMap((a) => podnivoji(c.dol[2]).map((b) => ({ a, b, dM: a - b, x: c.gg * a - c.gd * b })))
    .filter((p) => abs(p.dM) <= 1)
    .sort((p, q) => p.dM - q.dM || p.x - q.x || p.a - q.a);
}
/** Ločene črte pri B > 0: [{ x, dM, n }]. */
const zdruzi = (prehodi) => {
  const v = [];
  for (const p of prehodi) {
    const e = v.find((q) => abs(q.x - p.x) < 1e-9);
    if (e) e.n++;
    else v.push({ x: p.x, dM: p.dM, n: 1 });
  }
  return v.sort((p, q) => p.x - q.x);
};

export const SKICE = {};

SKICE.zeeman = (root) => {
  const el = root.querySelector(".skica");
  const [svg, svgG] = el.querySelectorAll(".oder svg");
  const g = (k) => el.querySelector(`[data-g="${k}"]`);
  const gumb = (k) => el.querySelector(`[data-a="${k}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).innerHTML = v);
  const drs = el.querySelector('[data-d="B"]');
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");
  const H = 268;
  const HG = 104;

  let faza = "napoved";
  let krog = 1; // 1 = število črt pravokotno na polje, 2 = vzdolž polja
  let znaSmer = false;
  let crta = "d1";
  let smer = "pre";
  let B = 0;
  let bledi = 0; // 0 … 1: koliko so prehodi z ΔM = 0 že izginili
  let ugib = "";
  let pavza = false;
  let anim = 0;

  const c = () => CRTE[crta];
  const nastavi = (x) => {
    faza = x;
    el.dataset.faza = x;
  };
  const cakamo = () => faza === "napoved" && krog === 1;
  const vidne = (s) => zdruzi(c().prehodi.filter((p) => s === "pre" || p.dM));

  const nivoja = () => {
    const W = svg.clientWidth;
    const [x0, x1, x2, x3] = [12, W * 0.2, W * 0.31, W - 72];
    const YG = 62;
    const YD = 206;
    const Y = (y, k, M, b) => y - k * M * b * ENOTA;
    const mirna = (y, t, J, k) => `<path class="nivo" d="M${x0} ${y}H${r1(x1)}"/>` + T(x0, y - 11, t.replace(/~(.*)/, `<tspan dy="4" style="font-size:11px">$1</tspan>`), "k ob") + T(x0, y + 20, `J = ${pol(J)}`, "mu ob") + (J ? T(x0, y + 37, `g = ${zapisG(k)}`, "mu ob") : "");
    const d = c();
    const a = mirna(YG, d.tg, d.gor[2], d.gg) + mirna(YD, d.td, d.dol[2], d.gd);
    const kaj = (b, s, zac) => {
      let v = "";
      for (const [y, k, J] of [[YG, d.gg, d.gor[2]], [YD, d.gd, d.dol[2]]]) {
        const pod = podnivoji(J);
        pod.forEach((M, i) => {
          const yy = r1(Y(y, k, M, b));
          v += `<path class="vez" d="M${r1(x1)} ${y}L${r1(x2)} ${yy}"/><path class="nivo" d="M${r1(x2)} ${yy}H${r1(x3)}"/>`;
          // Oznake se pri majhnem razcepu razmaknejo, da se ne prekrivajo.
          const razmik = max(15, k * b * ENOTA);
          if (b > 0.02 || J === 0) v += T(x3 + 8, y + (i - (pod.length - 1) / 2) * razmik + 4.5, `M = ${pol(M)}`, "ob");
        });
      }
      const N = d.prehodi.length;
      const korak = min(34, (x3 - x2 - 20) / N);
      const sr = (x2 + x3) / 2;
      d.prehodi.forEach((p, i) => {
        const x = sr + (i - (N - 1) / 2) * korak;
        const od = Y(YG, d.gg, p.a, b);
        const do_ = Y(YD, d.gd, p.b, b);
        const o = p.dM || s === "pre" ? 1 : 0.18;
        v += `<g style="opacity:${r1(10 * (1 + (o - 1) * zac)) / 10}"><path class="pusc c${p.dM}" d="M${r1(x)} ${r1(od)}V${r1(do_ - 8)}"/><path class="f${p.dM}" d="M${r1(x)} ${r1(do_ - 1)}l-4-9h8z"/></g>`;
      });
      [-1, 0, 1].forEach((q, i) => (v += T(x2 + (i ? 26 : 0) + i * 44, 13, i ? razl(q) : "ΔM = −1", `f${q} k`)));
      return v;
    };
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("aria-label", cakamo() ? `Nivoja črte (${c().golo}) brez polja.` : faza === "tece" ? "Nivoja v magnetnem polju, slika se spreminja." : `Zgornji nivo ima ${2 * d.gor[2] + 1}, spodnji ${2 * d.dol[2] + 1} podnivojev; dovoljenih prehodov je ${d.prehodi.length}.`);
    const brez = `<path class="pusc c9" d="M${r1((x0 + x1) / 2 + 8)} ${YG + 44}V${YD - 32}"/><path d="M${r1((x0 + x1) / 2 + 8)} ${YD - 24}l-4-9h8z" style="fill:var(--text)"/>`;
    g("nivoja").innerHTML = a + brez + (cakamo() ? `<g class="odg">${kaj(1, "pre", 1)}</g><g class="navod">${T((x2 + x3) / 2, 145, "?", "sr mu velik")}</g>` : kaj(B, smer, bledi));
  };

  const spekter = () => {
    const W = svgG.clientWidth;
    const X = (v) => W / 2 + (v / OBSEG) * (W / 2 - 14);
    const [y0, y1] = [66, 22];
    let a = `<path class="os" d="M10 ${y0}H${W - 10}"/>`;
    for (const v of [-40, -20, 0, 20, 40]) a += `<path class="os" d="M${r1(X(v))} ${y0}v5"/>` + T(X(v), y0 + 19, razl(v), abs(v) < 40 ? "sr mu" : v < 0 ? "mu" : "de mu").replace(/x="[\d.]+"/, (z) => (abs(v) < 40 ? z : `x="${v < 0 ? 4 : W - 4}"`));
    a += T(W / 2, y0 + 35, "premik v GHz", "sr mu");
    const kaj = (b, s, zac) => {
      if (b < 1e-6) return `<path class="crta c9" d="M${r1(X(0))} ${y0}V${y1}"/>`;
      return vidneZa(s, zac)
        .map((p) => `<g style="opacity:${p.o}"><path class="crta c${p.dM}" d="M${r1(X(p.x * MUB * b))} ${y0}V${y1}"/>${p.n > 1 && b > 0.6 ? T(X(p.x * MUB * b), y1 - 6, `${p.n}×`, "sr mu") : ""}</g>`)
        .join("");
    };
    svgG.setAttribute("viewBox", `0 0 ${W} ${HG}`);
    svgG.setAttribute("aria-label", cakamo() ? "Spekter brez polja: ena črta." : faza === "tece" ? "Spekter, slika se spreminja." : B ? `Vidnih črt je ${vidne(smer).length}, premiki v gigahertzih: ${vidne(smer).map((p) => st(p.x * MUB * B, 1)).join("; ")}.` : "Brez polja je ena črta.");
    g("spekter").innerHTML = a + (cakamo() ? `<g class="odg">${kaj(1, "pre", 1)}</g><g class="navod">${kaj(0)}</g>` : kaj(B, smer, bledi));
  };
  const vidneZa = (s, zac) =>
    zdruzi(c().prehodi)
      .map((p) => ({ ...p, o: p.dM || s === "pre" ? 1 : r1(10 * (1 - zac)) / 10 }))
      .filter((p) => p.o > 0);

  const slika = () => {
    if (!svg.clientWidth) return;
    nivoja();
    spekter();
  };
  const sirina = (s, b) => {
    const v = vidne(s);
    return `${st((v.at(-1).x - v[0].x) * MUB * b, 1)} GHz`;
  };
  const stevila = () => {
    const skrito = faza !== "konec";
    m("crta", c().ime);
    m("smer", smer === "pre" ? "pravokotno na polje" : "vzdolž polja");
    m("B", `${st(B, 2)} T`);
    m("mB", `${st(B, 2)} T`);
    m("preh", cakamo() || (faza === "tece" && krog === 1) ? "?" : c().prehodi.length);
    m("crt", skrito ? "?" : B ? vidne(smer).length : 1);
    m("sir", skrito ? "?" : sirina(smer, B));
    m("tpreh", c().prehodi.length);
    m("tcrt", vidne("pre").length);
    m("tsir", sirina("pre", 1));
    drs.value = B;
    drs.setAttribute("aria-valuetext", `${st(B, 2)} tesle`);
  };
  const premiki = () => {
    const x = [...new Set(vidne(smer).map((p) => r1(abs(p.x * MUB * B))))].sort((p, q) => p - q);
    return x.map((v) => (v ? `±${st(v, 1)}` : "0")).join("; ");
  };
  const povej = () => {
    let s;
    const n = vidne(smer).length;
    if (faza === "napoved") {
      gumb("pozeni").disabled = !ugib;
      s = ugib ? "Napoved je oddana." : krog === 1 ? "Brez polja je v spektru ena črta." : `Pravokotno na polje jih vidimo ${n}. Koliko jih bo vzdolž polja?`;
    } else if (faza === "tece") s = pavza ? "Ustavljeno." : krog === 1 ? "Polje narašča …" : "Premikamo se na smer polja …";
    else if (!B) s = "Brez polja je ena sama črta.";
    else s = `Vidnih črt: ${n}, pri ${premiki()} GHz.${ugib ? ` Tvoja napoved: ${ugib}. ${+ugib === n ? "Drži." : "Ne drži."}` : ""}`;
    el.querySelector(".stanje").textContent = s;
    m("naloga", krog === 1 ? "Izberi črto in napovej, na koliko črt se razcepi." : faza === "napoved" ? "Zdaj spremenimo le smer opazovanja." : "Spreminjaj polje in smer.");
    m("vpr", krog === 1 ? "<b>Napovej</b> število črt, ko gledamo pravokotno na polje:" : "<b>Napovej</b> število črt, ko gledamo <b>vzdolž</b> polja:");
    for (const [k, v] of [["k1", krog === 1], ["prosto", krog === 2 || znaSmer]]) el.querySelector(`[data-k="${k}"]`).hidden = !v;
    gumb("naprej").hidden = krog === 2 || znaSmer;
    gumb("pozeni").textContent = krog === 1 ? "Vklopi polje" : "Poglej vzdolž polja";
    for (const [k, v] of [["v", ugib], ["c", crta], ["s", smer]]) for (const b of el.querySelectorAll(`[data-${k}]`)) b.setAttribute("aria-pressed", String(b.dataset[k] === v));
  };
  const vse = () => {
    slika();
    stevila();
    povej();
  };

  /** Na telefonu je gumb za zagon precej pod sliko: ob zagonu jo pripeljemo v pogled skupaj z gumbi pod njo. */
  const pokazi = () => el.querySelector(".oder").scrollIntoView({ block: "nearest", behavior: mirno.matches ? "auto" : "smooth" });
  const koncaj = () => {
    const fokus = root.activeElement === gumb("pavza") || root.activeElement === gumb("pozeni");
    pavza = false;
    B = 1;
    el.querySelector(`[data-o="${crta}"]`).classList.add("vidno");
    if (krog === 2) {
      bledi = 1;
      znaSmer = true;
      el.querySelector(".opazi").classList.add("vidno");
    }
    nastavi("konec");
    vse();
    if (fokus) (gumb("naprej").hidden ? drs : gumb("naprej")).focus({ preventScroll: true });
  };
  const teci = () => {
    pavza = false;
    gumb("pavza").textContent = "Ustavi";
    let prej = 0;
    const okvir = (t) => {
      if (!el.isConnected) return;
      const dt = prej ? min(0.05, (t - prej) / 1000) : 0;
      prej = t;
      if (krog === 1) B = min(1, B + dt / 4.5);
      else bledi = min(1, bledi + dt / 2);
      if ((krog === 1 ? B : bledi) >= 1) return koncaj();
      slika();
      stevila();
      anim = requestAnimationFrame(okvir);
    };
    anim = requestAnimationFrame(okvir);
    povej();
  };
  gumb("pozeni").addEventListener("click", () => {
    cancelAnimationFrame(anim);
    if (krog === 1) B = 0;
    else smer = "vzd";
    bledi = 0;
    if (mirno.matches) {
      koncaj();
      return pokazi();
    }
    nastavi("tece");
    vse();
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
  gumb("naprej").addEventListener("click", () => {
    krog = 2;
    ugib = "";
    nastavi("napoved");
    vse();
    el.querySelector("[data-v]").focus({ preventScroll: true });
  });
  gumb("druga").addEventListener("click", () => {
    krog = 1;
    ugib = "";
    smer = "pre";
    B = 0;
    bledi = 0;
    nastavi("napoved");
    vse();
    el.querySelector('[data-c][aria-pressed="true"]').focus({ preventScroll: true });
  });
  for (const b of el.querySelectorAll("[data-c]"))
    b.addEventListener("click", () => {
      crta = b.dataset.c;
      ugib = "";
      vse();
    });
  for (const b of el.querySelectorAll("[data-v]"))
    b.addEventListener("click", () => {
      ugib = b.dataset.v;
      povej();
    });
  drs.addEventListener("input", () => {
    B = round(+drs.value * 100) / 100;
    ugib = "";
    vse();
  });
  for (const b of el.querySelectorAll("[data-s]"))
    b.addEventListener("click", () => {
      smer = b.dataset.s;
      bledi = smer === "vzd" ? 1 : 0;
      ugib = "";
      vse();
    });

  vse();
  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
