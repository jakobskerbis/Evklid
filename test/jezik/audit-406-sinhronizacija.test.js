// AUDIT-406: sinhronizacija angleškega paketa naloži angleške generatorje tudi, če ima učenec zdaj slovenščino;
// slovenski paket jih ne naloži (pomnilnik strežnika, server/practice/naloge-en-leno.js).
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { angleskeNalozene } from "../../server/practice/naloga-en.js";

test("angleški generatorji se ob sinhronizaciji naložijo le za angleški paket", async () => {
  const store = openDb(":memory:");
  const server = createApp(store, { scheduler: false }).listen(0);
  const s = store.createStudent("Ana", { educational_track: "OSNOVNA_SOLA", curriculum_level: "6. razred", language: "sl" });
  const izdaj = (seed, lang) => store.db.prepare("INSERT INTO offline_issued (student_id, topic_id, seed, level, year, lang) VALUES (?, 'MAT-OS-6/deljivost', ?, 3, 6, ?)").run(s.id, seed, lang);
  const sync = async () => (await fetch(`http://127.0.0.1:${server.address().port}/api/students/${s.id}/offline-sync`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ results: [] }) })).status;
  try {
    izdaj(1, "en");
    izdaj(2, null);
    assert.equal(await sync(), 200);
    assert.equal(angleskeNalozene(), false);
    izdaj(3, "en-GB");
    assert.equal(await sync(), 200);
    assert.equal(angleskeNalozene(), true);
  } finally {
    server.close();
    store.db.close?.();
  }
});
