// Izris matematike, pogledi (showView, zgodovina, nazaj), spodnja vrstica in premična okna
// Del public/app.js (vstopni modul): samo deklaracije, brez kode, ki se izvede ob nalaganju; app.js jih uvozi in kliče.
import { LOCILO, celDatum } from "../datum.js";
import { showUci, setUciTab, odpriUci, UCI_ODPRI_UCBENIK, uciTab, uciBack, leaveUci, isOpen3d, UCI_TABS } from "../ucenje/uci-se.js";
import { loadExams, setCalcMode, openCalcOverlay, zvezekMod, state, returnConvOk, fxMod, sirinaMod, ourMod, tbMod, izrisNared, odloziIzris, renderMath, renderRich, richMemo, ZACETEK, startRec, startHold, brezStetja, tabbarEl, syncHistory, calcMode } from "../app.js";
import { accountsOn } from "../racun/account.js";
import { closeFull } from "../vmesnik/razpri.js";
import { installSheetOpen, closeInstallSheet } from "../vmesnik/install.js";
import { closeProfileMenu } from "../racun/profile-menu.js";
import { closeQuickStart } from "../profil/quick-start.js";
import { isFloating, openWindow, closeWindow, closeTopWindow, focusWindow, refreshBubble, windowsOn, syncTabbarH, setTabbarH } from "../okna.js";
import { t, locale, currentLang } from "../i18n-osnova.js";
import { gamesOn } from "../games/stage.js";
import { heatmapHtml } from "../napredek/aktivnost.js";
import { hideKeyboard, keyboardOpenFor } from "../tipkovnica-lena.js";
import { icon, hydrateIcons } from "../icons.js";
import { renderScheduleCard, lastSchedule } from "../napredek/urnik-kartica.js";
import { levelRowHtml } from "../napredek/xp-fx.js";
import { naloziKnjiznice } from "../rich.js";
import { preveriAnketo } from "../pilot/anketa-teden.js";
import { showFeedback } from "../pilot/feedback.js";
import { splitFormulas } from "../vnos-formul.js";
import { stageCardHtml, vrstniRed, uvrstiKartice } from "../napredek/zacetna.js";
import { stopReading } from "../ucenje/gradiva.js";
import { stopnja } from "../stopnja.js";
import { showGames, gamesBack, leaveGames, viewNote, showScan, leaveScan, scanBack, showZbirke, meCard, unlockedText, itemThumb, openTopic, loadCompetition, stopContestTimer, closePad, padIsSheet, showGraph, calcBack, closeCalcOverlay, zvezekOn, showZvezek, showSchedule, showCorner, cornerBack, closeBoard, labBack, showFlashcards, showNotes, showPilot, simOverlayOpen, closeSimOverlay, loadLeague, prefetchLeague, zasloniPozneje, closePaperViewer } from "./zasloni.js";
import { $, whenIdle, api } from "./api.js";
import { oznakaZdaj, leaveChat, freshChatIfStale, pripraviZaznavalnik, zgodovinaVidna, setSidebar, prefetchConversations } from "./pogovori.js";
import { scanFromChat } from "./sporocila.js";
import { fillSettingsForm } from "./nastavitve.js";
import { loadProgress, toast, hideOldToast, escapeHtml, localStorageGet, localStorageSet, localStorageRemove } from "./napredek.js";
import { refreshModes, setActiveMode, loadPath, regionalExams, siExams, tabbarFourth, offTabbarViews, meBackTarget, syncMeBack, syncCompetitionTab, setBack, topicCache, loadUsage, startTour, calcOverlayOpen } from "./nacini.js";

// ---------- izris matematike in markdowna ----------

