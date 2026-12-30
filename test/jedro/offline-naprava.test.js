// P7: podatki na napravi (public/offline.js). Zagon brez povezave (očiščen /api/config), brisanje osebnih
// podatkov ob odjavi in koncu seje, prvi lastnik po namestitvi, izvoz samo za profile računa, izbris profila.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { pathToFileURL } from "node:url";

class MemoryStorage {
  constructor() {
    this.m = new Map();
  }
  get length() {
    return this.m.size;
  }
  key(i) {
    return [...this.m.keys()][i] ?? null;
  }
  getItem(k) {
    return this.m.has(k) ? this.m.get(k) : null;
  }
  setItem(k, v) {
    this.m.set(k, String(v));
  }
  removeItem(k) {
    this.m.delete(k);
  }
  clear() {
    this.m.clear();
  }
}

// public/offline.js uvozi »/practice/check.js« (pot v brskalniku); za test kopija z uvozom iz strežnika.
const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-offline-"));
const check = pathToFileURL(path.resolve("server/practice/check.js")).href;
fs.writeFileSync(path.join(dir, "offline.mjs"), fs.readFileSync("public/offline.js", "utf8").replace('"/practice/check.js"', JSON.stringify(check)).replace('"./enote-izbira.js"', JSON.stringify(pathToFileURL(path.resolve("public/enote-izbira.js")).href)));
globalThis.localStorage = new MemoryStorage();
globalThis.location = { origin: "https://evklid.test" };
const deleted = [];
globalThis.caches = { keys: async () => ["evklid-v1-api-javni", "evklid-v1-static"], delete: async (n) => deleted.push(n) };
const off = await import(pathToFileURL(path.join(dir, "offline.mjs")).href);
test.after(() => fs.rmSync(dir, { recursive: true, force: true }));

const ls = globalThis.localStorage;
const fill = () => {
  ls.clear();
  const set = (k, v) => ls.setItem(k, typeof v === "string" ? v : JSON.stringify(v));
  // osebno
  set("evklid.offline.pack.7", { path: "MAT-OS-8", tasks: {} });
  set("evklid.offline.queue.7", [{ topic_id: "x", seed: 1 }]);
  set("evklid.offline.students", [{ id: 7, name: "Ana" }]);
  set("evklid.offline.owner", 1);
  set("evklid.scan.7", [{ text: "naloga" }]);
  set("evklid.work.123", "2x = 4");
  set("evklid.graph.7", { expr: "x^2" });
  set("evklid.sci.7", { hist: ["1+1"] });
  set("evklid.goalSeen.7", "1");
  set("evklid.scheduleReminders", "1");
  set("evklid.scheduleNotified", "{}");
  set("evklid.ours.7.mat-2024", { score: 3 });
  set("evklid.levelup.7.2026", "1");
  set("evklid.lab.meritve.7.lab-ohm", { v: 1, seed: 5, rows: [{ U: "6,0", I: "60,4" }] });
  set("evklid.lab.meritve.0.lab-hooke", { v: 1, seed: 6, rows: [] });
  set("evklid.lab.matura.7", { "lab-ohm": { tocke: 8, max: 10, t: 1 } });
  set("teacherClasses", [{ code: "ABC", key: "skrivni-kljuc" }]);
  set("evklid_invite_name", "Ana");
  set("studentId", "7");
  // nastavitve videza (ostanejo)
  set("evklid.lang", "sl");
  set("evklid.theme", "dark");
  set("evklid.units", "si");
  set("evklid.config", { enums: {} });
};
const KEEP = ["evklid.config", "evklid.lang", "evklid.theme", "evklid.units"];

test("P7: odjava pobriše vse osebne podatke na napravi (tudi učiteljev ključ), ostanejo nastavitve videza", async () => {
  fill();
  deleted.length = 0;
  await off.clearPrivate();
  assert.deepEqual([...ls.m.keys()].sort(), KEEP);
  assert.deepEqual(deleted, ["evklid-v1-api-javni"], "predpomnilnik API, datoteke aplikacije ostanejo");
});

