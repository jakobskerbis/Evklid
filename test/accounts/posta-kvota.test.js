// SRV-002 (utrditev strežnika 9,5): skupna meja e-pošte za ves strežnik (server/accounts/posta-kvota.js).
import { test } from "node:test";
import assert from "node:assert/strict";
import { DatabaseSync } from "node:sqlite";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { Mailer } from "../../server/accounts/email.js";
import { createPostaKvota } from "../../server/accounts/posta-kvota.js";
import { razlogiAlarma } from "../../server/jedro/zdravje.js";
import { presojaStanja } from "../../scripts/straza.mjs";

const DAN = 86400000;
const T0 = Date.UTC(2026, 11, 10, 12);

// Resend po meri: odgovor po vrsti iz seznama (ali ok), vsak klic zapisan.
function resend(odgovori = []) {
  const klici = [];
  const fetchFn = async (_url, init) => {
    klici.push(JSON.parse(init.body));
    const o = odgovori.shift() ?? { status: 200, body: { id: "x" } };
    if (o.omrezje) throw new Error("ECONNRESET");
    return { ok: o.status < 300, status: o.status, json: async () => o.body ?? {} };
  };
  return { klici, fetchFn };
}
const sporocilo = { to: "a@b.si", subject: "s", text: "t", html: "<p>t</p>" };

test("nenujna pošta se ustavi pri rezervi, nujna gre do meje; neuspeli poskusi ne štejejo v kvoto", async () => {
  const db = new DatabaseSync(":memory:");
  let t = T0;
  const kvota = createPostaKvota(db, { dnevno: 10, mesecno: 1000, now: () => t });
  const r = resend([{ status: 500 }, { status: 500 }]);
  const m = new Mailer({ apiKey: "re_x", fetchFn: r.fetchFn, kvota });
  // Dva neuspela (Resend 500) ne porabita kvote.
  await assert.rejects(m.send({ ...sporocilo, nujno: false }));
  await assert.rejects(m.send({ ...sporocilo, nujno: false }));
  for (let i = 0; i < 8; i++) await m.send({ ...sporocilo, nujno: false });
  assert.equal(kvota.stanje().danes.poslanih, 8);
  assert.equal(kvota.stanje().danes.poskusov, 10);
  assert.equal(kvota.stanje().danes.napak, 2);
  // Rezerva 20 % (2 od 10) ostane nujni pošti.
  const pred = r.klici.length;
  await assert.rejects(m.send({ ...sporocilo, nujno: false }), (e) => e.kvota === true && /nenujne/.test(e.message));
  assert.equal(r.klici.length, pred, "brez klica Resend nad mejo");
  await m.send(sporocilo);
  await m.send(sporocilo);
  await assert.rejects(m.send(sporocilo), (e) => e.kvota === true);
  assert.equal(kvota.stanje().izcrpana, "dan");
  assert.equal(m.status().zavrnjenih, 2);
  assert.equal(m.status().napak, 2, "zavrnitev zaradi kvote ni napaka Resend");
  // Ponovni zagon (nova kvota na isti bazi) ne ponastavi števcev; nov dan UTC pa jih.
  const kvota2 = createPostaKvota(db, { dnevno: 10, mesecno: 1000, now: () => t });
  assert.equal(kvota2.dovoli(true).ok, false);
  t += DAN;
  assert.equal(kvota2.dovoli(false).ok, true);
  assert.equal(kvota2.stanje().mesec, 10, "mesec šteje vse dni");
});

