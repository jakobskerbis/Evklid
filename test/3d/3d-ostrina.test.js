// Ostra mirna slika 3D prizora (docs/3d.md, scena.js): po kratkem mirovanju en sam okvir z večjo gostoto, ob premiku
// takoj nazaj na gostoto za premikanje.
import { test, before, after } from "node:test";
import assert from "node:assert/strict";
import path from "node:path";
import { fileURLToPath } from "node:url";
import express from "express";
import { gostotaMirne, merilecOkvirja } from "../../public/3d/modeli.js";
import { mount3d } from "../../server/orodja/tri-d.js";
import { playwright } from "../laboratorij/laboratorij-pomoc.js";

const telefon = { dpr: 3, w: 390, h: 500, kakovost: "nizka", dotik: true, gostota: 1.5, casOkvirja: 16.7 };

test("mirna gostota: telefon z gostoto 3 dobi ostrejšo sliko, tudi po znižanju na 1", () => {
  const g = gostotaMirne(telefon);
  assert.ok(g >= 2.8 && g <= 3, String(g));
  assert.ok(390 * 500 * g * g <= 1.6e6, "znotraj meje točk");
  assert.equal(gostotaMirne({ ...telefon, gostota: 1 }), g);
});

test("mirna gostota: iPad na meji točk in računalnik z gostoto 1 ostaneta, kot sta", () => {
  // iPad: meja točk da 1,25 = gostota za premikanje
  assert.equal(gostotaMirne({ ...telefon, dpr: 2, w: 1024, h: 1000, gostota: 1.25 }), 0);
  assert.equal(gostotaMirne({ ...telefon, dotik: false, kakovost: "visoka", dpr: 1, gostota: 1 }), 0);
  // računalnik z gostoto 2: samo, če je samodejna kakovost gostoto znižala
  assert.equal(gostotaMirne({ ...telefon, dotik: false, kakovost: "visoka", dpr: 2, gostota: 2 }), 0);
  assert.equal(gostotaMirne({ ...telefon, dotik: false, kakovost: "visoka", dpr: 2, gostota: 1 }), 2);
});

test("mirna gostota: počasna naprava in skrit oder nič", () => {
  assert.equal(gostotaMirne({ ...telefon, casOkvirja: 80 }), 0);
  assert.equal(gostotaMirne({ ...telefon, gostota: 1, casOkvirja: 40 }), 0);
  assert.equal(gostotaMirne({ ...telefon, w: 1, h: 1 }), 0);
  assert.equal(gostotaMirne({ ...telefon, w: 0, h: 0 }), 0);
});

test("čas okvirja: en sam okvir da čas, prevajanje ob prvem okvirju se pozabi", () => {
  const m = merilecOkvirja();
  assert.equal(m.cas(), 0);
  m.dodaj(2400);
  assert.equal(m.cas(), 2400);
  m.dodaj(17);
  assert.equal(m.cas(), 17);
  for (let i = 0; i < 5; i++) m.dodaj(60); // model postane težji: stari kratki časi izpadejo
  assert.equal(m.cas(), 60);
  m.pobrisi();
  assert.equal(m.cas(), 0);
});

const ROOT = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
const STRAN = `<!doctype html><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<link rel="stylesheet" href="/style.css"><link rel="stylesheet" href="/ui.css"><div id="m"></div>
<script type="module">
import { mountSim } from "/sim/index.js";
window.mount = (id) => mountSim(id, document.getElementById("m"), {});
window.ready = true;
</script>`;

function serve() {
  const app = express();
  app.get("/t-3d.html", (req, res) => res.type("html").send(STRAN));
  mount3d(app, { csp: { "script-src": ["'self'", "'unsafe-inline'"] }, modules: path.join(ROOT, "node_modules") });
  app.use("/vendor/three/build", express.static(path.join(ROOT, "node_modules/three/build")));
  app.use(express.static(path.join(ROOT, "public")));
  return new Promise((ok) => {
    const s = app.listen(0, "127.0.0.1", () => ok(s));
  });
}

let server, browser, base;
before(async () => {
  if (!playwright) return;
  server = await serve();
  base = `http://127.0.0.1:${server.address().port}`;
  browser = await playwright.chromium.launch({ args: ["--use-angle=swiftshader", "--enable-unsafe-swiftshader"] });
});
after(async () => {
  await browser?.close();
  server?.close();
});

