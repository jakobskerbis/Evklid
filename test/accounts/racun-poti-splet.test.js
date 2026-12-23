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
    assert.match(await p.locator(".form-error").innerText(), /je potekla ali je že uporabljena/);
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

const OSNUTEK = (p) => p.evaluate(() => sessionStorage.getItem("evklid.registracija"));
test("osnutek registracije ne ostane po zavrnitvi zaradi starosti, prijavi in odjavi, niti v obrazcu starša", ui, () =>
  telefon(async (p, base) => {
    const f = p.locator("#auth-form");
    const vpisi = async (datum) => {
      await f.locator('[name="birth_date"]').waitFor();
      await f.locator('[name="name"]').fill("Miha");
      await f.locator('[name="email"]').fill("miha@primer.si");
      await f.locator('[name="birth_date"]').fill(datum);
    };
    await p.goto(base + "/#registracija");
    await vpisi("2017-05-05");
    assert.match(await OSNUTEK(p), /miha@primer/);
    await f.locator('[name="password"]').fill("geslo12345");
    for (const box of await f.locator('input[type="checkbox"][required]').all()) await box.check();
    await f.locator('button[type="submit"]').tap();
    await p.waitForSelector("#ask-parent");
    assert.equal(await OSNUTEK(p), null, "po »Vprašaj starše«");
    // Starš v istem zavihku: tudi osnutek, ki bi ostal, ne gre v njegov obrazec.
    await p.evaluate(() => sessionStorage.setItem("evklid.registracija", '{"email":"miha@primer.si","birth_date":"2017-05-05"}'));
    await p.goto(base + "/?starsi=1&ime=Miha#registracija");
    await f.locator('[name="birth_date"]').waitFor();
    assert.equal(await f.locator('[name="email"]').inputValue(), "");
    assert.equal(await f.locator('[name="birth_date"]').inputValue(), "");
    // Prijava v obstoječ račun.
    const r = await fetch(base + "/api/auth/register", { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ email: "ana@primer.si", password: "geslo12345", accept_privacy: true, accept_terms: true, birth_date: "1990-03-03" }) });
    assert.ok(r.ok);
    await vpisi("1991-01-01");
    await p.tap('.auth-links [data-go="login"]');
    await p.waitForFunction(() => !document.querySelector('#auth-form [name="birth_date"]'));
    await f.locator('[name="email"]').fill("ana@primer.si");
    await f.locator('[name="password"]').fill("geslo12345");
    await f.locator('button[type="submit"]').tap();
    await p.waitForSelector("#child-form");
    assert.equal(await OSNUTEK(p), null, "po prijavi");
    await p.evaluate(() => sessionStorage.setItem("evklid.registracija", "{}"));
    await p.tap("#add-child-logout");
    await p.waitForFunction(() => sessionStorage.getItem("evklid.registracija") === null);
  }));

test("»Novo geslo«: počasen odgovor o izbrisu ne prehiti opozorila; modul, ki se ne naloži, ima »Poskusi znova«", ui, () =>
  telefon(async (p, base) => {
    let shrani = 0;
    await p.route("**/api/auth/reset", async (r) => {
      if (!r.request().postDataJSON().check) return shrani++, r.fulfill({ json: { ok: true } });
      await new Promise((ok) => setTimeout(ok, 1200));
      await r.fulfill({ json: { ok: true, drop: { profiles: 1 } } });
    });
    let prvic = true;
    await p.route("**/racun-geslo.js*", (r) => (prvic ? ((prvic = false), r.abort()) : r.continue()));
    await p.goto(base + "/?reset=zeton-123");
    await p.tap("#geslo-znova");
    await p.fill("#reset-password", "novogeslo1");
    await p.tap('#auth-form button[type="submit"]');
    await p.waitForSelector("#reset-loss:not([hidden])");
    await p.press("#reset-password", "Enter");
    await p.waitForTimeout(1100);
    assert.equal(shrani, 0, "najprej opozorilo, vidno vsaj sekundo");
    await p.tap('#auth-form button[type="submit"]');
    await p.waitForTimeout(300);
    assert.equal(shrani, 1);
  }));

