// Preizkus obnove iz kopije (scripts/obnovi-kopijo.js --preveri in nočni preizkus, server/varnost/kopije-preveri.js).
// Lahek modul: uvaža samo kopije.js in crypto-polje.js (in vgrajene module), ker se naloži tudi v ločeni niti;
// zasebnost.js bi potegnil še učne načrte in ~110 MB pomnilnika (pregled PR #533).
import { Worker, isMainThread, workerData, parentPort } from "node:worker_threads";
import { DatabaseSync } from "node:sqlite";
import { checkFile } from "./kopije.js";
import { encryptionStats } from "./crypto-polje.js";

export const TABLES = ["parents", "students", "conversations", "messages", "events", "tasks"];
const MIN = 60 * 1000;

// Kršitve tujih ključev (PRAGMA foreign_key_check): [{ table, rowid, parent }]; tabele WITHOUT ROWID dajo rowid null.
const krsitveFk = (db) => db.prepare("PRAGMA foreign_key_check").all();
const kljuc = (r) => JSON.stringify([r.table, r.rowid, r.parent]);

/**
 * Kršitve v kopiji, ki jih v bazi ni. Z rowid: ista vrstica v bazi ni kršitev in še obstaja (vrstica, pobrisana po
 * kopiji, ni napaka kopije). Brez rowid (WITHOUT ROWID): vrstice se ne da poiskati, zato šteje presežek števila
 * kršitev v kopiji nad bazo za isti par tabela–starš. Meji te primerjave (sprejeto): sirota brez rowid, pobrisana v bazi
 * po kopiji, šteje kot nova (lažen alarm, varen); nova sirota v bazi lahko prikrije eno v kopiji (malo verjetno ob foreign_keys=ON).
 */
function noveKrsitve(copyRows, live) {
  const liveRows = krsitveFk(live);
  const vBazi = new Set(liveRows.map(kljuc));
  const nove = [];
  const brezRowid = new Map();
  for (const r of copyRows) {
    if (r.rowid === null || r.rowid === undefined) {
      const k = JSON.stringify([r.table, r.parent]);
      brezRowid.set(k, { table: r.table, kopija: (brezRowid.get(k)?.kopija ?? 0) + 1, baza: 0 });
      continue;
    }
    if (vBazi.has(kljuc(r))) continue;
    const obstaja = live.prepare(`SELECT 1 FROM "${String(r.table).replace(/"/g, '""')}" WHERE rowid = ?`).get(r.rowid);
    if (obstaja) nove.push(r.table);
  }
  for (const r of liveRows) {
    const g = brezRowid.get(JSON.stringify([r.table, r.parent]));
    if (g && (r.rowid === null || r.rowid === undefined)) g.baza++;
  }
  for (const g of brezRowid.values()) for (let i = g.baza; i < g.kopija; i++) nove.push(g.table);
  return nove;
}

/**
 * Preizkus obnove: kopija je cela, tuji ključi držijo, pogovori berljivi s sedanjim ključem, števila vrstic v
 * primerjavi z bazo. Kršitev tujega ključa v kopiji je napaka samo, če je v bazi ni (noveKrsitve); število vseh je v fk.
 */
