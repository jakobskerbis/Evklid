// Načini učenja (spodnja vrstica), teme, poraba, uvodni ogled in kalkulatorji.
// Del public/app.js (vstopni modul): samo deklaracije, brez kode, ki se izvede ob nalaganju; app.js jih uvozi in kliče.
import { isRegional, SCHOOL_SYSTEMS, brezUcnegaNacrta } from "../regions.js";
import { loadPapers, paperLabel, fileText, examName as siExamName, SI_EXAMS } from "../exam-papers.js";
import { loadPrograms, programsCache, SUBJECT_NAMES } from "../profil/programs.js";
import { vadMod, nextPractice, learnWithTutor, startSession, openOurs, openGraphOverlay, pilotCard, prefetchGet, isUni, state, izrisNared, renderMath, ZACETEK, usageAdmin, pripravaMod, topicEntry, keepPath } from "../app.js";
import { jeOs, brezUvoda } from "../stopnja.js";
import { showFull, closeFull, fullOpen } from "../vmesnik/razpri.js";
import { isFloating, closeWindow } from "../okna.js";
import { t, locale, currentLang } from "../i18n-osnova.js";
import { gamesOn } from "../games/stage.js";
import { goalTabbarView } from "../napredek/goal-data.js";
import { greekFactHtml, wireGreekFacts } from "../koticek/greek.js";
import { icon } from "../icons.js";
import * as izris from "../napredek/zacetna.js";
import { levelLabel } from "../profil/level-picker.js";
import { partKey, partLabel } from "../our-paper-key.js";
import { refreshPack } from "../offline.js";
import { renderFeedbackCard } from "../pilot/feedback.js";
import { temeVnaprej } from "../kliki.js";
import { vnaprejGotovo } from "../zasloni-vnaprej.js";
import { gamesMod, viewNote, openTopic, maybeAskInterests } from "./zasloni.js";
import { $, whenIdle, apiOzadje, kopija, apiGen, api } from "./api.js";
import { prilagodiZdaj, openLesson, topicRich, showView, currentView, BACK_ORIGIN, meBackFrom, renderStageHome } from "./pogledi.js";
import { openLocalPaper } from "./ucenci.js";
import { ideasKey, rememberIdeasPath, showIdeas } from "./pogovori.js";
import { send, restoreDraft, autoGrow } from "./sporocila.js";
import { syncOfflineBanner, showLevelCard } from "./nastavitve.js";
import { renderGoalChip, renderGoal, toast, escapeHtml } from "./napredek.js";

// ---------- načini učenja (spodnja vrstica) ----------

async function refreshModes() {
  if (!state.student) return null;
  const sid = state.student.id;
  const q = state.pathKey ? `?path=${encodeURIComponent(state.pathKey)}` : "";
  const m = await api(`/api/students/${sid}/modes${q}`).catch(() => null);
  if (!m || state.student?.id !== sid) return null; // medtem zamenjan profil
  state.modes = m;
  setCardsDue(m.cardsDue);
  const badge = $('#modebar [data-mode="review"] .badge');
  badge.hidden = !m.reviewBacklog;
  badge.textContent = m.reviewBacklog;
  badge.title = t("mode.reviewBadge", { n: m.reviewBacklog });
  const daily = $('#modebar [data-mode="daily"]');
  if (!daily) return m;
  daily.classList.toggle("done", m.daily.done);
  daily.title = m.daily.done ? t("daily.doneTitle") : m.daily.open ? t("daily.continue") : t("daily.about");
  return m;
}

// Število kartic za ponavljanje, ki so danes na vrsti (značka na gumbu »Kartice«).
function setCardsDue(n) {
  const b = $('#modebar [data-mode="cards"] .badge');
  if (!b || n === undefined) return;
  b.hidden = !n;
  b.textContent = n;
  b.title = t("cards.dueN", { n });
}

function setActiveMode(mode) {
  document.querySelectorAll("#modebar [data-mode]").forEach((b) => b.classList.toggle("active", b.dataset.mode === mode));
}

