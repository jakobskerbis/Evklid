// Leni zasloni (skener, zbirke, kartice, kotiček, laboratorij, pilot, lige …) in nalaganje po zagonu.
// Del public/app.js (vstopni modul): samo deklaracije, brez kode, ki se izvede ob nalaganju; app.js jih uvozi in kliče.
import { naloziRacun, accountStatus, odjavaTece } from "../racun/account.js";
import { scanMod, zbMod, nastMod, prijMod, vadMod, calcMod, zvezekMod, urnikMod, cornerMod, labMod, cardsMod, pilotMod, openMod, leagueMod, apiWarm, prefetchGet, state, ourMod, tbMod, topicEntry, pathUnitsFor } from "../app.js";
import { isFloating, closeWindow } from "../okna.js";
import { naloziKnjiznice } from "../rich.js";
import { naloziTipkovnico } from "../tipkovnica-lena.js";
import { t, naloziVse } from "../i18n-osnova.js";
import { vzporedno, pathUrl } from "../kliki.js";
import { pripraviPreverjanje } from "../offline.js";
import { $, apiGen, api } from "./api.js";
import { pripraviIzris, openLessonId, showView } from "./pogledi.js";
import { pripraviZaznavalnik } from "./pogovori.js";
import { askTutorFrom, scaledImage, showImage } from "./sporocila.js";
import { toast, escapeHtml } from "./napredek.js";

let gamesMod = null;
let gamesCtx = null;
let gamesP = null;
let gamesTries = 0;
// Brskalnik si neuspel modul zapomni do ponovnega nalaganja strani: nov poskus zato z drugim naslovom (?r=).
const loadGames = () =>
  (gamesP ||= (gamesTries++ ? import(`../games/index.js?r=${gamesTries}`) : (vzporedno("games/index.js"), import("../games/index.js"))).then((m) => {
    gamesMod = m;
    if (gamesCtx) m.initGames(gamesCtx);
    m.prepareSubjects?.(); // naloge le za učenčev predmet (ostali predmeti ob izbiri v Igrah)
    return m;
  }).catch((err) => {
    gamesP = null; // brez povezave ali napaka: naslednji poskus znova
    throw err;
  }));
const initGames = (c) => {
  gamesCtx = c;
  gamesMod?.initGames(c);
  gamesMod?.prepareSubjects?.();
};
const gamesNote = (key) =>
  document.querySelector("#games-content")?.replaceChildren(Object.assign(document.createElement("p"), { className: "muted", textContent: t(key) }));
