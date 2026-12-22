// Nastavitve se shranijo same (docs/NACRT-UX-UI.md, UX-135): brez gumba »Shrani«, samo spremenjena polja, sprememba se
// ob izpadu povezave ne izgubi, zavrnjena se vrne na shranjeno vrednost.
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";
import { razlika, telo, samodejno } from "../../public/nastavitve-samodejno.js";

const require = createRequire(import.meta.url);
let playwright = null;
try {
  playwright = require("playwright");
} catch {}
const ui = { skip: playwright ? false : "Playwright ni nameščen", timeout: 120_000 };
const quiet = { error() {}, warn() {}, info() {}, log() {} };
const tik = () => new Promise((r) => setTimeout(r, 5));

test("razlika: samo spremenjena polja, šola in cilj kot skupina, neveljavna polja se ne pošljejo", () => {
  const prej = { name: "Ana", games: "on", subject: "MAT", curriculum_level: "2. letnik", study_course: "", goal: "ocena", goal_date: "" };
  assert.deepEqual(razlika(prej, { ...prej }), {});
  assert.deepEqual(razlika(prej, { ...prej, games: "off" }), { games: "off" });
  assert.deepEqual(razlika(prej, { ...prej, subject: "FIZ" }), { subject: "FIZ", curriculum_level: "2. letnik", study_course: "" });
  assert.deepEqual(razlika(prej, { ...prej, goal: "matura" }), { goal: "matura", goal_date: "" });
  assert.deepEqual(razlika(prej, { ...prej, name: undefined }), {});
  assert.deepEqual(razlika({ study_course: undefined }, { study_course: "ana1" }), {}, "predmeti so prišli pozneje: ni sprememba učenca");
  assert.deepEqual(razlika({ study_course: null }, { study_course: "ana1" }), { study_course: "ana1" });
  assert.deepEqual(telo({ name: "Bor", games: "off" }), { name: "Bor", settings: { games: "off" } });
  assert.deepEqual(telo({ manual_weaknesses: "ulomki" }), { manual_weaknesses: "ulomki" });
});

function primer(odgovori) {
  const polja = { name: "Ana", games: "on", xp_goal: 50 };
  const klici = [];
  const stanja = [];
  const o = { id: 1 };
  const s = samodejno({
    beri: () => ({ ...polja }),
    idProfila: () => o.id,
    shrani: async (id, body) => {
      klici.push({ id, ...body });
      await tik();
      const napaka = odgovori.shift();
      if (napaka) throw napaka;
      return { id };
    },
    shranjeno: () => {},
    napolni: () => (stanja.push("napolni"), s.izpolnjen()),
    stanje: (k) => k && stanja.push(k),
    cakajMs: 10_000_000,
  });
  s.izpolnjen();
  return { s, polja, klici, stanja, o };
}
const napaka = (status) => Object.assign(new Error("x"), { status });

test("vrsta: spremembe med shranjevanjem gredo v naslednji klic, po izpadu se nič ne izgubi", async () => {
  const a = primer([null, null]);
  a.polja.games = "off";
  a.s.preveri();
  a.polja.xp_goal = 100;
  a.s.preveri();
  await tik(), await tik(), await tik(), await tik();
  assert.deepEqual(a.klici, [{ id: 1, settings: { games: "off" } }, { id: 1, settings: { xp_goal: 100 } }]);
  assert.deepEqual(a.stanja, ["ok"]);

  const b = primer([napaka(0), null]);
  b.polja.games = "off";
  b.s.preveri();
  await tik(), await tik();
  assert.deepEqual(b.stanja, ["napaka"]);
  b.polja.xp_goal = 100;
  b.s.preveri();
  await tik(), await tik();
  assert.deepEqual(b.klici[1], { id: 1, settings: { games: "off", xp_goal: 100 } });
  assert.deepEqual(b.stanja, ["napaka", "ok"]);
});

test("zavrnjeno ime ne odnese drugih sprememb; menjava profila ne prenese sprememb v drug profil", async () => {
  const a = primer([napaka(400), null]);
  Object.assign(a.polja, { name: "grdo", games: "off" });
  a.s.preveri();
  for (let i = 0; i < 6; i++) await tik();
  assert.deepEqual(a.klici[1], { id: 1, settings: { games: "off" } });
  assert.equal(a.stanja[0], "zavrnjeno");
  assert.ok(a.stanja.includes("napolni"));

  const b = primer([napaka(503)]);
  b.polja.games = "off";
  b.s.preveri();
  await tik(), await tik();
  b.o.id = 2;
  b.s.preveri(); // obrazec še ni izpolnjen za drugi profil
  b.s.izpolnjen();
  b.s.poslji();
  await tik(), await tik();
  assert.equal(b.klici.length, 1);
});

