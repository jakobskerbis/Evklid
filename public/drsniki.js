// Vrstice, ki se pomikajo vstran (j 2026-11-01: »zdaj se sploh ne vidi, ali je navadna vrstica ali ne«).
// Ko je v vrstici več, kot gre na zaslon, dobi razred »drs«: rob, za katerim je še kaj, zbledi
// (»drs-z« na začetku, »drs-k« na koncu), pod vrstico je tanek drsnik v barvi poudarka (na telefonu črta,
// ki kaže, kje v vrstici smo), vrstica pa se ob prvem prikazu enkrat rahlo premakne (drsniki.css).
// Seznam spodaj mora zajeti vsako pravilo z »overflow-x: auto« v public/*.css (test/vmesnik/drsniki.test.js).

export const DRSNE = [
  // učbenik, klepet, rešitve
  ".katex-display", ".md-table-wrap", ".msg.assistant pre", ".solution", ".textbook .katex.tb-dolga", ".katex.tb-dolga",
  ".textbook .explanation pre", ".demo-eq", ".demo-table", ".graf-eq", ".demo-readout", ".lab-table-wrap",
  ".formula-body", ".pad-value", ".fb-summary", ".pilot-scroll", ".tc-scroll", ".lab-bench",
  // kalkulator, grafi, formule
  ".gc-math", ".gc-preview", ".gc-val", ".gc-tbl", ".gc .gc-ex", ".sc-h-expr", ".sc-h-res", ".sc-preview",
  ".sc-live", ".sc-c-val", ".sc-pisi-head", ".un-result", ".tl-v", ".tl-formula", ".tl-mx-res", ".tl-vt-wrap", ".pse-mm-res", ".pse-scroll",
  ".fm-toc", ".fm-f", ".calc-modes", ".tl-rx-sp", ".sol-scroll", ".sc-vars", ".sc-h-note", ".sc-examples",
  // skeniranje
  ".scan-hist .lr-text b", ".scan-hist .lr-text small", ".scan-pick", ".scan-preview", ".scan-problem-tex",
  ".scan-answer-tex", ".scan-approx", ".scan-step-math", ".scan-why",
  // vrstice gumbov in čipov
  ".gm-fresh-row", ".seg", ".chip-row", ".zb-track", ".tk-ctx", ".tk-tablist", ".tk-sub", ".tabs", "#chat-state",
];
// Zgornja vrstica zavihkov ima svoje bledenje (app.js, style.css), zato je tu ne označujemo.
export const IZVZETO = [".topbar .tabs"];
// Brez malih navpičnih drsnikov s puščicama ▲▼ (j 2026-11-04: »never use scrollbars like that again«).
// »overflow-x: auto« sam naredi drsno tudi navpično smer, zato ob formuli, ki za nekaj pik štrli čez vrstico
// (meje integrala, potence), Windows pokaže drsnik s puščicama. Vse drsne vrstice zato navpično obrežemo
// (clip: v vrstici, ki se pomika vstran, velja kot hidden; kjer se ne, ne postane drsna), razen teh:
// NAVPICNE se namenoma pomikajo tudi navzdol, SKRITE so vrstice gumbov s skritim drsnikom, ki na
// računalniku niso drsne (obrezali bi jim obrobo fokusa). ».katex-display« je drsna le v klepetu, učbeniku,
// tekmovanju in karticah, kjer ima že »overflow-y: hidden«; drugje bi ji obrezali meje integrala.
export const NAVPICNE = [".lab-table-wrap", ".tl-vt-wrap", ".lab-bench"];
export const SKRITE = [".seg", ".chip-row", ".tk-ctx", ".tk-tablist", ".tk-sub", ".tabs", "#chat-state", ".katex-display"];
export const BREZ_NAVPICNEGA = DRSNE.filter((s) => !NAVPICNE.includes(s) && !SKRITE.includes(s));

const SEL = DRSNE.join(",");
const NI = IZVZETO.join(",");
const sledeni = new Set();
const pokukano = new WeakSet();
let ro = null;
let io = null;
let caka = false;

const premik = (el) => Math.abs(el.scrollLeft); // v RTL je scrollLeft ≤ 0

// Le ob spremembi: vsak zapis v »style« sproži opazovalca spodaj, ki bi sicer tekel v vsakem okvirju.
const nastavi = (el, k, v) => el.style.getPropertyValue(k) !== v && el.style.setProperty(k, v);

