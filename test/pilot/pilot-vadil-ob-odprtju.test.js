// AUDIT-203: vadena mesta (practiced) drugega preizkusa se zapišejo enkrat, ob prvem odprtju drugega preizkusa
// (server/pilot/pilot-ucinek.js). Prej so se računala šele ob koncu: skill_results ima eno vrstico na dan, vir in temo
// (last_at se ob vsaki vaji premakne na zdaj), zato je vaja pred odprtjem (9:55), ponovljena po odprtju (10:45),
// izginila iz okna [konec prvega, odprtje drugega). Ura: vrstice so postavljene relativno na SQLitov »zdaj«.
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { QUIZ } from "../../server/pilot/pilot-ucinek.js";
import { recordSkill } from "../../server/napredek/weaknesses.js";
import { rightInput } from "../../scripts/meritve/pilot-preizkus.js";

const quiet = { error() {}, warn() {}, info() {}, log() {} };

async function withServer(fn) {
  process.env.EVKLID_PILOT_VSI = "1";
  const store = openDb(":memory:");
  const app = createApp(store, { scheduler: false, log: quiet });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const call = async (path, body) => {
    const res = await fetch(base + path, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(body) });
    return { status: res.status, body: await res.json().catch(() => null) };
  };
  const warn = console.warn;
  console.warn = () => {};
  try {
    await fn({ call, db: store.db });
  } finally {
    console.warn = warn;
    server.close();
    delete process.env.EVKLID_PILOT_VSI;
  }
}

const quizRow = (db, sid, phase) => db.prepare("SELECT * FROM pilot_quiz WHERE student_id = ? AND phase = ?").get(sid, phase);
const topic = (slot) => QUIZ.slots[slot].topic;

// Učenec s prvim preizkusom, končanim pred 20 dnevi (drugi je odprt).
async function withPre(call, db, name) {
  const sid = (await call("/api/students", { name, settings: { curriculum_level: "4. letnik" } })).body.id;
  db.prepare(
    "INSERT INTO pilot_quiz (student_id, phase, topic_id, items, answers, score, created_at, finished_at, form, help, aided) VALUES (?, 'pre', ?, '[]', ?, 0, datetime('now', '-20 days'), datetime('now', '-20 days'), 'A', 'no', 0)",
  ).run(sid, QUIZ.version, JSON.stringify(Array(QUIZ.slots.length).fill(0)));
  return sid;
}
const open = (call, sid) => call(`/api/students/${sid}/pilot/quiz`, { phase: "post" });
async function finish(call, db, sid) {
  const form = quizRow(db, sid, "post").form;
  for (let i = 0; i < QUIZ.slots.length; i++) {
    const r = await call(`/api/students/${sid}/pilot/quiz/answer`, { phase: "post", index: i, answer: rightInput(QUIZ.forms[form][i]) });
    assert.equal(r.status, 200, JSON.stringify(r.body));
  }
  assert.equal((await call(`/api/students/${sid}/pilot/quiz/help`, { phase: "post", help: "no" })).status, 200);
  return JSON.parse(quizRow(db, sid, "post").practiced);
}
const practice = (db, sid, slot) => recordSkill(db, sid, { source: "kviz", topicId: topic(slot) });
const backdate = (db, sid, slot, mod) => db.prepare("UPDATE skill_results SET last_at = datetime('now', ?) WHERE student_id = ? AND topic_id = ?").run(mod, sid, topic(slot));

test("AUDIT-203: vaja pred odprtjem drugega preizkusa (9:55), ponovljena po odprtju (10:45), ostane »vadil«", async () => {
  await withServer(async ({ call, db }) => {
    const sid = await withPre(call, db, "Ana");
    practice(db, sid, 0);
    backdate(db, sid, 0, "-5 minutes"); // 9:55, odprtje ob »zdaj« (10:00)
    assert.equal((await open(call, sid)).status, 200);
    assert.deepEqual(JSON.parse(quizRow(db, sid, "post").practiced), [0], "zapisano že ob odprtju");
    practice(db, sid, 0); // 10:45: ista vrstica (dan, vir, tema), last_at čez odprtje
    assert.ok(db.prepare("SELECT last_at FROM skill_results WHERE student_id = ?").get(sid).last_at >= quizRow(db, sid, "post").created_at);
    assert.deepEqual(await finish(call, db, sid), [0]);
  });
});

