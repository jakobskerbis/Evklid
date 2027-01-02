// Grafični kalkulator – vmesnik: seznam izrazov, drsniki z animacijo, tabele z regresijo,
// tipkovnica za dotik, primeri, shranjeni grafi, izvoz slike in povezava z inštruktorjem.
import { fixesFor, trailingOp } from "./popravi.js";
import { izbiraPisave, izberiPisavo, uporabiPisavo } from "./pisava.js";
import { buildModel, rowTex, specialPoints, emptyState, newId, derivativeOf, sliderRange, sliderText, MODELS, DEFAULT_DOMAIN, toNum, upgradeZapis, degreesToCalc } from "./model.js";
import { niceNumber, parse, compile, arityExample, freeVars, walk } from "./math.js";
import { GraphView, PALETTE } from "./plot.js";
import { fitModelView } from "./okno.js"; import { prilagodiVrstico } from "./vrstica-gumbov.js";
import { EXAMPLES } from "./examples.js";
import { exampleIcon } from "./ex-ikone.js";
import { configureKeyboard, initKeyboard, toggleKeyboard, keyboardOpenFor } from "../tipkovnica.js";
import { izrisi } from "../mat/izris.js";
import { entryBase, caretTex, stopsTex, TRUST, glyphBoxes, mapX } from "./sci-vnos.js";

const MAX_HISTORY = 80;
const esc = (s) => String(s ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]);
const clone = (o) => JSON.parse(JSON.stringify(o));
const isTouch = () => typeof matchMedia !== "undefined" && matchMedia("(hover: none) and (pointer: coarse)").matches;

/**
 * Ustvari kalkulator v elementu root.
 * opts: { t(key, vars), icon(name), locale(), storageKey(), api?, studentId(), toast(msg), askTutor?(text), canExport?, symbols?(panel, field),
 *   useInCalc?(text) (»Uporabi v računu«: vrednost ali ∫(f; a; b) v znanstveni kalkulator),
 *   recent?() (skupna zgodovina zavihkov: [{ text, src }]),
 *   shared?() ({ vars, funcs } znanstvenega kalkulatorja: »Iz kalkulatorja: a = 5«) }
 * Brez api ni »Moji grafi« (stran /kalkulator brez prijave), brez askTutor ni »Vprašaj inštruktorja«.
 */
