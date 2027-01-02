// Vaje brez povezave (public/offline.js, server/napredek/progress.js offlineSync): kar učenec naredi brez povezave, šteje
// kot na spletu. AUDIT-291 odprt namig, AUDIT-292 naslednja naloga po sinhronizaciji, AUDIT-304 popravek v drugem poskusu
// in obvestilo ob odjavi.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { pathToFileURL } from "node:url";
import { openDb } from "../../server/db.js";
import { Progress, RULES } from "../../server/napredek/progress.js";
import { generateTask } from "../../server/practice/index.js";
import { odtisIzdaje } from "../../server/practice/odtis.js";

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
globalThis.location = { origin: "https://evklid.test" };
Object.defineProperty(globalThis, "navigator", { value: { onLine: true }, configurable: true });

// Kopija z uvozi iz repozitorija (»/practice/check.js« je pot v brskalniku).
const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-brez-"));
let src = fs.readFileSync("public/offline.js", "utf8");
for (const [uvoz, pot] of [["/practice/check.js", "server/practice/check.js"], ["./graph/math.js", "public/graph/math.js"], ["./enote-izbira.js", "public/enote-izbira.js"]])
  src = src.replace(JSON.stringify(uvoz), JSON.stringify(pathToFileURL(path.resolve(pot)).href));
fs.writeFileSync(path.join(dir, "offline.mjs"), src);
const off = await import(pathToFileURL(path.join(dir, "offline.mjs")).href);
await off.pripraviPreverjanje();
test.after(() => fs.rmSync(dir, { recursive: true, force: true }));

const POT = "MAT-OS-8";
const TEMA = "MAT-OS-8/racunanje-s-celimi-stevili";

function profil() {
  const store = openDb(":memory:");
  const p = new Progress(store);
  const { id } = store.createStudent("Ana", { educational_track: "OSNOVNA_SOLA", curriculum_level: "8. razred", subject: "MAT" });
  return { store, p, id };
}
// Učenec s paketom na napravi in s strežnikom, ki ga kliče isti odjemalec kot v aplikaciji.
async function okolje() {
  m.clear();
  const { store, p, id } = profil();
  let pred = null; // med pošiljanjem
  let izgubi = false; // odziv strežnika se izgubi
  const api = async (url, o) => {
    if (/offline-pack/.test(url)) return structuredClone(p.offlinePack(id, POT));
    const body = structuredClone(o.body.results);
    pred?.();
    const out = p.offlineSync(id, body);
    if (izgubi) throw new Error("izgubljen odziv");
    return out;
  };
  await off.refreshPack(api, id, POT);
  const klic = (pot, body) => off.offlineApi(id, `/api/students/${id}/${pot}`, { method: "POST", body });
  const nova = () => klic("practice/next", { topic_id: TEMA }).task;
  const iz = (t) => off.getPack(id).tasks[TEMA].find((x) => `off-${x.seed}` === t.id);
  return {
    store, p, id, api, klic, nova,
    prav: (t) => (iz(t).answer.type === "choice" ? iz(t).answer.index : String(iz(t).answer.value)),
    odgovori: (t, answer) => klic(`tasks/${t.id}/answer`, { answer }),
    namig: (t) => klic(`tasks/${t.id}/hint`, { step: 1 }),
    vrsta: () => JSON.parse(localStorage.getItem(`evklid.offline.queue.${id}`) || "[]"),
    vrstica: (t) => store.db.prepare("SELECT attempts, hint_used, solved, first_try_correct FROM tasks WHERE json_extract(payload, '$.seed') = ?").get(iz(t).seed),
    xp: () => store.db.prepare("SELECT COALESCE(SUM(amount), 0) AS n FROM xp_events").get().n,
    sync: () => off.syncOffline(api, id),
    medtem: (f) => (pred = f),
    izgubi: (v) => (izgubi = v),
  };
}
// Isto na spletu: naloga iste ravni, odgovori po vrsti; vrne XP in vrstico.
function naSpletu({ store, p, id }, level, dejanja) {
  const raven = p.state(id, TEMA);
  p.saveState({ ...raven, level, seen_example: 1, status: "learning" });
  const pred = store.db.prepare("SELECT COALESCE(SUM(amount), 0) AS n FROM xp_events").get().n;
  const { task } = p.nextPractice(id, TEMA);
  const ans = p.getTask(task.id).payload.answer;
  for (const d of dejanja) d === "namig" ? p.hint(id, task.id, 1) : p.answer(id, task.id, d ? (ans.type === "choice" ? ans.index : String(ans.value)) : NAPACEN);
  const xp = store.db.prepare("SELECT COALESCE(SUM(amount), 0) AS n FROM xp_events").get().n - pred;
  return { xp, vrstica: { ...store.db.prepare("SELECT attempts, hint_used, solved, first_try_correct FROM tasks WHERE id = ?").get(task.id) } };
}
const NAPACEN = "987654";
const raven = (o, t) => off.getPack(o.id).tasks[TEMA].find((x) => `off-${x.seed}` === t.id).level;

