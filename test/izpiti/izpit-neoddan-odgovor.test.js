// Poskusni izpit in poskusno tekmovanje (AUDIT-136): natipkan, z »Preveri« še neoddan odgovor trenutne naloge gre s
// koncem (gumb »Končaj izpit« ali iztek časa). Strežnik ga zapiše pred zaključkom (/contest/finish,
// finishContestWithAnswer), samo enkrat in samo za nalogo tega izpita; zavrnjen odgovor konca ne ustavi. V brskalniku
// okno pred koncem pove, da bo natipkani odgovor oddan (public/vaja/vadnica.js finishContest).
import test, { beforeEach, afterEach, mock } from "node:test";
import assert from "node:assert/strict";
import crypto from "node:crypto";
import { createRequire } from "node:module";
import { openDb } from "../../server/db.js";
import { Progress, CONTEST_END_GRACE_MS } from "../../server/napredek/progress.js";
import { createApp } from "../../server/app.js";
import { roundHalfUp, fmt } from "../../server/practice/check.js";
import { maturaDatum } from "../../public/napredek/goal-data.js";

// Naključje izpita je v vsakem testu enako (AUDIT-136): vrstni red tem (Math.random v shuffle) in semena nalog
// (crypto.randomInt v generateTask, mockPlan) iz istega semena. S pravim naključjem je redko seme generatorja
// tek-diofant-ss petkrat vrnilo null in test je padel z »Generator tek-diofant-ss ni ustvaril naloge.« (CI, job 143355328479).
beforeEach(() => {
  let x = 0x5eed;
  const nakljucno = () => {
    // mulberry32
    x = (x + 0x6d2b79f5) >>> 0;
    let z = Math.imul(x ^ (x >>> 15), x | 1);
    z ^= z + Math.imul(z ^ (z >>> 7), z | 61);
    return ((z ^ (z >>> 14)) >>> 0) / 2 ** 32;
  };
  mock.method(Math, "random", nakljucno);
  mock.method(crypto, "randomInt", (a, b) => (b === undefined ? Math.floor(nakljucno() * a) : a + Math.floor(nakljucno() * (b - a))));
});
afterEach(() => mock.restoreAll());

function correctInput(a) {
  if (a.type === "number") return (a.decimals != null ? fmt(roundHalfUp(a.value, a.decimals), a.decimals) : fmt(a.value)) + (a.unit ? " " + a.unit : "");
  if (a.type === "fraction") return `${a.num}/${a.den}`;
  if (a.type === "choice") return String(a.index);
  return a.values.join(",");
}
function setup() {
  const store = openDb(":memory:");
  const p = new Progress(store);
  const s = store.createStudent("Ana");
  return { store, p, s };
}
const setDeadline = (p, sessionId, deadline) => {
  const sess = p.getSession(sessionId);
  sess.params.deadline = deadline;
  p.db.prepare("UPDATE sessions SET params = ? WHERE id = ?").run(JSON.stringify(sess.params), sessionId);
};
const row = (p, id) => ({ ...p.db.prepare("SELECT attempts, last_answer, first_try_correct FROM tasks WHERE id = ?").get(id) });
const xpOf = (p, id) => p.db.prepare("SELECT COALESCE(SUM(amount), 0) AS s FROM xp_events WHERE student_id = ?").get(id).s;

test("konec z natipkanim odgovorom: odgovor se zapiše pred zaključkom in šteje", () => {
  const { p, s } = setup();
  const n = p.startContest(s.id, "MAT-TEK-SS");
  const input = correctInput(p.getTask(n.task.id).payload.answer);
  const res = p.finishContestWithAnswer(n.sessionId, n.task.id, input);
  assert.equal(res.items[0].answered, true);
  assert.equal(res.items[0].correct, true);
  assert.equal(res.items[0].yourAnswer, input);
  assert.equal(res.points, 3);
  assert.equal(res.xp.gained, 3, "XP za izid z oddanim odgovorom");
  assert.equal(p.openContest(s.id, "MAT-TEK-SS"), null, "tekmovanje je končano");
  // Ponovni konec (dvojni klic) ne doda ničesar.
  const again = p.finishContestWithAnswer(n.sessionId, n.task.id, "1");
  assert.equal(again.points, 3);
  assert.equal(again.xp, undefined);
  assert.equal(xpOf(p, s.id), 3);
});

