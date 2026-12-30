// AUDIT-249 (prekinjena, zaporedna, prekrivajoča se šolska licenca, menjava tipa) in AUDIT-250 (izstop računa iz pilota,
// zgodovina članstva v pilot_clanstvo): poročilo o učinku (server/pilot/pilot-ucinek.js impactReport) šteje kot »odpadel«
// samo člana, ki je bil član vse okno drugega preizkusa (server/pilot/pilot-clanstvo.js pokritostOkna). Prvi preizkus
// 5. 1. 2027 ob 09.00 UTC → odprtje 19. 1. ob 09.00, polno okno do 26. 1. ob 09.00 (ChatGPT, ponovni pregled 20. 12.).
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { QUIZ, impactReport } from "../../server/pilot/pilot-ucinek.js";
import { migrateAccounts } from "../../server/accounts/schema.js";
import { migratePilotClanstvo, clanstvoZacetek, uskladiClanstvo } from "../../server/pilot/pilot-clanstvo.js";
import { endAccountPilot } from "../../server/pilot/pilot-naloge.js";

const quiet = { error() {}, warn() {}, info() {}, log() {} };
const FIRST = "2027-01-05 09:00:00";
const CLOSE = "2027-01-26T09:00:00Z";

function withDb(fn) {
  const prev = { DO: process.env.EVKLID_PILOT_DO, EM: process.env.EVKLID_PILOT_EMAILS };
  process.env.EVKLID_PILOT_DO = "2027-01-31";
  delete process.env.EVKLID_PILOT_EMAILS;
  const store = openDb(":memory:");
  createApp(store, { scheduler: false, log: quiet });
  const db = store.db;
  migrateAccounts(db);
  impactReport(db, 1);
  const ans = JSON.stringify(Array.from({ length: 12 }, (_, i) => (i < 3 ? 1 : 0)));
  let n = 0;
  const parent = (pilotAt = "2026-12-01 00:00:00", email = `p${n + 1}@x.si`) =>
    ++n &&
    Number(
      db
        .prepare("INSERT INTO parents (email, password_hash, privacy_version, unsubscribe_token, referral_code, pilot_at, email_verified_at) VALUES (?, 'x', '1', ?, ?, ?, '2026-11-01 00:00:00')")
        .run(email, `u${n}`, `r${n}`, pilotAt).lastInsertRowid,
    );
  const student = (pid = null) => Number(db.prepare("INSERT INTO students (name, settings, parent_id) VALUES ('U', '{}', ?)").run(pid).lastInsertRowid);
  const pre = (sid, f = FIRST) =>
    db
      .prepare("INSERT INTO pilot_quiz (student_id, phase, topic_id, items, answers, score, created_at, finished_at, form, aided, help) VALUES (?, 'pre', ?, '[]', ?, 3, ?, ?, 'A', 0, 'no')")
      .run(sid, QUIZ.version, ans, f, f);
  const span = (pid, od, d = null) => db.prepare("INSERT INTO pilot_clanstvo (parent_id, od, do) VALUES (?, ?, ?)").run(pid, od, d);
  let k = 0;
  const school = (licences) => {
    k++;
    const sch = Number(db.prepare("INSERT INTO schools (name, invite_code) VALUES (?, ?)").run(`Šola ${k}`, `SC${k}X`).lastInsertRowid);
    for (const [plan, from, until] of licences)
      db.prepare("INSERT INTO school_licences (school_id, plan, seats, valid_from, valid_until) VALUES (?, ?, 30, ?, ?)").run(sch, plan, from, until);
    return Number(db.prepare("INSERT INTO classes (code, name, kind, school_id) VALUES (?, '4.a', 'class', ?)").run(`K${k}X`, sch).lastInsertRowid);
  };
  const join = (id, cls, od = "2026-12-01 00:00:00") => db.prepare("INSERT INTO class_members (class_id, student_id, joined_at) VALUES (?, ?, ?)").run(cls, id, od);
  const pupil = (licences, pid = null, od) => {
    const id = student(pid);
    join(id, school(licences), od);
    return id;
  };
  // [odpadli, čakajo, okno skrajšano] za enega samega učenca (prag 1, korak »1+«)
  const one = (now) => {
    const q = impactReport(db, 1, { now: new Date(now) }).quiz;
    return [q.dropped, q.waiting, q.cutByEnd];
  };
  const reset = () => db.prepare("DELETE FROM pilot_quiz").run();
  try {
    fn({ db, parent, student, pre, span, school, join, pupil, one, reset });
  } finally {
    for (const [k2, v] of [["EVKLID_PILOT_DO", prev.DO], ["EVKLID_PILOT_EMAILS", prev.EM]]) {
      if (v === undefined) delete process.env[k2];
      else process.env[k2] = v;
    }
  }
}
const DROP = ["1+", 0, 0];
const WAIT = [0, "1+", 0];
const CUT = [0, 0, "1+"];

