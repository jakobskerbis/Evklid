// AUDIT-135 (j 1. 12. 2026 »Izbriši, a opozori«): novo geslo na nepotrjenem računu (»Pozabljeno geslo« → povezava,
// »Računa nisem ustvaril jaz«) še naprej izbriše profile iz časa pred potrditvijo in shranjeno kodo (#747, #819), a
// zaslon to pove PRED shranjevanjem in ponudi prekinitev. Strežnik pove samo z veljavnim žetonom ({ token, check: true }:
// število profilov in da/ne za kodo, brez imen); brez žetona nič. Opozorilo samo, ko se res kaj izbriše.
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";

const CODE = "Gim-Ana-7q2k";
const quiet = { error() {}, warn() {}, info() {}, log() {} };
const day = (d) => new Date(Date.now() + d * 86400000).toISOString().slice(0, 10);
const ENV = { EVKLID_VABILA: CODE.toLowerCase(), EVKLID_PILOT_DO: day(30), EVKLID_PILOT_EMAILS: "", EVKLID_ADMIN_EMAILS: "" };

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
  const app = createApp(store, { accounts: true, scheduler: false, resendKey: "re_x", fetchFn, log: quiet });
  const server = app.listen(0);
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
  const parent = (email) => store.db.prepare("SELECT * FROM parents WHERE email = ?").get(email);
  const profiles = (email) => store.db.prepare("SELECT COUNT(*) AS n FROM students WHERE parent_id = ?").get(parent(email).id).n;
  // Nepotrjen račun (lahko ga je ustvaril kdo drug) s profilom in/ali kodo vabila.
  const unverified = async (email, { profile = true, invite = true } = {}) => {
    const call = client();
    const r = await call("/api/auth/register", { method: "POST", body: { email, password: "geslo1234", accept_privacy: true, birth_date: "1990-03-04", ...(invite ? { invite: CODE } : {}) } });
    assert.equal(r.status, 201, JSON.stringify(r.body));
    if (profile) assert.equal((await call("/api/students", { method: "POST", body: { name: "Maja", self: true, consent: true } })).status, 201);
    return call;
  };
  const lastLink = (email, re) => {
    const m = mails.filter((x) => x.to[0] === email).map((x) => re.exec(x.text)).filter(Boolean).at(-1);
    return m && m[1];
  };
  const resetToken = async (email) => {
    assert.equal((await client()("/api/auth/forgot", { method: "POST", body: { email } })).status, 200);
    return lastLink(email, /\?reset=([\w-]+)/);
  };
  const verifyToken = (email) => lastLink(email, /\/api\/auth\/verify\?token=([\w-]+)/);
  try {
    await fn({ store, base, client, parent, profiles, unverified, resetToken, verifyToken });
  } finally {
    server.close();
    for (const [k, v] of Object.entries(prev)) v === undefined ? delete process.env[k] : (process.env[k] = v);
  }
}

const check = (call, path, token) => call(path, { method: "POST", body: { token, check: true } });

