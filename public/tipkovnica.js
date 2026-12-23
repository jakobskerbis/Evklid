// Evklidova tipkovnica: ena tipkovnica na zaslonu za vso aplikacijo (docs/oblikovanje.md »Evklidova tipkovnica»).
// Na napravah na dotik jo dobi vsako polje za pisanje (inputmode="none", telefonova se ne odpira in zapira),
// razen prijave (e-pošta, geslo), polj z data-system-kb ter datotek, datumov, barv in drsnikov.
// Na računalniku se pokaže samo na zahtevo (gumb Σ v Inštruktorju, meni kalkulatorja).
//
// Klicatelji opišejo polje (ali okvir s polji) s configureKeyboard(el, {...}):
//   layers  plasti: "abc" | "num" | "fx" | "sym" | "kem" ali lastna mreža { id, label, cols, keys: [[napis, vstavi]] }
//   start   začetna plast (ali funkcija polja); enter: "calc" | "check" | "send" | "next" | "newline" | "go" (enterText: napis)
//   parsed  polje bere math.js (kalkulator, skener): tipke vstavijo imena funkcij (floor, stdev …), drugje zapis za ljudi (⌊x⌋, σ)
//   ctx     vrstica nad tipkami: [[napis, vstavi]] ali { label, ins, unit } (ali funkcija polja)
//   math    polje za matematiko (velja tudi pri nastavitvi »Samo za matematiko«); own: polje ima svoje tipke
import { t, currentLang } from "./i18n.js";
import { icon } from "./icons.js";
import { GROUPS, symGroups, chemFormat, ELEMENT_SYMBOLS } from "./symbols.js";
import { stopnja } from "./stopnja.js";
import { chapterProfile, fxGroupFor } from "./graph/tipke-poglavja.js";
import { brisiNazaj } from "./vnos-formul.js";
import {
  layoutFor, FX_GROUPS, CAS_SL, KEM_GROUPS, KEM_LETTERS, KEM_CHARGE, NUM_TOP_MATH, NUM_TOP_TEXT, EMAIL_CHIPS, URL_CHIPS, isUrlField,
  fieldKind, usesOwnKeyboard, applyTemplate, steviloVStevec, steviloIzUlomka, prettyIns, digitFor, autoCapNeeded, doubleSpaceAt, wordsBack, autocorrect, deleteBack, stepCaret, withUnit, PREF_KEY, MODES, parsePrefs, suggest, glideDecode, MOJE_KEY, parseMoje, mojeAdd, mojeDel, mojeFrom,
} from "./tipkovnica-data.js";

const touch = () => typeof matchMedia !== "undefined" && matchMedia("(pointer: coarse)").matches;
const esc = (s) => String(s ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]);
const lsGet = (k) => {
  try {
    return localStorage.getItem(k);
  } catch {
    return null;
  }
};

let prefs = parsePrefs(lsGet(PREF_KEY));
// »Moje tipke« na napravi (tipkovnica-data.js MOJE_KEY)
let moje = parseMoje(lsGet(MOJE_KEY));
const saveMoje = (m) => {
  moje = m;
  try {
    localStorage.setItem(MOJE_KEY, JSON.stringify(m));
  } catch {}
};
const savePrefs = () => {
  try {
    localStorage.setItem(PREF_KEY, JSON.stringify(prefs));
  } catch {}
};
const configs = new WeakMap(); // polje ali okvir → nastavitve
const origMode = new WeakMap(); // polje → izvirni inputmode (null: ga ni bilo)
const numShadow = new WeakMap(); // type=number: vpisano besedilo (brskalnik »3.« ne sprejme kot vrednost)
let studentSettings = () => null;
let chapterOf = () => null; // poglavje, iz katerega je odprt kalkulator (tipke-poglavja.js)
let lastProfile; // f(x) odpre skupino poglavja samo ob novem poglavju; učenčeva izbira potem ostane
let words = null; // seznam za predloge (naloži se, ko so predlogi vklopljeni)
let starts = null; // predlogi, ko se beseda še ne piše

const S = { open: false, field: null, cfg: {}, kind: null, layers: [], layer: null, shift: 0, shiftAt: 0, fxg: "trig", symg: null, kemg: "el", kemL: "C", sys: null, explicit: false };
let board = null;
let keys = []; // data-k → dejanje

// ---------- nastavitve polj ----------

/** Opiši polje ali okvir s polji (velja za vsa polja v njem). */
export function configureKeyboard(el, cfg) {
  if (el) configs.set(el, cfg || {});
}
/** Nastavitve učenca za vrstni red skupin Σ (raven, predmet). */
export function setKeyboardContext({ settings, chapter } = {}) {
  if (settings) studentSettings = settings;
  if (chapter) chapterOf = chapter;
}
export const keyboardPrefs = () => ({ ...prefs });

function configFor(field) {
  for (let el = field; el; el = el.parentElement) if (configs.has(el)) return configs.get(el);
  return {};
}
const val = (v, field) => (typeof v === "function" ? v(field) : v);
const orig = (f) => (origMode.has(f) ? origMode.get(f) : f.getAttribute("inputmode"));
// Izris formule čez polje (public/predogled-vnosa.js) šteje kot polje samo.
const textField = (el) => el?.closest?.(".vnos-izris")?.vnosPolje || el?.closest?.("input, textarea, [contenteditable='true'], [contenteditable='']") || null;
const visible = (el) => !!el && el.isConnected && el.getClientRects().length > 0;

// Polje dobi našo tipkovnico samo od sebe (dotik, nastavitev, ni »svoje« tipkovnice, ni telefonove za to polje).
const isOwn = (f) => !!configFor(f).own || !!f.closest("[data-kb-own]");
export function autoEligible(f) {
  if (!f || !touch() || f === S.sys || isOwn(f)) return false;
  const cfg = configFor(f);
  return usesOwnKeyboard(f, prefs.mode, { math: !!cfg.math, inputmode: orig(f) });
}
function prepare(f) {
  if (!origMode.has(f)) origMode.set(f, f.getAttribute("inputmode"));
  f.setAttribute("inputmode", "none");
}
function release(f) {
  if (!f || !origMode.has(f)) return;
  const v = origMode.get(f);
  origMode.delete(f);
  if (v == null) f.removeAttribute("inputmode");
  else f.setAttribute("inputmode", v);
}

// ---------- plasti ----------

const LAYER_LABEL = { abc: "ABC", num: "123", fx: "f(x)", sym: "Σ" };
function layerList() {
  const L = val(S.cfg.layers, S.field);
  if (!L) return S.kind === "num" ? ["num"] : ["abc", "num", "sym"];
  return L;
}
const layerId = (l) => (typeof l === "string" ? l : l.id);
const layerObj = (id) => S.layers.find((l) => layerId(l) === id) || S.layers[0];
function startLayer(opt) {
  const ids = S.layers.map(layerId);
  const want = opt || val(S.cfg.start, S.field) || (S.kind === "num" ? "num" : ids[0]);
  return ids.includes(want) ? want : ids[0];
}

// ---------- odpiranje in zapiranje ----------

/** Odpri tipkovnico za polje (tudi na računalniku). opts.layer: začetna plast. */
export function openKeyboard(field, { layer } = {}) {
  if (!field || !field.isConnected) return;
  initKeyboard();
  const cfg = configFor(field);
  const kind = fieldKind(field, orig(field)) || "text";
  const same = S.field && S.cfg === cfg && S.kind === kind;
  if (S.field && S.field !== field && !autoEligible(S.field)) release(S.field);
  if (S.sys === field) S.sys = null;
  S.explicit = !autoEligible(field);
  if (S.field !== field) dejanja = []; // vrstica dejanj nad tipkami je od polja (UX-110)
  if (S.field !== field) clearTimers(); // držan ⌫/←/→ ne briše naprej v novem polju
  S.field = field;
  S.cfg = cfg;
  S.kind = kind;
  S.layers = layerList();
  if (layer || !same || !S.layers.some((l) => layerId(l) === S.layer)) S.layer = startLayer(layer);
  S.shift = 0;
  S.corr = null;
  // novo poglavje: plast f(x) začne s skupino tega poglavja (kotne funkcije, potence, statistika …)
  let prof = null;
  try {
    prof = chapterProfile(chapterOf());
  } catch {}
  if (prof !== lastProfile) {
    lastProfile = prof;
    const g = fxGroupFor(prof);
    if (g) S.fxg = g;
  }
  if (S.layer === "abc") autoShift();
  prepare(field);
  if (document.activeElement !== field) field.focus({ preventScroll: true });
  const was = S.open;
  S.open = true;
  // Polje v modalnem oknu (<dialog>, npr. ustno spraševanje): tipkovnica gre v okno, sicer je pod njim in nedosegljiva.
  // Tudi če je bila tipkovnica odstranjena z vsebino okna (!board.isConnected), jo spet vstavimo.
  const host = field.closest("dialog[open]") || document.body;
  if (board.parentElement !== host || !board.isConnected) host.appendChild(board);
  // Okno se zapre (npr. kviz, ustno): tipkovnica gre z njim, zato jo zapremo (sicer ostaneta tk-open in odmik).
  if (host !== document.body && !host.tkZapri) {
    host.tkZapri = true;
    host.addEventListener("close", () => S.open && board.parentElement === host && hideKeyboard());
  }
  board.hidden = false;
  document.body.classList.add("tk-open");
  render();
  if (prefs.words) loadWords();
  requestAnimationFrame(() => lift(field, !was));
  emit();
}

/** Skrij tipkovnico. blur: na telefonu polje izgubi fokus (kazalec izgine). */
export function hideKeyboard({ blur = false } = {}) {
  nehajSlediti?.();
  if (!S.open) return;
  S.open = false;
  dejanja = [];
  clearTimers(); // držanje ⌫ / ← / → se ustavi
  closePop();
  trailEnd(true);
  S.lastGlide = null;
  if (board) board.hidden = true;
  document.body.classList.remove("tk-open");
  document.documentElement.style.setProperty("--tk-h", "0px");
  const f = S.field;
  if (f && !autoEligible(f)) release(f);
  if (blur && f && touch() && document.activeElement === f) f.blur();
  emit();
}

/** Odpri (ali zapri, če je že odprta na tej plasti) za polje. Vrne, ali je odprta. */
export function toggleKeyboard(field, opts = {}) {
  if (S.open && S.field === field && (!opts.layer || S.layer === opts.layer)) {
    hideKeyboard();
    return false;
  }
  openKeyboard(field, opts);
  return true;
}
export const keyboardOpenFor = (field) => S.open && (!field || S.field === field || field.contains?.(S.field));
export const keyboardLayer = () => (S.open ? S.layer : null);

let emitN = 0; // šteje spremembe stanja tipkovnice (dotik zunaj jo zapre le, če je nihče ni spremenil)
function emit() {
  emitN++;
  window.dispatchEvent(new CustomEvent("evklid:tipkovnica", { detail: { open: S.open, field: S.field, layer: S.layer } }));
}

// Isti pogoj kot v tipkovnica.css (UX-106): tam tipkovnica stoji desno čez vso višino.
const OB_STRANI = "(orientation: landscape) and (max-height: 500px) and (min-width: 600px)";
// Vsebina se enkrat dvigne: polje mora biti vidno nad tipkovnico.
function lift(field, first) {
  if (!S.open || !board) return;
  const h = board.offsetHeight;
  document.documentElement.style.setProperty("--tk-h", h + "px");
  const r = field.getBoundingClientRect();
  const bottom = meja(h);
  if (first && pokaziNalogo(field, r, bottom)) return slediNalogi(field), osveziDejanja();
  if (r.bottom > bottom || r.top < 0) field.scrollIntoView({ block: first ? "center" : "nearest" });
  // Novo polje ob odprti tipkovnici (naslednja naloga po »Tega še ne znam«): vrstica dejanj za novo kartico (pregled #1395).
  osveziDejanja();
}

// Spodnji rob vidnega dela nad tipkovnico. Ležeč telefon: tipkovnica stoji desno čez vso višino (tipkovnica.css, isti
// pogoj), polja od spodaj ne prekrije. Pogoj iz CSS, ne iz lege plošče: ob odpiranju je plošča še sredi animacije.
function meja(h = board.offsetHeight) {
  const ob = matchMedia(OB_STRANI).matches;
  return (window.visualViewport?.height || innerHeight) - (ob ? 0 : h) - 8;
}

