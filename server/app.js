// HTTP strežnik Evklid: API + statični vmesnik.
import { ADULT_AGE } from "./accounts/age.js";
import "./env.js";
import { createPomnilnik } from "./jedro/pomnilnik.js";
import { smePodrobno, javnoStanje } from "./jedro/stanje-dostop.js";
import { mountMeritevPoObjavi } from "./pilot/meritev-po-objavi.js";
import express from "express";
import helmet from "helmet";
import fs from "node:fs";
import path from "node:path";
import crypto from "node:crypto";
import zlib from "node:zlib";
import { fileURLToPath } from "node:url";
import { buildSystemPrompt } from "./instruktor/prompt.js";
import { createStreamFilter, parseMeta, parseCards, parseChoices, stripChoices, stripMeta, replyText } from "./instruktor/meta.js";
import { jezikOdgovora, polishReply } from "./instruktor/instruktor-kandidat.js";
import { summarizedHistory } from "./instruktor/povzetek.js";
import { studentResults } from "./instruktor/results.js";
import { streamReply, readHandwriting, readCalcInk, isMockMode, MODEL, MODEL_DEEP, MODEL_MID, REFUSAL_TEXT, errorText, apiErrorCode, modeParams, costUsd, OCR_MODEL, nastaviOpazovalcaAi } from "./instruktor/claude.js";
import { Usage, LIMITS, NOTES, windowHistory, recentHistory, staleImages, isImagePlaceholder } from "./poraba/usage.js";
import { pricingAdvice } from "./poraba/advice.js";
import { codeHint } from "./instruktor/hints.js";
import { vajaOpomba, oddajaOdprta, odgovorVSporocilu, besediloPomoci } from "./instruktor/vaja-opomba.js";
import { opombaPomoci, opombePomociOn } from "./instruktor/stopnja-namiga.js";
import { Progress, RULES } from "./napredek/progress.js";
import { mojeNapake, mojeNapakeOn } from "./napredek/moje-napake.js";
import { znanjeTeme, znanjeOn } from "./napredek/znanje.js";
import { mountLeagues } from "./igre/leagues.js";
import { mountClassShowcase } from "./igre/vitrina.js";
import { mountGradiva } from "./vsebina/gradiva.js";
import { mountKviz } from "./igre/kviz.js";
import { mountSchools } from "./accounts/schools.js";
import { visitCounter, mountPilot } from "./pilot/pilot.js";
import { mountPilotTasks, pilotMember } from "./pilot/pilot-naloge.js";
import { mountOpinions } from "./pilot/pilot-mnenja.js";
import { sourceVisitCounter, mountRast, setSource } from "./pilot/rast.js";
import { mountOdpiranje } from "./jedro/odpiranje-delov.js";
import { mountAnketa } from "./pilot/anketa-teden.js";
import { mountSolePage, mountSchoolOrders } from "./accounts/sole.js";
import { mountShortLinks, notFound } from "./jedro/ni-strani.js";
import { logCasi, casiPovzetek } from "./instruktor/casi-odgovora.js";
import { hitriKorak } from "./instruktor/hitri-korak.js";
import { mountInviteApi, mountInvitePage, createInviteLimiter } from "./accounts/vabila.js";
import { mountVidnost } from "./jedro/vidnost.js";
import { getTopic, getPath, listPaths, pathKeyFor, pathLabelFor, learningPathPrompt, listPrograms, listProgramPaths, localTopic } from "./vsebina/curriculum.js";
import { uiLanguage, contentLanguage } from "../public/i18n/languages.js";
import { lessonView, viewForClient, legacyClient, tocView, bookView, listBooks, searchTextbook, lessonSummaryForPrompt, lessonExplanation, explanationFor, formulaSheetSections, lessonSymbols } from "./vsebina/textbook.js";
import { potPrikaza } from "./vsebina/prevod-prikaza.js";
import { angleskaSporocila, prevediSporocilo, jezikStrani, GLAVA_JEZIKA } from "./prevodi/sporocila.js";
import { printPage, printPageParts, printSignature, printSizeHint, streamParts } from "./vsebina/textbook-print.js";
import { createPdfStore, pdfDownloadName, printFallbackExists } from "./vsebina/ucbenik-pdf.js";
import { createPageCache } from "./jedro/tisk-predpomnilnik.js";
import { programReferences, referencesFor, themesFor } from "./vsebina/references.js";
import { SETTINGS_TOOLS, createSettingsTools, actionNote, cleanDevice, looksLikeSettings, openWindowIntent } from "./instruktor/chat-settings.js";
import { skillStats, detectWeakTopics, weaknessesForPrompt, topicIdFor, recordSkill, firstTime, mountSkillChecks } from "./napredek/weaknesses.js";
import { cleanText, plainTitle, ENUMS, DEFAULT_SETTINGS } from "./accounts/settings.js";
import { paperContext } from "./instruktor/paper-context.js";
import { ucniKontekst } from "./instruktor/ucni-kontekst.js";
import { isHiddenNote, neutralizeHiddenTags } from "./instruktor/skrite-opombe.js";
import { lessonForQuestion, lessonNote } from "./instruktor/lekcija-za-vprasanje.js";
import { modeSwitchNote, asksForSolution, solveRequestNote } from "./instruktor/nacin.js";
import { resolveOpen } from "./instruktor/odpri.js";
import { ourPaperIds, loadOurPaper } from "./izpiti/our-papers.js";
import { oznakeLekcije, oznakePole, stanjeZaStare } from "./vsebina/oznake-vsebine.js";
import { mountPoskusnaPola, simHistory } from "./izpiti/poskusna-pola.js";
import { mountAccounts } from "./accounts/index.js";
import { emailList } from "./accounts/pilot-meja.js";
import { passwordGate, gateNeeded } from "./accounts/gate.js";
import { levelUpSuggestion, nextLevel } from "./napredek/level-up.js";
import { competitionInfo, competitionKeyFor, isCompetitionPath } from "./izpiti/competition.js";
import { PAPERS_SI, PAPERS_SOURCE } from "./izpiti/exam-papers-si.js";
import { examInfo, examKeyFor, isExamPath, examOf, examPrompt, taskLanguage, localizeExamView, localizeExamTopic, examRaven } from "./izpiti/exams.js";
import { compressedStatic, compressedJson, pickEncoding } from "./jedro/compress.js";
import { skrciJs, skrciVklopljeno, skrciOznaka } from "./jedro/skrci.js";
import { slZasloni } from "./jedro/i18n-jedro.js";
import { startupFiles, moduleDeps } from "./jedro/startup-files.js";
import { mountFeedback, feedbackAiOn, feedbackPromptOn, isLocalRequest } from "./pilot/feedback.js";
import { mountReports, chatOff, messageCode, genericAnswer } from "./pilot/reports.js";
import { createNameStream, withName, maskHistory, nameMasker, choiceAsToken, pupilGender, IME_OZNAKA, neprimernoIme, NEPRIMERNO_IME } from "./varnost/ime-oznaka.js";
import { openMessage } from "./db.js";
import { verifyAnswer, codeCheck, VERIFY_MODELS, VERIFY_DAILY_USD } from "./instruktor/verify.js";
import { checkAnswerClaims, hasClaimBlock, noteClaimStats, noteFixOutcome, mountRacunStatistika } from "./racun.js";
import { continueCut, cutNote } from "./instruktor/odrezan-odgovor.js";
import { checkNoteFor } from "./instruktor/opomba-preverjanja.js";
import { replyReserveUsd, checkReserveUsd, summaryReserveUsd, callMaxUsd, imageCallReserveUsd, FALLBACK_MODES, fitLongPrompt } from "./poraba/meje-ai.js";
import { liveCheckOn, presolve, withNote, codeFindings, needsReview, reviewAnswer, correction, fixModeFor, insertFix, applyFix, fixKeepsChoices, isClaim, needsVerdictReview, reviewVerdict, verdictNote, looksLikeTask, hasClaims, claimReviewFor, reviewCalls, reviewBlock, reviewPoolCaps, reviewKindFor, noteReviewSkip, REVIEW_KINDS, LIVE_REVIEW_POOL_RESERVE_USD, SKIP_KV } from "./live-check.js";
import { stepVerdict, verdictIgnored, verdictNoteSafe, taskCloser } from "./sodba-koraka.js";
import { sodbaCasOn, sodbaKlepeta, zabeleziSodbo } from "./preverjanje/sodba-klepeta.js";
import { mountGraphs } from "./orodja/graphs.js";
import { mountGames, notePathActivity, schoolYear } from "./igre/games.js";
import { mountDailyPuzzle } from "./igre/daily-puzzle.js";
import { mountLab } from "./orodja/laboratorij.js";
import { Avatars, mountAvatar } from "./igre/avatar.js";
import { Knowledge, mountKnowledge } from "./igre/zbirke.js";
import { mountCorner } from "./orodja/corner.js";
import { mountWebApp } from "./jedro/webapp.js";
import { DEFAULT_GOAL } from "../public/goal-data.js";
import { Schedules, scheduleView, schedulePrompt, syncTestPlan } from "./orodja/schedule.js";
import { mountSchedule } from "./orodja/schedule-api.js";
import { mountUstno } from "./orodja/ustno-api.js";
import { mountScan } from "./scan.js";
import { mountZapiski } from "./orodja/zapiski.js";
import { mountZvezek, zvezekOdprt, ZVEZEK_POT } from "./zvezek.js";
import { mountVajaIzLista } from "./napredek/vaja-iz-lista.js";
import { mountPriprave } from "./priprava/poti.js";
import { appVersion, vendorVersion, liveStaticVersion } from "./jedro/razlicica.js";
import { entryPage } from "./jedro/vstopna-stran.js";
import { oznakaPrevodov, prevedeniModuliPot } from "./jedro/prevodi-strezi.js"; import { angleskiGeneratorji } from "./practice/naloge-en-leno.js";
import { landingPage } from "./jedro/pristajalna-takoj.js";
import { zacetniPodatki, zacetniPodatkiKlic } from "./jedro/zacetni-podatki.js";
import { potTakoj } from "./jedro/pot-takoj.js";
// Moduli drugih zaslonov, ki jih app.js naloži po prvem izrisu (public/app.js lenModul): stisnemo jih ob zagonu kot igre.
// Tudi knjižnice za izris formul (public/rich.js naloziKnjiznice) in moduli Učbenika, oznak formul, preverjanja, cel slovar (i18n.js) in tipkovnica.
const ZASLONI_POZNEJE = ["vendor/katex/katex.min.js", "vendor/marked/lib/marked.umd.js", "vendor/dompurify/purify.min.js", "formula-info.js", "sirina.js", "textbook.js", "vadnica.js", "kalkulator-zaslon.js", "schedule.js", "racun.js", "flashcards.js", "odpri.js", "laboratorij.js", "corner.js", "pilot-naloge.js", "chat-settings.js", "prijave.js", "i18n-zasloni.js", "scan/scan.js", "zbirke-view.js", "leagues.js", "our-paper.js", "practice/check.js", "graph/math.js", "i18n.js", "tipkovnica.js", "tipkovnica-data.js"];
// Leni moduli, ki jih odjemalec naloži z vsemi odvisnostmi hkrati (/lene-odvisnosti.js, public/kliki.js vzporedno;
// app.js lenModul ob prvem nalaganju): brez tega brskalnik odkriva uvoze raven za ravnijo.
const LENI_MODULI = ["graph/sci.js", "graph/calc.js", "graph/tools.js", "games/index.js", "textbook.js", "scan/scan.js", "zbirke-view.js", "leagues.js", "vadnica.js", "kalkulator-zaslon.js", "schedule.js", "racun.js", "flashcards.js", "laboratorij.js", "corner.js", "priprava/priprava.js"];
import { BRAND } from "./brand.js";
import { mobileClient, mountMobile } from "./mobile/index.js";
import { blockStoreAppPurchases, storeAppRequest, storeAppPages } from "./mobile/trgovina.js";
import { mount3d } from "./orodja/tri-d.js";
import { startPrivacyJobs, withoutImages, PHOTO_REJECTED_TEXT } from "./varnost/zasebnost.js";
import { TERMS_VERSION, termsPublished } from "./accounts/potrdilo.js";
import { pogojiStran } from "./accounts/pogoji-stran.js";
import { startFxJobs } from "./poraba/tecaji.js";
import { jeFaks, jeSs, jeOs } from "../public/stopnja.js";
import { startBackups } from "./varnost/kopije.js";
import { posnetekIzbrisa, zapisiIzbris, ponovitevIzbrisov } from "./accounts/izbris.js";
import { encryptionOn } from "./varnost/crypto-polje.js";
import { nujnoPredZavrnitvijo, nujnoZa, lokalnaVrsta, pregledSPonovitvijo, vrstaPoznihOken, poznoOkno, odjemalecZeKazeOkno, stej as stejNujno, varnostStanje, varnostPorocilo, vsakoVklopljeno, vrstaIzOdgovora, ROK_MS as NUJNO_ROK_MS } from "./instruktor/nujno.js";
import { stevilke as nujnoStevilke } from "../public/nujno.js";
import { startCloudBackups } from "./varnost/kopije-oblak.js";
import { startBackupChecks } from "./varnost/kopije-preveri.js";
import { startAiCostAlert } from "./poraba/opozorilo-ai.js";
import { createZdravje, razlogiAlarma } from "./jedro/zdravje.js";
import { casStanje } from "./cas.js";
import { stanjePreverjevalnikov } from "./jedro/preverjevalniki.js";
import { startStiskaObvestila, mountStiske, prejemnikStarsa } from "./instruktor/stiska-obvestilo.js";
import { AI_JSON } from "./instruktor/ai-oznaka.js";
import { createVrsta } from "./poraba/vrsta-ai.js";

const here = path.dirname(fileURLToPath(import.meta.url));
const IMAGE_TYPES = ["image/jpeg", "image/png", "image/webp", "image/gif"];
const MAX_IMAGE_B64 = 7 * 1024 * 1024; // ~5 MB slike
const MAX_TEXT = 6000;
const ANSWER_CACHE = process.env.EVKLID_ANSWER_CACHE !== "0";
// Jezik pogovora v nelatinični pisavi (ru, uk, ar, el, hi, zh …); neznano ali prazno = slovenščina (latinica).
function nonLatinScript(code) {
  try {
    return !!code && new Intl.Locale(code).maximize().script !== "Latn";
  } catch {
    return false;
  }
}

// Ključ za ponovno uporabo odgovora: isto prvo vprašanje pri istih nastavitvah.
// mode: način klica (chat/lite/think/deep); pathTopic: tema učne poti (npr. »Začniva s temo …«).
export function cacheKey(text, settings, mode, lite = false, pathTopic = null, weak = [], tier = "osnovna", gender = "") {
  const norm = text.toLowerCase().replace(/\s+/g, " ").replace(/[\s.!?]+$/, "").trim();
  if (norm.length < 8) return null;
  const parts = [norm, settings.subject, settings.track, settings.educational_track, settings.study_program, settings.study_course, settings.curriculum_level, settings.solving_mode, settings.personality_setting, mode === "deep" ? 1 : 0];
  if (mode === "think") parts.push("think");
  if (mode === "mid") parts.push("mid");
  // Pri temi učne poti tudi šibke točke, da se osebni odgovor ne prenese k drugemu učencu.
  if (pathTopic) parts.push(`tema:${pathTopic}`, weak.join(","));
  // Jezik dodamo samo, kadar ni slovenščina, da obstoječi shranjeni odgovori ostanejo veljavni.
  if (settings.language && settings.language !== "sl") parts.push(settings.language);
  if (settings.region && settings.region !== "SI") parts.push(settings.region);
  if (settings.school_system && settings.school_system !== "SI") parts.push(settings.school_system);
  if (settings.dialect) parts.push(`d:${settings.dialect}`);
  // Slovnični spol (server/varnost/ime-oznaka.js, j 18. 11.): odgovor s »si rešila« ne gre fantu. Neznan spol ostane brez
  // dela ključa (model se spolnim oblikam izogiba), zato shranjeni odgovori ostanejo veljavni.
  if (gender === "m" || gender === "z") parts.push(`g:${gender}`);
  if (lite) parts.push("lite");
  // Kratki odgovori brez stikala »Podrobna razlaga« (27. 11.): shranjeni dolgi odgovori se ne vrnejo; ključi
  // vklopljene podrobne razlage ostanejo enaki kot prej.
  // »k2« (1. 12., popravki poziva po meritvi zlatega nabora: goli napačen rezultat, »ne razumem«, Preverba; j na
  // kartici: »Dvigni k1 → k2«): odgovori s »k1« so nastali pod starim pozivom in se ne vrnejo. Ključi podrobne
  // razlage in lahkega načina ostanejo. Če se katera od teh sprememb poziva vrne po začetku pilota, oznako zamenjaj
  // še enkrat, sicer se do 30 dni vračajo odgovori vrnjene različice.
  else if (settings.detailed === false) parts.push("k2"); // normalizeSettings: privzeto false
  // Način B v krajši obliki (rezultat v prvem stavku, 17. 11.): shranjeni dolgi odgovori se ne vrnejo več, tudi ne ob
  // prošnji za celo rešitev v načinu A; ključi običajnih vprašanj v načinu A ostanejo.
  // »b3« (17. 11., Preizkus 3): vsi deli naloge v enem odgovoru, krajše za OŠ 1.–4., graf narisan; odgovori z »b2« se ne vrnejo.
  // »b5« (18. 11., Preizkus 3, krog 2, PR #836; »b4« je #835): ena definicija seznama vaj, deli z drugim postopkom so ena
  // naloga, OŠ 1.–4. brez »Preverimo«; odgovori z »b3« in »b4« se ne vrnejo.
  // »b6« (18. 11., meritev po #836): OŠ 1.–4. kratko tudi pri »zakaj«; odgovori z »b5« se ne vrnejo.
  // Izrecna prošnja za rešitev v načinu A (server/instruktor/nacin.js, #879): shranjeni odgovori z vodenjem se ne vrnejo.
  if (settings.solving_mode === "B" || /celo\w* rešit|načinu? b\b/i.test(norm) || asksForSolution(norm)) parts.push("b6");
  // »a1« (18. 11., pregled #841): v načinu A je Pojmovno vprašanje za OŠ 1.–4. krajše (dva do trije stavki); le ti ključi
  // načina A se zamenjajo, ključi drugih razredov ostanejo.
  else if (jeOs(settings) && /^[1-4]\.\s*razred/.test(String(settings.curriculum_level || ""))) parts.push("a1");
  // Samo rezultat pri eni nalogi (17. 11., #799): shranjeni dolgi odgovori na isto besedilo se ne vrnejo več.
  // »r2« (17. 11., Preizkus 3): pri podvprašanjih rezultat vsakega dela; odgovori z »r1« se ne vrnejo.
  // »r3« (18. 11., meritev po #836): samo rezultat brez okvirja »Zapomni si«; odgovori z »r2« se ne vrnejo.
  if (/samo (?:končn\w* )?rezultat|brez postopka/i.test(norm)) parts.push("r3");
  // »moram oddati« (17. 11., Preizkus 3, pregled #811): Domača naloga za oddajo loči podvprašanja od seznama vaj;
  // shranjeni odgovori na tako besedilo se ne vrnejo (tudi v načinu A).
  if (/moram oddat/i.test(norm)) parts.push("o1");
  // Zahtevnost po rezultatih učenca (osnovna je privzeta, da shranjeni odgovori ostanejo veljavni).
  if (tier && tier !== "osnovna") parts.push(`zahtevnost:${tier}`);
  return crypto.createHash("sha256").update(parts.join("|")).digest("hex");
}

// Pisave slogov (docs/oblikovanje.md): vsak paket @fontsource-variable/* iz package.json se streže pod /vendor/<ime>/
// (Čist = Instrument Sans, Igriv = Nunito, zgodovinski slogi po public/theme.js → ERAS).
const FONTS = Object.keys(JSON.parse(fs.readFileSync(new URL("../package.json", import.meta.url), "utf8")).dependencies || {})
  .filter((m) => m.startsWith("@fontsource-variable/"))
  .map((m) => [m.split("/")[1], m.split("/")[1]]);

// Stara povezava (ngrok ali začasni tunel Cloudflare) vodi na lastno domeno (brand.json), ko ta
// kaže na ta isti strežnik: nameščena aplikacija in shranjene povezave tako ne ostanejo prazne.
const INSTANCE = crypto.randomUUID();
const TUNNEL_HOST = /\.(ngrok(-free)?\.(app|dev|io|pizza)|trycloudflare\.com)$/i;
function mountOldLinkRedirect(app, homeCheck) {
  const domain = BRAND.domain;
  if (!domain || process.env[`${BRAND.env}_PREUSMERI`] === "0") return;
  const check = homeCheck || (async () => {
    const r = await fetch(`https://${domain}/healthz/stanje`, { signal: AbortSignal.timeout(4000) });
    return (await r.json()).id === INSTANCE;
  });
  // Odgovor velja 5 minut; potem ga osvežimo v ozadju (zahteva ne čaka do 4 s, sicer bi service
  // worker po svojem roku 4 s ponudil shranjeno stran namesto preusmeritve). Čaka le prva zahteva.
  let known = { at: 0, ok: false };
  let pending = null;
  const refresh = () => (pending ||= check().catch(() => false).then((ok) => {
    known = { at: Date.now(), ok };
    pending = null;
    return ok;
  }));
  const homeIsUs = () => {
    if (Date.now() - known.at < 5 * 60 * 1000) return known.ok;
    const p = refresh();
    return known.at ? known.ok : p;
  };
  app.use(async (req, res, next) => {
    if (!TUNNEL_HOST.test(req.hostname || "") || !req.originalUrl.startsWith("/") || !(await homeIsUs())) return next();
    res.set("Cache-Control", "no-store");
    res.redirect(302, `https://${domain}${req.originalUrl}`);
  });
}

// Varnostne glave (helmet). CSP: samo lastne skripte (brez vrinjenih), slogi tudi vrinjeni (KaTeX, style=),
// slike samo lastne, data: in blob: (fotografije s kamere, posnetki); točka A3: nobena slika z drugih strani
// (kotiček z novicami slik nima, besedilo od modela in učencev jih ne sme naložiti, public/rich.js).
// Plačilo (Stripe) in portal sta navadni preusmeritvi (location.href), zato ju CSP ne omejuje.
// Mobilna aplikacija (Expo) uporablja API in svoj WebView z lokalnim HTML, zato je CSP ne zadeva.
export const CSP = {
  "default-src": ["'self'"],
  "script-src": ["'self'"],
  "style-src": ["'self'", "'unsafe-inline'"],
  "img-src": ["'self'", "data:", "blob:"],
  "font-src": ["'self'", "data:"],
  "connect-src": ["'self'"],
  "media-src": ["'self'", "blob:"],
  "worker-src": ["'self'", "blob:"],
  "object-src": ["'none'"],
  "base-uri": ["'self'"],
  "form-action": ["'self'"],
  "frame-ancestors": ["'none'"],
};
// Kamera (skeniranje, fotografija naloge) in mikrofon (govor) samo za to stran; senzorji gibanja za igre.
// Brez »web-share«: Chrome ga ne pozna in na vsaki strani izpiše opozorilo v konzolo (pregled javnih strani 21. 11. 2026, P11);
// navigator.share deluje tudi brez njega.
export const PERMISSIONS_POLICY = [
  "camera=(self)",
  "microphone=(self)",
  "fullscreen=(self)",
  "accelerometer=(self)",
  "gyroscope=(self)",
  "magnetometer=(self)",
  "clipboard-write=(self)",
  "geolocation=()",
  "payment=()",
  "usb=()",
  "serial=()",
  "hid=()",
  "midi=()",
  "display-capture=()",
  "browsing-topics=()",
  "xr-spatial-tracking=()",
].join(", ");
// Imena polj obrazcev z geslom ali osebnimi podatki (public/account.js, public/racun.js): gesla računa in profilov
// (other_pw_<id>), letnica rojstva profila (vedno v #child-form), datum rojstva in e-naslov starša (#ask-parent; »name«
// ne, ker ga imajo tudi druge strani). Ne »geslo« (server/accounts/gate.js /?geslo=). Isti seznam ima public/sw.js (navigacija iz
// kopije ne pride do strežnika; test/accounts/obrazec-profila.test.js primerja oba).
export const POLJA_OBRAZCA = /^(?:(?:current_|new_|profile_)?password|other_pw_.*|birth_(?:year|date)|parent_email)$/;
// Polja poizvedbe z žetonom ali kodo iz povezave (/?reset=, /?verify=, /?gost=, ?koda=, ?token=, /?geslo=,
// /placaj.html?t=, &session_id=): stran s takim poljem dobi Cache-Control: no-store, da je brskalnikov predpomnilnik HTTP
// ne hrani pod polnim naslovom z žetonom. Isti seznam ima public/sw.js (test/varnost/zeton-no-store.test.js primerja oba).
export const POLJA_ZETONA = /^(?:reset|verify|gost|token|koda|geslo|t|session_id)$/;
// Javni podatki brez osebnih (učne poti, učbenik, formule): brskalnik jih sme hraniti in preveriti (ETag).
const PUBLIC_API = /^\/api\/(paths|programs|formulas|references|textbook\/|topic|lesson|teacher\/topics|account\/prices)(\/|\?|$)/;

function securityHeaders(app) {
  app.use(
    helmet({
      contentSecurityPolicy: { useDefaults: false, directives: CSP },
      strictTransportSecurity: false, // spodaj, samo prek https
      referrerPolicy: { policy: "strict-origin-when-cross-origin" },
      crossOriginOpenerPolicy: { policy: "same-origin" },
      crossOriginEmbedderPolicy: false,
      xFrameOptions: { action: "deny" },
    }),
  );
  app.use((req, res, next) => {
    res.set("Permissions-Policy", PERMISSIONS_POLICY);
    if (req.secure) res.set("Strict-Transport-Security", "max-age=31536000; includeSubDomains");
    // Odgovori API so osebni: ne v predpomnilnik (poti, ki nastavijo svoje predpomnjenje, to prepišejo).
    if (req.path.startsWith("/api/")) res.set("Cache-Control", PUBLIC_API.test(req.originalUrl) ? "no-cache" : "no-store");
    next();
  });
}

