// Predprijava na naročnino (server/accounts/predprijava.js, j 2026-11-27 »Da, po 2. 12.«): ponudi se samo polnoletnemu
// imetniku z znano starostjo, ki ni gost, ni v pilotu in ne plačuje, dokler prava plačila niso odprta; shrani se samo
// čas izbire; skrbnik vidi samo skupno število; izvoz računa jo vsebuje.
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { growthReport } from "../../server/pilot/rast.js";
import { paymentsOpen, predprijavaOffered, predprijavaCount } from "../../server/accounts/predprijava.js";

const YEAR = new Date().getFullYear();
const quiet = { error() {}, warn() {}, info() {}, log() {} };

// Okolje za čas fn (tudi asinhrone: obnovi se šele, ko se obljuba izpolni).
async function withEnv(env, fn) {
  const prej = Object.fromEntries(Object.keys(env).map((k) => [k, process.env[k]]));
  const nastavi = (e) => {
    for (const [k, v] of Object.entries(e)) if (v === undefined) delete process.env[k];
    else process.env[k] = v;
  };
  nastavi(env);
  try {
    return await fn();
  } finally {
    nastavi(prej);
  }
}

test("paymentsOpen: samo pravi ključ Stripa in objavljeni pogoji", async () => {
  const live = { enabled: true, testMode: false };
  await withEnv({ EVKLID_POGOJI_OBJAVLJENI: "1" }, () => {
    assert.equal(paymentsOpen(live), true);
    assert.equal(paymentsOpen({ enabled: true, testMode: true }), false, "testni ključ");
    assert.equal(paymentsOpen({ enabled: false, testMode: false }), false, "brez ključa");
    assert.equal(paymentsOpen(null), false);
  });
  await withEnv({ EVKLID_POGOJI_OBJAVLJENI: undefined }, () => assert.equal(paymentsOpen(live), false, "pogoji v pripravi"));
});

test("predprijavaOffered: polnoleten imetnik z znano starostjo, ne gost, ne pilot, ne plačnik", async () => {
  const stripe = { enabled: false };
  const p = { id: 1, birth_date: "1985-04-12", email_verified_at: "2026-12-01T10:00:00Z" };
  const ctx = { stripe, minor: false, pilot: false, paid: false };
  assert.equal(predprijavaOffered(p, ctx), true);
  assert.equal(predprijavaOffered(null, ctx), false);
  assert.equal(predprijavaOffered({ ...p, is_guest: 1 }, ctx), false, "gost");
  assert.equal(predprijavaOffered({ ...p, birth_date: null }, ctx), false, "starost ni znana");
  assert.equal(predprijavaOffered({ ...p, email_verified_at: null }, ctx), false, "nepotrjen e-naslov");
  assert.equal(predprijavaOffered(p, { ...ctx, minor: true }), false, "mladoleten");
  assert.equal(predprijavaOffered(p, { ...ctx, pilot: true }), false, "pilot ali lastnik");
  assert.equal(predprijavaOffered(p, { ...ctx, paid: true }), false, "že plačuje");
  await withEnv({ EVKLID_POGOJI_OBJAVLJENI: "1" }, () =>
    assert.equal(predprijavaOffered(p, { ...ctx, stripe: { enabled: true, testMode: false } }), false, "plačila odprta"),
  );
});

async function withServer(opts, fn) {
  const store = openDb(":memory:");
  const app = createApp(store, { accounts: true, scheduler: false, log: quiet, ...opts });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const client = () => {
    const jar = {};
    return async (path, o = {}) => {
      const res = await fetch(base + path, { method: o.method || "GET", redirect: "manual", headers: { "Content-Type": "application/json", cookie: Object.entries(jar).map(([k, v]) => `${k}=${v}`).join("; ") }, body: o.body ? JSON.stringify(o.body) : undefined });
      for (const c of res.headers.getSetCookie()) {
        const [kv] = c.split(";");
        jar[kv.slice(0, kv.indexOf("="))] = kv.slice(kv.indexOf("=") + 1);
      }
      const type = res.headers.get("content-type") || "";
      return { status: res.status, body: type.includes("json") ? await res.json() : await res.text() };
    };
  };
  const signup = async (email, birth_date = "1985-04-12", verify = true) => {
    const c = client();
    const r = await c("/api/auth/register", { method: "POST", body: { email, password: "geslo1234", accept_privacy: true, birth_date } });
    assert.equal(r.status, 201, JSON.stringify(r.body));
    const u = new URL(r.body.dev_verify_url);
    if (verify) await c(u.pathname + u.search);
    return c;
  };
  try {
    await fn({ signup, store });
  } finally {
    server.close();
    store.db.close();
  }
}