// Besedilo naloge lahko zraste po odprtju tipkovnice (pisave ali KaTeX pridejo pozneje, počasna povezava): polje bi
// zdrsnilo pod tipkovnico (pregled profila B 1. 12.: 4 od 10 pri pisavah z zamikom 1,5 s). Zato do 10 s ob vsaki
// spremembi velikosti kartice vsebino po potrebi dvignemo (pogled pomaknemo le navzdol), dokler je tipkovnica odprta
// za to polje. Sledenje se konča, ko učenec odda odgovor (»Preveri«: aplikacija tedaj pokaže povratno informacijo) ali
// ob pomiku navzgor, ki ga ni naredilo sledenje (učenec z drsnikom ali tipkami, aplikacija), pregled #1243: po »Preveri«
// je sledenje pogled vleklo nazaj do polja, povratna informacija je ostala pod tipkovnico.
let nehajSlediti = null;
// Kartica naloge: Vadnica, pole, tekmovanja (.card.task) in naloga preizkusa znanja v pilotu (.pn-quiz-task, UX-143:
// na 360 × 740 je tipkovnica prekrila »Tega še ne znam«).
const NALOGA = ".card.task, .pn-quiz-task";
function slediNalogi(field) {
  nehajSlediti?.();
  const card = field.closest(NALOGA);
  if (!card || typeof ResizeObserver !== "function") return;
  const sc = drsnik(field);
  const poz = () => (sc ? sc.scrollTop : scrollY);
  let zadnja = poz();
  const rocno = () => konec();
  // Pomik navzgor, ki ga ni naredil pokaziNalogo (ta pogled le dviguje), je učenčev.
  const pomik = (e) => {
    if (e.target !== (sc || document)) return;
    const p = poz();
    if (p < zadnja - 1) return konec();
    zadnja = p;
  };
  const ro = new ResizeObserver(() => {
    if (!S.open || S.field !== field || !field.isConnected) return konec();
    pokaziNalogo(field, field.getBoundingClientRect(), meja(), true);
    zadnja = poz();
    osveziDejanja();
  });
  const cas = setTimeout(konec, 10000);
  const form = field.form;
  function konec() {
    ro.disconnect();
    clearTimeout(cas);
    removeEventListener("wheel", rocno, true);
    removeEventListener("touchmove", rocno, true);
    removeEventListener("scroll", pomik, true);
    form?.removeEventListener("submit", rocno, true);
    if (nehajSlediti === konec) nehajSlediti = null;
  }
  addEventListener("wheel", rocno, { capture: true, passive: true });
  addEventListener("touchmove", rocno, { capture: true, passive: true });
  addEventListener("scroll", pomik, { capture: true, passive: true });
  form?.addEventListener("submit", rocno, true);
  ro.observe(card);
  nehajSlediti = konec;
}

// Drsni pogled, v katerem je polje (npr. #view-auth na telefonu), ali null, če drsi okno.
function drsnik(field) {
  let sc = field.parentElement;
  while (sc && sc !== document.body && !(/(auto|scroll)/.test(getComputedStyle(sc).overflowY) && sc.scrollHeight > sc.clientHeight)) sc = sc.parentElement;
  return sc === document.body ? null : sc;
}

// Naloga (Vadnica, pole, tekmovanja): besedilo naloge mora ostati vidno nad tipkovnico (pilot 1. 12. 2026: na telefonu
// je »center« polje dvignil na sredino, besedilo pa je zdrsnilo pod glavo; vidno je bilo le »… ulomek).«). Kartica, ki
// gre cela med glavo in tipkovnico, je cela nad tipkovnico, tudi gumbi pod poljem (»Namig«, »Tega še ne znam«; pregled
// profila B 1. 12.), z najmanjšim premikom. Rob okoli nje je 8 px ali manj, če gre ravno še na zaslon (pregled #1243:
// kartica 440 px v prostoru 448 px je pustila gumb pod tipkovnico). Daljša kartica gre na vrh, če je polje tedaj nad
// tipkovnico, tudi ko je polje že vidno (gumb pod njim gre tako na zaslon, pregled #1243); sicer je polje tik nad
// tipkovnico in nad njim čim več besedila. samoNavzdol (slediNalogi): vsebino le dvignemo, pogleda nazaj navzgor ne
// vlečemo. Vrne false, če polje ni v nalogi (klepet, orodja): tam ostane scrollIntoView,
// le da ležeče (tipkovnica ob strani, OB_STRANI) polje, ki je že na zaslonu, ne premakne več.
function pokaziNalogo(field, r, bottom, samoNavzdol = false) {
  const card = field.closest(NALOGA);
  if (!card) return false;
  const sc = drsnik(field);
  // Zgornji rob vidnega dela: drsni pogled (pod glavo) ali, če drsi okno, pritrjena glava.
  const glava = document.querySelector("body > .topbar");
  const zgoraj = sc ? sc.getBoundingClientRect().top : glava && /fixed|sticky/.test(getComputedStyle(glava).position) ? glava.getBoundingClientRect().bottom : 0;
  const k = card.getBoundingClientRect();
  const tk = bottom + 8; // zgornji rob tipkovnice (ležeče spodnji rob zaslona)
  const rob = Math.max(0, Math.min(8, (tk - zgoraj - k.height) / 2));
  const vrh = k.top - zgoraj - rob; // premik, ki postavi kartico na vrh
  let d;
  if (k.height <= tk - zgoraj) d = Math.min(Math.max(0, k.bottom - tk + rob), vrh);
  else {
    const spodaj = r.bottom - bottom; // premik, ki postavi polje tik nad tipkovnico
    d = Math.max(spodaj, vrh);
  }
  if (samoNavzdol) d = Math.max(0, d);
  // Ob prvi postavitvi se pomakne vedno, tudi za 0: takojšen pomik ustavi gladki pomik aplikacije (nextPractice
  // scrollIntoView »smooth«), ki bi sicer tekel naprej proti cilju, izračunanemu pred tipkovnico (pregled #1243:
  // ležeče 844 × 390 je kartica ostala pod zaslonom, [878, 1184]).
  if (Math.abs(d) >= 1 || !samoNavzdol) (sc || window).scrollBy({ top: Math.abs(d) >= 1 ? d : 0, behavior: "instant" });
  return true;
}

// Gumbi pod poljem v kartici naloge (»Namig«, »Tega še ne znam«, »Preskoči«), ki jih tipkovnica prekrije: dolga naloga na
// majhnem telefonu (UX-110, 360 × 740: v 17 od 23 tem je bil gumb pod tipkami, dosegljiv šele po zaprtju tipkovnice).
// Tipkovnica jih tedaj pokaže v vrstici zavihkov (desno, pred ⌄); dotik sproži pravi gumb (j 7. 12. 2026: pred pilotom).
// V vrstici zavihkov, ne v novi vrstici: višja tipkovnica bi na majhnem telefonu skrila besedilo naloge (AUDIT-107,
// 390 × 664). Ležeče je tipkovnica ob strani in gumbov ne prekrije.
const DEJANJA = '#hint-btn, #p-skip, #c-skip, [data-pn="quiz-skip"]';
let dejanja = [];
function prekriti(field) {
  const card = S.open && field?.isConnected ? field.closest(NALOGA) : null;
  if (!card || !board || matchMedia(OB_STRANI).matches) return [];
  const vrh = meja() + 8; // končni zgornji rob tipkovnice (ob odpiranju je plošča še sredi animacije)
  // Prekrit je gumb, ki ni ves nad tipkovnico (tudi napol prekrit gumb je slabo dosegljiv).
  // Onemogočen gumb (npr. »Namig« med nalaganjem namiga) ostane v vrstici, onemogočen: sicer bi izginil, ko po 10 s ni več
  // sledenja kartici (pregled #1395).
  return [...card.querySelectorAll(DEJANJA)].filter((b) => b.getClientRects().length && b.getBoundingClientRect().bottom > vrh + 1);
}
// Primerjamo element, napis (»Namig« → »Še en namig«) in onemogočenost.
const odtis = (b) => `${b.innerHTML}|${b.disabled}`;
function osveziDejanja() {
  const nova = prekriti(S.field);
  if (nova.length === dejanja.length && nova.every((b, i) => b === dejanja[i] && odtis(b) === dejanja.odtisi?.[i])) return;
  dejanja = nova;
  dejanja.odtisi = nova.map(odtis);
  render();
  // Vrstica spremeni višino tipkovnice: polje mora ostati nad njo.
  const f = S.field;
  if (!f?.isConnected) return;
  document.documentElement.style.setProperty("--tk-h", board.offsetHeight + "px");
  pokaziNalogo(f, f.getBoundingClientRect(), meja(), true);
}
const dejanjaHtml = () =>
  dejanja.length ? `<div class="tk-dejanja">${dejanja.map((b) => key(b.textContent.trim(), { a: "dejanje", el: b }, { cls: "dej", html: b.innerHTML }).replace("<button ", b.disabled ? "<button disabled " : "<button ")).join("")}</div>` : "";

// Telefonova tipkovnica za to polje (jeziki z načinom za znake). Ostane, dokler se učenec ne dotakne
// česa drugega: telefon polje ob odpiranju tipkovnice za hip odfokusira, zato izguba fokusa ne šteje (#247).
function toSystem() {
  const f = S.field;
  if (!f) return;
  S.sys = f;
  hideKeyboard();
  release(f);
  f.blur();
  f.focus({ preventScroll: true });
}
const scopeOf = (f) => f.closest("[data-kb-scope]") || f.closest("form") || f;

// ---------- risanje ----------

function key(label, act, { cls = "", aria = "", hint = "", html = "", role = "", tip = "" } = {}) {
  const i = keys.push(act) - 1;
  return `<button type="button" class="tk-k ${cls}" data-k="${i}"${role ? ` role="${role}"` : ""}${aria ? ` aria-label="${esc(aria)}"` : ""}${tip ? ` title="${esc(tip)}"` : ""}>${html || esc(label)}${hint ? `<span class="tk-v" aria-hidden="true">${esc(hint)}</span>` : ""}</button>`;
}
const chip = (label, act, cls = "") => {
  const i = keys.push(act) - 1;
  return `<button type="button" class="tk-chip ${cls}" data-k="${i}">${esc(label)}</button>`;
};
const decimal = () => {
  if (S.field?.type === "number") return ".";
  try {
    return (1.5).toLocaleString(currentLang()).includes(",") ? "," : ".";
  } catch {
    return ",";
  }
};
const bsKey = (cls = "fn w15") => key("", { a: "bs" }, { cls, aria: t("sc.del"), html: icon("delete") });
const leftKey = () => key("", { a: "l" }, { cls: "fn", aria: t("sc.left"), html: icon("arrow-left") });
const rightKey = () => key("", { a: "r" }, { cls: "fn", aria: t("sc.right"), html: icon("arrow-right") });
const spaceKey = (cls = "w5") => key("", { a: "sp" }, { cls: `space ${cls}`, aria: t("tk.space") });

function enterMode() {
  const m = val(S.cfg.enter, S.field);
  if (m) return m;
  if (S.field?.tagName === "TEXTAREA" || S.field?.isContentEditable) return "newline";
  return "next";
}
function goKey(cls = "w2") {
  const m = enterMode();
  const text = val(S.cfg.enterText, S.field);
  const napis = (s) => key(s, { a: "go" }, { cls: `go txt ${s.length > 7 ? "dolg " : ""}${cls}` });
  if (text || m === "check") return napis(text || t("task.check"));
  if (m === "calc") return key("=", { a: "go" }, { cls: `go ${cls}`, aria: t("sc.equals") });
  if (m === "next") return napis(t("tk.next"));
  if (m === "send") return key("", { a: "go" }, { cls: `go ${cls}`, aria: t("chat.send"), html: icon("send") });
  return key("", { a: "go" }, { cls: `go ${cls}`, aria: t("tk.newline"), html: icon("corner-down-left") });
}

