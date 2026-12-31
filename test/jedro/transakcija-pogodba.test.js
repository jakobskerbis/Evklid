// REV-SRV-003: pogodba sinhronega izvajanja pomoči server/jedro/transakcija.js in napake njenih lastnih ukazov
// (SAVEPOINT, RELEASE, COMMIT, ROLLBACK), asinhroni predikati, pisanja po zavrnitvi, vsa mesta uporabe.
// REV-SRV-004: najnižja različica Node iz package.json in preverjanje ob zagonu (server/proces/razlicica-node.js).
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { spawnSync } from "node:child_process";
import { DatabaseSync } from "node:sqlite";
import { transakcija } from "../../server/jedro/transakcija.js";
import { najnizjaIzEngines, zadosca, preveriNode } from "../../server/proces/razlicica-node.js";

const ROOT = path.resolve(import.meta.dirname, "..", "..");

function baza() {
  const db = new DatabaseSync(":memory:");
  db.exec("CREATE TABLE t (x INTEGER)");
  const vrstice = () => db.prepare("SELECT x FROM t ORDER BY x").all().map((r) => r.x);
  const vpisi = (x) => db.prepare("INSERT INTO t VALUES (?)").run(x);
  return { db, vrstice, vpisi };
}

// Ovoj baze, ki ob izbranem ukazu vrže (simulirana napaka ukaza same pomoči), drugo preda pravi bazi.
function ovoj(db, padec) {
  return {
    get isTransaction() {
      return db.isTransaction;
    },
    prepare: (sql) => db.prepare(sql),
    exec(sql) {
      if (padec(sql)) throw Object.assign(new Error(`simulirana napaka: ${sql}`), { code: "ERR_SQLITE_ERROR" });
      return db.exec(sql);
    },
  };
}

test("razveljavi, ki vrne obljubo: ni tihe razveljavitve, ampak TypeError in nič zapisano", () => {
  const { db, vrstice, vpisi } = baza();
  // Prej: obljuba je »resnična«, zato je pomoč VEDNO razveljavila in vrnila brez napake (izguba podatkov brez sledi).
  assert.throws(() => transakcija(db, () => vpisi(1), { razveljavi: () => Promise.resolve(false) }), /razveljavi mora biti sinhrona/);
  assert.deepEqual(vrstice(), []);
  assert.equal(db.isTransaction, false);
});

test("asinhron predikat razveljavi je zavrnjen, preden se karkoli zapiše", () => {
  const { db, vrstice, vpisi } = baza();
  let klicana = false;
  assert.throws(
    () =>
      transakcija(db, () => ((klicana = true), vpisi(1)), {
        razveljavi: async () => false,
      }),
    /razveljavi mora biti sinhrona/,
  );
  assert.equal(klicana, false);
  assert.deepEqual(vrstice(), []);
  assert.equal(db.isTransaction, false);
});

test("generator (sinhron ali asinhron) kot fn je zavrnjen: telo se sploh ne bi izvedlo", () => {
  const { db, vrstice, vpisi } = baza();
  assert.throws(() => transakcija(db, function* () { vpisi(1); }), /mora biti sinhrona/);
  assert.throws(() => transakcija(db, async function* () { vpisi(1); }), /mora biti sinhrona/);
  assert.deepEqual(vrstice(), []);
});

test("obljuba iz navadne funkcije: sinhroni del razveljavljen, poznejše pisanje se NE prekliče (zunaj transakcije)", async () => {
  const { db, vrstice, vpisi } = baza();
  assert.throws(
    () =>
      transakcija(db, () => {
        vpisi(1);
        return Promise.resolve().then(() => vpisi(2)); // že začeto asinhrono delo
      }),
    /mora biti sinhrona/,
  );
  assert.deepEqual(vrstice(), [], "sinhroni del je razveljavljen");
  await new Promise((r) => setImmediate(r));
  // Dokumentirano vedenje: zavrnitev ne prekliče začetega dela; njegovo pisanje pristane brez transakcije.
  assert.deepEqual(vrstice(), [2]);
  assert.equal(db.isTransaction, false);
});

