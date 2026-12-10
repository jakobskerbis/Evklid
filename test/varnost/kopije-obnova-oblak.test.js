// I-03: mesečna poskusna obnova kopije zunaj strežnika in preverjanje tujih ključev v kopiji (server/varnost/kopije-preveri.js,
// kopije-preizkus.js), alarm po 31 dneh (server/jedro/zdravje.js, scripts/straza.mjs). Samo sintetični podatki.
import test from "node:test";
import assert from "node:assert/strict";
import crypto from "node:crypto";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { openDb } from "../../server/db.js";
import { makeBackup, listBackups } from "../../server/varnost/kopije.js";
import { startBackupChecks, verifyBackup, OBNOVA_OBLAK_DNI } from "../../server/varnost/kopije-preveri.js";
import { cloudConfig, uploadBackup, prenesiOdsifrirano, encryptBackup } from "../../server/varnost/kopije-oblak.js";
import { migrateOdpiranje } from "../../server/jedro/odpiranje-delov.js";
import { razlogiAlarma } from "../../server/jedro/zdravje.js";
import { presojaStanja } from "../../scripts/straza.mjs";

const NOW = new Date("2026-11-09T03:40:00Z"); // 4.40 po ljubljanskem času
const DAN = 24 * 3600 * 1000;
const CLOUD = { EVKLID_KOPIJE_S3_URL: "https://r2.primer", EVKLID_KOPIJE_S3_BUCKET: "evklid-kopije", EVKLID_KOPIJE_S3_KEY_ID: "id", EVKLID_KOPIJE_S3_SECRET: "s" };

// Lažna shramba S3: PUT, GET (predmet ali seznam), DELETE; šteje prenose predmetov.
function lazniS3() {
  const objects = new Map();
  let prenosov = 0;
  const fetchFn = async (url, { method, body }) => {
    const u = new URL(url);
    const key = decodeURIComponent(u.pathname.replace(/^\/evklid-kopije\/?/, ""));
    if (method === "PUT") objects.set(key, Buffer.from(await new Response(body).arrayBuffer()));
    else if (method === "DELETE") objects.delete(key);
    else if (method === "GET" && u.searchParams.get("list-type") === "2") {
      return new Response(`<ListBucketResult>${[...objects.keys()].map((k) => `<Contents><Key>${k}</Key></Contents>`).join("")}</ListBucketResult>`);
    } else if (method === "GET") {
      if (!objects.has(key)) return new Response("<Code>NoSuchKey</Code>", { status: 404 });
      prenosov++;
      // V kosih po 7 bajtov: glava (40 B) pride razdeljena, kot pri pravem omrežju.
      const buf = objects.get(key);
      return new Response(ReadableStream.from((function* () {
        for (let i = 0; i < buf.length; i += 7) yield buf.subarray(i, i + 7);
      })()));
    }
    return new Response("");
  };
  return { objects, fetchFn, prenosov: () => prenosov };
}

async function zKljucem(fn) {
  const prej = { k: process.env.EVKLID_DATA_KEY, o: process.env.EVKLID_DATA_KEYS_OLD };
  process.env.EVKLID_DATA_KEY = crypto.randomBytes(32).toString("base64");
  delete process.env.EVKLID_DATA_KEYS_OLD;
  try {
    return await fn();
  } finally {
    if (prej.k === undefined) delete process.env.EVKLID_DATA_KEY;
    else process.env.EVKLID_DATA_KEY = prej.k;
    if (prej.o !== undefined) process.env.EVKLID_DATA_KEYS_OLD = prej.o;
  }
}

async function setup({ before } = {}) {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-oblak-obnova-"));
  const file = path.join(dir, "evklid.db");
  const store = openDb(file);
  store.db.prepare("INSERT INTO students (name, settings) VALUES (?, '{}')").run("Ana");
  before?.(store.db);
  assert.equal(makeBackup(store.db, file, { now: NOW }).made, true);
  const s3 = lazniS3();
  const local = listBackups(file)[0];
  await uploadBackup(cloudConfig(CLOUD), file, local.file, local.date, { fetchFn: s3.fetchFn, now: () => NOW });
  const tmpDir = fs.mkdtempSync(path.join(dir, "tmp-"));
  const mailer = { enabled: true, sent: [], async send(m) {
    this.sent.push(m);
  } };
  const log = { info() {}, warn() {}, error() {} };
  const done = () => {
    store.db.close();
    fs.rmSync(dir, { recursive: true, force: true });
  };
  return { dir, file, store, s3, tmpDir, mailer, log, done };
}

