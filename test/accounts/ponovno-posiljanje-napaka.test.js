// AUDIT-196: »Pošlji znova« (POST /api/auth/resend-verification) sporoči uspeh samo, ko ponudnik (Resend) sporočilo
// sprejme. Ob zavrnitvi zaradi kvote (429 verify.mailQuota) ali napaki ponudnika (503 verify.mailDown) ostane prejšnja
// povezava veljavna; po uspehu jo nova zamenja (kot prej). Meja pošiljanja (#747, 3 na 15 min) šteje tudi neuspele poskuse.
// Sintetična integracija: pravi createApp, baza v pomnilniku, nadomestni fetch za api.resend.com.
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";

const LINK = /\/api\/auth\/verify\?token=[\w-]+/;

async function withServer({ env = {}, resendKey = "re_x" } = {}, fn) {
  const prev = {};
  for (const [k, v] of Object.entries(env)) {
    prev[k] = process.env[k];
    process.env[k] = v;
  }
  const store = openDb(":memory:");
  const mails = [];
  const state = { mode: "ok", calls: 0, gates: [] }; // gates: obljube, ki zadržijo naslednje klice ponudnika
  const fetchFn = async (url, init = {}) => {
    if (new URL(url).host === "api.resend.com") {
      state.calls++;
      const gate = state.gates.shift();
      if (gate) await gate;
      if (state.mode === "p503") return { ok: false, status: 503, json: async () => ({ name: "internal_server_error", message: "down" }) };
      if (state.mode === "p429quota") return { ok: false, status: 429, json: async () => ({ name: "daily_quota_exceeded", message: "quota" }) };
      mails.push(JSON.parse(init.body));
    }
    return { ok: true, status: 200, json: async () => ({ id: "x" }) };
  };
  const app = createApp(store, { accounts: true, scheduler: false, resendKey, fetchFn, mailLog: () => {}, log: { error() {}, info() {}, warn() {} } });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const jar = {};
  const call = async (p, opts = {}) => {
    const res = await fetch(base + p, {
      method: opts.method || "GET",
      redirect: "manual",
      // Ne lokalna zahteva: meja pošiljanja velja (lokalni razvoj jo preskoči).
      headers: { "Content-Type": "application/json", ...(opts.local ? {} : { "x-forwarded-for": "203.0.113.96" }), cookie: Object.entries(jar).map(([k, v]) => `${k}=${v}`).join("; ") },
      body: opts.body ? JSON.stringify(opts.body) : undefined,
    });
    for (const c of res.headers.getSetCookie()) {
      const [kv] = c.split(";");
      const i = kv.indexOf("=");
      jar[kv.slice(0, i)] = kv.slice(i + 1);
    }
    const type = res.headers.get("content-type") || "";
    return { status: res.status, headers: res.headers, loc: res.headers.get("location"), body: type.includes("json") ? await res.json() : "" };
  };
  const email = "znova196@primer.si";
  const reg = await call("/api/auth/register", { method: "POST", local: !resendKey, body: { email, password: "geslo1234", accept_privacy: true, birth_date: "1990-01-01" } });
  assert.equal(reg.status, 201, JSON.stringify(reg.body));
  const hash = () => store.db.prepare("SELECT verify_token_hash FROM parents WHERE email = ?").get(email).verify_token_hash;
  const oldLink = resendKey ? LINK.exec(mails.at(-1).text)[0] : null;
  const resend = (opts = {}) => call("/api/auth/resend-verification", { method: "POST", ...opts });
  const verified = () => !!store.db.prepare("SELECT email_verified_at FROM parents WHERE email = ?").get(email).email_verified_at;
  try {
    await fn({ call, resend, state, mails, hash, oldLink, verified, store });
  } finally {
    server.close();
    for (const [k, v] of Object.entries(prev)) v === undefined ? delete process.env[k] : (process.env[k] = v);
  }
}

