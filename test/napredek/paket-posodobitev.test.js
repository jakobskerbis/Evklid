// AUDIT-263: odgovor iz paketa brez povezave se oceni po dejansko izdani nalogi tudi, če je tema po izdaji dobila nov
// generator (#1587, #1590); naloge, ki je ni mogoče sestaviti enako, ne ocenimo (skipped), nikoli po drugi nalogi.
import test from "node:test";
import assert from "node:assert/strict";
import { DatabaseSync } from "node:sqlite";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { openDb } from "../../server/db.js";
import { Progress } from "../../server/napredek/progress.js";
import { generateTask, generatorIds } from "../../server/practice/index.js";
import { odtisIzdaje, spremenjenGenerator } from "../../server/practice/odtis.js";

const TEMA = "NAR-OS-6/oblike-energije";
const [STARI] = generatorIds(TEMA, 6); // edini generator teme pred #1587

function okolje() {
  const store = openDb(":memory:");
  const p = new Progress(store);
  const s = store.createStudent("Ana", { educational_track: "OSNOVNA_SOLA", curriculum_level: "6. razred" });
  return { db: store.db, p, id: s.id };
}
const izdaj = (db, id, x) =>
  db.prepare("INSERT INTO offline_issued (student_id, topic_id, seed, level, year, generator, odtis) VALUES (?, ?, ?, ?, ?, ?, ?)").run(id, x.tema, x.seme, x.raven, x.leto, x.generator ?? null, x.odtis ?? null);

test("AUDIT-263: paket iz prejšnje različice: pravilen odgovor ostane pravilen, napačen napačen, ponovitev ne šteje", () => {
  const { db, p, id } = okolje();
  let drugace = 0;
  for (let seme = 1; seme <= 40; seme++) {
    // V prejšnji različici je bil STARI edini: žreb porabi eno število, naloga je ista kot z generatorId.
    const izdana = generateTask(TEMA, 1, seme, "sl", 6, STARI);
    const zdaj = generateTask(TEMA, 1, seme, "sl", 6);
    if (zdaj.text !== izdana.text) drugace++;
    izdaj(db, id, { tema: TEMA, seme, raven: 1, leto: 6, generator: STARI, odtis: odtisIzdaje(TEMA, 1, seme, 6, STARI) });
    const prav = seme % 2 === 0;
    const answer = String(prav ? izdana.answer.index : (izdana.answer.index + 1) % izdana.answer.options.length);
    const r = [{ topic_id: TEMA, level: 1, seed: seme, answer }];
    const out = p.offlineSync(id, r);
    assert.deepEqual([out.synced, out.correct, out.skipped], [1, prav ? 1 : 0, undefined], `seme ${seme}`);
    assert.deepEqual(p.offlineSync(id, r), { synced: 0, correct: 0 }, "ponovitev nima učinka");
  }
  assert.ok(drugace > 5, `nov generator res spremeni žreb (${drugace} od 40)`);
});

test("AUDIT-263: nov paket zapiše generator in odtis; vsi pravilni odgovori so pravilni", () => {
  const { db, p, id } = okolje();
  const pack = p.offlinePack(id, "NAR-OS-6");
  let n = 0;
  for (const [topic_id, ts] of Object.entries(pack.tasks))
    for (const x of ts) {
      if (x.answer.type !== "choice") continue;
      const out = p.offlineSync(id, [{ topic_id, level: x.level, seed: x.seed, answer: String(x.answer.index) }]);
      assert.deepEqual([out.synced, out.correct], [1, 1], `${topic_id} ${x.seed}`);
      n++;
    }
  assert.ok(n > 10);
  assert.equal(db.prepare("SELECT COUNT(*) AS n FROM offline_issued WHERE generator IS NULL OR odtis IS NULL").get().n, 0);
});

test("AUDIT-263: spremenjen ali odstranjen generator → brez sodbe in brez zapisa", () => {
  const { db, p, id } = okolje();
  izdaj(db, id, { tema: TEMA, seme: 2, raven: 1, leto: 6, generator: STARI, odtis: "0000000000000000" });
  izdaj(db, id, { tema: TEMA, seme: 3, raven: 1, leto: 6, generator: "ni-vec-generatorja", odtis: "0000000000000000" });
  const out = p.offlineSync(id, [2, 3].map((seed) => ({ topic_id: TEMA, level: 1, seed, answer: "1" })));
  assert.deepEqual(out, { synced: 0, correct: 0, skipped: 2 });
  assert.equal(db.prepare("SELECT COUNT(*) AS n FROM offline_results").get().n, 0);
  assert.equal(db.prepare("SELECT COUNT(*) AS n FROM tasks").get().n, 0);
});