function ctxChips() {
  const auto0 = String(S.field?.getAttribute("autocomplete") || "") + " " + String(orig(S.field) || "");
  const url = isUrlField(S.field) || /\burl\b/.test(auto0);
  const mail = !url && (S.field?.type === "email" || /\bemail\b/.test(auto0));
  if (url || mail) {
    const paste = chip(t("tk.paste"), { a: "paste" }, "paste");
    return { words: false, html: paste + (url ? URL_CHIPS : EMAIL_CHIPS).map(([l, v]) => chip(l, { a: "lit", v })).join("") };
  }
  // po drsenju: drugi kandidati (tudi ko so predlogi besed izklopljeni); tap zamenja drsano besedo
  const g = S.layer === "abc" && S.lastGlide && glideValid(S.field, S.lastGlide) ? S.lastGlide : null;
  if (g) {
    const alts = g.cands.filter((x) => x !== g.cur);
    return { words: true, glide: true, html: alts.map((x) => chip(glideCase(x, g.shift), { a: "gword", v: x }, "word")).join("") };
  }
  if (prefs.words && S.layer === "abc" && words) {
    const w = currentWord();
    const v = String(S.field?.value ?? S.field?.textContent ?? "");
    const r = S.field && sel(S.field);
    // vezne besede samo za presledkom (za »2« ali »?« bi se zlepile: »2je«)
    const kind = !v.trim() ? "start" : r && /\s$/.test(v.slice(0, r[0])) ? "next" : null;
    const list = w ? suggest(words, w) : (kind && starts?.[kind]) || [];
    return { words: true, html: list.map((x) => chip(x, { a: "word", v: x }, "word")).join("") };
  }
  let list = val(S.cfg.ctx, S.field);
  const auto = String(S.field?.getAttribute("autocomplete") || "") + " " + String(orig(S.field) || "");
  if (!list && /\bemail\b/.test(auto)) list = EMAIL_CHIPS;
  if (!list?.length) return { words: false, html: "" };
  return {
    words: false,
    html: list
      .map((c) => {
        const o = Array.isArray(c) ? { label: c[0], ins: c[1] ?? c[0] } : c;
        // { layer }: »Vse tipke« odpre plast (tipke teme nad tipkovnico, tutorChips)
        if (o.layer) return chip(o.i18n ? t(o.i18n) : o.label, { a: "layer", v: o.layer }, "all");
        return chip(o.label, o.unit ? { a: "unit", v: o.ins ?? o.label } : { a: "ins", v: o.ins ?? o.label }, o.unit ? "unit" : "");
      })
      .join(""),
  };
}

function tabsHtml() {
  const tabs = S.layers.length > 1
    ? S.layers
        .map((l) => {
          const id = layerId(l);
          const label = typeof l === "object" ? l.label : id === "kem" ? t("tk.l.kem") : LAYER_LABEL[id] || id;
          const on = id === S.layer;
          const i = keys.push({ a: "layer", v: id }) - 1;
          return `<button type="button" class="tk-tab${on ? " on" : ""}" role="tab" aria-selected="${on}" data-k="${i}">${esc(label)}</button>`;
        })
        .join("")
    : "";
  const h = keys.push({ a: "hide" }) - 1;
  return `<div class="tk-tabs"><div class="tk-tablist" role="tablist" aria-label="${esc(t("tk.label"))}">${tabs}</div>${dejanjaHtml()}<button type="button" class="tk-hide" data-k="${h}" aria-label="${esc(t("gc.hideKeypad"))}">${icon("chevron-down")}</button></div>`;
}

/** Različice za dolg pritisk: v zgornji vrsti najprej številka (kot Gboard), nato črke z znaki. */
function varsFor(c) {
  const lay = layoutFor(currentLang());
  const d = digitFor(lay.rows, c);
  return [...(d ? [d] : []), ...(lay.variants[c] || [])];
}
// Gboard v besedilu: velika začetnica, dva presledka = pika, samopopravek (s predlogi). Ne v matematiki,
// e-pošti, povezavah ali polju z autocapitalize="off"/"none".
function prose() {
  const f = S.field;
  if (!f || S.kind !== "text" || S.cfg.math || S.layer !== "abc" || isUrlField(f)) return false;
  if (/\bemail\b/.test(String(f.getAttribute("autocomplete") || "") + " " + String(orig(f) || "") + " " + String(f.type || ""))) return false;
  return !/^(off|none)$/i.test(f.getAttribute("autocapitalize") || "");
}
function before() {
  const f = S.field;
  const r = f && sel(f);
  return r ? f.value.slice(0, r[0]) : null;
}
/** Samodejni ⇧ na začetku stavka; ročno izbranega ali zaklenjenega ne spreminja. */
function autoShift() {
  if (S.shift === 2 || (S.shift === 1 && !S.autoShift)) return;
  const b = prose() ? before() : null;
  const want = b !== null && autoCapNeeded(b) && !layoutFor(currentLang()).caseless;
  S.shift = want ? 1 : 0;
  S.autoShift = want;
}

function abcHtml() {
  const lay = layoutFor(currentLang());
  const up = (c) => {
    const u = c.toLocaleUpperCase(currentLang());
    return S.shift && u.length === 1 ? u : c;
  };
  const letter = (c) => {
    const v = varsFor(c);
    const show = digitFor(lay.rows, c) || !lay.hints || lay.hints.includes(c);
    return key(up(c), { a: "char", v: c }, { hint: v[0] && show ? up(v[0]) : "" });
  };
  const [r1, r2, r3] = lay.rows;
  // krajša vrsta je na sredini (kot Gboard: a–l zamaknjene za pol tipke), tipke ostanejo enako široke kot zgoraj
  const pad = (r) => (r.length < r1.length ? `<span class="tk-pad" style="flex-grow:${(r1.length - r.length) / 2}" aria-hidden="true"></span>` : "");
  const shift = lay.caseless ? "" : key("⇧", { a: "sh" }, { cls: `fn w15 shift${S.shift ? " on" : ""}${S.shift === 2 ? " lock" : ""}`, aria: t("tk.shift") });
  const email = /\bemail\b/.test(String(S.field?.getAttribute("autocomplete") || "") + " " + String(orig(S.field) || ""));
  const slot = email ? key("@", { a: "lit", v: "@" }, { cls: "fn" }) : lay.globe ? key("🌐", { a: "globe" }, { cls: "fn", aria: t("tk.globe") }) : key("-", { a: "ins", v: "-" }, { cls: "fn" });
  const toNum = S.layers.some((l) => layerId(l) === "num") ? key("?123", { a: "layer", v: "num" }, { cls: "fn w15 sm", aria: "123" }) : "";
  const comma = key(lay.comma, { a: "char", v: lay.comma }, { hint: lay.variants[lay.comma]?.[0] || "" });
  const dot = key(".", { a: "char", v: "." }, { hint: lay.variants["."]?.[0] || "" });
  // Vrstice so vedno od leve proti desni (tudi arabščina: ض levo zgoraj kot na telefonu; tipkovnica.css).
  // spodnja vrsta kot Gboard (j, 4. 11.): ?123 , [-|@|🌐] presledek . Enter
  return `<div class="tk-row">${r1.map(letter).join("")}</div>
    <div class="tk-row">${pad(r2)}${r2.map(letter).join("")}${pad(r2)}</div>
    <div class="tk-row">${shift}${r3.map(letter).join("")}${bsKey()}</div>
    <div class="tk-row">${toNum}${comma}${slot}${spaceKey()}${dot}${goKey()}</div>`;
}

function numHtml() {
  const d = decimal();
  if (S.kind === "num" && !S.cfg.layers) {
    const cells = ["7", "8", "9", "BS", "4", "5", "6", "−", "1", "2", "3", "D", "L", "0", "R", "GO"];
    return `<div class="tk-grid" style="--cols:4">${cells
      .map((c) => (c === "BS" ? bsKey("fn") : c === "L" ? leftKey() : c === "R" ? rightKey() : c === "GO" ? goKey("") : c === "D" ? key(d, { a: "ins", v: d }) : c === "−" ? key("−", { a: "ins", v: "-" }, { cls: "fn" }) : key(c, { a: "ins", v: c }, { cls: "dig" })))
      .join("")}</div>`;
  }
  const math = S.cfg.math || S.layers.some((l) => layerId(l) === "fx");
  // način »calc«: tipka = je izračunaj (GO), zato je zgoraj ni še enkrat kot znak
  const topKeys = (math ? NUM_TOP_MATH : NUM_TOP_TEXT).filter(([l]) => !(l === "=" && enterMode() === "calc"));
  const top = topKeys.map(([l, ins]) => key(l, { a: "ins", v: ins }, { cls: "fn sm" })).join("");
  const cells = ["7", "8", "9", "÷", "BS", "4", "5", "6", "×", "L", "1", "2", "3", "−", "R", "0", "D", math ? "x" : "=", "+", "GO"];
  const ins = { "÷": ":", "×": "·", "−": "-" };
  const grid = cells
    .map((c) => (c === "BS" ? bsKey("fn") : c === "L" ? leftKey() : c === "R" ? rightKey() : c === "GO" ? goKey("") : c === "D" ? key(d, { a: "ins", v: d }) : key(c, { a: "ins", v: ins[c] || c }, { cls: /\d/.test(c) ? "dig" : "" })))
    .join("");
  return `<div class="tk-grid" style="--cols:${topKeys.length}">${top}</div><div class="tk-grid" style="--cols:5">${grid}</div>`;
}

function subtabs(list, cur, act) {
  return `<div class="tk-sub" role="tablist">${list
    .map(([id, label]) => {
      const i = keys.push({ a: act, v: id }) - 1;
      return `<button type="button" role="tab" class="tk-subtab${id === cur ? " on" : ""}" aria-selected="${id === cur}" aria-label="${esc(label)}" data-k="${i}">${esc(label)}</button>`;
    })
    .join("")}</div>`;
}

/** Stran »Moje«: učenčeve tipke, »+« (doda izbrano ali zapis pred kazalcem) in »Uredi« (tap odstrani). */
function mojeHtml(sec, cols) {
  const list = moje[sec] || [];
  const ed = S.mojeEdit && list.length;
  const ks = list.map((x) =>
    ed
      ? key(x, { a: "mojeDel", v: x, sec }, { cls: "sm moje del", aria: t("tk.mojeDel", { s: x }), html: `<span aria-hidden="true">×</span>${chemLabel(x)}` })
      : key(x, { a: "lit", v: x, moje: true }, { cls: "sm moje", html: chemLabel(x) }),
  );
  const add = key("+", { a: "mojeAdd", v: sec }, { cls: "fn sm", aria: t("tk.mojeAdd") });
  const edit = list.length ? key(t(ed ? "tk.mojeDone" : "tk.mojeEdit"), { a: "mojeEdit" }, { cls: "fn word sm w15" }) : "";
  const hint = list.length ? "" : `<span class="tk-moje-hint">${esc(t("tk.mojeHint"))}</span>`;
  return `<div class="tk-grid tk-scroll" style="--cols:${cols}">${ks.join("")}${add}${edit}${hint}</div>`;
}

function fxHtml() {
  if (!FX_GROUPS.some(([id]) => id === S.fxg)) S.fxg = FX_GROUPS[0][0];
  const g = FX_GROUPS.find(([id]) => id === S.fxg);
  const toNum = S.layers.some((l) => layerId(l) === "num") ? key("123", { a: "layer", v: "num" }, { cls: "fn sm w15" }) : "";
  return `${subtabs(FX_GROUPS.map(([id, k]) => [id, t(k)]), S.fxg, "fxg")}
    ${S.fxg === "moje" ? mojeHtml("mat", 5) : `<div class="tk-grid tk-scroll" style="--cols:5">${g[2].map(([l, ins]) => fxKey(g[0], l, ins)).join("")}</div>`}
    <div class="tk-row">${toNum}${leftKey()}${rightKey()}${bsKey()}${goKey()}</div>`;
}

// skupini Algebra in Analiza: v slovenščini poenostavi/razvij/razstavi/reši/integriraj/limita, drugje angleška imena
// (kot na kalkulatorjih CAS)
function fxKey(group, l, ins) {
  const cas = (group === "alg" || group === "ana") && CAS_SL[l];
  const sl = cas && /^sl/.test(currentLang() || "sl");
  const cls = cas ? "sm word" : "sm";
  return sl ? key(CAS_SL[l], { a: "ins", v: ins.replace(l, CAS_SL[l]) }, { cls }) : key(l, { a: "ins", v: ins }, { cls });
}

