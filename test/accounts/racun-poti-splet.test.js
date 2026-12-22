// Poti računa na telefonu (docs/NACRT-UX-UI.md, UX-115, 136, 139, 140, 162, 163, 165): osnutek registracije, sporočilo o
// kodi vabila v besedilu zaslona, »Novo geslo« ni slepa ulica, Nazaj na stran vabila, dvojni dotik.
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";
import { jeDvojni } from "../../public/racun-ux.js";

const require = createRequire(import.meta.url);
let playwright = null;
try {
  playwright = require("playwright");
} catch {}
const ui = { skip: playwright ? false : "Playwright ni nameščen", timeout: 120_000 };
const quiet = { error() {}, warn() {}, info() {}, log() {} };

test("dvojni dotik: prezre se samo hiter drugi dotik na istem mestu po menjavi zaslona", () => {
  const prej = { t: 1000, x: 100, y: 500 };
  const e = (o) => ({ timeStamp: 1250, clientX: 104, clientY: 503, ...o });
  assert.equal(jeDvojni(e(), prej, 1100), true);
  assert.equal(jeDvojni(e(), prej, 900), false, "zaslon se med dotikoma ni zamenjal (npr. hitro tipkanje)");
  assert.equal(jeDvojni(e({ timeStamp: 1600 }), prej, 1100), false, "počasnejši dotik je nameren");
  assert.equal(jeDvojni(e({ clientY: 300 }), prej, 1100), false, "drugo mesto");
  assert.equal(jeDvojni(e(), null, 1100), false);
});

async function telefon(fn) {
  const server = createApp(openDb(":memory:"), { accounts: true, scheduler: false, log: quiet }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const browser = await playwright.chromium.launch();
  try {
    const ctx = await browser.newContext({ viewport: { width: 390, height: 844 }, hasTouch: true, isMobile: true, locale: "sl-SI", timezoneId: "Europe/Ljubljana", serviceWorkers: "block" });
    const p = await ctx.newPage();
    p.setDefaultTimeout(20_000);
    const napake = [];
    p.on("pageerror", (e) => napake.push(e.message));
    await fn(p, base);
    assert.deepEqual(napake, []);
  } finally {
    await browser.close();
    server.close();
  }
}

test("registracija: vpisano ostane po »Kaj je Evklid?« in Nazaj, geslo ne; koda vabila je napisana na zaslonu profila", ui, () =>
  telefon(async (p, base) => {
    await p.goto(base + "/#registracija");
    const f = p.locator("#auth-form");
    await f.locator('[name="birth_date"]').waitFor();
    await f.locator('[name="name"]').fill("Maja");
    await f.locator('[name="email"]').fill("maja@primer.si");
    await f.locator('[name="birth_date"]').fill("1990-03-03");
    await f.locator('[name="password"]').fill("geslo12345");
    assert.ok((await p.locator('.auth-links [data-go="landing"]').boundingBox()).height >= 40, "cilj dotika");
    await p.tap('.auth-links [data-go="landing"]');
    await p.waitForSelector("#auth-form", { state: "detached" });
    assert.doesNotMatch(await p.evaluate(() => JSON.stringify({ ...sessionStorage, ...localStorage })), /geslo12345/, "geslo se ne shrani");
    await p.goBack();
    await f.locator('[name="birth_date"]').waitFor();
    const polja = await p.evaluate(() => ["name", "email", "birth_date", "password"].map((n) => document.querySelector("#auth-form").elements[n].value));
    assert.deepEqual(polja, ["Maja", "maja@primer.si", "1990-03-03", ""]);
    await p.route("**/api/auth/register", async (r) => {
      const res = await r.fetch();
      await r.fulfill({ response: res, json: { ...(await res.json()), invite: "pending" } });
    });
    await f.locator('[name="password"]').fill("geslo12345");
    for (const box of await f.locator('input[type="checkbox"][required]').all()) await box.check();
    await f.locator('button[type="submit"]').tap();
    await p.waitForSelector("#child-form");
    assert.match(await p.locator(".auth-note").innerText(), /Koda vabila je shranjena/);
    assert.equal(await p.locator("#toast:not([hidden])").filter({ hasText: "Koda vabila" }).count(), 0, "brez obvestila čez obrazec");
    assert.equal(await p.evaluate(() => sessionStorage.getItem("evklid.registracija")), null, "osnutek je po registraciji pobrisan");
  }));

test("»Novo geslo« s poteklo povezavo: pokaže geslo, pove pravilo in ponudi novo povezavo", ui, () =>
  telefon(async (p, base) => {
    await p.goto(base + "/?reset=potekel-zeton-123");
    await p.waitForSelector("#reset-password");
    assert.match(await p.locator("#reset-password-hint").innerText(), /8 znakov/);
    await p.fill("#reset-password", "novogeslo1");
    await p.tap(".pw-toggle");
    assert.equal(await p.getAttribute("#reset-password", "type"), "text");
    await p.tap('#auth-form button[type="submit"]');
    await p.waitForSelector(".form-error:not([hidden])");
    assert.equal(await p.locator('#auth-form button[type="submit"]').isEnabled(), true);
    await p.tap('.auth-links [data-go="forgot"]');
    await p.waitForSelector('#auth-form input[name="email"]');
    assert.equal(await p.locator("#view-auth h1").innerText(), "Pozabljeno geslo");
  }));

test("Nazaj z registracije na stran vabila pokaže kartico, datum se ne prelomi", ui, () =>
  telefon(async (p, base) => {
    await p.route("**/api/vabilo", (r) => r.fulfill({ json: { ok: true, do: "2027-01-31" } }));
    await p.goto(base + "/vabilo?koda=preizkus-123");
    await p.waitForSelector("#vab-create");
    assert.match(await p.locator(".vab-ok").evaluate((e) => e.textContent), /31\.\u00a01\.\u00a02027/);
    await p.tap("#vab-create");
    await p.locator('#auth-form [name="birth_date"]').waitFor();
    await p.goto(base + "/vabilo");
    await p.waitForSelector("#vab-create");
  }));