test("AUDIT-263: paket brez zapisa generatorja: tema z novo obliko brez sodbe, druge teme kot prej", () => {
  const { db, p, id } = okolje();
  const druga = "MAT-OS-8/pitagorov-izrek";
  assert.ok(!generatorIds(druga, 8).some(spremenjenGenerator), "tema brez spremenjenega generatorja");
  izdaj(db, id, { tema: TEMA, seme: 2, raven: 1, leto: 6 });
  izdaj(db, id, { tema: druga, seme: 5, raven: 1, leto: 8 });
  const t = generateTask(druga, 1, 5, "sl", 8);
  const a = t.answer;
  const answer = a.type === "choice" ? String(a.index) : `${String(a.value).replace(".", ",")}${a.unit ? ` ${a.unit}` : ""}`;
  const out = p.offlineSync(id, [{ topic_id: TEMA, level: 1, seed: 2, answer: "1" }, { topic_id: druga, level: 1, seed: 5, answer }]);
  assert.deepEqual(out, { synced: 1, correct: 1, skipped: 1 });
});

test("AUDIT-263: paket brez zapisa generatorja v temah s popravljenim ali dodanim generatorjem → brez sodbe", () => {
  const { db, p, id } = okolje();
  // Primeri iz pregleda: naloga pred 17. 12. 2026 je imela drug pravilen odgovor kot danes.
  const stare = [["MAT-SS-1/obdelava-podatkov", 3, 100, "63,49"], ["MAT-SS-4/statistika", 2, 418985, "3,51"], ["MAT-SS-1/sistemi-linearnih-enacb", 1, 523683, "1"]];
  for (const [tema, raven, seme] of stare) izdaj(db, id, { tema, seme, raven, leto: 10 });
  const out = p.offlineSync(id, stare.map(([topic_id, level, seed, answer]) => ({ topic_id, level, seed, answer })));
  assert.deepEqual(out, { synced: 0, correct: 0, skipped: 3 });
  // Fizika v indijskem načrtu je med 8. in 17. 12. dobila dodatna generatorja.
  for (const tema of ["FIZ-IN-10/reflection-and-spherical-mirrors", "FIZ-IN-11/kinetic-theory-of-gases"]) assert.ok(generatorIds(tema).some(spremenjenGenerator), tema);
});

test("AUDIT-263: drugo vprašanje z istim pravilnim indeksom ima drug odtis", () => {
  const poIndeksu = new Map();
  let parov = 0;
  for (let seme = 1; seme <= 60; seme++) {
    const t = generateTask(TEMA, 1, seme, "sl", 6, STARI);
    const vsebina = JSON.stringify([t.text, t.answer.options]);
    const o = odtisIzdaje(TEMA, 1, seme, 6, STARI);
    for (const x of poIndeksu.get(t.answer.index) || []) {
      assert.equal(x.o === o, x.vsebina === vsebina, `seme ${seme}`);
      if (x.vsebina !== vsebina) parov++;
    }
    poIndeksu.set(t.answer.index, [...(poIndeksu.get(t.answer.index) || []), { o, vsebina }]);
  }
  assert.ok(parov > 100, `parov ${parov}`);
});

test("AUDIT-263: menjava jezika med izdajo in oddajo ne vpliva na sodbo", () => {
  const { p, id } = okolje();
  const store = p.store;
  const pack = p.offlinePack(id, "NAR-OS-6");
  const s = store.getStudent(id);
  store.updateStudent(id, { settings: { ...s.settings, language: "en" } });
  assert.equal(p.taskLang(id), "en-GB"); // prevedena naloga slovenske poti (server/practice/naloga-en.js)
  const r = Object.entries(pack.tasks).flatMap(([topic_id, ts]) => ts.filter((x) => x.answer.type === "choice").map((x) => ({ topic_id, level: x.level, seed: x.seed, answer: String(x.answer.index) })));
  const out = p.offlineSync(id, r);
  assert.deepEqual([out.synced, out.correct, out.skipped], [r.length, r.length, undefined]);
});

test("AUDIT-263: obstoječa baza dobi stolpca, stare vrstice ostanejo", () => {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "paket-"));
  const f = path.join(dir, "a.db");
  try {
    openDb(f).db.close();
    const star = new DatabaseSync(f);
    star.exec("ALTER TABLE offline_issued DROP COLUMN generator; ALTER TABLE offline_issued DROP COLUMN odtis; INSERT INTO students (name, settings) VALUES ('A', '{}'); INSERT INTO offline_issued (student_id, topic_id, seed, level, year) VALUES (1, 'x', 1, 1, 6)");
    star.close();
    const { db } = openDb(f);
    assert.deepEqual({ ...db.prepare("SELECT seed, year, generator, odtis FROM offline_issued").get() }, { seed: 1, year: 6, generator: null, odtis: null });
    db.close();
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
});
