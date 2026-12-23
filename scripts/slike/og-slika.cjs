// Slika za predogled povezave (og:image, twitter:image) 1200 × 630 (j 2026-11-16).
// Besedilo: ime, domena in »slovenski AI inštruktor« ter naslov vstopne strani (land.title v public/i18n/sl.js, #750).
// Ime in domena iz brand.json, znak iz scripts/slike/logotip.cjs, pisavi Jost in Atkinson Hyperlegible Next (odprti, @fontsource-variable).
// Slika ni del prvega odprtja: nanjo kažejo samo <meta> v public/index.html, ne href/src (test/jedro/hitrost-proracun.test.js).
//   node scripts/slike/og-slika.cjs   zapiše public/icons/deljenje.jpg (potrebuje playwright, kot scripts/slike/logotip.cjs)
const fs = require("node:fs");
const path = require("node:path");
const { tile } = require("./logotip.cjs");

const ROOT = path.join(__dirname, "..", "..");
const BRAND = JSON.parse(fs.readFileSync(path.join(ROOT, "brand.json"), "utf8"));
const OUT = path.join(ROOT, "public/icons/deljenje.jpg");
const TITLE = `Ko se pri domači nalogi zatakne, ti ${BRAND.name} pokaže naslednji korak.`;
const b64 = (f) => fs.readFileSync(path.join(ROOT, f)).toString("base64");
const face = (name, pkg) => [["latin", "U+0000-00FF"], ["latin-ext", "U+0100-02AF"]].map(([sub, range]) =>
  `@font-face{font-family:${name};font-weight:200 800;src:url(data:font/woff2;base64,${b64(`node_modules/@fontsource-variable/${pkg}/files/${pkg}-${sub}-wght-normal.woff2`)}) format("woff2");unicode-range:${range}}`).join("\n");

const html = `<!doctype html><html lang="sl"><head><meta charset="utf-8"><style>
${face("AH", "atkinson-hyperlegible-next")}
${face("JO", "jost")}
body{margin:0;width:1200px;height:630px;font-family:AH,sans-serif;color:#fff;box-sizing:border-box;padding:0 72px;display:flex;flex-direction:column;justify-content:center;gap:36px;
background:#0b5a93 url(data:image/svg+xml;base64,${b64("public/elementi/kompozicija.svg")}) right bottom / 500px 500px no-repeat}
.row{display:flex;align-items:center;gap:16px}.row svg{flex:none}
.name{font:600 56px JO}
h1{margin:0;max-width:680px;font:600 66px/1.1 JO;letter-spacing:-.01em}
p{margin:0;font-size:32px}
</style></head><body>
<div class="row">${tile({ size: 84, pad: 0.12, radius: 0.22, bg: false })}<span class="name">${BRAND.wordmark.join("")}</span></div>
<h1>${TITLE}</h1>
<p>${BRAND.domain} · slovenski AI inštruktor</p>
</body></html>`;

(async () => {
  const { chromium } = require("playwright");
  const browser = await chromium.launch();
  const page = await browser.newPage({ viewport: { width: 1200, height: 630 }, deviceScaleFactor: 1 });
  await page.setContent(html);
  await page.evaluate(() => document.fonts.ready);
  const over = await page.evaluate(() => document.documentElement.scrollHeight > 630 || document.documentElement.scrollWidth > 1200);
  if (over) throw new Error("besedilo ne gre na sliko 1200 × 630");
  fs.writeFileSync(OUT, await page.screenshot({ type: "jpeg", quality: 90 }));
  await browser.close();
  console.log("✓", path.relative(ROOT, OUT));
})().catch((e) => { console.error(e); process.exit(1); });
