// AUDIT-379: skica Spin, »Vstavi pred izbranega«: kot na sredini krajšega loka, enak za +180° in −180° (ista smer).
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";
import { SKICE_DIR } from "../../server/vsebina/skice.js";
import { vmesniKot } from "../../public/skice-lekcij/veriga-analizatorjev/skica.js";

const razlika = (a, b) => Math.abs(((((a - b) % 360) + 540) % 360) - 180);

test("AUDIT-379: vmesni kot je na sredini in ni odvisen od zapisa smeri", () => {
  assert.equal(vmesniKot(90, 180), 135);
  assert.equal(vmesniKot(90, -180), 135);
  assert.equal(vmesniKot(0, 180), 90);
  assert.equal(vmesniKot(0, -180), 90);
  assert.equal(vmesniKot(0, -90), -45);
  assert.equal(Math.abs(vmesniKot(170, -170)), 180);
  for (let a = -180; a <= 180; a += 5) {
    for (let b = -180; b <= 180; b += 5) {
      const k = vmesniKot(a, b);
      assert.ok(k >= -180 && k <= 180 && k % 5 === 0 && !Object.is(k, -0), `${a}, ${b}: ${k}`);
      // enako oddaljen od obeh (zaokroženo na 5°) in ne dlje kot polovica razlike
      assert.ok(Math.abs(razlika(k, a) - razlika(k, b)) <= 5, `${a}, ${b}: ${k}`);
      assert.ok(razlika(k, a) <= razlika(a, b) / 2 + 2.5, `${a}, ${b}: ${k}`);
    }
    assert.equal(razlika(vmesniKot(a, 180), vmesniKot(a, -180)), 0, `${a}`);
  }
});

let chromium = null;
try {
  chromium = createRequire(import.meta.url)("playwright").chromium;
  if (!fs.existsSync(chromium.executablePath())) chromium = null;
} catch {}

test("AUDIT-379: gumb »Vstavi pred izbranega« da pri +180° in −180° isti kot", { skip: chromium ? false : "Playwright/Chromium ni nameščen", timeout: 60_000 }, async (t) => {
  const browser = await chromium.launch();
  t.after(() => browser.close());
  const page = await browser.newPage();
  await page.route("**/*", (r) => {
    const pot = new URL(r.request().url()).pathname;
    if (pot === "/") return r.fulfill({ contentType: "text/html", body: "<!doctype html><meta charset=utf-8>" });
    const f = path.join(SKICE_DIR, "..", pot);
    if (!fs.existsSync(f)) return r.fulfill({ status: 404 });
    return r.fulfill({ contentType: { ".js": "text/javascript", ".css": "text/css" }[path.extname(f)] || "text/html", body: fs.readFileSync(f, "utf8") });
  });
  await page.goto("http://skice.test/");
  await page.evaluate(async () => {
    document.body.innerHTML = '<div class="skica-lekcije" data-skica="veriga-analizatorjev/veriga"><p>opis</p></div>';
    await (await import("/skice-lekcij/nalozi.js")).oziviSkice(document);
  });
  await page.waitForFunction(() => document.querySelector(".skica-lekcije").shadowRoot?.querySelector('[data-a="vstavi"]'));
  for (const kot of [180, -180]) {
    const vstavljen = await page.evaluate((kot) => {
      const el = document.querySelector(".skica-lekcije").shadowRoot;
      const prej = el.querySelector('[data-p="-1"]');
      while (!prej.disabled) prej.click(); // prvi analizator
      const drs = el.querySelector('input[type="range"]');
      drs.value = kot;
      drs.dispatchEvent(new Event("input"));
      el.querySelector('[data-a="vstavi"]').click();
      return el.querySelector('[data-m="kot"]').textContent;
    }, kot);
    assert.equal(vstavljen, "90°", `${kot}°`);
  }
});