test("Resend 429 daily_quota_exceeded ustavi vso pošto do polnoči UTC, monthly do novega meseca", async () => {
  const db = new DatabaseSync(":memory:");
  let t = T0;
  const kvota = createPostaKvota(db, { dnevno: 100, mesecno: 3000, now: () => t });
  const r = resend([{ status: 429, body: { name: "daily_quota_exceeded", message: "You have reached your daily email sending quota." } }]);
  const m = new Mailer({ apiKey: "re_x", fetchFn: r.fetchFn, kvota });
  await assert.rejects(m.send(sporocilo));
  const pred = r.klici.length;
  await assert.rejects(m.send(sporocilo), (e) => e.kvota === true && /dnevna kvota/.test(e.message));
  assert.equal(r.klici.length, pred, "nujna pošta ne kliče Resend znova (nevihta ponovitev)");
  t = Date.UTC(2026, 11, 11, 0, 0, 1);
  await m.send(sporocilo);
  // Mesečna: velja tudi naslednje dni istega meseca, novi mesec ne.
  const r2 = resend([{ status: 429, body: { name: "monthly_quota_exceeded" } }]);
  const m2 = new Mailer({ apiKey: "re_x", fetchFn: r2.fetchFn, kvota });
  await assert.rejects(m2.send(sporocilo));
  t += 5 * DAN;
  assert.match(kvota.dovoli(true).razlog, /mesečna kvota/);
  assert.equal(kvota.stanje().izcrpana, "mesec");
  t = Date.UTC(2027, 0, 1, 0, 0, 1);
  assert.equal(kvota.dovoli(true).ok, true);
});

test("po treh zaporednih okvarah nenujna pošta počaka (30 s, dvakrat dlje); napačen naslov (422) ne; poskusov največ 3 × meja", async () => {
  const db = new DatabaseSync(":memory:");
  let t = T0;
  const kvota = createPostaKvota(db, { dnevno: 4, mesecno: 1000, now: () => t });
  const r = resend([{ status: 422 }, { status: 422 }, { status: 422 }, { omrezje: true }, { status: 503 }, { status: 500 }, ...Array(6).fill({ status: 422 })]);
  const m = new Mailer({ apiKey: "re_x", fetchFn: r.fetchFn, kvota, log() {} });
  for (let i = 0; i < 3; i++) await assert.rejects(m.send({ ...sporocilo, nujno: false }));
  assert.equal(kvota.stanje().premor, false, "422 ni okvara");
  for (let i = 0; i < 3; i++) await assert.rejects(m.send({ ...sporocilo, nujno: false }));
  assert.equal(kvota.stanje().premor, true);
  assert.match(kvota.dovoli(false).razlog, /počaka/);
  assert.equal(kvota.dovoli(true).ok, true, "nujna pošta med premorom gre");
  t += 31000;
  assert.equal(kvota.dovoli(false).ok, true);
  // Poskusi: 6 do zdaj; pri meji 4 je dnevni strop 12, nato ne gre nič več (tudi nujno).
  for (let i = 0; i < 6; i++) await assert.rejects(m.send(sporocilo), (e) => !e.kvota);
  assert.equal(kvota.stanje().danes.poskusov, 12);
  assert.match(kvota.dovoli(true).razlog, /preveč poskusov/);
  const pred = r.klici.length;
  await assert.rejects(m.send(sporocilo), (e) => e.kvota === true);
  assert.equal(r.klici.length, pred);
});

test("zasebnost: tabela ima samo dan in števila; stari dnevi se pobrišejo", () => {
  const db = new DatabaseSync(":memory:");
  let t = T0;
  const kvota = createPostaKvota(db, { now: () => t });
  kvota.poskus();
  kvota.uspeh();
  const stolpci = db.prepare("PRAGMA table_info(posta_kvota)").all().map((c) => c.name);
  assert.deepEqual(stolpci, ["dan", "poslanih", "poskusov", "napak", "izcrpano"]);
  t += 70 * DAN;
  kvota.stanje();
  assert.equal(db.prepare("SELECT COUNT(*) AS n FROM posta_kvota").get().n, 0);
});

