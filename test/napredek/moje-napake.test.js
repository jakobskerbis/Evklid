import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { Progress } from "../../server/napredek/progress.js";
import { mojeNapake, NAPAKE } from "../../server/napredek/moje-napake.js";

const A = "MAT-OS-8/pitagorov-izrek";
const B = "MAT-OS-8/linearne-enacbe";
const DAN = 86400000;
const NOW = Date.parse("2026-12-09T12:00:00Z");
const sql = (t) => new Date(t).toISOString().replace("T", " ").slice(0, 19);

function setup() {
  const store = openDb(":memory:");
  const p = new Progress(store);
  const s = store.createStudent("Ana");
  // last: zadnji odgovor (privzeto napačen 7 oz. pravilen 5); solved: naloga rešena; hint: namig ali pomoč
  const add = (topic, level, ok, daysAgo, { mode = "practice", hint = 0, solved = ok ? 1 : 0, last = ok ? "5" : "7" } = {}) =>
    store.db
      .prepare("INSERT INTO tasks (student_id, topic_id, mode, level, payload, attempts, hint_used, solved, first_try_correct, last_answer, created_at) VALUES (?,?,?,?,?,1,?,?,?,?,?)")
      .run(s.id, topic, mode, level, JSON.stringify({ text: `Naloga ${topic} ${level}`, answer: { type: "number", value: 5 }, solution: "SKRITO" }), hint, solved, ok ? 1 : 0, last, sql(NOW - daysAgo * DAN)).lastInsertRowid;
  return { store, p, s, add };
}

test("napaka čaka NA_VRSTI dni, nato je na vrsti; rešitve ne vrne", () => {
  const { p, s, add } = setup();
  add(A, 2, false, 1);
  let r = mojeNapake(p, s.id, { now: NOW });
  assert.equal(r.skupaj, 1);
  assert.equal(r.naVrsti, 0);
  assert.equal(r.napake[0].naloga.text, `Naloga ${A} 2`);
  assert.equal(r.napake[0].tvojOdgovor, "7");
  assert.ok(!JSON.stringify(r).includes("SKRITO"), "rešitev ne gre odjemalcu");
  r = mojeNapake(p, s.id, { now: NOW + NAPAKE.naVrstiDni * DAN });
  assert.equal(r.naVrsti, 1);
  assert.equal(r.napake[0].naVrsti, true);
});

test("odprava: pravilno na enaki ali višji ravni vsaj dan pozneje; takojšen popravek ne šteje", () => {
  const { p, s, add } = setup();
  add(A, 2, false, 5);
  add(A, 3, true, 5); // isti dan: ne šteje
  add(B, 2, false, 5);
  add(B, 1, true, 3); // nižja raven: ne šteje
  assert.deepEqual(mojeNapake(p, s.id, { now: NOW }).napake.map((x) => x.topicId).sort(), [A, B].sort());
  add(A, 2, true, 3);
  add(B, 2, true, 3);
  assert.equal(mojeNapake(p, s.id, { now: NOW }).skupaj, 0);
});

test("po temi: ena vrstica na temo z zadnjo odprto napako in številom napak; filter teme; okno 60 dni", () => {
  const { p, s, add } = setup();
  add(A, 1, false, 70); // zunaj okna
  add(A, 1, false, 6);
  const zadnja = add(A, 2, false, 4);
  add(B, 2, false, 3);
  const r = mojeNapake(p, s.id, { now: NOW });
  assert.equal(r.skupaj, 2);
  const a = r.napake.find((x) => x.topicId === A);
  assert.equal(a.taskId, Number(zadnja));
  assert.equal(a.napak, 2);
  assert.ok(a.topicName && a.topicName !== A);
  assert.deepEqual(mojeNapake(p, s.id, { now: NOW, topicId: B }).napake.map((x) => x.topicId), [B]);
});

test("test predznanja, uvrstitev in tekmovanje niso napake; neznana tema ne prikaže ničesar", () => {
  const { p, s, add, store } = setup();
  for (const mode of ["pretest", "placement", "contest", "test"]) add(A, 2, false, 4, { mode });
  assert.equal(mojeNapake(p, s.id, { now: NOW }).skupaj, 0);
  add("MAT-OS-8/ni-take-teme", 2, false, 4);
  assert.equal(mojeNapake(p, s.id, { now: NOW }).skupaj, 0);
  add(A, 2, false, 4, { mode: "list" });
  assert.equal(mojeNapake(p, s.id, { now: NOW }).skupaj, 1);
  assert.ok(store);
});

test("pravilen odgovor z namigom napake ne odpravi; rešena naloga ne pokaže pravilnega odgovora kot učenčevega", () => {
  const { p, s, add } = setup();
  add(A, 2, false, 5, { solved: 1, last: "5" }); // napačno v 1. poskusu, nato pravilno v 2.
  add(A, 2, true, 3, { hint: 1 });
  const r = mojeNapake(p, s.id, { now: NOW });
  assert.equal(r.skupaj, 1);
  assert.equal(r.napake[0].tvojOdgovor, null);
  add(A, 2, false, 6, { solved: 0, last: "8" });
  assert.equal(mojeNapake(p, s.id, { now: NOW }).napake[0].napak, 2);
});

test("AUDIT-304: nova napaka iste teme ne skrije starejše, ki je že na vrsti; prikaže se najnovejša naloga", () => {
  const { p, s, add } = setup();
  add(A, 2, false, 3);
  const nova = add(A, 1, false, 0);
  const r = mojeNapake(p, s.id, { now: NOW });
  assert.equal(r.naVrsti, 1);
  assert.deepEqual([r.napake[0].naVrsti, r.napake[0].napak, r.napake[0].taskId], [true, 2, nova]);
  // Starejša odpravljena: šteje spet le nova.
  add(A, 2, true, 1);
  assert.equal(mojeNapake(p, s.id, { now: NOW }).naVrsti, 0);
});

test("pot /moje-napake: brez stikala 404; s stikalom samo za svojega učenca", async () => {
  const store = openDb(":memory:");
  const app = createApp(store, { streamFn: async () => ({ content: [], text: "", stopReason: "end_turn" }) });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const call = async (path, opts = {}) => {
    const res = await fetch(base + path, { method: opts.method || "GET", headers: { "Content-Type": "application/json" }, body: opts.body ? JSON.stringify(opts.body) : undefined });
    return { status: res.status, body: await res.json() };
  };
  const prej = process.env.EVKLID_MOJE_NAPAKE;
  try {
    delete process.env.EVKLID_MOJE_NAPAKE;
    const s = (await call("/api/students", { method: "POST", body: { name: "Miha" } })).body;
    assert.equal((await call(`/api/students/${s.id}/moje-napake`)).status, 404);
    process.env.EVKLID_MOJE_NAPAKE = "1";
    const ok = await call(`/api/students/${s.id}/moje-napake?topic=${encodeURIComponent(A)}`);
    assert.equal(ok.status, 200);
    assert.deepEqual(ok.body, { napake: [], naVrsti: 0, skupaj: 0 });
    assert.deepEqual((await call(`/api/students/${s.id}/moje-napake?topic=ni-teme`)).body, { napake: [], naVrsti: 0, skupaj: 0 });
    assert.notEqual((await call(`/api/students/999999/moje-napake`)).status, 200);
  } finally {
    if (prej === undefined) delete process.env.EVKLID_MOJE_NAPAKE;
    else process.env.EVKLID_MOJE_NAPAKE = prej;
    server.close();
  }
});
