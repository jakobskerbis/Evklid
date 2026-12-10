// Evklid – odjemalec (brez ogrodja).
import { vnaprejGotovo } from "./zasloni-vnaprej.js"; // prvi: začne prenos zaslonov, ko so moduli preneseni (pred izvajanjem ostalih)
import "./vmesnik/restart-retry.js";
import "./odgovor.js";
import { icon, hydrateIcons } from "./icons.js";
import "./koticek/greek.js";
import { t, currentLang, regionFor } from "./i18n-osnova.js";
import { uiChain } from "./i18n/languages.js";
import "./nujno.js";
import "./regions.js";
import { mountLanguageCard } from "./profil/language.js";
import "./profil/dialects.js";

hydrateIcons();
import { initAccount, endPrerenderedLanding, prefetchAccountStatus, accountsOn, logout, renderAccount, predOdjavo } from "./racun/account.js";
import { captureSource } from "./strani/vir.js";
import "./vmesnik/razpri.js";
import { makeSplitter } from "./razdelilnik.js";
import { nastaviNogo } from "./vmesnik/noga.js";
import { initObrat } from "./vmesnik/obrat.js";
import { initOkna, isFloating, openWindow, closeWindow, focusWindow, refreshBubble, restoreWindows, tabHint, floatingViews, syncTabbarH } from "./okna.js";
import { initProfileMenu, refreshProfileButton } from "./racun/profile-menu.js";
import { initQuickStart } from "./profil/quick-start.js";
import { openPrintable, stopReading } from "./ucenje/gradiva.js";
import { initSubjectSwitch } from "./profil/subject-switch.js";
import { PACES, DEFAULT_PACE } from "./klepet/pace.js";
import "./klepet/izpis-toka.js";
import { createRenderer } from "./rich.js";
import { programsCache, SUBJECT_NAMES } from "./profil/programs.js";
import { levelLabel } from "./profil/level-picker.js";
import { initKeyboard, configureKeyboard, toggleKeyboard, hideKeyboard, keyboardOpenFor, keyboardLayer, setKeyboardContext, mountKeyboardSettings, obTipkovnici } from "./tipkovnica-lena.js";
import { hasFormula } from "./vnos-formul.js";
import { attachPrettify } from "./klepet/lepi-zapis.js";
import { stageUp } from "./napredek/level-up.js";
import { saveConfig, clearProfile } from "./offline.js";
import { initFeedback } from "./pilot/feedback.js";
import { initInstall } from "./vmesnik/install.js";
// Igre (games/, ~0,7 MB kode; naloge predmetov še ~0,1–0,4 MB na predmet, games/subjects/) se naložijo šele, ko jih učenec odpre, ali v mirnem trenutku po
// zagonu: prvo odprtje Evklida mora prenesti in zagnati pol manj kode (j, 2026-11-04: »stran deluje počasi«).
import { vzporedno, teme, zapomni, vadnica, topli } from "./kliki.js"; // kliki brez čakanja (pomnilniki, vnaprej)
import { gamesOn, backgroundLoadOk } from "./games/stage.js";
import { initUsageMeter, refreshUsageMeter } from "./racun/usage-meter.js";
import { initFullscreen } from "./vmesnik/fullscreen.js";
import { initSchedule } from "./napredek/urnik-kartica.js";
import "./napredek/zacetna.js";
import { initAnketa } from "./pilot/anketa-teden.js";
import { initUci, leaveUci, open3d, labFromLesson, labIsFromLesson, lessonFromLab, UCI_TABS } from "./ucenje/uci-se.js";
import { initTestNotice } from "./vmesnik/testna-verzija.js";
import "./napredek/xp-fx.js";
import * as izris from "./napredek/zacetna.js"; // izris Učne poti, skupen s strežnikom (server/jedro/pot-takoj.js)
import "./napredek/aktivnost.js";
import { readGoalFields, dismissReminder, wireDanes } from "./napredek/goal.js";
import "./napredek/goal-data.js";
import "./exam-papers.js";
// Zasloni, ki niso Učna pot (naloga hitrost, docs/meritve/prijavljen-mobilno-2026-11-19.md točka 2): skener z
// reševalnikom (scan/, ~65 KB stisnjeno) ter zbirke, avatar in lige (~55 KB) niso več del zagona. Naložijo se takoj po
// prvem izrisu zaslona (zasloniPozneje, ob koncu zagona) ali ob prvi uporabi, če je ta prej; prvi izris Učne poti na
// počasni povezavi tako ne čaka nanje. Ob neuspehu (brez povezave, nova različica) nov poskus z drugim naslovom (?r=).
const lenModul = (url, ob) => {
  let p = null;
  let n = 0;
  let mod = null;
  const load = () =>
    // Prvo nalaganje: vse odvisnosti modula hkrati (kliki.js vzporedno, seznam server/app.js LENI_MODULI).
    (p ||= (n++ ? import(`${url}?r=${n}`) : (vzporedno(url.replace(/^\.\//, "")), import(url))).then((m) => {
      if (mod !== m) {
        mod = m;
        ob?.(m);
      }
      return m;
    }).catch((err) => {
      p = null;
      throw err;
    }));
  return { load, now: () => mod };
};
const scanMod = lenModul("./scan/scan.js", (m) => scanDeps && m.initScan(scanDeps));
const zbMod = lenModul("./skupnost/zbirke-view.js", (m) => zbCtx && m.initZbirke(zbCtx));
// Vadnica (tema, naloge, serije), tekmovanja, NPZ in matura ter pretekle pole (public/vaja/vadnica.js, ~20 KB stisnjeno s
// tipkovnico za naloge pad.js) niso del prvega izrisa Učne poti: naložijo se takoj po njem (zasloniPozneje) ali ob prvi
// uporabi. Klic pred prihodom modula ga počaka; pogleda Tekmovanja ter NPZ in matura do takrat kažeta »Nalagam …«.
// Nastavitve naprave za inštruktorja (posnetek z vsakim sporočilom, predlog in sprememba iz odgovora) in obrazca
// »Prijavi napako«: v vrsti po prvem izrisu takoj za izrisom formul (zasloniPozneje), ob prvem sporočilu skoraj vedno že tu.
// Naložen modul se kliče takoj (isti vrstni red kot prej); posnetek sporočilo sicer počaka (brez modula gre brez njega).
const nastMod = lenModul("./klepet/chat-settings.js");
const applyDeviceSettings = nast("applyDeviceSettings");
const addProposal = nast("addProposal");
const prijMod = lenModul("./pilot/prijave.js");
const openAdminBug = prij("openAdminBug");
const openMsgReport = prij("openMsgReport");
const vadMod = lenModul("./vaja/vadnica.js");
const nextPractice = vad("nextPractice");
const learnWithTutor = vad("learnWithTutor");
const startSession = vad("startSession");
const loadExams = vadPogled("loadExams", "#exams-content");
const openOurs = vad("openOurs");
const paperTask = vad("paperTask");
// Kalkulator (public/kalkulator-zaslon.js; orodja v public/graph/ se naložijo ob prvi uporabi kot prej): po prvem izrisu
// Učne poti (zasloniPozneje) ali ob prvi uporabi; vprašanja »je odprto?« brez modula vrnejo »ne«.
const calcMod = lenModul("./kalkulator-zaslon.js");
const setCalcMode = calcCall("setCalcMode");
const openCalcOverlay = calcCall("openCalcOverlay");
const openGraphOverlay = calcCall("openGraphOverlay");
const calcTool = calcCall("calcTool");
const zvezekMod = lenModul("./zvezek/zvezek.js");
// Stran Urnik (public/napredek/schedule.js); kartica na Učni poti je v urnik-kartica.js.
const urnikMod = lenModul("./napredek/schedule.js");
// Moduli zaslonov, ki jih Učna pot ne rabi (Kotiček, Laboratorij, Kartice, naloge pilota, gumbi orodij pod odgovorom
// inštruktorja): po prvem izrisu (zasloniPozneje) ali ob prvi uporabi. init* si zapomni odvisnosti in jih modulu preda ob
// prihodu; klic, ki ga zaslon počaka, gre skozi load(); vprašanja »je odprto?« brez modula vrnejo »ne«.
const cornerMod = lenModul("./koticek/corner.js", (m) => cornerDeps && m.initCorner(cornerDeps));
const labMod = lenModul("./ucenje/laboratorij.js", (m) => labDeps && m.initLab(labDeps));
const cardsMod = lenModul("./vaja/flashcards.js", (m) => cardsDeps && m.initFlashcards(cardsDeps));
const pilotMod = lenModul("./pilot/pilot-naloge.js", (m) => pilotDeps && m.initPilot(pilotDeps));
// Kartica »Preizkus znanja« na vrhu Učne poti (#pot-preizkus, public/napredek/zacetna.js pilotPreizkusHtml; pilot, j 1. 12. 2026,
// UX-118): dokler prvi preizkus ni oddan. Trening ostane dosegljiv, a z obrobljenim gumbom (#view-path.pilot-prvi,
// feedback.css). Stanje pilota pride šele po prvem izrisu (pilot-naloge.js loadPilot → pilotCard(q)); do takrat velja
// zadnje znano stanje tega profila na napravi (osebni podatek: offline.*, odjava ga pobriše, public/offline.js), da
// kartica ob odprtju ne skoči in ne utripne pod posnetkom zadnjega zaslona. q: { i, n } (začet), {} (ni začet) ali null.
// Id ni #pilot-card: tega ima skrbnikova kartica merjenja v Računu (racun.js), ki je v DOM pred Učno potjo; pilotCard bi
// jo izpraznil in skril (#pilot-out, test/pilot/pilot-tabele.test.js).
const PILOT_KARTICA = "evklid.offline.pilot";
let pilotQ = null;
try {
  pilotQ = JSON.parse(localStorageGet(PILOT_KARTICA) || "null");
} catch {}
function pilotCard(q) {
  const sid = state.student?.id;
  if (q !== undefined) {
    if (q) pilotQ = { ...q, s: sid };
    else if (pilotQ?.s === sid) pilotQ = null; // zapis drugega profila na napravi ostane
    if (pilotQ) localStorageSet(PILOT_KARTICA, JSON.stringify(pilotQ));
    else localStorageRemove(PILOT_KARTICA);
  }
  const on = !!pilotQ && sid != null && pilotQ.s === sid;
  const el = $("#pot-preizkus");
  if (!el) return;
  el.hidden = !on;
  el.innerHTML = on ? izris.pilotPreizkusHtml(t, pilotQ) : "";
  $("#view-path").classList.toggle("pilot-prvi", on);
}
document.getElementById("pot-preizkus")?.addEventListener("click", (e) => {
  if (e.target.closest("[data-pn-pot]")) pilotMod.load().then((m) => m.openQuiz(), () => {});
});
// Gumbi orodij pod odgovorom inštruktorja (odpri.js): ob prihodu modula, če še ni naložen.
const openMod = lenModul("./klepet/odpri.js", (m) => openDeps && m.initOpen(openDeps));
const leagueMod = lenModul("./skupnost/leagues.js");
predOdjavo.add(() => leagueMod.now()?.vnaprejKonec?.());
document.addEventListener("pointerdown", vnaprejObDotiku, { capture: true, passive: true });
document.addEventListener("pointerover", (e) => e.pointerType === "mouse" && vnaprejObDotiku(e), { capture: true, passive: true });
import "./our-paper-key.js";
import { initDrsniki } from "./drsniki.js";
import { jeFaks } from "./stopnja.js";
import "./klepet/predlogi.js";
import { GUIDE } from "./vodic.js";
import "./placila/meja-placilo.js";
import { zdruzi } from "./datum.js";
// Deli vstopnega modula v public/aplikacija/ (samo deklaracije; vse, kar se ob zagonu izvede, ostane tu v istem vrstnem redu).
// Zgornji uvozi brez imen ostanejo, da se moduli izvedejo v istem vrstnem redu kot prej. Deljeno stanje: žive vezave ES modulov.
import { gamesMod, loadGames, initGames, leaveGames, scanDeps, initScan, showScan, leaveScan, startPilotScan, startTutorScan, zbCtx, initZbirke, nast, prij, vad, vadPogled, openTopic, calcCall, prefetchNext, calcBack, closeCalcOverlay, cornerDeps, initCorner, closeBoard, askInterests, labDeps, initLab, showLab, openLabExperiment, cardsDeps, initFlashcards, pilotDeps, initPilot, openDeps, initOpen, prefetchLeague, poZagonu, poObiskovalcu, obiskovalecKonec, cakajObiskovalca, vnaprejObDotiku, loadPaperViewer } from "./aplikacija/zasloni.js";
import { $, whenIdle, whenQuiet, serverIsDown, serverUpdating, sledi, apiSeq, apiOpen, kopija, apiGen, sprememba, api } from "./aplikacija/api.js";
import { fxDeps, fxSubject, initFormulaInfo, setFormulaSubject, subjectWithGlossary, fxOkolje, withFormulaSubject, pripraviIzris, tbDeps, initTextbook, showTextbook, openLesson, openTextbookLower, topicSubject, topicGlossary, topicScope, taskFxNow, setTaskFx, topicRich, showView, startShot, startDone, loadShot, saveSnapshot, startScreen, openStartScreen, odprto, initView, barAuto, typing, NO_SWIPE, tabbarZadnja, peekBar, lessonEdge, barWanted, chatReturnBack, uciKotCelota, currentView, prevView, fromBack, EXIT_MS, atTop, atEntry, backStep, openZbirke, unlockedHtml, SKUPINE_KEY, odpriNastavitev, openSchoolSettings, openFromTutor, splitOpts, cardRich, renderStageHome, syncOpinion } from "./aplikacija/pogledi.js";
import { loadStudents, onboard, selectStudent, keptPaper, openLocalPaper } from "./aplikacija/ucenci.js";
import { loadConversations, renderConversationList, renderEmptyChat, ideaClick, ideasKey, refreshIdeas, templeParts, renderState, markTopic, leaveChat, freshChatIfStale, openConversation, zgodovina, dopolniKmalu, setSidebar, syncBugButton, openChatBug } from "./aplikacija/pogovori.js";
import { ucniKontekstConv, askTutorFrom, openUstno, send, fillInput, chatDraftSave, chatDraftRestore, autoGrow, glasOk, glasZa, loadImage, clearImage, scanFromChat, scanToChat } from "./aplikacija/sporocila.js";
import { applyLite, serverVersion, unsentText, simMarked, reloadIfNewer, reloadOnceFor, tellPage, syncOfflineBanner, sendOffline, subjectChoices, pickSubject, levelPicker, fillDeleteCard, fillSettingsForm, studentUpdated, levelChanged } from "./aplikacija/nastavitve.js";
import { renderGoal, opomnikDanes, toast, escapeHtml, localStorageGet, localStorageSet, localStorageRemove, isCompTopic, diffBadge, refreshXp } from "./aplikacija/napredek.js";
import { refreshModes, setCardsDue, setActiveMode, goNew, showTestPrep, loadPath, fbText, regionalExams, siExams, examMode, prepBack, offTabbarViews, meBackTarget, meBackHtml, leaveHiddenGames, syncCompetitionTab, setBack, EXTRA_SESSIONS, addSession, extraSession, topicCache, choiceHtml, startTour, markFirstTask, CALC_MODES, calcOverlayOpen, calcSubject, calcChapter, mayPlot, plotFromText, checkTaskFits } from "./aplikacija/nacini.js";
const apiWarm = topli({ get: (url) => api(url, { ozadje: true }), gen: () => apiGen, ucenec: () => state.student?.id });
const prefetchGet = apiWarm.prefetch;
// Zapisi mimo api() (leagues.js, kviz.js, 3d/atlas.js s svojim fetch) to sporočijo z dogodkom.
addEventListener("evklid:sprememba", sprememba);

const MODE_NAMES = { A: t("chatMode.A"), B: t("chatMode.B") };

const isUni = (s) => jeFaks(s);

const state = {
  students: [],
  student: null,
  conversations: [],
  conversationId: null,
  sending: false,
  image: null, // { media_type, data, url }
};
// Vrnitev iz klepeta (chatReturnBack): { view, open, conv, oznaka? }. Z oznako (poskus, 3D model) je nad vnosnim poljem
// gumb »Nazaj na: …«, da se učenec vrne tudi na računalniku, kjer ni gumba ← v glavi klepeta.
let chatReturnVal = null;
Object.defineProperty(state, "chatReturn", {
  get: () => chatReturnVal,
  set: (v) => {
    chatReturnVal = v || null;
    syncChatReturn();
  },
  enumerable: true,
});
// Posnetek poskusa ali 3D modela za naslednje vpisano sporočilo (askTutorFrom); vrstica »Inštruktor vidi …« mu sledi.
let ucniKontekstVal = null;
const ucniKontekstOk = () => !!ucniKontekstVal && ucniKontekstConv === (state.conversationId ?? "nov");
Object.defineProperty(state, "ucniKontekst", {
  get: () => ucniKontekstVal,
  set: (v) => {
    ucniKontekstVal = v || null;
    syncChatReturn();
  },
  enumerable: true,
});
// Vrnitev velja le v pogovoru, kjer je bilo vprašanje (conv); »nov« = še neustvarjen pogovor (pregled 2, #963).
const returnConvOk = (r) => r.conv === null || r.conv === (state.conversationId ?? "nov");
function syncChatReturn() {
  const b = document.getElementById("chat-return");
  if (!b) return;
  const ime = chatReturnVal?.oznaka && returnConvOk(chatReturnVal) ? String(chatReturnVal.oznaka).slice(0, 80) : "";
  b.hidden = !ime;
  // Kaj inštruktor ve (faza B): ena vrstica pod gumbom, dokler posnetek ni poslan.
  const ve = document.getElementById("chat-kontekst");
  const k = ucniKontekstOk() ? state.ucniKontekst : null;
  const kaj = !k ? "" : k.sourceType !== "lab" ? "chat.ctx3d" : k.measurements?.vrstice?.length ? "chat.ctxLabRows" : k.parameters?.length ? "chat.ctxLab" : "";
  if (ve) {
    ve.hidden = !kaj;
    ve.textContent = kaj ? t(kaj, { n: k.measurements?.vrstice?.length || 0 }) : "";
  }
  if (!ime) return b.replaceChildren();
  b.innerHTML = `${icon("undo-2", "i-dir")}<span></span>`;
  b.lastChild.textContent = t("chat.returnTo", { ime });
}
const fxMod = lenModul("./formula-info.js", (m) => {
  if (fxSubject) m.setFormulaSubject(...fxSubject);
  if (fxDeps) m.initFormulaInfo(fxDeps);
});
// Prilagajanje širine formul (sirina.js) opazuje stran šele, ko so formule lahko izrisane (prej jih ni).
const sirinaMod = lenModul("./sirina.js", (m) => m.initSirina());
// »Reši našo polo« (our-paper.js) šele ob odprtju.
const ourMod = lenModul("./pole/our-paper.js");
const tbMod = lenModul("./ucenje/textbook.js", (m) => tbDeps && m.initTextbook(tbDeps));
const { renderMath, renderRich, odlozi: odloziIzris, nared: izrisNared } = createRenderer({
  annotate: (tex, o) => fxMod.now().annotateTex(tex, undefined, o),
  pripravljen: () => !!fxMod.now(),
  pripravi: pripraviIzris,
  kontekst: () => fxOkolje || null,
  vKontekstu: (a, fn) => (a ? fxMod.now().withFormulaSubject(a[0], fn, a[2], ...a.slice(3)) : fn()),
});
setFormulaSubject(
  () => subjectWithGlossary(taskFxNow()?.subject || topicSubject(state.topic) || state.student?.settings?.subject || "MAT", topicGlossary()),
  () => (currentView === "topic" ? topicScope(state.topic) : taskFxNow()?.scope || ""),
);
// Razlaga teme in »Bistvo«: črke imajo pomen iz lekcije te teme (:::simboli), sicer iz slovarja predmeta.
// Izris razlage se zapomni (na telefonu ~150 ms Markdowna in KaTeX ob vsakem odprtju teme); verjetne naslednje teme
// vnaprej v mirovanju (prefetchTopics). Samo dokončan izris, ključ so vsi vhodi.
const richMemo = zapomni();
// Zadnji zaslon (j 2026-11-10, public/zacetek.js): ob naslednjem odprtju aplikacije se odpre ta pogled (z odprto
// lekcijo Učbenika ali temo), če od zadnjega obiska ni minilo več kot 12 ur. Zapis se osveži ob vsaki menjavi
// pogleda in ko stran izgine z zaslona (čas zadnjega obiska, lekcija, odprta med branjem kazala).
const ZACETEK = window.evklidZacetek || null;
ZACETEK?.zacel?.(); // od tu klik iz skripte ni dotik pred zagonom (public/zacetek.js tapZadrzi)
let startRec = ZACETEK?.beri() ?? null; // prebrano pred prvim showView, ki zapis prepiše
let startHold = true; // do konca zagona (start) Učna pot ostane skrita: vmesni showView("path") ne sme utripniti
// Posnetek zamenjamo, ko so klici pogleda končani in se 120 ms ni spremenil, najpozneje po 2,5 s (dotik zavihka takoj).
// mark: zadnji klic pred zadnjim zaslonom (Učne poti pod njim ne čakamo); null: čakamo vse.
function finishStart(mark = null) {
  startHold = false;
  ZACETEK?.gotov?.(); // dotik zavihka med čakanjem spodaj gre takoj naprej (Učna pot s strežnika ga še zadrži)
  // Modul posnetka vnaprej (v miru): ob pagehide se ne naloži več pravočasno.
  setTimeout(() => (window.requestIdleCallback || setTimeout)(loadShot), 1500);
  if (!startShot()) return startDone();
  const last = apiSeq;
  const mine = (id) => mark == null || (id > mark && id <= last);
  const view = document.getElementById(`view-${currentView}`);
  const t0 = performance.now();
  let changed = t0;
  const mo = view && new MutationObserver(() => (changed = performance.now()));
  mo?.observe(view, { childList: true, subtree: true, characterData: true });
  const check = () => {
    if (!startShot()) return mo?.disconnect();
    const now = performance.now();
    if (now - t0 <= 2500 && ([...apiOpen].some(mine) || now - changed < 120)) return setTimeout(check, 40);
    mo?.disconnect();
    startDone();
  };
  setTimeout(check, 40);
}
document.addEventListener("visibilitychange", () => {
  if (document.visibilityState === "hidden" && (currentView === "chat" || isFloating("chat"))) leaveChat();
  if (document.visibilityState === "hidden") return saveSnapshot();
  // Vrnitev iz ozadja z odprtim inštruktorjem: pravilo »10 min zunaj« (freshChatIfStale) velja tudi tu (j, 14. 11. 2026).
  if (currentView === "chat" || isFloating("chat")) freshChatIfStale();
  // Nameščena aplikacija, ki je v ozadju ostala odprta več kot 12 ur: Učna pot, kot ob novem odprtju.
  const installed = matchMedia("(display-mode: standalone)").matches || / EvklidApp\//.test(navigator.userAgent);
  // Tekmovanje z uro ali neposlano besedilo (klepet, odgovor) ostaneta na zaslonu.
  const busy = state.contestTimer || unsentText();
  if (installed && !busy && hiddenAt && Date.now() - hiddenAt > (ZACETEK?.MAX ?? Infinity) && state.student && currentView !== "path" && !document.body.classList.contains("auth-mode")) showView("path");
});
window.addEventListener("pagehide", saveSnapshot);
let brezStetja = false; // zadnji zaslon in okna, obnovljena ob zagonu, niso odprtje (učenec jih ni odprl sam)
// ---------- spodnja vrstica se pri branju umakne (telefon, tablica na dotik; touch.css) ----------
// Kje se umakne, določa touch.css (vrstica je takrat position: fixed in skrita pod robom). Poteg navzdol (drsenje
// nazaj gor) ali kolešček gor jo pokaže (body.tb-peek), poteg navzgor jo spet skrije; v lekciji Učbenika samo ob
// robu (lessonEdge) ali ko drsenje udari v vrh ali dno. Med pisanjem (odprta tipkovnica) se ne pokaže. Na vseh teh zaslonih je v glavi gumb Nazaj.
const tabbarEl = $("#tabbar");
addEventListener("resize", () => tabbarZadnja.clear());
let swipe = null;
document.addEventListener("touchstart", (e) => {
  const t = e.touches[0];
  swipe = e.touches.length === 1 && !e.target.closest?.(NO_SWIPE) ? { x: t.clientX, y: t.clientY, edge: lessonEdge(e.target) } : null;
}, { passive: true });
document.addEventListener("touchmove", (e) => {
  if (!swipe) return;
  const t = e.touches[0];
  const dy = t.clientY - swipe.y;
  if (Math.abs(dy) < 24 || Math.abs(t.clientX - swipe.x) > Math.abs(dy)) return;
  // Rob ob začetku ali že zdaj: poteg, ki se začne tik ob robu in vanj udari, vrstice ne skrije (j 2026-11-04).
  const now = lessonEdge(e.target);
  const on = barWanted(dy > 0, swipe.edge) || !!(now && (dy > 0 ? now.top : now.bottom));
  swipe = null;
  requestAnimationFrame(() => barAuto() && peekBar(on));
}, { passive: true });
let wheelFrame = 0;
document.addEventListener("wheel", (e) => {
  if (wheelFrame || Math.abs(e.deltaY) < 4 || e.target.closest?.(NO_SWIPE)) return;
  const on = barWanted(e.deltaY < 0, lessonEdge(e.target));
  wheelFrame = requestAnimationFrame(() => {
    wheelFrame = 0;
    if (barAuto()) peekBar(on);
  });
}, { passive: true });
// Drsenje v lekciji, ki udari v vrh ali dno (j 2026-11-04), vrstico pokaže, tudi ko lekcija pride do roba z zagonom
// po potegu ali isti poteg pripelje do dna. Šteje samo drsenje uporabnika (poteg ali kolešček v zadnjih 4 s, dolg zamah);
// dotik gumba (npr. Naprej, ki korak prestavi na vrh) ni drsenje. rAF: pride za umikom ob istem potegu ali koleščku.
let lessonTop = null, userScrollAt = 0;
const userScroll = () => { userScrollAt = performance.now(); };
document.addEventListener("touchmove", userScroll, { passive: true });
document.addEventListener("touchend", () => userScrollAt && userScroll(), { passive: true });
document.addEventListener("wheel", userScroll, { passive: true });
document.addEventListener("click", () => { userScrollAt = 0; }, true);
document.addEventListener("scroll", (e) => {
  if (e.target?.id !== "view-textbook" || e.target.closest(".in-okno")) return;
  const prev = lessonTop;
  lessonTop = e.target.scrollTop;
  if (prev == null || prev === lessonTop || performance.now() - userScrollAt > 4000) return;
  const edge = lessonEdge(e.target);
  if (edge && (lessonTop < prev ? edge.top : edge.bottom)) requestAnimationFrame(() => barAuto() && peekBar(true));
}, { capture: true, passive: true });
document.addEventListener("focusin", () => document.body.classList.contains("tb-peek") && typing() && peekBar(false));
// Odprta lekcija v Učbeniku (vrstica se umakne) ali nazaj na kazalo: pogled ostane isti, vsebina se zamenja.
new MutationObserver(() => { lessonTop = null; peekBar(false); }).observe($("#view-textbook"), { childList: true });
// Po 3 s neuporabe se vrstica skrije (j 2026-11-14, 3 s od 2026-11-15), kjer ni že drugače določeno (public/vmesnik/noga.js).
nastaviNogo({ bar: tabbarEl, sync: syncTabbarH, skrijPokukano: () => peekBar(false) });
$("#chat-return").addEventListener("click", () => chatReturnBack({ okno: true }));
$("#chat-back").addEventListener("click", () => chatReturnBack() || showView(!["chat", "onboard", "auth"].includes(prevView) && !isFloating(prevView) ? prevView : "path"));
document.querySelectorAll(".tab").forEach((t) =>
  t.addEventListener("click", () => {
    if (isFloating(t.dataset.view)) return focusWindow(t.dataset.view);
    uciKotCelota(t.dataset.view);
    showView(t.dataset.view);
  }),
);
let skipPop = 0;
let overlayEntry = false; // zapis v zgodovini samo za okno, odprto na Učni poti
let exitTimer = 0; // teče po prvem pritisku Nazaj na Učni poti: drugi pritisk v tem času zapre aplikacijo
// Varovalo pod Učno potjo: brez njega bi prvi pritisk Nazaj na Učni poti zaprl aplikacijo brez obvestila.
function ensureGuard() {
  clearTimeout(exitTimer);
  exitTimer = 0;
  if (atEntry()) history.pushState({ stm: 2 }, "");
}
function syncHistory(name) {
  if (fromBack) return;
  if (name === "path") {
    // Korak nazaj že čaka (history.back je asinhron, history.state se še ni spremenil):
    // drugi klic bi šel čez prvi zapis aplikacije, npr. ob osvežitvi na podstrani na about:blank.
    if (!atTop() && !skipPop) {
      skipPop++;
      overlayEntry = false;
      history.back();
    } else if (!skipPop) ensureGuard();
    return;
  }
  ensureGuard();
  const entry = { stm: 1, v: name };
  if (atTop()) history.pushState(entry, "");
  else history.replaceState(entry, "");
}
// Okno se je odprlo: na Učni poti dodamo zapis, da ga tipka Nazaj zapre namesto aplikacije.
function overlayOpened() {
  if (currentView === "path" && atTop()) {
    ensureGuard();
    history.pushState({ stm: 1, v: "path" }, "");
    overlayEntry = true;
  }
}
// Okno zaprto z gumbom: odvečni zapis odstranimo, da ni treba dvakrat pritisniti Nazaj.
function overlayClosed() {
  if (overlayEntry && currentView === "path" && !atTop() && !skipPop) {
    skipPop++;
    history.back();
  }
  overlayEntry = false;
}
window.addEventListener("popstate", () => {
  // Pred prijavo (pristajalna stran, prijava, registracija) Nazaj ureja account.js.
  if (document.body.classList.contains("auth-mode")) return;
  if (skipPop) {
    skipPop--;
    if (skipPop) return;
    ensureGuard();
    // Medtem odprt drug pogled (npr. takoj po zagonu) dobi svoj zapis, da Nazaj ne zapre aplikacije.
    if (currentView !== "path" && atTop()) history.pushState({ stm: 1, v: currentView }, "");
    return;
  }
  // Naprej (brskalnik) na zapis pogleda: pogledov ne obnavljamo iz zgodovine, zato se vrnemo.
  if (!atTop()) {
    skipPop++;
    history.back();
    return;
  }
  const wasOverlay = overlayEntry;
  overlayEntry = false;
  const entry = atEntry(); // Nazaj z ravni Učne poti (sicer z ravni pogleda)
  if (backStep(wasOverlay)) {
    ensureGuard();
    if (currentView !== "path" && atTop()) history.pushState({ stm: 1, v: currentView }, "");
    return;
  }
  // Učna pot, nič odprtega. Z ravni pogleda (zastarel zapis) samo ostanemo; z ravni Učne poti je to prvi pritisk
  // za izhod: zapis varovala vrnemo šele čez EXIT_MS, zato drugi pritisk do takrat zapusti aplikacijo.
  if (!entry) return;
  toast(t("nav.exitAgain"), "log-out");
  clearTimeout(exitTimer);
  exitTimer = setTimeout(ensureGuard, EXIT_MS);
});
document.addEventListener("click", (e) => {
  const b = e.target.closest("[data-zb]");
  if (b) openZbirke(b.dataset.zb);
});
$("#me-overview")?.addEventListener("click", (e) => {
  const b = e.target.closest("[data-me]");
  if (!b) return;
  if (b.dataset.me === "daily") startSession("daily", { path: state.pathKey });
  else showView(b.dataset.me);
});
// Nazaj na »Jaz« s podstrani (viden samo, ko je spodnja vrstica: telefon in tablica).
document.addEventListener("click", (e) => {
  if (!e.target.closest(".me-back")) return;
  if (e.target.closest("#view-scan") && state.scanFromChat) return showView("chat");
  showView(meBackTarget(e.target.closest(".view")?.id.replace(/^view-/, "")));
});
document.querySelectorAll("#view-me [data-go], #settings-account [data-go]").forEach((b) =>
  b.addEventListener("click", () => (b.dataset.go === "account" ? $("#account-tab").click() : showView(b.dataset.go))),
);
// Klik na kartico s profilom (in »Druga šola ali stopnja …« v glavi Inštruktorja): Nastavitve, na mestu šole in
// letnika (pod njimi je povezava na Račun). Tam veljajo vsa pravila izbire (stopnja, program, šolski sistem).
$("#me-head")?.addEventListener("click", () => openSchoolSettings());
(() => {
  let shranjeno = {};
  try {
    shranjeno = JSON.parse(localStorageGet(SKUPINE_KEY) || "{}");
  } catch {}
  if (!shranjeno || typeof shranjeno !== "object") shranjeno = {};
  document.querySelectorAll("#view-settings details[data-skupina]").forEach((d) => {
    if (typeof shranjeno[d.dataset.skupina] === "boolean") d.open = shranjeno[d.dataset.skupina];
    // Shrani le, kar odpre ali zapre učenec (dotik ali tipka na glavi), ne skoka iz povezave (odpriNastavitev).
    d.querySelector(":scope > summary").addEventListener("click", () =>
      setTimeout(() => {
        shranjeno[d.dataset.skupina] = d.open;
        localStorageSet(SKUPINE_KEY, JSON.stringify(shranjeno));
      }),
    );
  });
  // Neveljavno polje v zaprti skupini (npr. prazno ime): skupina se odpre, da brskalnik lahko pokaže napako.
  $("#settings-form").addEventListener("invalid", (e) => odpriNastavitev(e.target), true);
  // Stikalo »Podrobna razlaga« (j, 27. 11. 2026): shrani se z gumbom Shrani kot druge nastavitve.
  $("#settings-form").addEventListener("click", (e) => {
    const sw = e.target.closest("[data-detailed]");
    if (!sw) return;
    const on = sw.getAttribute("aria-checked") !== "true";
    sw.setAttribute("aria-checked", String(on));
    $("#settings-form").detailed.value = on ? "1" : "0";
  });
})();

let zagonIzbira = false; // izbira profila v start (zagon ali prijava), ki nato sam pokaže Učno pot
$("#student-select").addEventListener("change", (e) => selectStudent(e.target.value));

// Klik na klobuk zgoraj levo: »Nadaljuj z učenjem« (naslednja tema, trening, kar je danes na vrsti).
// Menjava predmeta v obeh menijih zgoraj (klobuk in ime), ne le v Nastavitvah.
initSubjectSwitch({ choices: subjectChoices, pick: pickSubject });
initQuickStart({ getState: () => state, refresh: refreshModes, showView, goNew, startSession, showTestPrep, overlayOpened, overlayClosed });

// Klik na ime zgoraj desno: meni profila (menjava, nov profil, zbirke, mnenje, nastavitve, račun, odjava).
initProfileMenu({
  getState: () => state,
  showView,
  escapeHtml,
  accountsOn,
  logout,
  describe: (s) => {
    const st = s.settings || {};
    const program = isUni(st) ? programsCache().find((p) => p.id === st.study_program)?.label : null;
    return zdruzi([program || SUBJECT_NAMES[st.subject], levelLabel(st.curriculum_level, st.school_system)]);
  },
});
$("#messages").addEventListener("click", ideaClick); // enkrat: predlogi se ob osvežitvi zamenjajo
window.addEventListener("evklid:era", templeParts);
$("#messages").addEventListener("scroll", dopolniKmalu, { passive: true });
$("#conversation-list").addEventListener(
  "pointerdown",
  (e) => {
    const li = e.target.closest("li[data-id]");
    if (li && !e.target.closest("button") && Number(li.dataset.id) !== state.conversationId) prefetchGet(`/api/conversations/${li.dataset.id}`);
  },
  { passive: true },
);
// Na računalniku je seznam lahko skrit s potegom ločnice do roba (public/razdelilnik.js): isti gumb ga vrne.
let chatSplit = null;
$("#toggle-sidebar").addEventListener("click", () => (chatSplit?.collapsed ? chatSplit.expand() : setSidebar(!$(".sidebar").classList.contains("open"))));
// V fazi zajema (pred klikom vrstice): seznam se zapre, preden se pogovor (morda že prenesen vnaprej) izriše in
// pomakne na dno; sicer bi se glava klepeta na telefonu povečala šele po pomiku in zadnje sporočilo bi bilo pod poljem.
// Gumbi v vrstici (npr. izbriši) seznama ne zaprejo, kot prej (njihov stopPropagation je ustavil zapiranje).
$("#conversation-list").addEventListener("click", (e) => e.target.closest("button") || setSidebar(false), { capture: true });
document.addEventListener("keydown", (e) => {
  if (e.key === "Escape" && $(".sidebar").classList.contains("open")) setSidebar(false);
});

let bugAdmin = false;
let usageAdmin = false; // /api/usage sme samo skrbnik ali računalnik s strežnikom (/api/config admin)
$("#chat-bug").addEventListener("click", (e) => openChatBug(e, false));
$("#chat-idea").addEventListener("click", (e) => openChatBug(e, true));

$("#new-chat").addEventListener("click", () => {
  setSidebar(false);
  if (state.conversationId) chatDraftSave(state.conversationId, ""); // besedilo v polju gre k novemu pogovoru
  state.conversationId = null;
  state.chatFx = null;
  syncChatReturn();
  renderConversationList();
  renderEmptyChat();
  if ($("#input").value.trim()) chatDraftSave(); // prazno polje: osnutek novega pogovora, če je
  else chatDraftRestore();
  $("#input").focus();
  refreshBubble();
});
document.addEventListener("click", (e) => (e = e.target.closest?.("[data-ustno]")) && openUstno(e.dataset.ustno));

const input = $("#input");
attachPrettify(input); // 3/4 → (3)/(4), sqrt → √, * → · med pisanjem; potence in ulomke izriše KaTeX (pred autoGrow)
input.addEventListener("input", autoGrow);
input.addEventListener("input", () => chatDraftSave());
input.addEventListener("vnos-izris-visina", () => autoGrow());
// Ozko polje (telefon): namig se ne odreže sredi besede (»Napiši nalogo a«), ampak za zadnjo celo besedo
// (»Napiši nalogo …«). Celoten namig ostane v polju, ko je prostora dovolj; nov namig (jezik, način) se izmeri znova.
{
  let full = "";
  let shown = "";
  const ctx = document.createElement("canvas").getContext("2d");
  const fit = () => {
    if (input.placeholder !== shown) full = input.placeholder;
    const cs = getComputedStyle(input);
    const room = input.clientWidth - parseFloat(cs.paddingLeft) - parseFloat(cs.paddingRight) - 2;
    if (!full || !ctx || room <= 0) return;
    ctx.font = `${cs.fontStyle} ${cs.fontWeight} ${cs.fontSize} ${cs.fontFamily}`;
    let text = full;
    // Ne gre cel: kratek namig (»Napiši nalogo«, #792), šele nato rez za zadnjo celo besedo.
    const short = t("chat.placeholderShort");
    if (ctx.measureText(full).width > room && short && ctx.measureText(short).width <= room) text = short;
    else if (ctx.measureText(full).width > room) {
      const words = full.replace(/\s*…$/, "").split(/\s+/);
      while (words.length > 1 && ctx.measureText(`${words.join(" ")} …`).width > room) words.pop();
      text = `${words.join(" ")} …`;
    }
    shown = text;
    if (input.placeholder === text) return;
    const krajsi = text.length < input.placeholder.length;
    input.placeholder = text;
    // Prazno polje je visoko kot namig: autoGrow (rAF) teče pred ResizeObserverjem, zato je izmeril še dolg, prelomljen
    // namig (ležeče ob odprtju tipkovnice: 66 px in »multi«). Krajši namig izmerimo znova; daljšega ne, sicer bi se
    // v zelo ozkem oknu »multi« (širše polje, daljši namig) in ozko polje menjala v neskončnost.
    if (krajsi && !input.value) requestAnimationFrame(() => input.offsetParent && autoGrow());
  };
  if (window.ResizeObserver) new ResizeObserver(fit).observe(input);
  new MutationObserver(() => input.placeholder !== shown && fit()).observe(input, { attributes: true, attributeFilter: ["placeholder"] });
  document.fonts?.ready.then(fit);
}
// Besedilo, vpisano iz kode (predlogi, kalkulator, kotiček, vrnjeno po napaki), tudi poveča polje.
{
  const desc = Object.getOwnPropertyDescriptor(HTMLTextAreaElement.prototype, "value");
  Object.defineProperty(input, "value", {
    configurable: true,
    get() {
      return desc.get.call(this);
    },
    set(v) {
      desc.set.call(this, v);
      requestAnimationFrame(autoGrow);
    },
  });
  let raf = 0;
  const later = () => {
    cancelAnimationFrame(raf);
    raf = requestAnimationFrame(() => input.offsetParent && autoGrow());
  };
  window.visualViewport?.addEventListener("resize", later);
  window.addEventListener("resize", later);
  input.addEventListener("focus", later);
}
input.addEventListener("keydown", (e) => {
  if (e.key === "Enter" && !e.shiftKey) {
    e.preventDefault();
    $("#composer").requestSubmit();
  }
});
$("#composer").addEventListener("submit", (e) => {
  e.preventDefault();
  send(input.value.trim());
});
poZagonu(() => vnaprejGotovo.then(() => whenIdle(() =>
  import("./klepet/speech.js").then((m) =>
    m.attachMic($("#mic-btn"), input, {
      onMessage: (msg) => toast(msg, "mic"),
      onChange: () => ((state.dictated = true), autoGrow()),
      allowed: () => {
        const id = state.student?.id;
        if (!id) return true;
        const p = glasZa(id);
        return id in glasOk ? glasOk[id] : p;
      },
      onBlocked: () => import("./ustno/ustno.js").then(async (u) => (await u.loadDicts(), toast(u.tt("u.glasStarsKlepet"), "mic"))),
    }),
  ),
)));
// Napredna tipkovnica s simboli.
// Evklidova tipkovnica (public/tipkovnica.js): na dotik za vsa polja, Σ jo odpre na plasti simbolov (tudi na računalniku).
initKeyboard();
initDrsniki();
// Izgovor formul (public/mat/govor.js): gumb, ki je samo formula (izbira odgovora), dobi ime za bralnik zaslona.
// Naloži se po prvem izrisu (ni del prvega odprtja Učne poti).
poZagonu(() => import("./mat/govor.js").then((m) => m.initIzgovor(currentLang, uiChain)).catch(() => {}));
document.addEventListener("input", (e) => hasFormula(e.target.value || "") && import("./predogled-vnosa.js").then((m) => m.initPredogledVnosa(e.target)), true);
setKeyboardContext({ settings: () => state.student?.settings, chapter: calcChapter });
mountKeyboardSettings($("#tipkovnica-card"));
// Predlogi nad tipkovnico (TUTOR_CHIPS) so v tipkovnica-data.js, ki pride s tipkovnico (tipkovnica-lena.js).
obTipkovnici(() =>
  Promise.all([import("./tipkovnica-data.js"), import("./graph/tipke-poglavja.js")])
    .then(([{ tutorChips }, { chapterProfile }]) => {
      // tipke nad tipkovnico po temi naloge (kot v kalkulatorju); tema se zamenja ob novi nalogi, ne med tipkanjem
      let last = null;
      const ctx = () => {
        const topic = calcChapter();
        const phone = matchMedia("(max-width: 600px)").matches;
        const key = `${topic?.id || ""}|${topic?.unit || ""}|${phone}`;
        if (last?.key !== key) last = { key, list: tutorChips(topic, chapterProfile(topic), phone) };
        return last.list;
      };
      configureKeyboard(input, { layers: ["abc", "num", "fx", "sym", "kem"], start: "abc", enter: "send", ctx });
    })
    .catch(() => {}),
);
$("#sym-btn").addEventListener("click", () => toggleKeyboard(input, { layer: "sym" }));
window.addEventListener("evklid:tipkovnica", () => {
  const on = keyboardOpenFor(input) && keyboardLayer() === "sym";
  $("#sym-btn").setAttribute("aria-pressed", String(on));
  $("#sym-btn").classList.toggle("on", on);
});
$("#photo-btn").addEventListener("click", () => {
  if (!state.student) return;
  startTutorScan((x) => scanToChat(x));
  scanFromChat(true);
  showView("scan");
  requestAnimationFrame(() => $("#view-scan h1")?.focus({ preventScroll: true })); // fokus na naslov skenerja
});
$("#remove-image").addEventListener("click", clearImage);
input.addEventListener("paste", (e) => {
  const file = [...(e.clipboardData?.files || [])].find((f) => f.type.startsWith("image/"));
  if (file) {
    e.preventDefault();
    loadImage(file);
  }
});
navigator.connection?.addEventListener?.("change", applyLite);

// Service worker: aplikacija se odpre brez povezave; ob prvem obisku shrani že naložene datoteke.
if ("serviceWorker" in navigator && location.protocol !== "file:") {
  navigator.serviceWorker
    .register("/sw.js")
    .then(async () => {
      const reg = await navigator.serviceWorker.ready;
      const urls = performance.getEntriesByType("resource").map((e) => e.name).concat(location.href);
      reg.active?.postMessage({ type: "precache", urls });
    })
    .catch(() => null);
}

// Samodejna posodobitev (docs/objava/posodobitve.md): ko strežnik teče z novejšo različico, se stran
// tiho osveži, a samo, ko to učenca ne zmoti: ob vrnitvi v aplikacijo (vsaj 1 minuto v ozadju)
// ali po 10 minutah brez dotika, nikoli med tekmovanjem, pisanjem pole na čas ali z napisanim, a neposlanim besedilom.
// Različica, ki jo stran res izvaja: iz vstopne strani (<meta name="evklid-app">, server/jedro/vstopna-stran.js), ne s
// strežnika ob zagonu – stran je lahko prišla iz predpomnilnika, strežnik pa že teče z novo (PR #481, pregled 1).
// Brez oznake (stara stran) kot prej: različica strežnika ob zagonu.
const pageApp = document.querySelector('meta[name="evklid-app"]')?.content || null;
let appVersion = pageApp;
let hiddenAt = 0;
let lastInput = Date.now();
for (const ev of ["pointerdown", "keydown", "input", "wheel", "touchstart"]) {
  addEventListener(ev, () => (lastInput = Date.now()), { capture: true, passive: true });
}
tellPage();
navigator.serviceWorker?.addEventListener?.("controllerchange", tellPage);
// Service worker, ki te strani ni naložil (po menjavi ali ponovnem zagonu), vpraša, katero različico izvaja.
navigator.serviceWorker?.addEventListener?.("message", (e) => e.data?.type === "which-app" && tellPage());
navigator.serviceWorker?.startMessages?.();
if (pageApp)
  serverVersion().then((v) => {
    if (v && v !== pageApp) reloadOnceFor();
  });
else serverVersion().then((v) => (appVersion = v));
// Nov service worker sporoči svojo različico (public/sw.js ob activate): stara stran se osveži takoj samo, če je
// komaj odprta (prvih 30 s); sicer ob običajni priložnosti spodaj (vrnitev po ≥ 1 min, 10 minut miru), da se
// stanje (graf, izbira, branje) ne izgubi med delom (pregled A2 P2-2). Do takrat ji SW daje module njene različice.
navigator.serviceWorker?.addEventListener?.("message", (e) => {
  if (e.data?.type !== "app-version" || !pageApp || !e.data.app || e.data.app === pageApp) return;
  tellPage();
  if (performance.now() < 30 * 1000) reloadOnceFor();
});
document.addEventListener("visibilitychange", () => {
  if (document.visibilityState === "hidden") {
    hiddenAt = Date.now();
    return;
  }
  if (hiddenAt && Date.now() - hiddenAt >= 60 * 1000) reloadIfNewer();
});
setInterval(() => {
  if (document.visibilityState === "visible" && Date.now() - lastInput >= 10 * 60 * 1000) reloadIfNewer();
}, 5 * 60 * 1000);
window.addEventListener("online", () => {
  sendOffline();
  syncOfflineBanner();
});
window.addEventListener("offline", syncOfflineBanner);
// Jezik aplikacije in inštruktorja: shrani se v profil učenca in na napravo.
mountLanguageCard($("#language-card"), {
  onChange: async (code) => {
    if (!state.student) return;
    await api(`/api/students/${state.student.id}`, { method: "PUT", body: { settings: { language: code, region: regionFor(code) } } }).catch(() => null);
  },
});
$("#lang-note").hidden = currentLang() === "sl";

// Hitrost izpisa je nastavitev naprave (ne profila), shrani se takoj.
{
  const sel = $("#pace-select");
  sel.innerHTML = Object.entries(PACES)
    .map(([k]) => `<option value="${k}">${t(`pace.${k}`)}</option>`)
    .join("");
  sel.value = PACES[localStorageGet("pace")] ? localStorageGet("pace") : DEFAULT_PACE;
  sel.addEventListener("change", () => localStorageSet("pace", sel.value));
}

$("#settings-form").addEventListener("submit", async (e) => {
  e.preventDefault();
  const f = e.target;
  const before = state.student.settings;
  if (levelPicker && !levelPicker.complete()) {
    alert(t("set.finishSchool"));
    return;
  }
  const updated = await api(`/api/students/${state.student.id}`, {
    method: "PUT",
    body: {
      name: f.name.value,
      manual_weaknesses: f.manual_weaknesses.value,
      settings: {
        school_system: f.school_system.value,
        ...(f.educational_track.value === "UNIVERZA"
          ? { study_course: f.study_course.value, subject: f.study_course.selectedOptions[0]?.dataset.subject || state.student.settings.subject }
          : { subject: f.subject.value, study_course: "" }),
        educational_track: f.educational_track.value,
        study_program: f.educational_track.value === "UNIVERZA" ? f.study_program.value : "",
        curriculum_level: f.curriculum_level.value,
        solving_mode: f.querySelector("input[name=solving_mode]:checked").value,
        personality_setting: f.personality_setting.value,
        gender: f.gender.value,
        dialect: f.dialect.value,
        data_mode: f.data_mode.value,
        games: f.games.checked ? "off" : "on",
        detailed: f.detailed.value === "1",
        xp_goal: Number(f.xp_goal.value),
        ...readGoalFields($("#settings-goal")),
      },
    },
  });
  const i = state.students.findIndex((s) => s.id === updated.id);
  state.students[i] = updated;
  state.student = updated;
  if (before.xp_goal !== updated.settings.xp_goal) refreshXp().catch(() => null);
  syncCompetitionTab();
  applyLite();
  leaveHiddenGames();
  $("#student-select").options[$("#student-select").selectedIndex].textContent = updated.name;
  fillDeleteCard();
  refreshProfileButton();
  renderState(null);
  if (ideasKey(before) !== ideasKey(updated.settings)) refreshIdeas(); // prazen klepet: predlogi po novem razredu, ravni, predmetu
  if (levelChanged(before, updated.settings) || before.subject !== updated.settings.subject || before.study_course !== updated.settings.study_course) {
    state.pathKey = null; // Ponavljanje in Kartice (state.pathKey) za novi predmet, ne za prejšnjega
    refreshModes();
  }
  // Prehod OŠ → SŠ ali SŠ → fakulteta: na Učni poti pokažemo, kaj je novega.
  const up = stageUp(before, updated.settings);
  if (up) {
    state.welcome = { stage: up };
    return showView("path");
  }
  const ok = $("#settings-saved");
  ok.hidden = false;
  setTimeout(() => (ok.hidden = true), 2000);
});
$("#corner-edit").addEventListener("click", () => askInterests());

// Nastavitve naprave, ki jih je spremenil inštruktor: posodobi odprte izbire.
window.addEventListener("evklid:device-setting", (e) => {
  const { key, value } = e.detail || {};
  if (key === "reply_speed" && PACES[value]) $("#pace-select").value = value;
  if (key === "calculator" && CALC_MODES.includes(value)) calcMode = value;
});

$("#new-student-form").addEventListener("submit", async (e) => {
  e.preventDefault();
  const s = await onboard(e.target.name.value);
  if (!s) return showView("settings");
  e.target.reset();
  await loadStudents(s.id);
  showView("path");
});

$("#delete-student").addEventListener("click", async () => {
  if (!confirm(t("set.confirmDelete", { name: state.student.name }))) return;
  const gone = state.student.id;
  await api(`/api/students/${gone}`, { method: "DELETE" });
  clearProfile(gone); // podatki profila na tej napravi (paket vaj, skener, kalkulator …)
  localStorageSet("studentId", "");
  await loadStudents();
  fillSettingsForm();
});
$("#goal-modes")?.addEventListener("click", (e) => {
  const k = e.target.closest("[data-gm]")?.dataset.gm;
  if (!k || !state.student) return;
  if (k === "tek" || k === "contest") {
    state.compAction = k;
    showView("competition");
  } else showView({ izpiti: "competition" }[k] || k);
});
document.addEventListener("click", (e) => {
  if (e.target.closest("[data-goal-edit], #goal-chip")) {
    showView("settings");
    odpriNastavitev($("#settings-goal"));
    setTimeout(() => $("#settings-goal")?.closest("fieldset")?.scrollIntoView({ block: "center", behavior: "smooth" }), 60);
    return;
  }
  if (e.target.closest("[data-goal-start], [data-goal-later]")) {
    dismissReminder(state.student);
    $("#goal-reminder").hidden = true;
    if (e.target.closest("[data-goal-start]")) startSession("daily", { path: state.pathKey });
  }
});
wireDanes({
  state,
  start: startSession,
  topic: (id) => (setBack("path"), openTopic(id).then((x) => !x && $("#t-practice") && nextPractice())),
  save: (st, settings, yes) =>
    api(`/api/students/${st.id}`, { method: "PUT", body: { settings } })
      .then((u) => (studentUpdated(u), yes && currentView === "path" && loadPath()))
      .catch((e) => toast(e.message)),
});
// Opomnik ob OPOMNIK_URA (goal-data.js), tudi če je aplikacija ves čas odprta.
setInterval(() => {
  if (state.student && currentView === "path" && $("#goal-reminder").hidden && opomnikDanes(state.student)) renderGoal();
}, 5 * 60000);

// Tiha napaka (npr. prekinjena povezava) se pokaže kot obvestilo, ne pa kot »nič se ne zgodi«.
window.addEventListener("unhandledrejection", (e) => {
  const msg = e.reason?.message || String(e.reason || "");
  if (msg) toast(t("common.errorMsg", { msg }), "circle-x");
});

// ---------- učna pot ----------

const LEVEL_NAMES = izris.levelNames(t);
const NODE = izris.nodeNames(t);
// Tekmovalni razdelek ima svoja imena težavnosti: tudi najlažja raven je nad rednim poukom.
const COMP_LEVEL_NAMES = { 1: t("level.comp1"), 2: t("level.comp2"), 3: t("level.comp3") };

// Priprava na test (public/priprava/priprava.js, docs/vsebina/priprava.md PR 7): test, zapiski, teme, prvi kviz, »Danes« z
// načrtom, pripravljenostjo iz izkazanega znanja in razlago teme iz zapiskov. Modul, slog in besedila ob prvem odprtju.
const pripravaMod = lenModul("./priprava/priprava.js");

document.querySelectorAll("#modebar [data-mode]").forEach((b) =>
  b.addEventListener("click", () => {
    if (!state.student) return;
    const mode = b.dataset.mode;
    if (mode === "new") goNew();
    else if (mode === "review") startSession("review");
    else if (mode === "test") showTestPrep();
    else if (mode === "daily") startSession("daily", { path: state.pathKey });
    else if (mode === "cards") showView("cards");
  }),
);

$("#path-select").addEventListener("change", (e) => loadPath(e.target.value));
$("#path-lower").addEventListener("click", () => {
  openTextbookLower();
  showView("textbook");
});
document.addEventListener("click", (e) => {
  const open = e.target.closest("[data-open]");
  if (open && !open.disabled) {
    setBack(open.closest("#view-competition") ? "competition" : open.closest("#view-exams") ? "exams" : open.closest("#view-path") ? "path" : state.backTo || "path");
    openTopic(open.dataset.open);
  }
  const pl = e.target.closest("[data-placement]");
  if (pl) startSession("placement", { path: state.pathKey, unit: Number(pl.dataset.placement) });
  const un = e.target.closest("[data-unit]");
  if (un) startSession("unit-practice", { path: state.pathKey, unit: Number(un.dataset.unit) });
  if (e.target.closest("[data-daily]")) startSession("daily", { path: state.pathKey });
  // Prvi zaslon: »Skeniraj nalogo« tik pod današnjim treningom (j, 18. 11. 2026: pristajalna stran obljublja pomoč pri domači nalogi).
  if (e.target.closest("[data-scan-home]")) showView("scan");
  if (e.target.closest("[data-dnevna]")) {
    showView("games");
    loadGames().then((m) => m.openDailyPuzzle()).catch(() => {});
  }
  const rw = e.target.closest("[data-reward]");
  if (rw) {
    showView("games");
    loadGames().then((m) => m.openReward(rw.dataset.reward.split(","))).catch(() => null);
  }
});
$("#back-to-path").addEventListener("click", () => showView(state.backTo || "path"));
// Vsebina teme in stanje iz zadnje Učne poti (kliki.js): tema z Učne poti ne čaka strežnika.
const tm = teme({ api, kopija, jezik: () => state.student?.settings?.language || "", ucenec: () => state.student?.id, gen: () => apiGen });
const topicEntry = tm.entry;
const topicContent = tm.content;
const keepPath = tm.keepPath;
const pathData = tm.pathData;
const pathUnitsFor = tm.unitsFor;
document.addEventListener(
  "pointerdown",
  (e) => {
    const b = e.target.closest?.("[data-open]");
    if (b && !b.disabled && state.student) topicContent(b.dataset.open).catch(() => {});
  },
  { passive: true, capture: true },
);

// Naslednja naloga vadnice vnaprej (kliki.js vadnica; vadnica.js jo prevzame ob »Vadi naloge« in »Naprej«).
const vadi = vadnica({ api, ucenec: () => state.student?.id, tema: () => state.topic?.id, gen: () => apiGen, smem: () => navigator.onLine !== false && !serverIsDown && !serverUpdating });
const prefetchPractice = vadi.prefetch;
const takePractice = vadi.take;
$("#weak-sheet")?.addEventListener("click", () => {
  const msg = $("#weak-sheet-msg");
  msg.hidden = true;
  openPrintable(`/api/students/${state.student.id}/gradiva/delovni-list?sibke=1`, (m) => {
    msg.textContent = m;
    msg.hidden = false;
  });
});
$("#tour-again").addEventListener("click", () => {
  showView("path");
  setTimeout(() => startTour({ full: true }), 500);
});

// Vodič po aplikaciji (Nastavitve → Pomoč): opis vsakega dela, tapni vrstico in odpre se ta del.
$("#guide-open").addEventListener("click", (e) => {
  const list = $("#guide-list");
  const open = list.hidden;
  if (open) {
    // Ob vsakem odprtju znova: profil določa, kaj obstaja (fakulteta brez tekmovanj, regionalni sistemi imajo Izpite).
    // Nastavitve izpustimo, ker smo že tu.
    const skip = (g) => g.view === "settings" || (g.view === "competition" && (isUni(state.student?.settings) || regionalExams()));
    const row = (g) => {
      const inner = `<span class="ic">${icon(g.icon)}</span><span class="lr-text"><b>${escapeHtml(t(g.title))}</b><small>${escapeHtml(t(g.text))}</small></span>`;
      return g.view ? `<button type="button" class="list-row" data-guide-view="${g.view}">${inner}${icon("chevron-right")}</button>` : `<div class="list-row">${inner}</div>`;
    };
    list.innerHTML = `<p class="muted guide-intro">${escapeHtml(t("guide.intro"))}</p>${GUIDE.filter((g) => !skip(g)).map(row).join("")}`;
  }
  list.hidden = !open;
  e.currentTarget.setAttribute("aria-expanded", String(open));
});
$("#guide-list").addEventListener("click", (e) => {
  const row = e.target.closest("[data-guide-view]");
  if (!row?.dataset.guideView) return;
  uciKotCelota(row.dataset.guideView);
  showView(row.dataset.guideView);
});
let calcMode = "sci";
const nastaviCalcMode = (m) => (calcMode = m); // public/kalkulator-zaslon.js setCalcMode
try {
  if (CALC_MODES.includes(localStorage.getItem("evklid.calcMode"))) calcMode = localStorage.getItem("evklid.calcMode");
} catch {}
document.querySelectorAll(".calc-modes").forEach((seg) =>
  seg.addEventListener("click", (e) => {
    const b = e.target.closest("[data-calc-mode]");
    if (b) setCalcMode(b.dataset.calcMode);
  }),
);
$("#graph-close").addEventListener("click", () => closeCalcOverlay());
document.addEventListener("keydown", (e) => {
  if (e.key === "Escape" && calcOverlayOpen() && !e.defaultPrevented && !calcBack()) closeCalcOverlay();
});
// gumbi »Kalkulator« v Učni poti, vadnici in Inštruktorju
document.querySelectorAll(".calc-open").forEach((b) =>
  b.addEventListener("click", () => {
    // Kalkulator je že v premičnem oknu: okno pride v ospredje (pri kemiji s periodnim sistemom).
    if (isFloating("graph")) {
      focusWindow("graph");
      if (calcSubject() === "KEM") setCalcMode("pse");
      else calcMod.now()?.calcTools.sci?.then((tool) => tool.adapt?.()); // tipke poglavja, iz katerega je odprt
      return;
    }
    const view = document.querySelector("main.view:not([hidden]):not(.in-okno)")?.id;
    const back = view === "view-chat" ? t("nav.chat") : view === "view-path" ? t("nav.path") : t("nav.back");
    // pri kemiji najprej periodni sistem, sicer zadnje uporabljeno orodje (privzeto znanstveni)
    openCalcOverlay({ mode: calcSubject() === "KEM" ? "pse" : calcMode, backLabel: back });
  }),
);

// Za samodejne preizkuse v brskalniku.
window.evklid = { openTopic, showView, openLesson, openGraphOverlay, openCalcOverlay, openZbirke, openWindow, closeWindow, openFromTutor };
{
  let timer = 0;
  const later = () => {
    clearTimeout(timer);
    timer = setTimeout(checkTaskFits, 350); // po premiku naloge nad ploščo
  };
  let wasOpen = false;
  new MutationObserver(() => {
    const open = document.body.classList.contains("pad-open");
    if (open !== wasOpen) later();
    wasOpen = open;
  }).observe(document.body, { attributes: true, attributeFilter: ["class"] });
  window.visualViewport?.addEventListener("resize", later);
}
initObrat(); // bralni položaj ob obratu zaslona (UX PR 2)
initOkna({
  showView,
  initView: (name) => (name === "account" ? renderAccount() : initView(name)),
  leaveView: (name) => {
    if (name === "chat" && currentView !== "chat") leaveChat(); // zaprto okno inštruktorja: od tu teče 10 min
    if (name === "uci") {
      stopReading();
      leaveUci();
    }
    if (name === "scan") leaveScan();
    if (name === "games") leaveGames();
    if (name === "corner") closeBoard();
    if (name === "graph") hideKeyboard();
  },
  // Pogled iz glavnega dela je šel v okno: glavni del pokaže prvi prosti zavihek.
  leaveMain: (name) =>
    showView(["path", "uci", "chat", "graph", "progress", "schedule", "settings"].find((v) => v !== name && !isFloating(v)) || "me"),
  mainView: () => currentView,
  fromTab: uciKotCelota, // zavihek iz zgornje vrstice, povlečen v novo okno
  onResize: (name) => name === "graph" && calcTool(calcMode).then((tool) => tool.resize?.()),
  chatInfo: () => {
    // Z neizrisanimi starejšimi sporočili (dopolniZgodovino): ključ se ob drsenju navzgor ne spremeni.
    const n = document.querySelectorAll("#messages .msg").length + (zgodovina.conv === state.conversationId ? zgodovina.ostala.length : 0);
    const body = document.body.classList;
    return {
      key: state.conversationId && n ? `${state.conversationId}:${n}` : null,
      visible: currentView === "chat" || isFloating("chat"),
      blocked: !state.student || body.contains("onboarding") || body.contains("auth-mode") || !!state.contestTimer || !$("#chat-off").hidden,
    };
  },
  toast: (m) => toast(m, "check"),
  onOverlay: (open) => (open ? overlayOpened() : overlayClosed()), // na Učni poti Nazaj zapre okno, ne aplikacije (UX-123)
  // »Ponastavi postavitev« vrne zavihke v red iz index.html, kjer so Tekmovanja pred Jaz: pri cilju NPZ ali matura
  // gre tja spet zavihek Matura (UX-111).
  afterReset: syncCompetitionTab,
});
chatSplit = makeSplitter($("#view-chat"), {
  ...splitOpts("chat"),
  onCollapse: (hidden) => {
    const b = $("#toggle-sidebar");
    const key = hidden ? "split.showList" : "chat.list";
    b.dataset.i18nAria = key;
    b.setAttribute("aria-label", t(key));
    b.title = hidden ? t(key) : "";
    b.setAttribute("aria-expanded", String(!hidden));
  },
});
makeSplitter($("#view-path"), splitOpts("path"));
makeSplitter($("#topic-content"), splitOpts("topic"));
makeSplitter($("#view-textbook"), splitOpts("lesson"));
initFlashcards({ api, renderRich, cardRich, escapeHtml, toast, showView, startSession, addSession, getStudent: () => state.student, getPath: () => state.pathKey, subjectName: () => SUBJECT_NAMES[(state.pathKey && state.pathSubject) || state.student?.settings.subject] || "", onDue: setCardsDue });
initSchedule({ api, escapeHtml, toast, showView, startSession, getStudent: () => state.student, onChange: () => (renderStageHome(), refreshModes()) });
$("#stage-card").addEventListener("click", (e) => {
  const go = e.target.closest("[data-home-go]")?.dataset.homeGo;
  if (go) showView(go);
});
// Skeniranje nalog (public/scan/): fotografija ali vpis → rešitev po korakih.
initScan({
  api,
  escapeHtml,
  toast,
  getStudent: () => state.student,
  askTutor: (text) => {
    showView("chat");
    fillInput(text);
  },
  openGraph: (exprs) => openGraphOverlay(exprs, t("scan.nav")),
});
// Naloge za člane pilota (public/pilot/pilot-naloge.js): Jaz → »Pomagaj izboljšati Evklid«.
// Anketa po 7 dneh (točka B3, public/pilot/anketa-teden.js): samo na Učni poti.
initAnketa({ api, toast, getStudent: () => state.student, currentView: () => currentView, floatingViews });
initPilot({
  api,
  toast,
  refreshXp,
  getStudent: () => state.student,
  showView,
  pilotCard,
  hasExams: () => siExams(),
  startScan: (cond) => {
    startPilotScan(pilotMod.now().scanTask(cond));
    showView("scan");
  },
  onMember: (member, published) => {
    syncBugButton();
    syncOpinion(member, published);
  },
  // Preizkus znanja v pilotu: besedilo naloge in izbire kot v vadnici (brez klikljivih formul).
  renderRich: (text) => renderRich(text),
  choiceHtml: (task, o) => choiceHtml(task, o, false),
});
// Laboratorij (public/ucenje/laboratorij.js): vsi virtualni poskusi; »Odpri temo v učbeniku« odpre lekcijo.
// »Vprašaj inštruktorja« v poskusu: vrnitev iz klepeta odpre isti poskus (stanje ostane); poskus iz lekcije se po vrnitvi
// s tipko Nazaj še vedno vrne v lekcijo. Tema iz poskusa: Nazaj iz lekcije vrne v poskus (lessonFromLab).
initLab({
  api,
  escapeHtml,
  toast,
  getStudent: () => state.student,
  openLesson: (id) => {
    lessonFromLab(id);
    openLesson(id);
  },
  // »Preveri se« po poskusu (povezave C4): vaja iste teme v Vadnici; ← in Nazaj vrneta v isti poskus.
  practice: async (id) => {
    const testPredznanja = await openTopic(id); // nova tema: najprej test predznanja (kot »Vadi« v lekciji)
    if (currentView !== "topic" || state.topic?.id !== id) return; // medtem odprto kaj drugega
    setBack("uci");
    if (!testPredznanja && $("#t-practice")) nextPractice();
  },
  askTutor: (text, oznaka, kontekst) => {
    const izLekcije = labIsFromLesson();
    askTutorFrom(text, { view: "lab", oznaka, kontekst, open: () => izLekcije && labFromLesson() });
  },
});
// Uči se (public/ucenje/uci-se.js): Učbenik, Laboratorij in 3D svet v enem pogledu; »Vprašaj inštruktorja« iz 3D atlasa.
initUci({
  escapeHtml,
  getStudent: () => state.student,
  openLesson, // »Lekcija« v 3D modelu (uci-se.js): Nazaj iz lekcije spet odpre model
  showTextbook,
  showLab,
  stopReading,
  odprto,
  // vrni: { oznaka, open } iz 3D (atlas ali model): vrnitev iz klepeta znova odpre isti model ali strukturo.
  // 3D, ki ga je odprl gumb v klepetu (public/klepet/odpri.js), je nad klepetom: brez vrnitve v Uči se, posnetek pa gre.
  askTutor: (text, vrni = null) => {
    askTutorFrom(text, vrni ? { ...vrni, view: currentView === "chat" ? null : "uci" } : null);
  },
  onOverlay: (open) => (open ? overlayOpened() : overlayClosed()),
});

initTextbook({
  api,
  renderRich,
  renderMath,
  escapeHtml,
  getStudent: () => state.student,
  openTopic,
  nextPractice,
  learnWithTutor,
  showView,
  toast,
  // Iz lekcije: poskus iste teme v zavihku Laboratorij, atlas ali model čez cel zaslon (public/ucenje/uci-se.js).
  openLab: (key) => {
    openLabExperiment(key);
    showView("lab");
    labFromLesson(); // tipka Nazaj iz poskusa vrne v lekcijo
  },
  open3d,
});

// Gumbi inštruktorja za orodja aplikacije (public/klepet/odpri.js).
initOpen({
  t,
  icon,
  escapeHtml,
  renderMath,
  openLesson,
  open3d,
  openGames: (concepts) => {
    showView("games");
    loadGames().then((m) => m.openReward(concepts)).catch(() => null);
  },
  openLab: () => openFromTutor({ view: "lab" }),
  // Povezave C1: inštruktorjev gumb s »nastavi« za poskus, iz katerega je učenec prišel: vrne ga v ta odprti poskus
  // (meritve ostanejo) in vrne okvir poskusa, da odpri.js premakne drsnike; sicer null (poskus v oknu kot doslej).
  odprtiPoskus: (key, { vrni = false } = {}) => {
    const r = state.chatReturn;
    if (!key || !r || r.view !== "lab" || r.poskus !== key || !returnConvOk(r)) return null;
    // Klepet v oknu: učenec je medtem morda odprl drug poskus ali seznam; drsnike premaknemo le v istem poskusu.
    const mount = document.querySelector("#lab-content .lab-mount");
    if (mount?.dataset.labKey !== key) return null;
    if (!vrni) return true;
    return chatReturnBack({ okno: true }) ? mount : null;
  },
  openFormulas: () => openFromTutor({ view: "graph", mode: "formulas" }),
  openGraph: (exprs) => openGraphOverlay(exprs, t("nav.chat")),
  openPractice: (id) => (setBack("path"), openTopic(id).then((x) => !x && currentView === "topic" && state.topic?.id === id && $("#t-practice") && nextPractice())), // »Podobna naloga« (vr.vaja): kot »Preveri se« v laboratoriju
  openCalc: (mode) => openFromTutor({ view: "graph", mode: mode || (calcSubject() === "KEM" ? "pse" : null) }), // kalkulator iz pogovora (P1-9 A); brez načina kot gumb v glavi
});

// ---------- zagon ----------

// Bližnjica z ikone aplikacije (dolg pritisk na ikono): /?pogled=chat odpre Inštruktorja. Iz 3D atlasa (/3d)
// »Vprašaj inštruktorja«: /?pogled=chat&vprasaj=… odpre klepet z vpisanim vprašanjem (pošlje ga učenec sam).
// Pogled »Uči se« z zadnjim zavihkom: ?pogled=uci; določen zavihek: ?pogled=textbook, lab ali 3d.
// Zavihek Račun: ?pogled=racun (APK s strani /prenesi pošlje nakup naročnine sem, mobile/src/lib/billing.ts).
const START_VIEW = ["chat", "graph", "uci", ...UCI_TABS].find((v) => v === new URLSearchParams(location.search).get("pogled"));
const START_ACCOUNT = new URLSearchParams(location.search).get("pogled") === "racun";
const START_ASK = START_VIEW === "chat" ? (new URLSearchParams(location.search).get("vprasaj") || "").slice(0, 2000) : "";
if (new URLSearchParams(location.search).has("pogled")) history.replaceState(null, "", location.pathname);
initInstall({ toast, onSheet: (open) => (open ? overlayOpened() : overlayClosed()) });
initFullscreen();
initFormulaInfo({ opened: overlayOpened, closed: overlayClosed });

(async () => {
  prefetchAccountStatus(); // vzporedno s config (account.js)
  const cfg = await api("/api/config");
  saveConfig(cfg); // za zagon brez povezave (brez skrbniških zastavic, public/offline.js)
  $("#mock-banner").hidden = !cfg.mock;
  initTestNotice(cfg.test_notice, { showView });
  $("#chat-off").hidden = !cfg.chat_off;
  // Skrbnik: »Prijavi napako« v glavi klepeta (napaka v aplikaciji ali pri inštruktorju, public/pilot/prijave.js).
  // Člani pilota jo vidijo tudi (public/pilot/pilot-naloge.js).
  bugAdmin = !!cfg.admin;
  usageAdmin = !!cfg.admin;
  syncBugButton();
  initFeedback({ api, getStudent: () => state.student, showView, toast, currentLang }, cfg);
  initGames({ api, getStudent: () => state.student, setStudent: studentUpdated, toast: (m, ic = "check") => toast(m, ic), refreshXp, currentLang });
  // Igre v ozadju, ko se je stran že odprla (zavihek Igre se nato odpre takoj); ne ob »Skrij igre« in ne ob varčevanju
  // s podatki, počasni ali mobilni povezavi (backgroundLoadOk): takrat se igre naložijo ob dotiku zavihka Igre.
  const idle = window.requestIdleCallback || ((f) => setTimeout(f, 1500));
  setTimeout(() => idle(() => poObiskovalcu(() => {
    if ((state.student && !gamesOn(state.student.settings)) || !backgroundLoadOk(navigator.connection)) return;
    loadGames().catch(() => {});
  })), 3000);
  // Takojšnje odpiranje (j 6. 11. 2026): ob nedejavnosti po odprtju se pripravijo verjetni naslednji zasloni.
  // Kalkulator (zadnje uporabljeno orodje) se zgradi v pomnilniku, moduli ostalih orodij in 3D sveta se le prenesejo.
  setTimeout(() => whenQuiet(() => poObiskovalcu(prefetchNext)), 2500);
  // Dotik zavihka Igre (ali vrstice v »Jaz«) začne nalaganje že pred klikom.
  document.addEventListener("pointerdown", (e) => {
    if (!gamesMod && e.target.closest?.('[data-view="games"], [data-go="games"]')) loadGames().catch(() => {});
    if (e.target.closest?.('[data-view="league"], [data-go="league"]')) prefetchLeague();
    // Kalkulator: datoteke zadnjega orodja hkrati že ob dotiku.
    if (e.target.closest?.('[data-view="graph"], [data-go="graph"], .calc-open, .task-calc')) {
      if (calcMod.now()) calcMod.now().vnaprejOrodje();
      else {
        vzporedno("kalkulator-zaslon.js");
        vzporedno(calcMode === "graph" ? "graph/calc.js" : calcMode === "sci" ? "graph/sci.js" : "graph/tools.js");
        calcMod.load().catch(() => {});
      }
    }
  }, { passive: true, capture: true });
  initZbirke({ api, getStudent: () => state.student, currentLang, showView });
  initCorner({
    api,
    getStudent: () => state.student,
    setStudent: studentUpdated,
    toast: (m) => toast(m, "check"),
    askTutor: (text) => {
      showView("chat");
      fillInput(text);
    },
  });
  // Starševski računi (account.js): prijava, potrditev, prvi otrok.
  let first = true;
  const start = async (o) => {
    obiskovalecKonec(false); // prijava: zasloni, igre in cel slovar po prvem izrisu Učne poti, če jih obrazec še ni začel
    // Prijava brez ponovnega nalaganja strani: /api/config pred prijavo še ni vedel, da je to skrbnik. Ob prvem
    // zagonu že prijavljenega (cfgFresh) je config iz te seje: drugič ga ne zahtevamo.
    const admin = (cfg.admin || o?.cfgFresh)
      ? null
      : api("/api/config")
          .then((c) => {
            bugAdmin = usageAdmin = !!c.admin;
            syncBugButton();
          })
          .catch(() => {});
    zagonIzbira = !o?.keepView;
    try {
      await loadStudents();
    } finally {
      zagonIzbira = false;
    }
    await admin; // števec porabe šele, ko vemo, ali je skrbnik (sicer 403)
    // Števec porabe (samo skrbnik) je v glavi: konec zagona počaka njegov prvi odgovor kot klic pogleda (brez premika).
    if (first) sledi(initUsageMeter({ escapeHtml, showView, toast, allowed: () => usageAdmin }));
    else refreshUsageMeter();
    // Prvo odprtje: bližnjica (?pogled=) ali zadnji zaslon (≤ 12 ur); Učna pot se pripravi pod njim.
    const z = first && !o?.keepView && !START_VIEW && !START_ACCOUNT ? startScreen() : null;
    if (!o?.keepView) showView("path");
    const mark = apiSeq; // klici do sem so od profila in Učne poti
    const other = z || (first && (START_VIEW || START_ACCOUNT) && !o?.keepView);
    if (first && START_VIEW && !o?.keepView) showView(START_VIEW);
    // Kot dotik zavihka Račun (account.js renderAccount); brez računov je zavihek skrit in ostane Učna pot.
    if (first && START_ACCOUNT && !o?.keepView && !$("#account-tab").hidden) $("#account-tab").click();
    if (z) {
      brezStetja = true;
      try {
        await openStartScreen(z);
      } finally {
        brezStetja = false;
      }
    }
    finishStart(other ? mark : null);
    if (first && START_ASK && !o?.keepView) {
      const box = $("#input");
      box.value = START_ASK;
      autoGrow();
      startDone(); // viden pogled, sicer fokus ne gre v polje (B1)
      box.focus();
    }
    if (first) {
      brezStetja = true;
      try {
        restoreWindows();
      } finally {
        brezStetja = false;
      }
      // Pola na čas, odprta ob osvežitvi strani, se odpre znova na istem mestu (public/vaja/vadnica.js, AUDIT-139).
      if (simMarked()) vad("restoreSim")().catch(() => {});
    }
    first = false;
  };
  captureSource(); // oznaka vira iz povezave (public/strani/vir.js), pred prijavo, ki lahko preusmeri
  if (await initAccount({ onReady: start }).finally(endPrerenderedLanding)) await start({ cfgFresh: true });
  else {
    // Prijava ali pristajalna stran: po prijavi se odpre Učna pot, ne zadnji zaslon pred odjavo.
    startRec = null;
    startHold = false;
    cakajObiskovalca();
    startDone();
  }
})().catch(bootFailed);

// Strežnik ni dosegljiv ob odprtju (računalnik ugasnjen, stara povezava): namesto prazne strani
// sporočilo; ko je strežnik spet dosegljiv (ali stara povezava preusmeri drugam), se stran odpre.
// Če strežnik odgovarja, napaka ni v povezavi: sporočila ne kažemo (sicer bi se stran vsakih 10 s
// znova nalagala in skrila aplikacijo, ki morda deloma deluje).
const serverReach = () =>
  fetch("/healthz", { cache: "no-store", redirect: "manual" })
    .then((r) => (r.type === "opaqueredirect" ? "moved" : r.ok && !r.headers.get("ngrok-error-code") ? "ok" : "down"))
    .catch(() => "down");
async function bootFailed(err) {
  console.error(err);
  startHold = false;
  ZACETEK?.konec?.(); // brez dotika iz zagona: zagon ni uspel
  startDone();
  if (document.getElementById("boot-down") || (await serverReach()) === "ok") return;
  const box = document.createElement("div");
  box.id = "boot-down";
  box.className = "boot-down";
  box.setAttribute("role", "alert");
  box.innerHTML = `<div class="card">${icon("wifi-off")}<p>${t("off.serverDown")}</p><button class="primary" type="button">${t("task.retry")}</button></div>`;
  box.querySelector("button").onclick = () => location.reload();
  for (const el of document.body.children) el.inert = true; // prazna lupina pod sporočilom ni dosegljiva s tipkovnico
  document.body.append(box);
  document.body.classList.add("boot-down-on");
  box.querySelector("button").focus();
  const timer = setInterval(async () => {
    if ((await serverReach()) !== "down") {
      clearInterval(timer);
      location.reload();
    }
  }, 10000);
}

// Računalnik: če zavihki z napisi ne gredo v zgornjo vrstico (ožje okno ali več zavihkov),
// jih postopoma stisnemo; zavihek brez napisa ga pokaže ob lebdenju (title).
{
  const bar = document.querySelector(".topbar");
  const tabs = bar?.querySelector(".tabs");
  if (bar && tabs) {
    // Koraki, dokler zavihki ne gredo v vrstico: ožji zavihki, brez napisa »Evklid« ob logotipu,
    // manj pogosti zavihki samo z ikono, na koncu vsi samo z ikono (izbrani obdrži napis).
    const STEPS = ["tabs-tight", "tabs-nobrand", "tabs-minor", "tabs-compact"];
    const over = () => tabs.scrollWidth > tabs.clientWidth + 1;
    const fit = () => {
      tabs.querySelectorAll(".tab").forEach((tab) => (tab.title = [tab.textContent.trim(), tabHint(tab)].filter(Boolean).join(" · ")));
      bar.classList.remove(...STEPS);
      for (const step of STEPS) {
        if (!over()) break;
        bar.classList.add(step);
      }
      if (over()) tabs.querySelector(".tab.active")?.scrollIntoView({ block: "nearest", inline: "nearest" });
      fade();
    };
    // Vrstica, ki ne gre na zaslon, se pomika; rob, za katerim je še kaj, zbledi (style.css). V RTL je scrollLeft ≤ 0.
    const fade = () => {
      const max = tabs.scrollWidth - tabs.clientWidth;
      const at = Math.abs(tabs.scrollLeft);
      tabs.classList.toggle("fade-start", max > 1 && at > 1);
      tabs.classList.toggle("fade-end", max > 1 && at < max - 1);
    };
    tabs.addEventListener("scroll", fade, { passive: true });
    tabs.addEventListener(
      "wheel",
      (e) => {
        if (!over() || Math.abs(e.deltaX) > Math.abs(e.deltaY)) return;
        e.preventDefault();
        tabs.scrollLeft += document.documentElement.dir === "rtl" ? -e.deltaY : e.deltaY;
      },
      { passive: false },
    );
    const ro = new ResizeObserver(fit);
    ro.observe(tabs);
    // Ob spremembi zavihkov (»active« ob vsakem tapu) merimo ne sredi tapa in ne v requestAnimationFrame (oboje je
    // vsililo preračun sloga novega pogleda; Inštruktor, kliki 20. 11. 2026), ampak v opazovalcu velikosti po
    // postavitvi in pred risanjem: ponovna prijava ga sproži za vidno vrstico (skrita, npr. na telefonu, ne potrebuje).
    const fitSoon = () => (ro.unobserve(tabs), ro.observe(tabs));
    new MutationObserver(fitSoon).observe(tabs, { subtree: true, childList: true, characterData: true, attributes: true, attributeFilter: ["hidden", "class"] });
    document.fonts?.ready.then(fit);
  }
}

// Skupno stanje in pomožne funkcije za module zaslonov, ki se naložijo po prvem izrisu (public/vaja/vadnica.js).
// Žive vezave ES modulov: modul vedno vidi trenutno vrednost (npr. calcMode, keptPaper).
export { CALC_MODES, calcChapter, calcOverlayOpen, currentView, loadPaperViewer, nastaviCalcMode, overlayClosed, overlayOpened, showScan, splitOpts, usageAdmin, whenQuiet };
export { $, api, calcMode, calcSubject, choiceHtml, COMP_LEVEL_NAMES, diffBadge, escapeHtml, examMode, EXTRA_SESSIONS, extraSession, fbText, fillInput, isCompTopic, keptPaper, kopija, loadConversations, localStorageGet, localStorageSet, markFirstTask, markTopic, mayPlot, meBackHtml, NODE, offTabbarViews, openCalcOverlay, openConversation, openLesson, openLocalPaper, ourMod, pathData, pathUnitsFor, plotFromText, prefetchPractice, prepBack, pripraviIzris, refreshXp, regionalExams, renderGoal, renderMath, renderRich, send, setActiveMode, setBack, setTaskFx, showView, siExams, state, studentUpdated, takePractice, toast, topicCache, topicEntry, topicRich, unlockedHtml, withFormulaSubject };
export { LEVEL_NAMES, MODE_NAMES, ZACETEK, addProposal, apiWarm, appVersion, applyDeviceSettings, brezStetja, bugAdmin, calcMod, cardsMod, cornerMod, fxMod, input, isUni, izrisNared, keepPath, labMod, lastInput, leagueMod, learnWithTutor, loadExams, nastMod, nextPractice, odloziIzris, openAdminBug, openGraphOverlay, openMod, openMsgReport, openOurs, pageApp, paperTask, pilotCard, pilotMod, prefetchGet, prijMod, pripravaMod, returnConvOk, richMemo, scanMod, setCalcMode, sirinaMod, startHold, startRec, startSession, syncChatReturn, syncHistory, tabbarEl, tbMod, ucniKontekstOk, urnikMod, vadMod, zagonIzbira, zbMod, zvezekMod };