test("AUDIT-249: prekinjena licenca (do 17. 1., nato 26.–31. 1.): 9 od 168 ur ni osip", () => {
  withDb(({ pre, pupil, one }) => {
    pre(pupil([["pilot", "2026-01-01", "2027-01-17"], ["pilot", "2027-01-26", "2027-01-31"]]));
    // Dostop se pred zaprtjem vrne (26. 1. 00.00): do zaprtja »čaka«, ob zaprtju okno skrajšano (ChatGPT 20. 12.).
    assert.deepEqual(one("2027-01-18T00:00:00Z"), WAIT);
    assert.deepEqual(one("2027-01-26T08:59:59.999Z"), WAIT, "1 ms pred zaprtjem, dostop obnovljen");
    assert.deepEqual(one(CLOSE), CUT, "ob zaprtju ni odpadel (na b9d38d1f: dropped)");
  });
});

test("AUDIT-249: zaporedna in prekrivajoča se licenca sta neprekinjen dostop (po zaprtju odpadel)", () => {
  withDb(({ pre, pupil, one, reset }) => {
    pre(pupil([["pilot", "2026-01-01", "2027-01-17"], ["pilot", "2027-01-18", "2027-01-31"]]));
    assert.deepEqual(one("2027-01-26T08:59:59Z"), WAIT);
    assert.deepEqual(one(CLOSE), DROP, "zaporedni");
    reset();
    pre(pupil([["pilot", "2026-01-01", "2027-01-20"], ["pilot", "2027-01-15", "2027-01-31"]]));
    assert.deepEqual(one(CLOSE), DROP, "prekrivajoči");
  });
});

test("AUDIT-249: menjava tipa licence med oknom (activeLicence izbere navadno) je konec članstva", () => {
  withDb(({ pre, pupil, one }) => {
    pre(pupil([["pilot", "2026-01-01", "2028-12-31"], ["school", "2027-01-20", "2029-12-31"]]));
    assert.deepEqual(one("2027-01-19T23:59:59Z"), WAIT);
    assert.deepEqual(one("2027-01-20T00:00:00Z"), CUT);
  });
});

test("AUDIT-249: meja licence točno ob zaprtju okna in sočasno članstvo prek računa", () => {
  withDb(({ parent, pre, pupil, span, one, reset }) => {
    // Prvi 5. 1. ob 00.00 → zaprtje 26. 1. ob 00.00; licenca do vključno 25. 1. pokrije celo okno.
    pre(pupil([["pilot", "2026-01-01", "2027-01-25"]]), "2027-01-05 00:00:00");
    assert.deepEqual(one("2027-01-26T00:00:00Z"), DROP);
    reset();
    // Licenca prekinjena, a račun je ves čas član pilota (zapis v pilot_clanstvo): celo okno.
    const p = parent();
    span(p, "2026-12-01 00:00:00");
    pre(pupil([["pilot", "2026-01-01", "2027-01-17"]], p));
    assert.deepEqual(one(CLOSE), DROP);
  });
});

