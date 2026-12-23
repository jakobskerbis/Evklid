// Nastavitve se shranijo same (docs/NACRT-UX-UI.md, UX-135): brez gumba »Shrani«, samo spremenjena polja, sprememba se
// ob izpadu povezave ne izgubi, zavrnjena se vrne na shranjeno vrednost.
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";
import { poVrsti, razlika, telo, samodejno, vNapravi } from "../../public/nastavitve-samodejno.js";

const require = createRequire(import.meta.url);
let playwright = null;
try {
  playwright = require("playwright");
} catch {}
const ui = { skip: playwright ? false : "Playwright ni nameščen", timeout: 120_000 };
const quiet = { error() {}, warn() {}, info() {}, log() {} };
const tik = () => new Promise((r) => setTimeout(r, 5));

test("razlika: samo spremenjena polja, neveljavna polja se ne pošljejo", () => {
  const prej = { name: "Ana", games: "on", subject: "MAT", curriculum_level: "2. letnik", study_course: "", goal: "ocena", goal_date: "" };
  assert.deepEqual(razlika(prej, { ...prej }), {});
  assert.deepEqual(razlika(prej, { ...prej, games: "off" }), { games: "off" });
  assert.deepEqual(razlika(prej, { ...prej, subject: "FIZ" }), { subject: "FIZ" }); // letnika, ki ga je medtem lahko spremenil inštruktor, ne pošlje
  assert.deepEqual(razlika(prej, { ...prej, goal: "matura" }), { goal: "matura" });
  assert.deepEqual(razlika(prej, { ...prej, name: undefined }), {});
  assert.deepEqual(razlika({ study_course: undefined }, { study_course: "ana1" }), {}, "predmeti so prišli pozneje: ni sprememba učenca");
  assert.deepEqual(razlika({ study_course: null }, { study_course: "ana1" }), { study_course: "ana1" });
  assert.deepEqual(telo({ name: "Bor", games: "off" }), { name: "Bor", settings: { games: "off" } });
  assert.deepEqual(telo({ manual_weaknesses: "ulomki" }), { manual_weaknesses: "ulomki" });
});

function primer(odgovori, shramba = vNapravi(), ostalo = {}) {
  const polja = { name: "Ana", games: "on", xp_goal: 50 };
  const klici = [];
  const stanja = [];
  const shranjeni = [];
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
    shranjeno: (x) => shranjeni.push(ostalo.svez ? x : x.id),
    ...ostalo,
    napolni: () => (stanja.push("napolni"), s.izpolnjen()),
    stanje: (k) => (o.vrstica = k) !== "tiho" && stanja.push(k),
    shramba,
    cakajMs: 10_000_000,
  });
  s.izpolnjen();
  return { s, polja, klici, stanja, shranjeni, o };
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

  // Izpad pri profilu 1, nato izbran profil 2 (obrazec še ni izpolnjen zanj, npr. učenec je na Učni poti).
  const b = primer([napaka(503), null, null]);
  b.polja.games = "off";
  b.s.preveri();
  await tik(), await tik();
  b.o.id = 2;
  b.s.preveri();
  b.s.poslji();
  await tik(), await tik();
  assert.equal(b.klici.length, 1, "sprememba profila 1 čaka");
  b.s.izpolnjen();
  b.polja.xp_goal = 100;
  b.s.preveri();
  await tik(), await tik();
  assert.deepEqual(b.klici[1], { id: 2, settings: { xp_goal: 100 } });
  b.o.id = 1; // nazaj na profil 1: čakajoča sprememba gre vanj, obrazec jo pokaže
  assert.deepEqual(b.s.zCakajocim({ id: 1, name: "Ana", settings: { games: "on", xp_goal: 50 } }).settings, { games: "off", xp_goal: 50 });
  b.s.izpolnjen();
  await tik(), await tik();
  assert.deepEqual(b.klici[2], { id: 1, settings: { games: "off" } });
});

test("profil, zamenjan med shranjevanjem: odgovor in naslednje spremembe ostanejo vsak pri svojem profilu", async () => {
  const a = primer([null, null]);
  a.polja.games = "off";
  a.s.preveri(); // klic za profil 1 je na poti
  a.o.id = 2;
  a.s.izpolnjen();
  a.polja.xp_goal = 100;
  a.s.preveri();
  for (let i = 0; i < 5; i++) await tik();
  assert.deepEqual(a.klici, [{ id: 1, settings: { games: "off" } }, { id: 2, settings: { xp_goal: 100 } }]);
  assert.deepEqual(a.shranjeni, [1, 2]);
});

