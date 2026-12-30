// AUDIT-330: prvi odgovor »Preveri se« v učbeniku (public/offline.js prviOdgovor, public/textbook.js) se ob izpadu ne
// izgubi: čaka na napravi, dokler ga strežnik ne potrdi, poznejši pravilni odgovor ga ne zamenja, ponovitev po izgubljenem
// odzivu ne šteje dvakrat (server/napredek/weaknesses.js, dan odgovora).
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { danOdgovora } from "../../server/napredek/weaknesses.js";
import { loadLesson } from "../../server/vsebina/textbook.js";

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
const skip = chromium ? false : "Playwright Chromium ni nameščen";
test.after(() => chromium?.close());

const TEMA = "FIZ-OS-9/upor-in-ohmov-zakon";
const DAN = 86400000;
const iso = (n) => new Date(Date.now() + n * DAN).toISOString().slice(0, 10);

const m = new Map();
globalThis.localStorage = {
  get length() {
    return m.size;
  },
  key: (i) => [...m.keys()][i] ?? null,
  getItem: (k) => m.get(k) ?? null,
  setItem: (k, v) => void m.set(k, String(v)),
  removeItem: (k) => void m.delete(k),
};
const off = await import("../../public/offline.js");

async function okolje(t) {
  m.clear();
  t.mock.timers.enable({ apis: ["setTimeout"] });
  const store = openDb(":memory:");
  const server = createApp(store, { scheduler: false, log: { error() {}, warn() {}, info() {} } }).listen(0);
  await new Promise((ok) => server.once("listening", ok));
  t.after(() => server.close());
  const { id } = store.createStudent("Ana", { subject: "FIZ", curriculum_level: "9. razred" });
  const o = { store, id, izpad: null, klici: 0 };
  // izpad: "pred" = zahteva ne pride do strežnika, "po" = strežnik zapiše, odziv se izgubi, število = odgovor s to kodo.
  o.api = async (url, { method, body }) => {
    o.klici++;
    if (typeof o.izpad === "number") throw Object.assign(new Error("napaka"), { status: o.izpad });
    if (o.izpad === "pred") throw new Error("offline");
    const r = await fetch(`http://127.0.0.1:${server.address().port}${url}`, { method, headers: { "content-type": "application/json" }, body: JSON.stringify(body) });
    if (o.izpad === "po") throw new Error("offline");
    if (!r.ok) throw Object.assign(new Error("zavrnjeno"), { status: r.status });
    return r.json();
  };
  o.zapis = () => ({ ...store.db.prepare("SELECT COALESCE(SUM(n), 0) AS n, COALESCE(SUM(wrong), 0) AS wrong FROM skill_results WHERE source = 'lesson'").get() });
  o.vrsta = () => JSON.parse(m.get(`evklid.offline.prvi.${id}`) || "[]");
  return o;
}
const checks = loadLesson(TEMA).checks;
const izbirna = checks.map((c, q) => ({ c, q })).filter(({ c }) => Array.isArray(c.options) && Number.isInteger(c.correct));
const prav = ({ c }) => ({ o: c.correct });
const narobe = ({ c }) => ({ o: (c.correct + 1) % c.options.length });

test("AUDIT-330: prvi napačni odgovor preživi izpad, poznejši pravilni ga ne zamenja", async (t) => {
  const o = await okolje(t);
  const [a, b] = izbirna;
  assert.ok(a && b, "lekcija ima dve izbirni vprašanji");
  o.izpad = "pred";
  await off.prviOdgovor(o.api, o.id, TEMA, a.q, narobe(a));
  assert.deepEqual(o.zapis(), { n: 0, wrong: 0 });
  assert.equal(o.vrsta().length, 1);
  // Lekcija znova odprta, pravilni odgovor med izpadom in po njem: prvi ostane.
  await off.prviOdgovor(o.api, o.id, TEMA, a.q, prav(a));
  assert.equal(o.vrsta().length, 1);
  o.izpad = null;
  await off.prviOdgovor(o.api, o.id, TEMA, a.q, prav(a));
  assert.deepEqual(o.zapis(), { n: 1, wrong: 1 });
  assert.deepEqual(o.vrsta(), []);
  assert.equal(m.has(`evklid.offline.prvi.${o.id}`), false);
  // Običajna pot brez izpada.
  await off.prviOdgovor(o.api, o.id, TEMA, b.q, prav(b));
  assert.deepEqual(o.zapis(), { n: 2, wrong: 1 });
});

