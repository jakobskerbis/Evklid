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
