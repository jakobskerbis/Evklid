// AUDIT-315 (7988759954, 7990539656): skica resonance se na dotik proge drsnika ni odzvala, tik ob resonanci je pisalo
// »Resonanca«, nenaložena skica pa se po vrnitvi povezave ni naložila sama.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import http from "node:http";
import path from "node:path";
import { createRequire } from "node:module";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";
import { SKICE_DIR } from "../../server/vsebina/skice.js";

let chromium = null;
try {
  chromium = createRequire(import.meta.url)("playwright").chromium;
  if (!fs.existsSync(chromium.executablePath())) chromium = null;
} catch {}
const skip = chromium ? false : "Playwright/Chromium ni nameščen";
const vrste = { ".js": "text/javascript", ".css": "text/css", ".html": "text/html" };

/** Telefon 360 px z dotikom; datoteke skic iz public/, `izpad(pot)` vrne 503. */
async function telefon(t, izpad = () => false) {
  const browser = await chromium.launch();
  t.after(() => browser.close());
  const context = await browser.newContext({ viewport: { width: 360, height: 700 }, isMobile: true, hasTouch: true, reducedMotion: "reduce" });
  const page = await context.newPage();
  await page.route("**/*", (r) => {
    const pot = new URL(r.request().url()).pathname;
    if (pot === "/") return r.fulfill({ contentType: "text/html", body: '<!doctype html><meta charset=utf-8><meta name=viewport content="width=device-width,initial-scale=1">' });
    const f = path.join(SKICE_DIR, "..", pot);
    if (izpad(pot)) return r.fulfill({ status: 503 });
    if (!fs.existsSync(f)) return r.fulfill({ status: 404 });
    return r.fulfill({ contentType: vrste[path.extname(f)], body: fs.readFileSync(f, "utf8") });
  });
  await page.goto("http://skice.test/");
  return { page, context };
}

test("AUDIT-315 (7988759954): dotik proge prestavi frekvenco, navpični pomik ne; tik ob 4 Hz ni »Resonanca«", { skip, timeout: 90_000 }, async (t) => {
  const { page, context } = await telefon(t);
  await page.evaluate(async () => {
    document.body.style.margin = "0";
    document.body.innerHTML = '<div class="skica-lekcije" data-skica="nihanje/resonanca"><p>opis</p></div><div style="height:1500px"></div>';
    await (await import("/skice-lekcij/nalozi.js")).oziviSkice(document);
  });
  const drsnik = page.locator('[role="slider"]');
  await page.waitForFunction(() => document.querySelector(".skica-lekcije").shadowRoot.querySelector('[role="slider"]')?.getAttribute("aria-valuetext"));
  await drsnik.scrollIntoViewIfNeeded();
  const vrednost = async () => +(await drsnik.getAttribute("aria-valuenow"));
  const stanje = () => page.locator(".stanje").textContent();
  const mesto = async (hz) => {
    const svg = await page.locator(".oder svg").nth(1).boundingBox();
    const rocaj = await drsnik.boundingBox();
    return { x: svg.x + 34 + (hz * (svg.width - 60)) / 10, y: rocaj.y + rocaj.height / 2 };
  };
  let p = await mesto(6);
  await page.touchscreen.tap(p.x, p.y);
  assert.equal(await vrednost(), 6, "dotik proge");
  p = await mesto(2);
  await page.mouse.click(p.x, p.y + 12);
  assert.equal(await vrednost(), 2, "klik tik pod progo");
  await page.mouse.click(p.x + 100, p.y - 90);
  assert.equal(await vrednost(), 2, "klik v graf ne prestavi");
  await page.mouse.move(p.x + 100, p.y - 90);
  await page.mouse.down();
  await page.mouse.move(p.x + 150, p.y, { steps: 5 });
  await page.mouse.up();
  assert.equal(await vrednost(), 2, "poteg iz grafa na progo ne prestavi");

  // Navpični poteg, ki se začne na progi: stran se premakne, vrednost ostane.
  p = await mesto(8);
  const cdp = await context.newCDPSession(page);
  const prej = await page.evaluate(() => scrollY);
  const prst = (type, y) => cdp.send("Input.dispatchTouchEvent", { type, touchPoints: y == null ? [] : [{ x: p.x, y }] });
  await prst("touchStart", p.y);
  for (let i = 1; i <= 10; i++) await prst("touchMove", p.y - i * 20);
  await prst("touchEnd");
  await page.waitForTimeout(300);
  assert.ok((await page.evaluate(() => scrollY)) > prej + 100, "stran se pomakne");
  assert.equal(await vrednost(), 2);

  await drsnik.scrollIntoViewIfNeeded();
  p = await mesto(3.9);
  await page.touchscreen.tap(p.x, p.y);
  assert.equal(await vrednost(), 3.9);
  assert.match(await stanje(), /^Blizu resonance/);
  await drsnik.focus();
  await page.keyboard.press("ArrowRight");
  assert.match(await stanje(), /^Resonanca:/);
  await page.keyboard.press("ArrowRight");
  assert.equal(await vrednost(), 4.1);
  assert.match(await stanje(), /^Blizu resonance/);
});

