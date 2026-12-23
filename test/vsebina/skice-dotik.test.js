// AUDIT-315 (7988759954, 7990539656): skica resonance se na dotik proge drsnika ni odzvala, tik ob resonanci je pisalo
// »Resonanca«, nenaložena skica pa se po vrnitvi povezave ni naložila sama.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";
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
    // Najprej ni podatkov o skici, nato še kode (brskalnik si neuspeli import() zapomni).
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
