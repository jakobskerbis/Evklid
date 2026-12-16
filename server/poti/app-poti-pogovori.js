// Poti pogovorov (del createApp v server/app.js): branje in brisanje pogovora ter sporočilo instruktorju
// (POST /api/conversations/:id/messages) s pomožnimi funkcijami.
import { buildSystemPrompt } from "../instruktor/prompt.js";
import { createStreamFilter, parseMeta, parseCards, parseChoices, stripChoices, stripMeta, replyText } from "../instruktor/meta.js";
import { jezikOdgovora, polishReply } from "../instruktor/instruktor-kandidat.js";
import { summarizedHistory } from "../instruktor/povzetek.js";
import { studentResults } from "../instruktor/results.js";
import { isMockMode, MODEL_DEEP, MODEL_MID, REFUSAL_TEXT, errorText, apiErrorCode, modeParams, costUsd } from "../instruktor/claude.js";
import { LIMITS, NOTES, windowHistory, recentHistory, staleImages, isImagePlaceholder } from "../poraba/usage.js";
import { codeHint } from "../instruktor/hints.js";
import { vajaOpomba } from "../instruktor/vaja-opomba.js";
import { opombaPomoci, opombePomociOn } from "../instruktor/stopnja-namiga.js";
import { logCasi } from "../instruktor/casi-odgovora.js";
import { hitriKorak } from "../instruktor/hitri-korak.js";
import { getTopic, pathKeyFor, learningPathPrompt } from "../vsebina/curriculum.js";
import { lessonSummaryForPrompt } from "../vsebina/textbook.js";
import { SETTINGS_TOOLS, createSettingsTools, actionNote, cleanDevice, looksLikeSettings, openWindowIntent } from "../instruktor/chat-settings.js";
import { weaknessesForPrompt, topicIdFor } from "../napredek/weaknesses.js";
import { cleanText, plainTitle } from "../accounts/settings.js";
import { paperContext } from "../instruktor/paper-context.js";
import { ucniKontekst } from "../instruktor/ucni-kontekst.js";
import { isHiddenNote, neutralizeHiddenTags } from "../instruktor/skrite-opombe.js";
import { lessonForQuestion, lessonNote } from "../instruktor/lekcija-za-vprasanje.js";
import { modeSwitchNote, asksForSolution, solveRequestNote } from "../instruktor/nacin.js";
import { resolveOpen } from "../instruktor/odpri.js";
import { loadOurPaper } from "../izpiti/our-papers.js";
import { isCompetitionPath } from "../izpiti/competition.js";
import { examPrompt } from "../izpiti/exams.js";
import { chatOff, messageCode, genericAnswer } from "../pilot/reports.js";
import { createNameStream, withName, maskHistory, nameMasker, choiceAsToken, pupilGender, IME_OZNAKA } from "../varnost/ime-oznaka.js";
import { openMessage } from "../db.js";
import { codeCheck } from "../instruktor/verify.js";
import { checkAnswerClaims, hasClaimBlock, noteClaimStats, noteFixOutcome } from "../racun.js";
import { continueCut, cutNote } from "../instruktor/odrezan-odgovor.js";
import { checkNoteFor } from "../instruktor/opomba-preverjanja.js";
import { replyReserveUsd, checkReserveUsd, summaryReserveUsd, callMaxUsd, FALLBACK_MODES, fitLongPrompt } from "../poraba/meje-ai.js";
import { liveCheckOn, presolve, withNote, codeFindings, needsReview, reviewAnswer, correction, fixModeFor, insertFix, applyFix, fixKeepsChoices, isClaim, needsVerdictReview, reviewVerdict, verdictNote, looksLikeTask, hasClaims, claimReviewFor, reviewCalls, reviewBlock, reviewPoolCaps, reviewKindFor, noteReviewSkip, REVIEW_KINDS, LIVE_REVIEW_POOL_RESERVE_USD } from "../live-check.js";
import { stepVerdict, verdictIgnored, verdictNoteSafe, taskCloser } from "../sodba-koraka.js";
import { sodbaCasOn, sodbaKlepeta, zabeleziSodbo } from "../preverjanje/sodba-cas.js";
import { scheduleView, syncTestPlan } from "../orodja/schedule.js";
import { storeAppRequest } from "../mobile/trgovina.js";
import { withoutImages, PHOTO_REJECTED_TEXT } from "../varnost/zasebnost.js";
import { jeFaks, jeSs, jeOs } from "../../public/stopnja.js";
import { nujnoPredZavrnitvijo, nujnoZa, lokalnaVrsta, pregledSPonovitvijo, poznoOkno, odjemalecZeKazeOkno, stej as stejNujno, vsakoVklopljeno, vrstaIzOdgovora, ROK_MS as NUJNO_ROK_MS } from "../instruktor/nujno.js";
import { stevilke as nujnoStevilke } from "../../public/nujno.js";
import { AI_JSON } from "../instruktor/ai-oznaka.js";
import { IMAGE_TYPES, MAX_IMAGE_B64, MAX_TEXT, ANSWER_CACHE, cacheKey, POSODOBITEV_TEXT } from "./app-skupno.js";

export function namestiPogovore(app, ctx) {
  const {
    store, accounts, loadConversation, usage, poznaOkna, opts, busy, scheduleText, isAdult, helpTasks, hasPersonalPrompt, pendingSettings, schedules,
    progress, tokovi, vrstaAi, streamFn, answerModelOf, liveReviewOn, liveFixOn, verifyLive, verifyHold, settleLater, runVerify, knowledge,
  } = ctx;
  // Stanje, ki ga server/app.js nastavi pozneje (ustno in stiskaObvestila ob koncu createApp, zaustavljanje ob zaustavitvi
  // strežnika): spremenljivke so tu, app.js jih nastavi prek ctx (setter), zato poti vidijo vsakokratno vrednost.
  let ustno = null; // ustno spraševanje (server/orodja/ustno-api.js): stikalo starša za glas velja tudi v klepetu
  let stiskaObvestila = null; // e-mail skrbniku ob oznaki stiske (server/instruktor/stiska-obvestilo.js)
  let zaustavljanje = false;
  Object.defineProperties(ctx, {
    ustno: { get: () => ustno, set: (v) => (ustno = v) },
    stiskaObvestila: { get: () => stiskaObvestila, set: (v) => (stiskaObvestila = v) },
    zaustavljanje: { get: () => zaustavljanje, set: (v) => (zaustavljanje = v) },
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
        ? [learningPathPrompt(conv.path_topic), examPrompt(getTopic(conv.path_topic)?.path), lessonSummaryForPrompt(conv.path_topic)].filter(Boolean).join("\n")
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
      write(event, data);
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
          if (k?.meritev || k?.verdict) zabeleziSodbo(store.db, { vir: k.prvo ? "prvo" : "korak", status: k.verdict ? (k.verdict.status || (k.verdict.wrong ? "napaka" : k.verdict.partial ? "delno" : "pravilno")) : k.meritev?.status || "nepreverjeno", ms: k.meritev?.ms || 0 });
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
}