for (const [ime, safari] of [["", false], [" (brskalnik brez overflow-anchor)", true]])
  test(`AUDIT-315 (7990539656): po vrnitvi povezave se skice naložijo same, mesto branja ostane${ime}`, { skip, timeout: 90_000 }, async (t) => {
    let brez = true;
    // Najprej ni podatkov o skici, nato še kode.
    let brezKode = true;
    const { page } = await telefon(t, (pot) => (brez && pot.endsWith("/nihanje/slike.html")) || (brezKode && pot.endsWith("/nihanje/skica.js")));
    await page.evaluate(async (safari) => {
      if (safari) {
        const s = CSS.supports.bind(CSS);
        CSS.supports = (a, b) => a !== "overflow-anchor" && (b === undefined ? s(a) : s(a, b));
      }
      document.body.innerHTML = `<div id="drsi" style="height:600px;overflow-y:auto;overflow-anchor:${safari ? "none" : "auto"}">
        <div class="skica-lekcije" data-skica="nihanje/deska"><p>opis ena</p></div><div class="skica-lekcije" data-skica="nihanje/vedri"><p>opis dva</p></div>
        ${"<p>Vrstica besedila lekcije.</p>".repeat(60)}<p id="berem">Tukaj berem.</p>${"<p>Še besedilo.</p>".repeat(40)}</div>`;
      window.M = await import("/skice-lekcij/nalozi.js");
      await window.M.oziviSkice(document);
      document.getElementById("drsi").scrollTop = document.getElementById("berem").offsetTop - 100;
    }, safari);
    const stanje = () => page.evaluate(() => [...document.querySelectorAll(".skica-lekcije")].map((f) => f.dataset.ziva === "1"));
    const vrh = () => page.evaluate(() => document.getElementById("berem").getBoundingClientRect().top);
    const online = () => page.evaluate(() => window.dispatchEvent(new Event("online")));
    assert.deepEqual(await stanje(), [false, false]);
    const prej = await vrh();
    brez = false;
    await online();
    // Mirna slika »vedri« nima kode: naloži se, čeprav sosednja skica še ne more.
    await page.waitForFunction(() => document.querySelector('[data-skica="nihanje/vedri"]').dataset.ziva === "1");
    assert.deepEqual(await stanje(), [false, true]);
    brezKode = false;
    await online();
    await page.waitForFunction(() => document.querySelector('[data-skica="nihanje/deska"]').dataset.ziva === "1");
    await page.waitForTimeout(500);
    assert.ok(Math.abs((await vrh()) - prej) < 2, `mesto branja se je premaknilo za ${(await vrh()) - prej} px`);
  });

for (const safari of [false, true])
  test(`AUDIT-315: opis skice na vrhu zaslona ostane na mestu, ko ga zamenja slika${safari ? " (brez overflow-anchor)" : ""}`, { skip, timeout: 90_000 }, async (t) => {
    let brez = true;
    const { page } = await telefon(t, (pot) => brez && pot.endsWith("/nihanje/slike.html"));
    await page.evaluate(async (sidro) => {
      const skica = (id, ime) => `<div class="skica-lekcije" id="${id}" data-skica="nihanje/${ime}"><p>Opis skice, dolg nekaj besed.</p></div>`;
      document.body.innerHTML = `<div id="drsi" style="height:600px;overflow-y:auto;overflow-anchor:${sidro}">
        ${skica("a", "deska")}${"<p>Vrstica besedila.</p>".repeat(20)}${skica("b", "vedri")}${"<p>Še besedilo.</p>".repeat(40)}</div>`;
      await (await import("/skice-lekcij/nalozi.js")).oziviSkice(document);
      document.getElementById("drsi").scrollTop = document.getElementById("b").offsetTop - 8;
    }, safari ? "none" : "auto");
    const vrh = () => page.evaluate(() => document.getElementById("b").getBoundingClientRect().top);
    const prej = await vrh();
    brez = false;
    await page.evaluate(() => window.dispatchEvent(new Event("online")));
    await page.waitForFunction(() => document.querySelectorAll("[data-ziva]").length === 2);
    await page.waitForTimeout(500);
    assert.ok((await page.evaluate(() => document.getElementById("a").offsetHeight)) > 100, "skica nad bralcem je zrasla");
    assert.ok(Math.abs((await vrh()) - prej) < 2, `skica se je premaknila za ${(await vrh()) - prej} px`);
    // Po popravku velja spet nastavitev strani.
    await page.waitForFunction((s) => document.getElementById("drsi").style.overflowAnchor === s, safari ? "none" : "auto", { timeout: 8000 });
  });

