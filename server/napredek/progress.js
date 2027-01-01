// Napredovanje: prilagodljiva težavnost, obvladanje tem, odklepanje sklopov,
// preizkus znanja, razmaknjeno ponavljanje, XP in lestvica.
import crypto from "node:crypto";
import { getPath, getTopic, localTopic, localUnitTitle, baseTopicIds, pathKeyFor } from "../vsebina/curriculum.js";
import { conceptsOfTopics } from "../../public/games/learn-link.js";
import { sameSubject } from "../vsebina/subjects.js";
import { uiLanguage, contentLanguage } from "../../public/i18n/languages.js";
import { generateTask, hasGenerator, generatorIds, publicTask, hintSteps } from "../practice/index.js";
import { zaPreverjanje } from "../practice/naloga-en.js";
import { odtisIzdaje, spremenjenGenerator } from "../practice/odtis.js";
import { checkAnswer } from "../practice/check.js";
import { preveriOdgovor } from "../../public/enote-izbira.js";
import * as MATH from "../../public/graph/math.js";
import { CONTEST, TRAINING_TASKS, isCompetitionPath, topicsForYear } from "../izpiti/competition.js";
import { isExamPath, mockPlan, scaledScore, examGrade, ravenKeeps, ravenProfila } from "../izpiti/exams.js";
import { toChoice } from "../practice/choice.js";
import { taskLanguage, localName } from "../izpiti/exams.js";
import { levelProgress, cleanXpGoal } from "../../public/xp-levels.js";
import { nowParts } from "../orodja/schedule.js";
import { schoolYear } from "../igre/games.js";
import { aktivnaPriprava, nastaviTest, odstraniTest } from "../priprava/aktivna.js";

// Tekmovalni trening in poskusno tekmovanje veljata tudi za priprave na izpite.
const isPrepPath = (key) => isCompetitionPath(key) || isExamPath(key);

const pretestTier = (known) => (known >= 3 ? "višja" : known === 2 ? "srednja" : "osnovna");

// Naloge z enim poskusom in brez namigov (preizkusi, tekmovanja, test predznanja).
export const ONE_SHOT = ["placement", "contest", "pretest"];
// Rešitev po zaključeni nalogi; pri izbiri še številka pravilne možnosti, da jo zaslon označi (UX-157).
const solutionOf = (p) => ({ solution: p.solution, ...(p.answer?.type === "choice" && { correctIndex: p.answer.index }) });
// Natipkan odgovor, ki gre s koncem tekmovanja ali izpita (finishContestWithAnswer, AUDIT-136), velja še toliko po
// roku: ura v brskalniku izpit konča ob roku, zahteva pride na strežnik malo pozneje (omrežje, ura naprave).
export const CONTEST_END_GRACE_MS = 15 * 1000;

export const RULES = {
  levelUpStreak: 3, // 3 pravilni zapored -> težje
  levelDownStreak: 2, // 2 napačna zapored na isti ravni -> lažje (ena napaka ravni ne zniža, da učenec ne niha)
  masteryWindow: 10, // zadnjih 10 nalog
  masteryCorrect: 8, // vsaj 8 pravilnih v prvem poskusu
  masteryHard: 2, // od tega vsaj 2 na najvišji težavnosti
  maxAttempts: 3, // po 3 napačnih pokažemo rešen zgled
  reviewDays: [1, 3, 7, 21], // razmaki ponavljanja
  // Evklid 2.0, faza 2: ponavljanje se po 21 dneh nadaljuje z daljšimi razmaki, nato vsakih 180 dni.
  // Samo s stikalom EVKLID_PONAVLJANJE_NAPREJ=1 (privzeto izklopljeno); brez njega se urnik po 21 dneh konča.
  reviewDaysNaprej: [45, 90, 180],
  placementPass: 0.8,
  placementTasks: 6,
  reviewPerTopic: 2, // vsaka tema, ki je na vrsti, prinese 2 nalogi
  reviewSessionMax: 10,
  quickReviewTasks: 4, // »najprej 5 minut ponavljanja«
  backlogSuggest: 15, // nad tem predlagamo najprej ponavljanje
  dailyTasks: 10, // ~15 minut
  classTasks: 5, // ponovitev pred uro iz urnika (~5 minut)
  dailyNewShare: 0.7, // 70 % nove snovi, 30 % ponavljanja (obrne se, ko se ponavljanje nabere)
  unitTasks: 8,
  testTasks: 10,
  offlineXpPerDay: 10, // nalog brez povezave z XP na dan (kot dnevni sklop); ostale štejejo samo v napredek, ne v lige
  offlineIssuedDays: 14, // kako dolgo velja naloga iz paketa brez povezave
  offlinePacksPerDay: 8, // paketov brez povezave na dan na profil (menjava poti, več naprav)
};

// Vaja iz testa ali domače naloge (server/napredek/vaja-iz-lista.js): dolžine, ki jih učenec izbere, in meja »obvladaš«.
export const LIST = { lengths: [6, 12, 20], maxSkills: 20, okShare: 0.75 };

const XP = {
  base: (level) => 5 + 5 * level, // 10 / 15 / 20
  minWithHelp: 2,
  fixBonus: 3,
  mastery: 25,
  placement: 40,
  daily: 15,
  dailyStreak: (days) => 5 * Math.min(days, 7),
};

// XP za rešeno nalogo (brez bonusa za obvladanje in niz dni); attempts > 1 doda bonus za popravljeno napako.
const taskXp = (level, helped, attempts) => (helped ? Math.max(XP.minWithHelp, Math.floor(XP.base(level) / 2)) : XP.base(level)) + (attempts > 1 ? XP.fixBonus : 0);

const nowSql = () => new Date().toISOString().replace("T", " ").slice(0, 19);
// Stikalo za nadaljevanje urnika ponavljanja po zadnjem razmaku (Evklid 2.0, faza 2).
export const ponavljanjeNaprejOn = () => process.env.EVKLID_PONAVLJANJE_NAPREJ === "1";
// Razmak v dneh za stopnjo urnika; null pomeni, da urnika ni več (le naključni priklic v dnevnem treningu).
export function reviewGap(stage, naprej = ponavljanjeNaprejOn()) {
  if (stage < RULES.reviewDays.length) return RULES.reviewDays[stage];
  if (!naprej) return null;
  const later = RULES.reviewDaysNaprej;
  return later[Math.min(stage - RULES.reviewDays.length, later.length - 1)];
}
const addDays = (d) => new Date(Date.now() + d * 86400000).toISOString().replace("T", " ").slice(0, 19);
const today = () => new Date().toISOString().slice(0, 10);
function shuffle(a) {
  const b = [...a];
  for (let i = b.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [b[i], b[j]] = [b[j], b[i]];
  }
  return b;
}

// Ocena teme (0–1), ena za pripravljenost na izpit (examReadiness), načrt priprave na test (priprava/poti.js prek ocenaPovezanihTem) in
// pregled znanja (znanje.js): obvladana 1 (za ponovitev 0,8), v učenju 0,2–0,6 po stopnji, nova 0. Šteje izkazano znanje
// (»pripravljenost mora temeljiti na dejansko izkazanem znanju«): tema, ki jo je učenec samo označil kot obvladano (»To
// temo že znam«, source manual), šteje 0,4, dokler je ne potrdi z nalogami po oznaki (manual_proven); obvladana tema, ki
// je zgrešila ponovitev in je od tedaj ni rešila samostojno (review_failed), 0,6. AUDIT-189 (12. 12. 2026): prej je
// izpit to prezrl, zato je zgrešena ponovitev (nov rok jutri) dvignila temo z 0,8 na 1 in jo umaknila iz »Najprej vadi«.
// s: vrstica iz STANJE_OCENE (ali null), now: datetime v UTC (nowSql).
export function topicScore(s, now) {
  if (!s) return 0;
  if (s.status === "mastered") {
    if (s.source === "manual" && !s.manual_proven) return 0.4;
    if (s.review_failed) return 0.6;
    return s.review_due && s.review_due <= now ? 0.8 : 1;
  }
  if (s.status === "learning") return 0.2 * Math.min(3, s.level || 1);
  return 0;
}
// Stanje teme za topicScore (samo obvladane teme z mastered_at sprožijo podpoizvedbi; naloge vaje, ponavljanja in lista):
// - review_failed: obstaja zgrešena ponovitev po obvladanju, po kateri ni nobene samostojne rešitve teme (pravilno v
//   prvem poskusu brez namiga in brez pomoči inštruktorja, AUDIT-189);
// - manual_proven: po ročni oznaki vsaj reviewPerTopic pravilnih ponovitev ali masteryCorrect pravilnih nalog.
// Pri starejših nalogah sta na voljo čas prvega odgovora oziroma le čas izdaje.
const answerTime = (alias) => `COALESCE(${alias}.answered_at, ${alias}.created_at)`;
const answerKey = (alias) => `(${answerTime(alias)} || printf('|%019d', COALESCE(${alias}.answer_order, ${alias}.id)))`;
const PO_OBVLADANJU = `u.student_id = ts.student_id AND u.topic_id = ts.topic_id AND ${answerTime('u')} >= ts.mastered_at AND u.mode IN ('practice','review','list')`;
export const STANJE_OCENE = `SELECT ts.status, ts.level, ts.review_due, ts.source, ts.mastered_at,
  CASE WHEN ts.status = 'mastered' AND ts.mastered_at IS NOT NULL THEN EXISTS (
    SELECT 1 FROM tasks u WHERE ${PO_OBVLADANJU} AND u.mode = 'review' AND u.first_try_correct = 0
      AND NOT EXISTS (SELECT 1 FROM tasks v WHERE v.student_id = u.student_id AND v.topic_id = u.topic_id AND ${answerKey("v")} > ${answerKey("u")}
        AND v.mode IN ('practice','review','list') AND v.first_try_correct = 1 AND v.hint_used = 0)) END AS review_failed,
  CASE WHEN ts.status = 'mastered' AND ts.source = 'manual' AND ts.mastered_at IS NOT NULL THEN (
    SELECT SUM(u.mode = 'review') >= ${RULES.reviewPerTopic} OR COUNT(*) >= ${RULES.masteryCorrect}
    FROM tasks u WHERE ${PO_OBVLADANJU} AND u.first_try_correct = 1) END AS manual_proven
  FROM topic_state ts WHERE ts.student_id = ? AND ts.topic_id = ?`;

// Ocena povezanih tem (izpitna tema in njene osnovne teme na Učni poti, ids[0] je izpitna ali tema načrta), ena za
// pripravljenost na izpit (examReadiness) in načrt priprave na test (priprava/poti.js), AUDIT-189/AUDIT-245: povezane teme
// predstavljajo isto znanje, zato velja najboljša ocena, a z enim skupnim review_failed. Zgrešena ponovitev na kateri koli
// povezani temi ostane vidna, dokler je ne počisti novejša samostojna rešitev (prvi poskus pravilen, brez namiga) na kateri
// koli povezani temi; starejša osvojitev druge poti je ne skrije. Vrne score (0–1), teme ({ id, state, score } po vrsti ids,
// state je vrstica STANJE_OCENE ali null), tried in wrong (odgovorjene naloge vseh načinov in napačni prvi poskusi).
const POVEZANE = new WeakMap();
export function ocenaPovezanihTem(db, studentId, ids, now) {
  let q = POVEZANE.get(db);
  if (!q) {
    q = {
      state: db.prepare(STANJE_OCENE),
      tries: db.prepare(`SELECT COUNT(*) AS n, SUM(first_try_correct = 0) AS wrong,
        MAX(CASE WHEN mode = 'review' AND first_try_correct = 0 THEN ${answerKey("tasks")} END) AS failed,
        MAX(CASE WHEN mode IN ('practice','review','list') AND first_try_correct = 1 AND hint_used = 0 THEN ${answerKey("tasks")} END) AS passed
        FROM tasks WHERE student_id = ? AND topic_id = ? AND first_try_correct IS NOT NULL`),
    };
    POVEZANE.set(db, q);
  }
  const teme = [];
  let lastFailure = "";
  let lastSuccess = "";
  let tried = 0;
  let wrong = 0;
  for (const id of ids) {
    const state = q.state.get(studentId, id) || null;
    const r = q.tries.get(studentId, id);
    teme.push({ id, state });
    if (state?.review_failed && r.failed > lastFailure) lastFailure = r.failed;
    if (r.passed > lastSuccess) lastSuccess = r.passed;
    tried += r.n || 0;
    wrong += r.wrong || 0;
  }
  const reviewFailed = lastFailure > lastSuccess;
  for (const t of teme) t.score = t.state ? topicScore({ ...t.state, review_failed: reviewFailed }, now) : 0;
  return { score: Math.max(0, ...teme.map((t) => t.score)), teme, tried, wrong };
}

