// Naloge za člane pilota (server/pilot/pilot-naloge.js): v zavihku Jaz »Pomagaj izboljšati Evklid«.
// Ob prvi prijavi enkrat obvestilo (»Poglej naloge« / »Pozneje«; dotik ob listu in Nazaj ga zapreta le za zdaj), po enem
// tednu enkrat obvestilo o anketi. Dokler prvi preizkus znanja ni oddan, ga čaka kartica na vrhu Učne poti (pathCard).
// 1. skeniraj 10 nalog pod različnimi pogoji (ocena »Prebrano prav / narobe« na zaslonu Skeniraj),
// 2. preizkusi 5 delov aplikacije, 3. kje je zastavica za prijavo napake, 4. kratka anketa, 5. preizkus znanja na začetku
// in čez 14 dni (server/pilot/pilot-ucinek.js). Vse je prostovoljno. V Računu: vprašanje o plačilu za polnoletnega imetnika.
import { t, locale, currentLang } from "./i18n-zasloni.js";
import { SL_MONTH } from "./datum.js";
import { icon, hydrateIcons } from "./icons.js";
import { fitPilotTables } from "./pilot-tabele.js";
import { quizFirst, cardOrder } from "./pilot-vrstni-red.js";
import { configureKeyboard } from "./tipkovnica-lena.js";

const $ = (sel, root = document) => root.querySelector(sel);
const esc = (s) => String(s ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]);

export const CONDS = ["light", "dark", "tilted", "handwritten", "printed", "board", "screen", "crumpled", "many", "notation"];
const FEATURE_VIEW = { chat: "chat", textbook: "textbook", graph: "graph", cards: "cards", exams: "exams", "3d": "3d" };
const FEATURE_NAME = { chat: "nav.chat", textbook: "nav.textbook", graph: "nav.graph", cards: "cards.title", exams: "nav.examsSi", "3d": "a3.hubTitle" };
const FEATURE_ICON = { chat: "message-circle", textbook: "book-open", graph: "calculator", cards: "layers", exams: "clipboard-check", "3d": "box" };
const SCALE = ["overall", "tutor", "scan", "school"];
const IMPROVE = ["tutor", "textbook", "practice", "scan", "calc", "speed", "look"];

let D = null; // { api, getStudent, showView, toast, refreshXp, hasExams, startScan, renderRich, choiceHtml }
let st = null; // stanje s strežnika za trenutni profil (ali { member: false })
let owner = null;
let seq = 0;
let noteOpen = null; // del aplikacije z odprto opombo
let survey = {}; // izbrani odgovori ankete, preden jih pošlje
let quiz = null; // preizkus znanja v teku: { phase, data: { index, total, task } }
// Kartica preizkusa ostane na vrhu zaslona tudi po oddanem prvem preizkusu, do naslednjega odprtja zaslona (UX-167:
// po zadnjem odgovoru je skočila na dno, rezultat je ostal brez poti naprej).
let quizTop = false;
let toQuiz = false; // »Začni preizkus« (obvestilo, Učna pot) ali »Nadaljuj preizkus«: do kartice, ko pride sveže stanje

export function initPilot(deps) {
  D = deps;
  const view = $("#view-pilot");
  view?.addEventListener("click", onClick);
  view?.addEventListener("submit", (e) => {
    e.preventDefault(); // Enter v opombi = Shrani, v preizkusu = Oddaj
    e.target.querySelector('[data-pn="note-save"], [data-pn="quiz-send"]')?.click();
  });
  view?.addEventListener("keydown", (e) => {
    if (e.key === "Escape" && e.target.closest(".pn-note-form")) {
      const f = noteOpen;
      noteOpen = null;
      render();
      setTimeout(() => $(`[data-pn="note"][data-f="${f}"]`)?.focus());
    }
  });
}

export const pilotState = () => (st?.member && owner === D?.getStudent()?.id ? st : null);
export const isPilotMember = () => !!pilotState();

// Pet delov: kdor ima zavihek NPZ in matura, preizkusi tega, drugi 3D svet.
const features = () => ["chat", "textbook", "graph", "cards", D?.hasExams?.() ? "exams" : "3d"];

/** Naloži stanje za trenutni profil; ob prvi prijavi pokaže obvestilo. */
export async function loadPilot({ notices = true } = {}) {
  const s = D?.getStudent();
  const my = ++seq;
  if (!s) return;
  if (owner !== s.id) {
    st = null;
    survey = {};
    noteOpen = null;
    quiz = null;
    quizTop = false;
  }
  owner = s.id;
  let fresh = true;
  try {
    const r = await D.api(`/api/students/${s.id}/pilot`);
    if (my !== seq) return;
    st = r;
  } catch {
    if (my !== seq) return;
    fresh = false;
    st = st?.member ? st : { member: false };
  }
  paintMeRow();
  if (fresh || st.member) pathCard(); // brez povezave ostane kartica iz zadnjega znanega stanja
  D.onMember?.(!!st.member, !!st.opinion); // opinion: bivši član z danim dovoljenjem za objavo mnenja (preklic)
  if (!$("#view-pilot")?.hidden) render();
  if (toQuiz) toQuizCard();
  if (notices && st.member) maybeNotice();
}

function paintMeRow() {
  const row = $("#me-pilot");
  if (!row) return;
  const card = row.parentElement;
  // Bivši član pilota s shranjenimi fotografijami: vrstica za izbris (soglasje obljublja izbris »pod Pomagaj izboljšati«).
  const former = !st?.member && st?.photos?.length ? st.photos.length : 0;
  let old = $("#me-pilot-photos");
  row.hidden = !st?.member;
  card.hidden = !st?.member && !former;
  if (former) {
    if (!old) {
      old = document.createElement("div");
      old.id = "me-pilot-photos";
      old.className = "list-row pn-former";
      card.append(old);
      old.addEventListener("click", (e) => {
        if (e.target.closest("[data-pn-del-all]")) deleteAllPhotos();
      });
    }
    old.hidden = false;
    old.innerHTML = `<span class="ic">${icon("image")}</span><span class="lr-text"><b>${esc(t("pn.formerTitle"))}</b><small>${esc(t("pn.formerText", { n: former }))}</small></span>
      <button type="button" class="secondary" data-pn-del-all>${icon("trash-2")}<span>${esc(t("pn.deleteAll"))}</span></button>`;
  } else if (old) old.hidden = true;
  if (!st?.member) return;
  // Brez števca, dokler ni nič opravljeno (manj pritiska, sodelovanje je prostovoljno).
  const sub = st.done ? `<small>${esc(t("pn.meSub", { done: st.done, total: st.total }))}</small>` : "";
  row.innerHTML = `<span class="ic">${icon("sparkles")}</span><span class="lr-text"><b>${esc(t("pn.title"))}</b>${sub}</span>${icon("chevron-right")}`;
}

// Kartica »Preizkus znanja« na vrhu Učne poti (app.js pilotCard; j 1. 12. 2026, UX-118): dokler prvi preizkus ni oddan.
// Začet preizkus: odgovorjenih i od n nalog (»Nadaljuj preizkus · 5 od 12«, UX-144).
function pathCard() {
  const s = pilotState();
  const pre = quizFirst(s) ? s.quiz?.pre || {} : null;
  D.pilotCard?.(pre && (pre.started && pre.total ? { i: pre.index || 0, n: pre.total } : {}));
}

/** Učna pot (kartica preizkusa): zaslon pilota s kartico preizkusa pod glavo; začet preizkus se nadaljuje z naslednjo nalogo. */
export function openQuiz() {
  toQuiz = true;
  D.showView("pilot"); // showPilot → loadPilot: pomik in fokus šele s svežim stanjem (toQuizCard), ko se zaslon ne izriše več
}