// Učenec se med čakanjem na skice pomakne mimo še nenaložene skice ali bere odstavek tik pod opisom, od katerega se vidi le še rob.
for (const safari of [false, true])
  for (const [ime, zacetek, pomik, cakaj = 0] of [["pomik navzgor", "c", -900], ["pomik navzdol", "c", 900], ["odrezan opis na vrhu", "b", 0], ["paket pride šele po 6 s", "c", 0, 6000]])
    test(`AUDIT-315: mesto branja ostane, ${ime}${safari ? " (brez overflow-anchor)" : ""}`, { skip, timeout: 90_000 }, async (t) => {
      let spusti = null;
      const { page } = await telefon(t, (pot) => !spusti && pot.endsWith("/nihanje/slike.html"));
      await page.evaluate(async (sidro) => {
        const skica = (id, ime) => `<div class="skica-lekcije" id="${id}" data-skica="nihanje/${ime}"><p>Opis skice, dolg nekaj besed.</p></div>`;
        const besedilo = "<p>Vrstica besedila.</p>".repeat(20);
        document.body.innerHTML = `<div id="drsi" style="height:600px;overflow-y:auto;overflow-anchor:${sidro}">
          ${skica("a", "deska")}${besedilo}${skica("b", "vedri")}<p id="pod">Berem.</p>${besedilo}<p id="c">Berem.</p>${besedilo}${skica("d", "deska")}${besedilo}${besedilo}</div>`;
        await (await import("/skice-lekcij/nalozi.js")).oziviSkice(document);
        // Paket pride šele, ko ga spustimo (po pomiku).
        const pravi = window.fetch;
        window.fetch = (...a) => new Promise((r) => (window.spusti ||= []).push(r)).then(() => pravi(...a));
      }, safari ? "none" : "auto");
      spusti = true;
      const berem = await page.evaluate(
        async ([zacetek, pomik, cakaj]) => {
          const d = document.getElementById("drsi");
          const okvir = () => new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(r)));
          const z = document.getElementById(zacetek);
          d.scrollTop = z.offsetTop - d.offsetTop + (zacetek === "b" ? z.offsetHeight - 6 : -5);
          await okvir();
          window.dispatchEvent(new Event("online"));
          d.scrollTop += pomik;
          await okvir();
          window.berem = pomik ? [...d.querySelectorAll("p")].find((x) => x.getBoundingClientRect().top > 0) : document.getElementById(zacetek === "b" ? "pod" : "c");
          const lega = window.berem.getBoundingClientRect().top;
          await new Promise((r) => setTimeout(r, cakaj));
          window.spusti.forEach((r) => r());
          return lega;
        },
        [zacetek, pomik, cakaj],
      );
      await page.waitForFunction(() => document.querySelectorAll("[data-ziva]").length === 3);
      await page.waitForTimeout(500);
      const zdaj = await page.evaluate(() => window.berem.getBoundingClientRect().top);
      assert.ok(Math.abs(zdaj - berem) < 2, `odstavek se je premaknil za ${zdaj - berem} px`);
      // Ko so skice zamenjane, velja spet nastavitev strani.
      await page.waitForFunction((s) => document.getElementById("drsi").style.overflowAnchor === s, safari ? "none" : "auto", { timeout: 8000 });
    });

