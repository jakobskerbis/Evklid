// AUDIT-246: poročilo o poteku preizkusa znanja (server/pilot/pilot-ucinek.js impactReport) ne sme šteti kot »odpadel«
// člana, ki zaradi konca pilota (EVKLID_PILOT_DO, server/accounts/pilot-meja.js pilotEndMs) ni imel celega okna za
// drugi preizkus (odprtje + ODPAD_DAYS). Takšen je do konca pilota »še lahko konča«, po koncu »okno skrajšano ali zaprto
// zaradi konca pilota« (cutByEnd). Učenec šole s pilotno licenco ima dostop do konca licence, ne do konca pilota
// (server/pilot/pilot-naloge.js pilotMember → schoolAccess), zato zanj velja staro pravilo. Vse tri skupine so v korakih
// po minGroup; če je katera pod pragom, sta skriti tudi drugi (»≥ prag«).
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import * as U from "../../server/pilot/pilot-ucinek.js";
import { PRAG } from "../../server/pilot/pilot-meritve.js";
import { pilotEndMs } from "../../server/accounts/pilot-meja.js";

const { QUIZ, impactReport } = U;
const quiet = { error() {}, warn() {}, info() {}, log() {} };

function withDb(fn) {
  const prev = process.env.EVKLID_PILOT_DO;
  process.env.EVKLID_PILOT_DO = "2027-01-31"; // zadnji dan pilota; konec 1. 2. 2027 ob 00.00 po slovenskem času
  const store = openDb(":memory:");
  createApp(store, { scheduler: false, log: quiet }); // tabele šol in razredov
  const db = store.db;
  impactReport(db, PRAG);
  const ans = JSON.stringify(Array.from({ length: 12 }, (_, i) => (i < 3 ? 1 : 0)));
  const student = () => Number(db.prepare("INSERT INTO students (name, settings) VALUES ('U', '{}')").run().lastInsertRowid);
  // finished: čas konca v UTC (kot datetime('now') v bazi).
  const row = (sid, phase, finished) =>
    db
      .prepare("INSERT INTO pilot_quiz (student_id, phase, topic_id, items, answers, score, created_at, finished_at, form, aided, help) VALUES (?, ?, ?, '[]', ?, 3, ?, ?, ?, 0, 'no')")
      .run(sid, phase, QUIZ.version, ans, finished, finished, phase === "pre" ? "A" : "B");
  let school = null;
  const schoolPupil = () => {
    if (!school) {
      const sch = Number(db.prepare("INSERT INTO schools (name, invite_code) VALUES ('Gimnazija', 'GIMOKN1')").run().lastInsertRowid);
      db.prepare("INSERT INTO school_licences (school_id, plan, seats, valid_from, valid_until) VALUES (?, 'pilot', 30, '2026-01-01', '2028-12-31')").run(sch);
      school = Number(db.prepare("INSERT INTO classes (code, name, kind, school_id) VALUES ('OKN4A', '4.a', 'class', ?)").run(sch).lastInsertRowid);
    }
    const id = student();
    db.prepare("INSERT INTO class_members (class_id, student_id) VALUES (?, ?)").run(school, id);
    return id;
  };
  try {
    fn({ db, student, row, schoolPupil });
  } finally {
    if (prev === undefined) delete process.env.EVKLID_PILOT_DO;
    else process.env.EVKLID_PILOT_DO = prev;
  }
}

const END = new Date("2027-01-31T23:00:00Z"); // 1. 2. 2027 ob 00.00 v Ljubljani
const flow = (db, now, min = 1) => {
  const q = impactReport(db, min, { now }).quiz;
  return { dropped: q.dropped, waiting: q.waiting, cutByEnd: q.cutByEnd, nPaired: q.nPaired };
};

test("AUDIT-246: konec pilota je 1. 2. 2027 ob 00.00 po slovenskem času", () => {
  withDb(() => assert.equal(pilotEndMs(), END.getTime()));
});

