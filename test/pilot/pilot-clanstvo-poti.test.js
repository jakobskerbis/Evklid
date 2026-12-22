// AUDIT-250: zgodovino članstva v pilotu (server/pilot/pilot-clanstvo.js) pišejo prave poti: porabljena koda vabila
// (accounts/poti-prijava.js), skrbnikov »Dodaj«/»Odstrani« (pilot-naloge.js) in uskladitev ob zagonu (purgePilotKv v
// accounts/meje-racuna.js) za člana samo s seznama EVKLID_PILOT_EMAILS.
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";

const CODE = "Gim-Ana-7q2k";
const day = (d) => new Date(Date.now() + d * 86400000).toISOString().slice(0, 10);
const ENV = { EVKLID_VABILA: CODE.toLowerCase(), EVKLID_PILOT_DO: day(30), EVKLID_PILOT_EMAILS: "", EVKLID_ADMIN_EMAILS: "skrbnik@primer.si", EVKLID_PILOT_VSI: "" };
const born = (age) => `${new Date().getUTCFullYear() - age - 1}-03-01`;
const quiet = { error() {}, info() {}, warn() {} };

async function withServer(fn) {
  const prev = {};
  for (const [k, v] of Object.entries(ENV)) {
    prev[k] = process.env[k];
    process.env[k] = v;
  }
  const store = openDb(":memory:");
  const mails = [];
  const fetchFn = async (url, init = {}) => {
    if (new URL(url).host === "api.resend.com") mails.push(JSON.parse(init.body));
    return { ok: true, status: 200, json: async () => ({ id: "x" }) };
  };
  const opts = { accounts: true, scheduler: false, resendKey: "re_x", fetchFn, log: quiet };
  const server = createApp(store, opts).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const client = () => {
    const jar = {};
    return async (path, o = {}) => {
      const res = await fetch(base + path, {
        method: o.method || "GET",
        redirect: "manual",
        headers: { "Content-Type": "application/json", cookie: Object.entries(jar).map(([k, v]) => `${k}=${v}`).join("; ") },
        body: o.body ? JSON.stringify(o.body) : undefined,
      });
      for (const c of res.headers.getSetCookie()) {
        const [kv] = c.split(";");
        const i = kv.indexOf("=");
        jar[kv.slice(0, i)] = kv.slice(i + 1);
      }
      const type = res.headers.get("content-type") || "";
      return { status: res.status, body: type.includes("json") ? await res.json() : await res.text() };
    };
  };
  const register = async (call, email, body = {}) => {
    const r = await call("/api/auth/register", { method: "POST", body: { email, password: "geslo1234", accept_privacy: true, country: "SI", birth_date: born(30), ...body } });
    assert.equal(r.status, 201, JSON.stringify(r.body));
  };
  const verify = async (call, email) => {
    const link = /\/api\/auth\/verify\?token=[\w-]+/.exec(mails.filter((m) => m.to[0] === email).at(-1).text)[0];
    assert.equal((await call(link)).status, 302);
  };
  const id = (email) => store.db.prepare("SELECT id FROM parents WHERE email = ?").get(email).id;
  const spans = (email) => store.db.prepare("SELECT od, do FROM pilot_clanstvo WHERE parent_id = ? ORDER BY id").all(id(email)).map((r) => ({ ...r }));
  try {
    await fn({ store, db: store.db, client, register, verify, spans, restart: () => createApp(store, opts) });
  } finally {
    server.close();
    for (const [k, v] of Object.entries(prev)) v === undefined ? delete process.env[k] : (process.env[k] = v);
  }
}

test("AUDIT-250: porabljena koda vabila odpre članstvo; skrbnikov »Odstrani« ga zapre, »Dodaj« odpre novo (brez podvojenega)", async () => {
  await withServer(async ({ db, client, register, verify, spans }) => {
    const ana = client();
    await register(ana, "ana@primer.si", { invite: CODE });
    assert.deepEqual(spans("ana@primer.si"), [], "pred potrditvijo ni članica");
    await verify(ana, "ana@primer.si");
    assert.equal(spans("ana@primer.si").length, 1);
    assert.equal(spans("ana@primer.si")[0].do, null, "koda porabljena: članstvo odprto");

    const admin = client();
    await register(admin, "skrbnik@primer.si");
    db.prepare("UPDATE parents SET is_admin = 1, email_verified_at = datetime('now') WHERE email = 'skrbnik@primer.si'").run();
    const set = async (email, on) => assert.equal((await admin("/api/admin/pilot-naloge/clani", { method: "POST", body: { email, on } })).status, 200);
    await set("ana@primer.si", false);
    assert.ok(spans("ana@primer.si")[0].do, "»Odstrani« zapre");
    await set("ana@primer.si", true);
    await set("ana@primer.si", true);
    assert.equal(spans("ana@primer.si").length, 2, "»Dodaj« odpre novo, drugi »Dodaj« ne podvoji");
    assert.equal(spans("ana@primer.si")[1].do, null);
  });
});

test("AUDIT-250: uskladitev ob zagonu odpre članstvo člana samo s seznama od potrditve e-naslova in ga zapre, ko ga ni več na seznamu", async () => {
  await withServer(async ({ db, client, register, verify, spans, restart }) => {
    const call = client();
    await register(call, "lista@primer.si");
    await verify(call, "lista@primer.si");
    db.prepare("UPDATE parents SET email_verified_at = '2026-11-01T08:00:00.000Z' WHERE email = 'lista@primer.si'").run();
    restart();
    assert.deepEqual(spans("lista@primer.si"), [], "ni na seznamu");
    process.env.EVKLID_PILOT_EMAILS = "lista@primer.si";
    restart(); // ob zagonu purgePilotKv → uskladiClanstvo
    assert.deepEqual(spans("lista@primer.si"), [{ od: "2026-11-01 08:00:00", do: null }]);
    process.env.EVKLID_PILOT_EMAILS = "";
    restart();
    assert.ok(spans("lista@primer.si")[0].do, "odstranjen s seznama: zaprto");
  });
});
