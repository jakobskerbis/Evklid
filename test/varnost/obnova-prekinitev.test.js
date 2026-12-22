// DATA-001: obnova baze iz kopije, prekinjena na vsaki stopnji (server/varnost/kopije.js applyPendingRestore).
// Po prekinitvi in ponovnem zagonu mora biti na mestu baze obnovljena kopija, prejšnja baza pa cela v .pred-obnovo-*
// skupaj z zapisi, ki so bili potrjeni samo v -wal; nikoli prazna baza in nikoli nova baza s tujo -wal.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { spawnSync } from "node:child_process";
import { pathToFileURL } from "node:url";
import { DatabaseSync } from "node:sqlite";
import { applyPendingRestore, restoreFile, savedBeforeRestore, dnevnikObnove, pocistiStare } from "../../server/varnost/kopije.js";

const KOPIJE = pathToFileURL(path.resolve("server/varnost/kopije.js")).href;
const quiet = { info() {}, error() {}, warn() {} };
const URA2 = 2 * 60 * 60 * 1000;
// Vse stopnje v vrstnem redu izvajanja (server/varnost/kopije.js KORAKI).
const KORAKI = ["dnevnik", "shranjeno-", "shranjeno-wal", "shranjeno-shm", "faza-postavljam", "sirote", "postavljeno", "faza-koncano", "brez-fotografij"];

const vrstice = (file) => {
  const db = new DatabaseSync(file, { readOnly: true });
  try {
    return db.prepare("SELECT x FROM t ORDER BY rowid").all().map((r) => r.x);
  } finally {
    db.close();
  }
};

// Stara baza: ena vrstica v datoteki, ena potrjena samo v -wal (proces je bil ubit, WAL ni zapisana v bazo).
// Obnovi.db: druga baza (kot jo pripravi scripts/obnovi-kopijo.js z VACUUM INTO).
function pripravi() {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-obnova-prek-"));
  const file = path.join(dir, "evklid.db");
  const d = new DatabaseSync(file);
  d.exec("PRAGMA journal_mode=WAL; CREATE TABLE t (x TEXT); INSERT INTO t VALUES ('stara-v-datoteki');");
  d.close();
  const r = spawnSync(
    process.execPath,
    [
      "-e",
      `const {DatabaseSync}=require("node:sqlite");const d=new DatabaseSync(process.argv[1]);d.exec("PRAGMA wal_autocheckpoint=0");d.prepare("INSERT INTO t VALUES (?)").run("stara-v-wal");process.kill(process.pid,"SIGKILL")`,
      file,
    ],
    { encoding: "utf8" },
  );
  assert.equal(r.signal, "SIGKILL", r.stderr);
  assert.ok(fs.statSync(`${file}-wal`).size > 0, "potrjen zapis je samo v -wal");
  const nova = path.join(dir, "nova-vir.db");
  const n = new DatabaseSync(nova);
  n.exec("CREATE TABLE t (x TEXT); INSERT INTO t VALUES ('nova');");
  n.exec(`VACUUM INTO '${restoreFile(file).replace(/'/g, "''")}'`);
  n.close();
  fs.rmSync(nova);
  return { dir, file };
}

function preveriKonec(file, { dir }) {
  assert.equal(fs.existsSync(dnevnikObnove(file)), false, "dnevnik pobrisan");
  assert.equal(fs.existsSync(restoreFile(file)), false, "obnovi.db porabljena");
  assert.equal(fs.existsSync(`${file}-wal`), false, "ob novi bazi ni tuje -wal");
  assert.deepEqual(vrstice(file), ["nova"]);
  const saved = savedBeforeRestore(file);
  assert.equal(saved.length, 1);
  assert.deepEqual(vrstice(saved[0]), ["stara-v-datoteki", "stara-v-wal"], "prejšnja baza cela, z zapisom iz -wal");
  // Tretji zagon: nič več za narediti.
  assert.equal(applyPendingRestore(file, { log: quiet }), null);
  fs.rmSync(dir, { recursive: true, force: true });
}