// Klikljive formule (formula-info.js): znani simboli in enote dobijo data-fx; renderMath(…, false) za gumbe.
// Izris formul (KaTeX, marked, DOMPurify v rich.js in oznake formul formula-info.js + formula-data.js, ~130 KB stisnjeno)
// ni del prvega izrisa Učne poti: naloži se takoj po njem (zasloniPozneje) ali ob prvi potrebi (pripraviIzris). Izris
// pred tem da nadomestek, ki ga rich.js zamenja, ko je vse naloženo; predmet formul (withFormulaSubject) se ohrani.
let fxDeps = null;
let fxSubject = null; // zadnji setFormulaSubject pred prihodom modula
const initFormulaInfo = (deps) => {
  fxDeps = deps;
  fxMod.now()?.initFormulaInfo(deps);
};
const closeFormulaPop = () => fxMod.now()?.closeFormulaPop() || false;
const setFormulaSubject = (...a) => {
  fxSubject = a;
  fxMod.now()?.setFormulaSubject(...a);
};
const subjectWithGlossary = (subject, glossary) => fxMod.now()?.subjectWithGlossary(subject, glossary) ?? subject;
let fxOkolje; // argumenti withFormulaSubject med izrisom pred prihodom modula (za nadomestek)
const withFormulaSubject = (...a) => {
  const m = fxMod.now();
  if (m) return m.withFormulaSubject(...a);
  const prej = fxOkolje;
  fxOkolje = a;
  try {
    return a[1]();
  } finally {
    fxOkolje = prej;
  }
};
const prilagodiZdaj = () => sirinaMod.now()?.prilagodiZdaj();
const pripraviIzris = () => Promise.all([naloziKnjiznice(), fxMod.load(), sirinaMod.load()]);
const closeOurPaper = () => ourMod.now()?.closeOurPaper() || false;
// Učbenik (textbook.js s simulacijami in koraki lekcije) ni del prvega izrisa Učne poti: naloži se po njem
// (zasloniPozneje) ali ob prvem odprtju; lekcija počaka še izris formul.
let tbDeps = null;
let tbSeq = 0; // lekcija ali kazalo, zahtevano pred prihodom modula: velja zadnja zahteva
const tbReady = () => Promise.all([tbMod.load(), pripraviIzris()]).then(([m]) => m);
const initTextbook = (deps) => {
  tbDeps = deps;
  tbMod.now()?.initTextbook(deps);
};
const showTextbook = () => {
  const n = ++tbSeq;
  if (!tbMod.now()) viewNote("#view-textbook", "common.loading");
  return tbReady()
    .then((m) => n === tbSeq && m.showTextbook())
    .catch(() => tbMod.now() || viewNote("#view-textbook", "off.noConnection", true));
};
const openLesson = (id) => {
  const m = tbMod.now();
  if (m && fxMod.now() && sirinaMod.now()) return m.openLesson(id);
  const n = ++tbSeq; // novejša zahteva (druga lekcija, kazalo) med čakanjem na modul prevlada
  return tbReady()
    .then((x) => n === tbSeq && x.openLesson(id))
    .catch(() => n === tbSeq && viewNote("#view-textbook", "off.noConnection", true));
};
const textbookBack = () => tbMod.now()?.textbookBack() ?? false;
const openLessonId = () => tbMod.now()?.openLessonId() ?? null;
const openTextbookLower = () => {
  const m = tbMod.now();
  if (m) return m.openTextbookLower();
  // Klicatelj takoj pokaže Učbenik (showView): ta čaka isti modul in pride za tem klicem.
  return tbReady().then((x) => x.openTextbookLower()).catch(() => {});
};
// Predmet za pomen simbolov: tema naloge (FIZ-OS-9 …), sicer predmet učenca.
const subjectOfId = (id) => (/^([A-Z]{3})-/.exec(id || "") || [])[1];
// Predmet teme: fakultetne teme (UNI-…) imajo predmet v podatkih, šolske ga imajo v oznaki.
const topicSubject = (tp) => tp?.subject || (/^UNI-/.test(tp?.id || "") ? null : subjectOfId(tp?.id));
// Odprta tema: naloge, namigi, rešitve in klepet o njej uporabijo oznake njene lekcije. Serija nalog iz več tem
// (ponavljanje, dnevni izziv, sklop, tekmovanje) in drugi pogledi jih ne, sicer bi črka imela pomen iz zadnje odprte teme.
const topicGlossary = () => (currentView === "topic" && state.topicFx ? state.topic?.symbols : null);
// Ime teme in sklopa: dvoumna črka dobi pomen iz slovarja le, če se tema ujema (x₁ je ničla le pri kvadratni enačbi).
const topicScope = (tp) => (tp ? [tp.name, tp.unit].filter(Boolean).join(" · ") : "");
// Naloga v seriji iz več tem (ponavljanje, dnevni izziv, tekmovanje): tema in predmet naloge sama (task.topicId),
// ne zadnje odprte teme; sicer bi bil P pri verjetnosti spet »površina« (pregled 463-2, §5.6).
let taskFx = null; // { view, scope, subject }
const taskFxNow = () => (taskFx && currentView !== "topic" && currentView === taskFx.view ? taskFx : null);
function setTaskFx(task) {
  if (!task?.topicId) return (taskFx = null);
  const tp = topicCache.get(task.topicId);
  taskFx = {
    view: currentView,
    scope: tp ? topicScope(tp) : task.topicName || "",
    subject: topicSubject(tp || { id: task.topicId }) || null,
  };
}
const topicRich = (tp, text) => {
  const subject = topicSubject(tp) || state.student?.settings?.subject || "MAT";
  const k = izrisNared() ? JSON.stringify([currentLang(), subject, topicScope(tp), tp?.symbols ?? null, text]) : null;
  return richMemo(k, () => withFormulaSubject(subject, () => renderRich(text), tp?.symbols, topicScope(tp)));
};

// Sporočilo učenca: besedilo ostane besedilo, $...$ in zapis s tipkovnice ((3)/(4), √(2), x^(2), ∑_(n=1)^∞ …,
// public/vnos-formul.js) se izrišeta kot formula.
function renderUserText(text) {
  const parts = String(text).split(/(\$[^$\n]+?\$)/g);
  return odloziIzris(
    () =>
      parts
        .map((p, i) =>
          i % 2
            ? renderMath(fxMod.now().plainTex(p.slice(1, -1)), false, false) // starejša sporočila iz »Razloži« imajo še \htmlData
            : splitFormulas(p).map((x) => ("tex" in x ? renderMath(`\\displaystyle ${x.tex}`, false, false) : escapeHtml(x.text))).join(""), // ulomek v polni velikosti
        )
        .join(""),
    String(text),
  );
}

// ---------- pogledi ----------

