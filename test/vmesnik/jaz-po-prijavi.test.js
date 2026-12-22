// Jaz po ponovni prijavi (UX-119, revizija UX pred pilotom 1. 12. 2026): po odjavi in prijavi v istem zavihku sta Račun in
// Nastavitve na strani Jaz odprla okrnjen obrazec »Nov račun« (samo e-pošta in geslo; Nazaj in logotip nista delovala,
// spodnja vrstica je izginila, oddaja je pokazala »Cannot read properties of undefined (reading 'value')«). Vzrok:
// account.js bindLinks je goAuth vezal na vse [data-go] v dokumentu, tudi na vrstice strani Jaz (index.html).
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";

const require = createRequire(import.meta.url);
let playwright = null;
try {
  playwright = require("playwright");
} catch {}

const quiet = { error() {}, warn() {}, info() {}, log() {} };

test("po odjavi in prijavi v istem zavihku Jaz → Račun odpre Račun, Nastavitve odpre Nastavitve (telefon, računalnik)", { skip: !playwright && "Playwright ni nameščen", timeout: 240_000 }, async () => {
  const store = openDb(":memory:");
  const server = createApp(store, { accounts: true, scheduler: false, log: quiet }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const browser = await playwright.chromium.launch();
  try {
    for (const n of [
      { ime: "telefon 390", w: 390, h: 844, mobile: true, jaz: '#tabbar .tab[data-view="me"]' },
      { ime: "računalnik 1440", w: 1440, h: 900, mobile: false, jaz: "#me-tab-top" },
    ]) {
      const ctx = await browser.newContext({ viewport: { width: n.w, height: n.h }, hasTouch: n.mobile, isMobile: n.mobile, locale: "sl-SI", timezoneId: "Europe/Ljubljana", serviceWorkers: "block" });
      const p = await ctx.newPage();
      const errors = [];
      p.on("pageerror", (e) => errors.push(e.message));
      // Član z lastnim profilom in potrjenim e-naslovom (seja v piškotku brskalnika).
      const email = `ana${n.w}@primer.si`;
      await p.goto(base + "/healthz");
      const st = await p.evaluate(async (email) => {
        const post = (u, b) => fetch(u, { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(b) }).then((r) => r.status);
        return [
          await post("/api/auth/register", { email, password: "geslo12345", accept_privacy: true, accept_terms: true, country: "SI", birth_date: "1990-01-15" }),
          await post("/api/students", { name: "Ana", self: true, consent: true }),
        ];
      }, email);
      assert.deepEqual(st, [201, 201], n.ime);
      store.db.prepare("UPDATE parents SET email_verified_at = datetime('now') WHERE email = ?").run(email);
      await p.evaluate(() => localStorage.setItem("evklid.tour", "1"));
      await p.goto(base + "/");
      await p.waitForSelector("#view-path:not([hidden])", { timeout: 60_000 });
      // Jaz → Račun → Odjava (stran se naloži znova na zaslonu prijave) → Prijava.
      await p.click(n.jaz);
      await p.click('#view-me [data-go="account"]:visible');
      await p.waitForSelector("#view-account:not([hidden]) #logout-btn", { timeout: 30_000 });
      await Promise.all([p.waitForURL(/odjava=1/), p.click("#logout-btn")]);
      const f = p.locator("#auth-form");
      await f.locator('[name="password"]').waitFor({ timeout: 30_000 });
      await f.locator('[name="email"]').fill(email);
      await f.locator('[name="password"]').fill("geslo12345");
      await f.locator('button[type="submit"]').click();
      await p.waitForSelector("#view-path:not([hidden])", { timeout: 30_000 });
      const pogled = () =>
        p.evaluate(() => ({
          auth: !document.getElementById("view-auth").hidden || document.body.classList.contains("auth-mode"),
          account: !document.getElementById("view-account").hidden,
          settings: !document.getElementById("view-settings").hidden,
        }));
      // Isti zavihek, brez osvežitve: vrstice strani Jaz odprejo svoje poglede, ne obrazca za prijavo.
      // Napaka je bila obrazec v #view-auth namesto pogleda: počakamo na enega od obeh, nato preverimo, katerega.
      await p.click(n.jaz);
      await p.click('#view-me [data-go="account"]:visible');
      await p.waitForSelector("#view-account:not([hidden]) #logout-btn, #view-auth:not([hidden]) #auth-form", { timeout: 30_000 });
      assert.deepEqual(await pogled(), { auth: false, account: true, settings: false }, `${n.ime}: Jaz → Račun`);
      await p.click(n.jaz);
      await p.click('#view-me [data-go="settings"]:visible');
      await p.waitForSelector("#view-settings:not([hidden]), #view-auth:not([hidden]) #auth-form");
      await p.waitForTimeout(300);
      assert.deepEqual(await pogled(), { auth: false, account: false, settings: true }, `${n.ime}: Jaz → Nastavitve`);
      assert.deepEqual(errors, [], n.ime);
      await ctx.close();
    }
  } finally {
    await browser.close();
    server.close();
  }
});
