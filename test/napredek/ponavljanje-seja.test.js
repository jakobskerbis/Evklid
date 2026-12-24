// AUDIT-293: seja ponavljanja ima pri temi dve nalogi, urnik (1, 3, 7, 21 dni) pa gre naprej enkrat na sejo in dan.
// AUDIT-304: ponovljen »Preveri« po izgubljenem odzivu strežnika ne porabi še enega poskusa.
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { Progress } from "../../server/napredek/progress.js";
import { rightInput } from "../../scripts/meritve/pilot-preizkus.js";

const TEMA = "MAT-OS-8/pitagorov-izrek";
// k-ti napačen odgovor na nalogo (z enoto, da se res šteje kot poskus).
const napacno = (payload, k = 1) => {
  const a = payload.answer;
  return a.type === "choice" ? String((a.index + k) % payload.options.length) : rightInput({ answer: { ...a, value: Number(a.value) + 1000 + k } });
};

function okolje() {
  const store = openDb(":memory:");
  const p = new Progress(store);
  const { id } = store.createStudent("Ana", { educational_track: "OSNOVNA_SOLA", curriculum_level: "8. razred", subject: "MAT" });
  p.markMastered(id, TEMA, "practice");
  store.db.exec("UPDATE topic_state SET review_due = '2000-01-01 00:00:00'");
  const prav = (taskId) => rightInput(p.getTask(taskId).payload);
  // Seja: odgovori nalog po vrsti (true = pravilno v prvo); vrne [stopnja, dni do ponovitve] po vsaki nalogi.
  const seja = (odgovori, korak = () => {}) => {
    const out = [];
    let n = p.startReview(id);
    for (const ok of odgovori) {
      assert.equal(n.task.mode, "review");
      if (!ok) assert.equal(p.answer(id, n.task.id, napacno(p.getTask(n.task.id).payload)).attempts, 1);
      const r = p.answer(id, n.task.id, prav(n.task.id));
      assert.equal(r.correct, true);
      n = r.next;
      const s = p.state(id, TEMA);
      out.push([s.review_stage, s.review_due && Math.round((Date.parse(s.review_due.replace(" ", "T") + "Z") - Date.now()) / 86400000)]);
      korak();
    }
    return out;
  };
  // Vse, kar je bilo doslej, je za dva dni starejše, tema je spet na vrsti.
  const pozneje = () =>
    store.db.exec(
      "UPDATE tasks SET created_at = datetime(created_at, '-2 days'), answered_at = datetime(answered_at, '-2 days'); UPDATE topic_state SET review_due = '2000-01-01 00:00:00'",
    );
  return { store, p, id, seja, pozneje, prav };
}

test("AUDIT-293: ena seja z dvema nalogama teme premakne urnik za eno stopnjo: 3, 7, 21 dni, nato konec", () => {
  const { seja, pozneje } = okolje();
  assert.deepEqual(seja([true, true]), [[1, 3], [1, 3]]);
  pozneje();
  assert.deepEqual(seja([true, true]), [[2, 7], [2, 7]]);
  pozneje();
  assert.deepEqual(seja([true, true]), [[3, 21], [3, 21]]);
  pozneje();
  assert.deepEqual(seja([true, true]), [[4, null], [4, null]]);
});

test("AUDIT-293: napačen odgovor šteje, pri prvi ali drugi nalogi seje; tudi seja čez več dni gre naprej enkrat", () => {
  const a = okolje();
  a.seja([true, true]);
  a.pozneje();
  assert.deepEqual(a.seja([true, false]), [[2, 7], [0, 1]], "druga naloga napačna: od začetka");
  a.pozneje();
  assert.deepEqual(a.seja([false, true]), [[0, 1], [0, 1]], "po napačni prvi nalogi pravilna druga ne dvigne");
  a.pozneje();
  assert.deepEqual(a.seja([true, true]), [[1, 3], [1, 3]], "naslednja seja gre spet naprej");

  // Prekinjena seja: dva dni pozneje tema še ni na vrsti (3 dni) in ne gre naprej, po štirih dneh pa je spet na vrsti.
  for (const [dni, stopnje] of [[2, [1, 1]], [4, [1, 2]]]) {
    const b = okolje();
    const mine = () =>
      b.store.db.exec(
        `UPDATE tasks SET created_at = datetime(created_at, '-${dni} days'), answered_at = datetime(answered_at, '-${dni} days'); UPDATE topic_state SET review_due = datetime(review_due, '-${dni} days')`,
      );
    assert.deepEqual(b.seja([true, true], mine).map(([st]) => st), stopnje, `druga naloga iste seje ${dni} dni pozneje`);
  }
});