function showView(name) {
  if (name === "chat") oznakaZdaj?.();
  else {
    state.chatReturn = null; // vrnitev v polo velja samo neposredno iz tega klepeta (chatReturnBack)
    state.ucniKontekst = null; // posnetek poskusa ali modela velja le za vprašanje, zaradi katerega je klepet odprt
  }
  if (name === "games" && state.student && !gamesOn(state.student.settings)) name = "me"; // »Skrij igre«
  if (name === "zvezek" && !zvezekOn()) name = "me"; // Zvezek samo, ko ga strežnik odpre (server/zvezek.js)
  // »Moji zapiski« so del pogleda Kartice (nazaj po vaji iz testa, public/zapiski/vaja.js).
  const notes = name === "zapiski";
  if (notes) name = "cards";
  // Učbenik, Laboratorij in 3D svet so zavihki pogleda »Uči se« (public/ucenje/uci-se.js): stare poti izberejo zavihek.
  if (UCI_TABS.includes(name)) {
    setUciTab(name);
    name = "uci";
  }
  // Uvod profila: izbira v meniju pod logotipom ali tipka Nazaj ga zapreta (prej so ostali skriti vsi zavihki).
  // Prvi profil na napravi mora nastati, zato takrat ostanemo na uvodu.
  if (name !== "onboard" && document.body.classList.contains("onboarding")) {
    if (!state.student) return;
    document.body.classList.remove("onboarding");
  }
  // Pogled v premičnem oknu (public/okna.js): okno pride v ospredje in se osveži, glavni pogled ostane.
  // Tipka Nazaj (na Učno pot) pa okno vrne v glavni del.
  if (isFloating(name)) {
    if (!fromBack) {
      focusWindow(name);
      initView(name, notes);
      return;
    }
    closeWindow(name, { keep: true });
  }
  closeFull(); // okno s celim besedilom (public/vmesnik/razpri.js) pripada prejšnjemu pogledu
  const away = (v) => name !== v && !isFloating(v); // pogled ni ne glavni ne v oknu
  if (away("uci")) {
    stopReading(); // branje povzetka na glas ne teče naprej brez gumba za ustavitev
    leaveUci(); // atlas ali model čez cel zaslon (3D svet)
  }
  syncHistory(name);
  if (currentView === "chat" && name !== "chat" && !isFloating("chat")) leaveChat(); // odhod iz inštruktorja: od tu teče 10 min
  if (name !== currentView) {
    if (BACK_ORIGIN.includes(name)) meBackFrom[name] = startHold ? "me" : currentView; // zagon na zadnjem zaslonu: Jaz
    prevView = currentView;
    hideOldToast();
  }
  currentView = name;
  syncCompetitionTab();
  if (name === "path" || name === "competition" || name === "exams") setBack(name);
  else if (name === "uci" && state.backTo === "uci") setBack("path"); // vrnitev v poskus porabi »← Laboratorij« (tema iz lekcije ne vodi v Laboratorij)
  if (name !== "topic") stopContestTimer();
  document.querySelectorAll(".tab").forEach((t) => t.classList.toggle("active", t.dataset.view === name));
  // Na telefonu so Napredek, Lige, Nastavitve in Račun pod zavihkom »Jaz«.
  // Skener iz kamere v Inštruktorju ostane pod zavihkom Inštruktor.
  if (name === "scan" && state.scanFromChat) $('#tabbar [data-view="chat"]')?.classList.add("active");
  else if (meView(name)) $('#tabbar [data-view="me"]').classList.add("active");
  // Računalnik: kar ni med glavnimi zavihki zgoraj, je pod »Jaz« (j, 17. 11. 2026).
  if (podJazZgoraj(name)) $("#me-tab-top").classList.add("active");
  // Bralnik zaslona: izbrani zavihek obeh menijev je trenutna stran (aria-current, ne vloga tab; A9).
  document.querySelectorAll(".topbar .tabs .tab, #tabbar .tab").forEach((t) => (t.classList.contains("active") ? t.setAttribute("aria-current", "page") : t.removeAttribute("aria-current")));
  pinSnapshot(); // posnetek zadnjega zaslona (zagon) ostane na svojem mestu, pravi pogled se pripravi pod njim
  document.querySelectorAll(".view").forEach((v) => {
    if (!v.classList.contains("in-okno") && !v.hasAttribute("data-posnetek")) v.hidden = v.id !== `view-${name}`;
  });
  initView(name, notes);
  syncMeBack(name);
  if (away("scan")) leaveScan(), scanFromChat(false);
  if (away("games")) leaveGames();
  if (away("zvezek")) zvezekMod.now()?.leaveZvezek(); // shrani neshranjene strani, vrne spodnjo vrstico
  if (away("corner")) closeBoard();
  hideKeyboard(); // odhod z zaslona: Evklidova tipkovnica se zapre (public/tipkovnica.js)
  closeCalcOverlay();
  if (name !== "topic") closePad();
  if (name !== "topic" && name !== "cards") setActiveMode(null);
  refreshBubble();
  peekBar(false, true);
  window.scrollTo(0, 0);
  if (!startHold) startDone();
  rememberScreen();
  snapshotSoon();
}
// Konec zagona: oznaki na <html> in posnetek zadnjega zaslona izginejo skupaj, pravi pogled se pokaže v istem izrisu.
const startShot = () => document.querySelector("main[data-posnetek]");
const startDone = () => {
  zasloniPozneje(); // moduli drugih zaslonov po prvem izrisu (zgoraj)
  if (ZACETEK?.konec) return ZACETEK.konec(true); // true: app.js je pripravljen (dotik na Učni poti s strežnika se izvede)
  document.documentElement.removeAttribute("data-zacetek");
};
// Posnetek pripnemo na njegovo mesto, pravi pogled se pod njim izriše neviden (style.css html[data-zacetek-pod]).
function pinSnapshot() {
  const shot = startShot();
  const root = document.documentElement;
  if (!shot || root.hasAttribute("data-zacetek-pod")) return;
  const r = shot.getBoundingClientRect();
  Object.assign(shot.style, { top: `${r.top + scrollY}px`, left: `${r.left + scrollX}px`, width: `${r.width}px`, height: `${r.height}px` });
  root.setAttribute("data-zacetek-pod", "");
}
// Po clearPrivate (odjava, 401) in med zaklepom do naslednje izbire profila (znova) brez zapisa (pregled #560 A2, A3).
const shotClosed = () => ZACETEK?.lahkoShrani?.() === false;
function rememberScreen() {
  if (!ZACETEK || shotClosed() || !state.student || ["onboard", "auth", "account", "zvezek"].includes(currentView) || document.body.classList.contains("auth-mode")) return;
  const rec = { v: currentView, t: Date.now(), s: state.student.id };
  if (currentView === "uci" && uciTab() === "textbook" && openLessonId()) rec.l = openLessonId();
  if (currentView === "topic" && state.topicFx && state.topic?.id) rec.p = state.topic.id;
  localStorageSet(ZACETEK.KEY, JSON.stringify(rec));
  return rec;
}
// Posnetek zadnjega zaslona za hiter zagon (public/posnetek.js, naložen po zagonu; zacetek.js ga pokaže ob odprtju).
let shotMod = null;
const loadShot = () => import("../posnetek.js").then((m) => (shotMod = m)).catch(() => null);
// a = lastnik naprave, z = profil z geslom (zacetek.js počaka strežnik); zaklenjen ali brez gesla: null (izbris).
function shotMeta() {
  const s = state.student;
  if (!s || s.locked || (accountsOn() && s.needs_password)) return null;
  return { a: localStorageGet(ZACETEK.OWNER || "evklid.offline.owner"), z: s.needs_password === false ? 1 : 0 };
}
// Tudi ne ob oknu zaklepa (423) ali ko na napravi ni več izbran ta profil.
const shotAllowed = () =>
  !shotClosed() && !document.getElementById("lock-overlay") && !!state.student && localStorageGet("studentId") === String(state.student.id) && !startHold && !startShot();
