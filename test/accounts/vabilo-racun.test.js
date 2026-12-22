// AUDIT-138 (j 1. 12. 2026 »Dovoli v Računu«): potrjen račun brez pilota se z veljavno, neporabljeno kodo vabila vključi
// v pilot v Računu (/api/account/promo) in na /vabilo (prijavljen: »Pridruži se pilotu« namesto »Ustvari račun«), po
// pravilih registracije s kodo (pendInvite, claimPilotInvite, dnevnik pilot_invite_*). Član kode ne porabi, napačna
// koda šteje v isti omejevalnik kot /api/vabilo, gost ne more, po koncu pilota »ended«, nepotrjen račun kodo shrani in
// jo porabi ob potrditvi.
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { isPilotParent } from "../../server/accounts/pilot-meja.js";

const CODE = "Gim-Ana-7q2k";
const OTHER = "gim-miha-x9p4";
const THIRD = "gim-pet3r-55z";
const day = (d) => new Date(Date.now() + d * 86400000).toISOString().slice(0, 10);
const quiet = { error() {}, warn() {}, info() {}, log() {} };
const ENV = { EVKLID_VABILA: `${CODE.toLowerCase()} ${OTHER} ${THIRD}`, EVKLID_PILOT_DO: day(30), EVKLID_PILOT_EMAILS: "", EVKLID_ADMIN_EMAILS: "" };

async function withServer(env, fn, opts = {}) {
  const prev = {};
  for (const [k, v] of Object.entries(env)) {
    prev[k] = process.env[k];
    process.env[k] = v;
  }
  const store = openDb(":memory:");
  const mails = [];
  const fetchFn = async (url, init = {}) => {
    if (new URL(url).host === "api.resend.com") mails.push(JSON.parse(init.body));
    return { ok: true, status: 200, json: async () => ({ id: "x" }) };
  };
  const app = createApp(store, { accounts: true, scheduler: false, resendKey: "re_x", fetchFn, log: quiet, ...opts });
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
      return { status: res.status, body: type.includes("json") ? await res.json() : await res.text(), jar };
    };
  };
  const parent = (email) => store.db.prepare("SELECT * FROM parents WHERE email = ?").get(email);
  const account = async (email, { verified = true, birth = "1990-03-04" } = {}) => {
    const call = client();
    const r = await call("/api/auth/register", { method: "POST", body: { email, password: "geslo1234", accept_privacy: true, birth_date: birth } });
    assert.equal(r.status, 201, JSON.stringify(r.body));
    if (verified) store.db.prepare("UPDATE parents SET email_verified_at = datetime('now') WHERE email = ?").run(email);
    return call;
  };
  const used = () => store.db.prepare("SELECT COUNT(*) AS n FROM pilot_vabila").get().n;
  const actions = (email) => store.db.prepare("SELECT action, ok FROM audit_log WHERE parent_id = ? AND action LIKE 'pilot_invite%' ORDER BY id").all(parent(email).id).map((r) => `${r.action}:${r.ok}`);
  const verifyLink = (email) => /\/api\/auth\/verify\?token=[\w-]+/.exec(mails.filter((m) => m.to[0] === email).at(-1).text)[0];
  try {
    await fn({ store, base, client, parent, account, used, actions, verifyLink });
  } finally {
    server.close();
    for (const [k, v] of Object.entries(prev)) v === undefined ? delete process.env[k] : (process.env[k] = v);
  }
}

const promo = (call, code) => call("/api/account/promo", { method: "POST", body: { code } });

