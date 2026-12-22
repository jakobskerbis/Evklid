import { test } from "node:test";
import assert from "node:assert/strict";
import { vidnaSled, LASER } from "../public/zvezek/predstavitev.js";

test("laserski kazalec: sled zbledi v LASER.zbledi ms, mlajše točke so bolj prosojne le s starostjo", () => {
  const tocke = [{ x: 0, y: 0, cas: 0 }, { x: 1, y: 1, cas: 350 }, { x: 2, y: 2, cas: 700 }];
  const v = vidnaSled(tocke, 700);
  assert.deepEqual(v.map((t) => t.x), [1, 2]); // stara točka (700 ms) ni več vidna
  assert.equal(v[0].alfa, 0.5);
  assert.equal(v[1].alfa, 1);
  assert.deepEqual(vidnaSled(tocke, 700 + LASER.zbledi), []);
  assert.deepEqual(vidnaSled([], 0), []);
});

test("AUDIT-231: dva prsta hkrati rišeta vsak svojo sled (točke se v seznamu izmenjujejo)", async () => {
  const { daljiceSledi } = await import("../public/zvezek/predstavitev.js");
  // prst 1 vodoravno, prst 2 navpično; točke izmenično, kot jih pošlje brskalnik
  const vidne = [];
  for (let k = 0; k < 5; k++) {
    vidne.push({ x: k * 10, y: 0, cas: k * 16, poteza: 1 });
    vidne.push({ x: 100, y: k * 10, cas: k * 16 + 8, poteza: 2 });
  }
  const { daljice, zadnja } = daljiceSledi(vidne);
  assert.equal(daljice.length, 8, "4 daljice na prst");
  assert.ok(daljice.every(([a, b]) => a.poteza === b.poteza), "nobena daljica ne veže dveh prstov");
  assert.deepEqual(daljice.filter(([a]) => a.poteza === 1).map(([a, b]) => [a.x, b.x]), [[0, 10], [10, 20], [20, 30], [30, 40]]);
  assert.deepEqual([zadnja.get(1).x, zadnja.get(2).y], [40, 40]);
  // en prst kot prej; premor več kot 80 ms prekine črto
  assert.equal(daljiceSledi([{ x: 0, y: 0, cas: 0, poteza: 1 }, { x: 5, y: 0, cas: 16, poteza: 1 }, { x: 9, y: 0, cas: 200, poteza: 1 }]).daljice.length, 1);
  assert.deepEqual(daljiceSledi([]).daljice, []);
});

