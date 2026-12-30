// Začetna stran po stopnji (public/zacetna.js): vrstni red kartic in kartica stopnje.
import test from "node:test";
import assert from "node:assert/strict";
import { vrstniRed, VRSTNI_RED, uvrstiKartice, izpitnoObdobje, izpitniRoki, stageCardHtml, stageRows, xpCardHtml, maturaPonudbaHtml, pathUnitsHtml } from "../../public/zacetna.js";

import SL from "../../public/i18n/sl.js";

// Slovenska besedila brez brskalnika (public/i18n.js potrebuje document).
const t = (k, p = {}) => {
  let v = SL[k] ?? k;
  if (typeof v === "object") v = v.other;
  return v.replace(/\{(\w+)\}/g, (_, x) => p[x] ?? "");
};
const esc = (s) => String(s).replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);

test("vrstni red kartic po stopnji; SŠ da Urnik na vrh samo ob testu v 14 dneh", () => {
  assert.equal(vrstniRed("OS")[0], "xp-card");
  assert.equal(vrstniRed("FAKS")[0], "stage-card");
  assert.deepEqual(vrstniRed("SS", null), VRSTNI_RED.SS);
  assert.deepEqual(vrstniRed("SS", { upcoming: [{ kind: "test", daysLeft: 3 }] }), VRSTNI_RED.SS_TEST);
  assert.deepEqual(vrstniRed("SS", { upcoming: [{ kind: "test", daysLeft: 20 }] }), VRSTNI_RED.SS);
  assert.deepEqual(vrstniRed("SS", { upcoming: [{ kind: "naloga", daysLeft: 1 }] }), VRSTNI_RED.SS);
  assert.deepEqual(vrstniRed("???"), VRSTNI_RED.OS);
  // Vsaka stopnja ima iste tri kartice (nič se ne skrije, le vrstni red).
  for (const order of Object.values(VRSTNI_RED)) assert.deepEqual([...order].sort(), ["schedule-card", "stage-card", "xp-card"]);
});

// Najmanjši nadomestek za DOM: seznam otrok z insertBefore (anchor null = na konec).
function lazniSide(ids) {
  const kids = ids.map((id) => ({ id }));
  const side = {
    kids,
    querySelector: (sel) => kids.find((k) => `#${k.id}` === sel) || null,
    insertBefore(el, anchor) {
      kids.splice(kids.indexOf(el), 1);
      kids.splice(anchor ? kids.indexOf(anchor) : kids.length, 0, el);
    },
  };
  for (const k of kids) {
    k.parentElement = side;
    Object.defineProperty(k, "nextElementSibling", { get: () => kids[kids.indexOf(k) + 1] || null });
  }
  return side;
}

test("uvrstiKartice: kartice pod izbiro načina in bližnjicami cilja, ostale ostanejo nad njimi", () => {
  // j, 9. 12. 2026: načini učenja so vidni brez drsenja, zato so kartice pod njimi.
  const side = lazniSide(["goal-line", "level-card", "modebar", "goal-modes", "xp-card", "schedule-card", "stage-card"]);
  const ids = () => side.kids.map((k) => k.id);
  uvrstiKartice(side, VRSTNI_RED.FAKS);
  assert.deepEqual(ids(), ["goal-line", "level-card", "modebar", "goal-modes", "stage-card", "schedule-card", "xp-card"]);
  uvrstiKartice(side, VRSTNI_RED.OS);
  assert.deepEqual(ids(), ["goal-line", "level-card", "modebar", "goal-modes", "xp-card", "stage-card", "schedule-card"]);
  uvrstiKartice(null, VRSTNI_RED.OS); // brez pogleda ne pade
  // Tudi iz starega vrstnega reda (kartice nad načini, npr. star predpomnjen index.html) gredo kartice pod načine.
  const star = lazniSide(["goal-line", "xp-card", "schedule-card", "stage-card", "goal-modes", "modebar"]);
  uvrstiKartice(star, VRSTNI_RED.SS);
  assert.deepEqual(star.kids.map((k) => k.id), ["goal-line", "goal-modes", "modebar", "xp-card", "schedule-card", "stage-card"]);
});