// Med zamrznitvijo Laboratorija in 3D sveta se »Uči se« ob odprtju pokaže na Učbeniku (uci-se.js UCI_ODPRI_UCBENIK):
// posnetek drugega zavihka bi ob zagonu za trenutek pokazal ta zavihek, nato bi preskočil na Učbenik. Zato posnetka ni
// (ob odprtju okostje); zadnji zaslon (v: "uci") ostane.
const shotWrongTab = () => UCI_ODPRI_UCBENIK && currentView === "uci" && uciTab() !== "textbook";
function saveSnapshot() {
  if (shotClosed()) return;
  const rec = rememberScreen();
  if (!ZACETEK?.POSNETEK || !shotAllowed()) return;
  if (shotWrongTab()) return localStorageRemove(ZACETEK.POSNETEK);
  if (shotMod) shotMod.shrani(ZACETEK.POSNETEK, rec, shotMeta());
  else loadShot().then((m) => m && shotAllowed() && (shotWrongTab() ? localStorageRemove(ZACETEK.POSNETEK) : m.shrani(ZACETEK.POSNETEK, rememberScreen(), shotMeta())));
}
function dropOtherShot(id) {
  if (!ZACETEK?.POSNETEK) return;
  let shot = null;
  try {
    shot = JSON.parse(localStorageGet(ZACETEK.POSNETEK) || "null");
  } catch {}
  if (shot && String(shot.s) !== String(id)) localStorageRemove(ZACETEK.POSNETEK);
}
// Med uporabo: nekaj sekund po menjavi pogleda (telefon lahko aplikacijo v ozadju ustavi brez dogodka).
let shotTimer = 0;
function snapshotSoon() {
  clearTimeout(shotTimer);
  shotTimer = setTimeout(() => (window.requestIdleCallback || setTimeout)(() => document.visibilityState === "visible" && saveSnapshot()), 4000);
}
// Zaslon za odprtje: zapis istega profila, mlajši od 12 ur, in pogled, ki ga ta profil ima; sicer null (Učna pot).
function startScreen() {
  const rec = startRec;
  const v = ZACETEK?.izberi(rec, Date.now());
  if (!v || v === "path" || !state.student || Number(rec.s) !== state.student.id) return null;
  if (v === "topic") return typeof rec.p === "string" && rec.p ? { v, p: rec.p } : null;
  if (!document.querySelector(`.tab[data-view="${v}"]:not([hidden]), #view-me [data-go="${v}"]:not([hidden])`) || !document.getElementById(`view-${v}`)) return null;
  return { v, l: v === "uci" && uciTab() === "textbook" && typeof rec.l === "string" ? rec.l : null };
}
async function openStartScreen(z) {
  await pripraviIzris().catch(() => null); // zadnji zaslon ima skoraj vedno formule: brez nadomestkov
  if (z.v === "topic") {
    try {
      await openTopic(z.p);
    } catch {} // brez povezave ali tema ne obstaja več: ostane Učna pot
    return;
  }
  if (z.l) openLesson(z.l);
  else showView(z.v);
}
// Točka B2 (pilot): odprtje dela aplikacije se zabeleži na strežniku (server/jedro/odpiranje-delov.js) največ enkrat na dan,
// del in profil; strežnik hrani samo prvi in zadnji dan ter število dni. Brez povezave ali 5xx: poskusi ob naslednjem odprtju.
const DEL_POGLEDA = { chat: "instruktor", topic: "vadnica", cards: "vadnica", exams: "vadnica", competition: "vadnica", games: "igre" };
const odprtoDanes = new Set();
function odprto(del) {
  const id = state.student?.id;
  if (!id || !del || brezStetja) return;
  const k = `${id}:${del}:${new Date().toISOString().slice(0, 10)}`;
  if (odprtoDanes.has(k)) return;
  odprtoDanes.add(k);
  const ne = () => odprtoDanes.delete(k);
  fetch(`/api/students/${id}/odprto`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ del }), keepalive: true })
    .then((r) => r.ok || r.status < 500 || ne()) // 4xx (npr. profil odprt drugje) se ne popravi s ponovitvijo
    .catch(ne);
}
// Priprava pogleda ob prikazu (glavni del ali premično okno); ne spremeni trenutnega pogleda in zgodovine.
function initView(name, notes = false) {
  odprto(DEL_POGLEDA[name]);
  if (name === "chat") {
    freshChatIfStale();
    zgodovinaVidna();
    pripraviZaznavalnik();
    prefetchConversations(); // računalnik: seznam pogovorov je ob klepetu
  }
  if (name === "me") {
    renderMe();
    whenIdle(prefetchLeague); // naslednji klik z »Jaz«: Lige rabijo strežnik, ostale vrstice ne
  }
  if (name === "settings") {
    fillSettingsForm();
    $("#settings-account").hidden = $("#account-tab").hidden;
    loadUsage();
  }
  if (name === "progress") loadProgress();
  if (name === "schedule") showSchedule();
  if (name === "uci") showUci();
  if (name === "scan") showScan();
  if (name === "league") loadLeague(state.student.id);
  if (name === "path") {
    loadPath();
    preveriAnketo(); // B3: anketa po 7 dneh (public/pilot/anketa-teden.js)
  }
  if (name === "competition") (regionalExams() ? loadExams() : loadCompetition());
  if (name === "exams") loadExams();
  if (name === "feedback") showFeedback();
  if (name === "pilot") showPilot();
  if (name === "games") showGames();
  if (name === "zbirke") {
    showZbirke(zbOpen.item, zbOpen.from);
    zbOpen = {};
  }
  if (name === "corner") showCorner();
  if (name === "cards") {
    setActiveMode("cards");
    if (notes) showNotes();
    else showFlashcards();
  }
  if (name === "graph") showGraph();
  if (name === "zvezek") showZvezek();
}