// Po »Začni preizkus« ali »Nadaljuj preizkus«: začet preizkus (Učna pot: »Nadaljuj preizkus · 5 od 12«) se nadaljuje z
// naslednjo nalogo brez še enega dotika (UX-144), sicer fokus na »Začni preizkus«.
function toQuizCard() {
  toQuiz = false;
  const s = pilotState();
  if (!s || $("#view-pilot")?.hidden) return;
  const pre = s.quiz?.pre;
  if (quizFirst(s) && pre?.started && !pre.askHelp && !quiz) return void startQuiz("pre").then(() => setTimeout(showQuizCard, 50));
  setTimeout(showQuizCard, 50);
}

// Vrh kartice preizkusa tik pod glavo in pasicami (scroll-margin-top v feedback.css), fokus brez pomika (UX-141: gumb na
// sredini je na telefonu potisnil naslov in navodilo »Reši jih sam …« pod glavo, 390 × 844: 121 px).
// Gumb s fokusom mora biti ves nad spodnjo vrstico (WCAG 2.4.11; pregled 3: 844 × 390 ves pod njo, 360 × 740 skoraj ves):
// kadar kartica do gumba ni cela na zaslonu, gre njen vrh pod glavo le toliko, da je gumb ves viden.
function showQuizCard() {
  const card = $("#pn-quiz");
  if (!card) return;
  const el = $('[data-pn="quiz-start"], #pn-quiz-in, .choice, #pn-quiz-help-no', card);
  const sc = scroller(card);
  const port = sc ? sc.getBoundingClientRect() : { top: 0, bottom: innerHeight };
  const tab = $("#tabbar")?.getBoundingClientRect();
  const dno = Math.min(port.bottom, innerHeight, tab?.height && tab.top > port.top ? tab.top : Infinity) - 4;
  let d = card.getBoundingClientRect().top - port.top - (parseFloat(getComputedStyle(card).scrollMarginTop) || 0);
  const b = el?.getBoundingClientRect();
  if (b?.height && b.bottom - d > dno) d = b.bottom - dno;
  (sc || window).scrollBy({ top: d, behavior: "smooth" });
  el?.focus({ preventScroll: true });
}

// Najbližji prednik, ki se pomika (pogled .narrow ali okno), sicer stran.
function scroller(el) {
  for (let n = el.parentElement; n && n !== document.body; n = n.parentElement) if (n.scrollHeight > n.clientHeight && /auto|scroll/.test(getComputedStyle(n).overflowY)) return n;
  return null;
}

async function deleteAllPhotos() {
  const s = D?.getStudent();
  if (!s) return;
  try {
    st = await D.api(`/api/students/${s.id}/pilot/photos`, { method: "DELETE" });
    D.toast(t("pn.photosDeleted"), "check");
  } catch (err) {
    D.toast(err?.message || t("off.noConnection"));
  }
  paintMeRow();
  if (!$("#view-pilot")?.hidden) render();
}

// ---------- obvestila (enkrat) ----------

// Drugega preizkusa ne bo (dostop se konča prej): uvod ne obljubi meritve čez 14 dni (AUDIT-304).
const introKey = (q) => (q?.postNever ? "pn.introQuizOnce" : "pn.introQuizFirst");

// Tudi ne čez zaslon pilota (tja obvestila vodijo) in ne čez odprto Evklidovo tipkovnico (vpis v polje, tudi v preizkusu).
const busy = () =>
  document.body.classList.contains("onboarding") ||
  !$("#tour")?.hidden ||
  !$("#view-pilot")?.hidden ||
  !!document.querySelector("dialog[open]") ||
  !!document.querySelector(".lock-card, .iq, .xp-cele-card, .tk:not([hidden])");

let noticeTimer = null;
let noticeShown = false; // največ eno obvestilo na nalaganje strani (ostala počakajo na naslednje)
function maybeNotice(tries = 0) {
  clearTimeout(noticeTimer);
  if (noticeShown) return;
  const what = st?.intro ? "intro" : st?.surveyNotice ? "survey" : st?.quizNotice ? "quiz" : null;
  if (!what) return;
  // Ne čez uvodni ogled, vprašalnik zanimanj ali drugo okno: počakamo (največ nekaj minut).
  if (busy()) {
    if (tries < 40) noticeTimer = setTimeout(() => maybeNotice(tries + 1), 4000);
    return;
  }
  noticeTimer = setTimeout(() => showNotice(what), tries ? 0 : 1200);
}

function showNotice(what) {
  if (noticeShown) return;
  if (!pilotState() || busy()) return maybeNotice(1);
  // Med zamikom se je lahko zamenjal profil: obvestilo izračunamo znova iz trenutnega stanja (B4).
  what = st?.intro ? "intro" : st?.surveyNotice ? "survey" : st?.quizNotice ? "quiz" : null;
  if (!what) return;
  noticeShown = true;
  let dlg = $("#pilot-notice");
  if (!dlg) {
    dlg = document.createElement("dialog");
    dlg.id = "pilot-notice";
    dlg.className = "install-sheet pn-notice";
    dlg.setAttribute("aria-labelledby", "pn-notice-title");
    document.body.append(dlg);
    dlg.addEventListener("cancel", (e) => {
      e.preventDefault();
      closeNotice(dlg, false, true); // Nazaj, Esc: le za zdaj
    });
    dlg.addEventListener("click", (e) => {
      if (e.target === dlg) return closeNotice(dlg, false, true); // dotik ob okvirju: le za zdaj
      const b = e.target.closest("[data-pn-notice]");
      if (b) closeNotice(dlg, b.dataset.pnNotice === "go");
    });
  }
  dlg.dataset.what = what;
  const intro = what === "intro";
  const first = intro && quizFirst(st);
  dlg.dataset.first = first ? "1" : "";
  // Začet prvi preizkus (s kartice na Učni poti): gumb kot na kartici, »Nadaljuj preizkus · 3 od 12«.
  const pre = first && st.quiz?.pre?.started && st.quiz.pre.total ? st.quiz.pre : null;
  const goText = pre ? t("pn.quizContinueAt", { i: Math.min((pre.index || 0) + 1, pre.total), n: pre.total }) : t(first ? "pn.quizStart" : intro ? "pn.open" : what === "quiz" ? "pn.quizGo" : "pn.surveyGo");
  const head = { intro: ["sparkles", "pn.title"], survey: ["clipboard-check", "pn.surveyTitle"], quiz: ["target", "pn.quizTitle"] }[what];
  dlg.innerHTML = `<div class="is-box" role="document">
    <div class="is-head"><span class="pn-notice-ic">${icon(head[0])}</span><h2 id="pn-notice-title">${esc(t(head[1]))}</h2>
      <button type="button" class="ghost icon-only" data-pn-notice="x" aria-label="${esc(t("pn.later"))}" title="${esc(t("pn.later"))}">${icon("x")}</button></div>
    ${intro ? `<p>${esc(t("pn.introText"))}</p>${first ? `<p><b>${esc(t(introKey(st.quiz)))}</b></p>` : ""}<p class="muted">${esc(t("pn.introFree"))}</p><p class="muted">${esc(t(first ? "pn.introWhereQuiz" : "pn.introWhere"))}</p>` : `<p>${esc(t(what === "quiz" ? "pn.quizNotice" : "pn.surveyNotice"))}</p>`}
    <div class="pn-notice-actions">
      <button type="button" class="secondary" data-pn-notice="later">${esc(t("pn.later"))}</button>
      <button type="button" class="primary" data-pn-notice="go">${esc(goText)}</button>
    </div>
  </div>`;
  dlg.showModal();
  $('[data-pn-notice="go"]', dlg).focus();
}

// forNow: dotik ob listu, Nazaj ali Esc obvestilo zaprejo le za zdaj, brez zapisa (j 1. 12. 2026, UX-118: po nehotenem
// dotiku ob listu se ni vrnilo nikoli več); ob naslednjem odprtju aplikacije pride spet, prvi preizkus pa medtem čaka na
// vrhu Učne poti (pathCard).
function closeNotice(dlg, go, forNow = false) {
  const what = dlg.dataset.what;
  dlg.close();
  if (forNow) return;
  const s = D.getStudent();
  if (st) st[{ intro: "intro", survey: "surveyNotice", quiz: "quizNotice" }[what]] = false;
  // »Pozneje« in »Začni«: zaprto ostane zaprto (enkrat), tudi če zapis ne uspe takoj.
  if (s) D.api(`/api/students/${s.id}/pilot/seen`, { method: "POST", body: { what } }).catch(() => {});
  if (!go) return;
  // Prvi preizkus (pilot-vrstni-red.js): kartica preizkusa pod glavo, fokus na »Začni preizkus« (showQuizCard).
  if (dlg.dataset.first) return openQuiz();
  D.showView("pilot");
  const to = { survey: "#pn-survey", quiz: "#pn-quiz" }[what];
  if (to) setTimeout(() => $(to)?.scrollIntoView({ block: "start", behavior: "smooth" }), 50);
}