test("AUDIT-138: potrjen račun se v Računu s kodo vabila vključi v pilot; član kode ne porabi", async () => {
  await withServer(ENV, async ({ parent, account, used, actions }) => {
    const ana = await account("ana@primer.si");
    assert.equal(isPilotParent(parent("ana@primer.si")), false);
    const r = await promo(ana, ` ${CODE.toUpperCase()} `);
    assert.equal(r.status, 200, JSON.stringify(r.body));
    assert.equal(r.body.invite, "joined");
    assert.equal(r.body.do, ENV.EVKLID_PILOT_DO);
    assert.equal(r.body.pilot?.kind, "pilot", "Račun takoj pokaže pilot");
    const p = parent("ana@primer.si");
    assert.ok(p.pilot_invite_at && p.pilot_at, "koda porabljena, oznaka za naloge in mnenja");
    assert.equal(isPilotParent(p), true);
    assert.equal(used(), 1);
    assert.deepEqual(actions("ana@primer.si"), ["pilot_invite_pending:1", "pilot_invite_used:1"]);

    // Že član: prijazen odgovor, druga koda ostane neporabljena (tudi ni shranjena na računu).
    const again = await promo(ana, OTHER);
    assert.equal(again.status, 200);
    assert.equal(again.body.invite, "member");
    assert.equal(used(), 1, "član kode ne porabi");
    assert.equal(parent("ana@primer.si").pilot_invite_hash, p.pilot_invite_hash);

    // Član s seznama EVKLID_PILOT_EMAILS: prav tako »member«, koda neporabljena.
    process.env.EVKLID_PILOT_EMAILS = "seznam@primer.si";
    const s = await account("seznam@primer.si");
    assert.equal((await promo(s, OTHER)).body.invite, "member");
    assert.equal(used(), 1);
    assert.equal(parent("seznam@primer.si").pilot_invite_hash, null);
  });
});

test("AUDIT-138: porabljena, napačna (omejitve ugibanja štejejo), gost, mladoleten, odstranjen, po koncu pilota", async () => {
  await withServer(
    ENV,
    async ({ store, client, parent, account, used, actions }) => {
      const ana = await account("ana@primer.si");
      assert.equal((await promo(ana, CODE)).body.invite, "joined");

      // Porabljena koda (drug račun): ne vključi, v dnevniku pilot_invite_rejected.
      const miha = await account("miha@primer.si");
      const u = await promo(miha, CODE);
      assert.equal(u.status, 400);
      assert.equal(u.body.invite, "used");
      assert.match(u.body.error, /porabljena/);
      assert.equal(isPilotParent(parent("miha@primer.si")), false);
      assert.deepEqual(actions("miha@primer.si"), ["pilot_invite_rejected:0"]);

      // Gost: ne.
      const gost = client();
      assert.equal((await gost("/api/auth/guest", { method: "POST", body: { accept_privacy: true } })).status, 201);
      const g = await promo(gost, OTHER);
      assert.equal(g.status, 403);
      assert.equal(used(), 1);

      // Mladoleten imetnik: koda ne velja in ostane neporabljena.
      const mlad = await account("mlad@primer.si");
      store.db.prepare("UPDATE parents SET birth_date = ? WHERE email = 'mlad@primer.si'").run(`${new Date().getFullYear() - 16}-01-15`);
      const m = await promo(mlad, OTHER);
      assert.equal(m.body.invite, "minor");
      assert.equal(used(), 1);

      // Skrbnik je račun odstranil iz pilota (oznaka odpade, koda ostane porabljena): s kodo se ne vrne.
      store.db.prepare("UPDATE parents SET pilot_at = NULL WHERE email = 'ana@primer.si'").run();
      const rm = await promo(ana, OTHER);
      assert.equal(rm.status, 409);
      assert.equal(rm.body.invite, "removed");
      assert.equal(used(), 1);

      // Napačna koda: »ni veljavna« in šteje v isti omejevalnik kot /api/vabilo (IP 10 / 15 min).
      const bad = await promo(miha, "gim-narobe-0000");
      assert.equal(bad.status, 400);
      assert.match(bad.body.error, /ni veljavna/);
      const ugiba = await account("ugiba@primer.si");
      for (let i = 1; i < 10; i++) await promo(ugiba, `gim-narobe-${1000 + i}`);
      const page = await client()("/api/vabilo", { method: "POST", body: { koda: OTHER } });
      assert.equal(page.status, 429, "po 10 napačnih kodah v Računu tudi stran /vabilo ne preverja več (en števec)");
      assert.equal(page.body.tooMany, true);
      const late = await promo(await account("pozen@primer.si"), OTHER);
      assert.equal(late.status, 429, "in Račun z drugega računa z istega naslova tudi ne");
      assert.equal(late.body.tooMany, true);
      assert.equal(used(), 1);
    },
    { guest: true },
  );
});

