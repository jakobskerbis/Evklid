// AUDIT-257 (nočni preizkus z navideznimi datumi #1576): mesečna okna meje AI naročnine, sklenjene 29.–31., ne smejo
// izgubiti dneva sidra. Stripe konec obdobja omeji na zadnji dan meseca (sidro 31. → 30. 11.); prej je bilo okno
// 30. 9. + 1 mesec = 30. 10., zato se je novo okno odprlo dan prej, tudi med neuspelim plačilom (past_due).
import test from "node:test";
import assert from "node:assert/strict";
import express from "express";
import { openDb } from "../../server/db.js";
import { mountAccounts } from "../../server/accounts/index.js";

const NOW = Date.parse("2027-10-31T01:10:00Z"); // kot nočni preizkus (oktober, 2. prehod ure)

async function withAccounts(fn) {
  const store = openDb(":memory:");
  const mails = [];
  const fetchFn = async (url, init = {}) => {
    if (new URL(url).host === "api.resend.com") mails.push(JSON.parse(init.body));
    return { ok: true, status: 200, json: async () => ({ id: "x", data: [] }) };
  };
  const app = express();
  const api = mountAccounts(app, store, { accounts: true, scheduler: false, stripeKey: "sk_test_x", resendKey: "re_x", fetchFn, log: { error() {} } });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const jar = {};
  const call = async (path, o = {}) => {
    const res = await fetch(base + path, { method: o.method || "GET", redirect: "manual", headers: { "Content-Type": "application/json", cookie: Object.entries(jar).map(([k, v]) => `${k}=${v}`).join("; ") }, body: o.body ? JSON.stringify(o.body) : undefined });
    for (const c of res.headers.getSetCookie()) {
      const [kv] = c.split(";");
      jar[kv.slice(0, kv.indexOf("="))] = kv.slice(kv.indexOf("=") + 1);
    }
    return { status: res.status, body: (res.headers.get("content-type") || "").includes("json") ? await res.json() : await res.text() };
  };
  const reg = await call("/api/auth/register", { method: "POST", body: { email: "sidro@p.si", password: "geslo1234", accept_privacy: true, birth_date: "1985-04-12" } });
  assert.equal(reg.status, 201, JSON.stringify(reg.body));
  await call(/\/api\/auth\/verify\?token=[\w-]+/.exec(mails.at(-1).text)[0]);
  const pid = reg.body.parent.id;
  const db = store.db;
  const sid = store.createStudent("Ana", { educational_track: "OSNOVNA_SOLA", curriculum_level: "8. razred" }).id;
  db.prepare("UPDATE students SET parent_id = ?, birth_year = ? WHERE id = ?").run(pid, 2015, sid);
  try {
    await fn({ db, api, pid, sid });
  } finally {
    server.close();
  }
}