test("AUDIT-196: napaka ponudnika (503) – odgovor 503 verify.mailDown, prejšnja povezava še potrdi", async () => {
  await withServer({}, async ({ call, resend, state, mails, hash, oldLink, verified }) => {
    const h0 = hash();
    const n = mails.length;
    state.mode = "p503";
    const r = await resend();
    assert.equal(r.status, 503, JSON.stringify(r.body));
    assert.equal(r.body.code, "verify.mailDown");
    assert.equal(r.body.ok, undefined, "ni uspeha");
    assert.equal(r.body.retry_after, 60);
    assert.equal(r.headers.get("retry-after"), "60");
    assert.match(r.body.error, /^Pošiljanje e-pošte trenutno ne deluje\. Nove povezave nismo poslali, zato prejšnja še velja/);
    assert.equal(state.calls, 2, "registracija + en poskus pri ponudniku");
    assert.equal(mails.length, n, "ponudnik ni sprejel novega sporočila");
    assert.equal(hash(), h0, "žeton ni zamenjan");
    const v = await call(oldLink);
    assert.equal(v.loc, "/?verified=1");
    assert.ok(verified());
  });
});

test("AUDIT-196: kvota pri ponudniku (Resend 429 daily_quota_exceeded) – odgovor 429 verify.mailQuota, prejšnja povezava še potrdi", async () => {
  await withServer({}, async ({ call, resend, state, mails, hash, oldLink, verified }) => {
    const h0 = hash();
    const n = mails.length;
    state.mode = "p429quota";
    const r = await resend();
    assert.equal(r.status, 429, JSON.stringify(r.body));
    assert.equal(r.body.code, "verify.mailQuota");
    assert.ok(r.body.retry_after > 0 && r.body.retry_after <= 86400, String(r.body.retry_after));
    assert.equal(r.headers.get("retry-after"), String(r.body.retry_after));
    assert.equal(r.body.params.h, Math.ceil(r.body.retry_after / 3600));
    assert.match(r.body.error, new RegExp(`^Dosežena je meja pošiljanja e-pošte\\..*Poskusi znova čez ${r.body.params.h} h\\.$`));
    assert.equal(mails.length, n);
    assert.equal(hash(), h0, "žeton ni zamenjan");
    assert.equal((await call(oldLink)).loc, "/?verified=1");
    assert.ok(verified());
  });
});

test("AUDIT-196: lastna kvota pošte (EVKLID_POSTA_DNEVNO) – 429 verify.mailQuota brez klica ponudnika, prejšnja povezava še potrdi", async () => {
  await withServer({ env: { EVKLID_POSTA_DNEVNO: "1" } }, async ({ call, resend, state, mails, hash, oldLink }) => {
    const h0 = hash();
    const r = await resend();
    assert.equal(r.status, 429, JSON.stringify(r.body));
    assert.equal(r.body.code, "verify.mailQuota");
    assert.equal(state.calls, 1, "samo registracija");
    assert.equal(mails.length, 1);
    assert.equal(hash(), h0);
    assert.equal((await call(oldLink)).loc, "/?verified=1");
  });
});

test("AUDIT-196: uspeh – 200 {ok:true}, ponudnik sprejme eno sporočilo, stara povezava ne velja več, nova potrdi", async () => {
  await withServer({}, async ({ call, resend, mails, hash, oldLink }) => {
    const h0 = hash();
    const r = await resend();
    assert.equal(r.status, 200);
    assert.deepEqual(r.body, { ok: true });
    assert.equal(mails.length, 2);
    assert.notEqual(hash(), h0, "nov žeton");
    const newLink = LINK.exec(mails.at(-1).text)[0];
    assert.notEqual(newLink, oldLink);
    assert.equal((await call(oldLink)).loc, "/?verified=0", "stara povezava ne velja (kot prej)");
    assert.equal((await call(newLink)).loc, "/?verified=1");
  });
});

test("AUDIT-196: po napaki gumb deluje – ponovni poskus uspe; neuspeli poskusi štejejo v mejo 3 na 15 min", async () => {
  await withServer({}, async ({ call, resend, state, mails, oldLink }) => {
    state.mode = "p503";
    assert.equal((await resend()).status, 503);
    assert.equal((await resend()).status, 503);
    state.mode = "ok";
    const r = await resend();
    assert.equal(r.status, 200);
    assert.equal(mails.length, 2, "registracija + uspešno ponovno pošiljanje");
    const blocked = await resend();
    assert.equal(blocked.status, 429, "meja #747 šteje tudi neuspele poskuse");
    assert.equal(blocked.body.code, undefined, "sporočilo meje na račun, ne kvote pošte");
    // Meja šteje tudi neuspela pošiljanja: besedilo ne trdi, da je sporočilo prišlo.
    assert.match(blocked.body.error, /^Za povezavo je bilo v kratkem že več zahtev\. Če je sporočilo prišlo, ga poišči v e-pošti/);
    assert.equal(state.calls, 4, "četrti klic ne gre do ponudnika");
    assert.equal((await call(oldLink)).loc, "/?verified=0");
    assert.equal((await call(LINK.exec(mails.at(-1).text)[0])).loc, "/?verified=1");
  });
});