// ---------- zaslon »Pomagaj izboljšati Evklid« ----------

export function showPilot() {
  quizTop = false;
  // Član je zaslon pilota na tem nalaganju že odprl (kartica na Učni poti, Jaz): obvestilo, ki vodi sem, ne pride več čez
  // nalogo preizkusa (pregled 3: 1,2 s po osvežitvi se je odprlo čez »Nadaljuj preizkus« in izbrisalo vpis).
  clearTimeout(noticeTimer);
  noticeShown = true;
  render();
  loadPilot({ notices: false });
}

function render() {
  const box = $("#view-pilot .pn-body");
  if (!box) return;
  const s = pilotState();
  if (!s) {
    box.innerHTML = st && !st.member ? "" : `<p class="muted">${esc(t("common.loading"))}</p>`;
    return;
  }
  const pct = Math.round((s.done / Math.max(1, s.total)) * 100);
  const top = (quizTop ||= quizFirst(s));
  const nums = cardOrder(s, top);
  box.innerHTML = `
    <div class="card pn-top">
      <div class="pn-progress-row"><b>${esc(t("pn.progress", { done: s.done, total: s.total }))}</b><span class="pn-badge${s.badge ? " on" : ""}">${icon("badge-check")}<span>${esc(t("pn.badge"))}</span></span></div>
      <div class="pn-bar" role="progressbar" aria-valuemin="0" aria-valuemax="${s.total}" aria-valuenow="${s.done}" aria-label="${esc(t("pn.progress", { done: s.done, total: s.total }))}"><span style="width:${pct}%"></span></div>
      <p class="muted small">${esc(t(s.badge ? "pn.badgeOn" : "pn.badgeOff"))}</p>
      <p class="muted small">${esc(t(s.photo.allowed ? "pn.privacyPhoto" : "pn.privacy"))}</p>
    </div>
    ${(top ? [quizCard, scanCard, featureCard, flagCard, surveyCard] : [scanCard, featureCard, flagCard, surveyCard, quizCard]).map((card) => card(s, nums)).join("\n    ")}`;
  hydrateIcons(box);
  // Evklidova tipkovnica kot v Vadnici (pad.js): številke z ulomkom a/b, Enter odda (UX-143: odprla se je na črkah).
  const inp = $("#pn-quiz-in");
  if (inp) configureKeyboard(inp, { math: true, layers: ["num", "abc", "fx", "sym"], start: "num", enter: "check", enterText: t("pn.quizSend") });
}

// Datum odprtja: v slovenščini »v petek, 13. novembra« (tožilnik dneva, rodilnik meseca; B4 P2-7), drugod Intl.
const SL_DAY = ["nedeljo", "ponedeljek", "torek", "sredo", "četrtek", "petek", "soboto"];
export function whenText(iso, lang = currentLang()) {
  const d = new Date(iso);
  if (lang === "sl") return `v ${SL_DAY[d.getDay()]}, ${d.getDate()}. ${SL_MONTH[d.getMonth()]}`;
  return d.toLocaleDateString(locale(), { weekday: "long", day: "numeric", month: "long" });
}

const head = (n, ic, title, text, done) =>
  `<div class="pn-head"><span class="pn-num${done ? " done" : ""}" aria-hidden="true">${done ? icon("check") : n}</span><div><h2>${esc(title)}</h2>${text ? `<p class="muted">${esc(text)}</p>` : ""}</div></div>`;

function scanCard(s, nums = cardOrder(s)) {
  const n = Object.keys(s.scans).length;
  const rows = CONDS.map((c) => {
    const r = s.scans[c];
    const status = r ? `<small class="pn-status ${r.ok ? "ok" : "bad"}">${icon(r.ok ? "circle-check" : "circle-x")}${esc(t(r.ok ? "pn.ok" : "pn.bad"))}${r.photo ? ` · ${icon("image")}${esc(t("pn.photoSaved"))}` : ""}</small>` : "";
    return `<li class="pn-row">
      <span class="pn-row-text"><b>${esc(t(`pn.cond.${c}`))}</b>${status}</span>
      <span class="pn-row-btns">
        ${r?.photo ? `<button type="button" class="ghost icon-only" data-pn="photo-del" data-cond="${c}" aria-label="${esc(t("pn.photoDelete"))}" title="${esc(t("pn.photoDelete"))}">${icon("trash-2")}</button>` : ""}
        <button type="button" class="${r ? "secondary" : "primary"}" data-pn="scan" data-cond="${c}">${icon("scan-line")}<span>${esc(t(r ? "pn.again" : "pn.scanBtn"))}</span></button>
      </span>
    </li>`;
  }).join("");
  return `<section class="card pn-card">${head(nums.scan, "scan-line", `${t("pn.scanTitle")} (${n}/${CONDS.length})`, t("pn.scanText"), n >= CONDS.length)}<ul class="pn-list">${rows}</ul></section>`;
}

function featureCard(s, nums = cardOrder(s)) {
  const list = features();
  const n = list.filter((f) => s.features[f]).length;
  const rows = list.map((f) => {
    const r = s.features[f];
    const open = noteOpen === f;
    return `<li class="pn-row pn-feat">
      <span class="pn-row-text"><b>${icon(FEATURE_ICON[f])}${esc(t(FEATURE_NAME[f]))}</b><small class="muted">${esc(t(`pn.fd.${f}`))}</small></span>
      <span class="pn-row-btns">
        <button type="button" class="secondary" data-pn="open" data-f="${f}">${icon("external-link")}<span>${esc(t("pn.openBtn"))}</span></button>
        <span class="pn-yn" role="group" aria-label="${esc(t(FEATURE_NAME[f]))}">
          <button type="button" data-pn="works" data-f="${f}" aria-pressed="${r?.ok === true}">${icon("check")}<span>${esc(t("pn.works"))}</span></button>
          <button type="button" data-pn="broken" data-f="${f}" aria-pressed="${r?.ok === false}">${icon("x")}<span>${esc(t("pn.broken"))}</span></button>
        </span>
      </span>
      ${r && !open ? `<button type="button" class="text-btn pn-add-note" data-pn="note" data-f="${f}">${esc(t("pn.addNote"))}</button>` : ""}
      ${open ? `<form class="pn-note-form" data-f="${f}"><label class="sr-only" for="pn-note-${f}">${esc(t("pn.note"))}</label><input id="pn-note-${f}" type="text" maxlength="300" placeholder="${esc(t("pn.featNotePh"))}"><button type="button" class="primary" data-pn="note-save" data-f="${f}">${esc(t("common.save"))}</button></form>` : ""}
    </li>`;
  }).join("");
  return `<section class="card pn-card">${head(nums.feature, "box", `${t("pn.featTitle")} (${n}/${list.length})`, t("pn.featText"), n >= list.length)}<ul class="pn-list">${rows}</ul></section>`;
}

function flagCard(s, nums = cardOrder(s)) {
  return `<section class="card pn-card">${head(nums.flag, "flag", t("pn.flagTitle"), t("pn.flagText"), s.flag)}
    <div class="pn-actions">
      <button type="button" class="secondary" data-pn="flag-show">${icon("flag")}<span>${esc(t("pn.flagShow"))}</span></button>
      ${s.flag ? "" : `<button type="button" class="primary" data-pn="flag-ok">${icon("check")}<span>${esc(t("pn.flagOk"))}</span></button>`}
    </div></section>`;
}

