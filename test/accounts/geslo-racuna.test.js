// »Spremeni geslo računa« v zavihku Račun (UX-164): sedanje in novo geslo, druge naprave se odjavijo, ta ostane.
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { sha256 } from "../../server/accounts/auth.js";
import SL from "../../public/i18n/sl.js";

// Brskalnik pred prvim testom: čakanje med testi bi z --test-force-exit končalo datoteko prej.
const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
test.after(() => chromium?.close());

const quiet = { error() {}, warn() {}, info() {}, log() {} };
async function strezi(fn) {
  const store = openDb(":memory:");
  const server = createApp(store, { accounts: true, scheduler: false, resendKey: "re_x", fetchFn: async () => ({ ok: true, status: 200, json: async () => ({ id: "e" }) }), log: quiet }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const naprava = () => {
    const jar = {};
    return async (pot, body) => {
      const res = await fetch(base + pot, { method: body ? "POST" : "GET", headers: { "Content-Type": "application/json", cookie: Object.entries(jar).map(([k, v]) => `${k}=${v}`).join("; ") }, body: body && JSON.stringify(body) });
      for (const c of res.headers.getSetCookie()) {
        const kv = c.split(";")[0], i = kv.indexOf("=");
        jar[kv.slice(0, i)] = kv.slice(i + 1);
      }
      return { status: res.status, body: await res.json().catch(() => null) };
    };
  };
  try {
    await fn({ store, base, naprava });
  } finally {
    server.close();
  }
}
const RACUN = { email: "ana@primer.si", password: "geslo1234", accept_privacy: true, country: "SI", birth_date: "1990-01-15" };
const prijava = (call, password) => call("/api/auth/login", { email: RACUN.email, password });
const prijavljen = async (call) => (await call("/api/account/status")).body.logged_in;

test("novo geslo: le s pravim sedanjim; druge naprave odjavljene, ta ostane; povezava za ponastavitev ne velja več", () =>
  strezi(async ({ store, naprava }) => {
    const telefon = naprava(), tablica = naprava();
    assert.equal((await telefon("/api/auth/register", RACUN)).status, 201);
    assert.equal((await prijava(tablica, "geslo1234")).status, 200);
    const spremeni = (password, new_password) => telefon("/api/account/password", { password, new_password });
    assert.equal((await naprava()("/api/account/password", { password: "geslo1234", new_password: "novogeslo1" })).status, 401, "brez prijave");
    assert.equal((await spremeni("narobe123", "novogeslo1")).status, 401);
    assert.equal((await spremeni("geslo1234", "kratko")).status, 400);
    assert.equal((await spremeni("geslo1234", { a: 1 })).status, 400);
    assert.equal(await prijavljen(tablica), true, "neuspeli poskusi ne odjavijo nikogar");
    store.db.prepare("UPDATE parents SET reset_token_hash = ?, reset_expires_at = ?").run(sha256("zeton"), new Date(Date.now() + 1e6).toISOString());

    if (!store.db.prepare("PRAGMA table_info(parents)").all().some((c) => c.name === "apple_sub")) store.db.exec("ALTER TABLE parents ADD COLUMN apple_sub TEXT");
    store.db.prepare("UPDATE parents SET apple_sub = 'tuj-apple-id'").run();

    assert.equal((await spremeni("geslo1234", "novogeslo1")).status, 200);
    assert.equal(store.db.prepare("SELECT apple_sub FROM parents").get().apple_sub, null, "povezan Apple ID odpade kot ob ponastavitvi");
    assert.deepEqual([await prijavljen(telefon), await prijavljen(tablica)], [true, false]);
    assert.equal((await prijava(naprava(), "geslo1234")).status, 401, "staro geslo ne velja");
    assert.equal((await prijava(naprava(), "novogeslo1")).status, 200);
    assert.equal((await naprava()("/api/auth/reset", { token: "zeton", password: "tretjegeslo" })).status, 400);
    const dnevnik = store.db.prepare("SELECT action, ok FROM audit_log WHERE action IN ('password_change', 'owner_confirm') ORDER BY id").all().map((r) => `${r.action}:${r.ok}`);
    assert.deepEqual(dnevnik, ["owner_confirm:0", "password_change:1"]);
  }));

test("ugibanje sedanjega gesla ustavi meja poskusov; račun brez gesla (Apple) ga tu ne nastavi", () =>
  strezi(async ({ store, naprava }) => {
    const call = naprava();
    await call("/api/auth/register", RACUN);
    let zadnji;
    for (let i = 0; i < 40 && zadnji !== 429; i++) zadnji = (await call("/api/account/password", { password: `narobe${i}`, new_password: "novogeslo1" })).status;
    assert.equal(zadnji, 429);
    assert.equal((await call("/api/account/password", { password: "geslo1234", new_password: "novogeslo1" })).status, 429, "tudi pravo geslo počaka");
    store.db.prepare("UPDATE parents SET password_hash = 'none$x'").run();
    const r = await call("/api/account/password", { password: "", new_password: "novogeslo1" });
    assert.deepEqual([r.status, r.body.no_password], [400, true]);
  }));

test("Račun na telefonu: obrazec pove napako in uspeh; »Spremeni geslo profila« pri enem profilu brez gesla ne zavaja", { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 120000 }, () =>
  strezi(async ({ base, naprava }) => {
    const ctx = await chromium.newContext({ viewport: { width: 360, height: 740 }, isMobile: true, hasTouch: true, locale: "sl-SI", serviceWorkers: "block" });
    try {
      const p = await ctx.newPage();
      await p.goto(base + "/healthz");
      await p.evaluate(async (racun) => {
        const post = (u, b) => fetch(u, { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(b) });
        await post("/api/auth/register", racun);
        await post("/api/students", { name: "Ana", self: true, consent: true, settings: { interests: [], educational_track: "SREDNJA_SOLA", curriculum_level: "4. letnik", subject: "MAT" } });
        localStorage.setItem("evklid.tour", "1");
      }, RACUN);
      await p.goto(base + "/?pogled=racun");
      // Bližnjica ?pogled=racun odpre zavihek sama (app.js START_ACCOUNT). Test ga ne tapka znova: vsak tap Račun izriše na
      // novo in na počasnem strežniku je drugi izris zaprl obrazec, ki ga je test že izpolnjeval (CI, 30. 12. 2026).
      await p.waitForSelector("#account-pw-form", { state: "attached", timeout: 60000 });
      assert.equal(await p.locator("#profile-pw-form").count(), 0);
      const f = p.locator("#account-pw-form");
      await p.locator("summary", { hasText: SL["acct.pwChange"] }).tap();
      await f.locator('[name="password"]').fill("narobe123");
      await f.locator('[name="new_password"]').fill("novogeslo1");
      await f.locator('button[type="submit"]').tap();
      await f.locator(".form-error", { hasText: SL["acct.pwWrong"] }).waitFor();
      assert.equal(await p.evaluate(() => document.activeElement?.name), "password", "kazalec je v polju, ki ni pravilno");
      assert.equal(await p.evaluate(() => document.documentElement.scrollWidth - innerWidth), 0, "nič vstran");
      await f.locator('[name="password"]').fill("geslo1234");
      await f.locator('button[type="submit"]').tap();
      await p.waitForFunction(() => !document.querySelector("#account-pw-form").closest("details").open);
      assert.equal(await p.evaluate(() => document.activeElement?.tagName), "SUMMARY");
      // Druga naprava spremeni geslo: ta je odjavljena in pokaže prijavo, ne »napačno geslo«.
      const druga = naprava();
      assert.equal((await prijava(druga, "novogeslo1")).status, 200);
      assert.equal((await druga("/api/account/password", { password: "novogeslo1", new_password: "tretjegeslo" })).status, 200);
      await p.locator("summary", { hasText: SL["acct.pwChange"] }).tap();
      await f.locator('[name="password"]').fill("tretjegeslo");
      await f.locator('[name="new_password"]').fill("cetrtogeslo");
      await f.locator('button[type="submit"]').tap();
      await p.locator("#auth-form").waitFor({ timeout: 20000 });
      assert.equal(await p.locator("#account-pw-form").count(), 0);
    } finally {
      await ctx.close();
    }
  }));