const showGames = () => {
  if (!gamesMod) gamesNote("common.loading");
  return loadGames().then((m) => m.showGames()).catch(() => gamesMod || gamesNote("off.noConnection"));
};
const gamesBack = () => gamesMod?.gamesBack() ?? false;
const leaveGames = () => gamesMod?.leaveGames();
const viewNote = (sel, key, force = false) => {
  const el = document.querySelector(sel);
  if (el && (force || !el.childElementCount)) el.replaceChildren(Object.assign(document.createElement("p"), { className: "muted", textContent: t(key) }));
};
let scanDeps = null;
let scanSeq = 0; // skener, zapuščen pred prihodom modula, se ne odpre (ne zažene kamere) za drugim zaslonom
const scanLoad = () => Promise.all([scanMod.load(), naloziKnjiznice()]).then(([m]) => m); // skener izriše formule s KaTeX
const initScan = (deps) => {
  scanDeps = deps;
  scanMod.now()?.initScan(deps);
};
const showScan = (o) => {
  const n = ++scanSeq;
  if (!scanMod.now()) viewNote("#view-scan .scan-body", "common.loading");
  return scanLoad().then((m) => n === scanSeq && m.showScan(o)).catch(() => scanMod.now() || viewNote("#view-scan .scan-body", "off.noConnection", true));
};
const leaveScan = () => {
  scanSeq++;
  scanMod.now()?.leaveScan();
};
const scanBack = () => scanMod.now()?.scanBack() ?? false;
const startPilotScan = (task) => scanLoad().then((m) => m.startPilotScan(task)).catch(() => {});
const startTutorScan = (onSend) => scanLoad().then((m) => m.startTutorScan(onSend)).catch(() => {});
let zbCtx = null;
const initZbirke = (c) => {
  zbCtx = c;
  zbMod.now()?.initZbirke(c);
};
const showZbirke = (item, from) => {
  return zbMod.load().then((m) => m.showZbirke(item, from)).catch(() => zbMod.now() || viewNote("#zbirke-content", "off.noConnection", true));
};
const meCard = (el) => zbMod.load().then((m) => m.meCard(el)).catch(() => {});
// Obvestilo o novem predmetu po nalogi ali pogovoru: modul je do takrat že naložen (zasloniPozneje); sicer brez obvestila.
const unlockedText = (ids) => zbMod.now()?.unlockedText(ids) ?? "";
const itemThumb = (id, size) => zbMod.now()?.itemThumb(id, size) ?? "";
const nast = (fn) => (...a) => (nastMod.now() ? nastMod.now()[fn](...a) : nastMod.load().then((m) => m[fn](...a), () => {}));
const deviceSnapshot = () => nastMod.now()?.deviceSnapshot() ?? nastMod.load().then((m) => m.deviceSnapshot(), () => undefined);
const prij = (fn) => (...a) => prijMod.load().then((m) => m[fn](...a), () => (toast(t("off.noConnection")), a.at(-1)?.onClose?.()));
const vad = (fn) => (...a) => vadMod.load().then((m) => m[fn](...a));
const vadPogled = (fn, sel) => (...a) => vadMod.load().then((m) => m[fn](...a), () => vadMod.now() || viewNote(sel, "off.noConnection", true));
// Podatki zaslona hkrati z modulom, ki ga še ni (prvi obisk): zaslon jih ob prihodu modula prevzame (prefetchGet,
// kliki.js topli: isti učenec, brez vmesne spremembe); če se modul ne naloži, se odgovor zavrže.
const zModulom = (mod, url) => {
  if (mod.now() || !state.student?.id) return;
  prefetchGet(url);
  mod.load().catch(() => apiWarm.drop(url));
};
// Tema z Učne poti, preden je vadnica.js naložena (prvi obisk, klik takoj po izrisu): vsebino teme (kliki.js teme) in,
// če stanja teme ni v zadnji Učni poti, pot te teme zahtevamo hkrati z modulom, ne šele za njim. Pot samo za temo
// iz trenutne poti (openTopic v vadnica.js sicer prebere pot teme, tp.path).
const openTopic = (id, ...a) => {
  if (!vadMod.now() && state.student?.id) {
    topicEntry(id);
    if (!pathUnitsFor(id) && state.pathKey && id.startsWith(`${state.pathKey}/`)) zModulom(vadMod, pathUrl(state.student.id, state.pathKey));
  }
  return vad("openTopic")(id, ...a);
};
const loadCompetition = (...a) => {
  const key = a.length ? a[0] : state.compKey; // kot loadCompetition v vadnica.js
  if (state.student?.id) zModulom(vadMod, `/api/students/${state.student.id}/competition${key ? `?key=${encodeURIComponent(key)}` : ""}`);
  return vadPogled("loadCompetition", "#competition-content")(...a);
};
const stopContestTimer = () => vadMod.now()?.stopContestTimer();
// Plošča za vnos odgovora (pad.js) je odprta samo v nalogi vadnice: brez naloženega modula ni odprta.
const closePad = () => vadMod.now()?.closePad();
const padIsSheet = () => vadMod.now()?.padIsSheet() ?? false;
const calcCall = (fn) => (...a) => calcMod.load().then((m) => m[fn](...a));
const showGraph = () => {
  if (!calcMod.now()) viewNote("#graph-slot", "common.loading");
  return calcMod.load().then((m) => m.showGraph(), () => calcMod.now() || viewNote("#graph-slot", "off.noConnection", true));
};
const prefetchNext = () => calcMod.load().then((m) => m.prefetchNext()).catch(() => {});
const calcBack = (o) => calcMod.now()?.calcBack(o) ?? false;
const closeCalcOverlay = (o) => calcMod.now()?.closeCalcOverlay(o);
// Zvezek (public/zvezek/, server/zvezek.js): samo za račune, ki jim ga strežnik odpre (/api/account/status zvezek);
// drugim ni vstopa pod Jaz in modul se nikoli ne naloži. Pogled je čez cel zaslon (brez spodnje vrstice).
const zvezekOn = () => accountStatus()?.zvezek === true;
// »Vprašaj inštruktorja« iz Zvezka (funkcija 10): klepet z vpisanim začetkom vprašanja in izrezom zapisa kot sliko;
// pošlje ga učenec sam. »Nazaj na: <zvezek>« odpre Zvezek, vrni() pa pove, na katero stran (zvezek.js vrniNa).
// Inštruktor v premičnem oknu bi ostal pod Zvezkom čez cel zaslon: gre v glavni del. Izrez zamenja prej priloženo
// sliko (učenec je izrecno vprašal o tem zapisu).
function zvezekVprasaj({ text, image, oznaka, vrni }) {
  if (isFloating("chat")) closeWindow("chat", { keep: true });
  askTutorFrom(text, { view: "zvezek", oznaka, open: vrni });
  scaledImage(image)
    .catch(() => ({ media_type: "image/png", data: image.split(",")[1], url: image }))
    .then((img) => showImage(img));
}
const showZvezek = () => {
  if (!zvezekMod.now()) viewNote("#view-zvezek .zv-body", "common.loading", true);
  return zvezekMod.load().then(
    (m) => m.showZvezek({ box: () => $("#view-zvezek .zv-body"), getStudent: () => state.student, back: () => showView("me"), toast, escapeHtml, askTutor: zvezekVprasaj,
        // funkcija 11: kartice istega predmeta kot v pogledu Kartice; dotik sklopa ga odpre za ponavljanje
        kartice: () => (state.student?.id ? api(cardsUrl()) : Promise.resolve(null)),
        ponoviKartice: (sklop, oznaka) => {
          cardsSklop = { sklop, nazaj: oznaka ? { oznaka, fn: () => showView("zvezek") } : null };
          showView("cards");
        },
        // funkcija 18: lekcija, odprta v Učbeniku, je prva ponujena ob zvezku
        odprtaLekcija: () => openLessonId(),
      }),
    () => viewNote("#view-zvezek .zv-body", "off.noConnection", true),
  );
};
const showSchedule = () => {
  if (!urnikMod.now()) viewNote("#view-schedule .sch-body", "common.loading");
  return urnikMod.load().then((m) => m.showSchedule(), () => urnikMod.now() || viewNote("#view-schedule .sch-body", "off.noConnection", true));
};
let cornerDeps = null;
const initCorner = (d) => ((cornerDeps = d), cornerMod.now()?.initCorner(d));
const showCorner = () => {
  if (state.student?.id) zModulom(cornerMod, `/api/students/${state.student.id}/corner`); // kot corner.js load()
  return cornerMod.load().then((m) => m.showCorner(), () => cornerMod.now() || viewNote("#corner-content", "off.noConnection", true));
};
const cornerBack = () => cornerMod.now()?.cornerBack() ?? false;
const closeBoard = (o) => cornerMod.now()?.closeBoard(o);
const askInterests = (o) => cornerMod.load().then((m) => m.askInterests(o));
const maybeAskInterests = () => cornerMod.load().then((m) => m.maybeAskInterests(), () => false);
let labDeps = null;
const initLab = (d) => ((labDeps = d), labMod.now()?.initLab(d));
const showLab = () => labMod.load().then((m) => m.showLab(), () => labMod.now() || viewNote("#lab-content", "off.noConnection", true));
const labBack = () => labMod.now()?.labBack() ?? false;
const openLabExperiment = (key) => labMod.load().then((m) => m.openLabExperiment(key)).catch(() => {});
let cardsDeps = null;
const initFlashcards = (d) => ((cardsDeps = d), cardsMod.now()?.initFlashcards(d));
const cardsUrl = () => `/api/students/${state.student.id}/flashcards${state.pathKey ? `?path=${encodeURIComponent(state.pathKey)}` : ""}`; // kot flashcards.js
// »Danes ponovi« v Zvezku (funkcija 11): sklop, ki ga naslednji prikaz Kartic takoj začne ponavljati (null: pregled).
let cardsSklop = null; // { sklop, nazaj }
const showFlashcards = () => {
  const { sklop = null, nazaj = null } = cardsSklop || {};
  cardsSklop = null;
  if (!cardsMod.now()) viewNote("#view-cards", "common.loading");
  if (state.student?.id) zModulom(cardsMod, cardsUrl());
  return cardsMod.load().then((m) => m.showFlashcards({ sklop, nazaj }), () => cardsMod.now() || viewNote("#view-cards", "off.noConnection", true));
};
// Opomba o novih karticah pod odgovorom inštruktorja: ob prihodu modula, če še ni naložen.
const addCardsNote = (bubble, data) => cardsMod.load().then((m) => bubble.isConnected && m.addCardsNote(bubble, data)).catch(() => {});
const showNotes = () => {
  if (!cardsMod.now()) viewNote("#view-cards", "common.loading");
  return cardsMod.load().then((m) => m.showNotes(), () => cardsMod.now() || viewNote("#view-cards", "off.noConnection", true));
};
let pilotDeps = null;
const initPilot = (d) => ((pilotDeps = d), pilotMod.now()?.initPilot(d));
// Stanje pilota za profil (vrstica v Jaz, obvestilo ob prvi prijavi) ni del prvega izrisa Učne poti: po njem.
const loadPilot = () => poZagonu(() => pilotMod.load().then((m) => m.loadPilot()).catch(() => {}));
const showPilot = () => pilotMod.load().then((m) => m.showPilot(), () => {});
const isPilotMember = () => pilotMod.now()?.isPilotMember() ?? false;
let openDeps = null;
const initOpen = (d) => ((openDeps = d), openMod.now()?.initOpen(d));
const addOpen = (bubble, list) => {
  const m = openMod.now();
  if (m) return m.addOpen(bubble, list);
  openMod.load().then((x) => bubble.isConnected && x.addOpen(bubble, list)).catch(() => {});
};
const simOverlayOpen = () => openMod.now()?.simOverlayOpen() ?? false;
const closeSimOverlay = () => openMod.now()?.closeSimOverlay();
const loadLeague = (id) => {
  return leagueMod.load().then((m) => m.loadLeague(id, apiGen)).catch(() => leagueMod.now() || viewNote("#league-content", "off.noConnection", true));
};
// Liga vnaprej (odprt »Jaz«, dotik vrstice Lige).
const prefetchLeague = () => {
  const id = state.student?.id;
  if (id && !odjavaTece) leagueMod.load().then((m) => !odjavaTece && m.prefetchLeague?.(id, apiGen)).catch(() => {});
};
let pozneje = false;
// Delo, ki ni za prvi izris Učne poti (moduli, ki jih ta ne rabi): po njem (zasloniPozneje), sicer takoj.
const poZagonuVrsta = [];
const poZagonu = (fn) => (pozneje ? fn() : void poZagonuVrsta.push(fn));
// Obiskovalec brez prijave (pristajalna stran, prijava, registracija): zasloni, igre in cel slovar (~0,8 MB, ~90 datotek)
// se prenesejo šele, ko začne izpolnjevati obrazec za prijavo ali registracijo, ali ob prijavi (start). Obiskovalec, ki
// samo pogleda pristajalno stran, jih ne prenese (meritev hitrosti 21. 11. 2026); kdor izpolnjuje obrazec, jih ima, preden
// konča, kot prej. Moduli prvega odprtja (obrazec, Učna pot, nujno.js) so že naloženi in se ne spremenijo.
let obiskovalec = false;
const zaObiskovalca = [];
const poObiskovalcu = (fn) => (obiskovalec ? void zaObiskovalca.push(fn) : fn());
// zdaj=false (prijava): delo gre v vrsto za prvim izrisom Učne poti (zasloniPozneje iz startDone), kot ob zagonu prijavljenega.
const obiskovalecKonec = (zdaj = true) => {
  if (!obiskovalec) return;
  obiskovalec = false;
  for (const ev of ["focusin", "pointerdown"]) document.removeEventListener(ev, obiskovalecObrazec, true);
  if (zdaj) zasloniPozneje();
  for (const fn of zaObiskovalca.splice(0)) poZagonu(fn);
};
const obiskovalecObrazec = (e) => e.target.closest?.("#view-auth form") && obiskovalecKonec();
const cakajObiskovalca = () => {
  obiskovalec = true;
  for (const ev of ["focusin", "pointerdown"]) document.addEventListener(ev, obiskovalecObrazec, { capture: true, passive: true });
  // Obrazec, izrisan pred app.js (account.js obrazecVnaprej): obiskovalec je morda že v polju, focusin ne pride več.
  if (document.activeElement?.closest?.("#view-auth form")) obiskovalecKonec();
};
const zasloniPozneje = () => {
  if (pozneje || obiskovalec) return;
  pozneje = true;
  for (const fn of poZagonuVrsta.splice(0)) fn();
  // Vzorci varnostnega zaznavalnika nastanejo šele ob prvi uporabi (public/nujno.js compile): pripravimo jih takoj po
  // prvem izrisu v kosih v času mirovanja, ne šele ob prvem odprtju Inštruktorja (prvi »Pošlji« bi sicer čakal nanje).
  pripraviZaznavalnik();
  // Takoj po prvem izrisu (sličica s potjo, nato vrsta; ne šele v mirovanju): najprej zasloni, ki jih učenec najverjetneje odpre (že prenašajo se,
  // zasloni-vnaprej.js; tu se izvedejo), nato cel slovar (moduli, ki dobijo t() od app.js, npr. orodja kalkulatorja),
  // tipkovnica, izris formul in ostali zasloni. Med pošiljanjem sporočila inštruktorju vrsta počaka (poPosiljanju), da
  // odgovor dobi vso povezavo. Tap ali lebdenje nad zavihkom modul tega zaslona naloži takoj (vnaprejObDotiku).
  requestAnimationFrame(() => setTimeout(() =>
    [vadMod, { load: naloziRacun }, cardsMod, cornerMod, calcMod, urnikMod, { load: naloziVse }, { load: naloziTipkovnico }, { load: pripraviIzris }, nastMod, prijMod, tbMod, scanMod, zbMod, openMod, labMod, pilotMod, leagueMod, ourMod, { load: pripraviPreverjanje }]
      .reduce((p, x) => p.then(poPosiljanju).then(() => prednost).then(() => x.load().catch(() => null)), Promise.resolve())
      // Za delo brez povezave: service worker shrani tudi te module (ob prvem obisku je seznam »precache« že poslan).
      .then(() => navigator.serviceWorker?.ready)
      .then((reg) => reg?.active && predpomni(reg.active, performance.getEntriesByType("resource").map((e) => e.name).filter((u) => /\.js(\?|$)/.test(u))))
      .catch(() => null),
  ));
};
// Med pošiljanjem in izpisom odgovora inštruktorja (state.sending) prenosi v ozadju počakajo.
const poPosiljanju = () => (state.sending ? new Promise((r) => setTimeout(r, 250)).then(poPosiljanju) : Promise.resolve());
// Seznam za service worker po kosih: naslednji kos šele, ko je prejšnji shranjen (odgovor »ok«; starejši service worker
// ne odgovori, zato največ 5 s na kos) in ko ni pošiljanja. Prej ves seznam naenkrat (do ~0,6 MB hkrati ob prvem obisku).
const predpomni = async (sw, urls) => {
  for (let i = 0; i < urls.length; i += 8) {
    await poPosiljanju();
    await new Promise((ok) => {
      const ch = new MessageChannel();
      ch.port1.onmessage = ok;
      setTimeout(ok, 5000);
      sw.postMessage({ type: "precache", urls: urls.slice(i, i + 8) }, [ch.port2]);
    });
  }
};
// Dotik ali lebdenje nad zavihkom ali temo na Učni poti: modul tega zaslona se začne nalagati takoj, pred klikom.
const modulPogleda = (v) => ({ competition: vadMod, exams: vadMod, account: { load: naloziRacun }, cards: cardsMod, corner: cornerMod, graph: calcMod, schedule: urnikMod, lab: labMod, textbook: tbMod })[v];
const vnaprejObDotiku = (e) => {
  const el = e.target.closest?.("[data-view], #modebar [data-mode], #view-path [data-open], [data-uci-tab]");
  if (!el) return;
  const m = el.matches("#view-path [data-open]") ? vadMod : modulPogleda(el.dataset.view || el.dataset.mode || el.dataset.uciTab);
  // Dotaknjen zaslon ima prednost pred vrsto v ozadju (zasloniPozneje): naslednji modul vrste počaka nanj, da si na
  // počasni povezavi ne delita pasovne širine (prvi obisk: Laboratorij je bil 16. v vrsti, pregled 3 hitrost-skupaj).
  if (m) prednost = m.load().catch(() => null);
};
let prednost = Promise.resolve();
// Pregledovalnik prenesene pole (paper-viewer.js, paper-tasks.js) šele ob odprtju pole: ni del zagona.
// Ob neuspehu (brez povezave, nova različica) se obljuba pozabi in naslednji poskus gre z drugim naslovom (?r=), kot loadGames.
let paperViewer = null;
let paperViewerP = null;
let paperViewerTries = 0;
const loadPaperViewer = () =>
  (paperViewerP ||= (paperViewerTries++ ? import(`../pole/paper-viewer.js?r=${paperViewerTries}`) : import("../pole/paper-viewer.js"))
    .then((m) => (paperViewer = m))
    .catch((err) => {
      paperViewerP = null;
      throw err;
    }));
const closePaperViewer = () => paperViewer?.closePaperViewer() || false;

export { gamesMod, loadGames, initGames, showGames, gamesBack, leaveGames, viewNote, scanDeps, initScan, showScan, leaveScan, scanBack, startPilotScan, startTutorScan, zbCtx, initZbirke, showZbirke, meCard, unlockedText, itemThumb, nast, deviceSnapshot, prij, vad, vadPogled, openTopic, loadCompetition, stopContestTimer, closePad, padIsSheet, calcCall, showGraph, prefetchNext, calcBack, closeCalcOverlay, zvezekOn, showZvezek, showSchedule, cornerDeps, initCorner, showCorner, cornerBack, closeBoard, askInterests, maybeAskInterests, labDeps, initLab, showLab, labBack, openLabExperiment, cardsDeps, initFlashcards, showFlashcards, addCardsNote, showNotes, pilotDeps, initPilot, loadPilot, showPilot, isPilotMember, openDeps, initOpen, addOpen, simOverlayOpen, closeSimOverlay, loadLeague, prefetchLeague, pozneje, poZagonu, poObiskovalcu, obiskovalecKonec, cakajObiskovalca, zasloniPozneje, vnaprejObDotiku, loadPaperViewer, closePaperViewer };
