// AUDIT-194 in AUDIT-200: uradni datum izpita na kartici Pripravljenost (public/vadnica.js readinessHtml) in »Danes«
// (public/zacetna.js heroHtml). Matura: dan pisnega izpita po vrsti mature in predmetu (koledar RIC 2027), ločen od
// samodejnega cilja maturanta; ročni cilj ima prednost in se ne prepiše. NPZ 9: tretji predmet le s ministrovega
// seznama za šolsko leto (2026/27 FIZ pogojno s povezavo na seznam, KEM in BIO brez uradnega datuma).
// Star samodejni 29. 5. 2027 z izklopljenim opomnikom se le prikaže kot uradni dan (efektivniDatum), shranjen ostane.
// Kartico izrišemo z dejansko funkcijo iz vadnica.js (modul potrebuje brskalnik, zato jo vzamemo iz izvorne kode),
// datum naprave je zaklenjen z mock.timers.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import vm from "node:vm";
import SL from "../../public/i18n/sl.js";
import * as cilj from "../../public/goal-data.js";
import { odstevanje, heroHtml } from "../../public/zacetna.js";
import { jeOs } from "../../public/stopnja.js";
import { LOCILO, zdruzi } from "../../public/datum.js";
import { openDb } from "../../server/db.js";
import { childWeek } from "../../server/accounts/weekly.js";
import { createSettingsTools } from "../../server/instruktor/chat-settings.js";

const t = (k, p = {}) => {
  let v = SL[k] ?? k;
  if (typeof v === "object") v = v.other;
  return v.replace(/\{(\w+)\}/g, (_, x) => p[x] ?? "");
};
const esc = (s) => String(s ?? "").replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);
const ms = (d) => Date.parse(`${d}T10:00:00`);

const src = fs.readFileSync(new URL("../../public/vadnica.js", import.meta.url), "utf8");
const zacetek = src.indexOf("function readinessHtml(c)");
const readinessSrc = src.slice(zacetek, src.indexOf("\n}\n", zacetek) + 2);
const siGoalSrc = src.match(/^const siGoal = .*$/m)?.[0];

// Kartica Pripravljenost za profil (settings) in izpit c = { exam, subject }.
function kartica(settings, c) {
  assert.ok(zacetek >= 0 && siGoalSrc, "readinessHtml in siGoal v public/vadnica.js");
  const ctx = vm.createContext({
    state: { student: { settings } },
    ...{ validDate: cilj.validDate, efektivniDatum: cilj.efektivniDatum, tretjiSeznam: cilj.tretjiSeznam },
    ...{ t, jeOs, LOCILO, escapeHtml: esc, icon: () => "", NODE: {}, levelLabel: String, siExamName: (e) => e },
    fmtDate: cilj.fmtDateSl,
    countdown: (d) => odstevanje(t, d),
  });
  vm.runInContext(`${siGoalSrc}\n${readinessSrc}\nthis.readinessHtml = readinessHtml;`, ctx);
  return ctx.readinessHtml({ readiness: { percent: 0, weakest: [] }, ...c });
}
// Obrazec cilja (Nastavitve in nov profil) iz public/goal.js goalFieldsHtml, enako kot kartica: modul potrebuje brskalnik.
const goalSrc = fs.readFileSync(new URL("../../public/goal.js", import.meta.url), "utf8");
const zacetekObrazca = goalSrc.indexOf("export function goalFieldsHtml(");
const obrazecSrc = goalSrc.slice(zacetekObrazca, goalSrc.indexOf("\n}\n", zacetekObrazca) + 2).replace(/^export /, "");
function obrazec(settings) {
  assert.ok(zacetekObrazca >= 0, "goalFieldsHtml v public/goal.js");
  const ctx = vm.createContext({
    ...{ t, esc, icon: () => "", zdruzi, goalsFor: cilj.goalsFor, DEFAULT_GOAL: cilj.DEFAULT_GOAL, datumCilja: cilj.datumCilja, OPOMNIK_URA: cilj.OPOMNIK_URA },
    ...{ goalName: (g) => t(`goal.${g}`), countdown: (d) => odstevanje(t, d), fmtDate: cilj.fmtDateSl },
  });
  vm.runInContext(`${obrazecSrc}\nthis.goalFieldsHtml = goalFieldsHtml;`, ctx);
  const h = ctx.goalFieldsHtml(settings, { withReminder: true });
  const txt = (re) => (h.match(re)?.[1] || "").replace(/<[^>]+>/g, " ").replace(/\s+/g, " ").trim();
  return { datum: h.match(/name="goal_date"[^>]*value="([^"]*)"/)?.[1], odstevanje: txt(/class="goal-countdown"[^>]*>([\s\S]*?)<\/p>/), opomba: txt(/class="gr-text"><b[^>]*>[^<]*<\/b><small class="muted">([^<]*)<\/small>/) };
}

