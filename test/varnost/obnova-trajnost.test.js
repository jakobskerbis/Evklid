// REV-SRV-005 (trajnost dnevnika obnove: fsync, vrstni red, poln disk, dovoljenja, zaporedne prekinitve) in
// REV-SRV-008 (čiščenje pred obnovo nikoli ne pobriše edine obnovljive baze; nedvoumno stanje ali varna ustavitev).
// server/varnost/kopije.js. Samo sintetične baze v začasni mapi, napake simulirane.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { DatabaseSync } from "node:sqlite";
import { applyPendingRestore, restoreFile, savedBeforeRestore, dnevnikObnove, pocistiStare, fsyncNiPodprt } from "../../server/varnost/kopije.js";

const tih = { info() {}, error() {}, warn() {} };
const DAN = 864e5;
const KORAKI = ["dnevnik", "shranjeno-", "shranjeno-wal", "shranjeno-shm", "faza-postavljam", "sirote", "postavljeno", "faza-koncano", "brez-fotografij"];

const vrstice = (file) => {
  const db = new DatabaseSync(file, { readOnly: true });
  try {
    return db.prepare("SELECT x FROM t ORDER BY rowid").all().map((r) => r.x);
  } finally {
    db.close();
  }
};

function novaBaza(file, x) {
  const d = new DatabaseSync(file);
  d.exec(`PRAGMA journal_mode=WAL; CREATE TABLE t (x TEXT); INSERT INTO t VALUES ('${x}');`);
  d.close();
}

// Stara baza (z -wal in -shm iz odprte povezave) in pripravljena obnovi.db.
function pripravi() {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-trajnost-"));
  const file = path.join(dir, "evklid.db");
  novaBaza(file, "stara");
  const zadrzi = new DatabaseSync(file); // -wal in -shm obstajata
  zadrzi.exec("PRAGMA wal_autocheckpoint=0; INSERT INTO t VALUES ('stara-wal')");
  fs.copyFileSync(file, `${file}.kopija`);
  for (const ext of ["-wal", "-shm"]) fs.copyFileSync(file + ext, `${file}.kopija${ext}`);
  zadrzi.close(); // zapiranje bi pobrisalo -wal: obnovimo posnetek stanja »proces je bil ubit«
  for (const ext of ["", "-wal", "-shm"]) fs.renameSync(`${file}.kopija${ext}`, file + ext);
  const vir = path.join(dir, "vir.db");
  novaBaza(vir, "nova");
  const d = new DatabaseSync(vir);
  d.exec(`VACUUM INTO '${restoreFile(file).replace(/'/g, "''")}'`);
  d.close();
  for (const ext of ["", "-wal", "-shm"]) fs.rmSync(vir + ext, { force: true });
  return { dir, file, pocisti: () => fs.rmSync(dir, { recursive: true, force: true }) };
}

function koncnoStanje(file) {
  assert.equal(fs.existsSync(dnevnikObnove(file)), false, "dnevnik pobrisan");
  assert.equal(fs.existsSync(restoreFile(file)), false, "obnovi.db porabljena");
  assert.deepEqual(vrstice(file), ["nova"]);
  const s = savedBeforeRestore(file);
  assert.equal(s.length, 1);
  assert.deepEqual(vrstice(s[0]), ["stara", "stara-wal"], "prejšnja baza cela, z zapisom iz -wal");
}

// Začasna zamenjava funkcije modula fs (kopije.js kliče fs.<ime> ob vsakem klicu).
function zamenjaj(ime, fn) {
  const prej = fs[ime];
  fs[ime] = fn(prej);
  return () => (fs[ime] = prej);
}
const napaka = (code) => Object.assign(new Error(`simulirano ${code}`), { code });

test("REV-SRV-008: edina obnovljiva baza je stara shranjena baza (baze ni): ni pobrisana, zagon se ustavi", () => {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-trajnost-"));
  const file = path.join(dir, "evklid.db");
  const saved = `${file}.pred-obnovo-2026-11-01T00-00-00-000Z`;
  novaBaza(saved, "edina");
  const star = new Date(Date.now() - 30 * DAN);
  fs.utimesSync(saved, star, star);
  assert.throws(() => applyPendingRestore(file, { log: tih }), /ne ustvari prazne baze/);
  assert.deepEqual(vrstice(saved), ["edina"], "shranjena baza ostane");
  assert.equal(fs.existsSync(file), false);
  // Tudi neposreden klic čiščenja (vsako uro ob kopiji, dnevno v zasebnost.js) je ne pobriše, dokler baze ni.
  assert.equal(pocistiStare(file), 0);
  assert.ok(fs.existsSync(saved));
  fs.rmSync(dir, { recursive: true, force: true });
});

