// Premična okna in mehurček inštruktorja (docs/oblikovanje.md, »Premična okna«).
// - Zavihek iz zgornje vrstice povlečeš navzdol na stran: pogled (<main class="view">) se preseli v
//   okno z naslovno vrstico (premik, velikost, »čez cel zaslon«, zapri). Ob levem ali desnem robu se
//   okno pripne na polovico zaslona. Okna, položaji in velikosti so shranjeni na tej napravi.
// - Telefon in tablica na dotik: okno (iz ukaza inštruktorju ali mehurčka) je spodnji list.
// - Mehurček: ko pogovor z inštruktorjem ni na zaslonu, ostane okrogel gumb, ki ga premakneš,
//   tapneš (odpre klepet v oknu) ali odstraniš (× ali poteg na × spodaj). Nov odgovor pokaže predogled.
import { t } from "./i18n-osnova.js";
import { icon } from "./icons.js";
import { makeRowSortable, resetRows, uciLayout } from "./vrstice.js";
import { resetSplits, refreshSplitters } from "./razdelilnik.js";
import { addSample, inMagnet, shouldClose } from "./magnet.js";

const KEY = "evklid.okna";
const ON_KEY = "evklid.windows";
const BUBBLE_KEY = "evklid.mehurcek";
const MIN_W = 320;
const MIN_H = 220;
const EDGE = 28; // px od roba zaslona, kjer se okno pripne
const $ = (s) => document.querySelector(s);

const ls = {
  get(k) {
    try {
      return localStorage.getItem(k);
    } catch {
      return null;
    }
  },
  set(k, v) {
    try {
      localStorage.setItem(k, v);
    } catch {}
  },
  del(k) {
    try {
      localStorage.removeItem(k);
    } catch {}
  },
};
const readJson = (k, d) => {
  try {
    return JSON.parse(ls.get(k)) || d;
  } catch {
    return d;
  }
};

export const windowsOn = () => ls.get(ON_KEY) !== "0";
/** Telefon in tablica na dotik: okno je spodnji list. */
// Spodnji list namesto plavajočega okna: telefon in tablica na dotik pokončno ali na nizkem zaslonu. Ležeča tablica (tudi
// iPad Pro) ima plavajoča okna ob strani kot računalnik (j, 10. 12. 2026, kartica »Kot računalnik«; touch.css).
// Isto pravilo kot spodnja vrstica v CSS (style.css idr.); kopija je v scripts/preveri-aplikacijo.cjs okna().
const SHEET_Q = "(max-width: 760px), (max-width: 1240px) and (hover: none) and (pointer: coarse) and (orientation: portrait), (max-width: 1240px) and (hover: none) and (pointer: coarse) and (max-height: 600px)";
export const sheetMode = () => matchMedia(SHEET_Q).matches;

let ctx = null;
const wins = new Map(); // ime pogleda → { el, body, view, ph }
let layout = readJson(KEY, {});
layout.geo ||= {};
layout.open ||= [];
uciLayout(layout); // okni Učbenik in Laboratorij (do 4. 11. 2026) sta zdaj okno »Uči se«
let z = 40;
const saveLayout = () => ls.set(KEY, JSON.stringify(layout));

export const isFloating = (name) => wins.has(name);
export const floatingViews = () => [...wins.keys()];

const tabOf = (name) => document.querySelector(`.topbar .tabs .tab[data-view="${name}"]`);
function canFloat(name) {
  if (name === "me") return false; // »Jaz« je seznam za odpiranje drugih pogledov, ne okno
  const tab = tabOf(name);
  return !!tab && !tab.hidden && !!document.getElementById(`view-${name}`);
}

// Višina spodnje vrstice za liste (--tabbar-h). Pri branju se vrstica umakne (position: fixed, touch.css) in šteje
// samo, ko je pokazana (body.tb-peek, app.js) ali se vrača po neuporabi (body.tb-vraca, noga.js).
// Višina vrstice pride iz ResizeObserver (barH): offsetHeight ob vsaki menjavi pogleda je vsilil postavitev celega
// novega pogleda sredi tapa (telefon, CPU 4×: do 100 ms INP); getComputedStyle sam preračuna le slog.
let barH = null;
export function syncTabbarH() {
  const bar = $("#tabbar");
  if (!bar) return;
  const cs = getComputedStyle(bar);
  const shown = cs.display !== "none" && (cs.position !== "fixed" || document.body.matches(".tb-peek, .tb-vraca"));
  const v = `${shown ? (barH ?? bar.offsetHeight) : 0}px`;
  setTabbarH(v);
  return v;
}
// Le ob spremembi: vsak zapis na :root preračuna slog cele strani.
export function setTabbarH(v) {
  const root = document.documentElement.style;
  if (root.getPropertyValue("--tabbar-h") !== v) root.setProperty("--tabbar-h", v);
}

// Vsebinski del zaslona: pod zgornjo vrstico, nad spodnjo vrstico zavihkov.
function area() {
  const top = Math.max(0, $(".topbar")?.getBoundingClientRect().bottom || 0);
  const bar = $("#tabbar");
  const bottom = bar && bar.offsetParent ? bar.getBoundingClientRect().top : window.innerHeight;
  return { top, bottom, left: 0, right: window.innerWidth, w: window.innerWidth, h: Math.max(200, bottom - top) };
}
function snapRect(side) {
  const a = area();
  const w = Math.round(a.w / 2);
  return { x: side === "right" ? a.w - w : 0, y: a.top, w, h: a.h };
}
function defaultGeo(side = "right") {
  const a = area();
  const w = Math.min(560, Math.max(MIN_W, Math.round(a.w * 0.4)));
  const h = Math.max(MIN_H, a.h - 32);
  return { x: side === "left" ? 16 : a.w - w - 16, y: a.top + 16, w, h, snap: null };
}
// Okno ostane na zaslonu: naslovna vrstica je vedno dosegljiva.
function clampGeo(g) {
  const a = area();
  if (g.snap) return { ...g, ...snapRect(g.snap) };
  const w = Math.min(Math.max(MIN_W, g.w), a.w);
  const h = Math.min(Math.max(MIN_H, g.h), a.h);
  const x = Math.min(Math.max(g.x, 120 - w), a.w - 120);
  const y = Math.min(Math.max(g.y, a.top), a.bottom - 44);
  return { ...g, x, y, w, h };
}
// Evklidova tipkovnica (tipkovnica.js) je odprta za polje v oknu: okno je začasno nad njo (dvigne se, po potrebi skrajša),
// da vrstica za pisanje in »Pošlji« nista pod tipkami (UX-120, revizija 1. 12. 2026: klepet v oknu po Σ). Shranjena lega
// (layout.geo) ostane, ob zaprtju tipkovnice se okno vrne nanjo. Ležeče je tipkovnica desno čez vso višino (tipkovnica.css).
let tkPolje = null;
function nadTipkovnico(win, g) {
  const tk = document.getElementById("tipkovnica");
  if (!tkPolje || !win.el.contains(tkPolje) || !tk || tk.hidden || tk.parentElement !== document.body || tk.getBoundingClientRect().left > 1) return g;
  // Mere postavitve, ne getBoundingClientRect: ob odprtju se plošča še dviguje (animacija tk-up).
  const dno = window.innerHeight - tk.offsetHeight - (parseFloat(getComputedStyle(tk).bottom) || 0) - 8;
  const y = Math.max(area().top, Math.min(g.y, dno - g.h));
  return { ...g, y, h: Math.min(g.h, Math.max(150, dno - y)) };
}
function place(win, g) {
  g = clampGeo(g);
  layout.geo[win.name] = g;
  const v = nadTipkovnico(win, g);
  win.nadTk = v !== g;
  Object.assign(win.el.style, { left: `${v.x}px`, top: `${v.y}px`, width: `${v.w}px`, height: `${v.h}px` });
  win.el.classList.toggle("snapped", !!g.snap);
  win.el.classList.toggle("okno-narrow", g.w < 640);
  syncDock();
  if (bubble && !bubble.hidden) placeBubble(); // mehurček se umakne z okna
}
// Pripeto okno (polovica zaslona) odmakne glavni pogled, da ga ne prekrije (kot na skici: učbenik levo, kalkulator desno).
function syncDock() {
  let l = 0;
  let r = 0;
  for (const w of wins.values()) {
    const g = layout.geo[w.name];
    if (w.el.classList.contains("okno-sheet") || !g?.snap) continue;
    if (g.snap === "left") l = Math.max(l, g.w);
    else r = Math.max(r, g.w);
  }
  const b = document.body;
  b.style.setProperty("--dock-l", `${l}px`);
  b.style.setProperty("--dock-r", `${r}px`);
  b.classList.toggle("docked", !!(l || r));
}

