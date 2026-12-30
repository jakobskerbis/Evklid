import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { makeQuestion } from "../../public/games/topics.js";
import { LESSONS } from "../../public/games/lessons.js";

const [PREMO, OBRATNO] = LESSONS.prop;

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
test.after(() => chromium?.close());

test("AUDIT-364: naloga sorazmerja pove svojo vrsto (0 premo, 1 obratno)", () => {
  for (let i = 0; i < 100; i++) {
    assert.equal(makeQuestion("prop", 1).tema, 0);
    assert.equal(makeQuestion("prop", 2).tema, 1);
    const q = makeQuestion("prop", 3);
    assert.equal(q.tema, q.q.startsWith("x·y") ? 1 : 0, q.q);
  }
});

test("AUDIT-364: napake iz premega sorazmerja gredo k prememu; starejša aplikacija dela kot prej", async () => {
  const store = openDb(":memory:");
  const server = createApp(store, { scheduler: false, log: { error() {}, warn() {}, info() {} } }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const post = async (p, body) => (await fetch(base + p, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(body) })).json();
  const rows = (id) => Object.fromEntries(store.db.prepare("SELECT topic_id, n, wrong FROM skill_results WHERE student_id = ?").all(id).map((r) => [r.topic_id, [r.n, r.wrong]]));
  const student = (name) => post("/api/students", { name, settings: { subject: "MAT", curriculum_level: "8. razred" } });
  // ena igra šteje pri temi največ GAME_MAX = 4 odgovore, napake sorazmerno (2 + 3 → 4, od tega 2)
  const result = (id, extra) => post(`/api/students/${id}/games/result`, { game: "meteor:prop", score: 10, correct: 2, wrong: 3, tier: 1, ...extra });
  try {
    const a = await student("A");
    await result(a.id, { teme: [[2, 3]] });
    assert.deepEqual(rows(a.id), { [PREMO]: [4, 2] });
    const b = await student("B");
    await result(b.id, { teme: [[2, 1], [0, 2]] });
    assert.deepEqual(rows(b.id), { [PREMO]: [3, 1], [OBRATNO]: [2, 2] });
    const c = await student("C");
    await result(c.id, { teme: [null, [2, 3]] });
    assert.deepEqual(rows(c.id), { [OBRATNO]: [4, 2] });
    // brez polja (starejša aplikacija) in neveljavno polje: tema po letu šolanja
    for (const [name, extra] of [["D", {}], ["E", { teme: [[99, 99]] }], ["F", { teme: "x" }]]) {
      const s = await student(name);
      await result(s.id, extra);
      assert.deepEqual(rows(s.id), { [OBRATNO]: [4, 2] }, name);
    }
  } finally {
    server.close();
  }
});

test("AUDIT-364: igra ob koncu pošlje pravilne in napačne po vrsti naloge", { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 120000 }, async () => {
  const store = openDb(":memory:");
  const server = createApp(store, { scheduler: false, log: { error() {}, warn() {}, info() {} } }).listen(0);
  const ctx = await chromium.newContext({ serviceWorkers: "block" });
  try {
    const p = await ctx.newPage();
    await p.goto(`http://127.0.0.1:${server.address().port}/healthz`);
    await p.evaluate(async () => {
      const { runGame } = await import("/games/core.js");
      const { concept } = await import("/games/topics.js");
      const host = document.createElement("div");
      host.style.cssText = "width:600px;height:600px";
      document.body.replaceChildren(host);
      const engine = { id: "meteor", icon: "star", colors: ["#000", "#111"], create: (G) => ((window.G = G), { update() {}, draw() {} }) };
      runGame(host, { engine, concept: concept("prop"), tier: 1, t: (k) => k, title: "x", onEnd: async (r) => ((window.res = r), {}) });
      host.querySelector('[data-act="play"]').click();
    });
    // 1 pravilen in 3 napačni na 1. stopnji (premo)
    for (const ok of [true, false, false, false]) {
      await p.waitForFunction(() => window.G.q && !window.G.waiting, null, { timeout: 20000 });
      await p.evaluate((ok) => window.G.answer(ok), ok);
    }
    await p.waitForFunction(() => window.res, null, { timeout: 10000 });
    const res = await p.evaluate(() => window.res);
    assert.deepEqual([res.correct, res.wrong, res.teme], [1, 3, [[1, 3]]]);
  } finally {
    await ctx.close();
    server.close();
  }
});