test("AUDIT-138: napačne kode na /vabilo štejejo tudi za Račun; po koncu pilota »ended«", async () => {
  await withServer(ENV, async ({ client, account, used, actions }) => {
    const call = client();
    for (let i = 0; i < 10; i++) assert.equal((await call("/api/vabilo", { method: "POST", body: { koda: `gim-narobe-${2000 + i}` } })).body.ok, false);
    const ana = await account("ana@primer.si");
    const r = await promo(ana, CODE);
    assert.equal(r.status, 429);
    assert.equal(used(), 0);
  });
  await withServer({ ...ENV, EVKLID_PILOT_DO: day(-2) }, async ({ account, used, actions, parent }) => {
    const ana = await account("ana@primer.si");
    const r = await promo(ana, CODE);
    assert.equal(r.status, 400);
    assert.equal(r.body.invite, "ended");
    assert.equal(used(), 0);
    assert.equal(parent("ana@primer.si").pilot_invite_hash, null);
    assert.deepEqual(actions("ana@primer.si"), ["pilot_invite_ended:0"]);
  });
});

test("AUDIT-138: nepotrjen račun kodo shrani, porabi se ob potrditvi; aktivacijska koda še vedno šele po potrditvi", async () => {
  await withServer(ENV, async ({ parent, account, used, actions, verifyLink }) => {
    const ana = await account("ana@primer.si", { verified: false });
    const promoCode = await promo(ana, "KODA-2026");
    assert.equal(promoCode.status, 403);
    assert.equal(promoCode.body.verify, true, "aktivacijska koda pred potrditvijo kot doslej (403 verify)");
    const r = await promo(ana, CODE);
    assert.equal(r.status, 200, JSON.stringify(r.body));
    assert.equal(r.body.invite, "pending");
    let p = parent("ana@primer.si");
    assert.match(p.pilot_invite_hash, /^[0-9a-f]{64}$/);
    assert.equal(p.pilot_invite_at, null);
    assert.equal(used(), 0, "pred potrditvijo ni porabljena");
    // Potrditev iz seje istega računa: koda se porabi, račun je član.
    assert.equal((await ana(verifyLink("ana@primer.si"))).status, 302);
    p = parent("ana@primer.si");
    assert.ok(p.pilot_invite_at);
    assert.equal(isPilotParent(p), true);
    assert.equal(used(), 1);
    assert.deepEqual(actions("ana@primer.si"), ["pilot_invite_pending:1", "pilot_invite_used:1"]);
  });
});

test("AUDIT-138: blokiran omejevalnik vabil ne loči obstoječe aktivacijske kode od neobstoječe; meja računa velja", async () => {
  await withServer(ENV, async ({ store, client, account }) => {
    store.db.prepare("INSERT INTO promo_codes (code, days, seats, max_uses) VALUES ('SKRIVNA-2026', 30, 2, 5)").run();
    const call = client();
    for (let i = 0; i < 10; i++) await call("/api/vabilo", { method: "POST", body: { koda: `gim-narobe-${3000 + i}` } });
    assert.equal((await call("/api/vabilo", { method: "POST", body: { koda: OTHER } })).status, 429, "IP je blokiran");

    // Nepotrjen račun: enak odgovor za obstoječo in neobstoječo kodo.
    const nep = await account("nep@primer.si", { verified: false });
    const a = await promo(nep, "SKRIVNA-2026");
    const b = await promo(nep, "NIMA-TAKE-2026");
    assert.equal(a.status, b.status);
    assert.deepEqual(a.body, b.body);

    // Potrjen račun: vsaka napačna koda šteje v mejo računa (10 / 15 min), potem ni več nobenega preverjanja.
    const pot = await account("pot@primer.si");
    const seen = {};
    for (let i = 0; i < 30; i++) {
      const r = await promo(pot, `NAROBE-${4000 + i}`);
      seen[r.status] = (seen[r.status] || 0) + 1;
    }
    assert.deepEqual(seen, { 429: 30 });
    const last = await promo(pot, "SKRIVNA-2026");
    assert.equal(last.status, 429, "po 10 napačnih kodah tudi obstoječa koda ne gre skozi");
    assert.equal(store.db.prepare("SELECT COUNT(*) AS n FROM promo_redemptions").get()?.n ?? 0, 0);
    // Kot pred AUDIT-138: potrjen račun pod mejo veljavno aktivacijsko kodo porabi tudi z blokiranega naslova.
    assert.equal((await promo(await account("nova@primer.si"), "SKRIVNA-2026")).status, 200);
  });
});

