// Poti učenja (del createApp v server/app.js): učne poti, učbenik, formule, ponavljanje, kartice, tekmovanja in izpiti,
// testi, naloge, branje rokopisa in kalkulatorja, XP.
import { errorText, OCR_MODEL } from "../instruktor/claude.js";
import { oddajaOdprta, odgovorVSporocilu } from "../instruktor/vaja-opomba.js";
import { RULES } from "../napredek/progress.js";
import { mojeNapake, mojeNapakeOn } from "../napredek/moje-napake.js";
import { znanjeTeme, znanjeOn } from "../napredek/znanje.js";
import { getTopic, getPath, listPaths, pathKeyFor, pathLabelFor, listPrograms, listProgramPaths, localTopic } from "../vsebina/curriculum.js";
import { uiLanguage } from "../../public/i18n/languages.js";
import { lessonView, viewForClient, legacyClient, tocView, bookView, listBooks, searchTextbook, lessonExplanation, explanationFor, formulaSheetSections, lessonSymbols } from "../vsebina/textbook.js";
import { programReferences, referencesFor, themesFor } from "../vsebina/references.js";
import { topicIdFor, recordSkill, firstTime } from "../napredek/weaknesses.js";
import { ourPaperIds, loadOurPaper } from "../izpiti/our-papers.js";
import { oznakeLekcije, oznakePole, stanjeZaStare } from "../vsebina/oznake-vsebine.js";
import { simHistory } from "../izpiti/poskusna-pola.js";
import { competitionInfo, competitionKeyFor, isCompetitionPath } from "../izpiti/competition.js";
import { PAPERS_SI, PAPERS_SOURCE } from "../izpiti/exam-papers-si.js";
import { examInfo, examKeyFor, isExamPath, examOf, taskLanguage, localizeExamView, localizeExamTopic, examRaven } from "../izpiti/exams.js";
import { imageCallReserveUsd } from "../poraba/meje-ai.js";
import { notePathActivity, schoolYear } from "../igre/games.js";
import { scheduleView, syncTestPlan } from "../orodja/schedule.js";
import { MAX_TEXT } from "./app-skupno.js";

