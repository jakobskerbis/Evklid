// AUDIT-247: poročilo o poteku preizkusa znanja (server/pilot/pilot-ucinek.js impactReport, flowPublic) ne sme izdati
// skrite majhne skupine. Natančna »končali prvega« (nPre) in »končali oba« (nPaired) sta dala natančno vsoto odpadli +
// čakajo + okno skrajšano (nPre − nPaired): pri 6, 5 in odpadlih »< 5« je bil odpadel natanko en udeleženec (ChatGPT,
// 20. 12. 2026). Zdaj so vsa štetja poteka v korakih po pragu. Preostala mogoča razkritja: docs/pilot-prikrivanje.md.
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import * as U from "../../server/pilot/pilot-ucinek.js";
import { PRAG } from "../../server/pilot/pilot-meritve.js";
import { pilotTasksReport, pilotTasksMarkdown } from "../../server/pilot/pilot-naloge.js";

const { QUIZ, impactReport } = U;

function withDb(fn) {
  const prev = process.env.EVKLID_PILOT_DO;
  process.env.EVKLID_PILOT_DO = "2027-01-31";
  const store = openDb(":memory:");
  const db = store.db;
  impactReport(db, PRAG);
  const ans = JSON.stringify(Array.from({ length: 12 }, (_, i) => (i < 3 ? 1 : 0)));
  const student = () => Number(db.prepare("INSERT INTO students (name, settings) VALUES ('U', '{}')").run().lastInsertRowid);
  const row = (sid, phase, form, finished) =>
    db
      .prepare("INSERT INTO pilot_quiz (student_id, phase, topic_id, items, answers, score, created_at, finished_at, form, aided, help) VALUES (?, ?, ?, '[]', ?, 3, ?, ?, ?, 0, 'no')")
      .run(sid, phase, QUIZ.version, ans, finished, finished, form);
  try {
    fn({ db, student, row });
  } finally {
    if (prev === undefined) delete process.env.EVKLID_PILOT_DO;
    else process.env.EVKLID_PILOT_DO = prev;
  }
}

test("AUDIT-247: primer ChatGPT (6 končali prvega, 5 oba, 1 odpadel) v JSON in Markdown ne izda števila odpadlih", () => {
  withDb(({ db, student, row }) => {
    for (let i = 0; i < 6; i++) {
      const sid = student();
      const f = i % 2 ? "B" : "A";
      row(sid, "pre", f, `2026-11-01 10:00:0${i}`);
      if (i < 5) row(sid, "post", f === "A" ? "B" : "A", `2026-11-16 10:00:0${i}`);
    }
    const q = impactReport(db, PRAG, { now: new Date("2026-12-20T12:00:00Z") }).quiz;
    assert.deepEqual([q.started, q.nPre, q.nPaired, q.dropped, q.waiting, q.cutByEnd], ["5+", "5+", "5+", "< 5", "< 5", "< 5"]);
    // Povprečja in imenovalci ostanejo iz zaprtih paketov (po obliki, zato tu še ni paketa).
    assert.deepEqual([q.shownPre, q.shownPaired, q.pre, q.diff], [0, 0, null, null]);
    // Isto vidi skrbnik v Računu (API vrne pilotTasksReport) in v izvozu Markdown.
    const r = pilotTasksReport(db);
    assert.equal(r.impact.quiz.nPre, "5+");
    // Povabljeni vključujejo vse, ki so začeli (tu niso člani): zgornja meja začetih za preverbo.
    assert.equal(r.impact.quiz.invited, 6);
    assert.equal(r.impact.quiz.nPaired, "5+");
    const md = pilotTasksMarkdown(r);
    assert.match(md, /končali prvega 5\+, končali oba 5\+, odpadli < 5/);
    assert.doesNotMatch(md, /končali (prvega|oba) [0-9]+[,;]/, "natančno število končanih v izvozu");
    assert.doesNotMatch(md, /končali [0-9]+,/, "natančno število končanih v vrsticah povprečij");
  });
});

test("AUDIT-247: povprečja, interval in imenovalci so po popravku enaki (zaprti paketi)", () => {
  withDb(({ db, student, row }) => {
    // 10 parov (5 A→B, 5 B→A) + 2, ki drugega nista končala: paketi po obliki so polni, osip pod pragom.
    for (let i = 0; i < 12; i++) {
      const sid = student();
      const f = i % 2 ? "B" : "A";
      row(sid, "pre", f, `2026-11-01 10:00:${String(i).padStart(2, "0")}`);
      if (i < 10) row(sid, "post", f === "A" ? "B" : "A", `2026-11-16 10:00:${String(i).padStart(2, "0")}`);
    }
    const q = impactReport(db, PRAG, { now: new Date("2026-12-20T12:00:00Z") }).quiz;
    assert.deepEqual([q.nPre, q.nPaired, q.dropped], ["10+", "10+", "< 5"]);
    assert.deepEqual([q.shownPre, q.shownPaired, q.pre, q.pairedPre, q.pairedPost, q.diff], [10, 10, 0.25, 0.25, 0.25, 0]);
    assert.deepEqual(q.byForm, { A: { n: 5, avg: 0.25 }, B: { n: 5, avg: 0.25 } });
  });
});

