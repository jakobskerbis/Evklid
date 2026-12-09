// AUDIT-143 (j 1. 12. 2026 »Seznam = polno članstvo«): potrjen naslov na seznamu EVKLID_PILOT_EMAILS je član pilota
// povsod, ne le pri meji inštruktorja: uvodno obvestilo, »Pomagaj izboljšati Evklid«, preizkus znanja, mnenje,
// prijava napake, vprašanje o plačilu, fotografije in poročilo skrbnika. pilotMember presodi račun z istim pravilom
// kot meja pilota (server/accounts/pilot-meja.js isPilotAccount), tudi s koncem pilota.
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { pilotMember, pilotTasksReport, dropFormerPhotos } from "../../server/pilot/pilot-naloge.js";
import { isPilotParent, isPilotAccount } from "../../server/accounts/pilot-meja.js";

const quiet = { error() {}, warn() {}, info() {}, log() {} };
const day = (d) => new Date(Date.now() + d * 86400000).toISOString().slice(0, 10);
const fetchFn = async () => ({ ok: true, status: 200, json: async () => ({ id: "e" }) });

async function withServer(env, fn) {
  const prev = {};
  for (const [k, v] of Object.entries(env)) {
    prev[k] = process.env[k];
    process.env[k] = v;
  }
  const store = openDb(":memory:");
  const app = createApp(store, { accounts: true, scheduler: false, resendKey: "re_x", fetchFn, log: quiet });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const client = () => {
    const jar = {};
    return async (path, o = {}) => {
      const res = await fetch(base + path, {
        method: o.method || "GET",
        headers: { "Content-Type": "application/json", cookie: Object.entries(jar).map(([k, v]) => `${k}=${v}`).join("; "), ...o.headers },
        body: o.body ? JSON.stringify(o.body) : undefined,
      });
      for (const c of res.headers.getSetCookie()) {
        const [kv] = c.split(";");
        const i = kv.indexOf("=");
        jar[kv.slice(0, i)] = kv.slice(i + 1);
      }
      return { status: res.status, body: await res.json().catch(() => null) };
    };
  };
  try {
    await fn({ store, client });
  } finally {
    server.close();
    for (const [k, v] of Object.entries(prev)) v === undefined ? delete process.env[k] : (process.env[k] = v);
  }
}

// Polnoleten imetnik z lastnim profilom (»Zame«); verified: potrjen e-naslov.
async function account(client, store, email, { verified = true } = {}) {
  const call = client();
  const r = await call("/api/auth/register", { method: "POST", body: { email, password: "geslo1234", accept_privacy: true, country: "SI", birth_date: "1990-01-15" } });
  assert.equal(r.status, 201, JSON.stringify(r.body));
  if (verified) store.db.prepare("UPDATE parents SET email_verified_at = datetime('now') WHERE email = ?").run(email);
  const s = await call("/api/students", { method: "POST", body: { name: "Maja", self: true, consent: true } });
  assert.equal(s.status, 201, JSON.stringify(s.body));
  const parent = store.db.prepare("SELECT * FROM parents WHERE email = ?").get(email);
  return { call, sid: s.body.id, parent: () => store.db.prepare("SELECT * FROM parents WHERE id = ?").get(parent.id) };
}

// Vsi klicatelji pilotMember, kot jih vidi član (API) in skrbnik (poročilo, čiščenje fotografij).
async function memberEverywhere(store, a) {
  const st = (await a.call(`/api/students/${a.sid}/pilot`)).body;
  const quiz = await a.call(`/api/students/${a.sid}/pilot/quiz`, { method: "POST", body: { phase: "pre" } });
  const seen = await a.call(`/api/students/${a.sid}/pilot/seen`, { method: "POST", body: { what: "intro" } });
  const opinion = (await a.call(`/api/students/${a.sid}/pilot/mnenje`)).body;
  // Z naslovom od zunaj (kot telefon prek Cloudflara), sicer je zahteva z 127.0.0.1 skrbniška (isLocalRequest).
  const bug = await a.call(`/api/students/${a.sid}/bug`, { method: "POST", body: { note: "Gumb ne deluje." }, headers: { "X-Forwarded-For": "203.0.113.7" } });
  const acc = (await a.call("/api/account")).body;
  return {
    pilotMember: pilotMember(store.db, a.sid),
    state: st.member,
    intro: st.intro,
    quiz: quiz.status,
    seen: seen.status,
    opinion: opinion?.member,
    bug: bug.status,
    summary: acc.children.find((c) => c.id === a.sid)?.pilot?.member,
    wtp: acc.pilot_wtp !== null,
  };
}

