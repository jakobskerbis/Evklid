// 3D ikone sloga Čist: modeli iz ikone-3d-modeli.js → public/ikone-3d/<ime>.webp (144 × 144, prosojno);
// ikone kartice Današnji trening (.hero-icon) še v dvojni meri: <ime>-2.webp.
// Zagon: node scripts/slike/ikone-3d.cjs [ime …]   (brez imen: vse). Potrebuje Playwright Chromium.
const fs = require("node:fs");
const http = require("node:http");
const path = require("node:path");
const { chromium } = require("playwright");

const KOREN = path.join(__dirname, "..", "..");
const CILJ = path.join(KOREN, "public", "ikone-3d");
const VELIKE = ["zap", "target", "medal"];
const STRAN = `<!doctype html><script type="importmap">{"imports":{"three":"/node_modules/three/build/three.module.js","three/addons/":"/node_modules/three/examples/jsm/"}}</script>
<script type="module">import { IKONE, slika } from "/scripts/slike/ikone-3d-modeli.js"; window.slika = slika; window.imena = Object.keys(IKONE);</script>`;

(async () => {
  const streznik = http.createServer((q, r) => {
    if (q.url === "/") return r.writeHead(200, { "content-type": "text/html" }).end(STRAN);
    const f = path.join(KOREN, path.normalize(q.url));
    if (!f.startsWith(KOREN) || !f.endsWith(".js") || !fs.existsSync(f)) return r.writeHead(404).end();
    r.writeHead(200, { "content-type": "text/javascript" }).end(fs.readFileSync(f));
  });
  await new Promise((ok) => streznik.listen(0, "127.0.0.1", ok));
  const b = await chromium.launch({ args: ["--use-gl=angle", "--use-angle=swiftshader", "--enable-unsafe-swiftshader"] });
  try {
    const p = await b.newPage();
    p.on("pageerror", (e) => console.error(e.message));
    await p.goto(`http://127.0.0.1:${streznik.address().port}/`);
    await p.waitForFunction(() => window.imena, null, { timeout: 30000 });
    const vse = await p.evaluate(() => window.imena);
    fs.mkdirSync(CILJ, { recursive: true });
    const imena = process.argv.length > 2 ? process.argv.slice(2) : vse;
    const neznane = imena.filter((i) => !vse.includes(i));
    if (neznane.length) throw new Error(`Ni modela za: ${neznane.join(", ")}. Na voljo: ${vse.join(", ")}`);
    let skupaj = 0;
    for (const [ime, mera, pripona] of imena.flatMap((i) => [[i, 144, ""], ...(VELIKE.includes(i) ? [[i, 288, "-2"]] : [])])) {
      const webp = Buffer.from((await p.evaluate((a) => window.slika(...a), [ime, mera])).split(",")[1], "base64");
      fs.writeFileSync(path.join(CILJ, `${ime}${pripona}.webp`), webp);
      skupaj += webp.length;
    }
    console.log(`${imena.length} ikon, ${(skupaj / 1024).toFixed(0)} KB`);
  } finally {
    await b.close();
    streznik.close();
  }
})();