test("alarm in Straža: porabljena kvota je alarm »posta«, 80 % opozorilo", () => {
  const kvota = (danes, izcrpana = null, mesec = danes) => ({ danes: { poslanih: danes, poskusov: danes, napak: 0 }, mesec, meja: { dnevno: 100, mesecno: 3000 }, rezerva: { dnevno: 20, mesecno: 300 }, izcrpana, premor: false });
  const posta = (k) => ({ nastavljena: true, poslanih: 1, napak: 0, zadnjiUspeh: new Date().toISOString(), zadnjaNapaka: null, razlog: null, kvota: k });
  assert.ok(razlogiAlarma({ posta: posta(kvota(100, "dan")) }).includes("posta"));
  assert.ok(!razlogiAlarma({ posta: posta(kvota(85)) }).includes("posta"));
  const osnova = { razlicica: "abc", id: "x" };
  const s1 = presojaStanja({ ...osnova, posta: posta(kvota(100, "dan")) });
  assert.ok(s1.napake.some((n) => /kvota e-pošte je porabljena/.test(n)), JSON.stringify(s1));
  const s2 = presojaStanja({ ...osnova, posta: posta(kvota(85)) });
  assert.ok(s2.opozorila.some((n) => /80 % kvote/.test(n)), JSON.stringify(s2));
  assert.ok(!s2.napake.some((n) => /kvota/.test(n)));
  const s3 = presojaStanja({ ...osnova, posta: posta({ napaka: true, meja: { dnevno: 100, mesecno: 3000 }, izcrpana: null, premor: false }) });
  assert.ok(s3.opozorila.some((n) => /števci kvote niso dosegljivi/.test(n)), JSON.stringify(s3));
});

test("SRV-002 na strežniku: tedenska poročila ne porabijo rezerve, novo geslo gre ven; po ponovnem zagonu velja isto", async () => {
  const { mountAccounts } = await import("../../server/accounts/index.js");
  const express = (await import("express")).default;
  const store = openDb(":memory:");
  const db = store.db;
  const prej = process.env.EVKLID_POSTA_DNEVNO;
  process.env.EVKLID_POSTA_DNEVNO = "10";
  const r = resend();
  const zazeni = async () => {
    const app = express();
    const api = mountAccounts(app, store, { accounts: true, scheduler: false, resendKey: "re_x", fetchFn: r.fetchFn, log: { error() {} } });
    const server = app.listen(0);
    await new Promise((ok) => server.once("listening", ok));
    return { api, server, base: `http://127.0.0.1:${server.address().port}` };
  };
  let s = await zazeni();
  try {
    // 12 staršev s potrjenim e-naslovom, tedenskim poročilom in vadbo ta teden (sicer je poročilo »tiho«).
    for (let i = 0; i < 12; i++) {
      db.prepare("INSERT INTO parents (email, password_hash, privacy_version, unsubscribe_token, referral_code, email_verified_at, weekly_email) VALUES (?, 'x', 'v', ?, ?, '2026-01-01', 1)").run(`s${i}@x.si`, `t${i}`, `C${i}`);
      const st = store.createStudent(`Otrok${i}`);
      db.prepare("UPDATE students SET parent_id = ? WHERE id = ?").run(i + 1, st.id);
      db.prepare("INSERT INTO xp_events (student_id, amount, reason) VALUES (?, 10, 'test')").run(st.id);
    }
    assert.equal(await s.api.sendWeeklyAll(), 8, "meja 10, rezerva 2 za nujno pošto");
    assert.equal(r.klici.length, 8);
    assert.equal(db.prepare("SELECT COUNT(*) AS n FROM email_log WHERE kind = 'weekly'").get().n, 8, "neposlani niso zasedeni: pridejo ob naslednjem zagonu urnika");
    // Novo geslo (nujno) gre ven tudi po ponovnem zagonu (objava); nenujna pošta ostane ustavljena.
    s.server.close();
    s = await zazeni();
    assert.equal(await s.api.sendWeeklyAll(), 0, "števci preživijo ponovni zagon");
    const res = await fetch(s.base + "/api/auth/forgot", { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ email: "s0@x.si" }) });
    assert.equal(res.status, 200);
    assert.equal(r.klici.length, 9, "nujna pošta gre ven iz rezerve");
    assert.match(r.klici.at(-1).subject, /gesl/i);
    s.server.close();
    // /healthz/stanje: števci (brez naslovov) za Stražo.
    const app = createApp(store, { accounts: true, scheduler: false, resendKey: "re_x", fetchFn: r.fetchFn, log: { error() {} } });
    s = { server: app.listen(0) };
    await new Promise((ok) => s.server.once("listening", ok));
    const stanje = await (await fetch(`http://127.0.0.1:${s.server.address().port}/healthz/stanje`)).json();
    assert.equal(stanje.posta.kvota.danes.poslanih, 9);
    assert.equal(stanje.posta.kvota.meja.dnevno, 10);
    assert.ok(!JSON.stringify(stanje.posta).includes("@x.si"));
  } finally {
    s.server.close();
    if (prej === undefined) delete process.env.EVKLID_POSTA_DNEVNO;
    else process.env.EVKLID_POSTA_DNEVNO = prej;
  }
});