function symName(g) {
  return g === "analiza" ? t("sc.grp.ana") : g === "moje" ? t("tk.moje") : t(`tk.g.${g}`);
}
function symHtml() {
  const s = studentSettings() || {};
  const all = [...symGroups(stopnja(s), s.subject, S.layers.some((l) => layerId(l) === "kem")), "moje"];
  if (!all.includes(S.symg)) S.symg = all[0];
  const tabs = subtabs(all.map((g) => [g, symName(g)]), S.symg, "symg");
  // Σ → Kemija: iste strani kot zavihek »Kem« (j, 13. 11.), strani v drugi, nižji vrsti čipov
  if (S.symg === "kemija") return tabs + kemBody(true);
  if (S.symg === "moje") return `${tabs}${mojeHtml("sym", 6)}<div class="tk-row">${leftKey()}${rightKey()}${bsKey()}${goKey()}</div>`;
  const sl = currentLang() === "sl";
  return `${tabs}
    <div class="tk-grid tk-scroll" style="--cols:6">${GROUPS[S.symg].keys.map((k) => key(k.label, { a: "ins", v: k.ins }, { cls: "sym", aria: sl && k.title ? k.title : "" })).join("")}</div>
    <div class="tk-row">${leftKey()}${rightKey()}${bsKey()}${goKey()}</div>`;
}

// ---------- kemija ----------

const SUB_D = "₀₁₂₃₄₅₆₇₈₉";
const SUP_D = { "⁰": "0", "¹": "1", "²": "2", "³": "3", "⁴": "4", "⁵": "5", "⁶": "6", "⁷": "7", "⁸": "8", "⁹": "9", "⁺": "+", "⁻": "−" };
/** Napis s pravimi (večjimi) indeksi in nadpisi: »NO₃« → NO<sub>3</sub>, »e⁻« → e<sup>−</sup>; drobni ₃ v pisavi se ne bere. */
function chemLabel(s) {
  // ovito v <span>: tipka je mreža (place-items), sicer bi bil indeks pod besedilom
  return "<span>" + esc(s)
    .replace(/[₀-₉]+/g, (m) => `<sub>${[...m].map((c) => SUB_D.indexOf(c)).join("")}</sub>`)
    .replace(/[⁰¹²³⁴⁵⁶⁷⁸⁹⁺⁻]+/g, (m) => `<sup>${[...m].map((c) => SUP_D[c]).join("")}</sup>`) + "</span>";
}
// imena elementov za aria-label in namig na strani »Vsi elementi« (naložijo se ob prvem odprtju strani)
let elNames = null;
function loadElNames() {
  if (elNames) return;
  elNames = {};
  import("./graph/pse-data.js")
    .then((m) => {
      elNames = Object.fromEntries(m.ELEMENTS.map((e) => [e.sym, e]));
      // med pritiskom ne rišemo znova (tipka bi izginila izpod prsta): počakamo, da se prst dvigne
      const again = () => S.open && S.kemg === "pse" && (down ? setTimeout(again, 250) : render());
      again();
    })
    .catch(() => (elNames = null)); // brez povezave: ob naslednjem odprtju strani poskusimo znova
}
const elName = (sym) => {
  const e = elNames?.[sym];
  return e ? (currentLang() === "sl" ? e.sl : e.en) : "";
};

/**
 * Kemijska tipkovnica: strani (Snovi, Ioni, Reakcije, Vsi elementi), tri vrste tipk in spodnja vrsta.
 * inSym: v Σ (pod čipi skupin), sicer zavihek »Kem«. Oboje je enako (j, 13. 11.).
 */
function kemBody(inSym = false) {
  if (!KEM_GROUPS.some(([id]) => id === S.kemg)) S.kemg = KEM_GROUPS[0][0];
  const g = KEM_GROUPS.find(([id]) => id === S.kemg);
  S.kemView = inSym ? "sym" : "kem";
  // opisi tipk (oborina, plin, kristalna voda …) iz GROUPS.kemija; v slovenščini, kot v Σ
  const sl = currentLang() === "sl";
  const opis = new Map(GROUPS.kemija.keys.filter((k) => k.title).map((k) => [k.ins, k.title]));
  const one = (c) => {
    const d = sl ? opis.get(c) || opis.get(c.trim()) || "" : "";
    if (KEM_CHARGE.test(c) || /^[⁰¹²³⁴⁵⁶⁷⁸⁹]$/.test(c)) {
      // naboj ali nadpisana števka: ◌ z nadpisom, da ni videti kot » + « med snovmi ali navadna števka
      const n = [...c].map((x) => SUP_D[x]).join("");
      const aria = KEM_CHARGE.test(c) ? (d ? `${d} ${n}` : n) : t("tk.kem.sup", { n });
      return key(c, { a: "ins", v: c }, { cls: `chg up${n.length > 1 ? " two" : ""}`, aria, tip: d, html: `<span class="tk-chg-i"><span class="tk-chg-b" aria-hidden="true">◌</span><sup>${esc(n)}</sup></span>` });
    }
    if (/^[₀-₉]$/.test(c)) {
      // indeks: ◌ z indeksom spodaj (kot naboj), da se vidi, da je indeks in ne številka
      const n = String(SUB_D.indexOf(c));
      return key(c, { a: "ins", v: c }, { cls: "chg dn", aria: t("tk.kem.sub", { n }), tip: d, html: `<span class="tk-chg-i"><span class="tk-chg-b" aria-hidden="true">◌</span><sub>${n}</sub></span>` });
    }
    if (c === "KAT") {
      const v = t("tk.kem.cat");
      return key(v, { a: "lit", v }, { cls: v.length > 4 || (v.length > 2 && /[\u3040-\u9fff]/.test(v)) ? `word kem ${v.length > 7 ? "w2 xs" : "w15"}` : "sm", aria: sl ? `${v} ${d}` : v, tip: d });
    }
    const label = c === "[@]" ? "[ ]" : c.trim();
    // ena velikost v vrsti: skupine (NO₃ … MnO₄) vse »sm«, enote z ulomkom (g/mol …) »word kem« (dolge širše)
    const n = label.replace(/[₀-₉⁰-⁹⁺⁻]/g, "").length;
    const group = /[₀-₉]/.test(label) || label === "OH";
    const cls = c === "·" ? "dot" : `${label.includes("/") ? "word kem" + (n > 5 ? " w15" : "") : group || n > 2 ? "sm" : ""}${/^ [+→⇌←] $/.test(c) ? "sym" : ""}`;
    const aria = d && d !== label ? `${label} ${d}` : "";
    return key(label, { a: "ins", v: c }, { cls, aria, tip: d !== label ? d : "", html: chemLabel(label) });
  };
  const row = (r) => `<div class="tk-row">${r.map(one).join("")}</div>`;
  let rows;
  if (S.kemg === "pse") {
    // vsi elementi: začetnica, nato vsi elementi s to začetnico (po vrstnem številu)
    loadElNames();
    const letter = (c) => {
      const on = c === S.kemL;
      const i = keys.push({ a: "kemL", v: c }) - 1;
      return `<button type="button" class="tk-k fn letter${on ? " on" : ""}" data-k="${i}" aria-pressed="${on}">${c}</button>`;
    };
    const syms = ELEMENT_SYMBOLS.filter((x) => x[0] === S.kemL);
    const el = (x) => key(x, { a: "ins", v: x }, { cls: "el", aria: [x, elName(x)].filter(Boolean).join(" "), tip: elName(x) });
    rows = KEM_LETTERS.map((r) => `<div class="tk-row">${r.map(letter).join("")}</div>`).join("") + `<div class="tk-row tk-els">${syms.map(el).join("")}</div>`;
  } else if (S.kemg === "moje") rows = mojeHtml("kem", 6);
  else rows = g[2].map(row).join("");
  const page = subtabs(KEM_GROUPS.map(([id, label]) => [id, t(label)]), S.kemg, "kemg").replace('class="tk-sub"', `class="tk-sub${inSym ? " tk-sub2" : ""}"`);
  return `${page}
    ${rows}
    <div class="tk-row">${leftKey()}${rightKey()}${key("( )", { a: "ins", v: "(@)" }, { cls: "fn sm" })}${spaceKey("w3")}${key("H₂O", { a: "chem" }, { cls: "fn sm", aria: t("tk.chemFormat"), html: chemLabel("H₂O") })}${bsKey("fn")}${goKey()}</div>`;
}
const kemHtml = () => kemBody(false);

function customHtml(L) {
  const cells = L.keys.map((k) => key(k[0], { a: "ins", v: k[1] ?? k[0] }, { cls: /^[0-9.,]$/.test(k[0]) ? "dig" : "sm", aria: k[2] || "" })).join("");
  return `<div class="tk-grid" style="--cols:${L.cols || 8}">${cells}</div>
    <div class="tk-row">${leftKey()}${rightKey()}${bsKey("fn")}${goKey()}</div>`;
}

function render() {
  if (!board || !S.open) return;
  keys = [];
  S.kemView = null;
  const L = layerObj(S.layer);
  S.layer = layerId(L);
  const body = typeof L === "object" ? customHtml(L) : { abc: abcHtml, num: numHtml, fx: fxHtml, sym: symHtml, kem: kemHtml }[S.layer]?.() || abcHtml();
  const c = ctxChips();
  const ctx = c.html || (prefs.words && S.layer === "abc" && words) || reserveCtx() ? `<div class="tk-ctx${c.words ? " words" : ""}"${c.glide ? ' data-g="1"' : ""}>${c.html}</div>` : "";
  board.innerHTML = `<div class="tk-in${S.layers.length > 1 ? " tk-multi" : ""}">${ctx}${tabsHtml()}<div class="tk-rows" data-layer="${esc(S.layer)}"${S.kemView ? ` data-kem="${S.kemView}"` : ""}>${body}</div></div>`;
  // razred namesto ».tk:has(…)«: :has na plošči je ob vsakem pritisku na novo preračunal slog vseh tipk
  board.classList.toggle("tk-abc", S.layer === "abc");
  for (const cv of [trail?.cv, fading]) {
    // sled drsenja ostane, dokler ne zbledi (prehod steče znova od polne barve)
    if (!cv || cv.isConnected) continue;
    cv.classList.remove("out");
    board.firstElementChild.appendChild(cv);
    cv.getBoundingClientRect();
    if (cv === fading) cv.classList.add("out");
  }
  if (S.layer === "abc" && prefs.glide) loadGlide();
  markMore();
}
// Vrstica nad tipkami, ki drsi vstran (šest enot): zbledel rob na strani, kjer je še kaj (pregled PR 786, G).
function markMore() {
  const box = board?.querySelector(".tk-ctx");
  if (!box) return;
  const upd = () => {
    const max = box.scrollWidth - box.clientWidth;
    const x = Math.abs(box.scrollLeft);
    box.classList.toggle("more-end", max > 1 && x < max - 1);
    box.classList.toggle("more-start", max > 1 && x > 1);
  };
  if (!box.dataset.more) {
    box.dataset.more = "1";
    box.addEventListener("scroll", upd, { passive: true });
  }
  requestAnimationFrame(upd);
}
// Na dotik je pri vklopljenih predlogih besed vrstica nad zavihki vedno na mestu (tudi prazna, kot pas
// predlogov pri Gboard), da tipkovnica med pisanjem ne raste. Izklopljeni predlogi: brez praznega pasu (j, 4. 11.).
function reserveCtx() {
  // ne v matematičnih poljih (kalkulator): tam prostor šteje
  return touch() && prefs.words && !S.cfg.math && S.layers.some((l) => layerId(l) === "abc");
}
function renderCtx() {
  const box = board?.querySelector(".tk-ctx");
  const c = ctxChips();
  const was = box?.dataset.g === "1";
  if (c.glide || was) {
    if (box && (was || reserveCtx())) {
      box.innerHTML = c.html;
      box.classList.toggle("words", !!c.words);
      if (c.glide) box.dataset.g = "1";
      else delete box.dataset.g;
      if (c.html || reserveCtx()) return;
    }
    render(); // vrstica se pojavi ali izgine
    return;
  }
  if (!box || !(prefs.words && S.layer === "abc")) return;
  box.innerHTML = c.html;
  markMore();
}