test("uvrstiKartice: mnenje in namestitev tik pod današnjim treningom, nikoli nad njim", () => {
  const side = lazniSide(["goal-line", "modebar", "goal-modes", "feedback-card", "install-card", "xp-card", "schedule-card", "stage-card"]);
  const ids = () => side.kids.map((k) => k.id);
  uvrstiKartice(side, VRSTNI_RED.SS);
  assert.deepEqual(ids(), ["goal-line", "modebar", "goal-modes", "xp-card", "feedback-card", "install-card", "schedule-card", "stage-card"]);
  uvrstiKartice(side, VRSTNI_RED.SS_TEST);
  assert.deepEqual(ids(), ["goal-line", "modebar", "goal-modes", "schedule-card", "stage-card", "xp-card", "feedback-card", "install-card"]);
});

test("stageRows: kar odpre kartica stopnje, bližnjice cilja ne ponovijo", () => {
  assert.deepEqual(stageRows("OS", { games: true }), ["games"]);
  assert.deepEqual(stageRows("OS", { games: false }), []);
  assert.deepEqual(stageRows("SS", { exams: true }), ["exams"]);
  assert.deepEqual(stageRows("SS", { exams: false }), []);
  assert.deepEqual(stageRows("FAKS"), ["textbook"]);
});

test("izpitno obdobje in izpitni roki iz Urnika", () => {
  assert.equal(izpitnoObdobje(10), "winter"); // november
  assert.equal(izpitnoObdobje(0), "winter");
  assert.equal(izpitnoObdobje(4), "summer"); // maj
  assert.equal(izpitnoObdobje(7), "autumn"); // avgust
  const sch = { upcoming: [{ kind: "test", name: "T", daysLeft: 1 }, { kind: "kolokvij", name: "Analiza 1", daysLeft: 4 }, { kind: "izpit", name: "Fizika", daysLeft: 30 }, { kind: "ustno", name: "Kemija", daysLeft: 40 }, { kind: "izpit", name: "Linearna algebra", daysLeft: 50 }] };
  assert.deepEqual(izpitniRoki(sch).map((e) => e.name), ["Analiza 1", "Fizika", "Kemija"]);
  assert.deepEqual(izpitniRoki(null), []);
});