// Vrstica z datumom kot besedilo (brez oznak) ali null, ko kartica datuma nima (vpraša za svojega).
const vrstica = (html) => {
  const m = html.match(/<p class="er-when">([\s\S]*?)<\/p>/);
  return m ? m[1].replace(/<[^>]+>/g, " ").replace(/\s+/g, " ").trim() : null;
};

const SS4 = { educational_track: "SREDNJA_SOLA", curriculum_level: "4. letnik OR", subject: "MAT" };
const OS9 = { educational_track: "OSNOVNA_SOLA", curriculum_level: "9. razred", subject: "MAT" };

test("AUDIT-194: nov maturant na 30. 5. 2027 – Danes in Pripravljenost: pisna matematika čez 6 dni, BIO/FIZ/KEM svoj dan", (tt) => {
  tt.mock.timers.enable({ apis: ["Date"], now: ms("2026-12-16") });
  const s = openDb(":memory:").createStudent("Ana", SS4).settings;
  assert.deepEqual([s.goal, s.goal_date, s.goal_reminder], ["matura", "2027-06-05", false], "samodejni cilj = dan pisne matematike, opomnik izklopljen");

  tt.mock.timers.setTime(ms("2027-05-30"));
  assert.match(cilj.goalPrompt(s), /cilj učenca: matura \(5\. 6\. 2027, še 6 dni\)$/, "inštruktor ne dobi »že mimo«");
  const [danes] = heroHtml(t, { danes: { next: { id: "MAT-SS-4/Odvod", name: "Odvod" }, minutes: 15, odsoten: 0 } }, false, cilj.datumCilja(s));
  assert.match(danes, /še 6 dni/);
  assert.doesNotMatch(danes, /že mimo/);

  const uradno = t("ready.officialPisni");
  const roki = { MAT: ["5. 6. 2027", 6], BIO: ["14. 6. 2027", 15], FIZ: ["16. 6. 2027", 17], KEM: ["18. 6. 2027", 19] };
  for (const [subject, [datum, n]] of Object.entries(roki)) {
    const v = vrstica(kartica(s, { exam: "MATURA", subject }));
    assert.ok(v?.includes(datum) && v.includes(`še ${n} dni`) && v.includes(uradno), `${subject}: ${v}`);
  }
  assert.ok(vrstica(kartica(s, { exam: "POKLICNA", subject: "MAT" })).includes("5. 6. 2027"), "poklicna matura, matematika");
  assert.ok(!vrstica(kartica(s, { exam: "MATURA", subject: "MAT" })).includes(t("ready.officialMatura")), "ne več »začetek roka«");
});