// Najprej preberemo mere vseh vrstic, šele nato pišemo razrede in sloge: branje za vsakim zapisom bi brskalnik
// prisililo, da stran postavi znova za vsako vrstico (list formul ima več sto vrstic; j 6. 11. 2026: takojšnje odpiranje).
function izmeri(el) {
  const cs = getComputedStyle(el);
  const cw = el.clientWidth;
  const sw = el.scrollWidth;
  return { el, cw, sw, max: sw - cw, at: premik(el), ox: cs.overflowX, rtl: cs.direction === "rtl" };
}
function uporabi({ el, cw, sw, max, at, ox, rtl }) {
  const vec = max > 1 && (ox === "auto" || ox === "scroll");
  el.classList.toggle("drs", vec);
  el.classList.toggle("drs-z", vec && at > 1);
  el.classList.toggle("drs-k", vec && at < max - 1);
  // Smer šteje element sam (».sc-preview« je LTR tudi na arabski strani), ne <html dir>.
  el.classList.toggle("drs-rtl", vec && rtl);
  // Položaj in dolžina črte pod vrstico na telefonu (drsniki.css); v RTL se začetek šteje z desne.
  if (vec) {
    const p = Math.min(1, at / max);
    nastavi(el, "--drs-d", (cw / sw).toFixed(3));
    nastavi(el, "--drs-x", `${((rtl ? 1 - p : p) * 100).toFixed(1)}%`);
  }
  if (vec && !pokukano.has(el)) io?.observe(el);
  dosegljiva(el, vec);
}
// Drsna vrstica brez ničesar za fokus (formula, tabela) je dosegljiva s tipko Tab, da jo puščice pomikajo
// (WCAG 2.1.1, axe scrollable-region-focusable). Ko vrstica ni več drsna ali dobi kaj za fokus, tabindex,
// ki smo ga dodali, odstranimo; tabindex, ki ga je element imel že prej, ostane, kot je.
const FOKUS = "a[href],button,input,select,textarea,summary,[tabindex]:not([tabindex^=\"-\"])";
// Skrit gumb (npr. »← Jaz« v Napredku na računalniku, display: none) ne šteje: s tipko Tab do njega ne pridemo.
// Vrstica, ki je sama gumb ali je v gumbu ali povezavi (izraz v vrstici zgodovine skenerja), je že dosegljiva:
// tabindex tam bi bil gnezden interaktivni element (axe nested-interactive) in odvečen korak tipke Tab.
const vidna = (x) => (x.checkVisibility ? x.checkVisibility() : x.getClientRects().length > 0);
const INTERAKTIVNO = "a[href],button,summary,[role=button],[role=link]";
export function dosegljiva(el, vec) {
  const nase = !!el.dataset.drsFokus;
  if (!nase && el.hasAttribute("tabindex")) return;
  const vGumbu = el.matches(INTERAKTIVNO) || !!el.parentElement?.closest(INTERAKTIVNO);
  const rabi = vec && !vGumbu && ![...el.querySelectorAll(FOKUS)].some(vidna);
  if (rabi && !nase) {
    el.setAttribute("tabindex", "0");
    el.dataset.drsFokus = "1";
  } else if (!rabi && nase) {
    el.removeAttribute("tabindex");
    delete el.dataset.drsFokus;
  }
}
// Pogled, ki se na računalniku pomika sam (».narrow« z »overflow-y: auto«, npr. Napredek), brez česar koli za fokus,
// prav tako (axe na #view-progress, K-11). Merimo ga po izrisu (requestAnimationFrame + setTimeout), ko je postavitev
// že narejena, zato branje višine ne vsili nove postavitve; spremembe vsebine pripelje opazovalec sprememb spodaj.
export const POGLED = "main.view";
let pogledi = new Set();
let pogledCaka = false;
function preveriPoglede() {
  pogledCaka = false;
  const vsi = pogledi;
  pogledi = new Set();
  vsi.forEach((v) => {
    if (!v.isConnected) return;
    const vec = !v.hidden && /^(auto|scroll)$/.test(getComputedStyle(v).overflowY) && v.scrollHeight - v.clientHeight > 1;
    dosegljiva(v, vec);
  });
}
function pogledKmalu(v) {
  if (v) pogledi.add(v);
  else document.querySelectorAll(POGLED).forEach((x) => pogledi.add(x));
  if (pogledCaka) return;
  pogledCaka = true;
  requestAnimationFrame(() => setTimeout(preveriPoglede, 0));
}
export function oznaci(el) {
  uporabi(izmeri(el));
}
// Vrstica v delu strani, ki ga brskalnik še ne izriše (content-visibility: auto, kot sirina.js): ne merimo je,
// ker bi merjenje ta del postavilo takoj; pregledamo jo, ko se del izriše.
const neizrisano = (el) => !!el.checkVisibility && !el.checkVisibility({ contentVisibilityAuto: true });