let preview = null;
function showPreview(side) {
  if (!side) {
    if (preview) preview.hidden = true;
    return;
  }
  if (!preview) {
    preview = document.createElement("div");
    preview.className = "okno-snap";
    document.body.append(preview);
  }
  const r = snapRect(side);
  Object.assign(preview.style, { left: `${r.x + 6}px`, top: `${r.y + 6}px`, width: `${r.w - 12}px`, height: `${r.h - 12}px` });
  preview.hidden = false;
}
const sideAt = (x) => (x <= EDGE ? "left" : x >= window.innerWidth - EDGE ? "right" : null);

function syncTabs() {
  document.querySelectorAll(".tabs .tab, #tabbar .tab").forEach((b) => b.classList.toggle("floating", wins.has(b.dataset.view)));
  // Okno pogleda, ki je na računalniku pod »Jaz« (skrit zavihek data-pod-jaz): pika na zavihku Jaz.
  document.getElementById("me-tab-top")?.classList.toggle("floating", [...document.querySelectorAll(".topbar .tabs .tab[data-pod-jaz]")].some((b) => wins.has(b.dataset.view)));
  document.body.classList.toggle("has-okna", wins.size > 0);
  syncDock();
  layout.open = [...wins.values()].sort((a, b) => (a.el.style.zIndex | 0) - (b.el.style.zIndex | 0)).map((w) => w.name);
  if (!sheetMode()) saveLayout();
  refreshBubble();
}

export function focusWindow(name) {
  const w = wins.get(name);
  if (!w) return false;
  if (!w.el.classList.contains("front")) document.querySelectorAll(".okno.front").forEach((o) => o.classList.remove("front"));
  w.el.classList.add("front");
  // Okna ostanejo v pasu 40 + n (pod pojavnimi okni, kalkulatorjem čez cel zaslon in obvestili).
  w.el.style.zIndex = String(++z);
  [...wins.values()]
    .sort((a, b) => (a.el.style.zIndex | 0) - (b.el.style.zIndex | 0))
    .forEach((o, i) => (o.el.style.zIndex = String(40 + i)));
  z = 40 + wins.size;
  return true;
}

/**
 * Odpre pogled v oknu. opts: { x, y } (točka spusta, naslovna vrstica pod kazalcem), snap ("left"/"right"),
 * side (privzeta stran novega okna), restore (ob zagonu).
 */
export function openWindow(name, opts = {}) {
  if (!ctx || !windowsOn() || !canFloat(name)) return false;
  if (wins.has(name)) {
    focusWindow(name);
    return true;
  }
  const view = document.getElementById(`view-${name}`);
  const sheet = sheetMode();
  if (sheet) for (const other of [...wins.keys()]) closeWindow(other, { zamenjava: true });
  const tab = tabOf(name);
  const title = tab?.querySelector("span")?.textContent.trim() || name;
  const el = document.createElement("section");
  el.className = `okno${sheet ? " okno-sheet" : ""}`;
  el.dataset.view = name;
  el.setAttribute("role", "dialog");
  el.setAttribute("aria-label", title);
  el.tabIndex = -1; // Esc zapre okno tudi po kliku na naslovno vrstico
  el.innerHTML = `${sheet ? `<div class="okno-grip" aria-hidden="true"><span></span></div>` : ""}
    <header class="okno-head">
      <span class="okno-ic">${tab?.querySelector("svg")?.outerHTML || ""}</span>
      <b class="okno-title" dir="auto"></b>
      <button type="button" class="okno-btn okno-max" title="${t("win.max")}" aria-label="${t("win.max")}">${icon("maximize-2")}</button>
      <button type="button" class="okno-btn okno-x" title="${t("win.close")}" aria-label="${t("win.close")}">${icon("x")}</button>
    </header>
    <div class="okno-body"></div>
    ${sheet ? "" : ["e", "w", "s", "se", "sw"].map((d) => `<div class="okno-rs okno-rs-${d}" data-rs="${d}" aria-hidden="true"></div>`).join("")}`;
  el.querySelector(".okno-title").textContent = title;
  const body = el.querySelector(".okno-body");
  const ph = document.createComment(`okno:${name}`);
  view.before(ph);
  const wasMain = ctx.mainView() === name;
  body.append(view);
  view.classList.add("in-okno");
  view.hidden = false;
  const win = { name, el, body, view, ph };
  wins.set(name, win);
  ($("#okna") || document.body).append(el);
  if (sheet) {
    // Kalkulator potrebuje zaslon in vse vrstice tipk: list skoraj čez cel zaslon (CSS ga omeji nad spodnjo vrstico).
    el.style.setProperty("--sheet-h", `${Math.round(window.innerHeight * (name === "graph" ? 0.92 : 0.6))}px`);
    el.classList.toggle("nad-tipkovnico", !!tkPolje && el.contains(tkPolje)); // obrat z odprto tipkovnico
    wireSheet(win);
  } else {
    let g = layout.geo[name] ? { ...layout.geo[name] } : defaultGeo(opts.side);
    if (opts.snap) g = { ...g, snap: opts.snap, free: g.snap ? g.free : { w: g.w, h: g.h } };
    else if (opts.x !== undefined) {
      const w = g.snap ? g.free?.w || defaultGeo().w : g.w;
      const h = g.snap ? g.free?.h || defaultGeo().h : g.h;
      // Okno gre do spodnjega roba (ročaj za velikost ostane na zaslonu); če ni prostora, se dvigne.
      const a = area();
      const y = opts.y - 18;
      const fit = Math.max(MIN_H, Math.min(h, a.bottom - y));
      g = { x: opts.x - Math.min(140, w / 2), y: Math.max(a.top, Math.min(y, a.bottom - fit)), w, h: fit, snap: null };
    }
    place(win, g);
    wireWindow(win);
  }
  el.querySelector(".okno-x").addEventListener("click", () => closeWindow(name));
  el.querySelector(".okno-max").addEventListener("click", () => dockWindow(name));
  el.addEventListener("pointerdown", (e) => {
    focusWindow(name);
    if (e.target.closest(".okno-head, .okno-grip") && !el.contains(document.activeElement)) el.focus({ preventScroll: true });
  }, true);
  el.addEventListener("keydown", (e) => {
    if (e.key !== "Escape" || e.defaultPrevented) return;
    const a = document.activeElement;
    if (a && a !== el && a.matches("input, textarea, select, [contenteditable]")) return;
    e.preventDefault();
    closeWindow(name);
  });
  focusWindow(name);
  // Pogled, ki je bil glavni, se umakne: glavni del pokaže drug zavihek.
  // Pogled, ki je že bil na zaslonu, ostane, kot je bil (odprta lekcija, vnos); sicer se pripravi.
  if (wasMain) {
    ctx.leaveMain(name);
    ctx.onResize?.(name);
  } else if (opts.obrat) ctx.onResize?.(name);
  else ctx.initView(name);
  syncTabs();
  // Okno, ki ga je odprl učenec (mehurček, ukaz inštruktorju, zavihek na stran), dobi na Učni poti zapis v zgodovini kot
  // drugi meniji (app.js overlayOpened): tipka Nazaj ga zapre, ne pokaže »Še enkrat pritisni Nazaj za izhod« (UX-123).
  if (!opts.restore) ctx.onOverlay?.(true);
  return true;
}