test("AUDIT-196: lokalni razvoj brez ključa Resend – »poslano« z dev_verify_url, nova povezava potrdi", async () => {
  await withServer({ resendKey: "" }, async ({ call, resend, state }) => {
    const r = await resend({ local: true });
    assert.equal(r.status, 200, JSON.stringify(r.body));
    assert.equal(r.body.ok, true);
    assert.match(r.body.dev_verify_url, LINK);
    assert.equal(state.calls, 0);
    assert.equal((await call(LINK.exec(r.body.dev_verify_url)[0], { local: true })).loc, "/?verified=1");
    // Že potrjen: »že potrjeno« brez pošiljanja.
    assert.deepEqual((await resend({ local: true })).body, { ok: true, verified: true });
  });
});

test("AUDIT-196: mesečna kvota – nad 48 h čas v dneh (verify.mailQuotaDays), sicer v urah", async () => {
  await withServer({ env: { EVKLID_POSTA_MESECNO: "1" } }, async ({ resend, state }) => {
    const r = await resend();
    assert.equal(r.status, 429, JSON.stringify(r.body));
    assert.equal(state.calls, 1, "samo registracija");
    const h = Math.ceil(r.body.retry_after / 3600);
    const d = new Date();
    assert.ok(Math.abs(Date.now() + r.body.retry_after * 1000 - Date.UTC(d.getUTCFullYear(), d.getUTCMonth() + 1, 1)) < 5000, "do začetka naslednjega meseca UTC");
    if (h > 48) {
      assert.equal(r.body.code, "verify.mailQuotaDays");
      assert.equal(r.body.params.d, Math.ceil(r.body.retry_after / 86400));
      assert.ok(r.body.params.d >= 3);
      assert.match(r.body.error, new RegExp(`Poskusi znova čez ${r.body.params.d} dni\\.$`));
    } else {
      assert.equal(r.body.code, "verify.mailQuota");
      assert.equal(r.body.params.h, h);
    }
  });
});

test("AUDIT-196: dve hkratni ponovni pošiljanji – obe 200, velja povezava iz zadnjega sprejetega sporočila", async () => {
  await withServer({}, async ({ call, resend, state, mails, oldLink }) => {
    let pusti;
    state.gates.push(new Promise((r) => (pusti = r))); // prvo pošiljanje (A) čaka, dokler drugo (B) ne konča
    const a = resend();
    while (state.calls < 2) await new Promise((r) => setTimeout(r, 5));
    const b = await resend();
    assert.equal(b.status, 200, JSON.stringify(b.body));
    const linkB = LINK.exec(mails.at(-1).text)[0];
    pusti();
    const ra = await a;
    assert.equal(ra.status, 200, JSON.stringify(ra.body));
    assert.deepEqual(ra.body, { ok: true });
    assert.equal(mails.length, 3, "registracija + B + A");
    const linkA = LINK.exec(mails.at(-1).text)[0];
    assert.notEqual(linkA, linkB);
    assert.equal((await call(oldLink)).loc, "/?verified=0");
    assert.equal((await call(linkB)).loc, "/?verified=0", "starejše sporočilo ne velja");
    assert.equal((await call(linkA)).loc, "/?verified=1", "zadnje sprejeto sporočilo potrdi");
  });
});

test("AUDIT-196: e-naslov potrjen med pošiljanjem – odgovor »že potrjeno«, žeton se ne vrne", async () => {
  await withServer({}, async ({ call, resend, state, hash, oldLink, verified }) => {
    let pusti;
    state.gates.push(new Promise((r) => (pusti = r)));
    const a = resend();
    while (state.calls < 2) await new Promise((r) => setTimeout(r, 5));
    assert.equal((await call(oldLink)).loc, "/?verified=1");
    assert.equal(hash(), null);
    pusti();
    const r = await a;
    assert.deepEqual(r.body, { ok: true, verified: true });
    assert.ok(verified());
    assert.equal(hash(), null, "potrditev je žeton počistila; pošiljanje ga ne obnovi");
  });
});