export class Progress {
  constructor(store) {
    this.store = store;
    this.db = store.db;
  }

  // Jezik nalog pri dvojezičnih generatorjih (indijski izpiti): hindijsko za hindijščino in
  // jezike, ki v vmesniku padejo nazaj nanjo (bhodžpuri, maratščina …), sicer angleško.
  taskLang(studentId) {
    // "en-GB": naloge slovenskih generatorjev v angleščini (server/practice/naloga-en.js).
    const jezik = this.store.getStudent?.(studentId)?.settings?.language;
    const naloge = taskLanguage(jezik);
    return naloge === "en" && contentLanguage(jezik) === "en" ? "en-GB" : naloge;
  }
  // Leto šolanja (OŠ 1–9, SŠ 10–13, faks 14) za izbiro nalog po razredu (practice/index.js fitsYear).
  taskYear(studentId) {
    const st = this.store.getStudent?.(studentId);
    return st ? schoolYear(st.settings || {}) : null;
  }
  // Jezik vmesnika (za imena tem mednarodne poti v slovenskem vmesniku).
  uiLang(studentId) {
    return uiLanguage(this.store.getStudent?.(studentId)?.settings?.language);
  }
  // Raven mature iz profila (»4. letnik OR«) za šolske poti matematike v gimnaziji: na osnovni ravni učna pot,
  // nova snov in priprava na test izpustijo teme samo za višjo raven (exams.js ravenKeeps), kot jih že stran
  // »NPZ in matura« (#891). Druge poti in »še ne vem«: null (vse teme).
  profileRaven(studentId, pathKey) {
    if (!/^MAT-SS-\d$/.test(String(pathKey || ""))) return null;
    return ravenProfila(pathKey, this.store.getStudent?.(studentId)?.settings?.curriculum_level);
  }

  // ---------- stanje teme ----------
  state(studentId, topicId) {
    return (
      this.db.prepare("SELECT * FROM topic_state WHERE student_id = ? AND topic_id = ?").get(studentId, topicId) || {
        student_id: studentId,
        topic_id: topicId,
        level: 1,
        streak: 0,
        wrong_streak: 0,
        status: "new",
        source: null,
        mastered_at: null,
        review_stage: 0,
        review_due: null,
        seen_example: 0,
      }
    );
  }
  saveState(s) {
    this.db
      .prepare(
        `INSERT INTO topic_state (student_id, topic_id, level, streak, wrong_streak, status, source, mastered_at, review_stage, review_due, seen_example, updated_at)
         VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, datetime('now'))
         ON CONFLICT(student_id, topic_id) DO UPDATE SET level = excluded.level, streak = excluded.streak, wrong_streak = excluded.wrong_streak, status = excluded.status,
           source = excluded.source, mastered_at = excluded.mastered_at, review_stage = excluded.review_stage,
           review_due = excluded.review_due, seen_example = excluded.seen_example, updated_at = datetime('now')`,
      )
      .run(s.student_id, s.topic_id, s.level, s.streak, s.wrong_streak || 0, s.status, s.source, s.mastered_at, s.review_stage, s.review_due, s.seen_example);
  }
  markMastered(studentId, topicId, source) {
    const s = this.state(studentId, topicId);
    if (s.status === "mastered") return false;
    Object.assign(s, { status: "mastered", source, mastered_at: nowSql(), review_stage: 0, review_due: addDays(RULES.reviewDays[0]) });
    this.saveState(s);
    return true;
  }
  setStatus(studentId, topicId, status) {
    if (status === "mastered") return this.markMastered(studentId, topicId, "manual");
    const s = this.state(studentId, topicId);
    Object.assign(s, { status, mastered_at: null, review_due: null, review_stage: 0, source: null });
    this.saveState(s);
    return true;
  }

  // ---------- pregled učne poti ----------
  // year (leto šolanja, games.js schoolYear): pri tekmovalni poti samo teme za učenčev razred (competition.js MIN_YEAR).
  // raven: matura iz matematike na osnovni ravni (»OR«) brez tem samo za višjo raven (exams.js examRaven).
  pathView(studentId, pathKey, year = null, raven = null) {
    const path = getPath(pathKey);
    if (!path) return null;
    const keep =
      year && isCompetitionPath(pathKey) ? new Set(topicsForYear(path.units.flatMap((u) => u.topics.map((t) => t.id)), year)) : null;
    const forRaven = ravenKeeps(raven ?? this.profileRaven(studentId, pathKey));
    const states = Object.fromEntries(
      this.db
        .prepare("SELECT * FROM topic_state WHERE student_id = ? AND topic_id LIKE ?")
        .all(studentId, `${pathKey}/%`)
        .map((s) => [s.topic_id, s]),
    );
    const now = nowSql();
    const ui = this.uiLang(studentId);
    const units = path.units.flatMap((u) => {
      const own = (keep ? u.topics.filter((t) => keep.has(t.id)) : u.topics).filter(forRaven);
      if (!own.length) return [];
      const topics = own.map((t0) => {
        const t = localTopic(t0, ui);
        const s = states[t.id] || {};
        return {
          id: t.id,
          name: t.name,
          goals: t.goals,
          practice: hasGenerator(t.id),
          status: s.status || "new",
          level: s.level || 1,
          review_due: s.review_due || null,
          due: !!(s.status === "mastered" && s.review_due && s.review_due <= now),
        };
      });
      const gated = topics.filter((t) => t.practice);
      const relevant = gated.length ? gated : topics;
      return [{
        title: localUnitTitle(u, ui),
        topics,
        hasPractice: gated.length > 0,
        started: topics.some((t) => t.status !== "new"),
        mastered: relevant.every((t) => t.status === "mastered"),
        progress: relevant.filter((t) => t.status === "mastered").length / relevant.length,
      }];
    });
    // Brez ključavnic (j, 31. 10. 2026): vsak sklop je vedno odprt. Sklop, pred katerim prejšnji sklop z vajami
    // še ni osvojen in ga učenec še ni začel, je »naprej« (ahead): pot zanj priporoči najprej temo iz prejšnjega
    // sklopa, dnevni trening, ponovitev pred uro in vaje brez povezave pa ostanejo pri snovi, kjer učenec je.
    // Tekmovalne in izpitne poti so brez priporočil: sklopi so neodvisni, učenec izbira sam.
    // Priporočimo sklop, kjer učenec je (zadnji neosvojen sklop z vajami, ki ni »naprej«), ne verige sklopov nazaj.
    let prevGate = null;
    let here = null;
    const ordered = !isPrepPath(pathKey);
    for (const u of units) {
      u.ahead = !!(ordered && u.hasPractice && prevGate && !prevGate.mastered && !u.started);
      if (u.ahead) {
        const from = here || prevGate;
        const t = from.topics.find((x) => x.practice && x.status !== "mastered");
        u.suggest = { unit: from.title, topic: t ? { id: t.id, name: t.name } : null };
      }
      if (u.hasPractice) prevGate = u;
      if (u.hasPractice && !u.ahead && !u.mastered) here = u;
    }
    const next =
      units.flatMap((u) => (u.ahead ? [] : u.topics)).find((t) => t.status !== "mastered") || null;
    return { key: path.key, label: path.label, units, next, dueCount: this.dueTopics(studentId, path.subject).length };
  }

  // Ob vklopu stikala EVKLID_PONAVLJANJE_NAPREJ teme, ki so urnik že končale (review_due = null), dobijo nov datum,
  // razpršen čez 30 dni, da se ne vrnejo vse naenkrat.
  resumeFinishedReviews(studentId) {
    if (!ponavljanjeNaprejOn()) return 0;
    const rows = this.db
      .prepare("SELECT topic_id FROM topic_state WHERE student_id = ? AND status = 'mastered' AND review_due IS NULL AND review_stage >= ?")
      .all(studentId, RULES.reviewDays.length);
    const set = this.db.prepare("UPDATE topic_state SET review_due = ? WHERE student_id = ? AND topic_id = ?");
    for (const { topic_id } of rows) {
      let h = 0;
      for (const ch of `${studentId}:${topic_id}`) h = (h * 31 + ch.charCodeAt(0)) >>> 0;
      set.run(addDays(1 + (h % 30)), studentId, topic_id);
    }
    return rows.length;
  }

  // subject: le teme izbranega predmeta (brez njega vse).
  dueTopics(studentId, subject = null) {
    this.resumeFinishedReviews(studentId);
    return this.db
      .prepare(
        "SELECT topic_id FROM topic_state WHERE student_id = ? AND status = 'mastered' AND review_due IS NOT NULL AND review_due <= ? ORDER BY review_due",
      )
      .all(studentId, nowSql())
      .map((r) => r.topic_id)
      .filter((id) => hasGenerator(id) && sameSubject(getTopic(id)?.subject, subject));
  }

  // ---------- naloge ----------
  saveTask(studentId, task, mode, sessionId = null) {
    const r = this.db
      .prepare("INSERT INTO tasks (student_id, topic_id, mode, session_id, level, payload) VALUES (?, ?, ?, ?, ?, ?)")
      .run(studentId, task.topicId, mode, sessionId, task.level, JSON.stringify(task));
    return Number(r.lastInsertRowid);
  }
  getTask(id) {
    const t = this.db.prepare("SELECT * FROM tasks WHERE id = ?").get(id);
    return t && { ...t, payload: JSON.parse(t.payload) };
  }
  // Rešen zgled teme (AUDIT-142): seme je odvisno od učenca in teme, zato se pokazani zgled da kadar koli ponovno
  // izračunati (brez novega stolpca). Ko ga je učenec videl, nova naloga te teme ni enaka zgledu (pri vprašanjih z
  // izbiro bi bil odgovor že pokazan): do 10 novih žrebov, nato ostane, kar je (tema z eno samo nalogo).
  exampleSeed(studentId, topicId) {
    return crypto.createHash("sha256").update(`${studentId}:${topicId}`).digest().readUInt32BE(0) % 2 ** 31;
  }
  freshTask(studentId, topicId, level, seenExample, lang, year) {
    let task = generateTask(topicId, level, undefined, lang, year);
    if (!seenExample || !task) return task;
    const zgled = generateTask(topicId, 1, this.exampleSeed(studentId, topicId), lang, year)?.text;
    for (let i = 0; i < 10 && task.text === zgled; i++) task = generateTask(topicId, level, undefined, lang, year);
    return task;
  }