test("AUDIT-203: vaja samo po odprtju (10:05 in 10:45) ne šteje; vaja prejšnji dan šteje", async () => {
  await withServer(async ({ call, db }) => {
    const after = await withPre(call, db, "Bor");
    await open(call, after);
    practice(db, after, 0);
    practice(db, after, 0);
    assert.deepEqual(await finish(call, db, after), []);

    const prev = await withPre(call, db, "Cene");
    db.prepare("INSERT INTO skill_results (student_id, day, source, key, topic_id, n, last_at) VALUES (?, date('now', '-1 day'), 'kviz', ?, ?, 1, datetime('now', '-1 day'))").run(prev, topic(1), topic(1));
    await open(call, prev);
    practice(db, prev, 1); // danes po odprtju: nova vrstica (drug dan), prejšnja ostane
    assert.deepEqual(await finish(call, db, prev), [1]);
  });
});

test("AUDIT-203: nadaljevanje drugega preizkusa in konec ne računata znova; pozno vstavljen zapis ne šteje", async () => {
  await withServer(async ({ call, db }) => {
    const sid = await withPre(call, db, "Dan");
    practice(db, sid, 0);
    backdate(db, sid, 0, "-1 hour");
    await open(call, sid);
    assert.equal(quizRow(db, sid, "post").practiced, "[0]");
    // Zapis s časom pred odprtjem, ki pride v bazo šele po odprtju (viri sami tega ne naredijo: čas je čas zapisa).
    db.prepare("INSERT INTO tasks (student_id, topic_id, mode, level, payload, answered_at) VALUES (?, ?, 'practice', 1, '{}', datetime('now', '-2 hours'))").run(sid, topic(2));
    const again = await open(call, sid); // nadaljevanje
    assert.equal(again.status, 200);
    assert.equal(again.body.run.started, true);
    assert.equal(quizRow(db, sid, "post").practiced, "[0]", "nadaljevanje ne računa znova");
    assert.deepEqual(await finish(call, db, sid), [0], "konec ne prepiše zapisa ob odprtju");
  });
});

test("AUDIT-203: drugi preizkus, odprt pred popravkom (practiced NULL), dobi vadena mesta ob koncu kot prej; prvi jih nima", async () => {
  await withServer(async ({ call, db }) => {
    const sid = await withPre(call, db, "Eva");
    db.prepare("INSERT INTO tasks (student_id, topic_id, mode, level, payload, answered_at) VALUES (?, ?, 'practice', 1, '{}', datetime('now', '-3 days'))").run(sid, topic(3));
    db.prepare("INSERT INTO pilot_quiz (student_id, phase, topic_id, items, answers, created_at, form) VALUES (?, 'post', ?, ?, ?, datetime('now', '-1 day'), 'B')").run(
      sid,
      QUIZ.version,
      JSON.stringify(QUIZ.slots.map((_, i) => i)),
      JSON.stringify(Array(QUIZ.slots.length).fill(1)),
    );
    assert.equal(quizRow(db, sid, "post").practiced, null);
    assert.equal((await open(call, sid)).status, 200, "nadaljevanje stare vrstice");
    assert.equal(quizRow(db, sid, "post").practiced, null, "nadaljevanje stare vrstice ne zapiše ničesar");
    assert.equal((await call(`/api/students/${sid}/pilot/quiz/help`, { phase: "post", help: "no" })).status, 200);
    assert.deepEqual(JSON.parse(quizRow(db, sid, "post").practiced), [3]);
    assert.equal(quizRow(db, sid, "pre").practiced, null);
  });
});