test("AUDIT-246: ničelno in skrajšano okno nista odpad; celo okno in šolska licenca po starem; končan par nespremenjen", () => {
  withDb(({ db, student, row, schoolPupil }) => {
    row(student(), "pre", "2027-01-17 23:00:00"); // ničelno okno: konec 18. 1. ob 00.00 → odprtje točno ob koncu pilota
    row(student(), "pre", "2027-01-17 10:00:00"); // skrajšano okno: konec 17. 1. ob 11.00 → odprtje 31. 1. ob 11.00
    row(student(), "pre", "2027-01-10 23:00:00"); // celo okno: konec 11. 1. ob 00.00 → okno se izteče točno ob koncu
    const pair = student(); // končan par (drugi preizkus končan pred koncem pilota)
    row(pair, "pre", "2027-01-17 10:00:00");
    row(pair, "post", "2027-01-31 12:00:00");
    row(schoolPupil(), "pre", "2027-01-17 23:00:00"); // šolska licenca do 2028: okno do 7. 2. 23.00 UTC ostane

    // Pred koncem pilota: vsi brez drugega preizkusa še lahko končajo (kot prej).
    assert.deepEqual(flow(db, new Date("2027-01-25T12:00:00Z")), { dropped: 0, waiting: "4+", cutByEnd: 0, nPaired: 1 });
    // Ob koncu pilota: ničelno in skrajšano okno → cutByEnd; celo okno se je izteklo → odpadel; šola še čaka.
    assert.deepEqual(flow(db, END), { dropped: "1+", waiting: "1+", cutByEnd: "2+", nPaired: 1 });
    assert.deepEqual(flow(db, new Date(END.getTime() - 1000)), { dropped: 0, waiting: "4+", cutByEnd: 0, nPaired: 1 }, "sekundo pred koncem");
    // Po izteku šolskega okna (7. 2. ob 23.00 UTC) je šolski učenec odpadel po starem pravilu.
    assert.deepEqual(flow(db, new Date("2027-02-07T23:00:00Z")), { dropped: "2+", waiting: 0, cutByEnd: "2+", nPaired: 1 });
    assert.deepEqual(flow(db, new Date("2027-02-07T22:59:59Z")), { dropped: "1+", waiting: "1+", cutByEnd: "2+", nPaired: 1 });
  });
});

test("AUDIT-246: celo okno pred koncem pilota: odpadel kot prej (konec prvega ≤ 11. 1. ob 00.00)", () => {
  withDb(({ db, student, row }) => {
    row(student(), "pre", "2027-01-05 09:00:00");
    row(student(), "pre", "2027-01-10 23:00:00");
    assert.deepEqual(flow(db, new Date("2027-01-26T09:00:00Z")), { dropped: "1+", waiting: "1+", cutByEnd: 0, nPaired: 0 });
    assert.deepEqual(flow(db, END), { dropped: "2+", waiting: 0, cutByEnd: 0, nPaired: 0 });
  });
});

test("AUDIT-246: cutByEnd v korakih po pragu; skupina pod pragom skrije tudi drugi (»≥ prag«)", () => {
  withDb(({ db, student, row, schoolPupil }) => {
    const later = new Date("2027-02-10T12:00:00Z");
    for (let i = 0; i < 7; i++) row(student(), "pre", `2027-01-20 10:00:0${i}`); // okno zaprto s koncem pilota
    for (let i = 0; i < 5; i++) row(student(), "pre", `2026-12-01 10:00:0${i}`); // celo okno, odpadli
    let q = impactReport(db, PRAG, { now: later }).quiz;
    assert.deepEqual([q.started, q.dropped, q.waiting, q.cutByEnd], ["10+", "≥ 5", "< 5", "≥ 5"]);
    // Pred koncem pilota so ti še v »še lahko končajo«.
    q = impactReport(db, PRAG, { now: new Date("2027-01-25T12:00:00Z") }).quiz;
    assert.deepEqual([q.dropped, q.waiting, q.cutByEnd], ["≥ 5", "≥ 5", "< 5"]);
    // Še 3 z zaprtim oknom (skupaj 10): korak se spremeni le s celim paketom.
    for (let i = 0; i < 3; i++) row(student(), "pre", `2027-01-21 10:00:0${i}`);
    q = impactReport(db, PRAG, { now: later }).quiz;
    assert.deepEqual([q.dropped, q.waiting, q.cutByEnd], ["≥ 5", "< 5", "≥ 5"]);
    // En sam, ki še čaka (šolska licenca, pod pragom): skrita je tudi velikost drugih dveh.
    row(schoolPupil(), "pre", "2027-02-05 10:00:00");
    q = impactReport(db, PRAG, { now: later }).quiz;
    assert.deepEqual([q.dropped, q.waiting, q.cutByEnd], ["≥ 5", "< 5", "≥ 5"]);
  });
});

