// Računanje po mesecih na koncu meseca (nočni preizkus z navideznimi datumi #1576): AUDIT-256 (mesec nazaj/naprej brez
// prelivanja dneva pri odstopu in podaljšanju).
import test from "node:test";
import assert from "node:assert/strict";
import express from "express";
import { openDb } from "../../server/db.js";
import { mountAccounts } from "../../server/accounts/index.js";
import { firstRenewalAfter } from "../../server/accounts/billing.js";
import { dodajMeseceUtc } from "../../server/accounts/meseci.js";

test("AUDIT-256: podaljšanje po mesecih brez prelivanja dneva (31. 1. → 28. 2. → 31. 3.; 29. 2. → 28. 2. naslednje leto)", () => {
  const iso = (t) => new Date(t).toISOString();
  assert.equal(iso(dodajMeseceUtc(Date.parse("2027-01-31T10:00:00Z"), 1)), "2027-02-28T10:00:00.000Z");
  assert.equal(iso(dodajMeseceUtc(Date.parse("2027-03-31T10:00:00Z"), -1)), "2027-02-28T10:00:00.000Z");
  assert.equal(iso(dodajMeseceUtc(Date.parse("2028-02-29T10:00:00Z"), 12)), "2029-02-28T10:00:00.000Z");
  assert.ok(Number.isNaN(dodajMeseceUtc("ni datum", 1)));
  const jan31 = "2027-01-31T10:00:00.000Z";
  assert.equal(firstRenewalAfter(jan31, "month", Date.parse("2027-02-01T00:00:00Z")), "2027-02-28T10:00:00.000Z", "na b9d38d1f: 3. 3.");
  assert.equal(firstRenewalAfter(jan31, "month", Date.parse("2027-03-01T00:00:00Z")), "2027-03-31T10:00:00.000Z", "sidro 31. ostane");
  assert.equal(firstRenewalAfter("2028-02-29T00:00:00.000Z", "year", Date.parse("2028-03-01T00:00:00Z")), "2029-02-28T00:00:00.000Z");
});

test("AUDIT-256 (pregled): podaljšanje pri sidru 31. od konca 28. 2. je 31. 3., ne 28. 3.", () => {
  const feb = "2027-02-28T10:00:00.000Z";
  const min = Date.parse("2027-03-14T00:00:00Z");
  assert.equal(firstRenewalAfter(feb, "month", min), "2027-03-28T10:00:00.000Z", "brez sidra: dan konca");
  assert.equal(firstRenewalAfter(feb, "month", min, 31), "2027-03-31T10:00:00.000Z");
  assert.equal(firstRenewalAfter(feb, "month", Date.parse("2027-04-05T00:00:00Z"), 31), "2027-04-30T10:00:00.000Z");
  assert.equal(firstRenewalAfter(feb, "month", min, 30), "2027-03-30T10:00:00.000Z");
});

// Prehod stopnje navzgor (OŠ paket, profil SŠ) z navidezno uro 10. 2. 2027: vrne effective_at iz plan_changes.
// vrstice: zapisane vrstice računov naročnine sub_a [začetek, konec, znesek]; status in konec obdobja kot v Stripu.
async function prehodCene(t, { end, vrstice, status = "active" }) {
  const NOW = Date.parse("2027-02-10T09:00:00Z");
  t.mock.timers.enable({ apis: ["Date"], now: NOW });
  const store = openDb(":memory:");
  const fetchFn = async () => ({ ok: true, status: 200, json: async () => ({ id: "x", data: [] }) });
  const app = express();
  const api = mountAccounts(app, store, { accounts: true, scheduler: false, stripeKey: "sk_test_x", resendKey: "re_x", fetchFn, log: { error() {} } });
  const db = store.db;
  const server = app.listen(0);
  t.after(() => server.close());
  const reg = await fetch(`http://127.0.0.1:${server.address().port}/api/auth/register`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ email: "sidro31@p.si", password: "geslo1234", accept_privacy: true, birth_date: "1985-04-12" }) });
  assert.equal(reg.status, 201);
  const pid = (await reg.json()).parent.id;
  db.prepare("UPDATE parents SET email_verified_at = '2026-01-01T00:00:00Z' WHERE id = ?").run(pid);
  const sid = store.createStudent("Ana", { educational_track: "SREDNJA_SOLA", curriculum_level: "2. letnik VR" }).id;
  db.prepare("UPDATE students SET parent_id = ?, birth_year = ? WHERE id = ?").run(pid, 2010, sid);
  db.prepare("UPDATE parents SET sub_status = ?, sub_plan = 'evklid_1_month', sub_seats = 1, sub_period_end = ?, sub_id = 'sub_a', stripe_customer_id = 'cus_a', trial_ends_at = '2020-01-01T00:00:00Z' WHERE id = ?").run(status, end, pid);
  const s = (iso) => Date.parse(iso) / 1000;
  vrstice.forEach(([a, b, amount], i) => api.paidPeriods.record(pid, { id: `in_${i}`, subscription: "sub_a", currency: "eur", customer_address: { country: "SI" }, lines: { data: [{ amount, period: { start: s(a), end: s(b) } }] } }));
  const out = await api.billing.billingDaily(new Date(NOW), { force: true });
  assert.equal(out.plan_notified, 1, JSON.stringify(out));
  const row = db.prepare("SELECT * FROM plan_changes WHERE parent_id = ?").get(pid);
  assert.equal(row.to_key, "evklid_ss_month");
  return row.effective_at;
}

// Najmanj 30 dni po e-pošti (12. 3.). Napačen datum se v Stripu ne izvede (|konec − effective_at| > 1 dan): druga
// e-pošta in nova cena šele mesec pozneje.
test("AUDIT-256 (pregled): prehod stopnje navzgor pri sidru 31. velja ob pravem podaljšanju (31. 3., ne 28. 3.)", async (t) => {
  const end = "2027-02-28T10:00:00.000Z";
  assert.equal(await prehodCene(t, { end, vrstice: [["2027-01-31T10:00:00Z", end, 999]] }), "2027-03-31T10:00:00.000Z");
});

test("AUDIT-256 (pregled 2): začetek preizkusa ob drugi uri ne določi sidra (sidro 28. → 28. 3., ne 30. 3.)", async (t) => {
  const end = "2027-02-28T10:00:00.000Z"; // preizkus 30. 1. 09.00 – 28. 2. 10.00, Stripe sidro 28. 2. 10.00
  assert.equal(await prehodCene(t, { end, vrstice: [["2027-01-30T09:00:00Z", end, 0]] }), "2027-03-28T10:00:00.000Z");
});

test("AUDIT-256 (pregled 2): obnovitev 28. 2. še ni plačana (past_due) → sidro iz konca prejšnjega obdobja 31. 1.", async (t) => {
  const end = "2027-02-28T10:00:00.000Z";
  assert.equal(await prehodCene(t, { end, status: "past_due", vrstice: [["2026-12-31T10:00:00Z", "2027-01-31T10:00:00Z", 999]] }), "2027-03-31T10:00:00.000Z");
});
