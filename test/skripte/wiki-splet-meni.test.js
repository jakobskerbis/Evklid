// AUDIT-307: meni spletnega wikija (scripts/wiki-splet.mjs) na ozkem zaslonu. Knjižnice s CDN so blokirane (stran
// pokaže surovo besedilo), zato test teče brez omrežja.
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { sestavi } from "../../scripts/wiki-splet.mjs";

let playwright = null;
try {
  playwright = createRequire(import.meta.url)("playwright");
} catch {}

test("AUDIT-307: med tipkanjem meni ostane odprt, zaprt meni ne ujame fokusa (komentar 7891064126)", { skip: !playwright && "ni Playwrighta", timeout: 60000 }, async (t) => {
  const browser = await playwright.chromium.launch();
  t.after(() => browser.close());
  const page = await browser.newPage({ viewport: { width: 390, height: 844 } });
  const html = sestavi("2000-01-01");
  await page.route("**/*", (r) => (r.request().url() === "http://wiki.test/" ? r.fulfill({ contentType: "text/html", body: html }) : r.abort()));
  await page.goto("http://wiki.test/", { waitUntil: "domcontentloaded" });
  const fokus = () => page.evaluate(() => document.activeElement.id);
  const odprt = () => page.evaluate(() => document.getElementById("app").classList.contains("odprt"));
  const viden = () => page.locator("#isci").isVisible();

  // zaprt meni: tabulator ne gre v skriti meni
  await page.keyboard.press("Tab");
  assert.equal(await fokus(), "odpri");
  assert.equal(await viden(), false);

  await page.click("#odpri");
  await page.locator("#isci").click(); // klik počaka, da se meni odpre; pressSequentially bi pisal v še skrito polje
  await page.keyboard.type("n"); // en znak še ni iskanje
  await page.waitForTimeout(400);
  assert.equal(await odprt(), true);
  await page.keyboard.type("a");
  await page.locator("#vsebina h1", { hasText: "Iskanje: na" }).waitFor();
  assert.equal(await odprt(), true);
  assert.equal(await fokus(), "isci");

  await page.keyboard.press("Enter");
  assert.equal(await odprt(), false);
  assert.equal(await fokus(), "odpri");
  assert.match(await page.textContent("#vsebina h1"), /^Iskanje: na/);

  await page.click("#odpri");
  await page.locator("#isci").click();
  await page.keyboard.press("Escape");
  assert.equal(await odprt(), false);
  assert.equal(await fokus(), "odpri");

  // širok zaslon: meni je vedno viden
  await page.setViewportSize({ width: 1280, height: 800 });
  assert.equal(await viden(), true);
});
