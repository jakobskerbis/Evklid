// AUDIT-201: povzetek preizkusa znanja (Markdown za jutranji pregled) loči, koliko učencev je preizkus končalo in koliko
// jih je v prikazani analizi (zaprti paketi po PRAG za vsako obliko). Prej je »oba preizkusa (isti učenci) skupaj: 9« stalo
// ob razliki +25 odstotnih točk, izračunani samo na petih parih A→B. Ko en vrstni red še nima poročljivega paketa,
// izpis pove, da razlika kot povprečje obeh vrstnih redov še ni na voljo.
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { pilotTasksMarkdown } from "../../server/pilot/pilot-naloge.js";
import { QUIZ, impactReport, migratePilotImpact } from "../../server/pilot/pilot-ucinek.js";
import { PRAG } from "../../server/pilot/pilot-meritve.js";

// ab parov A→B (prej 3/12, po 6/12) in ba parov B→A (prej 6/12, po 3/12).
function markdown(ab, ba) {
  const { db } = openDb(":memory:");
  migratePilotImpact(db);
  let s = 0;
  const add = (sid, phase, form, k) => {
    const answers = Array.from({ length: 12 }, (_, i) => (i < k ? 1 : 0));
    db.prepare(`INSERT INTO pilot_quiz (student_id, phase, topic_id, items, answers, score, finished_at, form) VALUES (?, ?, ?, '[]', ?, ?, datetime('now', '+${s++} seconds'), ?)`).run(
      sid, phase, QUIZ.version, JSON.stringify(answers), k, form);
  };
  const pair = (f1, k1, f2, k2) => {
    const sid = Number(db.prepare("INSERT INTO students (name, settings) VALUES ('U', '{}')").run().lastInsertRowid);
    add(sid, "pre", f1, k1);
    add(sid, "post", f2, k2);
  };
  for (let i = 0; i < ab; i++) pair("A", 3, "B", 6);
  for (let i = 0; i < ba; i++) pair("B", 6, "A", 3);
  const impact = impactReport(db, PRAG, { invited: ab + ba });
  const md = pilotTasksMarkdown({ members: ab + ba, photos: 0, notes: [], minGroup: PRAG, scans: [], features: [], survey: { n: 0, avg: {}, improve: null }, impact });
  return { q: impact.quiz, md };
}
const line = (md, start) => md.split("\n").find((l) => l.startsWith(start)) || "";

test("AUDIT-201: 4 + 4 pari: brez skupne razlike", () => {
  const { md } = markdown(4, 4);
  assert.match(line(md, "- oba preizkusa"), /končali 8, v prikazani analizi 0; v tej analizi prej –, po 14 dneh –, razlika –$/);
  assert.match(line(md, "- začetni preizkus:"), /končali 8, v prikazani analizi 0; povprečje \(samo prikazana analiza\) –$/);
  assert.doesNotMatch(md, /razlika [+−]\d/, "nobene razlike");
  assert.doesNotMatch(md, /povprečje obeh vrstnih redov/);
});

test("AUDIT-201: 5 + 4 pari: 9 končanih, 5 analiziranih, +25 samo za ta nabor, uravnoteženo še ni na voljo", () => {
  const { q, md } = markdown(5, 4);
  assert.deepEqual([q.nPaired, q.shownPaired, q.nPre, q.shownPre, q.diffBalanced], [9, 5, 9, 5, null]);
  assert.equal(
    line(md, "- oba preizkusa"),
    "- oba preizkusa (isti učenci): končali 9, v prikazani analizi 5; v tej analizi prej 25 %, po 14 dneh 50 %, razlika +25 odstotnih točk (95 % interval +25 odstotnih točk do +25 odstotnih točk)",
  );
  assert.equal(line(md, "- začetni preizkus:"), "- začetni preizkus: končali 9, v prikazani analizi 5; povprečje (samo prikazana analiza) 25 %");
  assert.equal(
    line(md, "- razlika kot povprečje obeh vrstnih redov"),
    "- razlika kot povprečje obeh vrstnih redov (izravna razliko med oblikama): še ni na voljo (vrstni red B nato A še nima poročljivega paketa); razlika zgoraj velja samo za prikazano analizo",
  );
  assert.doesNotMatch(md, /skupaj: 9/, "število vseh končanih ni več ob razliki");
  // Razlaga brez primerjalne skupine ostane.
  assert.match(md, /brez primerjalne skupine ni učinek samega Evklida/);
});

test("AUDIT-201: 5 + 5 parov: 10 analiziranih, uravnotežena razlika 0", () => {
  const { q, md } = markdown(5, 5);
  assert.deepEqual([q.nPaired, q.shownPaired, q.diffBalanced], [10, 10, 0]);
  assert.match(line(md, "- oba preizkusa"), /^- oba preizkusa \(isti učenci\): končali 10, v prikazani analizi 10; v tej analizi prej 38 %, po 14 dneh 38 %, razlika \+0 odstotnih točk/);
  assert.equal(line(md, "- razlika kot povprečje obeh vrstnih redov"), "- razlika kot povprečje obeh vrstnih redov (izravna razliko med oblikama): +0 odstotnih točk");
  assert.doesNotMatch(md, /še ni na voljo/);
});