// Vse kombinacije: na vsako obliko do M končanih prvega (preA, preB), od tega pari (pairA, pairB), ostanek razdeljen na
// odpadle, čakajoče in skrajšano okno; povabljeni neznani (začeli do 2M + 2·prag − 1) ali eno od INVS (začeli od
// končanih do povabljenih, vse možnosti); pred koncem pilota (skrbnik ve, ali je skrajšano okno prazno) ali po njem (ve,
// ali kdo čaka). Javno je: ves izhod flowPublic (tudi stopnja prikaza, da se iz izbire stopnje ne da sklepati),
// velikosti zaprtih paketov po obliki, povabljeni in to znanje. Za vsak tak podpis mora imeti vsaka majhna skupina
// (1 do 4) vsaj dve možni vrednosti, razen če je to cela skupina povabljenih ali začetih (kot 0 pri drugih). Pri neznanih
// povabljenih je število začetih neomejeno, zato tam začetih in začetih brez konca ne preverjamo (zanka jih obreže),
// prav tako ne podpisov s paketom, ki ga meja M obreže.
const QS = ["pre", "paired", "sum", "started", "unfinished", "notStarted", "dropped", "waiting", "cutByEnd"];
export function sweep(M, INVS = [null, 3, 6, 11, 16]) {
  const blk = (n) => U.block(Array(n).fill(0), PRAG).length;
  const seen = new Map();
  let worlds = 0;
  for (let preA = 0; preA <= M; preA++)
    for (let preB = 0; preB <= M; preB++)
      for (let pairA = 0; pairA <= preA; pairA++)
        for (let pairB = 0; pairB <= preB; pairB++) {
          const pre = preA + preB;
          const paired = pairA + pairB;
          const rest = pre - paired;
          const blocks = { preA: blk(preA), preB: blk(preB), pairA: blk(pairA), pairB: blk(pairB) };
          const cut = Math.max(blocks.preA, blocks.preB) > M - PRAG + 1; // paket, ki ga zanka obreže: ne preverjamo
          for (const invited of INVS) {
            if (invited != null && invited < pre) continue;
            const cap = invited ?? 2 * M + 2 * PRAG - 1; // brez povabljenih: začeli do cap, podpisi nad njim obrezani
            for (let started = pre; started <= cap; started++)
              for (const [after, school] of [[false, false], [false, true], [true, false], [true, true]])
                for (let d = 0; d <= rest; d++)
                  for (let w = 0; w <= rest - d; w++) {
                    const c = rest - d - w;
                    // Brez šolskih licenc je pred koncem pilota skrajšanih 0, po njem čakajočih 0 (skrbnik to ve).
                    if (!school && (after ? w : c) > 0) continue;
                    const ctx = { minGroup: PRAG, invited, blocks, cutZero: !after && !school, waitZero: after && !school }; // kot impactReport
                    const s = U.flowPublic({ started, pre, paired, dropped: d, waiting: w, cutByEnd: c }, ctx);
                    worlds++;
                    const key = JSON.stringify([s, invited, blocks, after, school]);
                    const truth = { pre, paired, sum: rest, started, unfinished: started - pre, notStarted: invited == null ? 0 : invited - started, dropped: d, waiting: w, cutByEnd: c };
                    let v = seen.get(key);
                    if (!v) seen.set(key, (v = { invited, cut, ...Object.fromEntries(QS.map((q) => [q, new Set()])) }));
                    if (invited == null && Math.floor(started / PRAG) * PRAG + PRAG - 1 > cap) v.cut = true;
                    for (const q of QS) v[q].add(truth[q]);
                  }
          }
        }
  const bad = [];
  for (const [key, v] of seen)
    for (const q of QS) {
      if (v.cut || v[q].size !== 1) continue;
      const x = [...v[q]][0];
      if (x <= 0 || x >= PRAG) continue;
      if (v.invited == null && (q === "started" || q === "unfinished")) continue;
      if (q === "notStarted" && x === v.invited) continue; // nihče ni začel: cela skupina povabljenih
      if (q === "unfinished" && v.started.size === 1 && x === [...v.started][0]) continue; // nihče ni končal prvega
      if (q === "started" && v.invited === x) continue; // začeli so vsi povabljeni
      bad.push(`${q}=${x} iz ${key}`);
    }
  return { worlds, signatures: seen.size, bad };
}