// ---------- spodnja vrstica se pri branju umakne (telefon, tablica na dotik; touch.css) ----------
// Vrstica, ki je zaradi neuporabe (body.tb-mir) ali vrnitve iz nje (tb-vraca) pritrjena, ni zaslon za branje (noga.js).
const barAuto = () => !!tabbarEl && !document.body.matches(".tb-mir, .tb-vraca") && getComputedStyle(tabbarEl).position === "fixed";
const typing = () => !!document.activeElement?.matches?.('textarea, [contenteditable="true"], input:not([type="checkbox"], [type="radio"], [type="range"], [type="button"], [type="submit"])');
const NO_SWIPE = "#tabbar, canvas, input[type=range], .pad, .graph-slot, .demo, .okno, .tour";
// soon (menjava pogleda): --tabbar-h preverimo v naslednjem okvirju pred risanjem; branje sloga sredi tapa je vsililo
// slog in postavitev novega pogleda. Zapis šele tam pa je za tapom (ko je brskalnik slog novega pogleda že preračunal)
// preračunal slog cele strani še enkrat (spremenljivka na :root; Nazaj iz teme, kliki 20. 11. 2026), zato v tapu takoj
// zapišemo vrednost, ki jo je imel ta zaslon zadnjič (z istimi razredi na body); okvir jo le potrdi.
// Pokazana vrstica (drsenje) ga popravi takoj, da vrstica za pisanje ne ostane pod njo.
let tabbarRaf = 0;
// Ob spremembi velikosti okna pozabimo vse (branje innerWidth bi sredi tapa vsililo slog in postavitev).
const tabbarZadnja = new Map();
const tabbarKljuc = () => `${document.querySelector("body > main.view:not([hidden]):not(.in-okno)")?.id}|${document.body.className}`;
function peekBar(on, soon = false) {
  if (on && typing()) on = false;
  if (document.body.classList.contains("tb-peek") !== on) document.body.classList.toggle("tb-peek", on);
  if (!soon) return void syncTabbarH();
  const kTap = tabbarKljuc();
  const prej = tabbarZadnja.get(kTap);
  if (prej) setTabbarH(prej);
  cancelAnimationFrame(tabbarRaf);
  tabbarRaf = requestAnimationFrame(() => {
    tabbarRaf = 0;
    const v = syncTabbarH();
    if (v) tabbarZadnja.set(kTap, v).set(tabbarKljuc(), v);
  });
}
// Odprta lekcija v Učbeniku (j 2026-11-04): vrstica ostane skrita med branjem in se pokaže šele ob robu, torej s
// potegom navzgor, ko je lekcija že na dnu, ali s potegom navzdol, ko je že na vrhu. Rob šteje ob začetku potega,
// zato isti poteg, ki pripelje do dna, vrstice še ne pokaže. Drugje se pokaže ob vsakem drsenju nazaj gor.
const lessonEdge = (target) => {
  const v = target?.closest?.("#view-textbook");
  if (!v || !v.querySelector(".tb-lesson-grid")) return null;
  return { top: v.scrollTop <= 1, bottom: v.scrollTop + v.clientHeight >= v.scrollHeight - 2 };
};
// up = drsenje proti vrhu (poteg prsta navzdol, kolešček gor). Lekcija, ki se ne drsi (kratek korak), je na obeh
// robovih hkrati: vsak navpični poteg vrstico pokaže (skrije jo šele poteg sredi daljšega koraka).
const barWanted = (up, edge) => (edge ? (up ? edge.top : edge.bottom) : up);
// Klepet, odprt z »Vprašaj inštruktorja« v poli (vadnica.js oursTutor): ← in Nazaj vrneta na stran pole in polo
// odpreta znova pri isti nalogi (UX maturanta 5). Velja le za ta pogovor, dokler je klepet odprt.
// okno: gumb »Nazaj na: …« deluje tudi, ko je Inštruktor v premičnem oknu (poskus ali 3D je tedaj glavni pogled).
function chatReturnBack({ okno = false } = {}) {
  const r = state.chatReturn;
  if ((currentView !== "chat" && !(okno && isFloating("chat"))) || !r || !returnConvOk(r)) return false;
  state.chatReturn = null;
  showView(r.view);
  r.open();
  return true;
}

// Zavihek pogleda v premičnem oknu okno le prinese v ospredje (branje, vnos in drsenje v njem ostanejo).
// »Uči se« kot celota (gumb zgoraj ali spodaj, vrstica v Vodiču po aplikaciji, zavihek, povlečen v okno) iz drugega
// pogleda: med zamrznitvijo Učbenik (uci-se.js odpriUci, j 1. 12. 2026). Poti z določenim zavihkom tega ne kličejo.
function uciKotCelota(view) {
  if (view === "uci" && currentView !== "uci" && !isFloating("uci")) odpriUci();
}