test("I-03: tuji ključi: nova kršitev v kopiji → napaka; ista kršitev tudi v bazi → v redu in šteta", async () => {
  const s = await zKljucem(() => setup({ before: (db) => {
    db.exec("PRAGMA foreign_keys = OFF");
    db.prepare("INSERT INTO conversations (id, student_id) VALUES (50, 999)").run(); // pogovor brez učenca
    db.exec("PRAGMA foreign_keys = ON");
  } }));
  const kopija = listBackups(s.file)[0].file;
  const r1 = verifyBackup(s.file, kopija);
  assert.equal(r1.ok, true, r1.notes.join("; "));
  assert.deepEqual(r1.fk, { kopija: 1, novih: 0 });
  // Vrstica, pobrisana po kopiji: ni napaka kopije.
  s.store.db.exec("PRAGMA foreign_keys = OFF");
  s.store.db.prepare("DELETE FROM conversations WHERE id = 50").run();
  assert.deepEqual(verifyBackup(s.file, kopija).fk, { kopija: 1, novih: 0 });
  // V bazi vrstica obstaja in starš je tam (učenec 999), v kopiji pa ga ni: obnova bi vrnila nedosledne podatke.
  s.store.db.prepare("INSERT INTO students (id, name, settings) VALUES (999, 'B', '{}')").run();
  s.store.db.prepare("INSERT INTO conversations (id, student_id) VALUES (50, 999)").run();
  s.store.db.exec("PRAGMA foreign_keys = ON");
  const r2 = verifyBackup(s.file, kopija);
  assert.equal(r2.ok, false);
  assert.deepEqual(r2.fk, { kopija: 1, novih: 1 });
  assert.match(r2.notes.join("; "), /1 vrstic v kopiji kaže na manjkajoče vrstice \(tuji ključi; tabele: conversations\)/);
  assert.ok(!/999|Ana|\bB\b/.test(r2.notes.join(" ")), "brez vsebine vrstic v obvestilu");
  s.done();
});

test("I-03: tuji ključi v tabeli brez rowid (odpiranje_delov): brez napake ob pobrisani vrstici, presežek v kopiji je napaka", async () => {
  const sirote = (db, ids) => {
    db.exec("PRAGMA foreign_keys = OFF");
    for (const id of ids) db.prepare("INSERT INTO odpiranje_delov (student_id, del, prvi, zadnji) VALUES (?, 'x', '2026-11-01', '2026-11-01')").run(id);
    db.exec("PRAGMA foreign_keys = ON");
  };
  const s = await zKljucem(() => setup({ before: (db) => {
    migrateOdpiranje(db);
    sirote(db, [901, 902, 903]);
  } }));
  const kopija = listBackups(s.file)[0].file;
  assert.deepEqual(verifyBackup(s.file, kopija).fk, { kopija: 3, novih: 0 }, "iste tri tudi v bazi");
  // V bazi ostane ena sirota (dve pobrisani po kopiji) → presežek dveh v kopiji je napaka, ne izjema.
  s.store.db.prepare("DELETE FROM odpiranje_delov WHERE student_id IN (902, 903)").run();
  const r = verifyBackup(s.file, kopija);
  assert.equal(r.ok, false);
  assert.deepEqual(r.fk, { kopija: 3, novih: 2 });
  assert.match(r.notes.join("; "), /tabele: odpiranje_delov/);
  // V bazi nobene: vse tri so presežek, brez »no such column: rowid«.
  s.store.db.prepare("DELETE FROM odpiranje_delov").run();
  assert.deepEqual(verifyBackup(s.file, kopija).fk, { kopija: 3, novih: 3 });
  s.done();
});

