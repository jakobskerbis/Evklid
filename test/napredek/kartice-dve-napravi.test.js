// AUDIT-321: ista kartica, odprta za ponavljanje na dveh napravah (ali v dveh zavihkih), se oceni enkrat; druga, zastarela
// ocena ne premakne razporeda in ne šteje pri šibkih točkah. Brez števila ponovitev (starejši odjemalec) velja kot prej.
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";

const require = createRequire(import.meta.url);
let browser = null;
try {
  browser = await require("playwright").chromium.launch();
} catch {}
const skip = browser ? false : "Playwright/Chromium ni nameščen";
test.after(() => browser?.close());

const stanje = (store, id) => ({ ...store.db.prepare("SELECT box, reviews, lapses, ROUND(julianday(due) - julianday('now')) AS dni FROM flashcards WHERE id = ?").get(id) });
const priprava = async (t) => {
  const store = openDb(":memory:");
  const server = createApp(store, { scheduler: false, log: { error() {}, warn() {}, info() {} } }).listen(0);
  await new Promise((ok) => server.once("listening", ok));
  t.after(() => server.close());
  const base = `http://127.0.0.1:${server.address().port}`;
  const s = store.createStudent("Ana", { subject: "MAT", curriculum_level: "8. razred", school_system: "SI" });
  const [card] = store.cards.add(s.id, [{ front: "Koliko je 2^3 + 3^2?", back: "17" }], { source: "own", subject: "MAT", topic: "linearne enačbe" });
  return { store, base, s, card };
};

test("AUDIT-321: zastarela ocena kartice ne premakne razporeda (strežnik)", async (t) => {
  const { store, base, s, card } = await priprava(t);
  const oceni = async (body) => (await fetch(`${base}/api/students/${s.id}/flashcards/${card.id}/review`, { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(body) })).json();
  assert.equal(card.reviews, 0);
  let r = await oceni({ ok: true, reviews: 0 });
  assert.equal(r.card.stale, undefined);
  assert.deepEqual(stanje(store, card.id), { box: 1, reviews: 1, lapses: 0, dni: 1 });
  // Druga naprava je videla kartico pred to oceno: ne »Znam« ne »Še ne znam« ne spremenita razporeda.
  for (const ok of [true, false]) {
    r = await oceni({ ok, reviews: 0 });
    assert.equal(r.card.stale, true);
    assert.equal(r.card.box, 1);
    assert.equal(r.due, 0);
    assert.deepEqual(stanje(store, card.id), { box: 1, reviews: 1, lapses: 0, dni: 1 });
  }
  assert.deepEqual({ ...store.db.prepare("SELECT SUM(n) AS n, SUM(wrong) AS w FROM skill_results WHERE source = 'cards'").get() }, { n: 1, w: 0 });
  // Osvežena kartica se oceni običajno: napaka in nato »Znam« v isti vaji.
  r = await oceni({ ok: false, reviews: 1 });
  assert.deepEqual(stanje(store, card.id), { box: 0, reviews: 2, lapses: 1, dni: 0 });
  r = await oceni({ ok: true, reviews: r.card.reviews });
  assert.deepEqual(stanje(store, card.id), { box: 1, reviews: 3, lapses: 1, dni: 1 });
  // Starejši odjemalec ne pošlje reviews: kot prej.
  r = await oceni({ ok: true });
  assert.deepEqual(stanje(store, card.id), { box: 2, reviews: 4, lapses: 1, dni: 3 });
});

test("AUDIT-321: zastarela ocena nove kartice ne nastane kot zapis o znanju", async (t) => {
  const { store, base, s, card } = await priprava(t);
  const oceni = (body) => fetch(`${base}/api/students/${s.id}/flashcards/${card.id}/review`, { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(body) });
  const zapisov = () => store.db.prepare("SELECT COUNT(*) AS n FROM skill_results WHERE source = 'cards'").get().n;
  await oceni({ ok: false, reviews: 0 }); // nova kartica: »Še ne znam« ni napaka
  await oceni({ ok: true, reviews: 0 }); // zastarela
  assert.equal(zapisov(), 0);
  await oceni({ ok: true, reviews: 1 });
  assert.equal(zapisov(), 1);
});

const PAGE = (sid) => `<!doctype html><meta charset="utf-8"><body><main id="view-cards"></main><script type="module">
import { initFlashcards, showFlashcards } from "/flashcards.js";
window.obvestila = [];
initFlashcards({
  api: async (url, { method = "GET", body } = {}) => (await fetch(url, { method, headers: { "content-type": "application/json" }, body: body && JSON.stringify(body) })).json(),
  renderRich: (s) => String(s), escapeHtml: (s) => String(s), toast: (m) => window.obvestila.push(m), showView: () => {}, getStudent: () => ({ id: ${JSON.stringify(sid)} }),
});
await showFlashcards();
window.ready = true;
</script>`;

test("AUDIT-321: dva zavihka z isto kartico (brskalnik)", { skip, timeout: 60000 }, async (t) => {
  const { store, base, s, card } = await priprava(t);
  const zavihek = async () => {
    const page = await browser.newPage({ viewport: { width: 412, height: 839 }, locale: "sl-SI" });
    t.after(() => page.close());
    await page.route("**/t.html", (r) => r.fulfill({ contentType: "text/html; charset=utf-8", body: PAGE(s.id) }));
    await page.goto(`${base}/t.html`);
    await page.waitForFunction(() => window.ready);
    await page.click("[data-start]");
    return page;
  };
  const oceni = async (page, act) => {
    await page.click(".fc-flip");
    await page.click(`.fc-grade [data-act="${act}"]`);
  };
  const [a, b, c] = [await zavihek(), await zavihek(), await zavihek()];
  await oceni(a, "know");
  await a.waitForSelector(".fc-done");
  assert.deepEqual(await a.evaluate(() => window.obvestila), []);
  // »Znam« in »Še ne znam« v zavihkih s staro kartico: obvestilo, konec vaje, brez dodatne ponovitve, isti razpored.
  for (const [page, act] of [[b, "know"], [c, "again"]]) {
    await oceni(page, act);
    await page.waitForSelector(".fc-done");
    assert.deepEqual(await page.evaluate(() => window.obvestila), ["Ta kartica je bila medtem že ocenjena, zato njen razpored ostane enak."]);
    assert.deepEqual(stanje(store, card.id), { box: 1, reviews: 1, lapses: 0, dni: 1 });
  }
  // V isti vaji napačna kartica še vedno pride znova in se nato oceni običajno.
  store.db.prepare("UPDATE flashcards SET due = datetime('now') WHERE id = ?").run(card.id);
  const d = await zavihek();
  await oceni(d, "again");
  await d.waitForFunction(() => document.querySelector(".fc-count")?.textContent.trim() === "2 / 2");
  await oceni(d, "know");
  await d.waitForSelector(".fc-done");
  assert.deepEqual(await d.evaluate(() => window.obvestila), []);
  assert.deepEqual(stanje(store, card.id), { box: 1, reviews: 3, lapses: 1, dni: 1 });
});
