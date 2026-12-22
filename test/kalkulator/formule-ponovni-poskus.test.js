// AUDIT-153: Formule so neuspel prenos lista zapomnile za vedno (cache[key] = null), zato je ena prehodna napaka pustila
// list prazen (brez razdelkov in skic) do ponovnega nalaganja strani. Zdaj naslednji prikaz poskusi znova.
import test from "node:test";
import assert from "node:assert/strict";
import http from "node:http";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";

const require = createRequire(import.meta.url);
let playwright = null;
try {
  playwright = require("playwright");
} catch {}
const PUB = path.resolve("public");
const KX = path.resolve("node_modules/katex/dist");
const TYPES = { ".js": "text/javascript", ".css": "text/css", ".json": "application/json", ".woff2": "font/woff2", ".svg": "image/svg+xml" };
const PAGE = `<!doctype html><meta charset="utf-8"><script src="/vendor/katex/katex.min.js"></script><div id="f"></div>
<script type="module">
import { createFormulas } from "/graph/tools.js";
window.klici = 0;
const api = async () => {
  window.klici++;
  if (window.klici === 1) throw new Error("Strežnik je zaseden.");
  return { md: "## Kvadratna funkcija\\n\\nbesedilo", sections: null };
};
window.f = createFormulas(document.getElementById("f"), {
  api,
  t: (k) => k,
  bookKey: () => "MAT-SS",
  renderRich: () => "<h2>Kvadratna funkcija</h2><p>besedilo</p>",
  icon: () => "",
  locale: () => "sl",
});
window.ready = true;
</script>`;

function serve() {
  const server = http.createServer((req, res) => {
    const url = decodeURIComponent(req.url.split("?")[0]);
    if (url === "/t.html") return res.writeHead(200, { "content-type": "text/html; charset=utf-8" }).end(PAGE);
    const file = url.startsWith("/vendor/katex/") ? path.join(KX, url.slice(14)) : path.join(PUB, path.normalize(url));
    if (!(file.startsWith(PUB) || file.startsWith(KX)) || !fs.existsSync(file) || fs.statSync(file).isDirectory()) return res.writeHead(404).end();
    res.writeHead(200, { "content-type": TYPES[path.extname(file)] || "application/octet-stream" }).end(fs.readFileSync(file));
  });
  return new Promise((ok) => server.listen(0, "127.0.0.1", () => ok(server)));
}

test("AUDIT-153: po neuspelem prenosu lista Formul naslednji prikaz poskusi znova", { timeout: 120000 }, async (t) => {
  let browser = null;
  try {
    browser = playwright && (await playwright.chromium.launch());
  } catch {}
  if (!browser) return t.skip("Playwright/Chromium ni nameščen");
  const server = await serve();
  t.after(async () => {
    await browser.close();
    server.close();
  });
  const page = await browser.newPage();
  const errors = [];
  page.on("pageerror", (e) => errors.push(e.message));
  await page.goto(`http://127.0.0.1:${server.address().port}/t.html`);
  page.on("console", (m) => m.type() === "error" && errors.push(m.text()));
  await page.waitForFunction(() => window.ready, null, { timeout: 30000 }).catch((e) => {
    throw new Error(`${e.message}; ${JSON.stringify(errors)}`);
  });
  // prvi prikaz: prenos spodleti, list pove, da zbirke ni
  await page.evaluate(() => window.f.show("MAT-SS"));
  assert.equal(await page.evaluate(() => document.querySelectorAll("#f .fm-sec").length), 0);
  // drugi prikaz (učenec znova izbere list): nov prenos uspe in list se izriše
  // učenec vidi, da gre za prenos (ne »zbirke ni«), in ima gumb za ponovni poskus
  assert.ok(await page.evaluate(() => !!document.querySelector("#f .fm-retry")), "gumb Poskusi znova");
  await page.click("#f .fm-retry");
  await page.waitForFunction(() => window.klici === 2);
  assert.equal(await page.evaluate(() => window.klici), 2, "drugi prikaz poskusi prenos znova");
  assert.ok((await page.evaluate(() => document.querySelectorAll("#f .fm-sec").length)) > 0, "list se izriše");
  assert.deepEqual(errors, []);
});