function surveyCard(s, nums = cardOrder(s)) {
  const date = whenText(s.surveyOpensAt);
  let body;
  if (s.survey) body = `<p class="pn-status ok">${icon("circle-check")}${esc(t("pn.surveyDone"))}</p>`;
  else if (!s.surveyOpen) body = `<p class="muted">${esc(t("pn.surveyWait", { date }))}</p>`;
  else
    body = `<p class="muted small">${esc(t("pn.scale"))}</p>
      ${SCALE.map(
        (q) => `<fieldset class="pn-q"><legend>${esc(t(`pn.q.${q}`))}</legend><div class="pn-scale">${[1, 2, 3, 4, 5]
          .map((v) => `<button type="button" data-pn="ans" data-q="${q}" data-v="${v}" aria-pressed="${survey[q] === v}">${v}</button>`)
          .join("")}</div></fieldset>`,
      ).join("")}
      <fieldset class="pn-q"><legend>${esc(t("pn.q.improve"))}</legend><div class="pn-choices">${IMPROVE.map(
        (k) => `<button type="button" data-pn="imp" data-v="${k}" aria-pressed="${survey.improve === k}">${esc(t(`pn.i.${k}`))}</button>`,
      ).join("")}</div></fieldset>
      <p class="pn-err" role="alert" hidden></p>
      <button type="button" class="primary" data-pn="survey">${esc(t("pn.send"))}</button>`;
  return `<section class="card pn-card" id="pn-survey">${head(nums.survey, "clipboard-check", t("pn.surveyTitle"), s.survey || !s.surveyOpen ? "" : t("pn.surveyText"), s.survey)}${body}</section>`;
}

// Preizkus znanja (N-10): 12 nalog iz sklopov kataloga mature MAT na začetku in čez 14 dni vzporedna oblika (druga
// števila, ista snov). Brez ocene in brez povratne informacije pri
// posamezni nalogi (meri, ne uči); na koncu število pravilnih. »Ne vem« je vedno na voljo. Po zadnji nalogi vprašanje
// »Si pri kateri nalogi uporabil pomoč?« (Da / Ne); preizkus se konča (rezultat, XP) šele z odgovorom.
function quizCard(s, nums = cardOrder(s)) {
  const q = s.quiz || { pre: {}, post: {} };
  const both = q.pre.done && q.post.done;
  const ask = ["post", "pre"].find((p) => q[p].askHelp);
  const last = q.postUntil ? t("pn.quizWaitLast", { date: whenText(q.postUntil) }) : ""; // dostop se konča kmalu po odprtju
  let body;
  if (ask && !quiz?.data?.task) {
    body = `<p id="pn-quiz-help-q">${esc(t("pn.quizHelpQ"))}</p>
      <div class="pn-actions" role="group" aria-labelledby="pn-quiz-help-q"><button type="button" class="secondary" id="pn-quiz-help-no" data-pn="quiz-help" data-phase="${ask}" data-help="no">${esc(t("pn.quizHelpNo"))}</button><button type="button" class="secondary" data-pn="quiz-help" data-phase="${ask}" data-help="yes">${esc(t("pn.quizHelpYes"))}</button></div>`;
  } else if (quiz?.data?.task) {
    const tk = quiz.data.task;
    // Pri pilotnih nalogah enota ni obvezna (strežnik jo doda, server/pilot/pilot-ucinek.js): namig je samo rezultat.
    const ph = tk.inputHint || t("task.phResult");
    const input =
      tk.answerType === "choice"
        ? `<div class="choices${tk.options.some((o) => String(o).length > 20) ? " one-col" : ""}">${tk.options.map((o, i) => `<button type="button" class="choice" data-pn="quiz-choice" data-i="${i}">${D.choiceHtml?.(tk, o) ?? esc(o)}</button>`).join("")}</div>`
        : `<form class="answer-row pn-quiz-form"><label class="sr-only" for="pn-quiz-in">${esc(ph)}</label><input id="pn-quiz-in" autocomplete="off" autocapitalize="off" spellcheck="false" inputmode="${tk.answerType === "number" && !tk.hasUnit ? "decimal" : "text"}" placeholder="${esc(ph)}"><button type="button" class="primary" data-pn="quiz-send">${esc(t("pn.quizSend"))}</button></form>`;
    // .pn-quiz-task: tipkovnica (tipkovnica.js pokaziNalogo) drži besedilo, polje in »Tega še ne znam« nad seboj (UX-143).
    body = `<div class="pn-quiz-task"><p class="muted small" aria-live="polite">${esc(t("pn.quizCount", { i: quiz.data.index + 1, n: quiz.data.total }))}</p>
      <div class="task-text"${tk.textLang ? ` lang="${tk.textLang}"` : ""}>${D.renderRich ? D.renderRich(tk.text) : esc(tk.text)}</div>
      ${input}
      <p class="pn-err" role="alert" hidden></p>
      <div class="pn-actions"><button type="button" class="secondary" data-pn="quiz-skip">${icon("circle-help")}<span>${esc(t("pretest.dontKnow"))}</span></button></div></div>`;
  } else if (both) body = `<p class="pn-status ok">${icon("circle-check")}${esc(t("pn.quizPostDone", { pre: q.pre.score, post: q.post.score, total: q.post.total }))}</p>`;
  else if (q.pre.done && !q.postOpen) {
    const date = whenText(q.postOpensAt);
    // Pravkar oddan prvi preizkus (kartica je še na vrhu, UX-167): naslednji korak je vadba na Učni poti.
    const next = quizTop && !quizFirst(s) ? `<div class="pn-actions"><button type="button" class="primary big" data-pn="to-path">${esc(t("result.toPath"))}</button></div>` : "";
    body = `<p class="pn-status ok">${icon("circle-check")}${esc(t("pn.quizPreDone", { score: q.pre.score, total: q.pre.total }))}</p><p class="muted">${esc(q.postNever ? t("pn.quizNever") : `${t("pn.quizWait", { date })} ${last}`)}</p>${next}`;
  } else if (s.quizNone) body = `<p class="muted">${esc(t("pn.quizNone"))}</p>`;
  else {
    const phase = q.pre.done ? "post" : "pre";
    const started = q[phase].started;
    const firstNote = phase === "pre" && !started && quizFirst(s) ? `<p><b>${esc(t(introKey(q)))}</b></p>` : "";
    const end = phase === "post" ? last : q.postNever ? t("pn.quizNever") : "";
    body = `${firstNote}${end ? `<p class="muted">${esc(end)}</p>` : ""}<div class="pn-actions"><button type="button" class="primary" data-pn="quiz-start" data-phase="${phase}">${icon("target")}<span>${esc(t(started ? "pn.quizContinue" : phase === "post" ? "pn.quizPost" : "pn.quizStart"))}</span></button></div>`;
  }
  return `<section class="card pn-card" id="pn-quiz">${head(nums.quiz, "target", t("pn.quizTitle"), both ? "" : t(q.postNever ? "pn.quizTextOnce" : "pn.quizText"), both)}${body}</section>`;
}

async function quizSend(answer, skip = false) {
  const err = $("#pn-quiz .pn-err");
  const btns = [...document.querySelectorAll('#pn-quiz [data-pn^="quiz-"]')];
  btns.forEach((b) => (b.disabled = true));
  try {
    const body = { phase: quiz.phase, index: quiz.data.index, ...(skip ? { skip: true } : { answer }) };
    const r = await D.api(`/api/students/${D.getStudent().id}/pilot/quiz/answer`, { method: "POST", body });
    quiz = r.run?.done ? null : { phase: quiz.phase, data: r.run };
    applied(r, { quiet: true });
    setTimeout(() => ($("#pn-quiz-in") || $("#pn-quiz .choice") || $("#pn-quiz-help-no"))?.focus?.());
  } catch (e) {
    btns.forEach((b) => (b.disabled = false));
    // Napaka v zapisu (manjka enota, ni število): popravi in oddaj znova; ne šteje kot odgovor.
    if (e?.body?.retry && err) {
      err.textContent = e.body.code ? t(e.body.code, e.body.params || {}) : e.body.message || "";
      err.hidden = false;
      return $("#pn-quiz-in")?.focus();
    }
    // Stara naloga (drug zavihek): naloži trenutno.
    if (e?.status === 409 && quiz) return startQuiz(quiz.phase);
    D.toast(e?.message || t("off.noConnection"));
  }
}