/** Sprememba ⇧ na črkah: napise zamenjamo na mestu (kot Gboard brez utripa), ne rišemo vse plošče znova. */
function paintShift() {
  const rows = board?.querySelector('.tk-rows[data-layer="abc"]');
  if (!rows || S.layer !== "abc") return render();
  const up = (c) => {
    const u = c.toLocaleUpperCase(currentLang());
    return S.shift && u.length === 1 ? u : c;
  };
  const set = (node, v) => node?.nodeType === 3 && node.data !== v && (node.data = v);
  for (const b of rows.querySelectorAll("button[data-k]")) {
    const a = keys[Number(b.dataset.k)];
    if (a?.a === "sh") {
      b.classList.toggle("on", !!S.shift);
      b.classList.toggle("lock", S.shift === 2);
    } else if (a?.a === "char" && /^\p{L}$/u.test(a.v)) {
      set(b.firstChild, up(a.v));
      const h = b.querySelector(".tk-v");
      if (h) set(h.firstChild, up(varsFor(a.v)[0] || ""));
    }
  }
  renderCtx();
}

// ---------- pisanje v polje ----------

function target() {
  const f = S.field;
  if (!f || !f.isConnected) return null;
  if (document.activeElement !== f) f.focus({ preventScroll: true });
  return f;
}
const fire = (f, inputType, data = null) => f.dispatchEvent(new InputEvent("input", { bubbles: true, inputType, data }));
function sel(f) {
  try {
    if (typeof f.selectionStart === "number") return [f.selectionStart, f.selectionEnd];
  } catch {}
  return null;
}

function insertText(f, ins, literal = false) {
  if (f.isContentEditable) {
    const at = literal ? -1 : ins.indexOf("@");
    let text = literal ? ins : ins.replace("@", "");
    const g = getSelection();
    const prev = g?.anchorNode?.nodeType === 3 ? g.anchorNode.data[g.anchorOffset - 1] : "";
    if (!literal && /^ \S/.test(text) && (!prev || /\s/.test(prev))) text = text.slice(1); // brez dvojnega presledka
    document.execCommand("insertText", false, text);
    if (at >= 0) for (let i = 0; i < text.length - at; i++) getSelection()?.modify?.("move", "backward", "character");
    return;
  }
  const r = sel(f);
  if (!r) {
    // type=number (in email): brez kazalca, pišemo na konec
    const v = (shadow(f) ?? String(f.value)) + (literal ? ins : ins.replace("@", ""));
    numShadow.set(f, v);
    f.value = v;
    fire(f, "insertText", ins);
    return;
  }
  const [s, e, max = f.maxLength ?? -1] = r; // a/b za številom: število v števec (v kalkulatorju, cfg.parsed, prazen ulomek)
  const out = (!literal && !S.cfg.parsed && steviloVStevec(f.value, s, e, ins, max)) || applyTemplate(f.value, s, e, ins, max, literal);
  if (!out.text && ins) return;
  f.setRangeText(out.text, out.start ?? s, e, "end");
  f.setSelectionRange(out.caret, out.caret);
  fire(f, "insertText", out.text);
}
// vpisano besedilo v type=number (»3.«); pri drugih poljih (e-pošta) šteje vrednost, ki jo lahko spremeni tudi obrazec
const shadow = (f) => (f.type === "number" ? numShadow.get(f) : undefined);

function backspace(f) {
  if (f.isContentEditable) return document.execCommand("delete");
  const r = sel(f);
  if (!r) {
    const v = (shadow(f) ?? String(f.value)).slice(0, -1);
    numShadow.set(f, v);
    f.value = v;
    return fire(f, "deleteContentBackward");
  }
  const [s, e] = r;
  const n = s === e && !S.cfg.parsed ? steviloIzUlomka(f.value, s) : null;
  if (n) return f.setRangeText(n.text, n.start, n.end, "end"), fire(f, "deleteContentBackward");
  // Polje, ki zapis pokaže kot formulo: ⌫ na »)/(« ne razbije ulomka (prazen ulomek izgine cel, sicer skok v števec).
  const z = s === e && f.classList.contains("vnos-izrisan") ? brisiNazaj(f.value, s) : null;
  if (z) {
    if (z.value === f.value) return f.setSelectionRange(z.caret, z.caret);
    f.setRangeText("", z.caret, z.caret + f.value.length - z.value.length, "end");
    return fire(f, "deleteContentBackward");
  }
  const out = deleteBack(f.value, s, e);
  if (out.value === f.value) return;
  f.setRangeText("", out.caret, e > s ? e : s, "end");
  fire(f, "deleteContentBackward");
}

// ⌫ kot Gboard (j, 18. 11.): vsak dotik zbriše en znak; držanje ponavlja po en znak, po BS_WORD_MS držanja po besedah.
const BS_WORD_MS = 1500;
/** Ali bi deleteWord res zbrisal celo besedo (navadno besedilo s kazalcem brez izbire; ne polje s formulo, število, e-pošta). */
function wordWise(f) {
  if (!f) return false;
  if (f.isContentEditable) return !!getSelection()?.isCollapsed;
  const r = sel(f);
  return !!r && r[0] === r[1] && !f.classList.contains("vnos-izrisan");
}
/** Držanje ⌫ dlje od BS_WORD_MS: zbriše besedo pred kazalcem (izbrano besedilo kot en ⌫); nova vrstica je svoj korak. */
function deleteWord(f) {
  if (f.isContentEditable) {
    const s = getSelection();
    if (s?.isCollapsed) s.modify?.("extend", "backward", "word");
    return document.execCommand("delete");
  }
  const r = sel(f);
  // Polje s formulo (public/predogled-vnosa.js): »beseda« je ves zapis »(1)/(2« in bi pustila »)«; tam po en ⌫.
  if (!wordWise(f)) return backspace(f);
  const nl = f.value.lastIndexOf("\n", r[0] - 1);
  const from = nl === r[0] - 1 ? nl : Math.max(wordsBack(f.value, r[0], 1), nl + 1);
  if (from === r[0]) return;
  f.setRangeText("", from, r[0], "end");
  f.setSelectionRange(from, from);
  fire(f, "deleteContentBackward");
}

function moveCaret(f, dir) {
  if (f.isContentEditable) return getSelection()?.modify?.("move", dir < 0 ? "backward" : "forward", "character");
  const r = sel(f);
  if (!r) return;
  const [s, e] = r;
  const p = s !== e ? (dir < 0 ? s : e) : stepCaret(f.value, s, dir);
  f.setSelectionRange(p, p);
}

function currentWord() {
  const f = S.field;
  const r = f && sel(f);
  if (!r) return "";
  return /[\p{L}\p{M}]+$/u.exec(f.value.slice(0, r[0]))?.[0] || "";
}

async function loadWords() {
  const base = currentLang().split("-")[0];
  try {
    const m = await import("./tipkovnica-besede.js");
    words = m.WORDS[base] || null;
    starts = m.ZACETKI?.[base] || null;
  } catch {
    words = null;
    starts = null;
  }
  if (S.open && S.layer === "abc") render();
}

// ---------- drsenje po črkah (glide) ----------

let glideList = null; // seznam besed za drsenje v jeziku vmesnika (lenobno naložen)
let glideP = null;
let glideLang = "";
/** Naloži seznam za drsenje: slovenščina velik seznam iz vsebin (tipkovnica-glide-sl.js), angleščina WORDS.en. */
function loadGlide() {
  const base = currentLang().split("-")[0];
  if (glideP && glideLang === base) return glideP;
  glideLang = base;
  glideList = null;
  glideP = (async () => {
    try {
      if (base === "sl") glideList = (await import("./tipkovnica-glide-sl.js")).GLIDE_SL;
      else glideList = (await import("./tipkovnica-besede.js")).WORDS[base] || null;
    } catch {
      glideList = null;
    }
    if (!glideList) glideP = null; // naslednje drsenje poskusi znova
    return glideList;
  })();
  return glideP;
}
/** Ali se tu sme drsati: ABC, vklopljeno, ne v e-pošti in povezavah, ne v poljih brez kazalca. */
function glideOn() {
  return S.layer === "abc" && glideAllowed(S.field);
}
/** Polje dovoli drsenje po črkah (ne glede na trenutno plast). */
function glideAllowed(f) {
  if (!prefs.glide || !f || f.isContentEditable || sel(f) === null || S.kind !== "text") return false;
  const lay = layoutFor(currentLang());
  if (lay.globe || lay.id === "ime") return false;
  const auto = String(f.getAttribute("autocomplete") || "") + " " + String(orig(f) || "") + " " + String(f.type || "");
  return !isUrlField(f) && !/\b(email|url)\b/.test(auto);
}
const glideCase = (w, shift) => (shift === 2 ? w.toLocaleUpperCase(currentLang()) : shift === 1 ? w.charAt(0).toLocaleUpperCase(currentLang()) + w.slice(1) : w);
/** Drsana beseda je še tik pred kazalcem (nič drugega se ni spremenilo). */
function glideValid(f, g) {
  const r = f && f === S.field && sel(f);
  return !!r && r[0] === r[1] && r[0] === g.end && String(f.value).slice(g.start, g.end) === g.text;
}
function finishGlide(pts, centers) {
  const f = target();
  if (!f || pts.length < 2) return;
  loadGlide().then((list) => {
    if (!list || !f.isConnected || S.field !== f || !glideOn()) return;
    const cands = glideDecode(pts, centers, list, { n: 3 });
    if (!cands.length) return;
    const shift = S.shift;
    const w = glideCase(cands[0], shift);
    const r = sel(f);
    if (!r) return;
    const b = f.value.slice(0, r[0]);
    const sp = /[\p{L}\p{N}]$/u.test(b) ? " " : ""; // kot Gboard: druga drsana beseda dobi presledek pred seboj
    if (f.maxLength >= 0 && f.value.length - (r[1] - r[0]) + sp.length + w.length > f.maxLength) return;
    S.corr = null;
    S.lastSpace = 0;
    insertText(f, sp + w, true);
    const e = sel(f);
    if (!e) return;
    S.lastGlide = { start: e[0] - w.length, end: e[0], text: w, cands, cur: cands[0], shift };
    if (S.shift === 1) S.shift = 0;
    autoShift();
    render();
  });
}

function nextField(f) {
  const scope = f.form || f.closest(".view, .overlay, [role='dialog'], .card") || document.body;
  const list = [...scope.querySelectorAll("input, textarea, [contenteditable='true']")].filter((x) => fieldKind(x, orig(x)) && visible(x));
  const i = list.indexOf(f);
  return i >= 0 ? list[i + 1] || null : null;
}
function submitForm(f) {
  const form = f.form || f.closest("form");
  if (!form) return false;
  if (typeof form.requestSubmit === "function") form.requestSubmit();
  else form.dispatchEvent(new Event("submit", { cancelable: true, bubbles: true }));
  return true;
}
const pressEnter = (f) => !f.dispatchEvent(new KeyboardEvent("keydown", { key: "Enter", code: "Enter", bubbles: true, cancelable: true }));

function enter(f) {
  if (typeof S.cfg.onEnter === "function") return S.cfg.onEnter(f);
  const m = enterMode();
  if (m === "newline") return insertText(f, "\n");
  if (m === "check" || m === "send") {
    if (!submitForm(f)) pressEnter(f);
    // po poslanem sporočilu je polje prazno: naslednje se začne z veliko začetnico
    setTimeout(() => {
      if (!S.open || S.layer !== "abc") return;
      const was = S.shift;
      autoShift();
      if (was !== S.shift) paintShift();
    }, 0);
    return;
  }
  if (m === "calc" || m === "go") return pressEnter(f);
  // next: polje samo obdela Enter (iskanje), sicer naslednje polje ali oddaja obrazca
  if (pressEnter(f)) return;
  const n = nextField(f);
  if (n) {
    n.focus();
    if (n !== S.field && !autoEligible(n) && !S.explicit) hideKeyboard();
  } else if (!submitForm(f)) hideKeyboard({ blur: true });
}

const buzz = () => {
  if (prefs.buzz) {
    try {
      navigator.vibrate?.(8);
    } catch {}
  }
};