test("konec ne podvoji že oddanega odgovora in ne šteje naloge drugega tekmovanja", () => {
  const { p, s } = setup();
  const n = p.startContest(s.id, "MAT-TEK-SS");
  const a1 = p.getTask(n.task.id).payload.answer;
  const wrong = a1.type === "number" ? fmt(a1.value + 1000) + (a1.unit ? " " + a1.unit : "") : "999";
  const r = p.answer(s.id, n.task.id, wrong);
  assert.equal(r.saved, true);
  // Odjemalec pošlje še enkrat isto nalogo (odgovor je bil na poti): ne šteje znova in ne popravi izida.
  const res = p.finishContestWithAnswer(n.sessionId, n.task.id, correctInput(a1));
  assert.deepEqual(row(p, n.task.id), { attempts: 1, last_answer: wrong, first_try_correct: 0 });
  assert.equal(res.items[0].correct, false);
  assert.equal(res.points, 0);

  // Naloga drugega (odprtega) tekmovanja ne gre v konec tega.
  const other = p.startContest(s.id, "FIZ-TEK-SS");
  const mine = p.startContest(s.id, "MAT-TEK-OS");
  const res2 = p.finishContestWithAnswer(mine.sessionId, other.task.id, correctInput(p.getTask(other.task.id).payload.answer));
  assert.equal(row(p, other.task.id).attempts, 0, "tuja naloga ostane brez odgovora");
  assert.equal(res2.items[0].answered, false);
  assert.ok(p.openContest(s.id, "FIZ-TEK-SS"), "drugo tekmovanje teče naprej");
});

test("zavrnjen odgovor (zapis) konca ne ustavi; prazno polje nič ne odda", () => {
  const { p, s } = setup();
  const n = p.startContest(s.id, "MAT-TEK-SS");
  const res = p.finishContestWithAnswer(n.sessionId, n.task.id, "abc");
  assert.equal(res.items[0].answered, false);
  assert.equal(p.openContest(s.id, "MAT-TEK-SS"), null, "izpit je kljub temu končan");
  const m = p.startContest(s.id, "MAT-TEK-SS");
  const res2 = p.finishContestWithAnswer(m.sessionId, m.task.id, "   ");
  assert.equal(res2.items[0].answered, false);
  assert.equal(row(p, m.task.id).attempts, 0);
});

test("iztek časa: odgovor, ki gre s koncem, velja še nekaj sekund po roku, pozneje ne", () => {
  const { p, s } = setup();
  assert.ok(CONTEST_END_GRACE_MS >= 5000 && CONTEST_END_GRACE_MS <= 60000);
  const n = p.startContest(s.id, "MAT-TEK-SS");
  setDeadline(p, n.sessionId, Date.now() - 2000); // ura v brskalniku je izpit končala ob roku, zahteva je prišla pozneje
  const input = correctInput(p.getTask(n.task.id).payload.answer);
  const res = p.finishContestWithAnswer(n.sessionId, n.task.id, input);
  assert.equal(res.items[0].correct, true);
  assert.equal(res.points, 3);
  // Navaden odgovor po roku še vedno ne šteje (test/napredek/progress.test.js »po izteku časa odgovor ne šteje«).
  const m = p.startContest(s.id, "MAT-TEK-SS");
  setDeadline(p, m.sessionId, Date.now() - CONTEST_END_GRACE_MS - 1000);
  const late = p.finishContestWithAnswer(m.sessionId, m.task.id, correctInput(p.getTask(m.task.id).payload.answer));
  assert.equal(late.items[0].answered, false, "prepozen odgovor ne šteje");
  assert.equal(p.openContest(s.id, "MAT-TEK-SS"), null);
});

test("zadnja naloga z natipkanim odgovorom: izid z XP, XP samo enkrat", () => {
  const { p, s } = setup();
  let n = p.startContest(s.id, "MAT-TEK-SS");
  while (n.index < n.total) n = p.skipContestTask(s.id, n.task.id).next;
  const input = correctInput(p.getTask(n.task.id).payload.answer);
  const res = p.finishContestWithAnswer(n.sessionId, n.task.id, input);
  assert.equal(res.items.at(-1).correct, true);
  assert.equal(res.points, 5);
  assert.equal(res.xp?.gained, 5, "izid pokaže XP");
  assert.equal(xpOf(p, s.id), 5);
});

test("/contest/finish sprejme natipkan odgovor (taskId, answer); brez njega kot prej", async () => {
  const store = openDb(":memory:");
  const app = createApp(store, { scheduler: false, log: { error() {}, warn() {}, info() {} } });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  try {
    const s = store.createStudent("Ana");
    const post = (url, body) => fetch(base + url, { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(body) }).then((r) => r.json());
    const c = await post(`/api/students/${s.id}/contest`, { path: "MAT-TEK-SS" });
    const p = new Progress(store);
    const input = correctInput(p.getTask(c.task.id).payload.answer);
    const fin = await post(`/api/students/${s.id}/contest/finish`, { sessionId: c.sessionId, taskId: c.task.id, answer: input });
    assert.equal(fin.contest.items[0].yourAnswer, input);
    assert.equal(fin.contest.points, 3);
    const c2 = await post(`/api/students/${s.id}/contest`, { path: "MAT-TEK-SS" });
    const fin2 = await post(`/api/students/${s.id}/contest/finish`, { sessionId: c2.sessionId });
    assert.equal(fin2.contest.points, 0);
    assert.equal(fin2.contest.items[0].answered, false);
  } finally {
    server.close();
  }
});