const REVIEW_HINT_KEY = "evklid.reviewHint";
async function goNew({ skipHint = false } = {}) {
  const m = (await refreshModes()) || state.modes;
  setActiveMode("new");
  let shown = null;
  try {
    shown = localStorage.getItem(REVIEW_HINT_KEY);
  } catch {}
  const today = new Date().toISOString().slice(0, 10);
  if (!skipHint && m?.suggestReview && shown !== today) {
    try {
      localStorage.setItem(REVIEW_HINT_KEY, today);
    } catch {}
    showView("topic");
    $("#topic-content").innerHTML = `<div class="card suggest">
      <h2>${icon("repeat")} ${t("suggest.title")}</h2>
      <p>${t("suggest.text", { n: m.reviewBacklog })}</p>
      <div class="actions"><button class="primary" id="sg-review">${t("suggest.yes")}</button><button id="sg-new">${t("suggest.no")}</button></div>
    </div>`;
    $("#sg-review").addEventListener("click", () => startSession("review", { quick: true }));
    $("#sg-new").addEventListener("click", () => goNew({ skipHint: true }));
    return;
  }
  if (!m?.newTopic) {
    showView("path");
    toast(t(isUni(state.student.settings) ? "path.allDoneToast" : "path.allDoneSchool"), "trophy");
    return;
  }
  const pretest = await openTopic(m.newTopic.id);
  // Stran ostane na vrhu (razlaga teme); naloga čaka spodaj brez samodejnega fokusa.
  if (m.newTopic.practice && !pretest) await nextPractice({ stay: true });
}
function showTestPrep(edit = false) {
  setActiveMode("test");
  if (!pripravaMod.now()) {
    showView("topic");
    viewNote("#topic-content", "common.loading");
  }
  return pripravaMod.load().then(
    (m) =>
      m.odpri(
        {
          api, renderMath, toast, showView, setActiveMode, setBack, startSession, addSession, openTopic, nextPractice, learnWithTutor, openLesson,
          getStudent: () => state.student,
          pathKey: () => state.pathKey,
          box: () => $("#topic-content"),
        },
        { uredi: edit },
      ),
    () => pripravaMod.now() || viewNote("#topic-content", "off.noConnection", true),
  );
}