test("AUDIT-135 strežnik: z veljavnim žetonom samo število profilov in da/ne za kodo; brez žetona nič; preverba nič ne spremeni", async () => {
  await withServer(async ({ client, parent, profiles, unverified, resetToken, verifyToken }) => {
    const anon = client();
    await unverified("ana@primer.si");
    const reset = await resetToken("ana@primer.si");
    const verify = verifyToken("ana@primer.si");
    for (const [path, token] of [["/api/auth/reset", reset], ["/api/auth/verify", verify]]) {
      const r = await check(anon, path, token);
      assert.equal(r.status, 200, `${path} ${JSON.stringify(r.body)}`);
      assert.deepEqual(r.body, { ok: true, drop: { profiles: 1, code: true } }, `${path}: brez imen in e-naslova`);
      // Brez veljavnega žetona: isti odgovor kot doslej, nič o računu.
      for (const bad of ["", "x".repeat(43), `${token}x`]) {
        const b = await check(anon, path, bad);
        assert.equal(b.status, 400, path);
        assert.deepEqual(Object.keys(b.body), ["error"], `${path}: samo napaka`);
      }
    }
    // Preverba ne izbriše ničesar in ne porabi žetonov.
    assert.equal(profiles("ana@primer.si"), 1);
    assert.ok(parent("ana@primer.si").pilot_invite_hash);
    assert.equal(parent("ana@primer.si").email_verified_at, null);
    // Samo profil, samo koda, nič.
    await unverified("profil@primer.si", { invite: false });
    assert.deepEqual((await check(anon, "/api/auth/reset", await resetToken("profil@primer.si"))).body.drop, { profiles: 1, code: false });
    await unverified("koda@primer.si", { profile: false });
    assert.deepEqual((await check(anon, "/api/auth/reset", await resetToken("koda@primer.si"))).body.drop, { profiles: 0, code: true });
    await unverified("prazen@primer.si", { profile: false, invite: false });
    assert.equal((await check(anon, "/api/auth/reset", await resetToken("prazen@primer.si"))).body.drop, null, "nič za izbris: brez opozorila");
    assert.equal((await check(anon, "/api/auth/verify", verifyToken("prazen@primer.si"))).body.drop, null);

    // Pravilo izbrisa ostane: novo geslo z istim žetonom (preverba ga ni porabila) izbriše profil in kodo.
    const r = await anon("/api/auth/reset", { method: "POST", body: { token: reset, password: "novogeslo1" } });
    assert.equal(r.status, 200);
    assert.equal(profiles("ana@primer.si"), 0);
    assert.equal(parent("ana@primer.si").pilot_invite_hash, null);
    // Potrjen račun: ni opozorila (nič se ne izbriše), tudi s profilom.
    const after = await resetToken("ana@primer.si");
    assert.equal((await check(anon, "/api/auth/reset", after)).body.drop, null);
  });
});

// ---------- brskalnik ----------
const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
const ui = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 180000 };
test.after(() => chromium?.close());

const phone = () => chromium.newContext({ viewport: { width: 360, height: 740 }, isMobile: true, hasTouch: true, locale: "sl-SI", serviceWorkers: "block" });