// ---------- v brskalniku: pot člana pilota (matura, »Poskusni izpit« na strani NPZ in matura, telefon) ----------
const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 180000 };

test("poskusni izpit v brskalniku: natipkan odgovor gre s »Končaj izpit« in z iztekom časa", opts, async () => {
  const store = openDb(":memory:");
  const app = createApp(store, { scheduler: false, log: { error() {}, warn() {}, info() {} } });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const ctx = await chromium.newContext({ viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true, locale: "sl-SI", serviceWorkers: "block" });
  try {
    const page = await ctx.newPage();
    const napake = [];
    page.on("pageerror", (e) => napake.push(e.message));
    const okna = [];
    let odgovor = "accept";
    page.on("dialog", (d) => {
      okna.push(d.message());
      return odgovor === "accept" ? d.accept() : d.dismiss();
    });
    const settings = { educational_track: "SREDNJA_SOLA", curriculum_level: "4. letnik OR", subject: "MAT", goal: "matura", goal_date: maturaDatum(), goal_reminder: false, interests: [], tour_version: 9, first_task: 1 };
    const sid = Number(store.db.prepare("INSERT INTO students (name, settings) VALUES ('Bor', ?)").run(JSON.stringify(settings)).lastInsertRowid);
    await page.goto(base + "/");
    await page.evaluate((id) => localStorage.setItem("studentId", String(id)), sid);
    await page.goto(base + "/");
    await page.waitForSelector("#view-path:not([hidden])", { timeout: 20000 });
    const p = new Progress(store);
    const taskId = () => page.getAttribute("#practice .card.task", "data-task-id").then(Number);
    // Odpre (ali nadaljuje) poskusni izpit in preskoči izbirna vprašanja do naloge z vpisom odgovora.
    const doVpisa = async () => {
      await page.evaluate(() => import("/app.js").then((m) => m.showView("exams")));
      await page.click("#view-exams [data-comp-contest]");
      await page.waitForSelector("#practice .card.task");
      for (let i = 0; i < 12 && !(await page.locator("#practice #answer").count()); i++) {
        const prej = await taskId();
        await page.click("#c-skip");
        await page.waitForFunction((id) => Number(document.querySelector("#practice .card.task")?.dataset.taskId) !== id, prej);
      }
      const id = await taskId();
      return { id, input: correctInput(p.getTask(id).payload.answer) };
    };

    // 1) »Končaj izpit« s praznim poljem: okno brez opombe; z natipkanim odgovorom pove, da bo oddan, in ga odda.
    const a = await doVpisa();
    okna.length = 0;
    odgovor = "dismiss";
    await page.click("#c-finish");
    assert.equal(okna.length, 1);
    assert.doesNotMatch(okna[0], /Natipkani odgovor/);
    await page.fill("#answer", a.input);
    odgovor = "accept";
    await page.click("#c-finish");
    assert.match(okna[1], /^Res končaš izpit\?.*Natipkani odgovor bo oddan\.$/);
    await page.waitForSelector("#practice .card.result");
    assert.deepEqual(row(p, a.id), { attempts: 1, last_answer: a.input, first_try_correct: 1 }, "natipkan odgovor je oddan");

    // 2) Iztek časa: natipkan odgovor gre z ustavitvijo ure (najprej oddaja, nato konec).
    const b = await doVpisa();
    setDeadline(p, p.getTask(b.id).session_id, Date.now() + 8000);
    // Nadaljevanje istega izpita prevzame novi rok (ura v brskalniku).
    await page.evaluate(() => import("/app.js").then((m) => m.showView("exams")));
    await page.click("#view-exams [data-comp-contest]");
    await page.waitForFunction((id) => Number(document.querySelector("#practice .card.task")?.dataset.taskId) === id, b.id);
    await page.fill("#answer", b.input);
    await page.waitForSelector("#practice .card.result", { timeout: 25000 });
    assert.match(await page.innerText("#practice .card.result"), /Čas je potekel/);
    assert.deepEqual(row(p, b.id), { attempts: 1, last_answer: b.input, first_try_correct: 1 }, "odgovor ob izteku časa je oddan");
    assert.deepEqual(napake, []);
  } finally {
    await ctx.close();
    server.close();
  }
});

test.after(() => chromium?.close());