  // Naslednja vaja pri temi. Prvič pri temi najprej pokažemo rešen zgled.
  // vnaprej: odjemalec naslednjo nalogo pripravi pred klikom (public/kliki.js vadnica). Takrat brez zgleda in brez
  // spremembe stanja teme: tema, ki bi pokazala zgled ali je še nova, vrne { vnaprej: false } (klik pozneje kot prej).
  nextPractice(studentId, topicId, { vnaprej = false } = {}) {
    if (!hasGenerator(topicId)) return null;
    const s = this.state(studentId, topicId);
    if (vnaprej && (!s.seen_example || s.status === "new")) return { vnaprej: false };
    if (!s.seen_example) {
      const ex = generateTask(topicId, 1, this.exampleSeed(studentId, topicId), this.taskLang(studentId), this.taskYear(studentId));
      s.seen_example = 1;
      if (s.status === "new") s.status = "learning";
      this.saveState(s);
      return { example: { ...publicTask(ex), solution: ex.solution, hint: ex.hint } };
    }
    if (s.status === "new") {
      s.status = "learning";
      this.saveState(s);
    }
    // Nedokončana naloga te teme počaka na učenca.
    const pending = this.db
      .prepare("SELECT * FROM tasks WHERE student_id = ? AND topic_id = ? AND mode = 'practice' AND session_id IS NULL AND solved = 0 AND attempts < ? ORDER BY id DESC LIMIT 1")
      .get(studentId, topicId, RULES.maxAttempts);
    const lang = this.taskLang(studentId);
    const year = this.taskYear(studentId);
    if (pending) {
      const payload = JSON.parse(pending.payload);
      // Nedotaknjena naloga (lahko pripravljena vnaprej, { vnaprej: true }): velja od zdaj, ko jo učenec dobi (tedensko
      // poročilo staršem, server/pilot/rast.js štejeta po created_at), in samo, če stopnja, jezik in razred še veljajo.
      // Starejše vrstice brez gen (pred to spremembo) štejejo kot veljavne.
      const fresh = !pending.attempts && !pending.hint_used;
      const stale = fresh && (pending.level !== s.level || (payload.gen && (payload.gen.lang !== lang || payload.gen.year !== year)));
      if (!vnaprej && fresh && !stale) this.db.prepare("UPDATE tasks SET created_at = datetime('now') WHERE id = ?").run(pending.id);
      if (!stale) return { task: { id: pending.id, mode: "practice", ...(pending.attempts && { attempts: pending.attempts }), ...publicTask(payload) }, state: { level: s.level, streak: s.streak }, resumed: true };
      if (vnaprej) return { vnaprej: false }; // nova naloga nastane šele ob kliku
    }
    const task = { ...this.freshTask(studentId, topicId, s.level, s.seen_example, lang, year), gen: { lang, year } };
    const id = this.saveTask(studentId, task, "practice");
    // Zastarela nedotaknjena naloga odide šele za novo: nova dobi drugo številko (odjemalec ima morda staro).
    if (pending) this.db.prepare("DELETE FROM tasks WHERE id = ?").run(pending.id);
    return { task: { id, mode: "practice", ...publicTask(task) }, state: { level: s.level, streak: s.streak } };
  }

  // ---------- seje ----------
  // Seja ima načrt [{topic, mode, level?}]; naloge nastajajo sproti, zato se
  // težavnost pri novi snovi prilagaja tudi med sejo. Nedokončana seja se
  // ob vrnitvi nadaljuje pri isti nalogi.
  createSession(studentId, kind, plan, params = {}) {
    const id = crypto.randomUUID();
    this.db
      .prepare("INSERT INTO sessions (id, student_id, kind, params, plan) VALUES (?, ?, ?, ?, ?)")
      .run(id, studentId, kind, JSON.stringify(params), JSON.stringify(plan));
    return id;
  }
  openSession(studentId, kind, match = () => true) {
    const rows = this.db
      .prepare("SELECT * FROM sessions WHERE student_id = ? AND kind = ? AND finished = 0 ORDER BY created_at DESC, rowid DESC")
      .all(studentId, kind);
    for (const r of rows) {
      const sess = { ...r, params: JSON.parse(r.params), plan: JSON.parse(r.plan) };
      if (match(sess)) return sess;
    }
    return null;
  }
  getSession(id) {
    const r = this.db.prepare("SELECT * FROM sessions WHERE id = ?").get(id);
    return r && { ...r, params: JSON.parse(r.params), plan: JSON.parse(r.plan) };
  }

  sessionNext(sessionId) {
    const sess = this.getSession(sessionId);
    const maxA = (t) => (ONE_SHOT.includes(t.mode) ? 1 : RULES.maxAttempts);
    const isDone = (t) => t.solved || t.attempts >= maxA(t);
    let all = this.db.prepare("SELECT * FROM tasks WHERE session_id = ? ORDER BY id").all(sessionId);
    let open = all.find((t) => !isDone(t));
    if (!open && sess && all.length < sess.plan.length) {
      const item = sess.plan[all.length];
      const st = this.state(sess.student_id, item.topic);
      if (item.mode === "practice" && st.status === "new") {
        st.status = "learning";
        this.saveState(st);
      }
      const level = item.level ?? st.level;
      let task = this.freshTask(sess.student_id, item.topic, level, st.seen_example, this.taskLang(sess.student_id), this.taskYear(sess.student_id));
      // Izpitni format: izbirna vprašanja (A–D) namesto vpisa števila.
      if (item.format === "choice") task = toChoice(task, task.seed, item.options || 4);
      const id = this.saveTask(sess.student_id, task, item.mode, sessionId);
      all = this.db.prepare("SELECT * FROM tasks WHERE session_id = ? ORDER BY id").all(sessionId);
      open = all.find((t) => t.id === id);
    }
    const total = sess ? sess.plan.length : all.length;
    const done = all.filter(isDone).length;
    const kind = sess?.kind ?? all[0]?.mode;
    if (!open) {
      const out = { finished: true, sessionId, kind, total: all.length, correct: all.filter((t) => t.first_try_correct).length };
      if (sess?.kind === "contest") return { ...out, contest: this.finishContest(sess) };
      // Pojmi iger iz pravkar vadenih tem: nagradna igra na koncu (public/games/reward.js).
      out.reward = conceptsOfTopics(all.map((t) => t.topic_id), baseTopicIds);
      if (sess && !sess.finished) {
        this.db.prepare("UPDATE sessions SET finished = 1 WHERE id = ?").run(sessionId);
        if (sess.kind === "daily") out.xp = this.award(sess.student_id, [[XP.daily, "dnevni trening"]]);
        if (sess.kind === "list") out.list = this.listSummary(sess, all, true);
      }
      if (sess?.kind === "list" && !out.list) out.list = this.listSummary(sess, all, false);
      if (sess?.kind === "list") out.listXp = all.reduce((n, t) => n + (t.solved ? taskXp(t.level, t.hint_used || t.attempts > 1, t.attempts) : 0), 0);
      return out;
    }
    const payload = JSON.parse(open.payload);
    const next = {
      sessionId,
      kind,
      index: done + 1,
      total,
      task: { id: open.id, mode: open.mode, topicName: localName(localTopic(getTopic(open.topic_id), this.uiLang(open.student_id))?.name, payload.textLang), ...(open.attempts && { attempts: open.attempts }), ...publicTask(payload) },
    };
    if (sess?.kind === "contest") {
      next.deadline = sess.params.deadline;
      const item = sess.plan[all.indexOf(open)] || {};
      next.task.points = item.points ?? (CONTEST.points[payload.level] || 0);
      next.task.penalty = item.penalty || 0;
    }
    return next;
  }

  reviewBacklog(studentId, subject = null) {
    return this.dueTopics(studentId, subject).length * RULES.reviewPerTopic;
  }

  // Ponavljanje: naloge iz več tem izbranega predmeta, ki so na vrsti, prepletene med sabo.
  startReview(studentId, { quick = false, subject = null } = {}) {
    const open = this.openSession(studentId, "review", (x) => (x.params.subject || null) === subject);
    if (open) return this.sessionNext(open.id);
    const due = this.dueTopics(studentId, subject);
    if (!due.length) return null;
    const max = quick ? RULES.quickReviewTasks : RULES.reviewSessionMax;
    const topics = due.slice(0, Math.ceil(max / RULES.reviewPerTopic));
    const plan = [];
    for (let r = 0; r < RULES.reviewPerTopic; r++) for (const t of topics) plan.push({ topic: t, mode: "review", level: 2 });
    return this.sessionNext(this.createSession(studentId, "review", plan.slice(0, max), { quick, subject }));
  }

  // Preizkus znanja za sklop: ob uspehu so vse teme sklopa obvladane.
  startPlacement(studentId, pathKey, unitIndex) {
    const unit = getPath(pathKey)?.units[unitIndex];
    if (!unit) return null;
    // Kot sklop na poti (pathView): osnovna raven brez tem samo za višjo raven, sicer bi OR pri Odvodu dobil 3 od 6 nalog iz VR.
    const all = unit.topics.filter((t) => hasGenerator(t.id));
    const own = all.filter(ravenKeeps(this.profileRaven(studentId, pathKey)));
    const topics = own.length ? own : all;
    if (!topics.length) return null;
    const open = this.openSession(studentId, "placement", (x) => x.params.path === pathKey && x.params.unit === unitIndex);
    if (open) return this.sessionNext(open.id);
    const n = Math.max(RULES.placementTasks, topics.length);
    const plan = [];
    for (let i = 0; i < n; i++) plan.push({ topic: topics[i % topics.length].id, mode: "placement", level: i % 2 ? 3 : 2 });
    return this.sessionNext(this.createSession(studentId, "placement", plan, { path: pathKey, unit: unitIndex }));
  }

  // Začetni test predznanja teme: tri naloge (stopnja 1, 2, 3), en poskus, brez namigov.
  // Opravi ga vsak učenec na začetku nove teme; rezultat določi začetno stopnjo nalog
  // in zahtevnost razlage pri inštruktorju (server/instruktor/results.js). Vrne { skip: true }, ko ni potreben.
  startPretest(studentId, topicId) {
    if (!getTopic(topicId) || !hasGenerator(topicId)) return { skip: true };
    const open = this.openSession(studentId, "pretest", (x) => x.params.topic === topicId);
    if (open) return this.sessionNext(open.id);
    const st = this.state(studentId, topicId);
    if (st.status !== "new" || st.pretest != null) return { skip: true };
    const plan = [1, 2, 3].map((level) => ({ topic: topicId, mode: "pretest", level }));
    return this.sessionNext(this.createSession(studentId, "pretest", plan, { topic: topicId }));
  }

  // Izid testa predznanja brez sprememb (tudi za ponovni »Preveri« po koncu testa).
  pretestScore(studentId, sessionId) {
    const all = this.db.prepare("SELECT level, first_try_correct, topic_id FROM tasks WHERE session_id = ? ORDER BY level, id").all(sessionId);
    const correct = all.filter((t) => t.first_try_correct).length;
    let known = 0; // stopnje, rešene zapored od najlažje
    for (const t of all) {
      if (!t.first_try_correct) break;
      known = t.level;
    }
    const level = this.state(studentId, all[0]?.topic_id).level;
    return { correct, total: all.length, known, level, tier: pretestTier(known), topicId: all[0]?.topic_id };
  }

  finishPretest(studentId, sessionId) {
    const { correct, total, known, topicId } = this.pretestScore(studentId, sessionId);
    const s = this.state(studentId, topicId);
    if (s.status !== "mastered") {
      s.status = "learning";
      s.level = Math.max(1, Math.min(3, known));
      s.streak = 0;
      s.wrong_streak = 0;
      this.saveState(s);
    }
    this.db.prepare("UPDATE topic_state SET pretest = ? WHERE student_id = ? AND topic_id = ?").run(known, studentId, topicId);
    return { correct, total, known, level: s.level, tier: pretestTier(known) };
  }

  // Test predznanja: »Tega še ne znam« – naloga šteje kot nerešena, naprej na naslednjo.
  skipPretestTask(studentId, row) {
    if (row.solved || row.attempts >= 1) return { error: "Ta naloga je že zaključena." };
    this.db.prepare("UPDATE tasks SET attempts = 1, solved = 0, first_try_correct = 0 WHERE id = ?").run(row.id);
    const next = this.sessionNext(row.session_id);
    return { skipped: true, correct: false, next, ...(next.finished ? { pretest: this.finishPretest(studentId, row.session_id) } : {}) };
  }

