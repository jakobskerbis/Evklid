// Zgornja vrstica na računalniku sledi cilju kot četrto mesto spodnje vrstice na telefonu (UX-111, j 1. 12. 2026):
// pri cilju matura (NPZ v OŠ) je šesti zavihek »Matura« (»NPZ«) na mestu Tekmovanj, Tekmovanja so pod »Jaz«;
// drug cilj ostane po starem. Shranjeni red zavihkov in premična okna delajo naprej, telefon je nespremenjen.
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
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 180000 };

const settings = (goal, extra = {}) => ({ educational_track: "SREDNJA_SOLA", curriculum_level: "4. letnik OR", subject: "MAT", goal, goal_date: "", goal_reminder: false, matura_offer: 1, interests: [], tour_version: 99, first_task: 1, ...extra });
// Vidni zavihki zgornje vrstice po vrsti (skriti in tisti pod »Jaz« nimajo okvirja).
const topTabs = (p) => p.$$eval(".topbar .tabs .tab", (ts) => ts.filter((t) => t.getClientRects().length).map((t) => t.dataset.view));

test("računalnik: pri cilju matura zavihek Matura namesto Tekmovanj, Tekmovanja pod Jaz; drug cilj po starem", opts, async () => {
  const store = openDb(":memory:");
  const app = createApp(store, { scheduler: false, log: { error() {}, warn() {}, info() {} } });
  const server = app.listen(0);
  // Strežnik se zapre tudi, ko pade trditev v delu za računalnik (sicer test obvisi do časovne meje).
  try {
    await preveri(store, server);
  } finally {
    server.close();
  }
});

