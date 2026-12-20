// AUDIT-246: poročilo o poteku preizkusa znanja (server/pilot/pilot-ucinek.js impactReport) ne sme šteti kot »odpadel«
// člana, ki zaradi konca pilota (EVKLID_PILOT_DO, server/accounts/pilot-meja.js pilotEndMs) ni imel celega okna za
// drugi preizkus (odprtje + ODPAD_DAYS). Takšen je do konca pilota »še lahko konča«, po koncu »okno skrajšano ali zaprto
// zaradi konca članstva« (cutByEnd). Učenec šole s pilotno licenco ima dostop do konca licence, ne do konca pilota
// (server/pilot/pilot-naloge.js pilotMember → schoolAccess): meja okna je konec licence. Vse tri skupine so v korakih
// po minGroup; če je katera pod pragom, sta skriti tudi drugi (»≥ prag«).
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import * as U from "../../server/pilot/pilot-ucinek.js";
import { PRAG } from "../../server/pilot/pilot-meritve.js";
import { pilotEndMs } from "../../server/accounts/pilot-meja.js";
import { migrateAccounts } from "../../server/accounts/schema.js";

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
    assert.deepEqual(flow(db, new Date("2027-01-25T12:00:00Z")), { dropped: 0, waiting: "4+", cutByEnd: 0, nPaired: "1+" });
    // Ob koncu pilota: ničelno in skrajšano okno → cutByEnd; celo okno se je izteklo → odpadel; šola še čaka.
    assert.deepEqual(flow(db, END), { dropped: "1+", waiting: "1+", cutByEnd: "2+", nPaired: "1+" });
    assert.deepEqual(flow(db, new Date(END.getTime() - 1000)), { dropped: 0, waiting: "4+", cutByEnd: 0, nPaired: "1+" }, "sekundo pred koncem");
    // Po izteku šolskega okna (7. 2. ob 23.00 UTC) je šolski učenec odpadel po starem pravilu.
    assert.deepEqual(flow(db, new Date("2027-02-07T23:00:00Z")), { dropped: "2+", waiting: 0, cutByEnd: "2+", nPaired: "1+" });
    assert.deepEqual(flow(db, new Date("2027-02-07T22:59:59Z")), { dropped: "1+", waiting: "1+", cutByEnd: "2+", nPaired: "1+" });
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
    assert.deepEqual([q.started, q.dropped, q.waiting, q.cutByEnd], ["10+", "5+", 0, "5+"]);
    // Pred koncem pilota so ti še v »še lahko končajo«.
    q = impactReport(db, PRAG, { now: new Date("2027-01-25T12:00:00Z") }).quiz;
    assert.deepEqual([q.dropped, q.waiting, q.cutByEnd], ["5+", "5+", 0]);
    // Še 3 z zaprtim oknom (skupaj 10): korak se spremeni le s celim paketom.
    for (let i = 0; i < 3; i++) row(student(), "pre", `2027-01-21 10:00:0${i}`);
    q = impactReport(db, PRAG, { now: later }).quiz;
    assert.deepEqual([q.dropped, q.waiting, q.cutByEnd], ["5+", 0, "10+"]);
    // En sam, ki še čaka (šolska licenca, pod pragom): skrita je tudi velikost drugih dveh.
    row(schoolPupil(), "pre", "2027-02-05 10:00:00");
    q = impactReport(db, PRAG, { now: later }).quiz;
    assert.deepEqual([q.dropped, q.waiting, q.cutByEnd], ["≥ 5", "< 5", "≥ 5"]);
  });
});