export function namestiUcenje(app, ctx) {
  const { loadStudent, progress, store, accounts, schedules, intParam, knowledge, usage, readFn, readCalcFn, helpTasks } = ctx;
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
  // Kartica »Danes« na Učni poti za cilj matura (j, 20. 11. 2026, public/napredek/zacetna.js heroHtml): najprej ponavljanje, kar je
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
    const lang = String(req.query.lang || "");
    const topic = localizeExamTopic({ ...localTopic(t, uiLanguage(lang)), pathLabel: getPath(t.path).label }, taskLanguage(lang));
    // symbols: oznake lekcije, da so črke v razlagi in »Bistvu« klikljive s pomenom iz lekcije.
    res.json({ ...topic, subject: t.subject, explanation: explanationFor(t.id) || lessonExplanation(t.id), symbols: lessonSymbols(t.id) });
  });
  // --- učbenik ---
  const systemOf = (req) => String(req.query.system || "SI");
  app.get("/api/textbook/books", (req, res) => res.json(listBooks({ program: req.query.program ? String(req.query.program) : null, system: systemOf(req) })));
  app.get("/api/textbook/toc", (req, res) => {
    if (req.query.book) {
      const book = bookView(String(req.query.book), systemOf(req));
      return book ? res.json(book) : res.status(404).json({ error: "Učbenik ne obstaja." });
    }
    const toc = tocView(String(req.query.path || ""));
    if (!toc) return res.status(404).json({ error: "Učna pot ne obstaja." });
    res.json(toc);
  });
  // Lekcija brez učenčevih polj (besedilo je za vse): kopija za branje brez povezave (public/sw.js shrani to pot,
  // osebne /api/students/:id/lesson pa ne, P7). Brez interaktivnega dela, ponudb in testa predznanja.
  app.get("/api/lesson", (req, res) => {
    const view = viewForClient(lessonView(String(req.query.id || "")), legacyClient(req));
    res.vary("x-app-kviz");
    if (!view) return res.status(404).json({ error: "Tema ne obstaja." });
    const labels = view.lesson ? oznakeLekcije(view.id) : null; // poštene oznake (N-03); staro stanje nikoli močnejše (stari odjemalci)
    if (view.lesson) view.lesson = { ...view.lesson, status: stanjeZaStare(view.lesson.status, labels) };
    res.json({ ...view, labels, interactive: false, pretest_due: false, locked: { demo: view.demo?.title || null }, demos: [], demo: null, offline_copy: true });
  });
  // Lekcija za učenca. Interaktivni del (poskusi, simulacije, sprotno preverjanje)
  // je v plačljivem paketu in preizkusu; besedilo je za vse (tudi kot PDF).
  app.get("/api/students/:id/lesson", (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    // Stara nameščena aplikacija dobi vprašanja »Preveri se« samo z izbiro (server/vsebina/textbook.js, legacyClient).
    const view = viewForClient(lessonView(String(req.query.id || "")), legacyClient(req));
    res.vary("x-app-kviz");
    if (!view) return res.status(404).json({ error: "Tema ne obstaja." });
    if (view.lesson) view.labels = oznakeLekcije(view.id); // poštene oznake (N-03, server/vsebina/oznake-vsebine.js)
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
      const r = programReferences(String(req.query.program));
      return r ? res.json(r) : res.status(404).json({ error: "Študijski program ne obstaja." });
    }
    const key = String(req.query.course || "");
    const p = key.startsWith("UNI-") ? getPath(key) : null;
    if (!p) return res.status(404).json({ error: "Predmet ne obstaja." });
    res.json({ key, label: p.label, themes: themesFor(key), items: referencesFor(key) });
  });
  // Formule in konstante predmeta (za orodja ob kalkulatorju), npr. ?book=KEM-OS
  app.get("/api/formulas", (req, res) => {
    const key = String(req.query.book || "");
    const sheet = /^[A-Z]{3}-(OS|SS|TEK|UNI)$/.test(key) ? formulaSheetSections(key) : null;
    if (!sheet) return res.status(404).json({ error: "Zbirke formul ni." });
    res.set("Cache-Control", "public, max-age=3600").json({ key, md: sheet.md, sections: sheet.sections });
  });
  app.get("/api/textbook/search", (req, res) => {
    const subject = /^[A-Z]{2,6}$/.test(req.query.subject || "") ? req.query.subject : undefined;
    res.json(searchTextbook(String(req.query.q || "").slice(0, 100), { subject, system: systemOf(req) }));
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
    const c = store.cards.review(s.id, cardId(req), req.body?.ok === true);
    if (!c) return res.status(404).json({ error: "Kartica ne obstaja." });
    // Šibke točke: »še ne znam« je napaka pri temi kartice (tema poti ali ime iz klepeta, preslikano lokalno).
    // Šteje le prva ocena kartice na dan, napaka pa le pri kartici, ki jo je učenec že znal (nova kartica,
    // ki se je šele uči in se mu v isti seji ponovi, ni šibka točka).
    const ok = req.body?.ok === true;
    if ((ok || before?.box >= 1) && firstTime(store.db, s.id, `C|${c.id}|${new Date().toISOString().slice(0, 10)}`)) {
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
    const paper = loadOurPaper(req.params.id);
    if (!paper) return res.status(404).json({ error: "Te pole še ni." });
    res.set("Cache-Control", "public, max-age=3600");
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
    // Natipkan, še neoddan odgovor trenutne naloge (taskId, answer) se zapiše pred koncem (AUDIT-136, public/vaja/vadnica.js).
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
    const out = progress.answer(s.id, intParam(req.params.taskId), req.body?.answer);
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
    const workPart = work ? `Moji vmesni koraki:\n${work}\n\n` : "";
    // Pri izbiri besedilo izbrane možnosti, ne indeks (sicer model bere »3« kot vrednost; meritev poti Vadnice 26. 11.).
    const mojOdgovor = t.last_answer != null ? odgovorVSporocilu(t.payload, t.last_answer) : null;
    const answerPart = mojOdgovor != null ? `Moj odgovor: ${mojOdgovor}${t.solved ? " (aplikacija ga je označila kot pravilnega)" : ""}.\n\n` : "Odgovora še nisem oddal.\n\n";
    const text =
      kind === "explain"
        ? `Rešujem nalogo:\n\n${t.payload.text}\n\n${answerPart}${workPart}Razloži mi, kako se reši ta naloga in zakaj, po korakih.`
        : kind === "review"
          ? `Preglej moj rezultat${work ? " in postopek" : ""} pri tej nalogi:\n\n${t.payload.text}\n\n${answerPart}${workPart}Je prav? Če ni, mi pokaži, kje sem se zmotil.`
          : `Rešujem nalogo iz Vadnice:\n\n${t.payload.text}\n\n${workPart}${t.last_answer ? `Moj odgovor je bil: ${mojOdgovor}. Ni pravilen.` : "Ne vem, kako začeti."} Mi pomagaš najti, kje se zatakne? Rešitve mi ne povej.`;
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
}
