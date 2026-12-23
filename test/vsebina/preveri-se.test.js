// »Preveri se« z risbo v vprašanju, vpisom števila in razvrščanjem (public/preveri-se.js, server/vsebina/textbook.js):
// razčlenjevanje, izris (aplikacija, tisk, besedilo za inštruktorja), preverjanje odgovorov, šibke točke,
// pravila check-lesson in stari odjemalci (nameščena aplikacija brez glave x-app-kviz dobi samo izbiro).
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { parseNum, parseAnswerLine, checkNumber, demands, orderOk, orderHits, shuffled, moveItem, placeItem } from "../../public/preveri-se.js";

const here = path.dirname(fileURLToPath(import.meta.url));
const OHM = "FIZ-OS-9/upor-in-ohmov-zakon";
const QUIZ = `## Preveri se
? Kolikšen je upor, če je $U = 6\\,\\mathrm{V}$ in $I = 2\\,\\mathrm{A}$?
- $12\\,\\Omega$
~ Napetost si pomnožil s tokom namesto delil.
+ $3\\,\\Omega$
- $0{,}33\\,\\Omega$
~ Tok si delil z napetostjo, obratno.
> Upor je napetost, deljena s tokom.

? Z grafa odčitaj tok pri napetosti 4 V.
:::risba graf
opis: Premica skozi izhodišče: tok narašča z napetostjo, pri napetosti 4 V je tok 2 A.
x: 0 .. 6
y: 0 .. 3
f: x/2
:::
Odgovor zapiši v amperih.
= 2,0 A | 0,1
~ 8 | Napetost si pomnožil z 2 namesto delil.
> Pri 4 V kaže graf tok 2 A.

? Razvrsti upore od najmanjšega do največjega.
1. $1\\,\\Omega$
2. $1\\,\\mathrm{k\\Omega}$
3. $1\\,\\mathrm{M\\Omega}$
4. $1\\,\\mathrm{G\\Omega}$
> Kilo je tisoč, mega milijon, giga milijarda.
`;
const orig = fs.readFileSync(path.join(here, "..", "..", "content", "lessons", "FIZ-OS-9", "upor-in-ohmov-zakon.md"), "utf8");
const withQuiz = (quiz) => orig.replace(/^## Preveri se\n[\s\S]*?(?=^:::simboli|^<<RACUN|^## |(?![\s\S]))/m, `${quiz}\n`);
const SRC = withQuiz(QUIZ);

// Lekcije iz začasne mape (FIZ-OS-9 z novim kvizom), preden se naložijo moduli strežnika.
const tmp = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-kviz-"));
fs.cpSync(path.join(here, "..", "..", "content", "lessons", "FIZ-OS-9"), path.join(tmp, "FIZ-OS-9"), { recursive: true });
fs.writeFileSync(path.join(tmp, "FIZ-OS-9", "upor-in-ohmov-zakon.md"), SRC);
process.env.EVKLID_LESSONS = tmp;
const { parseLesson, lessonView, loadLesson, checkPlain, legacyChecks } = await import("../../server/vsebina/textbook.js");
const { lessonHtml } = await import("../../server/vsebina/textbook-print.js");
const { checkLessonSource } = await import("../../server/vsebina/lesson-check.js");
const { openDb } = await import("../../server/db.js");
const { createApp } = await import("../../server/app.js");

test("number answers: comma or point, minus variants, unit ignored, default tolerance from the shown decimals", () => {
  assert.equal(parseNum("2,30"), 2.3);
  assert.equal(parseNum(" 2.3 "), 2.3);
  assert.equal(parseNum("−4,5"), -4.5);
  assert.equal(parseNum("–4.5 m/s"), -4.5);
  assert.equal(parseNum("1 000,5 g"), 1000.5);
  assert.equal(parseNum("1,5·10^-3 mol"), 0.0015);
  assert.equal(parseNum("2e3"), 2000);
  assert.equal(parseNum("pH = 2,30"), 2.3);
  assert.equal(parseNum(""), null);
  assert.equal(parseNum("abc"), null);
  // Več števil ali nedokončan zapis ni odgovor (prej »1/2« → 1, »2 5« → 2).
  for (const x of ["1/2", "2 5", "2,5,3", "2·10³"]) assert.equal(parseNum(x), null, x);
  // »10^-4« brez množitelja je 1·10^-4 (zapis iz lekcije; j, 12. 11. 2026).
  assert.equal(parseNum("10^-4"), 0.0001);
  assert.equal(parseNum("−10^{3}"), -1000);

  const a = parseAnswerLine("2,30");
  assert.deepEqual([a.answer, a.value, a.unit], ["2,30", 2.3, ""]);
  assert.ok(Math.abs(a.tol - 0.005) < 1e-12, "brez tolerance: natančno na izpisane decimalke");
  const b = parseAnswerLine("2,5 m/s | 0,1");
  assert.deepEqual([b.answer, b.value, b.unit, b.tol], ["2,5", 2.5, "m/s", 0.1]);
  assert.equal(parseAnswerLine("-3 | 0").answer, "−3");
  assert.equal(parseAnswerLine("1,5·10^-3 mol/L").answer, "$1{,}5\\cdot 10^{-3}$", "potenca kot formula");
  assert.equal(parseAnswerLine("$2{,}5$"), null, "vrednost brez $");
  assert.equal(parseAnswerLine("dva"), null);
  assert.equal(parseAnswerLine("2 | -1"), null, "negativna toleranca");

  const c = { value: 2.3, tol: 0.005, wrong: [{ value: 5.3 }, { value: -2.3 }] };
  assert.deepEqual(checkNumber(c, "2,3"), { ok: true, wrong: -1 });
  assert.equal(checkNumber(c, "2.304").ok, true);
  assert.equal(checkNumber(c, "2,31").ok, false);
  assert.equal(checkNumber(c, "2,30 mol/L").ok, true, "enota se ne upošteva");
  assert.equal(checkNumber(c, "5,3").wrong, 0);
  assert.equal(checkNumber(c, "−2,30").wrong, 1, "tipična napačna vrednost z isto toleranco");
  assert.equal(checkNumber(c, "7").wrong, -1);
  assert.equal(checkNumber(c, "   ").empty, true);
});

test("ordering: shuffle is stable per question and never already solved; tap and arrows", () => {
  for (let n = 2; n <= 6; n++)
    for (const key of ["a", "b", "Razvrsti upore", "x\ny"]) {
      const s = shuffled(n, key);
      assert.deepEqual([...s].sort(), Array.from({ length: n }, (_, i) => i));
      assert.ok(!s.every((v, i) => v === i), `${n} ${key}: že urejeno`);
      assert.deepEqual(shuffled(n, key), s, "enako ob vsakem nalaganju");
    }
  const c = { items: ["a", "b", "c"] };
  assert.equal(orderOk(c, [0, 1, 2]), true);
  assert.equal(orderOk(c, [1, 0, 2]), false);
  assert.equal(orderHits([1, 0, 2]), 1);
  assert.deepEqual(moveItem([2, 0, 1], 0, 1), [0, 2, 1]);
  assert.deepEqual(moveItem([2, 0, 1], 0, -1), [2, 0, 1], "prvi ne gre više");
  // Dotik po vrsti: 0, nato 1, nato 2 → urejeno.
  let st = { order: [2, 0, 1], placed: 0 };
  for (const want of [0, 1, 2]) st = placeItem(st.order, st.placed, st.order.indexOf(want));
  assert.deepEqual(st, { order: [0, 1, 2], placed: 3 });
  assert.deepEqual(placeItem([0, 2, 1], 1, 0), { order: [0, 2, 1], placed: 1 }, "že postavljen ostane");
});

test("parse: choice keeps its old shape, number and ordering get a type, a figure stays a whole block", () => {
  const { checks } = parseLesson(SRC);
  assert.equal(checks.length, 3);
  const [mc, num, ord] = checks;
  assert.deepEqual(Object.keys(mc), ["q", "options", "correct", "why", "optionWhy"], "izbira brez polja type");
  assert.equal(mc.correct, 1);
  assert.equal(num.type, "stevilo");
  assert.deepEqual([num.answer, num.value, num.tol, num.unit], ["2,0", 2, 0.1, "A"]);
  assert.deepEqual(num.wrong, [{ answer: "8", value: 8, tol: 0.5, why: "Napetost si pomnožil z 2 namesto delil." }]);
  assert.match(num.q, /^Z grafa odčitaj tok pri napetosti 4 V\.\n\n:::risba graf\nopis: .*\nx: 0 \.\. 6\ny: 0 \.\. 3\nf: x\/2\n:::\n\nOdgovor zapiši v amperih\.$/);
  assert.equal(ord.type, "razvrsti");
  assert.equal(ord.q, "Razvrsti upore od najmanjšega do največjega.");
  assert.equal(ord.items.length, 4);
  assert.equal(ord.items[0], "$1\\,\\Omega$");
  assert.deepEqual(parseLesson(SRC).checks[2].shown, ord.shown, "isti premešani vrstni red ob ponovnem branju");
  // Vprašanje brez odgovora ali z eno možnostjo se ne pokaže (kot prej).
  assert.equal(parseLesson("## Preveri se\n? Samo vprašanje\n? Ena\n+ a\n").checks.length, 0);
});

test("render: app (figure as SVG), print and PDF key, plain text for the tutor", () => {
  const v = lessonView(OHM);
  const [mc, num, ord] = v.lesson.checks;
  assert.equal(mc.q, loadLesson(OHM).checks[0].q, "izbira brez risbe nespremenjena");
  assert.match(num.q, /<figure class="risba"><svg class="rs"[^>]*aria-label="Premica skozi izhodišče/);
  assert.ok(!num.q.includes(":::"), "risba izrisana, ne surov blok");
  assert.match(num.q, /Odgovor zapiši v amperih\.$/);
  assert.equal(ord.shown.length, 4);

  const t = { id: OHM, name: "Ohmov zakon", unit: "Elektrika", goals: "" };
  const html = lessonHtml(t, loadLesson(OHM), 1);
  assert.match(html, /<svg class="rs"/, "risba v tisku");
  assert.ok(!html.includes(":::risba"));
  assert.match(html, /Odgovor: ____________ A/);
  assert.match(html, /<b>2,0 A<\/b>/, "rešitev: vrednost z enoto");
  assert.match(html, /Če dobiš 8 A:/, "tipična napačna vrednost z razlago");
  const letters = ord.items.map((_, i) => `${"abcdefgh"[ord.shown.indexOf(i)]})`).join(" → ");
  assert.ok(html.includes(`<b>${letters}</b>`), `rešitev razvrščanja: ${letters}`);
  assert.ok(html.includes("<b>b)</b>"), "izbira kot prej");

  const plain = checkPlain(loadLesson(OHM).checks[1]);
  assert.match(plain, /\[Slika: Premica skozi izhodišče: tok narašča z napetostjo, pri napetosti 4 V je tok 2 A\.\]/);
  assert.match(plain, /Odgovor \(število\): 2,0 A/);
  assert.match(checkPlain(loadLesson(OHM).checks[2]), /Pravilni vrstni red: \$1\\,\\Omega\$ → /);
  assert.match(checkPlain(loadLesson(OHM).checks[0]), /Pravilno: b\)/);
});

test("old clients: number and ordering become multiple choice (or are left out), indices map back", () => {
  const checks = loadLesson(OHM).checks;
  const legacy = legacyChecks(checks);
  assert.deepEqual(legacy.map((x) => x.src), [0, 1, 2]);
  assert.equal(legacy[0].c, checks[0], "izbira ista");
  const num = legacy[1].c;
  assert.deepEqual([...num.options].sort(), ["2,0 A", "8 A"]);
  assert.equal(num.options[num.correct], "2,0 A");
  assert.equal(num.optionWhy[num.options.indexOf("8 A")], "Napetost si pomnožil z 2 namesto delil.");
  const ord = legacy[2].c;
  assert.ok(ord.options.length >= 3 && new Set(ord.options).size === ord.options.length);
  assert.equal(ord.options[ord.correct], checks[2].items.join(" → "));
  for (const c of legacy.map((x) => x.c)) assert.deepEqual(Object.keys(c), ["q", "options", "correct", "why", "optionWhy"]);
  // Število brez tipične napačne vrednosti ni mogoče spremeniti v izbiro: izpustimo ga, indeksi ostanejo pravilni.
  const only = legacyChecks([{ type: "stevilo", q: "x", answer: "1", value: 1, tol: 0.5, unit: "", wrong: [], why: "" }, checks[0]]);
  assert.deepEqual(only.map((x) => x.src), [1]);
});

test("check-lesson: rules per question type", () => {
  const quizErrors = (src) => checkLessonSource(src, OHM).errors.filter((e) => /vprašanj|Preveri se|risba/.test(e));
  assert.deepEqual(quizErrors(SRC), [], "veljaven kviz z vsemi tremi vrstami in risbo");
  const bad = (from, to) => quizErrors(withQuiz(QUIZ.replace(from, to))).join("\n");
  assert.match(bad("= 2,0 A | 0,1", "= 2,0 A | 0,1\n= 2"), /natanko ena vrstica »= vrednost/);
  assert.match(bad("= 2,0 A | 0,1", "= dva A"), /ni število/);
  assert.match(bad("~ 8 | Napetost si pomnožil z 2 namesto delil.", "~ 8"), /nima razlage/);
  assert.match(bad("~ 8 | Napetost", "~ 2,05 | Napetost"), /znotraj tolerance/);
  assert.match(bad("4. $1\\,\\mathrm{G\\Omega}$\n", "4. $1\\,\\mathrm{G\\Omega}$\n5. a\n6. b\n7. c\n"), /3 do 6 elementov \(zdaj 7\)/);
  assert.match(bad("3. $1\\,\\mathrm{M\\Omega}$\n4. $1\\,\\mathrm{G\\Omega}$\n", ""), /3 do 6 elementov \(zdaj 2\)/);
  assert.match(bad("3. $1\\,\\mathrm{M", "5. $1\\,\\mathrm{M"), /oštevilčeni po vrsti/);
  assert.match(bad("4. $1\\,\\mathrm{G\\Omega}$", "4. $1\\,\\mathrm{M\\Omega}$"), /se ponavljajo/);
  assert.match(bad("= 2,0 A | 0,1", "= 2,0 A | 0,1\n+ 2 A"), /mešane vrste/);
  assert.equal(bad("f: x/2\n:::\nOdgovor zapiši v amperih.\n= 2,0 A | 0,1", "f: x/2\n:::\n= 2,0 A | 0,1"), "", "risba tik pred odgovorom");
  const late = quizErrors(withQuiz(QUIZ.replace("= 2,0 A | 0,1\n", "").replace("Odgovor zapiši v amperih.", "Odgovor zapiši v amperih.\n= 2,0 A | 0,1\n:::risba premica\nopis: Številska premica od 0 do 4 z oznako pri 2.\nod: 0\ndo: 4\n:::")));
  assert.ok(late.some((e) => /pred prvim odgovorom/.test(e)), late.join("\n"));
  // Izbira: stara pravila veljajo samo zanjo.
  assert.match(bad("- $0{,}33\\,\\Omega$\n~ Tok si delil z napetostjo, obratno.\n", ""), /vsaj 3 možnosti \(zdaj 2\)/);
  assert.ok(!checkLessonSource(SRC, OHM).warnings.some((w) => /nima razlage »~/.test(w)), "~ pri številu ni opozorilo izbire");
  // Napaka v risbi vprašanja je napaka lekcije.
  assert.ok(checkLessonSource(withQuiz(QUIZ.replace("f: x/2", "f: x/2\ntočka: 9; 9 | zunaj")), OHM).errors.some((e) => /risba/.test(e)));
});

test("API: full quiz for the web and new app, multiple choice only for old app builds; answers feed weak points", async () => {
  const store = openDb(":memory:");
  const server = createApp(store, {}).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const OLD = { "x-app-client": "android/1.4.0" };
  const NEW = { "x-app-client": "android/1.5.0", "x-app-kviz": "2" };
  const call = async (p, body, headers = {}) => {
    const res = await fetch(base + p, { method: body ? "POST" : "GET", headers: { "Content-Type": "application/json", ...headers }, body: body ? JSON.stringify(body) : undefined });
    return { status: res.status, body: await res.json(), vary: res.headers.get("vary") || "" };
  };
  try {
    const s = (await call("/api/students", { name: "Bor", settings: { subject: "FIZ", curriculum_level: "9. razred" } })).body;
    const url = `/api/students/${s.id}/lesson?id=${OHM}`;
    const web = await call(url);
    assert.deepEqual(web.body.lesson.checks.map((c) => c.type || "izbira"), ["izbira", "stevilo", "razvrsti"]);
    assert.match(web.vary, /x-app-kviz/i);
    assert.deepEqual((await call(url, null, NEW)).body.lesson.checks.map((c) => c.type || "izbira"), ["izbira", "stevilo", "razvrsti"]);
    const old = (await call(url, null, OLD)).body.lesson.checks;
    assert.equal(old.length, 3);
    for (const c of old) {
      assert.equal(c.type, undefined, "stara aplikacija ne dobi novih vrst");
      assert.ok(Array.isArray(c.options) && c.options.length >= 2 && c.correct >= 0 && c.correct < c.options.length);
    }
    assert.match(old[1].q, /<figure class="risba">/, "risba tudi za staro aplikacijo (izrisana na strežniku)");
    assert.equal(web.body.lesson.checks[0].q, old[0].q);
    // Javna kopija za branje brez povezave: enako pravilo.
    assert.equal((await call(`/api/lesson?id=${OHM}`, null, OLD)).body.lesson.checks[2].type, undefined);
    assert.equal((await call(`/api/lesson?id=${OHM}`)).body.lesson.checks[2].type, "razvrsti");

    const check = (body, headers) => call(`/api/students/${s.id}/lesson-check`, { topic: OHM, ...body }, headers);
    const rows = () => ({ ...store.db.prepare("SELECT SUM(n) AS n, SUM(wrong) AS wrong FROM skill_results WHERE source = 'lesson'").get() });
    // Neveljavni odgovori: 400, nič zapisano.
    assert.equal((await check({ q: 1, v: "" })).status, 400);
    assert.equal((await check({ q: 1, v: "abc" })).status, 400);
    assert.equal((await check({ q: 1, o: 0 })).status, 400, "število brez vnosa");
    assert.equal((await check({ q: 2, order: [0, 1, 2] })).status, 400);
    assert.equal((await check({ q: 2, order: [0, 0, 1, 2] })).status, 400);
    assert.equal((await check({ q: 2, order: "0123" })).status, 400);
    assert.equal((await check({ q: 0, o: 9 })).status, 400);
    // AUDIT-195: izraz, ki se začne s pravilnim številom (2,0 A), ni odgovor.
    assert.equal((await check({ q: 1, v: "2,0 + 1" })).status, 400);
    assert.equal((await check({ q: 1, v: "2,0 A − 1" })).status, 400);
    assert.equal(rows().n, null);
    // Število: »2.0 A« s piko in enoto je pravilno; prvi odgovor na dan šteje.
    assert.deepEqual((await check({ q: 1, v: "2.0 A" })).body, { counted: true });
    assert.deepEqual((await check({ q: 1, v: "8" })).body, { counted: false });
    assert.deepEqual(rows(), { n: 1, wrong: 0 });
    // Razvrsti: napačen vrstni red je napaka.
    assert.deepEqual((await check({ q: 2, order: [1, 0, 2, 3] })).body, { counted: true });
    assert.deepEqual(rows(), { n: 2, wrong: 1 });
    // Izbira kot prej.
    assert.deepEqual((await check({ q: 0, o: 1 })).body, { counted: true });
    assert.deepEqual(rows(), { n: 3, wrong: 1 });
    // Stara aplikacija: q in o po njenem seznamu (samo izbira); isto vprašanje lekcije šteje enkrat na dan.
    assert.deepEqual((await check({ q: 2, o: old[2].correct }, OLD)).body, { counted: false });
  } finally {
    server.close();
  }
});

test("API: an old app's answer to a converted question is checked against its own options", async () => {
  const store = openDb(":memory:");
  const server = createApp(store, {}).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const OLD = { "x-app-client": "ios/1.4.0" };
  const call = async (p, body, headers = {}) => {
    const res = await fetch(base + p, { method: body ? "POST" : "GET", headers: { "Content-Type": "application/json", ...headers }, body: body ? JSON.stringify(body) : undefined });
    return { status: res.status, body: await res.json() };
  };
  try {
    const s = (await call("/api/students", { name: "Ana", settings: { subject: "FIZ", curriculum_level: "9. razred" } })).body;
    const old = (await call(`/api/students/${s.id}/lesson?id=${OHM}`, null, OLD)).body.lesson.checks;
    const rows = () => ({ ...store.db.prepare("SELECT SUM(n) AS n, SUM(wrong) AS wrong FROM skill_results WHERE source = 'lesson'").get() });
    assert.equal((await call(`/api/students/${s.id}/lesson-check`, { topic: OHM, q: 1, o: old[1].options.length }, OLD)).status, 400);
    assert.deepEqual((await call(`/api/students/${s.id}/lesson-check`, { topic: OHM, q: 1, o: old[1].correct }, OLD)).body, { counted: true });
    assert.deepEqual(rows(), { n: 1, wrong: 0 });
    assert.deepEqual((await call(`/api/students/${s.id}/lesson-check`, { topic: OHM, q: 2, o: (old[2].correct + 1) % old[2].options.length }, OLD)).body, { counted: true });
    assert.deepEqual(rows(), { n: 2, wrong: 1 });
  } finally {
    server.close();
  }
});

test("vpiši število: tipična napačna vrednost »~« ima svojo natančnost, ne tolerance pravilnega odgovora", () => {
  // Prej: »~ 1·10^-10« je ob = 0,0001 | 0,00001 ujel vsak vnos od 0 do 0,0001; »~ 501« ni ujel 501,19.
  const c = { value: 0.0001, tol: 0.00001, wrong: [{ value: 1e-10, tol: 0.5e-10 }, { value: 501, tol: 0.5 }] };
  assert.deepEqual(checkNumber(c, "0,00001"), { ok: false, wrong: -1 });
  assert.deepEqual(checkNumber(c, "1·10^-10"), { ok: false, wrong: 0 });
  assert.deepEqual(checkNumber(c, "501,19"), { ok: false, wrong: 1 });
  assert.deepEqual(checkNumber(c, "10^-4"), { ok: true, wrong: -1 });
  // Brez lastne natančnosti (stari podatki) velja kot prej toleranca pravilnega odgovora.
  assert.equal(checkNumber({ value: 2.3, tol: 0.005, wrong: [{ value: 5.3 }] }, "5,301").wrong, 0);
});

test("tisočice s piko: 10.000 je deset tisoč, dvoumno 12.345 velja na oba načina", () => {
  assert.equal(parseNum("1.250.000"), 1250000);
  assert.equal(parseNum("10.000,5"), 10000.5);
  assert.deepEqual(checkNumber({ value: 10000, tol: 0, wrong: [] }, "10.000"), { ok: true, wrong: -1 });
  // Dvoumno »12.345«: velja 12,345 ali dvanajst tisoč; »10.000« (decimalke 000) je samo deset tisoč.
  assert.deepEqual(checkNumber({ value: 12.345, tol: 0.0005, wrong: [] }, "12.345"), { ok: true, wrong: -1 });
  assert.deepEqual(checkNumber({ value: 12345, tol: 0, wrong: [] }, "12.345"), { ok: true, wrong: -1 });
  assert.equal(checkNumber({ value: 10, tol: 0, wrong: [] }, "10.000").ok, false);
  assert.deepEqual(checkNumber({ value: 1250000, tol: 0, wrong: [] }, "1.250.000 €"), { ok: true, wrong: -1 });
  assert.equal(checkNumber({ value: 10000, tol: 0, wrong: [] }, "10.001").ok, false);
  assert.equal(parseNum("2.5"), 2.5);
  // Pretvorba enot: »2.345« ob tipični napaki »~ 2,345« (kg namesto g) ni pravilen odgovor 2345.
  assert.deepEqual(checkNumber({ value: 2345, tol: 0, wrong: [{ value: 2.345, tol: 0.0005 }] }, "2.345"), { ok: false, wrong: 0 });
  assert.equal(checkNumber({ value: 125, tol: 0, wrong: [] }, "0.125").ok, false);
  // »2.000« je dva tisoč, tudi če je med napakami »~ 2« (kW namesto W).
  assert.deepEqual(checkNumber({ value: 2000, tol: 0, wrong: [{ value: 2, tol: 0.5 }] }, "2.000"), { ok: true, wrong: -1 });
  // Branje s tisočicami najde tudi tipično napako.
  assert.equal(checkNumber({ value: 5, tol: 0, wrong: [{ value: 2345, tol: 0.5 }] }, "2.345").wrong, 0);
});

test("tipična napačna vrednost se prepozna tudi zaokrožena na decimalke vnosa", () => {
  const q = { value: 2.5, tol: 0.01, wrong: [{ value: 0.015625, tol: 5e-7 }, { value: 42.67, tol: 0.005 }, { value: 2.45, tol: 0.005 }] };
  assert.equal(checkNumber(q, "0,016").wrong, 0);
  assert.equal(checkNumber(q, "0,0156").wrong, 0);
  assert.equal(checkNumber(q, "42,7").wrong, 1);
  assert.equal(checkNumber(q, "42,6").wrong, -1);
  // Grobo zaokrožen pravilni odgovor ni tipična napaka (2,54 in »~ 2,46«: vnos 2,5).
  assert.equal(checkNumber({ value: 2.54, tol: 0.005, wrong: [{ value: 2.46, tol: 0.005 }] }, "2,5").wrong, -1);
  assert.equal(checkNumber(q, "0,0").wrong, -1);
  // Odrezan pravilni odgovor (0,6 pri 0,67) ne dobi razlage tuje napake 0,58; izmed več ujemanj velja najbližja.
  assert.equal(checkNumber({ value: 0.67, tol: 0.005, wrong: [{ value: 0.58, tol: 0.005 }] }, "0,6").wrong, -1);
  assert.equal(checkNumber({ value: 5, tol: 0, wrong: [{ value: 0.24, tol: 0.005 }, { value: 0.17, tol: 0.005 }] }, "0,2").wrong, 1);
  assert.equal(checkNumber(q, "0").wrong, -1); // celo število brez decimalk ne zaokroža napačnih vrednosti
  assert.equal(checkNumber(q, "2,5").ok, true);
});

test("AUDIT-195: izraz, ki se začne s pravilnim številom (»−18 + 12«, »48−3«), ni pravilen odgovor", async () => {
  const { answerOk } = await import("../../server/napredek/weaknesses.js");
  const q = (line) => ({ type: "stevilo", ...parseAnswerLine(line), wrong: [] });
  const minimum = q("-18"); // MAT-SS-2/kvadratna-funkcija
  const listi = q("48"); // NAR-OS-6/razmnozevanje-rastlin
  const ph = q("2,30");
  const bad = [
    [minimum, ["−18 + 12", "-18+12", "-18 - 5", "−18 − 5", "-18 = -18"]],
    [listi, ["48−3", "48-3", "48+0", "48 + 100", "48 x 2", "48x2", "48 X 2", "48 × 2", "48 cm + 3", "48 rastlin − 3", "48-50", "x = 48 + 1"]],
    [ph, ["pH = 2,30 + 1", "2,30+1", "2,30 - 0"]],
    // Ostanek je seznam dovoljenih delov enote (ne seznam prepovedanih znakov): drugi znaki za krat, deljeno in minus,
    // oklepaji s številom, besede s številom, LaTeX ukaz in nedokončan eksponent.
    [listi, ["48 ÷ 2", "48 ∙ 2", "48 • 2", "48 ✕ 2", "48 ⨯ 2", "48(2)", "48 (−3)", "48 krat 2", "48 plus 3", "48 \\cdot 2", "48 ₋ 3", "48 ˗ 3", "48 ➖ 3"]],
    [listi, ["48 cm · 3", "48 cm × 3", "48 cm*3", "48 cm / 3", "48 cm 3", "48 dm³ − 3", "48;3", "48 in 3", "48 ±3", "48 ~ 3", "48e", "48e+", "48 =", "48 x2", "48 m s -1"]],
    // Števka kot potenca ne sme skriti odštevanja: le tik za znakom enote, za njo ne črka, ne za % ° € in okrajšavo.
    [listi, ["30cm-3cm", "48 cm-3 cm", "30%-3%", "30€-3€", "30°-3°", "48 a.e.-3", "48 krat2", "48 plus3", "48 krat-3", "48 %2", "48-3", "48-krat 2"]],
  ];
  for (const [c, inputs] of bad)
    for (const s of inputs) {
      assert.equal(checkNumber(c, s).empty, true, `${s}: neveljaven vnos, odgovor ostane odklenjen`);
      assert.equal(answerOk(c, { v: s }), null, `${s}: strežnik ne zapiše pozitivnega signala`);
    }
  const good = [
    [minimum, ["-18", "−18", "–18", "‒18", "−18 cm", "-18 °C", "x = −18", "y=-18", "-1,8·10^1", "-1,8e1", "−18,0"]],
    [listi, ["48", "48 rastlin", "48 cm", "48 m/s", "48 km/h", "48 m²", "48 °C", "48 m s-1", "48 m·s^-1", "48 kg/m³", "4,8·10^1", "4,8e1", "4.8e1", "4,8 × 10^1", "4,8 x 10^1", "48 xyz"]],
    [listi, ["48 krat", "48x", "48 x", "48×", "48 x-os", "48 kΩ", "48 µF", "48 mol/(L·s)", "48 J/(kg K)", "48 J kg-1 K-1", "48 m⁻²", "48 m^{-2}", "48 cm-3", "48 kg m s−2", "48 a.e.", "48 sv. let", "48 €", "48 (štirideset)", "48 $\\mathrm{m^2}$", "48 $\\text{m}^2$", "48 Δt"]],
    [listi, ["48-krat", "48-kratnik", "48 kmol-1", "48 mol L-1", "48 kg m^2 s^-2", "48 ℃", "48℉"]],
    [ph, ["pH = 2,30", "pH=2,3", "2,30", "2.3", "2,30 mol/L"]],
  ];
  for (const [c, inputs] of good)
    for (const s of inputs) {
      assert.deepEqual(checkNumber(c, s), { ok: true, wrong: -1 }, s);
      assert.equal(answerOk(c, { v: s }), true, s);
    }
  // Napačno število ostane napačno (ne neveljavno).
  assert.deepEqual(checkNumber(listi, "49"), { ok: false, wrong: -1 });
  assert.equal(answerOk(listi, { v: "49" }), false);
  assert.equal(answerOk(minimum, { v: "-19" }), false);
  // Vrstice odgovora v lekcijah z enoto se razčlenijo kot prej.
  assert.equal(parseAnswerLine("2,5 m s-1 | 0,1").unit, "m s-1");
  assert.equal(parseAnswerLine("-18").value, -18);
  assert.equal(parseAnswerLine("48 + 1"), null);
});

test("AUDIT-214: znak % je število (35 % = 0,35), ulomek 7/20 velja, zahtevani zapis da opombo, ne napačne sodbe", async () => {
  const { answerOk } = await import("../../server/napredek/weaknesses.js");
  const q = (line, text = "", wrong = []) => ({ type: "stevilo", q: text, ...parseAnswerLine(line), wrong: wrong.map((v) => ({ ...parseAnswerLine(v), why: "" })) });
  // Naloga brez zahtevanega zapisa (verjetnost, docs/preverjanje/enotna-semantika.md § 6–7, SEM-077).
  const p = q("0,35", "Dogodka sta neodvisna, P(A) = 0,7 in P(B) = 0,5. Izračunaj P(A ∩ B).");
  for (const s of ["0,35", "35 %", "35%", "35 odstotkov", "350 ‰", "7/20", "14/40", "0.35"]) assert.deepEqual(checkNumber(p, s), { ok: true, wrong: -1 }, s);
  for (const s of ["0,35 %", "3,5", "35", "7/2", "0,035"]) assert.equal(checkNumber(p, s).ok, false, s);
  assert.deepEqual(checkNumber(p, "0,35 %"), { ok: false, wrong: -1, note: "pct", typed: "0,35 %", is: "0,0035" });
  assert.equal(answerOk(p, { v: "35 %" }), true);
  assert.equal(answerOk(p, { v: "0,35 %" }), false);
  // »Koliko je 20 % od 50?« (SEM-083): »10 %« je 0,1, ne 10.
  const od = q("10", "Koliko je 20 % od 50?");
  assert.equal(checkNumber(od, "10 %").ok, false);
  assert.equal(checkNumber(od, "10").ok, true);
  // Ulomek: deljenje z 0, izraz in nedokončan zapis niso odgovor.
  for (const s of ["7/0", "7/20/3", "7/20 + 1", "1/2·3", "7/", "/20"]) assert.equal(checkNumber(p, s).empty, true, s);
  assert.equal(parseAnswerLine("7/20"), null, "vrstica »=« v lekciji ostane decimalno število");

  // Resnično vprašanje MAT-SS-4/verjetnost (»Vpiši kot decimalno število«): 30 % je prava vrednost v napačnem zapisu.
  const ver = parseLesson(fs.readFileSync(path.join(here, "..", "..", "content", "lessons", "MAT-SS-4", "verjetnost.md"), "utf8")).checks.find(
    (c) => c.type === "stevilo" && /Vpiši kot decimalno število/.test(c.q),
  );
  assert.equal(ver.value, 0.3);
  assert.deepEqual(checkNumber(ver, "0,3"), { ok: true, wrong: -1 });
  for (const s of ["30 %", "3/10"]) {
    assert.deepEqual(checkNumber(ver, s), { empty: true, ok: false, wrong: -1, remark: "decimal" }, s);
    assert.equal(answerOk(ver, { v: s }), null, `${s}: ni signala za šibke točke`);
  }
  assert.equal(checkNumber(ver, "0,3 %").note, "pct", "0,3 % je 0,003: napačno, z razlago o znaku");
  assert.equal(answerOk(ver, { v: "0,3 %" }), false);
  assert.equal(checkNumber(ver, "20 %").wrong, 0, "20 % = 0,2 je tipična napaka P(A)·P(B)");

  // Odgovor v odstotkih (enota % ali »v odstotkih« v vprašanju): vnos brez znaka je v odstotkih, delež dobi opombo.
  for (const c of [q("35 %", "Koliko odstotkov je uspelo?"), q("35", "Kolikšen je delež v odstotkih?")]) {
    for (const s of ["35", "35 %", "35 odstotkov"]) assert.deepEqual(checkNumber(c, s), { ok: true, wrong: -1 }, s);
    for (const s of ["0,35", "7/20"]) assert.equal(checkNumber(c, s).remark, "percent", s);
    assert.equal(checkNumber(c, "3,5").ok, false);
  }
  // Zahtevan ulomek ali zaokrožitev na decimalke.
  assert.equal(checkNumber(q("0,75", "Rezultat zapiši kot okrajšan ulomek."), "0,75").remark, "fraction");
  assert.deepEqual(checkNumber(q("0,75", "Rezultat zapiši kot okrajšan ulomek."), "3/4"), { ok: true, wrong: -1 });
  assert.equal(checkNumber(q("0,67", "Zaokroži na dve decimalki."), "2/3").remark, "decimal");
  assert.deepEqual(checkNumber(q("0,67", "Izračunaj."), "2/3"), { ok: true, wrong: -1 });
  for (const s of ["Vpiši kot decimalno število.", "Rezultat vpiši na dve decimalki.", "Vpiši v odstotkih na desetinko."]) assert.equal(demands(s).decimal, true, s);
  assert.equal(demands("Koliko je 20 % od 50?").percent, false);
});

test("AUDIT-227: vpisana enota se pretvori v enoto naloge, neznana ali neskladna enota ni »Pravilno«", async () => {
  const { answerOk } = await import("../../server/napredek/weaknesses.js");
  const v = { type: "stevilo", q: "Kolikšna je hitrost?", ...parseAnswerLine("2,5 m/s | 0,05"), wrong: [] };
  for (const s of ["2,5", "2,5 m/s", "2.5 m/s", "9 km/h", "250 cm/s", "2,5 m s-1", "2,5 m·s^-1"]) assert.deepEqual(checkNumber(v, s), { ok: true, wrong: -1 }, s);
  assert.deepEqual(checkNumber(v, "2,5 km/h"), { ok: false, wrong: -1 }, "2,5 km/h = 0,69 m/s");
  assert.equal(answerOk(v, { v: "2,5 km/h" }), false);
  for (const s of ["2,5 kg", "2,5 m/s²", "2,5 rastlin", "2,5 %", "2,5 s"]) {
    assert.deepEqual(checkNumber(v, s), { empty: true, ok: false, wrong: -1, remark: "unit" }, s);
    assert.equal(answerOk(v, { v: s }), null, s);
  }
  // Druge razsežnosti: čas, temperatura (s premikom), kot, prostornina, denar, enote v LaTeX-u.
  const one = (line, s) => checkNumber({ ...parseAnswerLine(line), wrong: [] }, s);
  assert.equal(one("3 dni", "72 ur").ok, true);
  // Druga temperaturna lestvica: brez sodbe (razlika 290 K je 290 °C, temperatura 290 K pa 16,85 °C).
  assert.equal(one("27 °C | 0,5", "300 K").remark, "convert");
  assert.equal(one("27 °C | 0,5", "27 K").remark, "convert");
  assert.equal(one("4,57 °", "0,0798 rad").ok, true);
  assert.equal(one("180 L", "180 litrov").ok, true);
  assert.equal(one("180 L", "0,18 m³").ok, true);
  assert.equal(one("75 €", "75 evrov").ok, true);
  assert.equal(one("1,13 $\\text{m}^2$", "1,13 m²").ok, true);
  assert.equal(one("1,13 $\\text{m}^2$", "11300 cm^2").ok, true);
  assert.equal(one("2,0 A | 0,1", "2000 mA").ok, true);
  assert.equal(one("2,0 A | 0,1", "2,0 V").remark, "unit");
  // Naloga brez enote: enote in besede za številom kot doslej ne štejejo (»48 rastlin«), le % in ‰ spremenita vrednost.
  assert.equal(one("48", "48 cm").ok, true);
  assert.equal(one("48", "48 %").ok, false);
});

test("#1534 pregled: pretvorba enot, temperatura, odstotek pred tipično napako, zapisi enot", async () => {
  const { answerOk } = await import("../../server/napredek/weaknesses.js");
  const lesson = (f) => parseLesson(fs.readFileSync(path.join(here, "..", "..", "content", "lessons", `${f}.md`), "utf8")).checks.filter((c) => c.type === "stevilo");
  const pick = (f, re) => {
    const c = lesson(f).find((x) => re.test(x.q));
    assert.ok(c, `${f} ${re}`);
    return c;
  };
  const convert = { empty: true, ok: false, wrong: -1, remark: "convert" };
  // 1. Pretvorba enot: dana količina, prepisana iz vprašanja, ni »Pravilno« (in ne gre med šibke točke).
  const fk = "FIZ-SS-1/fizikalne-kolicine-in-enote";
  for (const [re, given, right] of [
    [/Koliko \$\\text\{m\}\^2\$ je/, ["500 cm^2", "500 cm²", "500 $\\mathrm{cm^2}$"], ["0,05 m²", "0,05"]],
    [/nahrbtnik/, ["6500 g", "6500 gramov"], ["6,5 kg", "6,5"]],
    [/2\{,\}25/, ["2,25 h", "2,25 ure", "8100 s"], ["135 min", "135", "135 minut"]],
    [/54\\,\\text\{km\/h\}/, ["54 km/h"], ["15 m/s", "15", "15 m s-1", "15 ms-1", "15 ms^-1"]],
  ]) {
    const c = pick(fk, re);
    for (const s of given) {
      assert.deepEqual(checkNumber(c, s), convert, `${c.q.slice(0, 30)}: ${s}`);
      assert.equal(answerOk(c, { v: s }), null, s);
    }
    for (const s of right) assert.deepEqual(checkNumber(c, s), { ok: true, wrong: -1 }, `${c.q.slice(0, 30)}: ${s}`);
  }
  // Dana količina iz vprašanja brez besed o pretvorbi; druga enota v nalogi brez pretvorbe še velja (9 km/h = 2,5 m/s).
  const q = (line, text) => ({ type: "stevilo", q: text, ...parseAnswerLine(line), wrong: [] });
  assert.deepEqual(checkNumber(q("6,5 kg | 0,01", "Nahrbtnik ima maso $6500\\,\\text{g}$. Kolikšna je masa nahrbtnika?"), "6500 g"), convert);
  assert.deepEqual(checkNumber(q("2,5 m/s | 0,05", "Kolesar prevozi 90 m v 36 s. Kolikšna je hitrost?"), "9 km/h"), { ok: true, wrong: -1 });
  for (const s of ["Pretvori 3 km v metre.", "Koliko minut je to?", "Izrazi maso v kilogramih.", "Koliko je to v kilometrih?", "Kolikšna je masa v osnovni enoti SI?"]) assert.equal(demands(s).convert, true, s);
  assert.equal(demands("Kolikšna je hitrost kolesarja?").convert, false);

  // 2. Temperatura: »stopinj (Celzija)« in »°« so °C; druga lestvica (K) je brez sodbe, ne »napačno«.
  const luna = pick("NAR-OS-6/toplota-in-temperatura", /Luni/);
  for (const s of ["290", "290 °C", "290 stopinj", "290 stopinj Celzija", "290 stopinj C", "290°", "290 ℃"]) assert.deepEqual(checkNumber(luna, s), { ok: true, wrong: -1 }, s);
  assert.deepEqual(checkNumber(luna, "290 K"), convert);
  assert.equal(answerOk(luna, { v: "290 K" }), null);
  assert.equal(checkNumber(luna, "60 stopinj").ok, false, "napačna vrednost v stopinjah je napačna, ne neznana enota");
  assert.equal(checkNumber(luna, "50 stopinj").wrong, 0);
  assert.equal(checkNumber(q("4,57 °", "Kolikšen je kot?"), "4,57 stopinj").ok, true, "pri kotu so stopinje kot");

  // 3. Prava vrednost v napačnem zapisu dobi opombo, preden jo ujame tipična napaka »~ 0,85« (ni »napačno«, ni šibke točke).
  for (const [f, re, inputs] of [
    ["MAT-SS-1/racionalna-stevila", /17\$ od \$20/, ["0,85", "17/20"]],
    ["BIO-OS-9/biotehnologija", /Dolly/, ["0,0036"]],
    ["NAR-OS-7/gibanje-in-opora", /mišic/, ["0,4", "2/5"]],
    ["NAR-OS-7/raztopine", /marmelado/, ["0,6", "3/5"]],
  ]) {
    const c = pick(f, re);
    for (const s of inputs) {
      assert.equal(checkNumber(c, s).remark, "percent", `${f}: ${s}`);
      assert.equal(answerOk(c, { v: s }), null, `${f}: ${s}`);
    }
  }

  // 4. Zapisi enot: m·s⁻¹ (ne na milisekundo), molarnost M, »procentov«, »tedne«, »kohm«; odstotek pri štetju je brez sodbe.
  assert.equal(checkNumber(q("9,8 m/s² | 0,1", "Pospešek?"), "9,8 ms^-2").ok, true);
  assert.equal(checkNumber(q("9,8 m/s² | 0,1", "Pospešek?"), "9,8 ms-2").ok, true);
  assert.equal(checkNumber(q("0,1 mol/L", "Koncentracija?"), "0,1 M").ok, true);
  assert.equal(checkNumber(q("50 %", "Koliko odstotkov?"), "50 procentov").ok, true);
  assert.equal(checkNumber(q("0,5", "Izračunaj P(A)."), "50 procentov").ok, true);
  assert.equal(checkNumber(q("21 dni", "Koliko dni?"), "3 tedne").ok, true);
  assert.equal(checkNumber(q("4700 Ω", "Upor?"), "4,7 kohm").ok, true);
  for (const s of ["4800 %", "48 %", "50 %"]) assert.deepEqual(checkNumber(q("48", "Koliko rastlin je ostalo na gredici?"), s), { empty: true, ok: false, wrong: -1 }, s);
  assert.equal(checkNumber(q("10", "Koliko je 20 % od 50?"), "10 %").note, "pct", "v nalogi z odstotki »10 %« ostane 0,1");
});

test("AUDIT-214/227: pričakovani odgovor vsakega vprašanja z vpisom števila v lekcijah ostane pravilen (z enoto in brez)", () => {
  const dir = path.join(here, "..", "..", "content", "lessons");
  let n = 0;
  const bad = [];
  for (const f of fs.readdirSync(dir, { recursive: true }).filter((x) => x.endsWith(".md") && !x.endsWith("README.md"))) {
    const src = fs.readFileSync(path.join(dir, f), "utf8");
    const eqs = [...(src.split(/^## +Preveri se\b/m)[1] || "").matchAll(/^\s*=\s*(.*)$/gm)].map((m) => m[1].split("|")[0].trim());
    let k = 0;
    for (const c of parseLesson(src).checks) {
      if (c.type !== "stevilo") continue;
      const raw = eqs[k++];
      const num = raw.slice(0, raw.length - c.unit.length).trim();
      const unit = c.unit.replace(/\$/g, "").replace(/\\(?:text|mathrm)\{([^}]*)\}/g, "$1");
      for (const s of [raw, num, unit && `${num} ${unit}`].filter(Boolean)) {
        n++;
        if (!checkNumber(c, s).ok) bad.push(`${f}: »${s}«`);
      }
      for (const [i, w] of c.wrong.entries()) if (checkNumber(c, w.answer.replace(/\$/g, "")).ok) bad.push(`${f}: tipična napaka »${w.answer}« (${i}) je pravilna`);
    }
  }
  assert.ok(n > 1000, `vnosov ${n}`);
  assert.deepEqual(bad, []);
});

test("AUDIT-253: podedovane lastnosti objekta niso enote (»5 constructor« brez izjeme)", async () => {
  const { parseUnit } = await import("../../public/preveri-se-enote.js");
  for (const u of ["constructor", "kconstructor", "toString", "mtoString", "hasOwnProperty", "__proto__", "valueOf"]) assert.equal(parseUnit(u), null, u);
  const c = { value: 5, tol: 0.005, unit: "m", q: "Koliko je dolga palica?", wrong: [] };
  for (const v of ["5 constructor", "5 toString", "5 kconstructor", "5 __proto__"]) assert.equal(checkNumber(c, v).ok, false, v);
  assert.equal(checkNumber(c, "500 cm").ok, true);
});

test("zaokroženi podatki: razpon »od … do« sprejme vsak združljiv odgovor (j 20. 12. 2026, SEM-116, SEM-117)", () => {
  const c = parseAnswerLine("3,78 | 3,73 do 3,83");
  assert.deepEqual([c.answer, c.value, c.range], ["3,78", 3.78, [3.73, 3.83]]);
  assert.ok(Math.abs(c.tol - 0.005) < 1e-12);
  const q = "V razredu 4.a je 25 dijakov s povprečno oceno 3,4, v razredu 4.b pa 23 dijakov s povprečno oceno 4,2. Kolikšna je povprečna ocena vseh dijakov obeh razredov? Zaokroži na dve decimalki.";
  for (const v of ["3,78", "3,75", "3,81", "3,73", "3,83", "3.7333"]) assert.equal(checkNumber({ ...c, q, wrong: [] }, v).ok, true, v);
  for (const v of ["3,72", "3,85", "3,7", "4"]) assert.equal(checkNumber({ ...c, q, wrong: [] }, v).ok, false, v);
  const p = parseAnswerLine("9,4 cm^2 | 9,1 do 9,8 cm^2");
  assert.deepEqual([p.value, p.unit, p.range], [9.4, "cm^2", [9.1, 9.8]]);
  assert.equal(checkNumber({ ...p, q: "Ploščina pravokotnika?", wrong: [] }, "9,6").ok, true);
  assert.equal(checkNumber({ ...p, q: "Ploščina pravokotnika?", wrong: [] }, "9,9").ok, false);
  // razpon mora vsebovati vrednost, meji sta števili v isti enoti
  assert.equal(parseAnswerLine("3,78 | 3,80 do 3,83"), null);
  assert.equal(parseAnswerLine("3,78 | 3,73 do 3,83 m"), null);
  assert.equal(parseAnswerLine("3,78 | a do b"), null);
  // pri razponu velja samo razpon (ne še toleranca vrednosti); prava vrednost v napačnem zapisu dobi opombo
  assert.equal(checkNumber({ ...parseAnswerLine("3,8 | 3,78 do 3,83"), q, wrong: [] }, "3,75").ok, false);
  const pct = parseAnswerLine("35 % | 33 do 37 %");
  assert.equal(checkNumber({ ...pct, q: "Koliko odstotkov?", wrong: [] }, "0,34").remark, "percent");
  assert.equal(checkNumber({ ...pct, q: "Koliko odstotkov?", wrong: [] }, "34").ok, true);
  // brez razpona ostane prejšnje vedenje
  assert.equal(checkNumber({ ...parseAnswerLine("3,78"), q, wrong: [] }, "3,75").ok, false);
});

test("strukturna formula v vprašanju ohrani zamike: vez C=O stoji nad pravim ogljikom", async () => {
  const { parseLesson, viewCheck } = await import("../../server/vsebina/textbook.js");
  const { renderDrawing } = await import("../../server/vsebina/risbe.js");
  const body = "opis: Strukturna formula estra z dvojno vezjo na ogljiku skupine COO.\n---\n         O\n         ‖\nC13H27 – C – O – C16H33";
  const md = `## Preveri se\n? Iz česa nastane ester na risbi?\n:::risba molekula\n${body}\n  :::\n+ iz kisline in alkohola\n- iz dveh kislin\n> Ester.\n`;
  const [c] = parseLesson(md).checks;
  assert.ok(c.q.endsWith(`:::risba molekula\n${body}\n:::`), "blok ostane dobeseden");
  assert.ok(viewCheck(c).q.includes(renderDrawing("molekula", body).html.trim()), "izris je enak kot v razlagi");
});