async function preveri(store, server) {
  const base = `http://127.0.0.1:${server.address().port}`;
  const add = (name, s) => Number(store.db.prepare("INSERT INTO students (name, settings) VALUES (?, ?)").run(name, JSON.stringify(s)).lastInsertRowid);
  const ana = add("Ana", settings("matura"));
  const bor = add("Bor", settings("sprotno"));
  const cene = add("Cene", settings("npz", { educational_track: "OSNOVNA_SOLA", curriculum_level: "9. razred" }));
  const ctx = await chromium.newContext({ viewport: { width: 1440, height: 900 }, locale: "sl-SI", serviceWorkers: "block" });
  const napake = [];
  const open = async (p, id) => {
    await p.evaluate((id) => localStorage.setItem("studentId", String(id)), id);
    await p.goto(base + "/");
    await p.waitForSelector("#view-path:not([hidden]) #path-content .unit", { timeout: 20000 });
  };
  try {
    const p = await ctx.newPage();
    p.on("pageerror", (e) => napake.push(e.message));
    await p.goto(base + "/");

    // 1) Cilj matura: šesti zavihek je »Matura« (pred Jaz), Tekmovanj zgoraj ni.
    await open(p, ana);
    assert.deepEqual(await topTabs(p), ["path", "uci", "chat", "scan", "graph", "exams", "me"]);
    assert.equal((await p.innerText("#exams-tab")).trim(), "Matura");
    await p.click("#exams-tab");
    await p.waitForSelector("#view-exams:not([hidden])");
    assert.equal(await p.getAttribute("#exams-tab", "aria-current"), "page");
    assert.equal(await p.locator("#me-tab-top.active").count(), 0, "Jaz ni izbran, ko je odprta Matura");
    // Tekmovanja so pod Jaz (vrstica na strani Jaz), NPZ in matura tam ni (je zgoraj).
    await p.click("#me-tab-top");
    await p.waitForSelector("#view-me:not([hidden])");
    assert.equal(await p.locator("#me-exams").isVisible(), false, "Matura je zgoraj, ne pod Jaz");
    await p.click("#me-competition");
    await p.waitForSelector("#view-competition:not([hidden])");
    assert.equal(await p.getAttribute("#me-tab-top", "aria-current"), "page", "Tekmovanja so pod Jaz");
    // Premična okna: Matura se odpre kot okno z imenom zavihka; okno Tekmovanj dobi piko na Jaz.
    await p.click('.topbar .tab[data-view="path"]');
    assert.ok(await p.evaluate(() => window.evklid.openWindow("exams")));
    await p.waitForSelector('.okno[data-view="exams"] #view-exams');
    assert.equal((await p.innerText('.okno[data-view="exams"] .okno-title')).trim(), "Matura");
    await p.evaluate(() => window.evklid.closeWindow("exams"));
    assert.ok(await p.evaluate(() => window.evklid.openWindow("competition")));
    await p.waitForSelector('.okno[data-view="competition"] #view-competition');
    assert.equal(await p.locator("#me-tab-top.floating").count(), 1, "pika na Jaz za okno Tekmovanj");
    await p.evaluate(() => window.evklid.closeWindow("competition"));

    // 1b) »Ponastavi postavitev« v Nastavitvah: Matura ostane pred Jaz (privzeti red iz index.html ima Tekmovanja tam).
    await p.evaluate(() => window.evklid.showView("settings"));
    await p.click('details[data-skupina="videz"] > summary');
    await p.click("#okna-card .okna-reset");
    assert.deepEqual(await topTabs(p), ["path", "uci", "chat", "scan", "graph", "exams", "me"]);
    await p.click('.topbar .tab[data-view="path"]'); // ob ponovnem nalaganju se odpre zadnji pogled

    // 2) Shranjeni red zavihkov: Matura dobi mesto, ki ga ima v redu prvi od obeh (tu Tekmovanja čisto spredaj).
    await p.evaluate(() => localStorage.setItem("evklid.vrsta.tabs", JSON.stringify(["competition", "path", "uci", "chat", "scan", "graph", "me", "exams"])));
    await open(p, ana);
    assert.deepEqual(await topTabs(p), ["exams", "path", "uci", "chat", "scan", "graph", "me"]);

    // 3) Drug cilj (sprotno): po starem, Tekmovanja zgoraj na istem mestu, NPZ in matura pod Jaz.
    await open(p, bor);
    assert.deepEqual(await topTabs(p), ["competition", "path", "uci", "chat", "scan", "graph", "me"]);
    await p.evaluate(() => localStorage.removeItem("evklid.vrsta.tabs"));
    await open(p, bor);
    assert.deepEqual(await topTabs(p), ["path", "uci", "chat", "scan", "graph", "competition", "me"]);
    await p.click("#me-tab-top");
    await p.waitForSelector("#view-me:not([hidden])");
    assert.equal(await p.locator("#me-competition").isVisible(), false);
    await p.click("#me-exams");
    await p.waitForSelector("#view-exams:not([hidden])");
    assert.equal(await p.getAttribute("#me-tab-top", "aria-current"), "page", "NPZ in matura je pod Jaz");

    // 4) OŠ s ciljem NPZ: zavihek »NPZ«.
    await open(p, cene);
    assert.deepEqual(await topTabs(p), ["path", "uci", "chat", "scan", "graph", "exams", "me"]);
    assert.equal((await p.innerText("#exams-tab")).trim(), "NPZ");
    assert.deepEqual(napake, []);
  } finally {
    await ctx.close();
  }

  // 5) Telefon 390: nespremenjeno (četrto mesto »Matura«, Tekmovanja in ne NPZ in matura pod Jaz).
  const tel = await chromium.newContext({ viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true, locale: "sl-SI", serviceWorkers: "block" });
  try {
    const p = await tel.newPage();
    p.on("pageerror", (e) => napake.push(e.message));
    await p.goto(base + "/");
    await open(p, ana);
    assert.deepEqual(await topTabs(p), []);
    assert.equal(await p.getAttribute("#competition-tab-m", "data-view"), "exams");
    assert.equal((await p.innerText("#competition-tab-m")).trim(), "Matura");
    await p.evaluate(() => window.evklid.showView("me"));
    await p.waitForSelector("#view-me:not([hidden])");
    assert.equal(await p.locator("#me-competition").isVisible(), true);
    assert.equal(await p.locator("#me-exams").isVisible(), false);
    assert.deepEqual(napake, []);
  } finally {
    await tel.close();
  }
}

test.after(() => chromium?.close());