test("AUDIT-330: ponovitev po izgubljenem odzivu ne šteje dvakrat, tudi naslednji dan", async (t) => {
  const o = await okolje(t);
  const [a] = izbirna;
  o.izpad = "po";
  await off.prviOdgovor(o.api, o.id, TEMA, a.q, narobe(a));
  assert.deepEqual(o.zapis(), { n: 1, wrong: 1 });
  assert.equal(o.vrsta().length, 1);
  o.izpad = null;
  await off.syncOffline(o.api, o.id);
  await off.posljiPrve(o.api, o.id);
  assert.deepEqual(o.zapis(), { n: 1, wrong: 1 });
  assert.deepEqual(o.vrsta(), []);
  // Odgovor od včeraj: strežnik ga šteje pod včerajšnjim dnem, zato druga ponovitev ne šteje.
  const vceraj = { topic: TEMA, q: a.q, dan: iso(-1), ...narobe(a) };
  for (let i = 0; i < 2; i++) await o.api(`/api/students/${o.id}/lesson-check`, { method: "POST", body: vceraj });
  assert.deepEqual(o.zapis(), { n: 2, wrong: 2 });
});

test("AUDIT-330: samodejne ponovitve, dokončna zavrnitev, napaka strežnika, rok in pobris", async (t) => {
  const o = await okolje(t);
  const [a, b] = izbirna;
  const pocakaj = async () => {
    for (let i = 0; i < 20; i++) await new Promise((r) => setImmediate(r));
  };
  // Kratek izpad brez dogodka »online«: po 5 s gre znova sam.
  o.izpad = "pred";
  await off.prviOdgovor(o.api, o.id, TEMA, a.q, narobe(a));
  t.mock.timers.tick(5000);
  await pocakaj();
  assert.equal(o.vrsta().length, 1);
  const klici = o.klici;
  o.izpad = null;
  t.mock.timers.tick(29000);
  assert.equal(o.klici, klici, "druga ponovitev šele po 30 s");
  t.mock.timers.tick(1000);
  await off.posljiPrve(o.api, o.id);
  assert.deepEqual(o.zapis(), { n: 1, wrong: 1 });
  // Napaka strežnika in omejitev hitrosti: počaka. Neznano vprašanje: gre iz vrste in ne ustavi naslednjih.
  for (const koda of [500, 429, 401, 403, 409, 423]) {
    o.izpad = koda;
    await off.prviOdgovor(o.api, o.id, TEMA, b.q, narobe(b));
    assert.equal(o.vrsta().length, 1, String(koda));
  }
  o.izpad = null;
  m.set(`evklid.offline.prvi.${o.id}`, JSON.stringify([null, 7, { topic: TEMA, q: 999, dan: iso(0), o: 0 }, ...o.vrsta(), { topic: TEMA, q: a.q, dan: iso(-9), ...narobe(a) }]));
  await off.posljiPrve(o.api, o.id);
  assert.deepEqual(o.vrsta(), []);
  assert.deepEqual(o.zapis(), { n: 2, wrong: 2 }, "prestar odgovor se ne pošlje");
  // Izbris profila in odjava pobrišeta čakajoče odgovore; pred odjavo gredo na strežnik.
  o.izpad = "pred";
  await off.prviOdgovor(o.api, o.id, TEMA, a.q, narobe(a));
  assert.equal(off.isPrivateKey(`evklid.offline.prvi.${o.id}`), true);
  off.clearProfile(o.id);
  assert.deepEqual(o.vrsta(), []);
  const c = izbirna[2] || { q: a.q, c: a.c };
  await off.prviOdgovor(o.api, o.id, TEMA, c.q, prav(c));
  assert.equal(o.vrsta().length, 1);
  // Neuspela odjava ne pusti ponovitev v ozadju.
  assert.equal(await off.odgovoriPredOdjavo(o.api, () => {}), 1, "odjava izve, da odgovor še čaka");
  const poOdjavi = o.klici;
  t.mock.timers.tick(3600e3);
  await pocakaj();
  assert.equal(o.klici, poOdjavi);
  assert.equal(o.vrsta().length, 1);
  // Šteje vse profile na napravi, brez prestarih odgovorov (ti se ne pošiljajo več).
  m.set(`evklid.offline.prvi.${o.id + 1}`, JSON.stringify([7, 8].map((d) => ({ topic: TEMA, q: d, dan: iso(-d), o: 0 }))));
  assert.equal(await off.odgovoriPredOdjavo(o.api, () => {}), 2);
  m.delete(`evklid.offline.prvi.${o.id + 1}`);
  o.izpad = null;
  assert.equal(await off.odgovoriPredOdjavo(o.api, () => assert.fail("nič preskočenega")), 0);
  assert.deepEqual(o.vrsta(), []);
});

