// Znanstveni kalkulator in pretvornik enot (vmesnik). Računa scicore.js (+ scisolve.js za enačbe,
// neenačbe, sisteme, funkcije, odvode in kompleksna števila), brez API in brez knjižnic.
// Tipkovnica je vedno vidna (kot pri pravem kalkulatorju); na računalniku lahko tipkaš tudi s tipkovnico.
import { arityExample } from "./math.js";
import { evaluate, exactTex, formatNumber, mixedTex, primeFactors, factorsTex, dmsOf, CONSTANTS, constantText, QUANTITIES, convert, usesAngles } from "./scicore.js";
import { analyze, solutionTex, intervalsTex, systemTex, ANGLE_SUP, integralErrorKey, calculusEnv } from "./scisolve.js";
import { commandName } from "./cas.js";
import { chapterProfile, adaptKeys } from "./tipke-poglavja.js";
import { graphable } from "./v-graf.js";
import { entryBase, caretTex, stopsTex, withChem as withChemEnv, analyzeLive as analyzeLiveEnv, liveTex, TRUST, backspace, deleteForward, stepCaret, openGroup, selectionSpan, deleteSpan, texSpeech, SAY_WORDS, SAY_GREEK, pressKey, insertKey, glyphBoxes, mapX, openerLen } from "./sci-vnos.js";
import { chemSub, chemNumbers } from "./molska.js"; import { stran } from "./tocne-resitve.js"; // prettier-ignore
import { UNIT_GROUPS, token, unitResultTex, parseUnit, hasUnits, isOffsetTemp } from "./enote.js";
import { pomanjsaj, prilagodiSirini } from "../sirina.js";
import { izrisi } from "../mat/izris.js";
import { createWriter, writerDefaultOpen } from "./pisi.js";
import { infoFor, plotSvg, INFO_FIRST, axisLabel } from "./sci-info.js";
import { izbiraPisave, izberiPisavo, uporabiPisavo } from "./pisava.js";

const esc = (s) => String(s ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]);
const isTouch = () => typeof matchMedia !== "undefined" && matchMedia("(hover: none) and (pointer: coarse)").matches;
const MAX_HISTORY = 60;
const FORMATS = ["auto", "sci", "eng", "fix2", "fix3", "fix4", "sig2", "sig3", "sig4"];
const ANGLES = ["deg", "rad", "grad"]; // stopinje, radiani, gradi (400 v polnem krogu)

const texHtml = (s, display = false) => izrisi(s, { blok: display });
// 1/det A pred matriko: na ozkem zaslonu se matrika prelomi v svojo vrstico, ne pomika vstran
const matBreak = (tex) => String(tex ?? "").replace(/\}\\begin\{pmatrix\}/g, "}\\allowbreak\\begin{pmatrix}");
const usesComma = (locale) => {
  try {
    return (1.5).toLocaleString(locale || "sl").includes(",");
  } catch {
    return true;
  }
};
const store = {
  get(k) {
    try {
      return JSON.parse(localStorage.getItem(k) || "null");
    } catch {
      return null;
    }
  },
  set(k, v) {
    try {
      localStorage.setItem(k, JSON.stringify(v));
    } catch {}
  },
};

// Tipke: [napis, vstavi, 2nd napis, 2nd vstavi]. »@« je mesto kazalca po vstavljanju.
export const FN_KEYS = [
  ["2nd", "#2nd"], ["x²", "²", "x³", "³"], ["xʸ", "^("], ["√", "√(", "∛", "∛("], ["x⁻¹", "⁻¹"], ["|x|", "abs("],
  ["sin", "sin(", "sin⁻¹", "arcsin("], ["cos", "cos(", "cos⁻¹", "arccos("], ["tan", "tan(", "tan⁻¹", "arctan("], ["ln", "ln(", "eˣ", "e^("], ["log", "log(", "10ˣ", "10^("], ["ⁿ√x", "root(@;)"],
  ["(", "(", "M+", "#m+"], [")", ")", "M−", "#m-"], ["π", "π", "e", "e"], ["n!", "!", "nCr", "nCr(@;)"], ["°′″", "#dms", "nPr", "nPr(@;)"], ["%", "%", "logₐ", "logb(@;)"],
  ["x", "x", "y", "y"], ["=", "=", "<", "<"], ["d/dx", "d/dx(@)", "f(x)=", "f(x)="], ["∫", "∫(@;;)", "i", "i"], [";", ";", ">", ">"], ["⋯", "#more"],
];
// ◀ ▲ ▼ ▶: nizka vrstica nad števkami (j, 1. 12. 2026; ▲ ▼ gor/dol v zapisu, sicer prejšnji računi)
const ARROW_KEYS = [["◀", "#left"], ["▲", "#up"], ["▼", "#down"], ["▶", "#right"]];
const NUM_KEYS = [
  ["7", "7"], ["8", "8"], ["9", "9"], ["⌫", "#del"], ["AC", "#ac"],
  ["4", "4"], ["5", "5"], ["6", "6"], ["×", "×"], ["÷", "÷"],
  ["1", "1"], ["2", "2"], ["3", "3"], ["+", "+"], ["−", "−"],
  ["0", "0"], [",", "#dec"], ["×10ˣ", "×10^("], ["Ans", "Ans", "MR", "M"], ["=", "#eq"],
];
const KEY_LABEL = { "#units": "sc.units", "#2nd": "sc.second", "#left": "sc.left", "#right": "sc.right", "#up": "sc.up", "#down": "sc.down", "#del": "sc.del", "#ac": "sc.ac", "#eq": "sc.equals", "#more": "sc.more" };
// spomin M (kot na kalkulatorju): M+ prišteje rezultat, M− ga odšteje, MR vstavi M, MC izbriše
const MEM_LABEL = { "#m+": "sc.mPlus", "#m-": "sc.mMinus", M: "sc.mRecall", "#mc": "sc.mClear" };
// Meni »⋯«: vse funkcije po skupinah. [napis (TeX), vstavi]
const MORE = [
  ["alg", null], // poenostavi, razvij, razstavi, reši za (imena v jeziku vmesnika, glej renderMore)
  ["cmp", [["=", "="], ["<", "<"], [">", ">"], ["\\le", "≤"], ["\\ge", "≥"], [";", ";"]]],
  ["vars", [["x", "x"], ["y", "y"], ["z", "z"], ["a", "a"], ["b", "b"], ["c", "c"], ["n", "n"], ["t", "t"], ["f(x)=", "f(x)="], ["g(x)=", "g(x)="]]],
  ["ana", null], // odvod, integral, vsota, produkt; integriraj, limita, taylor (imena v jeziku vmesnika, glej anaKeys)
  ["trig", [["\\sin", "sin("], ["\\cos", "cos("], ["\\tan", "tan("], ["\\cot", "cot("], ["\\arcsin", "arcsin("], ["\\arccos", "arccos("], ["\\arctan", "arctan("], ["\\sinh", "sinh("], ["\\cosh", "cosh("], ["\\tanh", "tanh("], ["\\text{°}", "°"], ["\\text{′}", "′"], ["\\text{″}", "″"]]],
  ["num", [["\\gcd", "gcd(@;)"], ["\\operatorname{lcm}", "lcm(@;)"], ["\\bmod", "mod(@;)"], ["\\operatorname{round}", "round(@;)"], ["\\lfloor x\\rfloor", "floor("], ["\\lceil x\\rceil", "ceil("], ["\\binom{n}{k}", "nCr(@;)"], ["n!", "!"], ["\\%", "%"], ["\\operatorname{sgn}", "sgn("], ["\\operatorname{Int}", "Int("], ["\\operatorname{frac}", "frac("], ["\\mathrm{Ran\\#}", "rand"], ["\\operatorname{RanInt}", "randint(@;)"], ["\\operatorname{Pol}", "Pol(@;)"], ["\\operatorname{Rec}", "Rec(@;)"]]],
  ["stat", [["\\bar{x}", "mean(@)"], ["\\mathrm{Me}", "median(@)"], ["\\sigma", "stdevp(@)"], ["s", "stdev(@)"], ["\\min", "min(@)"], ["\\max", "max(@)"], ["\\Sigma", "total(@)"]]],
  ["cplx", [["i", "i"], ["|z|", "abs("]]],
  ["units", [["\\mathrm{m},\\ \\mathrm{kg},\\ \\mathrm{s}\\ldots", "#units"], ["\\rightarrow", "→"]]], // enote (enote.js): plošča z enotami, pretvorba
  ["mem", [["\\mathrm{M+}", "#m+"], ["\\mathrm{M-}", "#m-"], ["\\mathrm{MR}", "M"], ["\\mathrm{MC}", "#mc"]]],
];

// gnezdeni \frac, \sqrt, ^{…} od znotraj navzven: √(E/m) ostane √((E)/(m)), ne √(E)/(m)
// brez oklepaja samo eno število ali ena črka: √2x bi kalkulator prebral kot √2·x, e^3x kot e³·x
const bareTok = (a) => /^(?:\d+(?:[.,]\d+)?|[A-Za-zα-ωπ])$/.test(a);
function unnest(x) {
  for (let prev = ""; prev !== x; ) {
    prev = x;
    x = x
      .replace(/_\{([^{}]*)\}/g, "$1")
      .replace(/\^\{([^{}]*)\}/g, (_, a) => (bareTok(a) ? `^${a}` : `^(${a})`))
      .replace(/\\t?frac\{([^{}]*)\}\{([^{}]*)\}/g, "($1)/($2)")
      // x²·⁶√(x⁵): pred root( in za njim pišemo ·, sicer bi bilo x^2root(…)
      .replace(/(\S?)\\sqrt\[(\d+)\]\{([^{}]*)\}(?=(.?))/g, (_, pre, n, a, post) => (n === "3" ? `${pre}${bareTok(a) ? `∛${a}` : `∛(${a})`}` : `${pre}${pre && !/[\s({[+\-·=,;]/.test(pre) ? "·" : ""}root(${a}; ${n})${post && /[\w\\√∛(|]/.test(post) ? "·" : ""}`))
      .replace(/\\sqrt\{([^{}]*)\}/g, (_, a) => (bareTok(a) ? `√${a}` : `√(${a})`));
  }
  return x;
}
/** Rezultat v TeX → besedilo za odložišče, ki ga razume vsak program (izvoženo za teste). */
export function texPlain(tex) {
  const pre = String(tex)
    // matrika → [[a; b]; [c; d]] (zapis, ki ga kalkulator prebere v obeh načinih)
    .replace(/\}\\begin\{pmatrix\}/g, "}\\cdot\\begin{pmatrix}")
    .replace(/\\begin\{pmatrix\}([\s\S]*?)\\end\{pmatrix\}/g, (_, body) => `[${body.split("\\\\").map((r) => `[${r.split("&").map((x) => x.trim()).join("; ")}]`).join("; ")}]`)
    .replace(/\\log_\{([^{}]*)\}/g, "log_$1")
    // enota kota (Pol v DEG/GRA): 45^{\circ} → 45°, 50^{\mathrm{g}} → 50g, ne »45^()«
    .replace(/\^\{\\circ\}|\\circ/g, "°")
    .replace(/\^\{\\mathrm\{g\}\}/g, "g")
    // sin²(x/2): \sin^{2}\frac{x}{2} → sin^2((x)/(2)), ne sin^2(x)/(2)
    .replace(/(\\(?:sin|cos|tan|cot|ln|log)(?:\^\{\d+\})?)\\frac(\{[^{}]*\}\{[^{}]*\})/g, "$1\\left(\\frac$2\\right)");
  return unnest(pre.replace(/\{,\}/g, ","))
    .replace(/\\Leftrightarrow/g, "⇔")
    .replace(/\\(left|right)(?![a-z])/g, "")
    .replace(/\\(quad|,|;)/g, " ")
    .replace(/\\approx/g, "≈")
    .replace(/\\(le|ge|ne)q?(?![a-z])/g, (_, o) => ({ le: "≤", ge: "≥", ne: "≠" })[o]) // tudi \ne, \neq (AUDIT-414)
    .replace(/\\([lg])t(?![a-z])/g, (_, o) => (o === "l" ? "<" : ">"))
    .replace(/\\in(?![a-z])/g, "∈")
    // funkcije in grške črke (integral, Taylor): ime ostane, sicer bi »\ln|x|« postal »|x|«
    .replace(/\\(arcsin|arccos|arctan|arccot|sinh|cosh|tanh|sin|cos|tan|cot|ln|log|exp)(?![a-z])/g, (_, f, i, str) => `${/[\w)|]/.test(str[i - 1] || "") ? " " : ""}${f}`)
    .replace(/\\ldots/g, "…")
    .replace(/\\(alpha|beta|gamma|delta|varepsilon|epsilon|vartheta|theta|lambda|mu|nu|xi|rho|sigma|tau|varphi|phi|psi|omega)(?![a-z])/g, (_, g) => ({ alpha: "α", beta: "β", gamma: "γ", delta: "δ", varepsilon: "ε", epsilon: "ε", vartheta: "θ", theta: "θ", lambda: "λ", mu: "μ", nu: "ν", xi: "ξ", rho: "ρ", sigma: "σ", tau: "τ", varphi: "φ", phi: "φ", psi: "ψ", omega: "ω" })[g])
    .replace(/\\cup/g, "∪")
    .replace(/\\infty/g, "∞")
    .replace(/\\mathbb\{R\}/g, "ℝ")
    .replace(/\\varnothing/g, "∅")
    .replace(/\\pm/g, "±")
    .replace(/\\pi/g, "π")
    .replace(/\\cdot/g, "·")
    .replace(/\{,\}/g, ",")
    .replace(/\\\{/g, "\u0001")
    .replace(/\\\}/g, "\u0002")
    .replace(/\\[a-z]+/g, "")
    .replace(/[{}\\]/g, "")
    .replace(/\u0001/g, "{")
    .replace(/\u0002/g, "}")
    .replace(/\s+/g, " ")
    .trim();
}

/**
 * Znanstveni kalkulator v elementu root.
 * opts: { t, icon, locale(), storageKey(), toast?(msg), openGraph?(exprs), showOnGraph?({ text, env, message, simple }),
 *   stage?() (»OS«, »SS«, »FAKS«), steps?(text, goal), canSteps?(),
 *   recent?() / addRecent?({ text, src }) / removeRecent?({ text, src }) / clearRecent?() (skupna zgodovina zavihkov),
 *   convert?(value) (»Pretvori enote«: Orodja → pretvornik z vrednostjo; v fiziki in kemiji),
 *   sharedGraph?() ({ vars, funcs } grafičnega kalkulatorja: »Iz grafa: a = 2«) }
 */
