// Obrazec profila in obrazci z geslom: »Dodaj profil« v zavihku Račun v isti seji strani kot registracija (en #child-form,
// oddaja prek POST /api/students), method="post" na obrazcih računa in vseh obrazcih z geslom, strežnik in service worker
// polja takega obrazca v poizvedbi strani preusmerita na isto pot brez poizvedbe.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";
import { openDb } from "../../server/db.js";
import { createApp, POLJA_OBRAZCA } from "../../server/app.js";

const ROOT = path.join(import.meta.dirname, "..", "..");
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
    await fn(`http://127.0.0.1:${server.address().port}`, store.db, server);
  } finally {
    server.close();
  }
}

test("vsak obrazec v account.js in racun.js ter vsak obrazec z geslom v public/ ima method=\"post\"", () => {
  for (const [f, najmanj] of [["public/account.js", 9], ["public/racun.js", 10], ["public/racun-geslo.js", 2]]) { // racun-geslo.js: iz account.js (22. 12. 2026)
    const tags = fs.readFileSync(path.join(ROOT, f), "utf8").match(/<form\b[^>]*>/g) || [];
    assert.ok(tags.length >= najmanj, `${f}: ${tags.length} obrazcev`);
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
      for (const p of ["/?profile_password=x", "/?whose=child&name=Miha&birth_year=2014&profile_password=skrito1&other_pw_7=skrito2&consent=on", "/?password=skrito3", "/index.html?birth_date=2000-01-01", "/?name=Miha&parent_email=x"]) {
        const r = await get(p);
        assert.equal(r.status, 303, p);
        // Relativni cilj (»./…«), ki ga brskalnik razreši na isto pot brez poizvedbe in na istem gostitelju.
        assert.match(r.headers.get("location"), /^\.\//, p);
        const cilj = new URL(r.headers.get("location"), base + p);
        assert.equal(cilj.origin + cilj.pathname + cilj.search, base + p.split("?")[0], p);
        assert.equal(r.headers.get("cache-control"), "no-store", p);
      }
      assert.equal((await get("/?password=x", { method: "HEAD" })).status, 303, "HEAD");
      // Brez odprte preusmeritve: cilj je vedno pot na istem gostitelju.
      for (const p of ["//drug.example/?password=x", "//drug.example?password=x", "/a//drug.example?password=x", "/%2F%2Fdrug.example?password=x", "/%5Cdrug.example?password=x"]) {
        const loc = (await get(p)).headers.get("location");
        assert.match(loc, /^\.\/[^/\\]*$/, p);
        assert.equal(new URL(loc, base + p).origin, new URL(base).origin, p);
      }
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

test("service worker ima isti seznam polj obrazca kot strežnik", () => {
  const sw = fs.readFileSync(path.join(ROOT, "public/sw.js"), "utf8").match(/^const POLJA_OBRAZCA = (\/.+\/);$/m);
  assert.ok(sw, "public/sw.js: const POLJA_OBRAZCA");
  assert.equal(sw[1], String(POLJA_OBRAZCA));
});

const PRAVILA = { skip: !playwright && "Playwright ni nameščen", timeout: 180_000 };
const TELEFON = { viewport: { width: 390, height: 844 }, hasTouch: true, isMobile: true, locale: "sl-SI", timezoneId: "Europe/Ljubljana" };
const jePostStudents = (r) => r.method() === "POST" && new URL(r.url()).pathname === "/api/students";

async function registriraj(p, base, email, rojstvo) {
  await p.goto(base + "/#registracija");
  const f = p.locator("#auth-form");
  await f.locator('button[type="submit"]').waitFor({ timeout: 30_000 });
  await f.locator('[name="name"]').fill("Maja");
  await f.locator('[name="email"]').fill(email);
  await f.locator('[name="password"]').fill("geslo12345");
  await f.locator('[name="birth_date"]').fill(rojstvo);
  for (const box of await f.locator('input[type="checkbox"][required]').all()) await box.check();
  await f.locator('button[type="submit"]').click();
}

// Profil »Zame« na zaslonu »Ustvari profil« (#view-auth); vrne odgovor POST /api/students.
async function profilZame(p) {
  const F = p.locator("#view-auth #child-form");
  await F.waitFor({ timeout: 30_000 });
  await F.locator('input[name="whose"][value="self"]').check();
  for (let i = 0; i < 4 && (await F.locator(".lp-opt").count()); i++) {
    await F.locator(".lp-opt").nth(i === 0 ? 1 : 0).click();
    await p.waitForTimeout(150);
  }
  for (const c of await F.locator("input[type=checkbox][required]:visible").all()) await c.check();
  const odziv = p.waitForResponse((r) => jePostStudents(r.request()), { timeout: 20_000 }).catch(() => null);
  await F.locator('button[type="submit"]').click();
  const r = await odziv;
  // Konec zagona aplikacije (app.js onReady: showView("path")), da poznejši showView ostane.
  await p.waitForFunction(() => !document.body.classList.contains("auth-mode") && window.evklid?.showView && !document.querySelector("#view-path").hidden, null, { timeout: 60_000 });
  return r;
}

async function odpriDodajProfil(p) {
  await p.evaluate(() => document.querySelector("#account-tab").click());
  const summary = p.locator("#view-account details > summary", { hasText: "Dodaj profil" });
  await summary.waitFor({ timeout: 30_000 });
  await summary.click();
  return p.locator("#view-account #child-form");
}

test("telefon, ista seja strani: registracija, prvi profil, Jaz → Nastavitve, Račun → »Dodaj profil« gre prek POST /api/students", PRAVILA, async () => {
  await streznik(async (base, db) => {
    const browser = await playwright.chromium.launch();
    try {
      const ctx = await browser.newContext({ ...TELEFON, serviceWorkers: "block" });
      await ctx.addInitScript(() => localStorage.setItem("evklid.tour", "1"));
      const p = await ctx.newPage();
      const errors = [];
      const zPoizvedbo = [];
      const posti = [];
      p.on("pageerror", (e) => errors.push(e.message));
      p.on("request", (r) => {
        if (r.isNavigationRequest() && new URL(r.url()).search) zPoizvedbo.push(r.url());
        if (jePostStudents(r)) posti.push(r.url());
      });
      await registriraj(p, base, "maja@primer.si", "1990-03-03");
      // Obrazec »Ustvari profil«, kot je bil pred oddajo: spodaj ga vstavimo nazaj kot ostanek v skritem #view-auth.
      await p.locator("#view-auth #child-form").waitFor({ timeout: 30_000 });
      const ostanek = await p.locator("#view-auth #child-form").evaluate((f) => f.outerHTML);
      assert.equal((await profilZame(p))?.status(), 201, "prvi profil");
      assert.equal(await p.evaluate(() => document.querySelector("#view-auth").childElementCount), 0, "po koncu načina auth je #view-auth prazen");

      // Jaz → Nastavitve: gumbi [data-go] strani Jaz niso povezave zaslona prijave (bindLinks veže samo #view-auth).
      await p.evaluate(() => window.evklid.showView("me"));
      await p.locator('#view-me [data-go="settings"]').click();
      await p.locator("#view-settings").waitFor({ state: "visible", timeout: 10_000 });
      assert.equal(await p.evaluate(() => document.body.classList.contains("auth-mode")), false, "Nastavitve, ne zaslon prijave");

      // Drugi profil potrebuje potrjen e-naslov (#747).
      db.prepare("UPDATE parents SET email_verified_at = datetime('now') WHERE email = ?").run("maja@primer.si");
      // Ostanek (obrazec »Ustvari profil« v skritem #view-auth) vstavimo sami: »Dodaj profil« se mora vezati na svoj
      // obrazec v #view-account, ne na prvega #child-form v dokumentu, tudi če bi ostanek kdaj spet nastal.
      await p.evaluate((html) => document.querySelector("#view-auth").insertAdjacentHTML("beforeend", html), ostanek);
      const A = await odpriDodajProfil(p);
      await p.evaluate(() => document.querySelector("#view-auth").replaceChildren());
      assert.equal(await p.evaluate(() => document.querySelectorAll("#child-form").length), 1, "en sam #child-form v dokumentu");
      await A.locator('input[name="whose"][value="child"]').check();
      await A.locator('input[name="name"]').fill("Miha");
      await A.locator('.lp-opt[data-val="OSNOVNA_SOLA"]').click();
      await A.locator('.lp-opt[data-val="7. razred"]').click();
      await A.locator('select[name="birth_year"]').selectOption({ index: 6 });
      for (const el of await A.locator('input[type="password"]').all()) await el.fill("geslo-profila-1");
      await A.locator('input[name="consent"]').check();
      // Počasen strežnik: drugi dotik in »Naprej« tipkovnice (requestSubmit, public/tipkovnica.js) med čakanjem ne
      // ustvarita še enega profila.
      await p.route("**/api/students", async (route) => {
        if (route.request().method() === "POST") await new Promise((r) => setTimeout(r, 1500));
        await route.continue();
      });
      const prej = posti.length;
      const odziv = p.waitForResponse((r) => jePostStudents(r.request()), { timeout: 20_000 }).catch(() => null);
      const gumb = A.locator('button[type="submit"]');
      await gumb.tap();
      await gumb.tap({ force: true });
      await A.evaluate((f) => f.requestSubmit());
      const r = await odziv;
      assert.ok(r, "POST /api/students");
      assert.equal(r.status(), 201);
      await p.waitForTimeout(2500);
      assert.equal(posti.length - prej, 1, "en sam POST /api/students");
      assert.equal(db.prepare("SELECT COUNT(*) AS n FROM students").get().n, 2);
      assert.deepEqual(zPoizvedbo, [], "nobena navigacija s poizvedbo");
      assert.equal(new URL(p.url()).search, "");
      assert.deepEqual(errors, []);
      await ctx.close();
    } finally {
      await browser.close();
    }
  });
});

test("telefon, ista seja strani: vpisan, neoddan »Dodaj profil«, izbris edinega profila → »Ustvari profil« gre prek POST /api/students", PRAVILA, async () => {
  await streznik(async (base, db) => {
    const browser = await playwright.chromium.launch();
    try {
      const ctx = await browser.newContext({ ...TELEFON, serviceWorkers: "block" });
      await ctx.addInitScript(() => localStorage.setItem("evklid.tour", "1"));
      const p = await ctx.newPage();
      p.on("dialog", (d) => d.accept()); // potrditev izbrisa profila
      const errors = [];
      const zPoizvedbo = [];
      p.on("pageerror", (e) => errors.push(e.message));
      p.on("request", (r) => r.isNavigationRequest() && new URL(r.url()).search && zPoizvedbo.push(r.url()));
      await registriraj(p, base, "eva@primer.si", "1990-03-03");
      assert.equal((await profilZame(p))?.status(), 201, "prvi profil");
      db.prepare("UPDATE parents SET email_verified_at = datetime('now') WHERE email = ?").run("eva@primer.si");
      // Račun → »Dodaj profil« vpisan, a ne oddan; izbris edinega profila v Nastavitvah odpre »Ustvari profil« (način auth).
      const neoddan = await odpriDodajProfil(p);
      await neoddan.locator('input[name="whose"][value="child"]').check();
      await neoddan.locator('input[name="name"]').fill("Neoddan");
      for (const el of await neoddan.locator('input[type="password"]').all()) await el.fill("ostanek-gesla");
      await p.evaluate(() => window.evklid.showView("settings"));
      await p.evaluate(() => document.querySelector("#delete-student").click());
      await p.locator("#view-auth #child-form").waitFor({ timeout: 30_000 });
      assert.equal(await p.evaluate(() => document.querySelectorAll("#child-form").length), 1, "po izbrisu en sam #child-form");
      assert.equal(await p.evaluate(() => document.querySelector("#view-account").childElementCount), 0, "v načinu auth je #view-account prazen");
      assert.equal((await profilZame(p))?.status(), 201, "profil po izbrisu");
      assert.equal(db.prepare("SELECT COUNT(*) AS n FROM students").get().n, 1);
      assert.deepEqual(zPoizvedbo, [], "nobena navigacija s poizvedbo");
      assert.deepEqual(errors, []);
      await ctx.close();
    } finally {
      await browser.close();
    }
  });
});

test("telefon: »Vprašaj starše« oddan s tipko »Naprej« (requestSubmit) pošlje staršu, brez navigacije", PRAVILA, async () => {
  await streznik(async (base) => {
    const browser = await playwright.chromium.launch();
    try {
      const ctx = await browser.newContext({ ...TELEFON, serviceWorkers: "block" });
      await ctx.addInitScript(() => localStorage.setItem("evklid.tour", "1"));
      const p = await ctx.newPage();
      const errors = [];
      const nav = [];
      const posti = [];
      p.on("pageerror", (e) => errors.push(e.message));
      p.on("request", (r) => {
        if (r.isNavigationRequest()) nav.push(`${r.method()} ${r.url()}`);
        if (r.method() === "POST" && new URL(r.url()).pathname === "/api/auth/ask-parent") posti.push(r.url());
      });
      await registriraj(p, base, "miha@primer.si", `${new Date().getFullYear() - 10}-03-03`); // 9 ali 10 let, vsako leto
      const f = p.locator("#ask-parent");
      await f.waitFor({ timeout: 30_000 });
      const prej = nav.length;
      await f.locator('[name="name"]').fill("Miha");
      await f.locator('[name="parent_email"]').fill("mama@primer.si");
      // Tako odda obrazec Evklidova tipkovnica, ko za poljem ni več polja (public/tipkovnica.js submitForm).
      await f.evaluate((form) => form.requestSubmit());
      await p.waitForTimeout(1000);
      assert.deepEqual(nav.slice(prej), [], "brez navigacije");
      assert.equal(posti.length, 1, "POST /api/auth/ask-parent");
      assert.equal(await p.locator("#view-auth h1").textContent(), "Vprašaj starše");
      assert.deepEqual(errors, []);
      await ctx.close();
    } finally {
      await browser.close();
    }
  });
});

test("service worker: navigacija s polji obrazca gre na isto pot brez poizvedbe", PRAVILA, async () => {
  await streznik(async (base, _db, server) => {
    const naStrezniku = [];
    server.prependListener("request", (req) => /SKRITO/.test(`${req.url} ${req.headers.referer || ""}`) && naStrezniku.push(`${req.method} ${req.url} referer=${req.headers.referer || "-"}`));
    const browser = await playwright.chromium.launch();
    try {
      const ctx = await browser.newContext({ ...TELEFON, serviceWorkers: "allow" });
      await ctx.addInitScript(() => localStorage.setItem("evklid.tour", "1"));
      const p = await ctx.newPage();
      await p.goto(base + "/");
      await p.waitForFunction(() => navigator.serviceWorker?.controller, null, { timeout: 30_000 });
      // Kopija vstopne strani je shranjena: navigacijo na / postreže service worker in strežnik je ne vidi.
      const kopija = () => p.evaluate(async () => !!(await caches.match("/")));
      for (let i = 0; i < 60 && !(await kopija()); i++) await p.waitForTimeout(250);
      assert.ok(await kopija(), "kopija vstopne strani");
      const naslovi = [];
      p.on("framenavigated", (fr) => fr === p.mainFrame() && naslovi.push(fr.url()));
      await p.goto(base + "/?whose=child&name=Miha&birth_year=2014&profile_password=SKRITO1&other_pw_1=SKRITO2&consent=on");
      assert.equal(p.url(), base + "/");
      await p.waitForFunction(() => window.evklid?.showView || document.querySelector("#view-auth:not([hidden]) *"), null, { timeout: 30_000 });
      await p.waitForTimeout(1500); // zagon aplikacije
      const kljuci = await p.evaluate(async () => {
        const out = [];
        for (const n of await caches.keys()) for (const k of await (await caches.open(n)).keys()) if (/SKRITO/.test(k.url)) out.push(k.url);
        return out;
      });
      assert.deepEqual(naslovi.filter((u) => /SKRITO/.test(u)), [], "stran se ne odpre na naslovu s poizvedbo");
      assert.deepEqual(naStrezniku, [], "zahteve na strežnik");
      assert.deepEqual(kljuci, [], "ključi v predpomnilniku");
      await ctx.close();
    } finally {
      await browser.close();
    }
  });
});