test("REV-SRV-008: med nedokončano obnovo (dnevnik) čiščenje ne pobriše stare shranjene baze z -wal", () => {
  const s = pripravi();
  assert.throws(() => applyPendingRestore(s.file, { log: tih, _korak: (k) => k === "faza-postavljam" && (() => { throw new Error("prekinitev"); })() }));
  const [saved] = savedBeforeRestore(s.file);
  const star = new Date(Date.now() - 60 * DAN);
  for (const ext of ["", "-wal", "-shm"]) if (fs.existsSync(saved + ext)) fs.utimesSync(saved + ext, star, star);
  assert.equal(pocistiStare(s.file), 0, "dnevnik obstaja: nič se ne briše");
  assert.ok(fs.existsSync(saved) && fs.existsSync(`${saved}-wal`));
  assert.equal(applyPendingRestore(s.file, { log: tih }).restored, true);
  koncnoStanje(s.file);
  s.pocisti();
});

test("REV-SRV-008: po obnovi rok hrambe shranjene baze teče od obnove (stara baza, ki je dolgo ni nihče pisal, ostane)", () => {
  const s = pripravi();
  const star = new Date(Date.now() - 60 * DAN);
  for (const ext of ["", "-wal", "-shm"]) fs.utimesSync(s.file + ext, star, star);
  assert.equal(applyPendingRestore(s.file, { log: tih }).restored, true);
  assert.equal(pocistiStare(s.file), 0, "takoj po obnovi ni nič za pobrisati");
  koncnoStanje(s.file);
  // Po roku (14 dni od obnove) se pobriše, -wal skupaj z bazo.
  assert.equal(pocistiStare(s.file, new Date(Date.now() + 15 * DAN)), 1);
  assert.deepEqual(savedBeforeRestore(s.file), []);
  assert.equal(fs.readdirSync(s.dir).filter((n) => n.includes("pred-obnovo")).length, 0);
  s.pocisti();
});

test("REV-SRV-008: dnevnik »koncano« ali »vracam«, baze pa ni: zagon se ustavi vsakič, dnevnik ostane", () => {
  for (const faza of ["koncano", "vracam", "postavljam"]) {
    const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-trajnost-"));
    const file = path.join(dir, "evklid.db");
    fs.writeFileSync(dnevnikObnove(file), JSON.stringify({ v: 1, faza, saved: `${file}.pred-obnovo-x` }));
    for (let i = 0; i < 2; i++) assert.throws(() => applyPendingRestore(file, { log: tih }), /brez baze/, faza);
    assert.ok(fs.existsSync(dnevnikObnove(file)), "dnevnik ostane za naslednji zagon");
    assert.equal(fs.existsSync(file), false);
    fs.rmSync(dir, { recursive: true, force: true });
  }
});

test("REV-SRV-008: -wal ali -shm brez baze: zagon se ustavi, datoteka ostane nedotaknjena; svež začetek (nič) ne ustavi", () => {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-trajnost-"));
  const file = path.join(dir, "evklid.db");
  assert.equal(applyPendingRestore(file, { log: tih }), null, "nova namestitev: nič ni, zagon gre naprej");
  const vsebina = "potrjeni zapisi ".repeat(10); // več kot glava WAL (32 B)
  fs.writeFileSync(`${file}-wal`, vsebina);
  assert.throws(() => applyPendingRestore(file, { log: tih }), /ostala brez baze/);
  assert.equal(fs.readFileSync(`${file}-wal`, "utf8"), vsebina);
  fs.rmSync(dir, { recursive: true, force: true });
});

test("REV-SRV-008: -wal s podatki brez baze in potekla ali pokvarjena obnovi.db: zagon se ustavi, -wal ostane", () => {
  for (const vrsta of ["potekla", "pokvarjena"]) {
    const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-trajnost-"));
    const file = path.join(dir, "evklid.db");
    const vsebina = "x".repeat(4096);
    fs.writeFileSync(`${file}-wal`, vsebina);
    if (vrsta === "pokvarjena") fs.writeFileSync(restoreFile(file), "to ni baza");
    else {
      novaBaza(restoreFile(file), "nova");
      for (const ext of ["-wal", "-shm"]) fs.rmSync(restoreFile(file) + ext, { force: true });
      const star = new Date(Date.now() - 3 * 3600e3);
      fs.utimesSync(restoreFile(file), star, star);
    }
    assert.throws(() => applyPendingRestore(file, { log: tih }), /ostala brez baze/, vrsta);
    assert.equal(fs.readFileSync(`${file}-wal`, "utf8"), vsebina, vrsta);
    assert.equal(fs.existsSync(file), false);
    fs.rmSync(dir, { recursive: true, force: true });
  }
});