for (const safari of [false, true])
  test(`AUDIT-315: učenec med nalaganjem skic odpre naslednji korak, mesto ostane${safari ? " (brez overflow-anchor)" : ""}`, { skip, timeout: 90_000 }, async (t) => {
    let spusti = false;
    const { page } = await telefon(t, (pot) => !spusti && pot.endsWith("/nihanje/slike.html"));
    await page.evaluate(async (sidro) => {
      const skica = '<div class="skica-lekcije" data-skica="nihanje/deska"><p>Opis skice, dolg nekaj besed.</p></div>';
      const besedilo = "<p>Vrstica besedila.</p>".repeat(30);
      document.body.innerHTML = `<div id="drsi" style="height:600px;overflow-y:auto;overflow-anchor:${sidro}">
        <p>Naslov.</p><section id="k1">${besedilo}${skica}${besedilo}</section><section id="k2" hidden>${skica}${besedilo}<p id="berem">Berem.</p>${besedilo}</section></div>`;
      await (await import("/skice-lekcij/nalozi.js")).oziviSkice(document);
      const pravi = window.fetch;
      window.fetch = (...a) => new Promise((r) => (window.spusti ||= []).push(r)).then(() => pravi(...a));
    }, safari ? "none" : "auto");
    spusti = true;
    const okvir = () => page.evaluate(() => new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(r))));
    const vrh = () => page.evaluate(() => document.getElementById("berem").getBoundingClientRect().top - document.getElementById("drsi").getBoundingClientRect().top);
    await page.evaluate(() => ((document.getElementById("drsi").scrollTop = 900), window.dispatchEvent(new Event("online"))));
    await okvir();
    // Kot public/textbook.js wireSteps: stari korak le skrije.
    await page.evaluate(() => {
      const d = document.getElementById("drsi");
      document.getElementById("k1").hidden = true;
      document.getElementById("k2").hidden = false;
      d.scrollTop += document.getElementById("berem").getBoundingClientRect().top - d.getBoundingClientRect().top - 5;
    });
    await okvir();
    assert.ok(Math.abs((await vrh()) - 5) < 2, `po menjavi koraka: ${await vrh()} px`);
    await page.evaluate(() => window.spusti.forEach((r) => r()));
    await page.waitForFunction(() => document.querySelectorAll("[data-ziva]").length === 2);
    await page.waitForTimeout(500);
    assert.ok(Math.abs((await vrh()) - 5) < 2, `po nalaganju: ${await vrh()} px`);
  });

test("AUDIT-315: brez nalagalnika skic se lekcija po vrnitvi povezave dopolni sama; ponovni poskus je na voljo tudi brez povezave", { skip, timeout: 180_000 }, async (t) => {
  const app = createApp(openDb(":memory:"), { scheduler: false, log: { error() {}, warn() {}, info() {} } });
  let brezNalagalnika = false;
  let brezKode = 0;
  const server = http
    .createServer((req, res) => {
      const pot = req.url.split("?")[0];
      if ((brezNalagalnika && pot === "/skice-lekcij/nalozi.js") || (pot === "/skice-lekcij/nihanje/skica.js" && brezKode-- > 0)) return res.writeHead(503).end();
      app(req, res);
    })
    .listen(0);
  const base = `http://localhost:${server.address().port}`;
  const browser = await chromium.launch();
  t.after(async () => (await browser.close(), server.close()));
  const { id } = await fetch(`${base}/api/students`, {
    method: "POST",
    headers: { "content-type": "application/json" },
    body: JSON.stringify({ name: "Eva", settings: { educational_track: "SREDNJA_SOLA", curriculum_level: "3. letnik", subject: "FIZ", interests: [] } }),
  }).then((r) => r.json());
  const ctx = await browser.newContext({ serviceWorkers: "allow", locale: "sl-SI" });
  const p = await ctx.newPage();
  await p.addInitScript((sid) => (localStorage.setItem("studentId", String(sid)), localStorage.setItem("evklid.tour", "1")), id);
  await p.goto(base + "/");
  await p.waitForSelector("#view-path #xp-card .hero", { timeout: 60_000 });
  await p.waitForFunction(() => navigator.serviceWorker?.controller, null, { timeout: 30_000 });
  brezNalagalnika = true;
  brezKode = 2;
  await p.evaluate(() => window.evklid.openLesson("FIZ-SS-3/duseno-in-vsiljeno-nihanje"));
  await p.waitForSelector(".skica-lekcije", { state: "attached" });
  await p.waitForTimeout(1500);
  const zive = () => p.evaluate(() => [document.querySelectorAll(".skica-lekcije[data-ziva]").length, document.querySelectorAll(".skica-lekcije").length]);
  assert.equal((await zive())[0], 0);
  brezNalagalnika = false;
  const vseZive = () => p.waitForFunction(() => !document.querySelector(".skica-lekcije:not([data-ziva])"), null, { timeout: 15_000 });
  await p.evaluate(() => window.dispatchEvent(new Event("online")));
  await vseZive().catch(async () => (await p.evaluate(() => window.dispatchEvent(new Event("online"))), vseZive()));
  assert.ok(brezKode <= 0, "koda skice je prišla šele v ponovnem poskusu");
  await p.waitForTimeout(500); // shranjevanje v predpomnilnik teče ob odgovoru
  await ctx.setOffline(true);
  assert.ok(await p.evaluate(() => fetch("/skice-lekcij/nihanje/skica.js").then((r) => r.ok, () => false)), "koda skice brez povezave pod čistim imenom");
});