test("AUDIT-250: odstranitev računa pred odprtjem, med oknom in po zaprtju; ponovna vključitev", () => {
  withDb(({ parent, student, pre, span, one, reset }) => {
    const cases = [
      ["2027-01-10 12:00:00", null, "2027-01-10T11:59:59Z", "2027-01-10T12:00:00Z", CUT], // pred odprtjem
      ["2027-01-20 10:00:00", null, "2027-01-20T09:59:59Z", "2027-01-20T10:00:00Z", CUT], // med oknom (ChatGPT)
      ["2027-01-27 10:00:00", null, "2027-01-26T08:59:59Z", CLOSE, DROP], // po zaprtju: celo okno
      // Ponovno vključen 22. 1.: okno ni celo, a do zaprtja »čaka« (dostop se je vrnil); ob zaprtju okno skrajšano.
      ["2027-01-20 10:00:00", "2027-01-22 10:00:00", "2027-01-20T09:59:59Z", "2027-01-20T10:00:00Z", WAIT],
    ];
    for (const [removed, again, before, after, want] of cases) {
      const p = parent(again ? "2027-01-22 10:00:00" : null); // trenutni pilot_at ne vpliva na zgodovino
      span(p, "2026-12-01 00:00:00", removed);
      if (again) span(p, again);
      pre(student(p));
      assert.deepEqual(one(before), WAIT, `pred ${removed}`);
      assert.deepEqual(one(after), want, `${removed}${again ? " in nazaj" : ""}`);
      assert.deepEqual(one(CLOSE), want === DROP ? DROP : CUT, `ob zaprtju (${removed}${again ? " in nazaj" : ""})`);
      reset();
    }
  });
});

test("AUDIT-249: šolski dostop šteje šele od pridružitve razredu; poznejši vpis ne spremeni starega okna", () => {
  withDb(({ parent, pre, span, school, join, pupil, one, reset }) => {
    const JAN = [["pilot", "2026-01-01", "2027-12-31"]];
    // Račun član do 20. 1. ob 10.00 (24 od 168 ur), šola z veljavno licenco, vpis v razred šele po zaprtju okna.
    const p = parent();
    span(p, "2026-12-01 00:00:00", "2027-01-20 10:00:00");
    const cls = school(JAN);
    const id = pupil([], p);
    pre(id);
    assert.deepEqual(one("2027-02-10T09:00:00Z"), CUT, "pred vpisom");
    join(id, cls, "2027-01-27 10:00:00");
    assert.deepEqual(one("2027-02-10T09:00:00Z"), CUT, "vpis po zaprtju ne naredi osipa");
    reset();
    const clan = (od, do_ = "2027-01-20 10:00:00") => {
      const r = parent();
      span(r, "2026-12-01 00:00:00", do_);
      pre(pupil(JAN, r, od));
      const x = one("2027-02-10T09:00:00Z");
      reset();
      return x;
    };
    assert.deepEqual(clan("2027-01-15 08:00:00"), DROP, "vpis pred odprtjem: članstvo je celo");
    assert.deepEqual(clan("2027-01-20 10:00:00"), DROP, "vpis ob izteku računa sredi dneva: brez vrzeli");
    assert.deepEqual(clan("2027-01-20 10:00:01"), CUT, "sekunda vrzeli");
    assert.deepEqual(clan("2027-01-20 18:00:00"), CUT, "vpis isti dan, a pozneje");
    assert.deepEqual(clan("2027-01-26 09:00:00"), CUT, "vpis ob zaprtju");
    // Samo šola: vpis sredi okna ni celo okno, vpis pred prvim preizkusom je.
    pre(pupil(JAN, null, "2027-01-22 12:00:00"));
    assert.deepEqual(one("2027-02-10T09:00:00Z"), CUT);
    reset();
    pre(pupil(JAN, null, "2027-01-05 08:00:00"));
    assert.deepEqual(one("2027-02-10T09:00:00Z"), DROP);
    reset();
    // Dva razreda iste šole: velja prva pridružitev; druga šola pokrije, ko prva še ne.
    const k = school(JAN), dva = pupil([], null, "2026-12-01 00:00:00");
    join(dva, k, "2027-01-24 00:00:00");
    join(dva, school(JAN), "2026-12-10 00:00:00");
    pre(dva);
    assert.deepEqual(one("2027-02-10T09:00:00Z"), DROP, "šola z zgodnejšo pridružitvijo pokrije okno");
    reset();
    // Sredi okna se sredi dneva pridruži še drugi pilotni šoli z manjšim id: članstvo ostane neprekinjeno.
    const a = school(JAN), obe = pupil([], null, "2026-12-01 00:00:00");
    join(obe, school(JAN), "2026-12-01 00:00:00");
    join(obe, a, "2027-01-22 12:00:00");
    pre(obe);
    assert.deepEqual(one("2027-02-10T09:00:00Z"), DROP, "druga šola tisti dan ne naredi vrzeli");
  });
});