// Tipka Nazaj (Android, aplikacija na začetnem zaslonu, APK, brskalnik) gre po plasteh (j 2026-11-10):
// okno ali tipkovnica → podstran (lekcija, poskus, igra) → seznam → … → Učna pot; na Učni poti sta za izhod
// potrebna dva pritiska (ob prvem obvestilo). Zgodovina ima tri ravni in se ne nabira:
//   0  vstop (zapis brskalnika, history.state brez »stm«); od tu Nazaj zapusti aplikacijo,
//   1  Učna pot ({ stm: 2 }, »varovalo«): Nazaj z nje pride na raven 0, kjer pokažemo obvestilo,
//   2  trenutni pogled ali okno na Učni poti ({ stm: 1, v }).
// Vsak pritisk Nazaj je popstate; po njem zapis, s katerega smo prišli, postavimo nazaj (keep / ensureGuard).
// APK (mobile/src/app/web.tsx) gre nazaj po isti zgodovini (goBack), zato tam ni treba ničesar spreminjati.
let currentView = "path";
let prevView = "path"; // za gumb Nazaj v glavi klepeta (telefon)
const BACK_ORIGIN = ["schedule", "exams", "competition", "scan", "pilot"]; // »←« na teh podstraneh: meBackTarget (skener in pilot (kartica preizkusa) se odpreta tudi z Učne poti)
const meBackFrom = {};
let fromBack = false;
const EXIT_MS = 3500; // toliko je vidno tudi obvestilo (toast)
const atTop = () => history.state?.stm !== 1;
const atEntry = () => history.state?.stm == null; // raven 0
// Odprto okno <dialog> (kviz, video, namestitev …): kot Esc. Okno, ki zaprtje ureja samo (cancel), odloči samo.
function closeTopDialog() {
  const dlg = [...document.querySelectorAll("dialog[open]")].pop();
  if (!dlg) return false;
  if (dlg.dispatchEvent(new Event("cancel", { cancelable: true }))) dlg.close();
  return true;
}
// Majhna okna, ki jih zapre Esc (meni porabe, izbira predmeta, spustni seznam, ogled predmeta zbirke …): Nazaj
// pošlje Esc in pogleda, ali se je na strani kaj zaprlo. Polja za pisanje ga ne dobijo (tam Esc briše vnos).
function closeByEsc() {
  const sig = () => [document.querySelectorAll("[hidden]").length, document.querySelectorAll("body *").length, document.querySelectorAll(".open, [open], [aria-expanded='true']").length].join();
  const before = sig();
  const ev = new KeyboardEvent("keydown", { key: "Escape", bubbles: true, cancelable: true });
  document.body.dispatchEvent(ev);
  return ev.defaultPrevented || sig() !== before;
}
// Telefon: spodnja vrstica je v postavitvi, tudi ko se na zaslonu za branje (klepet, tema, kalkulator) umakne. Takrat je
// position: fixed (touch.css) in offsetParent je vedno null, zato beremo display.
const tabbarShown = () => getComputedStyle($("#tabbar")).display !== "none";
// En korak Nazaj: zapre najvišjo plast ali odpre pogled nad trenutnim. Vrne false, ko na Učni poti ni česa zapreti.
function backStep(wasOverlay) {
  // Okna in meniji: Nazaj jih le zapre, pogled ostane.
  if (closeTopDialog()) return true;
  // »Povečaj risbo« v poskusu (public/sim/lab.js): vrhnja plast nad vsem, Nazaj jo zapre in poskus ostane odprt.
  const povecava = document.querySelector(".demo-stage.lab-povecano .lab-zoom");
  if (povecava) {
    povecava.click();
    return true;
  }
  // Okno pomena črke (formula-info.js), pola, meni pod klobukom ali profilom.
  if (closeFormulaPop() || closePaperViewer() || closeOurPaper() || closeQuickStart() || closeProfileMenu()) return true;
  if (installSheetOpen()) {
    closeInstallSheet({ fromBack: true });
    return true;
  }
  if (document.querySelector(".razpri")) {
    closeFull({ dismiss: true }); // okno s celim besedilom (public/vmesnik/razpri.js)
    return true;
  }
  // Evklidova tipkovnica (public/tipkovnica.js) in plošča za risanje čez cel zaslon (public/vaja/pad.js).
  if (keyboardOpenFor()) {
    hideKeyboard({ blur: true });
    return true;
  }
  if (padIsSheet()) {
    closePad();
    return true;
  }
  // Kalkulator čez cel zaslon: najprej plast v njem (plošča funkcij ali konstant, meni vrstice grafa, povečan graf), nato okno.
  if (calcOverlayOpen()) {
    if (!calcBack({ tabs: true })) closeCalcOverlay({ fromBack: true }); // tudi prejšnji zavihek kalkulatorja
    return true;
  }
  if (cornerBack()) return true;
  // Poskus, ki ga je odprl inštruktor (okno nad pogovorom, public/klepet/odpri.js).
  if (simOverlayOpen()) {
    closeSimOverlay();
    return true;
  }
  // 3D čez cel zaslon (»Uči se« → 3D svet ali povezava iz lekcije) tudi, ko je »Uči se« v premičnem oknu nad drugim pogledom.
  if (isOpen3d()) {
    leaveUci();
    return true;
  }
  // Premično okno ali spodnji list (public/okna.js, npr. klepet iz mehurčka): nad pogledom, pod plastmi zgoraj. Prej ga
  // Nazaj ni zaprl (Esc iz closeByEsc ne pride do okna): na Učni poti se je pokazalo »Še enkrat pritisni Nazaj« (UX-123).
  // Seznam pogovorov (☰) v listu klepeta je nad klepetom, zato gre prej.
  if (isFloating("chat") && $(".sidebar").classList.contains("open") && $("#toggle-sidebar").offsetParent) {
    setSidebar(false);
    return true;
  }
  if (closeTopWindow({ naPoti: currentView === "path" })) return true;
  if (wasOverlay && currentView === "path") return true;
  if ($("#tour") && !$("#tour").hidden) {
    startTour.end?.(); // Nazaj zapre vodič (kot Esc ali »Preskoči«)
    return true;
  }
  if ($(".sidebar").classList.contains("open") && $("#toggle-sidebar").offsetParent && tabbarShown()) {
    setSidebar(false); // seznam pogovorov na telefonu
    return true;
  }
  // Plast v pogledu Kalkulator; šele za 3D in drugimi plastmi, ki ga prekrijejo.
  if (currentView === "graph" && calcBack({ tabs: true })) return true;
  // Podstran pogleda: lekcija → kazalo, poskus → seznam, igra → seznam iger …
  if (currentView === "uci" && uciBack({ textbookBack, labBack, lessonId: openLessonId() })) return true;
  if (currentView === "games" && gamesBack()) return true;
  if (currentView === "scan" && scanBack()) return true;
  if (currentView === "scan" && state.scanFromChat) return showView("chat"), true; // skener iz kamere v Inštruktorju
  if (closeByEsc()) return true;
  if (chatReturnBack()) return true;
  if (currentView === "path") return false;
  const subMe = currentView !== "me" && (meView(currentView) || podJazZgoraj(currentView));
  // Telefon: s podstrani »Jaz« nazaj na »Jaz« (tudi s Kalkulatorja, saj tja vodi tudi gumb ← v njegovi glavi).
  // Tema ali naloge s Tekmovanj ali iz »NPZ in matura«: nazaj na ta seznam.
  // Urnik, NPZ/matura, Tekmovanja: tja, od koder je učenec prišel (kot gumb »←«, meBackTarget).
  const up = subMe && (tabbarShown() || podJazZgoraj(currentView)) ? (BACK_ORIGIN.includes(currentView) ? meBackTarget(currentView) : "me") : currentView === "topic" && ["competition", "exams", "uci"].includes(state.backTo) ? state.backTo : "path";
  if (up !== "path") {
    showView(up); // zapis v zgodovini doda showView (syncHistory)
    return true;
  }
  fromBack = true;
  try {
    showView("path");
  } finally {
    fromBack = false;
  }
  return true;
}