test("AUDIT-246: iz začetih in dveh prikazanih skupin se tretja ne da izračunati", () => {
  // Vse kombinacije do 14 začetih (u začeli in niso končali prvega, p parov, d odpadli, w čakajo, c zaprto okno; prag 5).
  // Vsaka od d, w, c sama doseže 14, zato meje zanke ne zožijo možnosti; u in p sta omejena (strožji preizkus).
  // Vsota d + w + c je »končali prvega« − »končali oba«: ta pot je v test/pilot/pilot-prikrivanje-poteka.test.js (AUDIT-247).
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
  // AUDIT-247: ob skupini pod pragom je tudi prazna »< prag« (število neničelnih bi sicer dalo spodnjo mejo vsote).
  assert.deepEqual(U.flowShown?.({ dropped: 7, waiting: 3, cutByEnd: 0 }, PRAG), { dropped: "≥ 5", waiting: "< 5", cutByEnd: "< 5" });
  assert.deepEqual(U.flowShown?.({ dropped: 12, waiting: 5, cutByEnd: 0 }, PRAG), { dropped: "10+", waiting: "5+", cutByEnd: 0 });
});

// AUDIT-246, dopolnitev ChatGPT na #1564: član samo prek šole, ki mu šolska licenca poteče pred ali med oknom drugega
// preizkusa, ni odpadel. Prvi preizkus 5. 1. ob 09.00 UTC → odprtje 19. 1. ob 09.00, polno okno do 26. 1. ob 09.00.
test("AUDIT-246: iztek šolske licence pred ali med oknom ni osip; licenca do zaprtja in član prek računa po starem", () => {
  withDb(({ db, student, row }) => {
    const pupil = (validUntil, code) => {
      const sch = Number(db.prepare("INSERT INTO schools (name, invite_code) VALUES (?, ?)").run(`Šola ${code}`, code).lastInsertRowid);
      db.prepare("INSERT INTO school_licences (school_id, plan, seats, valid_from, valid_until) VALUES (?, 'pilot', 30, '2026-01-01', ?)").run(sch, validUntil);
      const cls = Number(db.prepare("INSERT INTO classes (code, name, kind, school_id) VALUES (?, '4.a', 'class', ?)").run(`K${code}`, sch).lastInsertRowid);
      const id = student();
      db.prepare("INSERT INTO class_members (class_id, student_id) VALUES (?, ?)").run(cls, id);
      row(id, "pre", "2027-01-05 09:00:00");
      return { id, cls };
    };
    const one = (now) => {
      const q = impactReport(db, 1, { now }).quiz;
      return [q.dropped, q.waiting, q.cutByEnd];
    };
    const at = (s) => new Date(s);

    // Licenca do vključno 17. 1.: nič ur okna. Do 18. 1. 00.00 UTC čaka, potem okno zaprto (ne odpadel).
    pupil("2027-01-17", "L17");
    assert.deepEqual(one(at("2027-01-17T23:59:59Z")), [0, "1+", 0]);
    assert.deepEqual(one(at("2027-01-18T00:00:00Z")), [0, 0, "1+"]);
    assert.deepEqual(one(at("2027-01-26T09:00:00Z")), [0, 0, "1+"], "ob nominalnem zaprtju okna ni odpadel");

    // Licenca do vključno 20. 1.: 39 ur okna → skrajšano okno, ne odpad.
    pupil("2027-01-20", "L20");
    assert.deepEqual(one(at("2027-01-20T23:59:59Z")), [0, "1+", "1+"]);
    assert.deepEqual(one(at("2027-01-26T09:00:00Z")), [0, 0, "2+"]);

    // Kontrola: licenca do vključno 26. 1. pokrije celo okno → po zaprtju okna odpadel (staro pravilo).
    pupil("2027-01-26", "L26");
    assert.deepEqual(one(at("2027-01-26T08:59:59Z")), [0, "1+", "2+"]);
    assert.deepEqual(one(at("2027-01-26T09:00:00Z")), ["1+", 0, "2+"]);

    // Kontrola: član tudi prek računa (skrbnik ga je dodal, pilot_at) → konec pilota (31. 1.), ne konec licence: odpadel 26. 1.
    const both = pupil("2027-01-17", "L17B");
    migrateAccounts(db);
    const par = Number(
      db.prepare("INSERT INTO parents (email, password_hash, privacy_version, unsubscribe_token, referral_code, pilot_at) VALUES ('clan@x.si', 'x', '1', 'u', 'r', '2026-12-01 00:00:00')").run().lastInsertRowid,
    );
    db.prepare("UPDATE students SET parent_id = ? WHERE id = ?").run(par, both.id);
    assert.deepEqual(one(at("2027-01-26T09:00:00Z")), ["2+", 0, "2+"]);
  });
});