// Odgovor na vprašanje o pomoči konča preizkus (strežnik shrani rezultat in da XP).
async function quizHelp(phase, help) {
  const btns = [...document.querySelectorAll('#pn-quiz [data-pn="quiz-help"]')];
  btns.forEach((b) => (b.disabled = true));
  try {
    const r = await D.api(`/api/students/${D.getStudent().id}/pilot/quiz/help`, { method: "POST", body: { phase, help } });
    quiz = null;
    applied(r, { quiet: true });
  } catch (e) {
    btns.forEach((b) => (b.disabled = false));
    // 409: preizkus je že končan (drug zavihek): naloži stanje znova.
    if (e?.status === 409) {
      quiz = null;
      return loadPilot({ notices: false });
    }
    return D.toast(e?.message || t("off.noConnection"));
  }
  // Fokus na rezultat (bralnik zaslona ga prebere).
  setTimeout(() => {
    const el = $("#pn-quiz .pn-status");
    if (!el) return;
    el.tabIndex = -1;
    el.focus();
  });
}

async function startQuiz(phase) {
  const id = D.getStudent().id; // profil, ki je preizkus začel (med zahtevo se lahko zamenja)
  try {
    const r = await D.api(`/api/students/${id}/pilot/quiz`, { method: "POST", body: { phase } });
    if (D.getStudent()?.id !== id) return;
    quiz = r.run?.done ? null : { phase, data: r.run };
    // Začet prvi preizkus zapiše uvodno obvestilo kot videno (j 2. 12. 2026): kartica na Učni poti ga vodi do konca,
    // obvestilo ob vsakem odprtju bi bilo odveč. Enako kot »Pozneje« (closeNotice), tudi če zapis ne uspe takoj.
    if (phase === "pre" && st?.intro) {
      st.intro = false;
      D.api(`/api/students/${id}/pilot/seen`, { method: "POST", body: { what: "intro" } }).catch(() => {});
    }
  } catch (e) {
    if (e?.body?.unavailable && st) {
      st.quizNone = true;
      pathCard();
    }
    else D.toast(e?.message || t("off.noConnection"));
  }
  render();
  setTimeout(() => ($("#pn-quiz-in") || $("#pn-quiz .choice") || $("#pn-quiz-help-no"))?.focus());
}

// Odgovor strežnika: novo stanje, nagrada (toast z XP), osvežitev zvezdic.
function applied(r, { quiet = false } = {}) {
  st = r;
  paintMeRow();
  pathCard(); // po oddanem prvem preizkusu kartice na Učni poti ni več
  if (r.gained) {
    D.toast(t("pn.thanks", { n: r.gained }), "star");
    D.refreshXp?.();
  } else if (!quiet) D.toast(t("pn.thanksNoXp"), "check");
  if (!$("#view-pilot")?.hidden) render();
}

const post = (path, body) => D.api(`/api/students/${D.getStudent().id}/pilot/${path}`, { method: "POST", body });

async function onClick(e) {
  const b = e.target.closest("[data-pn]");
  if (!b) return;
  const s = pilotState();
  if (!s) return;
  const act = b.dataset.pn;
  const f = b.dataset.f;
  const keep = (sel) => setTimeout(() => $(sel)?.focus());
  try {
    if (act === "scan") return D.startScan(b.dataset.cond);
    if (act === "quiz-start") return startQuiz(b.dataset.phase);
    if (act === "quiz-choice") return quizSend(b.dataset.i);
    if (act === "quiz-skip") return quizSend(null, true);
    if (act === "quiz-help") return quizHelp(b.dataset.phase, b.dataset.help);
    if (act === "to-path") return D.showView("path");
    if (act === "quiz-send") {
      const v = $("#pn-quiz-in")?.value.trim();
      if (!v) {
        const err = $("#pn-quiz .pn-err");
        err.textContent = t("chk.empty");
        err.hidden = false;
        return $("#pn-quiz-in")?.focus();
      }
      return quizSend(v);
    }
    if (act === "photo-del") {
      const r = await D.api(`/api/students/${D.getStudent().id}/pilot/scan/${b.dataset.cond}/photo`, { method: "DELETE" });
      D.toast(t("pn.photoDeleted"), "check");
      applied(r, { quiet: true });
      return keep(`[data-pn="scan"][data-cond="${b.dataset.cond}"]`);
    }
    if (act === "open") return D.showView(FEATURE_VIEW[f]);
    if (act === "works" || act === "broken") {
      const ok = act === "works";
      if (s.features[f]?.ok === ok) return;
      const r = await post("feature", { feature: f, ok });
      noteOpen = ok ? (noteOpen === f ? null : noteOpen) : f; // »Ne deluje«: polje za opombo se odpre samo
      applied(r);
      return keep(ok ? `[data-pn="works"][data-f="${f}"]` : `#pn-note-${f}`);
    }
    if (act === "note") {
      noteOpen = f;
      render();
      return keep(`#pn-note-${f}`);
    }
    if (act === "note-save") {
      const note = $(`#pn-note-${f}`)?.value.trim();
      noteOpen = null;
      if (note) applied(await post("feature", { feature: f, note }));
      else render();
      return keep(`[data-pn="note"][data-f="${f}"]`);
    }
    if (act === "flag-show") return showFlag();
    if (act === "flag-ok") {
      applied(await post("flag", {}));
      return keep('[data-pn="flag-show"]');
    }
    if (act === "ans" || act === "imp") {
      if (act === "ans") survey[b.dataset.q] = Number(b.dataset.v);
      else survey.improve = b.dataset.v;
      const group = b.parentElement;
      group.querySelectorAll("button").forEach((x) => x.setAttribute("aria-pressed", String(x === b)));
      return;
    }
    if (act === "survey") {
      const err = $("#pn-survey .pn-err");
      if (SCALE.some((q) => !survey[q]) || !survey.improve) {
        err.textContent = t("pn.surveyNeed");
        err.hidden = false;
        return;
      }
      const { improve, ...answers } = survey;
      applied(await post("survey", { answers, improve }));
      survey = {};
      return keep("#pn-survey");
    }
  } catch (err) {
    D.toast(err?.message || t("off.noConnection"));
  }
}

// Zastavica je v glavi Inštruktorja: odpremo klepet in jo za trenutek poudarimo.
function showFlag() {
  D.showView("chat");
  const btn = $("#chat-bug");
  if (!btn || btn.hidden) return;
  btn.classList.add("pn-spot");
  btn.focus();
  D.toast(t("pn.flagHere"), "flag");
  setTimeout(() => btn.classList.remove("pn-spot"), 4000);
}

// ---------- ocena branja na zaslonu Skeniraj (public/scan/scan.js) ----------

/** Podatki za kartico ocene pri skeniranju (ali null, če profil ni v pilotu). */
export function scanTask(cond) {
  const s = pilotState();
  if (!s || !CONDS.includes(cond)) return null;
  return {
    cond,
    title: t("pn.rateTitle", { cond: t(`pn.cond.${cond}`) }),
    photo: s.photo,
    async rate({ ok, note, image, consent, problems }) {
      const body = { cond, ok };
      if (note) body.note = note;
      // Fotografija in prepis samo ob kljukici (strežnik prepis brez fotografije zavrže).
      if (consent && image && s.photo.allowed) Object.assign(body, { image, consent: true, problems, lang: currentLang() });
      applied(await post("scan", body));
      D.showView("pilot");
      setTimeout(() => $(`[data-pn="scan"][data-cond="${cond}"]`)?.focus(), 50);
    },
  };
}

// ---------- Račun: potrditev imetnika (geslo računa ali koda na e-pošto pri računu brez gesla) ----------

