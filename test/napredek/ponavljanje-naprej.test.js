import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { Progress, RULES, reviewGap } from "../../server/napredek/progress.js";

const TOPIC = "MAT-OS-8/pitagorov-izrek";
const days = (sql) => Math.round((Date.parse(sql.replace(" ", "T") + "Z") - Date.now()) / 86400000);

function mastered() {
  const store = openDb(":memory:");
  const p = new Progress(store);
  const s = store.createStudent("Ana");
  const st = p.state(s.id, TOPIC);
  Object.assign(st, { status: "mastered", review_stage: 0, review_due: "2000-01-01 00:00:00" });
  p.saveState(st);
  return { p, s };
}

// Zaporedni pravilni priklici; vrne razmake (v dneh) do naslednjega ponavljanja.
function gaps(n) {
  const { p, s } = mastered();
  const out = [];
  for (let i = 0; i < n; i++) {
    p.advanceReview(s.id, TOPIC, true);
    const st = p.state(s.id, TOPIC);
    out.push(st.review_due ? days(st.review_due) : null);
  }
  return out;
}

test("brez stikala se urnik po 21 dneh konča kot doslej", () => {
  const prej = process.env.EVKLID_PONAVLJANJE_NAPREJ;
  delete process.env.EVKLID_PONAVLJANJE_NAPREJ;
  try {
    assert.deepEqual(gaps(5), [3, 7, 21, null, null]);
  } finally {
    if (prej !== undefined) process.env.EVKLID_PONAVLJANJE_NAPREJ = prej;
  }
});

test("s stikalom se urnik nadaljuje 45, 90, nato vsakih 180 dni", () => {
  const prej = process.env.EVKLID_PONAVLJANJE_NAPREJ;
  process.env.EVKLID_PONAVLJANJE_NAPREJ = "1";
  try {
    assert.deepEqual(gaps(7), [3, 7, 21, 45, 90, 180, 180]);
  } finally {
    if (prej === undefined) delete process.env.EVKLID_PONAVLJANJE_NAPREJ;
    else process.env.EVKLID_PONAVLJANJE_NAPREJ = prej;
  }
});

test("napačen priklic po dolgem razmaku vrne urnik na začetek", () => {
  const prej = process.env.EVKLID_PONAVLJANJE_NAPREJ;
  process.env.EVKLID_PONAVLJANJE_NAPREJ = "1";
  try {
    const { p, s } = mastered();
    for (let i = 0; i < 5; i++) p.advanceReview(s.id, TOPIC, true);
    p.advanceReview(s.id, TOPIC, false);
    const st = p.state(s.id, TOPIC);
    assert.equal(st.review_stage, 0);
    assert.equal(days(st.review_due), RULES.reviewDays[0]);
  } finally {
    if (prej === undefined) delete process.env.EVKLID_PONAVLJANJE_NAPREJ;
    else process.env.EVKLID_PONAVLJANJE_NAPREJ = prej;
  }
});

test("reviewGap: razmaki po stopnjah", () => {
  assert.deepEqual([0, 1, 2, 3, 4, 9].map((k) => reviewGap(k, false)), [1, 3, 7, 21, null, null]);
  assert.deepEqual([0, 1, 2, 3, 4, 5, 6, 9].map((k) => reviewGap(k, true)), [1, 3, 7, 21, 45, 90, 180, 180]);
});

test("ob vklopu se teme s končanim urnikom vrnejo razpršeno v 30 dneh", () => {
  const prej = process.env.EVKLID_PONAVLJANJE_NAPREJ;
  try {
    delete process.env.EVKLID_PONAVLJANJE_NAPREJ;
    const { p, s } = mastered();
    for (let i = 0; i < 4; i++) p.advanceReview(s.id, TOPIC, true);
    assert.equal(p.state(s.id, TOPIC).review_due, null);
    assert.deepEqual(p.dueTopics(s.id), []);
    assert.equal(p.state(s.id, TOPIC).review_due, null); // brez stikala ostane, kot je bilo
    process.env.EVKLID_PONAVLJANJE_NAPREJ = "1";
    assert.deepEqual(p.dueTopics(s.id), []); // nov datum je v prihodnosti, ne danes
    const d = days(p.state(s.id, TOPIC).review_due);
    assert.ok(d >= 1 && d <= 30, `razmak ${d}`);
    assert.equal(p.resumeFinishedReviews(s.id), 0); // drugič ni več česa popraviti
  } finally {
    if (prej === undefined) delete process.env.EVKLID_PONAVLJANJE_NAPREJ;
    else process.env.EVKLID_PONAVLJANJE_NAPREJ = prej;
  }
});

test("popravek po vklopu ne spremeni tem, ki niso osvojene ali še imajo urnik", () => {
  const prej = process.env.EVKLID_PONAVLJANJE_NAPREJ;
  process.env.EVKLID_PONAVLJANJE_NAPREJ = "1";
  try {
    const { p, s } = mastered();
    const st = p.state(s.id, TOPIC);
    Object.assign(st, { status: "learning", review_stage: 5, review_due: null });
    p.saveState(st);
    assert.equal(p.resumeFinishedReviews(s.id), 0);
    Object.assign(st, { status: "mastered", review_stage: 2, review_due: null });
    p.saveState(st);
    assert.equal(p.resumeFinishedReviews(s.id), 0);
    assert.equal(p.state(s.id, TOPIC).review_due, null);
  } finally {
    if (prej === undefined) delete process.env.EVKLID_PONAVLJANJE_NAPREJ;
    else process.env.EVKLID_PONAVLJANJE_NAPREJ = prej;
  }
});