test("obnova brez prekinitve: nova baza na mestu, prejšnja z -wal cela", () => {
  const s = pripravi();
  const r = applyPendingRestore(s.file, { log: quiet });
  assert.equal(r.restored, true);
  preveriKonec(s.file, s);
});

for (const k of KORAKI)
  test(`obnova, prekinjena po koraku »${k}«, se ob naslednjem zagonu dokonča (tudi po roku obnovi.db)`, () => {
    const s = pripravi();
    assert.throws(
      () =>
        applyPendingRestore(s.file, {
          log: quiet,
          _korak: (ime) => {
            if (ime === k) throw Object.assign(new Error("prekinitev"), { prekinitev: true });
          },
        }),
      /prekinitev/,
    );
    assert.ok(fs.existsSync(dnevnikObnove(s.file)), "dnevnik ostane");
    const r = applyPendingRestore(s.file, { log: quiet, now: new Date(Date.now() + URA2) });
    assert.equal(r.restored, true);
    assert.equal(r.nadaljevana, true);
    preveriKonec(s.file, s);
  });

// Pravi SIGKILL v drugem procesu (brez finally in brez ujetih napak) na stopnjah s premiki datotek.
for (const k of ["dnevnik", "shranjeno-", "shranjeno-wal", "sirote", "postavljeno", "faza-koncano"])
  test(`obnova, ubita s SIGKILL po koraku »${k}«, se dokonča`, () => {
    const s = pripravi();
    const r = spawnSync(
      process.execPath,
      [
        "--input-type=module",
        "-e",
        `const { applyPendingRestore } = await import(${JSON.stringify(KOPIJE)});
         applyPendingRestore(process.argv[1], { log: { info() {}, error() {} }, _korak: (i) => { if (i === process.argv[2]) process.kill(process.pid, "SIGKILL"); } });`,
        s.file,
        k,
      ],
      { encoding: "utf8" },
    );
    assert.equal(r.signal, "SIGKILL", r.stderr);
    assert.equal(applyPendingRestore(s.file, { log: quiet, now: new Date(Date.now() + URA2) }).restored, true);
    preveriKonec(s.file, s);
  });

test("obnovi.db izgine pred postavitvijo: prejšnja baza se vrne (z -wal), prazna ne nastane", () => {
  const s = pripravi();
  assert.throws(() =>
    applyPendingRestore(s.file, {
      log: quiet,
      _korak: (ime) => {
        if (ime === "faza-postavljam") throw new Error("prekinitev");
      },
    }),
  );
  assert.equal(fs.existsSync(s.file), false);
  fs.rmSync(restoreFile(s.file));
  const r = applyPendingRestore(s.file, { log: quiet });
  assert.deepEqual([r.restored, r.reason], [false, "kopija izginila"]);
  assert.deepEqual(vrstice(s.file), ["stara-v-datoteki", "stara-v-wal"]);
  assert.equal(fs.existsSync(dnevnikObnove(s.file)), false);
  fs.rmSync(s.dir, { recursive: true, force: true });
});

test("tuja -wal na mestu baze se pred novo bazo umakne (ne pobriše)", () => {
  const s = pripravi();
  assert.throws(() =>
    applyPendingRestore(s.file, {
      log: quiet,
      _korak: (ime) => {
        if (ime === "faza-postavljam") throw new Error("prekinitev");
      },
    }),
  );
  fs.writeFileSync(`${s.file}-wal`, "ostanek");
  assert.equal(applyPendingRestore(s.file, { log: quiet }).restored, true);
  assert.equal(fs.existsSync(`${s.file}-wal`), false);
  const sirote = fs.readdirSync(s.dir).filter((n) => n.includes("-sirota-wal-"));
  assert.equal(sirote.length, 1);
  assert.equal(fs.readFileSync(path.join(s.dir, sirote[0]), "utf8"), "ostanek");
  fs.rmSync(path.join(s.dir, sirote[0]));
  preveriKonec(s.file, s);
});