/** Kratko obvestilo nad tipkami (izgine samo). */
function say(text) {
  const p = document.createElement("div");
  p.className = "tk-pop tk-say";
  p.setAttribute("role", "status");
  p.textContent = text;
  board?.querySelector(".tk-in")?.appendChild(p);
  setTimeout(() => p.remove(), 3500);
}

// Prilepi iz odložišča (telefon lahko vpraša za dovoljenje); če ne gre, pove, kako drugače.
async function paste(f) {
  try {
    const txt = await navigator.clipboard.readText();
    if (txt) insertText(f, txt.trim(), true);
  } catch {
    const p = document.createElement("div");
    p.className = "tk-pop tk-say";
    p.setAttribute("role", "status");
    p.textContent = t("tk.pasteFail");
    board?.querySelector(".tk-in")?.appendChild(p);
    setTimeout(() => p.remove(), 3500);
  }
}

function act(a) {
  if (!a) return;
  // Gumb kartice naloge iz vrstice nad tipkami (UX-110): pravi gumb, nato vrstico osvežimo (namig razširi kartico).
  if (a.a === "dejanje") {
    // emitN: klik na pravi gumb je zunaj plošče; dotik zunaj tipkovnice je ne sme zapreti (closeOnOutsideTap, pregled #1395).
    if (a.el.isConnected && !a.el.disabled) emitN++, a.el.click();
    // Namig se nalaga (gumb onemogočen), nato zamenja napis ali izgine: pregledujemo do 8 s, dokler se ne umiri.
    let n = 0;
    const znova = () => {
      osveziDejanja();
      if (++n < 40 && S.open && a.el.isConnected && a.el.disabled) setTimeout(znova, 200);
    };
    return requestAnimationFrame(() => requestAnimationFrame(znova));
  }
  if (a.a === "layer") {
    S.layer = a.v;
    S.shift = 0;
    autoShift();
    return render();
  }
  if (a.a === "fxg") return (S.fxg = a.v), render();
  if (a.a === "symg") return (S.symg = a.v), render();
  if (a.a === "kemg") return (S.kemg = a.v), render();
  if (a.a === "kemL") return (S.kemL = a.v), render();
  if (a.a === "mojeEdit") return (S.mojeEdit = !S.mojeEdit), render();
  if (a.a === "mojeDel") {
    saveMoje(mojeDel(moje, a.sec, a.v));
    if (!moje[a.sec].length) S.mojeEdit = false;
    return render();
  }
  if (a.a === "mojeAdd") {
    const f = target();
    const v = String(f?.value ?? f?.textContent ?? "");
    const r = (f && sel(f)) || [v.length, v.length];
    const x = mojeFrom(v, r[0], r[1]);
    if (!x) return say(t("tk.mojeHint"));
    S.mojeEdit = false;
    saveMoje(mojeAdd(moje, a.v, x));
    return render();
  }
  if (a.a === "hide") return hideKeyboard({ blur: true });
  if (a.a === "globe") return toSystem();
  if (a.a === "sh") {
    const now = Date.now();
    S.shift = S.shift ? (S.shift === 1 && now - S.shiftAt < 350 ? 2 : 0) : 1;
    S.shiftAt = now;
    S.autoShift = false;
    return paintShift();
  }
  const f = target();
  if (!f) return;
  const shiftWas = S.shift;
  const corr = S.corr;
  S.corr = null;
  const lg = S.lastGlide && glideValid(f, S.lastGlide) ? S.lastGlide : null;
  if (a.a !== "gword") S.lastGlide = null;
  if (a.a === "gword") {
    const w = lg && glideCase(a.v, lg.shift);
    if (lg && (f.maxLength < 0 || f.value.length - (lg.end - lg.start) + w.length <= f.maxLength)) {
      f.setRangeText(w, lg.start, lg.end, "end");
      fire(f, "insertReplacementText", w);
      S.lastGlide = { ...lg, end: lg.start + w.length, text: w, cur: a.v };
    }
  } else if (a.a === "bs" && lg) {
    // ⌫ takoj po drsenju zbriše vso drsano besedo (kot Gboard)
    f.setRangeText("", lg.start, lg.end, "end");
    f.setSelectionRange(lg.start, lg.start);
    fire(f, "deleteContentBackward");
  } else if (a.a === "ins") insertText(f, prettyIns(a.v, !!S.cfg.parsed));
  else if (a.a === "lit") insertText(f, a.v, true);
  else if (a.a === "char") {
    const u = a.v.toLocaleUpperCase(currentLang());
    insertText(f, S.shift && u.length === 1 ? u : a.v);
    if (S.shift === 1) S.shift = 0;
  } else if (a.a === "sp") space(f, !!lg);
  else if (a.a === "bs") {
    // kot Gboard (j, 18. 11.): en dotik = en znak (prvi ⌫ po samopopravku ga razveljavi); dolgo držanje (word) po besedah
    if (a.word) deleteWord(f);
    else if (!undoCorrection(f, corr)) backspace(f);
  }
  else if (a.a === "l") moveCaret(f, -1);
  else if (a.a === "r") moveCaret(f, 1);
  else if (a.a === "go") return enter(f);
  else if (a.a === "paste") return paste(f);
  else if (a.a === "chem") {
    const v = chemFormat(f.value);
    if (v !== f.value) {
      f.value = v;
      fire(f, "insertReplacementText");
    }
  } else if (a.a === "unit") {
    // Vse ponujene enote (vrstica nad tipkami): nova zamenja prejšnjo, tudi »N s« (public/enote-izbira.js).
    const units = (val(S.cfg.ctx, S.field) || []).filter((c) => !Array.isArray(c) && c.unit).map((c) => c.ins ?? c.label);
    const empty = !withUnit(f.value, "", units);
    f.value = withUnit(f.value, a.v, units);
    // Brez števila kazalka pred enoto, da se število vpiše pred njo.
    const at = empty ? 0 : f.value.length;
    f.setSelectionRange?.(at, at);
    fire(f, "insertReplacementText");
  } else if (a.a === "word") {
    const w = currentWord();
    const r = sel(f);
    if (r) {
      f.setRangeText(a.v + " ", r[0] - w.length, r[0], "end");
      fire(f, "insertReplacementText", a.v);
    }
  }
  if (S.layer === "abc") autoShift();
  if (shiftWas !== S.shift) paintShift();
  else renderCtx();
}

// Preslednica kot Gboard: samopopravek zadnje besede (le s predlogi), dva presledka = ». «.
function space(f, afterGlide = false) {
  const b = before();
  const room = f.maxLength < 0 || f.value.length + 1 < f.maxLength; // pika ali popravek dodata znak
  if (b !== null && prose() && room) {
    const ds = S.lastSpace && Date.now() - S.lastSpace < 1500 ? doubleSpaceAt(b) : -1;
    S.lastSpace = 0;
    if (ds >= 0) {
      f.setRangeText(". ", ds, ds + 1, "end");
      return fire(f, "insertText", ". ");
    }
    // sredi besede (za kazalcem so še črke) ne popravljamo
    const w = !afterGlide && prefs.words && words && !/^[\p{L}\p{M}]/u.test(f.value.charAt(b.length)) ? currentWord() : "";
    const fix = w && autocorrect(w, words);
    if (fix) {
      const end = b.length;
      f.setRangeText(fix + " ", end - w.length, end, "end");
      fire(f, "insertReplacementText", fix);
      S.corr = { from: w, to: fix, end: end - w.length + fix.length + 1 };
      return;
    }
  }
  insertText(f, " ");
  S.lastSpace = Date.now();
}
/** ⌫ takoj po samopopravku vrne napisano besedo (kot Gboard). */
function undoCorrection(f, c) {
  const r = c && sel(f);
  if (!r || r[0] !== r[1] || r[0] !== c.end || !f.value.slice(0, c.end).endsWith(c.to + " ")) return false;
  const s = c.end - c.to.length - 1;
  f.setRangeText(c.from, s, c.end, "end");
  fire(f, "insertReplacementText", c.from);
  return true;
}

// ---------- dotik: tipke ne vzamejo fokusa, dolg pritisk, poteg po preslednici, ponavljanje ⌫ ----------

let down = null;
// Povečana tipka nad prstom (kot Gboard), samo črke na dotik.
let prevTimer = 0;
// Ena sama povečana tipka, ki jo le premikamo in skrivamo: dodajanje in odstranjevanje elementa ob vsakem
// pritisku je pri dolgih straneh zaviralo tipkanje (ponoven izračun sloga).
let prevEl = null;
function preview(btn) {
  clearTimeout(prevTimer);
  const host = board.firstElementChild;
  const r = btn.getBoundingClientRect();
  const br = host.getBoundingClientRect();
  if (!prevEl) {
    prevEl = document.createElement("div");
    prevEl.className = "tk-prev";
    prevEl.setAttribute("aria-hidden", "true");
    prevEl.appendChild(document.createTextNode(""));
  }
  const p = prevEl;
  if (p.parentNode !== host) host.appendChild(p);
  // le besedilo v obstoječem vozlišču (nov otrok bi sprožil preračun pravil »:has« vse strani)
  p.firstChild.data = btn.firstChild?.nodeType === 3 ? btn.firstChild.textContent : btn.textContent;
  const w = r.width + 16;
  const h = Math.round(r.height * 1.15);
  p.style.cssText = `width:${w}px;height:${h}px;left:${Math.round(r.left - br.left - 8)}px;top:${Math.round(r.top - br.top - h - 6)}px`;
  p.classList.remove("out");
  p.classList.add("on");
}
function closePreview(ms = 0) {
  clearTimeout(prevTimer);
  const p = prevEl;
  if (!p?.classList.contains("on")) return;
  if (!ms) return p.classList.remove("on", "out");
  p.classList.add("out");
  prevTimer = setTimeout(() => p.classList.remove("on", "out"), ms);
}
function closePop() {
  board?.querySelector(".tk-pop")?.remove();
}
function showPop(btn, base, shift = S.shift) {
  closePop();
  const vars = varsFor(base);
  if (!vars.length) return false;
  const up = shift && base.toLocaleUpperCase(currentLang()).length === 1;
  const list = [base, ...vars].map((v) => (up && v.toLocaleUpperCase().length === 1 ? v.toLocaleUpperCase() : v));
  const pop = document.createElement("div");
  pop.className = "tk-pop";
  pop.setAttribute("role", "group");
  pop.setAttribute("aria-label", t("tk.variants"));
  pop.innerHTML = list.map((v, i) => `<button type="button" data-v="${esc(v)}"${i === 1 ? ' class="on"' : ""}>${esc(v)}</button>`).join("");
  board.firstElementChild.appendChild(pop);
  const r = btn.getBoundingClientRect();
  const br = board.firstElementChild.getBoundingClientRect();
  const w = pop.offsetWidth;
  const left = Math.max(4, Math.min(br.width - w - 4, r.left - br.left + r.width / 2 - w / 2));
  pop.style.left = left + "px";
  pop.style.top = Math.max(0, r.top - br.top - pop.offsetHeight - 4) + "px";
  return true;
}
function popInsert(v) {
  const f = target();
  S.lastGlide = null;
  if (f) insertText(f, v);
  closePop();
  if (S.shift === 1) {
    S.shift = 0;
    paintShift();
  } else renderCtx();
}

const vlen = (f) => (!f ? undefined : f.isContentEditable ? f.textContent.length : String(f.value ?? "").length);
/** Prekliče znak, vpisan ob pritisku (prst je začel drseti ali izbral različico), in vrne ⇧. */
function undoPress(d) {
  if (!d?.done) return;
  d.done = false;
  const f = S.field;
  const k = (d.len1 ?? 0) - (d.len0 ?? 0);
  const r = f && sel(f);
  if (!f || f !== d.f || vlen(f) !== d.len1) {
    // polje se je vmes spremenilo: znaka ne brišemo, ⇧ pa vseeno vrnemo
  } else if (d.r0 && r) {
    // znak je morda zamenjal izbrano besedilo: vrnemo ga in izbiro, da ga drsana beseda ali različica zamenja
    if (r[0] === r[1] && r[0] >= d.r0[0] && f.value !== d.v0) {
      f.setRangeText(d.v0.slice(d.r0[0], d.r0[1]), d.r0[0], r[0], "end");
      f.setSelectionRange(d.r0[0], d.r0[1]);
      fire(f, "deleteContentBackward");
    }
  } else if (k > 0) backspace(f);
  if (S.shift !== d.shift) {
    S.shift = d.shift;
    paintShift();
  }
}