test("AUDIT-319: začeta poskusna pola je oseben podatek naprave (odjava, menjava računa, izbris profila, izvoz)", async () => {
  const pola = { pola: null, start: 1, phase: "write", pts: {} };
  const napolni = () => {
    fill();
    ls.setItem("evklid.sim.7.MAT-2025", JSON.stringify(pola));
    ls.setItem("evklid.sim.8.MAT-2025", JSON.stringify(pola));
    ls.setItem("evklid.sim.7.shranjena", ""); // po shranitvi ostane prazen zapis
  };
  const sim = () => [...ls.m.keys()].filter((k) => k.startsWith("evklid.sim.")).sort();
  napolni();
  assert.deepEqual(off.deviceData([7]).exam_sims, { 7: { "MAT-2025": pola } });
  off.clearProfile(7);
  assert.deepEqual(sim(), ["evklid.sim.8.MAT-2025"]);
  napolni();
  await off.clearPrivate();
  assert.deepEqual(sim(), []);
  napolni();
  assert.equal(await off.checkOwner(2), true);
  assert.deepEqual(sim(), []);
});

test("P7: zagon brez povezave – očiščen /api/config in seznam profilov", () => {
  ls.clear();
  off.saveConfig({ mock: false, enums: { a: 1 }, defaults: { level: "OS" }, chat_off: false, test_notice: [], admin: true, feedback: { prompt: true, ai: false, admin: true } });
  const cfg = off.offlineBootApi("/api/config");
  assert.deepEqual(cfg.enums, { a: 1 });
  assert.equal(cfg.admin, false, "brez skrbniške zastavice");
  assert.equal(cfg.feedback.admin, false);
  off.saveStudents([{ id: 3, name: "Lan", settings: { grade: 8 }, email: "x@y" }, { id: 4, name: "Žan", locked: true, settings: { grade: 6 } }]);
  assert.deepEqual(off.offlineBootApi("/api/students"), [{ id: 3, name: "Lan", settings: { grade: 8 } }, { id: 4, name: "Žan", locked: true }]);
  assert.deepEqual(off.offlineBootApi("/api/students/3/conversations"), []);
  assert.equal(off.offlineBootApi("/api/config", { method: "POST" }), undefined);
  assert.equal(off.offlineBootApi("/api/students/3/progress"), undefined);
});

test("P7: konec seje (iztek, odjava drugje) pobriše napravo, ki je imela lastnika", async () => {
  fill();
  assert.equal(await off.endedSession(), true);
  assert.deepEqual([...ls.m.keys()].sort(), KEEP);
  assert.equal(await off.endedSession(), false, "brez lastnika ni česa brisati");
});

test("P7: menjava računa in prvi lastnik po namestitvi", async () => {
  fill();
  assert.equal(await off.checkOwner(1), false, "isti račun: nič se ne pobriše");
  assert.ok(ls.getItem("evklid.scan.7"));
  assert.equal(await off.checkOwner(2), true, "drug račun");
  assert.equal(ls.getItem("evklid.scan.7"), null);
  assert.equal(ls.getItem("teacherClasses"), null);
  assert.equal(ls.getItem("evklid.offline.owner"), "2");

  // Podatki brez zapisa o lastniku (pred to različico): prvi, ki se prijavi, jih ne podeduje.
  fill();
  ls.removeItem("evklid.offline.owner");
  assert.equal(await off.checkOwner(5), true);
  assert.equal(ls.getItem("evklid.offline.queue.7"), null);
  // Prazna naprava (samo povezava s povabilom): nič se ne pobriše, ime iz povabila ostane.
  ls.clear();
  ls.setItem("evklid_invite_name", "Ana");
  assert.equal(await off.checkOwner(6), false);
  assert.equal(ls.getItem("evklid_invite_name"), "Ana");
});

