// Pot maturanta (j, 20. 11. 2026): 4. letnik SŠ (matematika) dobi cilj matura z datumom roka, Učna pot kartico »Danes«
// (ista tema kot »Najprej vadi« na strani NPZ in matura), star profil ponudbo, SŠ/faks/15+ pa ne dobi uvoda za otroke.
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { Progress } from "../../server/napredek/progress.js";
import { privzetiCilj, maturaDatum, ponudiMaturo, ciljObrazca, MATURA_ROKI } from "../../public/goal-data.js";
import { brezUvoda } from "../../public/stopnja.js";

const SS4 = (raven = " OR") => ({ educational_track: "SREDNJA_SOLA", curriculum_level: `4. letnik${raven}`, subject: "MAT" });

// AUDIT-194: prej začetek spomladanskega roka (29. 5. 2027, to je angleščina), zato je bil 30. 5. datum že »mimo«
// in rezervni datum prazen; zdaj dan pisne matematike po koledarju RIC (5. 6. 2027).
test("matura date: written maths exam from today on (RIC), empty when the year has no date yet", () => {
  assert.equal(MATURA_ROKI[0].MATURA.MAT, "2027-06-05");
  assert.equal(maturaDatum("2026-11-20"), "2027-06-05");
  assert.equal(maturaDatum("2027-05-30"), "2027-06-05");
  assert.equal(maturaDatum("2027-06-05"), "2027-06-05");
  assert.equal(maturaDatum("2027-06-06"), "");
});

test("default goal: 4. letnik SŠ maths with OR, VR or »še ne vem« gets matura, others nothing", () => {
  for (const r of [" OR", " VR", ""]) assert.deepEqual(privzetiCilj(SS4(r), "2026-11-20"), { goal: "matura", goal_date: "2027-06-05", goal_reminder: false }, r);
  assert.deepEqual(privzetiCilj({ ...SS4(), curriculum_level: "3. letnik VR" }), {});
  assert.deepEqual(privzetiCilj({ ...SS4(), subject: "FIZ" }), {});
  assert.deepEqual(privzetiCilj({ educational_track: "OSNOVNA_SOLA", curriculum_level: "9. razred" }), {});
  assert.deepEqual(privzetiCilj({ educational_track: "UNIVERZA", curriculum_level: "4. letnik" }), {});
  assert.deepEqual(privzetiCilj({ ...SS4(), school_system: "HR" }), {});
});

test("new profile: no goal chosen → matura with date and raven, reminder off; chosen goal stays and hides the offer", () => {
  const store = openDb(":memory:");
  for (const r of [" OR", " VR", ""]) {
    const s = store.createStudent("Ana", SS4(r)).settings;
    assert.equal(s.goal, "matura", r);
    assert.equal(s.goal_date, maturaDatum());
    assert.equal(s.goal_reminder, false, "brez samodejnega opomnika in e-pošte");
    assert.equal(s.curriculum_level, `4. letnik${r}`, "raven ostane");
    assert.ok(!ponudiMaturo(s));
  }
  const own = store.createStudent("Bor", { ...SS4(), goal: "sprotno" }).settings;
  assert.equal(own.goal, "sprotno");
  assert.equal(own.matura_offer, 1, "izbral sam: brez ponudbe");
  assert.ok(!ponudiMaturo(own));
  assert.equal(store.createStudent("Cene", { ...SS4(), curriculum_level: "3. letnik OR" }).settings.goal, "sprotno");
});

test("onboarding form touched: the prefilled matura date still leaves the reminder off, a chosen date or goal does not", () => {
  const today = "2026-11-20";
  assert.deepEqual(ciljObrazca({ goal: "matura", goal_date: "2027-06-05" }, SS4(), today), { goal: "matura", goal_date: "2027-06-05", goal_reminder: false });
  assert.deepEqual(ciljObrazca({ goal: "matura", goal_date: "2027-05-20" }, SS4(), today), { goal: "matura", goal_date: "2027-05-20" });
  assert.deepEqual(ciljObrazca({ goal: "test", goal_date: "2027-05-29" }, SS4(), today), { goal: "test", goal_date: "2027-05-29" });
  assert.deepEqual(ciljObrazca({ goal: "npz", goal_date: "2027-05-05" }, { educational_track: "OSNOVNA_SOLA", curriculum_level: "9. razred" }, today), { goal: "npz", goal_date: "2027-05-05" });
  const store = openDb(":memory:");
  const s = store.createStudent("Ana", { ...SS4(), ...ciljObrazca({ goal: "matura", goal_date: maturaDatum() }, SS4()) }).settings;
  assert.deepEqual([s.goal, s.goal_reminder, s.matura_offer], ["matura", false, 1]);
});