function clearTimers() {
  if (!down) return;
  clearTimeout(down.lp);
  clearTimeout(down.rep);
  clearInterval(down.iv);
  clearTimeout(down.wd);
}

// Sled prsta med drsenjem (kot Gboard: barvna črta, ki bledi); platno znotraj plošče, brez dogodkov dotika.
let trail = null;
const reduceMotion = () => typeof matchMedia !== "undefined" && matchMedia("(prefers-reduced-motion: reduce)").matches;
function trailColor() {
  const root = document.documentElement;
  const cs = getComputedStyle(root);
  const era = root.hasAttribute("data-era") ? cs.getPropertyValue("--menu-accent").trim() : "";
  return era || cs.getPropertyValue("--accent").trim() || "#2563eb";
}
function trailStart() {
  trailEnd(true);
  const host = board.firstElementChild;
  const br = host.getBoundingClientRect();
  const dpr = Math.min(2, window.devicePixelRatio || 1);
  const cv = document.createElement("canvas");
  cv.className = "tk-trail";
  cv.setAttribute("aria-hidden", "true");
  cv.width = Math.max(1, Math.round(br.width * dpr));
  cv.height = Math.max(1, Math.round(br.height * dpr));
  host.appendChild(cv);
  trail = { cv, g: cv.getContext("2d"), pts: [], dpr, br, color: trailColor(), raf: 0, live: true, reduced: reduceMotion() };
  const loop = () => {
    if (!trail || trail.cv !== cv || !trail.live) return;
    trailDraw();
    trail.raf = requestAnimationFrame(loop);
  };
  trail.raf = requestAnimationFrame(loop);
}
function trailAdd(x, y) {
  if (!trail) return;
  trail.pts.push({ x: x - trail.br.left, y: y - trail.br.top, t: performance.now() });
}
function trailDraw(tr = trail) {
  const { g, cv, pts, dpr, color, reduced } = tr;
  const now = performance.now();
  g.setTransform(dpr, 0, 0, dpr, 0, 0);
  g.clearRect(0, 0, cv.width, cv.height);
  g.lineCap = "round";
  g.lineJoin = "round";
  g.strokeStyle = color;
  for (let i = 1; i < pts.length; i++) {
    const a = reduced ? 1 : Math.max(0, 1 - (now - pts[i].t) / 600); // starejši del sledi bledi
    if (a <= 0) continue;
    g.globalAlpha = 0.75 * a;
    g.lineWidth = reduced ? 8 : 3 + 7 * a;
    g.beginPath();
    g.moveTo(pts[i - 1].x, pts[i - 1].y);
    g.lineTo(pts[i].x, pts[i].y);
    g.stroke();
  }
  g.globalAlpha = 1;
}
/** Konec drsenja: sled ~200 ms zbledi (pri zmanjšanem gibanju takoj izgine). */
let fading = null; // platno, ki še bledi (render() ga ohrani)
function trailEnd(now = false) {
  fading?.remove();
  fading = null;
  const tr = trail;
  if (!tr) return;
  trail = null;
  tr.live = false;
  cancelAnimationFrame(tr.raf);
  if (now || tr.reduced) return tr.cv.remove();
  const cv = tr.cv;
  trailDraw(tr);
  fading = cv;
  cv.getBoundingClientRect(); // začetno stanje, da prehod steče
  cv.classList.add("out");
  setTimeout(() => {
    cv.remove();
    if (fading === cv) fading = null;
  }, 220);
}

function wireBoard() {
  board.addEventListener("pointerdown", (e) => {
    e.preventDefault(); // polje obdrži fokus
    const b = e.target.closest("button");
    if (!b || !board.contains(b)) return;
    if (b.closest(".tk-pop")) return;
    if (!b.dataset.k) return;
    closePop();
    clearTimers();
    const a = keys[Number(b.dataset.k)];
    down = { b, a, x: e.clientX, x0: e.clientX, moved: false, pop: false, pts: [{ x: e.clientX, y: e.clientY }], len: 0, glide: false, kw: b.getBoundingClientRect().width };
    b.classList.add("down");
    if (b.classList.contains("tk-k")) buzz();
    if (a?.a === "char" && e.pointerType !== "mouse") preview(b);
    // črke in znaki se vpišejo že ob pritisku (j, 4. 11.: »takoj, brez zamika«); drsenje in dolg pritisk
    // za različice vpisani znak spodaj zamenjata (undoPress)
    down.shift = S.shift;
    // Vrstice, ki se pomikajo (predloge nad zavihki, mreži f(x) in Σ): vpis šele ob čistem dotiku, ker je
    // pritisk lahko začetek potega (j, 4. 11.: »naj se ta vrsta ne klikne, če podrsaš po njej«).
    const scroller = b.closest(".tk-ctx, .tk-scroll, .tk-sub, .tk-tablist");
    if (scroller) down.scroll = [scroller, scroller.scrollLeft, scroller.scrollTop];
    // »Moje tipke«: dolg pritisk vklopi urejanje (bližnjica za »Uredi«); tipka se ob tem ne vpiše
    if (a?.moje)
      down.lp = setTimeout(() => {
        if (down?.b !== b) return;
        down.moved = true;
        S.mojeEdit = true;
        render();
      }, 500);
    if (!scroller && (a?.a === "char" || a?.a === "ins" || a?.a === "lit")) {
      down.done = true;
      down.f = S.field;
      down.len0 = vlen(S.field);
      down.r0 = S.field && sel(S.field);
      down.v0 = down.r0 ? String(S.field.value) : null;
      act(a);
      down.len1 = vlen(S.field);
      // act lahko ploščo nariše znova (npr. izgine vrstica drsanja): tipko poiščemo v novi plošči
      if (!b.isConnected) {
        // po dejanju in vrednosti (kazala data-k se premaknejo, če se je vrstica nad zavihki spremenila)
        down.b = [...board.querySelectorAll(".tk-rows button[data-k]")].find((x) => { const k = keys[Number(x.dataset.k)]; return k?.a === a.a && k.v === a.v; }) || b;
        down.b.classList.add("down");
        if (a.a === "char" && e.pointerType !== "mouse") preview(down.b);
      }
    }
    if (a?.a === "sp") {
      try {
        b.setPointerCapture(e.pointerId);
      } catch {}
    } else if (a?.a === "char" && varsFor(a.v).length) {
      const kb = down.b;
      down.lp = setTimeout(() => {
        if (down?.b === kb) {
          down.pop = showPop(kb, a.v, down.shift);
          if (down.pop) closePreview();
        }
      }, 380);
    } else if (a?.a === "bs" || a?.a === "l" || a?.a === "r") {
      // držanje ⌫, ← ali → ponavlja (briše ali premika kazalec, dokler je prst na tipki)
      try {
        b.setPointerCapture(e.pointerId);
      } catch {}
      // ⌫ izbriše znak že ob pritisku, ne šele ob dvigu prsta (j, 4. 11.: »takoj, brez zamika«)
      if (a.a === "bs") {
        down.done = true;
        act(a);
      }
      down.rep = setTimeout(() => {
        down.moved = true;
        const rep = { ...a, rep: true };
        act(rep);
        down.iv = setInterval(() => act(rep), 75);
        // ⌫ držan BS_WORD_MS (od pritiska): naprej po besedah, počasneje (kot Gboard)
        if (a.a === "bs") {
          const d = down;
          d.wd = setTimeout(() => {
            // samo kjer se res briše po besedah; drugje (polje s formulo v Inštruktorju, število, izbira) ostane po znakih na 75 ms
            if (down !== d || !wordWise(target())) return;
            clearInterval(d.iv);
            const word = { ...rep, word: true };
            act(word);
            d.iv = setInterval(() => act(word), 200);
          }, BS_WORD_MS - 450);
        }
      }, 450);
    }
  });
  board.addEventListener("mousedown", (e) => e.preventDefault());
  window.addEventListener("blur", clearTimers);
  board.addEventListener("pointermove", (e) => {
    if (!down) return;
    if (down.a?.a === "char" && !down.pop && /^\p{L}$/u.test(down.a.v) && glideOn()) {
      // poteg čez črke = drsenje: pot ≥ 2 širini tipke ali ≥ 0,6 širine stran od začetne tipke in nad drugo črko
      const last = down.pts[down.pts.length - 1];
      if (e.clientX === last.x && e.clientY === last.y) return;
      down.len += Math.hypot(e.clientX - last.x, e.clientY - last.y);
      down.pts.push({ x: e.clientX, y: e.clientY });
      if (!down.glide) {
        const p0 = down.pts[0];
        const over = document.elementFromPoint(e.clientX, e.clientY)?.closest("button[data-k]");
        const oa = over && over !== down.b ? keys[Number(over.dataset.k)] : null;
        const away = Math.hypot(e.clientX - p0.x, e.clientY - p0.y) > 0.6 * down.kw && oa?.a === "char" && /^\p{L}$/u.test(oa.v);
        if (!(down.len >= 2 * down.kw || away)) return;
        down.glide = true;
        down.moved = true;
        undoPress(down);
        clearTimers();
        closePreview();
        closePop();
        down.b.classList.remove("down");
        try {
          down.b.setPointerCapture(e.pointerId);
        } catch {}
        loadGlide();
        trailStart();
        for (const p of down.pts) trailAdd(p.x, p.y);
      } else trailAdd(e.clientX, e.clientY);
      return;
    }
    if (down.a?.a === "sp") {
      const dx = e.clientX - down.x;
      if (Math.abs(dx) >= 12) {
        const f = target();
        if (f) moveCaret(f, Math.sign(dx) * (layoutFor(currentLang()).rtl && S.layer === "abc" ? -1 : 1));
        down.x = e.clientX;
        down.moved = true;
      }
    } else if (down.a?.a === "bs") {
      // Poteg levo po ⌫ označi besede, dvig prsta jih izbriše (kot Gboard); nazaj desno prekliče.
      const n = Math.floor((down.x0 - e.clientX) / 36);
      const f = S.field;
      const r = f && !f.isContentEditable && sel(f);
      if (!r || (!down.swipe && n < 1)) return;
      if (!down.swipe) {
        clearTimers();
        down.swipe = true;
        down.moved = true;
        down.at = r[1];
      }
      const from = n > 0 ? wordsBack(f.value, down.at, n) : down.at;
      f.setSelectionRange(from, down.at);
    } else if (down.pop) {
      // izbrana ostane zadnja različica pod prstom (na začetku prva, kot Gboard)
      const over = document.elementFromPoint(e.clientX, e.clientY)?.closest(".tk-pop button");
      if (over) board.querySelectorAll(".tk-pop button").forEach((x) => x.classList.toggle("on", x === over));
    }
  });
  // Dejanje ob dvigu prsta nad isto tipko (ne čakamo na »click«, ki ga telefon po potegu včasih ne pošlje).
  const up = (e) => {
    const at = e.type === "pointerup" ? document.elementFromPoint(e.clientX, e.clientY) : null;
    if (!down) {
      const pb = at?.closest(".tk-pop button");
      if (pb && e.type === "pointerup") popInsert(pb.dataset.v);
      return;
    }
    clearTimers();
    const d = down;
    down = null;
    d.b.classList.remove("down");
    closePreview(60);
    if (d.glide) {
      if (e.type === "pointerup") {
        trailAdd(e.clientX, e.clientY);
        d.pts.push({ x: e.clientX, y: e.clientY });
        const centers = {};
        for (const k of board.querySelectorAll(".tk-rows button[data-k]")) {
          const a = keys[Number(k.dataset.k)];
          if (a?.a !== "char" || !/^\p{L}$/u.test(a.v)) continue;
          const r = k.getBoundingClientRect();
          centers[a.v] = { x: r.left + r.width / 2, y: r.top + r.height / 2 };
        }
        finishGlide(d.pts, centers);
      }
      trailEnd();
      return;
    }
    if (d.swipe) {
      const f = S.field;
      const r = f && sel(f);
      if (e.type === "pointerup" && r && r[0] !== r[1]) act({ ...d.a, rep: true });
      return;
    }
    if (e.type !== "pointerup") return;
    // Na dotik po »touchend« (spodaj): tipka mora biti takrat še v tipkovnici, da se klik prekliče.
    const run = (fn) => (e.pointerType === "touch" ? setTimeout(fn, 0) : fn());
    if (d.pop) {
      const v = at?.closest(".tk-pop button") || board.querySelector(".tk-pop button.on");
      if (v)
        run(() => {
          undoPress(d);
          popInsert(v.dataset.v);
        });
      return;
    }
    // vrstica se je med dotikom pomaknila: to je bil poteg, ne dotik
    const sc = d.scroll;
    if (sc && (Math.abs(sc[0].scrollLeft - sc[1]) > 2 || Math.abs(sc[0].scrollTop - sc[2]) > 2)) return;
    if (d.done || d.moved || at?.closest("button") !== d.b) return;
    closePop();
    run(() => act(d.a));
  };
  board.addEventListener("pointerup", up);
  board.addEventListener("pointercancel", up);
  board.addEventListener("contextmenu", (e) => e.preventDefault());
  // Dejanje je že ob dvigu prsta; telefonov »click« (in miškini dogodki) za tem bi zadel, kar je pod
  // tipkovnico, ko se ta skrije ali spremeni višino (⌄, Preveri, druga plast), npr. vrstico kalkulatorja.
  board.addEventListener("touchend", (e) => e.cancelable && e.preventDefault(), { passive: false });
  board.addEventListener("click", (e) => {
    const pb = e.target.closest(".tk-pop button");
    if (e.detail > 0) return; // dotik in miška: obdelano ob dvigu (pointerup); tukaj samo Enter/preslednica na tipki
    if (pb) return popInsert(pb.dataset.v);
    const b = e.target.closest("button[data-k]");
    closePop();
    if (b) act(keys[Number(b.dataset.k)]);
  });
}

