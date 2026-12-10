// Zvezek ob odjavi (AUDIT-179): strani, ki še čakajo na strežnik (IndexedDB »evklid-zvezek«), gredo pred odjavo na
// strežnik; kar strežnik ne sprejme (brez povezave), odjava brez potrditve ne izbriše. Prava aplikacija v Chromiumu.
// Merilo: izgubljene strani ob odjavi (manjše je boljše, cilj 0).
import test from "node:test";
import assert from "node:assert/strict";
import crypto from "node:crypto";
import { createRequire } from "node:module";
import { openDb } from "../server/db.js";
import { createApp } from "../server/app.js";
import SL from "../public/i18n/sl.js";

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 240000 };
test.after(() => chromium?.close());
const quiet = { error() {}, warn() {}, info() {}, log() {} };
const A = "zvezek@primer.si";

async function withServer(fn) {
  const prej = [process.env.EVKLID_ZVEZEK_EMAILS, process.env.EVKLID_DATA_KEY];
  process.env.EVKLID_ZVEZEK_EMAILS = A;
  process.env.EVKLID_DATA_KEY = crypto.randomBytes(32).toString("base64");
  const store = openDb(":memory:");
  const server = createApp(store, { accounts: true, scheduler: false, log: quiet }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const jar = {};
  const c = async (path, o = {}) => {
    const res = await fetch(base + path, { method: o.method || "GET", redirect: "manual", headers: { "Content-Type": "application/json", cookie: Object.entries(jar).map(([k, v]) => `${k}=${v}`).join("; ") }, body: o.body ? JSON.stringify(o.body) : undefined });
    for (const ck of res.headers.getSetCookie()) {
      const [kv] = ck.split(";");
      jar[kv.slice(0, kv.indexOf("="))] = kv.slice(kv.indexOf("=") + 1);
    }
    return { status: res.status, body: await res.json().catch(() => null) };
  };
  try {
    const r = await c("/api/auth/register", { method: "POST", body: { email: A, password: "geslo1234", accept_privacy: true, birth_date: "1985-04-12" } });
    assert.equal(r.status, 201, JSON.stringify(r.body));
    const u = new URL(r.body.dev_verify_url);
    await c(u.pathname + u.search);
    const s = await c("/api/students", { method: "POST", body: { name: "Ana", birth_year: new Date().getFullYear() - 17, consent: true } });
    assert.equal(s.status, 201, JSON.stringify(s.body));
    await c(`/api/students/${s.body.id}`, { method: "PUT", body: { settings: { interests: [], game_childhood: [], tour_version: 99 } } });
    await c(`/api/students/${s.body.id}/anketa-teden/pozneje`, { method: "POST", body: {} });
    await fn({ base, c, jar, sid: s.body.id });
  } finally {
    await new Promise((r) => server.close(r));
    store.db.close();
    for (const [k, v] of [["EVKLID_ZVEZEK_EMAILS", prej[0]], ["EVKLID_DATA_KEY", prej[1]]]) if (v === undefined) delete process.env[k];
    else process.env[k] = v;
  }
}

// Poteza pisala v točkah strani (kamera pogona: .zv-oder data-kamera).
async function poteza(p, a, b) {
  await p.evaluate(
    async ([a, b]) => {
      const oder = document.querySelector(".zv-oder");
      const r = oder.getBoundingClientRect();
      const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
      const ev = (type, [x, y]) => oder.dispatchEvent(new PointerEvent(type, { bubbles: true, cancelable: true, pointerId: 7, pointerType: "pen", isPrimary: true, pressure: type === "pointerup" ? 0 : 0.6, buttons: type === "pointerup" ? 0 : 1, clientX: r.left + (x - kx) * ks, clientY: r.top + (y - ky) * ks }));
      ev("pointerdown", a);
      for (let i = 1; i <= 20; i++) {
        ev("pointermove", [a[0] + ((b[0] - a[0]) * i) / 20, a[1] + ((b[1] - a[1]) * i) / 20]);
        await new Promise((ok) => setTimeout(ok, 4));
      }
      ev("pointerup", b);
    },
    [a, b],
  );
}
const naNapravi = (p) =>
  p.evaluate(
    () =>
      new Promise((ok) => {
        const r = indexedDB.open("evklid-zvezek");
        r.onsuccess = () => {
          const q = r.result.transaction("vrsta").objectStore("vrsta").getAll();
          q.onsuccess = () => (r.result.close(), ok(q.result.map((v) => v.vsebina.poteze.length)));
        };
      }),
  );

test("odjava: stran, ki čaka na strežnik, gre pred odjavo nanj; brez povezave odjava brez potrditve ne izbriše ničesar", opts, async () => {
  await withServer(async ({ base, c, jar, sid }) => {
    const z = (await c(`/api/students/${sid}/zvezek`, { method: "POST", body: { naslov: "Odjava" } })).body.zvezek;
    const ctx = await chromium.newContext({ locale: "sl-SI", serviceWorkers: "block", reducedMotion: "reduce", viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    await ctx.addCookies(Object.entries(jar).map(([name, value]) => ({ name, value, url: base })));
    await ctx.addInitScript((id) => {
      localStorage.setItem("evklid.tour", "done");
      localStorage.setItem("evklid.lang", "sl");
      localStorage.setItem("studentId", String(id));
    }, sid);
    const p = await ctx.newPage();
    const napake = [];
    p.on("pageerror", (e) => napake.push(e.message));
    const dialogi = [];
    p.on("dialog", (d) => (dialogi.push(d.message()), d.dismiss()));
    try {
      await p.goto(base + "/");
      await p.waitForFunction(() => !document.documentElement.hasAttribute("data-zacetek") && !!document.querySelector("#view-path:not([hidden]), #view-me"), null, { timeout: 60000 });
      await p.evaluate(() => (document.querySelector('#tabbar [data-view="me"]:not([hidden])') || document.querySelector('[data-view="me"]'))?.click());
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await poteza(p, [120, 200], [400, 260]);
      await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "saved", null, { timeout: 15000 });

      // Strežnik ne dosegljiv za strani: druga poteza ostane na napravi.
      await p.route("**/zvezek/*/strani/*", (r) => r.abort("internetdisconnected"));
      await poteza(p, [120, 500], [400, 560]);
      await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "offline", null, { timeout: 15000 });
      assert.deepEqual(await naNapravi(p), [2]);

      // Odjava brez povezave: obvestilo, brez vprašanja; učenec ostane prijavljen, stran ostane na napravi.
      await p.evaluate(() => document.querySelector('#view-me [data-go="account"]').click());
      await p.waitForSelector("#view-account:not([hidden]) #logout-btn", { timeout: 30000 });
      await p.click("#logout-btn");
      await p.waitForFunction((b) => document.querySelector("#toast:not([hidden])")?.textContent === b, SL["lock.offline"], { timeout: 20000 });
      assert.deepEqual(dialogi, [], "brez povezave ni vprašanja");
      assert.deepEqual(await naNapravi(p), [2], "stran ostane na napravi");

      // Strežnik stran zavrne (ne povezava): vprašanje; »Prekliči« pusti stran na napravi in učenca prijavljenega.
      await p.unroute("**/zvezek/*/strani/*");
      await p.route("**/zvezek/*/strani/*", (r) => r.fulfill({ status: 400, contentType: "application/json", body: JSON.stringify({ error: "x", code: "zvezek_neveljavno" }) }));
      const dialog = p.waitForEvent("dialog", { timeout: 20000 });
      await p.evaluate(() => document.querySelector("#logout-btn").click()); // obvestilo lahko prekriva gumb
      await dialog;
      assert.deepEqual(dialogi, [SL["logout.zvezekUnsaved"].one.replace("{n}", "1")]);
      await p.waitForTimeout(500);
      assert.equal(p.url().includes("odjava=1"), false, "brez potrditve ni odjave");
      assert.deepEqual(await naNapravi(p), [2], "stran ostane na napravi");

      // Povezava je spet tu, aplikacija na novo naložena (zvezek ni odprt, shramba se naloži šele ob odjavi): odjava
      // najprej pošlje stran, nato odjavi (brez vprašanja).
      await p.unroute("**/zvezek/*/strani/*");
      await p.goto(base + "/");
      await p.waitForFunction(() => !document.documentElement.hasAttribute("data-zacetek") && !!document.querySelector("#view-path:not([hidden]), #view-me"), null, { timeout: 60000 });
      assert.equal(await p.evaluate(() => typeof globalThis.evklidZvezekPredOdjavo), "undefined", "shramba zvezka ni naložena");
      await p.evaluate(() => (document.querySelector('#tabbar [data-view="me"]:not([hidden])') || document.querySelector('[data-view="me"]'))?.click());
      await p.evaluate(() => document.querySelector('#view-me [data-go="account"]').click());
      await p.waitForSelector("#view-account:not([hidden]) #logout-btn", { timeout: 30000 });
      await Promise.all([p.waitForURL(/odjava=1/, { timeout: 30000 }), p.evaluate(() => document.querySelector("#logout-btn").click())]);
      assert.equal(dialogi.length, 1, "brez vprašanja");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
    // Prijava znova: stran z obema potezama je na strežniku.
    assert.equal((await c("/api/auth/login", { method: "POST", body: { email: A, password: "geslo1234" } })).status, 200);
    const s = (await c(`/api/students/${sid}/zvezek/${z.id}`)).body;
    assert.equal(s.strani[0].vsebina.poteze.length, 2, "izgubljenih strani: 0");
  });
});