async function nastavitve(settings, fn) {
  const store = openDb(":memory:");
  const s = store.createStudent("Ana", { educational_track: "SREDNJA_SOLA", study_program: "GIMNAZIJA", curriculum_level: "2. letnik", subject: "MAT", tour_version: 99, interests: ["space", "math"], interests_asked: true, ...settings });
  const server = createApp(store, { scheduler: false, log: quiet }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const browser = await playwright.chromium.launch();
  try {
    const ctx = await browser.newContext({ viewport: { width: 390, height: 844 }, hasTouch: true, isMobile: true, locale: "sl-SI", serviceWorkers: "block" });
    await ctx.addInitScript((id) => localStorage.setItem("studentId", id), String(s.id));
    const p = await ctx.newPage();
    p.setDefaultTimeout(8_000);
    const napake = [];
    p.on("pageerror", (e) => napake.push(e.message));
    await p.goto(base);
    await p.waitForSelector("#view-path button:not([hidden])");
    await p.evaluate(() => document.querySelector('#view-me [data-go="settings"]').click());
    await p.waitForFunction(() => {
      if (document.querySelector("#settings-form [data-goal]")) return true;
      document.querySelector('#view-me [data-go="settings"]').click(); // klik med zagonom se lahko izgubi
      return false;
    }, null, { polling: 500 });
    await p.evaluate(() => document.querySelectorAll("#view-settings details").forEach((d) => (d.open = true)));
    const profil = () => store.getStudent(s.id);
    const cakaj = async (pogoj, kaj) => {
      for (let i = 0; i < 100; i++) {
        if (pogoj(profil())) return;
        await p.waitForTimeout(50);
      }
      assert.fail(`${kaj}: ${JSON.stringify(profil())}`);
    };
    await fn({ p, ctx, profil, cakaj });
    assert.deepEqual(napake, []);
  } finally {
    await browser.close();
    server.close();
  }
}

test("telefon: izbira, stikalo, cilj, šola in ime se shranijo brez gumba; po izpadu se sprememba pošlje znova", ui, () =>
  nastavitve({}, async ({ p, ctx, profil, cakaj }) => {
    const f = "#settings-form";
    assert.equal(await p.locator(`${f} button[type=submit]`).count(), 0);
    assert.match(await p.locator("#settings-state").innerText(), /shranijo same/);
    await p.selectOption(`${f} [name=xp_goal]`, "100");
    await p.locator("#toast", { hasText: "Shranjeno" }).waitFor();
    await cakaj((x) => x.settings.xp_goal === 100, "XP");
    await p.locator(`${f} [data-detailed]`).tap();
    await cakaj((x) => x.settings.detailed === true, "podrobna razlaga");
    await p.locator(`${f} [data-goal=matura]`).tap();
    await cakaj((x) => x.settings.goal === "matura", "cilj");

    // Prazno ime se ne shrani in se vrne; novo ime se shrani ob izhodu iz polja.
    await p.locator(`${f} [name=name]`).fill("");
    await p.locator(`${f} [name=manual_weaknesses]`).focus();
    assert.equal(await p.inputValue(`${f} [name=name]`), "Ana");
    await p.locator(`${f} [name=name]`).fill("Anja");
    await p.locator(`${f} [name=manual_weaknesses]`).focus();
    await cakaj((x) => x.name === "Anja", "ime");

    // Nedokončana izbira šole se ne shrani, dokončana se; učenec ostane v Nastavitvah.
    await p.locator("#settings-level .lp-change").tap();
    await p.locator('#settings-level [data-val="OSNOVNA_SOLA"]').tap();
    await p.waitForFunction(() => /Dokončaj/.test(document.querySelector("#settings-state").innerText));
    assert.equal(profil().settings.educational_track, "SREDNJA_SOLA");
    await p.locator('#settings-level .lp-opt[data-val^="8"]').tap();
    await cakaj((x) => x.settings.educational_track === "OSNOVNA_SOLA" && x.settings.curriculum_level === "8. razred", "šola");
    assert.equal(profil().settings.xp_goal, 100);
    assert.equal(await p.locator("#view-settings").isVisible(), true);

    // Izpad povezave: sporočilo in gumb, sprememba se po vrnitvi pošlje sama.
    await ctx.route("**/api/students/*", (r) => (r.request().method() === "PUT" ? r.fulfill({ status: 503, json: { error: "x" } }) : r.continue()));
    await p.selectOption(`${f} [name=data_mode]`, "lite");
    await p.locator("#settings-state button").waitFor({ timeout: 60_000 });
    await ctx.unroute("**/api/students/*");
    await p.locator("#settings-state button").tap();
    await cakaj((x) => x.settings.data_mode === "lite", "po izpadu");
    await p.waitForFunction(() => document.querySelector("#settings-state button").hidden);
  }),
);

test("fakulteta: menjava letnika shrani tudi njegov predmet, samo odprtje Nastavitev ne shrani ničesar", ui, () =>
  nastavitve({ educational_track: "UNIVERZA", study_program: "UL-FMF-MAT", curriculum_level: "1. letnik" }, async ({ p, cakaj }) => {
    const puti = [];
    p.on("request", (r) => r.method() === "PUT" && puti.push(r.postDataJSON()));
    await p.waitForFunction(() => document.querySelector("#settings-form [name=study_course]").options.length);
    await p.locator("#settings-form .set-sub-head").first().click();
    await p.waitForTimeout(300);
    assert.deepEqual(puti, []);
    const [prvi, drugi] = await p.$$eval("#settings-form [name=study_course] option", (o) => o.slice(0, 2).map((x) => x.value));
    await p.selectOption("#settings-form [name=study_course]", drugi);
    await cakaj((x) => x.settings.study_course === drugi, "predmet");
    assert.notEqual(prvi, drugi);
    await p.locator("#settings-level .lp-crumb").last().tap();
    await p.locator('#settings-level .lp-opt[data-val^="2"]').tap();
    await cakaj((x) => x.settings.curriculum_level === "2. letnik" && x.settings.study_course && x.settings.study_course !== drugi, "letnik");
  }),
);