test("P7: izvoz podatkov na napravi samo za profile računa", () => {
  fill();
  ls.setItem("evklid.scan.99", JSON.stringify([{ text: "tuje" }]));
  ls.setItem("evklid.offline.queue.99", JSON.stringify([{ seed: 9 }]));
  const d = off.deviceData([7]);
  assert.deepEqual(Object.keys(d.scanner_history), ["7"]);
  assert.deepEqual(Object.keys(d.offline_answers), ["7"]);
  assert.deepEqual(d.calculator["7"], { graph: { expr: "x^2" }, sci: { hist: ["1+1"] } });
  assert.equal(d.task_work["123"], "2x = 4");
  ls.setItem("evklid.lab.meritve.99.lab-ohm", JSON.stringify({ v: 1, rows: [] }));
  assert.deepEqual(d.lab_measurements, { 7: { "lab-ohm": { v: 1, seed: 5, rows: [{ U: "6,0", I: "60,4" }] } } }, "meritve v laboratoriju samo za profile računa");
  assert.deepEqual(off.deviceData([7]).lab_measurements["99"], undefined);
  ls.setItem("evklid.lab.matura.99", "{}");
  assert.deepEqual(off.deviceData([7]).lab_matura, { 7: { "lab-ohm": { tocke: 8, max: 10, t: 1 } } }, "maturitetni poskus samo za profile računa");
  assert.ok(!JSON.stringify(d).includes("skrivni-kljuc"), "učiteljev ključ ne gre v izvoz");
  assert.deepEqual(off.deviceData([]).scanner_history, {});
});

test("P7: izbris profila pobriše njegove podatke na napravi", () => {
  fill();
  ls.setItem("evklid.scan.70", "[]");
  off.clearProfile(7);
  ls.setItem("evklid.lab.meritve.70.lab-ohm", "{}");
  for (const k of ["evklid.offline.pack.7", "evklid.offline.queue.7", "evklid.scan.7", "evklid.graph.7", "evklid.sci.7", "evklid.goalSeen.7", "evklid.ours.7.mat-2024", "evklid.levelup.7.2026", "evklid.lab.meritve.7.lab-ohm", "evklid.lab.matura.7"]) {
    assert.equal(ls.getItem(k), null, k);
  }
  assert.ok(ls.getItem("evklid.scan.70"), "profil 70 ostane");
  assert.ok(ls.getItem("evklid.lab.meritve.70.lab-ohm"), "meritve profila 70 ostanejo");
  assert.ok(ls.getItem("evklid.lab.meritve.0.lab-hooke"), "meritve brez profila niso od profila 7");
  assert.deepEqual(JSON.parse(ls.getItem("evklid.offline.students")), []);
});

test("hiter zagon (pregled #560 A5, A2): poln pomnilnik najprej pobriše posnetek zaslona; clearPrivate ustavi nov zapis", async () => {
  ls.clear();
  ls.setItem("evklid.zadnji-posnetek", "x".repeat(1000));
  // Pomnilnik je poln, dokler je posnetek na napravi.
  ls.setItem = function (k, v) {
    if (this.m.has("evklid.zadnji-posnetek")) throw new Error("QuotaExceededError");
    MemoryStorage.prototype.setItem.call(this, k, v);
  };
  try {
    off.saveStudents([{ id: 7, name: "A", settings: {} }]);
    assert.equal(ls.getItem("evklid.zadnji-posnetek"), null, "posnetek se umakne");
    assert.deepEqual(JSON.parse(ls.getItem("evklid.offline.students")), [{ id: 7, name: "A", settings: {} }], "zapis uspe v drugem poskusu");
    // Brez posnetka ni česa umakniti: neuspel zapis ostane neuspel (brez zanke).
    ls.setItem = () => {
      throw new Error("QuotaExceededError");
    };
    off.saveStudents([{ id: 8, name: "B", settings: {} }]);
    assert.deepEqual(JSON.parse(ls.getItem("evklid.offline.students")), [{ id: 7, name: "A", settings: {} }]);
  } finally {
    delete ls.setItem;
  }
  // Odjava, konec seje, menjava računa: zagon (public/zacetek.js) izve, da app.js posnetka ne sme zapisati znova.
  let n = 0;
  globalThis.evklidZacetek = { pozabi: () => n++ };
  try {
    await off.clearPrivate();
  } finally {
    delete globalThis.evklidZacetek;
  }
  assert.equal(n, 1);
});