/**
 * Zapre okno; pogled se vrne na svoje mesto (skrit). keep: pogled ostane živ (prestavljen v glavni del).
 * zamenjava: list se umakne novemu listu (telefon), ki prevzame njegov zapis v zgodovini.
 * obrat: okno se takoj odpre znova v drugem načinu (preklopiNacin): pogled ostane živ, zapis v zgodovini ostane.
 */
export function closeWindow(name, { keep = false, zamenjava = false, obrat = false } = {}) {
  const w = wins.get(name);
  if (!w) return;
  wins.delete(name);
  w.view.classList.remove("in-okno");
  w.view.hidden = !keep;
  w.ph.replaceWith(w.view);
  w.el.remove();
  if (!keep && !obrat) ctx.leaveView(name);
  syncTabs();
  // Zadnje okno zaprto z ×, potegom ali Esc: odvečni zapis v zgodovini gre (po tipki Nazaj ga ni več, app.js).
  if (!keep && !zamenjava && !obrat && !wins.size) ctx.onOverlay?.(false);
}

/**
 * Tipka Nazaj (app.js backStep): na telefonu in tablici zapre spodnji list. Na računalniku so okna del postavitve, zato
 * Nazaj zapre le premično (ne pripeto) okno v ospredju in le, ko je glavni pogled Učna pot (naPoti), kjer bi sicer
 * ponudil izhod (UX-123). Drugje gre Nazaj po pogledih kot prej: Učna pot v oknu se vrne v glavni del, pripeto okno
 * ostane (pregled P1, 1. 12. 2026). Vrne, ali je bilo kaj zaprto.
 */
export function closeTopWindow({ naPoti = false } = {}) {
  const sheet = sheetMode();
  if (!sheet && !naPoti) return false;
  const top = [...wins.values()]
    .filter((w) => sheet || !layout.geo[w.name]?.snap)
    .sort((a, b) => (a.el.style.zIndex | 0) - (b.el.style.zIndex | 0))
    .pop();
  if (!top) return false;
  closeWindow(top.name);
  return true;
}

/**
 * Obrat tablice (j, 10. 12. 2026: ležeč iPad kot računalnik, pokončen s spodnjim listom): odprta okna preidejo v nov
 * način. Pogled ostane živ (vnos v kalkulatorju, branje, skener), zapis za tipko Nazaj tudi. Spodnji list je lahko le en:
 * ostane okno v ospredju, ostala se zaprejo kot ob odprtju novega lista (nazaj ležeče se ne vrnejo sama: učenec je
 * medtem morda zaprl list ali ga odprl čez cel zaslon, pregled 3). Pripeta okna ne puščajo odmika (body.docked).
 */
function preklopiNacin() {
  // Samo na dotik: okno brskalnika na računalniku, zoženo pod 760 px, ostane kot prej (pregled 3).
  if (!wins.size || !matchMedia("(pointer: coarse)").matches) return;
  showPreview(null);
  const sheet = sheetMode();
  const vrsta = [...wins.values()].sort((a, b) => (a.el.style.zIndex | 0) - (b.el.style.zIndex | 0)).map((w) => w.name);
  const ostanejo = sheet ? vrsta.slice(-1) : vrsta;
  const fokus = document.activeElement?.closest?.(".okno") ? document.activeElement : null;
  for (const name of vrsta) if (!ostanejo.includes(name)) closeWindow(name, { zamenjava: true });
  for (const name of ostanejo) {
    closeWindow(name, { obrat: true });
    openWindow(name, { restore: true, obrat: true });
  }
  // Premik pogleda iz okna v list (ali nazaj) vzame fokus: polje z odprto tipkovnico ga dobi nazaj.
  if (fokus?.isConnected && document.activeElement !== fokus) fokus.focus({ preventScroll: true });
}

/** »Odpri čez cel zaslon«: pogled iz okna postane glavni pogled. */
export function dockWindow(name) {
  if (!wins.has(name)) return;
  closeWindow(name, { keep: true });
  ctx.showView(name);
}

function wireWindow(win) {
  const { el, name } = win;
  const head = el.querySelector(".okno-head");
  head.addEventListener("dblclick", (e) => {
    if (e.target.closest("button")) return;
    const g = layout.geo[name];
    place(win, g.snap ? { ...g, ...defaultGeo(g.snap), ...(g.free || {}), snap: null } : { ...g, snap: g.x + g.w / 2 < window.innerWidth / 2 ? "left" : "right", free: { w: g.w, h: g.h } });
    saveLayout();
  });
  head.addEventListener("pointerdown", (ev) => {
    if (ev.button !== 0 || ev.target.closest("button")) return;
    ev.preventDefault();
    const start = { ...layout.geo[name] };
    const p0 = { x: ev.clientX, y: ev.clientY };
    let moved = false;
    let side = null;
    head.setPointerCapture(ev.pointerId);
    const move = (e) => {
      const dx = e.clientX - p0.x;
      const dy = e.clientY - p0.y;
      if (!moved && Math.hypot(dx, dy) < 4) return;
      if (!moved) {
        moved = true;
        el.classList.add("moving");
        // Pripeto okno se ob premiku vrne na prejšnjo velikost, kazalec ostane na naslovni vrstici.
        if (start.snap) {
          const free = { ...defaultGeo(), ...(start.free || {}) };
          const fx = (p0.x - start.x) / start.w;
          Object.assign(start, { snap: null, w: free.w, h: free.h, x: p0.x - free.w * fx });
        }
      }
      place(win, { ...start, x: start.x + dx, y: start.y + dy, snap: null, free: undefined });
      side = sideAt(e.clientX);
      showPreview(side);
    };
    const up = () => {
      head.removeEventListener("pointermove", move);
      head.removeEventListener("pointerup", up);
      head.removeEventListener("pointercancel", up);
      el.classList.remove("moving");
      showPreview(null);
      if (!moved) return;
      const g = layout.geo[name];
      if (side) place(win, { ...g, snap: side, free: { w: g.w, h: g.h } });
      saveLayout();
      ctx.onResize?.(name);
    };
    head.addEventListener("pointermove", move);
    head.addEventListener("pointerup", up);
    head.addEventListener("pointercancel", up);
  });
  el.querySelectorAll(".okno-rs").forEach((h) =>
    h.addEventListener("pointerdown", (ev) => {
      if (ev.button !== 0) return;
      ev.preventDefault();
      const d = h.dataset.rs;
      const s = { ...layout.geo[name], snap: null };
      const p0 = { x: ev.clientX, y: ev.clientY };
      h.setPointerCapture(ev.pointerId);
      el.classList.add("moving");
      const move = (e) => {
        const dx = e.clientX - p0.x;
        const dy = e.clientY - p0.y;
        const g = { ...s };
        if (d.includes("e")) g.w = Math.max(MIN_W, s.w + dx);
        if (d.includes("w")) {
          g.w = Math.max(MIN_W, s.w - dx);
          g.x = s.x + s.w - g.w;
        }
        if (d.includes("s")) g.h = Math.max(MIN_H, s.h + dy);
        place(win, g);
      };
      const up = () => {
        h.removeEventListener("pointermove", move);
        h.removeEventListener("pointerup", up);
        h.removeEventListener("pointercancel", up);
        el.classList.remove("moving");
        saveLayout();
        ctx.onResize?.(name);
      };
      h.addEventListener("pointermove", move);
      h.addEventListener("pointerup", up);
      h.addEventListener("pointercancel", up);
    }),
  );
}

