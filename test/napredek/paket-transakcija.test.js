// Paket vaj brez povezave (Progress.offlinePack): vsa pisanja v eni transakciji (skalabilnost, scripts/meritve/meri-razred.mjs),
// paket in meja paketov na dan kot prej.
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { Progress, RULES } from "../../server/napredek/progress.js";

test("offlinePack: vsaka izdana naloga zapisana znotraj transakcije, po klicu ni odprte transakcije", () => {
  const store = openDb(":memory:");
  const p = new Progress(store);
  const s = store.createStudent("Ana");
  const db = store.db;
  const izven = [];
  const prepare = db.prepare;
  db.prepare = function (sql, ...r) {
    const st = prepare.call(this, sql, ...r);
    if (/^\s*(INSERT|DELETE)/i.test(sql)) {
      const run = st.run.bind(st);
      st.run = (...a) => {
        if (!db.isTransaction) izven.push(sql.slice(0, 40));
        return run(...a);
      };
    }
    return st;
  };
  try {
    const pack = p.offlinePack(s.id, "MAT-OS-8");
    assert.ok(pack && !pack.limited);
    const n = Object.values(pack.tasks).reduce((a, t) => a + t.length, 0);
    assert.ok(n > 0, "paket ima naloge");
    assert.equal(db.prepare("SELECT COUNT(*) AS n FROM offline_issued WHERE student_id = ?").get(s.id).n, n);
    assert.deepEqual(izven, [], "nobeno pisanje paketa ni zunaj transakcije");
    assert.equal(db.isTransaction, false);
  } finally {
    db.prepare = prepare;
  }
});

test("offlinePack: meja paketov na dan ostane", () => {
  const store = openDb(":memory:");
  const p = new Progress(store);
  const s = store.createStudent("Bor");
  for (let i = 0; i < RULES.offlinePacksPerDay; i++) assert.ok(!p.offlinePack(s.id, "MAT-OS-8").limited);
  assert.deepEqual(p.offlinePack(s.id, "MAT-OS-8"), { limited: true });
  assert.equal(store.db.isTransaction, false);
});
