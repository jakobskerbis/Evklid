// Soglasje na zaslonu »Ustvari profil« v živih jezikih (UX-117, j 23. 12. 2026 »Prevod ob slovenskem«): slovensko besedilo,
// ki ga strežnik shrani, ostane na zaslonu, pod njim je prevod za razumevanje; v slovenščini prevoda ni.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { createRequire } from "node:module";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { CONSENT_TEXT, SELF_CONSENT_TEXT } from "../../server/accounts/skupno.js";
import { LIVE_UI_LANGUAGES } from "../../public/i18n/languages.js";
import SL from "../../public/i18n/sl.js";

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
test.after(() => chromium?.close());

const DRUGI = LIVE_UI_LANGUAGES.map((l) => l.code || l).filter((l) => l !== "sl");
const ui = (l) => JSON.parse(fs.readFileSync(new URL(`../../public/i18n/ui/${l}.json`, import.meta.url), "utf8"));

test("izvirnik prevodov je besedilo, ki ga shrani strežnik; ob spremembi soglasja je treba popraviti tudi prevode", () => {
  assert.equal(SL["consent.child"], CONSENT_TEXT);
  assert.equal(SL["consent.self"], SELF_CONSENT_TEXT);
  for (const l of DRUGI) for (const k of ["consent.child", "consent.self"]) assert.match(ui(l)[k], /Evklid.*\(.*,.*,.*,.*\)/, `${l} ${k}: vrste podatkov`);
});

test("360 × 740: slovensko soglasje s prevodom pod njim v vseh živih jezikih, shrani se slovensko", { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 150000 }, async () => {
  const quiet = { error() {}, warn() {}, info() {}, log() {} };
  const store = openDb(":memory:");
  const server = createApp(store, { accounts: true, scheduler: false, resendKey: "re_x", fetchFn: async () => ({ ok: true, status: 200, json: async () => ({ id: "e" }) }), log: quiet }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const ctx = await chromium.newContext({ viewport: { width: 360, height: 740 }, isMobile: true, hasTouch: true, locale: "sl-SI", serviceWorkers: "block" });
  try {
    const p = await ctx.newPage();
    await p.goto(base + "/healthz");
    await p.evaluate(() => fetch("/api/auth/register", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify({ email: "ana@primer.si", password: "geslo1234", accept_privacy: true, country: "SI", birth_date: "1990-01-15" }) }));
    for (const l of ["sl", ...DRUGI]) {
      await p.evaluate((x) => localStorage.setItem("evklid.lang", x), l);
      await p.goto(base + "/");
      await p.waitForSelector("#child-form");
      for (const [kdo, izvirnik] of [["child", CONSENT_TEXT], ["self", SELF_CONSENT_TEXT]]) {
        await p.locator(`#child-form input[name="whose"][value="${kdo}"]`).check();
        assert.equal(await p.locator('#child-form [name="consent"]').isChecked(), false, "druga izjava se potrdi znova");
        await p.locator('#child-form [name="consent"]').check();
        const s = p.locator(`#child-form .consent-${kdo}`);
        assert.ok((await s.locator('[lang="sl"]').innerText()).startsWith(izvirnik), `${l} ${kdo}: slovensko besedilo`);
        const prevod = s.locator(".soglasje-prevod");
        if (l === "sl") assert.equal(await prevod.count(), 0);
        else assert.equal(await prevod.innerText(), `${ui(l)["consent.note"]} ${ui(l)[`consent.${kdo}`]}`);
      }
      assert.equal(await p.evaluate(() => document.documentElement.scrollWidth - innerWidth), 0, `${l}: nič vstran`);
    }
    // Fakulteta sama izbere »Zame«: že potrjeno soglasje starša ne velja za drugo izjavo.
    await p.goto(base + "/");
    await p.waitForSelector("#child-form");
    const soglasje = p.locator('#child-form [name="consent"]');
    await soglasje.check();
    await p.locator('#child-form [data-val="UNIVERZA"]').tap();
    assert.equal(await p.locator('#child-form input[value="self"]').isChecked(), true);
    assert.equal(await soglasje.isChecked(), false, "izjava se je zamenjala");
    // Meja za lastno soglasje je tista iz države računa (server/accounts/age.js), ne vedno 15.
    store.db.exec("UPDATE parents SET country = 'HR'");
    await p.goto(base + "/");
    await p.waitForSelector("#child-form");
    assert.match(await p.locator("#child-form .whose-field").innerText(), /legalább 16 éves/);
    store.db.exec("UPDATE parents SET country = 'SI'");
    const r = await p.evaluate(() => fetch("/api/students", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify({ name: "Ana", self: true, consent: true }) }).then((x) => x.status));
    assert.equal(r, 201);
    assert.equal(store.db.prepare("SELECT text FROM consents").get().text, SELF_CONSENT_TEXT);
  } finally {
    await ctx.close();
    server.close();
  }
});
