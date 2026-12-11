// Devices.use ob vsaki zahtevi profila (skalabilnost, scripts/meritve/meri-razred.mjs): isti profil na isti napravi z isto
// oznako piše največ enkrat na USE_WRITE_MS; zasedenost profila (ena naprava hkrati, prevzem, 30 minut nedejavnosti)
// velja kot prej, tudi znotraj tega okna.
import test from "node:test";
import assert from "node:assert/strict";
import { DatabaseSync } from "node:sqlite";
import { CLAIM_IDLE_MS, Devices, USE_WRITE_MS } from "../../server/accounts/devices.js";

function baza() {
  const db = new DatabaseSync(":memory:");
  db.exec(`CREATE TABLE students (id INTEGER PRIMARY KEY); INSERT INTO students (id) VALUES (1), (2);
    CREATE TABLE devices (id TEXT PRIMARY KEY, label TEXT NOT NULL DEFAULT '', first_seen TEXT NOT NULL DEFAULT (datetime('now')), last_seen TEXT NOT NULL DEFAULT (datetime('now')));
    CREATE TABLE profile_devices (student_id INTEGER NOT NULL, device_id TEXT NOT NULL, first_seen TEXT NOT NULL DEFAULT (datetime('now')), last_seen TEXT NOT NULL DEFAULT (datetime('now')), PRIMARY KEY (student_id, device_id));
    CREATE TABLE profile_claims (student_id INTEGER PRIMARY KEY, device_id TEXT NOT NULL, last_seen INTEGER NOT NULL);`);
  return db;
}
const zasedba = (db, id = 1) => db.prepare("SELECT device_id, last_seen FROM profile_claims WHERE student_id = ?").get(id);
// Število sprememb vrstic od začetka povezave: zapis brez spremembe vsebine (ON CONFLICT DO UPDATE) se šteje.
const zapisov = (db) => db.prepare("SELECT total_changes() AS n").get().n;

test("isti profil, ista naprava, ista oznaka: v oknu nič ne piše, po oknu osveži", () => {
  const db = baza();
  const d = new Devices(db);
  const t0 = 1_800_000_000_000;
  assert.deepEqual(d.use(1, "telefon", "Android · Chrome", { now: t0 }), { ok: true });
  assert.equal(zasedba(db).last_seen, t0);
  const n = zapisov(db);
  for (const dt of [1, 1000, USE_WRITE_MS - 1]) assert.deepEqual(d.use(1, "telefon", "Android · Chrome", { now: t0 + dt }), { ok: true });
  assert.equal(zapisov(db), n, "v oknu ni zapisov");
  assert.equal(zasedba(db).last_seen, t0);
  d.use(1, "telefon", "Android · Chrome", { now: t0 + USE_WRITE_MS });
  assert.equal(zasedba(db).last_seen, t0 + USE_WRITE_MS, "po oknu se čas osveži");
  assert.equal(zapisov(db), n + 3);
});

test("nova oznaka naprave ali drug profil zapiše takoj", () => {
  const db = baza();
  const d = new Devices(db);
  const t0 = 1_800_000_000_000;
  d.use(1, "telefon", "Android · Chrome", { now: t0 });
  d.use(1, "telefon", "Android · Firefox", { now: t0 + 10 });
  assert.equal(db.prepare("SELECT label FROM devices WHERE id = 'telefon'").get().label, "Android · Firefox");
  assert.equal(zasedba(db).last_seen, t0 + 10);
  d.use(2, "telefon", "Android · Firefox", { now: t0 + 20 });
  assert.equal(zasedba(db, 2).device_id, "telefon");
  assert.equal(db.prepare("SELECT COUNT(*) AS n FROM profile_devices WHERE device_id = 'telefon'").get().n, 2);
});

test("ena naprava hkrati velja tudi v oknu: druga naprava zavrnjena, prevzem velja takoj, po nedejavnosti prosto", () => {
  const db = baza();
  const d = new Devices(db);
  const t0 = 1_800_000_000_000;
  d.use(1, "telefon", "Android · Chrome", { now: t0 });
  assert.equal(d.use(1, "tablica", "iPad · Safari", { now: t0 + 5 }).ok, false);
  assert.equal(d.use(1, "tablica", "iPad · Safari", { now: t0 + 6, takeover: true }).ok, true);
  assert.equal(zasedba(db).device_id, "tablica");
  // Telefon je pisal pred 6 ms, a profil ima zdaj tablica: telefon je zavrnjen takoj.
  const r = d.use(1, "telefon", "Android · Chrome", { now: t0 + 7 });
  assert.equal(r.ok, false);
  assert.equal(r.other, "iPad · Safari");
  // Nedejavnost tablice (zadnji zapis pred CLAIM_IDLE_MS): telefon nadaljuje brez prevzema.
  assert.equal(d.use(1, "telefon", "Android · Chrome", { now: t0 + 6 + CLAIM_IDLE_MS + 1 }).ok, true);
  assert.equal(zasedba(db).device_id, "telefon");
});

test("zasedba v prihodnosti (ura nazaj) se ne šteje kot sveža", () => {
  const db = baza();
  const d = new Devices(db);
  const t0 = 1_800_000_000_000;
  d.use(1, "telefon", "Android · Chrome", { now: t0 });
  d.use(1, "telefon", "Android · Chrome", { now: t0 - 5000 });
  assert.equal(zasedba(db).last_seen, t0 - 5000);
});

test("menjava profila na isti napravi (A → B → A) zapiše takoj: zadnji profil naprave ostane pravi", () => {
  const db = baza();
  const d = new Devices(db);
  const t0 = 1_800_000_000_000;
  d.use(1, "telefon", "Android · Chrome", { now: t0 });
  d.use(2, "telefon", "Android · Chrome", { now: t0 + 10 });
  const n = zapisov(db);
  d.use(1, "telefon", "Android · Chrome", { now: t0 + 20 });
  assert.equal(zapisov(db), n + 3, "nazaj na A: zapis takoj");
  assert.equal(zasedba(db, 1).last_seen, t0 + 20);
  // Brez novih menjav spet velja okno.
  d.use(1, "telefon", "Android · Chrome", { now: t0 + 30 });
  assert.equal(zapisov(db), n + 3);
});

test("rok nedejavnosti šteje od zadnjega zapisa: druga naprava prevzame najprej CLAIM_IDLE_MS po njem", () => {
  const db = baza();
  const d = new Devices(db);
  const t0 = 1_800_000_000_000;
  d.use(1, "telefon", "Android · Chrome", { now: t0 });
  d.use(1, "telefon", "Android · Chrome", { now: t0 + USE_WRITE_MS - 1 }); // v oknu: brez zapisa
  assert.equal(d.use(1, "tablica", "iPad · Safari", { now: t0 + CLAIM_IDLE_MS }).ok, false);
  // Prevzem brez vprašanja je mogoč do USE_WRITE_MS prej, kot bi bil po zadnji zahtevi telefona (dokumentirano v devices.js).
  assert.equal(d.use(1, "tablica", "iPad · Safari", { now: t0 + CLAIM_IDLE_MS + 1 }).ok, true);
});