test("REV-SRV-008: samo -shm ali prazna -wal (glava, brez podatkov) brez baze: umaknjeni na stran, zagon gre naprej", () => {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-trajnost-"));
  const file = path.join(dir, "evklid.db");
  fs.writeFileSync(`${file}-shm`, "s".repeat(100));
  fs.writeFileSync(`${file}-wal`, "w".repeat(32));
  assert.equal(applyPendingRestore(file, { log: tih }), null);
  assert.equal(fs.existsSync(`${file}-shm`) || fs.existsSync(`${file}-wal`), false);
  assert.equal(fs.readdirSync(dir).filter((n) => n.includes(".ostanek-")).length, 2, "umaknjeni, ne pobrisani");
  fs.rmSync(dir, { recursive: true, force: true });
});

test("REV-SRV-008: čisto zaprta stara baza (brez -wal), dolgo nepisana: po obnovi je prvo čiščenje ne pobriše", () => {
  const s = pripravi();
  const d = new DatabaseSync(s.file);
  d.exec("PRAGMA wal_checkpoint(TRUNCATE)");
  d.close(); // zapre čisto: -wal in -shm pobrisana, zapis v datoteki
  for (const ext of ["-wal", "-shm"]) fs.rmSync(s.file + ext, { force: true });
  const star = new Date(Date.now() - 60 * DAN);
  fs.utimesSync(s.file, star, star);
  assert.equal(applyPendingRestore(s.file, { log: tih }).restored, true);
  const [saved] = savedBeforeRestore(s.file);
  assert.equal(pocistiStare(s.file), 0, "rok teče od obnove");
  assert.ok(fs.existsSync(saved));
  assert.deepEqual(vrstice(saved), ["stara", "stara-wal"]);
  s.pocisti();
});

test("REV-SRV-008: osvežitev časa shranjene baze brez dovoljenja (EPERM) ne ustavi obnove", () => {
  const s = pripravi();
  const nazaj = zamenjaj("utimesSync", () => () => {
    throw napaka("EPERM");
  });
  try {
    assert.equal(applyPendingRestore(s.file, { log: tih }).restored, true);
  } finally {
    nazaj();
  }
  koncnoStanje(s.file);
  s.pocisti();
});

test("REV-SRV-008: stara nepisana baza in osvežitev časa brez dovoljenja (EPERM): shranjena baza ostane 14 dni od obnove", () => {
  const s = pripravi();
  const d = new DatabaseSync(s.file);
  d.exec("PRAGMA wal_checkpoint(TRUNCATE)");
  d.close();
  for (const ext of ["-wal", "-shm"]) fs.rmSync(s.file + ext, { force: true });
  const star = new Date(Date.now() - 60 * DAN);
  fs.utimesSync(s.file, star, star); // mtime ostane star: preimenovanje ga ohrani, osvežitev ne uspe
  const nazaj = zamenjaj("utimesSync", () => () => {
    throw napaka("EPERM");
  });
  try {
    assert.equal(applyPendingRestore(s.file, { log: tih }).restored, true);
  } finally {
    nazaj();
  }
  const [saved] = savedBeforeRestore(s.file);
  assert.ok(saved, "shranjena baza po obnovi obstaja");
  assert.ok(fs.statSync(saved).mtimeMs < Date.now() - 50 * DAN, "mtime res ni osvežen");
  assert.equal(pocistiStare(s.file), 0);
  assert.equal(pocistiStare(s.file, new Date(Date.now() + 13 * DAN)), 0, "13 dni po obnovi še ostane");
  assert.deepEqual(vrstice(saved), ["stara", "stara-wal"]);
  assert.equal(pocistiStare(s.file, new Date(Date.now() + 15 * DAN)), 1, "po roku se pobriše");
  assert.equal(fs.existsSync(saved), false);
  s.pocisti();
});