export function verifyBackup(dbFile, backupFile) {
  const out = { file: backupFile, ok: true, notes: [], counts: {}, unreadable: 0, fk: { kopija: 0, novih: 0 } };
  const integrity = checkFile(backupFile);
  if (integrity !== "ok") return { ...out, ok: false, notes: [`kopija ni cela: ${integrity}`] };
  const live = new DatabaseSync(dbFile, { readOnly: true });
  const copy = new DatabaseSync(backupFile, { readOnly: true });
  try {
    const names = (db) => new Set(db.prepare("SELECT name FROM sqlite_master WHERE type = 'table'").all().map((r) => r.name));
    const liveTables = names(live);
    const copyTables = names(copy);
    const missing = [...liveTables].filter((t) => !copyTables.has(t));
    // Tabela, ki jo je dodala novejša različica po kopiji, se ob zagonu ustvari sama.
    if (missing.length) out.notes.push(`tabele, ki jih kopija še nima (nastanejo ob zagonu): ${missing.join(", ")}`);
    for (const t of TABLES.filter((x) => liveTables.has(x) && copyTables.has(x))) {
      const n = (db) => db.prepare(`SELECT COUNT(*) AS n FROM "${t}"`).get().n;
      out.counts[t] = { kopija: n(copy), baza: n(live) };
    }
    const fkKopija = krsitveFk(copy);
    out.fk.kopija = fkKopija.length;
    if (fkKopija.length) {
      const nove = noveKrsitve(fkKopija, live);
      out.fk.novih = nove.length;
      if (nove.length) {
        out.ok = false;
        out.notes.push(`${nove.length} vrstic v kopiji kaže na manjkajoče vrstice (tuji ključi; tabele: ${[...new Set(nove)].join(", ")})`);
      }
    }
    if (!Object.keys(out.counts).length) {
      out.ok = false;
      out.notes.push("v kopiji ni nobene od glavnih tabel");
    }
    // Šifrirani pogovori: s sedanjim EVKLID_DATA_KEY (in EVKLID_DATA_KEYS_OLD) jih je treba znati prebrati.
    out.unreadable = encryptionStats(copy).reduce((a, s) => a + s.unreadable, 0);
    if (out.unreadable) {
      out.ok = false;
      out.notes.push(`${out.unreadable} šifriranih vrstic se s sedanjim ključem ne da prebrati (EVKLID_DATA_KEY, docs/varnost-podatkov.md)`);
    }
  } finally {
    live.close();
    copy.close();
  }
  return out;
}

// V niti: preizkus in samo { ok, notes } nazaj (brez vsebine vrstic). Okolje (ključi) je kopija okolja strežnika.
if (!isMainThread && workerData?.kopijePreizkus) {
  const { dbFile, backupFile } = workerData.kopijePreizkus;
  try {
    const r = verifyBackup(dbFile, backupFile);
    parentPort.postMessage({ ok: r.ok, notes: r.notes });
  } catch (e) {
    parentPort.postMessage({ ok: false, notes: [`preizkus obnove ni uspel: ${e.message}`] });
  }
}

/**
 * verifyBackup v ločeni niti (glavna nit vmes streže zahtevam; integrity_check in branje vseh šifriranih vrstic
 * trajata pri večji bazi sekunde). Kopica niti je omejena na 64 MB. Vrne { ok, notes }.
 */
export function verifyInWorker(dbFile, backupFile, { timeoutMs = 15 * MIN } = {}) {
  return new Promise((resolve) => {
    let done = false;
    let timer = null;
    const finish = (r) => {
      if (done) return;
      done = true;
      clearTimeout(timer);
      resolve(r);
    };
    let w;
    try {
      w = new Worker(new URL(import.meta.url), {
        workerData: { kopijePreizkus: { dbFile, backupFile } },
        // node:sqlite je še »experimental«: opozorilo ob vsakem zagonu niti ne sodi v dnevnik.
        execArgv: ["--disable-warning=ExperimentalWarning"], // zastavice strežnika (npr. --env-file) niti niso dovoljene
        resourceLimits: { maxOldGenerationSizeMb: 64, maxYoungGenerationSizeMb: 16 },
      });
    } catch (e) {
      return finish({ ok: false, notes: [`preizkus obnove ni uspel: ${e.message}`] });
    }
    timer = setTimeout(() => {
      finish({ ok: false, notes: [`preizkus obnove je trajal predolgo (več kot ${Math.round(timeoutMs / MIN) || "<1"} min)`] });
      w.terminate();
    }, timeoutMs);
    timer.unref?.();
    w.once("message", (m) => finish(m));
    w.once("error", (e) => finish({ ok: false, notes: [`preizkus obnove ni uspel: ${e.message}`] }));
    w.once("exit", (code) => finish({ ok: false, notes: [`preizkus obnove se je končal brez rezultata (koda ${code})`] }));
  });
}