test("AUDIT-250: brez zapisa in brez članstva je izstop neznan (ni osip); šola pokrije odstranjen račun; članstvo po prvem", () => {
  withDb(({ parent, student, pre, span, pupil, one, reset }) => {
    // Na b9d38d1f: skrbnik odstrani (pilot_at = NULL) → poročilo vzame splošni konec pilota → dropped.
    pre(student(parent(null)));
    assert.deepEqual(one("2027-01-26T08:59:59Z"), WAIT);
    assert.deepEqual(one(CLOSE), CUT, "neznan izstop ni osip");
    reset();
    // Račun odstranjen 20. 1., a šolska pilotna licenca pokrije okno: celo okno.
    const p = parent(null);
    span(p, "2026-12-01 00:00:00", "2027-01-20 10:00:00");
    pre(pupil([["pilot", "2026-01-01", "2027-12-31"]], p));
    assert.deepEqual(one(CLOSE), DROP);
    reset();
    // Prvi preizkus prek šole (licenca do 10. 1.), član prek računa šele od 8. 1.: celo okno.
    const q = parent();
    span(q, "2027-01-08 00:00:00");
    pre(pupil([["pilot", "2026-01-01", "2027-01-10"]], q));
    assert.deepEqual(one(CLOSE), DROP);
  });
});

test("AUDIT-250: zapisovanje zgodovine (odstrani, ponovno dodaj, seznam e-naslovov, izbris računa, prvi zapis od pilot_at)", () => {
  withDb(({ db, parent }) => {
    migratePilotClanstvo(db);
    const rows = (p) => db.prepare("SELECT od, do FROM pilot_clanstvo WHERE parent_id = ? ORDER BY id").all(p).map((r) => ({ ...r }));
    // Obstoječi član brez zapisa: prvi zapis od oznake pilota.
    const a = parent("2026-12-05 08:00:00");
    uskladiClanstvo(db, Date.parse("2027-01-02T00:00:00Z"));
    assert.deepEqual(rows(a), [{ od: "2026-12-05 08:00:00", do: null }]);
    // Skrbnikov »Odstrani« (endAccountPilot) zapre interval; ponovni »Dodaj« odpre novega, stari ostane.
    endAccountPilot(db, a);
    assert.equal(rows(a).length, 1);
    assert.ok(rows(a)[0].do);
    db.prepare("UPDATE parents SET pilot_at = datetime('now') WHERE id = ?").run(a);
    clanstvoZacetek(db, a);
    clanstvoZacetek(db, a); // brez podvojenega odprtega
    assert.equal(rows(a).length, 2);
    assert.equal(rows(a)[1].do, null);
    // Član s seznama: »Odstrani« ga ne konča (še vedno je član); odstranitev s seznama zapre ob uskladitvi.
    process.env.EVKLID_PILOT_EMAILS = "lista@x.si";
    const b = parent(null, "lista@x.si");
    uskladiClanstvo(db, Date.parse("2027-01-02T00:00:00Z"));
    assert.equal(rows(b).length, 1);
    // endAccountPilot presodi članstvo ob pravi uri: pilot naj takrat še teče (sicer test po 31. 1. 2027 pade, nočni
    // preizkus z navideznimi datumi, #1576, AUDIT-258).
    process.env.EVKLID_PILOT_DO = new Date(Date.now() + 30 * 864e5).toISOString().slice(0, 10);
    endAccountPilot(db, b);
    process.env.EVKLID_PILOT_DO = "2027-01-31";
    assert.equal(rows(b)[0].do, null, "še na seznamu");
    delete process.env.EVKLID_PILOT_EMAILS;
    assert.deepEqual(uskladiClanstvo(db, Date.parse("2027-01-02T00:00:00Z")), { odprti: 0, zaprti: 1 });
    assert.ok(rows(b)[0].do);
    // Po koncu pilota uskladitev zapre vse odprte.
    uskladiClanstvo(db, Date.parse("2027-02-02T00:00:00Z"));
    assert.equal(db.prepare("SELECT COUNT(*) AS n FROM pilot_clanstvo WHERE do IS NULL").get().n, 0);
    // Izbris računa izbriše tudi zgodovino članstva (brez e-naslova v tabeli).
    db.prepare("DELETE FROM students WHERE parent_id = ?").run(a);
    db.prepare("DELETE FROM parents WHERE id = ?").run(a);
    assert.equal(rows(a).length, 0);
    assert.deepEqual(db.prepare("PRAGMA table_info(pilot_clanstvo)").all().map((c) => c.name), ["id", "parent_id", "od", "do"]);
  });
});