  // Tema za »Nova snov«: zadnja tema, ki se je učenec uči, sicer naslednja na poti.
  currentTopic(studentId, pathKey) {
    const view = this.pathView(studentId, pathKey);
    if (!view) return null;
    const open = new Map(view.units.filter((u) => !u.ahead).flatMap((u) => u.topics.map((t) => [t.id, t])));
    const recent = this.db
      .prepare("SELECT topic_id FROM topic_state WHERE student_id = ? AND topic_id LIKE ? AND status = 'learning' ORDER BY updated_at DESC")
      .all(studentId, `${pathKey}/%`)
      .map((r) => open.get(r.topic_id))
      .find((t) => t && t.practice);
    const t = recent || view.units.filter((u) => !u.ahead).flatMap((u) => u.topics).find((x) => x.status !== "mastered" && x.practice) || view.next;
    return t ? { id: t.id, name: t.name, practice: t.practice } : null;
  }

  // Današnji trening (~15 min): 70 % nove snovi in 30 % ponavljanja, prepleteno.
  // Ko se ponavljanje nabere, se razmerje obrne.
  startDaily(studentId, pathKey) {
    const open = this.openSession(studentId, "daily", (x) => x.created_at.slice(0, 10) === today());
    if (open) return this.sessionNext(open.id);
    const view = this.pathView(studentId, pathKey);
    if (!view) return null;
    const here = view.units.filter((u) => !u.ahead).flatMap((u) => u.topics).filter((t) => t.practice);
    const cur = this.currentTopic(studentId, pathKey);
    const fresh = [cur?.practice ? cur.id : null, ...here.filter((t) => t.status === "learning").map((t) => t.id)]
      .filter((v, i, a) => v && a.indexOf(v) === i)
      .slice(0, 2);
    const due = this.dueTopics(studentId, getPath(pathKey)?.subject);
    // Če ni ničesar na vrsti, priklic že osvojenih tem (brez vpliva na urnik ponavljanja).
    const old = due.length ? due : here.filter((t) => t.status === "mastered").map((t) => t.id);
    const oldMode = due.length ? "review" : "test";
    const backlog = due.length * RULES.reviewPerTopic;
    const share = backlog > RULES.backlogSuggest ? 1 - RULES.dailyNewShare : RULES.dailyNewShare;
    const N = RULES.dailyTasks;
    let nNew = fresh.length ? (old.length ? Math.round(N * share) : N) : 0;
    const nOld = old.length ? N - nNew : 0;
    if (!fresh.length && !old.length) return null;
    if (!nNew && !nOld) nNew = N;
    // Prepletanje: ponavljanje enakomerno razporejeno med novo snovjo.
    const plan = [];
    let a = 0, b = 0;
    for (let i = 0; i < nNew + nOld; i++) {
      const wantOld = nOld && (b + 1) / nOld <= (i + 1) / (nNew + nOld) + 1e-9;
      if ((wantOld && b < nOld) || a >= nNew) plan.push({ topic: old[b++ % old.length], mode: oldMode, level: 2 });
      else plan.push({ topic: fresh[a++ % fresh.length], mode: "practice" });
    }
    return this.sessionNext(this.createSession(studentId, "daily", plan, { path: pathKey, nNew, nOld }));
  }

  // Kratka ponovitev pred uro (in utrditev po njej) za predmet iz urnika: teme, ki se jih učenec
  // trenutno uči, in nazadnje osvojene teme (priklic). Ena seja na pot na dan.
  startClass(studentId, pathKey) {
    const open = this.openSession(studentId, "class", (x) => x.params.path === pathKey && x.created_at.slice(0, 10) === today());
    if (open) return this.sessionNext(open.id);
    const view = this.pathView(studentId, pathKey);
    if (!view) return null;
    const topics = view.units.filter((u) => !u.ahead).flatMap((u) => u.topics).filter((t) => t.practice);
    const ids = new Set(topics.map((t) => t.id));
    const recent = (status) =>
      this.db
        .prepare("SELECT topic_id FROM topic_state WHERE student_id = ? AND topic_id LIKE ? AND status = ? ORDER BY updated_at DESC LIMIT 3")
        .all(studentId, `${pathKey}/%`, status)
        .map((r) => r.topic_id)
        .filter((id) => ids.has(id));
    const cur = this.currentTopic(studentId, pathKey);
    const learning = [...new Set([...recent("learning"), cur?.practice ? cur.id : null].filter(Boolean))].slice(0, 2);
    const mastered = recent("mastered");
    const N = RULES.classTasks;
    const plan = [];
    for (let i = 0; i < N; i++) {
      const useOld = mastered.length && (!learning.length || i % 2 === 1);
      if (useOld) plan.push({ topic: mastered[(learning.length ? Math.floor(i / 2) : i) % mastered.length], mode: "review", level: 2 });
      else if (learning.length) plan.push({ topic: learning[i % learning.length], mode: "practice" });
    }
    if (!plan.length) return null;
    return this.sessionNext(this.createSession(studentId, "class", plan, { path: pathKey }));
  }

  // Vaja posameznega sklopa: prepletene naloge iz vseh tem sklopa (vsi sklopi so odprti).
  startUnit(studentId, pathKey, unitIndex) {
    const view = this.pathView(studentId, pathKey);
    const unit = view?.units[unitIndex];
    if (!unit) return null;
    const topics = unit.topics.filter((t) => t.practice).map((t) => t.id);
    if (!topics.length) return null;
    const open = this.openSession(studentId, "unit", (x) => x.params.path === pathKey && x.params.unit === unitIndex);
    if (open) return this.sessionNext(open.id);
    const order = shuffle(topics);
    const plan = Array.from({ length: Math.max(RULES.unitTasks, topics.length) }, (_, i) => ({ topic: order[i % order.length], mode: "practice" }));
    return this.sessionNext(this.createSession(studentId, "unit", plan, { path: pathKey, unit: unitIndex }));
  }

  // ---------- tekmovanja ----------
  // Tekmovalni trening: prepletene naloge iz vseh tem tekmovalne poti. Teme, ki se
  // jih učenec že uči, pridejo večkrat; težavnost se prilagaja kot pri vadnici.
  // year: leto šolanja učenca; teme samo do njegovega razreda (competition.js topicsForYear).
  startCompetition(studentId, pathKey, year = null, raven = null) {
    if (!isPrepPath(pathKey)) return null;
    const view = this.pathView(studentId, pathKey, year, raven);
    const topics = view?.units.flatMap((u) => u.topics).filter((t) => t.practice) || [];
    if (!topics.length) return null;
    // Odprt trening iste poti nadaljujemo, če je za isto raven mature (starejši brez ravni veljajo za vse).
    const open = this.openSession(studentId, "tek", (x) => x.params.path === pathKey && (x.params.raven === undefined || x.params.raven === raven));
    if (open) return this.sessionNext(open.id);
    const learning = shuffle(topics.filter((t) => t.status === "learning"));
    const rest = shuffle(topics.filter((t) => t.status !== "learning"));
    // Približno polovica nalog iz tem v učenju, ostalo iz drugih (tudi novih) tem.
    const pickLearning = learning.slice(0, Math.min(learning.length, 3));
    const pool = [...pickLearning, ...pickLearning, ...rest, ...learning.slice(3)];
    const chosen = [];
    for (const t of pool) {
      if (chosen.length >= TRAINING_TASKS) break;
      chosen.push(t.id);
    }
    while (chosen.length < TRAINING_TASKS) chosen.push(topics[chosen.length % topics.length].id);
    // Ista tema ne pride dvakrat zapored.
    const order = shuffle(chosen);
    for (let i = 1; i < order.length; i++) {
      if (order[i] !== order[i - 1]) continue;
      const j = order.findIndex((x, k) => k > i && x !== order[i - 1] && x !== order[i + 1]);
      if (j > 0) [order[i], order[j]] = [order[j], order[i]];
    }
    const plan = order.map((topic) => ({ topic, mode: "practice" }));
    return this.sessionNext(this.createSession(studentId, "tek", plan, { path: pathKey, raven }));
  }

  // Poskusno tekmovanje: 10 nalog iz različnih tem, od lažjih k težjim, na čas,
  // en poskus, brez namigov. Rezultat (točke) je viden šele na koncu.
  startContest(studentId, pathKey, year = null, raven = null) {
    if (!isPrepPath(pathKey)) return null;
    const path = getPath(pathKey);
    const all = path.units.flatMap((u) => u.topics).filter((t) => ravenKeeps(raven)(t) && hasGenerator(t.id)).map((t) => t.id);
    // Tekmovanje: samo teme do učenčevega razreda (kot kategorije po razredih pri Kenguruju in Vegovem).
    const topics = isCompetitionPath(pathKey) ? topicsForYear(all, year) : all;
    if (!topics.length) return null;
    const open = this.openSession(studentId, "contest", (x) => x.params.path === pathKey);
    if (open) {
      if (Date.now() <= open.params.deadline) return this.sessionNext(open.id);
      this.finishContest(open);
    }
    // Izpit: vprašanja in čas po formatu izpita; tekmovanje: 10 nalog od lažjih k težjim.
    const exam = isExamPath(pathKey) ? mockPlan(pathKey, raven) : null;
    const order = shuffle(topics);
    const plan = exam ? exam.plan : CONTEST.levels.map((level, i) => ({ topic: order[i % order.length], mode: "contest", level }));
    const minutes = exam ? exam.minutes : CONTEST.minutes;
    const now = Date.now();
    const params = { path: pathKey, started: now, deadline: now + minutes * 60000, minutes };
    return this.sessionNext(this.createSession(studentId, "contest", plan, params));
  }

  // Točke tekmovanja: pravilno v edinem poskusu in pred iztekom časa.
  contestResult(sess) {
    const tasks = this.db.prepare("SELECT * FROM tasks WHERE session_id = ? ORDER BY id").all(sess.id);
    const items = sess.plan.map((p, i) => {
      const t = tasks[i];
      const payload = t ? JSON.parse(t.payload) : null;
      const pts = p.points ?? (CONTEST.points[p.level] || 0);
      const correct = !!t?.first_try_correct;
      const answered = t?.last_answer != null;
      return {
        topicName: localName(getTopic(p.topic)?.name || "", payload?.textLang),
        level: p.level,
        points: pts,
        // Negativne točke (JEE, NEET) samo za napačen odgovor, ne za izpuščeno vprašanje.
        earned: correct ? pts : answered ? p.penalty || 0 : 0,
        answered,
        correct,
        yourAnswer: t?.last_answer ?? null,
        taskId: t?.id ?? null,
        task: payload ? { ...publicTask(payload), solution: payload.solution, correctIndex: payload.answer.type === "choice" ? payload.answer.index : null } : null,
      };
    });
    const points = items.reduce((s, x) => s + x.earned, 0);
    const maxPoints = items.reduce((s, x) => s + x.points, 0);
    const usedMs = Math.min((sess.params.finishedAt || Date.now()) - sess.params.started, sess.params.minutes * 60000);
    const scaled = scaledScore(sess.params.path, points, maxPoints);
    const grade = examGrade(sess.params.path, points, maxPoints);
    const wrong = items.filter((x) => x.answered && !x.correct).length;
    return { points, maxPoints, correct: items.filter((x) => x.correct).length, wrong, total: items.length, minutes: Math.ceil(usedMs / 60000), scaled, grade, items };
  }