test("I-03: kopija zunaj strežnika se odšifrira, a ni cela → napaka iz preverjanja obnovljene kopije", async () => {
  await zKljucem(async () => {
    const s = await setup();
    const [key] = [...s.s3.objects][0];
    s.s3.objects.set(key, encryptBackup(Buffer.from("to ni baza SQLite ".repeat(500))));
    const checks = startBackupChecks(s.store.db, s.file, { scheduler: false, log: s.log, now: () => NOW, env: CLOUD, mailer: s.mailer, fetchFn: s.s3.fetchFn, worker: false, tmpDir: s.tmpDir });
    const r = await checks.run();
    assert.equal(r.ok, false);
    assert.match(r.napake.join("; "), /poskusna obnova kopije zunaj strežnika: kopija ni cela/);
    assert.equal(checks.status().obnovaOblak, null);
    s.done();
  });
});

test("I-03: neuspela poskusna obnova ostane napaka tudi ob ponovitvi istega dne (e-pošta ni šla skozi), brez novega prenosa", async () => {
  await zKljucem(async () => {
    const s = await setup();
    const [key, buf] = [...s.s3.objects][0];
    const pokvarjena = Buffer.from(buf);
    pokvarjena[pokvarjena.length - 1] ^= 1;
    s.s3.objects.set(key, pokvarjena);
    let klicev = 0;
    const mailer = { enabled: true, sent: [], async send(m) {
      if (++klicev === 1) throw new Error("Resend 500");
      this.sent.push(m);
    } };
    const checks = startBackupChecks(s.store.db, s.file, { scheduler: false, log: s.log, now: () => NOW, env: { ...CLOUD, EVKLID_ADMIN_EMAILS: "skrbnik@primer.si" }, mailer, fetchFn: s.s3.fetchFn, worker: false, tmpDir: s.tmpDir });
    const r1 = await checks.run();
    assert.equal(r1.ok, false);
    assert.equal(r1.koncano, false, "e-pošta ni šla skozi: ponovitev");
    const r2 = await checks.run();
    assert.equal(s.s3.prenosov(), 1, "brez drugega prenosa");
    assert.equal(r2.ok, false);
    assert.match(r2.napake.join("; "), /poskusna obnova kopije zunaj strežnika: kopije ni mogoče odšifrirati/);
    assert.equal(mailer.sent.length, 1);
    assert.equal(checks.status().ok, false);
    s.done();
  });
});

test("I-03: poskusna obnova kopije zunaj strežnika: prvo noč, nato na 28 dni; začasna kopija se pobriše", async () => {
  await zKljucem(async () => {
    const s = await setup();
    let t = NOW;
    const checks = startBackupChecks(s.store.db, s.file, { scheduler: false, log: s.log, now: () => t, env: CLOUD, mailer: s.mailer, fetchFn: s.s3.fetchFn, worker: false, tmpDir: s.tmpDir });
    const r1 = await checks.run();
    assert.equal(r1.ok, true, r1.napake.join("; "));
    assert.equal(s.s3.prenosov(), 1);
    assert.equal(checks.status().obnovaOblak, "2026-11-09");
    assert.deepEqual(fs.readdirSync(s.tmpDir), [], "začasna kopija pobrisana");
    // Isti dan znova (in vse do 28 dni): brez prenosa.
    t = new Date(NOW.getTime() + (OBNOVA_OBLAK_DNI - 1) * DAN);
    await checks.run({ force: true });
    assert.equal(s.s3.prenosov(), 1);
    assert.equal(checks.status().obnovaOblak, "2026-11-09");
    // Po 28 dneh: spet prenos. Dnevne kopije tega dne ni (napaka zanjo), poskusna obnova pa uspe in se zapiše.
    t = new Date(NOW.getTime() + OBNOVA_OBLAK_DNI * DAN);
    const r3 = await checks.run({ force: true });
    assert.equal(s.s3.prenosov(), 2);
    assert.ok(!r3.napake.some((n) => /poskusna obnova/.test(n)), r3.napake.join("; "));
    assert.equal(checks.status().obnovaOblak, "2026-12-07");
    s.done();
  });
});