test("novejša sprememba od drugod (inštruktor, meni profila) prevlada nad čakajočo", async () => {
  const a = primer([napaka(0), null]);
  a.polja.games = "off";
  a.polja.xp_goal = 100;
  a.s.preveri();
  await tik(), await tik();
  a.s.opusti({ id: 1, settings: { games: "on", xp_goal: 50 } }, { id: 1, settings: { games: "on", xp_goal: 150 } });
  a.s.poslji();
  await tik(), await tik();
  assert.deepEqual(a.klici[1], { id: 1, settings: { games: "off" } });
});

test("začasna napaka (409 druga naprava, 423 zaklep, 401 prijava) sprememb ne zavrže; odjava počaka na klic", async () => {
  for (const status of [401, 403, 409, 423, 429, 500]) {
    const a = primer([napaka(status), null]);
    a.polja.games = "off";
    a.s.preveri();
    await tik(), await tik();
    assert.deepEqual(a.stanja, ["napaka"], String(status));
    await a.s.poslji(); // »Poskusi znova« ali odjava (app.js predOdjavo)
    assert.deepEqual(a.klici[1], { id: 1, settings: { games: "off" } }, String(status));
    assert.deepEqual(a.stanja, ["napaka", "ok"], String(status));
  }
});

test("dva zavihka: stara čakajoča vrednost ne prepiše novejše; po enem dnevu ne gre več; po »opusti« ni rdeče vrstice", async () => {
  const skupna = vNapravi();
  const a = primer([napaka(0), null], skupna);
  const b = primer([null], skupna);
  a.polja.xp_goal = 100;
  a.s.preveri();
  await tik(), await tik();
  b.polja.xp_goal = 150;
  b.s.preveri();
  await tik(), await tik();
  assert.deepEqual(b.klici, [{ id: 1, settings: { xp_goal: 150 } }]);
  assert.equal(a.o.vrstica, "napaka");
  await a.s.poslji();
  assert.equal(a.klici.length, 1, "v prvem zavihku ni več česa poslati");
  assert.equal(a.o.vrstica, "tiho", "brez rdeče vrstice");

  const star = vNapravi();
  star.pisi(1, { games: { v: "off", t: Date.now() - 90_000_000 }, xp_goal: { v: 100, t: Date.now() } });
  const c = primer([null], star);
  await tik(), await tik();
  assert.deepEqual(c.klici, [{ id: 1, settings: { xp_goal: 100 } }]);

  // Odjava pošlje tudi spremembe drugega profila, vsako v svojega.
  const dva = Object.assign(vNapravi(), { profili: () => ["1", "2"] });
  dva.pisi(2, { games: { v: "off", t: Date.now() } });
  const e = primer([null], dva);
  await e.s.odjava();
  assert.deepEqual(e.klici, [{ id: "2", settings: { games: "off" } }]);
  assert.deepEqual(dva.beri(2), {});

  const d = primer([napaka(0)]);
  d.polja.xp_goal = 100;
  d.s.preveri();
  await tik(), await tik();
  assert.equal(d.o.vrstica, "napaka");
  d.s.opusti({ id: 1, settings: { xp_goal: 50 } }, { id: 1, settings: { xp_goal: 150 } });
  assert.equal(d.o.vrstica, "tiho");
});