test("na telefonu je mirna slika ostrejša: en sam okvir, med vlečenjem prejšnja ločljivost", { skip: !playwright, timeout: 420000 }, async () => {
  const ctx = await browser.newContext({ viewport: { width: 390, height: 844 }, deviceScaleFactor: 3, isMobile: true, hasTouch: true, reducedMotion: "reduce" });
  const p = await ctx.newPage();
  p.setDefaultTimeout(120000);
  await p.goto(`${base}/t-3d.html?preizkus=1`);
  await p.waitForFunction(() => window.ready);
  await p.evaluate(() => void window.mount("3d-celica-eritrocit"));
  await p.waitForFunction(() => window.__scena && !document.querySelector(".k3-nalaganje"), null, { timeout: 120000 });
  const stanje = () => p.evaluate(() => ({ sirina: window.__scena.canvas.width, css: window.__scena.canvas.clientWidth, okvir: window.__scena.renderer.info.render.frame }));
  const mirovanje = async () => {
    let prej = -1;
    for (let i = 0; i < 60; i++) {
      const s = await stanje();
      if (s.okvir === prej) return s;
      prej = s.okvir;
      await p.waitForTimeout(1500);
    }
    assert.fail("prizor ne obmiruje");
  };
  const platno = p.locator(".k3-platno");
  const b = await platno.boundingBox();
  const x = b.x + b.width / 2;
  const y = b.y + b.height / 2;
  const povleci = async () => {
    await p.mouse.move(x, y);
    await p.mouse.down();
    await p.mouse.move(x + 40, y + 10, { steps: 4 });
  };

  // Meja stroška: najprej skoraj nič, nato brez meje (SwiftShader je prepočasen za pravo). Že posamezen okvir mora dati
  // izmerjen čas (> 0), sicer bi bila meja brez učinka in bi prišla ostra slika.
  await p.evaluate(() => (window.__scena.mejaMirneMs = 0.001));
  await mirovanje();
  await povleci();
  await p.mouse.up();
  const premikanje = await mirovanje();
  // Gostota za premikanje je 1,5; na počasnem stroju (CI) jo samodejna kakovost po 40 okvirjih zniža na 1,25 ali 1.
  const medPremikanjem = (s) => [1.5, 1.25, 1].some((g) => Math.abs(s - premikanje.css * g) <= 2) && s <= premikanje.sirina;
  assert.ok(medPremikanjem(premikanje.sirina), `${premikanje.sirina} / ${premikanje.css}`);

  // Vsak izris in širina platna ob njem.
  await p.evaluate(() => {
    const { renderer, canvas } = window.__scena;
    const izris = renderer.render.bind(renderer);
    window.__izrisi = [];
    renderer.render = (...a) => {
      window.__izrisi.push(canvas.width);
      izris(...a);
    };
  });
  const izrisi = () => p.evaluate(() => window.__izrisi.splice(0));
  await povleci();
  await p.mouse.up();
  await mirovanje();
  assert.ok((await izrisi()).every(medPremikanjem), "predrag okvir: brez mirne slike");

  await p.evaluate(() => (window.__scena.mejaMirneMs = 1e9));
  await povleci();
  await p.mouse.up();
  const mirna = await mirovanje();
  const po = await izrisi();
  assert.ok(mirna.sirina >= premikanje.sirina * 1.5, `mirna ${mirna.sirina}, premikanje ${premikanje.sirina}`);
  assert.equal(po.filter((s) => s === mirna.sirina).length, 1, `en sam ostri okvir: ${po}`);
  assert.equal(po.at(-1), mirna.sirina, "ostri okvir je zadnji");
  // še daljše mirovanje: noben okvir več
  await p.waitForTimeout(3000);
  assert.equal((await stanje()).okvir, mirna.okvir);

  // Nov premik: prvi izris je že pri gostoti za premikanje.
  await povleci();
  await p.waitForFunction(() => window.__izrisi.length > 0);
  const med = await p.evaluate(() => ({ prvi: window.__izrisi[0], sirina: window.__scena.canvas.width }));
  await p.mouse.up();
  assert.ok(medPremikanjem(med.prvi), `${med.prvi} / ${premikanje.css}`);
  await ctx.close();
});

test("telesa (merilo kot funkcija, osveženo vsakih 250 ms) v mirovanju dobijo ostro sliko in se ne rišejo naprej", { skip: !playwright, timeout: 240000 }, async () => {
  const ctx = await browser.newContext({ viewport: { width: 390, height: 844 }, deviceScaleFactor: 3, isMobile: true, hasTouch: true, reducedMotion: "reduce" });
  const p = await ctx.newPage();
  p.setDefaultTimeout(120000);
  await p.goto(`${base}/t-3d.html?preizkus=1`);
  await p.waitForFunction(() => window.ready);
  await p.evaluate(() => void window.mount("3d-telesa"));
  await p.waitForFunction(() => window.__scena && !document.querySelector(".k3-nalaganje"), null, { timeout: 120000 });
  await p.evaluate(() => (window.__scena.mejaMirneMs = 1e9));
  await p.waitForFunction(() => window.__scena.canvas.width >= window.__scena.canvas.clientWidth * 2);
  const okvir = () => p.evaluate(() => window.__scena.renderer.info.render.frame);
  const prej = await okvir();
  await p.waitForTimeout(2500);
  assert.equal(await okvir(), prej);
  await ctx.close();
});