test("prekinjena obnova stare različice (baze ni, shranjena je, dnevnika ni): zagon se ustavi, prazne baze ni", () => {
  const s = pripravi();
  fs.rmSync(restoreFile(s.file));
  const saved = `${s.file}.pred-obnovo-2026-12-10T00-00-00-000Z`;
  for (const ext of ["-wal", "-shm", ""]) if (fs.existsSync(s.file + ext)) fs.renameSync(s.file + ext, saved + ext);
  assert.throws(() => applyPendingRestore(s.file, { log: quiet }), /ne ustvari prazne baze/);
  assert.equal(fs.existsSync(s.file), false, "baza ni ustvarjena");
  assert.deepEqual(vrstice(saved), ["stara-v-datoteki", "stara-v-wal"]);
  fs.rmSync(s.dir, { recursive: true, force: true });
});

test("pokvarjen dnevnik obnove ustavi zagon in ne premakne ničesar", () => {
  const s = pripravi();
  fs.writeFileSync(dnevnikObnove(s.file), "{pokvarjen");
  assert.throws(() => applyPendingRestore(s.file, { log: quiet }));
  fs.writeFileSync(dnevnikObnove(s.file), JSON.stringify({ faza: "shranjujem", saved: "/drugje/evklid.db.pred-obnovo-x" }));
  assert.throws(() => applyPendingRestore(s.file, { log: quiet }), /ni v mapi baze/);
  assert.ok(fs.existsSync(s.file) && fs.existsSync(`${s.file}-wal`) && fs.existsSync(restoreFile(s.file)));
  fs.rmSync(s.dir, { recursive: true, force: true });
});

test("stara različica, prekinjena po premiku -wal: -wal se vrne k bazi, potrjeni zapis ostane (tudi po roku)", () => {
  const s = pripravi();
  // Ime ima čas začetka obnove (stara različica: new Date() ob zagonu), torej po pripravi obnovi.db.
  const saved = `${s.file}.pred-obnovo-${new Date(fs.statSync(restoreFile(s.file)).mtimeMs + 1000).toISOString().replace(/[:.]/g, "-")}`;
  for (const ext of ["-wal", "-shm"]) fs.renameSync(s.file + ext, saved + ext);
  const r = applyPendingRestore(s.file, { log: quiet, now: new Date(Date.now() + URA2) });
  assert.equal(r.reason, "potekla");
  assert.deepEqual(vrstice(s.file), ["stara-v-datoteki", "stara-v-wal"]);
  fs.rmSync(s.dir, { recursive: true, force: true });
});

test("tuja -wal shranjene baze (baza po roku pobrisana, obnove ni) se ne premakne k živi bazi", () => {
  const s = pripravi();
  fs.rmSync(restoreFile(s.file));
  const saved = `${s.file}.pred-obnovo-2026-11-20T10-00-00-000Z`;
  for (const ext of ["-wal", "-shm"]) fs.renameSync(s.file + ext, saved + ext);
  assert.equal(applyPendingRestore(s.file, { log: quiet }), null);
  assert.ok(fs.existsSync(`${saved}-wal`) && !fs.existsSync(`${s.file}-wal`), "-wal ostane, kjer je");
  assert.deepEqual(vrstice(s.file), ["stara-v-datoteki"]);
  fs.rmSync(s.dir, { recursive: true, force: true });
});