/** Polje za potrditev imetnika: geslo računa, pri računu brez gesla (Apple) pa koda, poslana na e-naslov. */
export function proofHtml(id, hasPw = true) {
  if (hasPw) return `<label for="${id}">${esc(t("starsi.privPw"))}</label><input id="${id}" type="password" autocomplete="current-password">`;
  return `<p class="muted small">${esc(t("starsi.codeNote"))}</p>
    <button type="button" class="secondary" data-proof-send>${icon("send")}<span>${esc(t("starsi.codeSend"))}</span></button>
    <label for="${id}">${esc(t("starsi.codeLabel"))}</label><input id="${id}" inputmode="numeric" autocomplete="one-time-code" maxlength="6">`;
}
export const proofBody = (root, id, hasPw = true) => {
  const v = root.querySelector(`#${id}`)?.value.trim() || "";
  return hasPw ? { password: v } : { code: v };
};
/** Gumb »Pošlji kodo na e-pošto« (enkrat na element). */
export function wireProof(root, { api, toast }) {
  if (!root || root.dataset.proofWired) return;
  root.dataset.proofWired = "1";
  root.addEventListener("click", async (e) => {
    const b = e.target.closest("[data-proof-send]");
    if (!b) return;
    b.disabled = true;
    try {
      await api("/api/account/owner-code", { method: "POST" });
      toast(t("starsi.codeSent"), "check");
    } catch (err) {
      toast(err?.message || t("off.noConnection"));
    } finally {
      b.disabled = false;
    }
  });
}

// ---------- Račun: starš vidi pilot in shranjene fotografije vsakega profila ----------

/** V seznamu profilov (Račun) pri vsakem profilu: »V pilotu«, število shranjenih fotografij in »Izbriši fotografije«.
 *  Podatki so v acc.children[].pilot (brez zahtev na profil, ki je lahko zaklenjen z geslom). */
export function paintAccountPilot(list, children, { api, toast, hasPassword = true }) {
  if (!list) return;
  wireProof(list, { api, toast });
  for (const c of children || []) {
    const el = list.querySelector(`[data-pn-acc="${c.id}"]`);
    if (!el) continue;
    const paint = (r) => {
      const photos = r?.photos || 0;
      el.hidden = !r?.member && !photos;
      if (el.hidden) return (el.innerHTML = "");
      el.innerHTML = `${r.member ? `<span class="pill">${icon("sparkles")}${esc(t("pn.accIn"))}</span>` : ""}
        ${photos ? `<span class="muted small">${esc(t("pn.accPhotos", { n: photos }))}</span>
        <button type="button" class="secondary" data-pn-acc-del>${icon("trash-2")}<span>${esc(t("pn.deleteAll"))}</span></button>
        <form method="post" class="form pn-acc-proof" hidden novalidate>${proofHtml(`pn-acc-pw-${c.id}`, hasPassword)}<p class="form-error" role="alert" hidden></p>
          <button type="submit" class="primary">${icon("trash-2")}<span>${esc(t("pn.deleteAll"))}</span></button></form>` : ""}`;
      // Izbris z geslom računa (ali kodo): prvi klik odpre polje, oddaja izbriše (A4 P1-1).
      const form = el.querySelector(".pn-acc-proof");
      el.querySelector("[data-pn-acc-del]")?.addEventListener("click", (e) => {
        e.currentTarget.hidden = true;
        form.hidden = false;
        form.querySelector("input")?.focus();
      });
      form?.addEventListener("submit", async (e) => {
        e.preventDefault();
        const b = form.querySelector("button[type=submit]");
        const err = form.querySelector(".form-error");
        b.disabled = true;
        try {
          paint(await api(`/api/account/pilot-photos/${c.id}`, { method: "DELETE", body: proofBody(form, `pn-acc-pw-${c.id}`, hasPassword) }));
          toast(t("pn.photosDeleted"), "check");
        } catch (ex) {
          err.textContent = ex?.message || t("off.noConnection");
          err.hidden = false;
          b.disabled = false;
        }
      });
    };
    paint(c.pilot);
  }
}

// ---------- skrbnik: vsote brez imen (Račun → »Pilot: naloge članov«) ----------

// Merjenje učinka: povprečje pred in po (isti učenci), po obliki, vrstnem redu in sklopih kataloga; odgovori o plačilu;
// pod pragom »Premalo odgovorov«.
function impactHtml(im, { pc, few }) {
  if (!im) return "";
  const q = im.quiz;
  const w = im.wtp;
  const pp = (d) => (d == null ? "–" : `${d >= 0 ? "+" : "−"}${Math.round(Math.abs(d) * 100)}`);
  const dist = (o, keys) => keys.filter((k) => o?.[k]).map((k) => `${t(WTP_KEY[k])} ${o[k]}`).join(", ") || "–";
  const forms = Object.entries(q.byForm || {}).filter(([, v]) => v).map(([f, v]) => `<li>${esc(t("pilot.n.quizForm", { form: f, n: v.n, avg: pc(v.avg) }))}</li>`).join("");
  const orders = Object.entries(q.byOrder || {}).filter(([, v]) => v).map(([k, v]) => `<li>${esc(t("pilot.n.quizOrder", { a: k[0], b: k[1], n: v.n, pre: pc(v.pre), post: pc(v.post), diff: pp(v.diff) }))}</li>`).join("");
  const slots = q.slots
    ? `<div class="pilot-scroll"><table class="table pilot-table"><thead><tr><th scope="col">${esc(t("pilot.n.quizSlot"))}</th><th scope="col">${esc(t("pilot.n.quizBefore"))}</th><th scope="col">${esc(t("pilot.n.quizAfter"))}</th></tr></thead>
      <tbody>${q.slots.map((sl) => `<tr><td lang="sl">${esc(sl.sklop)}</td><td>${pc(sl.pre)}</td><td>${pc(sl.post)}</td></tr>`).join("")}</tbody></table></div>`
    : "";
  const c = q.concept;
  const ci = (o) => (o.ci95 ? `${pc(o.ci95[0])}–${pc(o.ci95[1])}` : "–");
  const conceptRow = (key, o) =>
    o.hidden
      ? `<tr><th scope="row">${esc(t(key))}</th><td colspan="5" class="muted">${esc(t("pilot.n.quizHiddenRow", { n: o.candidates }))}</td></tr>`
      : `<tr><th scope="row">${esc(t(key))}</th><td>${o.candidates}</td><td>${o.n}</td><td>${o.improved}</td><td>${pc(o.share)}</td><td>${ci(o)}</td></tr>`;
  const concept = c
    ? `<p>${esc(t("pilot.n.quizMain", { n: c.candidates, gap: c.gapDays ?? "–" }))}</p>
      <p class="muted small">${esc(t("pilot.n.quizHelped", { n: q.helped, auto: q.helpedAuto, self: q.helpedSelf, pre: q.helpedPre }))}</p>
      <div class="pilot-scroll"><table class="table pilot-table"><thead><tr><th scope="col">${esc(t("pilot.n.quizConcept"))}</th><th scope="col">${esc(t("pilot.n.quizCandidates"))}</th><th scope="col">${esc(t("pilot.n.quizWrongFirst"))}</th><th scope="col">${esc(t("pilot.n.quizRightLater"))}</th><th scope="col">${esc(t("pilot.n.quizShare"))}</th><th scope="col">${esc(t("pilot.n.quizInterval"))}</th></tr></thead>
      <tbody>${conceptRow("pilot.n.quizPracticed", c.practiced)}${conceptRow("pilot.n.quizNotPracticed", c.notPracticed)}${conceptRow("pilot.n.quizAll", c.all)}</tbody></table></div>
      <p class="muted small">${esc(t("pilot.n.quizConceptNote"))}</p>`
    : "";
  // Končali (vsi) so v vrstici poteka; seznam pod njo šteje samo prikazano analizo (zaprti paketi), iz katere so
  // povprečja, razlika in interval (AUDIT-201). Interval je za skupno razliko vseh parov; povprečje obeh vrstnih redov
  // je v svoji vrstici, ne v isti kot interval.
  return `<h3>${esc(t("pilot.n.quiz"))}</h3>
    <p>${esc(t("pilot.n.quizFunnel", { invited: q.invited ?? "–", started: q.started, pre: q.nPre, paired: q.nPaired, dropped: q.dropped, days: q.dropDays, waiting: q.waiting }))}${q.cutByEnd != null ? ` ${esc(t("pilot.n.quizCutByEnd", { n: q.cutByEnd }))}` : ""}</p>
    ${q.flowLevel > 0 ? `<p class="muted small">${esc(t("pilot.n.quizFlowHidden"))}</p>` : ""}
    ${concept}
    <ul class="pilot-sum"><li>${esc(t("pilot.n.quizPre", { n: q.shownPre ?? "–", avg: pc(q.pre) }))}</li>
      <li>${esc(t("pilot.n.quizPaired", { n: q.shownPaired ?? "–", pre: pc(q.pairedPre), post: pc(q.pairedPost), diff: pp(q.diff) }))}</li>${forms}${orders}
      ${q.ci95 ? `<li>${esc(t("pilot.n.quizCiPooled", { lo: pp(q.ci95[0]), hi: pp(q.ci95[1]) }))}</li>` : ""}
      ${q.diffBalanced != null ? `<li>${esc(t("pilot.n.quizBalanced", { bal: pp(q.diffBalanced) }))}</li>` : ""}
      ${q.diffBalanced == null && q.shownPaired ? `<li>${esc(t("pilot.n.quizBalancedNA"))}</li>` : ""}</ul>
    ${slots}
    ${q.pairedPre != null ? `<p class="muted small">${esc(t("pilot.n.quizNote"))}</p>` : ""}
    ${q.pairedPre == null ? `<p class="muted small">${few}</p>` : ""}
    ${q.allSkip ? `<p class="muted small">${esc(t("pilot.n.quizSkip", { n: q.allSkip }))}</p>` : ""}
    <h3>${esc(t("pilot.n.wtp"))} (${w.n})</h3>
    ${w.pay ? `<ul class="pilot-sum"><li>${esc(t("pilot.n.wtpPay"))}: ${esc(dist(w.pay, WTP_PAY))}</li><li>${esc(t("pilot.n.wtpAmount"))}: ${esc(dist(w.amount, WTP_AMOUNT))}</li></ul>` : `<p class="muted">${esc(t("pilot.n.few", { n: w.min ?? 5 }))}</p>`}`;
}