// Na zaslonu na dotik vrstico enkrat rahlo premaknemo in vrnemo, ko je prvič vidna.
// Vrstice, ki se ob odprtju ne smejo premakniti: »Preberi lekcijo« je prvi čip glave pogovora in mora biti viden cel
// (j, 5. 11.: ob odprtju je bil zamaknjen, »Pre« odrezan); rob, ki zbledi, že pove, da se vrstica pomika.
export const BREZ_POKUKA = "#chat-state";
function pokukaj(el) {
  pokukano.add(el);
  io.unobserve(el);
  if (!el.classList.contains("drs") || premik(el) > 1 || el.matches(BREZ_POKUKA)) return;
  const smer = getComputedStyle(el).direction === "rtl" ? -1 : 1;
  const cilj = Math.min(28, el.scrollWidth - el.clientWidth);
  // Če se je učenec medtem sam dotaknil vrstice, je ne vračamo (sicer bi mu jo izpulili izpod prsta).
  let dotik = false;
  const ustavi = () => (dotik = true);
  const DOGODKI = ["pointerdown", "touchstart", "touchmove", "pointermove", "wheel"];
  for (const t of DOGODKI) el.addEventListener(t, ustavi, { once: true, passive: true });
  el.scrollBy({ left: smer * cilj, behavior: "smooth" });
  setTimeout(() => {
    for (const t of DOGODKI) el.removeEventListener(t, ustavi);
    // nazaj le naš pokuk (tudi nedokončan na počasni napravi), ne pomika, ki ga je učenec naredil sam dlje od cilja
    const x = premik(el);
    if (el.isConnected && !dotik && x > 0 && x <= cilj + 2) el.scrollTo({ left: 0, behavior: "smooth" });
  }, 450);
}

// Pregledamo le dele strani, ki so se spremenili (vrstica, v kateri ali pod katero je sprememba), ne vse strani:
// iskanje vseh drsnih vrstic po strani ob vsaki spremembi (meni, tap, tipka Evklidove tipkovnice) je na telefonu
// porabilo ~30–40 ms vsakega tapa (CPU 4×; kliki 20. 11. 2026). Vrstica, ki postane vidna ali spremeni velikost
// (skrit pogled se pokaže, okno se zoži), sproži opazovalca velikosti (ro), ki jo izmeri sam.
// Tu ničesar ne merimo: najdene vrstice znova prijavimo opazovalcu velikosti, ki jih v istem okvirju izmeri po
// postavitvi in pred risanjem (ponovna prijava vedno sproži klic za vidno vrstico), oznake pa zapiše v naslednji
// sličici (AUDIT-171). Merjenje tu (requestAnimationFrame,
// pred postavitvijo) je po tapu vsililo še en preračun sloga novega pogleda (Inštruktor, Nazaj; kliki 20. 11. 2026).
function preglej() {
  caka = false;
  // Del, ki je skrit (pogled, s katerega smo odšli), preskočimo: ko se pokaže, ga sprememba atributa hidden pripelje sem.
  const deli = vseStran || obmocja.size > 40 ? [document] : [...obmocja].filter((el) => el.isConnected && !el.closest("[hidden]"));
  vseStran = false;
  obmocja = new Set();
  if (!deli.length) return;
  sledeni.forEach((el) => el.isConnected || (ro.unobserve(el), io?.unobserve(el), sledeni.delete(el)));
  const najdeni = new Set();
  for (const kje of deli) {
    if (kje === document) pogledKmalu();
    else {
      const v = kje.closest(POGLED);
      if (v) pogledKmalu(v);
      // sprememba okoli pogleda (velikost premičnega okna, public/okna.js) ali pogled, ki se pravkar pokaže v njem
      else kje.querySelectorAll(POGLED).forEach(pogledKmalu);
    }
    const gor = kje !== document && kje.closest(SEL);
    if (gor) najdeni.add(gor);
    kje.querySelectorAll(SEL).forEach((el) => najdeni.add(el));
  }
  najdeni.forEach((el) => {
    if (NI && el.matches(NI)) return;
    sledeni.add(el);
    ro.unobserve(el);
    ro.observe(el);
  });
}