test("old profile with the default goal gets the offer until accepted or declined", () => {
  const old = { ...SS4(), goal: "sprotno", goal_date: "", goal_reminder: true };
  assert.ok(ponudiMaturo(old));
  assert.ok(!ponudiMaturo({ ...old, goal_date: "2027-03-01" }), "datum je izbral sam");
  assert.ok(!ponudiMaturo({ ...old, goal: "test" }));
  assert.ok(!ponudiMaturo({ ...old, matura_offer: 1 }));
  const store = openDb(":memory:");
  const id = store.db.prepare("INSERT INTO students (name, settings) VALUES ('Old', ?)").run(JSON.stringify(old)).lastInsertRowid;
  // »Ne, hvala« shrani samo oznako; oznaka ostane ob drugih spremembah.
  let s = store.updateStudent(Number(id), { settings: { matura_offer: 1 } }).settings;
  assert.equal(s.goal, "sprotno");
  assert.equal(s.matura_offer, 1);
  s = store.updateStudent(Number(id), { settings: { solving_mode: "B" } }).settings;
  assert.equal(s.matura_offer, 1);
  assert.ok(!ponudiMaturo(s));
});

test("intro (interests questionnaire and tour) only for primary school under 15", () => {
  const os = (y) => ({ settings: { educational_track: "OSNOVNA_SOLA", curriculum_level: "8. razred" }, birth_year: y });
  assert.equal(brezUvoda(os(undefined), 2026), false);
  assert.equal(brezUvoda(os(2013), 2026), false);
  assert.equal(brezUvoda(os(2011), 2026), true, "15 let");
  assert.equal(brezUvoda({ settings: SS4() }, 2026), true);
  assert.equal(brezUvoda({ settings: { educational_track: "UNIVERZA", curriculum_level: "1. letnik" } }, 2026), true);
});