// ---------- vklop ----------

let inited = false;
let lastTap = { t: 0, el: null };
let downN = 0;

/**
 * Pravi tap (»click«; premik prsta pri drsenju ga ne sproži) zunaj polja in zunaj tipkovnice jo zapre.
 * Izguba fokusa (blur) tipkovnice NE zapre (#247); tu štejeta le tap in stanje po njem: če je tap kaj
 * naredil s tipkovnico (Σ preklopi plast, drugo polje jo prevzame, gumb jo zapre), se ne dotikamo.
 */
let ptr = { down: null, pending: false };
function closeOnOutsideTap(e, delay = 0) {
  if (!S.open || !touch()) return;
  const t = e.target;
  if (!(t instanceof Element) || board?.contains(t)) return;
  const field = S.field;
  if (field && (field === t || field.contains?.(t))) return;
  if (t.closest("label")?.control === field) return; // oznaka odprtega polja: tap jo samo fokusira
  if (textField(t)) return; // drugo polje: focusin ga prevzame
  const n = downN;
  setTimeout(() => {
    // vsi klik-poslušalci so že tekli; če so tipkovnico spremenili, jo pustimo
    if (!S.open || emitN !== n) return;
    hideKeyboard({ blur: true });
  }, delay);
}
/**
 * iPhone Safari ob tapu na »neklikljiv« element (prazno ozadje) ne sproži click: zato tudi pointerup
 * (isti cilj, premik < 10 px, < 500 ms). Zapre z zamikom, da click-poslušalci (Σ, ⌄) pridejo prej;
 * click, ki pride v tem času, ne zapira še enkrat.
 */
function closeOnPointerUp(e) {
  const d = ptr.down;
  ptr.down = null;
  if (!d || e.pointerType === "mouse" || e.target !== d.el) return;
  if (Math.hypot(e.clientX - d.x, e.clientY - d.y) >= 10 || Date.now() - d.t >= 500) return;
  ptr.pending = true;
  setTimeout(() => (ptr.pending = false), 120);
  closeOnOutsideTap(e, 80);
}
/** Poveže tipkovnico z vsemi polji (enkrat; kličejo app.js, kalkulator in plošča). */
export function initKeyboard() {
  if (inited || typeof document === "undefined") return;
  inited = true;
  board = document.createElement("div");
  board.id = "tipkovnica";
  board.className = "tk";
  board.hidden = true;
  board.setAttribute("role", "group");
  board.setAttribute("aria-label", t("tk.label"));
  document.body.appendChild(board);
  wireBoard();
  new ResizeObserver(() => {
    if (S.open) document.documentElement.style.setProperty("--tk-h", board.offsetHeight + "px");
  }).observe(board);
  // Tipkovnica sedi na dnu vidnega dela: če brskalnik spodaj prekrije stran (npr. spodnja vrstica naslova), se dvigne nad to.
  const vv = window.visualViewport;
  if (vv) {
    let zadnji = -1;
    const sedi = () => {
      const pod = Math.max(0, Math.round(innerHeight - vv.height - vv.offsetTop));
      // večji odmik pomeni odprto sistemsko tipkovnico (npr. 🌐), takrat ne premikamo
      const v = pod < 120 ? pod : 0;
      if (v !== zadnji) document.documentElement.style.setProperty("--tk-vv", (zadnji = v) + "px"); // ob drsenju le ob spremembi
    };
    vv.addEventListener("resize", sedi);
    vv.addEventListener("scroll", sedi);
    sedi();
  }
  // Nikoli dve tipkovnici hkrati: če se odpre telefonova (zaslon se skrajša za več kot 150 px), se naša skrije.
  // Le ob krčenju (telefonova se zapira = zaslon raste) in brez povečave s prsti (vv.height × scale).
  let polna = innerHeight, sirina = innerWidth, prej = innerHeight;
  addEventListener("resize", () => {
    const h = Math.min(innerHeight, vv ? vv.height * (vv.scale || 1) : innerHeight);
    const krci = h < prej - 1;
    prej = h;
    if (innerWidth !== sirina) { sirina = innerWidth; polna = innerHeight; return; } // obrat zaslona
    polna = Math.max(polna, innerHeight);
    if (krci && polna - h > 150 && S.open && touch()) hideKeyboard();
  });

  document.addEventListener(
    "pointerdown",
    (e) => {
      if (board.contains(e.target)) return;
      if (S.sys && !scopeOf(S.sys).contains(e.target)) {
        const f = S.sys;
        S.sys = null;
        if (autoEligible(f)) prepare(f);
      }
      const f = textField(e.target);
      if (f && autoEligible(f)) prepare(f); // pred fokusom: telefonova tipkovnica se ne odpre
      lastTap = { t: Date.now(), el: e.target };
      downN = emitN;
      ptr.down = { x: e.clientX, y: e.clientY, t: Date.now(), el: e.target };
      setTimeout(checkGone, 0);
    },
    true,
  );
  document.addEventListener(
    "click",
    (e) => {
      const f = textField(e.target);
      if (f && !S.open && autoEligible(f)) openKeyboard(f);
      if (!ptr.pending) closeOnOutsideTap(e);
    },
    true,
  );
  document.addEventListener("pointerup", closeOnPointerUp, true);
  document.addEventListener("pointercancel", () => (ptr.down = null), true);
  document.addEventListener("focusin", (e) => {
    const f = textField(e.target);
    if (!f || f === S.sys) return;
    if (!S.open) {
      if (!autoEligible(f)) return;
      prepare(f);
      // Fokus iz dotika (oznaka, vrstica kalkulatorja, ki odpre urejanje), ne iz kode ali gumba.
      if (Date.now() - lastTap.t < 600 && !lastTap.el?.closest?.("button, a, [role='button'], [role='option'], select")) openKeyboard(f);
      return;
    }
    if (f === S.field) {
      emitN++; // gumb je polje le ponovno fokusiral (npr. Pošlji): tap zunaj tipkovnice ne zapre
      return;
    }
    numShadow.delete(f);
    if (autoEligible(f) || (S.explicit && fieldKind(f, orig(f)) && !isOwn(f))) openKeyboard(f);
    else hideKeyboard(); // geslo, e-pošta, polje s svojimi tipkami: telefonova tipkovnica
  });
  document.addEventListener(
    "keydown",
    (e) => {
      if (e.key === "Escape" && S.open) {
        hideKeyboard();
        e.preventDefault();
        e.stopImmediatePropagation();
      }
    },
    true,
  );
  // Nastavitev iz klepeta z inštruktorjem (public/chat-settings.js).
  window.addEventListener("evklid:device-setting", (e) => {
    const { key: k, value } = e.detail || {};
    if (k === "keyboard" && MODES.includes(value)) prefs.mode = value;
    else if (k === "keyboard_words") prefs.words = value === "on";
    else if (k === "keyboard_vibration") prefs.buzz = value === "on";
    else if (k === "keyboard_glide") prefs.glide = value === "on";
    else return;
    syncSettings();
    if (S.open && !S.explicit && !autoEligible(S.field)) hideKeyboard();
  });
}

// Odhod z zaslona: polje je izginilo (nova stran, zaprto okno) in fokus ni v drugem našem polju.
function checkGone() {
  if (!S.open) return;
  if (visible(S.field)) return;
  const a = textField(document.activeElement);
  if (a && (autoEligible(a) || S.explicit)) return openKeyboard(a);
  hideKeyboard();
}

// ---------- Nastavitve → Vnos ----------

let settingsBox = null;
function syncSettings() {
  if (!settingsBox) return;
  const sel = settingsBox.querySelector("#tk-mode");
  if (sel && sel.value !== prefs.mode) sel.value = prefs.mode;
  const w = settingsBox.querySelector("#tk-words");
  if (w) w.checked = prefs.words;
  const b = settingsBox.querySelector("#tk-buzz");
  if (b) b.checked = prefs.buzz;
  const gl = settingsBox.querySelector("#tk-glide");
  if (gl) gl.checked = prefs.glide;
}
export function mountKeyboardSettings(box) {
  if (!box) return;
  settingsBox = box;
  box.hidden = false;
  box.innerHTML = `<h2>${esc(t("tk.set.title"))}</h2>
    <div class="form tk-set">
      <label><span>${esc(t("tk.label"))}</span>
        <select id="tk-mode">${MODES.map((m) => `<option value="${m}"${prefs.mode === m ? " selected" : ""}>${esc(t(`tk.set.${m}`))}</option>`).join("")}</select>
        <small class="muted">${esc(t("tk.set.modeNote"))}</small>
      </label>
    </div>
    <div class="tk-set-checks">
      <label class="check-row"><input type="checkbox" id="tk-words"${prefs.words ? " checked" : ""}><span><b>${esc(t("tk.set.words"))}</b><small class="muted">${esc(t("tk.set.wordsNote"))}</small></span></label>
      <label class="check-row"><input type="checkbox" id="tk-glide"${prefs.glide ? " checked" : ""}><span><b>${esc(t("tk.set.glide"))}</b><small class="muted">${esc(t("tk.set.glideNote"))}</small></span></label>
      <label class="check-row"><input type="checkbox" id="tk-buzz"${prefs.buzz ? " checked" : ""}><span><b>${esc(t("tk.set.buzz"))}</b><small class="muted">${esc(t("tk.set.buzzNote"))}</small></span></label>
    </div>`;
  box.querySelector("#tk-mode").addEventListener("change", (e) => {
    prefs.mode = MODES.includes(e.target.value) ? e.target.value : "always";
    savePrefs();
  });
  box.querySelector("#tk-words").addEventListener("change", (e) => {
    prefs.words = e.target.checked;
    savePrefs();
    if (prefs.words) loadWords();
  });
  box.querySelector("#tk-glide").addEventListener("change", (e) => {
    prefs.glide = e.target.checked;
    savePrefs();
    if (prefs.glide) loadGlide();
    else S.lastGlide = null;
  });
  box.querySelector("#tk-buzz").addEventListener("change", (e) => {
    prefs.buzz = e.target.checked;
    savePrefs();
  });
}

// Lena različica (tipkovnica-lena.js, za prvi izris aplikacije) izve, da je tipkovnica naložena, kdorkoli jo je uvozil.
import * as jaz from "./tipkovnica.js";
import { prijaviTipkovnico } from "./tipkovnica-lena.js";
prijaviTipkovnico(jaz);