test("I-03: pokvarjena kopija zunaj strežnika → napaka z e-pošto, datum zadnje uspešne obnove se ne premakne, ponovi naslednjo noč", async () => {
  await zKljucem(async () => {
    const s = await setup();
    const [key, buf] = [...s.s3.objects][0];
    const pokvarjena = Buffer.from(buf);
    pokvarjena[pokvarjena.length - 1] ^= 1;
    s.s3.objects.set(key, pokvarjena);
    const checks = startBackupChecks(s.store.db, s.file, { scheduler: false, log: s.log, now: () => NOW, env: { ...CLOUD, EVKLID_ADMIN_EMAILS: "skrbnik@primer.si" }, mailer: s.mailer, fetchFn: s.s3.fetchFn, worker: false, tmpDir: s.tmpDir });
    const r = await checks.run();
    assert.equal(r.ok, false);
    assert.match(r.napake.join("; "), /poskusna obnova kopije zunaj strežnika: kopije ni mogoče odšifrirati/);
    assert.equal(checks.status().obnovaOblak, null);
    assert.equal(checks.status().ok, false);
    assert.equal(s.mailer.sent.length, 1);
    assert.deepEqual(fs.readdirSync(s.tmpDir), [], "nič ne ostane v začasni mapi");
    // Ponovitev istega dne kopije ne prenese znova (največ en prenos na noč).
    await checks.run({ force: true });
    assert.equal(s.s3.prenosov(), 1);
    s.done();
  });
});

test("I-03: premalo prostora za poskusno obnovo → napaka brez prenosa", async () => {
  await zKljucem(async () => {
    const s = await setup();
    const statfs = () => ({ bavail: 10, bsize: 4096 });
    const checks = startBackupChecks(s.store.db, s.file, { scheduler: false, log: s.log, now: () => NOW, env: CLOUD, mailer: s.mailer, fetchFn: s.s3.fetchFn, worker: false, tmpDir: s.tmpDir, statfs });
    const r = await checks.run();
    assert.equal(r.ok, false);
    assert.match(r.napake.join("; "), /poskusna obnova kopije zunaj strežnika: premalo prostora/);
    assert.equal(s.s3.prenosov(), 0);
    s.done();
  });
});

test("I-03: prenos s tujim ključem ali okrnjen ne pusti datoteke", async () => {
  await zKljucem(async () => {
    const s = await setup();
    const cilj = path.join(s.tmpDir, "x.db");
    const [key, buf] = [...s.s3.objects][0];
    s.s3.objects.set(key, buf.subarray(0, 30)); // okrnjena glava
    await assert.rejects(prenesiOdsifrirano(cloudConfig(CLOUD), s.file, "2026-11-09", cilj, { fetchFn: s.s3.fetchFn }), /ni šifrirana kopija/);
    assert.equal(fs.existsSync(cilj), false);
    s.s3.objects.set(key, buf);
    process.env.EVKLID_DATA_KEY = crypto.randomBytes(32).toString("base64"); // drug ključ
    await assert.rejects(prenesiOdsifrirano(cloudConfig(CLOUD), s.file, "2026-11-09", cilj, { fetchFn: s.s3.fetchFn }), /ključem/);
    assert.equal(fs.existsSync(cilj), false);
    s.done();
  });
});

test("I-03: alarm »kopije« in Straža, ko je zadnja uspešna poskusna obnova starejša od 31 dni", () => {
  const now = Date.parse("2026-12-11T06:00:00Z");
  const j = (obnovaOblak, zunaj = { zadnja: "2026-12-11", napaka: false }) => ({ razlicica: "x", id: "y", kopijeZunaj: zunaj, preverjanjeKopij: { datum: "2026-12-11", ok: true, ob: "2026-12-11T03:40:00Z", prehodna: false, obnovaOblak } });
  assert.ok(razlogiAlarma(j("2026-11-09"), { now }).includes("kopije"), "32 dni");
  assert.ok(!razlogiAlarma(j("2026-11-10"), { now }).includes("kopije"), "31 dni");
  assert.ok(!razlogiAlarma(j(null), { now }).includes("kopije"), "še ni bilo (prvo noč po objavi)");
  assert.ok(!razlogiAlarma(j("2026-10-01", null), { now }).includes("kopije"), "brez kopije zunaj strežnika");
  assert.match(presojaStanja(j("2026-11-09"), now).napake.join("; "), /poskusna obnova kopije zunaj strežnika ni uspela več kot 31 dni/);
  assert.ok(!presojaStanja(j("2026-11-10"), now).napake.some((n) => /poskusna obnova/.test(n)));
});