// Glavni zavihki zgornje vrstice na računalniku; vse ostalo s strani »Jaz« je pod zavihkom »Jaz« (index.html data-pod-jaz).
// Šesto mesto sledi cilju kot četrto na telefonu (UX-111, j 1. 12. 2026): pri cilju NPZ ali matura »NPZ«/»Matura«,
// Tekmovanja so takrat pod Jaz; sicer Tekmovanja zgoraj, NPZ in matura pod Jaz.
const TOP_MAIN = ["path", "uci", "chat", "scan", "graph"];
const topPrep = () => (tabbarFourth() === "exams" ? "exams" : "competition");
const podJazZgoraj = (name) => name !== "me" && !TOP_MAIN.includes(name) && name !== topPrep() && (meView(name) || name === "exams");
const ME_VIEWS = ["me", "progress", "league", "settings", "account", "feedback", "graph", "games", "corner", "schedule", "zbirke", "scan", "pilot", "zvezek"];
// Četrto mesto spodnje vrstice: Laboratorij ali »NPZ in matura« (ko je cilj NPZ/matura); kar ni tam, je pod »Jaz«.
const meView = (name) => ME_VIEWS.includes(name) || (!!name && offTabbarViews().includes(name));
// Zbirke in nagradna pot: odpre pogled, po želji s predmetom v pogledu »preglej« (from = pogled za Nazaj).
let zbOpen = {};
function openZbirke(item = null, from = null) {
  zbOpen = { item, from };
  showView("zbirke");
}
// Obvestilo o novih predmetih po nalogi ali pogovoru (z gumbom v zbirke).
function unlockedHtml(ids) {
  const text = unlockedText(ids);
  if (!text) return "";
  return `<button type="button" class="fb mastered pop zb-unlocked" data-zb="${escapeHtml(ids[0])}">${itemThumb(ids[0], 40)}<span>${escapeHtml(text)}</span>${icon("chevron-right")}</button>`;
}
function renderMe() {
  const s = state.student;
  if (!s) return;
  meCard($("#me-zbirke"));
  $("#me-avatar").textContent = (s.name || "?").trim().charAt(0).toUpperCase();
  $("#me-name").textContent = s.name;
  $("#me-level").textContent = $("#path-select").selectedOptions[0]?.textContent.replace(t("path.myLevel"), "") || "";
  $("#me-xp").textContent = state.xp?.total ?? $("#xp-total").textContent;
  paintMeLevel();
  $("#me-streak").textContent = $("#xp-streak").textContent;
  $("#me-account").hidden = $("#account-tab").hidden;
  $("#me-feedback").hidden = $("#feedback-tab").hidden;
  $("#me-zvezek").hidden = !zvezekOn();
  loadMeOverview();
}
// Pregled na strani Jaz (j, 4. 11. 2026: prazen spodnji del strani naj bo izkoriščen): koledar aktivnosti,
// »Nadaljuj« (današnji trening) in prihodnji testi iz Urnika. Brez povezav, ki so tik ob njem že na zaslonu
// (j, 12. 11.): Učna pot in Inštruktor sta v spodnji vrstici, Napredek in Urnik v seznamu nad pregledom.
async function loadMeOverview() {
  const box = $("#me-overview");
  const id = state.student?.id;
  if (!box || !id) return;
  if (box.dataset.for !== String(id)) box.innerHTML = ""; // pregled prejšnjega profila ne ostane na zaslonu
  box.dataset.for = id;
  const [p, sch] = await Promise.all([api(`/api/students/${id}/progress`).catch(() => null), api(`/api/students/${id}/schedule`).catch(() => null)]);
  if (state.student?.id !== id) return;
  if (!p && !sch) return void (box.innerHTML = `<p class="muted">${t("lock.offline")}</p>`);
  const events = (sch?.schedule?.events || []).filter((e) => e.daysLeft >= 0).slice(0, 4);
  const when = (n) => (n === 0 ? t("test.today") : n === 1 ? t("test.tomorrow") : t("test.inDays", { n }));
  const row = (go, ic, title, sub = "") =>
    `<button type="button" class="list-row" data-me="${go}"><span class="ic">${icon(ic)}</span><span class="lr-text"><b>${title}</b>${sub ? `<small>${sub}</small>` : ""}</span>${icon("chevron-right")}</button>`;
  box.innerHTML = `
    <div class="card me-akt">
      <div class="me-ov-head"><h2>${t("akt.title")}</h2></div>
      ${heatmapHtml(p?.xpDays || [])}
    </div>
    <div class="card me-next">
      <h2>${t("qs.title")}</h2>
      <div class="list-card">
        ${row("daily", "zap", t("daily.title"), t("daily.about"))}
      </div>
    </div>
    <div class="card me-tests">
      <div class="me-ov-head"><h2>${t("sch.upcoming")}</h2></div>
      ${
        events.length
          ? `<div class="list-card">${events
              .map((e) => row("schedule", "clipboard-check", escapeHtml(e.name), `${escapeHtml(celDatum(new Date(`${e.date}T12:00:00`).toLocaleDateString(locale(), { weekday: "short", day: "numeric", month: "numeric" })))}${LOCILO}${when(e.daysLeft)}`))
              .join("")}</div>`
          : `<p class="muted">${t("sch.noEvents")}</p><button type="button" class="secondary" data-me="schedule">${icon("plus")} ${t("sch.addTest")}</button>`
      }
    </div>`;
  hydrateIcons?.(box);
}
// Raven z vrstico napredka na strani Jaz.
function paintMeLevel() {
  const box = $("#me-lvl");
  if (!box) return;
  box.hidden = !state.xp;
  if (state.xp) {
    box.innerHTML = levelRowHtml(state.xp);
    $("#me-xp").textContent = state.xp.total;
    $("#me-streak").textContent = state.xp.streak;
  }
}
// Nastavitve v skupinah (<details data-skupina>, index.html): odprta je Učenje, druge skupine si naprava zapomni
// (localStorage evklid.nastavitveSkupine). Pred skokom na polje se odprejo vse skupine nad njim.
const SKUPINE_KEY = "evklid.nastavitveSkupine";
function odpriNastavitev(el) {
  for (let d = el?.closest("details"); d; d = d.parentElement?.closest("details")) d.open = true;
  return el;
}
function openSchoolSettings() {
  showView("settings");
  const el = odpriNastavitev($("#settings-form .level-field")) || $("#settings-form");
  requestAnimationFrame(() => {
    el?.scrollIntoView({ behavior: "smooth", block: "start" });
    const card = $('#settings-form [data-skupina="sola"]') || $("#settings-form");
    card?.classList.remove("flash-target");
    void card?.offsetWidth;
    card?.classList.add("flash-target");
  });
}