// Pregled PR 786, krog 3: paket iz starejše različice (enota brez hasUnit) se osveži tudi, če je mlajši od dneva;
// brez povezave naloga iz njega še vedno pokaže izbiro enot.
test("PR 786: star paket z enoto brez hasUnit se osveži; brez povezave naloga pokaže enote", async () => {
  ls.clear();
  let online = true;
  const nav = Object.getOwnPropertyDescriptor(globalThis, "navigator");
  Object.defineProperty(globalThis, "navigator", { configurable: true, get: () => ({ onLine: online }) });
  const answer = { type: "number", value: 2.5, decimals: 1, unit: "kg" };
  const stale = { path: "MAT-OS-8", created: new Date().toISOString(), view: {}, topics: {}, tasks: { t: [{ seed: 5, level: 1, answer, hint: "", task: { text: "Kolikšna je masa?", answerType: "number", unit: "kg" } }] } };
  ls.setItem("evklid.offline.pack.3", JSON.stringify(stale));
  const fresh = { ...stale, tasks: { t: [{ ...stale.tasks.t[0], task: { text: "Kolikšna je masa?", answerType: "number", hasUnit: true, units: ["dag", "g", "kg"] } }] } };
  let calls = 0;
  const api = async () => (calls++, fresh);
  assert.deepEqual(await off.refreshPack(api, 3, "MAT-OS-8"), fresh);
  assert.equal(calls, 1);
  await off.refreshPack(api, 3, "MAT-OS-8");
  assert.equal(calls, 1, "nov paket ostane do naslednjega dne");
  // Brez povezave ostane stari paket; naloga ima hasUnit in enote, ne prave enote.
  ls.setItem("evklid.offline.pack.3", JSON.stringify(stale));
  online = false;
  // check.js ni del prvega izrisa: prvi klic iz paketa ga počaka (obljuba), naslednji odgovorijo takoj.
  const p0 = off.offlineApi(3, "/api/students/3/practice/next", { body: { topic_id: "t" } });
  assert.equal(typeof p0?.then, "function", "brez naloženega check.js vrne obljubo");
  await p0;
  const r = off.offlineApi(3, "/api/students/3/practice/next", { body: { topic_id: "t" } });
  assert.equal(typeof r.then, "undefined", "z naloženim check.js odgovori takoj");
  assert.equal(r.task.hasUnit, true);
  assert.equal(r.task.unit, undefined);
  assert.ok(r.task.units.includes("kg"));
  assert.equal(off.offlineApi(3, `/api/students/3/tasks/${r.task.id}/answer`, { body: { answer: "250 dag" } }).kind, "correct");
  if (nav) Object.defineProperty(globalThis, "navigator", nav);
  else delete globalThis.navigator;
});