export function createCalculator(root, opts) {
  const { t, icon } = opts;
  uporabiPisavo(); // velikost pisave kalkulatorja (predlog 10), shranjena na napravi
  const comma = () => {
    try {
      return (1.5).toLocaleString(opts.locale?.() || "sl").includes(",");
    } catch {
      return true;
    }
  };
  const fmt = (v, digits = 6) => niceNumber(toNum(v), { digits, comma: comma() }).replace("nedefinirano", t("gc.undefined"));
  const fmtFixed = (v, d) => {
    let s = Math.abs(v) >= 1e6 || (Math.abs(v) < 1e-4 && v !== 0) ? niceNumber(v, { digits: 3, comma: comma() }) : v.toFixed(d);
    if (comma()) s = s.replace(".", ",");
    return s.replace(/^-/, "−");
  };
  const stepText = sliderText; // model.js (AUDIT-014)
  const tex = (s, display = false) => izrisi(s, { blok: display });

  let state = load() || upgrade(emptyState());
  let kbComma = null; // zapis (vejica/pika), s katerim je zgrajena tipkovnica
  let model = null;
  let focusId = null;
  const undo = [];
  const redo = [];
  let lastSnap = JSON.stringify(state);
  let snapTimer = null;
  let saveTimer = null;

  root.classList.add("gc");
  root.innerHTML = `
    <section class="gc-panel">
      <div class="gc-bar">
        <button type="button" class="gc-btn" data-act="add" title="${esc(t("common.add"))}" aria-label="${esc(t("common.add"))}">${icon("plus")}</button>
        <button type="button" class="gc-btn" data-act="undo" title="${esc(t("gc.undo"))}" aria-label="${esc(t("gc.undo"))}">${icon("undo-2")}</button>
        <button type="button" class="gc-btn" data-act="redo" title="${esc(t("gc.redo"))}" aria-label="${esc(t("gc.redo"))}">${icon("redo-2")}</button>
        <button type="button" class="gc-btn gc-playall" data-act="playall" data-on="false" hidden></button>
        <div class="seg gc-angle" role="group" aria-label="${esc(t("gc.angles"))}"><button type="button" data-act="angle" data-deg="1" title="${esc(t("gc.deg"))}">DEG</button><button type="button" data-act="angle" data-deg="0" title="${esc(t("gc.rad"))}">RAD</button></div>
        <span class="gc-bar-sp"></span>
        <button type="button" class="gc-btn gc-text-btn" data-act="examples" title="${esc(t("gc.examples"))}">${icon("sparkles")}<span>${esc(t("gc.examples"))}</span></button>
        ${opts.api ? `<button type="button" class="gc-btn gc-text-btn" data-act="graphs" title="${esc(t("gc.myGraphs"))}">${icon("folder-open")}<span class="gc-lbl">${esc(t("gc.myGraphs"))}</span></button>` : ""}
        <button type="button" class="gc-btn" data-act="more" title="${esc(t("gc.more"))}" aria-label="${esc(t("gc.more"))}">${icon("ellipsis-vertical")}</button>
      </div>
      <div class="gc-list" role="list"></div>
      <p class="gc-help muted">${esc(t("gc.help"))}</p>
    </section>
    <section class="gc-stage">
      <div class="gc-graph"></div>
      <div class="gc-zoom">
        <button type="button" class="gc-fab" data-act="settings" title="${esc(t("gc.settings"))}" aria-label="${esc(t("gc.settings"))}">${icon("wrench")}</button>
        <button type="button" class="gc-fab" data-act="zoomin" title="${esc(t("gc.zoomIn"))}" aria-label="${esc(t("gc.zoomIn"))}">${icon("zoom-in")}</button>
        <button type="button" class="gc-fab" data-act="zoomout" title="${esc(t("gc.zoomOut"))}" aria-label="${esc(t("gc.zoomOut"))}">${icon("zoom-out")}</button>
        <button type="button" class="gc-fab" data-act="home" title="${esc(t("gc.home"))}" aria-label="${esc(t("gc.home"))}">${icon("house")}</button>
        <button type="button" class="gc-fab" data-act="fit" title="${esc(t("gc.fit"))}" aria-label="${esc(t("gc.fit"))}">${icon("maximize")}</button>
      </div>
      <div class="gc-use" hidden></div>
      <div class="gc-fitnote" hidden role="status"><span>${esc(t("gc.autoFit"))}</span><button type="button" class="sc-act" data-act="fitback">${icon("undo-2")}<span>${esc(t("gc.autoFitBack"))}</span></button></div>
      <button type="button" class="gc-fab gc-expand" data-act="expand" title="${esc(t("gc.fullGraph"))}" aria-label="${esc(t("gc.fullGraph"))}" aria-pressed="false">${icon("maximize-2")}</button>
    </section>
    <div class="gc-pop" hidden role="dialog"></div>`;
  const $ = (sel) => root.querySelector(sel);
  const list = $(".gc-list");
  const pop = $(".gc-pop");

  let quickTimer = 0;
  let fitTimer = 0;
  let fitHide = 0;
  let fitPrev = null;
  const fitDone = new Map(); // id vrstice → besedilo, za katero smo pogled že prilagodili
  const fitNote = root.querySelector(".gc-fitnote");
  const resetFit = () => {
    clearTimeout(fitTimer);
    clearTimeout(fitHide);
    fitPrev = null;
    fitNote.hidden = true;
  };
  const view = new GraphView($(".gc-graph"), {
    getState: () => state,
    getModel: () => model,
    onView: () => {
      scheduleSave();
      // ničle in ekstremi pod vrstico veljajo za vidni del: po premiku pogleda jih osvežimo
      clearTimeout(quickTimer);
      if (state.items.some((it) => it.tools?.roots || it.tools?.ext)) quickTimer = setTimeout(() => model.items.forEach((o) => (o.src?.tools?.roots || o.src?.tools?.ext) && updateRow(o)), 200);
    },
    onSelect: (id) => {
      list.querySelectorAll(".gc-row").forEach((r) => r.classList.toggle("selected", r.dataset.id === id));
      if (id) list.querySelector(`[data-id="${id}"]`)?.scrollIntoView({ block: "nearest" });
    },
    onDrag: drag,
    onMark: (p) => showUse(p),
    onDragEnd: () => commit(),
    label: (k) => t(`gc.poi.${k}`),
    // asimptote in poli črtkano z oznako (j 28. 11.), kot pri grafih v odgovorih; v nastavitvah se izklopijo
    asimptote: () => state.settings.asym !== false,
    // imena krivulj (f, y₂ …) ob krivuljah samo v kalkulatorju, kjer so vrstice oštevilčene (nastavitev »Imena krivulj«)
    imenaKrivulj: () => state.settings.curveLabels !== false,
    // ekstremi izbrane krivulje z vklopljenim gumbom »Ekstremi« imajo napis (iz stanja, ne enkratnega izbora)
    labelled: (p) => !!item(view.selected)?.tools?.ext && p.types.some((k) => k === "max" || k === "min"),
    fmt: (v, digits) => fmt(v, digits), // oznake točk: značilna mesta
    axisFmt: (v, decimals) => fmtFixed(v, decimals), // števila na oseh
  });
  view.canvas.setAttribute("aria-label", t("gc.title"));

  // ---------- shranjevanje na napravi ----------

  function load() {
    try {
      const raw = localStorage.getItem(opts.storageKey());
      const s = raw && JSON.parse(raw);
      if (s?.items) {
        // izrazi, ki jih je dodala naloga, inštruktor ali »Pokaži na grafu« (auto), se ob odhodu iz kalkulatorja
        // izbrišejo (j 3. 12. 2026: »naj se grafi ne podvajajo«); izraz, ki ga je učenec spremenil, ostane
        if (s.items.some((it) => it.auto)) {
          s.items = s.items.filter((it) => !it.auto);
          if (!s.items.length) s.items = emptyState().items;
          delete s.view;
        }
        return upgrade(s);
      }
    } catch {
      /* ni shranjeno */
    }
    return null;
  }
  function upgrade(s) {
    // star zapis (max(1,2), tudi bloki GRAF in shranjeni grafi) ali graf iz drugega zapisa (pika/vejica) → zapis 2
    // v trenutnem zapisu, z enakim pomenom
    s = upgradeZapis(s, comma());
    const base = emptyState();
    // prazen graf vedno začne v običajnem oknu (prej se je lahko shranilo oddaljeno −150 … 150)
    const blank = !s.items.some((it) => it.type !== "expr" || String(it.text || "").trim());
    return { ...base, ...s, settings: { ...base.settings, ...(s.settings || {}) }, view: (!blank && s.view) || base.view, items: s.items.map((it) => ({ id: it.id || newId(), ...it })) };
  }
  function scheduleSave() {
    clearTimeout(saveTimer);
    saveTimer = setTimeout(() => {
      try {
        localStorage.setItem(opts.storageKey(), JSON.stringify(state));
      } catch {
        /* poln ali zasebni način */
      }
    }, 400);
  }

  // ---------- zgodovina (razveljavi) ----------

  // vrstice iz izračuna ali naloge (auto) ob dodajanju; spremenjena vrstica (besedilo, orodja, barva, skrita …) postane
  // učenčeva in ob odhodu ostane (j 3. 12. 2026)
  const autoSnap = new Map();
  const autoFp = (it) => JSON.stringify({ ...it, auto: undefined });
  const markAuto = () => {
    autoSnap.clear();
    for (const it of state.items) if (it.auto) autoSnap.set(it.id, autoFp(it));
  };
  function commit(immediate = true) {
    for (const it of state.items) if (it.auto && autoSnap.has(it.id) && autoFp(it) !== autoSnap.get(it.id)) delete it.auto;
    clearTimeout(snapTimer);
    const go = () => {
      const now = JSON.stringify({ ...state, view: undefined });
      const prev = JSON.stringify({ ...JSON.parse(lastSnap), view: undefined });
      if (now === prev) return;
      undo.push(lastSnap);
      if (undo.length > MAX_HISTORY) undo.shift();
      redo.length = 0;
      lastSnap = JSON.stringify(state);
      updateBar();
    };
    if (immediate) go();
    else snapTimer = setTimeout(go, 600);
    scheduleSave();
  }
  function restore(json) {
    const s = JSON.parse(json);
    state.items = s.items;
    state.settings = s.settings;
    lastSnap = json;
    renderList();
    refresh();
    updateBar();
    scheduleSave();
  }
  function updateBar() {
    $('[data-act="undo"]').disabled = !undo.length;
    $('[data-act="redo"]').disabled = !redo.length;
  }

  // ---------- model in osveževanje ----------

  function rebuild() {
    // zapis se je med sejo spremenil (jezik s piko ↔ z vejico): besedila v novem zapisu z enakim pomenom, nove tipke
    if (state.vejica !== comma()) {
      const next = upgradeZapis(state, comma());
      state.items = next.items;
      state.vejica = next.vejica;
      state.zapis = next.zapis;
    }
    if (kbComma !== null && kbComma !== comma()) configureKeys();
    model = buildModel(state, { comma: comma() });
    for (const o of model.items) {
      const tools = o.src?.tools;
      if (tools && (tools.deriv || tools.tangent != null) && (o.kind === "y" || o.plot === "y")) o.deriv = derivativeOf(o, model, { comma: comma() });
    }
  }

  function refresh() {
    rebuild();
    root.querySelectorAll(".gc-angle button").forEach((x) => x.classList.toggle("active", (x.dataset.deg === "1") === !!state.settings.deg));
    for (const o of model.items) updateRow(o);
    updatePlayAll();
    view.draw();
  }

  // »Predvajaj vse«: vidno, ko sta vsaj dva drsnika; med predvajanjem ustavi vse
  const sliderItems = () => model.items.filter((o) => o.kind === "slider").map((o) => o.src);
  function updatePlayAll() {
    const btn = $(".gc-playall");
    const sliders = sliderItems();
    btn.hidden = sliders.length < 2; prilagodiVrstico(root.querySelector(".gc-bar")); // AUDIT-199: napisi le, ko gredo cela
    const on = sliders.some((it) => it.slider?.play);
    if (btn.dataset.on === String(on) && btn.innerHTML) return;
    btn.dataset.on = String(on);
    const label = t(on ? "gc.pauseAll" : "gc.playAll");
    btn.innerHTML = icon(on ? "pause" : "play");
    btn.title = label;
    btn.setAttribute("aria-label", label);
  }
  function togglePlayAll() {
    const sliders = sliderItems();
    const on = sliders.some((it) => it.slider?.play);
    for (const it of sliders) {
      const o = modelItem(it.id);
      it.slider = { ...sliderRange(o.value), ...(it.slider || {}), play: !on };
    }
    commit();
    refresh();
    animate();
  }

  const item = (id) => state.items.find((x) => x.id === id);
  const modelItem = (id) => model?.items.find((x) => x.id === id);

  // ---------- vrstice ----------

  function rowHtml(it, i) {
    if (it.type === "note") {
      return `<div class="gc-row gc-note" data-id="${it.id}" role="listitem">
        <div class="gc-side"><span class="gc-num">${i + 1}</span></div>
        <div class="gc-main"><textarea class="gc-input gc-note-in" rows="1" placeholder="${esc(t("gc.notePh"))}">${esc(it.text)}</textarea></div>
        <button type="button" class="gc-x" data-act="del" aria-label="${esc(t("gc.delete"))}">${icon("x")}</button></div>`;
    }
    if (it.type === "table") {
      return `<div class="gc-row gc-table-row" data-id="${it.id}" role="listitem">
        <div class="gc-side"><button type="button" class="gc-dot" data-act="vis" aria-label="${esc(t("gc.toggle"))}" style="--c: var(${PALETTE[(it.color ?? 0) % PALETTE.length]})">${icon("table")}</button><span class="gc-num">${i + 1}</span></div>
        <div class="gc-main"><div class="gc-tbl"></div><div class="gc-extra"></div></div>
        <div class="gc-acts"><button type="button" class="gc-x" data-act="menu" aria-label="${esc(t("gc.options"))}">${icon("ellipsis-vertical")}</button><button type="button" class="gc-x" data-act="del" aria-label="${esc(t("gc.delete"))}">${icon("x")}</button></div></div>`;
    }
    return `<div class="gc-row" data-id="${it.id}" role="listitem">
      <div class="gc-side"><button type="button" class="gc-dot" data-act="vis" aria-label="${esc(t("gc.toggle"))}" style="--c: var(${PALETTE[(it.color ?? 0) % PALETTE.length]})"></button><span class="gc-num">${i + 1}</span></div>
      <div class="gc-main">
        <div class="gc-math" tabindex="-1"></div>
        <div class="gc-edit"><input class="gc-input" autocomplete="off" autocapitalize="off" spellcheck="false" enterkeyhint="next" placeholder="${esc(i === 0 ? t("gc.placeholder") : "")}" value="${esc(it.text)}">
        <div class="gc-preview" aria-hidden="true"></div></div>
        <div class="gc-quick" role="group" aria-label="${esc(t("gc.tools"))}"></div>
        <div class="gc-extra"></div>
      </div>
      <div class="gc-acts"><button type="button" class="gc-x" data-act="menu" aria-label="${esc(t("gc.options"))}">${icon("ellipsis-vertical")}</button><button type="button" class="gc-x" data-act="del" aria-label="${esc(t("gc.delete"))}">${icon("x")}</button></div>
    </div>`;
  }

  function renderList() {
    if (!state.items.length) state.items.push({ id: newId(), type: "expr", text: "", color: nextColor() });
    list.innerHTML = state.items.map(rowHtml).join("");
    for (const it of state.items) if (it.type === "table") renderTable(it);
  }


  function nextColor() {
    const used = state.items.map((x) => x.color);
    for (let c = 0; c < PALETTE.length; c++) if (!used.includes(c)) return c;
    return state.items.length % PALETTE.length;
  }

  function errorText(e, text = "") {
    const names = (e.info?.names || []).join(", ");
    // »y = x^2 +«: povemo, kaj manjka (predlog 5)
    const op = e.code === "end" && !e.info?.want ? trailingOp(text) : null;
    if (op) return t("gc.errTrail", { op });
    switch (e.code) {
      case "missing":
        return t("gc.errMissing", { names });
      case "twice":
        return t("gc.errTwice", { name: e.info.name });
      case "cycle":
        return t("gc.errCycle", { name: e.info.name });
      case "needEq":
        return t("gc.errNeedEq");
      case "onlyY":
        return t("gc.errOnlyY");
      case "char":
        return t("gc.errChar", { ch: e.info.ch });
      case "unknownFn":
        return t("gc.errChar", { ch: e.info.f });
      case "polInside":
        return t("sc.errPolInside");
      case "arity":
        return t("gc.errArity", { ex: arityExample(e.info, comma() ? ";" : ",") });
      case "seqStart":
        return t("gc.errSeqStart", { name: e.info.name });
      case "vecMix":
      case "vecOp":
        return t("sc.errVec");
      case "end":
      case "unexpected":
      case "needArg":
      case "emptyArgs":
      case "intD":
      case "sum":
        return t("gc.errSyntax");
      default:
        return t("gc.errOther");
    }
  }

  // Vnos kot v znanstvenem kalkulatorju (j, 27. 11.): med urejanjem je vrstica lep zapis (KaTeX) s kazalcem, surovo
  // besedilo je nevidno polje čez njo. Zapis brez kazalca se izračuna enkrat na besedilo, premik kazalca ga le vstavi.
  const edits = new WeakMap(); // polje → { key, base }
  const entryOf = (input) => {
    const text = input.value;
    // zapis vrstice je odvisen tudi od vejice, različice zapisa in imen funkcij v drugih vrsticah
    const key = [text, comma(), state.zapis, state.vejica, ...(state.items || []).map((it) => (it.type === "expr" ? it.text : ""))].join("\0");
    let e = edits.get(input);
    if (!e || e.key !== key) {
      let base = null;
      try {
        base = entryBase(text, {}, (x) => rowTex(x, state, { comma: comma() }));
      } catch {}
      edits.set(input, (e = { key, base }));
    }
    return e;
  };
  function showEdit(input) {
    const prev = input?.parentElement?.querySelector(".gc-preview");
    if (!prev) return;
    let s = null;
    if (document.activeElement === input && input.value.trim()) {
      try {
        s = caretTex(entryOf(input).base, input.selectionStart ?? input.value.length);
      } catch {}
    }
    // isti zapis → nič ne izrisujemo znova (drsnik med predvajanjem kliče refresh vsako sličico; kazalec naj utripa)
    const h = s || "";
    if (prev._tex === h) return;
    prev._tex = h;
    prev.innerHTML = h ? izrisi(h, { zaupaj: TRUST }) : "";
    const c = prev.querySelector(".sc-caret");
    if (c && prev.scrollWidth > prev.clientWidth + 1) {
      const pr = prev.getBoundingClientRect();
      const cr = c.getBoundingClientRect();
      if (cr.left < pr.left + 8) prev.scrollLeft -= pr.left + 8 - cr.left;
      else if (cr.right > pr.right - 8) prev.scrollLeft += cr.right - pr.right + 8;
    }
  }
  /** Dotik na lep zapis → položaj kazalca v besedilu (merilne točke stopsTex, kot sci.js). */
  function caretFromPoint(input, x, y) {
    const prev = input.parentElement.querySelector(".gc-preview");
    const base = entryOf(input).base;
    if (!prev || !base?.ok) return null;
    const shown = prev.innerHTML;
    let best = null;
    try {
      // izris z merilnimi točkami je lahko nekoliko širši: dotik prevedemo na iste znake (kot sci.js, AUDIT-048)
      const from = glyphBoxes(prev);
      prev.innerHTML = izrisi(stopsTex(base), { zaupaj: TRUST });
      x = mapX(x, from, glyphBoxes(prev));
      for (const el of prev.querySelectorAll("[data-evk-p]")) {
        const b = (el.querySelector(".katex-rule, .rule") || el).getBoundingClientRect();
        const dy = y < b.top ? b.top - y : y > b.bottom ? y - b.bottom : 0;
        const d = Math.abs(x - b.left) + 2 * dy + 0.25 * Math.abs(y - (b.top + b.bottom) / 2);
        if (!best || d < best.d) best = { d, p: Number(el.dataset.evkP) };
      }
    } catch {}
    prev.innerHTML = shown;
    return best && Number.isFinite(best.p) ? best.p : null;
  }
  document.addEventListener("selectionchange", () => {
    const a = document.activeElement;
    if (a?.classList?.contains("gc-input") && !a.classList.contains("gc-note-in") && list.contains(a)) showEdit(a);
  });
  // hitri gumb ne vzame fokusa polju (Safari, Firefox na macOS): vrstica ostane v urejanju, klik pride do gumba
  list.addEventListener("mousedown", (ev) => ev.target.closest?.(".gc-q, .gc-qx") && ev.preventDefault());
  let tapAt = null;
  list.addEventListener("pointerdown", (ev) => {
    if (ev.target.classList?.contains("gc-input")) tapAt = { x: ev.clientX, y: ev.clientY, t: ev.timeStamp };
  });
  list.addEventListener("click", (ev) => {
    const input = ev.target;
    if (!input.classList?.contains("gc-input") || input.classList.contains("gc-note-in") || !input.value) return;
    const near = tapAt && ev.timeStamp - tapAt.t < 1500 && Math.hypot(ev.clientX - tapAt.x, ev.clientY - tapAt.y) < 48;
    const p = ev.detail > 0 ? caretFromPoint(input, ...(near ? [tapAt.x, tapAt.y] : [ev.clientX, ev.clientY])) : null;
    tapAt = null;
    setTimeout(() => {
      if (p != null && (input.selectionStart === input.selectionEnd || ev.detail > 1)) input.setSelectionRange(p, p);
      showEdit(input);
    });
  });
  list.addEventListener("focusout", (ev) => ev.target.classList?.contains("gc-input") && setTimeout(() => showEdit(ev.target)));
  list.addEventListener("focusin", (ev) => ev.target.classList?.contains("gc-input") && showEdit(ev.target));

  function updateRow(o) {
    const row = list.querySelector(`.gc-row[data-id="${o.id}"]`);
    if (!row) return;
    const it = o.src;
    const plotted = ["y", "x", "polar", "param", "implicit", "ineq-y", "ineq-x", "region", "points", "table"].includes(o.kind) || (o.kind === "func" && o.plot);
    row.classList.toggle("error", o.kind === "error");
    row.classList.toggle("empty", it.type === "expr" && !String(it.text || "").trim());
    row.classList.toggle("plotted", !!plotted);
    row.classList.toggle("hidden-item", !!it.hidden);
    row.classList.toggle("selected", view.selected === o.id);
    row.dataset.kind = o.kind;
    const dot = row.querySelector(".gc-dot");
    if (dot) {
      dot.style.setProperty("--c", `var(${PALETTE[(it.color ?? 0) % PALETTE.length]})`);
      dot.setAttribute("aria-pressed", String(!it.hidden));
    }
    if (it.type === "table") return updateTableExtra(o, row);
    if (it.type === "note") return;
    const input = row.querySelector(".gc-input");
    if (document.activeElement !== input && input.value !== it.text) input.value = it.text;
    const math = row.querySelector(".gc-math");
    const t1 = o.tex ? tex(o.tex) : "";
    math.innerHTML = t1 || `<span class="muted">${esc(it.text)}</span>`;
    showEdit(input);
    const quick = row.querySelector(".gc-quick");
    const qh = quickHtml(o);
    if (quick && quick._html !== qh) quick.innerHTML = quick._html = qh;
    const extra = row.querySelector(".gc-extra");
    // drsnik med animacijo posodobimo na mestu: če bi ga vsako sličico zgradili znova,
    // gumb za ustavitev in drsnik ne bi nikoli dobila klika
    if (o.kind === "slider" && updateSliderInPlace(o, extra)) return void (extra._html = null);
    // Ostale vrstice med predvajanjem drsnika zgradimo znova le, ko se spremenijo: nova polja in gumbi (meji t, θ,
    // »Dodaj drsnike«) v vsaki sličici bi na iPadu in iPhonu pokvarili vse dotike (Safari klik pošlje le, če se ob
    // dotiku ne pojavi nov klikljiv element; docs/oblikovanje.md, scripts/gumbi-na-dotik.cjs).
    const html = extraHtml(o);
    if (extra._html === html) return;
    extra._html = html;
    extra.innerHTML = html;
    if (o.kind === "slider") bindSlider(o, extra);
    if (o.kind === "param" || o.kind === "polar") bindDomain(o, extra);
  }

  // Skupne vrednosti z znanstvenim kalkulatorjem (opts.shared: { vars, funcs } istega učenca). Graf jih ne bere
  // tiho: vrstica z neznanim imenom ponudi »Iz kalkulatorja: a = 5«, ki doda vrstico z enakim pomenom.
  const sciNum = (v) => {
    let s = String(Number(v.toPrecision(15)));
    if (/e/.test(s)) s = s.replace(/e([+-]?)(\d+)/, (m, sg, d) => `·10^(${sg === "-" ? "-" : ""}${d})`);
    return comma() ? s.replace(".", ",") : s;
  };
  const TRIG_FN = /(?<![A-Za-z])(?:sin|cos|tan|cot|sec|csc|tg|ctg|arcsin|arccos|arctan|arccot|asin|acos|atan|acot|arctg|arcctg)(?![a-z])/;
  function fromSci(names) {
    const sh = (names?.length && opts.shared?.()) || null;
    if (!sh || state.zapis !== 3) return [];
    const out = [];
    for (const n of names) {
      const v = sh.vars?.[n];
      const f = sh.funcs?.[n];
      if (typeof v === "number" && Number.isFinite(v)) out.push({ name: n, label: `${n} = ${fmt(v, 8)}`, text: `${n} = ${sciNum(v)}` });
      // funkcija iz kalkulatorja (zapis je isti); Ans in ° pomenita v grafu drugo, zato teh ne prenesemo
      // kotne funkcije pri različni enoti kota (kalkulator DEG, graf RAD) bi pomenile drugo: take funkcije ne ponudimo
      else if (f && typeof f.body === "string" && /^[A-Za-z]$/.test(f.param || "") && !/Ans|°|′|″/.test(f.body) && !(TRIG_FN.test(f.body) && (sh.angle || "deg") !== (state.settings.deg ? "deg" : "rad"))) out.push({ name: n, label: `${n}(${f.param})`, text: `${n}(${f.param}) = ${f.body}` });
    }
    return out;
  }

  // ničle in ekstremi funkcije v vidnem delu (po x), urejeno od leve proti desni
  function keyPoints(o) {
    const v = state.view;
    try {
      return specialPoints((x) => o.fn(x), v.xmin, v.xmax, 400).filter((p) => p.type !== "yint").sort((a, b) => a.x - b.x);
    } catch {
      return [];
    }
  }
  // izbere krivuljo (pike ničel in ekstremov so na grafu le pri izbrani krivulji)
  function selectRow(id) {
    if (view.selected !== id) view.select(id);
    list.querySelectorAll(".gc-row").forEach((r) => r.classList.toggle("selected", r.dataset.id === id));
  }

  // Hitri gumbi pod funkcijo (predlog 2, j 27. 11.): vidni, ko je vrstica izbrana ali v urejanju; isto kot v meniju ⋮.
  // Svoj okvir zunaj .gc-extra: med predvajanjem drsnika se ne zgradijo znova, da dotik na iPadu ostane (glej updateRow).
  function quickHtml(o) {
    if (!((o.kind === "y" || o.plot === "y") && typeof o.fn === "function")) return "";
    const tl = o.src.tools || {};
    const off = quickHidden();
    // vsak gumb ima križec za odstranitev (na tej napravi); »Ponastavi« vrne vse naenkrat (j 27. 11.)
    const q = (k, label, on) =>
      off.includes(k)
        ? ""
        : `<span class="gc-qw"><button type="button" class="gc-q" data-act="quick" data-q="${k}"${on == null ? "" : ` aria-pressed="${!!on}"`}>${esc(label)}</button><button type="button" class="gc-qx" data-act="quickhide" data-q="${k}" aria-label="${esc(t("gc.q.hide", { name: label }))}">${icon("x")}</button></span>`;
    const reset = off.length ? `<button type="button" class="gc-q gc-qreset" data-act="quickreset">${icon("rotate-ccw")}<span>${esc(t("gc.q.reset"))}</span></button>` : "";
    return `${q("roots", t("gc.q.roots"), !!tl.roots)}${q("ext", t("gc.q.ext"), !!tl.ext)}${q("deriv", t("gc.deriv"), !!tl.deriv)}${q("tangent", t("gc.tangent"), tl.tangent != null)}${q("table", t("gc.valueTable"))}${reset}`;
  }
  const QUICK_KEY = "evklid.grafHitriSkriti";
  function quickHidden() {
    try {
      const a = JSON.parse(localStorage.getItem(QUICK_KEY) || "[]");
      return Array.isArray(a) ? a.filter((x) => typeof x === "string") : [];
    } catch {
      return [];
    }
  }
  function setQuickHidden(a) {
    try {
      if (a.length) localStorage.setItem(QUICK_KEY, JSON.stringify(a));
      else localStorage.removeItem(QUICK_KEY);
    } catch {}
    for (const o of model.items) updateRow(o);
  }

  // Popravek za pogost zatipek (predlog 5): samo če se popravljena vrstica res prebere. Izid je odvisen tudi od drugih
  // vrstic (definicije, drsniki), zato je ključ predpomnilnika celoten seznam besedil; en izračun na stanje.
  const fixes = new Map();
  function fixOf(o) {
    const it = o?.src;
    if (!it) return null;
    const key = `${comma()}\u0000${it.id}\u0000${state.items.map((x) => x.text ?? "").join("\u0001")}`;
    if (fixes.has(key)) return fixes.get(key);
    let r = null;
    try {
      // lastne funkcije: samo definicije v drugih vrsticah (sni(x) = …), ne vrstica z napako
      const own = new Set(state.items.filter((x) => x !== it).map((x) => /^\s*([A-Za-z]\w*)\s*\([^()]*\)\s*=/.exec(String(x.text ?? ""))?.[1]).filter(Boolean));
      const before = o.error?.code === "missing" ? (o.missing || []).length : Infinity;
      let missing = null;
      for (const c of fixesFor(it.text, o.error, own)) {
        const m = buildModel({ ...state, items: state.items.map((x) => (x === it ? { ...x, text: c.text } : x)) }, { comma: comma() });
        const n = m.items.find((x) => x.id === o.id);
        if (!n) continue;
        if (n.kind !== "error") {
          r = c;
          break;
        }
        // manjka le vrednost (a v »a·sin(x«): predlog velja, če ni boljšega, drsnik se doda posebej
        if (!missing && n.error?.code === "missing" && (n.missing || []).length < before) missing = c;
      }
      r ||= missing;
    } catch {}
    if (fixes.size > 100) fixes.clear();
    fixes.set(key, r);
    return r;
  }

  function extraHtml(o) {
    const it = o.src;
    if (o.kind === "error") {
      const fix = fixOf(o);
      const fixBtn = fix ? `<button type="button" class="gc-chip" data-act="fix">${icon("wrench")}${esc(t("gc.fix", { text: fix.text }))}</button>` : "";
      // imena, ki jih pozna znanstveni kalkulator (a = 5, f(x) = …): ponudimo njihove vrednosti (skupne vrednosti)
      const known = fromSci(o.missing);
      const rest = (o.missing || []).filter((n) => !known.some((k) => k.name === n));
      const sci = known.length ? `<button type="button" class="gc-chip" data-act="fromsci">${icon("calculator")}${esc(t("gc.fromCalc", { names: known.map((k) => k.label).join(", ") }))}</button>` : "";
      const add = rest.length ? `<button type="button" class="gc-chip" data-act="sliders">${icon("sliders-horizontal")}${esc(t("gc.addSliders", { names: rest.join(", ") }))}</button>` : "";
      return `<div class="gc-err">${icon("info")}<span>${esc(fix ? t(fix.key, fix.params) : errorText(o.error, it.text))}</span></div>${fixBtn}${sci}${add}`;
    }
    if (o.kind === "value" || o.kind === "define" || o.kind === "list") {
      if (o.kind === "list" && Array.isArray(o.value) && o.value.length > 30) return `<div class="gc-val">= ${esc(fmt(o.value))}</div>`;
      return `<div class="gc-val">= ${esc(fmt(o.value, 10))}</div>${hintHtml(o)}`;
    }
    if (o.kind === "slider") {
      const sl = { ...sliderRange(o.value), ...(it.slider || {}) };
      const val = Math.min(sl.max, Math.max(sl.min, o.value));
      return `<div class="gc-slider">
        <button type="button" class="gc-play" data-act="play" data-on="${!!it.slider?.play}" aria-label="${esc(it.slider?.play ? t("gc.pause") : t("gc.play"))}">${icon(it.slider?.play ? "pause" : "play")}</button>
        <input class="gc-lim" data-lim="min" value="${esc(fmt(sl.min))}" inputmode="decimal" aria-label="${esc(t("gc.min"))}">
        <input type="range" class="gc-range" min="${sl.min}" max="${sl.max}" step="${sl.step || "any"}" value="${val}" aria-label="${esc(o.name)}">
        <input class="gc-lim" data-lim="max" value="${esc(fmt(sl.max))}" inputmode="decimal" aria-label="${esc(t("gc.max"))}">
      </div>`;
    }
    if (o.kind === "param" || o.kind === "polar") {
      const v = o.kind === "param" ? "t" : "θ";
      const [a, b] = it.domain || DEFAULT_DOMAIN[o.kind];
      return `<div class="gc-domain"><input class="gc-lim" data-dom="0" value="${esc(piFmt(a))}" aria-label="${esc(t("gc.min"))}"><span>${tex(`\\le ${v === "θ" ? "\\theta" : v} \\le`)}</span><input class="gc-lim" data-dom="1" value="${esc(piFmt(b))}" aria-label="${esc(t("gc.max"))}"></div>`;
    }
    if (o.plot === "seq") {
      // prvih šest členov; vsak v svojem okvirčku, da se na ozkem zaslonu prelomijo
      const terms = o.seq.range(o.seq.n0, o.seq.n0 + 5).map(([k, v]) => `<span>${tex(`${o.fname}(${k}) = ${Number.isFinite(v) ? fmt(v, 6).replace("−", "-").replace(",", "{,}") : "\\text{—}"}`)}</span>`);
      return `<div class="gc-val gc-seq">${terms.join("")}<span>${tex("\\ldots")}</span></div>`;
    }
    const parts = [];
    const fnRow = (o.kind === "y" || o.plot === "y") && typeof o.fn === "function";
    if (fnRow) {
      // ničle in ekstremi v vidnem delu (hitri gumbi so v svojem okvirju .gc-quick, quickHtml)
      const tl = it.tools || {};
      if (tl.roots || tl.ext) {
        const pts = keyPoints(o);
        const sep = comma() ? "; " : ", ";
        const line = (label, xs) => `<div class="gc-val gc-keyp"><span class="gc-keyp-h">${esc(label)}:</span><span>${xs.length ? xs.slice(0, 6).map(esc).join(sep) + (xs.length > 6 ? sep + "…" : "") : esc(t("gc.q.none"))}</span></div>`;
        if (tl.roots) parts.push(line(t("gc.q.roots"), pts.filter((p) => p.type === "root").map((p) => `x = ${fmt(p.x, 4)}`)));
        if (tl.ext) parts.push(line(t("gc.q.ext"), pts.filter((p) => p.type === "max" || p.type === "min").map((p) => `${t(`gc.poi.${p.type}`)} (${fmt(p.x, 4)}${sep}${fmt(p.y, 4)})`)));
      }
    }
    if ((o.kind === "y" || o.plot === "y") && o.deriv && it.tools?.deriv && o.deriv.tex) {
      const name = o.kind === "func" ? `${o.fname}'\\left(${o.varName}\\right)` : "y'";
      parts.push(`<div class="gc-val gc-deriv">${tex(`${name} = ${o.deriv.tex}`)}</div>`);
    }
    if ((o.kind === "y" || o.plot === "y") && it.tools?.tangent != null && o.deriv) {
      const x0 = it.tools.tangent;
      const y0 = toNum(o.fn(x0));
      const k = toNum((o.deriv.at ?? o.deriv.fn)(x0)); // at: NaN, kjer odvoda ni (|x| pri 0, AUDIT-323)
      const n = y0 - k * x0;
      if (Number.isFinite(y0) && (Number.isFinite(k) || o.deriv.at)) {
        const num = (v) => fmt(Number(v.toPrecision(4))).replace("−", "-").replace(",", "{,}");
        const nTxt = Math.abs(n) < 1e-12 ? "" : n < 0 ? ` - ${num(-n)}` : ` + ${num(n)}`;
        parts.push(`<div class="gc-val">${icon("trending-up")}<span>${t("gc.tangent")}: ${Number.isFinite(k) ? tex(`y = ${num(k)}x${nTxt}`) : esc(t("sc.errNoDeriv"))}</span></div>`);
      }
    }
    // ploščina: »Uporabi v računu« vpiše ∫(f; a; b) v znanstveni kalkulator (le funkcija samo od x, brez drsnikov)
    if (opts.useInCalc && (o.kind === "y" || o.plot === "y") && Array.isArray(it.tools?.area) && areaText(o, it)) {
      parts.push(`<div class="gc-val gc-use-area"><span>${tex(`\\int_{${fmt(it.tools.area[0], 4).replace(",", "{,}")}}^{${fmt(it.tools.area[1], 4).replace(",", "{,}")}}`)}</span><button type="button" class="sc-act gc-use-btn" data-act="use-area">${icon("calculator")}<span>${esc(t("gc.useInCalc"))}</span></button></div>`);
    }
    parts.push(hintHtml(o));
    return parts.join("");
  }

  // Namig pod vrstico (pomen ostane): »(2,3)« je morda točka, »2e3x« je 2·e·3·x
  function hintHtml(o) {
    const h = o.hint;
    const nb = (x) => String(x).replace(/ /g, "\u00a0");
    let msg = "";
    if (h?.code === "pointSep") msg = t("gc.hintPoint", { ex: nb(h.ex) });
    else if (h?.code === "eulerE") msg = t("gc.hintEuler", { src: nb(h.src), euler: nb(h.euler), fix: nb(h.fix) });
    return msg ? `<div class="gc-hint">${icon("info")}<span>${esc(msg)}</span></div>` : "";
  }

  // 6,283 → 2π (meje parametrov so pogosto večkratniki π)
  function piFmt(v) {
    if (v === 0) return "0";
    for (const d of [1, 2, 3, 4, 6]) {
      const k = (v / Math.PI) * d;
      if (Math.abs(k - Math.round(k)) < 1e-9 && Math.abs(k) < 1000) {
        const n = Math.round(k);
        const num = n === 1 ? "π" : n === -1 ? "−π" : `${String(n).replace("-", "−")}π`;
        return d === 1 ? num : `${num}/${d}`;
      }
    }
    return fmt(v, 4);
  }

  function updateSliderInPlace(o, extra) {
    const box = extra.querySelector(".gc-slider");
    if (!box) return false;
    const it = o.src;
    const sl = { ...sliderRange(o.value), ...(it.slider || {}) };
    const play = !!it.slider?.play;
    const btn = box.querySelector(".gc-play");
    if (btn.dataset.on !== String(play)) {
      btn.dataset.on = String(play);
      btn.setAttribute("aria-label", t(play ? "gc.pause" : "gc.play"));
      btn.innerHTML = icon(play ? "pause" : "play");
    }
    const range = box.querySelector(".gc-range");
    range.min = sl.min;
    range.max = sl.max;
    range.step = sl.step || "any";
    if (document.activeElement !== range || play) range.value = Math.min(sl.max, Math.max(sl.min, o.value));
    box.querySelectorAll("[data-lim]").forEach((inp) => {
      if (document.activeElement !== inp) inp.value = fmt(sl[inp.dataset.lim]);
    });
    return true;
  }

  function bindSlider(o, extra) {
    const range = extra.querySelector(".gc-range");
    range.addEventListener("input", () => {
      // premik z roko ustavi samodejno predvajanje (nazaj na ročno)
      const it = item(o.id);
      if (it?.slider?.play) it.slider.play = false;
      setSlider(o.id, Number(range.value), false);
    });
    range.addEventListener("change", () => commit());
    extra.querySelectorAll("[data-lim]").forEach((inp) =>
      inp.addEventListener("change", () => {
        const it = item(o.id);
        const v = Number(inp.value.replace(",", ".").replace("−", "-"));
        if (!Number.isFinite(v)) return refresh();
        it.slider = { ...sliderRange(modelItem(o.id)?.value ?? o.value), ...(it.slider || {}), [inp.dataset.lim]: v };
        if (it.slider.min >= it.slider.max) it.slider[inp.dataset.lim === "min" ? "max" : "min"] = v + (inp.dataset.lim === "min" ? 1 : -1);
        it.slider.step = niceStepFor(it.slider.max - it.slider.min);
        commit();
        refresh();
      }),
    );
  }
  const niceStepFor = (span) => {
    const raw = span / 200;
    const p = 10 ** Math.floor(Math.log10(raw));
    return [1, 2, 5, 10].map((m) => m * p).find((s) => s >= raw);
  };

  function bindDomain(o, extra) {
    extra.querySelectorAll("[data-dom]").forEach((inp) =>
      inp.addEventListener("change", () => {
        const it = item(o.id);
        let v;
        try {
          const ast = parse(inp.value);
          v = toNum(compileConst(ast));
        } catch {
          v = NaN;
        }
        // vrstica se zgradi znova (napačen vnos izgine, 2*pi se izpiše kot 2π), čeprav se njen HTML ni spremenil
        extra._html = null;
        if (!Number.isFinite(v)) return refresh();
        const d = [...(it.domain || DEFAULT_DOMAIN[o.kind])];
        d[Number(inp.dataset.dom)] = v;
        it.domain = d;
        commit();
        refresh();
      }),
    );
  }
  // meja parametra: število ali izraz brez spremenljivk (2π, pi/2 …)
  function compileConst(ast) {
    return compile(ast, { deg: state.settings.deg })({});
  }

  function setSlider(id, value, record = true) {
    const it = item(id);
    if (!it) return;
    const name = /^\s*([^=]+?)\s*=/.exec(it.text)?.[1] || "a";
    const step = it.slider?.step || sliderRange(value).step;
    it.text = `${name} = ${stepText(value, step)}`;
    if (record) commit(false);
    refresh();
  }

  // ---------- tabele ----------

  function renderTable(it) {
    const row = list.querySelector(`.gc-row[data-id="${it.id}"]`);
    const box = row?.querySelector(".gc-tbl");
    if (!box) return;
    const cols = it.cols;
    const n = Math.max(...cols.map((c) => c.values.length), 0) + 1; // prazna vrstica za nov vnos
    const ref = !!it.ref;
    const o = modelItem(it.id);
    const yVals = ref && o?.cols?.[1]?.values;
    let html = `<table class="gc-table"><thead><tr>${cols
      .map((c, j) => `<th><input class="gc-cell gc-head" data-col="${j}" value="${esc(c.name)}" aria-label="${esc(t("gc.colName"))}" ${ref && j ? "readonly" : ""}></th>`)
      .join("")}</tr></thead><tbody>`;
    for (let i = 0; i < n; i++) {
      html += "<tr>";
      cols.forEach((c, j) => {
        const v = ref && j ? (yVals && Number.isFinite(yVals[i]) ? fmt(yVals[i], 6) : "") : c.values[i] ?? "";
        html += `<td><input class="gc-cell" data-col="${j}" data-row="${i}" value="${esc(String(v).replace(".", comma() ? "," : "."))}" aria-label="${esc(t("gc.cell", { col: c.name, row: i + 1 }))}" inputmode="decimal" ${ref && j ? "readonly tabindex='-1'" : ""}></td>`;
      });
      html += "</tr>";
    }
    html += "</tbody></table>";
    box.innerHTML = html;
  }

  function updateTableExtra(o, row) {
    const it = o.src;
    const extra = row.querySelector(".gc-extra");
    if (it.ref) {
      // vrednosti funkcije se spremenijo z drsniki
      row.querySelectorAll("td input[readonly]").forEach((inp) => {
        const v = o.cols?.[1]?.values[Number(inp.dataset.row)];
        inp.value = Number.isFinite(v) ? fmt(v, 6) : "";
      });
      // začetek in korak stolpca x (predlog 9, j 27. 11.): tabela se napolni sama, dotik vrstice pokaže točko na grafu
      const xs = it.cols[0].values.filter((v) => v !== "" && Number.isFinite(Number(v))).map(Number);
      const start = Number.isFinite(it.tstart) ? it.tstart : xs.length ? xs[0] : 0;
      const step = Number.isFinite(it.tstep) ? it.tstep : xs.length > 1 ? xs[1] - xs[0] : 1;
      const num = (v) => fmt(v, 6);
      const html = `<div class="gc-reg gc-tstep">
        <label class="gc-reg-pick"><span>${esc(t("gc.tStart"))}</span><input class="gc-tnum" data-act="tstart" inputmode="decimal" value="${esc(num(start))}"></label>
        <label class="gc-reg-pick"><span>${esc(t("gc.tStep"))}</span><input class="gc-tnum" data-act="tstep" inputmode="decimal" value="${esc(num(step))}"></label>
      </div>`;
      if (extra._html === html) return;
      extra._html = html;
      // polje je v urejanju: ne zamenjamo ga (izguba fokusa sproži change znova), le drugo polje dobi vrednost
      if (extra.querySelector(".gc-tnum") && extra.contains(document.activeElement)) {
        const vals = { tstart: num(start), tstep: num(step) };
        extra.querySelectorAll(".gc-tnum").forEach((inp) => inp !== document.activeElement && (inp.value = vals[inp.dataset.act]));
        return;
      }
      extra.innerHTML = html;
      return;
    }
    const opts2 = [["", t("gc.regNone")], ...MODELS.map((m) => [m, t(`gc.reg.${m}`)])];
    // Izbira regresije in kljukica se zgradita znova le, ko se spremenita (glej updateRow: dotik na iPadu med drsnikom).
    const html = `<div class="gc-reg">
      <label class="gc-reg-pick"><span>${esc(t("gc.reg"))}</span><select data-act="reg">${opts2.map(([v, l]) => `<option value="${v}" ${(it.reg || "") === v ? "selected" : ""}>${esc(l)}</option>`).join("")}</select></label>
      <label class="gc-check"><input type="checkbox" data-act="lines" ${it.lines ? "checked" : ""}> ${esc(t("gc.lines"))}</label>
    </div>${o.fit ? `<div class="gc-val gc-fit">${tex(o.fit.tex)}<span class="gc-r2">${tex(`R^2 = ${fmt(o.fit.r2, 4).replace(",", "{,}")}`)}</span></div>` : ""}`;
    if (extra._html === html) return;
    extra._html = html;
    extra.innerHTML = html;
  }

  // ---------- dogodki seznama ----------

  list.addEventListener("input", (e) => {
    const row = e.target.closest(".gc-row");
    if (!row) return;
    const it = item(row.dataset.id);
    if (e.target.classList.contains("gc-cell")) {
      const j = Number(e.target.dataset.col);
      if (e.target.classList.contains("gc-head")) it.cols[j].name = e.target.value.trim();
      else {
        const i = Number(e.target.dataset.row);
        const raw = e.target.value.trim().replace(",", ".").replace("−", "-");
        while (it.cols[j].values.length <= i) it.cols[j].values.push("");
        it.cols[j].values[i] = raw === "" ? "" : Number(raw);
        // ročno vpisan x: začetek in korak se spet preberesta iz stolpca
        if (it.ref && j === 0 && (it.tstart != null || it.tstep != null)) {
          delete it.tstart;
          delete it.tstep;
        }
        // počistimo prazne vrstice na koncu
        for (const c of it.cols) while (c.values.length && (c.values.at(-1) === "" || c.values.at(-1) == null) && it.cols.every((cc) => cc.values.length < c.values.length || cc.values.at(-1) === "" || cc.values.at(-1) == null)) c.values.pop();
        const rows = list.querySelectorAll(`.gc-row[data-id="${it.id}"] tbody tr`).length;
        if (i === rows - 1 && raw !== "") {
          // dodamo novo prazno vrstico
          const tb = list.querySelector(`.gc-row[data-id="${it.id}"] tbody`);
          const tr = document.createElement("tr");
          tr.innerHTML = it.cols.map((c, jj) => `<td><input class="gc-cell" data-col="${jj}" data-row="${rows}" value="" aria-label="${esc(t("gc.cell", { col: c.name, row: rows + 1 }))}" inputmode="decimal" ${it.ref && jj ? "readonly tabindex='-1'" : ""}></td>`).join("");
          tb.append(tr);
        }
      }
      commit(false);
      refresh();
      return;
    }
    if (e.target.classList.contains("gc-input")) {
      it.text = e.target.value;
      delete it.auto; // spremenjen izraz je učenčev in ostane
      if (it.type === "note") autoGrow(e.target);
      commit(false);
      refresh();
      // nova vrstica dobi izbiro, ko je narisana (kot ob fokusu), da hitri gumbi ostanejo vidni tudi po izgubi fokusa
      if (it.type === "expr" && row.classList.contains("plotted") && view.selected !== it.id) {
        view.select(it.id);
        list.querySelectorAll(".gc-row").forEach((r) => r.classList.toggle("selected", r === row));
      }
      if (it.type === "expr") {
        clearTimeout(fitTimer);
        fitTimer = setTimeout(() => autoFit(it.id), 900);
      }
    }
  });

  // Nova krivulja zunaj pogleda (predlog 3, j 27. 11.): ko se tipkanje ustavi, pogled premaknemo nanjo in ponudimo
  // »Nazaj«. Za isto besedilo le enkrat, da ne nagajamo učencu, ki je pogled premaknil sam.
  function curveVisible(o, v) {
    for (let i = 0; i <= 240; i++) {
      const y = toNum(o.fn(v.xmin + ((v.xmax - v.xmin) * i) / 240));
      if (Number.isFinite(y) && y >= v.ymin && y <= v.ymax) return true;
    }
    return false;
  }
  function autoFit(id) {
    const it = item(id);
    const o = modelItem(id);
    if (!it || !o || it.hidden || !(o.kind === "y" || o.plot === "y") || typeof o.fn !== "function") return;
    if (fitDone.get(id) === it.text) return;
    try {
      if (curveVisible(o, state.view)) return;
      const raw = fitModelView({ items: [o] }, { W: view.W, H: view.H });
      const fit = raw && view.squared(raw, "y"); // enaki osi ostanejo, če so vklopljene
      if (!fit || !curveVisible(o, fit)) return;
      fitDone.set(id, it.text);
      fitPrev = { ...state.view };
      view.animateTo(fit);
      fitNote.hidden = false;
      clearTimeout(fitHide);
      fitHide = setTimeout(() => (fitNote.hidden = true), 8000);
    } catch {}
  }
  fitNote.addEventListener("click", (e) => {
    if (!e.target.closest('[data-act="fitback"]')) return;
    if (fitPrev) view.animateTo(fitPrev);
    fitPrev = null;
    fitNote.hidden = true;
  });
  list.addEventListener("change", (e) => {
    const row = e.target.closest(".gc-row");
    if (!row) return;
    const it = item(row.dataset.id);
    if (e.target.dataset.act === "reg") {
      it.reg = e.target.value;
      commit();
      refresh();
    }
    if (e.target.dataset.act === "lines") {
      it.lines = e.target.checked;
      commit();
      refresh();
    }
    if ((e.target.dataset.act === "tstart" || e.target.dataset.act === "tstep") && it.ref) {
      const v = Number(e.target.value.trim().replace(",", ".").replace(/[−–]/g, "-"));
      const key = e.target.dataset.act === "tstart" ? "tstart" : "tstep";
      const xs0 = it.cols[0].values.filter((x) => x !== "" && Number.isFinite(Number(x))).map(Number);
      // napačen vnos (ali korak ≤ 0; pri zaporedju le cela števila): polje se vrne na prejšnjo vrednost
      const seq = modelItem(it.ref)?.plot === "seq";
      if (!Number.isFinite(v) || (key === "tstep" && v <= 0) || (seq && !Number.isInteger(v))) {
        const old = key === "tstart" ? (Number.isFinite(it.tstart) ? it.tstart : xs0.length ? xs0[0] : 0) : Number.isFinite(it.tstep) ? it.tstep : xs0.length > 1 ? xs0[1] - xs0[0] : 1;
        e.target.value = fmt(old, 6);
        return;
      }
      const xs = it.cols[0].values.filter((x) => x !== "" && Number.isFinite(Number(x))).map(Number);
      const start = key === "tstart" ? v : Number.isFinite(it.tstart) ? it.tstart : xs.length ? xs[0] : 0;
      const step = key === "tstep" ? v : Number.isFinite(it.tstep) ? it.tstep : xs.length > 1 ? xs[1] - xs[0] : 1;
      const n = Math.min(50, Math.max(5, xs.length));
      const values = Array.from({ length: n }, (_, k) => Number((start + k * step).toPrecision(12)));
      // brez spremembe (change ob izgubi fokusa) tabele ne gradimo znova: dotik celice bi izgubil fokus
      if (values.join() === it.cols[0].values.join()) return;
      it.tstart = start;
      it.tstep = step;
      it.cols[0].values = values;
      commit();
      renderTable(it);
      refresh();
    }
  });

  // dotik vrstice tabele: točka (x, y) na grafu, po potrebi premaknemo pogled nanjo (predlog 9)
  function showTablePoint(it, i, j = 1) {
    // vrednosti iz modela (prazna celica je NaN, ne 0); stolpec y je celica, ki je v fokusu (pri x prvi stolpec y)
    const o = modelItem(it.id);
    const x = o?.cols?.[0]?.values[i];
    const y = o?.cols?.[Math.max(1, j)]?.values[i];
    if (!Number.isFinite(x) || !Number.isFinite(y)) return;
    const src = modelItem(it.ref || it.id);
    const v = state.view;
    const w = v.xmax - v.xmin;
    const h = v.ymax - v.ymin;
    if (x < v.xmin || x > v.xmax || y < v.ymin || y > v.ymax) {
      // zelo daleč glede na velikost pogleda (10^x pri x = 50): pogleda ne premikamo, mreža tam ni več natančna
      if (Math.abs(x) / w > 1e9 || Math.abs(y) / h > 1e9) return;
      view.view = { ...v, xmin: x - w / 2, xmax: x + w / 2, ymin: y - h / 2, ymax: y + h / 2 };
      scheduleSave();
    }
    view.trace = { x, y, color: src ? view.colorOf(src, view.C || view.colors()) : undefined, id: it.ref || it.id };
    view.draw();
  }
  const autoGrow = (ta) => {
    ta.style.height = "auto";
    ta.style.height = `${ta.scrollHeight}px`;
  };

  list.addEventListener("focusin", (e) => {
    const row = e.target.closest(".gc-row");
    if (!row) return;
    list.querySelectorAll(".gc-row.editing").forEach((r) => r !== row && r.classList.remove("editing"));
    if (e.target.classList.contains("gc-input") || e.target.classList.contains("gc-cell")) {
      row.classList.add("editing");
      focusId = row.dataset.id;
      lastField = e.target;
      const o = modelItem(row.dataset.id);
      if (o && view.selected !== o.id && row.classList.contains("plotted")) {
        view.select(o.id);
        list.querySelectorAll(".gc-row").forEach((r) => r.classList.toggle("selected", r === row));
      }
      // celica tabele (dotik ali Tab): točka te vrstice na grafu (predlog 9)
      const it = item(row.dataset.id);
      if (it?.type === "table" && e.target.classList.contains("gc-cell") && !e.target.classList.contains("gc-head")) showTablePoint(it, Number(e.target.dataset.row), Number(e.target.dataset.col));
    }
  });
  list.addEventListener("focusout", (e) => {
    const row = e.target.closest(".gc-row");
    setTimeout(() => {
      if (row && !row.contains(document.activeElement)) row.classList.remove("editing");
    }, 0);
  });
  list.addEventListener("click", (e) => {
    const row = e.target.closest(".gc-row");
    if (!row) return;
    const id = row.dataset.id;
    const it = item(id);
    const act = e.target.closest("[data-act]")?.dataset.act;
    if (act === "vis") {
      it.hidden = !it.hidden;
      commit();
      refresh();
      return;
    }
    if (act === "del") return removeItem(id);
    if (act === "quick") return quickTool(id, e.target.closest("[data-q]").dataset.q);
    if (act === "quickhide" || act === "quickreset") {
      const k = e.target.closest("[data-q]")?.dataset.q;
      const tl = it?.tools || {};
      // skrit gumb, ki je vklopljen, izklopi svoje orodje (ničle in ekstremi nimajo stikala v meniju ⋮)
      if (act === "quickhide" && k && (k === "tangent" ? tl.tangent != null : tl[k])) {
        it.tools = { ...tl, [k]: k === "tangent" ? null : false };
        commit();
        refresh();
      }
      const kbd = !!document.activeElement?.closest?.(".gc-quick");
      setQuickHidden(act === "quickreset" ? [] : [...new Set([...quickHidden(), k])]);
      if (kbd) row.querySelector(".gc-input")?.focus(); // tipkovnica: gumb je izginil, fokus ostane v vrstici
      return;
    }
    if (act === "use-area") {
      const txt = areaText(modelItem(id), it);
      if (txt) opts.useInCalc?.(txt);
      return;
    }
    if (act === "menu") return openRowMenu(id, e.target.closest("[data-act]"));
    if (act === "fix") {
      const fix = fixOf(modelItem(id));
      if (!fix) return;
      it.text = fix.text;
      // polje je lahko še v urejanju (updateRow ga takrat ne prepiše)
      const input = row.querySelector(".gc-input");
      if (input) input.value = fix.text;
      commit();
      refresh();
      return;
    }
    if (act === "sliders" || act === "fromsci") {
      const o = modelItem(id);
      const at = state.items.indexOf(it);
      const known = fromSci(o.missing);
      const add =
        act === "fromsci"
          ? known.map((k) => ({ id: newId(), type: "expr", text: k.text, color: nextColor() }))
          : (o.missing || []).filter((n) => !known.some((k) => k.name === n)).map((n) => ({ id: newId(), type: "expr", text: `${n} = 1`, color: 0 }));
      state.items.splice(at, 0, ...add);
      commit();
      renderList();
      refresh();
      return;
    }
    if (act === "play") {
      it.slider = { ...sliderRange(modelItem(id).value), ...(it.slider || {}), play: !it.slider?.play };
      commit();
      refresh();
      animate();
      return;
    }
    if (e.target.closest(".gc-math")) {
      const input = row.querySelector(".gc-input");
      row.classList.add("editing"); // polje je skrito, dokler vrstica ni v urejanju
      input.focus();
      const n = input.value.length;
      input.setSelectionRange(n, n);
    }
  });
  list.addEventListener("keydown", (e) => {
    const input = e.target;
    if (!input.classList?.contains("gc-input") || input.classList.contains("gc-note-in")) return;
    const row = input.closest(".gc-row");
    const idx = state.items.findIndex((x) => x.id === row.dataset.id);
    if (e.key === "Enter") {
      e.preventDefault();
      insertAfter(idx);
    } else if (e.key === "Backspace" && !input.value && state.items.length > 1) {
      e.preventDefault();
      removeItem(row.dataset.id, true);
    } else if (e.key === "ArrowDown" || e.key === "ArrowUp") {
      const rows = [...list.querySelectorAll(".gc-input")];
      const k = rows.indexOf(input) + (e.key === "ArrowDown" ? 1 : -1);
      if (rows[k]) {
        e.preventDefault();
        rows[k].focus();
      }
    }
  });

  function insertAfter(idx, fields = {}) {
    const it = { id: newId(), type: "expr", text: "", color: nextColor(), ...fields };
    state.items.splice(idx + 1, 0, it);
    commit();
    renderList();
    refresh();
    const input = list.querySelector(`.gc-row[data-id="${it.id}"] .gc-input`);
    input?.focus();
    return it;
  }

  function removeItem(id, focusPrev = false) {
    const idx = state.items.findIndex((x) => x.id === id);
    if (idx < 0) return;
    state.items.splice(idx, 1);
    if (view.selected === id) view.select(null);
    commit();
    renderList();
    refresh();
    if (focusPrev) {
      const inputs = list.querySelectorAll(".gc-input");
      const target = inputs[Math.max(0, idx - 1)];
      if (target) {
        target.focus();
        const n = target.value.length;
        target.setSelectionRange?.(n, n);
      }
    }
  }

  // ---------- vlečenje točk na grafu ----------

  function roundTo(v, unit) {
    const p = 10 ** Math.floor(Math.log10(unit));
    const step = [1, 2, 5, 10].map((m) => m * p).find((s) => s >= unit);
    return Number((Math.round(v / step) * step).toPrecision(12));
  }
  function drag(h, gx, gy) {
    const it = item(h.id);
    const o = modelItem(h.id);
    if (!it || !o) return;
    const unit = (state.view.xmax - state.view.xmin) / view.W; // enot na piksel
    const r = (v) => roundTo(v, unit * 4);
    if (h.kind === "tangent") {
      it.tools.tangent = r(gx);
    } else if (h.kind === "area") {
      it.tools.area[h.which] = r(gx);
    } else if (h.kind === "cell") {
      const xs = it.cols[0].values;
      const ys = it.cols[h.col].values;
      xs[h.row] = r(gx);
      ys[h.row] = r(gy);
      renderTable(it);
    } else if (h.kind === "point" && o.drag) {
      const { x, y } = o.drag;
      const setS = (name, v) => {
        const s = state.items.find((q) => q.type === "expr" && new RegExp(`^\\s*${name.replace(/[_]/g, "_")}\\s*=`).test(q.text));
        if (!s) return;
        const sl = { ...sliderRange(v), ...(s.slider || {}) };
        const step = sl.step || 0.1;
        const val = Math.min(sl.max, Math.max(sl.min, Math.round(v / step) * step));
        s.text = `${name} = ${stepText(val, step)}`;
      };
      if (x?.slider) setS(x.slider, gx);
      if (y?.slider) setS(y.slider, gy);
      if (x?.lit || y?.lit) {
        // o.text: besedilo za parse() (decimalna pika, ločilo »,«), zato točka (1,5; 2) ostane ena točka
        const m = /^\s*\((.*),(.*)\)\s*$/.exec(o.text || "");
        if (m) {
          const xs = x?.lit ? String(r(gx)) : m[1].trim();
          const ys = y?.lit ? String(r(gy)) : m[2].trim();
          it.text = `(${xs}, ${ys})`;
        }
      }
    }
    refresh();
  }

  // ---------- animacija drsnikov ----------

  let animating = false;
  function animate() {
    if (animating) return;
    animating = true;
    let last = performance.now();
    const step = (now) => {
      const playing = state.items.filter((x) => x.slider?.play);
      if (!playing.length || !root.isConnected || root.closest("[hidden]")) {
        animating = false;
        return;
      }
      const dt = Math.min(0.05, (now - last) / 1000);
      last = now;
      for (const it of playing) {
        const o = modelItem(it.id);
        if (!o || o.kind !== "slider") {
          it.slider.play = false;
          continue;
        }
        const sl = { ...sliderRange(o.value), ...it.slider };
        const span = sl.max - sl.min;
        const dir = it.slider.dir || 1;
        let v = o.value + dir * (span / 8) * (sl.speed || 1) * dt; // celoten razpon v 8 s
        if (v > sl.max) {
          v = sl.max;
          it.slider.dir = -1;
        } else if (v < sl.min) {
          v = sl.min;
          it.slider.dir = 1;
        }
        const name = /^\s*([^=]+?)\s*=/.exec(it.text)?.[1] || "a";
        // predvajanje: 100-krat drobneje od koraka (gladko tudi pri razponu ±10⁻⁷), nikoli zaokroženo na 0 (AUDIT-014)
        it.text = `${name} = ${stepText(v, (sl.step || span / 100) / 100)}`;
      }
      refresh();
      scheduleSave();
      requestAnimationFrame(step);
    };
    requestAnimationFrame(step);
  }

  // ---------- pojavna okna (meniji) ----------

  let popAnchor = null; // meni prevzame fokus tipkovnice in ga ob zaprtju vrne gumbu ⋮ (AUDIT-301)
  function openPop(html, anchor, onClick, cls = "") {
    const fi = pop.hidden ? 0 : Math.max(0, [...pop.querySelectorAll("button, input, select")].indexOf(document.activeElement)); pop.className = `gc-pop ${cls}`; // prerisan meni: fokus ostane na istem mestu
    pop.innerHTML = html;
    pop.hidden = false;
    popAnchor = anchor;
    const r = anchor.getBoundingClientRect();
    const rr = root.getBoundingClientRect();
    const pw = Math.min(330, rr.width - 16);
    pop.style.width = `${pw}px`;
    let left = r.left - rr.left;
    if (left + pw > rr.width - 8) left = rr.width - 8 - pw;
    pop.style.left = `${Math.max(8, left)}px`;
    const below = r.bottom - rr.top + 6;
    pop.style.top = `${below}px`;
    pop.style.bottom = "";
    // če ne gre pod, odpremo nad gumbom
    requestAnimationFrame(() => {
      const ph = pop.offsetHeight; if (!pop.hidden && !pop.contains(document.activeElement)) (pop.querySelectorAll("button, input, select")[fi] ?? pop.querySelector("button, input, select"))?.focus({ preventScroll: true });
      if (below + ph > rr.height - 8 && r.top - rr.top - 6 - ph > 8) pop.style.top = `${r.top - rr.top - 6 - ph}px`;
      else if (below + ph > rr.height - 8) pop.style.top = `${Math.max(8, rr.height - 8 - ph)}px`;
    });
    pop.onclick = onClick;
    pop.onchange = null;
    pop.oninput = null;
  }
  function closePop() {
    if (pop.contains(document.activeElement)) popAnchor?.focus({ preventScroll: true }); pop.hidden = true;
    pop.innerHTML = "";
    popAnchor = null;
  }
  document.addEventListener("pointerdown", (e) => {
    if (pop.hidden) return;
    if (pop.contains(e.target) || popAnchor?.contains(e.target)) return;
    closePop();
  });
  document.addEventListener("keydown", (e) => {
    if (e.key === "Escape" && !pop.hidden) closePop();
  });

  function addValueTable(it, o) {
    const idx = state.items.indexOf(it);
    const seq = o?.plot === "seq" ? o.seq : null;
    const cols = seq ? [{ name: o.varName, values: Array.from({ length: 10 }, (_, i) => seq.n0 + i) }, { name: o.fname, values: [] }] : [{ name: "x", values: [-2, -1, 0, 1, 2] }, { name: "y", values: [] }];
    state.items.splice(idx + 1, 0, { id: newId(), type: "table", ref: it.id, color: it.color, cols });
    commit();
    renderList();
    refresh();
  }
  // hitri gumb pod funkcijo: isto orodje kot v meniju ⋮ (ničle in ekstremi še označi na grafu)
  function quickTool(id, q) {
    const it = item(id);
    const o = modelItem(id);
    if (!it || !o) return;
    if (q === "table") return addValueTable(it, o);
    const tools = it.tools || {};
    const v = state.view;
    if (q === "roots" || q === "ext" || q === "deriv") it.tools = { ...tools, [q]: !tools[q] };
    else if (q === "tangent") it.tools = { ...tools, tangent: tools.tangent != null ? null : roundTo((v.xmin + v.xmax) / 2 + (v.xmax - v.xmin) / 8, (v.xmax - v.xmin) / 100) };
    else return;
    commit();
    refresh();
    // ničle so na osi tesno skupaj in napisi bi se prekrivali: na grafu so pike izbrane krivulje, seznam je pod vrstico;
    // napise ekstremov da hook »labelled«
    if (q === "roots" || q === "ext") {
      selectRow(id);
      view.draw();
    }
  }

  function openRowMenu(id, anchor) {
    const it = item(id);
    const o = modelItem(id);
    const fnLike = o && (o.kind === "y" || o.plot === "y");
    const tools = it.tools || {};
    const sw = PALETTE.map((p, i) => `<button type="button" class="gc-swatch ${it.color === i ? "on" : ""}" data-color="${i}" style="--c: var(${p})" aria-label="${esc(t("gc.color"))} ${i + 1}"></button>`).join("");
    const styles = ["solid", "dash", "dot"].map((s) => `<button type="button" class="gc-ls ${(it.style || "solid") === s ? "on" : ""}" data-style="${s}" aria-label="${s}"><span class="ls-${s}"></span></button>`).join("");
    const tog = (key, label, on) => `<button type="button" class="gc-menu-row" data-tool="${key}" aria-pressed="${!!on}">${icon(on ? "circle-check" : "circle")}<span>${esc(label)}</span></button>`;
    let html = `<div class="gc-pop-h">${esc(t("gc.color"))}</div><div class="gc-swatches">${sw}</div>`;
    if (it.type !== "table") html += `<div class="gc-pop-h">${esc(t("gc.lineStyle"))}</div><div class="gc-styles">${styles}</div>`;
    if (fnLike) {
      html += `<div class="gc-pop-h">${esc(t("gc.tools"))}</div>`;
      html += tog("deriv", t("gc.deriv"), tools.deriv);
      html += tog("tangent", t("gc.tangent"), tools.tangent != null);
      html += tog("area", t("gc.area"), !!tools.area);
      html += `<button type="button" class="gc-menu-row" data-tool="table">${icon("table")}<span>${esc(t("gc.valueTable"))}</span></button>`;
    }
    if (o?.plot === "seq") html += `<div class="gc-pop-h">${esc(t("gc.tools"))}</div><button type="button" class="gc-menu-row" data-tool="table">${icon("table")}<span>${esc(t("gc.valueTable"))}</span></button>`;
    if (o?.kind === "points") html += tog("label", t("gc.label"), it.label !== false);
    html += `<div class="gc-pop-sep"></div><button type="button" class="gc-menu-row" data-tool="dup">${icon("copy")}<span>${esc(t("gc.duplicate"))}</span></button>`;
    html += `<button type="button" class="gc-menu-row danger" data-tool="del">${icon("trash-2")}<span>${esc(t("gc.delete"))}</span></button>`;
    openPop(html, anchor, (e) => {
      const b = e.target.closest("button");
      if (!b) return;
      if (b.dataset.color) it.color = Number(b.dataset.color);
      if (b.dataset.style) it.style = b.dataset.style;
      const tool = b.dataset.tool;
      const v = state.view;
      if (tool === "deriv") it.tools = { ...tools, deriv: !tools.deriv };
      if (tool === "tangent") it.tools = { ...tools, tangent: tools.tangent != null ? null : roundTo((v.xmin + v.xmax) / 2 + (v.xmax - v.xmin) / 8, (v.xmax - v.xmin) / 100) };
      if (tool === "area") {
        const a = roundTo(v.xmin + (v.xmax - v.xmin) * 0.35, (v.xmax - v.xmin) / 100);
        const bb = roundTo(v.xmin + (v.xmax - v.xmin) * 0.65, (v.xmax - v.xmin) / 100);
        it.tools = { ...tools, area: tools.area ? null : [a, bb] };
      }
      if (tool === "label") it.label = it.label === false;
      if (tool === "table") {
        closePop();
        return addValueTable(it, o);
      }
      if (tool === "dup") {
        const idx = state.items.indexOf(it);
        state.items.splice(idx + 1, 0, { ...clone(it), id: newId(), color: nextColor() });
        closePop();
        commit();
        renderList();
        refresh();
        return;
      }
      if (tool === "del") {
        closePop();
        return removeItem(id);
      }
      commit();
      refresh();
      openRowMenu(id, anchor); // osvežimo meni
    });
  }

  // 6,02214076E23 → 6,02214076 · 10²³ (napis; vrednost vrstice ostane v zapisu kalkulatorja)
  const SUPD = { "-": "⁻", 0: "⁰", 1: "¹", 2: "²", 3: "³", 4: "⁴", 5: "⁵", 6: "⁶", 7: "⁷", 8: "⁸", 9: "⁹" };
  const recentLabel = (x) => String(x).replace(/E(-?\d+)$/, (m, e) => ` · 10${[...e].map((c) => SUPD[c]).join("")}`).replace(/^-/, "−");
  // skupna zgodovina zavihkov (opts.recent): zadnji številski izidi kot vrstice menija »Dodaj«
  function recentRows() {
    const src = { sci: "sc.modeSci", graph: "sc.modeGraph", tools: "sc.toolsMode", pse: "sc.pseMode", formulas: "sc.formMode" };
    const rec = (opts.recent?.() || []).filter((r) => /^-?[\d.,]+(?:E-?\d+)?$/.test(r.text)).slice(0, 4);
    if (!rec.length || state.zapis !== 3) return "";
    return `<div class="gc-pop-h">${esc(t("gc.addRecent"))}</div>` + rec.map((r) => `<button type="button" class="gc-menu-row" data-add="recent" data-v="${esc(r.text)}">${icon("calculator")}<span>${esc(recentLabel(r.text))} <span class="muted">· ${esc(t(src[r.src] || "sc.modeSci"))}</span></span></button>`).join("");
  }

  function openAddMenu(anchor) {
    const html = `
      <button type="button" class="gc-menu-row" data-add="expr">${icon("square-function")}<span>${esc(t("gc.addExpr"))}</span></button>
      <button type="button" class="gc-menu-row" data-add="slider">${icon("sliders-horizontal")}<span>${esc(t("gc.addSlider"))}</span></button>
      <button type="button" class="gc-menu-row" data-add="table">${icon("table")}<span>${esc(t("gc.addTable"))}</span></button>
      <button type="button" class="gc-menu-row" data-add="note">${icon("text")}<span>${esc(t("gc.addNote"))}</span></button>${recentRows()}`;
    openPop(html, anchor, (e) => {
      const b = e.target.closest("[data-add]");
      if (!b) return;
      closePop();
      const idx = state.items.length - 1;
      const kind = b.dataset.add;
      if (kind === "expr") insertAfter(idx);
      if (kind === "slider" || kind === "recent") {
        const used = new Set(state.items.map((x) => /^\s*([a-wz])\s*=/.exec(x.text || "")?.[1]));
        const name = "abcdkmnpqsuvw".split("").find((c) => !used.has(c)) || "a";
        // izid iz drugega zavihka (skupna zgodovina): drsnik z vrednostjo izida
        insertAfter(idx, { text: `${name} = ${kind === "recent" ? b.dataset.v.replace(/E(-?\d+)$/, "·10^($1)") : 1}` }); // MAT-12: ne »2E-5« (E je lahko drsnik)
      }
      if (kind === "table") {
        const n = state.items.filter((x) => x.type === "table").length + 1;
        state.items.push({ id: newId(), type: "table", color: nextColor(), cols: [{ name: `x_${n}`, values: [] }, { name: `y_${n}`, values: [] }] });
        commit();
        renderList();
        refresh();
        list.querySelector(`.gc-row:last-child .gc-cell[data-row="0"]`)?.focus();
      }
      if (kind === "note") {
        state.items.push({ id: newId(), type: "note", text: "" });
        commit();
        renderList();
        refresh();
        list.querySelector(".gc-row:last-child textarea")?.focus();
      }
    });
  }

  function openExamples(anchor) {
    const html = `<div class="gc-pop-h">${esc(t("gc.examples"))}</div><div class="gc-ex-list">${EXAMPLES.map(
      (ex, i) => `<button type="button" class="gc-ex" data-ex="${i}"><span class="gc-ex-ic">${exampleIcon(ex, icon)}</span><span class="gc-ex-tex">${tex(ex.label)}</span></button>`,
    ).join("")}</div>`;
    openPop(
      html,
      anchor,
      (e) => {
        const b = e.target.closest("[data-ex]");
        if (!b) return;
        closePop();
        loadState(EXAMPLES[Number(b.dataset.ex)].state());
      },
      "gc-pop-wide",
    );
  }

  function loadState(s, { record = true } = {}) {
    const next = upgrade(clone(s));
    if (record) {
      undo.push(JSON.stringify(state));
      redo.length = 0;
    }
    state = next;
    lastSnap = JSON.stringify(state);
    view.selected = null;
    view.shown = [];
    view.trace = null;
    $(".gc-use").hidden = true;
    resetFit();
    renderList();
    refresh();
    view.view = view.squared(state.view);
    view.draw();
    updateBar();
    scheduleSave();
    if (state.items.some((x) => x.slider?.play)) animate();
  }

  // ---------- »Uporabi v računu« (graf → znanstveni kalkulator) ----------
  // Število za vnos v kalkulator: 12 mest, zapis kalkulatorja (vejica ali pika), brez »e« in brez šuma 0,30000000004.
  const numIn = (v) => {
    let s = String(Number(v.toPrecision(12)));
    if (/e/.test(s)) s = s.replace(/e([+-]?)(\d+)/, (m, sg, d) => `·10^(${sg === "-" ? "-" : ""}${d})`);
    return comma() ? s.replace(".", ",") : s;
  };
  // ∫(f; a; b) s telesom vrstice (zapis 3 je isti kot v znanstvenem kalkulatorju); null, če f uporablja drsnike
  function areaText(o, it) {
    if (!o || state.zapis !== 3) return null;
    const body = o.ast2 || o.body;
    const v = o.varName || "x";
    if (!body || [...freeVars(body)].some((w) => w !== v)) return null;
    const m = /^[^{]*?(?<![<>!=])=(?!=)\s*(.*)$/s.exec(String(it.text || "")); // ne »<=« v {x <= 0: …} (AUDIT-344)
    const f = m ? m[1].trim() : String(it.text || "").trim();
    let ufn = false;
    walk(body, (n) => n.k === "ufn" && (ufn = true)); // klic funkcije grafa (f(x) + 1): kalkulator je ne pozna
    if (!f || ufn) return null;
    // graf v stopinjah: v kalkulatorju so integrali v radianih, zato sin(x) → sin((x)°) (isti pomen)
    const sub = v !== "x" ? null : state.settings.deg ? degreesToCalc(f) : f;
    if (!sub) return null;
    const [a, b] = it.tools.area;
    return `∫(${sub}; ${numIn(Math.min(a, b))}; ${numIn(Math.max(a, b))})${a > b ? "·(-1)" : ""}`;
  }
  // označena točka na grafu: gumba x = … in y = …
  const useBox = $(".gc-use");
  function showUse(p) {
    if (!opts.useInCalc || !p || !Number.isFinite(p.x) || !Number.isFinite(p.y)) {
      useBox.hidden = true;
      return;
    }
    const kind = p.types?.length ? `${p.types.map((k) => t(`gc.poi.${k}`)).join(", ")}: ` : "";
    const b = (n, v) => `<button type="button" class="sc-act gc-use-btn" data-use="${esc(numIn(v))}" aria-label="${esc(t("gc.useValue", { v: `${n} = ${fmt(v, 8)}` }))}">${icon("calculator")}<span>${tex(`${n} = ${fmt(v, 8).replace("−", "-").replace(",", "{,}")}`)}</span></button>`;
    useBox.innerHTML = `<span class="gc-use-h">${esc(kind)}${esc(t("gc.useInCalc"))}</span><span class="gc-use-row">${b("x", p.x)}${b("y", p.y)}</span>`;
    useBox.hidden = false;
  }
  useBox.addEventListener("click", (e) => {
    const b = e.target.closest("[data-use]");
    if (b) opts.useInCalc?.(b.dataset.use);
  });
  // opomba k grafu iz znanstvenega kalkulatorja: sporočilo kalkulatorja (divergenten integral) ali razlaga okna
  function noteText(p, message) {
    if (p.message && message) return message;
    if (p.message && !p.note) return ""; // sporočilo napake brez besedila (npr. iz starejše vrstice): le graf
    if (!p.note) return "";
    const v = {};
    for (const [k, x] of Object.entries(p.note.vars || {})) v[k] = typeof x === "number" ? (x === Infinity ? "∞" : x === -Infinity ? "−∞" : fmt(x)) : x;
    return t(p.note.key, v);
  }

  // Znana konstanta formule (g, c, G, N_A …; formula-calc.js formulaConstant): drsnik s pravo vrednostjo na sredini
  // (od 0 do dvakratne vrednosti). Zelo majhne (h = 6,6·10⁻³⁴) ne gredo v drsnik brez zapisa z »e«: stalna vrednost.
  function constRow(n, v) {
    if (typeof v !== "number" || !Number.isFinite(v) || v === 0) return null;
    const dec = (x) => (comma() ? x.replace(".", ",") : x);
    const e = Math.floor(Math.log10(Math.abs(v)));
    if (e < -11) {
      const m = Number((v / 10 ** e).toPrecision(12));
      return { id: newId(), type: "expr", text: `${n} = ${dec(String(m))}·10^(${e})` };
    }
    const step = 10 ** (e - 3);
    return { id: newId(), type: "expr", text: `${n} = ${dec(sliderText(v, 10 ** Math.max(e - 9, -20)))}`, slider: { min: Number(sliderText(v - Math.abs(v), step)), max: Number(sliderText(v + Math.abs(v), step)), step } };
  }

  // shranjeni grafi na strežniku (po učencu)
  async function openGraphs(anchor) {
    const sid = opts.studentId?.();
    const head = `<div class="gc-pop-h">${esc(t("gc.myGraphs"))}</div>
      <form class="gc-save-row"><input name="title" maxlength="80" placeholder="${esc(t("gc.saveAs"))}" value="${esc(state.title || "")}"><button class="primary small" type="submit">${icon("save")}<span>${esc(t("common.save"))}</span></button></form>
      <button type="button" class="gc-menu-row" data-new>${icon("plus")}<span>${esc(t("gc.new"))}</span></button>
      <div class="gc-pop-sep"></div>`;
    openPop(`${head}<div class="gc-saved"><p class="muted">${esc(t("common.loading"))}</p></div>`, anchor, onClick, "gc-pop-wide");
    pop.querySelector("form").addEventListener("submit", async (e) => {
      e.preventDefault();
      const s = state; // odziv zapišemo v ta graf, tudi če je medtem odprt »Nov graf« (AUDIT-351: prej ga je prepisal)
      const title = e.target.title.value.trim() || defaultTitle();
      s.title = title;
      // shranjen graf je učenčev: vrstice iz izračuna ali naloge (auto) ostanejo tudi ob odhodu
      for (const it of s.items) delete it.auto;
      try {
        const body = { title, data: { ...s }, thumb: await thumb() };
        // že shranjen graf posodobimo; če ga medtem ni več, ga shranimo znova
        const put = s.savedId ? await opts.api(`/api/students/${sid}/graphs/${s.savedId}`, { method: "PUT", body }).catch(() => null) : null;
        if (!put) {
          const r = await opts.api(`/api/students/${sid}/graphs`, { method: "POST", body });
          s.savedId = r.id;
        }
        opts.toast?.(t("gc.saved"));
        if (s === state) scheduleSave(), closePop();
      } catch (err) {
        opts.toast?.(err.message);
      }
    });
    let graphs = [];
    try {
      graphs = await opts.api(`/api/students/${sid}/graphs`);
    } catch {
      graphs = null;
    }
    const box = pop.querySelector(".gc-saved");
    if (!box) return;
    if (!graphs) box.innerHTML = `<p class="muted">${esc(t("gc.offline"))}</p>`;
    else if (!graphs.length) box.innerHTML = `<p class="muted">${esc(t("gc.noGraphs"))}</p>`;
    else
      box.innerHTML = graphs
        .map(
          (g) => `<div class="gc-saved-row" data-gid="${g.id}">
          <button type="button" class="gc-saved-open" data-open="${g.id}">${g.thumb ? `<img src="${esc(g.thumb)}" alt="">` : `<span class="gc-thumb-empty">${icon("chart-spline")}</span>`}<span><b>${esc(g.title)}</b><small class="muted">${esc(new Date(`${g.updated_at.replace(" ", "T")}Z`).toLocaleDateString(opts.locale?.()))}</small></span></button>
          <button type="button" class="gc-x" data-del="${g.id}" aria-label="${esc(t("gc.delete"))}">${icon("trash-2")}</button></div>`,
        )
        .join("");
    async function onClick(e) {
      if (e.target.closest("[data-new]")) {
        closePop();
        loadState(emptyState());
        return;
      }
      const open = e.target.closest("[data-open]");
      if (open) {
        const g = await opts.api(`/api/students/${sid}/graphs/${open.dataset.open}`).catch((err) => (opts.toast?.(err.message), null));
        if (!g) return;
        closePop();
        loadState({ ...g.data, items: (g.data?.items || []).map(({ auto, ...it }) => it), title: g.title, savedId: g.id });
        return;
      }
      const del = e.target.closest("[data-del]");
      if (del) {
        const g = graphs.find((x) => String(x.id) === del.dataset.del);
        if (!confirm(t("gc.confirmDelete", { name: g?.title || "" }))) return;
        await opts.api(`/api/students/${sid}/graphs/${del.dataset.del}`, { method: "DELETE" }).catch((err) => opts.toast?.(err.message));
        if (String(state.savedId) === del.dataset.del) delete state.savedId;
        del.closest(".gc-saved-row").remove();
      }
    }
  }

  function defaultTitle() {
    const first = state.items.find((x) => x.type === "expr" && x.text.trim());
    return first ? first.text.trim().slice(0, 60) : t("gc.untitled");
  }

  async function thumb() {
    const blob = await view.toBlob([], 0.5).catch(() => null);
    if (!blob || blob.size > 60000) return null;
    return new Promise((res) => {
      const fr = new FileReader();
      fr.onload = () => res(fr.result);
      fr.onerror = () => res(null);
      fr.readAsDataURL(blob);
    });
  }

  function legend() {
    return state.items
      .filter((x) => x.type === "expr" && x.text.trim() && !x.hidden)
      .map((x) => ({ text: x.text.trim(), color: x.color ?? 0 }))
      .concat(
        (model?.items || [])
          .filter((o) => o.kind === "table" && o.fit && !o.src.hidden)
          .map((o) => ({ text: o.fit.tex.replace(/\\cdot/g, "·").replace(/[{}\\]/g, "").replace(/\^/g, "^"), color: o.src.color ?? 0 })),
      );
  }

  async function exportImage() {
    const blob = await view.toBlob(legend());
    if (!blob) return;
    const file = typeof File !== "undefined" ? new File([blob], "evklid-graf.png", { type: "image/png" }) : null;
    if (isTouch() && file && navigator.canShare?.({ files: [file] })) {
      try {
        await navigator.share({ files: [file], title: t("gc.title") });
        return;
      } catch {
        /* preklicano – prenesemo */
      }
    }
    const a = document.createElement("a");
    a.href = URL.createObjectURL(blob);
    a.download = "evklid-graf.png";
    document.body.append(a);
    a.click();
    a.remove();
    setTimeout(() => URL.revokeObjectURL(a.href), 4000);
  }

  function openMore(anchor) {
    const html = `
      ${opts.canExport === false ? "" : `<button type="button" class="gc-menu-row" data-m="export">${icon("image-down")}<span>${esc(t("gc.export"))}</span></button>`}
      ${opts.askTutor ? `<button type="button" class="gc-menu-row" data-m="ask">${icon("message-circle")}<span>${esc(t("gc.ask"))}</span></button>` : ""}
      <button type="button" class="gc-menu-row" data-m="keypad" aria-pressed="${keyboardOpenFor(root)}">${icon("keyboard")}<span>${esc(t("gc.keypad"))}</span></button>
      <button type="button" class="gc-menu-row" data-m="settings">${icon("wrench")}<span>${esc(t("gc.settings"))}</span></button>
      <div class="gc-pop-sep"></div>
      <button type="button" class="gc-menu-row danger" data-m="clear">${icon("trash-2")}<span>${esc(t("gc.clear"))}</span></button>`;
    openPop(html, anchor, (e) => {
      const m = e.target.closest("[data-m]")?.dataset.m;
      if (!m) return;
      closePop();
      if (m === "export") exportImage();
      if (m === "ask") askTutor();
      if (m === "keypad") {
        const f = lastField?.isConnected ? lastField : list.querySelector(".gc-input");
        f?.closest(".gc-row")?.classList.add("editing"); // polje vrstice je skrito, dokler vrstica ni v urejanju
        if (f) toggleKeyboard(f);
      }
      if (m === "settings") openSettings($('[data-act="settings"]'));
      if (m === "clear") loadState(emptyState());
    });
  }

  function askTutor() {
    const lines = state.items
      .filter((x) => (x.type === "expr" || x.type === "note") && x.text.trim())
      .map((x) => `- ${x.text.trim()}`);
    for (const o of model.items) if (o.kind === "table" && o.fit) lines.push(`- ${t("gc.reg")}: $${o.fit.tex}$ (R² = ${fmt(o.fit.r2, 4)})`);
    opts.askTutor?.(`${t("gc.askText")}\n${lines.join("\n")}\n`);
  }

  function openSettings(anchor) {
    const st = state.settings;
    const chk = (k, label) => `<label class="gc-check"><input type="checkbox" data-set="${k}" ${st[k] !== false ? "checked" : ""}> ${esc(label)}</label>`;
    const v = state.view;
    const num = (x) => fmt(Number(x.toPrecision(4)));
    const html = `<div class="gc-pop-h">${esc(t("gc.settings"))}</div>
      ${chk("grid", t("gc.grid"))}${chk("minor", t("gc.minor"))}${chk("numbers", t("gc.numbers"))}${chk("arrows", t("gc.arrows"))}${chk("square", t("gc.square"))}${chk("asym", t("gc.asym"))}${chk("curveLabels", t("gc.curveLabels"))}
      <label class="gc-check"><input type="checkbox" data-set="piX" ${st.piX ? "checked" : ""}> ${esc(t("gc.piX"))}</label>
      <div class="gc-pop-h">${esc(t("gc.angles"))}</div>
      <div class="seg gc-seg"><button type="button" data-deg="0" class="${st.deg ? "" : "active"}">${esc(t("gc.rad"))}</button><button type="button" data-deg="1" class="${st.deg ? "active" : ""}">${esc(t("gc.deg"))}</button></div>
      <div class="gc-pop-h">${esc(t("gc.fontSize"))}</div>
      ${izbiraPisave(t, esc)}
      <div class="gc-pop-h">${esc(t("gc.axisLabels"))}</div>
      <div class="gc-win"><input data-lab="xLabel" value="${esc(st.xLabel ?? "x")}" maxlength="12" aria-label="x"><input data-lab="yLabel" value="${esc(st.yLabel ?? "y")}" maxlength="12" aria-label="y"></div>
      <div class="gc-pop-h">${esc(t("gc.window"))}</div>
      <div class="gc-win gc-win4">
        <label>${tex("x_{\\min}")}<input data-win="xmin" value="${esc(num(v.xmin))}" inputmode="decimal"></label>
        <label>${tex("x_{\\max}")}<input data-win="xmax" value="${esc(num(v.xmax))}" inputmode="decimal"></label>
        <label>${tex("y_{\\min}")}<input data-win="ymin" value="${esc(num(v.ymin))}" inputmode="decimal"></label>
        <label>${tex("y_{\\max}")}<input data-win="ymax" value="${esc(num(v.ymax))}" inputmode="decimal"></label>
      </div>`;
    openPop(html, anchor, (e) => {
      if (izberiPisavo(e)) return;
      const d = e.target.closest("[data-deg]");
      if (d) {
        st.deg = d.dataset.deg === "1";
        pop.querySelectorAll("[data-deg]").forEach((b) => b.classList.toggle("active", b === d));
        commit();
        refresh();
      }
    });
    pop.onchange = (e) => {
      const el = e.target;
      if (el.dataset.set) {
        st[el.dataset.set] = el.checked;
        if (el.dataset.set === "square" && el.checked) state.view = view.squared(state.view);
      }
      if (el.dataset.lab) st[el.dataset.lab] = el.value.trim();
      if (el.dataset.win) {
        const val = Number(el.value.replace(",", ".").replace("−", "-"));
        const nv = { ...state.view, [el.dataset.win]: val };
        if (Number.isFinite(val) && nv.xmax > nv.xmin && nv.ymax > nv.ymin) {
          st.square = false;
          pop.querySelector('[data-set="square"]').checked = false;
          state.view = nv;
        }
      }
      commit();
      refresh();
    };
  }

  // ---------- orodna vrstica ----------

  root.addEventListener("click", (e) => {
    const b = e.target.closest(".gc-bar [data-act], .gc-stage [data-act]");
    if (!b) return;
    const act = b.dataset.act;
    if (act === "add") openAddMenu(b);
    // DEG/RAD v glavi kot v Znanstvenem (predlog 1, j 27. 11.): vedno viden, brez opombe v seznamu
    if (act === "angle" && state.settings.deg !== (b.dataset.deg === "1")) {
      state.settings.deg = b.dataset.deg === "1";
      commit();
      refresh();
    }
    if (act === "undo" && undo.length) {
      redo.push(JSON.stringify(state));
      restore(undo.pop());
    }
    if (act === "redo" && redo.length) {
      undo.push(JSON.stringify(state));
      restore(redo.pop());
    }
    if (act === "playall") togglePlayAll();
    if (act === "examples") openExamples(b);
    if (act === "graphs") openGraphs(b);
    if (act === "more") openMore(b);
    if (act === "settings") openSettings(b);
    if (act === "zoomin") view.zoomAt(0.6, undefined, undefined, true);
    if (act === "zoomout") view.zoomAt(1 / 0.6, undefined, undefined, true);
    if (act === "home" || act === "fit") resetFit();
    if (act === "home") view.animateTo(view.squared(emptyState().view));
    if (act === "fit") {
      const v = view.fitBounds();
      if (v) view.animateTo(view.squared(v, "y"));
    }
    if (act === "expand") {
      const on = !root.classList.contains("gc-full");
      root.classList.toggle("gc-full", on);
      b.setAttribute("aria-pressed", String(on));
      b.innerHTML = icon(on ? "minimize-2" : "maximize-2");
    }
  });

  // ---------- tipkovnica (Evklidova tipkovnica, public/tipkovnica.js) ----------
  // Plasti 123 in f(x) sta mreži kalkulatorja; Σ in ABC sta skupni. Enter v vrstici doda novo vrstico.

  let lastField = null;
  // V slovenskem zapisu je vejica decimalna, argumente in koordinate loči »;« (kot v znanstvenem kalkulatorju).
  // Tipke se zgradijo znova, če se zapis med sejo spremeni (configureKeys iz rebuild).
  function configureKeys() {
    kbComma = comma();
    const SEP = kbComma ? ";" : ",";
    const KEYS = {
      "123": [
        ["x", "x"], ["y", "y"], ["a²", "^2", "x²"], ["aᵇ", "^"], ["7"], ["8"], ["9"], ["÷", "/"],
        ["(", "("], [")", ")"], ["<", "<"], [">", ">"], ["4"], ["5"], ["6"], ["×", "*"],
        ["|a|", "|@|"], [SEP, SEP], ["≤", "<="], ["≥", ">="], ["1"], ["2"], ["3"], ["−", "-"],
        ["√", "√(@)"], ["π", "π"], ["θ", "θ"], ["t", "t"], ["0"], kbComma ? [",", ","] : [".", "."], ["=", "="], ["+", "+"],
      ],
      fx: [
        ["sin", "sin(@)"], ["cos", "cos(@)"], ["tan", "tan(@)"], ["ln", "ln(@)"], ["log", "log(@)"], ["logₐ", "log_(@)()"], ["eˣ", "e^(@)"], ["ⁿ√", `root(@${SEP} )`],
        ["sin⁻¹", "arcsin(@)"], ["cos⁻¹", "arccos(@)"], ["tan⁻¹", "arctan(@)"], ["∛", "∛(@)"], ["n!", "!"], ["°", "°"], ["{ : }", "{@ : }"], ["[ ]", "[@]"],
        ["f(x)", "f(x) = @"], ["f′(x)", "f'(x)"], ["d/dx", "d/dx(@)"], ["∫", "∫_(@)^() () dx"], ["Σ", "∑_(n=1)^(@) "], ["mod", `mod(@${SEP} )`], ["min", "min(@)"], ["max", "max(@)"],
        ["r", "r"], ["a", "a"], ["b", "b"], ["k", "k"], ["n", "n"], ["mean", "mean(@)"], ["nCr", `nCr(@${SEP} )`], ["%", "%"],
      ],
    };
    configureKeyboard(list, {
      math: true,
      layers: [{ id: "num", label: "123", cols: 8, keys: KEYS["123"] }, { id: "fx", label: "f(x)", cols: 8, keys: KEYS.fx }, "sym", "abc"],
      start: "num",
      enter: "go",
      parsed: true, // math.js: abs, floor … ostanejo imena funkcij
    });
  }
  root.dataset.kbScope = "";
  initKeyboard();
  configureKeys();
  // Odprta tipkovnica: graf in seznam se stisneta, pomoč pod seznamom se skrije.
  const onKeyboard = (e) => {
    const on = !!e.detail?.open && root.contains(e.detail.field);
    root.classList.toggle("kp-open", on);
    if (!on) return;
    // po spremembi postavitve (seznam se ob tipkovnici skrči): vrstica v urejanju v vidnem delu seznama
    const row = e.detail.field.closest?.(".gc-row") || e.detail.field;
    requestAnimationFrame(() => requestAnimationFrame(() => row.scrollIntoView?.({ block: "nearest" })));
  };
  window.addEventListener("evklid:tipkovnica", onKeyboard);

  // ---------- teme in velikost ----------

  const mo = new MutationObserver(() => view.draw());
  mo.observe(document.documentElement, { attributes: true, attributeFilter: ["class", "style"] });

  renderList();
  refresh();
  updateBar();
  if (state.items.some((x) => x.slider?.play)) animate();

  return {
    root,
    view,
    get state() {
      return state;
    },
    /** Odpre graf z danimi izrazi (iz naloge ali inštruktorja); trenutni graf ostane v razveljavi. */
    show(exprs = [], { title } = {}) {
      if (!exprs.length) return;
      const s = emptyState();
      s.title = title;
      s.items = exprs.map((text, i) => ({ id: newId(), type: "expr", text, color: i % PALETTE.length, auto: 1 }));
      view.resize();
      loadState(s);
      markAuto();
      const v = view.fitBounds();
      if (v) {
        state.view = view.squared(v, "y");
        view.draw();
      }
    },
    /**
     * Odhod iz kalkulatorja (zaprto okno ali drug zavihek aplikacije, kalkulator-zaslon.js): izbriše izraze, ki jih je
     * dodala naloga, inštruktor ali »Pokaži na grafu« (auto), da se ob naslednjem obisku ne podvajajo (j 3. 12. 2026).
     * Učenčevi in spremenjeni izrazi ostanejo; izbris je v razveljavi.
     */
    pospravi() {
      if (!state.items.some((x) => x.auto)) return false;
      const next = clone(state);
      next.items = next.items.filter((x) => !x.auto);
      if (!next.items.length) next.items = emptyState().items;
      next.view = emptyState().view; // brez povečave na izbrisano nalogo (kot ob ponovnem nalaganju)
      loadState(next);
      return true;
    },
    /** Definicije grafa za znanstveni kalkulator (»Iz grafa: a = 2, f(x)«): drsniki in vrednosti, funkcije ene črke. */
    shared() {
      const vars = {};
      const funcs = {};
      if (state.zapis !== 3) return { vars, funcs }; // drug zapis bi v kalkulatorju pomenil drugo
      for (const o of model?.items || []) {
        if ((o.kind === "slider" || o.kind === "define") && typeof o.value === "number" && Number.isFinite(o.value)) vars[o.name] = o.value;
        if (o.kind === "func" && o.params?.length === 1 && /^[A-Za-z]$/.test(o.fname) && /^[A-Za-z]$/.test(o.params[0])) {
          const m = /=(?!=)\s*(.*)$/s.exec(String(o.src.text || ""));
          if (m && m[1].trim()) funcs[o.fname] = { param: o.params[0], body: m[1].trim() };
        }
      }
      return { vars, funcs, angle: state.settings.deg ? "deg" : "rad" };
    },
    /**
     * Formula iz zbirke na grafu ({ lhs, rhs, v } iz formula-calc.js formulaPlot): vrstica »s(t) = v₀ t + …«
     * (ime je leva stran, če je prosta črka) in drsniki za ostale količine (vrednost 1). Doda k trenutnemu grafu.
     */
    addFormula({ lhs, rhs, v, consts = {} }) {
      const used = new Set(state.items.map((x) => /^\s*([A-Za-zα-ωΑ-Ω](?:_\w+)?)\s*[(=]/.exec(String(x.text || ""))?.[1]).filter(Boolean));
      const ok = (n) => /^[A-Za-zα-ωΑ-Ω]$/.test(n) && !["x", "y", "r", "θ", "e", v].includes(n) && !used.has(n) && !new RegExp(`(^|[^\\p{L}_])${n}(?![\\p{L}_₀-₉])`, "u").test(rhs);
      const name = [lhs, "f", "g", "h", "p", "q", "u", "w", "F", "G", "H"].find(ok);
      if (!name) return false;
      const next = clone(state);
      next.items = next.items.filter((x) => x.type !== "expr" || String(x.text || "").trim() || x.slider);
      const fid = newId();
      next.items.push({ id: fid, type: "expr", text: `${name}(${v}) = ${rhs}`, color: 0 });
      loadState(next);
      // ostale količine formule: drsniki (kot gumb »Dodaj drsnik«)
      const o = modelItem(fid);
      if (o?.missing?.length) {
        const at = state.items.findIndex((x) => x.id === fid);
        state.items.splice(at, 0, ...o.missing.map((n) => constRow(n, consts[n]) || { id: newId(), type: "expr", text: `${n} = 1` }));
        renderList();
        refresh();
      }
      const it = item(fid);
      it.color = nextColor();
      commit();
      refresh();
      // okno kot pri grafih v odgovorih (okno.js): ničle, ekstremi, asimptote; premica skozi izhodišče ni 1 enota velika
      const fit = fitModelView(model, { W: view.W, H: view.H }) || view.fitBounds();
      if (fit) {
        state.view = fit;
        state.settings = { ...state.settings, square: false };
        view.view = fit;
        commit();
        view.draw();
      }
      return true;
    },
    /**
     * »Pokaži na grafu« iz znanstvenega kalkulatorja (public/graph/v-graf.js): doda vrstice k trenutnemu grafu
     * (ne pobriše ga; v razveljavi), vključi orodja in okno pokaže zanimiv del. req: { text, env, message?, simple? }.
     * Vrne true, če je graf narisan.
     */
    async showPlan(req) {
      const { graphPlan } = await import("./v-graf.js");
      view.resize();
      // isti izračun še enkrat (j 3. 12. 2026: »naj se grafi ne podvajajo«): ključ so vrstice izračuna z vstavljenimi
      // spremenljivkami in Ans (brez učenčevih vrstic, da je ime funkcije vedno enako); prejšnje vrstice istega izračuna
      // se zamenjajo, ne podvojijo
      const opt = { deg: !!state.settings.deg, W: view.W, H: view.H, simple: !!req.simple };
      const own = state.items.filter((x) => x.type === "expr" && !x.auto).map((x) => String(x.text || ""));
      const c0 = graphPlan(req.text, req.env, { ...opt, texts: own });
      const key = c0 ? JSON.stringify(c0.items.map((x) => [x.type, x.text, x.tools || null])) : null;
      const texts = state.items.filter((x) => x.type === "expr" && !(key && x.auto === key)).map((x) => String(x.text || ""));
      const p = graphPlan(req.text, req.env, { texts, deg: !!state.settings.deg, W: view.W, H: view.H, simple: !!req.simple });
      if (!p) {
        opts.toast?.(t("gc.fromSci.none"));
        return false;
      }
      const next = clone(state);
      next.items = next.items.filter((x) => !(key && x.auto === key) && (x.type !== "expr" || String(x.text || "").trim() || x.slider));
      const used = next.items.map((x) => x.color);
      const same = (x) => `${String(x.text || "").replace(/\s+/g, "")}|${JSON.stringify(x.tools || {})}`;
      const have = new Set(next.items.filter((x) => x.type === "expr").map(same));
      let added = 0;
      let c = 0;
      const color = () => {
        while (used.includes(c % PALETTE.length) && c < PALETTE.length) c++;
        used.push(c % PALETTE.length);
        return c++ % PALETTE.length;
      };
      for (const it of p.items) {
        if (it.type === "expr" && have.has(same(it))) continue; // isti izraz (z istimi orodji) je že na grafu
        // auto: vrstica izračuna; ob odhodu iz kalkulatorja se izbriše (pospravi), spremenjena ostane
        const row = { id: newId(), color: color(), ...it, auto: key || 1 };
        if (row.label === undefined) delete row.label;
        next.items.push(row);
        added++;
      }
      // spremenjena nastavitev grafa: kratka opomba (učenec ve, zakaj se je graf spremenil; j, 24. 11. 2026)
      const changed = [];
      if (p.deg !== undefined && p.deg !== !!state.settings.deg) {
        next.settings = { ...next.settings, deg: p.deg }; // vidno na stikalu DEG/RAD v glavi (brez opombe)
      }
      if (p.view) {
        next.view = p.view;
        const wide = Math.abs(Math.log(((p.view.ymax - p.view.ymin) / view.H) / ((p.view.xmax - p.view.xmin) / view.W))) > Math.log(1.6);
        if ((!p.square || wide) && state.settings.square !== false) {
          next.settings = { ...next.settings, square: false };
          changed.push(t("gc.fromSci.noSquare"));
        }
      }
      const note = [noteText(p, req.message), ...changed].filter(Boolean).join(" ");
      if (note) next.items.splice(next.items.length - added, 0, { id: newId(), type: "note", text: note, auto: key || 1 });
      loadState(next);
      markAuto();
      if (p.view) {
        state.view = view.squared(p.view);
        view.view = state.view;
        view.draw();
      }
      list.querySelectorAll(".gc-note-in").forEach(autoGrow); // opomba v celoti (sicer ena vrstica)
      const last = state.items[state.items.length - 1];
      if (last) list.querySelector(`[data-id="${last.id}"]`)?.scrollIntoView({ block: "nearest" });
      return true;
    },
    resize() {
      view.resize();
      view.draw();
      if (state.items.some((x) => x.slider?.play)) animate(); // drsnik, ki je tekel pred preklopom, teče naprej
    },
    /** Tipka Nazaj (app.js calcBack): zapre meni vrstice ali povečan graf. Vrne true, če je kaj zaprla. */
    back() {
      if (!pop.hidden) closePop();
      else if (root.classList.contains("gc-full")) root.querySelector('[data-act="expand"]')?.click();
      else return false;
      return true;
    },
    /** Ob menjavi učenca: njegov zadnji graf (shranjen na napravi). */
    reload() {
      undo.length = 0;
      redo.length = 0;
      loadState(load() || emptyState(), { record: false });
      updateBar();
    },
    refresh,
    loadState,
    exportImage,
  };
}