  // Zaključi tekmovanje (vse rešeno, učenec je končal ali je čas potekel). XP enkrat.
  finishContest(sess) {
    if (typeof sess === "string") sess = this.getSession(sess);
    if (!sess || sess.kind !== "contest") return null;
    if (!sess.finished) {
      sess.params.finishedAt = Math.min(Date.now(), sess.params.deadline);
      const result = this.contestResult(sess);
      sess.params.points = result.points;
      sess.params.maxPoints = result.maxPoints;
      this.db.prepare("UPDATE sessions SET finished = 1, params = ? WHERE id = ?").run(JSON.stringify(sess.params), sess.id);
      sess.finished = 1;
      // XP: pri izpitu največ 40 (kot pri tekmovanju), sorazmerno z rezultatom.
      const xp = isExamPath(sess.params.path) ? Math.round((40 * Math.max(0, result.points)) / result.maxPoints) : result.points;
      if (xp > 0) result.xp = this.award(sess.student_id, [[xp, isExamPath(sess.params.path) ? "poskusni izpit" : "poskusno tekmovanje"]]);
      return result;
    }
    return this.contestResult(sess);
  }

  // Konec z natipkanim, z »Preveri« še neoddanim odgovorom trenutne naloge (gumb Končaj ali iztek časa, AUDIT-136):
  // najprej oddaja, nato zaključek. Odgovor šteje samo za nalogo tega tekmovanja in samo enkrat (že oddana naloga
  // vrne shranjeni izid); zavrnjen odgovor (zapis brez enote, pozen, napaka) konca ne ustavi.
  finishContestWithAnswer(sess, taskId, input) {
    if (typeof sess === "string") sess = this.getSession(sess);
    if (!sess || sess.kind !== "contest") return null;
    const text = typeof input === "string" ? input.slice(0, 200) : "";
    const row = !sess.finished && text.trim() && Number.isInteger(taskId) ? this.getTask(taskId) : null;
    let ended = null;
    if (row && row.session_id === sess.id && row.student_id === sess.student_id && row.mode === "contest") {
      try {
        ended = this.answer(sess.student_id, row.id, text, { contestEnd: true }).contest || null;
      } catch {}
    }
    // Zadnja naloga ali iztek časa je tekmovanje že zaključil (izid z XP); sicer zaključek s stanjem iz baze (XP enkrat).
    return ended || this.finishContest(sess.id);
  }

  // Tekmovanje: naloga ostane brez odgovora (0 točk), naprej na naslednjo.
  skipContestTask(studentId, taskId) {
    const row = this.getTask(taskId);
    if (row && row.student_id === studentId && row.mode === "pretest") return this.skipPretestTask(studentId, row);
    if (!row || row.student_id !== studentId || row.mode !== "contest") return { error: "Naloga ne obstaja." };
    if (row.solved || row.attempts >= 1) return { error: "Ta naloga je že zaključena." };
    const sess = this.getSession(row.session_id);
    if (!sess || sess.finished) return { error: "To tekmovanje je že končano." };
    if (Date.now() > sess.params.deadline) return { timeUp: true, contest: this.finishContest(sess) };
    this.db.prepare("UPDATE tasks SET attempts = 1, solved = 0, first_try_correct = 0 WHERE id = ?").run(taskId);
    const next = this.sessionNext(row.session_id);
    return { saved: true, skipped: true, next, ...(next.contest ? { contest: next.contest } : {}) };
  }

  // Pripravljenost na izpit (NPZ, matura): delež snovi izpita, ki jo učenec že zna, in tri najšibkejše teme.
  // Tema izpita šteje kot njena osnovna tema na Učni poti (MAT-EX-NPZ9/… ↔ MAT-OS-8/…): velja boljše stanje.
  // Ocena teme: topicScore (izkazano znanje, iste ocene kot priprava na test; AUDIT-189). Šibke so teme z najnižjo oceno; ob enaki oceni najprej tiste z več napačnimi prvimi odgovori.
  examReadiness(studentId, pathKey, raven = null) {
    if (!isExamPath(pathKey)) return null;
    const path = getPath(pathKey);
    const forRaven = ravenKeeps(raven);
    const now = nowSql();
    const ui = this.uiLang(studentId);
    const topics = [];
    path.units.forEach((u, ui0) =>
      u.topics.forEach((t0, ti) => {
        if (!forRaven(t0) || !hasGenerator(t0.id)) return;
        const ids = [t0.id, ...(t0.base || [])];
        const { score, tried: n, wrong } = ocenaPovezanihTem(this.db, studentId, ids, now);
        const t = localTopic(t0, ui);
        topics.push({ id: t0.id, ids, name: t.name, unit: localUnitTitle(u, ui), score, tried: n, wrongRate: n ? wrong / n : 0, order: ui0 * 1000 + ti });
      }),
    );
    if (!topics.length) return { percent: 0, weakest: [] };
    const percent = Math.round((100 * topics.reduce((s, t) => s + t.score, 0)) / topics.length);
    // Tema, ki jo priporočilo odpre (AUDIT-137): izpitna tema (MAT-EX-MATURA/…) ima iste naloge kot njena osnovna tema na
    // Učni poti (MAT-SS-4/…), a svoje stanje in svoj test predznanja. Kartica Danes in »Najprej vadi« zato odpreta tisto,
    // ki jo je učenec začel: z zadnjo nalogo (test predznanja in vaja; poskusni izpit ne), sicer z začetim stanjem (zgled,
    // vaja, opravljen test predznanja, ročna oznaka). Tema, ki je ni začel, ostane izpitna.
    const lastTask = this.db.prepare("SELECT MAX(id) AS id FROM tasks WHERE student_id = ? AND topic_id = ? AND mode != 'contest'");
    const started = this.db.prepare("SELECT updated_at FROM topic_state WHERE student_id = ? AND topic_id = ? AND (status != 'new' OR seen_example = 1 OR pretest IS NOT NULL)");
    const opened = (t) => {
      let best = null;
      let last = -1;
      for (const id of t.ids) {
        const n = lastTask.get(studentId, id)?.id;
        if (n != null && n > last) [best, last] = [id, n];
      }
      let at = "";
      if (!best)
        for (const id of t.ids) {
          const u = started.get(studentId, id)?.updated_at;
          if (u && u > at) [best, at] = [id, u];
        }
      return best || t.id;
    };
    const out = (t) => ({ id: opened(t), name: t.name, unit: t.unit, status: t.score === 0 ? "new" : t.score < 0.8 ? "learning" : "due" });
    // En vir priporočila (audit #8, 25. 11. 2026): »Najprej vadi« se začne s temo, ki jo ponudi kartica Danes na Učni
    // poti (server/app.js danesMatura). Najprej vadene teme, najšibkejša prva (= weakestTried); neizvadena tema o
    // šibkosti ne pove nič, zato nevadene sledijo v vrstnem redu Učne poti od teme na vrsti naprej (pathView.next),
    // ostale po katalogu. Ob enaki šibkosti velja isti vrstni red Učne poti.
    const plan = this.planOrder(studentId);
    for (const t of topics) t.plan = Math.min(...t.ids.map((id) => plan.get(id) ?? Infinity));
    const vaden = (t) => t.tried > 0 || t.score > 0;
    const sorted = topics
      .filter((t) => t.score < 1)
      .sort(
        (a, b) =>
          vaden(b) - vaden(a) ||
          (vaden(a) ? a.score - b.score || b.wrongRate - a.wrongRate || b.tried - a.tried : 0) ||
          (a.plan === b.plan ? 0 : a.plan < b.plan ? -1 : 1) ||
          a.order - b.order,
      );
    const weakest = sorted.slice(0, 3).map(out);
    // Najšibkejša med temami, ki jih je učenec že vadil (kartica Danes).
    const vadena = sorted.find(vaden);
    return { percent, weakest, weakestTried: vadena ? out(vadena) : null };
  }

  // Vrstni red Učne poti učenca od teme na vrsti (pathView.next, ista kot kartica Danes, Današnji trening in
  // »Naslednja«) naprej, s sklopi »naprej« vred: id teme → mesto (0 = na vrsti). Teme pred njo in pot brez teme na
  // vrsti: brez mesta.
  planOrder(studentId) {
    const settings = this.store.getStudent?.(studentId)?.settings;
    const key = settings && pathKeyFor(settings);
    const view = key && this.pathView(studentId, key);
    if (!view?.next) return new Map();
    const ids = view.units.flatMap((u) => u.topics.map((t) => t.id));
    return new Map(ids.slice(Math.max(0, ids.indexOf(view.next.id))).map((id, i) => [id, i]));
  }

  // Zadnji rezultati poskusnih tekmovanj na tej poti.
  contestHistory(studentId, pathKey, limit = 5) {
    return this.db
      .prepare("SELECT * FROM sessions WHERE student_id = ? AND kind = 'contest' AND finished = 1 ORDER BY created_at DESC, rowid DESC")
      .all(studentId)
      .map((r) => ({ ...r, params: JSON.parse(r.params) }))
      .filter((r) => r.params.path === pathKey && r.params.maxPoints)
      .slice(0, limit)
      .map((r) => ({ date: r.created_at.slice(0, 10), points: r.params.points, maxPoints: r.params.maxPoints }));
  }

  // Odprto tekmovanje (za gumb »Nadaljuj«), če čas še teče.
  openContest(studentId, pathKey) {
    const open = this.openSession(studentId, "contest", (x) => x.params.path === pathKey);
    return open && Date.now() <= open.params.deadline ? { deadline: open.params.deadline } : null;
  }

  // ---------- priprava na test ----------
  // Načrt testa je aktivna priprava (server/priprava/aktivna.js, docs/priprava.md PR 2b).
  testPlan(studentId) {
    const r = aktivnaPriprava(this.db, studentId);
    if (!r?.pot || !r.datum_testa) return null;
    let units = [];
    try {
      units = JSON.parse(r.sklopi || "[]");
    } catch {}
    const path = getPath(r.pot);
    const daysLeft = Math.round((Date.parse(r.datum_testa) - Date.parse(nowParts().date)) / 86400000); // slovenski dan, kot v urniku
    return {
      path: r.pot,
      subject: path?.subject || null,
      units,
      unitTitles: units.map((i) => path?.units[i]?.title).filter(Boolean),
      date: r.datum_testa,
      daysLeft,
      // Test iz urnika (server/orodja/schedule.js): priprava mu sledi sama, dokler je učenec ne spremeni.
      eventId: r.dogodek_id || null,
      // Priprava, v katero gredo viri in izseki tega testa (/api/students/:id/priprave/:pid).
      pripravaId: r.id,
    };
  }
  // naslov: ime testa iz urnika (sicer ime učne poti); shrani se šifrirano kot naslov priprave.
  setTestPlan(studentId, pathKey, units, date, eventId = null, naslov = null) {
    const path = getPath(pathKey);
    const clean = [...new Set((Array.isArray(units) ? units : []).map(Number))].filter((i) => Number.isInteger(i) && path?.units[i]);
    // Pravi koledarski dan (2026-13-45 ne), kot pri /priprave.
    const d = String(date);
    if (!path || !clean.length || !/^\d{4}-\d{2}-\d{2}$/.test(d) || !(Date.parse(`${d}T00:00:00Z`) >= 0) || new Date(`${d}T00:00:00Z`).toISOString().slice(0, 10) !== d) return null;
    nastaviTest(this.db, studentId, { pot: pathKey, sklopi: clean, datum: date, dogodek: eventId, naslov: naslov || path.label, predmet: path.subject || null });
    // Stare nedokončane seje priprave zapremo, nova upošteva nov načrt.
    this.db.prepare("UPDATE sessions SET finished = 1 WHERE student_id = ? AND kind = 'test' AND finished = 0").run(studentId);
    return this.testPlan(studentId);
  }
  clearTestPlan(studentId) {
    odstraniTest(this.db, studentId);
  }
  // Mešane naloge iz izbranih sklopov; bližje kot je test, težje so.
  startTest(studentId) {
    const plan = this.testPlan(studentId);
    if (!plan) return null;
    const open = this.openSession(studentId, "test", (x) => x.created_at.slice(0, 10) === today());
    if (open) return this.sessionNext(open.id);
    const path = getPath(plan.path);
    const all = plan.units.flatMap((i) => path.units[i].topics).filter((t) => hasGenerator(t.id));
    // Osnovna raven brez tem samo za višjo raven; če izbrani sklopi nimajo drugih tem, ostanejo vse.
    const own = all.filter(ravenKeeps(this.profileRaven(studentId, plan.path)));
    const topics = (own.length ? own : all).map((t) => t.id);
    if (!topics.length) return null;
    const d = plan.daysLeft;
    const levels = d >= 7 ? [1, 1, 2, 2, 2, 2, 2, 2, 3, 3] : d >= 3 ? [1, 2, 2, 2, 2, 3, 3, 3, 3, 3] : [2, 2, 3, 3, 3, 3, 3, 3, 3, 3];
    const order = shuffle(topics);
    const items = Array.from({ length: RULES.testTasks }, (_, i) => ({ topic: order[i % order.length], mode: "test", level: levels[i] }));
    return this.sessionNext(this.createSession(studentId, "test", items, { date: plan.date }));
  }