test("AUDIT-291: namig brez povezave gre na strežnik: pravilen odgovor je rešen s pomočjo, z istim XP kot na spletu", async () => {
  const o = await okolje();
  const t = o.nova();
  o.namig(t);
  // Tudi po osvežitvi strani (naloga se ponudi znova) namig ostane zapisan.
  assert.equal(o.nova().id, t.id);
  assert.equal(o.odgovori(t, o.prav(t)).correct, true);
  assert.equal(o.vrsta()[0].hint, true);
  await o.sync();
  const splet = naSpletu(profil(), raven(o, t), ["namig", true]);
  assert.deepEqual({ ...o.vrstica(t) }, { attempts: 1, hint_used: 1, solved: 1, first_try_correct: 1 });
  assert.deepEqual([o.xp(), { ...o.vrstica(t) }], [splet.xp, splet.vrstica]);

  const b = await okolje();
  const s = b.nova();
  b.odgovori(s, b.prav(s));
  assert.ok(!("hint" in b.vrsta()[0]) && !("more" in b.vrsta()[0]), "brez namiga in popravka je zapis v vrsti kot prej");
  await b.sync();
  assert.equal(b.vrstica(s).hint_used, 0);
  assert.equal(b.xp(), 2 * o.xp(), "samostojna rešitev prinese polni XP");
});

test("AUDIT-292: po sinhronizaciji pride naslednja nerešena naloga istega paketa; v krogu naloga ne gre znova v vrsto", async () => {
  const o = await okolje();
  const vse = off.getPack(o.id).tasks[TEMA].length;
  const videne = new Set();
  for (let i = 0; i < vse; i++) {
    const t = o.nova();
    assert.ok(!videne.has(t.id), `naloga ${i + 1} je že bila`);
    videne.add(t.id);
    assert.ok(!("krog" in o.odgovori(t, o.prav(t))));
    assert.deepEqual({ ...(await o.sync()) }, { synced: 1, correct: 1 });
  }
  const t = o.nova();
  assert.equal(o.odgovori(t, o.prav(t)).krog, true, "odgovor, ki ne šteje, ne obljubi XP");
  assert.equal(off.pendingCount(o.id), 0);
  assert.equal(await o.sync(), null);
  // Izbris profila pobriše tudi to stanje.
  off.clearProfile(o.id);
  assert.equal([...m.keys()].filter((k) => k.endsWith(`.${o.id}`)).length, 0);
});

test("AUDIT-304: pravilen drugi odgovor brez povezave se prenese: poskusi, znanje in XP kot na spletu, ponovno pošiljanje brez učinka", async () => {
  const o = await okolje();
  const t = o.nova();
  assert.equal(o.odgovori(t, NAPACEN).correct, false);
  assert.equal(o.odgovori(t, o.prav(t)).correct, true);
  assert.equal(off.pendingCount(o.id), 1, "ena vrstica na nalogo");
  o.izgubi(true);
  await o.sync().catch(() => null);
  o.izgubi(false);
  const xp = o.xp();
  assert.deepEqual({ ...(await o.sync()) }, { synced: 0, correct: 0 }, "ponovno pošiljanje po izgubljenem odzivu");
  const splet = naSpletu(profil(), raven(o, t), [false, true]);
  assert.deepEqual({ ...o.vrstica(t) }, { attempts: 2, hint_used: 1, solved: 1, first_try_correct: 0 });
  assert.deepEqual([xp, o.xp(), { ...o.vrstica(t) }], [splet.xp, splet.xp, splet.vrstica]);

  // Trije napačni: naloga je zaključena (rešitev je učenec videl) in se na spletu ne ponudi znova.
  const z = o.nova();
  for (let i = 0; i < 3; i++) o.odgovori(z, `98765${i}`);
  await o.sync();
  assert.deepEqual({ ...o.vrstica(z) }, { attempts: 3, hint_used: 1, solved: 0, first_try_correct: 0 });
  assert.equal(o.xp(), xp);
});

