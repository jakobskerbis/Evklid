import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { modeParams } from "../../server/instruktor/claude.js";
import { presolve, codeFindings, looksLikeTask, needsReview, fixBlock, insertFix, withNote, claimNote, hasClaims, claimReviewFor, LIVE_REVIEW_SYSTEM, LIVE_REVIEW_SS_DAILY_USD, LIVE_REVIEW_PER_PUPIL, reviewBlock, reviewKindFor, reviewAnswer, SKIP_KV, valenceIssue, groupIssue, periodIssue, pairsIssue, lewisIssue, subscriptIssue, ionRatioIssue, celsiusIssue, derivativeIssue } from "../../server/live-check.js";

const META = '\n<<META subject=MAT topic="enačbe" error=0 mode=A flag=none done=0>>';
const LONG = "Pri tekmovalnih nalogah iz geometrije najprej narišemo skico in označimo vse dane količine. Pitagorov izrek velja v vsakem trikotniku, zato ga uporabimo kar takoj, brez dodatnega preverjanja kotov.";

// streamFn: odgovor inštruktorja iz `answers` (po vrsti), popravek iz `fixes`; vse klice zabeleži.
function harness({ answers = [], fixes = [], reviews = [] } = {}) {
  const store = openDb(":memory:");
  const calls = [];
  const reviewCalls = [];
  const streamFn = async ({ system, messages, mode, onText, canRound }) => {
    const isFix = typeof system === "string" && system.startsWith("You fix the mistakes");
    calls.push({ system, messages, mode, isFix, canRound });
    const text = isFix ? fixes.shift() ?? "OK" : (answers.shift() ?? "Odgovor.") + META;
    if (!isFix) onText(text);
    return { content: [{ type: "text", text }], text, stopReason: "end_turn", model: modeParams(mode).model, usage: { input_tokens: 100, output_tokens: 20 } };
  };
  const reviewCreateFn = async (params) => {
    reviewCalls.push(params);
    const text = reviews.shift() ?? "OK";
    return { content: [{ type: "text", text }], stop_reason: "end_turn", model: params.model, usage: { input_tokens: 1000, output_tokens: 10 } };
  };
  const server = createApp(store, { streamFn, reviewCreateFn }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const call = async (path, body, method = "POST") => {
    const res = await fetch(base + path, { method, headers: { "Content-Type": "application/json" }, body: body ? JSON.stringify(body) : undefined });
    return (res.headers.get("content-type") || "").includes("json") ? res.json() : res.text();
  };
  const student = async (settings = {}) => (await call("/api/students", { name: "Ana", settings }));
  const ask = async (s, text, extra = {}) => {
    const c = await call(`/api/students/${s.id}/conversations`, {});
    const sse = await call(`/api/conversations/${c.id}/messages`, { text, ...extra });
    return { c, sse, history: store.apiHistory(c.id), messages: store.listMessages(c.id) };
  };
  const kinds = () => store.db.prepare("SELECT kind, COUNT(*) AS n FROM usage GROUP BY kind").all().reduce((o, r) => ((o[r.kind] = r.n), o), {});
  return { store, calls, reviewCalls, ask, student, kinds, port: server.address().port, close: () => server.close() };
}

test("live check: a wrong calculation gets exactly one correction, streamed and stored", async () => {
  const h = harness({ answers: ["Izračunajmo: $7 \\cdot 8 = 54$. Zdaj prištej še $2$."], fixes: ["Popravek: $7 \\cdot 8 = 56$, ne $54$."] });
  try {
    const s = await h.student();
    const r = await h.ask(s, "Koliko je 7 krat 8 plus 2?");
    assert.equal(h.calls.length, 2, "odgovor in en popravek");
    assert.ok(h.calls[1].isFix);
    assert.equal(h.calls[1].mode, "think", "Haiku → popravek z več razmisleka");
    assert.match(h.calls[1].messages[0].content[0].text, /56 ≠ 54/);
    assert.match(r.sse, /event: delta\ndata: \{"text":"\\n\\n> \*\*Popravek:\*\* \$7 \\\\cdot 8 = 56\$/);
    const a = r.messages.at(-1);
    assert.equal((a.display_text.match(/Popravek/g) || []).length, 1);
    assert.match(a.display_text, /54\$\. Zdaj prištej še \$2\$\.\n\n> \*\*Popravek:\*\*/);
    const stored = a.api_content[0].text;
    assert.ok(stored.indexOf("Popravek") < stored.indexOf("<<META"), "popravek pred vrstico META");
    assert.equal(h.kinds().popravek, 1);
  } finally {
    h.close();
  }
});

test("live check: after a correction the choice buttons are gone, also when the conversation is reopened", async () => {
  const h = harness({ answers: ['Izračunajmo: $7 \\cdot 8 = 54$. Zdaj prištej še $2$.\n<<IZBIRE ["Prištejem 2", "Ne vem"]>>'], fixes: ["Popravek: $7 \\cdot 8 = 56$, ne $54$."] });
  try {
    const s = await h.student();
    const r = await h.ask(s, "Koliko je 7 krat 8 plus 2?");
    assert.equal(h.calls.length, 2, "odgovor in popravek");
    assert.ok(!/"choices"/.test(r.sse), "brez gumbov ob popravku");
    assert.ok(!r.messages.at(-1).api_content[0].text.includes("IZBIRE"), "blok se ne shrani");
  } finally {
    h.close();
  }
});

test("live check: a correct answer gets no correction and no extra call", async () => {
  const h = harness({ answers: ["Velja $7 \\cdot 8 = 56$. Kaj pa $56 + 2$?"] });
  try {
    const r = await h.ask(await h.student(), "Koliko je 7 krat 8 plus 2?");
    assert.equal(h.calls.length, 1);
    assert.doesNotMatch(r.messages.at(-1).display_text, /Popravek/);
    assert.equal(h.kinds().popravek, undefined);
  } finally {
    h.close();
  }
});

test("live check: a task our solver handles adds a hidden verified result to this API call only", async () => {
  const h = harness({ answers: ["Kaj bi naredil najprej, da se znebiš $3$?", "Torej je $x = 5$."], fixes: ["Popravek: rešitev je $x = 4$, ker je $2 \\cdot 4 + 3 = 11$."] });
  try {
    const s = await h.student();
    const r = await h.ask(s, "Reši enačbo 2x + 3 = 11");
    const sent = h.calls[0].messages.at(-1);
    assert.equal(sent.role, "user");
    assert.equal(sent.content.length, 2, "učenčevo besedilo + opomba");
    assert.equal(sent.content[0].text, "Reši enačbo 2x + 3 = 11");
    assert.match(sent.content[1].text, /<preverjen_racun>[\s\S]*x = 4[\s\S]*način A[\s\S]*Never mention a program/);
    assert.doesNotMatch(JSON.stringify(r.history), /preverjen_racun/, "opomba ni v shranjeni zgodovini");
    assert.doesNotMatch(r.sse, /preverjen_racun|x = 4/, "učenec opombe ne vidi");
    assert.equal(h.calls.length, 1, "vodenje brez rezultata: nič za popraviti");
    assert.equal(h.calls[0].system.includes("preverjen_racun"), false, "sistemski prompt ostane enak (predpomnilnik)");

    // Napačna končna vrednost neznanke: koda jo ujame proti rešitvi reševalnika.
    const r2 = await h.ask(s, "Prosim, reši 2x + 3 = 11"); // drugo besedilo: prvi odgovor je v predpomnilniku odgovorov
    assert.equal(h.calls.length, 3);
    assert.match(h.calls[2].messages[0].content[0].text, /x = 5 for the equation 2x \+ 3 = 11, but the correct solution is x = 4/);
    assert.match(r2.messages.at(-1).display_text, /> \*\*Popravek:\*\* rešitev je \$x = 4\$/);

    // Brez naloge (ali z eno samo operacijo) ni opombe.
    await h.ask(s, "Kaj je enačba?");
    assert.equal(h.calls.at(-1).messages.at(-1).content.length, 1);
  } finally {
    h.close();
  }
});

test("live check: in mock mode the hidden note does not change the prepared answer", async () => {
  const old = { mock: process.env.EVKLID_MOCK, delay: process.env.EVKLID_MOCK_DELAY_MS };
  process.env.EVKLID_MOCK = "1";
  process.env.EVKLID_MOCK_DELAY_MS = "0";
  const store = openDb(":memory:");
  const server = createApp(store).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const post = async (p, body) => (await fetch(base + p, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(body) })).text();
  try {
    const s = JSON.parse(await post("/api/students", { name: "Ana" }));
    const c = JSON.parse(await post(`/api/students/${s.id}/conversations`, {}));
    const sse = await post(`/api/conversations/${c.id}/messages`, { text: "Reši enačbo 2x + 3 = 11" });
    assert.match(sse, /Preizkusni način/);
    assert.doesNotMatch(sse, /Ni čisto prav/, "opomba z »x = 4« ne sproži odgovora na učenčevo rešitev");
  } finally {
    server.close();
    for (const [k, v] of [["EVKLID_MOCK", old.mock], ["EVKLID_MOCK_DELAY_MS", old.delay]]) v === undefined ? delete process.env[k] : (process.env[k] = v);
  }
});

test("live check: competition and university Haiku answers without calculations go to the reviewer; lite does not", async () => {
  const h = harness({ answers: [LONG, LONG, LONG, LONG], reviews: ["NAPAKA: Pitagorov izrek velja samo v pravokotnem trikotniku.", "OK"], fixes: ["Popravek: Pitagorov izrek velja samo v pravokotnem trikotniku."] });
  try {
    const tek = await h.student({ track: "COMPETITION" });
    const r = await h.ask(tek, "Kako začnem geometrijsko nalogo?");
    assert.equal(h.reviewCalls.length, 1);
    assert.equal(h.reviewCalls[0].model, modeParams("mid").model, "pregleda Sonnet");
    assert.match(h.reviewCalls[0].system, /strict fact-checker/);
    assert.match(h.calls.at(-1).messages[0].content[0].text, /a reviewer reported: Pitagorov izrek/);
    assert.match(r.messages.at(-1).display_text, /> \*\*Popravek:\*\* Pitagorov izrek velja samo v pravokotnem/);
    assert.equal(h.kinds().preverjanje, 1, "strošek pregleda šteje v proračun");

    const uni = await h.student({ educational_track: "UNIVERZA", curriculum_level: "1" });
    const r2 = await h.ask(uni, "Kako začnem geometrijsko nalogo?");
    assert.equal(h.reviewCalls.length, 2);
    assert.doesNotMatch(r2.messages.at(-1).display_text, /Popravek/, "OK: brez popravka");

    const lite = await h.student({ track: "COMPETITION", data_mode: "lite" });
    await h.ask(lite, "Kako začnem geometrijsko nalogo?");
    const regular = await h.student();
    await h.ask(regular, "Kako začnem geometrijsko nalogo?");
    assert.equal(h.reviewCalls.length, 2, "lahki način in običajna šolska raven brez pregleda");
  } finally {
    h.close();
  }
});

test("live check: review rules (free plan, saving mode, calculations already checked, non-Haiku)", () => {
  const base = { model: "claude-haiku-5-5", lite: false, premium: true, level: 1, risky: true, answerLength: 300 };
  assert.equal(needsReview(base), true);
  assert.equal(needsReview({ ...base, premium: false }), false, "brezplačni paket");
  assert.equal(needsReview({ ...base, lite: true }), false);
  assert.equal(needsReview({ ...base, level: 0 }), false, "varčni način proračuna");
  assert.equal(needsReview({ ...base, level: () => -1 }), false);
  assert.equal(needsReview({ ...base, checked: 2 }), true, "koda preveri števila, trditev ne: pri tveganju pregled ostane");
  assert.equal(needsReview({ ...base, model: "claude-sonnet-5-5" }), false);
  assert.equal(needsReview({ ...base, risky: false }), false);
  assert.equal(needsReview({ ...base, answerLength: 40 }), false);
  const spent = (v) => () => v;
  assert.equal(reviewBlock({ school: false, pupilToday: 0, spent: spent(1) }), "dan", "privzeta dnevna meja 0,30 $");
  assert.equal(reviewBlock({ school: false, pupilToday: 0, spent: spent(0) }), null);
});

test("live check: the daily cap stops reviews", async () => {
  process.env.EVKLID_LIVE_CHECK_DAILY_USD = "0.03"; // rezerva v bazenu je 0,02 $
  const h = harness({ answers: [LONG, LONG] });
  try {
    const s = await h.student({ track: "COMPETITION" });
    await h.ask(s, "Kako začnem geometrijsko nalogo?");
    assert.equal(h.reviewCalls.length, 1);
    h.store.db.prepare("INSERT INTO usage (student_id, model, kind, cost_usd) VALUES (?, 'claude-sonnet-5-5', 'preverjanje', 0.01)").run(s.id);
    await h.ask(s, "Kako začnem geometrijsko nalogo?");
    assert.equal(h.reviewCalls.length, 1, "nad dnevno mejo brez pregleda");
  } finally {
    delete process.env.EVKLID_LIVE_CHECK_DAILY_USD;
    h.close();
  }
});

test("live check: EVKLID_LIVE_CHECK=0 turns everything off", async () => {
  process.env.EVKLID_LIVE_CHECK = "0";
  const h = harness({ answers: ["Velja $7 \\cdot 8 = 54$.", "Odgovor.", LONG], fixes: ["Popravek: 56."] });
  try {
    const s = await h.student({ track: "COMPETITION" });
    const r = await h.ask(s, "Koliko je 7 krat 8?");
    await h.ask(s, "Reši enačbo 2x + 3 = 11");
    await h.ask(s, "Kako začnem geometrijsko nalogo?");
    assert.equal(h.calls.length, 3, "brez popravka");
    assert.ok(h.calls.every((c) => !c.isFix && c.messages.at(-1).content.length === 1), "brez opombe");
    assert.equal(h.reviewCalls.length, 0);
    assert.doesNotMatch(r.messages.at(-1).display_text, /Popravek/);
  } finally {
    delete process.env.EVKLID_LIVE_CHECK;
    h.close();
  }
});

test("live check: extraction stays conservative and stated values are checked against the solver", () => {
  const sol = (t) => presolve(t)?.problems.map((p) => `${p.type}:${p.answer}`).join("|") ?? null;
  assert.equal(sol("Reši enačbo 2x + 3 = 11"), "equation:x = 4");
  assert.equal(sol("Koliko je 3 + 4 · 5?"), "arith:23");
  assert.equal(sol("Reši sistem x + y = 5 in x - y = 1"), "system:x = 3,\\quad y = 2");
  assert.equal(sol("Odvajaj x^3 + 2x"), "derivative:f'(x) = 3x^{2} + 2");
  assert.equal(sol("Reši $2x+3=11$, dobil sem $x = 5$"), "equation:x = 4", "učenčev odgovor ni naloga");
  assert.equal(sol("Koliko je 7 · 8?"), "arith:56", "AUDIT-069: tudi ena sama operacija");
  for (const t of ["x = 5", "Je $x = 5$?", "Imam 3 jabolka in 2 hruški, koliko je vseh?", "Reši 2x + 3 = 11 in povej, ali je rešitev soda", "x^2 < 4"]) assert.equal(presolve(t), null, t);

  const pre = presolve("Reši x^2 - 5x + 6 = 0");
  assert.equal(codeFindings("Rešitvi sta $x_1 = 2$ in $x_2 = 3$.", pre).issue, null);
  assert.match(codeFindings("Rešitvi sta $x_1 = 2$ in $x_2 = 4$.", pre).issue, /x = 4/);
  assert.equal(codeFindings("Če bi bil $x = 5$, leva stran ne bi bila 0.", pre).issue, null, "hipotetična vrednost");
  assert.deepEqual(codeFindings("Najprej razmisli, kaj veš o enačbi.", pre), { checked: 0, issue: null });
  assert.equal(fixBlock("OK"), null);
  assert.equal(fixBlock("Popravek: $7 \\cdot 8 = 56$."), "\n\n> **Popravek:** $7 \\cdot 8 = 56$.");
  assert.equal(insertFix("A." + META, "\n\nB"), "A.\n\nB" + META);
});

test("live check: rounded, approximate and ± values and quoted student mistakes are not corrected", () => {
  const pre = presolve("Reši enačbo $x^2 - 2 = 0$");
  for (const a of [
    "Rešitvi sta $x_1 = \\sqrt{2} \\approx 1{,}41$ in $x_2 = -\\sqrt{2}$.",
    "Rešitvi sta $x_1 = 1,41$ in $x_2 = -1,41$ (zaokroženo).",
    "Rešitvi sta $x_1 = 1{,}414$ in $x_2 = -1{,}414$.",
    "Torej $x = \\pm\\sqrt{2}$.",
    "Torej $x \\approx 1{,}4$.",
  ])
    assert.equal(codeFindings(a, pre).issue, null, a);
  for (const a of ["Torej $x = 2$.", "Torej $x_1 = \\sqrt{3} \\approx 1{,}73$.", "Torej $x \\approx 1{,}7$."]) assert.ok(codeFindings(a, pre).issue, a);
  const sys = presolve("Reši sistem: 3x + y = 1, x - y = 2");
  assert.equal(codeFindings("$x = 0{,}75$ in $y = -1{,}25$", sys).issue, null);
  assert.ok(codeFindings("$x = 1$ in $y = -1$", sys).issue);
  // Zavrnjen kandidat in učenčev račun nista trditev odgovora.
  const lin = presolve("Reši 2x + 3 = 7");
  assert.equal(codeFindings("Kandidat $x = 1$ odpade.\nRešitev je $x = 2$.", lin).issue, null);
  assert.equal(codeFindings("Ti si napisal $3 + 4 \\cdot 2 = 14$. Pazi na vrstni red.").issue, null);
  assert.equal(codeFindings("Če bi najprej sešteli, bi dobili $3 + 4 \\cdot 2 = 14$.").issue, null);
  assert.ok(codeFindings("Torej $3 + 4 \\cdot 2 = 14$.").issue, "lasten napačen račun ostane ujet");
});

test("live check: later turns are presolved only as a new task; the note keeps the history cacheable", () => {
  // Med vodenjem je »2x = 12« učenčev (morda napačen) korak: opomba bi ga potrdila, preračun pa bi
  // pravilen odgovor (»x = 5« za 2x + 3 = 13) označil za napačnega.
  assert.equal(presolve("2x = 12", { first: false }), null);
  assert.equal(presolve("Dobil sem $2x = 12$", { first: false }), null);
  assert.ok(presolve("Reši še $3x + 1 = 7$", { first: false }));
  assert.ok(presolve("2x = 12"), "prvo sporočilo pogovora je naloga");
  const sent = withNote([{ role: "user", content: [{ type: "text", text: "Reši 2x + 3 = 7" }] }], "<preverjen_racun>…</preverjen_racun>");
  assert.deepEqual(sent[0].content[0], { type: "text", text: "Reši 2x + 3 = 7", cache_control: { type: "ephemeral" } }, "točka predpomnilnika pred opombo");
  assert.equal(sent[0].content[1].cache_control, undefined);
});

test("live check: a corrector reply that is not a headed correction is not shown", () => {
  assert.equal(fixBlock("OK – the answer only shows the student's mistake."), null);
  assert.equal(fixBlock("**OK**"), null);
  assert.equal(fixBlock("The answer is correct."), null);
  assert.match(fixBlock("Popravek: $x = 4$."), /\*\*Popravek:\*\* \$x = 4\$/);
});

test("verdict check: a wrong confirmation is never shown; the tutor answers again with the reviewer's finding", async () => {
  const h = harness({
    answers: ["Kaj misliš, ali je na Luni teža?", "Točno tako, na Luni ni teže. Kaj pa masa?", "Hm, ni čisto tako: na Luni teža je, le šestkrat manjša. Zakaj je manjša?"],
    reviews: ["NAPAKA: the student's claim is wrong, weight on the Moon is about 1/6 of that on Earth; the tutor confirmed it."],
  });
  try {
    const s = await h.student({ subject: "FIZ" });
    await h.ask(s, "Kako je s težo na Luni?");
    const conv = h.store.db.prepare("SELECT id FROM conversations ORDER BY id DESC LIMIT 1").get();
    const r = await (async () => {
      const sse = await (await fetch(`http://127.0.0.1:${h.port}/api/conversations/${conv.id}/messages`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ text: "na luni ni teže" }) })).text();
      return { sse, messages: h.store.listMessages(conv.id) };
    })();
    assert.equal(h.reviewCalls.length, 1, "sodbo pregleda model");
    assert.match(h.reviewCalls[0].system, /judged the student's last message/);
    assert.match(h.reviewCalls[0].messages[0].content, /STUDENT'S MESSAGE:\nna luni ni teže[\s\S]*TUTOR'S REPLY:\nTočno tako/);
    assert.equal(h.calls.length, 3, "prvi odgovor, drugi odgovor po pregledu (brez ločenega popravka)");
    // Ponovni odgovor sme poklicati orodje: vsak dodaten krog gre skozi rezervo (trda meja AI, pregled #462).
    assert.equal(typeof h.calls[2].canRound, "function");
    const note = h.calls[2].messages.at(-1).content.at(-1).text;
    assert.match(note, /<preverjen_racun>[\s\S]*weight on the Moon[\s\S]*answer again/);
    assert.doesNotMatch(r.sse, /Točno tako/, "napačna sodba ni prišla do učenca");
    assert.match(r.sse, /šestkrat manjša/);
    assert.match(r.messages.at(-1).display_text, /^Hm, ni čisto tako/);
    assert.doesNotMatch(JSON.stringify(h.store.apiHistory(conv.id)), /preverjen_racun|Točno tako/);
    const k = h.kinds();
    assert.equal(k.sodba, 1);
    assert.equal(k.popravek, 1);
  } finally {
    h.close();
  }
});