const pathsCache = new Map(); // /api/paths?… -> seznam poti (javni podatki, enaki za vse)
async function loadPath(key = state.pathKey) {
  // Šola (OŠ/SŠ): učna pot je vedno za razred/letnik iz profila; nižje razrede ima Učbenik (j, 1. 11.).
  // Fakulteta: izbira med predmeti študijskega programa ostane.
  const uni = isUni(state.student.settings);
  const ideasFor = state.student, ideasFrom = ideasKey(ideasFor.settings); // predlogi: pot za tega učenca in te nastavitve
  const q = uni && key ? `?key=${encodeURIComponent(key)}` : "";
  const sys = state.student.settings.school_system || "SI";
  // Učna pot, seznam poti in programi hkrati (prej drug za drugim: trije čakanji na strežnik ob vsakem odprtju
  // domačega zaslona); seznam poti je enak za vse in se v seji ne spremeni (j, 15. 11. 2026: »vse takoj«).
  const pathsUrl = uni ? `/api/paths?program=${encodeURIComponent(state.student.settings.study_program)}` : `/api/paths?subject=${state.student.settings.subject}&system=${encodeURIComponent(sys)}`;
  const sid = state.student.id, gen = apiGen;
  const [p, , paths] = await Promise.all([
    api(`/api/students/${state.student.id}/path${q}`).then((x) => keepPath(x, sid, gen)),
    uni ? loadPrograms(api) : null,
    pathsCache.get(pathsUrl) || api(pathsUrl).then((list) => (Array.isArray(list) && pathsCache.set(pathsUrl, list), list)),
  ]);
  pilotCard(); // član pilota: kartica preizkusa znanja nad treningom, v istem izrisu (zgoraj)
  const content = $("#path-content");
  const pathName = (x) => escapeHtml(x.label.replace(/ \((?:UL|UM|UP|UNG) [A-Z]+\)$/, ""));
  const opt = (x) => `<option value="${x.key}" ${x.key === p.key ? "selected" : ""}>${pathName(x)}${uni && x.key === p.defaultKey ? t("path.mySubject") : ""}</option>`;
  const own = uni ? null : paths.find((x) => x.key === p.key);
  $("#path-select").innerHTML = uni
    ? [1, 2, 3, 4, null]
        .map((y) => paths.filter((x) => x.year === y))
        .filter((list) => list.length)
        .map((list) => `<optgroup label="${list[0].year ? t("path.year", { n: list[0].year }) : t("path.electives")}">${list.map(opt).join("")}</optgroup>`)
        .join("")
    : own
      ? opt(own)
      : "";
  $(".path-head").classList.toggle("fixed", !uni);
  // Napis v jeziku učenca: »Matematika, 2. letnik« → »Mathematics, Year 2« (oznaka poti s strežnika je slovenska).
  $("#path-level").textContent = izris.pathLevelText(t, own, p, document.documentElement.dir === "rtl");
  // Povezava na Učbenik, kadar so pred to potjo nižji razredi/letniki istega predmeta
  // (ali kadar za to raven poti še ni, a ima predmet druge poti).
  $("#path-lower").hidden = uni || (own ? paths.indexOf(own) < 1 : !paths.length);
  if (!p.key) {
    content.innerHTML = `<p class="muted">${escapeHtml(p.message)}</p>`;
    return;
  }
  const changed = state.pathKey !== p.key;
  state.pathKey = p.key;
  state.pathSubject = paths.find((x) => x.key === p.key)?.subject || state.student.settings.subject;
  if ((!uni || !key || key === p.defaultKey) && state.student?.id === ideasFor.id && ideasKey(state.student.settings) === ideasFrom) (rememberIdeasPath(state.student, p), showIdeas());
  if (changed) refreshModes(); // fakulteta: drug predmet iz seznama poti
  showLevelCard();
  renderStageHome();
  syncOfflineBanner();
  // Naloge za vadbo brez povezave (enkrat na dan, v ozadju).
  if (!p.offline) vnaprejGotovo.then(() => refreshPack(apiOzadje, state.student.id, p.key)).then(syncOfflineBanner);
  // Fakulteta: vir predmetnika in opozorilo, da je osnutek.
  const prog = uni ? programsCache().find((x) => x.id === state.student.settings.study_program) : null;
  // OŠ 1.–5. razred: učne poti še ni, prikažemo snov 6. razreda (igre in inštruktor so prilagojeni razredu).
  const st = state.student.settings;
  const early = !prog && !isRegional(sys) && jeOs(st) && /^[1-5]\./.test(String(st.curriculum_level || "").trim());
  $("#path-note").hidden = !prog && !isRegional(sys) && !early;
  if (early) $("#path-note").textContent = t("path.earlyNote", { grade: levelLabel(st.curriculum_level) });
  // Regijski šolski sistem: učna pot je preslikana na snov te države (osnutek).
  if (!prog && isRegional(sys)) $("#path-note").textContent = brezUcnegaNacrta(sys) ? obvestiloBrezNacrta(SCHOOL_SYSTEMS[sys]) : t("path.regionNote", { system: SCHOOL_SYSTEMS[sys].name });
  $("#lang-note").hidden = currentLang() === "sl" || isRegional(sys);
  if (prog) {
    $("#path-note").innerHTML = `${t(prog.degree === "EMŠ" ? "path.emsNote" : "path.uniNote", { faculty: escapeHtml(prog.facultyName), program: escapeHtml(prog.name), year: escapeHtml(prog.sourceYear || "") })} ${prog.source ? `<a href="${escapeHtml(prog.source)}" target="_blank" rel="noopener">${t("path.uniSource")}</a>.` : ""}`;
  }
  renderGoal();
  const done = state.modes?.daily?.done;
  // Izris skupen s strežnikom (public/napredek/zacetna.js, server/jedro/pot-takoj.js): Učna pot v prvem odgovoru strani je enaka;
  // pri cilju matura kartica »Danes« (p.danes).
  $("#xp-card").innerHTML = izris.xpCardHtml(t, { p, done, scan: !!document.getElementById("view-scan"), games: gamesOn(state.student.settings), goalDate: state.student.settings.goal_date });
  // Dnevna uganka (public/games/daily.js): stanje v ozadju; rešena danes → niz dni.
  if (gamesOn(state.student.settings)) {
    const sid = state.student.id;
    api(`/api/students/${sid}/daily`)
      .then((d) => {
        const el = $("#xp-card .dz-path-row .next-name");
        if (el && state.student?.id === sid && d?.streak?.today) el.textContent = t("dz.streak", { n: d.streak.days });
      })
      .catch(() => {});
  }

  // Dejstvo na dnu: prvič isto kot na Učni poti s strežnika (public/zacetek.js), sicer naključno.
  const prvo = ZACETEK?.dejstvo?.();
  content.innerHTML = izris.pathUnitsHtml(t, p) + greekFactHtml("gr-path", prvo);
  wireGreekFacts(content);
  prefetchTopics(); // teme, ki jih učenec verjetno odpre: vsebina v miru vnaprej (odprtje brez čakanja strežnika)
  // Kartice (gumb nad potjo): seznam kartic te poti vnaprej, enak naslov kot public/vaja/flashcards.js showFlashcards.
  const sidNow = state.student.id;
  whenIdle(() => state.student?.id === sidNow && state.pathKey && prefetchGet(`/api/students/${sidNow}/flashcards?path=${encodeURIComponent(state.pathKey)}`));
  renderFeedbackCard(); // nov dan med odprto aplikacijo: kartica se pokaže ob naslednjem izrisu poti
  if (!maybeTour.done) {
    maybeTour.done = true;
    maybeIntro();
  }
}
// Tekmovanja so za osnovno in srednjo šolo; fakulteta zavihka nima.
// Šolski sistemi zunaj Slovenije: isti zavihek je »Izpiti« (SAT, gaokao, JEE, NEET, CBSE …).
// Sporočilo preverjanja: slovensko besedilo s strežnika, v drugih jezikih prevod po kodi.
const fbText = (r) => (r.code && currentLang() !== "sl" ? t(r.code, r.params || {}) : r.message);
// Slovenski učenci OŠ in SŠ imajo NPZ in maturo v svojem razdelku (#view-exams, zavihek »NPZ in matura«).
const regionalExams = () => !!state.student && isRegional(state.student.settings.school_system);
const siExams = () => !!state.student && !regionalExams() && Object.hasOwn(SI_EXAMS, state.student.settings.educational_track || "");
// Izpitni naslovi (trening, poskusni izpit, rezultat): regijski »Izpiti« ali serija iz razdelka »NPZ in matura«.
const examMode = () => regionalExams() || state.backTo === "exams";
// Država brez lastnega učnega načrta (public/regions.js brezUcnegaNacrta): odkrito obvestilo, da učenec uporablja slovenski
// učni načrt po letih šolanja, in da priprave na zaključni izpit (finalExam brez prep) še ni. Ime države v jeziku vmesnika (Intl).
function obvestiloBrezNacrta(s) {
  let ime = "";
  try {
    ime = s.country ? new Intl.DisplayNames([locale()], { type: "region" }).of(s.country) || "" : "";
  } catch {}
  return [t("path.noCurriculum", { country: ime ? ` (${ime})` : "" }), s.finalExam && !s.finalExam.prep ? t("path.noExam", { exam: s.finalExam.name }) : ""].filter(Boolean).join(" ");
}