test("AUDIT-194: ročni cilj ostane nespremenjen in ni označen kot uraden; star 29. 5. se ne prepiše", (tt) => {
  tt.mock.timers.enable({ apis: ["Date"], now: ms("2026-12-16") });
  const store = openDb(":memory:");
  const rocni = store.createStudent("Bor", { ...SS4, goal: "matura", goal_date: "2027-06-01", goal_reminder: true }).settings;
  assert.deepEqual([rocni.goal, rocni.goal_date, rocni.goal_reminder], ["matura", "2027-06-01", true]);
  // Ponudba »cilj matura« ga ne ponudi znova, samodejni cilj ga ne povozi.
  assert.ok(!cilj.ponudiMaturo(rocni));

  tt.mock.timers.setTime(ms("2027-05-30"));
  for (const subject of ["MAT", "BIO"]) {
    const html = kartica(rocni, { exam: "MATURA", subject });
    assert.ok(vrstica(html).includes("1. 6. 2027") && vrstica(html).includes("še 2 dni"), subject);
    assert.doesNotMatch(html, /er-official/, `${subject}: ročni datum ni uraden`);
  }
  // Ročni 29. 5. 2027 z vklopljenim opomnikom (privzetiCilj ga ni nikoli vklopil) ostane učenčev: »že mimo«.
  const rocni29 = { ...SS4, goal: "matura", goal_date: "2027-05-29", goal_reminder: true };
  assert.equal(cilj.samodejniDatum(rocni29), false);
  const v = vrstica(kartica(rocni29, { exam: "MATURA", subject: "MAT" }));
  assert.ok(v.includes("29. 5. 2027") && v.includes(t("goal.past")), v);
  assert.match(cilj.goalPrompt(rocni29), /matura \(29\. 5\. 2027, že mimo\)$/);
  assert.match(heroHtml(t, { danes: { next: { id: "x", name: "Odvod" }, minutes: 15, odsoten: 0 } }, false, cilj.datumCilja(rocni29))[0], /že mimo/);
});

test("AUDIT-194: obstoječi profil s samodejnim 29. 5. 2027 (opomnik izklopljen) na 30. 5. – Danes, inštruktor in kartica: še 6 dni", (tt) => {
  tt.mock.timers.enable({ apis: ["Date"], now: ms("2027-05-30") });
  const star = { ...SS4, goal: "matura", goal_date: "2027-05-29", goal_reminder: false };
  const prej = JSON.stringify(star);
  assert.equal(cilj.samodejniDatum(star), true);
  assert.equal(cilj.datumCilja(star), "2027-06-05");
  assert.match(cilj.goalPrompt(star), /cilj učenca: matura \(5\. 6\. 2027, še 6 dni\)$/);
  const [danes] = heroHtml(t, { danes: { next: { id: "x", name: "Odvod" }, minutes: 15, odsoten: 0 } }, false, cilj.datumCilja(star));
  assert.match(danes, /še 6 dni/);
  const v = vrstica(kartica(star, { exam: "MATURA", subject: "MAT" }));
  assert.ok(v.includes("5. 6. 2027") && v.includes("še 6 dni") && v.includes(t("ready.officialPisni")), v);
  assert.ok(vrstica(kartica(star, { exam: "MATURA", subject: "BIO" })).includes("14. 6. 2027"));
  assert.equal(JSON.stringify(star), prej, "shranjeni datum se ne prepiše");
  // Vrstica v prihodnjem letu brez poklicne mature ne sme podreti izračuna.
  cilj.MATURA_ROKI.push({ leto: "2027/28", MATURA: {} });
  try {
    assert.equal(cilj.samodejniDatum({ ...SS4, goal: "matura", goal_date: "2027-06-01" }), false);
    assert.equal(cilj.samodejniDatum({ ...SS4, goal: "matura" }), false);
  } finally {
    cilj.MATURA_ROKI.pop();
  }
});