  // ---------- vaja iz testa ali domače naloge (server/napredek/vaja-iz-lista.js) ----------
  // skills: id-ji tem z generatorji (veščine, ki jih je učenec potrdil na seznamu). Naloge so samo naše (Vadnica),
  // od lažjih k težjim: prva tretjina stopnja 1, druga 2, zadnja 3; veščine se izmenjujejo. V seji so shranjeni samo
  // id-ji tem (nikoli besedilo izvirnih nalog).
  // extra: dodatni parametri seje (priprava na test: { priprava: id }, server/priprava/poti.js kviz).
  startList(studentId, skills, length, extra = {}) {
    const ids = [...new Set(skills)].filter((id) => getTopic(id) && hasGenerator(id)).slice(0, LIST.maxSkills);
    if (!ids.length || !LIST.lengths.includes(length)) return null;
    // Več veščin kot nalog: v vajo pride toliko (naključnih) veščin, kolikor je nalog; povzetek pozna samo te.
    const order = shuffle(ids).slice(0, length);
    const plan = Array.from({ length }, (_, i) => ({ topic: order[i % order.length], mode: "list", level: 1 + Math.min(2, Math.floor((3 * i) / length)) }));
    return this.sessionNext(this.createSession(studentId, "list", plan, { ...extra, skills: order }));
  }
  // Povzetek po veščinah: »ok« (vsaj 2 nalogi in vsaj 3/4 v prvem poskusu), »more« (pod tem) ali »few« (ena sama
  // pravilna naloga: premalo za oceno). apply (enkrat, ob koncu seje): šibka tema, ki je bila obvladana že pred to
  // sejo, gre jutri v ponavljanje (review: true); šibka nova tema dobi stanje »učim se« (vidna na poti).
  listSummary(sess, all, apply) {
    const lang = this.uiLang(sess.student_id);
    return (sess.params.skills || []).map((id) => {
      const rows = all.filter((t) => t.topic_id === id && t.first_try_correct !== null);
      const correct = rows.filter((t) => t.first_try_correct).length;
      const share = rows.length ? correct / rows.length : 0;
      // »none«: veščina brez odgovorjene naloge (odjemalec je ne pokaže).
      const status = !rows.length ? "none" : rows.length >= 2 && share >= LIST.okShare ? "ok" : rows.length === 1 && correct === 1 ? "few" : "more";
      const st = this.state(sess.student_id, id);
      const before = st.status === "mastered" && st.mastered_at && st.mastered_at < sess.created_at;
      if (apply && rows.length && status === "more") {
        if (before) this.advanceReview(sess.student_id, id, false);
        // Kviz priprave: zgrešena nova tema ostane nova (v načrtu ostane nova snov; napačen odgovor ne dvigne pripravljenosti).
        else if (st.status === "new" && !sess.params.priprava) {
          st.status = "learning";
          this.saveState(st);
        }
      } else if (apply && rows.length && sess.params.priprava && st.status !== "mastered") {
        // Kviz priprave na test: izkazano znanje premakne stanje teme (načrt in pripravljenost), obvladanje pa ostane
        // pravilo checkMastery. »ok« (vsaj 2 nalogi, ≥ 3/4 v prvem poskusu): stopnja višje (nova → učim se, vsaj
        // stopnja 2; števca zaporednih odgovorov od začetka, kot ob vsaki spremembi stopnje); »few« (ena pravilna): nova →
        // učim se.
        if (status === "ok") {
          const level = st.status === "new" ? Math.max(2, st.level || 1) : Math.min(3, (st.level || 1) + 1);
          Object.assign(st, { status: "learning", ...(level !== st.level ? { level, streak: 0, wrong_streak: 0 } : {}) });
        } else if (st.status === "new") st.status = "learning";
        this.saveState(st);
      }
      return { id, name: localTopic(getTopic(id), lang)?.name || getTopic(id)?.name || id, correct, total: rows.length, status, ok: status === "ok", review: status === "more" && !!before };
    });
  }

  // Pregled za spodnjo vrstico.
  modes(studentId, pathKey) {
    const dueCount = this.dueTopics(studentId, getPath(pathKey)?.subject).length;
    const backlog = dueCount * RULES.reviewPerTopic;
    const daily = this.db
      .prepare("SELECT finished FROM sessions WHERE student_id = ? AND kind = 'daily' AND date(created_at) = date('now') ORDER BY created_at DESC LIMIT 1")
      .get(studentId);
    const openKinds = this.db
      .prepare("SELECT DISTINCT kind FROM sessions WHERE student_id = ? AND finished = 0")
      .all(studentId)
      .map((r) => r.kind);
    return {
      newTopic: pathKey ? this.currentTopic(studentId, pathKey) : null,
      dueCount,
      reviewBacklog: backlog,
      suggestReview: backlog > RULES.backlogSuggest,
      daily: { done: !!daily?.finished, open: !!daily && !daily.finished },
      testPlan: this.testPlan(studentId),
      openKinds,
    };
  }

  // ---------- vaje brez povezave (lahki način) ----------
  // Paket nalog za teme poti, kjer učenec je (brez sklopov »naprej«): naloge z rešitvami, da jih odjemalec preveri sam.
  // Ob ponovni povezavi strežnik iz semena znova ustvari isto nalogo in odgovor preveri še enkrat.
  offlinePack(studentId, pathKey, perTopic = 6) {
    const view = this.pathView(studentId, pathKey);
    if (!view) return null;
    const topics = view.units.filter((u) => !u.ahead).flatMap((u) => u.topics.map((t) => ({ ...t, unit: u.title }))).filter((t) => t.practice);
    const path = getPath(pathKey);
    // Vsa pisanja paketa (do ~120 vrstic) v eni transakciji namesto vsaka v svoji (skalabilnost: paket ob prvem odprtju
    // dneva, pri razredu ~100 hkrati; scripts/meritve/meri-razred.mjs; Store.transakcija v server/db.js). Transakcija z izdelavo nalog traja največ ~60 ms
    // (FIZ-TEK-SS, en procesor, 10. 12. 2026); napaka sredi paketa ga razveljavi celega (paket se ne šteje v dnevno mejo).
    return this.store.transakcija(() => this.#offlinePackV(studentId, pathKey, perTopic, view, topics, path));
  }

  #offlinePackV(studentId, pathKey, perTopic, view, topics, path) {
    const tasks = {};
    const info = {};
    // Omejitev izdaje: največ RULES.offlinePacksPerDay paketov na dan (tabela offline_issued ne raste neomejeno).
    this.db.prepare("DELETE FROM offline_packs WHERE created_at < datetime('now','-1 day')").run();
    const packsToday = this.db.prepare("SELECT COUNT(*) AS n FROM offline_packs WHERE student_id = ?").get(studentId).n;
    if (packsToday >= RULES.offlinePacksPerDay) return { limited: true };
    this.db.prepare("INSERT INTO offline_packs (student_id) VALUES (?)").run(studentId);
    // Izdane naloge (seme, raven): sinhronizacija sprejme samo te, ne poljubnih semen (P2: neomejen XP).
    const issue = this.db.prepare("INSERT OR IGNORE INTO offline_issued (student_id, topic_id, seed, level, year, generator, odtis, lang) VALUES (?, ?, ?, ?, ?, ?, ?, ?)");
    const lang = this.taskLang(studentId);
    this.db.prepare(`DELETE FROM offline_issued WHERE created_at < datetime('now','-${RULES.offlineIssuedDays} days')`).run();
    for (const t of topics) {
      const topic = getTopic(t.id);
      info[t.id] = { id: t.id, name: topic.name, goals: topic.goals, unit: topic.unit, path: pathKey, subject: topic.subject, pathLabel: path.label };
      tasks[t.id] = Array.from({ length: perTopic }, (_, i) => {
        const level = Math.max(1, Math.min(3, t.level + (i % 3 === 2 ? 1 : 0)));
        const task = generateTask(t.id, level, undefined, lang, this.taskYear(studentId));
        issue.run(studentId, t.id, task.seed, level, this.taskYear(studentId), task.generator, odtisIzdaje(t.id, level, task.seed, this.taskYear(studentId), task.generator), lang === "en-GB" && task.textLang !== "en" ? "en" : lang); // brez prevoda jo je učenec dobil slovensko
        return { level, seed: task.seed, task: publicTask(task), answer: task.answer, solution: task.solution, hint: task.hint, ...(task.izvirnik ? { izvirnik: task.izvirnik } : {}) };
      });
    }
    return { path: pathKey, created: new Date().toISOString(), view, topics: info, tasks };
  }