const prepLabel = () => (regionalExams() ? t("nav.exams") : t("nav.competition"));
const prepBack = () => (examMode() ? t("exam.back") : t("result.toCompetitions"));
// Telefon: četrto mesto po cilju (public/napredek/goal-data.js → goalTabbarView): »NPZ« ali »Matura«, ko je cilj NPZ ali
// matura, sicer Tekmovanja (regijski sistemi: Izpiti). Laboratorij je od 4. 11. v »Uči se«, zato ga tu ni več; drugi od
// obeh je vrstica pod Jaz. Fakulteta tekmovanj nima: spodnja vrstica ima takrat štiri zavihke.
const tabbarFourth = () => (state.student ? goalTabbarView(state.student.settings, { siExams: siExams() }) : null);
function offTabbarViews() {
  if (!state.student) return [];
  const v = tabbarFourth();
  return v === "exams" ? ["competition"] : siExams() ? ["exams"] : [];
}
// Urnik, NPZ/matura in Tekmovanja se odprejo tudi z Učne poti (kartica urnika, cilj): »←« vodi nazaj na zavihek spodnje
// vrstice, s katerega je učenec prišel, in nosi njegovo ime; z drugih zaslonov na Jaz.
function meBackTarget(view) {
  const o = BACK_ORIGIN.includes(view) ? meBackFrom[view] : null;
  return o && o !== view && $(`#tabbar .tab[data-view="${o}"]:not([hidden])`) ? o : "me";
}
const meBackKey = (view) => $(`#tabbar .tab[data-view="${meBackTarget(view)}"] span`)?.dataset.i18n || "nav.me";
function syncMeBack(view) {
  if (!BACK_ORIGIN.includes(view)) return;
  document.querySelectorAll(`#view-${view} .me-back span`).forEach((s) => ((s.dataset.i18n = meBackKey(view)), (s.textContent = t(s.dataset.i18n))));
}
const meBackHtml = (view) => `<button type="button" class="ghost back me-back">${icon("arrow-left")}<span data-i18n="${meBackKey(view)}">${t(meBackKey(view))}</span></button>`;
// »Skrij igre« (nastavitev profila games: off): brez zavihka, vrstice pod Jaz in koraka v uvodnem ogledu.
function syncGamesTab() {
  const off = !!state.student && !gamesOn(state.student.settings);
  document.querySelectorAll('.tab[data-view="games"], [data-go="games"]').forEach((el) => (el.hidden = off));
}
// Igre so se pravkar skrile (Nastavitve, inštruktor, menjava profila): odprto okno se zapre, glavni pogled gre na Jaz.
function leaveHiddenGames() {
  // Igre so vklopljene: naložene igre pripravijo naloge novega predmeta ali profila (tudi za delo brez povezave).
  if (!state.student || gamesOn(state.student.settings)) return void gamesMod?.prepareSubjects?.();
  if (isFloating("games")) closeWindow("games");
  if (currentView === "games") showView("me");
}
function syncCompetitionTab() {
  syncGamesTab();
  const noComp = !state.student || isUni(state.student.settings);
  $("#competition-tab").hidden = noComp;
  $("#exams-tab").hidden = !siExams();
  const span = $("#competition-tab").querySelector("span");
  span.dataset.i18n = regionalExams() ? "nav.exams" : "nav.competition";
  span.textContent = prepLabel();
  $("#competition-tab").querySelector("i, svg").outerHTML = icon(regionalExams() ? "clipboard-check" : "medal");
  const m = $("#competition-tab-m");
  const fourth = tabbarFourth();
  const exams = fourth === "exams";
  m.hidden = !fourth || (!exams && noComp);
  m.dataset.view = exams ? "exams" : "competition";
  const ms = m.querySelector("span");
  // Kratko: »NPZ« v OŠ, »Matura« v SŠ (spodnja vrstica in zgoraj pri cilju; naslov pogleda »NPZ in matura«).
  const short = jeOs(state.student?.settings) ? "goal.npz" : "goal.matura";
  // Računalnik (UX-111, j 1. 12. 2026): zgoraj je isti od obeh kot na četrtem mestu telefona, drugi je pod Jaz
  // (data-pod-jaz). Viden vzame mesto prvega od obeh, zato shranjeni red zavihkov (evklid.vrsta.tabs) mesto obdrži.
  const ct = $("#competition-tab");
  const et = $("#exams-tab");
  ct.toggleAttribute("data-pod-jaz", exams);
  et.toggleAttribute("data-pod-jaz", !exams);
  const [gor, dol] = exams ? [et, ct] : [ct, et];
  if (dol.compareDocumentPosition(gor) & Node.DOCUMENT_POSITION_FOLLOWING) {
    const mesto = document.createComment("");
    gor.replaceWith(mesto);
    dol.replaceWith(gor);
    mesto.replaceWith(dol);
  }
  const es = et.querySelector("span");
  es.dataset.i18n = exams ? short : "nav.examsSi";
  es.textContent = t(es.dataset.i18n);
  const mKey = exams ? short : regionalExams() ? "nav.exams" : "nav.competitionShort"; // »Contests«: cela beseda v 360 px
  ms.dataset.i18n = mKey;
  ms.textContent = t(mKey);
  m.querySelector("i, svg").outerHTML = icon(exams || regionalExams() ? "clipboard-check" : "medal");
  m.classList.toggle("active", currentView === m.dataset.view);
  renderGoalChip(); // zavihek »Matura«/»NPZ« zgoraj: gumb cilja kaže le odštevanje (UX-172)
  // Ko je NPZ/matura na četrtem mestu spodnje vrstice (in od UX-111 tudi zgoraj na računalniku), vrstice pod Jaz ni;
  // takrat so pod Jaz Tekmovanja.
  $("#me-exams").hidden = !siExams() || exams;
  $("#me-competition").hidden = noComp || !exams; // Tekmovanja so pod Jaz le, ko je na četrtem mestu NPZ ali matura
  // Regijski sistemi: isti vnos pod Jaz je »Izpiti« (pogled competition naloži loadExams).
  const mc = $("#me-competition");
  const [mb, msub] = mc.querySelectorAll("b, small");
  mb.dataset.i18n = regionalExams() ? "nav.exams" : "nav.competition";
  mb.textContent = prepLabel();
  msub.dataset.i18n = regionalExams() ? "exam.title" : "comp.meSub";
  msub.textContent = t(msub.dataset.i18n);
  mc.querySelector(".ic").innerHTML = icon(regionalExams() ? "clipboard-check" : "medal");
}
// Verjetne naslednje teme v miru po izrisu Učne poti; dotik vozlišča ob pointerdown.
const prefetchTopics = () => temeVnaprej($("#path-content"), { entry: topicEntry, whenIdle, izrisi: (tp) => izrisNared() && topicRich(kopija(tp), tp.explanation) });