// Pregled celotne aplikacije (17. 11. 2026): strežnik je že izdal največ paketov (429) → 6 ur brez
// novih zahtev ob vsakem zagonu (prej je vsak zagon dobil 429 v konzoli); oznaka je osebni podatek profila.
test("paket vaj: po 429 6 ur ne vpraša znova; clearProfile pobriše oznako", async () => {
  ls.clear();
  const nav = Object.getOwnPropertyDescriptor(globalThis, "navigator");
  Object.defineProperty(globalThis, "navigator", { configurable: true, get: () => ({ onLine: true }) });
  let calls = 0;
  const limited = async () => {
    calls++;
    throw Object.assign(new Error("Danes je bilo prenesenih že dovolj paketov vaj."), { status: 429 });
  };
  assert.equal(await off.refreshPack(limited, 4, "MAT-OS-8"), null);
  assert.equal(await off.refreshPack(limited, 4, "MAT-OS-8"), null);
  assert.equal(calls, 1, "drugi zagon v 6 urah ne vpraša znova");
  // Po 6 urah (strežnik šteje drseče okno 24 ur) spet poskusi.
  ls.setItem("evklid.offline.limit.4", JSON.stringify(Date.now() - 6 * 3600e3 - 1000));
  await off.refreshPack(limited, 4, "MAT-OS-8");
  assert.equal(calls, 2, "po 6 urah spet vpraša");
  // Druga napaka (npr. brez povezave) ne ustavi naslednjega poskusa.
  ls.clear();
  const down = async () => {
    calls++;
    throw new Error("offline");
  };
  await off.refreshPack(down, 4, "MAT-OS-8");
  await off.refreshPack(down, 4, "MAT-OS-8");
  assert.equal(calls, 4);
  ls.setItem("evklid.offline.limit.4", JSON.stringify(Date.now()));
  off.clearProfile(4);
  assert.equal(ls.getItem("evklid.offline.limit.4"), null);
  if (nav) Object.defineProperty(globalThis, "navigator", nav);
  else delete globalThis.navigator;
});

// AUDIT-229: menjava poti med prenosom paketa. Prenos MAT-OS-8 se začne in čaka, medtem se prenese in shrani FIZ-OS-8;
// pozni odgovor prvega prenosa ne sme prepisati novejšega paketa (prej je ostal le MAT, naloge FIZ so izginile).
// Drug profil ni prizadet, zaporedni prenosi delajo kot prej.
test("AUDIT-229: pozni odgovor starejšega prenosa paketa ne prepiše novejšega shranjenega paketa", async () => {
  ls.clear();
  const nav = Object.getOwnPropertyDescriptor(globalThis, "navigator");
  Object.defineProperty(globalThis, "navigator", { configurable: true, get: () => ({ onLine: true }) });
  const held = new Map();
  const pack = (p) => ({ path: p, created: new Date().toISOString(), view: {}, topics: {}, tasks: { [p]: [{ seed: 1 }] } });
  const holdKeys = new Set(["5:MAT-OS-8", "6:MAT-OS-9"]);
  // Pot v URL-ju: zahteve za poti v holdKeys čakajo, dokler jih test ne sprosti.
  const api = (url) => {
    const p = decodeURIComponent(/path=([^&]+)/.exec(url)[1]);
    const sid = /students\/(\d+)\//.exec(url)[1];
    const key = `${sid}:${p}`;
    if (!holdKeys.has(key)) return Promise.resolve(pack(p));
    return new Promise((resolve) => held.set(key, () => resolve(pack(p))));
  };
  const stored = (sid) => JSON.parse(ls.getItem(`evklid.offline.pack.${sid}`))?.path ?? null;
  try {
    const a = off.refreshPack(api, 5, "MAT-OS-8"); // zadržan
    const c = off.refreshPack(api, 6, "MAT-OS-9"); // drug profil, zadržan
    const b = await off.refreshPack(api, 5, "FIZ-OS-8"); // novejši, shranjen
    assert.equal(b.path, "FIZ-OS-8");
    assert.equal(stored(5), "FIZ-OS-8");
    held.get("5:MAT-OS-8")();
    held.get("6:MAT-OS-9")();
    await a;
    await c;
    assert.equal(stored(5), "FIZ-OS-8", "novejši paket FIZ ostane");
    assert.equal(stored(6), "MAT-OS-9", "drug profil dobi svoj paket");
    // Zaporedni prenos (nova pot po končanem prenosu) se shrani kot prej.
    holdKeys.clear();
    assert.equal((await off.refreshPack(api, 5, "MAT-OS-8")).path, "MAT-OS-8");
    assert.equal(stored(5), "MAT-OS-8");
    // Nazaj na prejšnjo pot: MAT → FIZ → MAT, vmesni FIZ se shrani, drugi MAT pade, nato pride prvi MAT: ostane MAT
    // (profil je na MAT), ne FIZ.
    ls.clear();
    holdKeys.add("5:MAT-OS-8");
    const m1 = off.refreshPack(api, 5, "MAT-OS-8");
    await off.refreshPack(api, 5, "FIZ-OS-8");
    holdKeys.delete("5:MAT-OS-8");
    const failing = () => Promise.reject(Object.assign(new Error("x"), { status: 500 }));
    await off.refreshPack(failing, 5, "MAT-OS-8");
    held.get("5:MAT-OS-8")();
    await m1;
    assert.equal(stored(5), "MAT-OS-8", "zadnja zahtevana pot je MAT");
    // Svež paket MAT, zadržan prenos FIZ, vrnitev na MAT (brez nove zahteve): pozni FIZ ne prepiše MAT.
    holdKeys.add("5:FIZ-OS-8");
    const f1 = off.refreshPack(api, 5, "FIZ-OS-8");
    assert.equal((await off.refreshPack(api, 5, "MAT-OS-8")).path, "MAT-OS-8");
    held.get("5:FIZ-OS-8")();
    await f1;
    assert.equal(stored(5), "MAT-OS-8", "vrnitev na sveži paket MAT");
  } finally {
    if (nav) Object.defineProperty(globalThis, "navigator", nav);
    else delete globalThis.navigator;
  }
});

