// Obrazec profila in obrazci z geslom: »Dodaj profil« v zavihku Račun v isti seji strani kot registracija (en #child-form,
// oddaja prek POST /api/students), method="post" na obrazcih računa in vseh obrazcih z geslom, strežnik polja takega obrazca
// v poizvedbi strani preusmeri na isto pot brez poizvedbe.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";
import { openDb } from "../server/db.js";
import { createApp } from "../server/app.js";

const ROOT = path.join(import.meta.dirname, "..");
const require = createRequire(import.meta.url);
let playwright = null;
try {
  playwright = require("playwright");
} catch {}
const quiet = { error() {}, warn() {}, info() {}, log() {} };

async function streznik(fn) {
  const store = openDb(":memory:");
  const server = createApp(store, { accounts: true, scheduler: false, resendKey: "", log: quiet }).listen(0);
  await new Promise((r) => server.once("listening", r));
  try {
    await fn(`http://127.0.0.1:${server.address().port}`, store.db);
  } finally {
    server.close();
  }
}

test("vsak obrazec v account.js in racun.js ter vsak obrazec z geslom v public/ ima method=\"post\"", () => {
  for (const f of ["public/account.js", "public/racun.js"]) {
    const tags = fs.readFileSync(path.join(ROOT, f), "utf8").match(/<form\b[^>]*>/g) || [];
    assert.ok(tags.length >= 10, `${f}: ${tags.length} obrazcev`);
    for (const tag of tags) assert.match(tag, /\bmethod="post"/, `${f}: ${tag}`);
  }
  // Kalkulator (public/graph/) ima svojo sejo in obrazcev z geslom nima; i18n so samo besedila.
  const files = fs.readdirSync(path.join(ROOT, "public"), { recursive: true }).filter((f) => /\.(js|html)$/.test(f) && !/^(graph|i18n)[\\/]/.test(f));
  let zGeslom = 0;
  for (const f of files) {
    const src = fs.readFileSync(path.join(ROOT, "public", f), "utf8");
    for (const m of src.matchAll(/<form\b([^>]*)>([\s\S]*?)(<\/form>|$)/g)) {
      if (!/type=\\?"?password|proofHtml\(|\$\{pw\(/.test(m[2])) continue;
      zGeslom++;
      assert.match(m[1], /\bmethod="post"/, `${f}: <form${m[1]}>`);
    }
  }
  assert.ok(zGeslom >= 12, `obrazcev z geslom: ${zGeslom}`);
});

test("strežnik: polja obrazca z geslom ali profilom v poizvedbi strani → 303 na isto pot brez poizvedbe, drugo ostane", async () => {
  const dnevnik = [];
  const warn = console.warn;
  const log = console.log;
  console.warn = console.log = (...a) => dnevnik.push(a.join(" "));
  try {
    await streznik(async (base) => {
      const get = (p, o = {}) => fetch(base + p, { redirect: "manual", headers: { accept: "text/html" }, ...o });
      for (const p of ["/?profile_password=x", "/?whose=child&name=Miha&birth_year=2014&profile_password=skrito1&other_pw_7=skrito2&consent=on", "/?password=skrito3", "/index.html?birth_date=2000-01-01"]) {
        const r = await get(p);
        assert.equal(r.status, 303, p);
        assert.equal(r.headers.get("location"), p.split("?")[0], p);
        assert.equal(r.headers.get("cache-control"), "no-store", p);
      }
      assert.equal((await get("/?password=x", { method: "HEAD" })).status, 303, "HEAD");
      // Brez odprte preusmeritve: cilj je vedno pot na istem gostitelju.
      assert.equal((await get("//drug.example/?password=x")).headers.get("location"), "/drug.example/");
      for (const p of ["/vabilo?koda=abc", "/?days=7", "/?utm_source=splet&vir=pilot", "/starsi.html?ime=Miha&prosnja=1", "/?geslo=abc"]) {
        const r = await get(p);
        assert.equal(r.status, 200, p);
        assert.equal(r.headers.get("location"), null, p);
      }
      const v = await get("/api/auth/verify?token=abc");
      assert.notEqual(v.status, 303);
      assert.match(v.headers.get("location") || "", /verified=/, "potrditvena povezava gre na svojo pot");
      // Obrazec brez poslušalca (method="post") pride na trenutno pot: strežnik ga zavrne in ničesar ne zapiše.
      const post = await get("/", { method: "POST", headers: { "content-type": "application/x-www-form-urlencoded", accept: "text/html" }, body: "name=Miha&profile_password=skrito4" });
      assert.equal(post.status, 404);
    });
  } finally {
    console.warn = warn;
    console.log = log;
  }
  assert.deepEqual(dnevnik.filter((l) => /skrito|Miha|birth_/.test(l)), []);
});

test("telefon, ista seja strani: registracija, prvi profil, Račun → »Dodaj profil« gre prek POST /api/students", { skip: !playwright && "Playwright ni nameščen", timeout: 180_000 }, async () => {
  await streznik(async (base, db) => {
    const browser = await playwright.chromium.launch();
    try {
      const ctx = await browser.newContext({ viewport: { width: 390, height: 844 }, hasTouch: true, isMobile: true, locale: "sl-SI", timezoneId: "Europe/Ljubljana", serviceWorkers: "block" });
      await ctx.addInitScript(() => localStorage.setItem("evklid.tour", "1"));
      const p = await ctx.newPage();
      const errors = [];
      const zPoizvedbo = [];
      p.on("pageerror", (e) => errors.push(e.message));
      p.on("request", (r) => r.isNavigationRequest() && new URL(r.url()).search && zPoizvedbo.push(r.url()));
      await p.goto(base + "/#registracija");
      const f = p.locator("#auth-form");
      await f.locator('button[type="submit"]').waitFor({ timeout: 30_000 });
      await f.locator('[name="name"]').fill("Maja");
      await f.locator('[name="email"]').fill("maja@primer.si");
      await f.locator('[name="password"]').fill("geslo12345");
      await f.locator('[name="birth_date"]').fill("1990-03-03");
      for (const box of await f.locator('input[type="checkbox"][required]').all()) await box.check();
      await f.locator('button[type="submit"]').click();

      // Prvi profil (zame) na zaslonu »Ustvari profil« (#view-auth).
      const prvi = p.locator("#view-auth #child-form");
      await prvi.waitFor({ timeout: 30_000 });
      await prvi.locator('input[name="whose"][value="self"]').check();
      for (let i = 0; i < 4 && (await prvi.locator(".lp-opt").count()); i++) {
        await prvi.locator(".lp-opt").nth(i === 0 ? 1 : 0).click();
        await p.waitForTimeout(150);
      }
      for (const c of await prvi.locator("input[type=checkbox][required]:visible").all()) await c.check();
      await prvi.locator('button[type="submit"]').click();
      await p.waitForFunction(() => !document.body.classList.contains("auth-mode") && window.evklid?.showView, null, { timeout: 60_000 });
      assert.equal(await p.evaluate(() => document.querySelector("#view-auth").childElementCount), 0, "po koncu načina auth je #view-auth prazen");

      // Drugi profil potrebuje potrjen e-naslov (#747).
      db.prepare("UPDATE parents SET email_verified_at = datetime('now') WHERE email = ?").run("maja@primer.si");
      await p.evaluate(() => document.querySelector("#account-tab").click());
      const summary = p.locator("#view-account details > summary", { hasText: "Dodaj profil" });
      await summary.waitFor({ timeout: 30_000 });
      await summary.click();
      assert.equal(await p.evaluate(() => document.querySelectorAll("#child-form").length), 1, "en sam #child-form v dokumentu");
      const A = p.locator("#view-account #child-form");
      await A.locator('input[name="whose"][value="child"]').check();
      await A.locator('input[name="name"]').fill("Miha");
      await A.locator('.lp-opt[data-val="OSNOVNA_SOLA"]').click();
      await A.locator('.lp-opt[data-val="7. razred"]').click();
      await A.locator('select[name="birth_year"]').selectOption({ index: 6 });
      for (const el of await A.locator('input[type="password"]').all()) await el.fill("geslo-profila-1");
      await A.locator('input[name="consent"]').check();
      const odziv = p.waitForResponse((r) => r.request().method() === "POST" && new URL(r.url()).pathname === "/api/students", { timeout: 20_000 }).catch(() => null);
      await A.locator('button[type="submit"]').tap();
      const r = await odziv;
      assert.ok(r, "POST /api/students");
      assert.equal(r.status(), 201);
      assert.equal(db.prepare("SELECT COUNT(*) AS n FROM students").get().n, 2);
      await p.waitForTimeout(500);
      assert.deepEqual(zPoizvedbo, [], "nobena navigacija s poizvedbo");
      assert.equal(new URL(p.url()).search, "");
      assert.deepEqual(errors, []);
      await ctx.close();
    } finally {
      await browser.close();
    }
  });
});