// Spodnji list: ročaj ali naslovna vrstica spremeni višino, poteg skoraj do dna list zapre.
function wireSheet(win) {
  const { el, name } = win;
  for (const handle of [el.querySelector(".okno-grip"), el.querySelector(".okno-head")])
    handle.addEventListener("pointerdown", (ev) => {
      if (ev.target.closest("button")) return;
      ev.preventDefault();
      handle.setPointerCapture(ev.pointerId);
      const h0 = el.getBoundingClientRect().height;
      const y0 = ev.clientY;
      el.classList.add("moving");
      const move = (e) => el.style.setProperty("--sheet-h", `${Math.min(window.innerHeight, Math.max(80, h0 - (e.clientY - y0)))}px`);
      const up = () => {
        handle.removeEventListener("pointermove", move);
        handle.removeEventListener("pointerup", up);
        handle.removeEventListener("pointercancel", up);
        el.classList.remove("moving");
        const h = el.getBoundingClientRect().height;
        if (h < window.innerHeight * 0.25) return closeWindow(name);
        if (h > window.innerHeight * 0.9) el.style.setProperty("--sheet-h", `${window.innerHeight}px`);
        ctx.onResize?.(name);
        if (bubble && !bubble.hidden) placeBubble();
      };
      handle.addEventListener("pointermove", move);
      handle.addEventListener("pointerup", up);
      handle.addEventListener("pointercancel", up);
    });
}

// ---------- zavihek iz zgornje vrstice na stran ----------

let dropAt = null;
const tabOut = {
  allowed: (el) => windowsOn() && !sheetMode() && canFloat(el.dataset.view),
  isOut: (ev, rr) => ev.clientY > rr.bottom + 28,
  move: (el, ev) => {
    dropAt = sideAt(ev.clientX);
    showPreview(dropAt);
  },
  drop: (el, ev) => {
    showPreview(null);
    const name = el.dataset.view;
    if (wins.has(name)) {
      const w = wins.get(name);
      const g = layout.geo[name];
      place(w, dropAt ? { ...g, snap: dropAt, free: g.snap ? g.free : { w: g.w, h: g.h } } : { ...g, snap: null, x: ev.clientX - 140, y: ev.clientY - 18, ...(g.snap ? g.free || {} : {}) });
      saveLayout();
      focusWindow(name);
    } else {
      ctx.fromTab?.(name); // kot klik na zavihek (app.js: »Uči se« se med zamrznitvijo odpre na Učbeniku)
      openWindow(name, dropAt ? { snap: dropAt } : { x: ev.clientX, y: ev.clientY });
    }
    dropAt = null;
  },
  cancel: () => {
    dropAt = null;
    showPreview(null);
  },
};

/** Opis za lebdenje nad zavihkom (dodatek k imenu zavihka). */
export function tabHint(tab) {
  return windowsOn() && !sheetMode() && tab.closest(".topbar .tabs") ? t("win.dragHint") : "";
}

// ---------- mehurček inštruktorja ----------

let bubble = null;
let drop = null;
let unread = 0;
let previewTimer = 0;
let bstate = readJson(BUBBLE_KEY, {});