// Gumb »nazaj« na temi oziroma pri seriji nalog vodi tja, od koder je učenec prišel.
function setBack(view) {
  state.backTo = view;
  $("#back-to-path").innerHTML = `${icon("arrow-left")}${view === "competition" ? prepLabel() : view === "exams" ? t("nav.examsSi") : view === "zapiski" ? t("cards.notes") : view === "uci" ? t("nav.lab") : t("nav.path")}`;
}

// Seje modulov, ki se naložijo šele ob odprtju (»Vaja iz testa«, public/zapiski/vaja.js): modul doda naslov, uvod,
// povzetek ob koncu (doneHtml) in gumbe povzetka (wire). Glavni slovar teh besedil ne nosi.
const EXTRA_SESSIONS = {};
function addSession(kind, cfg) {
  EXTRA_SESSIONS[kind] = cfg;
}
const extraSession = (mode) => Object.values(EXTRA_SESSIONS).find((c) => c.mode === mode) || null;
const topicCache = new Map();
function choiceHtml(task, o, fx = true) {
  if (task.optionsTex) return renderMath(o, false, fx);
  const s = String(o);
  if (!s.includes("$")) return escapeHtml(s);
  return s.split(/(\$[^$]+\$)/).map((p) => (/^\$[^$]+\$$/.test(p) ? renderMath(p.slice(1, -1), false, fx) : escapeHtml(p))).join("");
}
const MOZNA_POLA = (text) => text.length <= 100 && /\b(matur|npz|poklicn|nacionaln)/i.test(text) && /nalog/i.test(text);
let nalogaPole = null;
async function odpriNalogoPole(text) {
  let m, v;
  try {
    [m, v] = await Promise.all([import("../naloga-pole/klepet.js"), vadMod.load()]);
  } catch {
    return send(text, { plain: true }); // modul se ni naložil (brez povezave): navadno vprašanje
  }
  if (!nalogaPole) {
    nalogaPole = m;
    m.nastavi({
      state, $, send, api, t, escapeHtml, icon, toast, autoGrow, restoreDraft, prilagodiZdaj, loadPapers, paperLabel, fileText,
      siExamName, SUBJECT_NAMES, partKey, partLabel, taskMdForChat: v.taskMdForChat, openOurs, openLocalPaper,
    });
  }
  if (!m.jeOmemba(text)) return send(text, { plain: true });
  return m.odpri(text);
}
// ---------- poraba in lestvica ----------

