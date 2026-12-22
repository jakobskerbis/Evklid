// DATA-003: skupna pomoč za transakcije (server/jedro/transakcija.js) in atomičen addMessage.
import { test } from "node:test";
import assert from "node:assert/strict";
import { DatabaseSync } from "node:sqlite";
import { transakcija } from "../../server/jedro/transakcija.js";
import { openDb } from "../../server/db.js";

const nova = () => {
  const db = new DatabaseSync(":memory:");
  db.exec("CREATE TABLE t (v INTEGER)");
  return db;
};
const vrednosti = (db) => db.prepare("SELECT v FROM t ORDER BY v").all().map((r) => r.v);

test("uspeh: COMMIT in vrnjena vrednost", () => {
  const db = nova();
  const r = transakcija(db, () => {
    db.prepare("INSERT INTO t VALUES (1)").run();
    return 42;
  });
  assert.equal(r, 42);
  assert.deepEqual(vrednosti(db), [1]);
  assert.equal(db.isTransaction, false);
});

test("izjema: ROLLBACK celote, izjema gre naprej", () => {
  const db = nova();
  assert.throws(
    () =>
      transakcija(db, () => {
        db.prepare("INSERT INTO t VALUES (1)").run();
        throw new Error("padec");
      }),
    /padec/,
  );
  assert.deepEqual(vrednosti(db), []);
  assert.equal(db.isTransaction, false);
});

test("gnezdenje: notranji padec razveljavi samo svoj del, zunanja transakcija se potrdi", () => {
  const db = nova();
  transakcija(db, () => {
    db.prepare("INSERT INTO t VALUES (1)").run();
    assert.throws(() =>
      transakcija(db, () => {
        db.prepare("INSERT INTO t VALUES (2)").run();
        throw new Error("notranji");
      }),
    );
    transakcija(db, () => db.prepare("INSERT INTO t VALUES (3)").run());
  });
  assert.deepEqual(vrednosti(db), [1, 3]);
  assert.equal(db.isTransaction, false);
});

test("gnezdenje v golem BEGIN IMMEDIATE (obstoječa mesta v kodi) ne vrže »transaction within a transaction«", () => {
  const db = nova();
  db.exec("BEGIN IMMEDIATE");
  transakcija(db, () => db.prepare("INSERT INTO t VALUES (1)").run());
  assert.equal(db.isTransaction, true, "zunanja transakcija ostane odprta");
  db.exec("ROLLBACK");
  assert.deepEqual(vrednosti(db), [], "zunanji ROLLBACK razveljavi tudi notranji del");
});

test("asinhrona funkcija je zavrnjena, preden se karkoli zapiše", () => {
  const db = nova();
  assert.throws(
    () =>
      transakcija(db, async () => {
        db.prepare("INSERT INTO t VALUES (1)").run();
      }),
    /sinhrona/,
  );
  assert.deepEqual(vrednosti(db), []);
  assert.equal(db.isTransaction, false);
});

test("navadna funkcija, ki vrne obljubo: sinhroni del razveljavljen, napaka javljena", () => {
  const db = nova();
  assert.throws(
    () =>
      transakcija(db, () => {
        db.prepare("INSERT INTO t VALUES (1)").run();
        return Promise.reject(new Error("pozneje"));
      }),
    /sinhrona/,
  );
  assert.deepEqual(vrednosti(db), []);
  assert.equal(db.isTransaction, false);
});

test("razveljavi: rezultat z napako razveljavi spremembe brez izjeme (vzorec »ROLLBACK ob r.error«)", () => {
  const db = nova();
  const r = transakcija(
    db,
    () => {
      db.prepare("INSERT INTO t VALUES (1)").run();
      return { error: "meja presežena" };
    },
    { razveljavi: (x) => !!x.error },
  );
  assert.deepEqual(r, { error: "meja presežena" });
  assert.deepEqual(vrednosti(db), []);
  assert.equal(db.isTransaction, false);
});