test("»Novo geslo« in »Računa nisem ustvaril jaz«: brez odgovora, kaj bo izbrisano, se ne shrani nič", ui, () =>
  telefon(async (p, base) => {
    let napaka = { status: 502, contentType: "text/html", body: "Bad gateway" };
    const poslano = [];
    for (const pot of ["reset", "verify"])
      await p.route(`**/api/auth/${pot}`, async (r) => {
        const b = r.request().postDataJSON();
        if (!b.check) return poslano.push(pot), r.fulfill({ json: { ok: true } });
        await r.fulfill(napaka || { json: { ok: true, drop: { profiles: 2 } } });
      });
    await p.goto(base + "/?reset=zeton-123");
    await p.fill("#reset-password", "novogeslo1");
    for (let i = 0; i < 3; i++) {
      if (i === 2) napaka = { status: 200, contentType: "text/html", body: "<html>" }; // vmesni strežnik, neberljiv odgovor
      await p.tap('#auth-form button[type="submit"]');
      await p.waitForSelector("#auth-form .form-error:not([hidden])");
      await p.waitForFunction(() => !document.querySelector('#auth-form button[type="submit"]').disabled);
      await p.waitForTimeout(600);
    }
    assert.deepEqual(poslano, []);
    napaka = false;
    await p.tap('#auth-form button[type="submit"]');
    await p.waitForSelector("#reset-loss:not([hidden])");
    assert.match(await p.locator("#reset-loss").innerText(), /2 profila/);
    assert.deepEqual(poslano, []);
    // Povezava za potrditev e-naslova: brez odgovora ni niti vprašanja o potrditvi.
    napaka = { status: 200, contentType: "text/html", body: "" };
    const vprasanja = [];
    p.on("dialog", (d) => (vprasanja.push(d.message()), d.dismiss()));
    await p.goto(base + "/?verify=zeton-456");
    await p.tap("#verify-trouble");
    await p.tap("#verify-not-mine");
    await p.waitForSelector("#auth-form .form-error:not([hidden])");
    assert.deepEqual([vprasanja.length, poslano.length], [0, 0]);
    napaka = false;
    await p.waitForTimeout(600);
    await p.tap("#verify-not-mine");
    await p.waitForTimeout(500);
    assert.match(vprasanja[0], /2 profila/);
    assert.deepEqual(poslano, []);
  }));

test("»Pozabljeno geslo«, ki se ne naloži, ne zamenja medtem odprte prijave", ui, () =>
  telefon(async (p, base) => {
    await p.route("**/racun-geslo.js*", async (r) => (await new Promise((ok) => setTimeout(ok, 1200)), r.abort()));
    await p.goto(base + "/#prijava");
    await p.tap('.auth-links [data-go="forgot"]');
    await p.goBack();
    await p.fill('#auth-form [name="email"]', "ana@primer.si");
    await p.waitForTimeout(1500);
    assert.equal(await p.locator("#geslo-znova").count(), 0);
    assert.equal(await p.inputValue('#auth-form [name="email"]'), "ana@primer.si");
  }));

test("»Pozabljeno geslo« po neposredni povezavi: vpisan e-naslov ostane, ko pride stanje računa", ui, () =>
  telefon(async (p, base) => {
    await p.route("**/api/account/status", async (r) => (await new Promise((ok) => setTimeout(ok, 1500)), r.continue()));
    await p.goto(base + "/#pozabljeno-geslo");
    await p.fill('#auth-form [name="email"]', "ana@primer.si");
    await p.waitForTimeout(2200);
    assert.equal(await p.inputValue('#auth-form [name="email"]'), "ana@primer.si");
  }));
