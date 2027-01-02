// AUDIT-406: odgovor iz paketa brez povezave se oceni v jeziku, v katerem je bila naloga izdana, tudi če učenec vmes
// zamenja jezik (»1,020« je v angleščini 1020, v slovenščini 1,02).
import test from "node:test";
import assert from "node:assert/strict";
import { DatabaseSync } from "node:sqlite";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { openDb } from "../../server/db.js";
import { Progress } from "../../server/napredek/progress.js";
import { generateTask } from "../../server/practice/index.js";
import { odtisIzdaje } from "../../server/practice/odtis.js";
import { createApp } from "../../server/app.js";
import { angleskeNalozene, naloziAngleske } from "../../server/practice/naloga-en.js";

const TEMA = "MAT-OS-6/deljivost";

function okolje(language) {
  const store = openDb(":memory:");
  const s = store.createStudent("Ana", { educational_track: "OSNOVNA_SOLA", curriculum_level: "6. razred", language });
  const jezik = (l) => store.updateStudent(s.id, { settings: { language: l } });
  return { db: store.db, p: new Progress(store), id: s.id, jezik };
}
// Naloga s celoštevilskim odgovorom nad 1000 (raven 3): seme z odgovorom 1020 iz najdbe ali prvo naslednje.
const naloga = () => {
  for (let seed = 1; seed < 400; seed++) {
    const t = generateTask(TEMA, 3, seed, "en-GB", 6);
    if (t.answer.type === "number" && t.answer.value >= 1000 && t.answer.value < 10000 && t.answer.value % 1000 && !t.answer.unit) return t;
  }
  throw new Error("ni naloge");
};
const izdaj = (db, id, t, lang) =>
  db.prepare("INSERT INTO offline_issued (student_id, topic_id, seed, level, year, generator, odtis, lang) VALUES (?, ?, ?, 3, 6, ?, ?, ?)").run(id, TEMA, t.seed, t.generator, odtisIzdaje(TEMA, 3, t.seed, 6, t.generator), lang);

// Prvi test: angleški generatorji v tem procesu še niso naloženi (kot po ponovnem zagonu strežnika).
test("AUDIT-406: angleški paket slovenskega profila: brez prevodov velja pika, strežnik jih za sinhronizacijo naloži", async () => {
  const t = naloga();
  const celo = String(t.answer.value);
  const zVejico = `${celo.slice(0, -3)},${celo.slice(-3)}`;
  const brez = okolje("sl");
  izdaj(brez.db, brez.id, t, "en-GB");
  assert.equal(brez.p.offlineSync(brez.id, [{ topic_id: TEMA, level: 3, seed: t.seed, answer: zVejico }]).correct, 1);
  while (!angleskeNalozene()) await naloziAngleske(); // sodba zgoraj je nalaganje že sprožila
  const store = openDb(":memory:");
  const s = store.createStudent("Ana", { educational_track: "OSNOVNA_SOLA", curriculum_level: "6. razred", language: "sl" });
  izdaj(store.db, s.id, t, "en-GB");
  const server = createApp(store, { scheduler: false }).listen(0);
  try {
    const r = await fetch(`http://127.0.0.1:${server.address().port}/api/students/${s.id}/offline-sync`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ results: [{ topic_id: TEMA, level: 3, seed: t.seed, answer: zVejico }] }) });
    assert.equal((await r.json()).correct, 1);
    assert.match(JSON.parse(store.db.prepare("SELECT payload FROM tasks").get().payload).text, /smallest|divisible/);
  } finally {
    server.close();
  }
});

test("AUDIT-406: sodba po jeziku ob izdaji v obeh smereh zamenjave", () => {
  const t = naloga();
  const celo = String(t.answer.value);
  const zVejico = `${celo.slice(0, -3)},${celo.slice(-3)}`;
  for (const [izdana, zdaj, vnos, prav] of [
    ["en-GB", "sl", zVejico, 1],
    ["en-GB", "en", zVejico, 1],
    ["en-GB", "sl", celo, 1],
    ["en", "en", zVejico, 0],
    ["en", "sl", zVejico, 0],
    ["en", "en", celo, 1],
  ]) {
    const { db, p, id, jezik } = okolje(izdana === "en" ? "sl" : "en");
    izdaj(db, id, t, izdana);
    jezik(zdaj);
    const out = p.offlineSync(id, [{ topic_id: TEMA, level: 3, seed: t.seed, answer: vnos }]);
    assert.deepEqual([out.synced, out.correct], [1, prav], `${izdana} → ${zdaj}: ${vnos}`);
    assert.equal(db.prepare("SELECT first_try_correct AS f FROM tasks").get().f, prav);
  }
});

test("AUDIT-406: paket zapiše jezik; po zamenjavi jezika so pravilni odgovori iz paketa pravilni", () => {
  for (const [prej, potem, oznaka] of [["en", "sl", "en-GB"], ["sl", "en", "en"]]) { // oznaka "en" = izvirnik (progress.js taskLang)
    const { db, p, id, jezik } = okolje(prej);
    const pack = p.offlinePack(id, "MAT-OS-6");
    const jeziki = new Map(db.prepare("SELECT topic_id || seed AS k, lang FROM offline_issued").all().map((r) => [r.k, r.lang]));
    for (const [topic_id, ts] of Object.entries(pack.tasks)) for (const x of ts) assert.equal(jeziki.get(topic_id + x.seed), prej === "en" && !x.izvirnik ? "en" : oznaka);
    jezik(potem);
    let n = 0;
    for (const [topic_id, ts] of Object.entries(pack.tasks))
      for (const x of ts) {
        if (x.answer.type !== "number") continue;
        const v = x.answer.value;
        const answer = (prej === "en" ? v.toLocaleString("en-US", { maximumFractionDigits: 10 }) : String(v).replace(".", ",")) + (x.answer.unit ? ` ${x.answer.unit}` : "");
        const out = p.offlineSync(id, [{ topic_id, level: x.level, seed: x.seed, answer }]);
        assert.deepEqual([out.synced, out.correct], [1, 1], `${prej} → ${potem} ${topic_id} ${x.seed}: ${answer}`);
        n++;
      }
    assert.ok(n > 5, String(n));
  }
});

test("AUDIT-406: stara baza dobi stolpec, obstoječe vrstice ostanejo; paket brez jezika se oceni kot prej (po zdajšnjem)", () => {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-406-"));
  const pot = path.join(dir, "a.db");
  try {
    openDb(pot).db.close();
    const star = new DatabaseSync(pot);
    star.exec("ALTER TABLE offline_issued DROP COLUMN lang; INSERT INTO students (name, settings) VALUES ('A', '{}'); INSERT INTO offline_issued (student_id, topic_id, seed, level, year, generator, odtis) VALUES (1, 'x', 1, 1, 6, 'g', 'o')");
    star.close();
    for (let i = 0; i < 2; i++) {
      const { db } = openDb(pot);
      assert.deepEqual({ ...db.prepare("SELECT seed, year, generator, odtis, lang FROM offline_issued").get() }, { seed: 1, year: 6, generator: "g", odtis: "o", lang: null });
      db.close();
    }
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
  const t = naloga();
  const celo = String(t.answer.value);
  const { db, p, id } = okolje("sl");
  izdaj(db, id, t, null);
  const out = p.offlineSync(id, [{ topic_id: TEMA, level: 3, seed: t.seed, answer: celo }]);
  assert.deepEqual([out.synced, out.correct], [1, 1]);
});