// AUDIT-229 (ponovni pregled 18. 12. 2026): odgovore zahtev sprošča test v izbranem vrstnem redu.
const zadrzanApi = () => {
  const calls = [];
  let n = 0;
  const api = (url) => {
    const p = decodeURIComponent(/path=([^&]+)/.exec(url)[1]);
    const tag = ++n;
    return new Promise((resolve, reject) => {
      calls.push({ tag, ok: () => resolve({ path: p, tag, created: new Date().toISOString(), view: {}, topics: {}, tasks: { [p]: [{ seed: tag }] } }), fail: (status) => reject(Object.assign(new Error("x"), { status })) });
    });
  };
  return { api, calls };
};
const naSpletu = async (fn) => {
  const nav = Object.getOwnPropertyDescriptor(globalThis, "navigator");
  Object.defineProperty(globalThis, "navigator", { configurable: true, get: () => ({ onLine: true }) });
  try {
    await fn();
  } finally {
    if (nav) Object.defineProperty(globalThis, "navigator", nav);
    else delete globalThis.navigator;
  }
};
const shranjen = (sid) => JSON.parse(ls.getItem(`evklid.offline.pack.${sid}`));

test("AUDIT-229: starejši odgovor iste poti ne prepiše novejšega (obrnjen vrstni red odgovorov)", () =>
  naSpletu(async () => {
    ls.clear();
    // Dve prisilni zahtevi za isto pot; druga odgovori prva, prva zadnja.
    const { api, calls } = zadrzanApi();
    const a = off.refreshPack(api, 11, "MAT-OS-8", { force: true });
    const b = off.refreshPack(api, 11, "MAT-OS-8", { force: true });
    calls[1].ok();
    assert.equal((await b).tag, 2);
    calls[0].ok();
    await a;
    assert.equal(shranjen(11).tag, 2, "ostane odgovor novejše zahteve");
    // Enako brez force: profil še nima paketa, pot se izriše dvakrat zapored.
    ls.clear();
    const z = zadrzanApi();
    const c = off.refreshPack(z.api, 11, "MAT-OS-8");
    const d = off.refreshPack(z.api, 11, "MAT-OS-8");
    z.calls[1].ok();
    await d;
    z.calls[0].ok();
    await c;
    assert.equal(shranjen(11).tag, 2, "ostane odgovor novejše zahteve (brez force)");
  }));