function bubbleEl() {
  if (bubble) return bubble;
  bubble = document.createElement("div");
  bubble.id = "chat-bubble";
  bubble.className = "chat-bubble";
  bubble.hidden = true;
  bubble.innerHTML = `<button type="button" class="cb-main" aria-label="${t("win.bubble")}" title="${t("win.bubble")}">${icon("message-circle")}<b class="cb-badge" hidden></b></button>
    <button type="button" class="cb-x" aria-label="${t("win.bubbleHide")}" title="${t("win.bubbleHide")}">${icon("x")}</button>
    <button type="button" class="cb-preview" hidden><b>${t("nav.chat")}</b><span dir="auto"></span></button>`;
  drop = document.createElement("div");
  drop.className = "cb-drop";
  drop.hidden = true;
  drop.innerHTML = `${icon("x")}<span class="sr-only">${t("win.bubbleHide")}</span>`;
  document.body.append(bubble, drop);
  // Med drsenjem po strani je mehurček prosojen, da se vidi besedilo pod njim (pilot 14. 11. 2026).
  let scrollTimer = 0;
  addEventListener("scroll", (e) => {
    if (bubble.hidden || bubble.classList.contains("dragging")) return;
    // Samo drsenje strani: ne ob drsenju v klepetu ali oknu (npr. samodejni pomik med odgovorom).
    if (e.target instanceof Element && e.target.closest("#view-chat, #messages, .okno")) return;
    bubble.classList.add("scrolling");
    clearTimeout(scrollTimer);
    scrollTimer = setTimeout(() => (bubble.classList.remove("scrolling"), placeBubble()), 700); // po drsenju z vnosnih polj
  }, { passive: true, capture: true });
  const main = bubble.querySelector(".cb-main");
  bubble.querySelector(".cb-x").addEventListener("click", dismissBubble);
  bubble.querySelector(".cb-preview").addEventListener("click", openChat);
  let p = null;
  main.addEventListener("pointerdown", (ev) => {
    if (ev.pointerType === "mouse" && ev.button !== 0) return;
    const r = bubble.getBoundingClientRect();
    p = { x: ev.clientX, y: ev.clientY, dx: ev.clientX - r.left, dy: ev.clientY - r.top, moved: false, id: ev.pointerId, samples: [] };
    addSample(p.samples, ev.clientX, ev.clientY, ev.timeStamp);
    main.setPointerCapture(ev.pointerId);
    if (ev.pointerType !== "mouse") p.timer = setTimeout(() => p && !p.moved && bubble.classList.add("show-x"), 500);
  });
  main.addEventListener("pointermove", (ev) => {
    if (!p || ev.pointerId !== p.id) return;
    addSample(p.samples, ev.clientX, ev.clientY, ev.timeStamp);
    if (!p.moved && Math.hypot(ev.clientX - p.x, ev.clientY - p.y) < 6) return;
    if (!p.moved) {
      p.moved = true;
      clearTimeout(p.timer);
      bubble.classList.add("dragging");
      bubble.classList.remove("scrolling", "jezicek"); // ob vlečenju takoj neprosojen in okrogel
      hidePreview();
      drop.hidden = false;
    }
    // Blizu X-a se mehurček prilepi nanj (magnet), sicer sledi prstu.
    const c = dropCenter();
    const hot = inMagnet({ x: ev.clientX, y: ev.clientY }, c);
    if (hot && !drop.classList.contains("hot")) navigator.vibrate?.(8);
    drop.classList.toggle("hot", hot);
    bubble.classList.toggle("magnet", hot);
    bubble.style.left = `${hot ? c.x - 28 : ev.clientX - p.dx}px`;
    bubble.style.top = `${hot ? c.y - 28 : ev.clientY - p.dy}px`;
  });
  const up = (ev, cancel) => {
    if (!p || ev.pointerId !== p.id) return;
    clearTimeout(p.timer);
    // Vzorec ob spustu: kdor se ustavi in šele nato spusti, nima več hitrosti (ni flik).
    addSample(p.samples, ev.clientX, ev.clientY, ev.timeStamp);
    const { moved, samples } = p;
    p = null;
    // Prej je bil X ob spustu že skrit (getBoundingClientRect = 0), zato poteg nanj ni zaprl mehurčka.
    const close = moved && !cancel && shouldClose({ x: ev.clientX, y: ev.clientY }, samples, dropCenter());
    bubble.classList.remove("dragging", "magnet");
    if (close) return flyToDrop();
    drop.hidden = true;
    drop.classList.remove("hot");
    if (!moved) {
      if (!cancel && !bubble.classList.contains("show-x")) openChat();
      return;
    }
    bstate.side = ev.clientX < window.innerWidth / 2 ? "left" : "right";
    bstate.y = Math.min(0.92, Math.max(0.08, ev.clientY / window.innerHeight));
    ls.set(BUBBLE_KEY, JSON.stringify(bstate));
    placeBubble(true);
  };
  main.addEventListener("pointerup", (ev) => up(ev, false));
  main.addEventListener("pointercancel", (ev) => up(ev, true));
  main.addEventListener("contextmenu", (e) => e.preventDefault());
  document.addEventListener("pointerdown", (e) => {
    if (!bubble.contains(e.target)) {
      hidePreview();
      bubble.classList.remove("show-x");
    }
  });
  return bubble;
}
function dropCenter() {
  const r = drop.getBoundingClientRect();
  return { x: r.left + r.width / 2, y: r.top + r.height / 2 };
}
// Flik ali spust na X: mehurček odleti v X, se skrči in izgine.
function flyToDrop() {
  const c = dropCenter();
  drop.classList.add("hot");
  bubble.classList.add("closing");
  bubble.style.left = `${c.x - 28}px`;
  bubble.style.top = `${c.y - 28}px`;
  navigator.vibrate?.(12);
  setTimeout(() => {
    bubble.classList.remove("closing");
    drop.hidden = true;
    drop.classList.remove("hot");
    dismissBubble();
  }, matchMedia("(prefers-reduced-motion: reduce)").matches ? 0 : 220);
}
// Deli glavnega pogleda, ki se z drsenjem ne premaknejo izpod mehurčka: tipke in vnos znanstvenega kalkulatorja,
// seznam in gumbi za povečavo grafičnega, izbira načina. Mehurček jih ne prekrije (pilot 14. 11. 2026).
const KEEP_CLEAR = "body > main.view:not([hidden]):not(.in-okno) :is(.calc-modes, .sc-keys, .sc-entry, .gc-panel, .gc-zoom)";
// Polja in gumbi glavnega pogleda (Nastavitve, Napredek, NPZ, Učbenik): mehurček jih ne prekrije, če ob robu najde
// prosto mesto (ob koncu drsenja se premakne); sicer ostane kot prej (ne prekrije le oken in KEEP_CLEAR).
// Tudi navodilo praznega znanstvenega kalkulatorja (»Vpiši račun …«), da ostane berljivo (primerjava z Astro 24. 11. 2026).
const CONTROLS = "body > main.view:not([hidden]):not(.in-okno) :is(input:not([type=hidden]), select, textarea, button, a[href], [role=button], [role=switch], .sc-empty p)";
// Obvestilni pasovi pod zgornjo vrstico (testna različica, preizkusni način) so zunaj pogleda: mehurček gre pod njih,
// da ne prekrije njihovih gumbov (»Kaj še ne deluje«, X).
const BANNERS = "#test-notice:not([hidden]), #mock-banner:not([hidden])";
const HINT = "body > main.view:not([hidden]):not(.in-okno) .sc-empty :is(p, button)";
// Površine, ki jih plavajoči elementi ne prekrijejo nikoli, kjerkoli na zaslonu (iskanje učbenika, PSE, simulacije …):
// oznaka data-ne-prekrij (docs/NACRT-UX-UI.md §4, UX PR 1). Mehurček se jim izogne kot oknom in KEEP_CLEAR.
const NE_PREKRIJ = "[data-ne-prekrij]";
// Jeziček: mehurček, stisnjen ob rob zaslona (24 px: WCAG 2.5.8). Kadar okrogel mehurček ne najde mesta brez polj in
// gumbov ali je zaslon nizek (ležeč telefon), se umakne na rob, kjer ne prekrije vsebine (UX-022, UX-104, UX-101).
const JEZICEK = 24;
const NIZEK = 500;
// Zasloni z besedilom čez vso širino telefona: okrogel mehurček bi prekril besedilo (UX-180), zato je tu vedno jeziček.
const BRANJE = "body > main.view:not([hidden]):not(.in-okno) :is(.tb-lesson-grid, .lab-stage, .lab-groups, .topic-grid, .session-grid)";
const vidno = (el) => !!el.offsetParent || getComputedStyle(el).position === "fixed";
// Mehurček ne prekrije okna (npr. tipk kalkulatorja spodaj desno) ne KEEP_CLEAR: najbližje prosto mesto ob robu,
// najprej na izbrani strani, nato na drugi.
function placeBubble(gladko = false) {
  const size = 56;
  const a = area();
  const pref = bstate.side === "left" ? "left" : "right";
  const banners = [...document.querySelectorAll(BANNERS)].map((el) => el.getBoundingClientRect()).filter((r) => r.height > 0);
  // Visok pas (npr. razprt seznam »Kaj še ne deluje«): mehurček ostane vsaj na dnu zaslona, ne pod njim.
  const lo = Math.min(Math.max(a.top, ...banners.map((r) => r.bottom)) + 8, Math.max(a.top + 8, a.bottom - size - 8));
  let hi = Math.max(lo, a.bottom - size - 8);
  // Lekcija po korakih: krogi Nazaj · 1/12 · Naprej plavajo na dnu glavnega pogleda, mehurček ostane nad njimi.
  const st = document.querySelector("body > main.view:not([hidden]):not(.in-okno) .tb-stepper");
  if (st && st.offsetParent) hi = Math.max(lo, Math.min(hi, a.bottom - st.offsetHeight - size));
  const y0 = Math.min(Math.max(Math.round((bstate.y ?? 0.72) * window.innerHeight - size / 2), lo), hi);
  // w: širina mehurčka (okrogel 12 px od roba, jeziček tik ob robu).
  const xOf = (side, w = size) => (side === "left" ? (w === size ? 12 : 0) : window.innerWidth - w - (w === size ? 12 : 0));
  const clear = [...document.querySelectorAll(KEEP_CLEAR)].filter((el) => el.offsetParent);
  const ne = [...document.querySelectorAll(NE_PREKRIJ)].filter((el) => !el.closest("[hidden], .in-okno") && vidno(el));
  const rects = [...wins.values()].map((w) => w.el).concat(clear, ne).map((el) => el.getBoundingClientRect()).filter((r) => r.width > 0);
  // Ozek jeziček sme na rob površine data-ne-prekrij (npr. kartice Današnji trening), ne pa na njeno vsebino: zanj
  // štejejo njene meje brez notranjega roba (padding). Okrogel mehurček se ji izogne v celoti (UX-147).
  const vsebina = (el) => {
    const r = el.getBoundingClientRect();
    const s = getComputedStyle(el);
    const l = r.left + (parseFloat(s.paddingLeft) || 0);
    const d = r.right - (parseFloat(s.paddingRight) || 0);
    return { left: l, right: d, top: r.top, bottom: r.bottom, width: Math.max(0, d - l) };
  };
  const rectsJez = [...wins.values()].map((w) => w.el).concat(clear).map((el) => el.getBoundingClientRect()).concat(ne.map(vsebina)).filter((r) => r.width > 0);
  const hit = (r, x, y, w = size) => x < r.right + 4 && x + w > r.left - 4 && y < r.bottom + 4 && y + size > r.top - 4;
  const near = (r) => r.width > 0 && r.bottom > lo && r.top < hi + size && ["left", "right"].some((sd) => xOf(sd) < r.right + 4 && xOf(sd) + size > r.left - 4);
  const allControls = [...document.querySelectorAll(CONTROLS)].map((el) => el.getBoundingClientRect());
  const controls = allControls.filter(near);
  const find = (avoid, w = size) => {
    for (const side of [pref, pref === "left" ? "right" : "left"]) {
      const x = xOf(side, w);
      for (let d = 0; d <= hi - lo; d += 16) {
        if (y0 - d >= lo && !avoid.some((r) => hit(r, x, y0 - d, w))) return { side, y: y0 - d };
        if (y0 + d <= hi && !avoid.some((r) => hit(r, x, y0 + d, w))) return { side, y: y0 + d };
      }
    }
    return null;
  };
  // Trenutno mesto je prosto (tudi polj): mehurček ostane, ne skače ob vsakem drsenju.
  const cur = { side: bubble.dataset.side, y: parseFloat(bubble.style.top) };
  const keep = controls.length && !bubble.classList.contains("jezicek") && cur.side === pref && cur.y >= lo && cur.y <= hi && !rects.concat(controls).some((r) => hit(r, xOf(pref), cur.y));
  const prost = keep ? cur : controls.length ? find(rects.concat(controls)) : null;
  let spot = prost || find(rects);
  // Navodilo in zgledi praznega kalkulatorja (»Vpiši račun …«, »Preizkusi:«) ostanejo vidni: če jih edino prosto mesto prekrije, se mehurček umakne.
  const hint = [...document.querySelectorAll(HINT)].map((el) => el.getBoundingClientRect()).filter((r) => r.width > 0);
  const hintCovered = !prost && !!spot && hint.some((r) => hit(r, xOf(spot.side), spot.y));
  // Kalkulator na ležečem telefonu (nizek zaslon) ali brez prostega mesta ob njegovih tipkah: mehurček se skrije, dokler
  // se to ne spremeni (obrat, drug način ali pogled; j 14. 11. 2026). Inštruktor ostane v spodnji vrstici.
  const lowLandscape = window.innerWidth > window.innerHeight && window.innerHeight < NIZEK;
  // V kalkulatorju se skrije tudi, kadar bi prekril navodilo praznega kalkulatorja (telefon, 24. 11. 2026).
  let away = clear.length > 0 && (!spot || lowLandscape || hintCovered);
  // Brez prostega mesta (prekril bi polje ali gumb) ali na nizkem zaslonu: jeziček ob robu, kjer ni ničesar za klik.
  // Če ga ni mogoče postaviti niti tako, se mehurček skrije (inštruktor ostane v zavihkih).
  const covers = !!spot && !prost && controls.some((r) => hit(r, xOf(spot.side), spot.y));
  let jez = null;
  const branje = sheetMode() && window.innerWidth <= 760 && [...document.querySelectorAll(BRANJE)].some((el) => el.offsetParent);
  if (!away && (window.innerHeight < NIZEK || !spot || covers || branje)) {
    jez = find(rectsJez.concat(allControls.filter((r) => r.width > 0)), JEZICEK);
    if (!jez) away = true;
  }
  bubble.classList.toggle("umaknjen", away);
  bubble.classList.toggle("jezicek", !!jez);
  if (away) return;
  if (jez) spot = jez;
  // Ni prostega mesta: mehurček ne gre na tipke kalkulatorja, raje na drugo okno.
  if (!spot) {
    const calc = wins.get("graph")?.el.getBoundingClientRect();
    const onCalc = (side) => calc && xOf(side) < calc.right && xOf(side) + size > calc.left && y0 < calc.bottom && y0 + size > calc.top;
    spot = { side: onCalc(pref) ? (pref === "left" ? "right" : "left") : pref, y: y0 };
  }
  // Samodejni umik je takojšen: med drsenjem (0,18 s) bi mehurček prekril prav to, čemur se umika (pregled #1243:
  // jeziček je ležeče zdrsnil čez iskanje v učbeniku). Gladko le po vlečenju, ko se prilepi ob rob.
  if (!gladko) bubble.style.transition = "none";
  bubble.dataset.side = spot.side;
  bubble.style.left = `${xOf(spot.side, jez ? JEZICEK : size)}px`;
  bubble.style.top = `${spot.y}px`;
  if (!gladko) {
    void bubble.offsetWidth; // novo mesto velja brez prehoda, šele nato se prehod vrne (za vlečenje)
    bubble.style.transition = "";
  }
}