// ---------- premična okna in mehurček inštruktorja (public/okna.js) ----------

// Ukaz inštruktorju »odpri kalkulator«: okno ob klepetu (telefon: spodnji list), kalkulator v pravem načinu.
async function openFromTutor({ view, mode } = {}) {
  if (!document.getElementById(`view-${view}`)) return;
  // Učbenik, Laboratorij, 3D svet: zavihek pogleda »Uči se« (v oknu ali glavnem delu).
  if (UCI_TABS.includes(view)) {
    const sameTab = uciTab() === view;
    setUciTab(view);
    if (isFloating("uci")) focusWindow("uci");
    if (currentView === "uci" || isFloating("uci")) return sameTab || showUci();
    view = "uci";
  }
  const calc = () => view === "graph" && mode && setCalcMode(mode);
  if (currentView === view) return calc();
  if (!windowsOn() || !openWindow(view, { side: "right" })) {
    if (view === "graph") return openCalcOverlay({ mode: mode || calcMode, backLabel: t("nav.chat") });
    return showView(view);
  }
  calc();
}

// Ločnice med deli strani (public/razdelilnik.js, docs/oblikovanje.md »Spreminjanje velikosti delov«):
// širina stranskega dela v px; min/max varujeta, da noben del ni neuporabno ozek.
function splitOpts(name) {
  const base = { label: t("split.resize"), labelKey: "split.resize", hint: t("split.hint"), hintKey: "split.hint" };
  const o = {
    chat: { side: "start", min: 200, max: 480, otherMin: 420, collapse: true },
    path: { side: "start", min: 300, max: 620, otherMin: 420 },
    topic: { side: "end", min: 320, max: 900, otherMin: 400, grid: () => $("#topic-content > .topic-grid, #topic-content > .session-grid") },
    lesson: { side: "end", min: 320, max: 900, otherMin: 400, grid: () => $("#view-textbook > .tb-lesson-grid.has-side") },
    gc: { side: "start", min: 280, max: 640, otherMin: 320, varName: "--gc-panel" },
    sc: { side: "end", min: 320, max: (a) => Math.max(720, Math.round(a * 0.75)), otherMin: 280 }, // desni del: zaslon in tipkovnica
  }[name];
  return { ...base, key: name, varName: `--split-${name}`, ...o };
}

// Kartica: črke dobijo pomen po predmetu in temi kartice ter po drugi strani kartice (vprašanje ↔ odgovor).
const cardRich = (text, c, other = "") =>
  withFormulaSubject(c?.subject || state.student?.settings?.subject || "MAT", () => renderRich(text), null, [c?.topic, other].filter(Boolean).join("\n"));

// Urnik (public/napredek/schedule.js): po spremembi se osvežita kartica »Danes imaš …« in Priprava na test.
function scheduleChanged() {
  if (currentView === "schedule") showSchedule();
  renderStageHome();
  refreshModes();
}

// Začetna stran po stopnji (public/napredek/zacetna.js, j 2026-11-01): kartica »Danes imaš …«, kartica stopnje
// (OŠ igre, SŠ matura, faks Moj študij z izpitnimi roki) in vrstni red kartic na Učni poti.
async function renderStageHome() {
  if (!state.student) return;
  const sid = state.student.id;
  await renderScheduleCard($("#schedule-card"));
  if (state.student?.id !== sid) return; // med nalaganjem zamenjan profil
  const level = stopnja(state.student.settings);
  const schedule = lastSchedule(sid);
  const box = $("#stage-card");
  box.innerHTML = stageCardHtml(level, { games: gamesOn(state.student.settings), exams: siExams(), schedule, t, esc: escapeHtml });
  box.hidden = !box.innerHTML;
  uvrstiKartice($("#view-path .path-side"), vrstniRed(level, schedule));
}
// Mnenje člana pilota (public/pilot/mnenje.js): Jaz → »Povej mnenje«, vprašanje največ enkrat na teden. Modul se naloži
// šele, ko je profil član pilota ali je kot bivši član dal dovoljenje za objavo (`published`, odgovor /pilot: opinion),
// da ga lahko prekliče (GDPR čl. 7(3)); ne ob prvem odprtju. Ob menjavi na profil brez pilota vrstico skrije.
let opinionP = null;
function syncOpinion(member, published = false) {
  if (!member && !published && !opinionP) return;
  opinionP ||= import("../pilot/mnenje.js").then((m) => {
    m.initOpinion({ api, toast, getStudent: () => state.student });
    return m;
  });
  opinionP.then((m) => m.loadOpinion()).catch(() => (opinionP = null));
}

export { fxDeps, fxSubject, initFormulaInfo, setFormulaSubject, subjectWithGlossary, fxOkolje, withFormulaSubject, prilagodiZdaj, pripraviIzris, tbDeps, initTextbook, showTextbook, openLesson, openLessonId, openTextbookLower, topicSubject, topicGlossary, topicScope, taskFxNow, setTaskFx, topicRich, renderUserText, showView, startShot, startDone, shotMod, loadShot, saveSnapshot, dropOtherShot, startScreen, openStartScreen, odprto, initView, barAuto, typing, NO_SWIPE, tabbarZadnja, peekBar, lessonEdge, barWanted, chatReturnBack, uciKotCelota, currentView, prevView, BACK_ORIGIN, meBackFrom, fromBack, EXIT_MS, atTop, atEntry, backStep, openZbirke, unlockedHtml, renderMe, paintMeLevel, SKUPINE_KEY, odpriNastavitev, openSchoolSettings, openFromTutor, splitOpts, cardRich, scheduleChanged, renderStageHome, syncOpinion };