test("verdict check: a correct judgement passes with one review; a question is streamed without review", async () => {
  const h = harness({ answers: ["Koliko je 1/2 + 1/3?", "Ni čisto prav: imenovalca se ne seštevata. Kateri skupni imenovalec imata 2 in 3?", "Ulomek je del celote. Koliko je polovica pice?"], reviews: ["OK"] });
  try {
    const s = await h.student();
    const first = await h.ask(s, "Ne znam seštevati ulomkov");
    const post = async (text) => (await fetch(`http://127.0.0.1:${h.port}/api/conversations/${first.c.id}/messages`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ text }) })).text();
    const sse = await post("2/5");
    assert.equal(h.reviewCalls.length, 1);
    assert.equal(h.calls.length, 2, "sodba je pravilna: brez drugega odgovora");
    assert.match(sse, /imenovalca se ne seštevata/);
    const sse2 = await post("kaj je ulomek?");
    assert.equal(h.reviewCalls.length, 1, "vprašanje ni trditev: brez pregleda");
    assert.match(sse2, /del celote/);
  } finally {
    h.close();
  }
});

test("verdict check: when the task from the first message is solvable, the code judges the student's value without the model", async () => {
  const h = harness({ answers: ["Kaj bi naredil najprej?", "Preveri: $2 \\cdot 5 + 3 = 13$, ne $11$. Kje se je zalomilo?"] });
  try {
    const s = await h.student();
    const first = await h.ask(s, "Reši enačbo 2x + 3 = 11");
    const sse = await (await fetch(`http://127.0.0.1:${h.port}/api/conversations/${first.c.id}/messages`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ text: "x = 5" }) })).text();
    assert.equal(h.reviewCalls.length, 0, "koda je sodila, model ni potreben");
    const note = h.calls[1].messages.at(-1).content.at(-1).text;
    assert.match(note, /the student's result x = 5 is wrong; the exact result of the task is \$2x \+ 3 = 11\$ → \$x = 4\$/);
    assert.match(sse, /Kje se je zalomilo/);
    assert.doesNotMatch(sse, /preverjen_racun/);
  } finally {
    h.close();
  }
});

test("verdict check: code judges only a final value; intermediate steps, a later task and both roots are handled", async () => {
  const pre = presolve("Reši enačbo 2x + 4 = 10", { first: true });
  for (const step of ["x = 6 - 3", "x = 2x - 1", "x = 12 : 4", "x = 5 + 7", "3x - 2x = 5 + 7"]) assert.equal(claimNote(step, pre), null, step);
  assert.match(claimNote("dobim x = 6 in potem x = 3", pre), /CORRECT/);
  assert.match(claimNote("x = 3, y = 4", pre), /CORRECT/);
  assert.match(claimNote("x = -3", pre), /x = -3 is WRONG/);
  assert.match(claimNote("x1 = 2, x2 = -2", presolve("Reši x^2 = 4", { first: true })), /CORRECT/);
  assert.match(claimNote("x = 0,9167", presolve("Reši 12x = 11", { first: true })), /CORRECT/);
  // Nova naloga v poznejšem sporočilu: sodba kode proti njej, ne proti prvi.
  const h = harness({ answers: ["Kaj bi naredil?", "Dobro, kaj pa zdaj?", "Preveri še enkrat."] });
  try {
    const s = await h.student();
    const first = await h.ask(s, "Reši enačbo 2x + 3 = 11");
    const post = async (text) => (await fetch(`http://127.0.0.1:${h.port}/api/conversations/${first.c.id}/messages`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ text }) })).text();
    await post("Reši 3x = 15");
    await post("x = 5");
    const note = h.calls[2].messages.at(-1).content.at(-1).text;
    assert.match(note, /the student's result is CORRECT \(exact result of the task: \$3x = 15\$/);
    assert.equal(h.kinds().chat, 3, "vsak odgovor je zabeležen enkrat");
  } finally {
    h.close();
  }
});

test("verdict check: after a later task the solver cannot read, the code does not judge against the old task", async () => {
  const h = harness({ answers: ["Kaj bi naredil najprej?", "Dobro, kaj pa zdaj?", "Točno, $x = 5$. Kaj sledi?"], reviews: ["OK"] });
  try {
    const s = await h.student();
    const first = await h.ask(s, "Reši enačbo 2x + 3 = 11");
    const post = async (text) => (await fetch(`http://127.0.0.1:${h.port}/api/conversations/${first.c.id}/messages`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ text }) })).text();
    await post("Kaj pa 3x = 15?");
    await post("x = 5");
    const note = h.calls.at(-1).messages.at(-1).content;
    assert.equal(note.length, 1, "brez sodbe kode proti stari nalogi");
    assert.equal(h.reviewCalls.length, 1, "sodi model");
  } finally {
    h.close();
  }
});

test("live check: SŠ trigger = labelled exercise, or a »Zapomni si« box inside a solved task", () => {
  assert.equal(hasClaims("Rešitev je $x = 4$.\n\n**Vaja:** Reši $3x + 2 = 11$."), true);
  assert.equal(hasClaims("**Vaja**: reši še $3x = 9$."), true);
  assert.equal(hasClaims("Dodatna vaja: izračunaj maso."), true);
  assert.equal(hasClaims("Za vajo: koliko je $2 \\cdot 7$?"), true);
  assert.equal(hasClaims("Practice: solve $x^2 = 9$."), true);
  assert.equal(hasClaims("**Podatki:** $m = 2$ kg\n…\n> 📌 **Zapomni si:** redoks reakcija …"), true, "okvir v rešeni nalogi");
  assert.equal(hasClaims("> 📌 **Zapomni si:** ulomek je del celote."), false, "sam okvir v razlagi ni dovolj");
  assert.equal(hasClaims("Poskusi sama: koliko je $2 \\cdot 7$?"), false);
  assert.equal(hasClaims("Your turn: what is $2 + 2$?"), false);
  assert.equal(hasClaims("Vaja dela mojstra, zato poskusi še enkrat."), false, "beseda brez oznake ni vaja");
  assert.equal(hasClaims("Rešitev je $x = 4$. Kaj dobiš, če vstaviš?"), false);
});

test("live check: review at SŠ only for claims; OŠ only when switched on; school pool, per-pupil limit", () => {
  const base = { model: "claude-haiku-5-5", lite: false, premium: true, level: 1, risky: false, answerLength: 300 };
  assert.equal(claimReviewFor("SS"), true);
  assert.equal(claimReviewFor("OS"), false);
  assert.equal(claimReviewFor("FAKS"), false);
  assert.equal(needsReview({ ...base, claimLevel: true, claims: true }), true, "SŠ z vajo");
  assert.equal(needsReview({ ...base, claimLevel: true, claims: false }), false, "SŠ brez vaje in okvirja");
  assert.equal(needsReview({ ...base, claimLevel: false, claims: true }), false, "OŠ privzeto brez pregleda");
  assert.equal(needsReview({ ...base, claimLevel: true, claims: true, premium: false }), false, "brezplačni paket");
  assert.equal(LIVE_REVIEW_SS_DAILY_USD(), 0.15, "šolski del je privzeto pol skupne meje");
  assert.equal(LIVE_REVIEW_PER_PUPIL(), 6);
  const spentBy = (m) => (kinds) => kinds.reduce((t, k) => t + (m[k] || 0), 0);
  assert.equal(reviewBlock({ school: true, pupilToday: 0, spent: spentBy({ "preverjanje-sola": 0.15 }) }), "sola");
  assert.equal(reviewBlock({ school: false, pupilToday: 0, spent: spentBy({ "preverjanje-sola": 0.15 }) }), null, "šolski del ne ustavi fakultete");
  assert.equal(reviewBlock({ school: false, pupilToday: 0, spent: spentBy({ "preverjanje-sola": 0.15, preverjanje: 0.15 }) }), "dan", "skupna meja šteje obe vrsti");
  assert.equal(reviewBlock({ school: true, pupilToday: 6, spent: spentBy({}) }), "ucenec");
  assert.equal(reviewKindFor(true), "preverjanje");
  assert.equal(reviewKindFor(false), "preverjanje-sola");
  process.env.EVKLID_LIVE_REVIEW_SS = "0";
  process.env.EVKLID_LIVE_REVIEW_OS = "1";
  process.env.EVKLID_LIVE_REVIEW_SS_DAILY_USD = "0.05";
  process.env.EVKLID_LIVE_REVIEW_PER_PUPIL = "-1";
  try {
    assert.equal(claimReviewFor("SS"), false);
    assert.equal(claimReviewFor("OS"), true);
    assert.equal(LIVE_REVIEW_SS_DAILY_USD(), 0.05);
    assert.equal(reviewBlock({ school: true, pupilToday: 99, spent: spentBy({}) }), null, "brez meje na učenca");
  } finally {
    for (const k of ["EVKLID_LIVE_REVIEW_SS", "EVKLID_LIVE_REVIEW_OS", "EVKLID_LIVE_REVIEW_SS_DAILY_USD", "EVKLID_LIVE_REVIEW_PER_PUPIL"]) delete process.env[k];
  }
  assert.match(LIVE_REVIEW_SYSTEM, /practice exercise/);
  assert.match(LIVE_REVIEW_SYSTEM, /exactly one correct answer/);
  assert.match(LIVE_REVIEW_SYSTEM, /Reply with exactly one line: OK, or NAPAKA: <short reason>\.$/);
});

test("live check: SŠ answer with an exercise is reviewed and corrected; without one it is not", async () => {
  const withEx = "Rešitev je pH = 12, ker je $c(OH^-) = 0{,}01$ mol/L.\n\n**Vaja:** V 0,50 L vode raztopimo 0,40 g MgO. Kolikšen je pH raztopine?";
  const plainSs = "Rešitev je pH = 12, ker je koncentracija hidroksidnih ionov 0,01 mol/L. Preveri še, ali je enota prava in ali je rezultat smiseln za bazično raztopino.";
  const h = harness({ answers: [withEx, plainSs], reviews: ["NAPAKA: MgO je v vodi zelo slabo topen; vaja ni izvedljiva."], fixes: ["Popravek: MgO se v vodi skoraj ne raztopi, zato vzemi raje 0,40 g CaO."] });
  try {
    const s = await h.student({ educational_track: "SREDNJA_SOLA", curriculum_level: "2" });
    const r = await h.ask(s, "Koliko je pH raztopine CaO?");
    // Odgovor z vajo: splošni pregled in vzporedni ciljni pregled vaje in načrta (meritev po #844).
    assert.equal(h.reviewCalls.length, 2, "odgovor z vajo pregleda model (splošni in ciljni pregled)");
    assert.ok(h.reviewCalls.some((c) => /practice exercise/.test(c.system) && /as strictly as the calculations/.test(c.system)), "splošni pregled z navodili za vaje");
    assert.ok(h.reviewCalls.some((c) => /^You check only three things/.test(c.system)), "ciljni pregled vaje");
    assert.match(r.messages.at(-1).display_text, /Popravek:/);
    assert.equal(h.kinds()["preverjanje-sola"], 1, "oba klica sta en vpis porabe");
    await h.ask(s, "Koliko je pH raztopine CaO?");
    assert.equal(h.reviewCalls.length, 2, "brez vaje in okvirja pri SŠ ni pregleda");
  } finally {
    h.close();
  }
});

test("live check: at university the review runs even when the code checked a calculation", async () => {
  const ans = "Velja $3 \\cdot 1000 = 3000$, zato je naslov 3000. Mimogrede: indeksiranje je od 1, zato bi bil naslov 2996, kar je pomembno pri vseh poljih v tem jeziku.";
  const h = harness({ answers: [ans], reviews: ["OK"] });
  try {
    const s = await h.student({ educational_track: "UNIVERZA", curriculum_level: "1" });
    await h.ask(s, "Kateri je naslov elementa?");
    assert.equal(h.reviewCalls.length, 1);
  } finally {
    h.close();
  }
});

test("live check: per-pupil daily limit and skip counter", async () => {
  process.env.EVKLID_LIVE_REVIEW_PER_PUPIL = "1";
  const h = harness({ answers: [LONG, LONG] });
  try {
    const s = await h.student({ track: "COMPETITION" });
    await h.ask(s, "Kako začnem geometrijsko nalogo?");
    await h.ask(s, "Kako začnem geometrijsko nalogo?");
    assert.equal(h.reviewCalls.length, 1, "drugi pregled istega učenca isti dan ne gre");
    const kv = JSON.parse(h.store.db.prepare("SELECT value FROM kv WHERE key = ?").get(SKIP_KV).value);
    const day = Object.values(kv)[0];
    assert.equal(Object.values(day).reduce((t, r) => t + (r.ucenec || 0), 0), 1, "preskok je zapisan z razlogom");
    assert.equal(h.kinds().preverjanje, 1);
  } finally {
    delete process.env.EVKLID_LIVE_REVIEW_PER_PUPIL;
    h.close();
  }
});

