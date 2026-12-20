// AUDIT-201: povzetek preizkusa znanja (Markdown za jutranji pregled) loči, koliko učencev je preizkus končalo in koliko
// jih je v prikazani analizi (zaprti paketi po PRAG za vsako obliko). Prej je »oba preizkusa (isti učenci) skupaj: 9« stalo
// ob razliki +25 odstotnih točk, izračunani samo na petih parih A→B. Ko en vrstni red še nima poročljivega paketa,
// izpis pove, da razlika kot povprečje obeh vrstnih redov še ni na voljo.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { openDb } from "../../server/db.js";
import { pilotTasksMarkdown } from "../../server/pilot/pilot-naloge.js";
import { QUIZ, impactReport, migratePilotImpact } from "../../server/pilot/pilot-ucinek.js";
import { PRAG } from "../../server/pilot/pilot-meritve.js";

// ab parov A→B (prej 3/12, po 6/12) in ba parov B→A (prej 6/12, po 3/12). Z gap (dni) je prvi preizkus končan pred
// 2 + gap dnevi, drugi pred 2 dnevoma; brez njega oba zdaj.
function markdown(ab, ba, gap) {
  const { db } = openDb(":memory:");
  migratePilotImpact(db);
  let s = 0;
  const add = (sid, phase, form, k) => {
    const answers = Array.from({ length: 12 }, (_, i) => (i < k ? 1 : 0));
    db.prepare(`INSERT INTO pilot_quiz (student_id, phase, topic_id, items, answers, score, finished_at, form) VALUES (?, ?, ?, '[]', ?, ?, datetime('now', '${gap != null && phase === "pre" ? -(gap + 2) : gap != null ? -2 : 0} days', '+${s++} seconds'), ?)`).run(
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
  return { q: impact.quiz, md, impact };
}
const line = (md, start) => md.split("\n").find((l) => l.startsWith(start)) || "";

test("AUDIT-201: 4 + 4 pari: brez skupne razlike", () => {
  const { md } = markdown(4, 4);
  assert.match(line(md, "- oba preizkusa"), /končali 5\+, v prikazani analizi 0; v tej analizi prej –, ob drugem preizkusu –, skupna razlika vseh parov –$/);
  assert.match(line(md, "- začetni preizkus:"), /končali 5\+, v prikazani analizi 0; povprečje \(samo prikazana analiza\) –$/);
  assert.doesNotMatch(md, /razlika [+−]\d/, "nobene razlike");
  assert.doesNotMatch(md, /povprečje obeh vrstnih redov/);
});

test("AUDIT-201: 5 + 4 pari: 9 končanih, 5 analiziranih, +25 samo za ta nabor, uravnoteženo še ni na voljo", () => {
  const { q, md } = markdown(5, 4);
  // AUDIT-247: končani samo v korakih po 5; analizirani (zaprti paketi) natančno.
  assert.deepEqual([q.nPaired, q.shownPaired, q.nPre, q.shownPre, q.diffBalanced], ["5+", 5, "5+", 5, null]);
  assert.equal(
    line(md, "- oba preizkusa"),
    "- oba preizkusa (isti učenci): končali 5+, v prikazani analizi 5; v tej analizi prej 25 %, ob drugem preizkusu 50 %, skupna razlika vseh parov +25 odstotnih točk (95 % interval skupne razlike +25 odstotnih točk do +25 odstotnih točk)",
  );
  assert.equal(line(md, "- začetni preizkus:"), "- začetni preizkus: končali 5+, v prikazani analizi 5; povprečje (samo prikazana analiza) 25 %");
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
  assert.deepEqual([q.nPaired, q.shownPaired, q.diffBalanced], ["10+", 10, 0]);
  assert.match(line(md, "- oba preizkusa"), /^- oba preizkusa \(isti učenci\): končali 10\+, v prikazani analizi 10; v tej analizi prej 38 %, ob drugem preizkusu 38 %, skupna razlika vseh parov \+0 odstotnih točk/);
  assert.equal(line(md, "- razlika kot povprečje obeh vrstnih redov"), "- razlika kot povprečje obeh vrstnih redov (izravna razliko med oblikama): +0 odstotnih točk");
  assert.doesNotMatch(md, /še ni na voljo/);
});

// Skrbniška stran: impactHtml iz public/pilot-naloge.js (modul v Node ne naloži slovarja zaslonov, zato samo funkcijo)
// s slovenskim slovarjem; vrne besedila alinej <li> in glave stolpcev.
async function webItems(impact) {
  const SL = (await import("../../public/i18n/sl.js")).default;
  const src = fs.readFileSync(new URL("../../public/pilot-naloge.js", import.meta.url), "utf8");
  const from = src.indexOf("function impactHtml(");
  const body = src.slice(from, src.indexOf("\n}\n", from) + 2);
  const t = (k, v = {}) => String(SL[k] ?? k).replace(/\{(\w+)\}/g, (m, n) => (n in v ? v[n] : m));
  const impactHtml = new Function("t", "esc", "WTP_KEY", "WTP_PAY", "WTP_AMOUNT", `${body}; return impactHtml;`)(t, String, {}, [], []);
  const html = impactHtml(impact, { pc: (x) => (x == null ? "–" : `${Math.round(x * 100)} %`), few: "" });
  return { html, li: [...html.matchAll(/<li>([^<]*)<\/li>/g)].map((m) => m[1]) };
}

// AUDIT-201 (ponovni pregled): 15 parov A→B (+25) in 5 parov B→A (−25), drugi preizkus 18 dni po prvem. Skupna razlika
// vseh parov je +12,5 (interval približno +2 do +23), povprečje obeh vrstnih redov pa 0. Interval mora biti označen kot
// interval skupne razlike, povprečje obeh vrstnih redov v svoji vrstici, in nikjer »po 14 dneh« (14 dni je le prag
// odprtja drugega preizkusa, ne izmerjeni čas).
test("AUDIT-201: 15 + 5 parov, 18 dni: interval skupne razlike, povprečje vrstnih redov posebej, brez »po 14 dneh«", async () => {
  const { q, md, impact } = markdown(15, 5, 18);
  assert.deepEqual([q.shownPaired, q.diff, q.diffBalanced, q.concept.gapDays], [20, 0.125, 0, 18]);
  assert.ok(q.ci95[0] > 0 && q.ci95[1] > 0.2, `interval ${q.ci95}`);
  // Markdown
  const paired = line(md, "- oba preizkusa");
  assert.match(paired, /ob drugem preizkusu 44 %, skupna razlika vseh parov \+13 odstotnih točk \(95 % interval skupne razlike \+2 odstotnih točk do \+23 odstotnih točk\)$/);
  assert.doesNotMatch(paired, /povprečje obeh vrstnih redov/, "povprečje vrstnih redov ni v vrstici z intervalom");
  assert.equal(line(md, "- razlika kot povprečje obeh vrstnih redov"), "- razlika kot povprečje obeh vrstnih redov (izravna razliko med oblikama): +0 odstotnih točk");
  assert.doesNotMatch(md, /14 dneh/);
  assert.match(md, /brez primerjalne skupine ni učinek samega Evklida/);
  // Skrbniška stran
  const { html, li } = await webItems(impact);
  const ci = li.filter((x) => /interval/.test(x));
  assert.deepEqual(ci, ["95-odstotni interval skupne razlike vseh parov: od +2 do +23 odstotnih točk"]);
  assert.ok(li.includes("Razlika kot povprečje obeh vrstnih redov (izravna razliko med oblikama): +0 odstotnih točk"), "svoja alineja");
  assert.ok(li.some((x) => x.includes("ob drugem preizkusu 44 %, skupna razlika vseh parov +13 odstotnih točk")), li.join("\n"));
  assert.ok(!li.some((x) => /še ni na voljo/.test(x)));
  assert.doesNotMatch(html, /14 dneh/);
  assert.match(html, /<th scope="col">Ob drugem preizkusu<\/th>/);
  assert.match(html, /Brez primerjalne skupine to ni učinek samega Evklida/);
});

test("AUDIT-201: skrbniška stran 5 + 4: povprečje vrstnih redov še ni na voljo, brez vrstice z vrednostjo", async () => {
  const { impact } = markdown(5, 4);
  const { li } = await webItems(impact);
  assert.ok(li.includes("Razlika kot povprečje obeh vrstnih redov še ni na voljo: en vrstni red še nima poročljivega paketa. Razlika zgoraj velja samo za prikazano analizo."));
  assert.ok(!li.some((x) => x.startsWith("Razlika kot povprečje obeh vrstnih redov (izravna")));
});

// Živi jeziki: nobeno besedilo poročila ne trdi »po 14 dneh« in interval nima več povprečja vrstnih redov.
test("AUDIT-201: živi jeziki: drugi preizkus brez »14«, interval skupne razlike brez {bal}", async () => {
  const { LIVE_UI_LANGUAGES } = await import("../../public/i18n/languages.js");
  const SL = (await import("../../public/i18n/sl.js")).default;
  for (const code of LIVE_UI_LANGUAGES) {
    const d = code === "sl" ? SL : JSON.parse(fs.readFileSync(new URL(`../../public/i18n/ui/${code}.json`, import.meta.url), "utf8"));
    for (const k of ["pilot.n.quizPaired", "pilot.n.quizAfter", "pilot.n.quizCiPooled", "pilot.n.quizBalanced"]) {
      assert.ok(d[k], `${code} ${k}`);
      assert.doesNotMatch(d[k], /14/, `${code} ${k}`);
    }
    assert.doesNotMatch(d["pilot.n.quizCiPooled"], /\{bal\}/, code);
    assert.match(d["pilot.n.quizBalanced"], /\{bal\}/, code);
  }
  const web = fs.readFileSync(new URL("../../public/pilot-naloge.js", import.meta.url), "utf8");
  assert.doesNotMatch(web, /"pilot\.n\.quizCi"/, "stari skupni ključ ni več v rabi");
});