// ---------- obvestila (#toast) ----------
// Obvestilo stoji nad spodnjo vrstico, krogi lekcije in varnim območjem. Če bi tam prekrilo polje, gumb ali površino
// data-ne-prekrij (npr. vrstico za pisanje, odgovor naloge, simulacijo), gre višje, na prvo mesto brez njih, do glave
// pogleda; če takega mesta ni, tja, kjer prekrije najmanj (UX-105). Tapi gredo skozenj (pointer-events: none, style.css).
// Vrstica za pisanje in vrstica odgovora štejeta v celoti (ne le polje v njej), da obvestilo ne sede na njun rob.
// Okna in spodnji list so pod obvestilom (--z-okno < --z-obvestilo): tudi njihova polja in gumbi so ovire (klepet v oknu ob
// učbeniku, na telefonu klepet v listu, ki ga odpre mehurček).
const OKNA_KONTROLE = ".okno:not([hidden]) :is(input:not([type=hidden]), select, textarea, button, a[href], [role=button], [role=switch], .composer-row, .answer-row)";
const TOAST_OVIRE = `${CONTROLS}, ${OKNA_KONTROLE}, ${NE_PREKRIJ}, body > main.view:not([hidden]):not(.in-okno) :is(.composer-row, .answer-row), #chat-bubble:not([hidden]):not(.umaknjen) .cb-main`;
const GLAVE = "body > :is(.topbar, #mock-banner, #test-notice):not([hidden]), body > main.view:not([hidden]):not(.in-okno) :is(.chat-head, .topic-top)";
let toastProst = false; // obvestilo je od prikaza (opazovalec v initOkna) že imelo prosto mesto
let toastOd = 0; // čas prikaza ali novega besedila (performance.now)
let toastDejanje = false; // učenec je od prikaza obvestila kliknil ali pisal (initOkna preveriMesto)
// Isto dejanje, ki pokaže obvestilo, pogosto takoj zamenja stanje (pogled, list, obrazec; app.js hideOldToast šteje 500 ms):
// tako obvestilo ne izgine, ker mu je novo stanje vzelo prosto mesto, ampak velja, kot da se je pokazalo že v njem (pregled 3).
// Novo dejanje (klik ali vnos po prikazu) ali več kot 700 ms: staro obvestilo se umakne kot prej.
const ISTO_DEJANJE = 700;
export function placeToast() {
  const el = $("#toast");
  if (!el || el.hidden) return;
  const a = area();
  const st = document.querySelector("body > main.view:not([hidden]):not(.in-okno) .tb-stepper");
  // Odprta Evklidova tipkovnica (.tk, nad obvestilom) prekrije spodnji del zaslona: obvestilo gre nad njo (pregled 3).
  // Ležeče (UX PR 2) je tipkovnica desno čez vso višino: takrat ne omeji spodnjega roba, obvestilo je levo od nje (tipkovnica.css).
  const tk = document.body.classList.contains("tk-open") ? document.querySelector("body > .tk:not([hidden])")?.getBoundingClientRect() : null;
  const dno = Math.min(a.bottom, st?.offsetParent ? st.getBoundingClientRect().top : Infinity, tk && tk.left <= 1 ? tk.top : Infinity);
  const glave = [...document.querySelectorAll(GLAVE)].map((g) => g.getBoundingClientRect()).filter((r) => r.height > 0 && r.top < window.innerHeight / 2);
  const vrh = Math.max(0, ...glave.map((r) => r.bottom));
  // Samo vidni del ovire: del simulacije ali odgovora, odrinjen pod glavo, je odrezan z robom pogleda.
  const pogled = document.querySelector("body > main.view:not([hidden]):not(.in-okno)")?.getBoundingClientRect();
  // V oknu ga odreže okno.
  const vidni = (o, r) => {
    const v = o.closest(".okno")?.getBoundingClientRect() ?? (o.closest("main.view") ? pogled : null);
    return v ? { left: r.left, right: r.right, top: Math.max(r.top, v.top), bottom: Math.min(r.bottom, v.bottom) } : r;
  };
  const ovire = [...document.querySelectorAll(TOAST_OVIRE)]
    .filter((o) => !el.contains(o) && !o.closest("[hidden], [inert]"))
    .map((o) => vidni(o, o.getBoundingClientRect()))
    .filter((r) => r.right > r.left && r.bottom > r.top && r.bottom > vrh && r.top < dno);
  el.style.top = "";
  // Brez spodnje vrstice ostane nad varnim območjem (domača črta na iPhonu), kot v style.css.
  const odDna = window.innerHeight - dno;
  el.style.bottom = odDna > 1 ? `${odDna + 16}px` : "calc(16px + var(--varno-sp, env(safe-area-inset-bottom, 0px)))";
  // Mesto v mirovanju: brez premika animacije prikaza (style.css @keyframes rise), sicer bi bilo prvo mesto zamaknjeno in bi
  // obvestilo med dvigom zdrsnilo čez vrstico za pisanje, ob naslednjem preverjanju pa poskočilo (pregled 3).
  const rr = el.getBoundingClientRect();
  let dy = 0;
  try {
    dy = new DOMMatrixReadOnly(getComputedStyle(el).transform).f || 0;
  } catch {}
  const r = { left: rr.left, right: rr.right, top: rr.top - dy };
  const h = rr.height;
  // 4 px razmika do vsake ovire, da obvestilo ne sede tik na rob vrstice za pisanje.
  const pokrije = (y) => ovire.filter((o) => Math.min(r.right, o.right) - Math.max(r.left, o.left) > 2 && Math.min(y + h, o.bottom + 4) - Math.max(y, o.top - 4) > 0).length;
  let best = { y: r.top, n: pokrije(r.top) };
  const mesta = [r.top];
  for (let y = r.top - 4; best.n && y >= vrh + 8; y -= 4) {
    mesta.push(y);
    const n = pokrije(y);
    if (n < best.n) best = { y, n };
  }
  // Ni prostega mesta (npr. simulacija čez ves zaslon ali ležeč klepet z odprtim obrazcem): tja, kjer dejansko prekrije
  // najmanj kontrolnikov (vsaj 6 × 6 px, kot dimni test); ob izenačenju čez glavo, ki ni del naloge. Tapi gredo skozi.
  if (best.n) {
    const vsi = [...document.querySelectorAll(TOAST_OVIRE)]
      .filter((o) => !el.contains(o) && !o.closest("[hidden], [inert]"))
      .map((o) => vidni(o, o.getBoundingClientRect()))
      .filter((o) => o.right > o.left && o.bottom > o.top);
    const prava = (y) => vsi.filter((o) => Math.min(r.right, o.right) - Math.max(r.left, o.left) >= 6 && Math.min(y + h, o.bottom) - Math.max(y, o.top) >= 6).length;
    const glava = Math.max(8, Math.min(vrh, window.innerHeight) - h - 8);
    best = { y: glava, n: prava(glava) };
    for (const y of mesta) {
      const n = prava(y);
      if (n < best.n) best = { y, n };
    }
    // Obvestilo, ki je imelo prosto mesto, nato pa mu je novo stanje vzelo vsakega (npr. list kalkulatorja čez ves zaslon),
    // se skrije prej, namesto da bi prekrivalo gumbe novega stanja (dimni test 25. 11.: PSE v listu). Obvestilo, ki se pokaže
    // že v takem stanju, ostane ves čas na mestu z najmanj prekrivanji (pregled 2: sicer bi bilo vidno le sekundo).
    if (best.n && toastProst && (toastDejanje || performance.now() - toastOd > ISTO_DEJANJE)) {
      el.hidden = true;
      return;
    }
  }
  if (!best.n) toastProst = true;
  else toastProst = false; // prosto mesto je izgubilo isto dejanje: obvestilo ostane ves čas na mestu z najmanj prekrivanji
  if (best.y === r.top) return;
  el.style.bottom = "auto";
  el.style.top = `${Math.round(best.y)}px`;
}