test("AUDIT-304: popravek med pošiljanjem ali po njem dopolni že poslani prvi odgovor, enkrat", async () => {
  const o = await okolje();
  const t = o.nova();
  o.odgovori(t, NAPACEN);
  o.medtem(() => (o.medtem(null), o.odgovori(t, o.prav(t)))); // učenec popravi, medtem ko je prvi odgovor na poti
  assert.deepEqual({ ...(await o.sync()) }, { synced: 1, correct: 0 });
  assert.equal(off.pendingCount(o.id), 1, "popravek ostane v vrsti");
  const poslano = o.vrsta();
  assert.deepEqual({ ...(await o.sync()) }, { synced: 1, correct: 1 });
  const xp = o.xp();
  assert.ok(xp > 0);
  assert.deepEqual({ ...o.vrstica(t) }, { attempts: 2, hint_used: 1, solved: 1, first_try_correct: 0 });
  assert.deepEqual(o.p.offlineSync(o.id, poslano), { synced: 0, correct: 0 });
  assert.equal(o.xp(), xp);
});

test("AUDIT-304: popravki ne presežejo dnevne meje XP; starejši odjemalec brez novih polj dela kot prej", async () => {
  const o = await okolje();
  const N = 2 * RULES.offlineXpPerDay;
  const izdaj = o.store.db.prepare("INSERT INTO offline_issued (student_id, topic_id, seed, level, year, generator, odtis) VALUES (?, ?, ?, 1, 8, ?, ?)");
  const izdaneNaloge = (od) =>
    Array.from({ length: N }, (_, i) => {
      const x = generateTask(TEMA, 1, od + i, "sl", 8);
      izdaj.run(o.id, TEMA, od + i, x.generator, odtisIzdaje(TEMA, 1, od + i, 8, x.generator));
      return { topic_id: TEMA, level: 1, seed: od + i, answer: NAPACEN, more: [x.answer.type === "choice" ? String(x.answer.index) : String(x.answer.value)] };
    });
  const zadeto = () => o.store.db.prepare("SELECT COUNT(*) AS n FROM xp_events WHERE reason LIKE 'pravilno%'").get().n;
  const del = izdaneNaloge(1);
  assert.deepEqual(o.p.offlineSync(o.id, del), { synced: N, correct: N, no_xp: N - RULES.offlineXpPerDay }, "v napredek štejejo vsi");
  assert.equal(zadeto(), RULES.offlineXpPerDay);
  // Popravek po že poslanem prvem odgovoru: nad mejo ali dan pozneje brez XP.
  const pozni = izdaneNaloge(1000);
  assert.equal(o.p.offlineSync(o.id, pozni.map(({ more, ...x }) => x)).correct, 0);
  assert.equal(o.p.offlineSync(o.id, pozni.slice(0, 5)).correct, 5);
  o.store.db.exec("UPDATE offline_results SET created_at = datetime('now', '-1 day')");
  assert.deepEqual(o.p.offlineSync(o.id, pozni), { synced: N - 5, correct: N - 5, no_xp: N - 5 });
  assert.equal(zadeto(), RULES.offlineXpPerDay);
  // Nesmiselna polja starega ali tujega odjemalca.
  const b = await okolje();
  const t = b.nova();
  b.odgovori(t, b.prav(t));
  const [v] = b.vrsta();
  assert.deepEqual(b.p.offlineSync(b.id, [{ ...v, hint: "da", more: [{ toString: 1 }, null] }]), { synced: 1, correct: 1 });
  assert.equal(b.vrstica(t).hint_used, 0);
});