test("kartica stopnje: OŠ igre (razen skritih), SŠ matura (samo slovenski sistem), faks Moj študij in roki", () => {
  assert.match(stageCardHtml("OS", { games: true, t, esc }), /data-home-go="games"/);
  assert.equal(stageCardHtml("OS", { games: false, t, esc }), "");
  assert.match(stageCardHtml("SS", { exams: true, t, esc }), /data-home-go="exams"/);
  assert.equal(stageCardHtml("SS", { exams: false, t, esc }), "");
  const empty = stageCardHtml("FAKS", { schedule: { upcoming: [] }, t, esc, now: new Date(2026, 10, 4) });
  assert.match(empty, /data-home-go="textbook"/);
  assert.match(empty, /Zimsko izpitno obdobje/);
  assert.match(empty, /Vpiši roke/);
  const full = stageCardHtml("FAKS", { schedule: { upcoming: [{ kind: "kolokvij", name: "Analiza <1>", daysLeft: 2 }] }, t, esc });
  assert.match(full, /Analiza &#60;1&#62;/, "ime roka je ubežano");
  assert.match(full, /čez 2 dni/);
  assert.doesNotMatch(full, /Vpiši roke/);
});

test("kartica na vrhu Učne poti (skupna app.js in strežniku): Današnji trening, pri cilju matura »Danes«", () => {
  const xp = { total: 0, today: 0, goal: 50, week: 0, streak: 0 };
  const p = { next: { id: "t1", name: "Ulomki <1>" }, xp };
  const plain = xpCardHtml(t, { p, done: false, scan: true, games: false });
  assert.match(plain, /class="hero" data-ne-prekrij>[^]*data-daily/);
  assert.match(plain, /data-open="t1"[^]*Ulomki &lt;1&gt;/);
  assert.doesNotMatch(plain, /hero danes|data-danes/);
  // Brez koraka za danes (nič na vrsti, ni šibke teme) ostane Današnji trening.
  assert.equal(xpCardHtml(t, { p: { ...p, danes: { due: 0, review: 0, next: null, minutes: 15, odsoten: 0 } }, done: false, scan: true, games: false }), plain);
  const leto = new Date().getFullYear() + 1;
  const danes = xpCardHtml(t, { p: { ...p, danes: { due: 2, review: 6, next: { id: "t9", name: "Funkcije" }, minutes: 9, odsoten: 4 } }, done: false, scan: true, games: true, goalDate: `${leto}-05-29` });
  assert.match(danes, /class="hero danes" data-ne-prekrij[^]*data-danes-review/);
  assert.match(danes, /Matura\u00a0· še \d+ dni/);
  assert.match(danes, /class="danes-back"/, "po vsaj 3 dneh odsotnosti pozdrav");
  assert.match(danes, /data-scan-home[^]*class="next-row" data-daily[^]*data-dnevna[^]*xp-stats/, "Današnji trening kot vrstica pod skenerjem");
  assert.doesNotMatch(danes, /data-open="t1"/);
  const tema = xpCardHtml(t, { p: { ...p, danes: { due: 0, review: 0, next: { id: "t9", name: "Funkcije" }, minutes: 15, odsoten: 0 } }, done: true, scan: false, games: false });
  assert.match(tema, /data-danes-topic="t9"/);
  assert.doesNotMatch(tema, /danes-back|data-danes-review/);
});

test("ponudba »cilj matura«: samo star profil maturanta brez cilja in brez odločitve", () => {
  const m = { school_system: "SI", educational_track: "SREDNJA_SOLA", subject: "MAT", curriculum_level: "4. letnik OR" };
  assert.match(maturaPonudbaHtml(t, m), /data-matura-offer="yes"[^]*data-matura-offer="no"/);
  assert.equal(maturaPonudbaHtml(t, { ...m, matura_offer: 1 }), "");
  assert.equal(maturaPonudbaHtml(t, { ...m, goal: "matura", goal_date: "2027-05-29" }), "");
  assert.equal(maturaPonudbaHtml(t, { ...m, curriculum_level: "3. letnik" }), "");
});

// UX-112 (j 1. 12. 2026): gumb pri sklopu je »Test sklopa«, »Preizkus znanja« ostane samo preizkusu v pilotu.
test("sklop na Učni poti: gumb »Test sklopa« (pred priporočenim sklopom »Preskoči sklop s testom«), ne »Preizkus znanja«", () => {
  const tema = (id, status) => ({ id, name: id, status, practice: true, level: 1, due: false });
  const sklop = (o) => ({ title: "Ulomki", progress: 0.5, hasPractice: true, started: true, mastered: false, ahead: false, topics: [tema("a", "mastered"), tema("b", "learning")], ...o });
  const html = pathUnitsHtml(t, { next: null, units: [sklop(), sklop({ ahead: true, started: false, suggest: { unit: "Ulomki" } }), sklop({ mastered: true, progress: 1 })] });
  const gumbi = [...html.matchAll(/data-placement="(\d+)">[^]*?<\/svg>([^<]*)<\/button>/g)].map((m) => [m[1], m[2]]);
  assert.deepEqual(gumbi, [["0", "Test sklopa"], ["1", "Preskoči sklop s testom"]], "osvojen sklop (2) gumba nima");
  assert.doesNotMatch(html, /[Pp]reizkus/);
  assert.equal(t("session.placement"), "Test sklopa", "naslov seje testa sklopa");
  assert.equal(t("xp.r.placement"), "Test sklopa", "XP za opravljen test sklopa");
  assert.equal(t("pn.quizTitle"), "Preizkus znanja", "preizkus v pilotu ostane »Preizkus znanja«");
});

test("AUDIT-319: kartica na vrhu Učne poti se izriše tudi brez povzetka XP (pot iz paketa vaj brez povezave)", () => {
  const html = xpCardHtml(t, { p: { next: { id: "t1", name: "Ulomki" } }, done: false, scan: false, games: false });
  assert.match(html, /data-open="t1"/);
  assert.match(html, /<div class="xp-stats"><\/div>/);
});