test("live check: SŠ reviews use their own pool and kind", async () => {
  process.env.EVKLID_LIVE_REVIEW_SS_DAILY_USD = "0.01";
  const ex = "Rešitev je pH = 12, ker je koncentracija 0,01 mol/L hidroksidnih ionov v raztopini.\n\n**Vaja:** V 0,50 L vode raztopimo 0,40 g CaO. Kolikšen je pH?";
  const h = harness({ answers: [ex, ex, LONG] });
  try {
    const ss = await h.student({ educational_track: "SREDNJA_SOLA", curriculum_level: "2" });
    await h.ask(ss, "Koliko je pH?");
    assert.equal(h.reviewCalls.length, 0, "rezerva pregleda (0,02 $) je večja od šolskega dela");
    const tek = await h.student({ track: "COMPETITION" });
    await h.ask(tek, "Kako začnem geometrijsko nalogo?");
    assert.equal(h.reviewCalls.length, 1, "tekmovanja imajo svojo pot do skupne meje");
  } finally {
    delete process.env.EVKLID_LIVE_REVIEW_SS_DAILY_USD;
    h.close();
  }
});

test("live check: a review that times out is skipped, the answer stays", async () => {
  const slow = () => new Promise(() => {});
  await assert.rejects(reviewAnswer({ question: "q", answer: "a", createFn: slow, timeoutMs: 30 }), (e) => e.name === "TimeoutError");
  const ctl = new AbortController();
  const p = reviewAnswer({ question: "q", answer: "a", createFn: slow, signal: ctl.signal, timeoutMs: 5000 });
  ctl.abort();
  await assert.rejects(p, (e) => e.name === "AbortError");
});