test("AUDIT-257: sidro 31.: neuspelo plačilo ob koncu oktobra ne odpre nove meje; po plačilu novo okno od 31. 10.", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: NOW });
  await withAccounts(async ({ db, api, pid, sid }) => {
    const ago = (h) => new Date(NOW - h * 3600000).toISOString().slice(0, 19).replace("T", " ");
    const spend = (h, usd) => db.prepare("INSERT INTO usage (student_id, model, kind, cost_usd, created_at) VALUES (?, 'claude-haiku-5-5', 'chat', ?, ?)").run(sid, usd, ago(h));
    const spent = () => api.aiUsage.capsFor(sid)[0].spent;
    // Obdobje 30. 9. – 31. 10. 00.10 (sidro 31.), končalo pred uro.
    db.prepare("UPDATE parents SET sub_status = 'active', sub_plan = 'evklid_1_month', sub_seats = 1, sub_period_end = '2027-10-31T00:10:00.000Z', sub_id = 'sub_a', stripe_customer_id = 'cus_a', trial_ends_at = '2020-01-01T00:00:00Z' WHERE id = ?").run(pid);
    spend(40 * 24, 1); // pred obdobjem
    spend(25 * 24, 0.3); // 6. 10.: v obdobju
    spend(24, 0.2); // 30. 10. 01.10: v obdobju (na e6e4306c v »novem« oknu)
    assert.ok(Math.abs(spent() - 0.5) < 1e-9, `obdobje od 30. 9.: ${spent()}`);
    // Obnovitev ni uspela: Stripe premakne konec na 30. 11. (sidro 31., november ima 30 dni).
    db.prepare("UPDATE parents SET sub_status = 'past_due', past_due_since = ?, sub_period_end = '2027-11-30T00:10:00.000Z' WHERE id = ?").run(new Date(NOW - 1800000).toISOString(), pid);
    spend(0, 0.1);
    assert.ok(Math.abs(spent() - 0.6) < 1e-9, `past_due: staro okno (${spent()}; na e6e4306c 0,3)`);
    // Plačano: novo okno od 31. 10. 00.10 (ne od 30. 10.).
    db.prepare("UPDATE parents SET sub_status = 'active', past_due_since = NULL WHERE id = ?").run(pid);
    assert.ok(Math.abs(spent() - 0.1) < 1e-9, `novo okno od 31. 10.: ${spent()} (na e6e4306c 0,3)`);
  });
});

test("AUDIT-257 (pregled): po ponastavitvi sidra (preklop paketa) odloči plačano obdobje, ne zapomnjeni dan 31.", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: NOW });
  await withAccounts(async ({ db, api, pid, sid }) => {
    const ago = (h) => new Date(NOW - h * 3600000).toISOString().slice(0, 19).replace("T", " ");
    const spend = (h, usd) => db.prepare("INSERT INTO usage (student_id, model, kind, cost_usd, created_at) VALUES (?, 'claude-haiku-5-5', 'chat', ?, ?)").run(sid, usd, ago(h));
    const spent = () => api.aiUsage.capsFor(sid)[0].spent;
    // Prej sidro 31. (zapomnjeno), nato preklop paketa 30. 10. 00.10: Stripe sidro prestavi na 30.
    db.prepare("INSERT OR REPLACE INTO kv (key, value) VALUES (?, ?)").run(`ai_window_${pid}`, JSON.stringify({ sub: "sub_a", start: Date.parse("2027-09-30T00:10:00Z"), dan: 31 }));
    db.prepare("UPDATE parents SET sub_status = 'active', sub_plan = 'evklid_1_month', sub_seats = 1, sub_period_end = '2027-11-30T00:10:00.000Z', sub_id = 'sub_a', stripe_customer_id = 'cus_a', trial_ends_at = '2020-01-01T00:00:00Z' WHERE id = ?").run(pid);
    const s = (iso) => Date.parse(iso) / 1000;
    api.paidPeriods.record(pid, { id: "in_a", subscription: "sub_a", currency: "eur", customer_address: { country: "SI" }, lines: { data: [{ amount: 999, period: { start: s("2027-10-30T00:10:00Z"), end: s("2027-11-30T00:10:00Z") } }] } });
    spend(5 * 24, 1); // 26. 10.: pred novim obdobjem
    spend(13, 0.2); // 30. 10. 12.10: v novem obdobju (z zapomnjenim dnem 31. bi okno začelo šele 31. 10.)
    spend(0, 0.1);
    assert.ok(Math.abs(spent() - 0.3) < 1e-9, `okno od 30. 10.: ${spent()} (z zapomnjenim dnem 31. 0,1)`);
  });
});