test("ROLLBACK, ki pade: prvotna napaka gre naprej, napaka razveljavitve je zraven", () => {
  const { db, vpisi } = baza();
  const o = ovoj(db, (sql) => sql === "ROLLBACK");
  let ujeta;
  try {
    transakcija(o, () => {
      vpisi(1);
      throw new Error("prvotna");
    });
  } catch (e) {
    ujeta = e;
  }
  assert.equal(ujeta?.message, "prvotna");
  assert.match(ujeta.napakaRazveljavitve?.message || "", /simulirana napaka: ROLLBACK/);
  assert.equal(db.isTransaction, true, "klicatelj vidi, da je povezava še v transakciji");
  db.exec("ROLLBACK");
});

test("ROLLBACK pade enkrat: drugi poskus razveljavi, povezava ni več v transakciji (nadaljnja pisanja niso vgnezdena)", () => {
  const { db, vrstice, vpisi } = baza();
  let padcev = 0;
  const o = ovoj(db, (sql) => sql === "ROLLBACK" && padcev++ === 0);
  assert.throws(
    () =>
      transakcija(o, () => {
        vpisi(1);
        throw new Error("prvotna");
      }),
    (e) => e.message === "prvotna" && e.napakaRazveljavitve === undefined,
  );
  assert.equal(padcev, 2, "drugi poskus je bil");
  assert.equal(db.isTransaction, false);
  assert.deepEqual(vrstice(), []);
  transakcija(o, () => vpisi(2));
  assert.deepEqual(vrstice(), [2], "naslednja transakcija se potrdi");
});

test("zamrznjena napaka in ROLLBACK, ki pade: gre naprej prvotna napaka, ne napaka dodajanja polja", () => {
  const { db } = baza();
  const o = ovoj(db, (sql) => sql === "ROLLBACK");
  const zamrznjena = Object.freeze(new Error("zamrznjena"));
  assert.throws(
    () =>
      transakcija(o, () => {
        throw zamrznjena;
      }),
    (e) => e === zamrznjena,
  );
  db.exec("ROLLBACK");
});

test("SAVEPOINT, ki pade: fn se ne izvede, zunanja transakcija ostane in se potrdi", () => {
  const { db, vrstice, vpisi } = baza();
  const o = ovoj(db, (sql) => sql.startsWith("SAVEPOINT"));
  let notranja = false;
  transakcija(db, () => {
    vpisi(1);
    assert.throws(() => transakcija(o, () => ((notranja = true), vpisi(2))), /SAVEPOINT/);
    vpisi(3);
  });
  assert.equal(notranja, false);
  assert.deepEqual(vrstice(), [1, 3]);
});

test("RELEASE, ki pade: notranji del razveljavljen, zunanja transakcija teče naprej", () => {
  const { db, vrstice, vpisi } = baza();
  let enkrat = true;
  const o = ovoj(db, (sql) => sql.startsWith("RELEASE") && enkrat && !(enkrat = false));
  transakcija(db, () => {
    vpisi(1);
    assert.throws(() => transakcija(o, () => vpisi(2)), /RELEASE/);
    assert.equal(db.isTransaction, true);
    vpisi(3);
  });
  assert.deepEqual(vrstice(), [1, 3]);
});

test("BEGIN, ki pade (zasedena baza drugega procesa): fn se ne izvede, nič odprtega", () => {
  const { db, vrstice, vpisi } = baza();
  const o = ovoj(db, (sql) => sql.startsWith("BEGIN"));
  let klicana = false;
  assert.throws(() => transakcija(o, () => ((klicana = true), vpisi(1))), /BEGIN/);
  assert.equal(klicana, false);
  assert.equal(db.isTransaction, false);
  assert.deepEqual(vrstice(), []);
});

test("SQLite sam razveljavi celo transakcijo (RAISE(ROLLBACK)) na vrhnji ravni: javi se prvotna napaka", () => {
  const { db, vrstice, vpisi } = baza();
  db.exec("CREATE TRIGGER ne BEFORE INSERT ON t WHEN NEW.x = 9 BEGIN SELECT RAISE(ROLLBACK, 'devet ni dovoljeno'); END");
  assert.throws(
    () =>
      transakcija(db, () => {
        vpisi(1);
        vpisi(9);
      }),
    /devet ni dovoljeno/,
  );
  assert.equal(db.isTransaction, false);
  assert.deepEqual(vrstice(), []);
});