async function loadUsage() {
  // Poraba je samo za skrbnika (/api/config admin): drugim je ne zahtevamo (strežnik bi vrnil 403), kartica je skrita.
  const card = $("#usage")?.closest(".card");
  if (!usageAdmin) {
    if (card) card.hidden = true;
    return;
  }
  const res = await fetch("/api/usage").catch(() => null);
  if (card) card.hidden = !res?.ok;
  if (!res?.ok) return;
  const u = await res.json();
  const m = await import("../poraba-skrbnik.js").catch(() => null);
  if (!m) {
    if (card) card.hidden = true;
    return;
  }
  m.renderUsage($("#usage"), u, escapeHtml);
}

// ---------- uvodni ogled ----------
const TOUR_VERSION = 2;
// Ogled sam je v public/uvodni-ogled.js in se naloži šele ob prvem prikazu; startTour.end ga zapre (Nazaj).
let tourP = null;
function startTour(opts = {}) {
  tourP ||= import("../uvodni-ogled.js").catch((e) => ((tourP = null), Promise.reject(e)));
  // Med nalaganjem modula je učenec morda odprl drug pogled: samodejni ogled tedaj počaka (ročni »Ponovi« ne).
  return tourP.then((m) => (opts.full || currentView === "path" ? m.startTour(opts, { state, api, TOUR_VERSION, setEnd: (fn) => (startTour.end = fn) }) : (maybeTour.done = false))).catch(() => null);
}
// Vsak profil vidi vodič enkrat, ob prvi uporabi (tudi star profil, ki je videl le kratek ogled).
function maybeTour() {
  if ((state.student?.settings?.tour_version || 0) >= TOUR_VERSION) return;
  // Vodič šele, ko je vprašalnik kotička zaprt. Če je učenec medtem odprl drug pogled,
  // vodič počaka na naslednjo vrnitev na Učno pot (sicer bi kazal na skrite elemente).
  Promise.resolve(state.interestsAsk).then(() =>
    setTimeout(() => {
      if (currentView === "path" && (state.student?.settings?.tour_version || 0) < TOUR_VERSION) startTour();
      else maybeTour.done = false;
    }, 400),
  );
}
// Prva rešena naloga (j, 15. 11. 2026): nov učenec pride do prve naloge brez ovinkov; vprašalnik zanimanj
// in kratek vodič dobi šele potem, ob naslednjem prihodu na Učno pot (nikoli sredi naloge).
// settings.first_task se shrani ob prvem pravilnem odgovoru; star profil brez ključa, ki že ima XP, velja za rešenega.
async function firstTaskDone(s) {
  if (s.settings?.first_task) return true;
  const x = state.xp?.sid === s.id ? state.xp : await api(`/api/students/${s.id}/xp`).catch(() => null);
  return (x?.ownTotal ?? x?.total ?? 0) > 0; // XP nalog pilota (ownTotal ga ne šteje) ni rešena naloga
}
function markFirstTask(s = state.student) {
  if (!s || s.settings?.first_task) return;
  s.settings = { ...s.settings, first_task: 1 };
  api(`/api/students/${s.id}`, { method: "PUT", body: { settings: { first_task: 1 } } }).catch(() => null);
}
async function maybeIntro() {
  const s = state.student;
  if (!s || brezUvoda(s) || (s.settings?.interests !== null && (s.settings?.tour_version || 0) >= TOUR_VERSION)) return;
  const done = await firstTaskDone(s);
  if (!done || state.student?.id !== s.id || currentView !== "path") {
    maybeTour.done = false; // poskusi znova ob naslednjem izrisu Učne poti
    return;
  }
  // Vprašalnik zanimanj (enkrat na profil), nato vodič, ko je vprašalnik zaprt.
  state.interestsAsk = maybeAskInterests();
  maybeTour();
}