test("AUDIT-247: iz vseh javnih števil (potek, paketi, povabljeni, znane ničle) se nobena majhna skupina ne da izračunati", () => {
  const r = sweep(9);
  assert.deepEqual(r.bad.slice(0, 5), [], `izračunljive majhne skupine: ${r.bad.length}`);
  assert.ok(r.worlds > 100000 && r.signatures > 1000, JSON.stringify([r.worlds, r.signatures]));
});

test("AUDIT-247: primeri iz pregleda (20 končanih, povabljeni 6 in 11) so prikriti", () => {
  const ctx = (blocks, invited = null, extra = {}) => ({ minGroup: PRAG, invited, blocks, cutZero: false, waitZero: false, ...extra });
  const none = { preA: 0, preB: 0, pairA: 0, pairB: 0 };
  // 10 + 10 končanih prvega, 4 + 4 pari, odpadli = čakajo = skrajšano = 4: prej natanko 4 v vsaki skupini (paketa parov
  // sta prazna, zato je parov največ 8 in osipa vsaj 12 = 3 · 4). Zdaj brez delitve osipa.
  assert.deepEqual(U.flowPublic({ started: 20, pre: 20, paired: 8, dropped: 4, waiting: 4, cutByEnd: 4 }, ctx({ preA: 10, preB: 10, pairA: 0, pairB: 0 })), {
    started: "20+", nPre: "20+", nPaired: "5+", dropped: "–", waiting: "–", cutByEnd: "–", flowLevel: 1,
  });
  // Povabljeni 6, vsi začeli, 5 parov, 1 skrajšano okno: »< 5« vključuje 0, zato je lahko končalo tudi vseh 6.
  assert.deepEqual(U.flowPublic({ started: 6, pre: 6, paired: 5, dropped: 0, waiting: 0, cutByEnd: 1 }, ctx(none, 6)), {
    started: "5+", nPre: "5+", nPaired: "5+", dropped: "< 5", waiting: "< 5", cutByEnd: "< 5", flowLevel: 0,
  });
  // Povabljeni 11, 1 odpadel, 5 čakajo, 5 skrajšano, brez parov: odpadlih je 0 ali 1 (10 ali 11 končanih prvega).
  assert.deepEqual(U.flowPublic({ started: 11, pre: 11, paired: 0, dropped: 1, waiting: 5, cutByEnd: 5 }, ctx({ preA: 5, preB: 5, pairA: 0, pairB: 0 }, 11)), {
    started: "10+", nPre: "10+", nPaired: 0, dropped: "< 5", waiting: "5+", cutByEnd: "5+", flowLevel: 0,
  });
  // Primer ChatGPT brez povabljenih ostane v korakih z deljenim osipom.
  assert.deepEqual(U.flowPublic({ started: 6, pre: 6, paired: 5, dropped: 1, waiting: 0, cutByEnd: 0 }, ctx(none)), { started: "5+", nPre: "5+", nPaired: "5+", dropped: "< 5", waiting: "< 5", cutByEnd: "< 5", flowLevel: 0 });
  // Večji pilot ostane podroben.
  assert.deepEqual(U.flowPublic({ started: 40, pre: 38, paired: 25, dropped: 8, waiting: 3, cutByEnd: 2 }, ctx({ preA: 15, preB: 15, pairA: 10, pairB: 10 }, 45)), {
    started: "40+", nPre: "35+", nPaired: "25+", dropped: "5+", waiting: "< 5", cutByEnd: "< 5", flowLevel: 0,
  });
});

test("AUDIT-247: skrite vrednosti poteka imajo v izvozu Markdown in v pogledu pojasnilo", () => {
  withDb(({ db }) => {
    const r = pilotTasksReport(db);
    Object.assign(r.impact.quiz, { started: "20+", nPre: "20+", nPaired: "5+", dropped: "–", waiting: "–", cutByEnd: "–", flowLevel: 1 });
    const md = pilotTasksMarkdown(r);
    assert.match(md, /odpadli – \(drugega niso končali/);
    assert.match(md, /»–« je skrito, ker bi se iz tega dala izračunati skupina z manj kot 5 udeleženci \(AUDIT-247\)/);
    r.impact.quiz.flowLevel = 0;
    assert.doesNotMatch(pilotTasksMarkdown(r), /je skrito, ker/);
  });
});