test("AUDIT-304: v enem brskalniku pošilja nastavitve profila en zavihek naenkrat; brez zaklepov in po izteku čakanja gre kot prej", async () => {
  const vrste = {};
  const imena = [];
  // Posnetek navigator.locks: vrsta za vsako ime, čakanje se da prekiniti s signalom.
  const locks = {
    request(ime, { signal }, delo) {
      imena.push(ime);
      const prej = vrste[ime] || Promise.resolve();
      const prekinjen = new Promise((_, ne) => signal.addEventListener("abort", () => ne(new Error("AbortError"))));
      const moj = Promise.race([prej.catch(() => {}), prekinjen]).then(() => delo());
      vrste[ime] = Promise.allSettled([prej, moj]);
      return moj;
    },
  };
  const dnevnik = [];
  const naloga = (ime, ms) => async () => {
    dnevnik.push(`${ime} začne`);
    await new Promise((r) => setTimeout(r, ms));
    dnevnik.push(`${ime} konča`);
    return ime;
  };
  assert.deepEqual(await Promise.all([poVrsti(1, naloga("a", 30), { locks }), poVrsti(1, naloga("b", 1), { locks }), poVrsti(2, naloga("c", 1), { locks })]), ["a", "b", "c"]);
  assert.deepEqual(dnevnik.filter((x) => !x.startsWith("c")), ["a začne", "a konča", "b začne", "b konča"]);
  assert.ok(dnevnik.indexOf("c konča") < dnevnik.indexOf("a konča"), "drug profil ne čaka");
  assert.deepEqual(imena, ["evklid.nastavitve.1", "evklid.nastavitve.1", "evklid.nastavitve.2"]);
  // Zavihek, ki obvisi, drugega ne ustavi; napaka dela pride do klicatelja in se dela ne ponovi.
  dnevnik.length = 0;
  await Promise.all([poVrsti(1, naloga("a", 60), { locks }), poVrsti(1, naloga("b", 1), { locks, cakaj: 10 })]);
  assert.deepEqual(dnevnik, ["a začne", "b začne", "b konča", "a konča"]);
  let klicev = 0;
  await assert.rejects(poVrsti(3, async () => (klicev++, Promise.reject(new Error("izpad"))), { locks }), /izpad/);
  assert.equal(klicev, 1);
  assert.equal(await poVrsti(1, async () => "brez", { locks: undefined }), "brez");
});