test("REV-SRV-008: umik osirotele -wal/-shm med obnovo ob EPERM pri osvežitvi časa: obnova uspe, ostanka ostaneta do roka", () => {
  const s = pripravi();
  assert.throws(() => applyPendingRestore(s.file, { log: tih, _korak: (k) => k === "faza-postavljam" && (() => { throw Object.assign(new Error("prekinitev"), { prekinitev: true }); })() }), /prekinitev/);
  // Med prekinitvama je na mestu baze nastala tuja -wal/-shm (stara, dolgo nepisana).
  const star = new Date(Date.now() - 60 * DAN);
  for (const ext of ["-wal", "-shm"]) {
    fs.writeFileSync(s.file + ext, "x".repeat(4096));
    fs.utimesSync(s.file + ext, star, star);
  }
  const nazaj = zamenjaj("utimesSync", () => () => {
    throw napaka("EPERM");
  });
  try {
    assert.equal(applyPendingRestore(s.file, { log: tih }).restored, true);
  } finally {
    nazaj();
  }
  koncnoStanje(s.file);
  const sirote = () => fs.readdirSync(s.dir).filter((n) => n.includes("-sirota-"));
  assert.equal(sirote().length, 2, "umaknjeni, ne pobrisani");
  assert.equal(pocistiStare(s.file), 0, "rok teče od umika (čas v imenu), ne od starega mtime");
  assert.equal(sirote().length, 2);
  pocistiStare(s.file, new Date(Date.now() + 15 * DAN));
  assert.equal(sirote().length, 0, "po roku pobrisani");
  s.pocisti();
});

test("REV-SRV-008: umaknjeni prazni -wal/-shm (.ostanek-*) se pobrišeta po roku, ne prej", () => {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-trajnost-"));
  const file = path.join(dir, "evklid.db");
  fs.writeFileSync(`${file}-shm`, "s".repeat(100));
  assert.equal(applyPendingRestore(file, { log: tih }), null);
  novaBaza(file, "x"); // strežnik ustvari novo bazo
  const ostanki = () => fs.readdirSync(dir).filter((n) => n.includes(".ostanek-"));
  assert.equal(ostanki().length, 1);
  assert.equal(pocistiStare(file), 0);
  assert.equal(pocistiStare(file, new Date(Date.now() + 15 * DAN)), 1);
  assert.equal(ostanki().length, 0);
  assert.deepEqual(vrstice(file), ["x"], "baza nedotaknjena");
  fs.rmSync(dir, { recursive: true, force: true });
});

test("REV-SRV-005: seznam izbrisov se zapiše trajno (fsync datoteke in mape), poln disk ne pusti delnega .tmp", async () => {
  const { dodajIzbrise, beriIzbrise } = await import("../../server/varnost/kopije.js");
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-trajnost-"));
  const file = path.join(dir, "evklid.db");
  const fsync = [];
  let nazaj = zamenjaj("fsyncSync", (prej) => (fd) => (fsync.push(fs.fstatSync(fd).isDirectory() ? "mapa" : "datoteka"), prej(fd)));
  try {
    dodajIzbrise(file, [{ at: new Date().toISOString(), r: [1, "abc"] }]);
  } finally {
    nazaj();
  }
  assert.deepEqual(fsync, ["datoteka", "mapa"]);
  const prej = fs.readdirSync(dir).filter((n) => !n.endsWith(".tmp"));
  nazaj = zamenjaj("writeSync", () => () => {
    throw napaka("ENOSPC");
  });
  try {
    assert.throws(() => dodajIzbrise(file, [{ at: new Date(Date.now() + 1000).toISOString(), r: [2, "def"] }]), /ENOSPC/);
  } finally {
    nazaj();
  }
  assert.deepEqual(fs.readdirSync(dir).filter((n) => n.endsWith(".tmp")), []);
  assert.equal(beriIzbrise(file).length, 1, "prejšnji seznam cel");
  assert.ok(prej.length >= 1);
  fs.rmSync(dir, { recursive: true, force: true });
});

test("REV-SRV-005: nepodprt fsync mape (EINVAL, EISDIR …) se preskoči, prava napaka (EIO, ENOSPC) ne", () => {
  for (const c of ["EINVAL", "ENOTSUP", "EOPNOTSUPP", "EISDIR"]) assert.equal(fsyncNiPodprt(napaka(c)), true, c);
  for (const c of ["EIO", "ENOSPC", "EROFS", "EBADF", "EDQUOT", undefined]) assert.equal(fsyncNiPodprt(napaka(c)), false, String(c));
  const s = pripravi();
  const nazaj = zamenjaj("fsyncSync", (prej) => (fd) => {
    if (fs.fstatSync(fd).isDirectory()) throw napaka("EINVAL");
    return prej(fd);
  });
  try {
    assert.equal(applyPendingRestore(s.file, { log: tih }).restored, true);
  } finally {
    nazaj();
  }
  koncnoStanje(s.file);
  s.pocisti();
});