test("AUDIT-304: pred odjavo gredo odgovori vseh profilov na strežnik; neveljavni dobijo obvestilo, napaka odjave ne ustavi", async () => {
  m.clear();
  localStorage.setItem("evklid.offline.queue.1", JSON.stringify([{ topic_id: "a", seed: 1, answer: "1" }, { topic_id: "a", seed: 2, answer: "1" }]));
  localStorage.setItem("evklid.offline.queue.2", JSON.stringify([{ topic_id: "a", seed: 3, answer: "1" }]));
  const javljeno = [];
  await off.odgovoriPredOdjavo(async (url) => (/\/1\//.test(url) ? { synced: 0, skipped: 2 } : { synced: 1 }), (n) => javljeno.push(n));
  assert.deepEqual(javljeno, [2]);
  assert.equal(off.pendingCount(1) + off.pendingCount(2), 0);
  localStorage.setItem("evklid.offline.queue.1", JSON.stringify([{ topic_id: "a", seed: 1, answer: "1" }]));
  // AUDIT-380: odjava izve, da vaja še čaka, in vpraša, preden jo izbriše (odjava-odgovori-splet.test.js).
  assert.equal(await off.odgovoriPredOdjavo(async () => Promise.reject(new Error("x")), (n) => javljeno.push(n)), 1);
  assert.equal(await off.odgovoriPredOdjavo(() => new Promise(() => {}), (n) => javljeno.push(n), 20), 1);
  // Pokvarjen zapis vrste ne skrije čakajočega odgovora iz učbenika.
  localStorage.setItem("evklid.offline.queue.1", "{}");
  localStorage.setItem("evklid.offline.prvi.1", JSON.stringify([{ topic: "a", q: 0, dan: new Date().toISOString().slice(0, 10), o: 1 }]));
  assert.equal(await off.odgovoriPredOdjavo(() => new Promise(() => {}), (n) => javljeno.push(n), 20), 1);
  assert.deepEqual(javljeno, [2]);
  assert.match(fs.readFileSync("public/account.js", "utf8"), /odgovoriPredOdjavo\(api, \(n\) => alert\(t\("off\.skipped", \{ n \}\)\)\)/);
});

test("AUDIT-291: ista naloga v dveh zavihkih: enak odgovor drugega ne izbriše namiga in popravka prvega", async () => {
  const o = await okolje();
  const drugi = await import(`${pathToFileURL(path.join(dir, "offline.mjs")).href}?zavihek=2`);
  await drugi.pripraviPreverjanje();
  const v2 = (pot, body) => drugi.offlineApi(o.id, `/api/students/${o.id}/${pot}`, { method: "POST", body });
  const t = o.nova();
  assert.equal(v2("practice/next", { topic_id: TEMA }).task.id, t.id);
  o.namig(t);
  o.odgovori(t, NAPACEN);
  o.odgovori(t, o.prav(t));
  const prej = o.vrsta()[0];
  assert.deepEqual([prej.hint, prej.more.length], [true, 1]);
  v2(`tasks/${t.id}/answer`, { answer: NAPACEN });
  const [po, ...ostalo] = o.vrsta();
  assert.deepEqual([po.hint, po.more, ostalo.length], [true, prej.more, 0]);
  v2(`tasks/${t.id}/answer`, { answer: "987655" });
  assert.deepEqual(o.vrsta()[0].more, prej.more, "enako dolg napačen popravek drugega zavihka pravilnega ne zamenja");
});

test("AUDIT-450: ob polni shrambi odgovor ne dobi sodbe; ko je prostor, šteje kot prvi poskus", async () => {
  const o = await okolje();
  const shrani = localStorage.setItem;
  const polna = (v) => (localStorage.setItem = v ? () => { throw new DOMException("poln", "QuotaExceededError"); } : shrani);
  try {
    const t = o.nova();
    polna(true);
    for (let i = 0; i < 4; i++) assert.throws(() => o.odgovori(t, o.prav(t)), (e) => e.polno === true);
    assert.equal(o.vrsta().length, 0);
    polna(false);
    assert.equal(o.odgovori(t, o.prav(t)).correct, true);
    await o.sync();
    assert.deepEqual({ ...o.vrstica(t) }, { attempts: 1, hint_used: 0, solved: 1, first_try_correct: 1 });

    // Popravek ob polni shrambi: prvi odgovor ostane v vrsti, popravek šteje šele, ko je shranjen.
    const s = o.nova();
    assert.equal(o.odgovori(s, NAPACEN).correct, false);
    polna(true);
    assert.throws(() => o.odgovori(s, o.prav(s)), (e) => e.polno === true);
    assert.ok(!("more" in o.vrsta()[0]));
    polna(false);
    assert.equal(o.odgovori(s, o.prav(s)).correct, true);
    await o.sync();
    assert.deepEqual({ ...o.vrstica(s) }, { attempts: 2, hint_used: 1, solved: 1, first_try_correct: 0 });
  } finally {
    polna(false);
  }
});