  // Naloga iz paketa, kot je bila izdana, ali null, če je ni mogoče zanesljivo sestaviti.
  #izdanaNaloga(studentId, topicId, level, seed, { year, generator, odtis, lang }) {
    if (!generator && generatorIds(topicId, year).some(spremenjenGenerator)) return null;
    if (generator && odtisIzdaje(topicId, level, seed, year, generator) !== odtis) return null;
    try {
      // Jezik ob izdaji (AUDIT-406), ne zdajšnji: »1,020« je v angleški nalogi 1020, v slovenski 1,02.
      const t = generateTask(topicId, level, seed, lang || this.taskLang(studentId), year, generator);
      // Izdana angleško, zdaj pa prevoda ni (angleški generatorji se niso naložili): decimalna pika velja vseeno.
      const pika = lang === "en-GB" && t && !t.answer.dot && ["number", "fraction"].includes(t.answer.type);
      return pika ? { ...t, answer: { ...t.answer, dot: true } } : t;
    } catch {
      return null;
    }
  }

  // Odgovori brez povezave: [{ topic_id, level, seed, answer, hint?, more? }]. Vsako nalogo štejemo enkrat.
  // hint: true = učenec je pred odgovorom odprl namig (AUDIT-291); more = poznejši odgovori iste naloge po vrsti
  // (AUDIT-304). Oboje šteje kot na spletu; brez teh polj (starejši odjemalci, mobilna aplikacija) velja samo prvi odgovor.
  // Šteje samo naloga, ki jo je strežnik izdal v paketu (offline_issued, z isto ravnjo). V napredek štejejo vse,
  // XP (in s tem lige) pa največ RULES.offlineXpPerDay nalog na dan, toliko kot dnevni sklop: paket ima rešitve,
  // zato bi si kdo s skripto sicer »kupil« ligo (P2).
  offlineSync(studentId, results = []) {
    let synced = 0;
    let correct = 0;
    let skipped = 0;
    let noXp = 0;
    const seen = this.db.prepare("INSERT OR IGNORE INTO offline_results (student_id, topic_id, seed) VALUES (?, ?, ?)");
    const issued = this.db.prepare(
      `SELECT year, generator, odtis, lang FROM offline_issued WHERE student_id = ? AND topic_id = ? AND seed = ? AND level = ? AND created_at >= datetime('now','-${RULES.offlineIssuedDays} days')`,
    );
    // Naloga, katere prvi odgovor je že na strežniku (popravek je prišel po sinhronizaciji): še odprta vrstica te naloge.
    // XP samo, če je prvi odgovor prišel danes (dnevna meja jo je že štela).
    const open = this.db.prepare(
      `SELECT t.id, t.attempts, date(r.created_at) = date('now') AS today FROM tasks t JOIN offline_results r USING (student_id, topic_id)
       WHERE t.student_id = ? AND t.topic_id = ? AND r.seed = ? AND json_extract(t.payload, '$.seed') = r.seed
         AND t.mode = 'practice' AND t.session_id IS NULL AND t.solved = 0 AND t.attempts BETWEEN 1 AND ? LIMIT 1`,
    );
    // Odgovori po vrsti do pravilnega; answer() sam konča nalogo po zadnjem poskusu.
    const oddaj = (id, answers, xp) => {
      let out = {};
      for (const a of answers) if (!out.correct) out = this.answer(studentId, id, a, { xp });
      return out.correct ? 1 : 0;
    };
    let left = RULES.offlineXpPerDay - this.db.prepare("SELECT COUNT(*) AS n FROM offline_results WHERE student_id = ? AND date(created_at) = date('now')").get(studentId).n;
    for (const r of results.slice(0, 300)) {
      const level = Number(r?.level);
      const seed = Number(r?.seed);
      if (!getTopic(r?.topic_id) || !hasGenerator(r.topic_id) || ![1, 2, 3].includes(level) || !Number.isInteger(seed) || seed < 0 || seed >= 2 ** 31) continue;
      const iss = issued.get(studentId, r.topic_id, seed, level);
      if (!iss) {
        skipped += 1;
        continue;
      }
      // Razred ob izdaji (učenec ga je vmes lahko spremenil): ista naloga kot v paketu. NULL (paket izdan pred
      // shranjevanjem razreda, ali učenec brez razreda) = naloga brez razreda, kot ob izdaji teh paketov.
      // Generator in odtis ob izdaji (AUDIT-263): če naloge po posodobitvi ni mogoče sestaviti enako, je ne ocenimo.
      const task = this.#izdanaNaloga(studentId, r.topic_id, level, seed, iss);
      if (!task) {
        skipped += 1;
        continue;
      }
      const more = Array.isArray(r.more) ? r.more.slice(0, RULES.maxAttempts - 1) : [];
      const answers = [r.answer, ...more].map((a) => (typeof a === "object" ? "" : String(a ?? "").slice(0, 200)));
      if (!seen.run(studentId, r.topic_id, seed).changes) {
        // Že upoštevanih odgovorov (toliko, kolikor je poskusov) ne štejemo znova, zato je ponovno pošiljanje brez učinka.
        const t = more.length ? open.get(studentId, r.topic_id, seed, RULES.maxAttempts - 1) : null;
        if (!t || t.attempts >= answers.length) continue;
        const xp = !!t.today && left >= 0;
        if (!xp) noXp += 1;
        correct += oddaj(t.id, answers.slice(t.attempts), xp);
        synced += 1;
        continue;
      }
      const xp = left > 0;
      left -= 1;
      if (!xp) noXp += 1;
      const id = this.saveTask(studentId, task, "practice");
      if (r.hint === true) this.markHelped(studentId, id);
      correct += oddaj(id, answers, xp);
      synced += 1;
    }
    return { synced, correct, ...(skipped ? { skipped } : {}), ...(noXp ? { no_xp: noXp } : {}) };
  }

  // ---------- odgovor ----------
  // opts.xp === false: odgovor šteje v napredek, XP pa ne (vaje brez povezave nad dnevno mejo).
  // opts.attempt: kateri poskus po vrsti je to za odjemalca (1–3); brez njega (starejši odjemalci) vsak odgovor šteje.
  answer(studentId, taskId, input, opts = {}) {
    const giveXp = opts.xp !== false;
    const row = this.getTask(taskId);
    if (!row || row.student_id !== studentId) return { error: "Naloga ne obstaja." };
    const oneShot = ONE_SHOT.includes(row.mode);
    const maxAttempts = oneShot ? 1 : RULES.maxAttempts;
    if (row.solved || row.attempts >= maxAttempts) return this.closedAnswer(studentId, row);
    if (row.mode === "contest") {
      const sess = this.getSession(row.session_id);
      if (!sess || sess.finished) return { error: "To tekmovanje je že končano." };
      // Po izteku časa odgovor ne šteje več; odgovor, ki gre s koncem (opts.contestEnd), še CONTEST_END_GRACE_MS.
      if (Date.now() > sess.params.deadline + (opts.contestEnd ? CONTEST_END_GRACE_MS : 0)) return { timeUp: true, contest: this.finishContest(sess) };
    }

    const task = row.payload;
    // Pravilno pretvorjen rezultat (druga predpona) velja povsod, kjer besedilo ne zahteva enote (j, 17. 11. 2026).
    // math: cel zapis (»5√7«, »y = −9x + 6«) in izraz namesto števila; find: »b = 7« pri iskani količini b.
    const res = preveriOdgovor(checkAnswer, task.answer, input, { convert: true, ...zaPreverjanje(task), math: MATH });
    // code/params: prevod sporočila v jeziku vmesnika (message ostane slovenski).
    const out = { kind: res.kind, message: res.message || null, ...(res.code ? { code: res.code, params: res.params || {} } : {}) };

    // Napake v zapisu (manjka enota, neokrajšan ulomek ...) ne štejemo kot poskus. Napačna enota (chk.unit) na
    // tekmovanju in poskusnem izpitu (mode »contest«) šteje kot napačen odgovor (j, 17. 11. 2026: »Nevtralno + šteje
    // na tekmovanjih«); manjkajoča enota (chk.addUnit) je povsod nov poskus.
    const wrongUnitCounts = res.kind === "unit" && res.code === "chk.unit" && row.mode === "contest";
    if (["format", "unit", "simplify"].includes(res.kind) && !wrongUnitCounts) {
      return { ...out, retry: true };
    }

    // Ponovljen »Preveri« po izgubljenem odzivu (AUDIT-304): ta poskus z istim odgovorom je že upoštevan, zato vrnemo isti
    // izid brez novega poskusa. Učenec, ki isti odgovor zavestno odda še enkrat, ima večji attempt in porabi poskus.
    const isti = !oneShot && Number.isInteger(opts.attempt) && opts.attempt >= 1 && row.attempts >= opts.attempt;
    if (isti && row.last_answer === String(input).slice(0, 200)) return this.#napacen(out, res, task, row.attempts);

    const correct = res.kind === "correct";
    const attempts = row.attempts + 1;
    const firstTry = row.attempts === 0;
    this.db
      .prepare(
        `UPDATE tasks SET attempts = ?, solved = ?, last_answer = ?, first_try_correct = COALESCE(first_try_correct, ?),
         answered_at = CASE WHEN ? THEN COALESCE(answered_at, datetime('now')) ELSE answered_at END,
         answer_order = CASE WHEN ? THEN MAX((SELECT MAX(id) FROM tasks),
           1 + COALESCE((SELECT MAX(answer_order) FROM tasks WHERE answer_order IS NOT NULL), 0)) ELSE answer_order END WHERE id = ?`,
      )
      // Čas prvega odgovora (N-09) samo ob prvem odgovoru: naloga, začeta pred to različico, ga ne dobi ob drugem.
      // answer_order (red prvih odgovorov, ključ answerKey pri review_failed) je ≥ MAX(id): naloge brez answer_order
      // (odgovorjene pred to različico) se razvrščajo po id, zato mora biti nova rešitev za vsemi, tudi če je bila naloga
      // izdana prej (nižji id) kot katera od starih; sicer bi se lahko uvrstila pred starejšo zgrešeno ponovitev in je ne
      // bi počistila. +1 nad MAX(answer_order) ohrani red med novimi odgovori (dve nalogi, odprti hkrati).
      .run(attempts, correct ? 1 : 0, String(input).slice(0, 200), firstTry ? (correct ? 1 : 0) : null, firstTry ? 1 : 0, firstTry ? 1 : 0, taskId);

    const topic = getTopic(row.topic_id);
    // Analitika za šibke točke (enako kot META iz klepeta); test predznanja ne šteje,
    // saj nove snovi učenec še ne pozna.
    if (row.mode !== "pretest") this.store.addEvent({
      student_id: studentId,
      conversation_id: null,
      message_id: null,
      subject: topic?.subject ?? null,
      topic: topic?.name ?? null,
      topic_id: topic ? row.topic_id : null,
      error: correct ? 0 : 1,
      mode: "V",
      flag: "none",
    });

    if (row.mode === "contest") {
      out.saved = true;
      out.next = this.sessionNext(row.session_id);
      if (out.next.contest) out.contest = out.next.contest;
      return out;
    }
    if (row.mode === "pretest") {
      out.correct = correct;
      out.next = this.sessionNext(row.session_id);
      if (out.next.finished) out.pretest = this.finishPretest(studentId, row.session_id);
      return out;
    }
    if (row.mode === "placement") {
      out.correct = correct;
      if (!correct && res.kind === "rounding") out.message = res.message;
      out.next = this.sessionNext(row.session_id);
      if (out.next.finished) out.placement = this.finishPlacement(studentId, row.session_id);
      return out;
    }

    const s = this.state(studentId, row.topic_id);
    if (correct) {
      out.correct = true;
      Object.assign(out, solutionOf(task));
      const helped = row.hint_used || attempts > 1;
      const xp = taskXp(row.level, helped, 1);
      const reasons = [[xp, helped ? "pravilno (s pomočjo)" : "pravilno"]];
      if (attempts > 1) reasons.push([XP.fixBonus, "popravljena napaka"]);
      out.xp = giveXp ? this.award(studentId, reasons) : null;

      if (row.mode === "practice") {
        if (firstTry) {
          s.wrong_streak = 0;
          s.streak += 1;
          if (s.streak >= RULES.levelUpStreak && s.level < 3) {
            s.level += 1;
            s.streak = 0;
            out.levelUp = s.level;
          }
        }
        this.saveState(s);
        if (s.status !== "mastered" && this.checkMastery(studentId, row.topic_id)) {
          this.markMastered(studentId, row.topic_id, "practice");
          out.mastered = true;
          if (giveXp) out.xp = this.award(studentId, [[XP.mastery, "obvladana tema"]], out.xp);
        }
      }
      if (row.mode === "review" && firstTry && !this.#zePonovljena(studentId, row)) this.advanceReview(studentId, row.topic_id, true);
      // Vaja iz testa: naloge štejejo v obvladanje teme (kot vaja), stopnje teme ne spreminjajo (načrt je od lažjih k težjim).
      if (row.mode === "list" && s.status !== "mastered" && this.checkMastery(studentId, row.topic_id)) {
        this.markMastered(studentId, row.topic_id, "practice");
        out.mastered = true;
        if (giveXp) out.xp = this.award(studentId, [[XP.mastery, "obvladana tema"]], out.xp);
      }
      if (row.session_id) out.next = this.sessionNext(row.session_id);
      // Samorazlaga: občasno vprašanje »zakaj?«
      if (Math.random() < 0.3) out.selfExplain = "Razloži sam sebi v enem stavku: zakaj je bil ključni korak pravilen?";
      return out;
    }

    // Napačno
    // Šteje prvi poskus vsake naloge (kot pri streak): raven se zniža šele po RULES.levelDownStreak napačnih
    // zapored na isti ravni; pravilen odgovor ali sprememba ravni števec ponastavi.
    if (row.mode === "practice" && firstTry) {
      s.streak = 0;
      s.wrong_streak = (s.wrong_streak || 0) + 1;
      if (s.wrong_streak >= RULES.levelDownStreak) {
        s.wrong_streak = 0;
        if (s.level > 1) {
          s.level -= 1;
          out.levelDown = s.level;
        }
      }
      this.saveState(s);
    }
    if (row.mode === "review" && firstTry) this.advanceReview(studentId, row.topic_id, false);
    this.db.prepare("UPDATE tasks SET hint_used = 1 WHERE id = ?").run(taskId);
    this.#napacen(out, res, task, attempts);
    if (row.session_id && out.attemptsLeft <= 0) out.next = this.sessionNext(row.session_id);
    return out;
  }

  // Izid napačnega odgovora po danem številu poskusov (tudi za ponovljeno oddajo); ne spremeni ničesar.
  #napacen(out, res, task, attempts) {
    Object.assign(out, { correct: false, hint: task.hint, attempts });
    if (res.mistake) out.mistake = res.mistake;
    if (res.kind !== "rounding") Object.assign(out, { message: "Ni še pravilno. Poglej namig in poskusi znova. Kje si se zataknil?", code: "chk.tryAgain", params: {} });
    out.attemptsLeft = RULES.maxAttempts - attempts;
    if (out.attemptsLeft <= 0) {
      // Po treh poskusih: rešen zgled (učenje iz zgleda), nato nova naloga.
      Object.assign(out, solutionOf(task));
      Object.assign(out, { message: "Poglejva rešen zgled, nato poskusiš podobno nalogo.", code: "chk.example", params: {} });
    }
    return out;
  }

  // Urnik ponavljanja (1, 3, 7, 21 dni) gre pri temi naprej enkrat na sejo in dan (AUDIT-293): seja ima pri temi dve
  // nalogi, zato bi sicer preskočil stopnjo. Napačen odgovor urnik vedno ponastavi, tudi pri drugi nalogi; po njem ga
  // pravilna naloga iste seje ali dneva ne dvigne. Tema, ki je medtem spet na vrsti (prekinjena seja, nadaljevana čez
  // nekaj dni), gre naprej.
  #zePonovljena(studentId, row) {
    const due = this.state(studentId, row.topic_id).review_due;
    if (due && due <= nowSql()) return false;
    return !!this.db
      .prepare(
        `SELECT 1 FROM tasks WHERE student_id = ? AND topic_id = ? AND mode = 'review' AND id != ? AND first_try_correct IS NOT NULL
           AND (session_id = ? OR date(COALESCE(answered_at, created_at)) = date('now')) LIMIT 1`,
      )
      .get(studentId, row.topic_id, row.id, row.session_id);
  }

  // Ponovni »Preveri« pri že zaključeni nalogi (dvojni dotik, popravljen odgovor po edinem
  // poskusu, izgubljen odziv prek tunela): vrnemo shranjeni izid in naslednjo nalogo namesto
  // napake. Nič se ne šteje znova (brez XP, poskusov in sprememb stanja teme).
  closedAnswer(studentId, row) {
    const out = { closed: true, kind: row.solved ? "correct" : "wrong", correct: !!row.solved };
    if (row.mode === "contest") out.saved = true;
    if (!ONE_SHOT.includes(row.mode)) Object.assign(out, solutionOf(row.payload));
    if (row.session_id) {
      out.next = this.sessionNext(row.session_id);
      if (out.next.contest) out.contest = out.next.contest;
      if (out.next.finished && row.mode === "placement") out.placement = { ...this.placementScore(row.session_id), xp: null };
      if (out.next.finished && row.mode === "pretest") out.pretest = this.pretestScore(studentId, row.session_id);
    }
    return out;
  }

  // Pomoč inštruktorja pri nalogi iz Vadnice (»Vprašaj inštruktorja«, tudi pred prvim odgovorom): naloga ni več
  // samostojna, kot pri namigu. Rešene naloge ne spremeni.
  markHelped(studentId, taskId) {
    this.db.prepare("UPDATE tasks SET hint_used = 1 WHERE id = ? AND student_id = ? AND solved = 0").run(taskId, studentId);
  }

  // Lestev namigov pred odgovorom (practice/index.js hintSteps); uporaba namiga zmanjša XP.
  hint(studentId, taskId, upTo) {
    const row = this.getTask(taskId);
    if (!row || row.student_id !== studentId) return { error: "Naloga ne obstaja." };
    if (ONE_SHOT.includes(row.mode)) return { error: "Pri tej nalogi namigov ni." };
    const steps = hintSteps(row.payload);
    const n = Math.max(1, Math.min(steps.length, Number(upTo) || 1));
    if (steps.length) this.db.prepare("UPDATE tasks SET hint_used = 1 WHERE id = ?").run(taskId);
    return { steps: steps.slice(0, n), total: steps.length };
  }

  checkMastery(studentId, topicId) {
    const last = this.db
      .prepare(
        `SELECT first_try_correct, level FROM tasks
         WHERE student_id = ? AND topic_id = ? AND mode IN ('practice','review','list') AND first_try_correct IS NOT NULL
         ORDER BY id DESC LIMIT ?`,
      )
      .all(studentId, topicId, RULES.masteryWindow);
    const correct = last.filter((t) => t.first_try_correct).length;
    const hard = last.filter((t) => t.first_try_correct && t.level >= 3).length;
    return correct >= RULES.masteryCorrect && hard >= RULES.masteryHard;
  }

  advanceReview(studentId, topicId, ok) {
    const s = this.state(studentId, topicId);
    if (s.status !== "mastered") return;
    if (ok) {
      s.review_stage += 1;
      const gap = reviewGap(s.review_stage);
      s.review_due = gap == null ? null : addDays(gap);
    } else {
      s.review_stage = 0;
      s.review_due = addDays(RULES.reviewDays[0]);
    }
    this.saveState(s);
  }

  placementScore(sessionId) {
    const all = this.db.prepare("SELECT first_try_correct FROM tasks WHERE session_id = ?").all(sessionId);
    const correct = all.filter((t) => t.first_try_correct).length;
    return { passed: correct / all.length >= RULES.placementPass, correct, total: all.length };
  }

  finishPlacement(studentId, sessionId) {
    const all = this.db.prepare("SELECT * FROM tasks WHERE session_id = ?").all(sessionId);
    const { passed, correct } = this.placementScore(sessionId);
    const topics = [...new Set(all.map((t) => t.topic_id))];
    let xp = null;
    if (passed) {
      // Vse teme sklopa (tudi brez vaj) štejemo kot obvladane.
      const t0 = getTopic(topics[0]);
      const unit = getPath(t0.path).units[t0.unitIndex];
      // Teme samo za višjo raven, ki jih preizkus osnovne ravni ni zajel, ostanejo neosvojene (sicer bi prišle v ponavljanje).
      const keep = ravenKeeps(this.profileRaven(studentId, t0.path));
      const own = unit.topics.filter(keep);
      for (const t of own.length ? own : unit.topics) this.markMastered(studentId, t.id, "placement");
      xp = this.award(studentId, [[XP.placement, "preizkus znanja"]]);
    } else {
      for (const id of topics) {
        const s = this.state(studentId, id);
        if (s.status === "new") {
          s.status = "learning";
          this.saveState(s);
        }
      }
    }
    return { passed, correct, total: all.length, xp };
  }

  // ---------- XP ----------
  award(studentId, items, prev = null) {
    const insert = this.db.prepare("INSERT INTO xp_events (student_id, amount, reason) VALUES (?, ?, ?)");
    // XP iz nalog pilota (razlog »pilot: …«) ne začne niza dni in ne prinese bonusa za niz (ta bi štel v ligah, B4).
    const notPilot = "COALESCE(reason, '') NOT LIKE 'pilot:%'";
    const firstToday = !this.db
      .prepare(`SELECT 1 FROM xp_events WHERE student_id = ? AND date(created_at) = date('now') AND ${notPilot} LIMIT 1`)
      .get(studentId);
    const all = [...items];
    const onlyPilot = items.every(([, reason]) => String(reason || "").startsWith("pilot:"));
    if (firstToday && !onlyPilot) {
      const streak = this.dayStreak(studentId) + 1;
      if (streak > 1) all.push([XP.dailyStreak(streak), `${streak} dni zapored`]);
    }
    for (const [amount, reason] of all) insert.run(studentId, amount, reason);
    const gained = all.reduce((s, [a]) => s + a, 0) + (prev?.gained || 0);
    return { gained, items: [...(prev?.items || []), ...all.map(([amount, reason]) => ({ amount, reason }))], ...this.xpSummary(studentId) };
  }

  // Koliko zaporednih dni do včeraj je učenec zbiral XP. Današnji dan ga še ne prekine (milostni dan),
  // en zamujen dan na teden pa ga tudi ne (samodejna zamrznitev, kot pri Duolingu); zamrznjen dan ne šteje.
  dayStreak(studentId) {
    const days = this.db
      .prepare("SELECT DISTINCT date(created_at) AS d FROM xp_events WHERE student_id = ? AND COALESCE(reason, '') NOT LIKE 'pilot:%' ORDER BY d DESC LIMIT 400")
      .all(studentId)
      .map((r) => r.d);
    const set = new Set(days);
    const d = new Date();
    const dayAt = (i) => new Date(d.getTime() - i * 86400000).toISOString().slice(0, 10);
    let streak = set.has(today()) ? 1 : 0;
    let frozen = -Infinity; // zadnji zamrznjen dan (dni nazaj)
    for (let i = 1; i < 400; i++) {
      if (set.has(dayAt(i))) {
        streak += 1;
        continue;
      }
      // Zamrznitev: samo en manjkajoč dan med aktivnima (ali pred današnjim) in največ enkrat na 7 dni.
      if (set.has(dayAt(i + 1)) && i - frozen >= 7) {
        frozen = i;
        continue;
      }
      break;
    }
    return streak;
  }

  xpSummary(studentId) {
    const total = this.db.prepare("SELECT COALESCE(SUM(amount),0) AS s FROM xp_events WHERE student_id = ?").get(studentId).s;
    // ownTotal: XP brez nalog pilota (razlog »pilot: …«); po njem klient ve, ali je učenec sam kaj rešil (uvod po prvi nalogi).
    const ownTotal = this.db.prepare("SELECT COALESCE(SUM(amount),0) AS s FROM xp_events WHERE student_id = ? AND COALESCE(reason, '') NOT LIKE 'pilot:%'").get(studentId).s;
    const week = this.db
      .prepare("SELECT COALESCE(SUM(amount),0) AS s FROM xp_events WHERE student_id = ? AND created_at >= ?")
      .get(studentId, weekStart()).s;
    const today = this.db
      .prepare("SELECT COALESCE(SUM(amount),0) AS s FROM xp_events WHERE student_id = ? AND date(created_at) = date('now')")
      .get(studentId).s;
    const lp = levelProgress(total);
    // Raven in napredek do naslednje (levelFrom/levelTo = skupni XP na začetku te in naslednje ravni),
    // današnji XP in dnevni cilj iz nastavitve profila xp_goal.
    const goal = cleanXpGoal(this.store.getStudent?.(studentId)?.settings?.xp_goal);
    return { total, ownTotal, week, today, goal, streak: this.dayStreak(studentId), level: lp.level, levelFrom: lp.from, levelTo: lp.to };
  }

}

// Ponedeljek tega tedna, 00:00 (UTC)
function weekStart() {
  const d = new Date();
  const day = (d.getUTCDay() + 6) % 7;
  d.setUTCDate(d.getUTCDate() - day);
  return d.toISOString().slice(0, 10) + " 00:00:00";
}