function hidePreview() {
  clearTimeout(previewTimer);
  if (bubble) bubble.querySelector(".cb-preview").hidden = true;
}
function dismissBubble() {
  bstate.dismissed = ctx.chatInfo().key;
  ls.set(BUBBLE_KEY, JSON.stringify(bstate));
  unread = 0;
  refreshBubble();
}
function openChat() {
  unread = 0;
  hidePreview();
  // Ležeč telefon: v listu bi za sporočila ostalo le ~48 px (UX-124), zato klepet čez cel zaslon; ← in Nazaj vrneta na isti
  // zaslon, tudi v odprto lekcijo.
  if ((sheetMode() && window.innerHeight < NIZEK) || !openWindow("chat")) ctx.klepetCez();
  refreshBubble();
}

/** Pokaže ali skrije mehurček glede na stanje klepeta (kliče app.js ob spremembi pogleda in pogovora). */
export function refreshBubble() {
  if (!ctx) return;
  requestAnimationFrame(placeToast); // obvestilo, ki ostane ob menjavi pogleda, na prosto mesto novega pogleda
  // Zavihek je za ta profil skrit (npr. NPZ in matura po menjavi profila): njegovo okno se zapre.
  for (const name of [...wins.keys()]) if (!canFloat(name)) closeWindow(name);
  const info = ctx.chatInfo();
  const show = windowsOn() && !!info.key && !info.visible && !info.blocked && bstate.dismissed !== info.key;
  if (!show && !bubble) return;
  const b = bubbleEl();
  b.hidden = !show;
  if (!show) {
    unread = 0;
    hidePreview();
    b.classList.remove("show-x");
  } else {
    // Mesto v naslednjem okvirju pred risanjem: merjenje sredi tapa (menjava pogleda ali profila) je vsililo slog in
    // postavitev novega pogleda (telefon, CPU 4×: ~40 ms; kliki 20. 11. 2026).
    cancelAnimationFrame(refreshBubble.raf);
    refreshBubble.raf = requestAnimationFrame(() => !b.hidden && placeBubble());
    // Vsebina novega pogleda (npr. Nastavitve) se izriše šele za tem: mesto preverimo še enkrat.
    clearTimeout(refreshBubble.t);
    refreshBubble.t = setTimeout(() => !b.hidden && placeBubble(), 400);
  }
  const badge = b.querySelector(".cb-badge");
  badge.hidden = !unread;
  badge.textContent = unread > 9 ? "9+" : String(unread);
}

const plain = (s) =>
  String(s || "")
    .replace(/\$\$?([^$]*)\$\$?/g, "$1")
    .replace(/\\(?:frac|dfrac)\{([^}]*)\}\{([^}]*)\}/g, "$1/$2")
    .replace(/\\(?:cdot|times)/g, "·")
    .replace(/\\[a-zA-Z]+/g, "")
    .replace(/[*_#>`{}|]/g, "")
    .replace(/\[([^\]]*)\]\([^)]*\)/g, "$1")
    .replace(/\s+/g, " ")
    .trim();

/** Nov odgovor inštruktorja: če klepet ni na zaslonu, mehurček dobi značko in predogled (kot SMS). */
export function chatReply(text) {
  if (!ctx) return;
  const info = ctx.chatInfo();
  if (info.visible || !windowsOn()) return;
  unread++;
  refreshBubble();
  if (!bubble || bubble.hidden) return;
  const prev = bubble.querySelector(".cb-preview");
  const p = plain(text);
  prev.querySelector("span").textContent = p.length > 80 ? `${p.slice(0, 79).trimEnd()}…` : p;
  prev.hidden = !p;
  clearTimeout(previewTimer);
  previewTimer = setTimeout(hidePreview, 6000);
}

// ---------- nastavitev in ponastavitev ----------

function closeAll() {
  for (const name of [...wins.keys()]) closeWindow(name);
}

/** Ponastavi postavitev: vrstni red zavihkov, okna, mehurček in ločnice med deli strani. */
export function resetLayout() {
  closeAll();
  resetRows();
  resetSplits();
  layout = { geo: {}, open: [] };
  ls.del(KEY);
  bstate = {};
  ls.del(BUBBLE_KEY);
  refreshBubble();
  ctx.afterReset?.(); // privzeti red je iz index.html: aplikacija postavi zavihke, ki sledijo profilu (UX-111)
}

function setOn(on) {
  ls.set(ON_KEY, on ? "1" : "0");
  if (!on) {
    const keep = layout.open;
    closeAll();
    layout.open = keep; // ob ponovnem vklopu se okna vrnejo
    saveLayout();
  }
  else restoreWindows(); // okna, ki so bila odprta ob izklopu
  const box = document.getElementById("okna-toggle");
  if (box) box.checked = on;
  refreshSplitters(); // ločnice med deli strani so pod isto nastavitvijo
  refreshBubble();
}