export const SLIKE_3D_CACHE = "public, max-age=86400, stale-while-revalidate=604800";

// Odgovor, ki ga je prekinila zaustavitev strežnika (objava nove različice): odjemalec pokaže svoje besedilo
// (public/app.js, off.serverBusy v jeziku vmesnika), to je za mobilno aplikacijo in starejše odjemalce.
export const POSODOBITEV_TEXT = "Evklid se posodablja. Pošlji vprašanje znova čez minuto.";

export function createApp(store, opts = {}) {
  const { streamFn = streamReply, readFn = readHandwriting, readCalcFn = readCalcInk } = opts;
  const app = express();
  app.disable("x-powered-by");
  securityHeaders(app);
  app.use(angleskaSporocila, angleskiGeneratorji(store)); // odgovori API (glava X-Evklid-Jezik) in naloge v angleščini; pred vsemi potmi
  // Usmerjevalnik Expressa pot s poševnico na koncu ujema kot pot brez nje (/messages/ = /messages) in predpono
  // brez ozira na velike črke (/API = /api), vmesniki pred potmi (meje, lastništvo, zaklep računa, opravila po
  // izbrisu, Cache-Control) pa req.path preverjajo z regularnimi izrazi. Točka A1: nekanonične poti /api (predpona
  // z velikimi črkami, poševnica na koncu, prazen del poti »//«) dobijo 404, preden pridejo do katerekoli poti.
  // Odjemalci (spletna stran, aplikacija) kličejo samo kanonične poti. Dnevna meja vprašanj se poleg tega preverja
  // v obdelavi sporočila pred rezervacijo za klic AI (accounts.dailyBlock), zato je pot ne more obiti.
  app.use((req, _res, next) => {
    // req.path (ne req.url): zahteva v absolutni obliki (»POST http://gostitelj/API/…«) ima req.url brez začetne »/«,
    // usmerjevalnik pa jo vseeno ujema po poti. Taka zahteva na /api ni kanonična.
    const pot = req.path;
    const absolutna = !req.url.startsWith("/");
    // Samo oznaka: preverjanja računov (prijava 401, zaklep računa 403) veljajo tudi za take poti, nato 404
    // (server/accounts/index.js; brez računov vmesnik takoj za mountAccounts spodaj).
    if (/^\/api(\/|$)/i.test(pot) && (absolutna || !/^\/api(\/|$)/.test(pot) || /.\/$/.test(pot) || pot.includes("//"))) req.nekanonicnaApi = true;
    next();
  });
  // Polja obrazcev računa (POLJA_OBRAZCA) v poizvedbi strani: 303 na isto pot brez poizvedbe, pred vsemi potmi.
  app.use((req, res, next) => {
    if ((req.method !== "GET" && req.method !== "HEAD") || /^\/api(\/|$)/i.test(req.path) || !Object.keys(req.query).some((k) => POLJA_OBRAZCA.test(k))) return next();
    res.set("Cache-Control", "no-store");
    // Relativni cilj »./<zadnji del poti>«: brskalnik ga razreši na isto pot brez poizvedbe, vedno na istem gostitelju
    // (naslov, ki se začne z »./«, ne more postati »//gostitelj«). CodeQL (js/server-side-unvalidated-url-redirection)
    // predpono »./« prepozna kot varno, absolutne poti »/…« iz zahteve pa ne.
    res.redirect(303, `./${req.path.slice(req.path.lastIndexOf("/") + 1)}`);
  });
  // Polja z žetonom (POLJA_ZETONA) v poizvedbi strani: vsak odgovor (vstopna stran, /vabilo, /placaj.html, stran za
  // prijavo server/accounts/gate.js, preusmeritve) dobi no-store, tudi če ga poznejša pot nastavi drugače (statične datoteke: no-cache).
  app.use((req, res, next) => {
    const q = req.originalUrl.indexOf("?");
    if (q < 0 || /^\/api(\/|$)/i.test(req.path) || ![...new URLSearchParams(req.originalUrl.slice(q + 1)).keys()].some((k) => POLJA_ZETONA.test(k))) return next();
    const setHeader = res.setHeader;
    res.setHeader = function (name, value) {
      return setHeader.call(this, name, String(name).toLowerCase() === "cache-control" ? "no-store" : value);
    };
    res.setHeader("Cache-Control", "no-store");
    next();
  });
  mountOldLinkRedirect(app, opts.homeCheck);
  app.get("/healthz", (_req, res) => res.send("ok")); // za gostovanje, brez gesla
  // Brskalniki, Google in zaznamki iščejo /favicon.ico tudi brez <link rel="icon">: pošljemo logotip (scripts/slike/logotip.cjs).
  // Ta naslov nima različice, zato ga Chrome dolgo hrani (star klobuček): vsaka stran naj ima IKONE_HEAD (server/jedro/ikone.js).
  app.get("/favicon.ico", (_req, res) => {
    res.set("Cache-Control", "public, max-age=86400");
    res.type("image/x-icon").sendFile(path.join(here, "..", "assets", "evklid.ico"));
  });
  // Različica in zasedenost: odprte strani se po posodobitvi osvežijo, samodejna posodobitev
  // (scripts/nadzor.js) pa strežnik znova zažene, ko nihče ne čaka na odgovor.
  const version = appVersion();
  const activity = { active: 0, lastSend: 0 };
  let backups = null; // dnevne varnostne kopije baze (server/varnost/kopije.js), nastavljene spodaj
  let ustno = null; // ustno spraševanje (server/orodja/ustno-api.js): stikalo starša za glas velja tudi v klepetu
  let cloudBackups = null; // ista kopija še zunaj strežnika (server/varnost/kopije-oblak.js)
  let backupChecks = null; // nočni preizkus obnove iz kopije (server/varnost/kopije-preveri.js)
  let aiCostAlert = null; // opozorilo o dnevnem strošku AI (server/poraba/opozorilo-ai.js)
  let stiskaObvestila = null; // e-mail skrbniku ob oznaki stiske (server/instruktor/stiska-obvestilo.js)
  let zdravje = null; // zdravje AI, ponovni zagoni in disk (server/jedro/zdravje.js), nastavljeno spodaj
  // Pomnilnik (točka D4): vzorci RSS po 10 s, Straža opozori nad 85 % meje gostovanja (server/jedro/pomnilnik.js).
  const pomnilnik = createPomnilnik({ zacni: opts.pomnilnik !== false });
  app.locals.pomnilnik = pomnilnik;
  const stanje = (cas = casStanje(), ai = zdravje?.ai() ?? null) => ({ id: INSTANCE, razlicica: version, datoteke: filesVersion(), aktivni: activity.active, mirujeMs: activity.lastSend ? Date.now() - activity.lastSend : null, gorMs: Math.round(process.uptime() * 1000), posta: accounts?.mailer?.status?.() ?? null, kopije: backups?.status() ?? null, kopijeZunaj: cloudBackups?.status() ?? null, preverjanjeKopij: backupChecks?.status() ?? null, pdfUcbenika: app.locals.pdfStore?.status() ?? null, pomnilnik: pomnilnik.stanje(), aiStrosek: aiCostAlert?.status() ?? null, varnostniPregled: varnostStanje(app.locals.usage), sifriranje: encryptionOn(), mock: isMockMode(), ai, zagoni: zdravje?.zagoni() ?? null, disk: zdravje?.disk() ?? null, pilot: zdravje?.pilot() ?? null, cas, preverjevalniki: stanjePreverjevalnikov({ cas, ai }) });
  app.get("/healthz/stanje", (req, res) => {
    res.set("Cache-Control", "no-store").json(smePodrobno(req) ? stanje() : javnoStanje(stanje())); // SEC-003
  });
  // Javni alarm za drugi monitor UptimeRobot (server/jedro/zdravje.js razlogiAlarma): 200 »ok« ali 503 s kratkimi kodami
  // (baza, ai, posta, kopije, disk, pomnilnik, zagon, varnost) brez podrobnosti; podrobnosti so v /healthz/stanje.
  // Bližnji konec pilota (stanje.pilot) ni koda alarma, opozori samo Straža (razlog v razlogiAlarma).
  app.get("/healthz/alarm", (_req, res) => {
    res.set("Cache-Control", "no-store");
    let bazaOk = true;
    try {
      store.db.prepare("SELECT 1").get();
    } catch {
      bazaOk = false;
    }
    const razlogi = razlogiAlarma(stanje(), { bazaOk });
    if (razlogi.length) return res.status(503).type("text/plain").send(`alarm: ${razlogi.join(",")}`);
    res.type("text/plain").send("ok");
  });
  // Po izbrisu profila ali računa (GDPR čl. 17): kopije zunaj baze (npr. mnenja v JSON) se prepišejo brez njih.
  const afterDelete = [];
  app.use((req, res, next) => {
    if (req.method === "DELETE" && /^\/api\/(students\/\d+|account)$/i.test(req.path)) {
      res.on("finish", () => {
        if (res.statusCode < 300) for (const fn of afterDelete) fn();
      });
    }
    next();
  });
  app.use(mobileClient); // mobilna aplikacija: seja v glavi namesto piškotka (server/mobile)
  app.use(blockStoreAppPurchases); // aplikacija iz trgovine: brez nakupa s kartico (server/mobile/trgovina.js)
  // Koda vabila v pilot (javno, pred prijavo; server/accounts/vabila.js; porabljene kode #751). Isti omejevalnik ugibanja velja
  // tudi za kodo vabila v Računu (/api/account/promo, AUDIT-138).
  const inviteLimiter = createInviteLimiter();
  mountInviteApi(app, { db: store.db, limiter: inviteLimiter });
  const accounts = mountAccounts(app, store, { ...opts, inviteLimiter }); // starševski računi in plačila (EVKLID_ACCOUNTS=1)
  // Polnoleten učenec (prompt »Starost«, pravila v stiski; j 1. 12. 2026): samo, ko je to iz datuma rojstva gotovo.
  const isAdult = (id) => (accounts?.ageOfStudent?.(id) ?? -1) >= ADULT_AGE;
  app.use((req, res, next) => (req.nekanonicnaApi ? res.status(404).json({ error: "Pot ne obstaja." }) : next())); // točka A1
  mountMobile(app, accounts, { scheduler: opts.scheduler, fetchFn: opts.fetchFn, ...opts.mobile }); // prijava z Apple, nakupi v trgovinah, obvestila, /prenesi
  if (gateNeeded()) app.use(passwordGate(process.env.EVKLID_PASSWORD)); // skupno geslo (samo brez računov, glej gate.js)
  mountWebApp(app); // manifest v jeziku vmesnika, povezava za Google Play
  app.use("/api", (req, res, next) => {
    activity.active++;
    if (req.method !== "GET") activity.lastSend = Date.now();
    let done = false;
    const end = () => {
      if (done) return;
      done = true;
      activity.active--;
    };
    res.on("finish", end);
    res.on("close", end);
    next();
  });
  // Velika telesa (slike v pogovoru, skeniranje, urnik s fotografije) samo s prijavo. Brez prijave (z računi) pridejo
  // sem le javne poti (/api/school-orders, /api/auth/<neznano> …): 5 MB JSON bi brez prijave porabil ~0,3 s procesorja
  // (2 jedri) še pred omejitvijo na IP. Poti računov imajo svoj razčlenjevalnik (100 kb).
  // Točka A9: tudi s prijavo je privzeta meja 100 kb; večja samo na poteh, ki sprejmejo fotografijo ali dolgo vsebino
  // (vsaka ima v obdelavi še svojo, ožjo mejo). Prej je vsaka pot s prijavo sprejela 10 MB JSON (pomnilnik, procesor).
  // Domača namestitev brez računov (en uporabnik) ostane pri 10 MB povsod.
  const bigJson = express.json({ limit: "10mb" });
  const smallJson = express.json({ limit: "100kb" });
  const VELIKA_TELESA = [
    [/^\/api\/conversations\/[^/]+\/messages$/i, "10mb"], // sporočilo s sliko (MAX_IMAGE_B64)
    // skener, zapiski, urnik s fotografije, zapis s prstom, fotografija naloge v pilotu
    [/^\/api\/students\/[^/]+\/(scan\/read(?:-task)?|zapiski\/preberi|schedule\/photo|tasks\/[^/]+\/read|pilot\/scan)$/i, "10mb"],
    [/^\/api\/students\/[^/]+\/calc\/read$/i, "3mb"], // okno »Piši« kalkulatorja (slika do 2 MB base64)
    [/^\/api\/students\/[^/]+\/zvezek\/(namig|skica|crkovanje)$/i, "3mb"], // Namig v robu, Preveri skico in Preveri črkovanje v Zvezku (slika do 2 MB base64)
    [/^\/api\/students\/[^/]+\/zvezek\/[^/]+\/strani\/[^/]+\/kosi$/i, "2mb"], // tabla iz kosov: premik med dvema polnima kosoma (2 × 512 KB) v enem paketu
    [/^\/api\/students\/[^/]+\/zvezek\/prepis$/i, "9mb"], // prepis strani v Zvezku: neskončna tabla do 4 izrezi (server/zvezek.js PREPIS_IZREZOV), vsak do 2 MB base64
    [/^\/api\/students\/[^/]+\/schedule\/ics$/i, "4mb"], // vsebina datoteke .ics (do 3 MB)
    [/^\/api\/students\/[^/]+\/graphs(\/[^/]+)?$/i, "1mb"], // graf s sličico (MAX_DATA + MAX_THUMB)
    [/^\/api\/conversations\/[^/]+\/messages\/[^/]+\/report$/i, "1mb"], // prijava odgovora z izrisanim HTML (SHOWN_MAX)
    [/^\/api\/students\/[^/]+\/offline-sync$/i, "1mb"], // vrsta odgovorov brez povezave (odjemalec je ne omeji; ~125 B na odgovor)
  ].map(([pot, limit]) => [pot, express.json({ limit })]);
  // Stran Zvezka (server/zvezek.js, do 512 KB JSON): večja meja samo za račune, ki jim je Zvezek odprt.
  const zvezekJson = express.json({ limit: "1mb" });
  const jsonZa = (req) =>
    (req.method === "POST" || req.method === "PUT" ? VELIKA_TELESA.find(([pot]) => pot.test(req.path))?.[1] || (req.method === "PUT" && ZVEZEK_POT.test(req.path) && zvezekOdprt(req.parent) ? zvezekJson : null) : null) || smallJson;
  app.use((req, res, next) => (!accounts ? bigJson : !req.parent ? smallJson : jsonZa(req))(req, res, next));
  // Neuspele klice API zapišemo v dnevnik, da je napako na telefonu mogoče poiskati.
  app.use("/api", (req, res, next) => {
    res.on("finish", () => {
      // Brez poizvedbe (?token=… ipd.) in brez telesa zahteve.
      if (res.statusCode >= 400) console.warn(`[evklid] ${res.statusCode} ${req.method} ${req.originalUrl.split("?")[0]}`);
    });
    next();
  });
  // Knjižnice za izris strežemo lokalno (brez odvisnosti od CDN).
  const modules = path.join(here, "..", "node_modules");
  const publicDir = path.join(here, "..", "public");
  // Service worker z različico knjižnic v imenu predpomnilnika (glej server/jedro/razlicica.js).
  // in z različico datotek aplikacije (APP): kopije iste različice se odprejo takoj, brez omrežja.
  // Različica datotek se ponovno izračuna, ko se public/ spremeni (domači strežnik po posodobitvi, razvoj).
  // Skrčene datoteke JS (server/jedro/skrci.js) so del različice: vklop ali izklop brez nove gradnje da novo različico.
  const skrci = process.env.EVKLID_COMPRESS !== "0" && skrciVklopljeno();
  const filesVersion = liveStaticVersion(publicDir, undefined, `${skrci ? `skrci:${skrciOznaka}` : ""}${oznakaPrevodov()}`); // tudi v vstopni strani, glavi X-Evklid-App in /healthz/stanje
  const vendor = vendorVersion();
  let sw = { app: null, src: "" };
  const swSource = () => {
    const v = filesVersion();
    if (sw.app !== v) {
      const src = fs.readFileSync(path.join(publicDir, "sw.js"), "utf8").replace('"evklid-v1"', `"evklid-v1-${vendor}"`).replace('const APP = "";', `const APP = "${v}";`);
      sw = { app: v, src };
    }
    return sw.src;
  };
  app.get("/sw.js", (_req, res) => {
    res.set("Cache-Control", "no-cache");
    res.type("text/javascript").send(swSource());
  });
  // Vsak odgovor zunaj API pove različico datotek: service worker po njej ve, da je strežnik na novi različici
  // (tudi ob vstopu s poizvedbo, /kalkulator.html, /3d), in kopijo označi z različico, ki jo je res prejel.
  app.use((req, res, next) => {
    if (!req.path.startsWith("/api/")) res.setHeader("X-Evklid-App", filesVersion());
    next();
  });
  mountShortLinks(app); // /pogoji, /zasebnost, /starsi, /garancija → .html (pred števcem obiskov, server/jedro/ni-strani.js)
  app.get("/pogoji.html", pogojiStran(publicDir)); // osnutek ali objavljeni pogoji (EVKLID_POGOJI_OBJAVLJENI)
  // Merjenje v pilotu: števec ogledov strani za starše (pred statičnimi datotekami, glej pilot.js).
  app.use(visitCounter(store.db));
  app.use(sourceVisitCounter(store.db)); // obiski s povezav z oznako vira (server/pilot/rast.js)
  mountSolePage(app, store); // stran za šole /sole (cene iz server/accounts/schools.js, glej sole.js)
  mountInvitePage(app); // stran /vabilo (public/vabilo.html, server/accounts/vabila.js)
  app.use(storeAppPages(publicDir)); // Za starše in Garancija v aplikaciji iz trgovine brez cen in /prenesi (server/mobile/trgovina.js)
  mountVidnost(app, store); // robots.txt, sitemap.xml, llms.txt in stran /o-evklidu za iskalnike (server/jedro/vidnost.js)
  mount3d(app, { csp: CSP, modules }); // 3D atlas /3d, three pod /vendor/three (pred stisnjenimi datotekami: svoja CSP)
  // Vstopna stran z vnaprejšnjim nalaganjem modulov (server/jedro/vstopna-stran.js): prvo odprtje brez slapa uvozov,
  // in z različico datotek (service worker in app.js ne mešata stare in nove različice).
  // Obiskovalec brez seje dobi pristajalno stran že izrisano (server/jedro/pristajalna-takoj.js), ne šele po ~130 modulih.
  // EVKLID_PRISTAJALNA_TAKOJ=0 jo izklopi (primerjava hitrosti).
  const landing =
    accounts && process.env.EVKLID_PRISTAJALNA_TAKOJ !== "0"
      ? (req) => landingPage(req, { publicDir, name: BRAND.name, prices: accounts.pricesFor, mock: isMockMode(), testNotice: testNotice() })
      : null;
  // Prijavljen učenec dobi začetne podatke Učne poti v strani (server/jedro/zacetni-podatki.js), brez verige klicev API po
  // zagonu app.js. EVKLID_ZACETNI_PODATKI=0 jih izklopi (primerjava hitrosti).
  const seja = accounts && process.env.EVKLID_ZACETNI_PODATKI !== "0" ? zacetniPodatki(app) : null;
  // Isti podatki v enem klicu za stran iz service workerja (ponovni obisk, public/zacetek.js); brez njih 404 kot prej.
  if (seja) app.get("/api/zacetni-podatki", zacetniPodatkiKlic(app));
  // Učna pot v prvem odgovoru strani (server/jedro/pot-takoj.js); EVKLID_POT_STREZNIK=0: okostje kot prej (izklop, primerjava).
  const pot = seja && process.env.EVKLID_POT_STREZNIK !== "0" ? potTakoj({ publicDir }) : null;
  app.use(entryPage(publicDir, { version: filesVersion, preload: process.env.EVKLID_MODULEPRELOAD !== "0", landing, seja, pot })); // =0: brez seznama (primerjava)
  // Besedila zaslonov po prvem izrisu (public/i18n-zasloni.js, server/jedro/i18n-jedro.js slZasloni): modul, sestavljen iz kode
  // enkrat, stisnjen enkrat (brotli 11, ~45 KB surovo → ~15 KB). Kot datoteke aplikacije: no-cache + ETag.
  // Sestavljanje prebere vse datoteke JS v public/ (~75 ms zasedene niti): server/index.js ga sproži takoj po zagonu
  // (app.locals.pripraviZasloniSl), da ga ne čaka prva zahteva; tu le, če pride zahteva prej.
  let zasloniSl = null;
  // Stiskanje (~60 ms za br 11) v niti zlib, da ne zadrži drugih zahtev (npr. prvega sporočila).
  const stisni = (fn, raw, o) => new Promise((ok, ne) => fn(raw, o, (e, b) => (e ? ne(e) : ok(b))));
  const pripraviZasloniSl = () =>
    (zasloniSl ||= slZasloni(publicDir).then(async (txt) => {
      const raw = Buffer.from(txt);
      const [br, gzip] = await Promise.all([
        stisni(zlib.brotliCompress, raw, { params: { [zlib.constants.BROTLI_PARAM_QUALITY]: 11, [zlib.constants.BROTLI_PARAM_SIZE_HINT]: raw.length } }),
        stisni(zlib.gzip, raw, { level: 9 }),
      ]);
      return { raw, etag: `"${crypto.createHash("sha1").update(raw).digest("base64url").slice(0, 20)}`, br, gzip };
    }).catch((e) => {
      zasloniSl = null;
      throw e;
    }));
  app.locals.pripraviZasloniSl = pripraviZasloniSl;
  app.get("/i18n/zasloni-sl.js", async (req, res, next) => {
    try {
      const z = await pripraviZasloniSl();
      const enc = process.env.EVKLID_COMPRESS === "0" ? null : pickEncoding(req.headers["accept-encoding"]);
      const etag = `${z.etag}${enc ? `-${enc}` : ""}"`;
      res.setHeader("Content-Type", "text/javascript; charset=utf-8");
      res.setHeader("Cache-Control", "no-cache");
      res.setHeader("Vary", "Accept-Encoding");
      res.setHeader("ETag", etag);
      if (req.headers["if-none-match"] === etag) return res.status(304).end();
      const body = enc ? z[enc] : z.raw;
      if (enc) res.setHeader("Content-Encoding", enc);
      res.setHeader("Content-Length", body.length);
      return res.end(body);
    } catch (e) {
      return next(e);
    }
  });
  // Ikone vej drevesa 3D sveta, sličice modelov in 3D ikone vmesnika (slike, ki se spremenijo le z novim izrisom): brskalnik jih dan
  // vzame iz svojega predpomnilnika brez vprašanja strežniku, nato še teden prikaže staro in v ozadju preveri novo.
  // Prej max-age=0: po vsaki objavi (service worker zavrže kopije stare različice) je vsaka ikona čakala na
  // strežnik, zato so bile ikone vidne šele po sekundi ali dveh (j, 15. 11. 2026: »vse se ob kliku odpre takoj«).
  app.use(["/3d/ikone-drevo/", "/3d/slicice/", "/ikone-3d/"], (req, res, next) => {
    if (/\.webp$/i.test(req.path)) res.set("Cache-Control", SLIKE_3D_CACHE);
    next();
  });
  // Odvisnosti lenih modulov (kalkulator, igre …): brskalnik jih naloži vse hkrati, ne raven za ravnijo uvozov (na Slow 4G
  // ~0,6 s na raven; kalkulator in igre imata 4 ravni). Sestavi se takoj po zagonu (server/index.js, kot besedila
  // zaslonov; branje datotek ~70 ms zasedene niti, vsaka datoteka enkrat) in ob novi različici datotek; stisnjeno.
  let odvisnosti = null; // { v, p: Promise<{ raw, br, gzip, etag }> }
  const pripraviOdvisnosti = () => {
    const v = filesVersion();
    if (odvisnosti?.v === v) return odvisnosti.p;
    const beri = new Map();
    const raw = Buffer.from(`export default ${JSON.stringify(Object.fromEntries(LENI_MODULI.map((m) => [m, moduleDeps(publicDir, m, beri)])))};\n`);
    const p = Promise.all([
      stisni(zlib.brotliCompress, raw, { params: { [zlib.constants.BROTLI_PARAM_QUALITY]: 11, [zlib.constants.BROTLI_PARAM_SIZE_HINT]: raw.length } }),
      stisni(zlib.gzip, raw, { level: 9 }),
    ]).then(([br, gzip]) => ({ raw, br, gzip, etag: `"${crypto.createHash("sha1").update(raw).digest("base64url").slice(0, 20)}` }));
    p.catch(() => odvisnosti?.p === p && (odvisnosti = null));
    odvisnosti = { v, p };
    return p;
  };
  app.locals.pripraviOdvisnosti = pripraviOdvisnosti;
  app.use(prevedeniModuliPot({ version: filesVersion, skrci: skrci ? skrciJs : null, odvisnosti: pripraviOdvisnosti })); // /modul.js?l=en (angleški vmesnik)
  app.get("/lene-odvisnosti.js", async (req, res, next) => {
    try {
      const z = await pripraviOdvisnosti();
      const enc = process.env.EVKLID_COMPRESS === "0" ? null : pickEncoding(req.headers["accept-encoding"]);
      const etag = `${z.etag}${enc ? `-${enc}` : ""}"`;
      res.setHeader("Content-Type", "text/javascript; charset=utf-8");
      res.setHeader("Cache-Control", "no-cache");
      res.setHeader("Vary", "Accept-Encoding");
      res.setHeader("ETag", etag);
      if (req.headers["if-none-match"] === etag) return res.status(304).end();
      const body = enc ? z[enc] : z.raw;
      if (enc) res.setHeader("Content-Encoding", enc);
      res.setHeader("Content-Length", body.length);
      return res.end(body);
    } catch (e) {
      return next(e);
    }
  });
  // Lahki način: stisnjene datoteke in JSON (brotli/gzip) za počasne in drage mobilne povezave.
  if (process.env.EVKLID_COMPRESS !== "0") {
    const statics = compressedStatic([
      ["/vendor/katex/", path.join(modules, "katex", "dist")],
      ["/vendor/pdfjs/", path.join(modules, "pdfjs-dist")],
      ["/vendor/marked/", path.join(modules, "marked")],
      ["/vendor/dompurify/", path.join(modules, "dompurify", "dist")],
      ["/vendor/three/build/", path.join(modules, "three", "build")],
      ...FONTS.map(([dir, pkg]) => [`/vendor/${dir}/`, path.join(modules, "@fontsource-variable", pkg)]),
      // Iz server/practice samo check.js (kot spodaj brez stiskanja), ne cela mapa s kodo strežnika (točka 1.7).
      ["/practice/check.js", path.join(here, "practice", "check.js")],
      ["/", publicDir],
    ], { skrci: skrci ? skrciJs : null });
    app.use(statics);
    // server/index.js po zagonu vnaprej stisne datoteke prvega odprtja strani (prvi obiski po posodobitvi hitri).
    // Paketi nalog iger (games/subjects/*.js) se v brskalniku naložijo z import() po predmetih, zato jih naštejemo posebej.
    const gamePacks = () => fs.readdirSync(path.join(publicDir, "games", "subjects")).filter((f) => f.endsWith(".js")).map((f) => `games/subjects/${f}`);
    app.locals.warmStatic = () => statics.warm(startupFiles(publicDir, "index.html", ["games/index.js", ...ZASLONI_POZNEJE, ...gamePacks()]));
    app.use("/api", compressedJson());
  }
  app.use(express.static(publicDir));
  // Preverjanje odgovorov tudi v brskalniku (vaje brez povezave); datoteka nima odvisnosti.
  app.get("/practice/check.js", (_req, res) => res.type("text/javascript").sendFile(path.join(here, "practice", "check.js")));
  app.use("/vendor/katex", express.static(path.join(modules, "katex", "dist")));
  // pdf.js za prenešeno polo (public/paper-viewer.js): izris v brskalniku, pole ne gredo na strežnik.
  app.use("/vendor/pdfjs", express.static(path.join(modules, "pdfjs-dist")));
  app.use("/vendor/marked", express.static(path.join(modules, "marked")));
  app.use("/vendor/dompurify", express.static(path.join(modules, "dompurify", "dist")));
  for (const [dir, pkg] of FONTS) app.use(`/vendor/${dir}`, express.static(path.join(modules, "@fontsource-variable", pkg)));
  app.use("/vendor/three/build", express.static(path.join(modules, "three", "build"))); // 3D (server/orodja/tri-d.js)

  // Učbenik za tiskanje / PDF: brezplačno in brez prijave.
  // Javno, brez prijave: izris celotnega učbenika traja do ~0,8 s, zato predpomnjeno po različicah lekcij
  // (spremenjena lekcija takoj da nov izris) in poslano stisnjeno (server/jedro/tisk-predpomnilnik.js).
  // Velik cel učbenik (ocena > pol meje, printSizeHint), ki ga še ni v predpomnilniku, gre kos za kosom
  // (printPageParts): učbenik programa ima do 67 MB in je kot en niz proces dvignil na ~900 MB (strežnik ima
  // 512 MB). Med pošiljanjem ga zbira največ en tok na stran in le, če je ocena do 1,25 × meje (ocena preceni
  // za 14–20 %); večji se nikoli ne shrani. Hkrati teče največ EVKLID_TISK_TOKOV (privzeto 3) velikih tokov,
  // ostali dobijo 503 z Retry-After (pregled #519 A: mirujoče povezave so držale po 40 MB + medpomnilnik br).
  const printCache = createPageCache();
  const maxStreams = Number(process.env.EVKLID_TISK_TOKOV) > 0 ? Number(process.env.EVKLID_TISK_TOKOV) : 3;
  let streams = 0;
  const collecting = new Set(); // ključi, za katere en tok že zbira stran za predpomnilnik
  app.locals.tiskTokovi = () => ({ streams, collecting: [...collecting] }); // testi
  app.get("/ucbenik/:path{/:topic}", (req, res, next) => {
    const { path: key, topic = null } = req.params;
    // ?poglavje=<naslov sklopa>: »PDF poglavja« (samo en sklop poti, brez kazala). Pri lekciji in listu formul ga ni.
    const unit = !topic && typeof req.query.poglavje === "string" && req.query.poglavje && req.query.poglavje.length <= 200 ? req.query.poglavje : null;
    const jezik = contentLanguage(String(req.query.l || "sl")); // ?l=en: angleške lekcije (content/prevodi/en)
    const cacheKey = `${jezik === "en" ? "en|" : ""}${key}/${topic || ""}${unit ? `?${unit}` : ""}`;
    const sig = printSignature(key, topic, unit, jezik);
    if (sig == null) return res.status(404).send(prevediSporocilo("Ta del učbenika ne obstaja.", jezikStrani(req)));
    const hit = printCache.peek(cacheKey, sig);
    const hint = hit || topic || unit ? 0 : printSizeHint(key);
    if (hit || topic || unit || hint <= printCache.maxBytes / 2) {
      const page = hit || printCache.get(cacheKey, sig, () => printPage(key, topic, unit, jezik));
      if (!page) return res.status(404).send(prevediSporocilo("Ta del učbenika ne obstaja.", jezikStrani(req)));
      return printCache.send(req, res, page).catch(next);
    }
    res.type("html");
    res.setHeader("Vary", "Accept-Encoding");
    // HEAD: glave brez izrisa (prej je HEAD izrisal cel učbenik in ga zavrgel).
    if (req.method === "HEAD") return res.end();
    if (streams >= maxStreams) {
      res.setHeader("Retry-After", "20");
      return res.status(503).send(prevediSporocilo("Učbenik se ravno pripravlja za druge bralce. Poskusi čez pol minute.", jezikStrani(req)));
    }
    const parts = printPageParts(key, null, null, jezik);
    if (!parts) return res.status(404).send(prevediSporocilo("Ta del učbenika ne obstaja.", jezikStrani(req)));
    const encoding = process.env.EVKLID_COMPRESS === "0" ? null : pickEncoding(req.headers["accept-encoding"]);
    const collect = hint <= printCache.maxBytes * 1.25 && !collecting.has(cacheKey) ? printCache.maxBytes : 0;
    if (collect) collecting.add(cacheKey);
    streams++;
    // Odjemalec, ki ne bere (ali bere prepočasi), ne drži toka v nedogled.
    res.setTimeout(Number(process.env.EVKLID_TISK_ROK_MS) || 60_000, () => res.destroy());
    streamParts(res, parts, { collect, encoding })
      .then((buf) => buf && printCache.put(cacheKey, sig, buf))
      .catch(next)
      .finally(() => {
        streams--;
        if (collect) collecting.delete(cacheKey);
      });
  });

  // Vnaprej izdelan PDF razreda, poglavja ali predmeta (server/vsebina/ucbenik-pdf.js): prava datoteka z diska, ki jo
  // telefon samo prenese (delni zahtevki Range, ETag iz zgoščene vrednosti vsebine). Če PDF-ja (še) ni ali ne
  // ustreza sedanjim lekcijam, preusmeri na tisk v brskalniku (/ucbenik/…#natisni). Enaka pravila dostopa kot
  // /ucbenik (besedilo lekcij je za vse; za skupnim geslom, kadar je vklopljeno).
  const pdfStore = opts.pdfStore || createPdfStore();
  app.locals.pdfStore = pdfStore;
  // Datoteko pošlje express.static (Range, If-Range, 304, HEAD); ETag spodaj je iz vsebine lekcij, ne iz časa datoteke.
  const pdfFiles = express.static(pdfStore.dir, { index: false, etag: false, cacheControl: false, dotfiles: "ignore", redirect: false });
  app.get("/ucbenik-pdf/:path", (req, res, next) => {
    const key = req.params.path;
    const unit = typeof req.query.poglavje === "string" && req.query.poglavje && req.query.poglavje.length <= 200 ? req.query.poglavje : null;
    const lang = typeof req.query.l === "string" && /^[A-Za-z-]{2,12}$/.test(req.query.l) ? req.query.l : "";
    const fallback = () => {
      if (!printFallbackExists(key, unit, contentLanguage(lang))) return res.status(404).send(prevediSporocilo("Ta del učbenika ne obstaja.", jezikStrani(req)));
      const q = new URLSearchParams();
      if (unit) q.set("poglavje", unit);
      if (lang) q.set("l", lang);
      for (const h of ["Content-Type", "Content-Disposition", "ETag"]) res.removeHeader(h);
      res.set("Cache-Control", "no-store");
      res.redirect(302, `/ucbenik/${encodeURIComponent(key)}${q.size ? `?${q}` : ""}#natisni`);
    };
    const hit = contentLanguage(lang) === "en" ? null : pdfStore.find(key, unit); // vnaprej izdelani PDF-ji so slovenski
    if (!hit) return fallback();
    const name = pdfDownloadName(key, unit) || hit.name;
    const ascii = name.normalize("NFD").replace(/[\u0300-\u036f]/g, "").replace(/[^\x20-\x7e]/g, "_").replace(/["\\]/g, "_");
    res.set({
      "Content-Type": "application/pdf",
      "Content-Disposition": `inline; filename="${ascii}"; filename*=UTF-8''${encodeURIComponent(name)}`,
      ETag: `"${hit.etag}"`,
      "Cache-Control": "no-cache", // vedno preveri ETag (304 brez prenosa); nova izdaja lekcij pride takoj
    });
    req.url = `/${hit.name}`; // ime iz kazala (samo črke, številke, pika, vezaj; server/vsebina/ucbenik-pdf.js FILE_RE)
    pdfFiles(req, res, (err) => (err ? next(err) : fallback())); // datoteka je med tem izginila: rezerva
  });

  // Po zagonu (server/index.js) v ozadju izriše strani razredov v predpomnilnik, da prvi bralec ne čaka na izris
  // (hladen izris razreda 0,3–2 s procesorja, na Renderju počasneje). Lekcijo za lekcijo s predahom med njimi
  // (glavna nit ostane prosta), le strani do 1/8 meje, skupaj do polovice meje predpomnilnika in brez velikih
  // programskih učbenikov (ti gredo kos za kosom). EVKLID_TISK_PREDGREJ=0 ga izklopi. Predpomnilnik je v pomnilniku
  // (podpis vsebuje različice lekcij, ki se ob zagonu štejejo na novo): disk bi prihranil le izris, ne 28 s izrisa v brskalniku.
  app.locals.tiskPredgrej = async () => {
    if (process.env.EVKLID_TISK_PREDGREJ === "0") return 0;
    let n = 0;
    for (const book of listBooks()) {
      for (const p of book.paths) {
        const cacheKey = `${p.key}/`;
        const sig = printSignature(p.key, null);
        if (sig == null || printSizeHint(p.key) > printCache.maxBytes / 8) continue;
        if (printCache.stats().bytes > printCache.maxBytes / 2) return n;
        if (printCache.peek(cacheKey, sig)) continue;
        const parts = printPageParts(p.key, null);
        if (!parts) continue;
        let html = "";
        for (const part of parts) {
          html += part;
          await new Promise((ok) => setTimeout(ok, Number(process.env.EVKLID_TISK_PREDAH_MS ?? 20))); // predah: zahtevki in klepet ne čakajo na izris
        }
        printCache.put(cacheKey, sig, Buffer.from(html));
        n++;
      }
    }
    return n;
  };

  const busy = new Set(); // pogovori, ki trenutno čakajo na odgovor
  // Odprti odgovori v klepetu za zaustavitev strežnika (server/index.js, SIGTERM ob objavi): zaustaviOdgovore takoj
  // ustavi zahteve, ki še čakajo v vrsti za AI (samoVrsta), po roku pa še vse ostale. Učenec dobi dogodek »error«
  // z obvestilom o posodobitvi (osnutek gre nazaj v polje), vprašanje ne šteje v dnevno mejo; že porabljeni žetoni
  // so zapisani kot pri prekinitvi. Nove zahteve med zaustavljanjem se ustavijo takoj.
  const tokovi = new Set();
  let zaustavljanje = false;
  app.locals.zaustaviOdgovore = ({ samoVrsta = false } = {}) => {
    zaustavljanje = true;
    for (const t of tokovi) if (!samoVrsta || t.vVrsti()) t.ustavi();
    return tokovi.size;
  };
  app.locals.odgovoriVTeku = () => tokovi.size;
  const pendingSettings = new Map(); // pogovor → predlog spremembe šole/letnika, ki čaka na potrditev
  // »Vprašaj Evklida« iz Vadnice: pogovor -> naloga, da prvi odgovor sestavi koda.
  const helpTasks = new Map();
  // Isti števec porabe kot računi (server/accounts/index.js): skupne meje, skupen delež družine (poolOf) in
  // rezervacije klicev v teku (trda meja AI, server/poraba/meje-ai.js). opts.usage: testi.
  const usage = opts.usage || accounts?.aiUsage || new Usage(store.db);
  // Pozna okna varnostnega pregleda (server/instruktor/nujno.js): zadetek ponovitve v ozadju, ki čaka na naslednji odgovor učencu.
  // opts.varnostCasi: krajši roki za teste.
  const poznaOkna = vrstaPoznihOken({ veljaMs: opts.varnostCasi?.veljaMs, obPoteku: () => stejNujno(usage, "pozno_poteklo") });
  // Izbrisan profil: njegovo čakajoče okno ne sme preiti na nov profil, ki dobi isti id.
  afterDelete.push(() => poznaOkna.obdrzi((id, ustvarjen) => (store.getStudent(id)?.created_at ?? null) === ustvarjen));
  // Rezervacije klicev, ki so tekli ob prejšnjem zaustavitvi strežnika, se zapišejo kot poraba (pregled #462 S4).
  usage.recoverHolds?.();
  app.locals.usage = usage; // server/index.js: ob zaustavitvi počaka na klice v teku
  // Delitev mesečnega proračuna po profilih in dokupljeni kredit (z računi; server/poraba/proracun.js).
  // Zajamčeni delež naročnikov in poziv k dokupu (j 2026-11-01) morata veljati tudi tu, ne samo v Računu.
  if (accounts?.credits) usage.configure({ weightOf: accounts.shareWeightFor, ownerOf: accounts.ownerOf, credits: accounts.credits, freeOver: accounts.freeOver, guaranteeOf: accounts.guaranteeFor, topupPrompt: accounts.topupPrompt });
  // Kartice, ki so čakale na preverjanje ob ponovnem zagonu, ne bodo nikoli preverjene: proč z njimi
  // (sicer bi skrite blokirale isto vprašanje, UNIQUE student_id + norm).
  store.db.prepare("DELETE FROM flashcards WHERE verified = 0").run();
  // Trojno preverjanje pred shranjevanjem za ponovno uporabo (server/instruktor/verify.js). Brez API ključa
  // (preizkusni način) so odgovori vnaprej pripravljeni: preveri jih samo koda.
  const verifyLive = () => !!opts.verifyFn || !isMockMode();
  const runVerify = opts.verifyFn || ((a) => verifyAnswer({ ...a, usage }));
  // Sprotno preverjanje odgovorov (server/live-check.js). Brez API ključa kliče model samo vstavljena
  // funkcija (preizkusi): popravek gre prek streamFn, pregled prek opts.reviewCreateFn.
  const liveFixOn = () => !!opts.streamFn || !isMockMode();
  const liveReviewOn = () => !!opts.reviewCreateFn || !isMockMode();
  // Čakalna vrsta za AI (server/poraba/vrsta-ai.js): meja hkratnih odgovorov inštruktorja (EVKLID_AI_SOCASNO, EVKLID_AI_VRSTA_MS).
  const vrstaAi = opts.vrstaAi || createVrsta();
  const answerModelOf = (mode, deep) => (mode === "mid" ? MODEL_MID : deep ? MODEL_DEEP : MODEL);
  // Preverjanje odgovorov in kartic iz pogovora (server/instruktor/verify.js, dva modela) plača APLIKACIJA iz skupnega dnevnega
  // zneska VERIFY_DAILY_USD, ne meja učenca (j 2026-11-06): koristi vsem, tudi brezplačni dobijo kartice.
  // Rezervacija (dva klica, najvišji strošek) gre pod dnevni znesek skupaj s preverjanji v teku; null, če ni prostora.
  // Najcenejši klic (hardBlock, paket pred testom, šola): dejanska rezerva »lite« s sistemskim promptom in orodji za
  // kratko vprašanje v novem pogovoru (pregled #462: prej 30.000 žetonov brez prompta, kar je bilo premalo).
  let minLite = null;
  usage.configure({
    minCall: () =>
      (minLite ??= replyReserveUsd({
        mode: "lite",
        system: buildSystemPrompt({ settings: { level: "OS", grade: 8 }, weaknesses: [], results: "", schedule: "", studentName: "Ana", learningPath: "", lite: true }),
        messages: [{ role: "user", content: [{ type: "text", text: "Kako rešim to nalogo?" }] }],
        tools: SETTINGS_TOOLS,
        extraTokens: 2000,
      })),
  });
  const verifyHold = (txt) => usage.appHold("verify", VERIFY_DAILY_USD(), [...new Set(VERIFY_MODELS())].reduce((t, m) => t + checkReserveUsd(m, txt), 0));
  const settleLater = (promise, done) =>
    Promise.resolve(promise)
      .then((v) => done(!!v?.ok, v?.reason || "", v), (e) => done(false, e?.message || "napaka", null))
      .catch((e) => console.warn(`[evklid] preverjanje: ${e?.message || e}`));
  const progress = new Progress(store);
  const knowledge = new Knowledge(store.db); // zbirke znanja in učni pass (server/igre/zbirke.js)
  // Urnik učenca (server/orodja/schedule.js): ure, testi; gre v prompt in v Pripravo na test.
  const schedules = new Schedules(store.db);
  const scheduleText = (s) => schedulePrompt(scheduleView(schedules.get(s.id), s.settings));
  // Ali prompt učenca nosi osebne podatke, ki jih ključ predpomnilnika ne pozna (pregled #484 B). Šibke točke pri temi
  // učne poti so v ključu (cacheKey), v prostem pogovoru ne. Jezik z nelatinično pisavo: model ime prečrka (»Зала«),
  // genericAnswer ga ne najde, zato tak odgovor ni skupen.
  const hasPersonalPrompt = (s, pathTopic, weak, results) => {
    const st = s.settings || {};
    const d = schedules.get(s.id);
    return (
      !!(d && (d.lessons?.length || d.events?.length)) ||
      !!(st.interests || []).length ||
      !!String(st.interest_custom || "").trim() ||
      (!!st.goal && st.goal !== DEFAULT_GOAL) ||
      !!st.goal_date ||
      (!pathTopic && weak.length > 0) ||
      !!results.personal ||
      nonLatinScript(st.language) ||
      // Ime v nelatinični pisavi (»Иван«): model ga v latinici prečrka (»Ivan«), genericAnswer ga ne najde (pregled #484 B P2-4).
      /\p{L}/u.test(String(s.name || "").replace(/\p{Script=Latin}/gu, ""))
    );
  };

  const intParam = (v) => (/^\d+$/.test(v) ? Number(v) : NaN);
  const loadStudent = (req, res) => {
    const s = store.getStudent(intParam(req.params.id));
    if (!s) res.status(404).json({ error: "Učenec ne obstaja." });
    return s;
  };
  const loadConversation = (req, res) => {
    const c = store.getConversation(intParam(req.params.id));
    if (!c) res.status(404).json({ error: "Pogovor ne obstaja." });
    return c;
  };

  const feedbackStore = mountFeedback(app, store, { usage, file: opts.feedbackFile ?? null, createFn: opts.feedbackCreateFn });
  afterDelete.push(() => feedbackStore.writeFile());
  mountReports(app, store, {
    loadConversation,
    loadStudent,
    // Skrbnik: račun skrbnika (z računi) ali računalnik, kjer teče strežnik.
    isAdmin: (req) => !!req.parent?.is_admin || isLocalRequest(req),
    // Člani pilota smejo prijaviti napako v aplikaciji iz klepeta (zastavica v glavi, server/pilot/pilot-naloge.js).
    isPilot: (id) => !!pilotMember(store.db, id),
    topicName: (id) => lessonView(id)?.name || null,
    localOnly: (req, res, next) => (isLocalRequest(req) ? next() : res.status(403).json({ error: "Samo na računalniku, kjer teče Evklid." })),
  });

  // Izid samodejne meritve natančnosti po objavi (server/pilot/meritev-po-objavi.js), samo za skrbnika.
  mountMeritevPoObjavi(app, { isAdmin: (req) => !!req.parent?.is_admin || isLocalRequest(req) });
  // Oznake stiske in »Označi kot pregledano« (pregledano_ob), samo za skrbnika (server/instruktor/stiska-obvestilo.js).
  mountStiske(app, store, { isAdmin: (req) => !!req.parent?.is_admin || isLocalRequest(req) });

  // Obvestilo »Testna verzija«: kaj še ne dela. EVKLID_TESTNA_VERZIJA=off ga skrije (ob javni objavi).
  const testNotice = () => {
    if (/^(off|0|false|ne)$/i.test(process.env.EVKLID_TESTNA_VERZIJA || "")) return [];
    const items = [usage.creditOutRecently() ? "tutorOff" : "tutor"];
    if (!/_live_/.test(process.env.STRIPE_SECRET_KEY || "")) items.push("pay");
    if (!process.env.RESEND_API_KEY) items.push("email");
    items.push("apps");
    return items;
  };
  app.get("/api/config", (req, res) => {
    res.json({
      mock: isMockMode(),
      model: MODEL,
      model_deep: MODEL_DEEP,
      enums: ENUMS,
      defaults: DEFAULT_SETTINGS,
      daily_questions: LIMITS.dailyQuestions() || null,
      feedback: { prompt: feedbackPromptOn(), ai: feedbackAiOn(), admin: isLocalRequest(req) },
      // Skrbnik vidi »Prijavi napako« v klepetu in seznam prijav (server/pilot/reports.js).
      admin: !!req.parent?.is_admin || isLocalRequest(req),
      chat_off: chatOff(),
      test_notice: testNotice(),
      // Splošni pogoji: različica in ali so objavljeni (EVKLID_POGOJI_OBJAVLJENI; server/accounts/potrdilo.js).
      terms: { version: TERMS_VERSION, published: termsPublished() },
    });
  });

  // --- učenci in nastavitve ---
  app.get("/api/students", (_req, res) => res.json(store.listStudents()));
  app.post("/api/students", (req, res) => {
    const name = cleanText(req.body?.name, 40);
    if (!name) return res.status(400).json({ error: "Vpiši ime." });
    if (neprimernoIme(name)) return res.status(400).json({ error: NEPRIMERNO_IME, code: "ime_neprimerno" }); // #754
    const dup = store.recentDuplicate(name, req.body?.settings);
    if (dup) return res.status(200).json(dup);
    const s = store.createStudent(name, req.body?.settings);
    setSource(store.db, s.id, req.body?.vir);
    res.status(201).json(store.getStudent(s.id));
  });
  app.get("/api/students/:id", (req, res) => {
    const s = loadStudent(req, res);
    if (s) res.json(s);
  });
  app.put("/api/students/:id", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const name = req.body?.name !== undefined ? cleanText(req.body.name, 40) || s.name : undefined;
    if (name !== undefined && name !== s.name && neprimernoIme(name)) return res.status(400).json({ error: NEPRIMERNO_IME, code: "ime_neprimerno" }); // #754
    if (req.body?.settings) accounts?.pilotBeforeLevelChange(s.id);
    res.json(
      store.updateStudent(s.id, {
        name,
        settings: req.body?.settings,
        manual_weaknesses: req.body?.manual_weaknesses,
      }),
    );
  });
  // Prehod v višji razred/letnik: predlog na začetku šolskega leta in ali ima učenec poln paket.
  app.get("/api/students/:id/level-up", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    res.json({ suggestion: levelUpSuggestion(s), next: nextLevel(s.settings), premium: !accounts || accounts.premiumFor(s.id), offers: accounts ? accounts.offersFor(s.id) : null });
  });
  app.delete("/api/students/:id", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const z = posnetekIzbrisa(store.db, { studentIds: [s.id] }); // seznam izbrisov: obnova iz kopije profila ne vrne
    const ok = store.deleteStudent(s.id);
    if (ok) zapisiIzbris(store.db, z);
    res.json({ ok });
  });

  // --- napredek (analitika iz META) ---
  app.get("/api/students/:id/progress", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    // Vsi viri (klepet, Vadnica, igre, učbenik, pole, kartice, kviz) skupaj, po temi učne poti.
    const stats = skillStats(store, s);
    const topics = stats.map(({ subject, topic, topic_id, turns, errors, last_seen, sources, weak }) => ({ subject, topic, topic_id, turns, errors, last_seen, sources, weak, rate: turns ? errors / turns : 0 }));
    res.json({
      topics,
      weak: detectWeakTopics(stats),
      manual_weaknesses: s.manual_weaknesses,
      flags: store.flagEvents(s.id),
      activity: store.activityByDay(s.id),
      xpDays: store.xpByDay(s.id),
    });
  });

  // Ogled sestavljenega prompta, samo za razvoj.
  app.get("/api/students/:id/prompt", (req, res) => {
    if (process.env.EVKLID_DEBUG !== "1") return res.status(404).end();
    const s = loadStudent(req, res);
    if (!s) return;
    res.type("text/plain").send(
      buildSystemPrompt({ settings: s.settings, weaknesses: weaknessesForPrompt(store, s), studentName: s.name, results: studentResults(store, s.id).text, schedule: scheduleText(s), adult: isAdult(s.id) }),
    );
  });

  // --- pogovori ---
  app.get("/api/students/:id/conversations", (req, res) => {
    const s = loadStudent(req, res);
    if (s) res.json(store.listConversations(s.id));
  });
  app.post("/api/students/:id/conversations", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const topic = req.body?.topic_id ? getTopic(req.body.topic_id) : null;
    if (req.body?.topic_id && !topic) return res.status(400).json({ error: "Tema ne obstaja." });
    res.status(201).json(store.createConversation(s.id, topic ? { pathTopic: topic.id, title: `Tema: ${topic.name}` } : {}));
  });
  // »Pokaži celoten postopek«: po treh zaporednih odgovorih v načinu A (vodenje) učenec dobi gumb za celotno
  // rešitev te naloge (enkratna prošnja, prompt: »Spremembe iz pogovora«). Odgovor v načinu B števec ponastavi.
  const FULL_AFTER = 3;
  const fullOffer = (convId) => {
    const modes = store.db
      .prepare("SELECT mode FROM events WHERE conversation_id = ? AND message_id IS NOT NULL ORDER BY id DESC LIMIT ?")
      .all(convId, FULL_AFTER)
      .map((r) => r.mode);
    return modes.length === FULL_AFTER && modes.every((m) => m === "A");
  };

  // Gumbi za orodja aplikacije pod odgovorom; zaklep interaktivnih delov kot v učbeniku.
  // prefer: poskus, iz katerega je klepet odprt (povezave C1, server/instruktor/odpri.js findSim).
  const openOf = async (raw, student, prefer = "") => {
    if (!/<<\s*(?:ODPRI|GRAF|SKICA)\b/.test(raw || "")) return undefined;
    const canOpen = accounts ? (topicId) => accounts.lessonInteractive(student.id, topicId) : null;
    const list = await resolveOpen(raw, student.settings, { canOpen, prefer });
    return list.length ? list : undefined;
  };
  // Lekcija iz učbenika za prvo vprašanje (lessonForQuestion) kot viden gumb pod odgovorom (P1-9, del B; j 25. 11. 2026),
  // ne le skrita opomba. Odgovor nosi skrit zapis (lessonRecord, kot actionNote), zato gumb ostane ob ponovnem odprtju;
  // zapis doda le aplikacija (blok za odgovorom modela), ne pri zavrnitvi, popravku ali opozorilu (flag ni none).
  const lessonRecord = (l) =>
    `<orodje>App record, not shown to the student: under this reply the app showed a link to the textbook lesson »${l.name}« (${l.id}). Never mention or repeat this record.</orodje>`;
  const LESSON_RECORD_RE = /^<orodje>App record, not shown to the student: under this reply the app showed a link to the textbook lesson »[^»«]*« \(([\w./-]+)\)/;
  const lessonOpenOf = (content) => {
    for (const b of Array.isArray(content) ? content.slice(1) : []) {
      const id = b?.type === "text" && LESSON_RECORD_RE.exec(b.text || "")?.[1];
      const name = id && getTopic(id)?.name;
      if (name) return { kind: "lesson", id, title: name };
    }
    return null;
  };
  // Gumb lekcije za seznamom orodij iz blokov modela, brez podvajanja (isti id kot findLesson v server/instruktor/odpri.js).
  const withLesson = (list, item) => (!item || list?.some((o) => o.kind === "lesson" && o.id === item.id) ? list : [...(list || []), item]);
  // Gumbi z izbirami nosijo oznako imena (server/varnost/ime-oznaka.js), učenec vidi pravo ime.
  const choicesOf = (raw, name = "") => {
    const c = parseChoices(raw).map((x) => withName(x, name));
    return c.length ? c : undefined;
  };
  // Meja za maskiranje imena (server/varnost/ime-oznaka.js maskHistory): zadnje sporočilo in čas ob prvem zagonu s to
  // spremembo. Odgovori z id ≤ meja so nastali, ko je model ime še poznal; novejših ne maskiramo (»Vid je čutilo«).
  const nameCutoff = () => {
    const k = "ime_oznaka_meja";
    let v = store.db.prepare("SELECT value FROM kv WHERE key = ?").get(k)?.value;
    if (!v) {
      const id = store.db.prepare("SELECT COALESCE(MAX(id), 0) AS id FROM messages").get().id;
      const at = store.db.prepare("SELECT datetime('now') AS t").get().t;
      v = JSON.stringify({ id, at });
      store.db.prepare("INSERT OR IGNORE INTO kv (key, value) VALUES (?, ?)").run(k, v);
      v = store.db.prepare("SELECT value FROM kv WHERE key = ?").get(k).value;
    }
    return JSON.parse(v);
  };
  nameCutoff();
  // Izbire zadnjega odgovora inštruktorja (z oznako imena), za tapnjen gumb (choiceAsToken).
  const lastChoices = (convId) => {
    const row = store.db.prepare("SELECT * FROM messages WHERE conversation_id = ? AND role = 'assistant' ORDER BY id DESC LIMIT 1").get(convId);
    if (!row) return [];
    const m = openMessage(row);
    return Array.isArray(m.api_content) ? parseChoices(m.api_content.filter((b) => b.type === "text").map((b) => b.text).join("\n")) : [];
  };
  // Surovo besedilo shranjenega odgovora (z bloki), za gumbe z izbirami ob ponovnem odprtju pogovora.
  const rawOf = (m) => (Array.isArray(m.api_content) ? m.api_content.filter((b) => b.type === "text").map((b) => b.text).join("\n") : "");

  app.get("/api/conversations/:id", async (req, res) => {
    const c = loadConversation(req, res);
    if (!c) return;
    const last = store.lastEvent(c.id);
    const reported = new Set(store.db.prepare("SELECT message_id FROM message_reports WHERE conversation_id = ?").all(c.id).map((r) => r.message_id));
    const msgs = store.listMessages(c.id);
    const lastMsg = msgs.at(-1);
    // done ni v tabeli events: prebere se iz META zadnjega odgovora (kot v done ob pošiljanju).
    const lastText = (m) => (Array.isArray(m.api_content) ? m.api_content.filter((b) => b.type === "text").map((b) => b.text).join("\n") : "");
    // Kot ob pošiljanju: brez orodij pri opozorilih (flag ni none).
    const flagOk = (raw) => (parseMeta(raw)?.flag || "none") === "none";
    // Oznaka v events se po 90 dneh izbriše (server/varnost/zasebnost.js clearOldFlags): META odgovora še velja.
    const lastOk = last?.flag === "none" && !!lastMsg && flagOk(lastText(lastMsg));
    const offerOn = lastMsg?.role === "assistant" && last?.message_id === lastMsg.id && lastOk && !parseMeta(lastText(lastMsg))?.done && fullOffer(c.id);
    const owner = store.getStudent(c.student_id);
    const opens = new Map();
    if (owner) for (const m of msgs) if (m.role === "assistant" && flagOk(rawOf(m))) opens.set(m.id, withLesson(await openOf(rawOf(m), owner).catch(() => undefined), lessonOpenOf(m.api_content)));
    res.json({
      ...c,
      state: last ? { subject: last.subject, mode: last.mode } : null,
      topic: c.path_topic ? { id: c.path_topic, name: getTopic(c.path_topic)?.name } : null,
      messages: msgs.map((m) => ({
        full_offer: (offerOn && m === lastMsg) || undefined,
        choices: m === lastMsg && m.role === "assistant" && (!last || last.message_id !== m.id || lastOk) ? choicesOf(rawOf(m), owner?.name) : undefined,
        open: opens.get(m.id),
        id: m.id,
        code: m.role === "assistant" ? messageCode(m.id) : undefined,
        ai_generated: m.role === "assistant" || undefined,
        reported: reported.has(m.id) || undefined,
        role: m.role,
        text: m.display_text,
        has_image: !!m.has_image,
        created_at: m.created_at,
      })),
    });
  });
  app.delete("/api/conversations/:id", (req, res) => {
    const c = loadConversation(req, res);
    if (!c) return;
    // Prijava napake ostane kot zapis dogodka (odgovor inštruktorja), učenčevo vprašanje in opomba pa se izbrišeta.
    store.db.prepare("UPDATE message_reports SET question = NULL, note = NULL WHERE conversation_id = ?").run(c.id);
    store.db.prepare("UPDATE bug_reports SET context = NULL WHERE conversation_id = ?").run(c.id);
    res.json({ ok: store.deleteConversation(c.id) });
  });

  // --- klepet (Server-Sent Events) ---
  app.post("/api/conversations/:id/messages", async (req, res) => {
    const conv = loadConversation(req, res);
    if (!conv) return;
    const prispelo = Date.now(); // časi odgovora (server/instruktor/casi-odgovora.js): čas pred klicem modela
    const student = store.getStudent(conv.student_id);
    // Dnevna meja vprašanj (točka A1) se preverja tu, v obdelavi sporočila, ne po obliki poti v vmesniku. Od tod do
    // rezervacije za klic AI in store.logQuestion spodaj ni nobenega await (razen na poteh, ki vrnejo odgovor), zato
    // je ne obide nobena oblika poti in ne dve sočasni sporočili v različnih pogovorih.
    // Zavrnitev računov (dnevna meja vprašanj, mesečna meja brezplačnega paketa; server/accounts/index.js) pride sem z
    // že pripravljenim telesom (req.zavrnitevRacunov), da strežnik pred zavrnitvijo prebere sporočilo (varnostni pregled).
    const dnevna = req.zavrnitevRacunov || accounts?.dailyBlock?.(student.id);

    // Tapnjen gumb z izbiro nosi ime za prikaz; model dobi izbiro z oznako (server/varnost/ime-oznaka.js). text gre k modelu,
    // učenec vidi withName(text).
    // Brez ponarejenih skritih opomb (server/instruktor/skrite-opombe.js, IN-12).
    const typed = typeof req.body?.text === "string" ? neutralizeHiddenTags(req.body.text.slice(0, 2 * MAX_TEXT)).trim().slice(0, MAX_TEXT) : "";
    const text = typed && student.name ? choiceAsToken(typed, lastChoices(conv.id), student.name) : typed;
    const image = req.body?.image;
    // Pozno okno (server/instruktor/nujno.js): zadetek ponovljenega varnostnega pregleda prejšnjega sporočila tega učenca, ki ga v
    // svojem odgovoru ni bilo več mogoče pokazati. Odgovor si ga rezervira (zaostalo); okno tega sporočila ima prednost
    // (največ eno okno na odgovor). Če ga odgovor ne odda do konca (prekinjena povezava, mesto zasedeno z drugo vrsto),
    // gre nazaj v vrsto. oknoVrsta: vrsta okna, ki ga ta odgovor nosi. brezZaostalega: odjemalec okna strežnika v tem
    // odgovoru ne bi pokazal (mobilna aplikacija z lastnim blažjim oknom), zato pozno okno počaka.
    let oknoVrsta = null;
    let zaostalo = null;
    const brezZaostalega = odjemalecZeKazeOkno(req, text);
    // zaprto: povezava je prekinjena; pozno okno, ki ga odgovor še ni rezerviral, ostane v vrsti (pregled #858).
    let zaprto = false;
    res.once("close", () => {
      zaprto = true;
      if (!zaostalo) return;
      if (res.writableFinished && oknoVrsta === zaostalo.vrsta) stejNujno(usage, "pozno_naslednji");
      else poznaOkna.vrni(student, zaostalo);
    });
    // Zavrnitev (JSON): okno tega sporočila, sicer čakajoče pozno okno; blažje okno »pogovor« se umakne poznemu.
    const zZaostalim = (n) => {
      if (!brezZaostalega && !zaprto) zaostalo ||= poznaOkna.vzemi(student);
      const okno = n && n.vrsta !== "pogovor" ? n : poznoOkno(zaostalo, student.settings) || n;
      oknoVrsta = okno?.vrsta ?? null;
      return okno;
    };
    // Varnost pred mejo porabe (server/instruktor/nujno.js, j 6. 11.): pred vsako zavrnitvijo lokalni zaznavalnik, nato kratek
    // varnostni pregled z AI na strošek aplikacije; odjemalec pokaže potrjen varnostni odgovor (nujno).
    // Okno ob zavrnitvi (meja, izklopljen klepet) je tudi varnostno okno: oznaka in obvestilo kot v odgovoru (IN-14).
    const oznaciZavrnitev = (n) => {
      if (n?.vrsta) {
        try {
          stiskaObvestila?.nova(store.addEvent({ student_id: student.id, conversation_id: conv.id, message_id: null, subject: null, topic: null, error: 0, mode: null, flag: "distress" }), n.vrsta, student.id);
        } catch (err) {
          console.warn(`[evklid] oznaka stiske ni zapisana (${err?.message || err})`);
        }
      }
      return n;
    };
    const nujnoPred = async () => oznaciZavrnitev(zZaostalim(await nujnoPredZavrnitvijo({ text, student, usage, createFn: opts.varnostFn, pozna: poznaOkna, casi: opts.varnostCasi })));
    if (dnevna) {
      const nujno = await nujnoPred();
      return res.status(429).json({ ...dnevna, nujno: nujno || undefined });
    }
    if (image && (!IMAGE_TYPES.includes(image.media_type) || typeof image.data !== "string" || image.data.length > MAX_IMAGE_B64)) {
      return res.status(400).json({ error: "Slika mora biti JPG, PNG, WEBP ali GIF in manjša od 5 MB." });
    }
    if (!text && !image) return res.status(400).json({ error: "Sporočilo je prazno." });
    // Glasovni vnos (mikrofon v klepetu): za mlajše od 15 let le, če ga je starš dovolil (j 10. 11., isto stikalo kot pri
    // ustnem spraševanju, server/orodja/ustno-api.js). Odjemalec pošlje nacin: "glas", ko je besedilo narekoval; tipkanje dela vedno.
    if (req.body?.nacin === "glas" && ustno && !ustno.voice(student.id).dovoljen) return res.status(403).json({ error: "Govor v besedilo mora najprej dovoliti starš (zavihek Račun). Do takrat vprašanje napiši.", code: "u.glasStarsKlepet", glas: false });
    // Stikalo za nujne primere (docs/krizni-nacrt.md): klepet izklopljen, Vadnica in lekcije delujejo.
    if (chatOff()) {
      const nujno = await nujnoPred();
      return res.status(503).json({ error: "Klepet z inštruktorjem je začasno izklopljen. Vaje, lekcije in igre delujejo.", chat_off: true, nujno: nujno || undefined });
    }
    if (busy.has(conv.id)) return res.status(409).json({ error: "Počakaj, da Evklid odgovori." });
    const blocked = usage.blockInfo(student.id);
    if (blocked) {
      const nujno = await nujnoPred();
      return res.status(429).json({ ...blocked, limit: true, nujno: nujno || undefined });
    }
    busy.add(conv.id);
    // Napaka pred pretakanjem (npr. SQLITE_BUSY pri zapisu sporočila): Express 5 jo preda obdelovalcu napak (500).
    // Ob zaprtju takega odgovora sprostimo pogovor (busy) in rezervacijo, sicer bi ostala zasedena do ponovnega
    // zagona; neodgovorjeno vprašanje ne šteje (pregled #462). Po začetku pretakanja to naredi spodnji finally.
    let hold = null;
    let userMsgId = null;
    let started = false;
    let counted = false;
    res.once("close", () => {
      if (started) return;
      busy.delete(conv.id);
      hold?.release();
      try {
        if (userMsgId != null) store.db.prepare("DELETE FROM messages WHERE id = ?").run(userMsgId);
        if (counted) store.logQuestion(student.id, -1);
      } catch (e) {
        console.warn(`[evklid] čiščenje po napaki: ${e?.message || e}`);
      }
    });
    // Zajamčena poraba naročnika (j 2026-11-01): stanje pred odgovorom, da ob prehodu 80 % ali 100 % pošljemo obvestilo.
    const allowBefore = accounts ? usage.allowance(student.id) : null;
    // Lahki način: vedno (lite), nikoli (normal) ali po povezavi naprave, ki jo sporoči odjemalec (auto).
    const lite = student.settings.data_mode === "lite" || (student.settings.data_mode !== "normal" && req.body?.lite === true);
    // »Razloži podrobneje« je vedno na voljo, čim ceneje: prva ponovna razlaga je Haiku z več
    // razmisleka (z novim pristopom), močnejši model šele, ko učenec zaporedoma prosi še enkrat (z dnevno in
    // mesečno omejitvijo). Števec zaporednih prošenj je conversations.deep; običajno sporočilo ga ponastavi.
    // Tekmovanja: privzeto Haiku z več razmisleka.
    const again = req.body?.deep === true;
    const againStreak = again ? (conv.deep || 0) + 1 : 0;
    if (againStreak !== (conv.deep || 0)) store.db.prepare("UPDATE conversations SET deep = ? WHERE id = ?").run(againStreak, conv.id);
    // Aktivacijska koda: druga zaporedna prošnja gre k Sonnetu, šele tretja (in vsaka naslednja) k Opusu
    // (j 2026-10-30). Tekmovanja in fotografija urnika pri kodi ostanejo pri Sonnetu.
    // Nad skrito omejitvijo Opusa (usage.promoOpusSpent) tudi tretja prošnja tiho dobi Sonnet, brez opombe.
    // Pravice (server/placila/pravice.js): Osebno do Opusa šele ob 3. prošnji, šolska licenca največ Sonnet,
    // aktivacijska koda še s skrito mejo Opusa. Brez računov (lokalno) ostane Opus ob 2. prošnji.
    const ladder = accounts?.ladderFor?.(student.id) || null;
    // Tekmovanja (againStreak 0) pri Osebno ostanejo kot doslej; pri kodi in šoli največ Sonnet.
    const capped =
      !!ladder &&
      (!ladder.opus || (ladder.promo ? againStreak < 3 || usage.promoOpusSpent(student.id, MODEL_DEEP) : againStreak > 0 && againStreak < 3));
    const chosen = usage.chooseMode(student.id, {
      wantDeep: againStreak >= 2,
      wantThink: againStreak === 1,
      competition: student.settings.track === "COMPETITION",
      secondary: jeSs(student.settings),
      university: jeFaks(student.settings),
      lite,
      free: !!accounts && !accounts.aiPremiumFor(student.id),
      deepModel: capped ? MODEL_MID : MODEL_DEEP,
      capped,
    });
    // Mesečni proračun API (server/poraba/proracun.js): pod načrtom porabe močnejši model, nad njim hitri.
    // Brezplačni paket brez nadgradnje (nikoli Opus, ima svoje meje); koda in šolska licenca največ Sonnet.
    // Šola s porabljeno mesečno mejo AI (schoolAiOut) tu šteje kot brezplačni paket (aiPremiumFor).
    const premium = !accounts || accounts.aiPremiumFor(student.id);
    const maxTier = !premium ? null : ladder && (!ladder.opus || ladder.promo) ? "mid" : "deep";
    // Z opombo (dnevna meja Opusa, mehka meja, brezplačni paket) ostane izbrani hitri model: opomba mora držati.
    const routed = chosen.note ? { mode: chosen.mode, boosted: false, saved: false } : usage.route(student.id, chosen.mode, { lite, maxTier });
    let mode = routed.mode;
    const note = chosen.note || (routed.saved ? NOTES.appBudget : null);
    // »mid« (Sonnet: šolska licenca, Osebno pred 3. prošnjo, aktivacijska koda) se obnaša kot podrobna razlaga, le z drugim modelom.
    let deep = mode === "deep" || mode === "mid";

    const weak = weaknessesForPrompt(store, student);
    const results = studentResults(store, student.id, conv.path_topic);
    // Pogovor o tekmovalni temi: inštruktor namiguje v slogu tekmovanj (model ostane isti).
    const tekTopic = conv.path_topic && isCompetitionPath(getTopic(conv.path_topic)?.path);
    const system = buildSystemPrompt({
      settings: tekTopic ? { ...student.settings, track: "COMPETITION" } : student.settings,
      weaknesses: weak,
      results: results.text,
      schedule: scheduleText(student),
      studentName: student.name,
      adult: isAdult(student.id),
      learningPath: conv.path_topic
        ? [learningPathPrompt(conv.path_topic), examPrompt(getTopic(conv.path_topic)?.path), lessonSummaryForPrompt(conv.path_topic, contentLanguage(student.settings.language))].filter(Boolean).join("\n")
        : "",
      lite,
    });

    const userContent = [];
    if (image) userContent.push({ type: "image", source: { type: "base64", media_type: image.media_type, data: image.data } });
    // Naloga iz pretekle pole: navodilo za inštruktorja kot skrit blok (server/instruktor/paper-context.js), učenec vidi le text.
    const solvingMode = student.settings.solving_mode === "B" ? "B" : "A";
    // Izrecna prošnja za rešitev v načinu A (»Reši to nalogo«, »pokaži postopek«): opombi pole in lekcije je ne zadržita,
    // skrita opomba pove, da gre za izrecno zahtevo za celotno rešitev (server/instruktor/nacin.js, j 19. 11.).
    const solveAsk = solvingMode === "A" && asksForSolution(text);
    const paperNote = paperContext(req.body?.paper, { loadOurs: loadOurPaper, mode: solveAsk ? "B1" : solvingMode });
    if (paperNote) userContent.push({ type: "text", text: paperNote });
    // »Vprašaj inštruktorja« iz poskusa ali 3D modela: posnetek stanja kot skrit blok (server/instruktor/ucni-kontekst.js).
    // Ob opombi pole ga ni (pola ima prednost); zaklenjen poskus ali lekcija ne dasta opombe.
    let kontekstNote = "";
    if (!paperNote && req.body?.kontekst) {
      try {
        kontekstNote = await ucniKontekst(req.body.kontekst, { canOpen: accounts ? (id) => accounts.lessonInteractive(student.id, id) : null, myPath: pathKeyFor(student.settings) || "" });
      } catch (err) {
        console.warn(`[evklid] učni kontekst ni uspel: ${err?.message || err}`);
      }
    }
    if (kontekstNote) userContent.push({ type: "text", text: kontekstNote });
    // D3: praznost z EXISTS; zgodovino pogovora naložimo (in odšifriramo) samo enkrat, spodaj (prior).
    const isFirst = !store.hasMessages(conv.id);
    // Prvo vprašanje prostega pogovora: povzetek ujemajoče se lekcije iz učbenika kot skrita opomba
    // (server/instruktor/lekcija-za-vprasanje.js). Shranjen s sporočilom, zato se začetek zgodovine ne spreminja.
    let lesson = null;
    try {
      if (isFirst && !conv.path_topic && !paperNote && !kontekstNote && text) lesson = lessonForQuestion(text, student.settings);
    } catch (err) {
      console.warn(`[evklid] iskanje lekcije ni uspelo: ${err?.message || err}`);
    }
    if (lesson) userContent.push({ type: "text", text: lessonNote(lesson, solveAsk ? "B1" : solvingMode) });
    // Naloga iz Vadnice: rezultat generatorja in rešen zgled kot skrita opomba, shranjena s prvim sporočilom (server/instruktor/vaja-opomba.js).
    const vajaNote = isFirst && !image && helpTasks.has(conv.id) ? vajaOpomba(helpTasks.get(conv.id).task) : null;
    if (vajaNote) userContent.push({ type: "text", text: vajaNote });
    // Zamenjava načina A/B med pogovorom (j 14. 11.): skrita opomba, sicer zgodovina vleče nazaj v stari način.
    // Prej: način, s katerim je inštruktor nazadnje odgovoril (stolpec; pri starih pogovorih iz META zadnjega odgovora).
    const modeBefore = isFirst ? null : conv.solving_mode || store.lastEvent(conv.id)?.mode || null;
    const modeNote = modeSwitchNote(modeBefore, solvingMode);
    if (modeNote) userContent.push({ type: "text", text: modeNote });
    // Lestvica pomoči in zaporedno »ne razumem« (server/instruktor/stopnja-namiga.js, F4): koda prešteje zatike in nerazumevanja
    // pri trenutni nalogi in v skriti opombi pove stopničko in da je potreben nov pristop. Izklop: EVKLID_OPOMBE_POMOCI=0.
    // Fotografija je nova naloga (lestvica se začne znova); zgodovina se prebere enkrat (spodaj zgodovina, D3).
    // Gumb »Razloži podrobneje« (again) ostane brez opombe: tam odgovori močnejši model po lestvici zgoraj, rezerva in
    // izbira modela pa ostaneta enaki kot pred vklopom (opomba bi rezervo dvignila čez mejo, npr. 0,5 $, in Opus
    // tiho zamenjala s cenejšim; meritev #1337 tega dela ni zajela).
    let shranjena = null;
    const preberiShranjeno = () => (shranjena ??= store.listMessages(conv.id));
    let pomocNote = "";
    if (opombePomociOn() && !again && !isFirst && !image && text) {
      try {
        const nizjiRazredi = jeOs(student.settings) && /^[1-5]\.\s*razred/.test(String(student.settings.curriculum_level || ""));
        pomocNote = opombaPomoci(preberiShranjeno().slice(-40).map((m) => ({ role: m.role, content: m.api_content })), { besedilo: text, nacin: solvingMode, resi: solveAsk, nizjiRazredi });
      } catch (err) {
        console.warn(`[evklid] opomba pomoči ni uspela: ${err?.name || "Error"}`);
      }
    }
    if (pomocNote) userContent.push({ type: "text", text: pomocNote });
    // Tudi ob zamenjavi v A v istem sporočilu: opomba o prošnji gre zadnja in velja za to nalogo (pregled #879).
    if (solveAsk) userContent.push({ type: "text", text: solveRequestNote() });
    userContent.push({ type: "text", text: text || "(Pošiljam fotografijo naloge.)" });
    // Trda meja AI (j 2026-11-06, server/poraba/meje-ai.js): najvišji strošek odgovora (rezerva) mora iti pod mejo profila
    // skupaj s klici v teku; sicer cenejši način, brez prostora niti zanj pa 429 (strošek nikoli čez 25 % plačila).
    // Odgovori inštruktorja iz časa, ko je model ime še poznal: ime → oznaka (server/varnost/ime-oznaka.js).
    const meja = nameCutoff();
    const zgodovina = maskHistory(preberiShranjeno().map((m) => ({ id: m.id, role: m.role, content: m.api_content })), student.name, meja.id);
    // Učenčev korak v načinu brez razmisleka (brezplačni paket SŠ in faks): sodbo naj izreče hitri model z več
    // razmisleka, kot v plačljivem paketu (LIMITS.stepThink, j 19. 11.). Meja porabe velja kot vedno: če rezerva za
    // razmislek ne gre pod mejo, spodaj odgovori cenejši način (FALLBACK_MODES).
    if (mode === "chat" && LIMITS.stepThink() && !image && !isFirst && (jeSs(student.settings) || jeFaks(student.settings))) {
      const zadnji = zgodovina.filter((m) => m.role === "assistant").at(-1);
      const zadnjiText = zadnji ? stripMeta((Array.isArray(zadnji.content) ? zadnji.content : [{ text: zadnji.content }]).map((b) => b.text || "").join("\n")) : "";
      if (isClaim(text, zadnjiText)) mode = "think";
    }
    const prior = staleImages(zgodovina);
    const reserveFor = (m, fallback = true) =>
      replyReserveUsd({
        fallback,
        mode: m,
        system,
        messages: fitLongPrompt({ mode: m, system, tools: SETTINGS_TOOLS, messages: [...((m === "deep" || m === "mid") && !routed.boosted ? recentHistory(prior) : windowHistory(prior)), { role: "user", content: userContent }] }),
        tools: SETTINGS_TOOLS,
        extraTokens: 2000, // skrite opombe (preverjen rezultat, sodba) in povzetek starejšega dela pogovora
      });
    hold = usage.hold(student.id);
    let mainReserve = reserveFor(mode);
    // Strežniški nadomestni model (S6) potrebuje rezervo dveh klicev; brez prostora zanjo gre isti model brez
    // nadomestnega (zavrnitev ostane zavrnitev), šele nato cenejši način.
    let noFallback = false;
    if (!hold.take(mainReserve) && reserveFor(mode, false) < mainReserve && hold.take(reserveFor(mode, false))) {
      mainReserve = reserveFor(mode, false);
      noFallback = true;
    } else if (!hold.held) {
      const alt = (FALLBACK_MODES[mode] || []).find((m) => hold.take((mainReserve = reserveFor(m))));
      if (!alt) {
        busy.delete(conv.id);
        if (againStreak !== (conv.deep || 0)) store.db.prepare("UPDATE conversations SET deep = ? WHERE id = ?").run(conv.deep || 0, conv.id);
        // Koda meje, ki je vezala (z namigom); če bi šel najcenejši odgovor v novem pogovoru, je kriv dolg pogovor.
        const fresh = replyReserveUsd({ mode: "lite", system, messages: [{ role: "user", content: userContent }], tools: SETTINGS_TOOLS, extraTokens: 2000 });
        // Tudi ta zavrnitev (trda meja AI) nosi varnostni odgovor, če je sporočilo nujno.
        const nujno = await nujnoPred();
        return res.status(429).json({ ...usage.guardBlock(student.id, fresh), nujno: nujno || undefined });
      }
      mode = alt;
      deep = mode === "deep" || mode === "mid";
    }
    // Dodaten krog orodij (nastavitve iz klepeta) je nov klic: rezerva še enkrat, z izhodom prejšnjega kroga na vhodu.
    const roundReserve = () => mainReserve + callMaxUsd(modeParams(mode).model, modeParams(mode).max_tokens + 2000, 0);
    // Nadaljevanje odrezanega odgovora (P1-2): najvišji strošek klica z delnim odgovorom in navodilom v pozivu.
    const contReserve = (messages) => replyReserveUsd({ fallback: !noFallback, mode, system, messages, tools: SETTINGS_TOOLS, extraTokens: 2000 });
    // Dnevna meja vprašanj šteje tu (server/db.js question_log), ne po sporočilih: izbris pogovora je ne obide.
    userMsgId = store.addMessage(conv.id, "user", userContent, withName(text, student.name), !!image);
    store.logQuestion(student.id);
    counted = true;
    const help = isFirst && !image ? helpTasks.get(conv.id) : null;
    if (help) helpTasks.delete(conv.id);
    // Prošnja za spremembo nastavitev mora poklicati orodje, zato ne iz predpomnilnika odgovorov.
    // Skupni predpomnilnik samo za odgovor brez osebnih podatkov v promptu (test/varnost/zasebnost-predpomnilnik*.test.js):
    // inštruktor primere vzame iz zanimanj, pozna cilj, urnik s testi, šibke točke in rezultate. Kdor jih ima, odgovora
    // ne shrani za druge (tudi brez dvojnega preverjanja, ki ga plača aplikacija) in ne vzame shranjenega.
    const key = ANSWER_CACHE && isFirst && !image && !help && !paperNote && !kontekstNote && !hasPersonalPrompt(student, conv.path_topic, weak, results) && !looksLikeSettings(text) ? cacheKey(text, student.settings, mode, lite, conv.path_topic, weak, results.tier, pupilGender(student.settings, student.name)) : null;
    if (conv.title === "Nov pogovor") {
      store.renameConversation(conv.id, cleanText(plainTitle(withName(text, student.name)), 50) || "Naloga s fotografije");
    }

    res.writeHead(200, {
      "Content-Type": "text/event-stream; charset=utf-8",
      "Cache-Control": "no-cache, no-transform",
      Connection: "keep-alive",
      "X-Accel-Buffering": "no",
    });
    const write = (event, data) => res.write(`event: ${event}\ndata: ${JSON.stringify(data)}\n\n`);
    // Model piše oznako imena (server/varnost/ime-oznaka.js); pravo ime vstavimo šele v besedilo za učenca. Oznaka je lahko
    // razdeljena med dva kosa toka: konec se zadrži do naslednjega kosa, ob umiku zavrže, pred koncem pošlje.
    const named = createNameStream(student.name);
    const send = (event, data) => {
      if (event === "delta") {
        const t = named.push(data?.text);
        if (!t) return;
        data = { ...data, text: t };
      } else if (event === "retract") named.reset();
      else if (event === "done" || event === "error") {
        const t = named.end();
        if (t) write("delta", { text: t });
      }
      write(event, data?.error ? { ...data, error: prevediSporocilo(data.error, contentLanguage(student.settings.language)) } : data);
    };
    // Faza za napis med čakanjem (public/app.js): »check«, ko koda ali pregled res preverja odgovor, »answer«, ko konča.
    let checking = false;
    const phase = (on) => {
      if (on === checking) return;
      checking = on;
      send("phase", { phase: on ? "check" : "answer" });
    };
    // Pod mejo: lokalni zaznavalnik (strošek 0); varnostni odgovor se pokaže nad odgovorom inštruktorja (j 6. 11.).
    // Posredna stiska (lokalno »pogovor«, blažje okno): ne gre takoj, da pregled B ali inštruktor (META) lahko odpreta
    // močnejše okno; če ga ne, se blažje okno pošlje pred koncem odgovora (j 10. 11.).
    const vrstaLokalno = lokalnaVrsta(text);
    const blagoLokalno = vrstaLokalno === "pogovor" ? nujnoZa("pogovor", student.settings) : null;
    const nujnoLokalno = blagoLokalno ? null : nujnoZa(vrstaLokalno, student.settings);
    if (nujnoLokalno) send("nujno", nujnoLokalno);
    // Največ en varnostni odgovor na sporočilo (lokalno, Haiku ali META flag=distress).
    let nujnoPoslano = !!nujnoLokalno;
    // Vrsta poslanega okna: samo za obvestilo skrbniku ob oznaki stiske (server/instruktor/stiska-obvestilo.js).
    let nujnoVrsta = nujnoLokalno?.vrsta ?? null;
    const posljiNujno = (n) => {
      if (!n || nujnoPoslano || res.writableEnded || res.destroyed) return;
      nujnoPoslano = true;
      nujnoVrsta = n.vrsta ?? null;
      send("nujno", n);
      oknoVrsta = n.vrsta ?? null; // vrsta okna, ki ga nosi ta odgovor (pozna okna spodaj)
    };
    // Možnost B (j 10. 11.): kratek pregled s Haikujem vzporedno z odgovorom inštruktorja, na strošek aplikacije.
    // Vsako besedilo, tudi ob »Razloži podrobneje« (deep): odjemalec tam pošlje stalno besedilo, strežnik pa zastavici
    // ne sme verjeti, sicer bi prosto besedilo z njo obšlo pregled (j 18. 11.). EVKLID_VARNOST_VSAKO=0 izklopi.
    const nujnoZacetek = Date.now();
    const pregled = !nujnoLokalno && text && vsakoVklopljeno() ? pregledSPonovitvijo({ text, usage, studentId: student.id, createFn: opts.varnostFn, varovalka: false, casi: opts.varnostCasi }) : null;
    const pregledB = pregled
      ? pregled.prvi
          .then(({ vrsta }) => {
            if (vrsta) posljiNujno({ ...nujnoZa(vrsta, student.settings), ai: true });
            return vrsta;
          })
          .catch(() => null)
      : null;
    if (nujnoLokalno) oknoVrsta = nujnoLokalno.vrsta; // lokalno okno je šlo v tok že zgoraj
    // Ponudnik ni odgovoril (rok, napaka): en ponovni poskus teče v ozadju in odgovora inštruktorja ne zadržuje.
    // Pozni zadetek naredi isto kot pravočasni: potrjeno okno (v tem toku, če je še odprt in okna še ni; sicer ob
    // naslednjem odgovoru temu učencu, razen če je okno iste vrste že dobil) in odgovor, ki ne ostane v predpomnilniku
    // za druge. Če ne uspe niti ponovitev, okna ni; sporočilo je prešteto kot nepregledano (server/instruktor/nujno.js).
    let pozniVrsta = null;
    pregled?.pozno
      .then((p) => {
        if (!p?.vrsta) return;
        pozniVrsta = p.vrsta;
        // Odgovor na to sporočilo je morda pravkar shranjen za ponovno uporabo (pregled #846: ob zadetku ne sme ostati).
        // Samo pravkar shranjen: starejšega, že prej preverjenega odgovora tudi pravočasen zadetek ne izbriše.
        if (key) store.db.prepare("DELETE FROM answer_cache WHERE key = ? AND created_at >= datetime('now', '-5 minutes')").run(key);
        const prej = nujnoPoslano;
        posljiNujno({ ...nujnoZa(p.vrsta, student.settings), ai: true });
        if (!prej && nujnoPoslano) stejNujno(usage, "pozno_v_toku");
        else if (oknoVrsta === p.vrsta) stejNujno(usage, "pozno_ze_okno");
        else poznaOkna.dodaj(student, { vrsta: p.vrsta });
      })
      .catch((e) => console.warn(`[evklid] pozni zadetek varnostnega pregleda: ${e?.message || e}`));
    // Čakajoče pozno okno prejšnjega sporočila gre v prosto mesto tega odgovora: takoj ko prvi poskus pregleda tega
    // sporočila ne najde svojega okna (to ima prednost), in še enkrat pred koncem odgovora (zadetek, ki je prišel vmes).
    const oddajZaostalo = () => {
      if (brezZaostalega || zaprto || res.writableEnded || res.destroyed) return;
      zaostalo ||= poznaOkna.vzemi(student);
      posljiNujno(poznoOkno(zaostalo, student.settings));
    };
    Promise.resolve(pregledB).then(oddajZaostalo).catch(() => {});
    // Pred koncem odgovora počakamo na pregled, a največ do NUJNO_ROK_MS od začetka (običajno je že končan).
    // Vrne vrsto prvega poskusa ali, če je medtem že prišel, poznega zadetka.
    const pocakajNujno = async () => {
      if (!pregledB) return null;
      let timer;
      const rok = new Promise((r) => (timer = setTimeout(() => r(null), Math.max(0, NUJNO_ROK_MS - (Date.now() - nujnoZacetek)))));
      try {
        return (await Promise.race([pregledB, rok])) || pozniVrsta;
      } finally {
        clearTimeout(timer);
      }
    };

    const controller = new AbortController();
    let finished = false;
    let unlogged = null; // plačan, še nezapisan odgovor modela (zapiše se tudi ob prekinitvi)
    let mestoAi = null; // mesto v vrsti za AI (server/poraba/vrsta-ai.js), sprosti se po klicih modela in vedno v finally
    let vVrsti = false; // zahteva čaka v vrsti za AI (model še ni dobil nobenega klica)
    res.on("close", () => {
      if (!finished) controller.abort();
    });
    let zaustavitev = false; // strežnik se ustavlja (objava): odgovor prekine strežnik, ne učenec
    const tok = {
      vVrsti: () => vVrsti,
      ustavi: () => {
        if (finished) return;
        zaustavitev = true;
        controller.abort();
      },
    };

    // Popravka besedila (predlogi s/z, k/h in notranje oznake, server/instruktor/instruktor-kandidat.js) pri pretakanju, v prikazu in zgodovini.
    // Jezik odgovora za popravek predlogov: nastavitev, pri »sl« pa hrvaščina, če učenec piše hrvaško (enkrat na odgovor).
    // Kratko sporočilo (»da«, »x = 5«) ne pove jezika: upoštevaj še zadnja tri učenčeva sporočila v pogovoru.
    const zadnjaUcenca = zgodovina.filter((m) => m.role === "user").slice(-3).map((m) => (Array.isArray(m.content) ? m.content.map((b) => b.text || "").join(" ") : String(m.content || "")));
    const jezik = jezikOdgovora(student.settings.language, [...zadnjaUcenca, text].join("\n"));
    const filter = createStreamFilter({ language: jezik });
    // Nastavitve iz klepeta (server/instruktor/chat-settings.js): orodji za model, dogodki za odjemalca.
    const settingsTools = createSettingsTools({
      store,
      studentId: student.id,
      conversationId: conv.id,
      device: cleanDevice(req.body?.device),
      pending: pendingSettings,
      send,
      schedules,
      onSchedule: () => {
        const st = store.getStudent(student.id);
        syncTestPlan(progress, st.id, scheduleView(schedules.get(st.id), st.settings));
      },
    });
    const onToolUse = settingsTools.onToolUse;
    onToolUse.hasPending = () => pendingSettings.has(conv.id);
    started = true;
    try {
      tokovi.add(tok); // v try: finally ga vedno odstrani
      if (zaustavljanje) tok.ustavi();
      // Prvi korak pri nalogi iz Vadnice sestavi koda (podatki, iskano, namig), brez klica modela.
      const hinted =
        help && !help.kind && help.text === text && student.settings.solving_mode !== "B" && (student.settings.language || "sl") === "sl"
          ? codeHint(help.task.payload, {
              subject: getTopic(help.task.topic_id)?.subject || student.settings.subject,
              topicName: getTopic(help.task.topic_id)?.name,
              lastAnswer: help.task.last_answer,
              work: help.work,
            })
          : null;
      // »Odpri kalkulator« in podobni kratki ukazi: okno odpre odjemalec, odgovor je en stavek brez modela.
      const win = !image && !help ? openWindowIntent(text) : null;
      if (win) {
        send("open_window", { view: win.view, ...(win.mode ? { mode: win.mode } : {}) });
        settingsTools.state.used = true; // brez »Razloži podrobneje«
      }
      const cached = win ? { text: win.text, hint: true } : hinted ? { text: hinted, hint: true } : key && store.db.prepare("SELECT text FROM answer_cache WHERE key = ? AND verified = 1 AND created_at >= datetime('now','-30 days')").get(key);
      if (note) send("delta", { text: note });
      // Naval (točka 23): vsi klici modela za to sporočilo čakajo na mesto v vrsti za AI. Med čakanjem učenec vidi svoje
      // mesto (faza »queue«, public/app.js), ko pride na vrsto, spet »Pripravljam razlago …« (faza »answer«). Predolgo
      // čakanje vrže napako 529 (spodaj v catch kot pri preobremenjenem ponudniku).
      if (!cached) {
        vVrsti = true;
        mestoAi = await vrstaAi.vstopi({
          signal: controller.signal,
          onMesto: (n) => !res.writableEnded && !res.destroyed && send("phase", { phase: "queue", mesto: n }),
        });
        vVrsti = false;
        if (mestoAi.cakal) send("phase", { phase: "answer" });
      }
      // Naloga, ki jo reši naš preverjeni reševalnik: model dobi pravilen rezultat v skriti opombi.
      const pre = liveCheckOn() && !cached && !image && !win && !hinted && !vajaNote ? presolve(text, { first: isFirst }) : null;
      // Zgodovina z zdaj shranjenim sporočilom, isto kot ponovno branje iz baze: med branjem zgoraj in tem mestom ni
      // nobenega await (vmes ne more pisati nobena druga zahteva), pogovor pa je tudi zaseden (busy). +1: slika
      // trenutnega sporočila ostane vedno.
      const fullHistory = staleImages([...zgodovina, { role: "user", content: userContent }], LIMITS.historyImageTurns() + 1);
      const shortDeep = deep && !routed.boosted;
      let history = shortDeep ? recentHistory(fullHistory) : windowHistory(fullHistory);
      // Odrezani starejši del dolgega pogovora: kratek povzetek pred oknom (server/instruktor/povzetek.js).
      // V načinu brez API-ja (mock) ne, razen v testih z lastnim streamFn.
      const sumReserve = summaryReserveUsd(fullHistory);
      if (!shortDeep && !cached && !win && !hinted && (!isMockMode() || opts.streamFn) && hold.take(sumReserve)) {
        history = await summarizedHistory({
          store,
          conversationId: conv.id,
          fullHistory,
          history,
          streamFn,
          signal: controller.signal,
          // Samo povzetek izpred spremembe (model je ime še poznal).
          mask: (t, saved) => (saved?.at && saved.at <= meja.at ? (nameMasker(student.name) || String)(t) : t),
          log: (r) => r?.usage && usage.log(student.id, r.model || modeParams("lite").model, r.usage, "povzetek"),
        });
        hold.settle(sumReserve);
      }
      // Haiku: poziv pod 100k žetonov (nad pragom 5× cena za ves klic, pregled #462 A1); zelo dolg pogovor izgubi najstarejše.
      history = fitLongPrompt({ mode, system, tools: SETTINGS_TOOLS, messages: history });
      // Učenčev rezultat ali trditev: sodbo inštruktorja preveri koda (naloga iz prvega sporočila) ali model,
      // preden učenec odgovor vidi (server/live-check.js, 4). Zato se tak odgovor ne pretaka sproti.
      const textOf = (m) => (Array.isArray(m.content) ? m.content : [{ text: m.content }]).map((b) => b.text || "").join("\n");
      const prevTutor = fullHistory.filter((m) => m.role === "assistant").at(-1);
      const prevTutorText = prevTutor ? stripMeta(textOf(prevTutor)) : "";
      const claimAsked = !pre && liveCheckOn() && !cached && !image && !win && !hinted && !isFirst && isClaim(text, prevTutorText);
      // Naloga je zadnja, ki jo je reševalnik rešil (prvo sporočilo ali »Reši …«); za njo ni nove naloge, ki je reševalnik
      // ne zna (»Kaj pa 3x = 15?«), ne popravka ali pogoja (»Popravek: …«, »x > 0«; AUDIT-184, taskCloser). Sicer koda ne sodi.
      let firstPre = null;
      let taskMsg = "";
      let closer = null; // sporočilo, ki je nalogo zaprlo (tudi za sodbo s SymPy)
      if (claimAsked) {
        // Brez skrite opombe pole (server/instruktor/paper-context.js), sicer reševalnik prve naloge ne prepozna.
        const ownText = (m) => textOf(Array.isArray(m.content) ? { content: m.content.filter((x) => !isHiddenNote(x.text) && !isImagePlaceholder(x.text)) } : m);
        const earlier = fullHistory.filter((m) => m.role === "user").slice(0, -1).map(ownText);
        let at = -1;
        for (let i = earlier.length - 1; i >= 0 && !firstPre; i--) {
          firstPre = presolve(earlier[i], { first: i === 0, narrow: false });
          at = i;
        }
        if (firstPre) taskMsg = earlier[at];
        if (firstPre && (earlier.slice(at + 1).some(looksLikeTask) || (closer = taskCloser(earlier.slice(at + 1), firstPre)) !== null)) firstPre = null;
      }
      // Sodba kode (server/sodba-koraka.js): računi v sporočilu, enačba proti nalogi ali inštruktorjevi zadnji enačbi,
      // končna vrednost. { wrong, finding, note } ali null, ko koda ne more soditi (tedaj sodbo pregleda model).
      // »seen«: prejšnja sporočila (števila, ki jih učenec že vidi; pregled B, 018af7ab6)
      const seenText = claimAsked ? fullHistory.slice(0, -1).map(textOf).join("\n").slice(-4000) : "";
      let codeVerdict = claimAsked ? stepVerdict(text, { pre: firstPre, prevTutor: prevTutorText, seen: seenText, turns: fullHistory.length - 1 }) : null;
      // Sodba s SymPy (server/preverjanje/sodba-cas.js, j 6. 12. 2026), ko stepVerdict ne sodi, in AUDIT-119: prvo
      // sporočilo z nalogo in odgovorom (»Izračunaj …. Dobil sem …. Je prav?«). Privzeto vklopljeno; EVKLID_SODBA_CAS=0 izklopi.
      if (sodbaCasOn() && !codeVerdict && liveCheckOn() && !cached && !image && !win && !hinted && (claimAsked || (isFirst && !vajaNote))) {
        const ownText = (m) => textOf(Array.isArray(m.content) ? { content: m.content.filter((x) => !isHiddenNote(x.text) && !isImagePlaceholder(x.text)) } : m);
        const earlier = claimAsked ? fullHistory.filter((m) => m.role === "user").slice(0, -1).map(ownText) : [];
        try {
          const k = await sodbaKlepeta({ text, isFirst, claimAsked, earlier, zgodovina: fullHistory, textOf, taskMsg, firstPre, prevTutorText, stepVerdict, presolve, looksLikeTask: closer === null ? looksLikeTask : (m) => m === closer || looksLikeTask(m) });
          if (k?.meritev || k?.verdict) zabeleziSodbo(store.db, { vir: k.verdict?.izvor === "jedro" ? "jedro" : k.prvo ? "prvo" : "korak", status: k.verdict ? (k.verdict.status || (k.verdict.wrong ? "napaka" : k.verdict.partial ? "delno" : "pravilno")) : k.meritev?.status || "nepreverjeno", ms: k.meritev?.ms || 0 });
          if (k?.verdict) {
            codeVerdict = k.verdict;
            taskMsg = k.taskMsg; // AUDIT-188: tudi naloga, ki jo SymPy prepozna med pogovorom (opomba, verdictNoteSafe)
            if (k.prvo) firstPre = k.pre;
          }
        } catch (e) {
          console.warn(`[evklid] sodba s SymPy ni uspela: ${e?.message || e}`);
        }
      }
      // Vprašanje-predlog (»x = 5?«, AUDIT-059) je trditev le, ko o njem sodi koda; sicer kot na main (vprašanje): brez
      // plačanega pregleda sodbe in brez zadrževanja odgovora (pregled prevzema 2 in 5).
      // Prvo sporočilo (AUDIT-119): opomba kode gre modelu, sporočilo pa ni trditev (brez zadržanega odgovora in
      // brez ponovnega odgovora ob prezrti sodbi: to bi bil nov strošek AI, j 6. 12.; vklop le s kartico j).
      // Sodba SymPy na vprašanje (»x = 5?«) ne naredi trditve: brez zadržanega in ponovnega odgovora (nov strošek AI).
      const claim = claimAsked && (!/\?\s*$/.test(text) || (!!codeVerdict && codeVerdict.vir !== "sympy"));
      const notes = [pre?.note, codeVerdict?.note].filter(Boolean).join("\n");
      const held = []; // zadržani deli odgovora, dokler sodba ni preverjena
      // Poskus brez razmišljanja za lahek prvi korak (privzeto izklopljen, server/instruktor/hitri-korak.js).
      const brezRazmisleka = !cached && hitriKorak({ mode, settings: student.settings, pre, image: !!image, competition: !!tekTopic, isFirst, solveAsk });
      let besediloPoslano = !!note; // obvestilo (meja, nižji model) je že poslano: »Razmišljam« ga ne zamenja
      let razmisljamPoslano = false;
      const klicZacetek = Date.now();
      const run = cached
        ? async ({ onText }) => {
            // Ime učenca je v predpomnilniku shranjeno kot oznaka {{IME}}; zamenja jo send (pravo ime samo za učenca),
            // zgodovina za API obdrži oznako kot pri odgovoru modela.
            const t = cached.text;
            for (let i = 0; i < t.length; i += 40) onText(t.slice(i, i + 40));
            if (!cached.hint) store.db.prepare("UPDATE answer_cache SET hits = hits + 1 WHERE key = ?").run(key);
            usage.logSaved(student.id, cached.hint ? "hint" : "reuse");
            return { content: [{ type: "text", text: t }], text: t, stopReason: "end_turn", usage: null, model: "cache" };
          }
        : streamFn;
      const firstArgs = {
        system,
        // Opus dobi samo zadnje izmenjave; Haiku daljše okno (predpomnjeno). Nadgrajen običajen
        // odgovor (proračun) ohrani celo okno, saj nadaljuje pogovor.
        // Opomba gre samo v ta klic (zadnja poteza), ne v shranjeno zgodovino.
        messages: notes ? withNote(history, notes) : history,
        deep,
        mode,
        tools: SETTINGS_TOOLS,
        onToolUse,
        canRound: () => hold.take(roundReserve()),
        fallback: !noFallback,
        signal: controller.signal,
        noThinking: brezRazmisleka,
        // Model razmišlja, besedila še ni: odjemalec pokaže »Razmišljam …« (ne med preverjanjem sodbe, tam ostane »Preverjam«).
        onPhase: (p) => {
          if (p !== "think" || besediloPoslano || claim || razmisljamPoslano) return;
          razmisljamPoslano = true;
          send("phase", { phase: "think" });
        },
        onText: (chunk) => {
          const out = filter.push(chunk);
          if (out && !claim) besediloPoslano = true;
          if (out) claim ? held.push(out) : send("delta", { text: out });
        },
        // Besedilo pred klicem orodja ni odgovor (j, 17. 11.): odjemalec ga pobriše, tok začne znova od kept.
        onRetract: (kept) => {
          filter.reset();
          held.length = 0;
          if (!claim) send("retract", {});
          if (!claim && note) send("delta", { text: note }); // obvestilo pred odgovorom ostane
          const out = kept ? filter.push(kept) : "";
          if (out) claim ? held.push(out) : send("delta", { text: out });
        },
      };
      let first = await run(firstArgs);
      let extraCost = 0;
      // Odgovor, odrezan na meji izhoda (P1-2, j 26. 11. 2026, server/instruktor/odrezan-odgovor.js): največ en klic brez razmisleka
      // nadaljuje odgovor po istem toku (filter, zadržani deli pri sodbi), preden ga kdorkoli bere naprej (META, sodba,
      // preverjanje, kartice, predpomnilnik, zgodovina). Rezerva prvega klica se prej zmanjša na njegov strošek.
      // Po nadaljevanju ostane v rezervaciji strošek obeh klicev (spodaj ga zamenja zapis porabe). Z orodji (nastavitve iz
      // klepeta) brez nadaljevanja: zgodovina nadaljevanja krogov orodij nima, učenec dobi opombo.
      const contCost = (m, u) => costUsd(m || answerModelOf(mode, deep), u || {});
      const contLost = (e) => e?.usage && (extraCost += usage.log(student.id, e.model || answerModelOf(mode, deep), e.usage, "prekinjeno"));
      if (!cached && first.stopReason === "max_tokens" && !settingsTools.state.used) {
        hold.settle(Math.max(0, hold.held - costUsd(first.model || answerModelOf(mode, deep), first.usage || {})));
        first = await continueCut(first, { streamFn, args: firstArgs, hold, reserveUsd: contReserve, costOf: contCost, onLost: contLost });
      }
      if (!cached && first.timing) {
        logCasi(store.db, {
          model: first.model || answerModelOf(mode, deep),
          nacin: mode,
          raven: jeOs(student.settings) ? "OS" : jeSs(student.settings) ? "SS" : "FAKS",
          poskus: brezRazmisleka && first.timing.thinking === false ? "hitri-korak" : "", // le če je bil res brez razmišljanja
          predMs: klicZacetek - prispelo,
          timing: first.timing,
        });
      }
      // Odgovor je že plačan; zapiše se spodaj (»chat«) ali ob prekinitvi v catch (»prekinjeno«).
      if (!cached) unlogged = { model: first.model || answerModelOf(mode, deep), usage: first.usage };
      // Rezervo odgovora zamenja njegov dejanski strošek (zapiše se spodaj); ostanek je prost za preverjanja.
      hold.settle(Math.max(0, hold.held - (cached ? 0 : costUsd(first.model || answerModelOf(mode, deep), first.usage || {}))));
      if (controller.signal.aborted) throw new Error("aborted");

      let result = first;
      let { rest } = filter.end();
      let verdictChecked = false;
      // Opomba brez modela (AUDIT-060, AUDIT-066, server/instruktor/opomba-preverjanja.js): koda ve, da je v odgovoru napaka ali da
      // je inštruktor prezrl sodbo kode, popravka ali ponovnega odgovora pa ni (meja porabe, napaka klica; pri blagi
      // ugotovitvi tudi »OK« modela). Konkretna in vedno resnična; gumbi in kartice odgovora ostanejo, besedilo odgovora ne
      // spremeni. stepNote: sodba koraka, checkNote: preverjanje odgovora.
      let stepNote = "";
      let checkNote = "";
      const verdictReserve = checkReserveUsd(MODEL_MID, `${prevTutorText}${text}${result.text || ""}`);
      const judgeable = claim && result.text && result.stopReason !== "refusal" && !result.toolCalls && !settingsTools.state.used;
      // Koda je sodila, inštruktor ji ni sledil (»Prav!« ob napačnem koraku, zavrnitev pravilnega): ponovni odgovor (Gemini 18. 11.).
      const codeIgnored = judgeable && codeVerdict && verdictIgnored(stripMeta(result.text), codeVerdict);
      const sodbaOpomba = (odg) => (codeIgnored && verdictNoteSafe(stripMeta(odg || ""), codeVerdict, { prevTutor: prevTutorText, taskMsg, pre: firstPre }) ? checkNoteFor(codeVerdict.fact, jezik, { verdict: true }) : "");
      const modelReview = judgeable && !codeVerdict && liveReviewOn() && needsVerdictReview({ answer: stripMeta(result.text), lite, spentToday: () => usage.kindToday("sodba") }) && hold.take(verdictReserve);
      let firstHeld = null; // zadržani prvi odgovor, dokler ponovni odgovor ne uspe
      if (codeIgnored || modelReview) {
        verdictChecked = !!modelReview;
        phase(true); // učenec vidi »Preverjam odgovor …« (public/app.js), dokler sodba ni preverjena
        try {
          let reason = codeIgnored ? codeVerdict.finding : null;
          if (modelReview) {
            const rv = await reviewVerdict({ context: prevTutorText, student: text, answer: stripMeta(result.text), createFn: opts.reviewCreateFn, usage, studentId: student.id });
            extraCost += rv.cost;
            hold.settle(verdictReserve);
            reason = rv.reason;
          }
          // Ponovni odgovor le pod mejo; sicer prvi odgovor z opombo kode (resnična, tudi če je verdictIgnored bral narobe).
          if (reason && !hold.take(mainReserve)) {
            stepNote = sodbaOpomba(result.text);
          } else if (reason) {
            // Napačna sodba: isti model odgovori še enkrat z ugotovitvijo preverjevalca v skriti opombi.
            const again2 = createStreamFilter({ language: jezik });
            firstHeld = [...held];
            held.length = 0;
            const r2Args = {
              system,
              // Ob sodbi kode le ugotovitev za ponovni odgovor (prva opomba kode bi ji le ponovila).
              messages: withNote(history, [pre?.note, codeIgnored ? null : codeVerdict?.note, verdictNote(reason)].filter(Boolean).join("\n")),
              deep,
              mode,
              tools: SETTINGS_TOOLS,
              onToolUse,
              // Vsak dodaten krog orodij je nov klic: rezerva še enkrat (kot pri prvem odgovoru).
              canRound: () => hold.take(roundReserve()),
              fallback: !noFallback,
              signal: controller.signal,
              onText: (chunk) => {
                const out = again2.push(chunk);
                if (out) held.push(out);
              },
              onRetract: (kept) => {
                again2.reset();
                held.length = 0;
                const out = kept ? again2.push(kept) : "";
                if (out) held.push(out);
              },
            };
            let r2 = await streamFn(r2Args);
            // Tudi ponovni odgovor, odrezan na meji izhoda, dobi en klic nadaljevanja (P1-2).
            if (!settingsTools.state.used) r2 = await continueCut(r2, { streamFn, args: r2Args, hold, reserveUsd: contReserve, costOf: contCost, onLost: contLost });
            if (controller.signal.aborted) throw Object.assign(new Error("aborted"), { usage: r2.usage, model: r2.model });
            extraCost += usage.log(student.id, r2.model || answerModelOf(mode, deep), r2.usage, "popravek");
            hold.settle(mainReserve + (r2.contCostUsd || 0)); // rezerva ponovnega odgovora in strošek nadaljevanja sta zapisana
            result = r2;
            rest = again2.end().rest;
            if (r2.stopReason !== "refusal" && !r2.toolCalls && !settingsTools.state.used) stepNote = sodbaOpomba(r2.text); // spet prezrta sodba (AUDIT-185)
          }
        } catch (e) {
          if (controller.signal.aborted) throw e; // delna poraba (e.usage) se zapiše v zunanjem catch
          if (e?.usage) extraCost += usage.log(student.id, e.model || answerModelOf(mode, deep), e.usage, "prekinjeno");
          console.warn(`[evklid] pregled sodbe ni uspel: ${e?.message || e}`);
          // Ponovni odgovor ni uspel: učenec vidi prvi odgovor (ne delnega ponovnega), ob sodbi kode z opombo.
          if (firstHeld) held.splice(0, held.length, ...firstHeld);
          stepNote = sodbaOpomba(result.text);
        }
      }
      phase(false); // preverjanje sodbe je končano: napis »Preverjam odgovor …« izgine
      for (const t of held) send("delta", { text: t });
      if (rest) send("delta", { text: rest });
      // Odgovora ni bilo mogoče dokončati (ni prostora pod mejo AI, nadaljevanje je spet odrezano ali ni uspelo):
      // vidna opomba, učenec napiše »nadaljuj« (P1-2). Ne gre v predpomnilnik (stopReason ni end_turn).
      const odrezano = !cached && result.stopReason === "max_tokens" ? cutNote(jezik) : "";
      if (odrezano) send("delta", { text: odrezano });
      if (stepNote) {
        send("delta", { text: stepNote });
        noteReviewSkip(store.db, jeOs(student.settings) ? "OS" : jeSs(student.settings) ? "SS" : "FAKS", !firstHeld ? "meja-sodba" : result === first ? "ponovni-ni-uspel" : "prezrta-sodba");
      }

      // Preverjanje odgovora (server/live-check.js): koda vedno, model samo, kjer je potrebno.
      // Ob napaki en kratek »Popravek:«, ki se pripne odgovoru (prikaz in zgodovina).
      const answerModel = result.model || answerModelOf(mode, deep);
      let fix = "";
      let fixQ = []; // AUDIT-122: dobesedni citati napačnih trditev (applyFix)
      let placed = false; // popravek je ob napačni trditvi (prečrtani), ne na koncu
      let keepChoices = false; // gumbi ostanejo (fixKeepsChoices)
      let claimFailed = false; // koda je ovrgla trditev iz bloka RACUN: odgovor in kartice se ne shranijo za ponovno uporabo
      if (liveCheckOn() && !cached && result.text && result.stopReason !== "refusal" && !result.toolCalls && !settingsTools.state.used) {
        const plain = stripMeta(result.text);
        const found = codeFindings(plain, pre, text);
        // AUDIT-066: napačen račun v vrstici s »če«/»ali«/»bi«/»?« je le blaga ugotovitev: pregled z modelom in bloki
        // RACUN tečejo kot na main, popravek (en klic, iste meje) jo dobi le, če ni druge napake; brez popravka (»OK«,
        // meja, napaka klica) blaga opomba »Če je naveden kot primer napake, je odgovor v redu«.
        const softIssue = found.soft ? found.issue : null;
        let issue = found.soft ? null : found.issue;
        // Trdna ugotovitev kode (račun, odvod, gol rezultat, vrednost neznanke; spodaj vidna rešitev in trditev iz bloka
        // RACUN) dobi opombo, ko popravka ni. Kemija in °C (hevristiki) in ugotovitev modela za pregled ne.
        let noteFact = issue ? found.fact || null : null;
        let noteable = !!noteFact;
        // Skrit »račun za kodo« (server/racun.js): vsako računsko trditev preveri SymPy ali urejevalnik enačb.
        const hadBlock = hasClaimBlock(result.text);
        let claimRes = null;
        if (!issue && hadBlock && !controller.signal.aborted) {
          phase(true);
          claimRes = await checkAnswerClaims(result.text);
          if (claimRes.issue) {
            issue = claimRes.issue;
            // Trditev iz skritega bloka brez »fact« (vidno besedilo je lahko pravilno): brez opombe, kot main (pregled A).
            noteFact = claimRes.fact || null;
            noteable = !!noteFact;
          }
          claimFailed = claimRes.failed.length > 0;
        }
        noteClaimStats(store.db, { hadBlock, res: claimRes });
        const codeHard = !!issue; // trdna ugotovitev kode; spodaj jo lahko doda le še model za pregled (ne šteje kot koda)
        const risky = !!tekTopic || student.settings.track === "COMPETITION" || jeFaks(student.settings) || again;
        const stopnja = jeOs(student.settings) ? "OS" : jeSs(student.settings) ? "SS" : "FAKS";
        const school = !risky; // pregled SŠ/OŠ (vaja ali okvir v rešeni nalogi) ima svoj del dnevne meje
        // Pri SŠ z vajo ali načrtom poskusa dva vzporedna klica (splošni in ciljni pregled), zato dvojna rezerva.
        const calls = reviewCalls(plain, stopnja);
        const reviewUsd = calls * checkReserveUsd(MODEL_MID, text + plain);
        const spentKinds = (kinds) => kinds.reduce((t, k) => t + usage.kindToday(k), 0);
        const eligible =
          !issue &&
          !image && // pregledovalec slike naloge ne vidi
          !verdictChecked && // sodbo je model že pregledal
          liveReviewOn() &&
          needsReview({ model: answerModel, lite, premium, risky, claims: hasClaims(plain), claimLevel: claimReviewFor(stopnja), answerLength: plain.length, level: () => usage.budgetState().level });
        const poolUsd = calls * LIVE_REVIEW_POOL_RESERVE_USD();
        const blockedBy = eligible ? reviewBlock({ school, needUsd: poolUsd, spent: spentKinds, pupilToday: () => usage.kindsCountToday(student.id, REVIEW_KINDS) }) : null;
        if (blockedBy) noteReviewSkip(store.db, stopnja, blockedBy);
        // Rezervacija v dnevnem bazenu (klici v teku štejejo, vzporedni pregledi meje ne prekoračijo) in v meji učenca.
        const pool = eligible && !blockedBy ? usage.hold(null, reviewPoolCaps({ school, spent: spentKinds })) : null;
        if (eligible && !blockedBy && !(pool && pool.take(poolUsd))) noteReviewSkip(store.db, stopnja, school ? "sola" : "dan");
        if (pool?.held > 0 && !hold.take(reviewUsd)) {
          pool.release();
          noteReviewSkip(store.db, stopnja, "meja_ucenca");
        }
        if (pool?.held > 0) {
          phase(true);
          try {
            const rv = await reviewAnswer({ question: text, answer: plain, stopnja, createFn: opts.reviewCreateFn, usage, studentId: student.id, kind: reviewKindFor(risky), signal: controller.signal });
            extraCost += rv.cost;
            if (rv.reason) issue = `a reviewer reported: ${rv.reason}`;
          } catch (e) {
            if (e?.name === "TimeoutError") {
              noteReviewSkip(store.db, stopnja, "rok");
              console.warn(`[evklid] sprotni pregled: rok potekel (${stopnja})`);
            } else if (!controller.signal.aborted) console.warn(`[evklid] sprotni pregled ni uspel: ${e?.message || e}`);
          } finally {
            hold.settle(reviewUsd);
            pool.release();
          }
        }
        // Popravek (server/live-check.js correction): način popravka (pri hitrem modelu »think«, 8000 izhodnih žetonov),
        // rezerva po njegovih parametrih.
        const usingSoft = !issue && !!softIssue;
        if (usingSoft) issue = softIssue;
        const fixMode = fixModeFor(mode);
        const fixReserve = callMaxUsd(modeParams(fixMode).model, Buffer.byteLength(plain + (issue || ""), "utf8") + 3000, modeParams(fixMode).max_tokens);
        let fixTried = false; // model popravka je odgovoril (tudi z »OK«: napako je zavrnil)
        let fixFailed = false; // klic popravka je padel (izjema ali prekinitev); samo za števec izidov spodaj
        if (issue && liveFixOn() && hold.take(fixReserve)) {
          phase(true);
          try {
            const c = await correction({ streamFn, mode, answer: plain, issue, language: student.settings.language || "sl", stopnja, signal: controller.signal });
            extraCost += usage.log(student.id, c.model || modeParams(c.mode).model, c.usage || {}, "popravek");
            hold.settle(fixReserve);
            fixTried = true;
            if (c.block) {
              fix = c.block;
              fixQ = c.quotes || [];
              send("delta", { text: fix });
            }
          } catch (e) {
            fixFailed = true;
            if (e?.usage) extraCost += usage.log(student.id, e.model || modeParams(fixMode).model, e.usage, "prekinjeno");
            if (!controller.signal.aborted) console.warn(`[evklid] popravek ni uspel: ${e?.message || e}`);
          }
        }
        // Števec izidov popravka (server/racun.js noteFixOutcome, docs/spremljanje.md): natanko en izid za ugotovitev
        // kode, pri kateri strežnik popravek poskusi. Samo zapis števila: odgovora, opomb in porabe ne spremeni.
        // Ugotovitev modela za pregled ni ugotovitev kode in se ne šteje. Izid po vrsti: odgovor modela (tudi če je učenec
        // medtem prekinil), nato prekinitev, napaka klica, meja porabe.
        const fixKind = usingSoft ? "blaga" : !codeHard ? null : noteable ? "trdna" : "trdna_brez_dejstva";
        if (fixKind && liveFixOn()) {
          noteFixOutcome(store.db, { stopnja, vrsta: fixKind, izid: fix ? "popravljeno" : fixTried ? "zavrnjeno_ok" : controller.signal.aborted ? "prekinjeno" : fixFailed ? "napaka_klica" : "brez_popravka_meja" });
        }
        // Popravka ni bilo (meja porabe ali napaka klica): pri trdni ugotovitvi kode konkretna opomba. »OK« modela pri
        // trdni ugotovitvi pomeni, da napake ni (kot main: brez opombe).
        if (liveFixOn() && !controller.signal.aborted) {
          if (noteable && !usingSoft && !fix && !fixTried) {
            checkNote = checkNoteFor(noteFact, jezik);
            noteReviewSkip(store.db, stopnja, "meja-popravek");
          }
          // Blaga ugotovitev brez popravka zanjo (»OK«, meja, napaka klica): blaga opomba, odgovor ostane.
          if (softIssue && !found.quiet && !(usingSoft && fix)) checkNote += checkNoteFor(found.fact, jezik, { soft: true });
          if (checkNote && checkNote === stepNote) checkNote = "";
          if (checkNote) send("delta", { text: checkNote });
        }
      }
      mestoAi?.sprosti(); // klici modela za ta odgovor so končani (preverjanje v ozadju ne drži mesta)

      phase(false);
      let meta = parseMeta(result.text);
      // Fotografija, ki ni učno gradivo (obraz, oseba, osebni dokument …): inštruktor jo zavrne z flag=photo,
      // slika pa se takoj odstrani iz shranjenega sporočila (j, 2026-10-30).
      if (image && meta?.flag === "photo") store.setMessageContent(userMsgId, withoutImages(userContent, PHOTO_REJECTED_TEXT), 2);
      // AUDIT-122 (j, 1. 12.): napačna trditev prečrtana, popravek takoj za njenim odstavkom; v prikazu in zgodovini
      // hkrati ali nikjer (sicer popravek na koncu kot prej).
      const shownText = replyText(result.text, { language: jezik });
      const placedRaw = fix ? applyFix(result.text, fix, fixQ) : null;
      const placedShown = placedRaw ? applyFix(shownText, fix, fixQ) : null;
      placed = !!(placedRaw && placedShown);
      keepChoices = placed && fixKeepsChoices(result.text, fixQ, parseChoices(result.text));
      let display = (note || "") + (placed ? placedShown : shownText) + odrezano + stepNote + (placed ? "" : fix) + checkNote;
      // V zgodovino shranimo samo besedilo (brez blokov razmišljanja): manj žetonov
      // pri naslednjih klicih in nobenih težav ob krajšanju zgodovine.
      // Popravek na koncu zamenja konec odgovora (gumbi ne veljajo); ob napačni trditvi gumbi ostanejo (AUDIT-122).
      let content = [{ type: "text", text: (placed ? (keepChoices ? placedRaw : stripChoices(placedRaw)) : fix ? insertFix(stripChoices(result.text), fix) : result.text) || "…" }];
      if (stepNote || checkNote) content[0].text = insertFix(content[0].text, stepNote + checkNote); // opomba ne odstrani gumbov in kartic
      // Tudi zgodovina za model brez »s osnovo« in oznak (sicer jih model iz nje ponavlja); strojni bloki ostanejo.
      content[0].text = polishReply(content[0].text, { language: jezik });
      if (odrezano) content[0].text += odrezano; // model ob »nadaljuj« ve, da je odgovor odrezan
      // Prvi odgovor gre v porabo kot »chat«; ponovni odgovor po napačni sodbi je že zabeležen kot »popravek« (extraCost).
      const cost = (cached ? 0 : usage.log(student.id, first.model || answerModelOf(mode, deep), first.usage, routed.boosted ? "boost" : "chat")) + extraCost;
      unlogged = null;
      // Obvestilo pri 80 % in opomba pri 100 % (inštruktor nadaljuje v hitrem načinu): kot preostale podrobne razlage,
      // nikoli € ali $. Gumb za dokup samo, če ga sme videti (polnoleten imetnik, profil 15+, ena ponudba naenkrat);
      // pri profilu pod 15 let dobi starš e-pošto (billing.allowanceMail).
      let aiOut = false; // ves zajamčeni delež porabljen: brez gumba »Razloži podrobneje« (hitri način)
      if (allowBefore?.guaranteed) {
        const after = usage.allowance(student.id);
        // Z dokupljenim kreditom so podrobne razlage še na voljo (usage.fastOnly), gumb ostane.
        aiOut = usage.fastOnly(student.id);
        if (after.stage !== allowBefore.stage && (after.stage === "low" || after.stage === "out")) {
          send("allowance", { stage: after.stage, percent: after.percent, left: after.explanations_left, pool: after.pool || undefined, spread: after.spread || undefined, buy: !storeAppRequest(req) && !!accounts.topupButton?.(student.id) });
        }
        // E-pošta staršu ob vsakem odgovoru nad mejo (enkrat na obdobje za mejo, email_log): mejo lahko prestopi tudi
        // strošek zunaj tega odgovora (preverjanje, skeniranje), zato ne samo ob prehodu v tem odgovoru.
        if (after.stage === "low" || after.stage === "out") {
          accounts.billing?.allowanceMail(student.id, after.stage).catch?.((e) => console.error("[evklid] e-pošta o porabi:", e?.message));
        }
      }
      if (settingsTools.state.proposal) send("proposal", settingsTools.state.proposal);
      // Varnostni odgovor ob stiski ni splošen odgovor in v nešifriranem predpomnilniku ne sme ostati sled, da je bil kdo
      // v stiski (j 18. 11. 2026, pregled #846): ne ob flag=distress, ne ob zadetku lokalnega zaznavalnika ali pregleda B
      // (tudi poslanem oknu »nujno«). Na pregled B počakamo kot spodaj (največ do NUJNO_ROK_MS od začetka).
      const stiska = meta?.flag === "distress" || !!vrstaLokalno || nujnoPoslano || !!(await pocakajNujno());
      if (key && !cached && !fix && !checkNote && !stepNote && !claimFailed && !result.toolCalls && !settingsTools.state.used && result.stopReason === "end_turn" && result.text && !stiska) {
        // Drugim učencem gre odgovor šele po trojnem preverjanju (koda + dva AI pregleda, server/instruktor/verify.js).
        // null: ime učenca je ostalo v sklonjeni obliki (»Jakobu«), zato se odgovor ne shrani za druge (P3).
        // Model imena ne pozna več (oznaka {{IME}}): ime v odgovoru je beseda iz naloge (»Bor ima 3 elektrone«) ali
        // učenčevo lastno besedilo, zato odgovor gre v skupni predpomnilnik samo, ko ga maska ne bi spremenila (pregled #845).
        const g = genericAnswer(result.text, student.name);
        const generic = g === result.text ? g : null;
        const plain = stripMeta(result.text);
        const live = verifyLive();
        // Preverjanje dveh modelov plača aplikacija (dnevni znesek); brez prostora se odgovor ne shrani za druge.
        const vHold = generic !== null && live && !codeCheck(plain) ? verifyHold(text + plain) : null;
        if (generic !== null && !codeCheck(plain) && (!live || vHold)) {
          store.db.prepare("INSERT OR REPLACE INTO answer_cache (key, text, verified) VALUES (?, ?, ?)").run(key, generic, live ? 0 : 1);
          if (live) {
            settleLater(runVerify({ question: text, answer: plain }), (ok, reason) => {
              vHold.release();
              if (ok) store.db.prepare("UPDATE answer_cache SET verified = 1 WHERE key = ? AND text = ?").run(key, generic);
              else {
                store.db.prepare("DELETE FROM answer_cache WHERE key = ? AND text = ? AND verified = 0").run(key, generic);
                console.warn(`[evklid] odgovor ni shranjen za ponovno uporabo (razlog ${String(reason).length} znakov; besedilo ne gre v dnevnik, docs/varnost-podatkov.md)`);
              }
            });
          }
        }
      }
      if (result.stopReason === "refusal") {
        display = REFUSAL_TEXT;
        content = [{ type: "text", text: REFUSAL_TEXT }];
        meta = { subject: meta?.subject ?? student.settings.subject, topic: null, error: 0, mode: meta?.mode ?? null, flag: "unsafe" };
      }
      if (!display) display = "…";
      const opomba = actionNote(settingsTools.state.done);
      if (opomba) content = [...content, { type: "text", text: opomba }];
      // Gumb lekcije iz učbenika (P1-9, del B): pogoj kot za gumbe orodij v »done«.
      const toolsOk = result.stopReason !== "refusal" && !fix && (!meta || meta.flag === "none");
      const lessonOpen = toolsOk && lesson ? { kind: "lesson", id: lesson.id, title: lesson.name } : null;
      if (lessonOpen) content = [...content, { type: "text", text: lessonRecord(lesson) }];

      // Prikaz s pravim imenom, zgodovina za API (content) z oznako (server/varnost/ime-oznaka.js).
      display = withName(display, student.name);
      const assistantId = store.addMessage(conv.id, "assistant", content, display);
      // Način, v katerem je ta odgovor nastal (po morebitni spremembi z orodjem v tem odgovoru).
      const modeAfter = store.getStudent(student.id)?.settings?.solving_mode === "B" ? "B" : "A";
      if (conv.solving_mode !== modeAfter) store.db.prepare("UPDATE conversations SET solving_mode = ? WHERE id = ?").run(modeAfter, conv.id);
      // Kartice za ponavljanje iz odgovora (ne pri zavrnitvi in ne pri opozorilih).
      // Kartice so vidne šele po trojnem preverjanju; z napačnim računom se sploh ne shranijo.
      const parsedCards = result.stopReason !== "refusal" && !fix && !claimFailed && (!meta || meta.flag === "none") ? parseCards(result.text).filter((c) => !`${c.front}\n${c.back}`.includes(IME_OZNAKA)) : [];
      const cardsText = parsedCards.map((c) => `${c.front} → ${c.back}`).join("\n");
      const liveCards = verifyLive();
      // Kartice so vidne šele po preverjanju (plača aplikacija); brez prostora v dnevnem znesku se ne shranijo.
      const cHold = liveCards && parsedCards.length && !codeCheck(cardsText) ? verifyHold(text + cardsText) : null;
      const cards =
        parsedCards.length && !codeCheck(cardsText) && (!liveCards || cHold)
          ? store.cards.add(student.id, parsedCards, {
              conversationId: conv.id,
              topicId: conv.path_topic,
              subject: meta?.subject ?? student.settings.subject,
              topic: meta?.topic ?? (conv.path_topic ? getTopic(conv.path_topic)?.name : null),
              verified: !liveCards,
            })
          : [];
      if (cHold && !cards.length) cHold.release();
      if (cards.length && liveCards) {
        const ids = cards.map((c) => c.id);
        // Vsaka kartica dobi svojo sodbo (server/instruktor/verify.js): napačna se izbriše, pravilne ostanejo.
        const list = cards.map((c) => `${c.front} → ${c.back}`);
        settleLater(runVerify({ question: text, answer: list.join("\n"), kind: "cards", cards: list }), (ok, reason, v) => {
          cHold.release();
          const pass = Array.isArray(v?.cards) && v.cards.length === ids.length ? v.cards : ids.map(() => ok);
          store.cards.settle(ids.filter((_, i) => pass[i]), true);
          store.cards.settle(ids.filter((_, i) => !pass[i]), false);
          const lost = pass.filter((p) => !p).length;
          if (lost) console.warn(`[evklid] kartice niso shranjene (${lost} od ${ids.length}; razlog ne gre v dnevnik, docs/varnost-podatkov.md)`);
        });
      }
      // Nepreverjenih kartic učenec še ne vidi (tudi ne v obvestilu »dodane kartice«).
      if (cards.length && !liveCards) send("cards", { cards: cards.map((c) => ({ id: c.id, front: c.front })), due: store.cards.dueCount(student.id, student.settings.subject || null) });
      let eventId = null;
      if (meta) {
        // Tema učne poti: tema pogovora, sicer ime iz META, preslikano lokalno (šibke točke iz vseh virov).
        const topicId = meta.topic ? (conv.path_topic && getTopic(conv.path_topic) ? conv.path_topic : topicIdFor(student.settings, meta.subject, meta.topic)) : null;
        eventId = store.addEvent({ student_id: student.id, conversation_id: conv.id, message_id: assistantId, ...meta, topic_id: topicId });
        if (meta.done && conv.path_topic && progress.markMastered(student.id, conv.path_topic, "chat")) {
          send("mastered", { topic: getTopic(conv.path_topic)?.name, unlocked: knowledge.sync(student.id) });
        }
      } else if (!win) {
        console.warn(`[evklid] odgovor brez META (pogovor ${conv.id})`);
      }
      // Možnost A (j 10. 11.): inštruktor je označil stisko (flag=distress) → varnostni odgovor, če ga še ni.
      // Vrsta iz pregleda B, če ga je našel; sicer iz odgovora inštruktorja (samo 112 brez linije za pogovor →
      // zdravje ali nevarnost, sicer stiska; brez vsake številke blažje okno »pogovor«, j 10. 11.; EVKLID_NUJNO_BLAGO=0 ga izklopi).
      const vrstaB = await pocakajNujno();
      // Vrsta, izpeljana iz besedila inštruktorja (vrstaIzOdgovora), nikoli ni »nasilje«: o takem oknu staršu ne pišemo,
      // dobi ga samo skrbnik (pregled #1033: zloraba doma, pregled B nič ne najde, odgovor ima 112 in TOM → »stiska«).
      let samoSkrbniku = false;
      if (meta?.flag === "distress") {
        const okno = nujnoZa(vrstaB || vrstaIzOdgovora(stripMeta(result.text), nujnoStevilke(student.settings)), student.settings);
        // Mesto je že zasedlo pozno okno prejšnjega sporočila druge vrste: okno tega sporočila pride ob naslednjem odgovoru.
        if (nujnoPoslano && zaostalo && oknoVrsta === zaostalo.vrsta && okno?.vrsta && okno.vrsta !== oknoVrsta) poznaOkna.dodaj(student, { vrsta: okno.vrsta });
        else {
          const prej = nujnoPoslano;
          posljiNujno(okno);
          if (!prej && nujnoPoslano && !vrstaB) samoSkrbniku = true;
        }
      }
      oddajZaostalo(); // pozno okno prejšnjega sporočila pred blažjim oknom tega (server/instruktor/nujno.js)
      posljiNujno(blagoLokalno);
      // Oznaka stiske → e-mail skrbniku (brez vsebine in imena, največ en na 10 min), pri otroku pod 15 let tudi staršu
      // (server/instruktor/stiska-obvestilo.js). Ob vsakem varnostnem oknu tega odgovora (IN-14): oznaka inštruktorja, lokalni
      // zaznavalnik, pregled B, blažje ali pozno okno. Brez META se zapiše samostojna oznaka. Sinhrono zapiše vrsto,
      // pošta teče v ozadju; napaka nikoli ne ustavi odgovora učencu.
      if (meta?.flag === "distress" || nujnoVrsta) {
        try {
          if (eventId && meta?.flag !== "distress") store.markDistress(eventId);
          else if (!eventId) eventId = store.addEvent({ student_id: student.id, conversation_id: conv.id, message_id: assistantId, subject: null, topic: null, error: 0, mode: null, flag: "distress" });
        } catch (err) {
          console.warn(`[evklid] oznaka stiske ni zapisana (${err?.message || err})`);
        }
        stiskaObvestila?.nova(eventId, nujnoVrsta, samoSkrbniku ? null : student.id);
      }
      finished = true;
      send("done", {
        ...AI_JSON, // podporni metapodatki: besedilo je ustvarila AI (server/instruktor/ai-oznaka.js)
        id: assistantId,
        code: messageCode(assistantId),
        text: display,
        state: meta ? { subject: meta.subject, mode: meta.mode } : null,
        title: store.getConversation(conv.id).title,
        // Brez ponovnega gumba »Razloži podrobneje«, tudi če je odgovor pripravil hitri model.
        deep: deep || req.body?.deep === true,
        ai_out: aiOut || undefined,
        settings: settingsTools.state.used || undefined,
        full_offer: (meta?.mode === "A" && meta.flag === "none" && !meta.done && !settingsTools.state.used && fullOffer(conv.id)) || undefined,
        // Gumbi z izbirami (<<IZBIRE [...]>>): učenec tapne, odgovor se pošlje. Ne pri opozorilih in zavrnitvi.
        // Brez gumbov ob predlogu nastavitev: aplikacija pokaže svoj gumb za potrditev.
        choices: choicesOf(result.stopReason !== "refusal" && (!fix || keepChoices) && !settingsTools.state.proposal && (!meta || meta.flag === "none") ? result.text : "", student.name),
        // Gumbi za orodja aplikacije (<<ODPRI …>>, <<GRAF …>>, <<SKICA …>>; server/instruktor/odpri.js).
        open: toolsOk ? withLesson(await openOf(result.text, student, kontekstNote && req.body?.kontekst?.sourceType === "lab" ? String(req.body.kontekst.sourceId || "") : ""), lessonOpen) : undefined,
        cost_usd: Math.round(cost * 10000) / 10000,
      });
      res.end();
    } catch (err) {
      finished = true;
      // Klic, ki ga je učenec prekinil (zaprl aplikacijo, zaklenil telefon), je že plačan: delno porabo zapišemo
      // (server/instruktor/claude.js jo priloži napaki), vprašanje ostane šteto za dnevno mejo.
      const aborted = controller.signal.aborted;
      for (const u of [unlogged, err?.usage ? { model: err.model, usage: err.usage } : null]) {
        if (!u?.usage) continue;
        try {
          usage.log(student.id, u.model || answerModelOf(mode, deep), u.usage, "prekinjeno");
        } catch (e) {
          console.warn(`[evklid] zapis porabe ni uspel: ${e?.message || e}`);
        }
      }
      // Napaka strežnika ali API (ne prekinitev): vprašanje ne šteje, učenec lahko poskusi znova. Prav tako ne, če je
      // učenec povezavo prekinil še v vrsti za AI (model ni dobil nobenega klica), in ne, če je odgovor prekinil
      // strežnik ob zaustavitvi (objava): učenec vprašanje pošlje znova (porabljeni žetoni so zapisani zgoraj).
      const neplacano = !aborted || vVrsti || zaustavitev;
      if (neplacano) store.logQuestion(student.id, -1);
      // Neuspelo potezo odstranimo, da zgodovina ostane čista za ponovni poskus.
      store.db.prepare("DELETE FROM messages WHERE id = ?").run(userMsgId);
      // Prekinitev (plačan klic) ne vrne števca zaporednih prošenj: naslednji poskus ne gre spet brezplačno k Opusu.
      if (again && neplacano) store.db.prepare("UPDATE conversations SET deep = ? WHERE id = ?").run(conv.deep || 0, conv.id);
      if (zaustavitev) {
        if (!res.writableEnded && !res.destroyed) {
          oddajZaostalo();
          send("error", { error: POSODOBITEV_TEXT, posodobitev: true, nujno: nujnoPoslano ? undefined : nujnoZa(lokalnaVrsta(text), student.settings) || undefined });
        }
      } else if (!controller.signal.aborted) {
        console.error("[evklid] napaka pri klicu modela:", err?.status ?? "", err?.message ?? err);
        if (/dobroimetja/.test(apiErrorCode(err) || "")) usage.markCreditOut();
        // Ob napaki AI ostane lokalni zaznavalnik (če varnostni odgovor še ni bil poslan).
        // Pregled B (če teče) ima še do NUJNO_ROK_MS od začetka; njegov zadetek gre kot dogodek »nujno« pred napako.
        await pocakajNujno();
        oddajZaostalo(); // čakajoče pozno okno prejšnjega sporočila gre kot dogodek »nujno« pred napako
        send("error", { error: errorText(err), nujno: nujnoPoslano ? undefined : nujnoZa(lokalnaVrsta(text), student.settings) || undefined });
      }
      res.end();
    } finally {
      tokovi.delete(tok);
      mestoAi?.sprosti();
      busy.delete(conv.id);
      hold.release();
    }
  });

  // --- učne poti ---
  app.get("/api/paths", (req, res) =>
    // Tekmovalne poti so v svojem razdelku (zavihek Tekmovanja), ne na učni poti.
    res.json(
      req.query.program
        ? listProgramPaths(String(req.query.program))
        : listPaths(req.query.subject, String(req.query.system || "SI")).filter((p) => p.school !== "TEK"),
    ),
  );
  app.get("/api/programs", (req, res) => res.json(listPrograms()));
  app.get("/api/students/:id/path", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const key = req.query.key || pathKeyFor(s.settings);
    const view = key && progress.pathView(s.id, key);
    if (!view) return res.json({ key: null, message: "Za to raven še ni učne poti." });
    const danes = s.settings.goal === "matura" && key === pathKeyFor(s.settings) ? danesMatura(s, view) : null;
    res.json({ ...view, label: pathLabelFor(key, s.settings.school_system), defaultKey: pathKeyFor(s.settings), xp: progress.xpSummary(s.id), ...(danes ? { danes } : {}) });
  });
  // Kartica »Danes« na Učni poti za cilj matura (j, 20. 11. 2026, public/zacetna.js heroHtml): najprej ponavljanje, kar je
  // na vrsti, nato najšibkejša tema mature med temami, ki jih je učenec že vadil (examReadiness.weakestTried; id teme, ki
  // jo je začel, osnovne na Učni poti ali izpitne, AUDIT-137: po prvi nalogi gumb ne odpre druge teme z istim imenom). Dokler ni
  // vadil nobene, tema, ki je na Učni poti na vrsti (view.next, ista kot Današnji trening in »Naslednja«), ne prva tema
  // kataloga (j, kartica 21. 11. 2026: »Topic from the learning path«).
  // Minute: 1,5 minute na nalogo (Današnji trening: 10 nalog ≈ 15 minut). odsoten: dni od zadnje naloge (0 = danes ali še nobene).
  const danesMatura = (s, view) => {
    const exKey = examKeyFor(s.settings);
    const r = isExamPath(exKey) ? progress.examReadiness(s.id, exKey, examRaven(exKey, s.settings)) : null;
    const w = r?.weakestTried || view.next || r?.weakest?.[0];
    const naloge = Math.min(view.dueCount * RULES.reviewPerTopic, RULES.reviewSessionMax);
    const zadnji = store.db.prepare("SELECT CAST(julianday(date('now')) - julianday(MAX(date(created_at))) AS INTEGER) AS d FROM tasks WHERE student_id = ?").get(s.id)?.d;
    return {
      due: view.dueCount,
      review: naloge,
      next: w ? { id: w.id, name: w.name } : null,
      minutes: Math.max(5, Math.round((naloge || RULES.dailyTasks) * 1.5)),
      odsoten: zadnji ?? 0,
    };
  };
  app.get("/api/topic", (req, res) => {
    const t = getTopic(req.query.id);
    if (!t) return res.status(404).json({ error: "Tema ne obstaja." });
    // lang: jezik vmesnika (indijski izpiti imajo imena tem tudi v hindijščini).
    const lang = String(req.query.lang || (contentLanguage(req.get(GLAVA_JEZIKA) || "sl") === "en" ? "en" : ""));
    const topic = localizeExamTopic({ ...localTopic(t, uiLanguage(lang)), pathLabel: potPrikaza(getPath(t.path).label, contentLanguage(lang), t.subject) }, taskLanguage(lang));
    const vsebina = contentLanguage(lang);
    // symbols: oznake lekcije, da so črke v razlagi in »Bistvu« klikljive s pomenom iz lekcije.
    res.json({ ...topic, subject: t.subject, explanation: explanationFor(t.id, vsebina) || lessonExplanation(t.id, vsebina), symbols: lessonSymbols(t.id, vsebina) });
  });
  // --- učbenik ---
  const systemOf = (req) => String(req.query.system || "SI");
  const jezikVsebine = (req, s = null) => contentLanguage(String(req.query.lang || req.get(GLAVA_JEZIKA) || s?.settings?.language || "sl")); // ?lang=, sicer glava X-Evklid-Jezik, jezik učenca, slovenščina
  app.get("/api/textbook/books", (req, res) => res.json(listBooks({ program: req.query.program ? String(req.query.program) : null, system: systemOf(req), lang: jezikVsebine(req) })));
  app.get("/api/textbook/toc", (req, res) => {
    if (req.query.book) {
      const book = bookView(String(req.query.book), systemOf(req), jezikVsebine(req));
      return book ? res.json(book) : res.status(404).json({ error: "Učbenik ne obstaja." });
    }
    const toc = tocView(String(req.query.path || ""), jezikVsebine(req));
    if (!toc) return res.status(404).json({ error: "Učna pot ne obstaja." });
    res.json(toc);
  });
  // Lekcija brez učenčevih polj (besedilo je za vse): kopija za branje brez povezave (public/sw.js shrani to pot,
  // osebne /api/students/:id/lesson pa ne, P7). Brez interaktivnega dela, ponudb in testa predznanja.
  app.get("/api/lesson", (req, res) => {
    const view = viewForClient(lessonView(String(req.query.id || ""), jezikVsebine(req)), legacyClient(req));
    res.vary("x-app-kviz");
    if (!view) return res.status(404).json({ error: "Tema ne obstaja." });
    const labels = view.lesson ? oznakeLekcije(view.id, { lang: jezikVsebine(req) }) : null; // poštene oznake (N-03); staro stanje nikoli močnejše (stari odjemalci)
    if (view.lesson) view.lesson = { ...view.lesson, status: stanjeZaStare(view.lesson.status, labels) };
    res.json({ ...view, labels, interactive: false, pretest_due: false, locked: { demo: view.demo?.title || null }, demos: [], demo: null, offline_copy: true });
  });
  // Lekcija za učenca. Interaktivni del (poskusi, simulacije, sprotno preverjanje)
  // je v plačljivem paketu in preizkusu; besedilo je za vse (tudi kot PDF).
  app.get("/api/students/:id/lesson", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    // Stara nameščena aplikacija dobi vprašanja »Preveri se« samo z izbiro (server/vsebina/textbook.js, legacyClient).
    const view = viewForClient(lessonView(String(req.query.id || ""), jezikVsebine(req, s)), legacyClient(req));
    res.vary("x-app-kviz");
    if (!view) return res.status(404).json({ error: "Tema ne obstaja." });
    if (view.lesson) view.labels = oznakeLekcije(view.id, { lang: jezikVsebine(req, s) }); // poštene oznake (N-03, server/vsebina/oznake-vsebine.js)
    if (view.lesson) view.lesson = { ...view.lesson, status: stanjeZaStare(view.lesson.status, view.labels) }; // stari odjemalci
    const interactive = !accounts || accounts.lessonInteractive(s.id, view.id);
    // Nova tema z nalogami: na začetku lekcije povabilo na test predznanja.
    const st = progress.state(s.id, view.id);
    const pretest_due = !!view.practice && st.status === "new" && st.pretest == null;
    if (interactive) return res.json({ ...view, interactive: true, pretest_due });
    res.json({
      ...view,
      pretest_due,
      interactive: false,
      // Pravila ponudb (server/placila/ponudbe.js): gumb »Poglej pakete« le, ko ponudba s ceno sme biti prikazana.
      offers: accounts.offersFor(s.id),
      locked: { demo: view.demo?.title || null },
      demos: [],
      demo: null,
    });
  });
  // Referenčni material fakultetnih predmetov (prosto dostopni zunanji viri; za vse, brez stroškov).
  app.get("/api/references", (req, res) => {
    if (req.query.program) {
      const r = programReferences(String(req.query.program), jezikVsebine(req));
      return r ? res.json(r) : res.status(404).json({ error: "Študijski program ne obstaja." });
    }
    const key = String(req.query.course || "");
    const p = key.startsWith("UNI-") ? getPath(key) : null;
    if (!p) return res.status(404).json({ error: "Predmet ne obstaja." });
    res.json(((lang) => ({ key, label: potPrikaza(p.label, lang), themes: themesFor(key, lang), items: referencesFor(key, lang) }))(jezikVsebine(req)));
  });
  // Formule in konstante predmeta (za orodja ob kalkulatorju), npr. ?book=KEM-OS
  app.get("/api/formulas", (req, res) => {
    const key = String(req.query.book || "");
    const sheet = /^[A-Z]{3}-(OS|SS|TEK|UNI)$/.test(key) ? formulaSheetSections(key, jezikVsebine(req)) : null;
    if (!sheet) return res.status(404).json({ error: "Zbirke formul ni." });
    res.vary(GLAVA_JEZIKA).set("Cache-Control", "public, max-age=3600").json({ key, md: sheet.md, sections: sheet.sections });
  });
  app.get("/api/textbook/search", (req, res) => {
    const subject = /^[A-Z]{2,6}$/.test(req.query.subject || "") ? req.query.subject : undefined;
    res.json(searchTextbook(String(req.query.q || "").slice(0, 100), { subject, system: systemOf(req), lang: jezikVsebine(req) }));
  });
  app.post("/api/students/:id/topic-status", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const { topic_id, status } = req.body || {};
    if (!getTopic(topic_id) || !["new", "learning", "mastered"].includes(status)) return res.status(400).json({ error: "Napačni podatki." });
    progress.setStatus(s.id, topic_id, status);
    res.json({ ok: true });
  });

  // --- vadnica ---
  app.post("/api/students/:id/practice/next", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const out = progress.nextPractice(s.id, req.body?.topic_id, { vnaprej: req.body?.vnaprej === true });
    if (!out) return res.status(400).json({ error: "Za to temo še ni vaj." });
    res.json(out);
  });
  // Lahki način: paket nalog za vaje brez povezave in kasnejša sinhronizacija odgovorov.
  app.get("/api/students/:id/offline-pack", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const key = getPath(String(req.query.path || "")) ? String(req.query.path) : pathKeyFor(s.settings);
    const pack = key && progress.offlinePack(s.id, key);
    if (!pack) return res.status(404).json({ error: "Za to raven še ni učne poti." });
    if (pack.limited) return res.status(429).json({ error: "Danes je bilo prenesenih že dovolj paketov vaj. Poskusi jutri." });
    res.json({ ...pack, view: { ...pack.view, label: pathLabelFor(key, s.settings.school_system) } });
  });
  app.post("/api/students/:id/offline-sync", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const results = Array.isArray(req.body?.results) ? req.body.results : [];
    res.json({ ...progress.offlineSync(s.id, results), xp: progress.xpSummary(s.id) });
  });
  // Predmet snovi pod gumbi učne poti: predmet izbrane poti (fakulteta: predmet), sicer predmet iz profila.
  const subjectFor = (s, key) => getPath(String(key || ""))?.subject || s.settings.subject || null;
  app.post("/api/students/:id/review", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const out = progress.startReview(s.id, { quick: !!req.body?.quick, subject: subjectFor(s, req.body?.path) });
    if (!out) return res.json({ finished: true, empty: true });
    res.json(out);
  });
  // Načini učenja: nova snov, ponavljanje, priprava na test, dnevni trening.
  app.get("/api/students/:id/modes", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    // Priprava na test sledi najbližjemu testu iz urnika (če je učenec ni nastavil sam).
    syncTestPlan(progress, s.id, scheduleView(schedules.get(s.id), s.settings));
    const key = getPath(String(req.query.path || "")) ? String(req.query.path) : pathKeyFor(s.settings);
    res.json({ ...progress.modes(s.id, key), cardsDue: store.cards.dueCount(s.id, subjectFor(s, key)) });
  });

  // »Moje napake« (Evklid 2.0, faza 2, server/napredek/moje-napake.js): stikalo EVKLID_MOJE_NAPAKE, privzeto izklopljeno.
  app.get("/api/students/:id/moje-napake", (req, res) => {
    if (!mojeNapakeOn()) return res.status(404).json({ error: "Ni na voljo." });
    const s = loadStudent(req, res);
    if (!s) return;
    const topicId = req.query.topic ? String(req.query.topic) : null;
    if (topicId && !getTopic(topicId)) return res.json({ napake: [], naVrsti: 0, skupaj: 0 });
    res.json(mojeNapake(progress, s.id, { topicId }));
  });

  // Skupna fasada znanja (Evklid 2.0, faza 2, server/napredek/znanje.js): stikalo EVKLID_ZNANJE, privzeto izklopljeno.
  app.get("/api/students/:id/znanje", (req, res) => {
    if (!znanjeOn()) return res.status(404).json({ error: "Ni na voljo." });
    const s = loadStudent(req, res);
    if (!s) return;
    const subject = /^[A-Z]{2,4}$/.test(String(req.query.subject || "")) ? String(req.query.subject) : null;
    res.json(znanjeTeme(store, progress, s, { subject }));
  });

  // --- kartice za ponavljanje ---
  const cardId = (req) => intParam(req.params.cardId);
  app.get("/api/students/:id/flashcards", (req, res) => {
    const s = loadStudent(req, res);
    if (s) res.json(store.cards.list(s.id, subjectFor(s, req.query.path)));
  });
  app.post("/api/students/:id/flashcards", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const front = typeof req.body?.front === "string" ? req.body.front : "";
    const back = typeof req.body?.back === "string" ? req.body.back : "";
    if (!front.trim() || !back.trim()) return res.status(400).json({ error: "Kartica potrebuje vprašanje in odgovor." });
    // Kartica iz napake v zvezku (ideja 19, public/zvezek/zvezek.js): svoj vir, sklop »Zvezek« (brez imena zvezka).
    const izZvezka = req.body?.source === "zvezek";
    // sklop »Zvezek« brez imena zvezka (topic ni šifriran; pregled #1401): starejši odjemalec pošlje »Zvezek: <ime>«
    const topic = izZvezka && typeof req.body?.topic === "string" ? req.body.topic.replace(/[\u0000-\u001f\u007f]/g, " ").split(": ")[0].trim().slice(0, 80) : null;
    // sklop iz zvezka: neprazno ime, ne rezervirani ključ sklopov (public/kartice-sklopi.js »__own«, »__other«)
    if (izZvezka && (!topic || topic.startsWith("__"))) return res.status(400).json({ error: "Kartica iz zvezka potrebuje ime sklopa." });
    const [card] = store.cards.add(s.id, [{ front, back }], { source: izZvezka ? "zvezek" : "own", topic, subject: subjectFor(s, req.body?.path) });
    if (!card) return res.status(409).json({ error: "Kartico s tem vprašanjem že imaš." });
    res.status(201).json(card);
  });
  app.put("/api/students/:id/flashcards/:cardId", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const r = store.cards.update(s.id, cardId(req), { front: req.body?.front, back: req.body?.back });
    if (!r) return res.status(404).json({ error: "Kartica ne obstaja." });
    if (r.error === "empty") return res.status(400).json({ error: "Kartica potrebuje vprašanje in odgovor." });
    if (r.error === "duplicate") return res.status(409).json({ error: "Kartico s tem vprašanjem že imaš." });
    res.json(r);
  });
  app.delete("/api/students/:id/flashcards/:cardId", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    if (!store.cards.remove(s.id, cardId(req))) return res.status(404).json({ error: "Kartica ne obstaja." });
    res.json({ ok: true });
  });
  app.post("/api/students/:id/flashcards/:cardId/review", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const before = store.cards.get(s.id, cardId(req));
    const c = store.cards.review(s.id, cardId(req), req.body?.ok === true, req.body?.reviews);
    if (!c) return res.status(404).json({ error: "Kartica ne obstaja." });
    // Šibke točke: »še ne znam« je napaka pri temi kartice (tema poti ali ime iz klepeta, preslikano lokalno).
    // Šteje le prva ocena kartice na dan, napaka pa le pri kartici, ki jo je učenec že znal (nova kartica,
    // ki se je šele uči in se mu v isti seji ponovi, ni šibka točka).
    const ok = req.body?.ok === true;
    if (!c.stale && (ok || before?.box >= 1) && firstTime(store.db, s.id, `C|${c.id}|${new Date().toISOString().slice(0, 10)}`)) {
      const topicId = c.topic_id && getTopic(c.topic_id) ? c.topic_id : topicIdFor(s.settings, c.subject, c.topic);
      recordSkill(store.db, s.id, { source: "cards", topicId, subject: c.subject, topic: c.topic, n: 1, wrong: ok ? 0 : 1 });
    }
    res.json({ card: c, due: store.cards.dueCount(s.id, subjectFor(s, req.body?.path)) });
  });
  app.post("/api/students/:id/daily", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const key = getPath(String(req.body?.path || "")) ? String(req.body.path) : pathKeyFor(s.settings);
    const out = progress.startDaily(s.id, key);
    if (!out) return res.json({ finished: true, empty: true });
    res.json(out);
  });
  app.post("/api/students/:id/unit-practice", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const out = progress.startUnit(s.id, String(req.body?.path || ""), Number(req.body?.unit));
    if (!out) return res.status(400).json({ error: "Ta sklop nima vaj." });
    res.json(out);
  });
  // --- tekmovanja: samo težje naloge v slogu tekmovanj ---
  app.get("/api/students/:id/competition", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const defaultKey = competitionKeyFor(s.settings);
    const key = isCompetitionPath(req.query.key) ? String(req.query.key) : defaultKey;
    if (!key) return res.json({ key: null, message: "Tekmovanja so na voljo za osnovno in srednjo šolo." });
    res.json({
      ...competitionInfo(key),
      ...progress.pathView(s.id, key, schoolYear(s.settings)),
      defaultKey,
      history: progress.contestHistory(s.id, key),
      openContest: progress.openContest(s.id, key),
    });
  });
  // --- priprave na izpite (SAT, gaokao, JEE, NEET, CBSE): trening in poskusni izpit gresta
  // prek /competition-training in /contest (isti mehanizem kot pri tekmovanjih) ---
  app.get("/api/students/:id/exams", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const defaultKey = examKeyFor(s.settings);
    const key = isExamPath(req.query.key) ? String(req.query.key) : examKeyFor(s.settings, String(req.query.exam || "")) || defaultKey;
    if (!key) return res.json({ key: null });
    const lang = taskLanguage(s.settings.language);
    const raven = examRaven(key, s.settings, String(req.query.raven || ""));
    const info = examInfo(key, s.settings.school_system, lang);
    res.json({
      ...info,
      ...localizeExamView(progress.pathView(s.id, key, null, raven), lang),
      defaultKey,
      defaultExam: examOf(defaultKey),
      history: progress.contestHistory(s.id, key),
      openContest: progress.openContest(s.id, key),
      readiness: progress.examReadiness(s.id, key, raven),
      raven,
      // Poskusne pole (server/izpiti/poskusna-pola.js): zadnji rezultati za ta izpit in predmet.
      sims: simHistory(store.db, s.id, info.exam, info.subject),
    });
  });
  // Pretekle pole NPZ in mature: samo povezave na ric.si (server/izpiti/exam-papers-si.js), brez besedila pol.
  app.get("/api/exam-papers", (_req, res) => {
    res.set("Cache-Control", "public, max-age=3600");
    // ours: naša pola v istem slogu (content/exam-papers, server/izpiti/our-papers.js) obstaja.
    const ours = ourPaperIds();
    res.json({ source: PAPERS_SOURCE, papers: ours.size ? PAPERS_SI.map((e) => (ours.has(e.id) ? { ...e, ours: true } : e)) : PAPERS_SI });
  });
  // Naša pola (naloge Evklida z zgradbo izvirne pole, z rešitvami in razlagami).
  app.get("/api/exam-papers/ours/:id", (req, res) => {
    const paper = loadOurPaper(req.params.id, jezikVsebine(req));
    if (!paper) return res.status(404).json({ error: "Te pole še ni." });
    res.vary(GLAVA_JEZIKA).set("Cache-Control", "public, max-age=3600");
    res.json({ ...paper, labels: oznakePole(req.params.id) });
  });
  app.post("/api/students/:id/competition-training", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const path = String(req.body?.path || "");
    const out = progress.startCompetition(s.id, path, schoolYear(s.settings), examRaven(path, s.settings, req.body?.raven));
    if (!out) return res.status(400).json({ error: "Za to tekmovanje še ni nalog." });
    res.json(out);
  });
  app.post("/api/students/:id/contest", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const path = String(req.body?.path || "");
    const out = progress.startContest(s.id, path, schoolYear(s.settings), examRaven(path, s.settings, req.body?.raven));
    if (!out) return res.status(400).json({ error: "Za to tekmovanje še ni nalog." });
    res.json(out);
  });
  app.post("/api/students/:id/contest/finish", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const sess = progress.getSession(String(req.body?.sessionId || ""));
    if (!sess || sess.student_id !== s.id || sess.kind !== "contest") return res.status(404).json({ error: "Tekmovanje ne obstaja." });
    // Natipkan, še neoddan odgovor trenutne naloge (taskId, answer) se zapiše pred koncem (AUDIT-136, public/vadnica.js).
    res.json({ contest: progress.finishContestWithAnswer(sess, Number(req.body?.taskId), req.body?.answer) });
  });

  app.get("/api/students/:id/test-plan", (req, res) => {
    const s = loadStudent(req, res);
    if (s) res.json({ plan: progress.testPlan(s.id) });
  });
  app.post("/api/students/:id/test-plan", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const plan = progress.setTestPlan(s.id, String(req.body?.path || ""), req.body?.units, req.body?.date);
    if (!plan) return res.status(400).json({ error: "Izberi vsaj en sklop in datum testa." });
    res.json({ plan });
  });
  app.delete("/api/students/:id/test-plan", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    progress.clearTestPlan(s.id);
    res.json({ ok: true });
  });
  app.post("/api/students/:id/test-prep", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const out = progress.startTest(s.id);
    if (!out) return res.status(400).json({ error: "Najprej nastavi pripravo na test (sklopi z vajami in datum)." });
    res.json(out);
  });
  // Začetni test predznanja teme (ob odprtju nove teme).
  app.post("/api/students/:id/pretest", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    res.json(progress.startPretest(s.id, String(req.body?.topic_id || "")));
  });
  app.post("/api/students/:id/placement", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const out = progress.startPlacement(s.id, req.body?.path, Number(req.body?.unit));
    if (!out) return res.status(400).json({ error: "Za ta sklop ni preizkusa znanja." });
    res.json(out);
  });
  app.post("/api/students/:id/tasks/:taskId/answer", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const out = progress.answer(s.id, intParam(req.params.taskId), req.body?.answer, { attempt: req.body?.attempt });
    if (out.error) return res.status(400).json(out);
    try {
      notePathActivity(store.db, s.id); // merjenje v pilotu: vrnitev na pot po igri (server/igre/games.js)
    } catch {}
    // Nova obvladana tema ali stopnja učnega passa odklene predmete v zbirkah.
    if (out.xp?.gained > 0 || out.placement?.passed || out.mastered) {
      const unlocked = knowledge.sync(s.id);
      if (unlocked.length) out.unlocked = unlocked;
    }
    res.json(out);
  });
  // Postopni namigi pred odgovorom (podatki → formula → prvi korak).
  app.post("/api/students/:id/tasks/:taskId/hint", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const out = progress.hint(s.id, intParam(req.params.taskId), req.body?.step);
    if (out.error) return res.status(400).json(out);
    res.json(out);
  });
  // Poskusno tekmovanje: preskoči nalogo (0 točk).
  app.post("/api/students/:id/tasks/:taskId/skip", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const out = progress.skipContestTask(s.id, intParam(req.params.taskId));
    if (out.error) return res.status(400).json(out);
    res.json(out);
  });
  // Branje odgovora, napisanega s prstom/miško. Vrne prepis, ki ga učenec potrdi.
  app.post("/api/students/:id/tasks/:taskId/read", async (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const t = progress.getTask(intParam(req.params.taskId));
    if (!t || t.student_id !== s.id) return res.status(404).json({ error: "Naloga ne obstaja." });
    const m = /^data:(image\/(?:png|jpeg|webp));base64,(.+)$/.exec(String(req.body?.image || ""));
    if (!m || m[2].length > 2 * 1024 * 1024) return res.status(400).json({ error: "Slika zapisa manjka ali je prevelika." });
    const blocked = usage.blockInfo(s.id);
    if (blocked) return res.status(429).json(blocked);
    // Trda meja AI (server/poraba/meje-ai.js): branje zapisa (slika, do 200 izhodnih žetonov) pod mejo profila.
    const hold = usage.guard(s.id, imageCallReserveUsd(OCR_MODEL, 200, 1, 2000));
    if (!hold) return res.status(429).json(usage.guardBlock(s.id));
    try {
      const a = t.payload.answer || {};
      const out = await readFn({ imageBase64: m[2], mediaType: m[1], answerType: a.type, withUnit: !!a.unit });
      if (out.mock) return res.json({ text: null, message: "Branje rokopisa trenutno ne deluje. Odgovor vpiši s tipkami." });
      if (out.usage) usage.log(s.id, out.model, out.usage, "ocr");
      res.json({ text: out.text, message: out.text ? null : "Zapisa nisem uspel prebrati. Poskusi pisati večje ali uporabi tipke." });
    } catch (err) {
      console.error("[evklid] branje rokopisa:", err?.message || err);
      res.status(502).json({ error: errorText(err, "Branje zapisa trenutno ne deluje. Odgovor vpiši s tipkami.") });
    } finally {
      hold.release();
    }
  });
  // Okno »Piši« znanstvenega kalkulatorja (public/graph/pisi.js): prepis ročno napisanega izraza v vnos kalkulatorja.
  // Enake meje kot branje odgovora pri nalogi (blokada, trda meja AI na profil); odjemalec bere le po premoru pisanja.
  const CALC_READ_MAX = 30;
  const calcReads = new Map(); // id učenca → časi branj v zadnji minuti
  app.post("/api/students/:id/calc/read", async (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const m = /^data:(image\/(?:png|jpeg|webp));base64,(.+)$/.exec(String(req.body?.image || ""));
    if (!m || m[2].length > 2 * 1024 * 1024) return res.status(400).json({ error: "Slika zapisa manjka ali je prevelika." });
    const blocked = usage.blockInfo(s.id);
    if (blocked) return res.status(429).json(blocked);
    // odjemalec bere le po premoru; več kot CALC_READ_MAX branj v minuti je zanka ali zloraba
    const now = Date.now();
    for (const [id, ts] of calcReads) if (now - ts[ts.length - 1] >= 60_000) calcReads.delete(id); // stari vnosi ne rastejo
    const recent = (calcReads.get(s.id) || []).filter((x) => now - x < 60_000);
    if (recent.length >= CALC_READ_MAX) return res.status(429).json({ error: "Preveč branj pisave v kratkem času. Počakaj minuto ali uporabi tipke." });
    recent.push(now);
    calcReads.set(s.id, recent);
    const hold = usage.guard(s.id, imageCallReserveUsd(OCR_MODEL, 200, 1, 2000));
    if (!hold) return res.status(429).json(usage.guardBlock(s.id));
    try {
      const out = await readCalcFn({ imageBase64: m[2], mediaType: m[1], comma: req.body?.comma !== false });
      if (out.mock) return res.json({ text: null, message: "Branje pisave trenutno ne deluje. Uporabi tipke." });
      if (out.usage) usage.log(s.id, out.model, out.usage, "ocr");
      res.json({ text: out.text, message: out.text ? null : "Zapisa nisem uspel prebrati. Poskusi pisati večje ali uporabi tipke." });
    } catch (err) {
      console.error("[evklid] branje pisave v kalkulatorju:", err?.message || err);
      res.status(502).json({ error: errorText(err, "Branje pisave trenutno ne deluje. Uporabi tipke.") });
    } finally {
      hold.release();
    }
  });
  // »Vprašaj Evklida«: odpre pogovor z nalogo in učenčevim odgovorom.
  app.post("/api/students/:id/tasks/:taskId/help", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const t = progress.getTask(intParam(req.params.taskId));
    if (!t || t.student_id !== s.id) return res.status(404).json({ error: "Naloga ne obstaja." });
    // Preizkus, tekmovanje, test predznanja: dokler naloga ni oddana, ni pomoči (kot pri namigih, progress.hint).
    if (oddajaOdprta(t)) return res.status(400).json({ error: "Pri tej nalogi je pomoč na voljo, ko jo oddaš." });
    const conv = store.createConversation(s.id, { pathTopic: t.topic_id, title: `Naloga: ${getTopic(t.topic_id)?.name ?? "vadnica"}` });
    // kind: brez = pomoč ob napačnem odgovoru; »explain« = razlaga naloge; »review« = pregled rezultata in postopka.
    const kind = ["explain", "review"].includes(req.body?.kind) ? req.body.kind : null;
    const work = typeof req.body?.work === "string" ? req.body.work.trim().slice(0, 2000) : "";
    // Pri izbiri besedilo izbrane možnosti, ne indeks (sicer model bere »3« kot vrednost; meritev poti Vadnice 26. 11.).
    const text = besediloPomoci({ kind, naloga: t.payload.text, odgovor: t.last_answer != null ? odgovorVSporocilu(t.payload, t.last_answer) : null, reseno: t.solved, imaOdgovor: !!t.last_answer, delo: work }, contentLanguage(s.settings.language));
    helpTasks.set(conv.id, { text: text.trim().slice(0, MAX_TEXT), task: t, kind, work });
    // Pomoč pred pravilnim odgovorom (tudi »Razloži nalogo«) pomeni rešeno s pomočjo, ne samostojno (poseg 2, 26. 11.).
    if (!t.solved) progress.markHelped(s.id, t.id);
    if (helpTasks.size > 500) helpTasks.delete(helpTasks.keys().next().value);
    res.json({ conversation: conv, text });
  });

  // --- XP in lestvica ---
  app.get("/api/students/:id/xp", (req, res) => {
    const s = loadStudent(req, res);
    // Samo XP tega profila. Lestvice z drugimi učenci so v ligah, razredih in skupinah (server/igre/leagues.js),
    // in tam samo z vzdevki; imen in id-jev drugih profilov ta pot nikoli ne vrne (test/varnost/zasebnost-imena.test.js).
    if (s) res.json(progress.xpSummary(s.id));
  });

  // --- tedenske lige, razredi in skupine prijateljev ---
  const avatars = new Avatars(store.db);
  const leagues = mountLeagues(app, store, { loadStudent });
  mountSchools(app, store, { loadStudent, leagues, accounts: !!accounts }); // šole, učitelji, licence, razredne naloge
  mountPilot(app, store, { accounts: !!accounts, isLocalRequest }); // merjenje v pilotu (skrbnik)
  mountOpinions(app, store, { loadStudent, accounts: !!accounts, isLocalRequest }); // mnenja članov pilota (zvezdice, objava samo z dovoljenjem)
  mountPilotTasks(app, store, {
    loadStudent,
    progress,
    accounts: !!accounts,
    owner: accounts || null, // potrditev z geslom računa, zaklep profila (server/accounts/index.js)
    isLocalRequest,
  }); // naloge za člane pilota (Jaz → Pomagaj izboljšati Evklid)
  // Rast in vračanje (skrbnik): viri, prva naloga, vrnitev po 1 in 7 dneh; profili skrbnika se ne štejejo.
  const adminEmails = emailList(process.env.EVKLID_ADMIN_EMAILS); // isti razčlenjevalnik kot meja lastnika
  mountRast(app, store, { accounts: !!accounts, isLocalRequest, adminEmails });
  mountRacunStatistika(app, store, { accounts: !!accounts, isLocalRequest, skipKv: SKIP_KV }); // števca preverjanja s kodo (izidi popravka, preskočeni pregledi)
  mountOdpiranje(app, store, { loadStudent, accounts: !!accounts, isLocalRequest, adminEmails }); // B2: odpiranje delov aplikacije (pilot)
  mountAnketa(app, store, { loadStudent, accounts: accounts || null, isLocalRequest, adminEmails }); // B3: anketa po 7 dneh (pilot)
  mountSchoolOrders(app, store, { accounts: !!accounts, isLocalRequest }); // naročila šol in predračun (skrbnik)
  mountGradiva(app, store, { loadStudent, accounts, leagues }); // povzetek na eni strani, zvočni povzetek, delovni listi
  mountKviz(app, store, { loadStudent, leagues }); // kviz v živo za razred
  mountSkillChecks(app, store, { loadStudent }); // šibke točke: »Preveri se« v učbeniku in naše pole
  mountPoskusnaPola(app, store, { loadStudent }); // poskusni izpit na naši poli (čas, točkovnik, rezultat po temah)
  mountGraphs(app, store, { loadStudent });
  mountGames(app, store, { loadStudent, progress, avatars, knowledge });
  mountDailyPuzzle(app, store, { loadStudent, leagues, ...(opts.dailyNow ? { now: opts.dailyNow } : {}) }); // dnevna uganka in lestvica po času
  mountLab(app, { loadStudent, accounts, db: store.db, isAdmin: (req) => (accounts ? !!req.parent?.is_admin : isLocalRequest(req)) }); // virtualni laboratorij: vsi poskusi, zaklep kot v učbeniku, štetje uporabe
  mountAvatar(app, avatars, { loadStudent, trendsFile: opts.trendsFile ?? null });
  mountKnowledge(app, knowledge, { loadStudent, avatars });
  mountClassShowcase(app, store.db, { loadStudent, leagues, knowledge }); // vitrina v razredu (opt-in, server/igre/vitrina.js)
  mountCorner(app, store, { loadStudent, fetchFn: opts.newsFetch, offline: opts.newsOffline });
  mountSchedule(app, store, { loadStudent, progress, usage, schedules, photoFn: opts.schedulePhotoFn, fetchFn: opts.fetchFn, lookup: opts.lookup, modelCapFor: (id) => accounts?.modelCapFor?.(id) ?? null });
  mountScan(app, { loadStudent, usage, readFn: opts.scanReadFn, solveFn: opts.scanSolveFn, readTaskFn: opts.scanReadTaskFn, dailyBlock: (id) => accounts?.dailyBlock?.(id), chatOff });
  ustno = mountUstno(app, store, { loadStudent, usage, progress, accounts, createFn: opts.ustnoFn, glasFn: opts.glasFn }); // ustno spraševanje »Vprašaj me« (server/orodja/ustno.js)
  // Uči se iz svojih zapiskov (korak 1): meja strani po paketu, vsak klic skozi trdo mejo AI.
  // Zvezek (server/zvezek.js): samo računi s potrjenim e-naslovom (vsi ob EVKLID_ZVEZEK_VSEM=1, sicer seznam EVKLID_ZVEZEK_EMAILS), za ostale poti ne obstajajo.
  mountZvezek(app, store, { loadStudent, usage, accounts, ...(opts.zvezekNamigFn ? { namigFn: opts.zvezekNamigFn } : {}), ...(opts.zvezekSkicaFn ? { skicaFn: opts.zvezekSkicaFn } : {}), ...(opts.zvezekPrepisFn ? { prepisFn: opts.zvezekPrepisFn } : {}), ...(opts.zvezekCrkovanjeFn ? { crkovanjeFn: opts.zvezekCrkovanjeFn } : {}) });
  mountZapiski(app, store, { loadStudent, usage, rightsFor: opts.zapiskiRights || accounts?.rightsFor || null, readFn: opts.zapiskiReadFn, cardsFn: opts.zapiskiCardsFn });
  // Vaja iz testa ali domače naloge (faza 1): veščine nalog → naše naloge iz Vadnice; strani iz iste meje kot zapiski.
  mountVajaIzLista(app, store, { loadStudent, usage, progress, rightsFor: opts.zapiskiRights || accounts?.rightsFor || null, ...(opts.vajaPickFn ? { pickFn: opts.vajaPickFn } : {}) });
  mountPriprave(app, store, { loadStudent, log: opts.log || console, usage, rightsFor: opts.zapiskiRights || accounts?.rightsFor || null, readFn: opts.pripravaReadFn, razlagaFn: opts.pripravaRazlagaFn, progress, ...(opts.pripravaNow ? { now: opts.pripravaNow } : {}) }); // priprava na test iz zapiskov (server/priprava/)

  // --- poraba AI ---
  // Poraba AI za vse profile: brez računov samo na računalniku, kjer teče strežnik
  // (ne prek povezave za telefon); z računi tudi skrbnik (preveri accounts/index.js).
  app.get("/api/usage", (req, res) => {
    if (!accounts && !isLocalRequest(req)) return res.status(403).json({ error: "Samo za skrbnika." });
    const claim = !!accounts && isLocalRequest(req) && !req.parent?.is_admin;
    const sum = usage.summary();
    // varnost: števci varnostnega pregleda sporočil (rok, napaka, pozni zadetki, nepregledano; server/instruktor/nujno.js).
    res.json({ ...sum, can_claim: claim, advice: pricingAdvice(store.db, sum, { groupOf: (id) => accounts?.marginGroupOf?.(id) ?? null }), varnost: varnostPorocilo(usage, poznaOkna) });
  });
  // Mesečni proračun API: skrbnik nastavi znesek ali doda kupljeni kredit za ta mesec (server/poraba/proracun.js).
  // Ni v nastavitvah iz klepeta (finančni podatek, public/settings-registry.js).
  app.post("/api/usage/budget", (req, res) => {
    if (!accounts && !isLocalRequest(req)) return res.status(403).json({ error: "Samo za skrbnika." });
    const { base_usd: base, add_usd: add } = req.body || {};
    if (base === undefined && add === undefined) return res.status(400).json({ error: "Manjka znesek." });
    if (base !== undefined && !usage.setBudgetBase(base)) return res.status(400).json({ error: "Napačen znesek." });
    if (add !== undefined && !usage.addBudget(add)) return res.status(400).json({ error: "Napačen znesek." });
    res.json({ ok: true, budget: usage.budgetState() });
  });
  // Časi odgovorov inštruktorja (mediana, p90; server/instruktor/casi-odgovora.js): samo skrbnik, kot /api/usage.
  app.get("/api/usage/casi", (req, res) => {
    if (!accounts && !isLocalRequest(req)) return res.status(403).json({ error: "Samo za skrbnika." });
    res.json({ dni: 7, skupine: casiPovzetek(store.db, { dni: 7 }) });
  });
  app.get("/api/students/:id/usage", (req, res) => {
    const s = loadStudent(req, res);
    if (s) res.json(usage.studentMonth(s.id));
  });

  // Napačno ali preveliko telo zahteve: kratek odgovor v JSON (odjemalec pokaže sporočilo)
  // namesto strani z napako in celotnega sklada v dnevniku.
  app.use((err, _req, res, next) => {
    // Polna vrsta za preverjanje gesel (server/accounts/auth.js): 503 z besedilom, ne stran z napako.
    if (!res.headersSent && err?.code === "SCRYPT_BUSY") return res.status(503).set("Retry-After", "5").json({ error: err.message });
    if (res.headersSent || !["entity.parse.failed", "entity.too.large"].includes(err?.type)) return next(err);
    res.status(err.status || 400).json({ error: err.type === "entity.too.large" ? "Zahteva je prevelika." : "Zahteva ni v pravilni obliki." });
  });

  // Šifriranje obstoječih vrstic in dnevno čiščenje po rokih hrambe (server/varnost/zasebnost.js).
  startPrivacyJobs(store.db, { scheduler: opts.scheduler !== false && opts.privacyJobs !== false });
  // Tečaji za mejo AI regijskih paketov (tedensko, server/poraba/tecaji.js).
  startFxJobs(store.db, { scheduler: opts.scheduler !== false && opts.fxJobs !== false, fetchFn: opts.fxFetchFn });
  // Izbrisi iz seznama izbrisov, ki jih je obnova iz kopije vrnila v bazo, se ponovijo pred prvo zahtevo (server/accounts/izbris.js).
  const ponoviIzbrise = () =>
    store.db.isOpen !== false && ponovitevIzbrisov(store.db, store.file, { guests: accounts?.guests ?? null, before: accounts ? (id) => accounts.clearPilotLevels(id) : null, log: opts.log || console });
  ponoviIzbrise();
  backups = startBackups(store.db, store.file, { scheduler: opts.scheduler !== false && opts.backups !== false });
  // Seznam izbrisov gre šifriran tudi v R2; izbrisi od tam (npr. po obnovi posnetka diska) se ponovijo v bazi.
  cloudBackups = startCloudBackups(store.file, { scheduler: opts.scheduler !== false && opts.backups !== false, poIzbrisih: ponoviIzbrise });
  // Vsako noč (4.30–8.00 po ljubljanskem času) v ločeni niti; ob napaki e-mail skrbnikom, največ enkrat na dan.
  backupChecks = startBackupChecks(store.db, store.file, { scheduler: opts.scheduler !== false && opts.backups !== false, mock: isMockMode(), mailer: accounts?.mailer ?? null, isBusy: () => activity.active > 0 });
  // Vsakih 10 min: današnji strošek AI nad EVKLID_OPOZORILO_AI_USD → e-mail skrbnikom, največ enkrat na dan.
  aiCostAlert = startAiCostAlert(store.db, usage, { scheduler: opts.scheduler !== false, mock: isMockMode(), mailer: accounts?.mailer ?? null, fetchFn: opts.fetchFn });
  // Zdravje AI (izidi klicev iz server/instruktor/claude.js), ponovni zagoni (index.js kliče zagon/sesutje/cistaZaustavitev) in disk.
  zdravje = createZdravje(store.db, { dbFile: store.file, scheduler: opts.scheduler !== false, mailer: accounts?.mailer ?? null, fetchFn: opts.fetchFn });
  nastaviOpazovalcaAi(zdravje.aiIzid);
  app.locals.zdravje = zdravje;
  // Staršem: samo otrok pod 15 let s potrjenim e-naslovom starša (prejemnikStarsa); ime profila in nastavitve za številke.
  // Starost iz letnice je spodnja meja (leto − letnica − 1): otrok, rojen pred 15 leti, je lahko že 15, zato tu zgornja
  // meja (leto − letnica), da e-mail nikoli ne gre pri 15+.
  const starostNajvec = (id) => {
    const a = accounts?.ageOfStudent(id);
    const y = store.db.prepare("SELECT birth_year FROM students WHERE id = ?").get(id)?.birth_year;
    return typeof a === "number" && y ? Math.max(a, new Date().getFullYear() - Number(y)) : a;
  };
  const starsi = accounts ? { prejemnik: (id) => prejemnikStarsa({ ageOfStudent: starostNajvec, ownerOf: accounts.ownerOf, getParent: (pid) => (pid ? store.db.prepare("SELECT email, email_verified_at, is_guest, birth_date FROM parents WHERE id = ?").get(pid) : null) }, id), profil: (id) => { const st = store.getStudent(id); return st ? { ime: st.name, settings: st.settings } : null; } } : null;
  stiskaObvestila = startStiskaObvestila(store.db, { scheduler: opts.scheduler !== false, mailer: accounts?.mailer ?? null, fetchFn: opts.fetchFn, starsi });
  app.use(notFound); // neznana pot: stran v slogu aplikacije namesto »Cannot GET« (server/jedro/ni-strani.js)
  return app;
}
