// Pola na čas (AUDIT-139): med pisanjem (telefon zaklenjen, učenec piše v zvezek) nova različica aplikacije strani ne
// osveži (app.js reloadIfNewer → simWriting); če se stran vseeno osveži (ročno), se pola sama odpre na istem mestu,
// ker je stanje že v napravi (vadnica.js restoreSim). Zaprta pola se ne odpre sama, osvežitev takrat poteka kot prej.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { createRequire } from "node:module";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";
import { maturaDatum } from "../../public/napredek/goal-data.js";
import { appIzvor } from "../pomocniki/app-izvor.js"; // public/app.js z deli v public/aplikacija/

const src = (f) => fs.readFileSync(new URL(`../../public/${f}`, import.meta.url), "utf8");

test("oznaka odprte pole ima v app.js in vadnica.js isti ključ", () => {
  const vad = src("vaja/vadnica.js").match(/const SIM_OPEN = "([^"]+)"/)?.[1];
  assert.ok(vad?.startsWith("evklid."));
  assert.ok(appIzvor().includes(`sessionStorage.getItem("${vad}")`));
});

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 180000 };

// Vrnitev v aplikacijo po več kot minuti v ozadju (sprožilec samodejne posodobitve, app.js visibilitychange).
const vrnitevPoMinuti = () => {
  let vis = "hidden";
  Object.defineProperty(document, "visibilityState", { configurable: true, get: () => vis });
  Object.defineProperty(document, "hidden", { configurable: true, get: () => vis === "hidden" });
  document.dispatchEvent(new Event("visibilitychange"));
  const now = Date.now.bind(Date);
  Date.now = () => now() + 61000;
  vis = "visible";
  document.dispatchEvent(new Event("visibilitychange"));
};

test("pola na čas: nova različica je med pisanjem ne zapre, ročna osvežitev jo odpre na istem mestu", opts, async () => {
  const store = openDb(":memory:");
  const app = createApp(store, { scheduler: false, log: { error() {}, warn() {}, info() {} } });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const ctx = await chromium.newContext({ viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true, locale: "sl-SI", serviceWorkers: "block" });
  try {
    const page = await ctx.newPage();
    const napake = [];
    page.on("pageerror", (e) => napake.push(e.message));
    const settings = { educational_track: "SREDNJA_SOLA", curriculum_level: "4. letnik OR", subject: "MAT", goal: "matura", goal_date: maturaDatum(), goal_reminder: false, interests: [], tour_version: 9, first_task: 1 };
    const sid = Number(store.db.prepare("INSERT INTO students (name, settings) VALUES ('Bor', ?)").run(JSON.stringify(settings)).lastInsertRowid);
    await page.goto(base + "/");
    await page.evaluate((id) => localStorage.setItem("studentId", String(id)), sid);
    await page.goto(base + "/");
    await page.waitForSelector("#view-path:not([hidden])", { timeout: 20000 });

    // Pretekle pole na strani NPZ in matura: »Reši na čas« → izpitna pola → pisanje (ura teče).
    await page.evaluate(() => import("/app.js").then((m) => m.showView("exams")));
    await page.click("#exams-content [data-pp-sim]");
    await page.click(".op-sim [data-sim-start]");
    await page.waitForSelector(".op-sim .op-timer");
    const stanje = () => page.evaluate(() => Object.keys(localStorage).filter((k) => k.startsWith("evklid.sim.")).map((k) => JSON.parse(localStorage.getItem(k) || "null")).filter(Boolean));
    const [prej] = await stanje();
    assert.equal(prej.phase, "write");
    await page.evaluate(() => (document.querySelector(".op-sim .pv-scroll").scrollTop = 600));
    const y = await page.evaluate(() => document.querySelector(".op-sim .pv-scroll").scrollTop);
    assert.ok(y > 300, `pola se da pomakniti (${y})`);

    // 1) Strežnik ima novo različico, učenec se vrne po minuti: stran se ne osveži, pola ostane odprta.
    const nova = (route) => route.fulfill({ status: 200, contentType: "application/json", body: JSON.stringify({ datoteke: "nova-razlicica", razlicica: "nova-razlicica" }) });
    await page.route("**/healthz/stanje", nova);
    await page.evaluate(() => (window.__ista = 1));
    await page.evaluate(vrnitevPoMinuti);
    await page.waitForTimeout(4000);
    assert.equal(await page.evaluate(() => window.__ista), 1, "stran se med pisanjem pole ne osveži");
    assert.equal(await page.locator(".op-sim .op-timer").count(), 1, "pola je še odprta");
    await page.unroute("**/healthz/stanje");

    // 2) Ročna osvežitev: pola se odpre sama, v fazi pisanja, z istim začetkom ure in na istem mestu.
    await page.reload();
    await page.waitForSelector(".op-sim .op-timer", { timeout: 20000 });
    const [po] = await stanje();
    assert.deepEqual([po.pola, po.start, po.phase], [prej.pola, prej.start, "write"]);
    await page.waitForFunction((y) => Math.abs(document.querySelector(".op-sim .pv-scroll").scrollTop - y) < 40, y, { timeout: 5000 });

    // 3) Zaprta pola (×) se po osvežitvi ne odpre sama; brez odprte pole nova različica stran osveži kot prej.
    await page.click(".op-sim [data-op-close]");
    assert.equal(await page.locator(".op-sim").count(), 0);
    await page.route("**/healthz/stanje", nova);
    const nalozena = page.waitForEvent("load", { timeout: 15000 });
    await page.evaluate(vrnitevPoMinuti);
    await nalozena;
    await page.unroute("**/healthz/stanje");
    await page.waitForSelector("#view-exams:not([hidden])", { timeout: 20000 });
    await page.waitForTimeout(2500);
    assert.equal(await page.locator(".op-sim").count(), 0, "zaprta pola se ne odpre sama");
    assert.equal((await stanje())[0]?.start, prej.start, "stanje pole ostane v napravi");
    assert.deepEqual(napake, []);
  } finally {
    await ctx.close();
    server.close();
  }
});

test.after(() => chromium?.close());