// ---------- kalkulatorji (public/graph/): znanstveni, grafični, pretvornik enot ----------
// Naložijo se šele ob prvem odprtju. Vsako orodje obstaja enkrat: v zavihku Kalkulator ali
// čez cel zaslon (iz Učne poti, vadnice, naloge in Inštruktorja), z gumbom nazaj.

const CALC_MODES = ["sci", "graph", "tools", "pse", "formulas"];
function calcOverlayOpen() {
  return !$("#graph-overlay").hidden;
}
// Tipka Nazaj ali Esc: odprto ploščo ali meni v prikazanem orodju zapre orodje samo (back() v sci.js, calc.js).
// predmet, ki ga učenec trenutno dela (tema v vadnici, sicer nastavitev)
function calcSubject() {
  const id = !$("#view-topic").hidden ? state.topic?.id : null;
  return (id && /^[A-Z]+/.exec(id)?.[0]) || state.student?.settings?.subject || "MAT";
}
// Poglavje, iz katerega je odprt kalkulator (tema učne poti ali pogovor o temi): tipke se mu prilagodijo.
function calcChapter() {
  if (!$("#view-topic").hidden && state.topic?.id) return { id: state.topic.id, unit: state.topic.unit, name: state.topic.name, subject: state.topic.subject };
  if (!$("#view-chat").hidden && state.chatFx?.topic) return state.chatFx.topic;
  return null;
}
// Enačbe v besedilu (LaTeX) → izrazi za kalkulator. Hiter pregled brez nalaganja modula.
const mayPlot = (text) => /\$[^$]*(?:[xy]\s*(?:=|<|>|\\le|\\ge)|=[^$]*\bx\b)/.test(String(text || "")) && /x/.test(String(text || ""));
async function plotFromText(text) {
  const { plottableFromText } = await import("../graph/math.js");
  return plottableFromText(text);
}
// Gumb »Nariši graf« pod odgovorom inštruktorja, če ta vsebuje funkcijo ali enačbo krivulje.
async function addGraphButton(bubble, text) {
  if (!mayPlot(text) || bubble.querySelector(".graph-btn")) return;
  const exprs = await plotFromText(text);
  const { worthGraph } = await import("../graph/math.js");
  // Samo, kjer ima graf smisel (#792): zveza z y ali funkcija f(x) = …, ne rešitev »x = 4« pod računom x + 1 = 5.
  if (!exprs.some(worthGraph) || !bubble.isConnected || bubble.querySelector(".graph-btn")) return;
  const b = document.createElement("button");
  b.type = "button";
  b.className = "secondary small graph-btn";
  b.innerHTML = `${icon("chart-spline")}<span>${escapeHtml(t("chat.drawGraph"))}</span>`;
  b.addEventListener("click", (e) => {
    e.stopPropagation();
    openGraphOverlay(exprs, t("nav.chat"));
  });
  // Gumb pride po izpisu (uvoz modula): če je bil učenec na dnu, ga pokažemo nad poljem za pisanje (360 px).
  const box = bubble.closest("#messages");
  const atBottom = box && box.scrollHeight - box.scrollTop - box.clientHeight < 80;
  bubble.append(b);
  if (atBottom && !bubble.nextElementSibling) box.scrollTop = box.scrollHeight;
}

