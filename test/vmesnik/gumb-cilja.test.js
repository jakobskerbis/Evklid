// UX-172 (pregled #1285, kartica j 2. 12. 2026): na računalniku (od 1440 px) sta bila pri cilju matura drug ob drugem
// dva napisa »Matura«: zavihek (UX-111) odpre pogled Matura, gumb cilja #goal-chip pa urejanje cilja. Zdaj gumb cilja ob
// zavihku »Matura«/»NPZ« kaže le odštevanje; brez datuma je skrit (cilj se spremeni v vrstici na Učni poti). Pri cilju
// brez zavihka (tekmovanje, sprotno …) ostane »ime cilja · odštevanje«. Ime cilja je vedno v namigu in za bralnik.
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
test.after(() => chromium?.close());
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 180000 };

// Datum cilja N koledarskih dni od današnjega dne v Ljubljani (kot daysUntil v goal-data.js): brez ur, zato ga
// prestavitev ure (poletni čas) ne premakne za dan (pregled 2).
const cez = (dni) => {
  const d = new Date(new Date().toLocaleDateString("sv-SE", { timeZone: "Europe/Ljubljana" }) + "T00:00:00Z");
  d.setUTCDate(d.getUTCDate() + dni);
  return d.toISOString().slice(0, 10);
};
const settings = (goal, extra = {}) => ({ educational_track: "SREDNJA_SOLA", curriculum_level: "4. letnik OR", subject: "MAT", goal, goal_date: "", goal_reminder: false, matura_offer: 1, interests: [], tour_version: 99, first_task: 1, ...extra });

test("računalnik 1440: ob zavihku Matura gumb cilja kaže le odštevanje, brez datuma ga ni; drug cilj po starem", opts, async () => {
  const store = openDb(":memory:");
  const server = createApp(store, { scheduler: false, log: { error() {}, warn() {}, info() {} } }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const add = (name, s) => Number(store.db.prepare("INSERT INTO students (name, settings) VALUES (?, ?)").run(name, JSON.stringify(s)).lastInsertRowid);
  const ana = add("Ana", settings("matura", { goal_date: cez(100) }));
  const bor = add("Bor", settings("matura"));
  const cene = add("Cene", settings("npz", { educational_track: "OSNOVNA_SOLA", curriculum_level: "9. razred", goal_date: cez(100) }));
  const dan = add("Dan", settings("tekmovanje", { goal_date: cez(100) }));
  const ctx = await chromium.newContext({ viewport: { width: 1440, height: 900 }, locale: "sl-SI", timezoneId: "Europe/Ljubljana", serviceWorkers: "block" });
  const napake = [];
  const p = await ctx.newPage();
  p.on("pageerror", (e) => napake.push(e.message));
  const odpri = async (id) => {
    await p.evaluate((id) => localStorage.setItem("studentId", String(id)), id);
    await p.goto(base + "/");
    await p.waitForSelector("#view-path:not([hidden]) #path-content .unit", { timeout: 20000 });
  };
  const gumb = () =>
    p.evaluate(() => {
      const c = document.querySelector("#goal-chip");
      return { viden: !c.hidden && c.getClientRects().length > 0, napis: c.querySelector("b").textContent.trim(), namig: c.title, bralnik: c.getAttribute("aria-label") || "" };
    });
  const zavihek = () => p.evaluate(() => [...document.querySelectorAll(".topbar .tabs .tab")].filter((t) => t.getClientRects().length).map((t) => t.textContent.trim()));
  try {
    await p.goto(base + "/healthz");

    // Matura z datumom: zavihek »Matura«, gumb le »še 100 dni«; ime cilja v namigu.
    await odpri(ana);
    assert.ok((await zavihek()).includes("Matura"), "zavihek Matura je zgoraj");
    let g = await gumb();
    assert.equal(g.viden, true);
    assert.match(g.napis, /^še\s100\sdni$/, `napis gumba: ${g.napis}`);
    assert.match(g.namig, /^Matura\s·\sše\s100\sdni\s·\sSpremeni$/);
    assert.equal(g.bralnik, g.namig);
    const napisi = (await p.locator(".topbar").innerText()).match(/Matura/g) || [];
    assert.equal(napisi.length, 1, "v zgornji vrstici je »Matura« le enkrat");
    // Klik na gumb še vedno odpre urejanje cilja.
    await p.click("#goal-chip");
    await p.waitForSelector("#view-settings:not([hidden]), dialog[open] .goal-chips, .goal-chips", { timeout: 10000 });

    // Matura brez datuma: gumba ni (cilj se spremeni v vrstici na Učni poti).
    await odpri(bor);
    g = await gumb();
    assert.equal(g.viden, false, "brez datuma gumba ni");
    assert.equal(await p.locator("#goal-line").isVisible(), true, "vrstica cilja na Učni poti ostane");

    // NPZ v OŠ: isto pravilo ob zavihku »NPZ«.
    await odpri(cene);
    assert.ok((await zavihek()).includes("NPZ"), "zavihek NPZ je zgoraj");
    g = await gumb();
    assert.match(g.napis, /^še\s100\sdni$/);

    // Tekmovanje (zgoraj ni zavihka cilja): napis po starem, z imenom cilja.
    await odpri(dan);
    g = await gumb();
    assert.equal(g.viden, true);
    assert.match(g.napis, /^Tekmovanje\s·\sše\s100\sdni$/, `napis gumba: ${g.napis}`);
    assert.deepEqual(napake, []);
  } finally {
    await ctx.close();
    server.close();
  }
});