// ---------- brskalnik: /vabilo za prijavljenega ----------
const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
const ui = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 120000 };
test.after(() => chromium?.close());

test("AUDIT-138 brskalnik: prijavljen račun na /vabilo dobi »Pridruži se pilotu« in je v pilotu; gost »Ustvari račun«", ui, async () => {
  await withServer(
    ENV,
    async ({ base, parent, account, used }) => {
      const call = await account("ana@primer.si");
      const { jar } = await call("/api/account");
      const ctx = await chromium.newContext({ viewport: { width: 360, height: 740 }, isMobile: true, hasTouch: true, locale: "sl-SI", serviceWorkers: "block" });
      try {
        const host = new URL(base).hostname;
        await ctx.addCookies(Object.entries(jar).map(([name, value]) => ({ name, value, domain: host, path: "/" })));
        const p = await ctx.newPage();
        const napake = [];
        p.on("pageerror", (e) => napake.push(e.message));
        await p.goto(`${base}/vabilo?koda=${CODE}`);
        await p.waitForSelector("#vab-join");
        const card = await p.locator(".vab-ok").innerText();
        assert.match(card, /Pridružiš se z računom ana@primer\.si/);
        assert.equal(await p.locator("#vab-create").count(), 0, "prijavljen: ne »Ustvari račun«");
        assert.equal(await p.locator("main a.btn-primary:visible, main button.primary:visible").count(), 1, "en glavni gumb");
        const box = await p.locator("#vab-join").boundingBox();
        assert.ok(box.height >= 44 && box.width >= 260, `gumb ${box.width}×${box.height}`);
        assert.ok(await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth), "brez vodoravnega drsenja");
        assert.equal(used(), 0, "preverjanje kode je ne porabi");
        await p.tap("#vab-join");
        await p.waitForSelector("#vab-open");
        const done = await p.locator(".vab-ok").innerText();
        assert.match(done, /Si v pilotu!/);
        assert.match(done, /Tvoj račun je v pilotu do vključno/);
        assert.equal(await p.getAttribute("#vab-open", "href"), "/");
        assert.equal(isPilotParent(parent("ana@primer.si")), true);
        assert.equal(used(), 1);

        // Še enkrat z drugo kodo (že član): prijazno sporočilo, koda ostane neporabljena.
        await p.goto(`${base}/vabilo?koda=${OTHER}`);
        await p.tap("#vab-join");
        await p.waitForSelector("#vab-open");
        assert.match(await p.locator(".vab-ok").innerText(), /že v pilotu, zato koda ni porabljena/);
        assert.equal(used(), 1);

        // Gost: registracija kot doslej (»Ustvari račun«).
        const g = await ctx.newPage();
        await ctx.clearCookies();
        await g.goto(`${base}/vabilo`);
        assert.equal(await g.evaluate(() => fetch("/api/auth/guest", { method: "POST", headers: { "Content-Type": "application/json" }, body: '{"accept_privacy":true}' }).then((r) => r.status)), 201);
        await g.goto(`${base}/vabilo?koda=${THIRD}`);
        await g.waitForSelector(".vab-ok");
        assert.equal(await g.locator("#vab-create").count(), 1);
        assert.equal(await g.locator("#vab-join").count(), 0);
        assert.deepEqual(napake, []);
      } finally {
        await ctx.close();
      }
    },
    { guest: true },
  );
});