test("AUDIT-257 (pregled 2): past_due brez zapomnjenega dne (prvi klic po neuspeli obnovitvi) obdrži staro okno", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: NOW });
  await withAccounts(async ({ db, api, pid, sid }) => {
    const ago = (h) => new Date(NOW - h * 3600000).toISOString().slice(0, 19).replace("T", " ");
    const spend = (h, usd) => db.prepare("INSERT INTO usage (student_id, model, kind, cost_usd, created_at) VALUES (?, 'claude-haiku-5-5', 'chat', ?, ?)").run(sid, usd, ago(h));
    const s = (iso) => Date.parse(iso) / 1000;
    api.paidPeriods.record(pid, { id: "in_a", subscription: "sub_a", currency: "eur", customer_address: { country: "SI" }, lines: { data: [{ amount: 999, period: { start: s("2027-09-30T00:10:00Z"), end: s("2027-10-31T00:10:00Z") } }] } });
    // Prvi izračun okna šele po neuspeli obnovitvi (npr. takoj po objavi): v kv ni zapomnjenega dne.
    db.prepare("UPDATE parents SET sub_status = 'past_due', past_due_since = ?, sub_plan = 'evklid_1_month', sub_seats = 1, sub_period_end = '2027-11-30T00:10:00.000Z', sub_id = 'sub_a', stripe_customer_id = 'cus_a', trial_ends_at = '2020-01-01T00:00:00Z' WHERE id = ?").run(new Date(NOW - 1800000).toISOString(), pid);
    spend(25 * 24, 0.3); // 6. 10.
    spend(24, 0.2); // 30. 10. 01.10
    spend(0, 0.1);
    const spent = api.aiUsage.capsFor(sid)[0].spent;
    assert.ok(Math.abs(spent - 0.6) < 1e-9, `staro okno od 30. 9.: ${spent} (brez dneva iz zadnjega plačila 0,3)`);
  });
});

// AUDIT-268: ostanki AUDIT-257. Okno po preklopu paketa ohrani dan sidra starega okna, letna naročnina z 29. 2. ga ohrani
// po obnovitvi, prikazani konec okna (brezplačni rep po dnevih) pa je vedno začetek naslednjega okna.
const okno = (api, sid) => [api.aiUsage.periodOf(sid), api.aiUsage.periodEndOf(sid)].map((x) => x.slice(0, 16));
const placaj = (api, pid, id, od, do_) =>
  api.paidPeriods.record(pid, { id, subscription: "sub_a", currency: "eur", customer_address: { country: "SI" }, lines: { data: [{ amount: 999, period: { start: Date.parse(od) / 1000, end: Date.parse(do_) / 1000 } }] } });
const narocnina = (db, pid, plan, konec) =>
  db.prepare("UPDATE parents SET sub_status = 'active', sub_plan = ?, sub_seats = 1, sub_period_end = ?, sub_id = 'sub_a', stripe_customer_id = 'cus_a', trial_ends_at = '2020-01-01T00:00:00Z' WHERE id = ?").run(plan, konec, pid);

test("AUDIT-268: preklop mesečno (sidro 31.) → letno: staro okno velja do 31. 10., ne do 30. 10.", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: Date.parse("2027-10-01T00:10:00Z") });
  await withAccounts(async ({ db, api, pid, sid }) => {
    const ob = (iso) => (t.mock.timers.setTime(Date.parse(iso)), okno(api, sid));
    narocnina(db, pid, "evklid_1_month", "2027-10-31T00:10:00.000Z");
    placaj(api, pid, "in_1", "2027-09-30T00:10:00Z", "2027-10-31T00:10:00Z");
    assert.deepEqual(ob("2027-10-05T12:00:00Z"), ["2027-09-30T00:10", "2027-10-31T00:10"]);
    // 10. 10. letni paket: Stripe sidro prestavi na 10.
    t.mock.timers.setTime(Date.parse("2027-10-10T00:10:00Z"));
    narocnina(db, pid, "evklid_1_year", "2028-10-10T00:10:00.000Z");
    placaj(api, pid, "in_2", "2027-10-10T00:10:00Z", "2028-10-10T00:10:00Z");
    assert.deepEqual(ob("2027-10-11T00:10:00Z"), ["2027-09-30T00:10", "2027-10-31T00:10"]);
    assert.deepEqual(ob("2027-10-30T01:10:00Z"), ["2027-09-30T00:10", "2027-10-31T00:10"], "30. 10. še ni novega okna");
    assert.deepEqual(ob("2027-10-31T01:10:00Z"), ["2027-10-31T00:10", "2027-11-30T00:10"]);
    assert.deepEqual(ob("2027-11-30T01:10:00Z"), ["2027-11-30T00:10", "2027-12-31T00:10"], "dan 31. ostane");
  });
});