test("vsa mesta uporabe v server/ podajo sinhrono funkcijo (brez async in brez await v telesu)", () => {
  const najdeno = [];
  const hodi = (d) => {
    for (const e of fs.readdirSync(d, { withFileTypes: true })) {
      const p = path.join(d, e.name);
      if (e.isDirectory()) hodi(p);
      else if (e.name.endsWith(".js") && !p.endsWith("university-extra.js")) {
        const src = fs.readFileSync(p, "utf8");
        if (!/from "[./]*(?:jedro\/)?transakcija\.js"/.test(src)) continue;
        for (const m of src.matchAll(/\btransakcija\(\s*[\w.]+\s*,\s*(async\b)?/g)) najdeno.push({ datoteka: path.relative(ROOT, p), async: !!m[1] });
      }
    }
  };
  hodi(path.join(ROOT, "server"));
  assert.ok(najdeno.length >= 3, JSON.stringify(najdeno));
  assert.deepEqual(najdeno.filter((n) => n.async), []);
});

test("REV-SRV-004: najnižja različica iz package.json pokrije API-je, ki jih strežnik uporablja", () => {
  const pkg = JSON.parse(fs.readFileSync(path.join(ROOT, "package.json"), "utf8"));
  const najnizja = najnizjaIzEngines(pkg.engines.node);
  // DatabaseSync.isTransaction (transakcija.js) je v Node od 22.16.0.
  assert.ok(zadosca("22.16.0", najnizja) && !zadosca("22.15.1", najnizja), `engines ${pkg.engines.node}`);
  const lock = JSON.parse(fs.readFileSync(path.join(ROOT, "package-lock.json"), "utf8"));
  assert.equal(lock.packages[""].engines.node, pkg.engines.node, "package-lock.json enak kot package.json");
  assert.match(fs.readFileSync(path.join(ROOT, "README.md"), "utf8"), new RegExp(`Node\\.js ${najnizja[0]}\\.${najnizja[1]}\\b`));
});

test("REV-SRV-004: primerjava različic in zapis engines", () => {
  assert.deepEqual(najnizjaIzEngines(">=22.16.0"), [22, 16, 0]);
  assert.deepEqual(najnizjaIzEngines(">=22.16"), [22, 16, 0]);
  assert.throws(() => najnizjaIzEngines("^22"), /oblike/);
  assert.equal(zadosca("v22.16.0", [22, 16, 0]), true);
  assert.equal(zadosca("22.15.9", [22, 16, 0]), false);
  assert.equal(zadosca("24.0.0", [22, 16, 0]), true);
  assert.equal(zadosca("22.100.0", [22, 16, 0]), true, "številčno, ne po abecedi");
  assert.equal(preveriNode({ razlicica: "22.16.0", engines: ">=22.16.0" }), null);
  assert.match(preveriNode({ razlicica: "22.15.1", engines: ">=22.16.0" }), /prestar: potreben je 22\.16\.0/);
});

test("REV-SRV-004: strežnik na prestarem Node se ustavi s kodo 1 in jasnim sporočilom, preden naloži bazo", () => {
  // Isti modul kot ob zagonu, z navidezno prestaro različico (pravega starega Node v CI ni).
  const r = spawnSync(process.execPath, ["--input-type=module", "-e", `Object.defineProperty(process.versions, "node", { value: "22.15.1" }); await import(${JSON.stringify(new URL("../../server/proces/preveri-node.js", import.meta.url).href)}); console.log("NAPREJ");`], { encoding: "utf8" });
  assert.equal(r.status, 1, r.stderr);
  assert.match(r.stderr, /Node\.js 22\.15\.1 je prestar/);
  assert.doesNotMatch(r.stdout, /NAPREJ/);
  const src = fs.readFileSync(path.join(ROOT, "server/index.js"), "utf8");
  assert.ok(src.indexOf('import "./proces/preveri-node.js"') < src.indexOf("import "+'"./env.js"'), "preverjanje je prvi uvoz");
  assert.match(src.split("\n").find((l) => l.startsWith("import ")), /proces\/preveri-node\.js/);
});
