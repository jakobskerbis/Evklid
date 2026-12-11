// HTTP strežnik Evklid: API + statični vmesnik.
import { ADULT_AGE } from "./accounts/age.js";
import "./env.js";
import { createPomnilnik } from "./jedro/pomnilnik.js";
import { smePodrobno, javnoStanje } from "./jedro/stanje-dostop.js";
import { mountMeritevPoObjavi } from "./pilot/meritev-po-objavi.js";
import express from "express";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { buildSystemPrompt } from "./instruktor/prompt.js";
import { streamReply, readHandwriting, readCalcInk, isMockMode, MODEL, MODEL_DEEP, MODEL_MID, nastaviOpazovalcaAi } from "./instruktor/claude.js";
import { Usage } from "./poraba/usage.js";
import { pricingAdvice } from "./poraba/advice.js";
import { Progress } from "./napredek/progress.js";
import { mountLeagues } from "./igre/leagues.js";
import { mountClassShowcase } from "./igre/vitrina.js";
import { mountGradiva } from "./vsebina/gradiva.js";
import { mountKviz } from "./igre/kviz.js";
import { mountSchools } from "./accounts/schools.js";
import { mountPilot } from "./pilot/pilot.js";
import { mountPilotTasks, pilotMember } from "./pilot/pilot-naloge.js";
import { mountOpinions } from "./pilot/pilot-mnenja.js";
import { mountRast } from "./pilot/rast.js";
import { mountOdpiranje } from "./jedro/odpiranje-delov.js";
import { mountAnketa } from "./pilot/anketa-teden.js";
import { mountSchoolOrders } from "./accounts/sole.js";
import { notFound } from "./jedro/ni-strani.js";
import { casiPovzetek } from "./instruktor/casi-odgovora.js";
import { mountInviteApi, createInviteLimiter } from "./accounts/vabila.js";
import { lessonView } from "./vsebina/textbook.js";
import { SETTINGS_TOOLS } from "./instruktor/chat-settings.js";
import { mountSkillChecks } from "./napredek/weaknesses.js";
import { mountPoskusnaPola } from "./izpiti/poskusna-pola.js";
import { mountAccounts } from "./accounts/index.js";
import { emailList } from "./accounts/pilot-meja.js";
import { passwordGate, gateNeeded } from "./accounts/gate.js";
import { mountFeedback, isLocalRequest } from "./pilot/feedback.js";
import { mountReports, chatOff } from "./pilot/reports.js";
import { verifyAnswer, VERIFY_MODELS, VERIFY_DAILY_USD } from "./instruktor/verify.js";
import { mountRacunStatistika } from "./racun.js";
import { replyReserveUsd, checkReserveUsd } from "./poraba/meje-ai.js";
import { SKIP_KV } from "./live-check.js";
import { mountGraphs } from "./orodja/graphs.js";
import { mountGames } from "./igre/games.js";
import { mountDailyPuzzle } from "./igre/daily-puzzle.js";
import { mountLab } from "./orodja/laboratorij.js";
import { Avatars, mountAvatar } from "./igre/avatar.js";
import { Knowledge, mountKnowledge } from "./igre/zbirke.js";
import { mountCorner } from "./orodja/corner.js";
import { mountWebApp } from "./jedro/webapp.js";
import { DEFAULT_GOAL } from "../public/goal-data.js";
import { Schedules, scheduleView, schedulePrompt } from "./orodja/schedule.js";
import { mountSchedule } from "./orodja/schedule-api.js";
import { mountUstno } from "./orodja/ustno-api.js";
import { mountScan } from "./scan.js";
import { mountZapiski } from "./orodja/zapiski.js";
import { mountZvezek, zvezekOdprt, ZVEZEK_POT } from "./zvezek.js";
import { mountVajaIzLista } from "./napredek/vaja-iz-lista.js";
import { mountPriprave } from "./priprava/poti.js";
import { appVersion } from "./jedro/razlicica.js";
import { mobileClient, mountMobile } from "./mobile/index.js";
import { blockStoreAppPurchases } from "./mobile/trgovina.js";
import { startPrivacyJobs } from "./varnost/zasebnost.js";
import { startFxJobs } from "./poraba/tecaji.js";
import { startBackups } from "./varnost/kopije.js";
import { ponovitevIzbrisov } from "./accounts/izbris.js";
import { encryptionOn } from "./varnost/crypto-polje.js";
import { vrstaPoznihOken, stej as stejNujno, varnostStanje, varnostPorocilo } from "./instruktor/nujno.js";
import { startCloudBackups } from "./varnost/kopije-oblak.js";
import { startBackupChecks } from "./varnost/kopije-preveri.js";
import { startAiCostAlert } from "./poraba/opozorilo-ai.js";
import { createZdravje, razlogiAlarma } from "./jedro/zdravje.js";
import { casStanje } from "./cas.js";
import { stanjePreverjevalnikov } from "./jedro/preverjevalniki.js";
import { startStiskaObvestila, mountStiske, prejemnikStarsa } from "./instruktor/stiska-obvestilo.js";
import { createVrsta } from "./poraba/vrsta-ai.js";
import { INSTANCE, mountOldLinkRedirect, securityHeaders, POLJA_OBRAZCA, POLJA_ZETONA } from "./jedro/app-varnost.js";
import { namestiStaticno } from "./poti/app-staticno.js";
import { namestiTisk } from "./poti/app-poti-tisk.js";
import { namestiUcence } from "./poti/app-poti-ucenci.js";
import { namestiPogovore } from "./poti/app-poti-pogovori.js";
import { namestiUcenje } from "./poti/app-poti-ucenje.js";
// Izvozi, ki so bili prej v tej datoteki (uvozniki v server/, scripts/ in test/ jih uvažajo od tu).
export { cacheKey, POSODOBITEV_TEXT } from "./poti/app-skupno.js";
export { CSP, PERMISSIONS_POLICY, POLJA_OBRAZCA, POLJA_ZETONA } from "./jedro/app-varnost.js";
export { SLIKE_3D_CACHE } from "./poti/app-staticno.js";