test("COMMIT, ki pade (odloženi tuji ključ), pusti bazo brez odprte transakcije", () => {
  const db = new DatabaseSync(":memory:");
  db.exec(`PRAGMA foreign_keys = ON;
    CREATE TABLE p (id INTEGER PRIMARY KEY);
    CREATE TABLE c (pid INTEGER REFERENCES p(id) DEFERRABLE INITIALLY DEFERRED);`);
  assert.throws(() => transakcija(db, () => db.prepare("INSERT INTO c VALUES (99)").run()), /FOREIGN KEY/);
  assert.equal(db.isTransaction, false);
  assert.equal(db.prepare("SELECT COUNT(*) AS n FROM c").get().n, 0);
  // Baza je po padcu uporabna za naslednjo transakcijo.
  transakcija(db, () => db.prepare("INSERT INTO p VALUES (1)").run());
  assert.equal(db.prepare("SELECT COUNT(*) AS n FROM p").get().n, 1);
});

test("addMessage: padec pri posodobitvi časa pogovora ne pusti sporočila (DATA-003)", () => {
  const store = openDb(":memory:");
  const s = store.createStudent("Ana");
  const c = store.createConversation(s.id);
  const prej = store.touchConversation;
  store.touchConversation = () => {
    throw new Error("disk poln");
  };
  assert.throws(() => store.addMessage(c.id, "user", [{ type: "text", text: "x" }], "x"), /disk poln/);
  store.touchConversation = prej;
  assert.equal(store.hasMessages(c.id), false, "sporočilo brez posodobljenega pogovora ne ostane");
  assert.equal(store.db.isTransaction, false);
});

test("addMessage: sporočilo in čas pogovora se zapišeta skupaj, tudi znotraj zunanje transakcije", () => {
  const store = openDb(":memory:");
  const s = store.createStudent("Ana");
  const c = store.createConversation(s.id);
  store.db.prepare("UPDATE conversations SET updated_at = '2000-01-01 00:00:00' WHERE id = ?").run(c.id);
  const id = transakcija(store.db, () => store.addMessage(c.id, "user", [{ type: "text", text: "živjo" }], "živjo"));
  assert.ok(id > 0);
  assert.equal(store.listMessages(c.id).length, 1);
  assert.notEqual(store.getConversation(c.id).updated_at, "2000-01-01 00:00:00");
});

test("razveljavi, ki vrže: transakcija se zapre, napaka gre naprej (pregled #1440)", () => {
  const db = nova();
  assert.throws(
    () =>
      transakcija(db, () => {
        db.prepare("INSERT INTO t VALUES (1)").run();
        return null;
      }, { razveljavi: (x) => x.error }),
    TypeError,
  );
  assert.equal(db.isTransaction, false);
  assert.deepEqual(vrednosti(db), []);
  transakcija(db, () => db.prepare("INSERT INTO t VALUES (2)").run());
  assert.deepEqual(vrednosti(db), [2], "naslednja transakcija se res potrdi");
});

test("gnezdena napaka, ki razveljavi celo transakcijo (RAISE(ROLLBACK)): javi se prvotna napaka (pregled #1440)", () => {
  const db = nova();
  db.exec("CREATE TRIGGER t_ne BEFORE INSERT ON t WHEN NEW.v = 13 BEGIN SELECT RAISE(ROLLBACK, 'prvotna-napaka'); END");
  assert.throws(
    () =>
      transakcija(db, () => {
        db.prepare("INSERT INTO t VALUES (1)").run();
        transakcija(db, () => db.prepare("INSERT INTO t VALUES (13)").run());
      }),
    /prvotna-napaka/,
  );
  assert.equal(db.isTransaction, false);
  assert.deepEqual(vrednosti(db), []);
});

test("thenable brez .catch: razveljavljeno in javljeno kot asinhrona funkcija (pregled #1440)", () => {
  const db = nova();
  assert.throws(
    () =>
      transakcija(db, () => {
        db.prepare("INSERT INTO t VALUES (1)").run();
        return { then() {} };
      }),
    /sinhrona/,
  );
  assert.equal(db.isTransaction, false);
  assert.deepEqual(vrednosti(db), []);
});

test("baza brez isTransaction (Node pred 22.16): glasna napaka, nič zapisano (pregled #1440)", () => {
  const db = nova();
  const lazna = { exec: (s) => db.exec(s), prepare: (s) => db.prepare(s) };
  assert.throws(() => transakcija(lazna, () => db.prepare("INSERT INTO t VALUES (1)").run()), /22\.16/);
  assert.deepEqual(vrednosti(db), []);
});