// Meritve pilota (N-09): vrnitev, samostojnost, strošek AI na učenca in napake po temah, vse šele od praga (5) učencev.
function meritveHtml(m, { pc }) {
  if (!m) return "";
  const date = m.asOf ? new Date(`${m.asOf}T00:00:00Z`).toLocaleDateString(locale(), { day: "numeric", month: "numeric", year: "numeric", timeZone: "UTC" }) : "–";
  const head = `<h3>${esc(t("pilot.n.metrics", { n: m.n, date }))}</h3>`;
  if (m.few) return `${head}<p class="muted">${esc(t("pilot.n.few", { n: m.min }))}</p>`;
  const eur = (x) => (x == null ? "–" : Number(x).toLocaleString(locale(), { style: "currency", currency: "EUR", minimumFractionDigits: 2, maximumFractionDigits: 3 }));
  const ret = Object.entries(m.retention)
    .map(([k, v]) => `<li>${esc(t("pilot.n.ret", { d: k.slice(1), pct: pc(v.pct), a: v.returned ?? "–", b: v.eligible }))}</li>`)
    .join("");
  const i = m.independence;
  const ai = m.ai ? `<li>${esc(t("pilot.n.ai", { avg: eur(m.ai.eurPerStudentMonth), median: eur(m.ai.medianEurPerStudentMonth), users: m.ai.users, n: m.ai.students }))}</li>` : "";
  const errs = m.errors.length
    ? `<h4>${esc(t("pilot.n.errors"))}</h4><div class="pilot-scroll"><table class="table pilot-table"><thead><tr><th scope="col">${esc(t("pilot.n.topic"))}</th><th scope="col">${esc(t("pilot.n.students"))}</th><th scope="col">${esc(t("pilot.n.tasks"))}</th><th scope="col">${esc(t("pilot.n.wrong"))}</th></tr></thead>
      <tbody>${m.errors.map((e) => `<tr><td>${esc(e.topic)}</td><td>${e.students}</td><td>${e.tasks}</td><td>${pc(e.wrongPct)}</td></tr>`).join("")}</tbody></table></div>`
    : "";
  return `${head}<ul class="pilot-sum">${ret}<li>${esc(t("pilot.n.indep", { pct: pc(i.pct), a: i.independent ?? "–", b: i.tasks ?? "–", n: i.students }))}</li>${ai}</ul>${errs}
    ${m.hiddenTopics ? `<p class="muted small">${esc(t("pilot.n.hiddenTopics", { n: m.hiddenTopics, min: m.min }))}</p>` : ""}`;
}

export async function renderPilotAdmin(box, { api, toast }) {
  if (!box) return;
  let r;
  try {
    r = await api("/api/admin/pilot-naloge");
  } catch (err) {
    box.innerHTML = `<p class="muted">${esc(err.message)}</p>`;
    return;
  }
  const pc = (x) => (x == null ? "–" : Number(x).toLocaleString(locale(), { style: "percent", maximumFractionDigits: 0 }));
  const th = (k) => `<th scope="col">${esc(t(k))}</th>`;
  const cond = (c) => t(`pn.cond.${c}`);
  const feat = (f) => t(FEATURE_NAME[f] || f);
  const few = esc(t("pilot.n.few", { n: r.minGroup ?? 3 }));
  const num = (x) => (x == null ? "–" : x);
  box.innerHTML = `
    <p>${esc(t("pilot.n.sum", { members: r.members, photos: r.photos, survey: r.survey.n }))}</p>
    <p class="muted small">${esc(t("pilot.n.realOnly"))}</p>
    <h3>${esc(t("pilot.n.scan"))}</h3>
    <div class="pilot-scroll"><table class="table pilot-table"><thead><tr>${th("pilot.n.cond")}${th("pilot.n.n")}${th("pilot.n.ok")}${th("pilot.n.rate")}</tr></thead>
      <tbody>${r.scans.map((s) => `<tr><td>${esc(cond(s.cond))}</td><td>${s.n}</td><td>${num(s.ok)}</td><td>${pc(s.rate)}</td></tr>`).join("")}</tbody></table></div>
    <p class="muted small">${few} ${esc(t("pilot.n.blocks", { n: r.minGroup ?? 3 }))}</p>
    <h3>${esc(t("pilot.n.feat"))}</h3>
    <div class="pilot-scroll"><table class="table pilot-table"><thead><tr>${th("pilot.n.feature")}${th("pilot.n.n")}${th("pilot.n.bad")}</tr></thead>
      <tbody>${r.features.map((f) => `<tr><td>${esc(feat(f.feature))}</td><td>${f.n}</td><td>${num(f.bad)}</td></tr>`).join("")}</tbody></table></div>
    <h3>${esc(t("pilot.n.survey"))} (${r.survey.n})</h3>
    ${r.survey.hidden ? `<p class="muted">${few}</p>` : `<ul class="pilot-sum">${SCALE.map((q) => `<li><b>${r.survey.avg[q] == null ? "–" : Number(r.survey.avg[q]).toLocaleString(locale())}</b> ${esc(t(`pn.q.${q}`))}</li>`).join("")}
      <li>${esc(t("pilot.n.improve"))}: ${esc(IMPROVE.filter((k) => r.survey.improve?.[k]).map((k) => `${t(`pn.i.${k}`)} ${r.survey.improve[k]}`).join(", ") || "–")}</li></ul>`}
    ${meritveHtml(r.meritve, { pc })}
    ${impactHtml(r.impact, { pc, few })}
    ${r.notesHidden ? `<h3>${esc(t("pilot.n.notes"))}</h3><p class="muted">${few}</p>` : ""}
    ${r.notes.length ? `<h3>${esc(t("pilot.n.notes"))}</h3><ul class="pn-admin-notes">${r.notes.map((n) => `<li><small class="muted">${esc(n.kind === "scan" ? cond(n.what) : feat(n.what))} · ${esc(t(n.kind === "scan" ? (n.ok ? "pn.ok" : "pn.bad") : n.ok ? "pn.works" : "pn.broken"))}</small><br>${esc(n.note)}</li>`).join("")}</ul>` : ""}
    ${r.photoList.length ? `<h3>${esc(t("pilot.n.photosH"))}</h3><ul class="pn-admin-photos">${r.photoList.map((p) => `<li><a href="/api/admin/pilot-naloge/foto/${p.id}">${icon("image")} ${esc(cond(p.cond))} · ${esc(t(p.ok ? "pn.ok" : "pn.bad"))}</a></li>`).join("")}</ul>` : ""}
    ${r.canAdd ? `<button type="button" class="secondary" data-pn-members>${icon("users")}<span>${esc(t("pilot.n.manage"))}</span></button>` : ""}`;
  fitPilotTables(box);
  box.querySelector("[data-pn-members]")?.addEventListener("click", () => renderPilotMembers(box, { api, toast }));
}