const here = path.dirname(fileURLToPath(import.meta.url));
// Jezik pogovora v nelatinični pisavi (ru, uk, ar, el, hi, zh …); neznano ali prazno = slovenščina (latinica).
function nonLatinScript(code) {
  try {
    return !!code && new Intl.Locale(code).maximize().script !== "Latn";
  } catch {
    return false;
  }
}

export function createApp(store, opts = {}) {
  const { streamFn = streamReply, readFn = readHandwriting, readCalcFn = readCalcInk } = opts;
  const app = express();
  app.disable("x-powered-by");
  securityHeaders(app);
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
  let cloudBackups = null; // ista kopija še zunaj strežnika (server/varnost/kopije-oblak.js)
  let backupChecks = null; // nočni preizkus obnove iz kopije (server/varnost/kopije-preveri.js)
  let aiCostAlert = null; // opozorilo o dnevnem strošku AI (server/poraba/opozorilo-ai.js)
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
    [/^\/api\/students\/[^/]+\/zvezek\/(namig|skica|prepis)$/i, "3mb"], // Namig v robu, Preveri skico in prepis strani v Zvezku (slika do 2 MB base64)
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
  // Skupni kontekst za module createApp (server/jedro/app-*.js), zgrajen enkrat in dopolnjen, ko so vrednosti določene.
  // Spremenljivke, ki se pozneje spremenijo (ustno, stiskaObvestila, zaustavljanje), so v app-poti-pogovori.js z getterjem in setterjem.
  const ctx = { store, opts, accounts };
  const { filesVersion } = namestiStaticno(app, ctx); // statične datoteke in vstopna stran (server/poti/app-staticno.js)

  namestiTisk(app, ctx); // učbenik za tiskanje in PDF (server/poti/app-poti-tisk.js)

  const busy = new Set(); // pogovori, ki trenutno čakajo na odgovor
  // Odprti odgovori v klepetu za zaustavitev strežnika (server/index.js, SIGTERM ob objavi): zaustaviOdgovore takoj
  // ustavi zahteve, ki še čakajo v vrsti za AI (samoVrsta), po roku pa še vse ostale. Učenec dobi dogodek »error«
  // z obvestilom o posodobitvi (osnutek gre nazaj v polje), vprašanje ne šteje v dnevno mejo; že porabljeni žetoni
  // so zapisani kot pri prekinitvi. Nove zahteve med zaustavljanjem se ustavijo takoj.
  const tokovi = new Set();
  app.locals.zaustaviOdgovore = ({ samoVrsta = false } = {}) => {
    ctx.zaustavljanje = true;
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

  // Vrednosti za poti v server/jedro/app-poti-*.js (vse so že določene in se ne spremenijo).
  Object.assign(ctx, {
    usage, loadStudent, scheduleText, isAdult, loadConversation, poznaOkna, busy, helpTasks, hasPersonalPrompt, pendingSettings, schedules, progress,
    tokovi, vrstaAi, streamFn, answerModelOf, liveReviewOn, liveFixOn, verifyLive, verifyHold, settleLater, runVerify, knowledge, intParam, readFn,
    readCalcFn,
  });
  Object.assign(ctx, namestiUcence(app, ctx)); // /api/config, učenci, novi pogovori (server/poti/app-poti-ucenci.js)
  namestiPogovore(app, ctx); // pogovori in sporočila instruktorju (server/poti/app-poti-pogovori.js)

  namestiUcenje(app, ctx); // učne poti, učbenik, kartice, izpiti, naloge, XP (server/poti/app-poti-ucenje.js)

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
  ctx.ustno = mountUstno(app, store, { loadStudent, usage, progress, accounts, createFn: opts.ustnoFn, glasFn: opts.glasFn }); // ustno spraševanje »Vprašaj me« (server/orodja/ustno.js)
  // Uči se iz svojih zapiskov (korak 1): meja strani po paketu, vsak klic skozi trdo mejo AI.
  // Zvezek (server/zvezek.js): samo računi s potrjenim e-naslovom (vsi ob EVKLID_ZVEZEK_VSEM=1, sicer seznam EVKLID_ZVEZEK_EMAILS), za ostale poti ne obstajajo.
  mountZvezek(app, store, { loadStudent, usage, accounts, ...(opts.zvezekNamigFn ? { namigFn: opts.zvezekNamigFn } : {}), ...(opts.zvezekSkicaFn ? { skicaFn: opts.zvezekSkicaFn } : {}), ...(opts.zvezekPrepisFn ? { prepisFn: opts.zvezekPrepisFn } : {}) });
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
  ctx.stiskaObvestila = startStiskaObvestila(store.db, { scheduler: opts.scheduler !== false, mailer: accounts?.mailer ?? null, fetchFn: opts.fetchFn, starsi });
  app.use(notFound); // neznana pot: stran v slogu aplikacije namesto »Cannot GET« (server/jedro/ni-strani.js)
  return app;
}