test("AUDIT-135 brskalnik: »Novo geslo« na nepotrjenem računu opozori in ponudi preklic; po preklicu ostane vse", ui, async () => {
  await withServer(async ({ base, client, parent, profiles, unverified, resetToken }) => {
    await unverified("ana@primer.si");
    const token = await resetToken("ana@primer.si");
    const ctx = await phone();
    try {
      const p = await ctx.newPage();
      const napake = [];
      p.on("pageerror", (e) => napake.push(e.message));
      await p.goto(`${base}/?reset=${token}`);
      await p.waitForSelector("#reset-loss:not([hidden])");
      const warn = await p.locator("#reset-loss").innerText();
      assert.match(warn, /še ni potrjen/);
      assert.match(warn, /Ko shraniš novo geslo, izbrišemo:/);
      assert.match(warn, /1 profil z vsem napredkom/);
      assert.match(warn, /shranjeno kodo \(vabilo v pilot ali aktivacijsko kodo\)/);
      assert.doesNotMatch(warn, /Maja/, "brez imen profilov");
      assert.equal((await p.locator('#auth-form button[type="submit"]').innerText()).trim(), "Izbriši in shrani geslo");
      assert.ok(await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth), "brez vodoravnega drsenja");
      // Preklic: na prijavo, nič se ne spremeni (profil, koda, staro geslo).
      await p.fill('input[name="password"]', "novogeslo1");
      await p.tap("#reset-cancel");
      await p.waitForSelector('#auth-form input[name="email"]');
      assert.equal(profiles("ana@primer.si"), 1);
      assert.ok(parent("ana@primer.si").pilot_invite_hash);
      assert.equal(parent("ana@primer.si").email_verified_at, null);
      assert.equal((await client()("/api/auth/login", { method: "POST", body: { email: "ana@primer.si", password: "geslo1234" } })).status, 200, "staro geslo še velja");
      // Nova povezava in potrditev: izbris kot doslej (pravilo #747/#819 ostane).
      await p.goto(`${base}/?reset=${token}`);
      await p.waitForSelector("#reset-loss:not([hidden])");
      await p.fill('input[name="password"]', "novogeslo1");
      await p.waitForTimeout(1100); // potrdi se šele opozorilo, ki je na zaslonu vsaj sekundo
      await p.tap('#auth-form button[type="submit"]');
      await p.waitForFunction(() => !document.querySelector("#reset-loss"));
      assert.equal(profiles("ana@primer.si"), 0);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("AUDIT-135 brskalnik: na potrjenem računu, brez česar koli za izbris in brez veljavnega žetona ni opozorila", ui, async () => {
  await withServer(async ({ store, base, unverified, resetToken }) => {
    await unverified("prazen@primer.si", { profile: false, invite: false });
    await unverified("potrjen@primer.si", { invite: false });
    store.db.prepare("UPDATE parents SET email_verified_at = datetime('now') WHERE email = 'potrjen@primer.si'").run();
    const tokens = [await resetToken("prazen@primer.si"), await resetToken("potrjen@primer.si"), "neveljaven-zeton-1234567890"];
    const ctx = await phone();
    try {
      const p = await ctx.newPage();
      for (const token of tokens) {
        await p.goto(`${base}/?reset=${token}`);
        await p.waitForSelector('#auth-form input[name="password"]');
        // Odgovor na preverbo je prišel (opozorilo bi se pokazalo takoj za njim).
        await p.waitForFunction(() => performance.getEntriesByType("resource").some((e) => e.name.endsWith("/api/auth/reset")));
        await p.waitForTimeout(300);
        assert.equal(await p.locator("#reset-loss").isHidden(), true, token);
        assert.equal(await p.locator("#reset-cancel").isHidden(), true);
        assert.equal((await p.locator('#auth-form button[type="submit"]').innerText()).trim(), "Shrani geslo");
      }
    } finally {
      await ctx.close();
    }
  });
});

test("AUDIT-135 brskalnik: »Računa nisem ustvaril jaz« pove, kaj se izbriše; »Prekliči« pusti vse", ui, async () => {
  await withServer(async ({ base, parent, profiles, unverified, verifyToken }) => {
    await unverified("ana@primer.si");
    const token = verifyToken("ana@primer.si");
    const ctx = await phone();
    try {
      const p = await ctx.newPage();
      await p.goto(`${base}/?verify=${token}`);
      await p.waitForSelector("#verify-trouble");
      await p.tap("#verify-trouble");
      await p.waitForSelector("#verify-loss:not([hidden])");
      const box = await p.locator("#verify-trouble-box").innerText();
      assert.match(box, /Ob tem izbrišemo tudi:/);
      assert.match(box, /1 profil z vsem napredkom/);
      assert.match(box, /shranjeno kodo/);
      // Potrditev pove isto; »Prekliči« (dismiss) ne spremeni ničesar.
      const dialog = new Promise((res) => p.once("dialog", async (d) => (res(d.message()), await d.dismiss())));
      await p.tap("#verify-not-mine");
      const msg = await dialog;
      assert.match(msg, /Ob tem izbrišemo tudi:/);
      assert.match(msg, /1 profil z vsem napredkom/);
      await p.waitForTimeout(300);
      assert.equal(profiles("ana@primer.si"), 1);
      assert.ok(parent("ana@primer.si").pilot_invite_hash);
      assert.equal(parent("ana@primer.si").email_verified_at, null);
      assert.equal(await p.locator("#verify-not-mine").isEnabled(), true);
    } finally {
      await ctx.close();
    }
  });
});