test("/path for goal matura: Danes data = due reviews, then the path's next topic until a matura topic has been practised, then the weakest practised one", async () => {
  const store = openDb(":memory:");
  const app = createApp(store, { scheduler: false, log: { error() {}, warn() {}, info() {} } });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const get = (p) => fetch(base + p).then((r) => r.json());
  try {
    const s = await fetch(base + "/api/students", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify({ name: "Eva", settings: SS4() }) }).then((r) => r.json());
    assert.equal(s.settings.goal, "matura");
    let p = await get(`/api/students/${s.id}/path`);
    const ex = await get(`/api/students/${s.id}/exams`);
    assert.ok(ex.readiness.weakest.length);
    // Nov maturant: nobena tema še ni vadena, zato tema Učne poti (kot Današnji trening in »Naslednja«), ne prva tema kataloga.
    assert.equal(ex.readiness.weakestTried, null);
    assert.ok(p.next && p.next.id !== "MAT-SS-1/osnove-logike", "pot je drugje kot prva tema kataloga");
    assert.deepEqual(p.danes.next, { id: p.next.id, name: p.next.name }, "ista tema kot Naslednja na Učni poti");
    // En vir priporočila (audit #8): »Najprej vadi« se začne z isto temo kot kartica Danes.
    assert.equal(ex.readiness.weakest[0].id, p.next.id.replace("MAT-SS-4/", "MAT-EX-MATURA/"), JSON.stringify(ex.readiness.weakest));
    assert.equal(ex.readiness.weakest[0].name, p.danes.next.name);
    assert.equal(p.danes.due, 0);
    assert.equal(p.danes.minutes, 15);
    assert.equal(p.danes.odsoten, 0, "brez nalog ni vrnitve");
    // Tema poti, ki je na vrsti za ponavljanje, in zadnja naloga pred 8 dnevi.
    const topic = p.units[0].topics.find((t) => t.practice).id;
    const progress = new Progress(store);
    progress.markMastered(s.id, topic, "manual");
    store.db.prepare("UPDATE topic_state SET review_due = datetime('now', '-1 day') WHERE student_id = ?").run(s.id);
    store.db.prepare("INSERT INTO tasks (student_id, topic_id, level, payload, created_at) VALUES (?, ?, 1, '{}', datetime('now', '-8 days'))").run(s.id, topic);
    p = await get(`/api/students/${s.id}/path`);
    assert.equal(p.danes.due, 1);
    assert.equal(p.danes.review, 2);
    assert.equal(p.danes.minutes, 5);
    assert.equal(p.danes.odsoten, 8);
    // Napačen prvi odgovor v temi mature (prek API kot v aplikaciji): ta tema je najšibkejša vadena, kartica Danes jo ponudi
    // in »Najprej vadi« jo pokaže prvo.
    const post = (u, body) => fetch(base + u, { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(body) }).then((r) => r.json());
    const sibka = ex.readiness.weakest[1].id;
    let task = null;
    for (let i = 0; i < 3 && !task?.id; i++) task = (await post(`/api/students/${s.id}/practice/next`, { topic_id: sibka })).task;
    assert.ok(task?.id, "naloga iz teme mature");
    await post(`/api/students/${s.id}/tasks/${task.id}/answer`, { answer: task.answerType === "choice" ? "Z" : "987654321" });
    p = await get(`/api/students/${s.id}/path`);
    const ex2 = await get(`/api/students/${s.id}/exams`);
    assert.equal(ex2.readiness.weakestTried?.id, sibka, JSON.stringify(ex2.readiness));
    assert.equal(ex2.readiness.weakest[0].id, sibka, "ista tema kot kartica Danes");
    assert.deepEqual(p.danes.next, { id: sibka, name: ex2.readiness.weakestTried.name });
    // Drug cilj ali druga pot: brez kartice.
    assert.equal((await get(`/api/students/${s.id}/path?key=MAT-SS-1`)).danes, undefined);
    await fetch(base + `/api/students/${s.id}`, { method: "PUT", headers: { "content-type": "application/json" }, body: JSON.stringify({ settings: { goal: "sprotno" } }) });
    assert.equal((await get(`/api/students/${s.id}/path`)).danes, undefined);
  } finally {
    server.close();
  }
});

// AUDIT-137 (1. 12. 2026): po eni rešeni nalogi je isti gumb »Vadi« na kartici Danes odprl drugo temo z istim imenom
// (MAT-SS-4/… → MAT-EX-MATURA/…) z novim testom predznanja. Kartica ostane na temi, ki jo je učenec začel.
test("/path for goal matura (AUDIT-137): after one task in the Danes topic the card stays on the same topic", async () => {
  const store = openDb(":memory:");
  const app = createApp(store, { scheduler: false, log: { error() {}, warn() {}, info() {} } });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const get = (p) => fetch(base + p).then((r) => r.json());
  const post = (u, body) => fetch(base + u, { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(body) }).then((r) => r.json());
  try {
    const s = await post("/api/students", { name: "Eva", settings: SS4() });
    let p = await get(`/api/students/${s.id}/path`);
    const tema = p.danes.next;
    assert.match(tema.id, /^MAT-SS-4\//, "tema Učne poti");
    let task = null;
    for (let i = 0; i < 3 && !task?.id; i++) task = (await post(`/api/students/${s.id}/practice/next`, { topic_id: tema.id })).task;
    assert.ok(task?.id, "naloga teme s kartice Danes");
    const odg = await post(`/api/students/${s.id}/tasks/${task.id}/answer`, { answer: task.answerType === "choice" ? "Z" : "987654321" });
    assert.equal(odg.correct, false, JSON.stringify(odg));
    p = await get(`/api/students/${s.id}/path`);
    assert.deepEqual(p.danes.next, tema, "ista tema, ne izpitna z istim imenom");
    // »Najprej vadi« na strani NPZ in matura odpre isto temo (en vir priporočila, audit #8).
    const ex = await get(`/api/students/${s.id}/exams`);
    assert.equal(ex.readiness.weakestTried?.id, tema.id, JSON.stringify(ex.readiness));
    assert.equal(ex.readiness.weakest[0].id, tema.id);
  } finally {
    server.close();
  }
});
