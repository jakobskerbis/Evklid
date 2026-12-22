import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { Progress } from "../../server/napredek/progress.js";
import { recordSkill } from "../../server/napredek/weaknesses.js";
import { znanjeTeme } from "../../server/napredek/znanje.js";

const A = "MAT-OS-8/pitagorov-izrek";
const B = "MAT-OS-8/linearne-enacbe";

function setup() {
  const store = openDb(":memory:");
  const p = new Progress(store);
  const s = store.createStudent("Ana");
  return { store, p, s };
}

test("fasada združi napredek, odgovore iz vseh virov, kartice in pretekle napake po temi; samo branje", () => {
  const { store, p, s } = setup();
  const st = p.state(s.id, A);
  Object.assign(st, { status: "mastered", review_stage: 1, review_due: "2000-01-01 00:00:00", mastered_at: "2026-11-01 10:00:00" });
  p.saveState(st);
  recordSkill(store.db, s.id, { source: "game", topicId: B, n: 4, wrong: 3 });
  recordSkill(store.db, s.id, { source: "chat", topic: "nekaj prostega", n: 3, wrong: 3 }); // brez teme načrta: ne pride v fasado
  store.cards.add(s.id, [{ front: "Kaj pravi Pitagorov izrek?", back: "a² + b² = c²" }], { topicId: A, subject: "MAT", source: "own" });
  store.cards.add(s.id, [{ front: "Kartica brez teme", back: "x" }], { subject: "MAT", source: "own" });
  store.cards.add(s.id, [{ front: "Nepreverjena kartica", back: "y" }], { topicId: A, subject: "MAT", source: "own", verified: false });
  store.db
    .prepare("INSERT INTO tasks (student_id, topic_id, mode, level, payload, attempts, first_try_correct, last_answer, created_at) VALUES (?,?,?,?,?,1,0,'7',datetime('now','-3 days'))")
    .run(s.id, B, "practice", 2, JSON.stringify({ text: "x + 2 = 7", answer: { type: "number", value: 5 } }));
  const pred = store.db.prepare("SELECT COUNT(*) AS n FROM topic_state").get().n;

  const z = znanjeTeme(store, p, s);
  assert.deepEqual(z.teme.map((t) => t.topicId).sort(), [A, B].sort());
  const a = z.teme.find((t) => t.topicId === A);
  assert.equal(a.pot.status, "mastered");
  assert.equal(a.pot.naVrsti, true);
  assert.equal(a.pot.ocena, 0.8);
  assert.equal(a.pot.rocno, false);
  assert.deepEqual(a.kartice, { skupaj: 1, naVrsti: 1 });
  const b = z.teme.find((t) => t.topicId === B);
  assert.equal(b.pot, null);
  assert.equal(b.vaja.odgovori, 4);
  assert.equal(b.vaja.sibka, true, "3 od 4 napačnih v enem dnevu: šibka tema");
  assert.equal(b.napake.odprte, 1);
  assert.equal(b.napake.naVrsti, true);
  assert.ok(b.napake.zadnja);
  assert.deepEqual(z.povzetek, { tem: 2, osvojenih: 1, sibkih: 1, ponavljanjeNaVrsti: 1, karticSTemoNaVrsti: 1, napakNaVrsti: 1 });
  assert.equal(store.db.prepare("SELECT COUNT(*) AS n FROM topic_state").get().n, pred, "fasada nič ne zapiše");
  assert.equal(znanjeTeme(store, p, s, { subject: "FIZ" }).teme.length, 0);
});

test("pot /znanje: brez stikala 404, s stikalom 200", async () => {
  const store = openDb(":memory:");
  const app = createApp(store, { streamFn: async () => ({ content: [], text: "", stopReason: "end_turn" }) });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const call = async (path, opts = {}) => {
    const res = await fetch(base + path, { method: opts.method || "GET", headers: { "Content-Type": "application/json" }, body: opts.body ? JSON.stringify(opts.body) : undefined });
    return { status: res.status, body: await res.json() };
  };
  const prej = process.env.EVKLID_ZNANJE;
  try {
    delete process.env.EVKLID_ZNANJE;
    const s = (await call("/api/students", { method: "POST", body: { name: "Miha" } })).body;
    assert.equal((await call(`/api/students/${s.id}/znanje`)).status, 404);
    process.env.EVKLID_ZNANJE = "1";
    const r = await call(`/api/students/${s.id}/znanje?subject=MAT`);
    assert.equal(r.status, 200);
    assert.deepEqual(r.body.teme, []);
    assert.equal(r.body.povzetek.tem, 0);
  } finally {
    if (prej === undefined) delete process.env.EVKLID_ZNANJE;
    else process.env.EVKLID_ZNANJE = prej;
    server.close();
  }
});