// Računi v pilotu: ločen pogled brez vsot (e-naslovi niso na isti strani kot porazdelitve; pregled B3).
async function renderPilotMembers(box, { api, toast }) {
  let r;
  try {
    r = await api("/api/admin/pilot-naloge/clani");
  } catch (err) {
    toast(err.message);
    return;
  }
  box.innerHTML = `<button type="button" class="ghost back" data-pn-sums>${icon("arrow-left")}${esc(t("pilot.n.backSums"))}</button>
    <h3>${esc(t("pilot.n.members"))}</h3>
    <p class="muted small">${esc(t("pilot.n.schools"))}</p>
    ${r.accounts.length ? `<ul class="pn-admin-acc">${r.accounts.map((e) => `<li><span>${esc(e)}</span><button type="button" class="ghost" data-pn-rm="${esc(e)}">${esc(t("pilot.n.remove"))}</button></li>`).join("")}</ul>` : ""}
    <form class="pn-admin-add"><label for="pn-admin-email">${esc(t("pilot.n.email"))}</label><input id="pn-admin-email" type="email" autocomplete="off" required><button type="submit" class="primary">${esc(t("pilot.n.add"))}</button></form>`;
  box.querySelector("[data-pn-sums]").addEventListener("click", () => renderPilotAdmin(box, { api, toast }));
  const set = async (email, on) => {
    try {
      await api("/api/admin/pilot-naloge/clani", { method: "POST", body: { email, on } });
      toast(t(on ? "pilot.n.added" : "pilot.n.removed"));
      renderPilotMembers(box, { api, toast });
    } catch (err) {
      toast(err.message);
    }
  };
  box.querySelector(".pn-admin-add")?.addEventListener("submit", (e) => {
    e.preventDefault();
    const v = $("#pn-admin-email", box).value.trim();
    if (v) set(v, true);
  });
  box.querySelectorAll("[data-pn-rm]").forEach((b) => b.addEventListener("click", () => set(b.dataset.pnRm, false)));
}

// ---------- Račun: vprašanje o plačilu (pilot, polnoleten imetnik računa, enkrat, 14 dni po začetku) ----------

const WTP_PAY = ["yes", "maybe", "no", "skip"];
const WTP_AMOUNT = ["lt5", "5to10", "10to15", "15to20", "gt20", "skip"];
const WTP_KEY = { yes: "starsi.wtpYes", maybe: "starsi.wtpMaybe", no: "starsi.wtpNo", skip: "starsi.wtpSkip", lt5: "starsi.wtpLt5", "5to10": "starsi.wtp5to10", "10to15": "starsi.wtp10to15", "15to20": "starsi.wtp15to20", gt20: "starsi.wtpGt20" };

/** Kartica v Računu; el ostane skrit, če vprašanje ni odprto. */
export function paintAccountWtp(el, wtp, { api, toast, hasPassword = true }) {
  if (!el) return;
  wireProof(el, { api, toast });
  el.hidden = !wtp?.open;
  if (el.hidden) return (el.innerHTML = "");
  const pick = {};
  let paint = () => {
    const amount = pick.pay === "yes" || pick.pay === "maybe";
    el.innerHTML = `<h2>${esc(t("starsi.wtpTitle"))}</h2>
      <fieldset class="pn-q"><legend>${esc(t("starsi.wtpQ"))}</legend><div class="pn-choices">${WTP_PAY.map((k) => `<button type="button" data-wtp-pay="${k}" aria-pressed="${pick.pay === k}">${esc(t(WTP_KEY[k]))}</button>`).join("")}</div></fieldset>
      ${amount ? `<fieldset class="pn-q"><legend>${esc(t("starsi.wtpAmountQ"))}</legend><div class="pn-choices">${WTP_AMOUNT.map((k) => `<button type="button" data-wtp-amount="${k}" aria-pressed="${pick.amount === k}">${esc(t(WTP_KEY[k]))}</button>`).join("")}</div></fieldset>` : ""}
      <p class="muted small">${esc(t("starsi.wtpNote"))}</p>
      <form method="post" class="form pn-wtp-pw" novalidate>${proofHtml("pn-wtp-pw", hasPassword)}${hasPassword ? `<p class="muted small">${esc(t("starsi.wtpPwNote"))}</p>` : ""}</form>
      <p class="pn-err" role="alert" hidden></p>
      <button type="button" class="primary" data-wtp-send>${esc(t("starsi.wtpSend"))}</button>`;
  };
  const repaint = paint;
  // Geslo ostane samo v polju (lastnost value), nikoli v HTML (A4 P3).
  paint = () => {
    repaint();
    const f = el.querySelector("#pn-wtp-pw");
    if (f && pick.password) f.value = pick.password;
  };
  paint();
  el.addEventListener("input", (e) => {
    if (e.target.id === "pn-wtp-pw") pick.password = e.target.value;
  });
  el.addEventListener("submit", (e) => {
    e.preventDefault();
    el.querySelector("[data-wtp-send]")?.click();
  });
  el.addEventListener("click", async (e) => {
    const b = e.target.closest("button");
    if (!b || !el.contains(b)) return;
    if (b.dataset.wtpPay) {
      pick.pay = b.dataset.wtpPay;
      if (pick.pay !== "yes" && pick.pay !== "maybe") delete pick.amount;
      paint();
      return el.querySelector(`[data-wtp-pay="${pick.pay}"]`)?.focus();
    }
    if (b.dataset.wtpAmount) {
      pick.amount = b.dataset.wtpAmount;
      paint();
      return el.querySelector(`[data-wtp-amount="${pick.amount}"]`)?.focus();
    }
    if (!("wtpSend" in b.dataset)) return;
    const need = !pick.pay || ((pick.pay === "yes" || pick.pay === "maybe") && !pick.amount);
    if (need) {
      const err = el.querySelector(".pn-err");
      err.textContent = t("starsi.wtpNeed");
      err.hidden = false;
      return;
    }
    if (!pick.password) {
      const err = el.querySelector(".pn-err");
      err.textContent = t("starsi.wtpPwNeed");
      err.hidden = false;
      return el.querySelector("#pn-wtp-pw")?.focus();
    }
    b.disabled = true;
    try {
      const { password, ...answer } = pick;
      await api("/api/account/pilot-wtp", { method: "POST", body: { ...answer, ...proofBody(el, "pn-wtp-pw", hasPassword) } });
      el.innerHTML = `<p class="pn-status ok">${icon("circle-check")}${esc(t("starsi.wtpThanks"))}</p>`;
      toast(t("starsi.wtpThanks"), "check");
    } catch (err) {
      if (err?.data?.password) {
        const box = el.querySelector(".pn-err");
        box.textContent = err.message;
        box.hidden = false;
        b.disabled = false;
        return el.querySelector("#pn-wtp-pw")?.focus();
      }
      toast(err?.message || t("off.noConnection"));
      b.disabled = false;
    }
  });
}
