// AUDIT-415: ista pola na čas v dveh zavihkih. Ocene in odgovori enega zavihka ne prepišejo drugega.
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";
import { maturaDatum } from "../../public/goal-data.js";

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 180000 };
const POLA = "MATURA-MAT-OR-2026-spomladanski";

// brezDogodka: drugi zavihek dogodka »storage« ne dobi (zamrznjen v ozadju), zato stanje prevzame šele ob kliku.
async function okolje(fn, { brezDogodka = false } = {}) {
  const store = openDb(":memory:");
  const server = createApp(store, { scheduler: false, log: { error() {}, warn() {}, info() {} } }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const ctx = await chromium.newContext({ viewport: { width: 390, height: 844 }, locale: "sl-SI", serviceWorkers: "block" });
  if (brezDogodka) await ctx.addInitScript(() => window.addEventListener("storage", (e) => e.stopImmediatePropagation(), true));
  try {
    const napake = [];
    const settings = { educational_track: "SREDNJA_SOLA", curriculum_level: "4. letnik OR", subject: "MAT", goal: "matura", goal_date: maturaDatum(), goal_reminder: false, interests: [], tour_version: 9, first_task: 1 };
    const sid = Number(store.db.prepare("INSERT INTO students (name, settings) VALUES ('Bor', ?)").run(JSON.stringify(settings)).lastInsertRowid);
    const zavihek = async () => {
      const p = await ctx.newPage();
      p.on("pageerror", (e) => napake.push(e.message));
      await p.goto(base + "/");
      await p.evaluate((id) => localStorage.setItem("studentId", String(id)), sid);
      await p.goto(base + "/");
      await p.waitForSelector("main.view:not([hidden])", { timeout: 20000 });
      await p.evaluate(() => import("/app.js").then((m) => m.showView("exams")));
      await p.click(`#exams-content [data-sim-id="${POLA}"]`);
      await p.waitForSelector(".op-sim");
      return p;
    };
    const stanje = (p) => p.evaluate(() => Object.keys(localStorage).filter((k) => k.startsWith("evklid.sim.")).map((k) => JSON.parse(localStorage.getItem(k) || "null")).filter(Boolean)[0] ?? null);
    const tocka = (p, i, n = 1) => p.locator(".op-sim [data-op]").nth(i).locator(`[data-sim-pt="${n}"]`);
    await fn({ store, zavihek, stanje, tocka, sid });
    assert.deepEqual(napake, []);
  } finally {
    await ctx.close();
    server.close();
  }
}

for (const brezDogodka of [false, true])
  test(`AUDIT-415: oceni dveh nalog iz dveh zavihkov ostaneta in gresta v rezultat${brezDogodka ? " (zavihek v ozadju ne dobi dogodka)" : ""}`, opts, () =>
    okolje(async ({ store, zavihek, stanje, tocka }) => {
      const a = await zavihek();
      await a.click(".op-sim [data-sim-start]");
      await a.click(".op-sim [data-sim-finish]");
      await a.waitForSelector(".op-sim [data-sim-save]");
      const b = await zavihek();
      await b.waitForSelector(".op-sim [data-sim-save]");
      await tocka(a, 0).click();
      await tocka(b, 1).click();
      assert.equal(Object.keys((await stanje(b)).pts).length, 2, "obe oceni sta v napravi");
      assert.equal(await tocka(b, 0).getAttribute("aria-pressed"), "true", "B pokaže tudi oceno iz A");
      // A spremeni oceno iz B: velja zadnja.
      await tocka(a, 1, 0).click();
      assert.deepEqual(Object.values((await stanje(a)).pts), [1, 0]);
      await tocka(a, 1, 1).click();
      await a.click(".op-sim [data-sim-save]");
      await a.waitForSelector(".op-sim-result");
      const vrstice = store.db.prepare("SELECT params FROM sessions WHERE kind = 'pola'").all();
      assert.equal(vrstice.length, 1);
      assert.equal(JSON.parse(vrstice[0].params).points, 2, vrstice[0].params.slice(0, 300));
      // B po shranitvi v A starega pisanja ne obudi.
      if (brezDogodka) await tocka(b, 2).click();
      await b.waitForSelector(".op-sim [data-sim-start]");
      assert.equal(await stanje(b), null);
    }, { brezDogodka }));

test("AUDIT-415: čas v drugem zavihku ne prepiše ocen, novo pisanje ne prepiše začetega", opts, () =>
  okolje(async ({ zavihek, stanje, tocka }) => {
    const a = await zavihek();
    const b = await zavihek(); // oba na uvodu
    await a.click(".op-sim [data-sim-start]");
    const { start } = await stanje(a);
    await b.click(".op-sim [data-sim-start]");
    await b.waitForSelector(".op-sim .op-timer");
    assert.equal((await stanje(b)).start, start, "B nadaljuje pisanje iz A");
    await a.click(".op-sim [data-sim-finish]");
    await tocka(a, 0).click();
    await b.click(".op-sim [data-sim-finish]", { timeout: 2000 }).catch(() => {}); // zavihek B je morda že pri ocenjevanju
    await b.waitForSelector(".op-sim [data-sim-save]");
    assert.equal(Object.keys((await stanje(b)).pts).length, 1, "ocena iz A ostane");
  }, { brezDogodka: true }));

test("AUDIT-415: med shranjevanjem v A shrani in začne znova B; A pokaže rezultat, novo pisanje ostane", opts, () =>
  okolje(async ({ store, zavihek, stanje, tocka }) => {
    const a = await zavihek();
    await a.click(".op-sim [data-sim-start]");
    await a.click(".op-sim [data-sim-finish]");
    await tocka(a, 0).click();
    const b = await zavihek();
    await b.waitForSelector(".op-sim [data-sim-save]");
    let spusti;
    const caka = new Promise((ok) => (spusti = ok));
    let ujeta;
    const prislo = new Promise((ok) => (ujeta = ok));
    await a.route(/\/api\/.*(pola|sim)/, async (r) => {
      if (r.request().method() !== "POST") return r.continue();
      ujeta();
      await caka;
      return r.continue();
    });
    await a.click(".op-sim [data-sim-save]");
    await prislo;
    await b.click(".op-sim [data-sim-save]");
    await b.waitForSelector(".op-sim-result");
    await b.click(".op-sim-end [data-op-close]");
    await b.click(`#exams-content [data-sim-id="${POLA}"]`);
    await b.click(".op-sim [data-sim-start]");
    const { start } = await stanje(b);
    await tocka(a, 1).click(); // klik med shranjevanjem ne obudi starega pisanja
    assert.equal((await stanje(b))?.start, start);
    spusti();
    await a.waitForSelector(".op-sim-result", { timeout: 15000 });
    assert.equal((await stanje(b))?.start, start, "novo pisanje iz B ostane v napravi");
    assert.equal(store.db.prepare("SELECT COUNT(*) n FROM sessions WHERE kind = 'pola'").get().n, 1, "isto pisanje se zapiše enkrat");
  }));

test.after(() => chromium?.close());