// Kaj pregledati v naslednjem okvirju: vse (document) ali le spremenjene dele.
let vseStran = false;
let obmocja = new Set();
const kmalu = (kje = document) => {
  if (kje === document) vseStran = true;
  else obmocja.add(kje);
  if (caka) return;
  caka = true;
  requestAnimationFrame(preglej);
};
// Vnosno polje samo ne vsebuje drsnih vrstic; višino (app.js autoGrow) mu nastavljamo ob vsakem znaku.
const polje = (m) => m.type === "attributes" && m.attributeName === "style" && /^(INPUT|TEXTAREA)$/.test(m.target.nodeName);

export function initDrsniki() {
  if (ro || typeof ResizeObserver === "undefined") return;
  // :where() ima ničelno prednost: pravilo z »overflow: auto« ali »overflow-y« v CSS ostane, kot je.
  const slog = document.createElement("style");
  slog.id = "drs-navpicno";
  slog.textContent = `:where(${BREZ_NAVPICNEGA.join(",")}) { overflow-y: clip; }`;
  document.head.append(slog);
  // Mere v klicu opazovalca (po postavitvi, pred risanjem: branje ne vsili nove postavitve), zapisi pa v naslednji sličici.
  // AUDIT-171: razredi in slogi (uporabi) spremenijo postavitev; v klicu opazovalca bi to v isti sličici spremenilo
  // velikost že javljenih elementov (WebKit ob zasuku telefona v kalkulatorju: »ResizeObserver loop completed with
  // undelivered notifications«, širina spodnje vrstice zavihkov).
  const mere = new Map();
  let roCaka = 0;
  ro = new ResizeObserver((vnosi) => {
    for (const m of vnosi.map((v) => v.target).filter((el) => !neizrisano(el)).map(izmeri)) mere.set(m.el, m);
    roCaka ||= requestAnimationFrame(() => {
      roCaka = 0;
      const vse = [...mere.values()].filter((m) => m.el.isConnected);
      mere.clear();
      vse.forEach(uporabi);
    });
  });
  document.addEventListener("contentvisibilityautostatechange", (e) => e.skipped || kmalu(e.target), true);
  const dotik = matchMedia("(pointer: coarse)").matches && !matchMedia("(prefers-reduced-motion: reduce)").matches;
  if (dotik && typeof IntersectionObserver !== "undefined") {
    io = new IntersectionObserver((vnosi) => vnosi.forEach((v) => v.intersectionRatio >= 0.9 && pokukaj(v.target)), { threshold: 0.9 });
  }
  document.addEventListener("scroll", (e) => sledeni.has(e.target) && oznaci(e.target), { capture: true, passive: true });
  // »style«: sirina.js formulo pomanjša z velikostjo pisave, kar spremeni širino vsebine, ne pa okvirja.
  // Lastnih zapisov --drs-d/--drs-x (ob vsakem pomiku) ne štejemo, sicer bi vsak pomik pregledal vso stran.
  const brez = (s) => (s || "").replace(/--drs-[dx]:[^;]*;?\s*/g, "").trim();
  const nase = (m) => m.type === "attributes" && m.attributeName === "style" && sledeni.has(m.target) && brez(m.oldValue) === brez(m.target.getAttribute("style"));
  new MutationObserver((ms) => {
    const vse = ms.filter((m) => !nase(m) && !polje(m));
    if (!vse.length) return;
    const tk = document.getElementById("tipkovnica");
    // odpiranje ali zapiranje tipkovnice (hidden) spremeni prostor za stran, zato takrat pregledamo vse
    for (const m of vse) {
      if (tk && m.target === tk && m.type === "attributes") kmalu(document);
      else kmalu(m.type === "characterData" ? m.target.parentElement || document : m.target);
    }
  }).observe(document.body, { subtree: true, childList: true, characterData: true, attributes: true, attributeOldValue: true, attributeFilter: ["style", "hidden", "open"] });
  addEventListener("resize", () => pogledKmalu(), { passive: true }); // ožje okno: pogled lahko postane drsen
  document.fonts?.ready?.then(() => kmalu());
  // Pisava, naložena pozneje (npr. pisave KaTeX ob prvi formuli), spremeni širino vsebine, ne pa vedno okvirja vrstice.
  document.fonts?.addEventListener?.("loadingdone", () => kmalu());
  kmalu();
}