test("AUDIT-304: zavihek, ki mu je spremembo poslal drug zavihek, prevzame shranjeni profil", async () => {
  // Sprememba čaka na zaklep; preden pride na vrsto, jo pošlje drug zavihek.
  const skupna = vNapravi();
  const svez = async (id) => ({ id, settings: { xp_goal: 100 } });
  const a = primer([], skupna, { svez, vrstniRed: async (id, delo) => (skupna.pisi(id, {}), delo()) });
  a.polja.xp_goal = 100;
  a.s.preveri();
  await tik(), await tik();
  assert.deepEqual([a.klici, a.shranjeni], [[], [{ id: 1, settings: { xp_goal: 100 } }]]);
  // Po izpadu v tem zavihku enako; brez povezave ostane, kot je bilo, brez napake.
  for (const [branje, prevzeto] of [[svez, 1], [async () => Promise.reject(new Error("izpad")), 0]]) {
    const c = vNapravi();
    const b = primer([napaka(0)], c, { svez: branje });
    b.polja.xp_goal = 100;
    b.s.preveri();
    await tik(), await tik();
    assert.equal(b.o.vrstica, "napaka");
    c.pisi(1, {});
    await b.s.poslji();
    assert.deepEqual([b.klici.length, b.shranjeni.length, b.o.vrstica], [1, prevzeto, "tiho"]);
    assert.equal(b.stanja.includes("napolni"), !!prevzeto, "odprt obrazec pokaže prevzeto");
  }
  // Nova izbira ali drug profil med počasnim branjem: star odziv ne velja, nova izbira se pošlje.
  for (const drugProfil of [false, true]) {
    const c = vNapravi();
    let odziv;
    const b = primer([napaka(0), null], c, { svez: () => new Promise((ok) => (odziv = ok)) });
    b.polja.xp_goal = 100;
    b.s.preveri();
    await tik(), await tik();
    c.pisi(1, {});
    const konec = b.s.poslji();
    if (drugProfil) b.o.id = 2;
    else (b.polja.xp_goal = 200), b.s.preveri();
    odziv({ id: 1, settings: { xp_goal: 50 } });
    await konec;
    assert.ok(!b.shranjeni.some((x) => x.settings?.xp_goal === 50));
    assert.deepEqual(b.klici.slice(1), drugProfil ? [] : [{ id: 1, settings: { xp_goal: 200 } }]);
  }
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

    // Vrnitev na isto šolo po nedokončani izbiri ohrani cilj; napol vpisano ime se ne shrani.
    await p.locator("#settings-level .lp-crumb").first().tap();
    await p.locator('#settings-level [data-val="SREDNJA_SOLA"]').tap();
    await p.waitForFunction(() => /še ni spremenjena/.test(document.querySelector("#settings-state").innerText));
    const ime = p.locator(`${f} [name=name]`);
    await ime.focus();
    await ime.fill("An");
    await ime.click();
    await p.waitForTimeout(300);
    assert.equal(profil().name, "Anja");
    await ime.fill("Anja");
    await p.locator(`${f} [name=manual_weaknesses]`).focus();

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

test("AUDIT-304: dva zavihka: starejša zahteva, ki je še na poti, ne prepiše novejše izbire iz drugega zavihka", ui, () =>
  nastavitve({}, async ({ p, ctx, profil, cakaj }) => {
    const izbira = "#settings-form [name=xp_goal]";
    const drugi = await ctx.newPage();
    await drugi.goto(p.url());
    await drugi.waitForFunction(() => {
      if (document.querySelector("#settings-form [data-goal]")) return true;
      document.querySelector('#view-me [data-go="settings"]')?.click();
      return false;
    }, null, { polling: 500 });
    await drugi.evaluate(() => document.querySelectorAll("#view-settings details").forEach((d) => (d.open = true)));
    // Prva zahteva prvega zavihka obstane v omrežju.
    let spusti;
    const caka = new Promise((ok) => (spusti = ok));
    const poslano = [];
    await ctx.route("**/api/students/*", async (r) => {
      if (r.request().method() !== "PUT") return r.continue();
      poslano.push(r.request().postDataJSON().settings?.xp_goal);
      if (poslano.length === 1) await caka;
      return r.continue();
    });
    await p.bringToFront();
    await p.selectOption(izbira, "100");
    for (let i = 0; i < 100 && !poslano.length; i++) await p.waitForTimeout(50);
    assert.deepEqual(poslano, [100]);
    await drugi.bringToFront();
    await drugi.selectOption(izbira, "200");
    await drugi.waitForTimeout(700);
    spusti();
    await p.waitForFunction(() => !Object.keys(localStorage).some((k) => k.startsWith("evklid.nastavitve.")));
    await p.waitForTimeout(500);
    assert.equal(profil().settings.xp_goal, 200, `poslano po vrsti: ${poslano}`);
    await cakaj((x) => x.settings.xp_goal === 200, "zadnja izbira");
    // Tudi zavihek, ki mu je izbiro poslal drugi, po ponovnem odprtju kaže shranjeno (public/app.js: svez).
    for (const z of [p, drugi]) {
      await z.bringToFront();
      await z.evaluate(() => window.evklid.showView("path"));
      await z.evaluate(() => window.evklid.showView("settings"));
      await z.waitForFunction((s) => document.querySelector(s)?.value === "200", izbira);
    }
  }),
);

test("fakulteta: menjava letnika shrani tudi njegov predmet, samo odprtje Nastavitev ne shrani ničesar", ui, () =>
  nastavitve({ educational_track: "UNIVERZA", study_program: "UL-FMF-MAT", curriculum_level: "1. letnik" }, async ({ p, ctx, cakaj }) => {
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

    // Neposlan predmet je po osvežitvi v obrazcu in gre na strežnik, ne stari.
    await ctx.route("**/api/students/*", (r) => (r.request().method() === "PUT" ? r.fulfill({ status: 503, json: { error: "x" } }) : r.continue()));
    const zadnji = await p.$$eval("#settings-form [name=study_course] option", (o) => o.at(-1).value);
    await p.selectOption("#settings-form [name=study_course]", zadnji);
    await p.locator("#settings-state.warn").waitFor();
    await p.reload();
    await p.waitForFunction(() => window.evklid?.showView && document.querySelector("#student-select")?.options.length && !document.querySelector("main[data-posnetek]"));
    await p.evaluate(() => window.evklid.showView("settings"));
    await p.waitForFunction(() => document.querySelector("#settings-form [name=study_course]").options.length);
    assert.equal(await p.inputValue("#settings-form [name=study_course]"), zadnji);
    await ctx.unroute("**/api/students/*");
    await p.evaluate(() => document.querySelector("#settings-state button").click());
    await cakaj((x) => x.settings.study_course === zadnji, "predmet po osvežitvi");
  }),
);

test("cilj ostane, ko učenec začne menjavo šole in izbere isto; neposlana sprememba preživi osvežitev; modul se ne naloži", ui, () =>
  nastavitve({ goal: "matura", goal_date: "2027-06-01" }, async ({ p, ctx, profil, cakaj }) => {
    const f = "#settings-form";
    await p.locator("#settings-level .lp-change").tap();
    await p.locator('#settings-level [data-val="OSNOVNA_SOLA"]').tap();
    await p.waitForTimeout(400);
    assert.equal(profil().settings.goal, "matura");
    await p.locator("#settings-level .lp-crumb").first().tap();
    await p.locator('#settings-level [data-val="SREDNJA_SOLA"]').tap();
    for (let i = 0; i < 4 && !(await p.evaluate(() => /shranijo same/.test(document.querySelector("#settings-state").innerText))); i++) {
      await p.evaluate(() => ['[data-val="GIMNAZIJA"]', '[data-val^="2"]', ""].map((x) => document.querySelector(`#settings-level .lp-opt${x}`)).find(Boolean)?.click());
      await p.waitForTimeout(150);
    }
    await p.waitForFunction(() => /shranijo same/.test(document.querySelector("#settings-state").innerText));
    await p.waitForTimeout(300);
    assert.equal(profil().settings.goal, "matura");
    assert.equal(profil().settings.goal_date, "2027-06-01");

    // Datum, spremenjen med nedokončano izbiro šole, ostane; cilj, ki ga ta šola nima, tudi.
    await p.locator("#settings-level .lp-change").tap();
    await p.locator('#settings-level [data-val="OSNOVNA_SOLA"]').tap();
    await p.fill(`${f} [name=goal_date]`, "2027-05-20");
    await cakaj((x) => x.settings.goal_date === "2027-05-20", "datum med izbiro šole se shrani takoj");
    assert.equal(profil().settings.educational_track, "SREDNJA_SOLA");
    assert.equal(profil().settings.goal, "matura");
    await p.fill(`${f} [name=goal_date]`, "2027-06-01"); // nazaj na prejšnjega
    await cakaj((x) => x.settings.goal_date === "2027-06-01", "prejšnji datum");
    await p.fill(`${f} [name=goal_date]`, "2027-05-20");
    await p.locator("#settings-level .lp-crumb").first().tap();
    await p.locator('#settings-level [data-val="SREDNJA_SOLA"]').tap();
    for (let i = 0; i < 4 && !(await p.evaluate(() => /shranijo same/.test(document.querySelector("#settings-state").innerText))); i++) {
      await p.evaluate(() => ['[data-val="GIMNAZIJA"]', '[data-val^="2"]', ""].map((x) => document.querySelector(`#settings-level .lp-opt${x}`)).find(Boolean)?.click());
      await p.waitForTimeout(150);
    }
    await cakaj((x) => x.settings.goal_date === "2027-05-20", "datum po izbiri šole");
    assert.equal(profil().settings.goal, "matura");

    // Neposlana sprememba: vrstica z gumbom je vidna tudi na vrhu obrazca, po osvežitvi strani gre na strežnik.
    await ctx.route("**/api/students/*", (r) => (r.request().method() === "PUT" ? r.fulfill({ status: 503, json: { error: "x" } }) : r.continue()));
    await p.selectOption(`${f} [name=xp_goal]`, "100");
    await p.locator("#settings-state.warn").waitFor();
    await p.evaluate(() => (document.querySelector("#view-settings").scrollTop = 0));
    const v = await p.locator("#settings-state button").boundingBox();
    assert.ok(v.y > 0 && v.y + v.height <= 844, `gumb je viden: ${JSON.stringify(v)}`);
    await ctx.unroute("**/api/students/*");
    await p.reload();
    await cakaj((x) => x.settings.xp_goal === 100, "po osvežitvi");
    await p.waitForFunction(() => !Object.keys(localStorage).some((k) => k.startsWith("evklid.nastavitve.")));

    // Modul za shranjevanje ne pride: obrazec je izpolnjen, vrstica pove napako, »Poskusi znova« ga naloži.
    let zapri = true;
    await ctx.route("**/nastavitve-samodejno.js*", (r) => (zapri ? r.abort() : r.continue()));
    await p.reload();
    await p.waitForFunction(() => window.evklid?.showView && document.querySelector("#student-select")?.options.length && !document.querySelector("main[data-posnetek]"));
    await p.evaluate(() => window.evklid.showView("settings"));
    await p.locator("#settings-state.warn button").waitFor({ state: "attached" });
    assert.equal(await p.inputValue(`${f} [name=xp_goal]`), "100");
    assert.match(await p.inputValue(`${f} [name=curriculum_level]`), /^2\. letnik/);
    zapri = false;
    await p.evaluate(() => document.querySelector("#settings-state button").click());
    await p.waitForFunction(() => /shranijo same/.test(document.querySelector("#settings-state").innerText));
  }),
);