test("AUDIT-268: letna naročnina z 29. 2.: okna od 29. tudi po obnovitvi, ki jo Stripe omeji na 28. 2.", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: Date.parse("2028-02-29T00:10:00Z") });
  await withAccounts(async ({ db, api, pid, sid }) => {
    const ob = (iso) => (t.mock.timers.setTime(Date.parse(iso)), okno(api, sid));
    narocnina(db, pid, "evklid_1_year", "2029-02-28T00:10:00.000Z");
    placaj(api, pid, "in_1", "2028-02-29T00:10:00Z", "2029-02-28T00:10:00Z");
    assert.deepEqual(ob("2028-03-10T00:10:00Z"), ["2028-02-29T00:10", "2028-03-29T00:10"]);
    assert.deepEqual(ob("2029-02-10T00:10:00Z"), ["2029-01-29T00:10", "2029-02-28T00:10"]);
    t.mock.timers.setTime(Date.parse("2029-02-28T00:10:00Z"));
    narocnina(db, pid, "evklid_1_year", "2030-02-28T00:10:00.000Z");
    placaj(api, pid, "in_2", "2029-02-28T00:10:00Z", "2030-02-28T00:10:00Z");
    assert.deepEqual(ob("2029-03-10T00:10:00Z"), ["2029-02-28T00:10", "2029-03-29T00:10"]);
    assert.deepEqual(ob("2029-03-28T01:10:00Z"), ["2029-02-28T00:10", "2029-03-29T00:10"], "28. 3. še ni novega okna");
    assert.deepEqual(ob("2029-04-10T00:10:00Z"), ["2029-03-29T00:10", "2029-04-29T00:10"]);
  });
});

test("AUDIT-268: obnovitev pred invoice.paid in past_due: konec starega okna je 31. 10.", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: NOW });
  await withAccounts(async ({ db, api, pid, sid }) => {
    placaj(api, pid, "in_1", "2027-09-30T00:10:00Z", "2027-10-31T00:10:00Z");
    narocnina(db, pid, "evklid_1_month", "2027-11-30T00:10:00.000Z");
    assert.deepEqual(okno(api, sid), ["2027-09-30T00:10", "2027-10-31T00:10"], "račun še ni plačan");
    db.prepare("UPDATE parents SET sub_status = 'past_due', past_due_since = ? WHERE id = ?").run(new Date(NOW - 1800000).toISOString(), pid);
    assert.deepEqual(okno(api, sid), ["2027-09-30T00:10", "2027-10-31T00:10"], "neuspelo plačilo");
  });
});

test("AUDIT-268 (pregled): preklop na zadnji dan februarja: napovedani konec je začetek naslednjega okna", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: Date.parse("2027-01-31T09:00:00Z") });
  await withAccounts(async ({ db, api, pid, sid }) => {
    const ob = (iso) => (t.mock.timers.setTime(Date.parse(iso)), okno(api, sid));
    narocnina(db, pid, "evklid_1_month", "2027-02-28T09:00:00.000Z");
    placaj(api, pid, "in_1", "2027-01-31T09:00:00Z", "2027-02-28T09:00:00Z");
    ob("2027-02-01T09:00:00Z");
    t.mock.timers.setTime(Date.parse("2027-02-28T09:30:00Z"));
    narocnina(db, pid, "evklid_1_month", "2027-03-31T09:00:00.000Z");
    placaj(api, pid, "in_2", "2027-02-28T09:00:00Z", "2027-03-31T09:00:00Z");
    assert.deepEqual(okno(api, sid), ["2027-02-28T09:00", "2027-03-31T09:00"]);
    t.mock.timers.setTime(Date.parse("2027-02-28T10:00:00Z"));
    narocnina(db, pid, "evklid_1_year", "2028-02-28T10:00:00.000Z");
    placaj(api, pid, "in_3", "2027-02-28T10:00:00Z", "2028-02-28T10:00:00Z");
    assert.deepEqual(ob("2027-03-05T09:00:00Z"), ["2027-02-28T09:00", "2027-03-28T10:00"]);
    assert.deepEqual(ob("2027-03-28T10:30:00Z"), ["2027-03-28T10:00", "2027-04-28T10:00"]);
  });
});

