// Pilot 1. 12. 2026 (pregled pripravljenosti, ovira 1): po »Ustvari račun« se je zaslon »Ustvari profil« odprl na
// višini oddanega obrazca za registracijo (sredina), zato obvezna izbira »Za koga je profil?« in polje za ime nista
// bila vidna; prvo je bil izbor šole in soglasje starša. Zdaj: zaslon na vrhu, fokus na prvi izbiri (telefon, iPad,
// računalnik).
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

test("po registraciji je zaslon profila na vrhu, »Za koga je profil?« in ime vidna, fokus na izbiri", { skip: !playwright && "Playwright ni nameščen", timeout: 180_000 }, async () => {
  const store = openDb(":memory:");
  const server = createApp(store, { accounts: true, scheduler: false, log: quiet }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const browser = await playwright.chromium.launch();
  try {
    const naprave = [
      // Na telefonu in tablici (isMobile) drsi #view-auth sam, ne okno: tam je bila napaka.
      { ime: "telefon 390", w: 390, h: 844, touch: true, mobile: true },
      { ime: "iPad 820", w: 820, h: 1180, touch: true, mobile: true },
      { ime: "računalnik 1440", w: 1440, h: 900, touch: false, mobile: false },
    ];
    for (const [i, n] of naprave.entries()) {
      const ctx = await browser.newContext({ viewport: { width: n.w, height: n.h }, hasTouch: n.touch, isMobile: n.mobile, locale: "sl-SI", timezoneId: "Europe/Ljubljana", serviceWorkers: "block" });
      const p = await ctx.newPage();
      const errors = [];
      p.on("pageerror", (e) => errors.push(e.message));
      await p.goto(base + "/#registracija");
      const f = p.locator("#auth-form");
      await f.locator('button[type="submit"]').waitFor({ timeout: 30_000 });
      await f.locator('[name="name"]').fill("Maja");
      await f.locator('[name="email"]').fill(`maja${i}@primer.si`);
      await f.locator('[name="password"]').fill("geslo12345");
      await f.locator('[name="birth_date"]').fill("1990-03-03");
      for (const box of await f.locator('input[type="checkbox"][required]').all()) await box.check();
      // Uporabnik je na dnu obrazca, ko pritisne »Ustvari račun«.
      await f.locator('button[type="submit"]').scrollIntoViewIfNeeded();
      const zamik = await p.evaluate(() => Math.round(scrollY + document.getElementById("view-auth").scrollTop));
      // Na iPadu in računalniku obrazec za registracijo pogosto drsenja ne potrebuje; tam test preveri le izid.
      if (n.w < 500) assert.ok(zamik > 100, `${n.ime}: obrazec je pomaknjen (${zamik} px), sicer test ne preveri ničesar`);
      // Na računalniku oddaja s tipkovnico (Enter): po njej brskalnik fokus pokaže (:focus-visible), po kliku ne.
      if (n.mobile) await f.locator('button[type="submit"]').click();
      else await f.locator('button[type="submit"]').press("Enter");
      await p.waitForSelector("#child-form", { timeout: 30_000 });
      await p.waitForTimeout(400);
      const st = await p.evaluate(() => {
        const vidno = (el) => {
          const r = el.getBoundingClientRect();
          return r.height > 0 && r.top >= 0 && r.bottom <= innerHeight;
        };
        const legenda = [...document.querySelectorAll("#child-form legend")].find((l) => l.textContent.includes("Za koga je profil"));
        return {
          vrh: Math.round(scrollY + document.getElementById("view-auth").scrollTop),
          legenda: !!legenda && vidno(legenda),
          ime: vidno(document.querySelector('#child-form input[name="name"]')),
          fokus: document.activeElement?.name || document.activeElement?.tagName,
          // Fokus je viden (tipkovnica): obroba, ko brskalnik pokaže fokus (pregled 1. 12.: na računalniku je ni bilo).
          obroba: !document.activeElement?.matches(":focus-visible") || getComputedStyle(document.activeElement).outlineStyle !== "none",
        };
      });
      assert.deepEqual(st, { vrh: 0, legenda: true, ime: true, fokus: "whose", obroba: true }, n.ime);
      assert.deepEqual(errors, [], n.ime);
      await ctx.close();
    }
  } finally {
    await browser.close();
    server.close();
  }
});