test("REV-SRV-005: EIO pri fsync mape po zapisu dnevnika: obnova se ustavi pred premikom baze, naslednji zagon jo dokonča", () => {
  const s = pripravi();
  const nazaj = zamenjaj("fsyncSync", (prej) => (fd) => {
    if (fs.fstatSync(fd).isDirectory()) throw napaka("EIO");
    return prej(fd);
  });
  try {
    assert.throws(() => applyPendingRestore(s.file, { log: tih }), /zapis mape .* ni uspel \(EIO\)/);
  } finally {
    nazaj();
  }
  assert.deepEqual(vrstice(s.file), ["stara", "stara-wal"], "baza še na mestu, z -wal");
  assert.equal(applyPendingRestore(s.file, { log: tih }).restored, true);
  koncnoStanje(s.file);
  s.pocisti();
});

test("REV-SRV-005: poln disk (ENOSPC) pri zapisu dnevnika: nič premaknjeno, brez delnega .tmp; nato dokončano", () => {
  const s = pripravi();
  const nazaj = zamenjaj("writeSync", (prej) => (fd, ...r) => {
    throw napaka("ENOSPC");
  });
  try {
    assert.throws(() => applyPendingRestore(s.file, { log: tih }), /ENOSPC/);
  } finally {
    nazaj();
  }
  assert.equal(fs.existsSync(`${dnevnikObnove(s.file)}.tmp`), false, "delni .tmp pobrisan");
  assert.equal(fs.existsSync(dnevnikObnove(s.file)), false);
  assert.deepEqual(vrstice(s.file), ["stara", "stara-wal"]);
  assert.equal(applyPendingRestore(s.file, { log: tih }).restored, true);
  koncnoStanje(s.file);
  s.pocisti();
});

for (const code of ["EACCES", "EPERM", "ENOSPC"])
  test(`REV-SRV-005: ${code} pri premiku sredi obnove: zagon se ustavi, naslednji zagon obnovo dokonča brez izgube`, () => {
    const s = pripravi();
    let n = 0;
    const nazaj = zamenjaj("renameSync", (prej) => (a, b) => {
      if (!String(a).endsWith(".tmp") && ++n === 2) throw napaka(code); // drugi premik datoteke baze
      return prej(a, b);
    });
    try {
      assert.throws(() => applyPendingRestore(s.file, { log: tih }), new RegExp(code));
    } finally {
      nazaj();
    }
    assert.ok(fs.existsSync(dnevnikObnove(s.file)), "dnevnik ostane");
    assert.equal(applyPendingRestore(s.file, { log: tih, now: new Date(Date.now() + 2 * 3600e3) }).restored, true);
    koncnoStanje(s.file);
    s.pocisti();
  });

test("REV-SRV-005: dve zaporedni prekinitvi na vseh parih stopenj, nato dokončanje: vedno pravilno končno stanje", () => {
  let parov = 0;
  for (let i = 0; i < KORAKI.length; i++)
    for (let j = i; j < KORAKI.length; j++) {
      const s = pripravi();
      const prekini = (k) => (ime) => {
        if (ime === k) throw Object.assign(new Error("prekinitev"), { prekinitev: true });
      };
      assert.throws(() => applyPendingRestore(s.file, { log: tih, _korak: prekini(KORAKI[i]) }), /prekinitev/);
      // Druga prekinitev: na isti ali poznejši stopnji (ob nadaljevanju se izvedejo le še manjkajoči koraki).
      try {
        applyPendingRestore(s.file, { log: tih, _korak: prekini(KORAKI[j]), now: new Date(Date.now() + 2 * 3600e3) });
      } catch (e) {
        assert.match(e.message, /prekinitev/, `${KORAKI[i]} → ${KORAKI[j]}`);
      }
      applyPendingRestore(s.file, { log: tih, now: new Date(Date.now() + 2 * 3600e3) });
      koncnoStanje(s.file);
      s.pocisti();
      parov++;
    }
  assert.equal(parov, (KORAKI.length * (KORAKI.length + 1)) / 2);
});

test("REV-SRV-005: manjkajoča obnovi.db med fazo »postavljam« in manjkajoča shranjena baza: nikoli prazna baza", () => {
  const s = pripravi();
  assert.throws(() => applyPendingRestore(s.file, { log: tih, _korak: (k) => k === "faza-postavljam" && (() => { throw new Error("prekinitev"); })() }));
  fs.rmSync(restoreFile(s.file));
  for (const p of savedBeforeRestore(s.file)) for (const ext of ["", "-wal", "-shm"]) fs.rmSync(p + ext, { force: true });
  assert.throws(() => applyPendingRestore(s.file, { log: tih }), /brez baze/);
  assert.equal(fs.existsSync(s.file), false);
  assert.ok(fs.existsSync(dnevnikObnove(s.file)));
  s.pocisti();
});