test("AUDIT-229: izbris profila ali odjava med prenosom paketa ne ustvari znova podatkov profila", () =>
  naSpletu(async () => {
    ls.clear();
    const { api, calls } = zadrzanApi();
    const a = off.refreshPack(api, 12, "MAT-OS-8");
    off.clearProfile(12);
    calls[0].ok();
    await a;
    assert.equal(ls.getItem("evklid.offline.pack.12"), null, "paket izbrisanega profila");
    // Pozni 429 izbrisanega profila ne zapiše oznake omejitve.
    const b = off.refreshPack(api, 13, "MAT-OS-8");
    off.clearProfile(13);
    calls[1].fail(429);
    await b;
    assert.equal(ls.getItem("evklid.offline.limit.13"), null, "oznaka 429 izbrisanega profila");
    // Odjava (clearPrivate) med prenosom: paket se ne zapiše po brisanju.
    const c = off.refreshPack(api, 14, "MAT-OS-8");
    await off.clearPrivate();
    calls[2].ok();
    await c;
    assert.equal(ls.getItem("evklid.offline.pack.14"), null, "paket po odjavi");
    // Profil, ki ni izbrisan, dobi paket kot prej.
    const d = off.refreshPack(api, 15, "MAT-OS-8");
    calls[3].ok();
    assert.equal((await d).path, "MAT-OS-8");
    assert.equal(shranjen(15).path, "MAT-OS-8");
    // Ponovna zahteva istega profila po odjavi ali izbrisu: prenos, začet pred brisanjem, še vedno ne zapiše ničesar.
    const e = off.refreshPack(api, 16, "MAT-OS-8");
    await off.clearPrivate();
    const f = off.refreshPack(api, 16, "MAT-OS-8");
    calls[4].ok();
    await e;
    assert.equal(ls.getItem("evklid.offline.pack.16"), null, "paket zahteve pred odjavo");
    calls[5].ok();
    assert.equal((await f).path, "MAT-OS-8", "nova zahteva po ponovni prijavi");
    const g = off.refreshPack(api, 17, "MAT-OS-8");
    off.clearProfile(17);
    const h = off.refreshPack(api, 17, "FIZ-OS-8");
    calls[6].fail(429);
    await g;
    assert.equal(ls.getItem("evklid.offline.limit.17"), null, "oznaka 429 zahteve pred izbrisom");
    calls[7].ok();
    await h;
  }));

test("vaje brez povezave: po zadnji nalogi krog brez iste naloge zapored; ob rešitvi pride pravilna možnost (UX-157)", () => {
  ls.clear();
  const naloga = (seed, index) => ({ seed, level: 1, hint: "Namig.", solution: "Rešitev.", answer: { type: "choice", index }, task: { text: "Izberi.", answerType: "choice", options: ["a", "b", "c"] } });
  ls.setItem("evklid.offline.pack.7", JSON.stringify({ path: "MAT-OS-8", tasks: { t: [naloga("s1", 1), naloga("s2", 2), naloga("s3", 0)] } }));
  const klic = (pot, body) => off.offlineApi(7, `/api/students/7/${pot}`, { method: "POST", body });
  const videno = [];
  for (let i = 0; i < 7; i++) {
    const { task } = klic("practice/next", { topic_id: "t" });
    videno.push(task.id);
    const izid = klic(`tasks/${task.id}/answer`, { answer: "9" });
    assert.equal(izid.correct, false);
  }
  assert.deepEqual(videno, ["off-s1", "off-s2", "off-s3", "off-s1", "off-s2", "off-s3", "off-s1"]);
  klic("tasks/off-s1/answer", { answer: "0" });
  const zadnji = klic("tasks/off-s1/answer", { answer: "0" });
  assert.equal(zadnji.final, true);
  assert.equal(zadnji.correctIndex, 1);
});