test("AUDIT-200: NPZ 9 – KEM in BIO brez uradnega datuma, FIZ le pogojno s seznamom, MAT 1. 4. 2027", (tt) => {
  tt.mock.timers.enable({ apis: ["Date"], now: ms("2026-12-16") });
  const s = { ...OS9, goal: "sprotno", goal_date: "" };
  for (const subject of ["KEM", "BIO"]) {
    const html = kartica(s, { exam: "NPZ9", subject });
    assert.equal(vrstica(html), null, `${subject}: brez uradnega datuma`);
    assert.doesNotMatch(html, /24\. 3\. 2027|er-official/);
    assert.match(html, /<div class="er-form" >/, `${subject}: kartica vpraša za datum`);
  }
  const fiz = kartica(s, { exam: "NPZ9", subject: "FIZ" });
  assert.ok(vrstica(fiz).includes("24. 3. 2027") && vrstica(fiz).includes(t("ready.officialTretji")), vrstica(fiz));
  assert.match(fiz, /<a href="https:\/\/www\.gov\.si\/novice\/2026-09-01-nacionalno-preverjanje-znanja-v-solskem-letu-20262027\/" target="_blank" rel="noopener">/);
  for (const exam of ["NPZ9", "NPZ6"]) {
    const html = kartica(s, { exam, subject: "MAT" });
    assert.ok(vrstica(html).includes("1. 4. 2027") && vrstica(html).includes(t("ready.official")), exam);
    assert.doesNotMatch(html, /gov\.si|tretji predmet/, `${exam} MAT: brez pogoja`);
  }
  // Ročni datum cilja NPZ ima prednost in ni označen kot uraden.
  const rocni = kartica({ ...OS9, goal: "npz", goal_date: "2027-03-20" }, { exam: "NPZ9", subject: "FIZ" });
  assert.ok(vrstica(rocni).includes("20. 3. 2027"));
  assert.doesNotMatch(rocni, /er-official/);
});

test("AUDIT-194: »Danes« dobi datum iz datumCilja v odjemalcu in strežniku (isti izračun kot kartica)", () => {
  const vir = (f) => fs.readFileSync(new URL(`../../${f}`, import.meta.url), "utf8");
  for (const f of ["public/app.js", "server/jedro/pot-takoj.js"]) assert.ok(vir(f).includes("goalDate: datumCilja("), f);
});

test("AUDIT-194: obrazec cilja, tedensko poročilo in orodje nastavitev inštruktorja kažejo isti datum kot »Danes«", async (tt) => {
  tt.mock.timers.enable({ apis: ["Date"], now: ms("2027-05-30") });
  const star = { ...SS4, goal: "matura", goal_date: "2027-05-29", goal_reminder: false };
  const f = obrazec(star);
  assert.equal(f.datum, "2027-06-05");
  assert.ok(f.odstevanje.includes("še 6 dni"), f.odstevanje);
  assert.ok(f.opomba.includes("5. 6. 2027"), f.opomba);
  // Učenec vklopi opomnik in shrani: obrazec pošlje prikazani 5. 6., ki ostane uradni dan, ne postane star 29. 5. kot lasten.
  const store = openDb(":memory:");
  const id = store.createStudent("Ana", { ...SS4, goal: "matura" }).id;
  store.updateStudent(id, { settings: star });
  const shranjen = store.updateStudent(id, { settings: { goal: "matura", goal_date: f.datum, goal_reminder: true } }).settings;
  assert.deepEqual([shranjen.goal_date, shranjen.goal_reminder, cilj.samodejniDatum(shranjen), cilj.datumCilja(shranjen)], ["2027-06-05", true, true, "2027-06-05"]);
  // Ročni datumi ostanejo, kot so bili.
  assert.equal(obrazec({ ...SS4, goal: "matura", goal_date: "2027-06-01", goal_reminder: true }).datum, "2027-06-01");
  assert.equal(obrazec({ ...SS4, goal: "matura", goal_date: "2027-05-29", goal_reminder: true }).datum, "2027-05-29");
  assert.equal(obrazec({ ...OS9, goal: "npz", goal_date: "2027-03-20" }).datum, "2027-03-20");

  // Tedensko poročilo (e-pošta) in orodje get_settings za star profil.
  store.updateStudent(id, { settings: star });
  const ana = store.getStudent(id);
  assert.equal(ana.settings.goal_date, "2027-05-29", "shranjeno ostane");
  assert.deepEqual(childWeek(store.db, ana).goal, { name: childWeek(store.db, ana).goal?.name, date: "5. 6. 2027", days: 6 });
  const orodja = createSettingsTools({ store, studentId: id, conversationId: 1, pending: new Map() });
  const prof = JSON.parse((await orodja.onToolUse("get_settings", {})).content).profile;
  assert.equal(prof.goal_date, "2027-06-05");
  assert.match(cilj.goalPrompt(ana.settings), /5\. 6\. 2027, še 6 dni/);
});