test("predprijava: vklop, izklop, mladoleten 409, število za skrbnika, izvoz", async () => {
  await withServer({}, async ({ signup, store }) => {
    const c = await signup("starš@primer.si");
    let acc = (await c("/api/account")).body;
    assert.deepEqual(acc.predprijava, { on: false });

    let r = await c("/api/account", { method: "PUT", body: { predprijava: true } });
    assert.equal(r.status, 200, JSON.stringify(r.body));
    assert.deepEqual(r.body.predprijava, { on: true });
    const at = store.db.prepare("SELECT predprijava_at FROM parents WHERE email = ?").get("starš@primer.si").predprijava_at;
    assert.match(at, /^\d{4}-\d\d-\d\dT/);
    // Ponoven vklop ohrani prvi čas.
    await c("/api/account", { method: "PUT", body: { predprijava: true } });
    assert.equal(store.db.prepare("SELECT predprijava_at FROM parents WHERE email = ?").get("starš@primer.si").predprijava_at, at);

    // Skrbnik vidi samo skupno število (lijak računov v poročilu rasti).
    assert.equal(predprijavaCount(store.db), 1);
    assert.equal(predprijavaCount(store.db, { adminEmails: ["STARŠ@primer.si"] }), 0, "skrbnik se ne šteje");
    assert.equal(growthReport(store.db, { days: 30 }).funnel.preregistered, 1);

    // Izvoz računa vsebuje izbiro (GDPR čl. 15).
    const ex = await c("/api/account/export", { method: "POST", body: { password: "geslo1234" } });
    assert.equal(ex.status, 200, JSON.stringify(ex.body).slice(0, 200));
    assert.equal(ex.body.parent.predprijava_at, at);

    r = await c("/api/account", { method: "PUT", body: { predprijava: false } });
    assert.deepEqual(r.body.predprijava, { on: false });
    assert.equal(store.db.prepare("SELECT predprijava_at FROM parents WHERE email = ?").get("starš@primer.si").predprijava_at, null);
    assert.equal(predprijavaCount(store.db), 0);

    // Mladoleten imetnik (16 let): ni ponujeno, strežnik zavrne.
    const m = await signup("dijak@primer.si", `${YEAR - 16}-03-01`);
    assert.equal((await m("/api/account")).body.predprijava, null);
    r = await m("/api/account", { method: "PUT", body: { predprijava: true } });
    assert.equal(r.status, 409);
    assert.equal(predprijavaCount(store.db), 0);
    // Nepotrjen e-naslov: ni ponujeno (obvestilo bi šlo na morda tuj naslov).
    const n = await signup("nepotrjen@primer.si", "1985-04-12", false);
    assert.equal((await n("/api/account")).body.predprijava, null);
    assert.equal((await n("/api/account", { method: "PUT", body: { predprijava: true } })).status, 409);
    // Skrbnik (is_admin) se ne šteje.
    await c("/api/account", { method: "PUT", body: { predprijava: true } });
    store.db.prepare("UPDATE parents SET is_admin = 1 WHERE email = ?").run("starš@primer.si");
    assert.equal(predprijavaCount(store.db), 0);
    store.db.prepare("UPDATE parents SET is_admin = 0 WHERE email = ?").run("starš@primer.si");
    await c("/api/account", { method: "PUT", body: { predprijava: false } });
    // Neveljavna vrednost ni vklop.
    r = await c("/api/account", { method: "PUT", body: { predprijava: "da" } });
    assert.equal(r.status, 200);
    assert.deepEqual(r.body.predprijava, { on: false });

    // Preklic deluje vedno (GDPR čl. 7(3)): tudi ko ponudbe ni več (npr. račun postane plačnik), izbira ostane vidna.
    await c("/api/account", { method: "PUT", body: { predprijava: true } });
    store.db.prepare("UPDATE parents SET sub_status = 'active' WHERE email = ?").run("starš@primer.si");
    assert.deepEqual((await c("/api/account")).body.predprijava, { on: true });
    r = await c("/api/account", { method: "PUT", body: { predprijava: false } });
    assert.equal(r.status, 200);
    assert.equal(r.body.predprijava, null, "po preklicu se plačniku ne ponudi več");
    assert.equal((await c("/api/account", { method: "PUT", body: { predprijava: true } })).status, 409);
  });
});

test("predprijavaCount: baza brez stolpca vrne 0", () => {
  const store = openDb(":memory:");
  try {
    assert.equal(predprijavaCount(store.db), 0);
  } finally {
    store.db.close();
  }
});

test("predprijava: ni ponujena, ko so prava plačila odprta", async () => {
  await withEnv({ EVKLID_POGOJI_OBJAVLJENI: "1" }, () =>
    withServer({ stripeKey: "sk_live_x", fetchFn: async () => ({ ok: true, status: 200, json: async () => ({ data: [] }) }) }, async ({ signup }) => {
      const c = await signup("odprto@primer.si");
      assert.equal((await c("/api/account")).body.predprijava, null);
      assert.equal((await c("/api/account", { method: "PUT", body: { predprijava: true } })).status, 409);
    }),
  );
});