// Primeri ChatGPT (ponovni pregled 20. 12., tabela »Pričakovano ob zaprtju«); vsi trije števci.
test("AUDIT-249: tabela robnih primerov ChatGPT (licence, račun, konec pilota)", () => {
  withDb(({ parent, pre, pupil, span, one, reset }) => {
    const at = (want, msg) => assert.deepEqual(one(CLOSE), want, msg);
    pre(pupil([["pilot", "2026-01-01", "2027-01-17"], ["pilot", "2027-01-18", "2027-12-31"]]));
    at(DROP, "licenci do 17. 1. in od 18. 1.");
    reset();
    pre(pupil([["pilot", "2026-01-01", "2027-01-17"], ["pilot", "2027-01-26", "2027-12-31"]]));
    at(CUT, "licenci do 17. 1. in od 26. 1.");
    reset();
    // Nova licenca začne veljati točno ob zaprtju (prvi 5. 1. ob 00.00 → zaprtje 26. 1. ob 00.00).
    pre(pupil([["pilot", "2026-01-01", "2027-01-17"], ["pilot", "2027-01-26", "2027-12-31"]]), "2027-01-05 00:00:00");
    assert.deepEqual(one("2027-01-25T23:59:59Z"), CUT, "brez dostopa od 18. 1., brez vrnitve pred zaprtjem");
    assert.deepEqual(one("2027-01-26T00:00:00Z"), CUT);
    reset();
    const p = parent();
    span(p, "2026-12-01 00:00:00");
    pre(pupil([["pilot", "2026-01-01", "2027-01-17"], ["pilot", "2027-01-26", "2027-12-31"]], p));
    at(DROP, "vrzel med licencama pokrije račun");
    reset();
    pre(pupil([["pilot", "2026-01-01", "2027-01-20"], ["pilot", "2027-01-21", "2027-01-25"]]), "2027-01-05 00:00:00");
    assert.deepEqual(one("2027-01-26T00:00:00Z"), DROP, "podaljšana licenca brez vrzeli, iztek točno ob zaprtju");
    reset();
    // Konec pilota 1. 2. ob 00.00 (Ljubljana) = 31. 1. ob 23.00 UTC; prvi 20. 1. ob 09.00 → okno 3. 2.–10. 2.
    const q = parent();
    span(q, "2026-12-01 00:00:00");
    pre(pupil([["pilot", "2027-01-31", "2027-12-31"]], q), "2027-01-20 09:00:00");
    assert.deepEqual(one("2027-02-10T09:00:00Z"), DROP, "šolska licenca neprekinjeno nadomesti račun ob koncu pilota");
    reset();
    const r = parent();
    span(r, "2026-12-01 00:00:00");
    pre(pupil([["pilot", "2027-02-05", "2027-12-31"]], r), "2027-01-20 09:00:00");
    assert.deepEqual(one("2027-02-10T09:00:00Z"), CUT, "šola nadomesti račun šele po prekinitvi");
  });
});