// Meja iste sekunde s fiksno uro (AUDIT-203, ponovni pregled #1519): sprožilec postavi čas odprtja drugega preizkusa na
// OPEN, prvi preizkus je končan 31 dni prej. Po en zapis vsakega vira (vadnica, inštruktor, vaja drugje).
const PRE_END = "2026-01-01 10:00:00";
const OPEN = "2026-02-01 10:00:00";
const fixClock = (db) =>
  db.exec(`CREATE TEMP TRIGGER IF NOT EXISTS ura_odprtja AFTER INSERT ON main.pilot_quiz WHEN NEW.phase = 'post'
    BEGIN UPDATE pilot_quiz SET created_at = '${OPEN}' WHERE rowid = NEW.rowid; END`);
async function withFixedPre(call, db, name) {
  const sid = (await call("/api/students", { name, settings: { curriculum_level: "4. letnik" } })).body.id;
  db.prepare("INSERT INTO pilot_quiz (student_id, phase, topic_id, items, answers, score, created_at, finished_at, form, help, aided) VALUES (?, 'pre', ?, '[]', ?, 0, ?, ?, 'A', 'no', 0)").run(
    sid,
    QUIZ.version,
    JSON.stringify(Array(QUIZ.slots.length).fill(0)),
    PRE_END,
    PRE_END,
  );
  return sid;
}
const SOURCES = {
  tasks: (db, sid, slot, at) => db.prepare("INSERT INTO tasks (student_id, topic_id, mode, level, payload, answered_at) VALUES (?, ?, 'practice', 1, '{}', ?)").run(sid, topic(slot), at),
  events: (db, sid, slot, at) => db.prepare("INSERT INTO events (student_id, topic_id, created_at) VALUES (?, ?, ?)").run(sid, topic(slot), at),
  skill_results: (db, sid, slot, at) =>
    db.prepare("INSERT INTO skill_results (student_id, day, source, key, topic_id, n, last_at) VALUES (?, substr(?, 1, 10), 'kviz', ?, ?, 1, ?)").run(sid, at, `k${slot}`, topic(slot), at),
};

test("AUDIT-203: zapis iz iste sekunde kot odprtje, ki je že v bazi, šteje (vsi trije viri); po odprtju dodan ne", async () => {
  await withServer(async ({ call, db }) => {
    fixClock(db);
    for (const [name, add] of Object.entries(SOURCES)) {
      const sid = await withFixedPre(call, db, `Fiks ${name}`);
      add(db, sid, 0, OPEN); // že v bazi, ista sekunda kot odprtje
      assert.equal((await open(call, sid)).status, 200);
      assert.equal(quizRow(db, sid, "post").created_at, OPEN);
      add(db, sid, 1, OPEN); // dodan po odprtju v isti sekundi
      await open(call, sid); // nadaljevanje
      assert.deepEqual(JSON.parse(quizRow(db, sid, "post").practiced), [0], `${name}: ob odprtju`);
      assert.deepEqual(await finish(call, db, sid), [0], `${name}: ob koncu`);
    }
  });
});

test("AUDIT-203: stara vrstica (practiced NULL) ob koncu ostane stroga: zapis iz sekunde odprtja ne šteje, sekundo prej šteje", async () => {
  await withServer(async ({ call, db }) => {
    for (const [name, add] of Object.entries(SOURCES)) {
      const sid = await withFixedPre(call, db, `Stara ${name}`);
      db.prepare("INSERT INTO pilot_quiz (student_id, phase, topic_id, items, answers, created_at, form) VALUES (?, 'post', ?, ?, ?, ?, 'B')").run(
        sid,
        QUIZ.version,
        JSON.stringify(QUIZ.slots.map((_, i) => i)),
        JSON.stringify(Array(QUIZ.slots.length).fill(1)),
        OPEN,
      );
      add(db, sid, 0, OPEN);
      add(db, sid, 1, "2026-02-01 09:59:59");
      assert.equal((await call(`/api/students/${sid}/pilot/quiz/help`, { phase: "post", help: "no" })).status, 200);
      assert.deepEqual(JSON.parse(quizRow(db, sid, "post").practiced), [1], name);
    }
  });
});
