// AUDIT-270: kviz v zapiskih. Odgovor strežnika na zadnje vprašanje starega kviza, ki pride, ko je na zaslonu že nov
// kviz, ne zapiše izida starega v novega.
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 120000 };
test.after(() => chromium?.close());

const zapiskiCardsFn = async () => ({ unrelated: false, outside: false, title: "Ohmov zakon", cards: [{ front: "Ohmov zakon?", back: "$U = R \\cdot I$", checked: true }], usage: [] });

test("AUDIT-270: pozen odgovor starega kviza ne zapiše izida v nov kviz", opts, async () => {
  const server = createApp(openDb(":memory:"), { scheduler: false, zapiskiCardsFn, log: { error() {}, warn() {}, info() {} } }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const post = (p, body) => fetch(base + p, { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(body) }).then((r) => r.json());
  const ctx = await chromium.newContext({ viewport: { width: 1000, height: 800 }, serviceWorkers: "block", locale: "sl-SI" });
  try {
    const { id } = await post("/api/students", { name: "Eva", settings: { educational_track: "OSNOVNA_SOLA", curriculum_level: "9. razred", subject: "FIZ", interests: [] } });
    const { note } = await post(`/api/students/${id}/zapiski`, { pages: [{ text: "Ohmov zakon\nU = R · I\nUpor merimo v ohmih.", kind: "besedilo" }], keep: true });
    const p = await ctx.newPage();
    p.setDefaultTimeout(20000);
    const errors = [];
    p.on("pageerror", (e) => errors.push(e.message));
    await p.addInitScript((sid) => (localStorage.setItem("studentId", String(sid)), localStorage.setItem("evklid.tour", "1")), id);
    let zadrzi = null;
    let oddaj = 0;
    await p.route("**/zapiski/kviz", async (r) => {
      oddaj++;
      if (zadrzi) await zadrzi;
      return r.continue();
    });
    await p.goto(base + "/");
    await p.waitForSelector("#view-path #xp-card .hero", { timeout: 60000 });
    await p.evaluate(() => window.evklid.showView("cards"));
    await p.click("#view-cards [data-notes]");
    await p.click(`.zap-row[data-id="${note.id}"] [data-act="open"]`);
    await p.locator(".zap-opt").first().waitFor();
    const n = await p.locator(".zap-q").count();
    assert.ok(n > 1);
    const odgovori = (i) => p.locator(".zap-q").nth(i).locator(".zap-opt").first().click();
    const odgovorjenih = (k) => p.waitForFunction((x) => [...document.querySelectorAll(".zap-fb")].filter((f) => f.textContent).length === x, k);
    for (let i = 0; i < n - 1; i++) await odgovori(i), await odgovorjenih(i + 1);
    let spusti;
    zadrzi = new Promise((ok) => (spusti = ok));
    const odziv = p.waitForResponse("**/zapiski/kviz");
    await odgovori(n - 1);
    // Oznaka na starem izrisu: ko je ni več, je na zaslonu nov kviz.
    await p.evaluate(() => (document.querySelector(".zap-quiz").dataset.star = "1"));
    await p.click("[data-again]");
    await p.waitForFunction(() => document.querySelector(".zap-opt") && !document.querySelector("[data-star]"));
    spusti();
    zadrzi = null;
    await (await odziv).finished();
    await p.waitForTimeout(300);
    assert.equal(oddaj, n);
    assert.equal(await p.locator(".zap-score").innerText(), "", "nov kviz še nima izida");
    assert.equal(await p.locator(".zap-right, .zap-bad").count(), 0);
    // Nov kviz dobi svoj izid, ko je rešen.
    const m = await p.locator(".zap-q").count();
    for (let i = 0; i < m; i++) await odgovori(i), await odgovorjenih(i + 1);
    assert.match(await p.locator(".zap-score").innerText(), new RegExp(`\\b${m}\\b`));
    assert.deepEqual(errors, []);
  } finally {
    await ctx.close();
    server.close();
  }
});