test("AUDIT-246: iz začetih in dveh prikazanih skupin se tretja ne da izračunati", () => {
  // Vse kombinacije do 14 začetih (u začeli in niso končali prvega, p parov, d odpadli, w čakajo, c zaprto okno; prag 5).
  // Vsaka od d, w, c sama doseže 14, zato meje zanke ne zožijo možnosti; u in p sta omejena (strožji preizkus).
  // Opomba: vsota d + w + c je enaka »končali prvega« − »končali oba« (nPre − nPaired), ki sta nad pragom natančni
  // (AUDIT-095); ta pot ni del tega preizkusa (enako je veljalo za odpadle in čakajoče že pred AUDIT-246).
  const R = 15;
  const seen = new Map();
  const stepN = (n) => (n === 0 ? 0 : n < PRAG ? `< ${PRAG}` : `${Math.floor(n / PRAG) * PRAG}+`);
  for (let u = 0; u < 3; u++)
    for (let p = 0; p < 3; p++)
      for (let d = 0; d < R; d++)
        for (let w = 0; w < R; w++)
          for (let c = 0; c < R; c++) {
            if (u + p + d + w + c >= R) continue;
            const s = U.flowShown?.({ dropped: d, waiting: w, cutByEnd: c }, PRAG) || {};
            const key = JSON.stringify([stepN(u + p + d + w + c), s.dropped, s.waiting, s.cutByEnd]);
            if (!seen.has(key)) seen.set(key, { dropped: new Set(), waiting: new Set(), cutByEnd: new Set() });
            const v = seen.get(key);
            v.dropped.add(d);
            v.waiting.add(w);
            v.cutByEnd.add(c);
          }
  for (const [key, v] of seen) {
    const shown = JSON.parse(key).slice(1);
    ["dropped", "waiting", "cutByEnd"].forEach((k, i) => {
      if (shown[i] !== 0) assert.ok(v[k].size >= 2, `${k} se da izračunati iz ${key}`);
    });
  }
  assert.deepEqual(U.flowShown?.({ dropped: 7, waiting: 3, cutByEnd: 0 }, PRAG), { dropped: "≥ 5", waiting: "< 5", cutByEnd: "< 5" });
  assert.deepEqual(U.flowShown?.({ dropped: 12, waiting: 5, cutByEnd: 0 }, PRAG), { dropped: "≥ 5", waiting: "≥ 5", cutByEnd: "< 5" });
  assert.deepEqual(U.flowShown?.({ dropped: 12, waiting: 5, cutByEnd: 10 }, PRAG), { dropped: "10+", waiting: "5+", cutByEnd: "10+" });
  assert.deepEqual(U.flowShown?.({ dropped: 0, waiting: 0, cutByEnd: 0 }, PRAG), { dropped: 0, waiting: 0, cutByEnd: 0 });
});

// AUDIT-246 (nit pilota): vsota odpadli + čakajo + cutByEnd = »končali prvega« − »končali oba« je natančna (AUDIT-095).
// Natančna 0 v eni ali dveh kategorijah bi izdala tretjo (npr. 0, 0, 2 → cutByEnd = 2). Z znano vsoto ne sme biti natančno
// določena nobena majhna skupina (1 do prag − 1 ljudi); skupina vsaj praga velikosti je lahko (kot pri drugih štetjih).
test("AUDIT-246: ob znani vsoti trojice nobena kategorija ni natančno izračunljiva", async () => {
  const U = await import("../../server/pilot/pilot-ucinek.js");
  assert.deepEqual(U.flowShown({ dropped: 0, waiting: 0, cutByEnd: 2 }, PRAG), { dropped: "< 5", waiting: "< 5", cutByEnd: "< 5" });
  const seen = new Map();
  for (let d = 0; d <= 14; d++)
    for (let w = 0; w <= 14; w++)
      for (let c = 0; c <= 14; c++) {
        const s = U.flowShown({ dropped: d, waiting: w, cutByEnd: c }, PRAG);
        const key = JSON.stringify([d + w + c, s.dropped, s.waiting, s.cutByEnd]);
        if (!seen.has(key)) seen.set(key, { dropped: new Set(), waiting: new Set(), cutByEnd: new Set() });
        const v = seen.get(key);
        v.dropped.add(d);
        v.waiting.add(w);
        v.cutByEnd.add(c);
      }
  for (const [key, v] of seen) {
    if (JSON.parse(key)[0] > 14) continue; // vse delitve vsote so naštete le do 14
    for (const k of ["dropped", "waiting", "cutByEnd"]) {
      const [only] = v[k];
      // Edina izjema: vse tri pod pragom in vsota 3·(prag − 1) (npr. 4, 4, 4) – vsaka iskrena oznaka »< prag« z natančno
      // vsoto da isto; zapre jo le korak pri »končali prvega«/»končali oba« (AUDIT-095), kar ostane natančno.
      if (key === JSON.stringify([3 * (PRAG - 1), `< ${PRAG}`, `< ${PRAG}`, `< ${PRAG}`])) continue;
      if (v[k].size === 1) assert.ok(only === 0 || only >= PRAG, `${k} = ${only} se da izračunati iz ${key}`);
    }
  }
});