function mountSetting(box) {
  if (!box) return;
  box.hidden = false;
  box.innerHTML = `<label class="check-row"><input type="checkbox" id="okna-toggle"${windowsOn() ? " checked" : ""}>
      <span><b>${t("win.setting")}</b><small class="muted">${t("win.settingNote")} ${t("split.settingNote")}</small></span></label>
    <button type="button" class="secondary small okna-reset">${icon("rotate-ccw")}<span>${t("win.reset")}</span></button>`;
  box.querySelector("input").addEventListener("change", (e) => setOn(e.target.checked));
  box.querySelector(".okna-reset").addEventListener("click", () => {
    resetLayout();
    ctx.toast?.(t("win.resetDone"));
  });
}

/** Ob zagonu: okna, ki so bila odprta (samo na računalniku). */
export function restoreWindows() {
  if (!windowsOn() || sheetMode()) return;
  for (const name of [...layout.open]) openWindow(name, { restore: true });
}

/**
 * ctx: { showView(name), initView(name), leaveView(name), leaveMain(name), mainView(),
 *        chatInfo() → { key, visible, blocked }, onResize(name), toast(msg), onOverlay(open), fromTab(name) (zavihek povlečen v novo okno), afterReset() }
 */
export function initOkna(opts) {
  ctx = opts;
  const layer = document.createElement("div");
  layer.id = "okna";
  layer.className = "okna";
  document.body.append(layer);
  const tabs = $(".topbar .tabs");
  makeRowSortable(tabs, "tabs", { item: ".tab", out: tabOut });
  // Četrto mesto spodnje vrstice menja pogled (Laboratorij, NPZ/matura); id mesta ostane »competition«, kot v shranjenih redih.
  makeRowSortable($("#tabbar"), "tabbar", { item: ".tab", idOf: (el) => (el.id === "competition-tab-m" ? "competition" : el.dataset.view) });
  // Spodnji list stoji nad spodnjo vrstico zavihkov, da navigacija ostane uporabna (okna.css, --tabbar-h).
  const tabbar = $("#tabbar");
  if (tabbar && "ResizeObserver" in window)
    new ResizeObserver((e) => {
      // Skrita vrstica (display: none) meri 0: obdržimo zadnjo pravo višino, sicer bi ob vrnitvi (Nazaj iz teme)
      // tap zapisal 0 in šele opazovalec pred risanjem pravo višino, kar na :root preračuna slog cele strani še enkrat.
      const b = e[0]?.borderBoxSize?.[0];
      if (!b || b.blockSize > 0) barH = b ? Math.round(b.blockSize) : null;
      syncTabbarH();
    }).observe(tabbar);
  makeRowSortable($("#modebar"), "modebar", { item: "button" });
  document.querySelectorAll(".calc-modes").forEach((row) => makeRowSortable(row, "calc-modes", { item: "button" }));
  mountSetting(document.getElementById("okna-card"));
  window.addEventListener("evklid:device-setting", (e) => {
    if (e.detail?.key === "windows") setOn(e.detail.value !== "off");
  });
  matchMedia(SHEET_Q).addEventListener?.("change", preklopiNacin);
  let raf = 0;
  window.addEventListener("resize", () => {
    cancelAnimationFrame(raf);
    raf = requestAnimationFrame(() => {
      for (const w of wins.values()) if (!w.el.classList.contains("okno-sheet")) place(w, layout.geo[w.name] || defaultGeo());
      if (bubble && !bubble.hidden) placeBubble();
      placeToast();
    });
  });
  window.addEventListener("evklid:stepper", () => bubble && !bubble.hidden && placeBubble());
  // Tipkovnica se odpre ali zapre (tudi za drugo polje): okno s tem poljem gre nad njo, okno, ki je bilo nad njo, nazaj
  // na svoje mesto (tudi če polja medtem ni več, UX-120). Spodnji list dvigne okna.css (.nad-tipkovnico), samo ko je
  // polje v njem: pri polju glavnega pogleda nad listom (npr. iskanje v učbeniku) list ostane spodaj in ga ne prekrije.
  window.addEventListener("evklid:tipkovnica", (e) => {
    tkPolje = e.detail?.open ? e.detail.field : null;
    for (const w of wins.values())
      if (w.el.classList.contains("okno-sheet")) w.el.classList.toggle("nad-tipkovnico", w.el.contains(tkPolje));
      else if (w.nadTk || w.el.contains(tkPolje)) {
        place(w, layout.geo[w.name] || defaultGeo());
        ctx.onResize?.(w.name);
      }
  });
  // Pas se pokaže, zapre ali razpre (»Kaj še ne deluje«): mehurček takoj na novo mesto.
  const pasovi = new MutationObserver(() => bubble && !bubble.hidden && placeBubble());
  for (const id of ["test-notice", "mock-banner", "test-notice-list"]) {
    const el = document.getElementById(id);
    if (el) pasovi.observe(el, { attributes: true, attributeFilter: ["hidden"] });
  }
  // Vsebina pod mehurčkom se spremeni po vnosu ali kliku (zadetki iskanja, razprt odgovor): mesto preverimo znova,
  // ko se izriše (sicer je mehurček ostal na novih gumbih, dimni test 25. 11.: iskanje v učbeniku na iPadu).
  let poVnosu = 0;
  const preveriMesto = () => {
    toastDejanje = true;
    clearTimeout(poVnosu);
    poVnosu = setTimeout(() => {
      if (bubble && !bubble.hidden && !bubble.classList.contains("dragging")) placeBubble();
      placeToast();
    }, 450);
  };
  document.addEventListener("input", preveriMesto, { capture: true, passive: true });
  document.addEventListener("click", preveriMesto, { capture: true, passive: true });
  // Zadetki pridejo s strežnika pozneje kot 450 ms po vnosu (iskanje v učbeniku na iPadu, dimni test 25. 11.): nova vsebina
  // v odprtem pogledu sproži isto preverjanje 120 ms po zadnji spremembi (med pretakanjem odgovora se ne kliče vsakič),
  // da mehurček ne obstane vidno na novih zadetkih (dimni test 25. 11.: posnetek 500 ms po vnosu).
  let poVsebini = 0;
  // Ure in števci (dnevna igra 200 ms, preverjanje 250 ms) menjajo le besedilo: to ne premakne gumbov, zato ne šteje.
  const pomembna = (m) =>
    !m.target.closest?.("#chat-bubble, #toast, .tk") &&
    [...m.addedNodes, ...m.removedNodes].some((n) => n.nodeType === 1);
  new MutationObserver((zapisi) => {
    if (!zapisi.some(pomembna)) return;
    clearTimeout(poVsebini);
    poVsebini = setTimeout(() => {
      if (bubble && !bubble.hidden && !bubble.classList.contains("dragging")) placeBubble();
      placeToast();
    }, 120);
  }).observe(document.body, { childList: true, subtree: true });
  // Obvestilo (#toast, pišejo ga app.js, account.js, leagues.js, kalkulator.js): ob prikazu in novem besedilu na prosto mesto.
  const obvestilo = document.getElementById("toast");
  // Isto dejanje pogosto še spremeni stran (zapre obrazec, izriše odgovor, odpre list): dokler je obvestilo vidno (nekaj
  // sekund), mesto preverimo vsakih 200 ms: tudi po drsenju (obrazec za otroka) in spremembah velikosti ali sloga, ki ne
  // sprožijo nobenega dogodka (dimni test 25. 11.). Med drsenjem ne računamo v vsakem okvirju (pregled 2: zatikanje).
  let straza = 0;
  if (obvestilo)
    new MutationObserver(() => {
      toastProst = false;
      toastOd = performance.now();
      toastDejanje = false;
      placeToast();
      clearInterval(straza);
      straza = obvestilo.hidden ? 0 : setInterval(() => (obvestilo.hidden ? (clearInterval(straza), (straza = 0)) : placeToast()), 200);
    }).observe(obvestilo, { attributes: true, attributeFilter: ["hidden", "data-at"], childList: true });
  // Uvod, prijava in tekmovalna ura skrijejo mehurček (razredi na <body>).
  new MutationObserver(() => refreshBubble()).observe(document.body, { attributes: true, attributeFilter: ["class"] });
}
