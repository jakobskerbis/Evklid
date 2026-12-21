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

test("AUDIT-256 (pregled): prehod stopnje navzgor pri sidru 31. velja ob pravem podaljšanju (31. 3.), da se cena v Stripu zamenja", async (t) => {
  const NOW = Date.parse("2027-02-10T09:00:00Z");
  t.mock.timers.enable({ apis: ["Date"], now: NOW });
  const store = openDb(":memory:");
  const mails = [];
  const fetchFn = async (url, init = {}) => {
    if (new URL(url).host === "api.resend.com") mails.push(JSON.parse(init.body));
    return { ok: true, status: 200, json: async () => ({ id: "x", data: [] }) };
  };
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
  const end = "2027-02-28T10:00:00.000Z"; // obdobje 31. 1. – 28. 2. (sidro 31.)
  db.prepare("UPDATE parents SET sub_status = 'active', sub_plan = 'evklid_1_month', sub_seats = 1, sub_period_end = ?, sub_id = 'sub_a', stripe_customer_id = 'cus_a', trial_ends_at = '2020-01-01T00:00:00Z' WHERE id = ?").run(end, pid);
  const s = (iso) => Date.parse(iso) / 1000;
  api.paidPeriods.record(pid, { id: "in_a", subscription: "sub_a", currency: "eur", customer_address: { country: "SI" }, lines: { data: [{ amount: 999, period: { start: s("2027-01-31T10:00:00Z"), end: s(end) } }] } });
  const out = await api.billing.billingDaily(new Date(NOW), { force: true });
  assert.equal(out.plan_notified, 1, JSON.stringify(out));
  const row = db.prepare("SELECT * FROM plan_changes WHERE parent_id = ?").get(pid);
  assert.equal(row.to_key, "evklid_ss_month");
  // Najmanj 30 dni po e-pošti (12. 3.): Stripe podaljša 28. 2. in 31. 3.; na f3e9f637 28. 3., ki ga ni, zato se cena ne
  // bi zamenjala (|konec − effective_at| > 1 dan) in bi sledila druga e-pošta in poznejša nova cena.
  assert.equal(row.effective_at, "2027-03-31T10:00:00.000Z");
});