test("AUDIT-143: potrjen naslov s seznama je član v vseh klicateljih pilotMember; po koncu pilota ni", async () => {
  await withServer({ EVKLID_PILOT_EMAILS: "seznam@primer.si", EVKLID_PILOT_DO: day(10), EVKLID_VABILA: "" }, async ({ store, client }) => {
    const a = await account(client, store, "seznam@primer.si");
    assert.equal(a.parent().pilot_at, null, "samo seznam: brez kode in brez skrbnikovega »Dodaj«");
    assert.equal(isPilotParent(a.parent()), true, "meja inštruktorja ga že šteje (pred popravkom edino mesto)");
    assert.equal(isPilotAccount(a.parent()), true);

    const on = await memberEverywhere(store, a);
    assert.equal(on.pilotMember, "account");
    assert.equal(on.state, true, "»Pomagaj izboljšati Evklid« (GET pilot)");
    assert.equal(on.intro, true, "uvodno obvestilo ob prvi prijavi");
    assert.equal(on.quiz, 200, "preizkus znanja");
    assert.equal(on.seen, 200);
    assert.equal(on.opinion, true, "»Povej mnenje«");
    assert.notEqual(on.bug, 403, "prijava napake iz klepeta (isPilot)");
    assert.equal(on.summary, true, "Račun: profil v pilotu (pilotSummary)");
    assert.equal(on.wtp, true, "Račun: vprašanje o plačilu (wtpState)");
    assert.equal(pilotTasksReport(store.db).members, 1, "poročilo skrbnika šteje člana");

    // Fotografija člana s seznama ostane pri dnevnem čiščenju bivših članov.
    const scan = Number(store.db.prepare("INSERT INTO pilot_scans (student_id, cond, ok) VALUES (?, 'light', 1)").run(a.sid).lastInsertRowid);
    store.db.prepare("INSERT INTO pilot_photos (scan_id, student_id, image, consent) VALUES (?, ?, 'x', '{}')").run(scan, a.sid);
    assert.equal(dropFormerPhotos(store.db), 0, "član: fotografija ostane");

    // Konec pilota (isto pravilo kot meja): nikjer več član, fotografija gre ob čiščenju.
    process.env.EVKLID_PILOT_DO = day(-1);
    assert.equal(isPilotParent(a.parent()), false);
    const off = await memberEverywhere(store, a);
    assert.deepEqual(
      { ...off, quiz: off.quiz === 403, seen: off.seen === 403, bug: off.bug === 403 },
      { pilotMember: null, state: false, intro: undefined, quiz: true, seen: true, opinion: false, bug: true, summary: false, wtp: false },
    );
    assert.equal(pilotTasksReport(store.db).members, 0);
    assert.equal(dropFormerPhotos(store.db), 1, "po koncu pilota se fotografija izbriše (soglasje velja za pilot)");
  });
});

test("AUDIT-143: brez potrjenega naslova seznam ne velja; skrbnikov »Dodaj« ostane član do konca pilota", async () => {
  await withServer({ EVKLID_PILOT_EMAILS: "nepotrjen@primer.si", EVKLID_PILOT_DO: day(10), EVKLID_VABILA: "" }, async ({ store, client }) => {
    const n = await account(client, store, "nepotrjen@primer.si", { verified: false });
    assert.equal(pilotMember(store.db, n.sid), null, "nepotrjen naslov s seznama: kdorkoli bi se registriral s tujim naslovom");
    assert.equal((await n.call(`/api/students/${n.sid}/pilot`)).body.member, false);

    // Skrbnik doda račun (pilot_at), ki ni na seznamu: član za naloge kot doslej, meje pilota nima.
    const d = await account(client, store, "dodan@primer.si");
    store.db.prepare("UPDATE parents SET pilot_at = datetime('now') WHERE email = 'dodan@primer.si'").run();
    assert.equal(pilotMember(store.db, d.sid), "account");
    assert.equal(isPilotParent(d.parent()), false, "»Dodaj« ne da meje plačanega paketa");
    process.env.EVKLID_PILOT_DO = day(-1);
    assert.equal(pilotMember(store.db, d.sid), null, "po koncu pilota tudi dodan račun ni več član");
  });
});