test("live check: the fix call never solves a practice exercise", async () => {
  let system = "";
  await (await import("../../server/live-check.js")).correction({ streamFn: async (a) => ((system = a.system), { text: "OK" }), mode: "think", answer: "x", issue: "y" });
  assert.match(system, /practice exercise, write the whole corrected or replacement exercise again, with every given it needs, no hints or intermediate results and the same difficulty; it must not be the task that the answer has already solved; never give the exercise's solution/);
});

test("live check (SŠ meritev 18. 11.): the fix adds no new facts and may only withdraw an unsure side claim", async () => {
  // BIO-SS-1/encimi-in-atp: popravek je trdil, da hitrost raste nad optimumom, in dodal termostabilne encime.
  let system = "";
  await (await import("../../server/live-check.js")).correction({ streamFn: async (a) => ((system = a.system), { text: "OK" }), mode: "think", answer: "x", issue: "y" });
  assert.match(system, /^Except for corrected data or a replacement practice exercise, the correction fixes only the statements named in the problem \(every one of them, briefly\), adds nothing else/m);
  assert.match(system, /withdraw it instead \(Slovenian: "Popravek: trditve »…« ne upoštevaj; za to nalogo ni potrebna\."\)/);
  assert.doesNotMatch(system, /ne drži; za to nalogo/);
  // Pregled PR #833: »poenostavitev« ni izhod za napačno uporabljeno pravilo (K > 1 pri Kc z enoto).
  assert.match(system, /correctly applied textbook rule of the student's level lacks a rare exception, reply exactly OK \(do not name or fix its flaw\)\. A rule applied where it does not hold \(for example comparing a quantity with a unit with 1\) is a real mistake\./);
  assert.match(LIVE_REVIEW_SYSTEM, /applied where it holds is not an error just because it omits rare exceptions; a rule applied where it does not hold is an error/);
  assert.match(LIVE_REVIEW_SYSTEM, /quote only the wrong words \(at most about ten\)/);
  assert.match(LIVE_REVIEW_SYSTEM, /every written equality true \(a rounded value written with = is fine\)/);
  // KEM-SS-2/kemijsko-ravnotezje: »K > 1, prevladujejo produkti« pri Kc z enoto pregled ni ujel.
  assert.match(LIVE_REVIEW_SYSTEM, /every interpretation of a result/);
  assert.match(LIVE_REVIEW_SYSTEM, /quantity with a unit cannot be compared with the pure number 1/);
  assert.match(LIVE_REVIEW_SYSTEM, /give the correct fact in a few words/);
});

test("live check (meritev SŠ 18. 11. po #833): review catches generalisations, side causes, inconsistent exercises and plans", async () => {
  // BIO-SS-2/nastanek-vrst: neplodnost mule le z lihim številom kromosomov, posplošeno v pravilo.
  assert.match(LIVE_REVIEW_SYSTEM, /so is an empirical rule \(biology, chemistry, physics\) stated for all cases that is false for common cases at the student's level or that generalises the single case of the task/);
  // Pregled #835: pravilna splošna učbeniška pravila, definicije in izreki ostanejo brez pogojev.
  assert.match(LIVE_REVIEW_SYSTEM, /A correct general textbook rule \(»metals conduct electricity«\), a definition or a mathematical theorem needs no added conditions\./);
  assert.match(LIVE_REVIEW_SYSTEM, /explanation of why something happens: it must give the textbook cause, not only a feature that merely goes with it/);
  // BIO-SS-1/encimi-in-atp: vaja pripiše isti amilazi pri isti temperaturi drugo hitrost.
  assert.match(LIVE_REVIEW_SYSTEM, /must not give the object of the task, under the same conditions, a value different from the task's/);
  // BIO-SS-1/raziskovanje-v-biologiji: namenoma pomanjkljiv poskus v vaji je bil popravljen, neenake skupine v načrtu ne.
  assert.match(LIVE_REVIEW_SYSTEM, /An exercise that on purpose describes a flawed experiment, plan or wrong claim and asks the student to find, judge or improve it is not an error under any of the points above\./);
  assert.match(LIVE_REVIEW_SYSTEM, /every experiment plan: the group counts add up/);
  // KEM-SS-2/sibke-kisline-in-baze, FIZ-SS-3/elektromagnetno-valovanje
  assert.match(LIVE_REVIEW_SYSTEM, /what the task says must match the task \(a claim about what the student's textbook says that is not quoted in the question is an error\), and every warning must be unambiguous/);
  assert.match(LIVE_REVIEW_SYSTEM, /Reply with exactly one line: OK, or NAPAKA: <short reason>\.$/);
  // BIO-SS-4/molekularna-genetika, KEM-SS-3: popravek ob pravilni pretvorbi ali zaokroženem vmesnem rezultatu.
  let system = "";
  await (await import("../../server/live-check.js")).correction({ streamFn: async (a) => ((system = a.system), { text: "OK" }), mode: "think", answer: "x", issue: "y" });
  assert.match(system, /a correct unit conversion like 1 B = 8 bit or a value computed from unrounded intermediate results\), or the problem only says/);
});

test("live check (pregled PR #833): review and fix get the student's level", async () => {
  const { correction } = await import("../../server/live-check.js");
  let user = "";
  const createFn = async (p) => ((user = p.messages[0].content), { content: [{ type: "text", text: "OK" }], usage: {}, model: "m" });
  await reviewAnswer({ question: "q", answer: "a", stopnja: "SS", createFn });
  assert.match(user, /^Student's level: SŠ \(secondary school\)\n\nSTUDENT QUESTION:/);
  await reviewAnswer({ question: "q", answer: "a", stopnja: "OS", createFn });
  assert.match(user, /^Student's level: OŠ/);
  await reviewAnswer({ question: "q", answer: "a", createFn });
  assert.match(user, /^STUDENT QUESTION:/, "brez stopnje ni vrstice");
  let fixUser = "";
  await correction({ streamFn: async (a) => ((fixUser = a.messages[0].content[0].text), { text: "OK" }), mode: "think", answer: "x", issue: "y", stopnja: "FAKS" });
  assert.match(fixUser, /^Student's level: faks \(university\)\n\nStudent's language code: sl/);
});

test("code check (2026-11-11 round 2): bonds v = 8 − z use outer electrons, not the atomic number", () => {
  // Meritev 11. 11., KEM-OS-8/kovalentna-vez: »v = 8 − 7 = 1« za dušik.
  assert.match(valenceIssue("1. Dušik ima vrstno število 7, zato $v = 8 - 7 = 1$.").issue, /N has 5 outer.*atomic number|atomic number.*5 outer/);
  assert.match(valenceIssue("Za dušik: $v = 8 - z = 8 - 7 = 1$").issue, /v = 8 - 5 = 3/);
  assert.match(valenceIssue("Ogljik tvori $v = 8 - 4 = 4$ vezi, vsak kisik $v = 8 - 8 = 0$.").issue, /kisik \(O\)/, "napaka pri drugem elementu v vrstici");
  for (const a of [
    "1. Vsak atom dušika tvori $v = 8 - 5 = 3$ vezi.",
    "Ogljik tvori $v = 8 - 4 = 4$ vezi, vsak kisik $v = 8 - 6 = 2$ vezi, vsak vodik $v = 2 - 1 = 1$.",
    "Za $\\mathrm{O}$: $v = 8 - 6 = 2$; za $\\mathrm{Cl}$: $v = 8 − 7 = 1$",
    "Hitrost dušika $v = 8 - 2t$",
    "Če bi za dušik vzel $v = 8 - 7$, bi dobil eno vez.",
    "$v = 8 - 7 = 1$",
  ])
    assert.equal(valenceIssue(a).issue, null, a);
  // Pregleda PR #574: drug element v vrstici, hitrost, množenje, klorofil/klorid, učenčev račun, »vzel«.
  assert.equal(valenceIssue("Ogljik ima 4 zunanje elektrone in se veže s kisikom: $v = 8 - 4 = 4$.").issue, null, "4 je ogljikov");
  assert.match(valenceIssue("Dušik in klor: za dušik $v = 8 - 7 = 1$").issue, /atomic number/, "7 = vrstno število dušika, tudi ob kloru");
  for (const a of ["Ogljik: $v = 8 - 2\\cdot k$", "Ogljik: $v = 8 - 2 \\times t$", "Ogljik se giblje: v = 8 - 3 = 5 m/s", "Hitrost delca ogljika: $v = 8 - 3 = 5$", "Ogljik: $v = 8 - 3 = 5\\,\\text{m/s}$", "Klorofil: $v = 8 - 3$", "Kloridni ion: $v = 8 - 3$", "Za dušik je učenec vzel $v = 8 - 7 = 1$."])
    assert.equal(valenceIssue(a).issue, null, a);
  assert.equal(valenceIssue("Dušik: $v = 8 - 7 = 1$", "Ali je za dušik v = 8 − 7?").issue, null, "učenčev račun iz sporočila");
  assert.match(valenceIssue("Dušik ima 15 nukleonov in še nekaj besedila, ki je dolgo, dolgo, dolgo, dolgo pred računom $v = 8 - 7 = 1$.").issue ?? "", /^$/, "ime več kot 60 znakov pred računom ne šteje");
  // V codeFindings: popravek pride tudi pri OŠ, kjer pregleda z modelom ni.
  assert.match(codeFindings("Dušik: $v = 8 - 7 = 1$").issue, /outer \(valence\) electrons/);
});

test("code check (round 4): main-group elements use groups 1–18, not the old main-group number", () => {
  // Ciljna meritev po krogu 3, KEM-OS-8/kovalentna-vez: dušik »v 5. skupini« namesto v 15.
  assert.match(groupIssue("Dušik je v 5. skupini, zato ima 5 zunanjih elektronov.").issue, /15\. skupina/);
  assert.match(groupIssue("Atom $\\mathrm{O}$ spada v 6. skupino periodnega sistema.").issue, /O\) in the 6\. skupina.*16\. skupina/);
  assert.match(codeFindings("Klor je v 7. skupini.").issue, /17\. skupina/, "popravek tudi pri OŠ brez pregleda");
  for (const a of [
    "Dušik je v 15. skupini, zato ima 5 zunanjih elektronov.",
    "Kisik je v 16. skupini, ogljik v 14. skupini.",
    "Dušik (15. skupina) ima 5 zunanjih elektronov; v stari oznaki je to 5. skupina glavnih skupin.",
    "Kisik reagira s kovinami 1. in 2. skupine.",
    "Natrij je v 1. skupini.",
    "Ali je dušik v 5. skupini?",
    "Ne drži, da je dušik v 5. skupini.",
    "Dušik ima 15 nukleonov in še nekaj besedila, ki je dolgo, dolgo, dolgo, dolgo, dolgo pred 5. skupino.",
  ])
    assert.equal(groupIssue(a).issue, null, a);
  assert.equal(groupIssue("Dušik je v 5. skupini.", "Učitelj pravi, da je dušik v 5. skupini.").issue, null, "oznaka iz učenčevega sporočila");
  // Pregled A (PR #585): prehodne kovine, skupina česa drugega, nova poved.
  for (const a of [
    "Kisik tvori okside s kovinami, npr. s kromom iz 6. skupine.",
    "Ogljik in titan: titan je v 4. skupini.",
    "Dušik in vanadij (5. skupina) tvorita nitrid.",
    "Fluor reagira z $\\mathrm{Mn}$ iz 7. skupine.",
    "Ogljik: najprej rešimo 4. skupino nalog",
    "Kisik ima 6 zunanjih elektronov. 6. skupina učencev naj nariše model.",
  ])
    assert.equal(groupIssue(a).issue, null, a);
  for (const a of ["Halogeni (fluor, klor, brom, jod) so v 7. skupini.", "Dušik je v 2. periodi in 5. skupini.", "Kisik je nekovina. Kisik je v 6. skupini."])
    assert.ok(groupIssue(a).issue, a);
});

test("code check (round 5): period of light elements and electron pairs around one period-2 atom", () => {
  // Ciljna meritev po krogu 4, KEM-OS-8/kovalentna-vez: »dušik v 3. periodi« in »vsak atom 3 + 2 = 5 parov«.
  assert.match(periodIssue("Dušik je v 3. periodi in 15. skupini.").issue, /N in the 3\. perioda.*2\. perioda/);
  assert.ok(periodIssue("Atom $\\mathrm{O}$ leži v 3. periodi.").issue, "simbol v LaTeXu");
  assert.ok(periodIssue("Natrij je v 2. periodi.").issue, "Na je v 3. periodi");
  assert.match(codeFindings("Dušik v 3. periodi ima 5 zunanjih elektronov.").issue, /2\. perioda/, "popravek tudi pri OŠ brez pregleda");
  for (const a of [
    "Dušik je v 2. periodi in 15. skupini.",
    "Natrij in klor sta v 3. periodi.",
    "Vodik je v 1. periodi.",
    "Ogljik je v 2. periodi, $\\mathrm{Na}$ v 3. periodi.",
    "Pod dušikom je v 3. periodi fosfor.",
    "Fosfor je pod dušikom v 3. periodi.",
    "Dušik ima manj lupin kot elementi 3. periode.",
    "Ali je dušik v 3. periodi?",
    "Ne drži, da je dušik v 3. periodi.",
    "Učenec postavi magnezij v 2. periodo, ker ima 2 zunanja elektrona.",
    "$\\mathrm{M^{3+}}$: $[\\mathrm{Ar}]\\,3d^5$, argon ima $18$ elektronov; M je v 4. periodi",
    "Kisik je v 2. periodi. 3. perioda nihanja traja dlje.",
  ])
    assert.equal(periodIssue(a).issue, null, a);
  assert.equal(periodIssue("Dušik je v 3. periodi.", "Ali je dušik v 3. periodi?").issue, null, "perioda iz učenčevega sporočila");
  // Pregled A (PR #589): element 4. periode ali višje je pravi osebek; imenovalnik na začetku stavka; »element« zadene.
  for (const a of [
    "Kisik reagira s kalijem, ki je v 4. periodi.",
    "Klor in brom: brom je v 4. periodi.",
    "$\\mathrm{Cl}$ in $\\mathrm{Br}$: $\\mathrm{Br}$ je v 4. periodi.",
    "Natrij reagira s kalcijem iz 4. periode podobno.",
    "Dušik in arzen sta v 15. skupini, arzen v 4. periodi.",
    "Kisik; kalcij je v 4. periodi.",
    "Vodik se veže z jodom, ki je v 5. periodi.",
    "Magnezij in stroncij sta v 2. skupini; stroncij je v 5. periodi.",
    "Kisik, žveplo, selen: selen je v 4. periodi.",
    "Kloridni ion $\\mathrm{Cl^-}$ ima konfiguracijo argona, kalijev ion K⁺ tudi, kalij pa je v 4. periodi.",
    "Ogljikov dioksid: ogljik in kisik sta nekovini; v 4. periodi pa so kovine kalij in kalcij.",
    "Ogljik tvori verige, 4. perioda pa ima 18 elementov.",
    "Kisik in fluor: 3. perioda vsebuje njune spodnje sosede.",
    "Aluminij je tretji element 3. periode, galij pa je v 4. periodi.",
  ])
    assert.equal(periodIssue(a).issue, null, a);
  for (const a of ["Klor je element 2. periode.", "Fluor je najbolj elektronegativen element 3. periode.", "Argon je žlahtni plin 4. periode."])
    assert.ok(periodIssue(a).issue, a);
  // Kemijske preverbe se združijo v en popravek.
  const both = codeFindings("Dušik je v 5. skupini in v 3. periodi.").issue;
  assert.match(both, /15\. skupina/);
  assert.match(both, /2\. perioda/);

  assert.match(pairsIssue("Vsak atom ima $3 + 2 = 5$ parov.").issue, /at most 4 pairs/);
  assert.ok(pairsIssue("Ob vsakem atomu dušika je 5 elektronskih parov.").issue);
  // Pregled A (PR #589): »so« ni formula SO; vsota veznih in neveznih parov.
  for (const a of ["Ob atomu dušika so 5 parov.", "Okoli kisika so 6 parov.", "Ob dušiku so 3 vezni pari in 2 nevezna para, to je 5 parov.", "Ob dušiku so 3 vezni pari in 2 nevezna para.", "Ob vsakem atomu dušika so 3 vezni in 2 nevezna para."])
    assert.ok(pairsIssue(a).issue, a);
  for (const a of [
    "Ob vsakem atomu dušika so 3 vezni in 1 nevezni par, skupaj 4 pari.",
    "V molekuli $\\mathrm{N_2}$ je skupaj 5 parov.",
    "Vsak atom ima 3 vezne pare, v vsej molekuli pa je 5 parov.",
    "Okoli žvepla v SF₆ je 6 parov.",
    "Okoli žveplovega atoma v SO₄²⁻ je 6 parov.",
    "Vsak atom v $\\mathrm{C_2H_2}$: ogljik ima 4 vezne pare, etin pa 5 veznih parov.",
    "Okoli vsakega atoma ogljika so 4 pari, zato v C₂H₆ nastane 7 veznih parov.",
    "Ob atomu dušika so 3 vezni pari in en nevezni par, tj. 4 pari, a molekula NH₃ ima 3 vezne pare in 1 nevezni par.",
    "Ob atomu dušika je 8 elektronov v parih.",
    "Vsak atom dušika ima 5 zunanjih elektronov in en nevezni par.",
    "Ali ima vsak atom 5 parov?",
  ])
    assert.equal(pairsIssue(a).issue, null, a);
});

test("code check (2026-11-11 round 2): temperatures given in °C are not written as kelvin in a difference", () => {
  // Meritev 11. 11., FIZ-SS-2/notranja-energija-in-toplota: »$\Delta T_3 = 20\,\text{K} - 0\,\text{K}$«.
  const q = "Led z maso 200 g pri 0 °C stalimo in vodo segrejemo do 20 °C.";
  assert.match(celsiusIssue("$\\Delta T_3 = 20\\,\\text{K} - 0\\,\\text{K} = 20\\,\\text{K}$", q).issue, /20 °C and 0 °C/);
  assert.ok(celsiusIssue("$\\Delta T = 20\\,\\mathrm{K} - 0\\,\\mathrm{K}$", "Voda pri $20\\,^{\\circ}\\mathrm{C}$ in led pri $0\\,^\\circ\\text{C}$").issue, "°C v zapisu LaTeX");
  for (const a of ["$\\Delta T = (20 - 0)\\,\\text{K} = 20\\,\\text{K}$", "$\\Delta T = 293\\,\\text{K} - 273\\,\\text{K} = 20\\,\\text{K}$", "$\\Delta T = 20\\,°\\text{C} - 0\\,°\\text{C} = 20\\,\\text{K}$"])
    assert.equal(celsiusIssue(a, q).issue, null, a);
  assert.equal(celsiusIssue("$\\Delta T = 20\\,\\text{K} - 0\\,\\text{K}$", "Plin ohladimo z 20 K na 0 K.").issue, null, "naloga v kelvinih");
  assert.equal(codeFindings("$\\Delta T = 20\\,\\text{K} - 0\\,\\text{K} = 20\\,\\text{K}$", null).issue, null, "brez naloge ni primerjave");
  assert.match(celsiusIssue("$\\Delta T = 20\\,\\text{K} - (-10)\\,\\text{K}$", "Od -10 °C do 20 °C").issue || celsiusIssue("$\\Delta T = 20\\,\\text{K} - -10\\,\\text{K}$", "Od -10 °C do 20 °C").issue, /- \(-10\\,°\\text\{C\}\) = 30/, "negativna temperatura v oklepaju");
});

test("code check (2026-11-11 round 2): an OŠ chemistry answer with v = 8 − 7 for nitrogen gets one correction without a model review", async () => {
  const h = harness({ answers: ["1. Dušik ima vrstno število 7, zato $v = 8 - 7 = 1$ vez."], fixes: ["Popravek: dušik ima 5 zunanjih elektronov, zato $v = 8 - 5 = 3$: vez v $\\mathrm{N_2}$ je trojna."] });
  try {
    const s = await h.student({ educational_track: "OSNOVNA_SOLA", curriculum_level: "8. razred", subject: "KEM" });
    const r = await h.ask(s, "Kakšna vez povezuje atoma dušika v N2?");
    assert.equal(h.calls.length, 2, "odgovor in en popravek");
    assert.ok(h.calls[1].isFix);
    assert.match(h.calls[1].messages[0].content[0].text, /5 outer \(valence\) electrons/);
    assert.equal(h.reviewCalls.length, 0, "pri OŠ brez pregleda z modelom");
    assert.match(r.messages.at(-1).display_text, /\*\*Popravek:\*\* dušik ima 5/);
  } finally {
    h.close();
  }
});

test("»vzel/uporabil« izpusti samo preverjanje vezi, ne računov v popravkih (krog 2, pregled)", () => {
  for (const t of ["Vzel si $g = 10$; pravilno je $F = 2 \\cdot 9{,}81 = 18{,}62\\,\\text{N}$.", "Uporabil bom: $3 \\cdot 4 = 13$."]) {
    assert.ok(codeFindings(t).issue, t);
  }
  assert.equal(valenceIssue("Pri dušiku si vzel vrstno število: $v = 8 - 7 = 1$.").issue, null);
});

test("accuracy round 6: lone pairs drawn in a one-line Lewis formula must match v = 8 − z", () => {
  const R = String.raw;
  const bad = [
    [R`Lewisova formula: $:\!\ddot{N}\!\equiv\!\ddot{N}\!:$`, /2 lone pair\(s\) on N.*has 1 lone pair/],
    [R`Formula dušika je $:\!\ddot{\mathrm{N}}\!\equiv\!\ddot{\mathrm{N}}\!:$.`, /on N/],
    [R`$::\mathrm{N}\equiv\mathrm{N}::$`, /2 lone pair/],
    [R`$:\mathrm{N}\equiv\mathrm{N}$`, /0 lone pair\(s\) on N/],
    [R`$\mathrm{H}-\ddot{\mathrm{O}}-\mathrm{H}$`, /1 lone pair\(s\) on O.*has 2/],
    [R`Molekula: $\ddot{O}=C=\ddot{O}$`, /on O/],
    [R`$\mathrm{H}{:}{-}\mathrm{Cl}$`, /on H/],
    ["Narišemo ::N≡N:: in preverimo oktet.", /2 lone pair\(s\) on N/],
  ];
  for (const [a, re] of bad) {
    const r = lewisIssue(a);
    assert.match(r.issue || "", re, a);
    assert.ok(r.issue.includes("{:}\\mathrm{N}{\\equiv}\\mathrm{N}{:}"), "popravek pokaže pravilen zapis");
  }
  const ok = [
    R`Formula: $:\!\mathrm{N}\equiv\mathrm{N}\!:$`,
    "Formula: $" + R`{:}\mathrm{N}{\equiv}\mathrm{N}{:}$`,
    "Narišemo :N≡N: in preverimo.",
    R`$\mathrm{H}{-}\overset{\cdot\cdot}{\underset{\cdot\cdot}{\mathrm{O}}}{-}\mathrm{H}$`,
    R`$:\ddot{\mathrm{O}}{=}\mathrm{C}{=}\ddot{\mathrm{O}}:$`,
    "$" + R`{:}\overset{\cdot\cdot}{\underset{\cdot\cdot}{\mathrm{Cl}}}{-}\overset{\cdot\cdot}{\underset{\cdot\cdot}{\mathrm{Cl}}}{:}$`,
    R`$\overset{..}{\underset{..}{O}}=C=\overset{..}{\underset{..}{O}}$`,
    R`$\mathrm{H}-\mathrm{C}\equiv\mathrm{N}:$`,
    R`Izjema: $:\mathrm{C}\equiv\mathrm{O}:$`, // CO: C ima 3 vezi, pravilo v = 8 − z ne velja
    R`$[:\mathrm{C}\equiv\mathrm{N}:]^-$`, // ion
    R`$\cdot\mathrm{N}=\mathrm{O}$`, // radikal
    R`$\mathrm{H}-\ddot{\mathrm{N}}-\mathrm{H}$`, // NH₃ v eni vrstici (razvejana)
    R`$\mathrm{H{-}C{\equiv}C{-}H}$`, // brez neveznih parov: ni risbe parov
    R`$\mathrm{CH_3{-}\ddot{N}H_2}$`, // skrajšana formula z indeksi
    R`$m\ddot x + kx = 0$`,
    R`$\mathrm{H}:\mathrm{H}$`, // pikčasta formula veznega para
    R`$a : b = 2 : 3$`,
    "Vez v N≡N: trojna.",
    "Formula je N≡N:",
    "Odgovor: N≡N",
    "razmerje 2:1 in N:O",
    R`Ali je $:\ddot{N}\equiv\ddot{N}:$ prav?`, // vprašanje (SKIP_LINE)
    R`Tvoja formula $:\ddot{N}\equiv\ddot{N}:$ ima preveč parov.`,
    "  ··   ··\n :Cl – Cl:\n  ··   ··", // večvrstična risba
    "     ··\n  H – N – H\n      |\n      H",
  ];
  for (const a of ok) assert.equal(lewisIssue(a).issue, null, a);
  // formula iz učenčevega sporočila ni napaka odgovora
  assert.equal(lewisIssue(R`Tu je $:\ddot{N}\equiv\ddot{N}:$ in`, R`Je $:\ddot{N}\equiv\ddot{N}:$ pravilno`).issue, null);
  assert.equal(lewisIssue(R`Formula: $:\mathrm{N}\equiv\mathrm{N}:$`).checked, 1);
  // priporočeni zapis z gnezdenima \overset in \underset se prebere (ne samo »ni zadetka«)
  const water = R`$\mathrm{H}{-}\overset{\cdot\cdot}{\underset{\cdot\cdot}{\mathrm{O}}}{-}\mathrm{H}$`;
  assert.equal(lewisIssue(water).checked, 1);
  assert.equal(lewisIssue("$" + R`{:}\overset{\cdot\cdot}{\underset{\cdot\cdot}{\mathrm{Cl}}}{-}\overset{\cdot\cdot}{\underset{\cdot\cdot}{\mathrm{Cl}}}{:}$`).checked, 1);
  assert.match(lewisIssue(R`$\mathrm{H}{-}\overset{\cdot\cdot}{\underset{\cdot\cdot}{\mathrm{O}}}{:}{-}\mathrm{H}$`).issue || "", /3 lone pair\(s\) on O/);
});

test("accuracy round 6: codeFindings joins the Lewis finding with the other chemistry checks", () => {
  const a = String.raw`Dušik je v 5. skupini. Formula: $:\!\ddot{N}\!\equiv\!\ddot{N}\!:$`;
  const r = codeFindings(a);
  assert.match(r.issue, /15/);
  assert.match(r.issue, /; the Lewis formula/);
});

test("accuracy round 7: an ionic formula with unreduced cross-rule subscripts is a mistake", () => {
  const R = String.raw;
  const bad = [
    [R`Magnezijev oksid je $\mathrm{Mg_2O_2}$.`, /Mg2O2 → MgO/],
    ["Kalcijev oksid: Ca2O2", /Ca2O2 → CaO/],
    [R`Aluminijev nitrid je $\mathrm{Al_{3}N_{3}}$.`, /Al3N3 → AlN/],
    ["Dobimo Mg₂O₂.", /MgO/],
    [R`Kalcijev sulfat je $\mathrm{Ca_2(SO_4)_2}$.`, /Ca2\(SO4\)2 → CaSO4/],
    ["Zn2S2 je cinkov sulfid.", /ZnS/],
    [R`$\ce{Al3(PO4)3}$`, /AlPO4/],
    ["Po križnem pravilu dobimo Mg₂O₂.", /MgO/], // križno pravilo brez krajšanja
  ];
  for (const [a, re] of bad) assert.match(subscriptIssue(a).issue || "", re, a);
  const ok = [
    R`$\mathrm{H_2O_2}$ je vodikov peroksid.`, // molekulska spojina
    "N2O4", "C2H4", "Hg2Cl2", "Fe2S2", "BaO2",
    "Na2O2 je natrijev peroksid.", // Na⁺: križno pravilo da Na₂O, zato Na₂O₂ ni neskrajšan rezultat
    "Mg3N2", "Al2O3", "CaCl2", "K2SO4", "Mg2+ in O2-", R`$\mathrm{Mg^{2+}}$`,
    "Po križnem pravilu dobimo Mg2O2, skrajšamo v MgO.",
    R`$\mathrm{Mg^{2+}}$ + $\mathrm{O^{2-}}$ → $\mathrm{Mg_2O_2}$ → okrajšamo → $\mathrm{MgO}$`,
    "Najprej $\\mathrm{Mg_2O_2}$.\nTo je $\\mathrm{MgO}$.", // skrajšana oblika je v odgovoru
    "MgO namesto Mg2O2",
    "Ali je Mg2O2 prav?", // SKIP_LINE
    "Ti si napisal Mg2O2.",
    "Križno pravilo da Mg₂O₂, kar še poenostavimo.",
    "Fe₂O₃, Fe₃O₄, Pb₃O₄, C₂H₆, S₂O₃²⁻, CuSO₄·5H₂O, Al₂(SO₄)₃, Mg₃(PO₄)₂",
  ];
  for (const a of ok) assert.equal(subscriptIssue(a).issue, null, a);
  // formula iz učenčevega sporočila ni napaka odgovora
  assert.equal(subscriptIssue("Mg2O2", "Ali je Mg2O2 prav?").issue, null);
  assert.equal(subscriptIssue("Formula je Mg2O2.").checked, 1);
  // združeno z drugimi kemijskimi preverbami v en popravek
  assert.match(codeFindings("Dušik je v 5. skupini. Formula je Mg2O2.").issue, /15.*; the formula Mg2O2/);
});

test("ionRatioIssue (round 8): an ion ratio that does not balance the charges", () => {
  const R = String.raw;
  const bad = [
    ["Zato mora biti na 2 iona Mg²⁺ en ion O²⁻.", /\+4 and −2.*1 Mg per 1 O/], // ocenjevalec, ponovitev po #606
    [R`Na dva iona $\mathrm{Mg^{2+}}$ pride en ion $\mathrm{O^{2-}}$, zato $\mathrm{MgO}$.`, /1 Mg per 1 O/],
    [R`Dva iona $\mathrm{Al^{3+}}$ na dva iona $\mathrm{O^{2-}}$.`, /2 Al per 3 O/],
    ["En ion Ca^{2+} na en ion Cl^-.", /1 Ca per 2 Cl/],
    ["2 Na⁺ per 2 O²⁻", /2 Na per 1 O/],
  ];
  for (const [a, re] of bad) assert.match(ionRatioIssue(a).issue || "", re, a);
  const ok = [
    "Na en ion Mg²⁺ pride en ion O²⁻: MgO.",
    R`En ion $\mathrm{Mg^{2+}}$ na en ion $\mathrm{O^{2-}}$.`,
    "Na 2 iona Al^{3+} pridejo 3 ioni O^{2-}.",
    "dva iona Na⁺ na en ion O²⁻",
    "en ion Ca^{2+} na dva iona Cl^-",
    "3 ioni Mg^{2+} na 2 iona N^{3-}",
    "Dva Mg²⁺ na en O²⁻ bi dala 2, ne 0.", // pogojnik (SKIP_LINE)
    "Dva iona Mg²⁺ na en ion O²⁻ je napačno.",
    "Ali sta na 2 iona Mg²⁺ en ion O²⁻?",
    "Ne dva iona Mg²⁺ na en ion O²⁻, temveč en na en.",
    "Trije ioni Mg²⁺ dajo +6, dva iona N³⁻ dasta −6.", // brez »na«: ni trditve o razmerju
    "Dva iona Mg²⁺ in en ion O²⁻.", // brez »na«
    "Na 2 iona Mg²⁺ pride 1 ion Mg²⁺.", // isti predznak
    "Mg²⁺ na O²⁻", // brez števcev
    "Na 2 iona Mg^{2+} pride en ion O^{2-} in en ion S^{2-}.", // več kot dva iona
    "Praviš, da na 2 iona Mg²⁺ pride en ion O²⁻.", // navedba zmote (pregled #610)
    "Mnogi mislijo, da na 2 iona Mg²⁺ pride en ion O²⁻.",
    "Učenci zmotno pišejo: na 2 iona Mg²⁺ en ion O²⁻.",
    "Recimo, da na 2 iona Mg²⁺ pride en ion O²⁻.",
  ];
  for (const a of ok) assert.equal(ionRatioIssue(a).issue, null, a);
  assert.equal(ionRatioIssue("En ion Mg²⁺ na en ion O²⁻.").checked, 1);
  // razmerje iz učenčevega sporočila
  assert.equal(ionRatioIssue("Torej: na 2 iona Mg²⁺ en ion O²⁻.", "Zakaj je na 2 iona Mg²⁺ en ion O²⁻").issue, null);
  // združeno z drugimi kemijskimi preverbami v en popravek
  // dolga beseda po števcu: brez katastrofalnega vračanja (pregled B #610; prej ~2× čas na črko)
  const t0 = performance.now();
  assert.equal(ionRatioIssue("na 2 " + "Ab".repeat(5000) + "x").issue, null);
  assert.ok(performance.now() - t0 < 500, "ionRatioIssue na dolgi besedi");
  assert.match(codeFindings("Dušik je v 5. skupini. Na 2 iona Mg²⁺ pride en ion O²⁻.").issue, /15.*; ".*does not add up|15.*do not add up/);
});


test("live check (meritev SŠ 18. 11. po #835): all errors in one line, impossible exercise values, notation, swapped words; fix fixes all", async () => {
  const { reviewAnswer, correction } = await import("../../server/live-check.js");
  // BIO-SS-4/molekularna-genetika#3: vaja s 4 biti na nukleotid
  assert.match(LIVE_REVIEW_SYSTEM, /every value it assumes must be possible \(a changed number must not contradict known facts or limits/);
  // BIO-SS-2/nastanek-vrst#2: »mule zaradi lihega števila ne moremo zapisati kot 2n«; molekularna#1: »Bite pretvorimo v bite«
  assert.match(LIVE_REVIEW_SYSTEM, /statements about notation \(what a symbol such as n, 2n or a unit stands for\) must be correct, every sentence must say what is meant \(a swapped word, unit or quantity that changes the meaning, e\.g\. »bite pretvorimo v bite« for bytes, is an error; spelling, grammar, style and informal but correct wording are not\)/);
  assert.match(LIVE_REVIEW_SYSTEM, /a value the exercise clearly states as hypothetical is fine\)/);
  // izjema za namenoma pomanjkljivo vajo je v sklepnem odstavku (velja za vse točke, tudi skupine v načrtu)
  assert.ok(LIVE_REVIEW_SYSTEM.indexOf("find, judge or improve it") > LIVE_REVIEW_SYSTEM.indexOf("every experiment plan"));
  assert.match(LIVE_REVIEW_SYSTEM, /If there are several errors, name every one in the same line, separated by »; «/);
  assert.match(LIVE_REVIEW_SYSTEM, /Reply with exactly one line: OK, or NAPAKA: <short reason>\.$/);
  // Razlog z več napakami ni odrezan pri 300 znakih (parseVerdict).
  const long = "»a« ne drži; ".repeat(40).trim();
  const createFn = async () => ({ content: [{ type: "text", text: `NAPAKA: ${long}` }], stop_reason: "end_turn", usage: {}, model: "m" });
  const r = await reviewAnswer({ question: "q", answer: "a", createFn });
  assert.ok(r.reason.length > 300 && r.reason.length <= 600, `razlog ${r.reason.length} znakov`);
  assert.equal((await reviewAnswer({ question: "q", answer: "a", createFn: async () => ({ content: [{ type: "text", text: "OK" }], stop_reason: "end_turn", usage: {}, model: "m" }) })).reason, null);
  let system = "", user = "";
  await correction({ streamFn: async (a) => ((system = a.system), (user = a.messages[0].content[0].text), { text: "OK" }), mode: "think", answer: "x", issue: "y".repeat(900) });
  assert.match(system, /write a correction of 1 to 4 short sentences/);
  assert.match(system, /^You fix the mistakes in an AI tutor's answer to a student\. You get the answer and the problems/);
  assert.match(system, /If only some of the named problems are real, correct only those and ignore the rest\./);
  assert.match(system, /a clearly hypothetical case \(»če bi …«, »predpostavimo«\), an exercise that on purpose contains a flawed experiment or wrong claim for the student to find, judge or improve,/);
  assert.match(system, /reply exactly OK \(do not name or fix its flaw\)\./);
  assert.doesNotMatch(system, /leave it as it is/);
  assert.ok(user.includes("y".repeat(800)) && !user.includes("y".repeat(801)), "do 800 znakov ugotovitve");
});

test("live check (pregled #840): all NAPAKA lines are collected; a 4-sentence fix for two errors is shown", async () => {
  const { reviewReason, reviewVerdict } = await import("../../server/live-check.js");
  const { parseVerdict } = await import("../../server/instruktor/verify.js");
  const r = (text) => ({ text, verdict: parseVerdict(text) });
  assert.equal(reviewReason(r("OK")), null);
  assert.equal(reviewReason(r("Mula je pravilna.\nNAPAKA: x")), null, "NAPAKA ne na začetku ni sodba za popravek");
  assert.equal(reviewReason(r("NAPAKA: »2n« ne velja; 2n = 63\nNAPAKA: **»4 bite«** – največ 2 bita**")), "»2n« ne velja; 2n = 63; **»4 bite«** – največ 2 bita");
  assert.equal(reviewReason(r("NAPAKA: " + "a".repeat(700))).length, 600);
  // sodba uporablja isto pomožno funkcijo
  const two = "NAPAKA: potrdil je napačen rezultat\nNAPAKA: zavrnil je pravilen korak";
  const v = await reviewVerdict({ context: "c", student: "s", answer: "a", createFn: async () => ({ content: [{ type: "text", text: two }], stop_reason: "end_turn", usage: {}, model: "m" }) });
  assert.equal(v.reason, "potrdil je napačen rezultat; zavrnil je pravilen korak");
  // Realen popravek dveh napak v štirih stavkih (nastanek-vrst#2) ostane prikazan (meja 1600 znakov).
  const fix = "Popravek: tudi mulo zapišemo kot $2n$: v telesnih celicah ima $2n = 63$ kromosomov, oznaka $2n$ pove le, da je celica telesna in ima po en nabor od vsakega starša, ne pa, da je število sodo. Liho število ni razlog za neplodnost, zato trditve »Če skupno število ni sodo, je križanec neploden« ne upoštevaj. Mula je neplodna, ker kromosomi konja in osla niso homologni in se v mejozi ne morejo pravilno spariti. Zato pri mejozi ne nastanejo normalne spolne celice in mula nima potomcev.";
  assert.ok(fix.length > 400 && fix.length < 1600);
  const block = fixBlock(fix);
  assert.match(block, /^\n\n> \*\*Popravek:\*\* tudi mulo zapišemo kot \$2n\$/);
  assert.ok(block.includes("se v mejozi ne morejo pravilno spariti"));
  assert.equal(fixBlock("Popravek: " + "x".repeat(1600)), null, "predolg popravek ni prikazan");
});

test("live check (meritev SŠ po #844, pregled #848): SŠ answers with an exercise or experiment plan get a focused check with thinking in parallel", async () => {
  const { reviewAnswer, needsExtraCheck, reviewCalls, hasPlan, EXTRA_SYSTEM, extraReason } = await import("../../server/live-check.js");
  const vaja = "Rešitev je **5 min**.\n\n**Vaja:** Fotografija velikosti 1 MB je zapisana s 4 biti na nukleotid. Koliko nukleotidov potrebujemo?";
  const plan = "**Boljši načrt:**\n- Vzamemo 6 enakih desk.\n- Tri premazane in tri nepremazane na sonce, tri premazane in tri nepremazane v senco.";
  assert.equal(needsExtraCheck(vaja, "SS"), true);
  assert.equal(needsExtraCheck(plan, "SS"), true);
  assert.equal(hasClaims(plan), true, "odgovor samo z načrtom gre v pregled");
  assert.equal(hasPlan("Načrt: delimo maso s hitrostjo."), false, "Načrt iz vzorca računske naloge ni načrt poskusa");
  assert.equal(needsExtraCheck("Rešitev je **5 min**.", "SS"), false);
  assert.equal(needsExtraCheck(vaja, "FAKS"), false);
  assert.equal(needsExtraCheck(vaja, "OS"), false, "OŠ le z EVKLID_LIVE_REVIEW_OS=1");
  assert.equal(reviewCalls(vaja, "SS"), 2);
  assert.equal(reviewCalls("Rešitev je **5 min**.", "SS"), 1);
  for (const s of [
    "list every value and fact it assumes", "agrees with the fixed facts of the task and of nature", "concentrations above solubility, probabilities or fractions above 1",
    "the given values agree with each other, units included (no extra given value that contradicts the others)", "given to the right object (parent or offspring",
    "has exactly one correct answer or solution set (several roots, or several items the exercise asks for, are fine), and solve it. An open question (propose, design, give examples, explain, justify) needs no single answer; for it check only that its data are possible and consistent.",
    "Rounded textbook constants and values (g = 10 m/s², N_A = 6·10²³) are fine.", "count the items it assigns to every group and condition", "must add up to the stated total",
    "every group or condition that is compared must have the same number of repeats (a plan need not combine every condition with every other). Check only the tutor's own plan; a plan quoted from the student or the task in order to criticise it is fine.",
    "find, judge or improve it is fine", "clearly states as hypothetical", "Never write the exercise's result; name only the wrong data and the corrected data.",
  ]) assert.ok(EXTRA_SYSTEM.includes(s), s);
  assert.match(EXTRA_SYSTEM, /End with one final line: OK, or NAPAKA: /);
  assert.doesNotMatch(EXTRA_SYSTEM, /in your thinking/);
  // Sodba ciljnega pregleda je zadnja vrstica.
  assert.equal(extraReason({ text: "Vaja predpostavlja 4 bite.\nNAPAKA: to je napačno\n\n**NAPAKA: »4 biti« – največ 2 bita**" }), "»4 biti« – največ 2 bita");
  assert.equal(extraReason({ text: "NAPAKA: to bi bilo napačno, a je hipotetično.\nOK" }), null);

  const systems = [];
  const params = [];
  const reply = (text) => ({ content: [{ type: "text", text }], stop_reason: "end_turn", usage: { input_tokens: 100, output_tokens: 10 }, model: "claude-sonnet-5-5" });
  const createFn = async (p) => (systems.push(p.system), params.push(p), reply(p.system === EXTRA_SYSTEM ? "Preštejem: 1 MB …\nNAPAKA: »4 biti na nukleotid« – največ 2 bita" : "OK"));
  const logged = [];
  const usage = { log: (id, model, u, kind) => (logged.push({ u, kind }), 0.01) };
  const r = await reviewAnswer({ question: "q", answer: vaja, stopnja: "SS", createFn, usage, kind: "preverjanje-sola" });
  assert.equal(r.reason, "»4 biti na nukleotid« – največ 2 bita");
  assert.equal(r.extra, true);
  assert.equal(systems.length, 2);
  assert.deepEqual(params.find((p) => p.system === EXTRA_SYSTEM).thinking, { type: "adaptive" }, "ciljni pregled z razmislekom");
  assert.equal(params.find((p) => p.system !== EXTRA_SYSTEM).thinking, undefined, "splošni pregled brez spremembe");
  assert.equal(logged.length, 1, "en vpis porabe (meja pregledov na učenca šteje en pregled)");
  assert.equal(logged[0].u.input_tokens, 200);
  assert.equal(logged[0].u.output_tokens, 20);
  // Obe najdbi skupaj; enaki razlogi le enkrat
  const both = async (p) => reply(p.system === EXTRA_SYSTEM ? "NAPAKA: 6 desk, razporejenih 12" : "NAPAKA: »2n« ne velja");
  assert.equal((await reviewAnswer({ question: "q", answer: plan, stopnja: "SS", createFn: both })).reason, "»2n« ne velja; 6 desk, razporejenih 12");
  const same = async () => reply("NAPAKA: 6 desk, razporejenih 12");
  assert.equal((await reviewAnswer({ question: "q", answer: plan, stopnja: "SS", createFn: same })).reason, "6 desk, razporejenih 12");
  // Brez vaje in načrta en klic; neuspel ciljni pregled ne ustavi splošnega.
  systems.length = 0;
  assert.equal((await reviewAnswer({ question: "q", answer: "Rešitev je **5 min**.", stopnja: "SS", createFn })).reason, null);
  assert.equal(systems.length, 1);
  const flaky = async (p) => { if (p.system === EXTRA_SYSTEM) throw new Error("rok"); return reply("OK"); };
  const f = await reviewAnswer({ question: "q", answer: vaja, stopnja: "SS", createFn: flaky });
  assert.equal(f.reason, null);
  assert.equal(f.extra, false);
  // Splošni pregled ne uspe, ciljni uspe: poraba ciljnega je zapisana (en vpis), napaka splošnega gre naprej (rok, preskok).
  logged.length = 0;
  const mainFails = async (p) => { if (p.system !== EXTRA_SYSTEM) throw Object.assign(new Error("rok"), { name: "TimeoutError" }); return reply("OK"); };
  await assert.rejects(reviewAnswer({ question: "q", answer: vaja, stopnja: "SS", createFn: mainFails, usage, kind: "preverjanje-sola" }), { name: "TimeoutError" });
  assert.equal(logged.length, 1);
  assert.equal(logged[0].u.input_tokens, 100);
});

test("live check (pregled #848): two review calls reserve twice in the school pool and in the pupil's limit", async () => {
  const { Usage } = await import("../../server/poraba/usage.js");
  const { checkReserveUsd } = await import("../../server/poraba/meje-ai.js");
  const { MODEL_MID } = await import("../../server/instruktor/claude.js");
  const vaja = "Rešitev je pH = 12, ker je koncentracija 0,01 mol/L hidroksidnih ionov v raztopini.\n\n**Vaja:** V 0,50 L vode raztopimo 0,40 g CaO. Kolikšen je pH?";
  const box = "**Podatki:** $c = 0{,}01$ mol/L\n**Iščemo:** pH\n\nRešitev je pH = 12, ker je koncentracija 0,01 mol/L.\n\n> 📌 **Zapomni si:** pH + pOH = 14 pri 25 °C.";
  class Spy extends Usage {
    constructor(db) {
      super(db);
      this.takes = [];
    }
    hold(id, capsFn) {
      const h = super.hold(id, capsFn);
      const take = h.take;
      h.take = (usd) => (this.takes.push({ id, usd }), take(usd));
      return h;
    }
  }
  // Šolski del 0,03 $: dvojna rezerva (0,04 $) ne gre, enojna (0,02 $) gre.
  process.env.EVKLID_LIVE_REVIEW_SS_DAILY_USD = "0.03";
  const store = openDb(":memory:");
  const usage = new Spy(store.db);
  const reviewCalls = [];
  const answers = [vaja, box];
  const streamFn = async ({ mode, onText }) => {
    const text = answers.shift() + META;
    onText(text);
    return { content: [{ type: "text", text }], text, stopReason: "end_turn", model: modeParams(mode).model, usage: { input_tokens: 100, output_tokens: 20 } };
  };
  const reviewCreateFn = async (p) => (reviewCalls.push(p), { content: [{ type: "text", text: "OK" }], stop_reason: "end_turn", model: p.model, usage: { input_tokens: 100, output_tokens: 10 } });
  const server = createApp(store, { streamFn, reviewCreateFn, usage }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const call = async (path, body) => (await fetch(base + path, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(body) })).json().catch(() => null);
  try {
    const s = await call("/api/students", { name: "Ana", settings: { educational_track: "SREDNJA_SOLA", curriculum_level: "2" } });
    const c1 = await call(`/api/students/${s.id}/conversations`, {});
    await fetch(`${base}/api/conversations/${c1.id}/messages`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ text: "Koliko je pH?" }) }).then((r) => r.text());
    assert.equal(reviewCalls.length, 0, "dvojna rezerva je večja od šolskega dela: brez klica");
    const kv = JSON.parse(store.db.prepare("SELECT value FROM kv WHERE key = ?").get(SKIP_KV).value);
    assert.equal(Object.values(kv)[0].SS.sola, 1, "preskok »sola«");
    const c2 = await call(`/api/students/${s.id}/conversations`, {});
    await fetch(`${base}/api/conversations/${c2.id}/messages`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ text: "Koliko je pH raztopine?" }) }).then((r) => r.text());
    assert.equal(reviewCalls.length, 1, "en klic gre pod mejo");
    // Rezerva v meji učenca: 1 × za odgovor brez vaje; za odgovor z vajo bi bila 2 ×.
    const one = checkReserveUsd(MODEL_MID, "Koliko je pH raztopine?" + box);
    assert.ok(usage.takes.some((t) => t.id === s.id && Math.abs(t.usd - one) < 1e-12), "enojna rezerva učenca");
  } finally {
    delete process.env.EVKLID_LIVE_REVIEW_SS_DAILY_USD;
    server.close();
  }
  // Dvojna rezerva učenca pri vaji (brez šolske meje).
  const store2 = openDb(":memory:");
  const usage2 = new Spy(store2.db);
  const answers2 = [vaja];
  const streamFn2 = async ({ mode, onText }) => {
    const text = answers2.shift() + META;
    onText(text);
    return { content: [{ type: "text", text }], text, stopReason: "end_turn", model: modeParams(mode).model, usage: { input_tokens: 100, output_tokens: 20 } };
  };
  const calls2 = [];
  const server2 = createApp(store2, { streamFn: streamFn2, reviewCreateFn: async (p) => (calls2.push(p), { content: [{ type: "text", text: "OK" }], stop_reason: "end_turn", model: p.model, usage: { input_tokens: 100, output_tokens: 10 } }), usage: usage2 }).listen(0);
  const base2 = `http://127.0.0.1:${server2.address().port}`;
  try {
    const post = (path, body) => fetch(base2 + path, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(body) });
    const s = await (await post("/api/students", { name: "Ana", settings: { educational_track: "SREDNJA_SOLA", curriculum_level: "2" } })).json();
    const c = await (await post(`/api/students/${s.id}/conversations`, {})).json();
    await (await post(`/api/conversations/${c.id}/messages`, { text: "Koliko je pH?" })).text();
    assert.equal(calls2.length, 2, "splošni in ciljni pregled");
    const two = 2 * checkReserveUsd(MODEL_MID, "Koliko je pH?" + vaja);
    assert.ok(usage2.takes.some((t) => t.id === s.id && Math.abs(t.usd - two) < 1e-12), "dvojna rezerva učenca");
  } finally {
    server2.close();
  }
});

test("live check (meritev SŠ po #848): the focused check also checks explanations, notation and percentage points; exercises state every given", async () => {
  const { EXTRA_SYSTEM, correction } = await import("../../server/live-check.js");
  assert.match(EXTRA_SYSTEM, /^You check only three things in an AI tutor's answer to a school student: the practice exercise \(»Vaja«, »Practice«\), any plan of an experiment that the tutor proposes, and every explanation of how or why something happens, with its notation and percentages\./);
  // molekularna-genetika#3 (vilici »na nasprotnih straneh«), nastanek-vrst#5 (haploidnost iz oploditve)
  assert.match(EXTRA_SYSTEM, /3\. Explanations and notation: for every sentence that says how or why something happens \(mechanism, cause, order of events, where a process starts and where it ends, what halves or doubles a number\)/);
  assert.match(EXTRA_SYSTEM, /a reason that reverses cause and effect, names the wrong process or place, or gives the wrong order or direction of a process \(»zaostajajočo verigo gradi v smeri 3'→5'«, »vilici začneta na nasprotnih straneh«\) is an error; a simplification that is correct at that level, or a true purpose or function given instead of a mechanism, is fine\./);
  // nastanek-vrst#3 (»63 ni oblike 2n«), raziskovanje#2 (»razlika 40 %«)
  assert.match(EXTRA_SYSTEM, /in biology 2n is the chromosome number of a diploid body cell, such as a human body cell, also when it is odd, and a polyploid's body-cell number may be written 2n = 33 or 3n = 33; in mathematics 2n with a whole number n is even\)/);
  assert.match(EXTRA_SYSTEM, /When two percentages are compared, their difference is in percentage points, not per cent; the rest of a whole \(100 % − 36 % = 64 %\), a share of the same whole found by adding or subtracting shares, and a relative change are correctly in per cent\./);
  // drugi krog pregleda #853: navedena napačna ideja ni napaka inštruktorja
  assert.match(EXTRA_SYSTEM, /Check only the tutor's own explanations; a wrong idea quoted from the student or named as a misconception in order to correct it is fine\./);
  assert.match(LIVE_REVIEW_SYSTEM, /the difference between two compared percentages is in percentage points, while the rest of a whole \(100 % − 36 % = 64 %\) and a relative change are correctly in per cent\);/);
  // molekularna-genetika#4: vaji je manjkal podatek o dveh vilicah
  assert.match(EXTRA_SYSTEM, /states every given its solution needs \(also givens taken over from the task/);
  // pregled #853: sklic in znane ali tabelne vrednosti štejejo kot podani (prompts/system_prompt.md, »Tabelna vrednost«)
  assert.match(EXTRA_SYSTEM, /a clear reference such as »enako kot zgoraj« counts as stating them, and constants, table values and facts the student is expected to know or look up need not be stated\)/);
  assert.match(EXTRA_SYSTEM, /End with one final line: OK, or NAPAKA: /);
  let system = "";
  await correction({ streamFn: async (a) => ((system = a.system), { text: "OK" }), mode: "think", answer: "x", issue: "y" });
  assert.match(system, /write the whole corrected or replacement exercise again, with every given it needs/);
  // pregled #853: nadomestna vaja brez namigov, enako težka, ne naloga, ki jo je odgovor že rešil
  assert.match(system, /no hints or intermediate results and the same difficulty; it must not be the task that the answer has already solved/);
});

test("live check: Render turns on review in OŠ with a 3 $ daily pool (j 18. 11.)", async () => {
  const fs = await import("node:fs");
  const yaml = fs.readFileSync(new URL("../../render.yaml", import.meta.url), "utf8");
  const env = (k) => yaml.match(new RegExp(`- key: ${k}\\n\\s+value: "([^"]*)"`))?.[1];
  assert.equal(env("EVKLID_LIVE_CHECK_DAILY_USD"), "3");
  assert.equal(env("EVKLID_LIVE_REVIEW_OS"), "1");
  const { LIVE_CHECK_DAILY_USD } = await import("../../server/live-check.js");
  const keep = { d: process.env.EVKLID_LIVE_CHECK_DAILY_USD, o: process.env.EVKLID_LIVE_REVIEW_OS };
  process.env.EVKLID_LIVE_CHECK_DAILY_USD = env("EVKLID_LIVE_CHECK_DAILY_USD");
  process.env.EVKLID_LIVE_REVIEW_OS = env("EVKLID_LIVE_REVIEW_OS");
  try {
    assert.equal(LIVE_CHECK_DAILY_USD(), 3);
    assert.equal(LIVE_REVIEW_SS_DAILY_USD(), 1.5, "šolski del (OŠ + SŠ) je polovica");
    assert.equal(claimReviewFor("OS"), true);
    assert.equal(claimReviewFor("SS"), true);
    assert.equal(claimReviewFor("FAKS"), false, "faks gre v pregled kot tvegan odgovor, ne po stopnji");
    assert.equal(LIVE_REVIEW_PER_PUPIL(), 6);
  } finally {
    for (const [k, v] of [["EVKLID_LIVE_CHECK_DAILY_USD", keep.d], ["EVKLID_LIVE_REVIEW_OS", keep.o]]) if (v === undefined) delete process.env[k]; else process.env[k] = v;
  }
  // Najslabši strošek AI na profil je zajamčeni AI paketa (≤ 25 %, dobiček ≥ 75 %): test/placila/stopnje-cene.test.js »75 %«.
  // Da to velja tudi s pregledom, gre pregled v mejo učenca: naslednji test.
});

test("live check: OŠ review (EVKLID_LIVE_REVIEW_OS=1) is reserved in the pupil's AI limit and skipped when it does not fit", async () => {
  const { Usage } = await import("../../server/poraba/usage.js");
  const vaja = "Rešitev je pH = 12, ker je koncentracija 0,01 mol/L hidroksidnih ionov v raztopini.\n\n**Vaja:** V 0,50 L vode raztopimo 0,40 g CaO. Kolikšen je pH?";
  // capUsd: meja AI učenca (kot zajamčeni AI paketa iz računov, usage.capsOf); null = brez meje.
  const run = async (capUsd) => {
    const store = openDb(":memory:");
    const usage = new Usage(store.db);
    let pupil = null;
    if (capUsd != null) usage.configure({ capsOf: (id) => (id === pupil ? [{ key: `test:${id}`, usd: capUsd, spent: 0 }] : []) });
    const reviewCalls = [];
    const streamFn = async ({ mode, onText }) => {
      const text = vaja + META;
      onText(text);
      return { content: [{ type: "text", text }], text, stopReason: "end_turn", model: modeParams(mode).model, usage: { input_tokens: 100, output_tokens: 20 } };
    };
    const reviewCreateFn = async (p) => (reviewCalls.push(p), { content: [{ type: "text", text: "OK" }], stop_reason: "end_turn", model: p.model, usage: { input_tokens: 100, output_tokens: 10 } });
    const server = createApp(store, { streamFn, reviewCreateFn, usage }).listen(0);
    const base = `http://127.0.0.1:${server.address().port}`;
    const post = (path, body) => fetch(base + path, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(body) });
    try {
      const s = await (await post("/api/students", { name: "Ana", settings: { educational_track: "OSNOVNA_SOLA", grade: 8 } })).json();
      pupil = s.id;
      const c = await (await post(`/api/students/${s.id}/conversations`, {})).json();
      await (await post(`/api/conversations/${c.id}/messages`, { text: "Koliko je pH?" })).text();
      const kv = JSON.parse(store.db.prepare("SELECT value FROM kv WHERE key = ?").get(SKIP_KV)?.value || "{}");
      return { calls: reviewCalls.length, skips: Object.values(kv)[0]?.OS || {}, answered: store.listMessages(c.id).some((m) => m.role === "assistant") };
    } finally {
      server.close();
    }
  };
  process.env.EVKLID_LIVE_REVIEW_OS = "1";
  try {
    const open = await run(null);
    assert.equal(open.calls, 2, "OŠ odgovor z vajo: splošni in ciljni pregled");
    // Meja učenca ima prostor za odgovor (Haiku), ne pa za pregled (rezerva Sonneta ~0,1 $ na klic).
    const tight = await run(0.05);
    assert.ok(tight.answered, "učenec odgovor dobi");
    assert.equal(tight.calls, 0, "pregled ne gre čez mejo učenca");
    assert.equal(tight.skips.meja_ucenca, 1, "preskok »meja_ucenca«");
  } finally {
    delete process.env.EVKLID_LIVE_REVIEW_OS;
  }
  assert.equal((await run(null)).calls, 0, "brez stikala (privzeto v kodi) OŠ nima pregleda");
});

// AUDIT-066: »če«, »ali« in »?« v razlagi ne izklopijo preverjanja računa in končne vrednosti.
const R = String.raw;
// Pregled prevzema 6 (AUDIT-066, j na kartici): napačen račun v vrstici s »če«/»ali«/»bi«/»?« ni sodba kode, le blaga
// ugotovitev (soft) za plačani popravek, ki ob namernem primeru napake odgovori »OK«. »Brez popravka« = brez sodbe kode.
const hardIssue = (f) => (f.soft ? null : f.issue);
test("AUDIT-066: vrstica s »če« ostane kot na main, učenčev zapis in vprašanje brez popravka", () => {
  const q = "Koliko je 7 krat 8 plus 2?";
  // Pregled prevzema 4: izjema za račune za »če« je odstranjena (»Če zanemarimo predznak, dobimo $(-2)^3 = 8$«).
  for (const a of [R`Če najprej množimo: $7 \cdot 8 = 54$. Zdaj prištej še $2$.`, R`Če računamo po vrsti: $3 + 4 \cdot 2 = 14$.`]) {
    assert.equal(hardIssue(codeFindings(a, presolve(q, { first: true }), q)), null, a);
  }
  assert.match(codeFindings(R`Najprej množimo: $7 \cdot 8 = 54$. Zdaj prištej še $2$.`, presolve(q, { first: true }), q).issue || "", /does not hold/);
  // Pregled prevzema 3: »?«/»ali« v vrstici in vrednosti neznanke za »če« ostanejo kot na main (brez popravka).
  assert.equal(hardIssue(codeFindings(R`Ali veš, zakaj? Velja $7 \cdot 8 + 2 = 59$.`, presolve(q, { first: true }), q)), null);
  const eq = "Reši 2x + 3 = 11";
  assert.equal(hardIssue(codeFindings(R`Če odštejemo 3, dobimo $2x = 8$, torej $x = 5$.`, presolve(eq, { first: true }), eq)), null, "x = 5");
  for (const a of [R`Ti si napisal $7 \cdot 8 = 54$, prav pa je $7 \cdot 8 = 56$.`, R`Ali je $7 \cdot 8 = 54$?`, R`Če bi pozabil na vrstni red, bi dobil $3 + 4 \cdot 2 = 14$.`, R`Kaj pa, če je $x = 5$? Preveri: $2 \cdot 4 + 3 = 11$.`]) {
    assert.equal(hardIssue(codeFindings(a, presolve(q, { first: true }), q)), null, a);
  }
});

// AUDIT-066, pregled: »?« izklopi le stavek, ki se z njim konča; citat iz učenčevega sporočila, pogoj »za x = 3«,
// preizkus in predpostavka niso trditve odgovora.
test("AUDIT-066 (pregled): vprašanja, citati in pogoji ostanejo brez popravka", () => {
  const R = String.raw;
  const EQ = "Reši 2x + 3 = 11";
  const AR = "Koliko je 7 krat 8 plus 2?";
  const none = [
    [EQ, R`Če je $x = 3$, kaj dobiš na levi strani?`],
    [EQ, R`Ali je $x = 3$ rešitev? Preveri z vstavljanjem.`],
    [EQ, R`Za $x = 3$ je leva stran $9$. Kaj pa za $x = 4$?`],
    [AR, R`Imaš $7 \cdot 8 = 54$. Koliko je $7 \cdot 8$ v resnici?`],
    [AR, R`Poglej: $7 \cdot 8 = 54$. Je to res?`],
    [AR, R`Na listu imaš $7 \cdot 8 + 2 = 54$. Kje je napaka?`],
  ];
  for (const [q, a] of none) assert.equal(hardIssue(codeFindings(a, presolve(q, { first: true }), q)), null, a);
  // citat iz učenčevega sporočila (question je učenčevo besedilo)
  const st = "Izračunal sem 7 · 8 = 54, ali je prav?";
  // »Pri $7 \cdot 8 = 54$ si se zmotil« ostane kot na main (pregled prevzema 3); »Imaš« v vrstici je učenčev zapis
  assert.equal(hardIssue(codeFindings(R`Napisal si $7 \cdot 8 = 54$, prav je $56$.`, null, st)), null);
  assert.equal(codeFindings(R`Velja $7 \cdot 8 = 54$.`, null, "Koliko je 7 · 8?").issue !== null, true, "isti račun brez citata je napaka");
  // pregled prevzema 4: vrstica s »če« kot na main
  assert.equal(hardIssue(codeFindings(R`Če najprej množimo: $7 \cdot 8 = 54$. Zdaj prištej še $2$.`, presolve(AR, { first: true }), AR)), null);
});

// AUDIT-063: znan odvod (presolve) se primerja z zadnjim »f'(x) = …« v odgovoru.
test("AUDIT-063: napačen odvod dobi issue, pravilen in učenčev zapis ne", () => {
  const R = String.raw;
  const cases = [
    ["Odvajaj x^3", R`Odvod je $f'(x) = 2x$.`, true],
    ["Odvajaj x^3", R`$f'(x) = 3 \cdot x^{3-1} = 3x^{2}$`, false],
    ["Odvajaj sin(x)", R`$y' = -\cos x$`, true],
    ["Odvajaj sin(x)", R`$y' = \cos x$`, false],
    ["Odvajaj x^2 + 3x", R`$f^{\prime}(x) = 2x$`, true],
    ["Odvajaj ln(x)", R`$f'(x) = \frac{1}{x}$`, false],
    ["Odvajaj f(x) = e^{3x}", R`$f'(x) = e^{3x}$`, true],
    ["Odvajaj f(x) = e^{3x}", R`$f'(x) = 3e^{3x}$`, false],
    ["Odvajaj f(x) = x^2 sin x", R`$f'(x) = 2x \sin x + x^2 \cos x$`, false],
    ["Odvajaj x^3", R`Pravilo: $(x^n)' = n x^{n-1}$, torej $f'(x) = 3x^2$.`, false],
    ["Odvajaj x^3", R`Ti si napisal $f'(x) = 2x$, prav je $f'(x) = 3x^2$.`, false],
  ];
  for (const [q, a, bad] of cases) {
    const f = codeFindings(a, presolve(q, { first: true }), q);
    assert.equal(!!f.issue, bad, `${q} | ${a} | ${f.issue}`);
  }
});

test("AUDIT-063 (pregled): drugi odvod, f'(x) = 0 in \\mathrm{e} niso napačen odvod", () => {
  const R = String.raw;
  const q = "Odvajaj x^3 - 3x";
  for (const a of [R`$f'(x) = 3x^2 - 3$. Drugi odvod je $f''(x) = 6x$.`, R`$f'(x) = 3x^2 - 3$. Stacionarne točke: $f'(x) = 0$.`, R`$f'(x) = 3x^2 - 3 = 0$, torej $x = \pm 1$.`, "$f'(x) = 3x^2 - 3$\nPostavimo $f'(x) = 0$ in rešimo."]) {
    assert.equal(codeFindings(a, presolve(q, { first: true }), q).issue, null, a);
  }
  assert.equal(codeFindings(R`$f'(x) = 3\mathrm{e}^{3x}$`, presolve("Odvajaj f(x) = e^{3x}", { first: true }), "").issue, null);
  assert.ok(codeFindings(R`$f'(x) = 3x^2$`, presolve(q, { first: true }), q).issue, "napačen odvod ostane ujet");
});

// AUDIT-069: gol rezultat (»**Rezultat:** 317«, »**54**«, ves odgovor »$… = 317$«) se primerja z rešitvijo presolve.
test("AUDIT-069: napačen gol rezultat dobi issue, pravilen, zaokrožen in vodenje ne", () => {
  const cases = [
    ["Koliko je 59 · 5 + 12?", "**Rezultat:** 317", true],
    ["Koliko je 59 · 5 + 12?", "**Rezultat:** 307", false],
    ["Koliko je 7 · 8?", "**54**", true],
    ["Koliko je 7 · 8?", "**56**", false],
    ["Koliko je 144 : 12?", "**14**", true],
    ["Koliko je 1000 - 1?", "**990**", true],
    ["Izračunaj 81% od 300", "**Rezultat:** 242", true],
    ["Izračunaj 81% od 300", "$81\\,\\% \\text{ od } 300 = 243$", false],
    ["Izračunaj 81% od 300", "$81\\,\\% \\text{ od } 300 = 242$", true],
    ["Koliko je 3/4 + 1/8?", "Rezultat: 0,875", false],
    ["Koliko je 10 : 3?", "**Rezultat:** 3,33", false],
    ["Koliko je 10 : 3?", "**Rezultat:** 3,4", true],
    ["Koliko je 7 · 8?", "Kaj dobiš, če 8 sedemkrat sešteješ?", false],
    ["Koliko je 7 · 8 + 2?", "Najprej izračunaj $7 \\cdot 8 = 56$, nato prištej 2.", false], // vmesni korak, ne rezultat
  ];
  for (const [q, a, bad] of cases) assert.equal(!!codeFindings(a, presolve(q, { first: true }), q).issue, bad, `${q} | ${a}`);
});

// Pregled prevzema (26. 11.): koda ne sme biti slabša od main; ob dvomu nič (lažen »napaka« stane klic popravka ali
// brez meje učencu pokaže napačno »V tem odgovoru je napaka«).
test("pregled prevzema (1): inštruktor potrdi učenčevo napačno vrednost ali račun → napaka kot na main", () => {
  const R = String.raw;
  const cases = [
    [R`Reši $2x + 3 = 11$. Dobil sem $x = 5$, je prav?`, R`Da, $x = 5$ je pravilno. Bravo!`],
    [R`Reši $2x + 3 = 11$. Mislim, da je $x = 5$.`, R`Odlično, $x = 5$ je rešitev.`],
    [R`Izračunaj $7 \cdot 8 + 2$. Jaz dobim $7 \cdot 8 = 54$.`, R`Prav, $7 \cdot 8 = 54$, nato prišteješ 2 in dobiš $56$.`],
  ];
  for (const [q, a] of cases) assert.ok(codeFindings(a, presolve(q), q).issue, a);
  // citat z zavrnitvijo ostane brez popravka
  const st = "Izračunal sem 7 · 8 = 54, ali je prav?";
  assert.equal(codeFindings(R`$7 \cdot 8 = 54$ je napaka, ki jo pogosto vidim; prav je $56$.`, null, st).issue, null);
});

test("pregled prevzema (2): gol rezultat le, ko je vprašanje samo ta račun, in le končni rezultat", () => {
  const R = String.raw;
  const none = [
    [R`Koliko je $\frac{3}{4}$ od 200?`, "**Rezultat:** 150"],
    [R`V razredu je $\frac{2}{5}$ deklet, vseh je 25. Koliko je fantov?`, "**Odgovor:** 15 fantov"],
    [R`Zapiši $\frac{3}{4}$ v odstotkih.`, "75 %"],
    [R`Koliko je ostanek pri deljenju $17 : 5$?`, "**Odgovor:** 2"],
    [R`Zaokroži $\frac{17}{3}$ na celo število.`, "**Rezultat:** 6"],
    [R`Zapiši $\frac{7}{4}$ kot mešano število.`, "**Rezultat:** 1 3/4"],
    [R`Izračunaj $7 \cdot 8$ in nato prištej 2.`, "**Rezultat:** 58"],
    [R`Kvadrat ima stranico $3 + 2$ cm. Ploščina?`, "25 cm"],
    [R`Koliko je $2^5$ deljeno s 4?`, "**8**"],
    [R`Izračunaj $7 \cdot 8 + 2$.`, "**1. korak:** množenje\nRezultat: 56\n\n**2. korak:** seštevanje\nRezultat: 58"],
    [R`Izračunaj $7 \cdot 8 + 2$.`, "Rezultat: 56\n\nZdaj prištej še 2."],
    [R`Izračunaj $7 \cdot 8$.`, "Odgovor: 56\nPreizkus: $56 : 8 = 7$"],
  ];
  for (const [q, a] of none) assert.equal(codeFindings(a, presolve(q), q).issue, null, `${q} | ${a}`);
  // skrita opomba ne navaja »točnega rezultata« dela besedilne naloge (»3/4 = 3/4«)
  for (const q of [R`Koliko je $\frac{3}{4}$ od 200?`, R`Zapiši $\frac{3}{4}$ v odstotkih.`, R`Koliko je ostanek pri deljenju $17 : 5$?`, R`Izračunaj $7 \cdot 8$ in nato prištej 2.`]) assert.equal(presolve(q), null, q);
  // učenčev gol odgovor ni nova naloga (looksLikeTask kot na main)
  for (const t of ["1/2", "20 %", "3 + 5", "0,5"]) assert.equal(looksLikeTask(t), false, t);
  // prave ulovitve ostanejo
  assert.ok(codeFindings("**54**", presolve(R`Izračunaj $7 \cdot 8$.`), "").issue);
  assert.ok(codeFindings("Rezultat: 59\n\nŽeliš še eno nalogo?", presolve(R`Izračunaj $7 \cdot 8 + 2$.`), "").issue);
  assert.ok(codeFindings("**Rezultat:** 242", presolve("Izračunaj 81% od 300"), "").issue);
});

test("pregled prevzema (3): odvod le funkcije iz naloge; primer, pomožne funkcije in pogoji niso napaka", () => {
  const R = String.raw;
  const none = [
    ["Odvajaj $\\sin(x^2)$.", R`Notranja funkcija: $g(x) = x^2$, njen odvod $g'(x) = 2x$.` + "\nZdaj odvajaj še zunanjo funkcijo."],
    ["Odvajaj $\\sin(x^2)$.", R`$g'(x)=2x$`],
    ["Odvajaj $x^2 \\sin x$.", R`Naj bo $u(x) = x^2$ in $v(x) = \sin x$. Potem $u'(x) = 2x$ in $v'(x)=\cos x$.`],
    ["Odvajaj $x^3$.", R`Primer: $f(x)=x^2$ ima odvod $f'(x) = 2x$.` + "\nZdaj poskusi sam z $x^3$."],
    ["Odvajaj $x^3$.", R`$f'(x) = 3x^2 \quad (x \in \mathbb{R})$`],
    ["Odvajaj $\\ln x$.", R`$f'(x) = \frac{1}{x}, \; x > 0$`],
    ["Odvajaj $x^3$.", R`$f'(x) = 3x^2 \text{ za vse } x$`],
    ["Odvajaj $x^3$.", R`Najprej $f'(x) = 2x$ … ne, $f'(x) = 3x^2$.`],
  ];
  for (const [q, a] of none) assert.equal(codeFindings(a, presolve(q), q).issue, null, a);
  for (const [q, a] of [["Odvajaj $x^3$.", R`$f'(x) = 2x$`], ["Odvajaj $x^3$.", R`$y' = 2x$`], ["Odvajaj $g(x) = x^3$.", R`$g'(x) = 2x$`]]) assert.ok(codeFindings(a, presolve(q), q).issue, a);
});

test("pregled prevzema (6): delni korak vodenega odgovora (vprašanje ali namig za zapisom) ni napačen odvod", () => {
  const R = String.raw;
  const q = "Odvajaj $(3x+1)^5$.";
  for (const a of [
    R`Pravilo za potenco: $y' = 5(3x+1)^4$` + "\n\nKaj moraš še pomnožiti?",
    R`Potenčno pravilo da $y' = 5(3x+1)^4$. Ne pozabi na verižno pravilo!`,
    R`Pravilo za potenco: $y' = 5(3x+1)^4$. Kaj pa še manjka?`,
  ]) assert.equal(codeFindings(a, presolve(q), q).issue, null, a);
  for (const a of [
    "Zunanji odvod:\n" + R`$$y' = 5(3x+1)^4$$`,
    "Korak 1:\n" + R`$y' = 5(3x+1)^4$`,
    "Najprej uporabimo potenčno pravilo.\n" + R`$y' = 5(3x+1)^4$`,
    "Potenčno pravilo:\n" + R`$y' = 5(3x+1)^4$` + "\n\nZdaj še odvod oklepaja.",
    "Potenčno pravilo:\n" + R`$y' = 5(3x+1)^4$` + "\n\nTo ni vse.",
    "Vmesni rezultat: " + R`$y' = 5(3x+1)^4$`,
    "Torej po potenčnem pravilu:\n" + R`$y' = 5(3x+1)^4$` + "\n\nNato odvod oklepaja.",
    R`**$y' = 5(3x+1)^4$**` + "\n\nZdaj še odvod oklepaja.",
    "Poglejva skupaj:\n" + R`$y' = 5(3x+1)^4$`,
    R`Pogost napačen rezultat: $y' = 5(3x+1)^4$.`,
    R`Rezultat ni $y' = 5(3x+1)^4$.`,
  ]) assert.equal(codeFindings(a, presolve(q), q).issue, null, a);
  // končni napačen zapis (cel odgovor, »Torej«, »Odvod je«, krepko) ostane ulovljen
  for (const a of [
    R`$y' = 5(3x+1)^4$`,
    R`Torej $y' = 5(3x+1)^4$.`,
    "Odvod je:\n" + R`$y' = 5(3x+1)^4$`,
    R`Po pravilu za potenco: **$y' = 5(3x+1)^4$**`,
  ]) assert.ok(codeFindings(a, presolve(q), q).issue, a);
});

test("pregled prevzema (5): »če«, poskus in pogosta zmota niso trditev; »Če najprej množimo: …« je", () => {
  const R = String.raw;
  const EQ = "Reši $2x + 3 = 11$.";
  const AR = R`Izračunaj $7 \cdot 8 + 2$.`;
  const none = [
    [EQ, R`Če vzamemo $x = 5$, je leva stran $13$, torej preveč.`],
    [AR, R`Pogosta zmota: $7 \cdot 8 + 2 = 70$ dobiš, če najprej sešteješ. Prav je $58$.`],
    [AR, R`Če pozabiš na vrstni red, dobiš $7 \cdot 8 + 2 = 70$.`],
    [AR, R`$7 \cdot 8 + 2 = 70$, če najprej sešteješ.`],
    [EQ, R`Vstavimo $x = 1$: leva stran je $5$. Rešitev je $x = 4$.`],
    [EQ, R`Rešitev je $x = 4$ ali $x = 5$?`],
  ];
  for (const [q, a] of none) assert.equal(hardIssue(codeFindings(a, presolve(q), q)), null, a);
  for (const [q, a] of [[EQ, R`Vstavimo $x = 1$: leva stran je $5$. Rešitev je $x = 5$.`]]) assert.ok(codeFindings(a, presolve(q), q).issue, a);
  assert.equal(hardIssue(codeFindings(R`Če najprej množimo: $7 \cdot 8 = 54$, potem prištejemo 2.`, presolve(AR), AR)), null, "pregled prevzema 4: kot main");
  // pregled prevzema 3: vrednost neznanke v vrstici s »če« kot na main (brez popravka)
  assert.equal(hardIssue(codeFindings(R`Če od obeh strani odštejemo 3: $2x = 8$. Torej $x = 5$.`, presolve(EQ), EQ)), null);
});

// Pregled prevzema 2 (26. 11.): časovne meje (ReDoS) in lažni alarmi, ki jih main ni imel.
test("pregled prevzema 2 (A, B, D): isClaim, gol rezultat in dolgi odgovori v linearnem času", async () => {
  const { isClaim } = await import("../../server/live-check.js");
  const { visibleIssue, parseClaims } = await import("../../server/racun.js");
  const R = String.raw;
  const ms = (f) => {
    const s = performance.now();
    f();
    return performance.now() - s;
  };
  // A (AUDIT-059): prej > 30 s
  for (const t of ["x = 5" + " ne".repeat(18) + " y?", "x = 5" + " ne".repeat(400) + " y?", "1" + " ".repeat(100) + "x?", "(" + "1 ".repeat(50) + "= 5 x?", "5" + " m".repeat(50) + " x?"]) {
    assert.ok(ms(() => isClaim(t)) < 100, t.slice(0, 30));
  }
  for (const t of ["x = 5?", "je 7 · 8 = 54?", "mogoče 12?", "x = 4, ne?", "a je 5 m/s?"]) assert.equal(isClaim(t), true, t); // AUDIT-059 (pregled prevzema 5)
  for (const t of ["Kaj dobim, če je x = 5?", "Kaj pa 3x = 15?"]) assert.equal(isClaim(t), false, t);
  // B (AUDIT-069): prej 34 s oziroma > 20 s
  const q = R`Izračunaj $7 \cdot 8$.`;
  for (const a of ["Rezultat: 56" + " ".repeat(140) + "!x", "Rezultat: 56" + " ".repeat(20000) + "!x", "1" + " ".repeat(250) + "x", "**Rezultat:** " + "1 ".repeat(5000) + "x"]) {
    assert.ok(ms(() => codeFindings(a, presolve(q), q)) < 300, a.slice(0, 20));
  }
  // D (AUDIT-066, AUDIT-064): ena dolga vrstica s tisoč zapisi, prej kvadratno (40 kB visibleIssue 12 s)
  const line = R`Velja $7 \cdot 8 = 56$, zato je $x = 4$. `.repeat(1000);
  const eq = "Reši $2x + 3 = 11$.";
  assert.ok(ms(() => codeFindings(line, presolve(eq), eq)) < 1500);
  const t40 = line + "\n<<RACUN\nresi: 2*x+3=11 | x | 4\n>>";
  const claims = parseClaims(t40);
  assert.ok(ms(() => visibleIssue(t40, claims)) < 300);
});

test("pregled prevzema 2 (AUDIT-063): opomnik pravila, druga funkcija, pogosta napaka in relacija za odvodom", () => {
  const R = String.raw;
  const none = [
    ["Odvajaj $f(x) = \\sin(2x)$.", R`Spomni se pravila: za $y = \sin x$ je $y' = \cos x$.` + "\nKaj se spremeni, ko je v sinusu $2x$ namesto $x$?"],
    ["Odvajaj $f(x) = x^2 + \\sin x$.", R`Odvajamo vsak člen posebej. Spomni se, $y = x^2$ ima $y' = 2x$ – to je prvi del.`],
    ["Odvajaj $f(x) = x^2 + \\sin x$.", R`Za $y = x^2$ velja $y' = 2x$.`],
    ["Odvajaj $f(x) = \\sin(2x)$.", R`Pogosta napaka: $f'(x) = \cos(2x)$ – pozabimo na odvod notranje funkcije.` + "\n" + R`Pravilno: $f'(x) = 2\cos(2x)$.`],
    ["Odvajaj $f(x) = x^3 + 1$.", R`$f'(x) = 3x^2 \geq 0$`],
    ["Odvajaj $f(x) = x^3 + 1$.", R`$f'(x) = 3x^2 \ge 0$`],
    ["Odvajaj $f(x) = x^3 + 1$.", R`$f'(x) = 3x^2 > 0$ za $x \neq 0$`],
    ["Odvajaj $f(x) = x^3 + 1$.", R`$f'(x) = 3x^2 \neq 0$`],
    ["Odvajaj $f(x) = x^3 + 1$.", R`$f'(x) = 3x^2 \Rightarrow f'(1) = 3$`],
  ];
  for (const [q, a] of none) assert.equal(codeFindings(a, presolve(q), q).issue, null, a);
  for (const [q, a] of [["Odvajaj $f(x) = x^2 e^x$.", R`Po produktnem pravilu je torej $f'(x) = 2x e^x$.`], ["Odvajaj $x^3$.", R`$y = x^3$, torej $y' = 2x$.`]]) {
    assert.ok(codeFindings(a, presolve(q), q).issue, a);
  }
});

test("pregled prevzema 2 (AUDIT-066, AUDIT-069): vprašanje s »če« pred računom, »Npr.«, mešano število", () => {
  const R = String.raw;
  assert.equal(hardIssue(codeFindings(R`Kaj dobiš, če pozabiš na oklepaj? $2 + 3 \cdot 4 = 20$.`, null, "")), null);
  // pregled prevzema 3: vrstica z »?« ali »ali« kot na main (brez popravka)
  assert.equal(hardIssue(codeFindings(R`Ali veš, zakaj? Velja $2 + 3 \cdot 4 = 20$.`, null, "")), null);
  const eq = "Reši enačbo $4x + 2 = 18$.";
  assert.equal(hardIssue(codeFindings(R`Pomagaj si z obratnimi operacijami. Npr. pri $x + 3 = 5$ odšteješ 3 in dobiš $x = 2$. Kaj narediš pri svoji enačbi najprej?`, presolve(eq), eq)), null);
  assert.ok(codeFindings(R`Npr. pri $x + 3 = 5$ odšteješ 3. Rešitev je $x = 2$.`, presolve(eq), eq).issue, "stavek za primerom je trditev");
  const fr = R`Izračunaj $\frac{10}{3}$.`;
  assert.equal(hardIssue(codeFindings("Odgovor: 3 1/3", presolve(fr), fr)), null);
  assert.ok(codeFindings("Odgovor: 3 2/3", presolve(fr), fr).issue);
});

// Pregled prevzema 3 (26. 11.): nikoli slabše od main. Kar se ni dalo poceni narediti varno, je zoženo na main.
test("pregled prevzema 3 (AUDIT-066): citat, kviz, vprašanje v istem vrstici in zgled z drugo enačbo kot na main", () => {
  const R = String.raw;
  const none = [
    ["Reši enačbo $5x = 35$.", R`Pri $3x = 12$ je $x = 4$. Kako pa rešiš $5x = 35$?`],
    ["Reši enačbo $2x + 5 = 17$.", R`Vzemimo lažjo enačbo $x + 5 = 7$. Iz nje sledi $x = 2$. Kaj pa narediš pri $2x + 5 = 17$?`],
    ["Reši enačbo $2x + 3 = 11$.", R`Sošolka trdi, da je $x = 7$. Ali ima prav?`],
    ["Reši enačbo $2x + 3 = 11$.", R`Mnogi napišejo $x = 7$. Zakaj to ne gre?`],
    ["Reši $x^2 - 5x + 6 = 0$.", R`$x_1 = 2$, $x_2 = 3$. Teme: $x = 2{,}5$. Ali vidiš zakaj?`],
    [null, R`Marko trdi, da je $2^3 = 6$. Ima prav?`],
    [null, R`Katera enakost je pravilna? A) $2^3 = 6$ B) $2^3 = 8$`],
    [null, R`Poglejmo trditev $2^5 = 25$. Drži?`],
    [null, R`Sošolec trdi $7 \cdot 8 = 54$. Ali ima prav?`],
    [null, R`Mnogi pišejo $2^3 = 6$. Zakaj to ne gre?`],
    [null, R`Klasična past: $2^3 = 6$. Prepoznaš?`],
    [null, R`Ana pravi, da $7 \cdot 8 = 54$. Se strinjaš?`],
    [null, R`True or false? $7 \cdot 8 = 54$`],
    [null, R`Is this right? $7 \cdot 8 = 54$`],
  ];
  for (const [q, a] of none) assert.equal(hardIssue(codeFindings(a, q ? presolve(q) : null, q || "")), null, a);
  // napake, ki jih ujame main, ostanejo ujete
  const EQ = "Reši enačbo $2x + 3 = 11$.";
  for (const a of [R`Prav imaš, $x = 5$.`, R`Imaš prav: $x = 5$.`, R`Pravilno! $x = 5$, nobene napake.`, R`Rešitev je na primer $x = 5$.`, R`Izberemo $x = 5$, ker je tako lepo.`]) assert.ok(codeFindings(a, presolve(EQ), EQ).issue, a);
  for (const a of [R`Prav imaš: $7 \cdot 8 = 54$.`, R`Preizkus: $2 \cdot 4 + 3 = 12$ ✓`, R`Naredimo preizkus: $7 \cdot 8 = 54$.`, R`Recimo, da imamo 7 vrst po 8: $7 \cdot 8 = 54$ stolov.`]) assert.ok(codeFindings(a, null, "").issue, a);
  // pregled prevzema 4: tudi račun za pogojem v prvi osebi kot na main
  for (const a of [R`Če najprej množimo: $7 \cdot 8 = 54$.`, R`Če zanemarimo predznak, dobimo $(-2)^3 = 8$. Pazimo torej na predznak.`, R`Če računamo od leve proti desni, dobimo $2 + 3 \cdot 4 = 20$. Tega ne smemo.`, R`Če korenimo vsak člen posebej, dobimo $\sqrt{9 + 16} = 7$. Tako se ne sme.`, R`Mnogi, če ne pazijo, napišejo $2^3 = 6$.`, R`If we ignore the order, we get $2 + 3 \cdot 4 = 20$.`]) {
    assert.equal(hardIssue(codeFindings(a, null, "")), null, a);
  }
});

test("pregled prevzema 3 (AUDIT-069): gol rezultat z enoto, odrezan, z odstotki in poznejšo nalogo", () => {
  const ok = [
    ["Koliko je 100 % - 35 %?", "Rezultat: 65 %"],
    [R`Izračunaj $1/8$.`, "Rezultat: 12,5 %"],
    [R`Izračunaj $2/3$.`, "Rezultat: 66,7 %"],
    [R`Izračunaj $3/4$.`, "Rezultat: 75 %"],
    [R`Izračunaj $2 \cdot 10^3$.`, "Rezultat: 2 tisoč"],
    [R`Izračunaj $2 \cdot 10^6$.`, "Rezultat: 2 mio"],
    [R`Izračunaj $1 + 2$.`, "Rezultat: 3 km"],
    [R`Izračunaj $7 \cdot 8$.`, "Najprej $7 \\cdot 8$.\n\n**Vaja:** izračunaj $5 + 6$.\n\nRezultat: 11"],
    [R`Izračunaj $7 \cdot 8$.`, "Rezultat: 12\n\nKoliko je $3 \\cdot 5$?\nOdgovor: 15"],
    [R`Izračunaj $\frac{10}{3}$.`, "Rezultat: 3"],
    [R`Izračunaj $\frac{2}{3}$.`, "Rezultat: 0,666"],
    [R`Izračunaj $100/7$.`, "Rezultat: 14,28"],
    [R`Izračunaj $\frac14$.`, "Rezultat: 0,25"],
  ];
  for (const [q, a] of ok) assert.equal(codeFindings(a, presolve(q), q).issue, null, `${q} ${a}`);
  for (const [q, a] of [[R`Izračunaj $7 \cdot 8$.`, "Rezultat: 54"], [R`Izračunaj $7 \cdot 8$.`, "Rezultat: 55"], [R`Izračunaj $10/3$.`, "Rezultat: 3,4"], [R`Izračunaj $2/3$.`, "Rezultat: 0,5"]]) {
    assert.ok(codeFindings(a, presolve(q), q).issue, `${q} ${a}`);
  }
  // ena operacija: opomba da, sodba učenčevega koraka pa ne (presolve narrow: false, kot main)
  assert.ok(presolve(R`Izračunaj $10/3$.`)?.note);
  assert.equal(presolve(R`Izračunaj $10/3$.`, { narrow: false }), null);
  assert.ok(presolve(R`Izračunaj $7 \cdot 8 + 2$.`, { narrow: false }));
});

test("pregled prevzema 3 (AUDIT-063): pomožni, delni in zunanji odvod niso odgovor; napačen odvod je", () => {
  const D = "Odvajaj $f(x) = (3x+1)^5$.";
  const D2 = R`Odvajaj $f(x) = \sin(x^2)$.`;
  const none = [
    [D2, "$y = x^2$\n$y' = 2x$\n" + R`Torej $f'(x) = 2x\cos(x^2)$.`],
    [D, R`Začnimo z zunanjim odvodom. Dobimo $f'(x) = 5(3x+1)^4$, nato pomnožimo z notranjim.`],
    [D, R`Skoraj! $f'(x) = 5(3x+1)^4$ je le zunanji odvod.`],
    [D, R`Imaš $f'(x) = 5(3x+1)^4$ — manjka še notranji odvod.`],
    [D2, R`Za zunanjo funkcijo velja $f'(x) = \cos x$, nato notranja.`],
    [D2, R`Zunanja: $f'(x) = \cos x$.`],
    [D2, R`For the outer function, $f'(x) = \cos x$.`],
    [R`Odvajaj $f(x) = x^3$.`, R`$\frac{df}{dx}(1) = 3$`],
    [D, R`$\frac{df}{dx} = 5(3x+1)^4$`], // pregled prevzema 4: »\frac{d}{dx}« se ne sodi
  ];
  for (const [q, a] of none) assert.equal(codeFindings(a, presolve(q), q).issue, null, a);
  for (const a of [R`Odvod je $f'(x) = 5(3x+1)^4$.`]) assert.ok(codeFindings(a, presolve(D), D).issue, a);
});

test("pregled prevzema 3 (AUDIT-059, AUDIT-066, AUDIT-069): linearno pri 60 000 znakih", async () => {
  const { visibleIssue } = await import("../../server/racun.js");
  const { notClaimAt } = await import("../../server/live-check.js");
  // Linearnost kot razmerje časov pri 60 000 in 6 000 znakih (najboljši od treh), ne absolutna meja: na obremenjenem
  // CI je 200 ms padlo pri linearni kodi (PR #1256, testi 3/8). Kvadratna rast da ~100-krat, linearna ~10-krat.
  const best = (f) => Math.min(...[0, 1, 2].map(() => {
    const s = performance.now();
    f();
    return performance.now() - s;
  }));
  const rep = (u, n) => u.repeat(Math.ceil(n / u.length)).slice(0, n);
  const linear = (f, what) => {
    const small = best(() => f(6000));
    const big = best(() => f(60000));
    assert.ok(big < Math.max(25 * small, 60) && big < 3000, `${what}: ${small.toFixed(1)} ms pri 6 000, ${big.toFixed(1)} ms pri 60 000`);
  };
  const claims = [{ op: "solve", args: ["2*x+3=11", "x", "4"] }];
  for (const u of ["$x = 1$ in ", "$", "$x = 5$, ", "če $x = 1$ ", "<<META "]) linear((n) => visibleIssue(rep(u, n), claims), `visibleIssue ${u}`);
  // »<<RACUN a« ponovljen raste kvadratno (server/racun.js, prijavljeno koordinacijski seji 1. 12.): do popravka velja
  // prejšnja absolutna meja (najboljši od treh).
  assert.ok(best(() => visibleIssue(rep("<<RACUN a", 60000), claims)) < 200, "visibleIssue <<RACUN a");
  for (const u of ["če ", "$x = 1$, če ", ". "])
    linear((n) => {
      const l = rep(u, n);
      for (let k = 0; k < 60; k++) notClaimAt(l, Math.floor((k * l.length) / 60)); // 60 mest: en klic je linearen
    }, `notClaimAt ${u}`);
  const D = R`Odvajaj $f(x) = \sin(2x)$.`;
  linear((n) => codeFindings("$f'(x) = 2x" + " ".repeat(n) + " za x$", presolve(D), D), "cutCondition brez kvadratnega \\s*");
});

// Pregled prevzema 4 (26. 11.): odvod le »f'(x) = …« z x na desni; pravilo, člen, vrednost v točki in »\tfrac12« ne.
test("pregled prevzema 4 (AUDIT-063): pravilo, odvod člena, vrednost v točki in zapis brez oklepajev niso napačen odvod", () => {
  const S = R`Odvajaj $\sin x$.`;
  const D = "Odvajaj $f(x) = x^3 + 2x$.";
  const Y = "Odvajaj $x^3$.";
  const none = [
    [S, R`Velja $\frac{d}{dx}\sin x = \cos x$.`],
    [S, R`Ker je $\frac{d}{dx}(x^2) = 2x$, je odvod sinusa …`],
    [D, R`Odvod prvega člena: $f'(x) = 3x^2$; drugega: $2$`],
    [Y, R`V točki $x = 1$: $y' = 3$`],
    [D, R`Pri $x = 2$: $f'(x) = 14$`],
    [Y, R`$y' = 3$ (naklon)`],
    [R`Odvajaj $f(x) = \sqrt{x}$.`, R`$f'(x) = \frac12 x^{-\frac12}$`],
    [R`Odvajaj $f(x) = \sqrt{x}$.`, R`$f'(x) = \tfrac12 x^{-\tfrac12}$`],
  ];
  for (const [q, a] of none) assert.equal(codeFindings(a, presolve(q), q).issue, null, a);
  for (const [q, a] of [[D, R`$f'(x) = 3x^2$`], [Y, R`$y' = 2x$`], [Y, R`$f'(x) = 2x$`]]) assert.ok(codeFindings(a, presolve(q), q).issue, a);
  const ms = (f) => {
    const s = performance.now();
    f();
    return performance.now() - s;
  };
  assert.ok(ms(() => codeFindings("$f'(x) = 3x^2" + " ".repeat(60000) + "x$", presolve(D), D)) < 200, "dolga desna stran");
  assert.ok(ms(() => codeFindings("$f'(x) = " + "2x = ".repeat(12000) + "1$", presolve(Y), Y)) < 1000, "dolga veriga");
});

test("pregled prevzema 4 (AUDIT-069): dvoumna naloga »6 : 2(1+2)« brez sodbe golega rezultata", () => {
  for (const a of ["Rezultat: 1", "Rezultat: 9"]) assert.equal(codeFindings(a, presolve(R`Izračunaj $6 : 2(1+2)$.`), "").issue, null, a);
  assert.ok(codeFindings("Rezultat: 6", presolve(R`Izračunaj $12 : 4 + 2$.`), "").issue);
});

// Pregled prevzema 5 (26. 11.): delni koraki odvoda niso napaka, ko je pravilen odvod kjerkoli v odgovoru ali ko za
// zapisom odvoda sledi še korak; »\log« brez osnove brez sodbe; največ 50 kandidatov.
test("pregled prevzema 5 (AUDIT-063): delni koraki odvoda, »\\log« brez osnove in omejitev kandidatov", () => {
  const A = "Odvajaj $x^3 + 2x$.";
  const B = "Odvajaj $(3x+1)^5$.";
  const C = R`Odvajaj $\sin(x^2)$.`;
  const none = [
    [A, R`Najprej odvajamo prvi del: $f'(x) = 3x^2$, potem še drugi: $2$. Skupaj $3x^2 + 2$.`],
    [A, R`Za začetek: $f'(x) = 3x^2$ ... in še $+2$.`],
    [B, R`Po pravilu za potenco dobimo $y' = 5(3x+1)^4$, potem pomnožimo s $3$: $15(3x+1)^4$.`],
    [C, R`Odvod sinusa je kosinus: $f'(x) = \cos x$. Torej skupaj $2x\cos(x^2)$.`],
    [C, R`Sinus odvajamo v kosinus, $f'(x) = \cos(x^2)$, in množimo z $2x$.`],
    [R`Odvajaj $f(x) = \log x$.`, R`$f'(x) = \frac{1}{x}$`],
    [R`Odvajaj $f(x) = \log x$.`, R`$f'(x) = \frac{1}{x \ln 10}$`],
  ];
  for (const [q, a] of none) assert.equal(codeFindings(a, presolve(q), q).issue, null, a);
  for (const [q, a] of [[A, R`Odvod je $f'(x) = 3x^2$.`], [B, R`$y' = 5(3x+1)^4$`], [C, R`$f'(x) = \cos(x^2)$`]]) assert.ok(codeFindings(a, presolve(q), q).issue, a);
  const many = (n) => R`$f'(x) = 2x$ `.repeat(n);
  assert.equal(codeFindings(many(7500), presolve(A), A).issue, null, "več kot 50 kandidatov: brez sodbe");
  // AUDIT-170: čas same preverbe odvoda (derivativeIssue) kot razmerje pri 7 500 in 750 ponovitvah (najkrajši od treh).
  // Prej razlika dveh meritev celega codeFindings: na obremenjenem CI je nihala za več kot pol osnove (443 ms pri 815 ms,
  // #1394). Lokalno 0,9 → 7,8 ms (linearno, ~9-krat); kvadratna rast bi dala ~100-krat.
  const d = presolve(A).problems.find((x) => x.type === "derivative");
  const best = (f) => Math.min(...[0, 1, 2].map(() => {
    const s = performance.now();
    f();
    return performance.now() - s;
  }));
  const small = best(() => derivativeIssue(many(750), d));
  const big = best(() => derivativeIssue(many(7500), d));
  assert.ok(big < Math.max(25 * small, 60) && big < 3000, `odvod: ${small.toFixed(1)} ms pri 750, ${big.toFixed(1)} ms pri 7 500`);
});

// Pregled prevzema 6 (AUDIT-063): delni korak odvoda z besedo »del«, »sledi«, »prvi«, »korak« … ni končni odvod.
test("pregled prevzema 6 (AUDIT-063): delni koraki odvoda z »del«, »sledi«, »prvi« niso napaka", () => {
  const B = "Odvajaj $(3x+1)^5$.";
  const C = R`Odvajaj $\sin(x^2)$.`;
  const P = R`Odvajaj $x^2 e^x$.`;
  const none = [
    [B, R`Po potenčnem pravilu: $y' = 5(3x+1)^4$ (pa še verižno pravilo sledi)`],
    [C, R`Prvi del odvoda: $y' = \cos(x^2)$`],
    [P, R`Produktno pravilo. Prvi del: $f'(x) = 2xe^x$`],
    [B, R`Prvi korak: $y' = 5(3x+1)^4$`],
  ];
  for (const [q, a] of none) assert.equal(codeFindings(a, presolve(q), q).issue, null, a);
  assert.ok(codeFindings(R`$y' = 5(3x+1)^4$`, presolve(B), B).issue);
});

test("pregled prevzema 6 (AUDIT-066): napačen račun v vrstici s »če«/»ali«/»?« je le blaga ugotovitev", () => {
  for (const a of [R`Če najprej množimo: $7 \cdot 8 = 54$`, R`Ali je $7 \cdot 8 = 54$?`]) {
    const f = codeFindings(a, null, "");
    assert.equal(f.soft, true, a);
    assert.equal(f.sure, undefined, a);
    assert.match(f.issue, /deliberate example of a mistake/, a);
  }
  for (const a of [R`Tvoj račun $7 \cdot 8 = 54$ ni prav.`, R`Če bi napisal $7 \cdot 8 = 54$, bi bilo napačno.`, R`Če najprej množimo: $7 \cdot 8 = 56$`]) assert.equal(codeFindings(a, null, "").issue, null, a);
  const hard = codeFindings(R`Torej $7 \cdot 8 = 54$.`, null, "");
  assert.ok(hard.issue && !hard.soft);
  // trdna napaka ima prednost pred blago
  const both = codeFindings(R`Če najprej množimo: $7 \cdot 8 = 54$` + "\n" + R`Torej $3 \cdot 3 = 10$.`, null, "");
  assert.ok(both.issue && !both.soft && /3 \\cdot 3/.test(both.issue));
});
