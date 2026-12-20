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

// Vse kombinacije: na vsako obliko do 14 končanih prvega (preA, preB), od tega pari (pairA, pairB), u začetih brez konca,
// ostanek razdeljen na odpadle, čakajoče in skrajšano okno. Javno je: flowPublic (začeli, končali prvega, končali oba,
// trojica osipa) in velikosti zaprtih paketov po obliki (byForm, shownPre, shownPaired, byOrder: block po PRAG). Za vsak
// javni podpis mora imeti vsaka neničelna vrednost poteka vsaj dve možni pravi vrednosti. Preverjamo podpise s
// »končali prvega« in »začeli« pod 15 (meje zanke jih ne obrežejo).
test("AUDIT-247: iz vseh javnih števil poteka in paketov se nobena neničelna skupina ne da izračunati", () => {
  const M = 14;
  const blk = (n) => U.block(Array(n).fill(0), PRAG).length;
  const seen = new Map();
  for (let preA = 0; preA <= M; preA++)
    for (let preB = 0; preB <= M; preB++)
      for (let pairA = 0; pairA <= preA; pairA++)
        for (let pairB = 0; pairB <= preB; pairB++) {
          const pre = preA + preB;
          const paired = pairA + pairB;
          const rest = pre - paired;
          const blocks = [blk(preA), blk(preB), blk(pairA), blk(pairB)].join(",");
          // Začeli brez konca (u) so neomejeni; začeli so v podpisu le kot korak, zato je dovolj en u na korak (do 14).
          const us = [...new Map(Array.from({ length: M + 1 }, (_, u) => [U.stepN(pre + u, PRAG), u])).values()];
          for (const u of us)
            for (let d = 0; d <= rest; d++)
              for (let w = 0; w <= rest - d; w++) {
                const c = rest - d - w;
                const s = U.flowPublic({ started: pre + u, pre, paired, dropped: d, waiting: w, cutByEnd: c }, PRAG);
                const key = `${s.started}|${s.nPre}|${s.nPaired}|${s.dropped}|${s.waiting}|${s.cutByEnd}|${blocks}`;
                let v = seen.get(key);
                if (!v) seen.set(key, (v = { shown: s, nPre: new Set(), nPaired: new Set(), dropped: new Set(), waiting: new Set(), cutByEnd: new Set() }));
                v.nPre.add(pre);
                v.nPaired.add(paired);
                v.dropped.add(d);
                v.waiting.add(w);
                v.cutByEnd.add(c);
              }
        }
  let checked = 0;
  for (const [key, v] of seen) {
    if (![0, "< 5", "5+", "10+"].includes(v.shown.nPre) || ![0, "< 5", "5+", "10+"].includes(v.shown.started)) continue;
    checked++;
    for (const k of ["nPre", "nPaired", "dropped", "waiting", "cutByEnd"])
      if (v.shown[k] !== 0) assert.ok(v[k].size >= 2, `${k} se da izračunati iz ${key}: ${[...v[k]]}`);
  }
  assert.ok(checked > 300, `preverjenih podpisov ${checked}`);
  // Primer ChatGPT in robni primeri iz pregleda #1564.
  assert.deepEqual(U.flowPublic({ started: 6, pre: 6, paired: 5, dropped: 1, waiting: 0, cutByEnd: 0 }, PRAG), { started: "5+", nPre: "5+", nPaired: "5+", dropped: "< 5", waiting: "< 5", cutByEnd: "< 5" });
  assert.deepEqual(U.flowPublic({ started: 8, pre: 8, paired: 0, dropped: 4, waiting: 4, cutByEnd: 0 }, PRAG), { started: "5+", nPre: "5+", nPaired: 0, dropped: "< 5", waiting: "< 5", cutByEnd: "< 5" });
});
