// Pilot 1. 12. 2026 (analiza profila B, točka 3): na zaslonu »Potrdi e-naslov« so bili štirje gumbi v eni vrsti,
// »Odjava« je segala do 424 px na 390 px širokem telefonu (.form-actions brez flex-wrap). Zdaj se prelomijo.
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

test("telefon 360 in 390: vsi gumbi na »Potrdi e-naslov« so v celoti v vrstici gumbov in jih je mogoče zadeti", { skip: !playwright && "Playwright ni nameščen", timeout: 120_000 }, async () => {
  const server = createApp(openDb(":memory:"), { accounts: true, scheduler: false, log: quiet }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const browser = await playwright.chromium.launch();
  try {
    for (const w of [360, 390]) {
      const ctx = await browser.newContext({ viewport: { width: w, height: 844 }, isMobile: true, hasTouch: true, locale: "sl-SI", serviceWorkers: "block" });
      const p = await ctx.newPage();
      const errors = [];
      p.on("pageerror", (e) => errors.push(e.message));
      await p.goto(base + "/#registracija");
      const f = p.locator("#auth-form");
      await f.locator('button[type="submit"]').waitFor({ timeout: 30_000 });
      await f.locator('[name="name"]').fill("Maja");
      await f.locator('[name="email"]').fill(`maja${w}@primer.si`);
      await f.locator('[name="password"]').fill("geslo12345");
      await f.locator('[name="birth_date"]').fill("1990-03-03");
      for (const box of await f.locator('input[type="checkbox"][required]').all()) await box.check();
      await f.locator('button[type="submit"]').click();
      await p.waitForSelector("#child-form", { timeout: 30_000 });
      // Zaslon potrditve (po prvi nalogi ali ob dejanju, ki jo zahteva) odpremo neposredno.
      await p.evaluate(() => import("/racun/account.js").then((m) => m.renderVerify()));
      await p.waitForSelector("#verify-logout");
      const gumbi = await p.evaluate(() =>
        ["verify-done", "verify-resend", "verify-back", "verify-logout"].map((id) => {
          const el = document.getElementById(id);
          const r = el.getBoundingClientRect();
          const vrsta = el.closest(".form-actions").getBoundingClientRect();
          const zadetek = document.elementFromPoint(r.left + r.width / 2, r.top + r.height / 2)?.closest("#" + id);
          return { id, levo: Math.round(r.left), desno: Math.round(r.right), vrsta: [Math.round(vrsta.left), Math.round(vrsta.right)], sirina: innerWidth, zadetek: !!zadetek };
        }),
      );
      for (const g of gumbi) assert.ok(g.levo >= 0 && g.desno <= g.sirina && g.levo >= g.vrsta[0] - 1 && g.desno <= g.vrsta[1] + 1 && g.zadetek, `${w} px: ${JSON.stringify(g)}`);
      assert.equal(await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth), true, `${w} px: brez vodoravnega drsenja`);
      assert.deepEqual(errors, []);
      await ctx.close();
    }
  } finally {
    await browser.close();
    server.close();
  }
});