test("zaprta ali pokvarjena baza: pošta gre ven, stanje ne pade (kvota takrat ne omejuje)", async () => {
  const db = new DatabaseSync(":memory:");
  const vrstice = [];
  const kvota = createPostaKvota(db, { dnevno: 10, log: { error: (...a) => vrstice.push(a.join(" ")) } });
  const r = resend();
  const m = new Mailer({ apiKey: "re_x", fetchFn: r.fetchFn, kvota });
  await m.send(sporocilo);
  db.close();
  await m.send(sporocilo); // poskus() in uspeh() ne smeta vreči po uspešnem klicu Resend
  await m.send({ ...sporocilo, nujno: false });
  assert.equal(r.klici.length, 3);
  assert.equal(m.status().kvota.napaka, true);
  assert.equal(m.status().poslanih, 3);
  assert.equal(vrstice.length, 1, "v dnevnik največ enkrat na 10 minut");
});

test("tedenska poročila: kdor je ostal brez poročila, je naslednji teden prvi", async () => {
  const { mountAccounts } = await import("../../server/accounts/index.js");
  const express = (await import("express")).default;
  const store = openDb(":memory:");
  const db = store.db;
  const prej = process.env.EVKLID_POSTA_DNEVNO;
  process.env.EVKLID_POSTA_DNEVNO = "5"; // nenujno do 4
  const r = resend();
  try {
    const api = mountAccounts(express(), store, { accounts: true, scheduler: false, resendKey: "re_x", fetchFn: r.fetchFn, log: { error() {} } });
    for (let i = 0; i < 6; i++) {
      db.prepare("INSERT INTO parents (email, password_hash, privacy_version, unsubscribe_token, referral_code, email_verified_at, weekly_email) VALUES (?, 'x', 'v', ?, ?, '2026-01-01', 1)").run(`r${i}@x.si`, `t${i}`, `C${i}`);
      const st = store.createStudent(`Otrok${i}`);
      db.prepare("UPDATE students SET parent_id = ? WHERE id = ?").run(i + 1, st.id);
      db.prepare("INSERT INTO xp_events (student_id, amount, reason) VALUES (?, 10, 'test')").run(st.id);
    }
    const teden1 = new Date();
    assert.equal(await api.sendWeeklyAll(teden1), 4);
    const prvi = r.klici.map((k) => k.to[0]);
    // Naslednji teden (nov dan UTC, nova kvota): r4 in r5 najprej.
    db.prepare("DELETE FROM posta_kvota").run();
    assert.equal(await api.sendWeeklyAll(new Date(teden1.getTime() + 7 * DAN)), 4);
    const drugi = r.klici.slice(4).map((k) => k.to[0]);
    assert.deepEqual(prvi, ["r0@x.si", "r1@x.si", "r2@x.si", "r3@x.si"]);
    assert.deepEqual(drugi.slice(0, 2), ["r4@x.si", "r5@x.si"]);
  } finally {
    if (prej === undefined) delete process.env.EVKLID_POSTA_DNEVNO;
    else process.env.EVKLID_POSTA_DNEVNO = prej;
  }
});