// ---------- besedilo naloge vedno vidno (telefon s ploščo za vnos) ----------
// Plošča pomakne nalogo nad sebe (pad.js); če je besedilo naloge višje od prostora nad ploščo,
// se samodejno pokaže v oknu (public/vmesnik/razpri.js), enkrat za nalogo.
function checkTaskFits() {
  if (!document.body.classList.contains("pad-open")) {
    if (fullOpen("task")) closeFull();
    return;
  }
  const text = [...document.querySelectorAll("#view-topic .task .task-text")].filter((x) => x.offsetParent).at(-1);
  if (!text) return;
  const pad = document.getElementById("pad");
  const r = pad && !pad.hidden ? pad.getBoundingClientRect() : null;
  const vh = window.visualViewport?.height || window.innerHeight;
  const bottom = r && r.top > vh * 0.3 ? r.top : vh; // plošča spodaj (telefon pokončno) ali ob strani
  const top = Math.max(0, $(".topbar")?.offsetParent ? $(".topbar").getBoundingClientRect().bottom : 0);
  if (text.offsetHeight <= bottom - top - 24) return;
  showFull({ kind: "task", sig: text.textContent.trim().slice(0, 120), title: t("full.task"), html: text.innerHTML });
}

export { refreshModes, setCardsDue, setActiveMode, goNew, showTestPrep, loadPath, fbText, regionalExams, siExams, examMode, prepBack, tabbarFourth, offTabbarViews, meBackTarget, syncMeBack, meBackHtml, leaveHiddenGames, syncCompetitionTab, setBack, EXTRA_SESSIONS, addSession, extraSession, topicCache, choiceHtml, MOZNA_POLA, nalogaPole, odpriNalogoPole, loadUsage, startTour, maybeTour, markFirstTask, CALC_MODES, calcOverlayOpen, calcSubject, calcChapter, mayPlot, plotFromText, addGraphButton, checkTaskFits };