test("AUDIT-330: po menjavi profila se v ozadju ne pošilja, pet hitrih odgovorov ne porabi ponovitev", async (t) => {
  const o = await okolje(t);
  const pocakaj = async () => {
    for (let i = 0; i < 20; i++) await new Promise((r) => setImmediate(r));
  };
  let odprt = o.id;
  const kdo = () => odprt;
  o.izpad = "pred";
  for (let q = 0; q < 6; q++) await off.prviOdgovor(o.api, o.id, TEMA, q, { o: 0 }, kdo);
  assert.equal(o.vrsta().length, 6);
  let klici = o.klici;
  t.mock.timers.tick(5000);
  await pocakaj();
  assert.equal(o.klici, klici + 1, "po zadnjem odgovoru spet čez 5 s");
  // Drug profil na isti napravi: časovnik ne pošlje ničesar, odgovori počakajo.
  odprt = o.id + 1;
  klici = o.klici;
  t.mock.timers.tick(3600e3);
  await pocakaj();
  assert.equal(o.klici, klici);
  assert.equal(o.vrsta().length, 6);
  // Profil odprt na drugi napravi (409): počaka brez samodejnih ponovitev, ob naslednjem odprtju gre.
  odprt = o.id;
  o.izpad = 409;
  await off.posljiPrve(o.api, o.id, kdo);
  klici = o.klici;
  t.mock.timers.tick(3600e3);
  await pocakaj();
  assert.equal(o.klici, klici);
  assert.equal(o.vrsta().length, 6);
  assert.equal(off.deviceData([o.id]).lesson_answers[o.id].length, 6);
  o.izpad = null;
  await off.posljiPrve(o.api, o.id, kdo);
  assert.deepEqual(o.vrsta(), []);
});

test("AUDIT-330: dan odgovora velja do 8 dni nazaj in 1 dan naprej, sicer danes", () => {
  const zdaj = Date.parse("2026-12-24T12:00:00Z");
  for (const [dan, prav] of [["2026-12-23", "2026-12-23"], ["2026-12-16", "2026-12-16"], ["2026-12-25", "2026-12-25"], ["2026-12-15", "2026-12-24"], ["2026-12-26", "2026-12-24"], ["2026-12-2x", "2026-12-24"], [undefined, "2026-12-24"], [20261224, "2026-12-24"], [["2026-12-23"], "2026-12-24"]])
    assert.equal(danOdgovora(dan, zdaj), prav, String(dan));
  // Ob novem letu neobstoječ mesec ali dan po abecedi pade v rok, a ne velja.
  const jan = Date.parse("2027-01-03T12:00:00Z");
  for (const dan of ["2026-13-00", "2026-99-99", "2026-12-32"]) assert.equal(danOdgovora(dan, jan), "2027-01-03", dan);
  assert.equal(danOdgovora("2026-12-31", jan), "2026-12-31");
});

test("AUDIT-330: učbenik v brskalniku, prvi dve zahtevi padeta s 503 (prijava ChatGPT)", { skip, timeout: 120000 }, async () => {
  const store = openDb(":memory:");
  const server = createApp(store, { scheduler: false, log: { error() {}, warn() {}, info() {} } }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const ctx = await chromium.newContext({ viewport: { width: 412, height: 839 }, locale: "sl-SI", serviceWorkers: "block" });
  try {
    await ctx.addInitScript(() => localStorage.setItem("evklid.tour", "1"));
    const p = await ctx.newPage();
    const { id } = store.createStudent("Ana", { subject: "FIZ", curriculum_level: "9. razred", educational_track: "OSNOVNA_SOLA" });
    await p.goto(`${base}/healthz`);
    await p.evaluate((id) => localStorage.setItem("studentId", String(id)), id);
    let izpad = true;
    await p.route("**/lesson-check", (r) => (izpad ? r.fulfill({ status: 503, contentType: "text/html", body: "ni na voljo" }) : r.continue()));
    await p.goto(`${base}/`);
    await p.waitForSelector("#view-path #xp-card .hero", { timeout: 60000 });
    const odpri = () => p.evaluate((tema) => window.evklid.openLesson(tema), TEMA);
    await odpri();
    const [a, b] = izbirna;
    const klik = async (x, o) => {
      const sel = `.tb-check[data-q="${x.q}"] .tb-opt[data-o="${o}"]`;
      await p.waitForFunction((s) => !!document.querySelector(s), sel);
      await p.evaluate((s) => document.querySelector(s).click(), sel);
    };
    for (const x of [a, b]) {
      await klik(x, narobe(x).o);
      await klik(x, x.c.correct);
    }
    const cakajo = () => p.evaluate((k) => JSON.parse(localStorage.getItem(k) || "[]").length, `evklid.offline.prvi.${id}`);
    assert.equal(await cakajo(), 2);
    assert.equal(store.db.prepare("SELECT COUNT(*) AS n FROM skill_results").get().n, 0);
    // Strežnik spet dela; učenec pozneje znova odpre aplikacijo in odgovori pravilno.
    izpad = false;
    await p.reload();
    await p.waitForFunction((k) => !localStorage.getItem(k), `evklid.offline.prvi.${id}`, { timeout: 30000 });
    await odpri();
    await klik(a, a.c.correct);
    await p.waitForFunction((k) => !localStorage.getItem(k), `evklid.offline.prvi.${id}`);
    assert.deepEqual({ ...store.db.prepare("SELECT SUM(n) AS n, SUM(wrong) AS wrong FROM skill_results WHERE source = 'lesson'").get() }, { n: 2, wrong: 2 });
  } finally {
    await ctx.close();
    server.close();
  }
});
