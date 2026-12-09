// Spodnja vrstica na preglednih zaslonih (j 2026-12-01, pred pilotom): na Učni poti, v Jaz, NPZ in matura in na
// seznamu pogovorov se po 3 s ne skrije; na zaslonih za branje in reševanje (tema) in drugje (Uči se) se še umika
// (public/vmesnik/noga.js PREGLED, touch.css). Telefon 390 × 844.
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
const tiho = { error() {}, warn() {}, info() {} };
const MIR = 4000; // več kot 3 s neuporabe (MIROVANJE_MS) in prehod

test("telefon: vrstica ostane na Učni poti, v Jaz, NPZ in maturi in na seznamu pogovorov; v temi in Uči se se skrije", opts, async (t) => {
  const store = openDb(":memory:");
  const server = createApp(store, { scheduler: false, log: tiho }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const ctx = await chromium.newContext({ viewport: { width: 390, height: 844 }, hasTouch: true, isMobile: true, locale: "sl-SI", serviceWorkers: "block" });
  t.after(async () => {
    await ctx.close();
    server.close();
  });
  await ctx.addInitScript(() => localStorage.setItem("evklid.tour", "done"));
  const p = await ctx.newPage();
  const napake = [];
  p.on("pageerror", (e) => napake.push(e.message));
  await p.goto(base + "/healthz");
  const id = await p.evaluate(async () => {
    const r = await fetch("/api/students", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify({ name: "Noga", settings: { educational_track: "OSNOVNA_SOLA", curriculum_level: "9. razred", subject: "MAT", tour_version: 99, interests: [], game_childhood: [] } }) });
    return (await r.json()).id;
  });
  await p.evaluate((i) => localStorage.setItem("studentId", String(i)), id);
  await p.goto(base + "/");
  await p.waitForSelector("#view-path .node[data-open]");

  // Vidna: v postavitvi ali pritrjena, a znotraj zaslona in ne skrita (visibility, premik pod rob).
  const vrstica = () =>
    p.evaluate(() => {
      const b = document.querySelector("#tabbar");
      const cs = getComputedStyle(b);
      const r = b.getBoundingClientRect();
      const vidna = cs.display !== "none" && cs.visibility !== "hidden" && r.height > 0 && r.bottom <= innerHeight + 1;
      return { vidna, mir: document.body.classList.contains("tb-mir"), pogled: document.querySelector("body > main.view:not([hidden])")?.id };
    });
  const tapni = async (sel) => {
    await p.locator(sel).first().scrollIntoViewIfNeeded();
    await p.tap(sel);
  };

  await p.waitForTimeout(MIR);
  assert.deepEqual(await vrstica(), { vidna: true, mir: false, pogled: "view-path" }, "Učna pot");

  await tapni('#tabbar .tab[data-view="me"]');
  await p.waitForSelector("#view-me:not([hidden])");
  await p.waitForTimeout(MIR);
  assert.deepEqual(await vrstica(), { vidna: true, mir: false, pogled: "view-me" }, "Jaz");

  await tapni("#me-exams");
  await p.waitForSelector("#view-exams:not([hidden])");
  await p.waitForTimeout(MIR);
  assert.deepEqual(await vrstica(), { vidna: true, mir: false, pogled: "view-exams" }, "NPZ in matura");

  // Seznam pogovorov Inštruktorja (na telefonu odprt čez klepet): vrstica je v postavitvi in ostane.
  await tapni('#tabbar .tab[data-view="chat"]');
  await p.waitForSelector("#view-chat:not([hidden])");
  await tapni("#toggle-sidebar");
  await p.waitForSelector("#view-chat .sidebar.open");
  await p.waitForTimeout(MIR);
  assert.deepEqual(await vrstica(), { vidna: true, mir: false, pogled: "view-chat" }, "seznam pogovorov");
  const sp = await p.evaluate(() => ({ dno: document.querySelector("#view-chat .sidebar").getBoundingClientRect().bottom, vrh: document.querySelector("#tabbar").getBoundingClientRect().top, h: document.documentElement.style.getPropertyValue("--tabbar-h") }));
  assert.ok(sp.dno <= sp.vrh + 1, `seznam ne gre pod vrstico: ${JSON.stringify(sp)}`);
  assert.notEqual(sp.h, "0px", "--tabbar-h šteje vidno vrstico");
  // Odprt pogovor (seznam zaprt) je zaslon za branje: vrstica se umakne kot prej.
  await tapni("#toggle-sidebar");
  await p.waitForSelector("#view-chat .sidebar:not(.open)", { state: "attached" });
  await p.waitForTimeout(400);
  assert.equal((await vrstica()).vidna, false, "odprt pogovor: vrstica umaknjena");

  // Uči se (vrstica v postavitvi, ni pregledni zaslon): po 3 s se še skrije.
  await p.evaluate(() => document.body.classList.add("tb-peek")); // pokazana v klepetu, da jo dosežemo
  await tapni('#tabbar .tab[data-view="uci"]');
  await p.waitForSelector("#view-uci:not([hidden])");
  await p.waitForTimeout(MIR);
  assert.deepEqual(await vrstica(), { vidna: false, mir: true, pogled: "view-uci" }, "Uči se");

  // Iz zaslona s skrito vrstico na pregledni zaslon brez vrstice (»← Jaz« v Nastavitvah): vrstica je takoj tam.
  await p.touchscreen.tap(350, 830); // prvi dotik ob dnu vrne vrstico
  await p.waitForTimeout(400);
  assert.equal((await vrstica()).vidna, true, "Uči se: dotik ob dnu vrne vrstico");
  await tapni('#tabbar .tab[data-view="me"]');
  await p.waitForSelector("#view-me:not([hidden])");
  await tapni('#view-me [data-go="settings"]');
  await p.waitForSelector("#view-settings:not([hidden])");
  await p.waitForTimeout(MIR);
  assert.equal((await vrstica()).mir, true, "Nastavitve: skrita po 3 s");
  await tapni("#view-settings .me-back");
  await p.waitForSelector("#view-me:not([hidden])");
  await p.waitForTimeout(300);
  assert.equal((await vrstica()).vidna, true, "Jaz po »← Jaz«: vrstica takoj vidna");
  await p.evaluate(() => dispatchEvent(new Event("scroll"))); // uporaba (drsenje strani)
  await p.waitForTimeout(300);
  assert.equal((await vrstica()).mir, false, "prva uporaba pospravi razred tb-mir");

  // Tema (zaslon za branje in reševanje): pokazana vrstica se po 3 s spet umakne.
  await tapni('#tabbar .tab[data-view="path"]');
  await p.waitForSelector("#view-path:not([hidden]) .node[data-open]");
  await tapni("#view-path .node[data-open]");
  await p.waitForSelector("#view-topic:not([hidden]) #topic-content .topic-head h1");
  await p.waitForTimeout(400);
  assert.equal((await vrstica()).vidna, false, "tema: vrstica umaknjena");
  await p.evaluate(() => document.body.classList.add("tb-peek")); // kot drsenje nazaj gor (app.js peekBar)
  await p.waitForTimeout(400);
  assert.equal((await vrstica()).vidna, true, "pokazana");
  await p.waitForTimeout(MIR);
  assert.equal((await vrstica()).vidna, false, "tema: po 3 s spet umaknjena");

  assert.deepEqual(napake, []);
});
