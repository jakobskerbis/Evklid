// Korak »Potrdi e-naslov, nato te čaka preizkus znanja« po registraciji z vabilom (UX-137, j 23. 12. 2026 »Dodaj korak«):
// prej po »Ustvari profil« nič ni vodilo k potrditvi e-naslova in preizkusu znanja, glavni gumb je bil »Vadi«.
// Povabljenec po »Ustvari profil« vidi zaslon za potrditev (»Pozneje« ga pusti naprej, ni zid), do potrditve pa je kartica
// na vrhu Učne poti; po potrditvi jo zamenja kartica »Preizkus znanja«. Račun brez vabila ne vidi ničesar novega.
import "../pomocniki/pilot-tece.js";
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import SL from "../../public/i18n/sl.js";

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
test.after(() => chromium?.close());
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 180000 };
const quiet = { error() {}, warn() {}, info() {}, log() {} };

const KODA = "gim-korak-7q2k";
process.env.EVKLID_VABILA = KODA;
const store = openDb(":memory:");
const server = createApp(store, { accounts: true, scheduler: false, resendKey: "re_x", fetchFn: async () => ({ ok: true, status: 200, json: async () => ({ id: "e" }) }), log: quiet }).listen(0);
const base = `http://127.0.0.1:${server.address().port}`;
test.after(() => server.close());

// Registracija s kodo ali brez, nato pravi obrazec »Ustvari profil« (Zame, srednja šola, 4. letnik).
async function novRacun(email, invite) {
  const ctx = await chromium.newContext({ viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true, locale: "sl-SI", serviceWorkers: "block" });
  const p = await ctx.newPage();
  const errors = [];
  p.on("pageerror", (e) => errors.push(e.message));
  await p.goto(base + "/healthz");
  const r = await p.evaluate(
    (b) => fetch("/api/auth/register", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(b) }).then(async (x) => ({ status: x.status, body: await x.json() })),
    { email, password: "geslo1234", name: "Maja", accept_privacy: true, country: "SI", birth_date: "1990-01-15", ...(invite ? { invite } : {}) },
  );
  assert.equal(r.status, 201, JSON.stringify(r.body));
  await p.evaluate(() => localStorage.setItem("evklid.tour", "1"));
  await p.goto(base + "/");
  await p.waitForSelector("#child-form");
  await p.locator('#child-form input[name="whose"][value="self"]').check();
  // Osnovna šola, srednja šola, fakulteta: druga možnost, nato povsod prva (program, letnik).
  await p.locator("#child-form .lp-opt").nth(1).click();
  for (let i = 0; i < 4 && (await p.locator("#child-form .lp-opt").count()); i++) await p.locator("#child-form .lp-opt").first().click();
  await p.check('#child-form input[name="consent"]');
  await p.click('#child-form button[type="submit"]');
  return { ctx, p, errors };
}
const kartica = (p) => p.evaluate(() => {
  const el = document.querySelector("#pot-preizkus");
  return el && !el.hidden && el.getClientRects().length ? el.querySelector("button").textContent.trim() : null;
});
const naPoti = (p) => p.waitForSelector("#view-path #xp-card .hero", { timeout: 60000 });

test("z vabilom: korak po »Ustvari profil«, »Pozneje« → kartica na Učni poti → zaslon za potrditev → po potrditvi preizkus znanja", opts, async () => {
  const email = "maja@primer.si";
  const { ctx, p, errors } = await novRacun(email, KODA);
  try {
    await p.waitForSelector("#verify-done");
    assert.equal(await p.locator("#view-auth h1").innerText(), SL["vab.stepTitle"]);
    assert.equal(await p.locator(".verify-note").innerText(), SL["vab.stepText"]);
    assert.ok((await p.locator("#view-auth").innerText()).includes(email), "kam je šla povezava");
    assert.equal(await p.evaluate(() => document.documentElement.scrollWidth - innerWidth), 0, "nič vstran");
    // Ni zid: »Pozneje« odpre Učno pot, kartica tam ostane tudi po osvežitvi.
    await p.locator("#verify-back", { hasText: SL["verify.later"] }).tap();
    await naPoti(p);
    await p.waitForFunction(() => !document.querySelector("#pot-preizkus").hidden);
    assert.equal(await kartica(p), SL["verify.open"]);
    await p.reload();
    await naPoti(p);
    assert.equal(await kartica(p), SL["verify.open"], "po osvežitvi");
    // Kartica → zaslon; še ni potrjeno → sporočilo; potrjeno (povezava v e-pošti) → Učna pot s preizkusom znanja.
    await p.locator("[data-pn-potrdi]").tap();
    await p.locator("#verify-done").tap();
    await p.locator("#verify-state", { hasText: SL["verify.notYet"] }).waitFor();
    store.db.prepare("UPDATE parents SET email_verified_at = datetime('now') WHERE email = ?").run(email);
    await p.locator("#verify-done").tap();
    await p.waitForFunction((x) => document.querySelector("#pot-preizkus:not([hidden]) button")?.textContent.trim() === x, SL["pn.quizStart"], { timeout: 30000 });
    assert.deepEqual(errors, []);
  } finally {
    await ctx.close();
  }
});

test("brez vabila: po »Ustvari profil« naravnost Učna pot, brez kartice; za srednjo šolo je izpis privzeto »Srednje«", opts, async () => {
  const { ctx, p, errors } = await novRacun("jan@primer.si");
  try {
    await naPoti(p);
    assert.equal(await p.locator("#verify-done").count(), 0);
    assert.equal(await kartica(p), null);
    // UX-122: privzeta hitrost po stopnji ni shranjena kot učenčeva izbira; lastna izbira ostane.
    await p.evaluate(() => document.querySelector("#settings-btn, [data-view='settings']")?.click());
    await p.waitForFunction(() => document.querySelector("#pace-select").value === "srednje");
    assert.equal(await p.evaluate(() => localStorage.getItem("pace")), null);
    await p.evaluate(() => {
      const s = document.querySelector("#pace-select");
      s.value = "pocasi";
      s.dispatchEvent(new Event("change", { bubbles: true }));
    });
    assert.equal(await p.evaluate(() => localStorage.getItem("pace")), "pocasi");
    assert.deepEqual(errors, []);
  } finally {
    await ctx.close();
  }
});