test("pocistiStare pobriše -wal in -shm shranjene baze skupaj z bazo, ne prej in ne pozneje", () => {
  const s = pripravi();
  const saved = `${s.file}.pred-obnovo-2026-11-20T10-00-00-000Z`;
  fs.copyFileSync(s.file, saved);
  for (const ext of ["-wal", "-shm"]) fs.copyFileSync(s.file + ext, saved + ext);
  const now = Date.now();
  const star = (f, dni) => fs.utimesSync(f, new Date(now - dni * 864e5), new Date(now - dni * 864e5));
  star(saved, 13);
  star(`${saved}-wal`, 20);
  star(`${saved}-shm`, 20);
  pocistiStare(s.file, new Date(now));
  assert.ok(fs.existsSync(`${saved}-wal`) && fs.existsSync(`${saved}-shm`), "-wal ostane, dokler je baza");
  star(saved, 15);
  star(`${saved}-wal`, 13);
  pocistiStare(s.file, new Date(now));
  assert.deepEqual(
    fs.readdirSync(s.dir).filter((n) => n.includes("pred-obnovo")),
    [],
    "-wal ne ostane brez baze",
  );
  fs.rmSync(s.dir, { recursive: true, force: true });
});

test("stara različica, prekinjena po premiku baze, obnovi.db potekla: zagon se ustavi, obnovi.db ostane", () => {
  const s = pripravi();
  const saved = `${s.file}.pred-obnovo-2026-12-10T00-00-00-000Z`;
  for (const ext of ["-wal", "-shm", ""]) fs.renameSync(s.file + ext, saved + ext);
  assert.throws(() => applyPendingRestore(s.file, { log: quiet, now: new Date(Date.now() + URA2) }), /ne ustvari prazne baze/);
  assert.equal(fs.existsSync(s.file), false);
  assert.ok(fs.existsSync(restoreFile(s.file)), "obnovi.db ni preimenovana v .potekla");
  // Še veljavna obnovi.db pa jo dokonča.
  assert.equal(applyPendingRestore(s.file, { log: quiet }).restored, true);
  assert.deepEqual(vrstice(s.file), ["nova"]);
  fs.rmSync(s.dir, { recursive: true, force: true });
});

// Druga prekinitev med vračanjem prejšnje baze (obnovi.db je izginila): -wal ne sme ostati ločena od baze.
for (const k of ["faza-vracam", "vrnjeno-", "vrnjeno-wal", "vrnjeno-shm"])
  test(`vračanje prejšnje baze, prekinjeno po koraku »${k}«, se dokonča z -wal`, () => {
    const s = pripravi();
    const prekini = (ob) => (ime) => {
      if (ime === ob) throw Object.assign(new Error("prekinitev"), { prekinitev: true });
    };
    assert.throws(() => applyPendingRestore(s.file, { log: quiet, _korak: prekini("faza-postavljam") }));
    fs.rmSync(restoreFile(s.file));
    assert.throws(() => applyPendingRestore(s.file, { log: quiet, _korak: prekini(k) }));
    const r = applyPendingRestore(s.file, { log: quiet, now: new Date(Date.now() + URA2) });
    assert.deepEqual([r.restored, r.reason], [false, "kopija izginila"]);
    assert.deepEqual(vrstice(s.file), ["stara-v-datoteki", "stara-v-wal"]);
    assert.equal(fs.existsSync(dnevnikObnove(s.file)), false);
    assert.equal(applyPendingRestore(s.file, { log: quiet }), null, "naslednji zagon ne popravlja ničesar");
    assert.deepEqual(vrstice(s.file), ["stara-v-datoteki", "stara-v-wal"]);
    fs.rmSync(s.dir, { recursive: true, force: true });
  });

test("pokvarjena obnovi.db brez baze (prekinitev stare različice): zagon se ustavi, obnovi.db ostane", () => {
  const s = pripravi();
  const saved = `${s.file}.pred-obnovo-2026-12-10T00-00-00-000Z`;
  for (const ext of ["-wal", "-shm", ""]) fs.renameSync(s.file + ext, saved + ext);
  fs.writeFileSync(restoreFile(s.file), "ni baza");
  assert.throws(() => applyPendingRestore(s.file, { log: quiet }), /ne ustvari prazne baze/);
  assert.equal(fs.existsSync(s.file), false);
  fs.rmSync(s.dir, { recursive: true, force: true });
});
