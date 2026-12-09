// Poti profilov (del createApp v server/app.js): nastavitve odjemalca (/api/config), učenci in novi pogovori.
import { buildSystemPrompt } from "../instruktor/prompt.js";
import { studentResults } from "../instruktor/results.js";
import { isMockMode, MODEL, MODEL_DEEP } from "../instruktor/claude.js";
import { LIMITS } from "../poraba/usage.js";
import { setSource } from "../pilot/rast.js";
import { getTopic } from "../vsebina/curriculum.js";
import { skillStats, detectWeakTopics, weaknessesForPrompt } from "../napredek/weaknesses.js";
import { cleanText, ENUMS, DEFAULT_SETTINGS } from "../accounts/settings.js";
import { levelUpSuggestion, nextLevel } from "../napredek/level-up.js";
import { feedbackAiOn, feedbackPromptOn, isLocalRequest } from "../pilot/feedback.js";
import { chatOff } from "../pilot/reports.js";
import { neprimernoIme, NEPRIMERNO_IME } from "../varnost/ime-oznaka.js";
import { TERMS_VERSION, termsPublished } from "../accounts/potrdilo.js";
import { posnetekIzbrisa, zapisiIzbris } from "../accounts/izbris.js";

export function namestiUcence(app, ctx) {
  const { usage, store, loadStudent, accounts, scheduleText, isAdult } = ctx;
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
  return { testNotice };
}