// Pregled pravilnosti #1567 (20. 12.): član samo s seznama, prazni in obrnjeni intervali, izstop brez članstva pred
// odprtjem, mladoletni s seznama.
test("AUDIT-250: član samo s seznama brez zapisa: prvi zapis od potrditve e-naslova, konec ob času uskladitve", () => {
  withDb(({ db, parent, student, pre, one }) => {
    const rows = (p) => db.prepare("SELECT od, do FROM pilot_clanstvo WHERE parent_id = ? ORDER BY id").all(p).map((r) => ({ ...r }));
    process.env.EVKLID_PILOT_EMAILS = "lista@x.si";
    const p = parent(null, "lista@x.si"); // e-naslov potrjen 1. 11. 2026
    pre(student(p), "2026-11-20 09:00:00"); // okno 4. 12.–11. 12., pred uvedbo tabele
    uskladiClanstvo(db, Date.parse("2026-12-20T00:00:00Z"));
    assert.deepEqual(rows(p), [{ od: "2026-11-01 00:00:00", do: null }], "ne od uvedbe tabele (20. 12.)");
    assert.deepEqual(one("2026-12-20T00:00:00Z"), DROP, "pravi osip ostane osip");
    // Član s seznama, ki je oznako pilota dobil pozneje (6. 12.): prav tako od potrditve e-naslova.
    process.env.EVKLID_PILOT_EMAILS = "lista@x.si lista2@x.si";
    const q = parent("2026-12-06 00:00:00", "lista2@x.si");
    uskladiClanstvo(db, Date.parse("2026-12-20T00:00:00Z"));
    assert.deepEqual(rows(q), [{ od: "2026-11-01 00:00:00", do: null }], "ne od kasnejše oznake pilota");
    delete process.env.EVKLID_PILOT_EMAILS;
    uskladiClanstvo(db, Date.parse("2027-01-10T12:00:00Z"));
    assert.deepEqual(rows(p), [{ od: "2026-11-01 00:00:00", do: "2027-01-10 12:00:00" }], "konec ob času uskladitve");
  });
});

test("AUDIT-250: prazen (od = do) ali po koncu pilota dodan interval ni vrnitev dostopa", () => {
  withDb(({ parent, student, pre, span, one, reset }) => {
    for (const [od, d] of [
      ["2027-01-22 10:00:00", "2027-01-22 10:00:00"], // dodan in odstranjen v isti sekundi
      ["2027-02-02 10:00:00", "2027-02-03 10:00:00"], // »Dodaj« po koncu pilota (31. 1. ob 23.00 UTC)
    ]) {
      const p = parent(null);
      span(p, "2026-12-01 00:00:00", "2027-01-20 10:00:00");
      span(p, od, d);
      pre(student(p));
      assert.deepEqual(one("2027-01-21T00:00:00Z"), CUT, `${od}–${d}`);
      reset();
    }
  });
});

test("AUDIT-250: brez članstva pred odprtjem okna je izstop neznan (okno skrajšano šele ob zaprtju)", () => {
  withDb(({ parent, student, pre, span, one }) => {
    const p = parent(null);
    span(p, "2027-01-27 00:00:00"); // član šele po zaprtju okna
    pre(student(p));
    assert.deepEqual(one("2027-01-20T00:00:00Z"), WAIT);
    assert.deepEqual(one(CLOSE), CUT);
  });
});

test("AUDIT-250: mladoleten imetnik s seznama ni član meritve (uskladitev ne odpre, zapre odprtega; »Odstrani« zapre)", () => {
  withDb(({ db, parent, span }) => {
    const open = (p) => db.prepare("SELECT COUNT(*) AS n FROM pilot_clanstvo WHERE parent_id = ? AND do IS NULL").get(p).n;
    process.env.EVKLID_PILOT_EMAILS = "mlad@x.si mlad2@x.si";
    const a = parent(null, "mlad@x.si");
    const b = parent(null, "mlad2@x.si");
    db.prepare("UPDATE parents SET birth_date = '2012-05-01' WHERE id IN (?, ?)").run(a, b);
    span(b, "2026-12-01 00:00:00");
    uskladiClanstvo(db, Date.parse("2027-01-02T00:00:00Z"));
    assert.equal(open(a), 0);
    assert.equal(open(b), 0);
    span(b, "2027-01-03 00:00:00");
    endAccountPilot(db, b);
    assert.equal(open(b), 0);
    // En sam odprt interval na račun tudi brez preverjanja v kodi (delni enolični indeks).
    span(a, "2027-01-03 00:00:00");
    assert.throws(() => span(a, "2027-01-04 00:00:00"), /UNIQUE/);
  });
});