test("AUDIT-268 (pregled): neuspelo plačilo po preklopu letno → mesečno ne odpre naslednjega okna stare mreže", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: Date.parse("2027-08-31T09:00:00Z") });
  await withAccounts(async ({ db, api, pid, sid }) => {
    const ob = (iso) => (t.mock.timers.setTime(Date.parse(iso)), okno(api, sid)[0]);
    // Brez zapisa plačil (naročnina pred zapisovanjem): odloča samo okno.
    db.prepare("INSERT OR REPLACE INTO kv (key, value) VALUES (?, ?)").run(`ai_window_${pid}`, JSON.stringify({ sub: "sub_a", start: Date.parse("2027-10-31T09:00:00Z"), dan: 31 }));
    narocnina(db, pid, "evklid_1_month", "2027-11-26T09:00:00.000Z"); // preklop 26. 10.
    assert.equal(ob("2027-11-20T09:00:00Z"), "2027-10-31T09:00");
    narocnina(db, pid, "evklid_1_month", "2027-12-26T09:00:00.000Z");
    db.prepare("UPDATE parents SET sub_status = 'past_due', past_due_since = '2027-11-26T10:00:00Z' WHERE id = ?").run(pid);
    assert.equal(ob("2027-11-30T09:01:00Z"), "2027-10-31T09:00", "neplačano: staro okno");
    db.prepare("UPDATE parents SET sub_status = 'active', past_due_since = NULL WHERE id = ?").run(pid);
    assert.equal(ob("2027-11-30T09:02:00Z"), "2027-11-30T09:00", "po plačilu novo okno");
  });
});

test("AUDIT-268 (pregled): stari zapis brez dneva sidra deluje; ponovni klici zapisa okna ne pišejo znova", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: Date.parse("2027-10-11T00:10:00Z") });
  await withAccounts(async ({ db, api, pid, sid }) => {
    const kljuc = `ai_window_${pid}`;
    db.prepare("INSERT OR REPLACE INTO kv (key, value) VALUES (?, ?)").run(kljuc, JSON.stringify({ sub: "sub_a", start: Date.parse("2027-09-30T00:10:00Z") }));
    narocnina(db, pid, "evklid_1_year", "2028-10-10T00:10:00.000Z");
    assert.deepEqual(okno(api, sid), ["2027-09-30T00:10", "2027-10-30T00:10"], "dan starega sidra ni znan: koledarski mesec");
    const zapis = JSON.parse(db.prepare("SELECT value FROM kv WHERE key = ?").get(kljuc).value);
    assert.equal(zapis.dan, 10);
    db.exec(`CREATE TEMP TABLE pisanja (n INTEGER); CREATE TEMP TRIGGER steje_v AFTER INSERT ON main.kv WHEN NEW.key = '${kljuc}' BEGIN INSERT INTO pisanja VALUES (1); END; CREATE TEMP TRIGGER steje_p AFTER UPDATE ON main.kv WHEN NEW.key = '${kljuc}' BEGIN INSERT INTO pisanja VALUES (1); END;`);
    for (let i = 0; i < 5; i++) okno(api, sid);
    assert.equal(db.prepare("SELECT COUNT(*) AS n FROM pisanja").get().n, 0);
  });
});