test("AUDIT-194: inštruktor vklopi le opomnik pri starem samodejnem 29. 5. – shrani se 5. 6., cilj ostane samodejen", async (tt) => {
  tt.mock.timers.enable({ apis: ["Date"], now: ms("2027-05-30") });
  const store = openDb(":memory:");
  const id = store.createStudent("Ana", { ...SS4, goal: "matura" }).id;
  store.updateStudent(id, { settings: { goal: "matura", goal_date: "2027-05-29", goal_reminder: false } });
  const orodja = createSettingsTools({ store, studentId: id, conversationId: 1, pending: new Map() });
  const r = JSON.parse((await orodja.onToolUse("change_settings", { changes: { goal_reminder: "on" } })).content);
  assert.ok(r.applied.some((x) => x.setting === "goal_reminder"), JSON.stringify(r));
  const s = store.getStudent(id).settings;
  assert.deepEqual([s.goal_date, s.goal_reminder, cilj.samodejniDatum(s)], ["2027-06-05", true, true]);
  assert.match(cilj.goalPrompt(s), /matura \(5\. 6\. 2027, še 6 dni\)$/);
  assert.equal(JSON.parse((await orodja.onToolUse("get_settings", {})).content).profile.goal_date, "2027-06-05");
  // Ročni datum ali sprememba z datumom ostane, kot jo pošlje učenec; sprememba drugih polj ne doda datuma.
  const rocni = store.createStudent("Bor", { ...SS4, goal: "matura", goal_date: "2027-05-29", goal_reminder: true }).id;
  assert.equal(store.updateStudent(rocni, { settings: { goal_reminder: false } }).settings.goal_date, "2027-05-29");
  store.updateStudent(id, { settings: { goal_date: "2027-05-29", goal_reminder: false } });
  assert.equal(store.updateStudent(id, { settings: { language: "en" } }).settings.goal_date, "2027-05-29");
  assert.equal(store.updateStudent(id, { settings: { goal_reminder: true, goal_date: "2027-06-01" } }).settings.goal_date, "2027-06-01");
});

test("AUDIT-194: po izpitu samodejni cilj ostane uradni dan (»5. 6. 2027, že mimo«), ročni datum se ne spremeni", (tt) => {
  tt.mock.timers.enable({ apis: ["Date"], now: ms("2027-06-10") });
  for (const s of [{ ...SS4, goal: "matura", goal_date: "2027-05-29", goal_reminder: false }, { ...SS4, goal: "matura", goal_date: "2027-06-05", goal_reminder: false }]) {
    assert.equal(cilj.datumCilja(s), "2027-06-05", s.goal_date);
    assert.match(cilj.goalPrompt(s), /matura \(5\. 6\. 2027, že mimo\)$/);
    assert.equal(obrazec(s).datum, "2027-06-05");
  }
  const rocni = { ...SS4, goal: "matura", goal_date: "2027-06-01", goal_reminder: true };
  assert.equal(cilj.datumCilja(rocni), "2027-06-01");
  assert.match(cilj.goalPrompt(rocni), /matura \(1\. 6\. 2027, že mimo\)$/);
});

test("AUDIT-200: tretji predmet NPZ je vezan na šolsko leto (seznam in povezava v vrstici leta)", () => {
  for (const r of cilj.NPZ_ROKI) {
    assert.match(r.leto, /^\d{4}\/\d{2}$/);
    assert.ok(Array.isArray(r.tretjiPredmeti) && r.seznam.startsWith("https://"), r.leto);
  }
  assert.deepEqual(cilj.NPZ_ROKI.find((r) => r.leto === "2026/27").tretjiPredmeti, ["FIZ"]);
});