test("AUDIT-293: druga seja istega dne (npr. ponovitev pred uro) urnika ne premakne še enkrat, naslednji dan pa ga", () => {
  const { store, p, id, seja, prav } = okolje();
  seja([true, true]);
  const ura = () => {
    const n = p.sessionNext(p.createSession(id, "class", [{ topic: TEMA, mode: "review", level: 2 }], {}));
    p.answer(id, n.task.id, prav(n.task.id));
    return p.state(id, TEMA).review_stage;
  };
  assert.equal(ura(), 1);
  store.db.exec("UPDATE tasks SET created_at = datetime(created_at, '-1 day'), answered_at = datetime(answered_at, '-1 day')");
  assert.equal(ura(), 2);
});

test("AUDIT-304: ista oddaja po izgubljenem odzivu vrne isti izid in ne porabi poskusa; brez »attempt« kot prej", async () => {
  const store = openDb(":memory:");
  const server = createApp(store, { scheduler: false, log: { error() {}, warn() {}, info() {}, log() {} } }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const post = (url, body) => fetch(base + url, { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(body) }).then((r) => r.json());
  try {
    const { id } = await post("/api/students", { name: "Eva", settings: { educational_track: "OSNOVNA_SOLA", curriculum_level: "8. razred", subject: "MAT" } });
    const sveza = async () => {
      let n = await post(`/api/students/${id}/practice/next`, { topic_id: TEMA });
      if (n.example) n = await post(`/api/students/${id}/practice/next`, { topic_id: TEMA });
      return n.task;
    };
    const t = await sveza();
    assert.equal(t.attempts, undefined);
    const payload = (taskId) => JSON.parse(store.db.prepare("SELECT payload FROM tasks WHERE id = ?").get(taskId).payload);
    const oddajNa = (naloga) => (k, attempt) => post(`/api/students/${id}/tasks/${naloga.id}/answer`, { answer: napacno(payload(naloga.id), k), ...(attempt !== undefined && { attempt }) });
    const oddaj = oddajNa(t);
    const dogodki = () => store.db.prepare("SELECT COUNT(*) AS n FROM events WHERE student_id = ?").get(id).n;
    const prvi = await oddaj(1, 1);
    assert.deepEqual([prvi.correct, prvi.attempts, prvi.attemptsLeft], [false, 1, 2]);
    assert.deepEqual(await oddaj(1, 1), prvi, "ponovitev: isti izid");
    assert.equal(dogodki(), 1, "napaka se v šibke točke ne šteje dvakrat");
    // Po ponovnem odprtju strani odjemalec izve, kateri poskus je na vrsti.
    assert.deepEqual([(await sveza()).id, (await sveza()).attempts], [t.id, 1]);
    assert.equal((await oddaj(2, 2)).attemptsLeft, 1);
    assert.equal((await oddaj(2, 2)).attemptsLeft, 1);
    // Zavestno isti odgovor še enkrat (odjemalec pozna prejšnji izid) porabi poskus.
    const tretji = await oddaj(2, 3);
    assert.equal(tretji.attemptsLeft, 0);
    assert.ok(tretji.solution);
    assert.equal(dogodki(), 3);
    assert.equal((await oddaj(2, 3)).closed, true, "zaključena naloga: shranjeni izid");

    // Drugačen odgovor po izgubljenem odzivu je nov poskus; nesmiseln attempt in starejši odjemalec štejeta kot prej.
    const u = await sveza();
    const oddajU = oddajNa(u);
    await oddajU(1, 1);
    assert.equal((await oddajU(2, 1)).attemptsLeft, 1);
    assert.equal((await oddajU(2)).attemptsLeft, 0);
    const oddajV = oddajNa(await sveza());
    await oddajV(1);
    assert.equal((await oddajV(1, "1")).attemptsLeft, 1);
  } finally {
    server.close();
  }
});