test("ročno poročilo pri porabljeni skupni kvoti: 503 brez klica Resend in brez porabe uporabnikovih poskusov", async () => {
  const store = openDb(":memory:");
  const prej = process.env.EVKLID_POSTA_DNEVNO;
  process.env.EVKLID_POSTA_DNEVNO = "10";
  const r = resend();
  const app = createApp(store, { accounts: true, scheduler: false, resendKey: "re_x", fetchFn: r.fetchFn, log: { error() {} } });
  const server = app.listen(0);
  await new Promise((ok) => server.once("listening", ok));
  const base = `http://127.0.0.1:${server.address().port}`;
  const jar = {};
  const klic = async (pot, opts = {}) => {
    const cookie = Object.entries(jar).map(([k, v]) => `${k}=${v}`).join("; ");
    const res = await fetch(base + pot, { method: opts.method || "GET", redirect: "manual", headers: { "Content-Type": "application/json", cookie }, body: opts.body ? JSON.stringify(opts.body) : undefined });
    for (const c of res.headers.getSetCookie()) {
      const [kv] = c.split(";");
      jar[kv.slice(0, kv.indexOf("="))] = kv.slice(kv.indexOf("=") + 1);
    }
    await res.arrayBuffer();
    return res.status;
  };
  try {
    assert.equal(await klic("/api/auth/register", { method: "POST", body: { email: "rocno@x.si", password: "geslo1234", accept_privacy: true, birth_date: "1985-04-12" } }), 201);
    await klic(/\/api\/auth\/verify\?token=[\w-]+/.exec(r.klici.at(-1).text)[0]);
    assert.equal(await klic("/api/students", { method: "POST", body: { name: "Lan", birth_year: new Date().getFullYear() - 13, consent: true } }), 201);
    const dan = new Date().toISOString().slice(0, 10);
    store.db.prepare("UPDATE posta_kvota SET poslanih = 8 WHERE dan = ?").run(dan);
    const pred = r.klici.length;
    assert.equal(await klic("/api/account/weekly-report/send", { method: "POST" }), 503);
    assert.equal(r.klici.length, pred);
    assert.equal(store.db.prepare("SELECT COUNT(*) AS n FROM omejitve WHERE razred = 'porocilo-poskusi'").get().n, 0);
  } finally {
    server.close();
    if (prej === undefined) delete process.env.EVKLID_POSTA_DNEVNO;
    else process.env.EVKLID_POSTA_DNEVNO = prej;
  }
});

test("obvestila o neaktivnih računih so nenujna: ne porabijo rezerve; neposlana se ponovijo naslednji dan", async () => {
  const { mountAccounts } = await import("../../server/accounts/index.js");
  const express = (await import("express")).default;
  const store = openDb(":memory:");
  const db = store.db;
  const prej = { d: process.env.EVKLID_POSTA_DNEVNO, n: process.env.EVKLID_NEAKTIVNI };
  process.env.EVKLID_POSTA_DNEVNO = "5"; // nenujno do 4
  process.env.EVKLID_NEAKTIVNI = "1";
  const r = resend();
  try {
    const app = express();
    const api = mountAccounts(app, store, { accounts: true, scheduler: false, resendKey: "re_x", fetchFn: r.fetchFn, log: { error() {}, info() {}, warn() {} } });
    for (let i = 0; i < 6; i++) {
      db.prepare("INSERT INTO parents (email, password_hash, privacy_version, unsubscribe_token, referral_code, email_verified_at, birth_date) VALUES (?, 'x', 'v', ?, ?, datetime('now'), '1985-04-12')").run(`n${i}@x.si`, `u${i}`, `R${i}`);
    }
    const izid = await api.inactiveDaily(new Date(Date.now() + 366 * DAN), { force: true });
    assert.equal(r.klici.length, 4, "rezerva 1 ostane nujni pošti");
    assert.equal(izid.napakePosiljanja, 2);
    assert.equal(db.prepare("SELECT COUNT(*) AS n FROM email_log WHERE kind = 'neaktivni'").get().n, 4, "neposlani niso zasedeni");
    assert.equal(mailerKvota(api).dovoli(true).ok, true);
  } finally {
    for (const [k, v] of [["EVKLID_POSTA_DNEVNO", prej.d], ["EVKLID_NEAKTIVNI", prej.n]]) {
      if (v === undefined) delete process.env[k];
      else process.env[k] = v;
    }
  }
});
const mailerKvota = (api) => api.mailer.kvota;

test("premor po okvarah velja tudi, ko baza ni dosegljiva", async () => {
  const db = new DatabaseSync(":memory:");
  let t = T0;
  const kvota = createPostaKvota(db, { now: () => t, log: { error() {} } });
  db.close();
  kvota.napaka(503);
  kvota.napaka(503);
  kvota.napaka(null);
  assert.match(kvota.dovoli(false).razlog, /počaka/);
  assert.equal(kvota.dovoli(true).ok, true);
  t += 31000;
  assert.equal(kvota.dovoli(false).ok, true);
});