// Pregled dopolnitve: licenca, ki se izteče točno ob zaprtju okna, je celo okno (odpadel); šolska pot nima konca pilota;
// neznan izstop (pilotna licenca velja, članstva ob zaprtju ni) do zaprtja čaka, potem ni osip.
test("AUDIT-246: meja licence točno ob zaprtju, licenca po koncu pilota, neznan izstop", () => {
  withDb(({ db, student, row }) => {
    const school = (code, validUntil, seats = 30) => {
      const sch = Number(db.prepare("INSERT INTO schools (name, invite_code) VALUES (?, ?)").run(`Šola ${code}`, code).lastInsertRowid);
      db.prepare("INSERT INTO school_licences (school_id, plan, seats, valid_from, valid_until) VALUES (?, 'pilot', ?, '2026-01-01', ?)").run(sch, seats, validUntil);
      return { sch, cls: Number(db.prepare("INSERT INTO classes (code, name, kind, school_id) VALUES (?, '4.a', 'class', ?)").run(`K${code}`, sch).lastInsertRowid) };
    };
    const join = (cls, id) => db.prepare("INSERT INTO class_members (class_id, student_id) VALUES (?, ?)").run(cls, id);
    const one = (now) => {
      const q = impactReport(db, 1, { now: new Date(now) }).quiz;
      return [q.dropped, q.waiting, q.cutByEnd];
    };
    // Prvi 5. 1. ob 00.00 UTC → zaprtje 26. 1. ob 00.00; licenca do vključno 25. 1. pokrije celo okno.
    const a = school("T25", "2027-01-25");
    const s1 = student();
    join(a.cls, s1);
    row(s1, "pre", "2027-01-05 00:00:00");
    assert.deepEqual(one("2027-01-25T12:00:00Z"), [0, "1+", 0], "med oknom čaka");
    assert.deepEqual(one("2027-01-26T00:00:00Z"), ["1+", 0, 0], "po celem oknu odpadel");
    db.prepare("DELETE FROM pilot_quiz WHERE student_id = ?").run(s1);
    // Šolska licenca do vključno 5. 2., prvi 20. 1. → okno do 10. 2.: meja 6. 2. ob 00.00 UTC, ne konec pilota (1. 2.).
    const b = school("T05", "2027-02-05");
    const s2 = student();
    join(b.cls, s2);
    row(s2, "pre", "2027-01-20 09:00:00");
    assert.deepEqual(one("2027-02-05T23:59:59Z"), [0, "1+", 0]);
    assert.deepEqual(one("2027-02-06T00:00:00Z"), [0, 0, "1+"]);
    db.prepare("DELETE FROM pilot_quiz WHERE student_id = ?").run(s2);
    // Neznan izstop: pilotna licenca velja do 2028, od 20. 1. pa šola dobi navadno licenco z daljšim rokom (activeLicence
    // izbere njo) → ob zaprtju ni več pilotni član, licenca pilota pa bi še veljala. Izbris iz razreda ali izguba mesta
    // se v bazi ne hranita (ob koncu prvega ga ni več v šoli → konec pilota): omejitev, zapisana pri accessEndMs.
    const c = school("TSE", "2028-12-31");
    db.prepare("INSERT INTO school_licences (school_id, plan, seats, valid_from, valid_until) VALUES (?, 'school', 30, '2027-01-20', '2029-12-31')").run(c.sch);
    const s3 = student();
    join(c.cls, s3);
    row(s3, "pre", "2027-01-05 09:00:00");
    assert.deepEqual(one("2027-01-10T00:00:00Z"), [0, "1+", 0], "pred zaprtjem čaka, ne cutByEnd");
    assert.deepEqual(one("2027-01-26T09:00:00Z"), [0, 0, "1+"], "po zaprtju ni osip");
  });
});