// AUDIT-231 (ponovni pregled 18. 12.): pravi dogodki Chromiuma (CDP), samo modul predstavitve na strani brez strežnika.
// Dlan, ki pristane pred pisalom, ne sme risati laserja ob pisalu (kot v urejevalniku: dotik dlani pred pisalom se zavrže).
test("AUDIT-231: laser z dlanjo pred pisalom, dvema prstoma in menjavo strani (pravi dogodki v Chromiumu)", { timeout: 60000 }, async (t) => {
  let chromium;
  try {
    const { createRequire } = await import("node:module");
    chromium = createRequire(import.meta.url)("playwright").chromium;
  } catch {
    return t.skip("Playwright ni nameščen");
  }
  const fs = await import("node:fs");
  const pub = new URL("../public/", import.meta.url);
  const STRAN = `<!doctype html><meta charset="utf-8"><link rel="stylesheet" href="/zvezek/zvezek.css">
<style>html,body{margin:0;height:100%}.zv-urejevalnik{position:fixed;inset:0}.zv-platno{position:absolute;inset:0}</style>
<div class="zv-urejevalnik"><div class="zv-platno"></div></div>
<script type="module">
import { zacniPredstavitev } from "/zvezek/predstavitev.js";
window.__strani = [];
zacniPredstavitev(document.querySelector(".zv-urejevalnik"), { pogon: { tekoca: 0, predstavi: (i) => window.__strani.push(i), pojdiNaStran() {} }, n: () => 3, t: (k) => k, icon: () => "", esc: (s) => s });
window.__pas = (y0, y1) => { const cv = document.querySelector(".zv-laser"), s = cv.width / cv.getBoundingClientRect().width; const d = cv.getContext("2d").getImageData(0, Math.round(y0 * s), cv.width, Math.round((y1 - y0) * s)).data; let n = 0; for (let i = 3; i < d.length; i += 4) if (d[i] > 0) n++; return n; };
window.__ok = 1;
</script>`;
  const browser = await chromium.launch();
  try {
    const ctx = await browser.newContext({ hasTouch: true, viewport: { width: 1000, height: 700 } });
    const p = await ctx.newPage();
    await p.route("http://zvezek.test/**", (r) => {
      const pot = new URL(r.request().url()).pathname;
      if (pot === "/") return r.fulfill({ contentType: "text/html", body: STRAN });
      const f = new URL(`.${pot}`, pub);
      return fs.existsSync(f) ? r.fulfill({ contentType: pot.endsWith(".css") ? "text/css" : "text/javascript", body: fs.readFileSync(f) }) : r.fulfill({ status: 404 });
    });
    await p.goto("http://zvezek.test/");
    await p.waitForFunction(() => window.__ok);
    const cdp = await ctx.newCDPSession(p);
    const dotik = (type, tocke) => cdp.send("Input.dispatchTouchEvent", { type, touchPoints: tocke.map(([id, x, y]) => ({ id, x, y })) });
    const pero = (type, x, y) => cdp.send("Input.dispatchMouseEvent", { type, x, y, button: type === "mouseMoved" ? "none" : "left", buttons: type === "mouseReleased" ? 0 : 1, clickCount: 1, pointerType: "pen" });
    const okvir = () => p.evaluate(() => new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(r))));
    const pas = (y) => p.evaluate((y) => window.__pas(y - 40, y + 40), y);
    const pocisti = () => p.waitForFunction(() => window.__pas(0, 700) === 0, null, { timeout: 3000 });
    // dva prsta hkrati: vsak svoja sled
    await dotik("touchStart", [[1, 100, 150], [2, 100, 450]]);
    for (let k = 1; k <= 8; k++) await dotik("touchMove", [[1, 100 + k * 30, 150], [2, 100 + k * 30, 450]]);
    await okvir();
    assert.ok((await pas(150)) > 0 && (await pas(450)) > 0, "dva prsta: obe sledi");
    await dotik("touchEnd", []);
    await pocisti();
    // dlan pristane pred pisalom, nato piše pisalo, dlan se premika naprej
    await dotik("touchStart", [[5, 100, 450]]);
    for (let k = 1; k <= 3; k++) await dotik("touchMove", [[5, 100 + k * 10, 450]]);
    await pero("mousePressed", 100, 150);
    for (let k = 1; k <= 8; k++) {
      await pero("mouseMoved", 100 + k * 30, 150);
      await dotik("touchMove", [[5, 130 + k * 30, 450]]);
    }
    await okvir();
    assert.ok((await pas(150)) > 0, "sled pisala");
    assert.equal(await pas(450), 0, "dlan pred pisalom ne riše (njena sled se zavrže)");
    await pero("mouseReleased", 340, 150);
    await dotik("touchEnd", []);
    await pocisti();
    // dlan tik po dvigu pisala (do 1,5 s) ne riše; prst pozneje spet riše
    await pero("mousePressed", 100, 150);
    for (let k = 1; k <= 4; k++) await pero("mouseMoved", 100 + k * 30, 150);
    await pero("mouseReleased", 220, 150);
    await dotik("touchStart", [[6, 100, 450]]);
    for (let k = 1; k <= 5; k++) await dotik("touchMove", [[6, 100 + k * 30, 450]]);
    await okvir();
    assert.equal(await pas(450), 0, "dlan tik po pisalu ne riše");
    await dotik("touchEnd", []);
    await pocisti();
    await p.waitForTimeout(1600);
    await dotik("touchStart", [[7, 100, 450]]);
    for (let k = 1; k <= 5; k++) await dotik("touchMove", [[7, 100 + k * 30, 450]]);
    await okvir();
    assert.ok((await pas(450)) > 0, "prst po 1,5 s spet riše");
    await dotik("touchEnd", []);
    await pocisti();
    // menjava strani med potezo: stara sled izgine, poteza na novi strani ni povezana s staro
    await dotik("touchStart", [[1, 100, 300]]);
    for (let k = 1; k <= 5; k++) await dotik("touchMove", [[1, 100 + k * 30, 300]]);
    await p.keyboard.press("ArrowRight");
    await okvir();
    assert.equal(await p.evaluate(() => window.__strani.at(-1)), 1);
    assert.equal(await pas(300), 0, "sled prejšnje strani ne ostane");
    await dotik("touchEnd", []);
  } finally {
    await browser.close();
  }
});