let sayCount = 0; // več kalkulatorjev na strani: vsak ima svoj opis za bralnik zaslona
export function createScientific(root, opts) {
  const sayId = `sc-say-${++sayCount}`;
  const { t, icon } = opts;
  const comma = () => usesComma(opts.locale?.());
  const key = () => opts.storageKey?.() || "evklid.sci.0";
  let st = load();
  let second = false;
  let recall = -1; // ↑/↓ po zgodovini vnosov

  function load() {
    const s = store.get(key()) || {};
    return {
      history: Array.isArray(s.history) ? s.history.slice(-MAX_HISTORY) : [],
      vars: s.vars && typeof s.vars === "object" ? s.vars : {},
      funcs: s.funcs && typeof s.funcs === "object" ? s.funcs : {},
      ans: Number.isFinite(s.ans) ? s.ans : 0, ansPribl: s.ansPribl === true, // prettier-ignore
      // enota rezultata Ans (5,3 km): Ans v naslednjem računu je 5,3 km, ne 5,3
      ansUnit: typeof s.ansUnit === "string" && (parseUnit(s.ansUnit) || isOffsetTemp(s.ansUnit)) ? s.ansUnit : null,
      angle: ANGLES.includes(s.angle) ? s.angle : s.deg === false ? "rad" : "deg", // »deg« iz starejših različic
      format: FORMATS.includes(s.format) ? s.format : "auto",
    };
  }
  const save = () => store.set(key(), st);

  root.classList.add("sc");
  root.innerHTML = `
    <div class="sc-screen">
      <div class="sc-bar">
        <div class="seg sc-angle" role="group" aria-label="${esc(t("gc.angles"))}">
          <button type="button" data-angle="deg" title="${esc(t("gc.deg"))}">DEG</button><button type="button" data-angle="rad" title="${esc(t("gc.rad"))}">RAD</button><button type="button" data-angle="grad" title="${esc(t("sc.grad"))}">GRA</button>
        </div>
        <label class="sc-format-l"><span class="sr-only">${esc(t("sc.format"))}</span><select class="sc-format" aria-label="${esc(t("sc.format"))}"></select></label>
        <div class="sc-vars" hidden></div>
        <span class="sc-sp"></span>
        <button type="button" class="ghost small sc-write-btn" aria-pressed="false" title="${esc(t("sc.write"))}" aria-label="${esc(t("sc.write"))}" hidden>${icon("pencil")}<span>${esc(t("sc.write"))}</span></button>
        <button type="button" class="ghost small sc-const-btn" aria-expanded="false" title="${esc(t("sc.constants"))}">${icon("atom")}<span>${esc(t("sc.constants"))}</span></button>
        <button type="button" class="ghost icon-only sc-clear-h" title="${esc(t("sc.clearHistory"))}" aria-label="${esc(t("sc.clearHistory"))}">${icon("trash-2")}</button>
      </div>
      <div class="sc-history" aria-label="${esc(t("sc.history"))}" role="log"></div>
      <div class="sc-entry">
        <div class="sc-info" hidden><div class="sc-info-g"></div><div class="sc-info-rows"></div></div>
        <div class="sc-line">
          <div class="sc-preview" aria-hidden="true"></div>
        </div>
        <input class="sc-input" data-kb-own autocomplete="off" autocapitalize="off" spellcheck="false" enterkeyhint="done" aria-label="${esc(t("sc.title"))}" aria-describedby="${sayId}" placeholder="${esc(t("sc.placeholder"))}">
        <div class="sc-say sr-only" id="${sayId}"></div>
        <div class="sc-ink-note" hidden><span>✎ ${esc(t("sc.inkRead"))}</span><button type="button" class="ghost small sc-ink-fix">${esc(t("sc.inkFix"))}</button></div>
        <div class="sc-live" aria-live="polite"></div>
      </div>
    </div>
    <div class="sc-keys">
      <div class="sc-fn"></div>
      <div class="sc-num"></div>
      <div class="sc-consts sc-panel" hidden></div>
      <div class="sc-more sc-panel" hidden></div>
      <div class="sc-units sc-more sc-panel" hidden></div>
    </div>`;
  const $ = (s) => root.querySelector(s);
  const input = $(".sc-input");
  const hist = $(".sc-history");
  const consts = $(".sc-consts");
  const more = $(".sc-more:not(.sc-units)");
  const units = $(".sc-units");
  // Postavitev po velikosti kalkulatorja (graph.css »izbira C«): širok in ležeč → zgodovina levo, zaslon nad tipkami;
  // širok in pokončen → tipke spodaj čez vso širino. Velja tudi v plavajočem oknu (okna.js), kjer zaslon ni merilo.
  const layout = () => {
    const { width: w, height: h } = root.getBoundingClientRect();
    if (!w || !h) return;
    root.classList.toggle("sc-c", w >= 861 && h >= 600 && w > h);
    // pokončna tablica (iPad mini 744, iPad 820, iPad 11 834 …): večje tipke čez vso širino (predlog 10; prej šele od 861)
    root.classList.toggle("sc-tall", w >= 740 && h > w);
    // pokončno, tablica in telefon (j, 28. 11.): podatki (graf, ničle, perioda …) tudi tu, nad zapisom, če je prostor
    root.classList.toggle("sc-p", w >= 300 && h >= 560 && h > w);
    const pn0 = root.classList.contains("sc-pn");
    root.classList.toggle("sc-pn", w < 600 && h > w); // telefon pokončno: nižji podatki, ključ nad vrednostjo (graph.css)
    // število vrstic podatkov je odvisno od .sc-pn: ob menjavi (razdeljen zaslon, plavajoče okno) znova izriši
    if (pn0 !== root.classList.contains("sc-pn") && infoArgs && !$(".sc-info").hidden) renderInfo(...infoArgs);
    root.style.setProperty("--sc-h", `${Math.round(h)}px`);
    keysNeed = 0; // nova velikost: prostor za tipke izmerimo znova
    fitEntry();
  };
  // .sc-c: zapis, ki je višji od zaslona ali od prostora nad tipkami (sistem štirih enačb, matrika), se pomanjša
  // namesto drsenja – kazalka in sproten izid ostaneta vidna, nevidni vnos pokrije ves zapis, tipke ostanejo cele.
  // Hitro (vsak pritisk): višina zapisa je sorazmerna faktorju, zato ena meritev pri trenutnem faktorju da novega;
  // prostor za tipke (keysNeed) se izmeri le ob spremembi velikosti.
  let keysNeed = 0;
  const INFO_H = 132; // graph.css .sc-info (stalna višina: tipke ne skačejo ob vsakem pritisku)
  const INFO_H_PN = 112; // graph.css .sc-pn .sc-info (telefon pokončno)
  // Podatki o zapisu v praznem delu zaslona (j, 27. 11.): po poglavju (analiza: 1. in 2. odvod, nedoločeni integral;
  // drugje razstavljeno …), za število prafaktorji in znanstveni zapis; računa se po premoru tipkanja (sci-info.js)
  let infoTimer = 0;
  let infoMore = false; // »Več«: vse vrstice v treh stolpcih namesto grafa (ostane do zaprtja)
  let infoRoom = false; // fitEntry: ali je nad zapisom prostor za podatke (sicer jih sploh ne računamo)
  let infoLast = { key: "", d: null }; // »Več« in ponoven izris ne računata znova
  // postavitev s podatki: široko ležeče (.sc-c) ali tablica pokončno (.sc-p), ne s pripetim oknom »Piši«
  const infoLayout = () => root.matches(".sc-c, .sc-p");
  const pisiDocked = () => root.matches(".sc-pisi-r, .sc-pisi-l, .sc-pisi-b");
  function scheduleInfo(text, r) {
    clearTimeout(infoTimer);
    const box = $(".sc-info");
    if (!r || !infoLayout() || pisiDocked()) {
      if (!text || !infoLayout()) box.hidden = true;
      else box.classList.add("sc-info-empty");
      return;
    }
    // stari podatki se takoj umaknejo (ne le zbledijo); prostor ostane, da se zapis in tipke ne premaknejo
    box.classList.add("sc-info-empty");
    infoTimer = setTimeout(() => renderInfo(text, r), 300);
  }
  let infoArgs = null; // zadnji izris podatkov (znova ob svežem slovarju)
  // stran s starejšim slovarjem od tega modula (i18n-osnova.js dopolniSlovar): napisi podatkov znova, ko pridejo
  if (typeof document !== "undefined")
    document.addEventListener("evklid:slovar", () => {
      if (infoArgs && root.isConnected && !$(".sc-info").hidden) renderInfo(...infoArgs);
    });
  function renderInfo(text, r) {
    const box = $(".sc-info");
    if (input.value !== text) return;
    infoArgs = [text, r];
    if (!infoRoom) return (box.hidden = true);
    const e = env();
    const key = JSON.stringify([text, profile, comma(), e.deg, e.grad, e.vars]);
    let d = infoLast.key === key ? infoLast.d : null;
    if (infoLast.key !== key) {
      try {
        d = infoFor(text, r, { profile, comma: comma(), env: e });
      } catch {}
      infoLast = { key, d };
    }
    if (!d) {
      if (box.hidden) return;
      return box.classList.add("sc-info-empty");
    }
    const svg = d.plot && !infoMore ? plotSvg(d.plot.fn, d.plot.roots, { env: env(), holes: d.plot.holes, period: d.plot.period, ghost: d.plot.ghost, shift: d.plot.shift, asym: d.plot.asym }) : "";
    const g = box.querySelector(".sc-info-g");
    g.hidden = !svg;
    const axis = svg ? axisLabel(d.plot, st.angle, st.funcs, comma()) : null; // stopinje ali radiani na osi x
    g.innerHTML = svg ? `${svg}${axis ? `<span class="sc-info-x">${esc(axis)}</span>` : ""}${opts.openGraph ? `<button type="button" class="ghost small sc-info-graf" aria-label="${esc(t("sc.infoOpenGraph"))}" title="${esc(t("sc.infoOpenGraph"))}">${icon("chart-spline")}<span>${esc(t("sc.infoOpenGraph"))}</span></button>` : ""}` : "";
    g.querySelector(".sc-info-graf")?.addEventListener("click", () => opts.openGraph(r.plot?.length ? r.plot : [`y = ${d.plot.fn}`]));
    const first = root.classList.contains("sc-pn") ? 2 : INFO_FIRST; // telefon: ključ nad vrednostjo, dve vrstici
    const rows = infoMore ? d.rows : d.rows.slice(0, first);
    const more = d.rows.length > first;
    const list = box.querySelector(".sc-info-rows");
    list.classList.toggle("sc-info-all", infoMore);
    list.innerHTML =
      rows.map((x) => `<div class="sc-info-row"><span class="sc-info-k">${esc(t(x.key))}</span><span class="sc-info-v">${x.tex ? texHtml(x.tex) : esc(t(x.text))}</span></div>`).join("") +
      (more ? `<button type="button" class="ghost small sc-info-more" aria-expanded="${infoMore}">${esc(t(infoMore ? "sc.infoLess" : "sc.infoMore"))}</button>` : "");
    list.querySelector(".sc-info-more")?.addEventListener("click", () => {
      infoMore = !infoMore;
      renderInfo(text, r);
      fitEntry();
    });
    box.classList.remove("sc-info-empty");
    if (box.hidden) {
      box.hidden = false;
      fitEntry();
    } else fitInfo();
  }
  // dolgi zapisi v vrsticah (odvod) se pomanjšajo na širino stolpca
  const fitInfo = () => {
    if (!root.classList.contains("sc-info-on")) return;
    const pn = root.classList.contains("sc-pn");
    for (const v of $(".sc-info").querySelectorAll(".sc-info-v")) {
      const kv = v.querySelector(".katex");
      if (!kv) continue;
      kv.style.fontSize = "";
      const base = parseFloat(getComputedStyle(kv).fontSize); // velikost brez pomanjšanja
      pomanjsaj(kv, v.clientWidth, () => v.scrollWidth);
      // telefon: ozek stolpec, dolge ničle (x₁ = k · 360°, x₂ = …) se pomanjšajo do 60 % osnove, ne le do 80 %
      if (pn && v.scrollWidth > v.clientWidth + 1) {
        const fs = parseFloat(getComputedStyle(kv).fontSize);
        kv.style.fontSize = `${Math.max(base * 0.6, fs * (v.clientWidth / v.scrollWidth) * 0.98).toFixed(2)}px`;
      }
    }
  };
  const fitEntry = () => {
    // pripeto okno »Piši« ima svojo mrežo (graph.css): zapis tam raste, zgodovina se skrči
    if (!root.classList.contains("sc-c") || pisiDocked()) {
      root.style.removeProperty("--sc-fit");
      if (!infoLayout() || pisiDocked()) return root.classList.remove("sc-info-on");
      // pokončno: zapis ostane kot je, podatki nad njim le, če zgodovini ostane vsaj 160 px
      const info = $(".sc-info");
      const on0 = root.classList.contains("sc-info-on") && !info.hidden;
      const pn = root.classList.contains("sc-pn");
      const ih = pn ? INFO_H_PN + 6 : INFO_H + 8; // višina in spodnji rob (graph.css)
      const base = $(".sc-entry").offsetHeight - (on0 ? ih : 0);
      infoRoom = root.clientHeight - $(".sc-bar").offsetHeight - $(".sc-keys").offsetHeight - base - ih >= (pn ? 80 : 160);
      root.classList.toggle("sc-info-on", !info.hidden && infoRoom && !!$(".sc-preview .katex"));
      return fitInfo();
    }
    const entry = $(".sc-entry");
    const prev = $(".sc-preview");
    const k = prev.querySelector(".katex");
    const s0 = parseFloat(root.style.getPropertyValue("--sc-fit")) || 1;
    const set = (s) => Math.abs(s - s0) > 0.004 && root.style.setProperty("--sc-fit", s.toFixed(3));
    if (!k) {
      root.classList.remove("sc-info-on");
      return set(1);
    }
    if (!keysNeed) {
      root.style.gridTemplateRows = "auto auto min-content"; // tipke v najmanjši višini (40 px)
      keysNeed = $(".sc-keys").offsetHeight;
      root.style.gridTemplateRows = "";
    }
    k.style.fontSize = ""; // širinski pomanjšaj (showEntry) znova po novem faktorju
    const avail = root.clientHeight - $(".sc-bar").offsetHeight - keysNeed;
    const pad = (cs) => (parseFloat(cs.paddingTop) || 0) + (parseFloat(cs.paddingBottom) || 0);
    // podatki (ničle, odvod, graf) nad zapisom le, če ostane dovolj prostora za zapis (110 px); zaslon tedaj do 42 %
    const info = $(".sc-info");
    infoRoom = Math.min(root.clientHeight * 0.42, avail) - pad(getComputedStyle(entry)) - INFO_H - 8 >= 110;
    const on = !info.hidden && infoRoom;
    root.classList.toggle("sc-info-on", on);
    const cs = getComputedStyle(entry);
    const max = Math.min(parseFloat(cs.maxHeight) || Infinity, avail);
    const room = max - pad(cs) - (on ? INFO_H + 8 : 0) - 2;
    fitInfo();
    const full = ($(".sc-line").offsetHeight + $(".sc-live").offsetHeight) / s0; // višina pri faktorju 1
    let s = full > 0 ? Math.max(0.3, Math.min(1, room / full)) : 1;
    set(s);
    pomanjsaj(k, prev.clientWidth, () => prev.scrollWidth);
    // KaTeX ni povsem sorazmeren (črte ulomkov, oklepaji): en popravek, če še vedno preliva
    if (s > 0.3 && entry.scrollHeight > entry.clientHeight + 1) {
      root.style.setProperty("--sc-fit", (s = Math.max(0.3, s * (entry.clientHeight / entry.scrollHeight) * 0.97)).toFixed(3));
      pomanjsaj(k, prev.clientWidth, () => prev.scrollWidth);
    }
  };
  // layout spremeni postavitev (vrstice mreže, --sc-fit, sc-info-on), kar lahko spremeni velikost opazovanega root: v
  // isti sličici je WebKit to javil kot napako »ResizeObserver loop completed with undelivered notifications« (CI #1285,
  // #1291: PR-ja, test/tipka-v-rezi.test.js). Zato v naslednji sličici in le enkrat na sličico.
  let layoutRaf = 0;
  if (typeof ResizeObserver === "function")
    new ResizeObserver(() => {
      if (!layoutRaf)
        layoutRaf = requestAnimationFrame(() => {
          layoutRaf = 0;
          layout();
        });
    }).observe(root);
  // velikost pisave (predlog 10): nastavljena pred prvo postavitvijo; ob spremembi (tudi v Grafičnem) znova izmeri tipke
  uporabiPisavo();
  window.addEventListener("evklid:kalkPisava", () => {
    // zapis in zgodovina se znova prilagodita širini (pomanjsaj nastavi velikost v px)
    showEntry();
    renderHistory(false);
    if (!layoutRaf)
      layoutRaf = requestAnimationFrame(() => {
        layoutRaf = 0;
        layout();
      });
  });
  // prva postavitev takoj (pregled #1297): sicer bi se prva sličica izrisala brez sc-c, --sc-h …
  if (root.isConnected) layout();
  // ob vsaki spremembi zapisa ali izida (tipkanje, =, napaka); slog na root ni opazovan, zato brez zanke
  if (typeof MutationObserver === "function") new MutationObserver(fitEntry).observe($(".sc-entry"), { childList: true, subtree: true, characterData: true });
  // odprto, zaprto ali prestavljeno okno »Piši« (pisi.js menja razrede sc-pisi-*): znova prilagodi
  let pisiCls = "";
  if (typeof MutationObserver === "function")
    new MutationObserver(() => {
      const c = root.className.match(/sc-pisi-\w+/g)?.join(" ") || "";
      if (c !== pisiCls) (pisiCls = c), (keysNeed = 0), fitEntry();
    }).observe(root, { attributes: true, attributeFilter: ["class"] });
  const varsBar = $(".sc-vars");

  // --- tipkovnica ---
  const keyHtml = (k, cls) => {
    const label = KEY_LABEL[k[1]] ? ` aria-label="${esc(t(KEY_LABEL[k[1]]))}" title="${esc(t(KEY_LABEL[k[1]]))}"` : "";
    const c = [cls, k[1] === "#eq" ? "eq" : "", k[1] === "#ac" || k[1] === "#del" ? "warn" : "", k[1] === "#2nd" ? "second" : "", k[1] === "#more" ? "more" : "", /^[0-9]$/.test(k[1]) || k[1] === "#dec" ? "digit" : ""].filter(Boolean).join(" ");
    return `<button type="button" class="sc-key ${c}" data-ins="${esc(k[1])}"${k[3] ? ` data-ins2="${esc(k[3])}" data-l1="${esc(k[0])}" data-l2="${esc(k[2])}"` : ""}${label}${k[1] === "#more" || k[1] === "#units" ? ' aria-expanded="false"' : ""}>${k[1] === "#dec" ? (comma() ? "," : ".") : esc(k[0])}</button>`;
  };
  // funkcijske tipke po poglavju, iz katerega je kalkulator odprt (tipke-poglavja.js)
  let profile = null;
  function renderFn() {
    profile = chapterProfile(opts.chapter?.());
    const box = $(".sc-fn");
    box.dataset.profile = profile || "";
    // tipka »Enote« (fizika, kemija): napis v jeziku vmesnika, 2nd je pretvorba →
    box.innerHTML = adaptKeys(FN_KEYS, profile)
      .map((k) => (k[1] === "#units" ? [t("sc.unitsKey"), ...k.slice(1)] : k))
      .map((k) => keyHtml(k, "fn"))
      .join("");
  }
  renderFn();
  $(".sc-num").innerHTML = `<div class="sc-arrows">${ARROW_KEYS.map((k) => keyHtml(k, "arrow")).join("")}</div>${NUM_KEYS.map((k) => keyHtml(k, "n")).join("")}`;

  function setSecond(on) {
    second = on;
    root.classList.toggle("sc-2nd", on);
    root.querySelector(".sc-key.second").setAttribute("aria-pressed", String(on));
    root.querySelectorAll(".sc-key[data-ins2]").forEach((b) => (b.textContent = on ? b.dataset.l2 : b.dataset.l1));
  }

  // --- vnos ---
  const OPS = /^[+×÷^²³⁻!%−→]/;
  // o.replace: vnos zamenja vrstico (formula iz zbirke); o.hint: namig pod vrstico, kaj storiti z njo
  // o.angle: formula s koti v radianih (sin ω t) preklopi kalkulator v RAD
  // Lastna razveljavitev (Ctrl+Z, Ctrl+Shift+Z, Ctrl+Y, »razveljavi« na telefonu): vnos se spreminja tudi s kodo
  // (⌫, tipke na zaslonu), kar sistemsko razveljavitev pokvari ali izbriše (pregled #945: prazno polje v Firefoxu,
  // kazalec na napačnem mestu). Stanje je besedilo in kazalec PRED spremembo; zapiše ga update() ob vsaki spremembi.
  const undo = { back: [], fwd: [], cur: { v: "", p: 0 } };
  function record() {
    const v = input.value;
    const p = input.selectionStart ?? v.length;
    if (v === undo.cur.v) {
      undo.cur.p = p;
      return;
    }
    undo.back.push(undo.cur);
    if (undo.back.length > 200) undo.back.shift();
    undo.fwd = [];
    undo.cur = { v, p };
  }
  function history(dir) {
    const from = dir < 0 ? undo.back : undo.fwd;
    const to = dir < 0 ? undo.fwd : undo.back;
    if (!from.length) return;
    to.push({ v: input.value, p: input.selectionStart ?? input.value.length });
    undo.cur = from.pop();
    input.value = undo.cur.v;
    input.setSelectionRange(undo.cur.p, undo.cur.p);
    recall = -1;
    update();
  }
  function insert(text, o = {}) {
    if (input.value === undo.cur.v) undo.cur.p = input.selectionStart ?? input.value.length;
    if (o.replace) input.value = "";
    if (o.angle && ANGLES.includes(o.angle) && st.angle !== o.angle) {
      st.angle = o.angle;
      save();
      syncBar();
    }
    let ins = text;
    // po izračunu: operator nadaljuje z rezultatom (Ans)
    if (!input.value && OPS.test(ins) && st.history.length) ins = `Ans${ins}`;
    // izbira, ki zajame le del imenovane predloge, se razširi na celo predlogo (ne ostane »;0;1)«); oklepaj, ki bi
    // ostal brez para, ostane (AUDIT-039)
    let cur = input.value;
    let s = input.selectionStart ?? cur.length;
    {
      const b = input.selectionEnd ?? s;
      if (s !== b) {
        const d = deleteSpan(cur, s, b);
        cur = d.text;
        s = d.pos;
      }
    }
    // odprt oklepaj tipke se zapre pred ločilom zunanje predloge; tipka predloge, ki bi pokvarila zapis ali reže
    // zunanje predloge (∫(|;0;1) + xʸ), se ne zgodi (AUDIT-067)
    // varovalo velja za tipke kalkulatorja; besedilo od zunaj (formula iz zbirke, »Uporabi v računu« z grafa) gre noter
    // kot prej, le odprt oklepaj se zapre pred ločilom
    // »)« brez odprtega oklepaja (2+3 nato »)«): zapis bi bil le besedilo in Izračunaj napaka, zato tipka ne gre
    if (ins === ")" && !o.ext && !o.replace && cur[s] !== ")" && !openGroup(cur, s)) return refused();
    const r = o.ext || o.replace ? insertKey(cur, s, ins) : pressKey(cur, s, ins, env(), {
      check: (tex) => {
        try {
          izrisi(tex, { napaka: "vrzi", zaupaj: TRUST });
          return true;
        } catch {
          return false;
        }
      },
    });
    if (!r) return refused();
    input.value = r.text;
    const pos = r.pos;
    input.setSelectionRange(pos, pos);
    recall = -1;
    if (o.replace) fromFormula = namesIn(input.value);
    update();
    if (o.hint) {
      const live = $(".sc-live");
      live.className = "sc-live muted";
      live.innerHTML = `<span class="sc-live-hint">${esc(o.hint)}</span>`;
    }
  }
  // tipka, ki se tu ne more zgoditi (; v sin(x), x² na začetku meje …): kratek tresljaj vrstice in sporočilo v
  // aria-live, da ni videti, kot da tipka ne dela (AUDIT-071)
  function refused() {
    showEntry();
    const live = $(".sc-live");
    live.className = "sc-live muted";
    live.innerHTML = `<span class="sc-live-hint">${esc(t("sc.keyRefused"))}</span>`;
    const box = $(".sc-entry");
    box?.classList.remove("sc-zavrni");
    void box?.offsetWidth; // ponovni začetek animacije ob ponovljeni tipki
    box?.classList.add("sc-zavrni");
    setTimeout(() => box?.classList.remove("sc-zavrni"), 400);
  }
  // ⌫ (zaslonska in strojna tipka) in Delete: ime funkcije, ukaz in predloga gredo kot celota (sci-vnos.js, AUDIT-004)
  function edit(fn) {
    const s = input.selectionStart ?? input.value.length;
    const e = input.selectionEnd ?? s;
    if (input.value === undo.cur.v) undo.cur.p = s; // razveljavitev vrne kazalec sem (selectionchange je lahko še na poti)
    // varovalo: brisanje, po katerem se zapis ne bi izrisal, se ne zgodi (AUDIT-034)
    const ok = (x) => {
      try {
        return !!entryBase(x, env())?.ok;
      } catch {
        return false;
      }
    };
    const r = fn(input.value, s, e, { ok });
    if (!r.text.trim()) r.text = r.pos = ""; // ostali presledki (»∑_(n=1)^(5) « brez predloge) niso vnos
    r.pos = Math.min(Number(r.pos) || 0, r.text.length);
    const changed = r.text !== input.value;
    if (changed) replaceText(r.text);
    input.setSelectionRange(r.pos, r.pos);
    if (changed) {
      recall = -1;
      update();
    } else showEntry();
  }
  const replaceText = (next) => (input.value = next);
  const del = () => edit(backspace);
  const delForward = () => edit(deleteForward);
  // ◀ ▶: na naslednje mesto kazalca v zapisu (iz integranda v mejo, čez ime funkcije), ne za en znak
  function move(d) {
    if (entry.text !== input.value) showEntry();
    const s = input.selectionStart ?? input.value.length;
    // ▶ na koncu, ko je oklepaj še odprt (sin(x| – zaklepaj je le narisan): kazalec gre čez zaklepaj, ta pride v vnos
    // Le kadar v zapisu ni nobenega mesta več. Pri ∫(x;0;1| je konec besedila zgornja meja, ▶ gre v integrand in iz
    // njegovega konca (ne konca besedila) čez narisan zaklepaj: kazalec na konec, zaklepaj v vnos (AUDIT-112).
    const p = stepCaret(entry.base, input.value, s, d);
    const n = input.value.length;
    const g = d > 0 && p === s && input.selectionEnd === s ? openGroup(input.value, n) : null;
    if (g?.ch === "(" && !g.closed && n > g.o + 1 && (s === n || s > g.o)) {
      input.setSelectionRange(n, n);
      return insert(")"); // prazen oklepaj (√(|) ostane odprt
    }
    input.setSelectionRange(p, p);
    showEntry();
  }

  // ▲ ▼: mesto kazalca nad/pod trenutnim v izrisu (števec ↔ imenovalec, osnova ↔ eksponent, meje ∫ ∑, vrstice
  // matrike); kjer ga ni (ali v prazni vrstici), prejšnji vnosi kot na pravem kalkulatorju
  function vert(d, quiet) {
    // med listanjem po prejšnjih računih ▲ ▼ listata naprej (ne v ulomek priklicanega vnosa); urejanje recall ponastavi
    const p = d && recall < 0 && input.value && entry.base?.ok ? vertStop(d) : null;
    if (p != null) {
      input.setSelectionRange(p, p);
      return showEntry();
    }
    recallStep(d, quiet);
  }
  // začeti vnos se ne izgubi: ▼ za zadnjim prejšnjim vnosom ga vrne
  let draft = "";
  function recallStep(d, quiet) {
    const n = st.history.length;
    if (!n || (d > 0 && recall < 0)) return input.value && !quiet && refused(); // strojna tipka brez tresljaja
    if (recall < 0) draft = input.value;
    recall = d < 0 ? (recall < 0 ? n - 1 : Math.max(0, recall - 1)) : recall + 1;
    if (recall >= n) recall = -1;
    input.value = recall >= 0 ? st.history[recall].text : draft;
    input.setSelectionRange(input.value.length, input.value.length);
    update();
  }
  // mesto v smeri d (−1 gor, 1 dol): le znotraj iste dvodimenzionalne zgradbe (iz števca ne v vrstico za ulomkom)
  function vertStop(d) {
    if (entry.text !== input.value) showEntry();
    const prev = $(".sc-preview");
    const cur = input.selectionStart ?? input.value.length;
    const shown = prev.innerHTML;
    const caret = prev.querySelector(".sc-caret")?.getBoundingClientRect();
    let best = null;
    try {
      prev.innerHTML = entryHtml(stopsTex(entry.base));
      const pts = [...prev.querySelectorAll("[data-evk-p]")].map((el) => {
        const b = (el.querySelector(".katex-rule, .rule") || el).getBoundingClientRect();
        return { el, p: Number(el.dataset.evkP), x: b.left, y: (b.top + b.bottom) / 2 };
      });
      let o = pts.find((q) => q.p === cur);
      if (!o && caret) o = pts.reduce((a, q) => (!a || Math.hypot(q.x - caret.left, q.y - (caret.top + caret.bottom) / 2) < Math.hypot(a.x - caret.left, a.y - (caret.top + caret.bottom) / 2) ? q : a), null);
      if (o) {
        for (const q of pts) {
          const tier = q.p !== o.p && (d < 0 ? q.y < o.y - 2 : q.y > o.y + 2) ? stacked(o.el, q.el, prev) : 0;
          if (!tier) continue;
          // najprej druga vrstica istega sklada (spodnja → zgornja meja ∫), nato vstop, nato izstop
          const s = tier * 1e4 + Math.abs(q.x - o.x) + 0.5 * Math.abs(q.y - o.y);
          if (!best || s < best.s) best = { s, p: q.p };
        }
      }
    } catch {}
    prev.innerHTML = shown;
    return best && Number.isFinite(best.p) ? best.p : null;
  }
  // a → b je navpičen korak: oba v različnih vrsticah istega navpičnega sklada (ulomek, meje, matrika), ali b v
  // potenci/indeksu, a zunaj nje (x| → x^|), ali iz potence/indeksa nazaj na osnovo; ne iz števca v vrstico za ulomkom
  function stacked(a, b, top) {
    const up = (el) => {
      const out = [];
      for (let x = el; x && x !== top; x = x.parentElement) out.push(x);
      return out;
    };
    const pa = up(a);
    const pb = up(b);
    const lca = pa.find((x) => pb.includes(x));
    if (!lca) return false;
    const below = (path) => path.slice(0, path.indexOf(lca));
    const va = below(pa).filter((x) => x.classList.contains("vlist"));
    const vb = below(pb).filter((x) => x.classList.contains("vlist"));
    if (lca.classList.contains("vlist") || lca.closest(".vlist-r") === lca) return 1; // vrstici istega sklada
    if (vb.length && !va.length) return 2; // v potenco, indeks, mejo
    if (va.length && !vb.length && below(pa).some((x) => x.classList.contains("msupsub"))) return 3; // iz potence na osnovo
    return 0;
  }

  // Vrstica je formula iz zbirke (insert z replace): njene črke so neznanke, zato shranjene spremenljivke z istim
  // imenom (F = 6 iz prejšnjega računa, spomin M) ne veljajo, dokler je ne izračunaš ali pobrišeš.
  let fromFormula = null;
  let writer = null; // okno »Piši« (spodaj, opts.readInk)
  let inkText = null; // vnos, ki ga je postavilo branje pisave (ob spremembi opomba »prebrano« izgine)
  const vars = () => (fromFormula ? Object.fromEntries(Object.entries(st.vars).filter(([n]) => !fromFormula.has(n))) : st.vars);
  const env = () => ({ vars: vars(), funcs: st.funcs, ans: st.ans, ansPribl: !!st.ansPribl, ...(st.ansUnit ? { ansUnit: st.ansUnit } : {}), deg: st.angle === "deg", grad: st.angle === "grad", comma: comma() });
  // M(H2SO4) v vnosu je molska masa (public/graph/molska.js): fn dobi vnos s spremenljivkami namesto M(…)
  // (pot je v sci-vnos.js, da lep zapis vnosa in predogled uporabljata isto)
  const withChem = (text, fn, extra) => withChemEnv(text, fn, env(), extra);
  // črke v vrstici (neznanke formule), brez M(…)
  const namesIn = (text) => {
    const src = chemSub(text)?.text ?? text;
    return new Set(src.split("=").flatMap((p) => evaluate(p, { vars: {}, funcs: st.funcs })?.error?.info?.names || []));
  };
  const fmt = (v) => formatNumber(v, { mode: st.format, comma: comma() });

  // »dvojna rešitev«, »trojna rešitev«, »4-kratna rešitev« v jeziku vmesnika
  const multText = (m) => (m === 2 ? t("sc.mult.2") : m === 3 ? t("sc.mult.3") : t("sc.mult.n", { n: m }));
  // število v navadnem besedilu (sporočilo, ne TeX): 8 mest, decimalna vejica, pravi minus
  const plainNum = (v) => String(Number(v.toPrecision(8))).replace(".", comma() ? "," : ".").replace("-", "−");
  function errorText(e) {
    const names = (e.info?.names || []).join(", ");
    switch (e.code) {
      case "notReal": // √(−1), ln(−1): kompleksna vrednost namesto »npr. deljenje z 0« (AUDIT-051)
        return t("sc.notReal", { z: complexText(e.info) });
      case "missing":
        return t("gc.errMissing", { names });
      // enote (scicore.js evaluateUnits)
      case "unitMismatch":
        return t("sc.errUnitMismatch");
      case "unitConvert":
        return e.info.from ? t("sc.errUnitConvert", { from: e.info.from, to: e.info.to }) : t("sc.errUnitConvertNone", { to: e.info.to });
      case "unitTemp":
        return t("sc.errUnitTemp");
      case "unitCalcOnly":
        return t("sc.errUnitCalcOnly");
      case "unitPower":
        return t("sc.errUnitPower");
      case "unitFunc":
        return t("sc.errUnitFunc");
      case "unitTarget":
        return t(e.info?.typed ? "sc.errUnitTyped" : "sc.errUnitTarget"); // natipkana pretvorba (AUDIT-248)
      case "unitUnknown":
        return t("sc.errUnitUnknown", { u: e.info.u });
      case "char":
        return t("gc.errChar", { ch: e.info.ch });
      case "unknownFn":
        return t("gc.errChar", { ch: e.info.f });
      case "notCalc":
        return t("sc.errEquation");
      case "sumLimit":
        return t("sc.errSumLimit");
      case "sumDiverge":
        return t(e.info?.prod ? "sc.errProdDiverge" : "sc.errSumDiverge");
      case "sumUnknown":
        return t("sc.errSumUnknown");
      case "ncrK":
        return t("sc.errNcrK", { f: e.info.f || "nCr" });
      case "intDiverge":
      case "intUndefined":
      case "intUnknown":
      case "intTimeout": {
        const [key, p] = integralErrorKey(e);
        return t(key, p.pv !== undefined ? { pv: plainNum(p.pv) } : p);
      }
      case "polInside":
        return t("sc.errPolInside");
      case "arity":
        return t("gc.errArity", { ex: arityExample(e.info, ";") });
      case "vecMix":
      case "vecOp":
        return t("sc.errVec");
      case "undef":
        return t("sc.errUndefined");
      case "noDeriv": {
        // levi in desni odvod se ne ujemata (|x| pri 0) ali funkcija tu ni zvezna (AUDIT-018)
        const { left, right } = e.info || {};
        if (Number.isFinite(left) && Number.isFinite(right)) return t("sc.errNoDerivLR", { left: fmt(left).text, right: fmt(right).text });
        return t("sc.errNoDeriv");
      }
      case "noDerivDomain":
        return t("sc.errNoDerivDomain");
      case "casUnsupported":
      case "casEquation":
      case "casNeedEq":
        return t(`sc.cas.${e.code.slice(3).toLowerCase()}`);
      case "casBig":
        return t("sc.cas.big");
      case "casUnverified":
        return t("sc.cas.unverified");
      case "casDegree":
        return t("sc.cas.degree", { v: e.info.v });
      case "casVar":
        return t("sc.cas.var", { v: e.info.v });
      case "casIrrational":
        return t("sc.cas.irrational");
      case "casEmpty":
        return t("sc.cas.empty");
      case "casSingular":
        return t("sc.cas.singular");
      case "casMatrix":
        return t("sc.cas.matrix");
      case "casIntegral":
        return t("sc.cas.integral");
      case "casLimit":
        return t("sc.cas.limit");
      case "casTaylor":
        return t("sc.cas.taylorFail");
      case "casTaylorN":
        return t("sc.cas.taylorN", { max: e.info.max ?? 10 });
      case "casPoint":
        return t("sc.cas.point");
      case "casVarName":
        return t("sc.cas.varName");
      case "other":
        return t("gc.errOther");
      default:
        return t("gc.errSyntax");
    }
  }

  // Celo število nad 2⁵³ (AUDIT-050): do 40 mest vse števke s presledki po tri (»=«), daljše ali brez točnih števk
  // »≈« in zaokroženo. 10²⁰ ostane 1·10²⁰ (zaokroženi zapis je že točen).
  const BIG_DIGITS = 40;
  const bigShown = (e) => {
    if (!e.big && !e.bigApprox) return null;
    const digits = e.big?.replace("-", "");
    if (digits && digits.replace(/0+$/, "").length <= 10) return null;
    if (digits && digits.length <= BIG_DIGITS && st.format === "auto") return { rel: "=", tex: groupTex(e.big) };
    return { rel: "\\approx", tex: fmt(e.value).tex };
  };
  const groupTex = (s) => `${s.startsWith("-") ? "-" : ""}${s.replace("-", "").replace(/\B(?=(\d{3})+(?!\d))/g, "\\,")}`;
  // rezultat (TeX za vrednost) po trenutni obliki zapisa
  function valueTex(v, approx) {
    const f = fmt(v);
    if (st.format !== "auto" || approx) return f.tex;
    const ex = exactTex(v);
    const mix = ex && ex.startsWith(v < 0 ? "-\\frac" : "\\frac") ? mixedTex(v) : null;
    return `${ex ? `${ex} ${mix ? `= ${mix} ` : ""}\\approx ` : ""}${f.tex}`;
  }
  const complexTex = (re, im) => {
    if (!im) return fmt(re).tex;
    const b = Math.abs(im) === 1 ? "" : fmt(Math.abs(im)).tex;
    return `${re ? `${fmt(re).tex} ${im < 0 ? "-" : "+"} ` : im < 0 ? "-" : ""}${b}${/\\cdot/.test(b) ? "\\,\\cdot\\," : ""}i`;
  };

  // Rezultat analize → vnos v zgodovino (vse, kar potrebujemo za prikaz, brez funkcij)
  function entryOf(text, r) {
    const c = comma();
    const e = { text, tex: r.tex, kind: r.kind };
    if (r.plot?.length) e.plot = r.plot;
    switch (r.kind) {
      case "value":
        e.value = r.value;
        if (r.assign) e.assign = r.assign;
        if (r.approx) e.approx = true;
        if (r.est) e.est = true;
        if (r.precision) e.note = { key: "sc.precision" }; // AUDIT-049: navadnih 16 mest ni bilo dovolj
        if (r.big) e.big = r.big; // AUDIT-050: točne števke celega števila nad 2⁵³
        if (r.bigApprox) e.bigApprox = true;
        if (r.unit) e.unit = r.unit.sym; // 5,3 km (enote)
        break;
      case "complex":
        e.re = r.re;
        e.im = r.im;
        break;
      case "solve":
        e.res = solutionTex(r, c, st.format, multText);
        e.r = pick(r, ["v", "roots", "complex", "exact", "all", "none", "deg", "grad", "approx", "searched", "rex", "forms", "noPi", "mult", "cmult", "runc", "cerr", "cex", "vx", "gx", "minDec", "xf"]);
        if (r.interval) e.note = { key: "sc.onePeriod", tex: r.interval };
        if (r.sampled || r.searched) e.note = r.searched ? { key: "sc.searchMiss", tex: r.searched } : { key: "sc.searchPartial" };
        if (!r.roots.length && r.complex?.length) e.note = { key: "sc.noReal" };
        if (r.all && r.cond) e.note = { key: "sc.cas.cond", tex: r.cond }; // x ∈ ℝ, velja za x ≠ 2 (AUDIT-048)
        e.steps = true;
        if (r.roots.length) [e.first, e.firstPribl] = [r.roots[0], !!(r.xf?.[0] && stran(r.xf[0], r.roots[0]))]; // točna ≠ double
        break;
      case "ineq":
        e.res = intervalsTex(r, c, st.format);
        e.r = pick(r, ["v", "intervals", "exactEndpoints"]); // ±∞ se v JSON shrani kot null
        if (r.interval) e.note = { key: "sc.onePeriod", tex: r.interval };
        if (r.cond) e.note = { key: "sc.cas.cond", tex: r.cond };
        e.steps = true;
        break;
      case "system":
        if (r.values) {
          e.res = systemTex(r, c, st.format);
          e.r = pick(r, ["unknowns", "values"]);
          e.steps = true;
        } else e.note = { key: r.none ? "sc.sysNone" : "sc.sysMany" };
        break;
      case "bool":
        e.value = r.value ? 1 : 0;
        break;
      case "pair":
        // Pol/Rec: dva rezultata, vsak v svojem delu (r = …, θ = …)
        e.res = r.items.map((x) => `${x.name} = ${valueTex(x.v)}${x.angle ? ANGLE_SUP[r.grad ? "grad" : r.deg ? "deg" : "rad"] : ""}`).join(",\\quad ");
        e.first = r.items[0].v;
        break;
      case "deriv":
        e.res = r.resTex;
        e.steps = true;
        break;
      case "func":
        e.name = r.name;
        e.param = r.param;
        e.note = { key: "sc.funcSaved", name: `${r.name}(${r.param})`, fn: r.name };
        break;
      case "plot":
        e.note = { key: r.nonlinear ? "sc.nonlinear" : "sc.twoVars" };
        break;
      case "expr":
        e.note = { key: "sc.exprHint", name: r.v };
        if (r.cas) e.cas = true;
        if (r.v) e.ana = r.v; // nedoločeni integral in Taylorjev polinom
        break;
      case "sym":
        e.cas = true;
        e.note = { key: "sc.cas.symHint" };
        break;
      case "symeq":
        e.note = { key: "sc.cas.eqHint" };
        break;
      case "cas":
        e.op = r.op;
        e.res = r.resTex;
        if (r.approx) e.approx = true;
        if (r.none && r.op === "limit") e.none = true; // limita ne obstaja (pri reši je none prazna množica)
        if (r.cond) e.note = { key: "sc.cas.cond", tex: r.cond };
        else if (r.rad) e.note = { key: "sc.cas.radians" };
        else if (r.same) e.note = { key: "sc.cas.taylorSame" }; // polinom okoli 0: rezultat je isti polinom
        if (r.steps) {
          e.steps = true;
          e.stepsText = r.inner;
        }
        break;
    }
    if (r.solveFor?.length) e.solveFor = r.solveFor.slice(0, 6);
    return e;
  }

  const pick = (o, keys) => Object.fromEntries(keys.filter((k) => o[k] !== undefined).map((k) => [k, o[k]]));
  // Rešitev po trenutni obliki zapisa (po menjavi oblike se osveži tudi starejša zgodovina);
  // vnosi brez »r« (shranjeni pred to različico) obdržijo shranjeni zapis.
  function resTex(e) {
    const r = e.r;
    if (!r) return e.res || "";
    try {
      const c = comma();
      if (e.kind === "solve") return solutionTex({ complex: [], ...r }, c, st.format, multText);
      if (e.kind === "ineq") return intervalsTex({ ...r, intervals: r.intervals.map((i) => ({ ...i, lo: i.lo ?? -Infinity, hi: i.hi ?? Infinity })) }, c, st.format);
      if (e.kind === "system") return systemTex(r, c, st.format);
    } catch {}
    return e.res || "";
  }

  function resultHtml(e) {
    const icon2 = (n) => icon(n);
    switch (e.kind || "value") {
      case "value": {
        const d = e.dms ? dmsOf(e.value, { comma: comma() }) : null;
        const big = bigShown(e);
        if (big) return texHtml(`${e.assign ? `${e.assign} ` : ""}${big.rel} ${big.tex}`);
        if (e.unit) return texHtml(`${e.est ? "\\approx" : "="} ${fmt(e.value).tex}${unitResultTex(e.unit)}`);
        return texHtml(`${e.assign ? `${e.assign} ` : ""}${e.est ? "\\approx" : "="} ${d ? `${fmt(e.value).tex} = ${d.tex}` : valueTex(e.value, e.approx)}`);
      }
      case "complex":
        return texHtml(`= ${complexTex(e.re, e.im)}`);
      case "bool":
        return `<span class="sc-bool ${e.value ? "ok" : "no"}">${icon2(e.value ? "check" : "x")}${esc(t(e.value ? "sc.true" : "sc.false"))}</span>`;
      case "deriv":
        return texHtml(`= ${e.res}`);
      case "cas": {
        if (e.none) return `<span class="sc-none">${esc(t("sc.cas.limitNone"))}</span>`;
        if (e.op !== "solve") return texHtml(`${e.approx ? "\\approx" : "="} ${matBreak(e.res)}`);
        const parts = String(e.res || "").split(",\\quad ").filter(Boolean);
        return `<span class="sc-parts">${parts.map((x) => `<span>${texHtml(x)}</span>`).join("")}</span>`;
      }
      case "solve":
      case "system":
      case "pair": {
        // vsaka rešitev posebej, da se na ozkem zaslonu prelomi med rešitvami, ne sredi njih
        const parts = String(resTex(e)).split(",\\quad ").filter(Boolean);
        return parts.length ? `<span class="sc-parts">${parts.map((x) => `<span>${texHtml(x)}</span>`).join("")}</span>` : "";
      }
      case "ineq":
        return resTex(e) ? texHtml(resTex(e)) : "";
      default:
        return "";
    }
  }
  function noteHtml(e) {
    if (!e.note) return "";
    const txt = esc(t(e.note.key, { name: e.note.name || "", fn: e.note.fn || "" }));
    // »Velja za … ≠ 0«: dolg pogoj se prelomi pri + ali −, nikoli tik za ≠ (sicer ostane 0 sama v vrstici)
    const cond = e.note.tex ? String(e.note.tex).replace(/(\\ne|\\neq|\\ge|\\le|>|<)(?![a-z])\s*/g, "$1\\nobreak ") : "";
    return `<div class="sc-h-note muted">${txt}${cond ? ` ${texHtml(cond)}` : ""}</div>`;
  }

  // sproti: lep zapis izraza in predogled rezultata
  // Vnos je viden samo kot lep zapis s kazalcem (sci-vnos.js); surovo polje je neviden (graph.css).
  // Zapis brez kazalca se izračuna enkrat na besedilo (update); premik kazalca le vstavi kazalec v isti TeX.
  let entry = { text: null, base: null };
  const entryHtml = (tex) => izrisi(tex, { zaupaj: TRUST });
  function showEntry(r) {
    const prev = $(".sc-preview");
    const text = input.value;
    if (entry.text !== text || r !== undefined) {
      let base = null;
      try {
        // isti TeX kot predogled: že izračunan r za celo besedilo, sicer dokončano besedilo po isti poti (env)
        base = entryBase(text, env(), (s) => (s === text && r && !r.error && r.tex ? r.tex : liveTex(s, env())));
      } catch {}
      entry = { text, base };
    }
    let tex = null;
    try {
      tex = caretTex(entry.base, input.selectionStart ?? text.length);
    } catch {}
    prev.innerHTML = tex ? entryHtml(tex) : "";
    speak(tex);
    // dolg vnos se najprej malo pomanjša (do 80 %); šele nato se pomika, kazalec pa ostane viden
    const k = prev.querySelector(".katex");
    if (!k) return;
    pomanjsaj(k, prev.clientWidth, () => prev.scrollWidth);
    const c = prev.querySelector(".sc-caret");
    if (c && prev.scrollWidth > prev.clientWidth + 1) {
      const pr = prev.getBoundingClientRect(), cr = c.getBoundingClientRect();
      if (cr.left < pr.left + 8) prev.scrollLeft -= pr.left + 8 - cr.left;
      else if (cr.right > pr.right - 8) prev.scrollLeft += cr.right - pr.right + 8;
    }
  }
  // bralnik zaslona: opis matematike namesto surovega vnosa (AUDIT-040), z besedami v jeziku vmesnika
  const sayWords = () => Object.fromEntries(t("sc.say.words").split("|").map((w, i) => [SAY_WORDS[i], w.trim()]));
  const sayGreek = () => Object.fromEntries(t("sc.say.greek").split("|").map((w, i) => [SAY_GREEK[i], w.trim()]));
  function speak(tex) {
    const el = $(".sc-say");
    if (!el) return;
    let txt = "";
    try {
      txt = tex && window.katex?.__parse ? texSpeech(tex, { say: (k, v) => t(`sc.say.${k}`, v), words: sayWords(), greek: sayGreek(), parse: window.katex.__parse }) : "";
    } catch {}
    if (el.textContent !== txt) el.textContent = txt;
  }
  // Dotik na lep zapis: položaj v besedilu iz izrisa (merilne točke na vseh mestih kazalca), ne iz prosojnega polja.
  function caretFromPoint(x, y) {
    const prev = $(".sc-preview");
    if (!entry.base?.ok || entry.text !== input.value) return input.value.length;
    const shown = prev.innerHTML;
    let best = null;
    try {
      // izris z merilnimi točkami je lahko nekoliko širši (točka ob \left| doda tanek presledek, ||x|−1| ~13 px):
      // dotik prevedemo z znakov prikazanega izrisa na iste znake v izrisu s točkami (AUDIT-048)
      const from = glyphBoxes(prev);
      prev.innerHTML = entryHtml(stopsTex(entry.base));
      x = mapX(x, from, glyphBoxes(prev));
      // AUDIT-115: dotik na ime operatorja (lim, sin, log): leva polovica pred ime, desna za odpiralo v telo. Brez tega je
      // pri »lim« zmagala točka v spodnji meji (x→|0), ki je skoraj točno pod črko »m«.
      const word = opWordAt(prev, x, y);
      if (word) {
        const left = [...prev.querySelectorAll("[data-evk-p]")]
          .map((el) => ({ p: Number(el.dataset.evkP), b: (el.querySelector(".katex-rule, .rule") || el).getBoundingClientRect() }))
          .filter((c) => c.b.left <= word.left + 2 && c.b.bottom >= word.top && c.b.top <= word.bottom)
          // v vrstici imena (navpično najbližje sredini imena), ne v meji pod njim (x→0 pri lim), nato najbolj desno
          .sort((a, b) => Math.abs(cy(a.b) - cy(word)) - Math.abs(cy(b.b) - cy(word)) || b.b.left - a.b.left)[0];
        // le, ko je točka res na začetku imena (»2·sin(x)«: pred · ni točke ob imenu; tedaj stara pot, pregled #1276)
        if (left && openerLen(entry.base.raw, left.p) > 0) {
          const after = left.p + openerLen(entry.base.raw, left.p);
          const inBody = x > (word.left + word.right) / 2 && after > left.p && prev.querySelector(`[data-evk-p="${after}"]`);
          prev.innerHTML = shown;
          return inBody ? after : left.p;
        }
      }
      for (const el of prev.querySelectorAll("[data-evk-p]")) {
        // okvir same merilne črte (0,4 em nad osnovnico), ne vrstice okoli nje: vrstici števca in imenovalca se prekrivata
        const b = (el.querySelector(".katex-rule, .rule") || el).getBoundingClientRect();
        const dy = y < b.top ? b.top - y : y > b.bottom ? y - b.bottom : 0;
        // tudi oddaljenost od navpične sredine točke: pred ∫ in na začetku spodnje meje sta skoraj na istem x,
        // dotik v višini vrstice je pred ∫, dotik nižje je v meji (AUDIT-003)
        const d = Math.abs(x - b.left) + 2 * dy + 0.25 * Math.abs(y - (b.top + b.bottom) / 2);
        if (!best || d < best.d) best = { d, p: Number(el.dataset.evkP) };
      }
    } catch {}
    prev.innerHTML = shown;
    return best && Number.isFinite(best.p) ? best.p : input.value.length;
  }
  const cy = (b) => (b.top + b.bottom) / 2;
  // okvir imena operatorja (\lim, \sin, \log …: besedilo v .mop) pod točko (x, y) ali null
  function opWordAt(root, x, y) {
    const w = document.createTreeWalker(root.querySelector(".katex-html") || root, NodeFilter.SHOW_TEXT);
    for (let n; (n = w.nextNode()); ) {
      if (!/^[A-Za-z]{2,}$/.test(n.data) || !n.parentElement.closest(".mop")) continue;
      const r = document.createRange();
      r.selectNodeContents(n);
      const b = r.getBoundingClientRect();
      if (x >= b.left && x <= b.right && y >= b.top && y <= b.bottom) return b;
    }
    return null;
  }
  // Dotik: Chromium (Android) klik premakne proti sredini polja (prilagoditev dotika, ~8 px); kazalec postavimo po
  // točki, kjer se je prst res dotaknil (pointerdown), ne po kliku (AUDIT-003: dotik na števec ni v imenovalcu).
  let down = null;
  input.addEventListener("pointerdown", (ev) => (down = { x: ev.clientX, y: ev.clientY, t: ev.timeStamp }));
  input.addEventListener("click", (ev) => {
    const near = down && ev.timeStamp - down.t < 1500 && Math.hypot(ev.clientX - down.x, ev.clientY - down.y) < 48;
    const [x, y] = near ? [down.x, down.y] : [ev.clientX, ev.clientY];
    down = null;
    const p = ev.detail > 0 && input.value ? caretFromPoint(x, y) : null;
    setTimeout(() => {
      // dvojni ali trojni klik/dotik ne izbere skrite »besede« surovega vnosa (»∫«, »sin«), ki bi jo naslednja tipka
      // nadomestila: kazalec gre na mesto dotika (AUDIT-003); vlečenje z miško (detail 1) izbiro ohrani
      if (p != null && (input.selectionStart === input.selectionEnd || ev.detail > 1)) input.setSelectionRange(p, p);
      showEntry();
    });
  });
  input.addEventListener("keyup", () => showEntry());
  document.addEventListener("selectionchange", () => {
    if (document.activeElement !== input) return;
    if (input.value === undo.cur.v) undo.cur.p = input.selectionStart ?? undo.cur.p; // kazalec pred naslednjo spremembo
    showEntry();
  });
  function inkNote(on) {
    const n = root.querySelector(".sc-ink-note");
    if (n) n.hidden = !on;
    if (!on) inkText = null;
  }
  function update() {
    if (inkText !== null && input.value !== inkText) inkNote(false);
    record();
    const text = input.value;
    const prev = $(".sc-preview");
    const live = $(".sc-live");
    root.classList.toggle("sc-typing", !!text.trim());
    if (!text.trim()) {
      fromFormula = null;
      prev.innerHTML = "";
      speak(null);
      live.textContent = "";
      live.className = "sc-live";
      scheduleInfo(text, null);
      return;
    }
    let r;
    try {
      r = analyzeLive(text);
    } catch {
      r = null;
    }
    if (!r || r.error) {
      showEntry(null);
      live.textContent = "";
      live.className = "sc-live";
      scheduleInfo(text, null);
      return;
    }
    showEntry(r);
    scheduleInfo(text, r);
    live.className = "sc-live muted";
    const big = r.kind === "value" ? bigShown(r) : null;
    if (big) live.innerHTML = texHtml(`${big.rel} ${big.tex}`);
    else if (r.kind === "value") live.innerHTML = Number.isFinite(r.value) ? texHtml(`${r.est ? "\\approx" : "="} ${fmt(r.value).tex}${unitResultTex(r.unit?.sym)}`) : "";
    else if (r.kind === "complex") live.innerHTML = texHtml(`= ${complexTex(r.re, r.im)}`);
    else if (r.kind === "deriv") live.innerHTML = texHtml(`= ${r.resTex}`);
    else if (r.kind === "cas" && !r.resTex && !r.none) live.innerHTML = ""; // samo zapis (predogled matrike z okvirčki)
    else if (r.kind === "cas") live.innerHTML = r.none && r.op === "limit" ? esc(t("sc.cas.limitNone")) : texHtml(r.op === "solve" ? r.resTex : `${r.approx ? "\\approx" : "="} ${matBreak(r.resTex)}`);
    else live.innerHTML = r.kind === "solve" || r.kind === "ineq" || r.kind === "system" ? `<span class="sc-live-hint">${esc(t("sc.pressSolve"))}</span>` : "";
    // DEG/GRA: ∫ in d/dx sta v radianih (AUDIT-055) – opomba tudi v predogledu, kot pod rezultatom
    if (radNote(text, r) && live.innerHTML) live.insertAdjacentHTML("beforeend", ` <span class="sc-live-hint">${esc(t(radKey(text)))}</span>`);
  }
  const radNote = (text, r) => st.angle !== "rad" && ["value", "deriv"].includes(r?.kind) && /∫|d\/d|['′]/.test(text) && usesAngles(text, st.funcs);
  // cela vrstica je ∫ ali d/dx: »Računano v radianih«; sicer le ∫ in d/dx, ostanek v stopinjah ali gradih
  const radKey = (text) => {
    const e = env();
    return calculusEnv(text, e) !== e ? "sc.cas.radians" : st.angle === "grad" ? "sc.radiansPartGrad" : "sc.radiansPart";
  };
  // Sproten predogled ne rešuje enačb in neenačb (rešitev pride ob =): samo račun, odvod, kompleksno število.
  const analyzeLive = (text) => analyzeLiveEnv(text, env());

  function compute() {
    const text = input.value.trim();
    if (!text) return;
    const r = withChem(text, analyze);
    const live = $(".sc-live");
    if (!r) return;
    const bad = r.error || (r.kind === "value" && !Number.isFinite(r.value));
    if (bad) {
      const msg = r.error ? errorText(r.error) : t("sc.errUndefined");
      live.className = "sc-live sc-err";
      live.innerHTML = `${icon("info")}<span>${esc(msg)}</span>`;
      // divergenten integral, limita brez vrednosti: graf vseeno pokaže f in to sporočilo (brez osenčene vrednosti)
      if (opts.showOnGraph && /∫|lim/.test(text) && !hasUnits(text) && !simple()) {
        const ans = st.ans;
        live.insertAdjacentHTML("beforeend", grafBtn(-1));
        live.querySelector(".sc-h-graf").addEventListener("click", () => showOnGraph(text, ans, msg));
      }
      if (r.error?.code === "missing") fromGraph(live, text);
      return;
    }
    const ansBefore = st.ans;
    if (r.kind === "value") {
      if (r.assign && !fromFormula?.has(r.assign)) st.vars[r.assign] = r.value;
      [st.ans, st.ansPribl] = [r.value, !!r.est]; // AUDIT-190: približen Ans → račun z njim »≈«
      st.ansUnit = r.unit?.sym || null;
    } else if (r.kind === "complex" && !r.im) {
      [st.ans, st.ansPribl] = [r.re, false];
      st.ansUnit = null;
    } else if (r.kind === "func") st.funcs[r.name] = { param: r.param, body: r.body };
    const e = entryOf(text, r);
    if (radNote(text, r) && !e.note) e.note = { key: radKey(text) }; // ∫, d/dx v DEG/GRA (AUDIT-055)
    if (/Ans/.test(text)) e.ga = ansBefore; // graf iz te vrstice z Ans, kot je bil ob računu
    // vnos v minutah in sekundah (v DEG): tudi rezultat v °′″; f′(2) je odvod, ne minuta
    if (e.kind === "value" && st.angle === "deg" && /\d\s*[′″]/.test(text) && dmsOf(e.value)) e.dms = true;
    if (e.first !== undefined) {
      [st.ans, st.ansPribl] = [e.first, !!e.firstPribl];
      st.ansUnit = null;
      delete e.first, delete e.firstPribl;
    }
    fromFormula = null;
    // skupna zgodovina zavihkov: številski izid (Grafični ga ponudi kot vrednost)
    if (e.kind === "value" && Number.isFinite(e.value) && !e.unit) {
      // 10 mest; zelo velika in majhna števila z ×10ˣ (»E« kot tipka ×10ˣ: v vnosu se izriše kot 6,022 · 10²³)
      const a = Math.abs(e.value);
      const txt = a && (a >= 1e10 || a < 1e-4) ? e.value.toExponential(9).replace(/\.?0+e/, "e").replace(/e\+?/, "E") : String(Number(e.value.toPrecision(10)));
      opts.addRecent?.({ text: comma() ? txt.replace(".", ",") : txt, src: "sci" });
    }
    st.history.push(e);
    if (st.history.length > MAX_HISTORY) st.history.splice(0, st.history.length - MAX_HISTORY);
    save();
    writer?.clear(); // okno »Piši«: nov račun na prazen list
    inkNote(false);
    input.value = "";
    recall = -1;
    update();
    renderVars();
    renderHistory(true);
    return true;
  }

  // spomin M: M+ / M− najprej izračunata vnos (če ga je), nato rezultatu prištejeta ali odštejeta M
  function memory(op) {
    if (op === "M") {
      // MR: prazen spomin je 0 (kot na kalkulatorju), sicer bi bil M neznanka
      if (!Number.isFinite(st.vars.M)) {
        st.vars.M = 0;
        save();
        renderVars();
      }
      return insert("M");
    }
    if (op === "#mc") delete st.vars.M;
    else {
      if (input.value.trim() && !compute()) return;
      if (st.ansUnit) {
        // spomin M je število brez enote: 5 km in 300 m bi dala 305
        const live = $(".sc-live");
        live.className = "sc-live sc-err";
        live.innerHTML = `${icon("info")}<span>${esc(t("sc.errUnitCalcOnly"))}</span>`;
        return;
      }
      const m = (Number.isFinite(st.vars.M) ? st.vars.M : 0) + (op === "#m+" ? st.ans : -st.ans);
      st.vars.M = Number(m.toPrecision(15)); // brez šuma 0,1 + 0,2
    }
    save();
    renderVars();
    const live = $(".sc-live");
    live.className = "sc-live muted";
    live.innerHTML = "M" in st.vars ? texHtml(`\\mathrm{M} = ${fmt(st.vars.M).tex}`) : esc(t("sc.mCleared"));
  }
  // tipka °′″: za številom za ° vstavi ′, za ′ pa ″ (30°15′20″); po izračunu (prazen vnos) pokaže rezultat v °′″
  function dmsKey() {
    const last = st.history[st.history.length - 1];
    if (!input.value && last && (last.kind || "value") === "value" && dmsOf(last.value)) {
      last.dms = !last.dms;
      save();
      return renderHistory(true);
    }
    const before = input.value.slice(0, input.selectionStart ?? input.value.length);
    if (/[°′″]\s*$/.test(before)) return; // brez 30°° (oznaka je že tam)
    const m = /([°′])\s*\d+(?:[.,]\d*)?$/.exec(before);
    insert(m ? (m[1] === "°" ? "′" : "″") : "°");
  }

  // ---------- »Pokaži na grafu« (public/graph/v-graf.js) ----------
  const simple = () => opts.stage?.() === "OS"; // osnovna šola: brez analize (integral, odvod, limita, vsota)
  const canGraph = (e) => !!opts.showOnGraph && !e.unit && !hasUnits(e.text) && graphable(e, { simple: simple() });
  const grafBtn = (i) => `<button type="button" class="sc-act sc-h-graf" data-act="graf" data-i="${i}" title="${esc(t("sc.showOnGraph"))}" aria-label="${esc(t("sc.showOnGraph"))}">${icon("chart-spline")}</button>`;
  function showOnGraph(text, ans, message) {
    opts.showOnGraph?.({ text, message, simple: simple(), env: { vars: vars(), funcs: st.funcs, ans: Number.isFinite(ans) ? ans : st.ans, angle: st.angle, comma: comma() } });
  }

  const ASK_KINDS = ["value", "solve", "ineq", "system", "deriv", "complex", "pair", "cas", "sym", "symeq", "expr"];
  function actionsHtml(e, i) {
    const acts = [];
    const btn = (act, ic, label) => `<button type="button" class="sc-act" data-act="${act}" data-i="${i}">${icon(ic)}<span>${esc(t(label))}</span></button>`;
    // »Pokaži na grafu« (v-graf.js): graf z orodji grafičnega kalkulatorja; sicer star »Nariši graf« (le izrazi)
    if (canGraph(e)) acts.push(btn("graf", "chart-spline", "sc.showOnGraph"));
    else if (e.plot?.length && opts.openGraph) acts.push(btn("plot", "chart-spline", "sc.plot"));
    if (e.cas) for (const [op, ic] of [["simplify", "sparkles"], ["expand", "maximize-2"], ["factor", "blocks"]]) acts.push(`<button type="button" class="sc-act" data-act="cas" data-op="${op}" data-i="${i}">${icon(ic)}<span>${esc(t(`sc.cas.${op}`))}</span></button>`);
    if (e.ana) {
      // ∫ dx in Taylor: spremenljivko dopišemo le, če ni x
      const v = e.ana === "x" ? "" : ` data-v="${esc(e.ana)}"`;
      acts.push(`<button type="button" class="sc-act" data-act="cas" data-op="integrate"${v} data-i="${i}" title="${esc(t("sc.cas.integrate"))}"><span aria-hidden="true" dir="ltr">∫ d${esc(e.ana)}</span><span class="sr-only">${esc(t("sc.cas.integrate"))}</span></button>`);
      acts.push(`<button type="button" class="sc-act" data-act="cas" data-op="taylor"${v} data-i="${i}" title="${esc(t("sc.cas.taylorPoly"))}">${icon("sigma")}<span>${esc(t("sc.cas.taylor"))}</span></button>`);
    }
    if (e.solveFor) for (const v of e.solveFor) acts.push(`<button type="button" class="sc-act" data-act="cas" data-op="solve" data-v="${esc(v)}" data-i="${i}">${icon("square-function")}<span>${esc(t("sc.cas.solveFor", { v }))}</span></button>`);
    // črke, ki jih definira graf (k = 3, g(x)): »Iz grafa: …« (skupne vrednosti)
    if (["sym", "expr", "symeq", "plot", "solve", "ineq"].includes(e.kind)) {
      const fg = fromGraphOf(namesIn(e.text));
      if (fg) acts.push(fromGraphBtn(fg, i));
    }
    if (e.steps && opts.steps && opts.canSteps?.()) acts.push(btn("steps", "list-ordered", "sc.steps"));
    if ((e.kind || "value") === "value" && !e.unit && primeFactors(e.value)?.some(([, k], j, a) => a.length > 1 || k > 1) && !e.fact) acts.push(btn("fact", "grid-2x2", "sc.factor"));
    // kot v stopinjah → stopinje, minute, sekunde (in nazaj), kot tipka °′″ na kalkulatorju
    if ((e.kind || "value") === "value" && !e.unit && st.angle === "deg" && /°|\d\s*[′″]|arc(?:sin|cos|tan|cot)/.test(e.text) && !Number.isInteger(e.value) && dmsOf(e.value))
      acts.push(`<button type="button" class="sc-act" data-act="dms" data-i="${i}" aria-pressed="${!!e.dms}" title="${esc(t("sc.toDms"))}"><span aria-hidden="true">°′″</span><span class="sr-only">${esc(t("sc.toDms"))}</span></button>`);
    // fizika in kemija: izid v pretvornik enot (Orodja), vrednost se vpiše tam (povezani zavihki)
    if ((e.kind || "value") === "value" && !e.unit && !hasUnits(e.text) && opts.convert && Number.isFinite(e.value) && (profile === "fiz" || profile === "kem")) acts.push(btn("convert", "ruler", "sc.toUnits"));
    if (["value", "solve", "ineq", "system", "deriv", "complex", "pair", "cas"].includes(e.kind || "value")) acts.push(btn("copy", "copy", "sc.copy"));
    // »Vprašaj inštruktorja« (predlog 7, j 27. 11.): račun in izid v polje pogovora; pošlje učenec sam
    if (opts.askTutor && ASK_KINDS.includes(e.kind || "value") && !e.none) acts.push(btn("ask", "message-circle", "sc.ask"));
    return acts.length ? `<div class="sc-acts">${acts.join("")}</div>` : "";
  }

  function renderHistory(scroll) {
    const h = st.history;
    if (!h.length) {
      hist.innerHTML = `<div class="sc-empty muted"><p>${esc(t("sc.empty"))}</p><p class="sc-try">${esc(t("sc.try"))}</p>
        <div class="sc-examples">${["2x+3=7", "x²−5x+6=0", "x²<4", "x+y=3; x−y=1", "d/dx(x³)", "∫(x²;0;1)", `${commandName("factor", opts.locale?.())}(x³−8)`, "(1+2i)(3−i)"].map((x) => `<button type="button" class="chip sc-ex" data-ex="${esc(x)}">${esc(x)}</button>`).join("")}</div></div>`;
      return;
    }
    hist.innerHTML = h
      .map((e, i) => {
        const last = i === h.length - 1;
        const fact = e.fact && (e.kind || "value") === "value" ? primeFactors(e.value) : null;
        return `<div class="sc-h-row${last ? " last" : ""}" data-row="${i}">
          <button type="button" class="sc-h-expr" data-i="${i}" title="${esc(t("sc.recall"))}" aria-keyshortcuts="Delete">${texHtml(e.tex)}</button>
          ${resultHtml(e) ? `<button type="button" class="sc-h-res" data-i="${i}" title="${esc(t("sc.useResult"))}">${resultHtml(e)}</button>` : ""}
          ${fact ? `<div class="sc-h-note muted">${texHtml(`${fmt(e.value).tex} = ${factorsTex(e.value, fact)}`)}</div>` : ""}
          ${last || !/^sc\.cas\.(symHint|eqHint)$/.test(e.note?.key || "") ? noteHtml(e) : ""}
          ${last ? actionsHtml(e, i) : canGraph(e) ? grafBtn(i) : ""}
        </div>`;
      })
      .join("");
    razporedi();
    if (scroll) hist.scrollTop = hist.scrollHeight;
  }

  // Vrstico zgodovine izbrišeš s potegom v levo (dotik) ali s tipko Delete na njej (predlog 6, j 27. 11.).
  // Ans ostane, kot je: izbris vrstice ne spremeni vrednosti, ki jo kaže čip Ans.
  function removeRow(i) {
    if (!st.history[i]) return;
    st.history.splice(i, 1);
    recall = -1; // ↑/↓ znova od zadnjega vnosa
    save();
    renderVars();
    renderHistory(false);
    opts.toast?.(t("sc.rowDeleted"));
  }
  // dotik (touch*, ne pointer*: brskalnik ob potegu ne prekine dogodkov, navpično brskanje ostane njegovo)
  let swipe = null;
  hist.addEventListener(
    "touchstart",
    (e) => {
      const p = e.touches[0];
      const row = e.touches.length === 1 && e.target.closest?.(".sc-h-row[data-row]");
      // formula, ki se pomika vstran (ogromen izraz), ima poteg zase
      const wide = e.target.closest?.(".sc-h-expr, .sc-h-res, .sc-h-note");
      swipe = row && !(wide && wide.scrollWidth > wide.clientWidth + 1) ? { row, x: p.clientX, y: p.clientY, dx: 0, on: false } : null;
    },
    { passive: true },
  );
  hist.addEventListener(
    "touchmove",
    (e) => {
      if (!swipe) return;
      const p = e.touches[0];
      const dx = p.clientX - swipe.x;
      const dy = p.clientY - swipe.y;
      if (!swipe.on && Math.abs(dy) > 12) return (swipe = null); // navpično: brskanje po zgodovini
      if (!swipe.on && dx < -12 && Math.abs(dx) > 2 * Math.abs(dy)) swipe.on = true;
      if (!swipe.on) return;
      swipe.dx = Math.min(0, dx);
      swipe.row.style.transform = `translateX(${swipe.dx}px)`;
      swipe.row.style.opacity = String(Math.max(0.3, 1 + swipe.dx / 240));
    },
    { passive: true },
  );
  const endSwipe = (e) => {
    if (!swipe) return;
    const { row, dx, on } = swipe;
    swipe = null;
    if (!on) return;
    row.style.transform = "";
    row.style.opacity = "";
    // klik, ki morda sledi potegu, ne prikliče vrstice
    const eat = (c) => (c.stopPropagation(), c.preventDefault());
    hist.addEventListener("click", eat, { capture: true, once: true });
    setTimeout(() => hist.removeEventListener("click", eat, { capture: true }), 400);
    if (e.type === "touchend" && dx < -Math.min(96, row.clientWidth * 0.3)) removeRow(Number(row.dataset.row));
  };
  hist.addEventListener("touchend", endSwipe);
  hist.addEventListener("touchcancel", endSwipe);
  hist.addEventListener("keydown", (e) => {
    // Delete; na Macu in iPadu je glavna tipka za brisanje Backspace
    if (e.key !== "Delete" && e.key !== "Backspace") return;
    const row = e.target.closest(".sc-h-row[data-row]");
    if (!row) return;
    e.preventDefault();
    const i = Number(row.dataset.row);
    removeRow(i);
    // fokus ostane v zgodovini (naslednja vrstica ali zadnja)
    const next = hist.querySelector(`.sc-h-row[data-row="${Math.min(i, st.history.length - 1)}"] .sc-h-expr`);
    if (next) next.focus();
    else input.focus({ preventScroll: true });
  });

  // Formule v zgodovini se razporedijo po vidni širini (j 14. 11. 2026): kar gre v vrstico, ostane v eni vrstici,
  // predolgo se zloži pri = (in pred + in −), nato malo pomanjša (do 80 %, sirina.js); pomika se le še ogromen izraz.
  // Kalkulator to naredi sam enkrat ob izrisu in ob spremembi širine (splošni opazovalec iz sirina.js ga izpusti:
  // vrstica zgodovine je široka toliko kot formula, zato je zlaganje utripalo).
  let sirinaZgodovine = 0;
  function razporedi() {
    const vrsta = hist.querySelector(".sc-h-row");
    if (!vrsta) return;
    sirinaZgodovine = Math.round(hist.getBoundingClientRect().width);
    const w = vrsta.clientWidth - 12; // notranji rob gumba (graph.css: padding 2px 6px)
    hist.querySelectorAll(".sc-h-expr, .sc-h-res, .sc-h-note").forEach((b) => {
      for (const k of b.querySelectorAll(".katex")) if (!k.parentElement.closest(".katex")) prilagodiSirini(k, w);
    });
  }
  if (typeof ResizeObserver !== "undefined")
    new ResizeObserver(() => {
      if (Math.round(hist.getBoundingClientRect().width) !== sirinaZgodovine) requestAnimationFrame(() => renderHistory(false));
    }).observe(hist);

  // Zgodovina ostane pri dnu, ko se prostor spremeni (tipkovnica, vnosna vrstica): sicer plošča prekrije zadnji gumb (Kopiraj).
  let priDnu = true;
  hist.addEventListener("scroll", () => (priDnu = hist.scrollHeight - hist.scrollTop - hist.clientHeight < 24), { passive: true });
  if (typeof ResizeObserver !== "undefined")
    new ResizeObserver(() => {
      if (priDnu) hist.scrollTop = hist.scrollHeight;
    }).observe(hist);

  // Skupne vrednosti z grafičnim kalkulatorjem (opts.sharedGraph: { vars, funcs }): črka, ki je kalkulator ne
  // pozna, graf pa jo definira (drsnik k = 3, g(x) = …), ponudi gumb »Iz grafa: …«; ob dotiku se shrani in vrstica
  // izračuna znova. Nič se ne prenese tiho.
  function fromGraphOf(names) {
    names = [...names];
    const sh = names.length && opts.sharedGraph ? opts.sharedGraph() : null;
    if (!sh) return null;
    // funkcija grafa s kotnimi funkcijami pri drugi enoti kota (graf RAD, kalkulator DEG) bi pomenila drugo: ne ponudimo
    const trigOk = (f) => !/(?<![A-Za-z])(?:sin|cos|tan|cot|sec|csc|tg|ctg|arcsin|arccos|arctan|arccot|asin|acos|atan|acot|arctg|arcctg)(?![a-z])/.test(f.body) || (sh.angle || "rad") === st.angle;
    const known = names.filter((n) => !(n in st.vars) && !st.funcs[n] && (Number.isFinite(sh.vars?.[n]) || (sh.funcs?.[n] && trigOk(sh.funcs[n]))));
    if (!known.length) return null;
    return {
      label: known.map((n) => (sh.funcs?.[n] ? `${n}(${sh.funcs[n].param})` : `${n} = ${fmt(sh.vars[n]).text}`)).join(", "),
      apply() {
        for (const n of known) {
          if (sh.funcs?.[n]) st.funcs[n] = { param: sh.funcs[n].param, body: sh.funcs[n].body };
          else st.vars[n] = sh.vars[n];
        }
        save();
        renderVars();
      },
    };
  }
  const fromGraphBtn = (fg, i) => `<button type="button" class="sc-act sc-from-graph" data-act="fromgraph" data-i="${i}">${icon("chart-spline")}<span>${esc(t("sc.fromGraph", { names: fg.label }))}</span></button>`;
  function fromGraph(live, text) {
    const fg = fromGraphOf(namesIn(text));
    if (!fg) return;
    live.insertAdjacentHTML("beforeend", fromGraphBtn(fg, -1));
    live.querySelector(".sc-from-graph").addEventListener("click", () => {
      fg.apply();
      input.value = text;
      compute();
    });
  }

  let shownRecent = []; // izidi, ki so trenutno čipi »Nedavno« (× odstrani izbranega)
  function renderVars() {
    const vs = Object.entries(st.vars);
    const fs = Object.entries(st.funcs);
    const rec = (opts.recent?.() || []).filter((r) => r.src !== "sci").slice(0, 4);
    // čip Ans z vrednostjo zadnjega izida (predlog 6): dotik vstavi Ans, vidi se, koliko je
    const ans = st.history.length && Number.isFinite(st.ans);
    varsBar.hidden = !ans && !vs.length && !fs.length && !rec.length;
    shownRecent = [];
    if (varsBar.hidden) return (varsBar.innerHTML = "");
    const c = comma();
    varsBar.innerHTML =
      (ans ? `<button type="button" class="chip sc-var sc-ans" data-ins="Ans" title="${esc(t("sc.insert"))}">${texHtml(`\\mathrm{Ans} ${st.ansPribl ? "\\approx" : "="} ${st.ansPribl && Math.abs(st.ans) >= 1e-6 && Math.abs(st.ans) < 1e15 ? String(st.ans).replace(".", c ? "{,}" : ".") : formatNumber(st.ans, { mode: "auto", comma: c }).tex}`)}${st.ansUnit ? ` ${esc(st.ansUnit)}` : ""}</button>` : "") +
      (vs.length || fs.length ? `<span class="sc-vars-l">${esc(t("sc.memory"))}</span>` : "") +
      vs.map(([n, v]) => `<button type="button" class="chip sc-var" data-ins="${esc(n)}" title="${esc(t("sc.insert"))}">${texHtml(`${n} = ${formatNumber(v, { mode: "auto", comma: c }).tex}`)}</button>`).join("") +
      fs.map(([n, f]) => `<button type="button" class="chip sc-var" data-ins="${esc(n)}(" title="${esc(t("sc.insert"))}">${esc(`${n}(${f.param}) = ${f.body}`)}</button>`).join("") +
      (rec.length
        ? `<span class="sc-vars-l">${esc(t("sc.recent"))}</span>` +
          rec
            .map(
              (r, i) =>
                `<span class="sc-recent-w"><button type="button" class="chip sc-var sc-recent" data-ins="${esc(r.text.replace(/^(-?[\d.,]+)E(-?\d+)$/, "($1·10^($2))"))}" title="${esc(t("sc.insert"))}" aria-label="${esc(`${t("sc.insert")}: ${r.text} (${srcName(r.src)})`)}"><span class="sc-recent-src">${esc(srcName(r.src))}</span> ${texHtml(r.text.replace(/E(-?\d+)$/, "\\cdot 10^{$1}").replace(/(\d),(\d)/, "$1{,}$2"))}</button>` +
                (opts.removeRecent ? `<button type="button" class="ghost sc-recent-x" data-rm="${i}" title="${esc(t("sc.removeRecent", { v: `${r.text} (${srcName(r.src)})` }))}" aria-label="${esc(t("sc.removeRecent", { v: `${r.text} (${srcName(r.src)})` }))}">${icon("x")}</button>` : "") +
                `</span>`,
            )
            .join("")
        : "");
    shownRecent = rec;
  }
  // skupna zgodovina zavihkov (opts.recent): izidi iz Orodij, PSE, grafa … kot čipi »Nedavno«
  const srcName = (src) => t({ sci: "sc.modeSci", graph: "sc.modeGraph", tools: "sc.toolsMode", pse: "sc.pseMode", formulas: "sc.formMode" }[src] || "sc.modeSci");

  function syncBar() {
    root.querySelectorAll(".sc-angle button").forEach((b) => {
      b.classList.toggle("active", b.dataset.angle === st.angle);
      b.setAttribute("aria-pressed", String(b.dataset.angle === st.angle));
    });
    const sel = $(".sc-format");
    const lbl = (f) => (f === "auto" ? t("sc.fmtAuto") : f === "sci" ? t("sc.fmtSci") : f === "eng" ? t("sc.fmtEng") : f.startsWith("fix") ? t("sc.fmtFix", { n: f.slice(3) }) : t("sc.fmtSig", { n: f.slice(3) }));
    sel.innerHTML = FORMATS.map((f) => `<option value="${f}"${f === st.format ? " selected" : ""}>${esc(lbl(f))}</option>`).join("");
  }

  function renderConsts() {
    const c = comma();
    consts.innerHTML = `<div class="sc-consts-h"><b>${esc(t("sc.constants"))}</b><button type="button" class="ghost icon-only sc-consts-x" aria-label="${esc(t("pad.close"))}">${icon("x")}</button></div>
      <div class="sc-consts-list">${CONSTANTS.map((k) => {
        const f = formatNumber(k.value, { mode: "auto", comma: c });
        return `<button type="button" class="sc-const" data-id="${k.id}"><span class="sc-c-sym">${texHtml(k.sym)}</span><span class="sc-c-name">${esc(t(`sc.c.${k.id}`))}</span><span class="sc-c-val">${texHtml(`${f.tex}\\ \\mathrm{${k.unit}}`)}</span></button>`;
      }).join("")}</div>`;
  }
  function renderMore() {
    more.innerHTML = `<div class="sc-consts-h"><b>${esc(t("sc.functions"))}</b><button type="button" class="ghost icon-only sc-more-x" aria-label="${esc(t("pad.close"))}">${icon("x")}</button></div>
      ${MORE.map(([g, keys]) => [g, keys || (g === "alg" ? algKeys() : anaKeys())]).map(([g, keys]) => `<div class="sc-more-g" data-g="${g}"><div class="sc-more-h">${esc(t(`sc.grp.${g}`))}</div><div class="sc-more-keys">${keys.map(([l, ins]) => `<button type="button" class="sc-mk" data-ins="${esc(ins)}"${g === "mem" ? ` title="${esc(t(MEM_LABEL[ins]))}" aria-label="${esc(t(MEM_LABEL[ins]))}"` : ""}>${texHtml(l)}</button>`).join("")}</div></div>`).join("")}
      <div class="sc-more-g" data-g="pisava"><div class="sc-more-h">${esc(t("gc.fontSize"))}</div>${izbiraPisave(t, esc)}</div>`;
  }
  // plošča »Enote«: vse enote po količinah (kot pretvornik) in pretvorba »→«; enota je en žeton ⟦km⟧ (enote.js)
  function renderUnits() {
    const key = (l, ins, label) => `<button type="button" class="sc-mk" data-ins="${esc(ins)}"${label ? ` aria-label="${esc(label)}"` : ""}>${texHtml(l)}</button>`;
    units.innerHTML = `<div class="sc-consts-h"><b>${esc(t("sc.units"))}</b><button type="button" class="ghost icon-only sc-more-x" aria-label="${esc(t("pad.close"))}">${icon("x")}</button></div>
      <div class="sc-more-g" data-g="to"><div class="sc-more-h">${esc(t("sc.unitsTo"))}</div><div class="sc-more-keys">${key("\\rightarrow", "→", t("sc.unitsTo"))}</div></div>
      ${UNIT_GROUPS.map(([g, syms]) => `<div class="sc-more-g" data-g="${g}"><div class="sc-more-h">${esc(t(`sc.q.${g}`))}</div><div class="sc-more-keys">${syms.map((u) => key(unitResultTex(u).replace("\\,", ""), token(u))).join("")}</div></div>`).join("")}`;
  }
  function algKeys() {
    const n = (op) => commandName(op, opts.locale?.());
    const nm = (op) => `\\operatorname{${n(op)}}`;
    // det in inverz s predlogo 2 × 2 (»;« loči elemente v obeh načinih decimalnega ločila)
    return [[nm("simplify"), `${n("simplify")}(@)`], [nm("expand"), `${n("expand")}(@)`], [nm("factor"), `${n("factor")}(@)`], [`${nm("solve")}\\ (\\ldots;x)`, `${n("solve")}(@; x)`], ["\\det", `${n("det")}([[@; ]; [; ]])`], ["A^{-1}", `${n("inverse")}([[@; ]; [; ]])`]];
  }
  function anaKeys() {
    const n = (op) => commandName(op, opts.locale?.());
    return [["\\tfrac{d}{dx}", "d/dx(@)"], ["\\tfrac{d}{dx}\\big|_{x=a}", "d/dx(@;)"], ["\\int_a^b", "∫(@;;)"], ["\\int\\!\\ldots\\,dx", `${n("integrate")}(@)`], ["\\lim\\limits_{x\\to a}", `${n("limit")}(@; x; )`], ["\\operatorname{taylor}", `${n("taylor")}(@; x; 0; 5)`], ["\\sum", "∑_(n=1)^(@) "], ["\\prod", "∏_(n=1)^(@) "], ["|x|", "abs("]];
  }
  // panel (konstante, funkcije) prekrije tipkovnico, zgodovina ostane vidna; največ en naenkrat
  function showPanel(which) {
    consts.hidden = which !== "consts";
    more.hidden = which !== "more";
    units.hidden = which !== "units";
    root.classList.toggle("sc-panel-open", !!which);
    $(".sc-const-btn").setAttribute("aria-expanded", String(which === "consts"));
    root.querySelector('.sc-key[data-ins="#more"]')?.setAttribute("aria-expanded", String(which === "more"));
    root.querySelector('.sc-key[data-ins="#units"]')?.setAttribute("aria-expanded", String(which === "units"));
    if (which === "consts") {
      renderConsts();
      consts.querySelector(".sc-const")?.focus({ preventScroll: true });
    } else if (which === "more") {
      renderMore();
      more.scrollTop = 0;
    } else if (which === "units") {
      renderUnits();
      units.scrollTop = 0;
    }
  }

  // --- dogodki ---
  const touch = isTouch();
  if (touch) input.setAttribute("inputmode", "none");
  // tipke ne vzamejo fokusa polju (kazalec ostane na mestu)
  // držanje ◀, ▶ ali ⌫ ponavlja (kazalec se premika ali briše, dokler je prst na tipki)
  const hold = { t: 0, iv: 0, b: null };
  const stopHold = () => {
    clearTimeout(hold.t);
    clearInterval(hold.iv);
    hold.t = hold.iv = 0;
  };
  // predlog 10: pritisnjena tipka se pogrezne (graph.css .sc-key.down), vidno vsaj 90 ms tudi ob hitrem dotiku
  const press = { b: null, id: null, at: 0, t: 0 };
  const release = (e) => {
    const b = press.b;
    if (!b || (e?.pointerId != null && press.id != null && e.pointerId !== press.id)) return; // drug prst
    press.b = null;
    clearTimeout(press.t);
    press.t = setTimeout(() => b.classList.remove("down"), Math.max(0, 90 - (performance.now() - press.at)));
  };
  root.querySelector(".sc-keys").addEventListener("pointerdown", (e) => {
    const b = e.target.closest(".sc-key");
    if (!b) return;
    e.preventDefault();
    clearTimeout(press.t);
    for (const x of root.querySelectorAll(".sc-key.down")) x.classList.remove("down");
    press.b = b;
    press.id = e.pointerId ?? null;
    press.at = performance.now();
    b.classList.add("down");
    stopHold();
    hold.b = null;
    const step = { "#left": () => move(-1), "#right": () => move(1), "#del": () => del() }[b.dataset.ins];
    if (!step || e.button > 0 || (second && b.dataset.ins2)) return;
    // tipka skrita med držanjem (drugo orodje, zaprto okno) → ustavi
    const tick = () => (b.getClientRects().length ? step() : stopHold());
    hold.t = setTimeout(() => {
      hold.b = b; // klik ob dvigu prsta ne doda še enega koraka
      if (second) setSecond(false); // kot pri dotiku
      tick();
      hold.iv = setInterval(tick, 75);
    }, 450);
  });
  for (const ev of ["pointerup", "pointercancel", "pointerleave"])
    root.querySelector(".sc-keys").addEventListener(ev, (e) => {
      stopHold();
      release(e);
    });
  window.addEventListener("blur", () => {
    stopHold();
    release();
  });
  root.querySelector(".sc-keys").addEventListener("contextmenu", (e) => e.target.closest(".sc-key") && e.preventDefault());
  more.addEventListener("pointerdown", (e) => {
    if (e.target.closest(".sc-mk")) e.preventDefault();
  });
  root.querySelector(".sc-keys").addEventListener("click", (e) => {
    const b = e.target.closest(".sc-key");
    if (!b) return;
    const wasHeld = hold.b === b;
    hold.b = null;
    if (wasHeld && e.detail > 0) return; // tipka Enter (detail 0) ni del držanja

    const ins = second && b.dataset.ins2 ? b.dataset.ins2 : b.dataset.ins;
    if (ins === "#2nd") return setSecond(!second);
    if (ins === "#more") showPanel(more.hidden ? "more" : null);
    else if (ins === "#units") showPanel(units.hidden ? "units" : null);
    else if (ins === "#eq") compute();
    else if (ins === "#ac") {
      input.value = "";
      showPanel(null);
      update();
    } else if (ins === "#del") del();
    else if (ins === "#left") move(-1);
    else if (ins === "#right") move(1);
    else if (ins === "#up") vert(-1);
    else if (ins === "#down") vert(1);
    else if (ins === "#dec") insert(comma() ? "," : ".");
    else if (ins === "#dms") dmsKey();
    else if (MEM_LABEL[ins]) memory(ins);
    else insert(ins);
    if (second && ins !== "#2nd") setSecond(false);
    if (!touch) input.focus({ preventScroll: true });
  });
  units.addEventListener("pointerdown", (e) => {
    if (e.target.closest(".sc-mk")) e.preventDefault();
  });
  units.addEventListener("click", (e) => {
    if (e.target.closest(".sc-more-x")) return showPanel(null);
    const b = e.target.closest(".sc-mk");
    if (!b) return;
    insert(b.dataset.ins);
    showPanel(null);
    if (!touch) input.focus({ preventScroll: true });
  });
  more.addEventListener("click", (e) => {
    if (e.target.closest(".sc-more-x")) return showPanel(null);
    if (izberiPisavo(e)) return; // plošča ostane odprta: učenec vidi, kako velika je pisava
    const b = e.target.closest(".sc-mk");
    if (!b) return;
    if (b.dataset.ins === "#units") return showPanel("units");
    showPanel(null); // pred vstavljanjem: sporočilo zavrnjene tipke (→ brez enote) ostane vidno
    if (MEM_LABEL[b.dataset.ins]) memory(b.dataset.ins);
    else insert(b.dataset.ins);
    if (!touch) input.focus({ preventScroll: true });
  });
  varsBar.addEventListener("click", (e) => {
    const x = e.target.closest("[data-rm]");
    if (x) {
      // × na čipu »Nedavno«: odstrani samo ta izid; fokus ostane v vrstici (naslednji ×, sicer vnos)
      const i = +x.dataset.rm;
      const r = shownRecent[i];
      if (!r) return;
      const kb = document.activeElement === x;
      opts.removeRecent?.({ text: r.text, src: r.src });
      renderVars();
      if (!kb) return;
      const next = varsBar.querySelector(`[data-rm="${i}"]`) || varsBar.querySelector(`[data-rm="${i - 1}"]`);
      if (next) next.focus(); // vrstica se po potrebi pomakne do njega
      else if (!touch) input.focus({ preventScroll: true });
      return;
    }
    const b = e.target.closest("[data-ins]");
    if (!b) return;
    insert(b.dataset.ins);
    if (!touch) input.focus({ preventScroll: true });
  });
  input.addEventListener("input", () => {
    recall = -1;
    update();
  });
  // strojni Backspace/Delete (tudi telefonova tipkovnica 🌐) gre po isti poti kot zaslonska ⌫
  input.addEventListener("beforeinput", (e) => {
    if (e.isComposing) return;
    if (e.inputType === "historyUndo" || e.inputType === "historyRedo") {
      e.preventDefault();
      history(e.inputType === "historyUndo" ? -1 : 1);
      return;
    }
    // tipkanje čez izbiro: izbira dela imenovane predloge se razširi na celo predlogo, oklepaj, ki bi ostal brez para,
    // ostane (AUDIT-039); vstavi insert(), ker WebKit spremenjene izbire v beforeinput ne upošteva
    if (e.inputType === "insertText" && e.data && input.selectionStart !== input.selectionEnd) {
      e.preventDefault();
      insert(e.data);
      return;
    }
    // oklepaj, zaklepaj in »;« s tipkovnice gredo po poti zaslonskih tipk: ( se zapre pred režo zunanje predloge,
    // ) stopi čez samodejni zaklepaj, ; gre v naslednjo režo (AUDIT-067)
    if (e.inputType === "insertText" && /^[()[\];]$/.test(e.data || "")) {
      e.preventDefault();
      insert(e.data);
      return;
    }
    if (e.inputType === "deleteContentBackward" || e.inputType === "deleteWordBackward") {
      e.preventDefault();
      del();
    } else if (e.inputType === "deleteContentForward" || e.inputType === "deleteWordForward") {
      e.preventDefault();
      delForward();
    }
  });
  input.addEventListener("keydown", (e) => {
    if ((e.ctrlKey || e.metaKey) && !e.altKey && /^[zy]$/i.test(e.key)) {
      e.preventDefault();
      history(e.key.toLowerCase() === "y" || e.shiftKey ? 1 : -1);
      return;
    }
    if ((e.key === "ArrowLeft" || e.key === "ArrowRight") && !e.shiftKey && !e.altKey && !e.ctrlKey && !e.metaKey && input.value) {
      e.preventDefault();
      move(e.key === "ArrowLeft" ? -1 : 1);
      return;
    }
    if (e.key === "Enter") {
      e.preventDefault();
      compute();
    } else if (e.key === "Escape" && (input.value || root.classList.contains("sc-panel-open"))) {
      e.preventDefault();
      e.stopPropagation();
      if (root.classList.contains("sc-panel-open")) showPanel(null);
      else {
        input.value = "";
        update();
      }
    } else if ((e.key === "ArrowUp" || e.key === "ArrowDown") && !e.isComposing && !e.shiftKey && !e.altKey && !e.ctrlKey && !e.metaKey) {
      // ↑ ↓ kot ▲ ▼: gor/dol v zapisu (ulomek, potenca, meje), sicer prejšnji vnosi (kot na pravem kalkulatorju)
      e.preventDefault();
      vert(e.key === "ArrowUp" ? -1 : 1, true);
    } else if (!input.value && e.key.length === 1 && "+*/^!%".includes(e.key) && st.history.length) {
      // tipkovnica: operator na začetku nadaljuje z rezultatom
      e.preventDefault();
      insert(e.key === "*" ? "×" : e.key === "/" ? "÷" : e.key);
    }
  });
  hist.addEventListener("click", async (e) => {
    const ex = e.target.closest(".sc-ex");
    if (ex) {
      input.value = ex.dataset.ex;
      input.setSelectionRange(input.value.length, input.value.length);
      update();
      compute();
      return;
    }
    const b = e.target.closest("[data-i]");
    if (!b) return;
    const it = st.history[Number(b.dataset.i)];
    if (!it) return;
    if (b.classList.contains("sc-act")) {
      const act = b.dataset.act;
      if (act === "plot") opts.openGraph?.(it.plot);
      else if (act === "fromgraph") {
        fromGraphOf(namesIn(it.text))?.apply();
        input.value = it.text;
        compute();
      }
      else if (act === "convert") {
        let txt = String(Number(it.value.toPrecision(12)));
        if (/e/.test(txt)) txt = it.value.toExponential(11).replace(/\.?0+e/, "e");
        opts.convert?.(comma() ? txt.replace(".", ",") : txt);
      }
      else if (act === "graf") showOnGraph(it.text, it.ga);
      else if (act === "steps") opts.steps?.(chemNumbers(it.stepsText || it.text), it.op === "factor" ? "factor" : it.op === "simplify" ? "simplify" : null);
      else if (act === "cas") {
        // ukaz se zapiše v vrstico in izračuna kot vsak drug vnos (v zgodovini ga lahko prikličeš)
        const v = b.dataset.v;
        input.value = `${commandName(b.dataset.op, opts.locale?.())}(${it.text}${v ? `; ${v}` : ""})`;
        compute();
      }
      else if (act === "fact") {
        it.fact = true;
        save();
        renderHistory(false);
      } else if (act === "dms") {
        it.dms = !it.dms;
        save();
        renderHistory(false);
      } else if (act === "ask") {
        // izid; brez njega (simbolni izraz, sistem brez rešitve) opomba kalkulatorja ali nič; Ans z vrednostjo ob računu
        const res = copyText(it) || (it.note?.key ? t(it.note.key, { name: it.note.name || "", fn: it.note.fn || "" }) : "");
        const ans = /Ans/.test(it.text) && Number.isFinite(it.ga) ? ` (Ans = ${formatNumber(it.ga, { mode: "auto", comma: comma() }).text})` : "";
        opts.askTutor?.(`${t("sc.askText")}\n${it.text}${ans}\n${res ? `${t("sc.askResult")}: ${res}\n` : ""}`);
      } else if (act === "copy") {
        const txt = copyText(it);
        try {
          await navigator.clipboard.writeText(txt);
          opts.toast?.(t("sc.copied"));
        } catch {
          opts.toast?.(txt);
        }
      }
      return;
    }
    if (b.classList.contains("sc-h-expr")) {
      input.value = it.text;
      input.setSelectionRange(it.text.length, it.text.length);
      update();
    } else if ((it.kind || "value") === "value" && it.big && bigShown(it)?.rel === "=") insert(it.big);
    else if ((it.kind || "value") === "value" && it.unit) insert(formatNumber(it.value, { mode: "auto", comma: comma() }).text.replace(/^(.+) · 10\^(\S+)$/, "$1·10^($2)").replace("−", "-") + token(it.unit)); // enota se veže na ·10^(n)
    else if ((it.kind || "value") === "value") insert(it.dms && dmsOf(it.value) ? dmsOf(it.value, { comma: comma() }).text.replace("−", "-") : formatNumber(it.value, { mode: "auto", comma: comma() }).text.replace(/^(.+) · 10\^(\S+)$/, "($1·10^($2))").replace("−", "-"));
    else if (it.kind === "complex") insert(`(${complexText(it)})`);
    if (!touch) input.focus({ preventScroll: true });
  });
  const complexText = (it) => {
    const c = comma();
    const n = (v) => formatNumber(v, { mode: "auto", comma: c }).text.replace(/^(.+) · 10\^(\S+)$/, "($1·10^($2))").replace("−", "-");
    if (!it.im) return n(it.re);
    return `${it.re ? `${n(it.re)}${it.im < 0 ? "-" : "+"}` : it.im < 0 ? "-" : ""}${Math.abs(it.im) === 1 ? "" : n(Math.abs(it.im))}i`;
  };
  // besedilo za odložišče: število ali rešitev v zapisu, ki ga razume vsak program (brez TeX)
  function copyText(it) {
    const c = comma();
    if (it.none) return t("sc.cas.limitNone");
    if ((it.kind || "value") === "value" && it.big && bigShown(it)?.rel === "=") return it.big.replace("-", "−");
    if ((it.kind || "value") === "value" && it.unit) return `${formatNumber(it.value, { mode: st.format, comma: c }).text} ${it.unit}`;
    if ((it.kind || "value") === "value") return it.dms && dmsOf(it.value) ? dmsOf(it.value, { comma: c }).text : formatNumber(it.value, { mode: st.format, comma: c }).text;
    if (it.kind === "complex") return complexText(it);
    return texPlain(String(resTex(it))) + (it.note?.key === "sc.cas.cond" && it.note.tex ? `; ${t("sc.cas.cond")} ${texPlain(String(it.note.tex))}` : ""); // + »; Velja za x ≥ 0« (AUDIT-301)
  }
  root.querySelector(".sc-angle").addEventListener("click", (e) => {
    const b = e.target.closest("[data-angle]");
    if (!b) return;
    st.angle = b.dataset.angle;
    save();
    syncBar();
    update();
  });
  $(".sc-format").addEventListener("change", (e) => {
    st.format = e.target.value;
    save();
    renderHistory(false);
    update();
  });
  $(".sc-clear-h").addEventListener("click", () => {
    st.history = [];
    st.vars = {};
    st.funcs = {};
    [st.ans, st.ansPribl] = [0, false];
    st.ansUnit = null;
    save();
    opts.clearRecent?.(); // tudi skupna zgodovina zavihkov (čipi »Nedavno«)
    renderVars();
    renderHistory(false);
  });
  $(".sc-const-btn").addEventListener("click", () => showPanel(consts.hidden ? "consts" : null));
  // ---------- okno »Piši« (public/graph/pisi.js): zapis s pisalom se prebere in postavi v vnos ----------
  // opts.readInk(dataUrl, { comma }) → { text, message } (prijavljen učenec; javni /kalkulator ga nima: gumb skrit)
  const writeBtn = $(".sc-write-btn");
  function writerOpen(on) {
    if (on && !writer)
      writer = createWriter(root, {
        t,
        read: (image) => opts.readInk(image, { comma: comma() }), // decimalni ločilnik kot pri tipkanju (en: pika)
        onText: (text) => {
          input.value = text;
          input.setSelectionRange(text.length, text.length);
          recall = -1;
          update();
          inkText = input.value;
          inkNote(true);
        },
        entry: () => input.value,
        onFail: () => inkNote(false),
        onClose: (focused) => {
          writeBtn.setAttribute("aria-pressed", "false");
          if (focused) input.focus({ preventScroll: true });
        },
      });
    if (on) writer.open();
    else writer?.close();
    writeBtn.setAttribute("aria-pressed", String(!!writer?.isOpen));
  }
  if (opts.readInk) {
    writeBtn.hidden = false;
    writeBtn.addEventListener("click", () => writerOpen(!writer?.isOpen));
    // »Popravi«: tipke (okno se skrije), kazalec na konec zapisa
    $(".sc-ink-fix").addEventListener("click", () => {
      writer?.close(false); // le tokrat: na tablici se okno ob naslednjem odprtju spet pokaže
      inkNote(false);
      input.focus({ preventScroll: true });
      input.setSelectionRange(input.value.length, input.value.length);
    });
    if (writerDefaultOpen()) queueMicrotask(() => root.isConnected && writerOpen(true));
  }
  consts.addEventListener("click", (e) => {
    if (e.target.closest(".sc-consts-x")) return showPanel(null);
    const b = e.target.closest(".sc-const");
    if (!b) return;
    const k = CONSTANTS.find((x) => x.id === b.dataset.id);
    showPanel(null);
    insert(`(${constantText(k, comma())})`);
    if (!touch) input.focus({ preventScroll: true });
  });

  function refresh() {
    syncBar();
    renderVars();
    renderHistory(true);
    update();
  }
  refresh();

  return {
    root,
    resize() {
      hist.scrollTop = st.history.length ? hist.scrollHeight : 0;
      if (!touch && root.isConnected) input.focus({ preventScroll: true });
    },
    // drugo poglavje: druge funkcijske tipke
    adapt() {
      if (chapterProfile(opts.chapter?.()) === profile) return;
      setSecond(false);
      renderFn();
    },
    reload() {
      st = load();
      setSecond(false);
      showPanel(null);
      refresh();
    },
    /** Tipka Nazaj (app.js calcBack): odprta plošča funkcij ali konstant se zapre, kalkulator ostane. */
    back() {
      if (!root.classList.contains("sc-panel-open")) return false;
      showPanel(null);
      return true;
    },
    insert: (text, o = {}) => insert(text, { ...o, ext: true }),
    renderVars, // skupna zgodovina zavihkov: čipi »Nedavno« ob preklopu na Znanstveni
    get state() {
      return st;
    },
  };
}

/**
 * Pretvornik enot. opts: { t, icon, locale(), onInsert?(text) }
 */
export function createUnits(root, opts) {
  const { t, icon } = opts;
  const comma = () => usesComma(opts.locale?.());
  const saved = store.get("evklid.units") || {};
  let q = QUANTITIES.find((x) => x.id === saved.q) || QUANTITIES[0];
  let from = q.units.some((u) => u[0] === saved.from) ? saved.from : q.units[1]?.[0] || q.units[0][0];
  let to = q.units.some((u) => u[0] === saved.to) ? saved.to : q.units[0][0];
  let value = typeof saved.value === "string" ? saved.value : "1";

  root.classList.add("un");
  root.innerHTML = `<div class="un-wrap">
      <div class="chip-row un-q" role="tablist" aria-label="${esc(t("sc.quantity"))}"></div>
      <div class="card un-card">
        <label class="un-field"><span>${esc(t("sc.value"))}</span><input class="un-val" inputmode="decimal" autocomplete="off"></label>
        <div class="un-pair">
          <label class="un-field"><span>${esc(t("sc.from"))}</span><select class="un-from"></select></label>
          <button type="button" class="ghost icon-only un-swap" title="${esc(t("sc.swap"))}" aria-label="${esc(t("sc.swap"))}">${icon("arrow-left-right")}</button>
          <label class="un-field"><span>${esc(t("sc.to"))}</span><select class="un-to"></select></label>
        </div>
        <div class="un-result" aria-live="polite"></div>
        ${opts.onInsert ? `<button type="button" class="secondary small un-ins">${icon("calculator")}<span>${esc(t("sc.toCalc"))}</span></button>` : ""}
      </div>
      <div class="un-all-h muted">${esc(t("sc.allUnits"))}</div>
      <div class="un-all"></div>
    </div>`;
  const $ = (s) => root.querySelector(s);
  const num = () => {
    let s = $(".un-val").value.trim().replace(/\s/g, "").replace("−", "-");
    if (comma()) s = s.replace(",", ".");
    return s === "" ? NaN : Number(s);
  };
  const show = (v) => formatNumber(v, { mode: "auto", comma: comma() });

  function renderQ() {
    $(".un-q").innerHTML = QUANTITIES.map((x) => `<button type="button" class="${x === q ? "active" : ""}" role="tab" aria-selected="${x === q}" data-q="${x.id}">${esc(t(`sc.q.${x.id}`))}</button>`).join("");
    const opt = (sel) => q.units.map((u) => `<option value="${esc(u[0])}"${u[0] === sel ? " selected" : ""}>${esc(u[0])}</option>`).join("");
    $(".un-from").innerHTML = opt(from);
    $(".un-to").innerHTML = opt(to);
  }
  function calc() {
    const v = num();
    const r = convert(v, q.id, from, to);
    const out = $(".un-result");
    if (!Number.isFinite(r)) {
      out.innerHTML = `<span class="muted">—</span>`;
      $(".un-all").innerHTML = "";
    } else {
      out.innerHTML = texHtml(`${show(v).tex}\\ \\text{${from}} = \\mathbf{${show(r).tex}}\\ \\text{${to}}`);
      $(".un-all").innerHTML = q.units
        .filter((u) => u[0] !== from)
        .map((u) => `<button type="button" class="un-row" data-u="${esc(u[0])}"><span>${texHtml(show(convert(v, q.id, from, u[0])).tex)}</span><b>${esc(u[0])}</b></button>`)
        .join("");
    }
    store.set("evklid.units", { q: q.id, from, to, value: $(".un-val").value });
    return r;
  }
  $(".un-val").value = value;
  renderQ();
  calc();
  $(".un-q").addEventListener("click", (e) => {
    const b = e.target.closest("[data-q]");
    if (!b) return;
    q = QUANTITIES.find((x) => x.id === b.dataset.q);
    from = q.units[1]?.[0] || q.units[0][0];
    to = q.units[0][0];
    renderQ();
    calc();
  });
  $(".un-val").addEventListener("input", calc);
  $(".un-from").addEventListener("change", (e) => {
    from = e.target.value;
    calc();
  });
  $(".un-to").addEventListener("change", (e) => {
    to = e.target.value;
    calc();
  });
  $(".un-swap").addEventListener("click", () => {
    [from, to] = [to, from];
    renderQ();
    calc();
  });
  $(".un-all").addEventListener("click", (e) => {
    const b = e.target.closest("[data-u]");
    if (!b) return;
    to = b.dataset.u;
    renderQ();
    calc();
  });
  $(".un-ins")?.addEventListener("click", () => {
    const r = calc();
    if (Number.isFinite(r)) opts.onInsert(show(r).text.replace(/^(.+) · 10\^(\S+)$/, "($1·10^($2))").replace("−", "-"));
  });
  return {
    root,
    resize() {},
    reload() {},
    /** Vrednost iz znanstvenega kalkulatorja (»Pretvori enote«): vpiše jo in preračuna, količina ostane izbrana. */
    setValue(v) {
      $(".un-val").value = String(v);
      calc();
      $(".un-val").focus({ preventScroll: true });
    },
  };
}
