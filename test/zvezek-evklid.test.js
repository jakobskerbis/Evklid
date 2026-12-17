// Zvezek 2 (bere in računa) v pravem brskalniku (Chromium, iPad 820 × 1180 s pisalom):
// - laso okoli zapisa → okence »Izračunaj« / »Nariši graf« → en klic branja (POST calc/read, model zamenjan s ponaredkom)
//   → plošča s popravljivim prepisom in predogledom → »Zapiši rezultat« doda zelen rezultat ob zapis;
// - Razveljavi in Ponovi veljata tudi za Evklidov zapis; predmet gre na strežnik kot zapis (vnos), ne slika;
// - kot na papirju: graf na karu brez okvirja, radirka briše tudi Evklidov zapis (rezultat ob dotiku, graf ob drgnjenju,
//   ne pa ob brisanju učenčeve oznake v grafu);
// - dotik predmeta z lasom odpre prepis: popravek v graf (zelena krivulja), odstrani;
// - po ponovnem nalaganju se predmeti izračunajo in izrišejo znova;
// - neprebran zapis: plošča pove, da zapisa ni prebrala, in se ga da vpisati s tipkami.
import test from "node:test";
import assert from "node:assert/strict";
import crypto from "node:crypto";
import fs from "node:fs";
import { createRequire } from "node:module";
import { openDb } from "../server/db.js";
import { createApp } from "../server/app.js";

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 240000 };
test.after(() => chromium?.close());
const quiet = { error() {}, warn() {}, info() {}, log() {} };
const YEAR = new Date().getFullYear();
const A = "zvezek@primer.si";
const POSNETKI = process.env.ZVEZEK_POSNETKI || ""; // mapa za posnetke (ročni pregled), prazno = brez

async function withServer(prepisi, fn, { namigi = [], skice = [], rokopisi = [] } = {}) {
  const prej = [process.env.EVKLID_ZVEZEK_EMAILS, process.env.EVKLID_DATA_KEY];
  process.env.EVKLID_ZVEZEK_EMAILS = A;
  process.env.EVKLID_DATA_KEY = crypto.randomBytes(32).toString("base64");
  const store = openDb(":memory:");
  const slike = [];
  // Ponaredek branja: vrne naslednji prepis iz seznama (null = zapisa ni mogel prebrati).
  const readCalcFn = async ({ imageBase64, comma }) => {
    slike.push({ dolzina: imageBase64.length, comma });
    return { text: prepisi.length ? prepisi.shift() : null, usage: null, model: "ponaredek" };
  };
  // Ponaredek namiga (Namig v robu): naslednji namig iz seznama.
  const zvezekNamigFn = async () => ({ text: namigi.length ? namigi.shift() : null, usage: null, model: "ponaredek" });
  // Ponaredek preverjanja skice: naslednja ocena iz seznama; zapomni si, kaj je dobil (funkcija, lastnosti).
  const zvezekSkicaFn = async ({ vnos, lastnosti }) => {
    const o = skice.length ? skice.shift() : null;
    if (o) o.dobil = { vnos, lastnosti };
    return { ocena: o?.ocena || null, text: o?.text || null, usage: null, model: "ponaredek" };
  };
  // Ponaredek prepisa strani (iskanje po rokopisu): naslednji prepis iz seznama; zapomni si slike.
  const strani = [];
  const zvezekPrepisFn = async ({ imageBase64, mediaType }) => {
    strani.push({ dolzina: imageBase64.length, mediaType, slika: imageBase64 });
    return { text: rokopisi.length ? rokopisi.shift() : null, usage: null, model: "ponaredek" };
  };
  const app = createApp(store, { accounts: true, scheduler: false, log: quiet, readCalcFn, zvezekNamigFn, zvezekSkicaFn, zvezekPrepisFn });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const signup = async (email) => {
    const jar = {};
    const c = async (path, o = {}) => {
      const res = await fetch(base + path, { method: o.method || "GET", redirect: "manual", headers: { "Content-Type": "application/json", cookie: Object.entries(jar).map(([k, v]) => `${k}=${v}`).join("; ") }, body: o.body ? JSON.stringify(o.body) : undefined });
      for (const ck of res.headers.getSetCookie()) {
        const [kv] = ck.split(";");
        jar[kv.slice(0, kv.indexOf("="))] = kv.slice(kv.indexOf("=") + 1);
      }
      return { status: res.status, body: await res.json().catch(() => null) };
    };
    const r = await c("/api/auth/register", { method: "POST", body: { email, password: "geslo1234", accept_privacy: true, birth_date: "1985-04-12" } });
    assert.equal(r.status, 201, JSON.stringify(r.body));
    const u = new URL(r.body.dev_verify_url);
    await c(u.pathname + u.search);
    const s = await c("/api/students", { method: "POST", body: { name: "Ana", birth_year: YEAR - 17, consent: true } });
    assert.equal(s.status, 201, JSON.stringify(s.body));
    await c(`/api/students/${s.body.id}`, { method: "PUT", body: { settings: { interests: [], game_childhood: [], tour_version: 99 } } });
    await c(`/api/students/${s.body.id}/anketa-teden/pozneje`, { method: "POST", body: {} });
    return { c, jar, sid: s.body.id };
  };
  try {
    await fn({ base, signup, slike, strani });
  } finally {
    await new Promise((r) => server.close(r));
    store.db.close();
    for (const [k, v] of [["EVKLID_ZVEZEK_EMAILS", prej[0]], ["EVKLID_DATA_KEY", prej[1]]]) if (v === undefined) delete process.env[k];
      else process.env[k] = v;
  }
}

async function odpri(base, racun, kontekst = {}) {
  const ctx = await chromium.newContext({ locale: "sl-SI", serviceWorkers: "block", reducedMotion: "reduce", viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2, ...kontekst });
  await ctx.addCookies(Object.entries(racun.jar).map(([name, value]) => ({ name, value, url: base })));
  await ctx.addInitScript((id) => {
    localStorage.setItem("evklid.tour", "done");
    localStorage.setItem("evklid.lang", "sl");
    localStorage.setItem("studentId", String(id));
  }, racun.sid);
  const p = await ctx.newPage();
  const napake = [];
  p.on("pageerror", (e) => napake.push(e.message));
  p.on("console", (m) => m.type() === "error" && napake.push(m.text()));
  await p.goto(base + "/");
  await p.waitForFunction(() => !document.documentElement.hasAttribute("data-zacetek") && !!document.querySelector("#view-path:not([hidden]), #view-me"), null, { timeout: 60000 });
  return { ctx, p, napake };
}
async function vZvezek(p) {
  await p.evaluate(() => (document.querySelector('#tabbar [data-view="me"]:not([hidden])') || document.querySelector('[data-view="me"]'))?.click());
  await p.waitForSelector("#view-me:not([hidden])", { timeout: 20000 });
  await p.locator("#me-zvezek").waitFor({ state: "visible", timeout: 20000 });
  await p.locator("#me-zvezek").click();
}

// Poteza s sintetičnimi dogodki kazalca v točkah strani 1 (pretvorba s kamero pogona).
async function poteza(p, tocke, { tip = "pen", id = 7 } = {}) {
  await p.evaluate(
    async ({ tocke, tip, id }) => {
      const oder = document.querySelector(".zv-oder");
      const r = oder.getBoundingClientRect();
      const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
      const xy = ([x, y]) => ({ clientX: r.left + (x - kx) * ks, clientY: r.top + (y - ky) * ks });
      const ev = (type, pt) => oder.dispatchEvent(new PointerEvent(type, { bubbles: true, cancelable: true, pointerId: id, pointerType: tip, isPrimary: true, pressure: type === "pointerup" ? 0 : 0.6, button: type === "pointermove" ? -1 : 0, buttons: type === "pointerup" ? 0 : 1, ...xy(pt) }));
      ev("pointerdown", tocke[0]);
      for (const t of tocke.slice(1)) {
        ev("pointermove", t);
        await new Promise((ok) => setTimeout(ok, 2));
      }
      ev("pointerup", tocke[tocke.length - 1]);
    },
    { tocke, tip, id },
  );
}
const crta = (a, b, n = 16) => Array.from({ length: n + 1 }, (_, i) => [a[0] + ((b[0] - a[0]) * i) / n, a[1] + ((b[1] - a[1]) * i) / n]);
// Laso: elipsa okoli okvirja (cx, cy, rx, ry).
const elipsa = (cx, cy, rx, ry, n = 40) => Array.from({ length: n + 1 }, (_, i) => [cx + rx * Math.cos((2 * Math.PI * i) / n), cy + ry * Math.sin((2 * Math.PI * i) / n)]);
// »2+3·4« narisano s črtami (vsebina ni pomembna: branje je ponaredek).
async function napisiRacun(p, x = 100, y = 200) {
  await poteza(p, [...crta([x, y], [x + 20, y]), ...crta([x + 20, y], [x, y + 30]).slice(1), ...crta([x, y + 30], [x + 22, y + 30]).slice(1)]);
  await poteza(p, crta([x + 32, y + 15], [x + 52, y + 15]));
  await poteza(p, crta([x + 42, y + 5], [x + 42, y + 25]));
  await poteza(p, crta([x + 62, y], [x + 82, y + 30]));
}
async function streznik(p, sid, zid) {
  await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "saved", null, { timeout: 15000 });
  return p.evaluate(async ([sid, zid]) => (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json(), [sid, zid]);
}
const zelenihTock = (p, sel) =>
  p.evaluate((sel) => {
    const cv = document.querySelector(sel);
    if (!cv) return -1;
    const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
    let n = 0;
    for (let i = 0; i < d.length; i += 4) if (d[i + 1] > 100 && d[i] < 80 && d[i + 2] < 120) n++;
    return n;
  }, sel);
const posnetek = async (p, ime) => POSNETKI && (fs.mkdirSync(POSNETKI, { recursive: true }), await p.screenshot({ path: `${POSNETKI}/${ime}.png` }));

test("Zvezek 2: laso → branje → popravljiv prepis → zelen rezultat; razveljavi; graf; ponovno nalaganje", opts, async () => {
  await withServer(["2+3*4"], async ({ base, signup, slike }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Matematika" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p);
      assert.equal(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze), "4");

      // Laso okoli zapisa: okence z »Izračunaj« in »Nariši graf«.
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 75, 40));
      assert.equal(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze), "4", "laso ni poteza");
      await p.locator(".zv-izbor-okence").waitFor({ state: "visible" });
      await posnetek(p, "1-izbor");
      await p.locator('.zv-izbor-okence [data-namen="racun"]').click();

      // Plošča: prebran zapis v polju, predogled z rezultatom.
      const polje = p.locator(".zv-prepis input");
      await p.waitForFunction(() => document.querySelector(".zv-prepis input")?.value === "2+3*4", null, { timeout: 15000 });
      await p.waitForFunction(() => /14/.test(document.querySelector(".zv-prepis-rez")?.textContent || ""), null, { timeout: 15000 });
      assert.equal(slike.length, 1, "en klic branja");
      assert.ok(slike[0].dolzina > 500 && slike[0].comma === true);
      await posnetek(p, "2-prepis");
      await p.locator('.zv-prepis [data-dejanje="racun"]').click();
      await p.locator('.zv-predmet[data-vrsta="racun"]').waitFor({ state: "visible", timeout: 15000 });
      await p.waitForFunction(() => /14/.test(document.querySelector('.zv-predmet[data-vrsta="racun"]')?.textContent || ""));
      const barva = await p.evaluate(() => getComputedStyle(document.querySelector('.zv-predmet[data-vrsta="racun"]')).color);
      assert.equal(barva, "rgb(30, 127, 79)", "Evklidov zapis je zelen");
      // Na karu vsak znak v svojem kvadratku: robovi celic na navpičnih črtah, vrstica med vodoravnima črtama.
      const celice = await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const r = oder.getBoundingClientRect();
        const el = document.querySelector('.zv-predmet[data-vrsta="racun"]');
        return {
          razred: el.classList.contains("zv-celice"),
          celice: [...el.querySelectorAll(".zv-c")].map((c) => {
            const b = c.getBoundingClientRect();
            return { z: c.textContent, x0: (b.left - r.left) / ks + kx, x1: (b.right - r.left) / ks + kx, y0: (b.top - r.top) / ks + ky, y1: (b.bottom - r.top) / ks + ky };
          }),
        };
      });
      assert.ok(celice.razred, "zapis po kvadratkih");
      assert.deepEqual(celice.celice.map((c) => c.z), ["=", "1", "4"]);
      const naCrti = (v) => Math.abs(v / 20 - Math.round(v / 20)) < 0.02;
      for (const c of celice.celice) assert.ok([c.x0, c.x1, c.y0, c.y1].every(naCrti), `celica »${c.z}« na karu ${JSON.stringify(c)}`);
      // Rezultat je desno od zapisa, na isti višini.
      const [bRez, bOder] = await p.evaluate(() => [document.querySelector('.zv-predmet[data-vrsta="racun"]').getBoundingClientRect().toJSON(), document.querySelector(".zv-oder").dataset.kamera]);
      const [kx, ky, ks] = bOder.split(",").map(Number);
      assert.ok(bRez.left > (182 - kx) * ks, "desno od zapisa");
      assert.equal(await p.locator('[data-orodje="pero"]').getAttribute("aria-pressed"), "true", "po zapisu spet pero");
      await posnetek(p, "3-rezultat");

      // Na strežniku je zapis (vnos), ne slika.
      let s = await streznik(p, a.sid, z.id);
      const pr = s.strani[0].vsebina.predmeti;
      assert.equal(pr.length, 1);
      assert.equal(pr[0].vrsta, "racun");
      assert.equal(pr[0].vnos, "2+3*4");
      assert.equal(pr[0].c, 1);
      assert.ok(!JSON.stringify(pr).includes("data:image"));

      // Razveljavi in Ponovi.
      await p.locator("[data-razveljavi]").click();
      assert.equal(await p.locator(".zv-predmet").count(), 0);
      await p.locator("[data-ponovi]").click();
      await p.locator('.zv-predmet[data-vrsta="racun"]').waitFor({ state: "visible" });

      // Radirka: brisanje v vrstici nad rezultatom ga ne zbriše, dotik rezultata ga (kot na papirju); Razveljavi ga vrne.
      const rez = await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const r = oder.getBoundingClientRect();
        const b = document.querySelector('.zv-predmet[data-vrsta="racun"]').getBoundingClientRect();
        return { x: (b.left + b.width / 2 - r.left) / ks + kx, y: (b.top + b.height / 2 - r.top) / ks + ky, h: b.height / ks };
      });
      await p.locator('[data-orodje="radirka"]').click();
      await poteza(p, [[rez.x - 10, rez.y - rez.h / 2 - 22], [rez.x + 10, rez.y - rez.h / 2 - 22]]);
      assert.equal(await p.locator('.zv-predmet[data-vrsta="racun"]').count(), 1, "vrstica nad rezultatom");
      await poteza(p, [[rez.x, rez.y], [rez.x + 2, rez.y]]);
      await p.waitForFunction(() => !document.querySelector('.zv-predmet[data-vrsta="racun"]'));
      await p.locator("[data-razveljavi]").click();
      await p.locator('.zv-predmet[data-vrsta="racun"]').waitFor({ state: "visible" });

      // Skrij Evklida (samopreverjanje): zapis se ne vidi, radirka ga ne zbriše; ponovni dotik ga pokaže.
      await p.locator("[data-evklid]").click();
      assert.equal(await p.locator("[data-evklid]").getAttribute("aria-pressed"), "true");
      assert.equal(await p.locator('.zv-predmet[data-vrsta="racun"]').isVisible(), false, "skrit zapis");
      await poteza(p, [[rez.x, rez.y], [rez.x + 2, rez.y]]);
      assert.equal(await p.locator('.zv-predmet[data-vrsta="racun"]').count(), 1, "radirka skritega ne zbriše");
      await p.locator("[data-evklid]").click();
      await p.locator('.zv-predmet[data-vrsta="racun"]').waitFor({ state: "visible" });

      // Dotik predmeta z lasom: prepis za urejanje; popravek v graf.
      await p.locator('[data-orodje="laso"]').click();
      const sredina = await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const r = oder.getBoundingClientRect();
        const b = document.querySelector('.zv-predmet[data-vrsta="racun"]').getBoundingClientRect();
        return [(b.left + b.width / 2 - r.left) / ks + kx, (b.top + b.height / 2 - r.top) / ks + ky];
      });
      await poteza(p, [sredina, [sredina[0] + 1, sredina[1]]]);
      await p.locator(".zv-prepis").waitFor({ state: "visible" });
      assert.equal(await polje.inputValue(), "2+3*4");
      assert.equal(await p.locator('.zv-prepis [data-dejanje="odstrani"]').count(), 1);
      await polje.fill("x^2-5x+6=0");
      await p.waitForFunction(() => /x_\{?1|x1|x₁|2/.test(document.querySelector(".zv-prepis-rez")?.textContent || "") && !document.querySelector('.zv-prepis [data-dejanje="graf"]').disabled, null, { timeout: 15000 });
      await posnetek(p, "4-urejanje");
      await p.locator('.zv-prepis [data-dejanje="graf"]').click();
      await p.locator('.zv-predmet[data-vrsta="graf"] canvas').waitFor({ timeout: 20000 });
      assert.equal(await p.locator('.zv-predmet[data-vrsta="racun"]').count(), 0, "račun je zamenjan z grafom");
      assert.ok((await zelenihTock(p, '.zv-predmet[data-vrsta="graf"] canvas')) > 200, "zelena krivulja");
      await posnetek(p, "5-graf");
      // Razveljavi zamenjavo vrne račun, Ponovi spet graf.
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => /14/.test(document.querySelector('.zv-predmet[data-vrsta="racun"]')?.textContent || ""));
      assert.equal(await p.locator('.zv-predmet[data-vrsta="graf"]').count(), 0);
      await p.locator("[data-ponovi]").click();
      await p.locator('.zv-predmet[data-vrsta="graf"] canvas').waitFor({ timeout: 20000 });
      s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani[0].vsebina.predmeti.map((x) => [x.vrsta, x.vnos]), [["graf", "x^2-5x+6=0"]]);
      // Graf leži na karu strani (kot narisan v zvezek): kot na presečišču kara, brez okvirja.
      const gp = s.strani[0].vsebina.predmeti[0];
      assert.ok(gp.x % 20 === 0 && gp.y % 20 === 0, `graf na karu (${gp.x}, ${gp.y})`);
      assert.equal(await p.evaluate(() => getComputedStyle(document.querySelector('.zv-predmet[data-vrsta="graf"]')).borderTopWidth), "0px", "brez okvirja");

      // Ponovno nalaganje: predmet se izriše znova iz zapisa.
      await p.reload();
      await p.waitForFunction(() => !document.documentElement.hasAttribute("data-zacetek"), null, { timeout: 60000 });
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator('.zv-predmet[data-vrsta="graf"] canvas').waitFor({ timeout: 20000 });
      assert.ok((await zelenihTock(p, '.zv-predmet[data-vrsta="graf"] canvas')) > 200);

      // Radirka: dotik ob robu grafa ga ne zbriše, drgnjenje po njem ga (kot na papirju); Razveljavi ga vrne.
      const okvirGrafa = await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const r = oder.getBoundingClientRect();
        const b = document.querySelector('.zv-predmet[data-vrsta="graf"]').getBoundingClientRect();
        return { x0: (b.left - r.left) / ks + kx, y0: (b.top - r.top) / ks + ky, x1: (b.right - r.left) / ks + kx, y1: (b.bottom - r.top) / ks + ky };
      });
      const gy = (okvirGrafa.y0 + okvirGrafa.y1) / 2;
      // učenčeva oznaka v grafu: radirka jo zbriše, graf ostane
      await p.locator('[data-orodje="pero"]').click();
      const oznaka = [];
      for (let k = 0; k <= 20; k++) oznaka.push([okvirGrafa.x0 + 60 + k * 6, okvirGrafa.y0 + 30]);
      await poteza(p, oznaka);
      const prej = Number(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze));
      await p.locator('[data-orodje="radirka"]').click();
      await poteza(p, oznaka);
      assert.equal(Number(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze)), prej - 1, "oznaka zbrisana");
      assert.equal(await p.locator('.zv-predmet[data-vrsta="graf"]').count(), 1, "brisanje oznake ne zbriše grafa");
      await poteza(p, [[okvirGrafa.x0 + 4, gy], [okvirGrafa.x0 + 14, gy]]);
      assert.equal(await p.locator('.zv-predmet[data-vrsta="graf"]').count(), 1, "kratek dotik ne zbriše grafa");
      const drgni = [];
      for (let k = 0; k <= 12; k++) drgni.push([okvirGrafa.x0 + 40 + (k % 2) * 60, gy + k * 3]);
      await poteza(p, drgni);
      await p.waitForFunction(() => !document.querySelector('.zv-predmet[data-vrsta="graf"]'));
      await p.locator("[data-razveljavi]").click();
      await p.locator('.zv-predmet[data-vrsta="graf"] canvas').waitFor({ timeout: 20000 });

      // Odstrani.
      await p.locator('[data-orodje="laso"]').click();
      const g = await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const r = oder.getBoundingClientRect();
        const b = document.querySelector('.zv-predmet[data-vrsta="graf"]').getBoundingClientRect();
        return [(b.left + b.width / 2 - r.left) / ks + kx, (b.top + b.height / 2 - r.top) / ks + ky];
      });
      await poteza(p, [g, [g[0] + 1, g[1]]]);
      await p.locator('.zv-prepis [data-dejanje="odstrani"]').click();
      assert.equal(await p.locator(".zv-predmet").count(), 0);
      s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani[0].vsebina.predmeti, []);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: krog, narisan s peresom, ob dotiku postane laso (izbor brez kroga, razveljavi ga vrne)", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Krog" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    const potez = () => p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p);
      // krog s peresom okoli zapisa je navadna poteza
      await poteza(p, elipsa(141, 215, 75, 40));
      assert.equal(await potez(), "5");
      assert.equal(await p.locator(".zv-izbor-okence").isVisible(), false);
      // dotik peresa daleč od kroga je pika
      await poteza(p, [[400, 600]]);
      assert.equal(await potez(), "6");
      await p.locator("[data-razveljavi]").click();
      assert.equal(await potez(), "5");
      await posnetek(p, "6-krog");
      // dotik peresa na krog: krog izgine, zapis v njem je izbran (okence Izračunaj / Nariši graf)
      await poteza(p, [[216, 215]]);
      await p.locator(".zv-izbor-okence").waitFor({ state: "visible" });
      await posnetek(p, "7-krog-laso");
      assert.equal(await potez(), "4");
      // razveljavi vrne krog
      await p.locator("[data-razveljavi]").click();
      assert.equal(await potez(), "5");
      // pero v izboru piše naprej (vlek izbora le z lasom, funkcija 1)
      await poteza(p, [[216, 215]]);
      await p.locator(".zv-izbor-okence").waitFor({ state: "visible" });
      await poteza(p, crta([120, 205], [160, 205]));
      assert.equal(await potez(), "5", "poteza peresa v izboru je zapis");
      assert.equal(await p.locator(".zv-izbor-okence").isVisible(), false);
      await p.locator("[data-razveljavi]").click();
      await p.locator("[data-razveljavi]").click();
      assert.equal(await potez(), "5", "krog spet tu");
      // izbor s krogom ostane ob izbiri lasa in se z njim premakne
      await poteza(p, [[216, 215]]);
      await p.locator(".zv-izbor-okence").waitFor({ state: "visible" });
      await p.locator('[data-orodje="laso"]').click();
      assert.equal(await p.locator(".zv-izbor-okence").isVisible(), true, "laso obdrži izbor");
      const prej = await p.evaluate(() => document.querySelector(".zv-izbor-okence").getBoundingClientRect().y);
      // dovolj daleč, da je premik viden, tudi če okence (višje od izbora) skoči z vrha pod izbor ali obratno
      await poteza(p, crta([141, 215], [141, 615], 12));
      await p.locator(".zv-izbor-okence").waitFor({ state: "visible" });
      const potem = await p.evaluate(() => document.querySelector(".zv-izbor-okence").getBoundingClientRect().y);
      assert.ok(potem - prej > 50, `izbor premaknjen (${prej} → ${potem})`);
      assert.equal(await potez(), "4");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Preveri korak (dve vrstici → kljukica ali križec, le zanesljiva sodba)", opts, async () => {
  await withServer(["2x+3=7", "2x+3=7"], async ({ base, signup, slike }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Korak" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p, 100, 200);
      await napisiRacun(p, 100, 260);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 245, 80, 70));
      await p.locator('.zv-izbor-okence [data-namen="korak"]').click();
      const prej = p.locator('.zv-korak-plosca [data-polje="0"]');
      const potem = p.locator('.zv-korak-plosca [data-polje="1"]');
      await p.waitForFunction(() => document.querySelector('.zv-korak-plosca [data-polje="1"]')?.value === "2x+3=7", null, { timeout: 15000 });
      assert.equal(slike.length, 2, "dve vrstici, dve branji");
      const gumb = p.locator('.zv-korak-plosca [data-dejanje="korak"]');
      // nezanesljivo: brez sodbe se ne da zapisati
      await potem.fill("y=2");
      await p.waitForFunction(() => document.querySelector(".zv-korak-sodba")?.textContent && !document.querySelector(".zv-korak-sodba").dataset.sodba, null, { timeout: 15000 });
      assert.equal(await gumb.isDisabled(), true);
      await potem.fill("x=3");
      await p.waitForFunction(() => document.querySelector(".zv-korak-sodba")?.dataset.sodba === "narobe", null, { timeout: 15000 });
      await potem.fill("2x=4");
      await p.waitForFunction(() => document.querySelector(".zv-korak-sodba")?.dataset.sodba === "prav", null, { timeout: 15000 });
      assert.equal(await prej.inputValue(), "2x+3=7");
      await gumb.click();
      const el = p.locator('.zv-predmet[data-vrsta="korak"]');
      await el.waitFor({ state: "visible", timeout: 15000 });
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="korak"]')?.dataset.sodba === "prav", null, { timeout: 15000 });
      assert.equal((await el.textContent()).trim(), "✓");
      await posnetek(p, "8-korak");
      // korak ostane po ponovnem nalaganju (strežnik ga sprejme)
      const shranjeno = await streznik(p, a.sid, z.id);
      const k = shranjeno.strani[0].vsebina.predmeti.find((x) => x.vrsta === "korak");
      assert.equal(k?.pred, "2x+3=7");
      assert.equal(k?.vnos, "2x=4");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Preveri izpeljavo (tri vrstice → ocena ob vsaki, en korak zgodovine)", opts, async () => {
  await withServer(["2x+3=7", "2x=4", "x=3"], async ({ base, signup, slike }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Izpeljava" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p, 100, 200);
      await napisiRacun(p, 100, 260);
      await napisiRacun(p, 100, 320);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 275, 85, 105));
      await p.locator('.zv-izbor-okence [data-namen="korak"]').click();
      await p.locator(".zv-izpeljava").waitFor({ timeout: 15000 });
      await p.waitForFunction(() => document.querySelector('.zv-izpeljava [data-polje="2"]')?.value === "x=3", null, { timeout: 15000 });
      assert.equal(slike.length, 3, "tri vrstice, tri branja");
      await p.waitForFunction(() => [...document.querySelectorAll(".zv-izpeljava .zv-korak-sodba")].map((e) => e.dataset.sodba).join() === "prav,narobe", null, { timeout: 15000 });
      await posnetek(p, "9-izpeljava-plosca");
      await p.locator('.zv-izpeljava [data-dejanje="korak"]').click();
      await p.waitForFunction(() => [...document.querySelectorAll('.zv-predmet[data-vrsta="korak"]')].map((e) => e.dataset.sodba).sort().join() === "narobe,prav", null, { timeout: 15000 });
      await posnetek(p, "9-izpeljava");
      // kartice iz napak (ideja 19): napačni korak gre v ponavljanje, pravilni ne
      await p.locator("#toast", { hasText: "kartic" }).waitFor({ timeout: 15000 });
      await posnetek(p, "24-kartice-iz-napak");
      const kartice = await p.evaluate(async (sid) => (await (await fetch(`/api/students/${sid}/flashcards`)).json()).cards, a.sid);
      assert.equal(kartice.length, 1, JSON.stringify(kartice));
      assert.equal(kartice[0].source, "zvezek");
      assert.equal(kartice[0].topic, "Zvezek", "sklop brez imena zvezka (flashcards.topic ni šifriran; pregled #1401)");
      assert.match(kartice[0].front, /`2x=4` ⇒ `x=3`/);
      assert.match(kartice[0].back, /ni pravilen.*Poišči napako/);
      // obe oceni sta en korak zgodovine
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => !document.querySelector('.zv-predmet[data-vrsta="korak"]'), null, { timeout: 15000 });
      await p.locator("[data-ponovi]").click();
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="korak"]').length === 2, null, { timeout: 15000 });
      const shranjeno = await streznik(p, a.sid, z.id);
      const k = shranjeno.strani[0].vsebina.predmeti.filter((x) => x.vrsta === "korak").map((x) => `${x.pred}→${x.vnos}`);
      assert.deepEqual(k.sort(), ["2x+3=7→2x=4", "2x=4→x=3"]);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Namig v robu (obkroženo → zelen namig ob zapisu, shrani se)", opts, async () => {
  const besedilo = "Na obeh straneh enačbe najprej odštej 3, nato deli z 2.";
  await withServer(
    [],
    async ({ base, signup }) => {
      const a = await signup(A);
      const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Namig" } })).body.zvezek;
      const { ctx, p, napake } = await odpri(base, a);
      try {
        await vZvezek(p);
        await p.locator(`[data-zv-odpri="${z.id}"]`).click();
        await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
        await napisiRacun(p, 100, 200);
        await p.locator('[data-orodje="laso"]').click();
        await poteza(p, elipsa(126, 215, 60, 40));
        await p.locator('.zv-izbor-okence [data-namen="namig"]').click();
        const el = p.locator('.zv-predmet[data-vrsta="namig"]');
        await el.waitFor({ state: "visible", timeout: 15000 });
        assert.equal((await el.textContent()).trim(), besedilo);
        await posnetek(p, "10-namig");
        const shranjeno = await streznik(p, a.sid, z.id);
        const n = shranjeno.strani[0].vsebina.predmeti.find((x) => x.vrsta === "namig");
        assert.equal(n?.vnos, besedilo);
        assert.ok(n.x > 150 && n.w >= 160, "desno od zapisa, v robu");
        assert.deepEqual(napake, []);
      } finally {
        await ctx.close();
      }
    },
    { namigi: [besedilo] },
  );
});

test("Zvezek: Vprašaj inštruktorja (funkcija 10): izrez gre v klepet kot slika z vpisanim vprašanjem, »Nazaj« vrne na isto stran", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Vprašanje" } })).body.zvezek;
    const s2 = (await a.c(`${pot}/${z.id}/strani`, { method: "POST", body: {} })).body.stran;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      // Inštruktor v premičnem oknu: ob vprašanju mora priti v ospredje (ne ostati pod Zvezkom čez cel zaslon)
      assert.ok(await p.evaluate(() => window.evklid.openWindow("chat")), "klepet v oknu");
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      // na drugi strani
      await p.locator('.zv-slicica[data-i="1"]').click();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[data-i="1"]')?.getAttribute("aria-current") === "page");
      await napisiRacun(p, 100, 1320); // druga stran (prva je 0–1120)
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(126, 1335, 60, 40));
      await p.locator('.zv-izbor-okence [data-namen="vprasaj"]').click();
      await p.waitForSelector("#view-chat:not([hidden])", { timeout: 15000 });
      assert.equal(await p.locator(".okno #view-chat").count(), 0, "klepet ni več v oknu");
      assert.ok(await p.locator("#input").isVisible(), "polje klepeta je vidno");
      assert.equal(await p.evaluate(() => document.elementFromPoint(...(({ x, y, width, height }) => [x + width / 2, y + height / 2])(document.querySelector("#input").getBoundingClientRect()))?.closest("#view-chat") != null), true, "nič ga ne prekriva");
      assert.equal(await p.locator("#input").inputValue(), "Pomagaj mi pri tem zapisu iz mojega zvezka.");
      await p.locator("#image-preview:not([hidden])").waitFor({ timeout: 15000 });
      assert.ok((await p.locator("#image-preview img").getAttribute("src")).startsWith("data:image/"));
      await posnetek(p, "11-vprasaj");
      // nič se ne pošlje samo: vprašanje ostane v polju, da ga učenec dopolni in pošlje
      await p.waitForTimeout(300);
      assert.equal(await p.locator("#input").inputValue(), "Pomagaj mi pri tem zapisu iz mojega zvezka.");
      // »Nazaj na: Vprašanje« odpre zvezek na drugi strani
      await p.locator("#chat-return").click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await p.waitForFunction(() => document.querySelector('.zv-slicica[data-i="1"]')?.getAttribute("aria-current") === "page", null, { timeout: 10000 });
      assert.equal(await p.locator(".zv-naslov").innerText(), "Vprašanje");
      assert.ok(s2.id);
      // drugič vpraša, a iz klepeta gre drugam (Jaz) brez »Nazaj na«: Zvezek se odpre v knjižnici, ne na stari strani
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(126, 1335, 60, 40));
      await p.locator('.zv-izbor-okence [data-namen="vprasaj"]').click();
      await p.waitForSelector("#view-chat:not([hidden])", { timeout: 15000 });
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).waitFor({ timeout: 20000 });
      assert.equal(await p.locator(".zv-urejevalnik").count(), 0, "brez »Nazaj na« ni vrnitve v zvezek");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Kopiraj zapis (funkcija 22): laso → LaTeX ali besedilo v odložišče, na stran se nič ne zapiše", opts, async () => {
  await withServer(["sqrt(16)/2"], async ({ base, signup, slike }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Kopiraj" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      // odložišče: zapomni si, kar bi šlo vanj (writeText za takoj znan niz, write z obljubo, ko se zapis še računa)
      await p.evaluate(() => {
        window.__kopije = [];
        navigator.clipboard.writeText = async (s) => void window.__kopije.push(s);
        navigator.clipboard.write = async (items) => void window.__kopije.push(await (await items[0].getType("text/plain")).text());
      });
      await napisiRacun(p, 100, 200);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 80, 45));
      await p.locator('.zv-izbor-okence [data-namen="latex"]').click();
      const polje = p.locator(".zv-prepis input");
      await p.waitForFunction(() => document.querySelector(".zv-prepis input")?.value === "sqrt(16)/2", null, { timeout: 15000 });
      assert.equal(slike.length, 1, "en zapis, eno branje");
      const tex = p.locator('.zv-prepis [data-kopiraj="tex"]');
      const besedilo = p.locator('.zv-prepis [data-kopiraj="besedilo"]');
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-kopiraj="tex"]')?.disabled, null, { timeout: 15000 });
      // kopiranje in »Natisni na stran« (funkcija 31): brez Zapiši, Graf in Tabela; predogled ulomka s korenom je viden
      assert.deepEqual(await p.locator(".zv-prepis [data-dejanje]").evaluateAll((v) => v.map((b) => b.dataset.dejanje)), ["tisk"]);
      assert.match(await tex.getAttribute("class"), /primary/);
      assert.equal(await p.locator(".zv-prepis-predogled").isVisible(), true, "učenec vidi, kaj bo kopiral");
      await posnetek(p, "45-kopiraj");
      // Enter kopira LaTeX, plošča ostane odprta
      await polje.press("Enter");
      await p.waitForFunction(() => window.__kopije.length === 1, null, { timeout: 10000 });
      assert.deepEqual(await p.evaluate(() => window.__kopije), ["\\frac{\\sqrt{16}}{2}"]);
      // sporočilo pride en okvir za kopijo (prepis.js kopiraj: najprej prazno za bralnik zaslona, nato requestAnimationFrame)
      await p.waitForFunction(() => /LaTeX/.test(document.querySelector(".zv-prepis-stanje")?.textContent || ""), null, { timeout: 10000 });
      assert.equal(await p.locator(".zv-prepis").count(), 1);
      // popravljen zapis: besedilo polja; LaTeX takoj po tipkanju (še ni izračunan) gre kot obljuba; enote pokončno
      await polje.fill("2+3*4");
      await besedilo.click();
      await p.waitForFunction(() => window.__kopije.length === 2, null, { timeout: 10000 });
      await polje.fill("3,5 m + 2 m");
      await polje.press("Enter");
      await p.waitForFunction(() => window.__kopije.length === 3, null, { timeout: 10000 });
      assert.deepEqual((await p.evaluate(() => window.__kopije)).slice(1), ["2+3*4", "3{,}5\\,\\mathrm{m}+2\\,\\mathrm{m}"]);
      // formula s črko brez vrednosti se vseeno kopira (kalkulator bi rekel »manjka r«)
      await polje.fill("A=pi r^2");
      await p.waitForFunction(() => document.querySelector(".zv-prepis-stanje")?.textContent === "", null, { timeout: 10000 });
      assert.equal(await tex.isDisabled(), false);
      // odložišče zavrne: LaTeX se pokaže označen, da ga učenec kopira sam
      await p.evaluate(() => {
        navigator.clipboard.writeText = async () => { throw new Error("ne"); };
        navigator.clipboard.write = async () => { throw new Error("ne"); };
        document.execCommand = () => false;
      });
      await tex.click();
      await p.locator(".zv-prepis-tex").waitFor({ state: "visible", timeout: 10000 });
      assert.equal(await p.locator(".zv-prepis-tex").inputValue(), "A = \\pi r^{2}");
      assert.equal(await p.evaluate(() => document.activeElement?.classList.contains("zv-prepis-tex")), true);
      await p.keyboard.press("Escape");
      await p.locator(".zv-prepis").waitFor({ state: "detached", timeout: 10000 });
      // na stran se ni zapisalo nič, tudi na strežniku ne
      assert.equal(await p.locator(".zv-predmet").count(), 0);
      const shranjeno = await streznik(p, a.sid, z.id);
      assert.deepEqual(shranjeno.strani[0].vsebina.predmeti ?? [], []);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Pretvori (funkcija 31): laso → Pretvori ali kopiraj → rokopis postane natisnjen zapis na istem mestu; razveljavi, urejanje, skrij Evklida", opts, async () => {
  await withServer(["sqrt(16)/2", "x+1=3; x=2"], async ({ base, signup, slike }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Natisni" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    const stPotez = () => p.evaluate(() => Number(document.querySelector(".zv-urejevalnik").dataset.poteze));
    const vStrani = (sel) =>
      p.evaluate((sel) => {
        const oder = document.querySelector(".zv-oder");
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const r = oder.getBoundingClientRect();
        const b = document.querySelector(sel).getBoundingClientRect();
        return { x0: (b.left - r.left) / ks + kx, x1: (b.right - r.left) / ks + kx, y0: (b.top - r.top) / ks + ky, y1: (b.bottom - r.top) / ks + ky };
      }, sel);
    await p.addInitScript(() => (window.print = () => (window.__tiskano = (window.__tiskano || 0) + 1)));
    try {
      await p.reload();
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p, 100, 200); // rokopis: x 100–182, y 200–230
      await poteza(p, crta([600, 600], [700, 640])); // druga poteza zunaj izbora ostane
      assert.equal(await stPotez(), 5);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 80, 45));
      await p.locator('.zv-izbor-okence [data-namen="latex"]').click();
      const polje = p.locator(".zv-prepis input");
      await p.waitForFunction(() => document.querySelector(".zv-prepis input")?.value === "sqrt(16)/2", null, { timeout: 15000 });
      assert.equal(slike.length, 1, "en zapis, eno branje");
      const gumb = p.locator('.zv-prepis [data-dejanje="tisk"]');
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="tisk"]')?.disabled, null, { timeout: 15000 });
      // natisni ali kopiraj (brez rezultata, Graf, Tabela, Odstrani); Enter ostane »Kopiraj LaTeX« (funkcija 22)
      assert.equal(await p.locator(".zv-prepis [data-dejanje]").count(), 1);
      assert.equal(await p.locator(".zv-prepis [data-kopiraj]").count(), 2);
      assert.equal(await p.locator(".zv-prepis-rez").textContent(), "");
      // zapis, ki ga ni mogoče izrisati, se ne natisne
      await polje.fill("(((");
      await p.waitForFunction(() => document.querySelector('.zv-prepis [data-dejanje="tisk"]')?.disabled, null, { timeout: 15000 });
      await polje.fill("sqrt(16)/2");
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="tisk"]')?.disabled, null, { timeout: 15000 });
      await posnetek(p, "63-natisni-plosca");
      await gumb.click();
      const tisk = p.locator('.zv-predmet[data-vrsta="tisk"]');
      await tisk.locator(".katex").waitFor({ state: "visible", timeout: 15000 });
      assert.equal(await stPotez(), 1, "rokopis izbora je zamenjan, poteza zunaj ostane");
      assert.equal(await tisk.getAttribute("aria-label"), "sqrt(16)/2");
      assert.equal(await p.evaluate(() => document.activeElement?.dataset.orodje), "pero", "fokus na peresu");
      // na istem mestu: levi rob kot rokopis, sredina v vrstici rokopisa; barva črnila (modra), ne Evklidova zelena
      const b = await vStrani('.zv-predmet[data-vrsta="tisk"]');
      assert.ok(Math.abs(b.x0 - 100) < 4, JSON.stringify(b));
      assert.ok(Math.abs((b.y0 + b.y1) / 2 - 215) < 6, JSON.stringify(b));
      assert.equal(await tisk.evaluate((el) => getComputedStyle(el).color), "rgb(35, 64, 142)");
      assert.equal(await p.locator('[data-orodje="pero"]').getAttribute("aria-pressed"), "true", "po tisku spet pero");
      await posnetek(p, "64-natisnjeno");
      let s = await streznik(p, a.sid, z.id);
      let st0 = s.strani[0].vsebina;
      assert.equal(st0.poteze.length, 1);
      assert.deepEqual(st0.predmeti.map(({ vrsta, vnos, b }) => ({ vrsta, vnos, b })), [{ vrsta: "tisk", vnos: "sqrt(16)/2", b: "modra" }]);
      // Razveljavi vrne rokopis in odstrani natisnjeno (en korak), Ponovi spet natisne
      await p.locator("[data-razveljavi]").click();
      assert.equal(await stPotez(), 5);
      assert.equal(await tisk.count(), 0);
      await p.locator("[data-ponovi]").click();
      await tisk.waitFor({ state: "visible" });
      assert.equal(await stPotez(), 1);
      // Skrij Evklida skrije le Evklidove zapise; natisnjen zapis je učenčev in ostane
      await p.locator("[data-evklid]").click();
      assert.equal(await p.locator("[data-evklid]").getAttribute("aria-pressed"), "true");
      assert.equal(await tisk.isVisible(), true);
      // tudi v PDF in tisku (Evklidovih zapisov tam takrat ni)
      await p.locator("[data-zv-tisk]").click();
      await p.locator('.zv-okence-izvoz button[value="ok"]').click();
      await p.waitForFunction(() => window.__tiskano === 1, null, { timeout: 20000 });
      assert.equal(await p.locator('.zv-tisk .zv-predmet[data-vrsta="tisk"] .katex').count(), 1);
      await p.mouse.click(5, 5);
      await p.waitForFunction(() => !document.querySelector(".zv-tisk"));
      await p.locator("[data-evklid]").click();
      // dotik z lasom: popravi zapis (ali ga odstrani)
      await p.locator('[data-orodje="laso"]').click();
      const sr = await vStrani('.zv-predmet[data-vrsta="tisk"]');
      await poteza(p, [[(sr.x0 + sr.x1) / 2, (sr.y0 + sr.y1) / 2], [(sr.x0 + sr.x1) / 2 + 1, (sr.y0 + sr.y1) / 2]]);
      await p.locator(".zv-prepis").waitFor({ state: "visible" });
      assert.equal(await polje.inputValue(), "sqrt(16)/2");
      assert.equal(await p.locator('.zv-prepis [data-dejanje="odstrani"]').count(), 1);
      await polje.fill("x^2+1");
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="tisk"]')?.disabled, null, { timeout: 15000 });
      await gumb.click();
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="tisk"]')?.getAttribute("aria-label") === "x^2+1", null, { timeout: 15000 });
      assert.equal(slike.length, 1, "urejanje ne bere znova");
      s = await streznik(p, a.sid, z.id);
      st0 = s.strani[0].vsebina;
      assert.deepEqual(st0.predmeti.map((q) => q.vnos), ["x^2+1"]);
      // navadno besedilo ostane besedilo (s presledkom), ne produkt poševnih črk
      await poteza(p, [[(sr.x0 + sr.x1) / 2, (sr.y0 + sr.y1) / 2], [(sr.x0 + sr.x1) / 2 + 1, (sr.y0 + sr.y1) / 2]]);
      await p.locator(".zv-prepis").waitFor({ state: "visible" });
      await polje.fill("Pitagorov izrek");
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="tisk"]')?.disabled, null, { timeout: 15000 });
      await gumb.click();
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="tisk"]')?.getAttribute("aria-label") === "Pitagorov izrek", null, { timeout: 15000 });
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="tisk"] .katex')?.textContent.includes("Pitagorov izrek"), null, { timeout: 15000 });
      // dve vrstici rokopisa, prepis »a; b«: dva natisnjena zapisa, vsak na mestu svoje vrstice (ne sistem v oklepaju)
      await p.locator('[data-orodje="pero"]').click();
      await napisiRacun(p, 100, 400);
      await napisiRacun(p, 100, 460);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 445, 95, 80));
      await p.locator('.zv-izbor-okence [data-namen="latex"]').click();
      await p.waitForFunction(() => document.querySelector(".zv-prepis input")?.value === "x+1=3; x=2", null, { timeout: 15000 });
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="tisk"]')?.disabled, null, { timeout: 15000 });
      await gumb.click();
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="tisk"] .katex').length === 3, null, { timeout: 15000 });
      const vrstici = await p.evaluate(() => [...document.querySelectorAll('.zv-predmet[data-vrsta="tisk"]')].slice(1).map((el) => el.getAttribute("aria-label")));
      assert.deepEqual(vrstici, ["x+1=3", "x=2"]);
      const y1 = (await vStrani('.zv-predmet[data-vrsta="tisk"]:nth-child(2)')), y2 = await vStrani('.zv-predmet[data-vrsta="tisk"]:nth-child(3)');
      assert.ok(Math.abs((y1.y0 + y1.y1) / 2 - 415) < 8 && Math.abs((y2.y0 + y2.y1) / 2 - 475) < 8, JSON.stringify([y1, y2]));
      assert.equal(await p.locator(".zv-predmet .katex .mopen.delimcenter, .zv-predmet .katex .delimsizing").count(), 0, "brez zavitega oklepaja");
      await posnetek(p, "65-pretvori-vrstici");
      // en korak: Razveljavi vrne obe vrstici rokopisa
      const pred = await stPotez();
      await p.locator("[data-razveljavi]").click();
      assert.equal(await stPotez(), pred + 8);
      assert.equal(await tisk.count(), 1);
      // po ponovnem nalaganju je zapis spet natisnjen
      await p.reload();
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await tisk.locator(".katex").waitFor({ state: "visible", timeout: 20000 });
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Oznake zapisov (funkcija 23): laso → Označi → Ponovi; značka, seznam v kazalu z izrezom, skok, radirka", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Oznake" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p, 100, 560);
      await p.locator('[data-orodje="laso"]').click();
      const izberi = async () => {
        await poteza(p, elipsa(141, 575, 80, 45));
        await p.locator(".zv-izbor-okence [data-oznaci]").click();
      };
      await izberi();
      // izbira oznake: le tri oznake in »Nazaj«; »Nazaj« vrne vse gumbe
      const okence = p.locator(".zv-izbor-okence");
      await okence.locator('[data-oznaka="ponovi"]').waitFor({ state: "visible" });
      assert.equal(await okence.locator('[data-namen="racun"]').isVisible(), false);
      assert.equal(await okence.locator("[data-oznaci]").getAttribute("aria-expanded"), "true");
      await okence.locator("[data-oznaci-nazaj]").click();
      await okence.locator('[data-namen="racun"]').waitFor({ state: "visible" });
      assert.equal(await okence.locator('[data-oznaka="ponovi"]').isVisible(), false);
      await okence.locator("[data-oznaci]").click();
      await okence.locator('[data-oznaka="ponovi"]').click();
      const znacka = p.locator('.zv-predmet[data-vrsta="oznaka"]');
      await znacka.waitFor({ state: "visible", timeout: 10000 });
      assert.equal((await znacka.textContent()).trim(), "Za ponovitev");
      assert.equal(await okence.isVisible(), false, "izbor se zapre");
      // značka je nad zapisom (ne čez njega)
      const zb = await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const r = oder.getBoundingClientRect();
        const b = document.querySelector('.zv-predmet[data-vrsta="oznaka"]').getBoundingClientRect();
        return { x: (b.left + b.width / 2 - r.left) / ks + kx, y: (b.top + b.height / 2 - r.top) / ks + ky, spodaj: (b.bottom - r.top) / ks + ky };
      });
      assert.ok(zb.spodaj <= 562, JSON.stringify(zb));
      // ista oznaka na istem mestu se ne podvoji; nov izbor ima spet zaprto izbiro oznake
      await poteza(p, elipsa(141, 575, 80, 45));
      assert.equal(await okence.locator("[data-oznaci]").getAttribute("aria-expanded"), "false");
      await okence.locator("[data-oznaci]").click();
      await okence.locator('[data-oznaka="ponovi"]').click();
      await p.locator("#toast", { hasText: "že označen" }).waitFor({ timeout: 10000 });
      assert.equal(await znacka.count(), 1);
      // druga oznaka: Pomembno
      await izberi();
      await okence.locator('[data-oznaka="pomembno"]').click();
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="oznaka"]').length === 2, null, { timeout: 10000 });
      await posnetek(p, "46-oznake");
      const shranjeno = await streznik(p, a.sid, z.id);
      const oz = shranjeno.strani[0].vsebina.predmeti.filter((x) => x.vrsta === "oznaka");
      assert.deepEqual(oz.map((x) => x.vnos).sort(), ["pomembno", "ponovi"]);
      assert.ok(oz.every((x) => Array.isArray(x.ob) && x.ob[1] < 570 && x.ob[3] > 580), JSON.stringify(oz));
      // kazalo: seznam »Označeno« z izrezom označenega dela strani; dotik skoči na mesto oznake
      await p.locator("[data-zv-kazalo]").click();
      const seznam = p.locator(".zv-okence-kazalo .zv-oznake");
      await seznam.waitFor({ state: "visible", timeout: 10000 });
      assert.equal(await seznam.locator("[data-zv-na-stran]").count(), 2);
      assert.deepEqual(await seznam.locator("h4 > span:first-of-type").allTextContents(), ["Za ponovitev", "Pomembno"]);
      const izrez = await seznam.locator("canvas.zv-oznaka-izrez").first().evaluate((cv) => {
        const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
        let crnilo = 0;
        for (let i = 0; i < d.length; i += 4) if (d[i] < 120 && d[i + 2] > 80) crnilo++;
        return { w: cv.width, h: cv.height, crnilo };
      });
      assert.ok(izrez.w > 40 && izrez.h > 10 && izrez.crnilo > 20, JSON.stringify(izrez));
      await posnetek(p, "47-oznake-kazalo");
      const ky = async () => Number((await p.locator(".zv-oder").getAttribute("data-kamera")).split(",")[1]);
      const prej = await ky();
      await seznam.locator("[data-zv-na-stran]").first().click();
      await p.locator(".zv-okence-kazalo").waitFor({ state: "detached" });
      await p.waitForFunction((prej) => Number(document.querySelector(".zv-oder").dataset.kamera.split(",")[1]) > prej + 100, prej, { timeout: 10000 });
      // iskanje najde ime oznake
      await p.locator("[data-zv-kazalo]").click();
      await p.locator(".zv-okence-kazalo input[name=q]").fill("pomembno");
      await p.locator(".zv-okence-kazalo .zv-zadetek").waitFor({ timeout: 10000 });
      assert.match(await p.locator(".zv-okence-kazalo .zv-zadetek").textContent(), /Oznaka/);
      await p.locator('.zv-okence-kazalo button[value="ok"]').click();
      await p.locator(".zv-okence-kazalo").waitFor({ state: "detached" });
      // radirka zbriše značko (zapis pod njo ostane), Razveljavi jo vrne
      const poteze = await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze);
      const prva = await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const r = oder.getBoundingClientRect();
        const b = document.querySelector('.zv-predmet[data-vrsta="oznaka"]').getBoundingClientRect();
        return { x: (b.left + b.width / 2 - r.left) / ks + kx, y: (b.top + b.height / 2 - r.top) / ks + ky };
      });
      await p.locator('[data-orodje="radirka"]').click();
      await poteza(p, [[prva.x - 4, prva.y], [prva.x + 4, prva.y]]);
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="oznaka"]').length === 1, null, { timeout: 10000 });
      assert.equal(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze), poteze, "zapis ostane");
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="oznaka"]').length === 2, null, { timeout: 10000 });
      // znački gresta z zapisom: premik z lasom (en korak zgodovine), izbris
      const yZnack = async () => (await streznik(p, a.sid, z.id)).strani[0].vsebina.predmeti.filter((x) => x.vrsta === "oznaka").map((x) => x.y);
      const prejY = await yZnack();
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 575, 80, 45));
      await okence.waitFor({ state: "visible" });
      await poteza(p, crta([141, 575], [141, 775]));
      await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje !== "saved", null, { timeout: 5000 }).catch(() => {});
      const potemY = await yZnack();
      assert.deepEqual(potemY.map((y, k) => Math.round(y - prejY[k])), [200, 200], JSON.stringify({ prejY, potemY }));
      await okence.locator('[data-uredi="izbrisi"]').click();
      await p.waitForFunction(() => !document.querySelector('.zv-predmet[data-vrsta="oznaka"]'), null, { timeout: 10000 });
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="oznaka"]').length === 2, null, { timeout: 10000 });
      await p.locator("[data-razveljavi]").click();
      assert.deepEqual((await yZnack()).map((y, k) => Math.round(y - prejY[k])), [0, 0], "Razveljavi premik vrne tudi znački");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Povezave (funkcija 24): laso → Označi → Poveži; stran zvezka in lekcija Evklida, dotik sledi povezavi", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Povezave" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    const tekoca = () => p.evaluate(() => Number(document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i ?? -1));
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await p.locator("[data-zv-nova]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 2);
      assert.equal(await tekoca(), 1);
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "0", null, { timeout: 10000 });
      await napisiRacun(p, 100, 560);
      await p.locator('[data-orodje="laso"]').click();
      const okence = p.locator(".zv-izbor-okence");
      const povezi = async () => {
        await poteza(p, elipsa(141, 575, 80, 45));
        await okence.locator("[data-oznaci]").click();
        await okence.locator("[data-povezi]").click();
        await p.locator(".zv-okence-povezava").waitFor({ state: "visible", timeout: 10000 });
      };
      // povezava na 2. stran: okence našteje le druge strani
      await povezi();
      const dlg = p.locator(".zv-okence-povezava");
      assert.deepEqual(await dlg.locator(".zv-kazalo [data-zv-cilj]").allTextContents(), ["2. stran"]);
      await posnetek(p, "49-povezave-okence");
      await dlg.locator(".zv-kazalo [data-zv-cilj]").click();
      await dlg.waitFor({ state: "detached" });
      const znacke = p.locator('.zv-predmet[data-vrsta="povezava"]');
      await znacke.first().waitFor({ state: "visible", timeout: 10000 });
      assert.equal((await znacke.first().textContent()).trim(), "2. stran");
      // ista povezava na istem mestu se ne podvoji
      await povezi();
      await dlg.locator(".zv-kazalo [data-zv-cilj]").click();
      await p.locator("#toast", { hasText: "že povezan" }).waitFor({ timeout: 10000 });
      assert.equal(await znacke.count(), 1);
      // povezava na lekcijo: iskanje, le teme z lekcijo
      await povezi();
      await dlg.locator("input[name=lq]").fill("pitagorov izrek");
      const lekcija = dlg.locator('[data-zv-cilj="l:MAT-OS-8/pitagorov-izrek"]');
      await lekcija.waitFor({ timeout: 10000 });
      await lekcija.click();
      await dlg.waitFor({ state: "detached" });
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="povezava"]').length === 2, null, { timeout: 10000 });
      assert.equal((await znacke.nth(1).textContent()).trim(), "Pitagorov izrek");
      // značke ne prekrivajo zapisa ne druga druge
      const okvirji = await p.evaluate(() => [...document.querySelectorAll('.zv-predmet[data-vrsta="povezava"] button')].map((b) => b.getBoundingClientRect().toJSON()));
      assert.ok(okvirji[0].right <= okvirji[1].left + 1 || okvirji[0].bottom <= okvirji[1].top + 1 || okvirji[1].bottom <= okvirji[0].top + 1, JSON.stringify(okvirji));
      await posnetek(p, "48-povezave");
      const shranjeno = await streznik(p, a.sid, z.id);
      const pov = shranjeno.strani[0].vsebina.predmeti.filter((x) => x.vrsta === "povezava");
      assert.deepEqual(pov.map((x) => x.cilj), [`s:${shranjeno.strani[1].id}`, "l:MAT-OS-8/pitagorov-izrek"]);
      assert.ok(pov.every((x) => Array.isArray(x.ob)), JSON.stringify(pov));
      // pisalo s peresom in radirka gresta skozi značko na stran: pika ostane, radirka značko zbriše (Razveljavi jo vrne)
      const tapni = (sel, tip, n = 0) =>
        p.evaluate(({ sel, tip, n }) => {
          const r = document.querySelectorAll(sel)[n].getBoundingClientRect();
          const x = r.left + r.width / 2, y = r.top + r.height / 2;
          const el = document.elementFromPoint(x, y);
          const o = { bubbles: true, cancelable: true, pointerId: 9, pointerType: tip, isPrimary: true, clientX: x, clientY: y, pressure: 0.5, buttons: 1 };
          el.dispatchEvent(new PointerEvent("pointerdown", o));
          el.dispatchEvent(new PointerEvent("pointermove", { ...o, clientX: x + 1 }));
          el.dispatchEvent(new PointerEvent("pointerup", { ...o, clientX: x + 1, buttons: 0, pressure: 0 }));
          el.dispatchEvent(new MouseEvent("click", { bubbles: true, cancelable: true, detail: 1, clientX: x, clientY: y }));
          return el.closest("[data-zv-povezava]") != null;
        }, { sel, tip, n });
      await p.locator('[data-orodje="pero"]').click();
      const potez = () => p.evaluate(() => Number(document.querySelector(".zv-urejevalnik").dataset.poteze));
      const prejPotez = await potez();
      assert.equal(await tapni('.zv-predmet[data-vrsta="povezava"] button', "pen"), true, "dotik zadene značko");
      await p.waitForFunction((n) => Number(document.querySelector(".zv-urejevalnik").dataset.poteze) > n, prejPotez, { timeout: 5000 });
      assert.equal(await tekoca(), 0, "pero ne sledi povezavi");
      assert.equal(await p.locator(".zv-lekcija").count(), 0);
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction((n) => Number(document.querySelector(".zv-urejevalnik").dataset.poteze) === n, prejPotez, { timeout: 5000 });
      await p.locator('[data-orodje="radirka"]').click();
      await tapni('.zv-predmet[data-vrsta="povezava"] button', "mouse", 1);
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="povezava"]').length === 1, null, { timeout: 5000 });
      assert.equal(await p.locator(".zv-lekcija").count(), 0, "radirka ne sledi povezavi");
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="povezava"]').length === 2, null, { timeout: 5000 });
      await p.locator('[data-orodje="laso"]').click();
      // dotik povezave na stran skoči na 2. stran (tudi z orodjem laso)
      await znacke.first().locator("button").click();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "1", null, { timeout: 10000 });
      // dotik povezave na lekcijo odpre lekcijo ob zvezku
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "0", null, { timeout: 10000 });
      await znacke.nth(1).locator("button").click();
      await p.locator(".zv-lekcija .zv-lk-naslov").filter({ hasText: "Pitagorov izrek" }).waitFor({ timeout: 15000 });
      // ime povezave na stran sledi jezičku strani
      await p.locator('.zv-slicica[data-i="1"]').click();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "1", null, { timeout: 10000 });
      await p.locator("[data-zv-kazalo]").click();
      await p.locator(".zv-okence-kazalo input[name=ime]").fill("Uvod");
      await p.locator('.zv-okence-kazalo button[value="ok"]').click();
      await p.locator(".zv-okence-kazalo").waitFor({ state: "detached" });
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="povezava"] span')?.textContent === "2. stran · Uvod", null, { timeout: 10000 });
      // iskanje najde povezavo na lekcijo po imenu (povezave na stran ne, njeno ime se spreminja)
      await p.locator("[data-zv-kazalo]").click();
      await p.locator(".zv-okence-kazalo input[name=q]").fill("pitagorov");
      await p.locator(".zv-okence-kazalo .zv-zadetek").waitFor({ timeout: 10000 });
      assert.match(await p.locator(".zv-okence-kazalo .zv-zadetek").first().textContent(), /Povezava/);
      await p.locator('.zv-okence-kazalo button[value="ok"]').click();
      await p.locator(".zv-okence-kazalo").waitFor({ state: "detached" });
      // izbrisana stran (v košu): značka pove »Strani ni več«, dotik to pove in ne skoči
      await p.locator('.zv-slicica[data-i="1"]').click();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "1", null, { timeout: 10000 });
      await p.locator("[data-zv-brisi-stran]").click();
      await p.locator(".zv-okence button[type=submit]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 1, null, { timeout: 10000 });
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="povezava"] span')?.textContent === "Strani ni več", null, { timeout: 10000 });
      await znacke.first().locator("button").click();
      await p.locator("#toast", { hasText: "Te strani ni več" }).waitFor({ timeout: 10000 });
      assert.equal(await tekoca(), 0);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Predloge strani (funkcija 25): Cornellovi zapiski, tedenski plan, laboratorijsko poročilo", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Biologija", predloga: "cornell" } })).body.zvezek;
    assert.equal(z.predloga, "cornell");
    const zadnja = (await a.c(`${pot}/${z.id}`)).body.strani[0].id;
    const s2 = (await a.c(`${pot}/${z.id}/strani`, { method: "POST", body: { predloga: "plan", za: zadnja } })).body.stran;
    await a.c(`${pot}/${z.id}/strani`, { method: "POST", body: { predloga: "lab", za: s2.id } });
    const { ctx, p, napake } = await odpri(base, a);
    // temnejša točka papirja okoli (x, y) strani (črta predloge ali napis): najmanjša rdeča komponenta
    const temno = (x, y, r = 3) =>
      p.evaluate(([x, y, r]) => {
        const cv = document.querySelector(".zv-oder canvas");
        const [kx, ky, ks] = document.querySelector(".zv-oder").dataset.kamera.split(",").map(Number);
        const dpr = cv.width / cv.clientWidth;
        const c = cv.getContext("2d");
        let naj = 255;
        for (let dx = -r; dx <= r; dx++) for (let dy = -r; dy <= r; dy++) naj = Math.min(naj, c.getImageData(Math.round((x - kx) * ks * dpr) + dx, Math.round((y - ky) * ks * dpr) + dy, 1, 1).data[0]);
        return naj;
      }, [x, y, r]);
    const naStran = async (i) => {
      await p.locator(`.zv-slicica[data-i="${i}"]`).click();
      await p.waitForFunction((i) => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === String(i), i, { timeout: 10000 });
      await p.waitForTimeout(300);
    };
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      // Cornell: stolpec vprašanj (x 240) in črta povzetka (y 900) temnejša od vrstic; napis nad stolpcem
      assert.ok((await temno(240, 500)) < 170, "stolpec vprašanj");
      assert.ok((await temno(500, 900, 1)) < 170, "povzetek");
      assert.ok((await temno(400, 600, 6)) > 120 && (await temno(400, 615, 1)) > 230, "med vrsticami prazno");
      // pisanje v stolpcu zapiskov (pero na predlogi deluje kot na vsakem papirju)
      await napisiRacun(p, 300, 380);
      assert.equal(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze), "4");
      await posnetek(p, "50-cornell");
      await naStran(1);
      assert.ok((await temno(150, 600)) < 170, "plan: stolpec dni");
      await posnetek(p, "51-tedenski-plan");
      await naStran(2);
      assert.ok((await temno(300, 330, 1)) < 170, "poročilo: razdelek »Postopek«");
      assert.ok((await temno(300, 700, 1)) < 230, "poročilo: karo meritev");
      await posnetek(p, "52-laboratorijsko-porocilo");
      // napisi predlog v jeziku vmesnika (tudi v tisku in PDF)
      const napisi = await p.evaluate(async () => {
        const { svgStrani } = await import("/zvezek/tisk.js");
        return ["cornell", "plan", "lab"].map((pr) => svgStrani({ predloga: pr, poteze: [] }));
      });
      assert.match(napisi[0], /Vprašanja in ključne besede/);
      assert.match(napisi[1], /Ponedeljek[\s\S]*Nedelja/);
      assert.match(napisi[2], /Naslov vaje[\s\S]*Meritve in graf/);
      // »+« za poročilom: stran s črtami, ne nov obrazec
      await p.locator("[data-zv-nova]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 4);
      // nova stran s predlogo iz okenca papirjev (predloge pod svojim naslovom)
      await p.locator("[data-zv-nova-papir]").click();
      assert.equal(await p.locator('.zv-nova-stran input[name=predloga]:checked').getAttribute("value"), "crte");
      assert.deepEqual(await p.locator('.zv-nova-stran fieldset:has(input[value="cornell"]) input').evaluateAll((v) => v.map((x) => x.value)), ["cornell", "plan", "lab"]);
      await p.locator('.zv-nova-stran label:has(input[value="cornell"])').click();
      await posnetek(p, "53-predloge-izbira");
      await p.locator(".zv-nova-stran button[type=submit]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 5);
      const s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani.map((x) => x.predloga), ["cornell", "plan", "lab", "crte", "cornell"]);
      // telefon: okence papirjev brez vodoravnega drsenja, vse predloge dosegljive
      await p.setViewportSize({ width: 360, height: 740 });
      await p.locator("[data-zv-nova-papir]").click();
      assert.ok(await p.locator(".zv-nova-stran").evaluate((d) => d.scrollWidth <= d.clientWidth));
      assert.equal(await p.locator(".zv-nova-stran input[name=predloga]").count(), 11);
      await posnetek(p, "54-predloge-telefon");
      await p.locator(".zv-nova-stran [data-zv-preklici]").click();
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Barva papirja (funkcija 26): temen papir s svetlim črnilom, samodejno po temi, e-papir bel, tisk bel", opts, async () => {
  await withServer([], async ({ base, signup, strani }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Temno" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    // svetlost (povprečje barvnih komponent) najtemnejše in najsvetlejše točke v okolici (x, y) strani
    const svetlost = (x, y, r = 4) =>
      p.evaluate(([x, y, r]) => {
        const cv = document.querySelector(".zv-oder canvas");
        const [kx, ky, ks] = document.querySelector(".zv-oder").dataset.kamera.split(",").map(Number);
        const dpr = cv.width / cv.clientWidth;
        const d = cv.getContext("2d").getImageData(Math.round((x - kx) * ks * dpr) - r, Math.round((y - ky) * ks * dpr) - r, 2 * r + 1, 2 * r + 1).data;
        let min = 255, max = 0;
        for (let i = 0; i < d.length; i += 4) {
          const v = (d[i] + d[i + 1] + d[i + 2]) / 3;
          (min = Math.min(min, v)), (max = Math.max(max, v));
        }
        return { min, max };
      }, [x, y, r]);
    // »Slog« je okence le na ozkem zaslonu; na računalniku so gumbi v vrstici
    const slog = async () => {
      if (await p.locator("[data-slog]").isVisible()) await p.locator("[data-slog]").click();
    };
    const izberi = async (v) => {
      await slog();
      await p.locator("[data-papir]").click();
      const d = p.locator(".zv-okence-papir");
      await d.waitFor({ state: "visible" });
      await d.locator(`label:has(input[value="${v}"])`).click();
      await d.locator('button[type="submit"]').click();
      await d.waitFor({ state: "detached" });
    };
    try {
      await p.clock.install();
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p, 100, 200);
      assert.ok((await svetlost(410, 710, 1)).min > 230, "privzeto svetel papir");
      // brez izbire papir sledi temi aplikacije (j 10. 12. 2026)
      await p.evaluate(() => document.documentElement.classList.add("dark"));
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik.zv-papir-temen"), null, { timeout: 5000 });
      assert.ok((await svetlost(410, 710, 1)).max < 60, "privzeto v temni temi: temen papir");
      await p.evaluate(() => document.documentElement.classList.remove("dark"));
      await p.waitForFunction(() => !document.querySelector(".zv-urejevalnik.zv-papir-temen"), null, { timeout: 5000 });
      await izberi("temen");
      assert.equal(await p.locator(".zv-urejevalnik.zv-papir-temen").count(), 1);
      assert.ok((await svetlost(410, 710, 1)).max < 60, "temen papir");
      assert.ok((await svetlost(110, 215, 8)).max > 150, "črnilo na temnem papirju je svetlo");
      assert.equal(await p.evaluate(() => localStorage.getItem("evklid.zvezek.papir")), "temen");
      // tisk in PDF ostaneta bela
      const svg = await p.evaluate(async () => (await import("/zvezek/tisk.js")).svgStrani({ predloga: "karo", poteze: [] }));
      assert.match(svg, /<rect width="800" height="1120" fill="#fff"\/>/);
      await posnetek(p, "55-temen-papir");
      // e-papir je vedno bel
      await slog();
      await p.locator("[data-epapir]").click();
      assert.ok((await svetlost(410, 710, 1)).min > 230, "e-papir bel");
      assert.equal(await p.locator(".zv-urejevalnik.zv-papir-temen").count(), 0);
      await slog();
      await p.locator("[data-epapir]").click();
      assert.ok((await svetlost(410, 710, 1)).max < 60);
      // samodejno: sledi temi aplikacije
      await izberi("auto");
      assert.ok((await svetlost(410, 710, 1)).min > 230, "svetla tema: svetel papir");
      await p.evaluate(() => document.documentElement.classList.add("dark"));
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik.zv-papir-temen"), null, { timeout: 5000 });
      assert.ok((await svetlost(410, 710, 1)).max < 60, "temna tema: temen papir");
      await p.evaluate(() => document.documentElement.classList.remove("dark"));
      await p.waitForFunction(() => !document.querySelector(".zv-urejevalnik.zv-papir-temen"), null, { timeout: 5000 });
      // izbira ostane na napravi ob ponovnem odprtju
      await izberi("rumen");
      await p.locator("[data-zv-nazaj]").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      const rumen = await p.evaluate(() => {
        const cv = document.querySelector(".zv-oder canvas");
        const [kx, ky, ks] = document.querySelector(".zv-oder").dataset.kamera.split(",").map(Number);
        const dpr = cv.width / cv.clientWidth;
        return [...cv.getContext("2d").getImageData(Math.round((410 - kx) * ks * dpr), Math.round((710 - ky) * ks * dpr), 1, 1).data];
      });
      assert.ok(rumen[0] > 240 && rumen[2] < 225, `rumenkast papir ${rumen}`);
      // nova stran z izbiro papirja deluje tudi ob izbrani barvi papirja
      await p.locator("[data-zv-nova-papir]").click();
      await p.locator('dialog.zv-okence input[name="predloga"]').first().waitFor();
      await p.keyboard.press("Escape");
      await p.locator("dialog.zv-okence").waitFor({ state: "detached" });
      // prepis rokopisa (iskanje) dobi svetlo stran tudi s temnega papirja
      await izberi("temen");
      await poteza(p, crta([100, 300], [400, 310]));
      await poteza(p, crta([100, 340], [380, 350]));
      await poteza(p, crta([100, 380], [300, 390]));
      await streznik(p, a.sid, z.id);
      await p.clock.runFor(100_000);
      for (let k = 0; k < 100 && !strani.length; k++) await p.waitForTimeout(100);
      assert.ok(strani.length >= 1, "stran se prepiše");
      const svetlostSlike = await p.evaluate(async (b64) => {
        const img = new Image();
        img.src = `data:image/jpeg;base64,${b64}`;
        await img.decode();
        const cv = document.createElement("canvas");
        (cv.width = img.width), (cv.height = img.height);
        const g = cv.getContext("2d");
        g.drawImage(img, 0, 0);
        const d = g.getImageData(0, 0, cv.width, cv.height).data;
        let v = 0;
        for (let i = 0; i < d.length; i += 4) v += (d[i] + d[i + 1] + d[i + 2]) / 3;
        return v / (d.length / 4);
      }, strani.at(-1).slika);
      assert.ok(svetlostSlike > 220, `prepis dobi svetlo stran (${svetlostSlike})`);
      assert.ok((await svetlost(410, 710, 1)).max < 60, "na zaslonu ostane temen papir");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Hitri zapisek (funkcija 27): en dotik z Učne poti ali iz klepeta do prazne strani v zvezku Hitri zapiski", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const { ctx, p, napake } = await odpri(base, a);
    const zvezki = () => p.evaluate(async (sid) => (await (await fetch(`/api/students/${sid}/zvezek`)).json()).zvezki, a.sid);
    const odprt = async () => {
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      return p.evaluate(() => ({ naslov: document.querySelector(".zv-naslov")?.textContent.trim() }));
    };
    const naPot = async () => {
      await p.evaluate(() => (document.querySelector('#tabbar [data-view="path"]:not([hidden])') || document.querySelector('[data-view="path"]'))?.click());
      await p.waitForSelector("#view-path:not([hidden])", { timeout: 20000 });
    };
    try {
      // računalnik z miško (brez pisanja): nič se ne ustvari, odpre se knjižnica z razlago
      const pc = await odpri(base, a, { isMobile: false, hasTouch: false, viewport: { width: 1280, height: 800 } });
      try {
        await pc.p.locator("#path-hitri").waitFor({ state: "visible", timeout: 20000 });
        await pc.p.locator("#path-hitri").click();
        await pc.p.locator(".zv-knjiznica").waitFor({ timeout: 20000 });
        await pc.p.locator(".toast", { hasText: "samo gledaš" }).first().waitFor({ timeout: 5000 });
        assert.equal((await zvezki()).length, 0, "brez pisala se zvezek ne ustvari");
      } finally {
        await pc.ctx.close();
      }
      // z Učne poti: zvezek se ustvari, odpre se prazna stran
      await naPot();
      await p.locator("#path-hitri").waitFor({ state: "visible", timeout: 20000 });
      // na ozkem telefonu sta oba gumba v vrstici ob »Učna pot«
      for (const w of [320, 390]) {
        await p.setViewportSize({ width: w, height: 844 });
        const r = await p.evaluate(() => [...document.querySelectorAll("#view-path .path-label-row > *")].map((e) => e.getBoundingClientRect()).map((b) => [b.left, b.right, b.top]));
        assert.ok(r[0][1] <= r[1][0] && r[1][1] <= r[2][0] + 1 && r[2][1] <= w && r.every((b) => Math.abs(b[2] - r[1][2]) < 12), `${w}: ${JSON.stringify(r)}`);
        if (w === 390) await posnetek(p, "56-hitri-zapisek-pot");
      }
      await p.setViewportSize({ width: 820, height: 1180 });
      await p.locator("#path-hitri").click();
      assert.equal((await odprt()).naslov, "Hitri zapiski");
      let z = (await zvezki()).filter((x) => x.naslov === "Hitri zapiski");
      assert.equal(z.length, 1);
      assert.equal(z[0].strani, 1);
      assert.equal(await p.locator(".zv-nazaj").getAttribute("aria-label"), "Nazaj");
      await poteza(p, crta([100, 160], [400, 170]));
      await streznik(p, a.sid, z[0].id);
      // nazaj: tja, od koder je učenec prišel
      await p.locator("[data-zv-nazaj]").click();
      await p.waitForSelector("#view-path:not([hidden])", { timeout: 20000 });
      // iz glave klepeta: nova prazna stran na koncu istega zvezka
      await p.evaluate(() => (document.querySelector('#tabbar [data-view="chat"]:not([hidden])') || document.querySelector('[data-view="chat"]'))?.click());
      await p.waitForSelector("#view-chat:not([hidden])", { timeout: 20000 });
      await p.locator("#chat-hitri").waitFor({ state: "visible", timeout: 20000 });
      await p.locator("#chat-hitri").click();
      await odprt();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[data-i="1"]')?.getAttribute("aria-current") === "page", null, { timeout: 10000 });
      z = (await zvezki()).filter((x) => x.naslov === "Hitri zapiski");
      assert.equal(z.length, 1, "isti zvezek");
      assert.equal(z[0].strani, 2, "nova stran, ker je bila zadnja popisana");
      await posnetek(p, "57-hitri-zapisek-stran");
      await p.locator("[data-zv-nazaj]").click();
      await p.waitForSelector("#view-chat:not([hidden])", { timeout: 20000 });
      // druga naprava (brez zapomnjenega zvezka) najde istega po imenu
      await p.evaluate(() => localStorage.removeItem("evklid.zvezek.hitri"));
      // spet z Učne poti: prazna zadnja stran se uporabi, nove ni
      await naPot();
      await p.locator("#path-hitri").click();
      await odprt();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[data-i="1"]')?.getAttribute("aria-current") === "page", null, { timeout: 10000 });
      await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "saved", null, { timeout: 15000 });
      z = (await zvezki()).filter((x) => x.naslov === "Hitri zapiski");
      assert.equal(z.length, 1, "po imenu isti zvezek");
      assert.equal(z[0].strani, 2, "prazna zadnja stran ostane ena");
      await p.waitForFunction(() => document.querySelector('.zv-slicica[data-i="1"]')?.getAttribute("aria-current") === "page", null, { timeout: 10000 });
      assert.deepEqual(napake, []);
      // glava klepeta: na telefonu brez ikone (sicer bi Kalkulator padel v drugo vrsto), od 480 px z njo v eni vrsti
      await p.locator("[data-zv-nazaj]").click();
      await p.evaluate(() => (document.querySelector('#tabbar [data-view="chat"]:not([hidden])') || document.querySelector('[data-view="chat"]'))?.click());
      await p.waitForSelector("#view-chat:not([hidden])", { timeout: 20000 });
      await p.setViewportSize({ width: 390, height: 844 });
      await p.locator("#chat-hitri").waitFor({ state: "hidden" });
      await p.setViewportSize({ width: 480, height: 900 });
      await p.locator("#chat-hitri").waitFor({ state: "visible" });
      const glava = await p.evaluate(() => [...document.querySelectorAll(".chat-head > button")].filter((e) => e.getClientRects().length).map((e) => e.getBoundingClientRect().top));
      assert.ok(glava.every((y) => Math.abs(y - glava[0]) < 4), `gumbi glave v eni vrsti ${glava}`);
      // vrstica »Učna pot · Hitri zapisek · Kalkulator« na telefonu 320 v vseh živih jezikih
      await naPot();
      await p.setViewportSize({ width: 320, height: 700 });
      for (const jezik of ["en", "de", "hr", "it", "hu"]) {
        await p.evaluate((j) => localStorage.setItem("evklid.lang", j), jezik);
        await p.reload();
        await p.waitForFunction(() => !document.documentElement.hasAttribute("data-zacetek") && !!document.querySelector("#view-path:not([hidden]), #view-me"), null, { timeout: 60000 });
        await naPot();
        await p.locator("#path-hitri").waitFor({ state: "visible", timeout: 20000 });
        const r = await p.evaluate(() => [...document.querySelectorAll("#view-path .path-label-row > *")].map((e) => e.getBoundingClientRect()).map((b) => [b.left, b.right, b.top, b.height]));
        assert.ok(r[0][1] <= r[1][0] && r[1][1] <= r[2][0] + 1 && r[2][1] <= 320 && r.every((b) => Math.abs(b[2] - r[1][2]) < 12), `${jezik}: ${JSON.stringify(r)}`);
      }
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Elementi (funkcija 28): pripravljeni narisi in shranjen izbor se vstavijo na vidno stran kot izbor", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Elementi" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    const odpriElemente = async () => {
      if (!(await p.locator("[data-elementi]").isVisible()) && (await p.locator("[data-prip]").isVisible())) await p.locator("[data-prip]").click();
      await p.locator("[data-elementi]").click();
      await p.locator(".zv-okence-elementi").waitFor({ state: "visible" });
    };
    // sličica ni prazna: temne točke na svetlem ozadju
    const narisana = (sel) =>
      p.evaluate((sel) => {
        const cv = document.querySelector(sel);
        const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
        let n = 0;
        for (let i = 0; i < d.length; i += 4) if (d[i] < 140 && d[i + 1] < 140) n++;
        return n;
      }, sel);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await odpriElemente();
      const d = p.locator(".zv-okence-elementi");
      assert.equal(await d.locator(".zv-element").count(), 3, "trije pripravljeni");
      for (const k of ["koord", "krog", "vezje"]) assert.ok((await narisana(`canvas[data-slicica="v:${k}"]`)) > 50, `sličica ${k}`);
      assert.equal(await d.locator(".zv-elementi-prazno").isVisible(), true, "navodilo, kako shraniš svojega");
      await posnetek(p, "58-elementi");
      // dotik sličice vstavi: poteze na stran, izbrane (okence izbora), na kvadratku
      await d.locator('label:has(input[value="v:koord"])').click();
      await d.waitFor({ state: "detached" });
      await p.locator(".zv-izbor-okence:not([hidden])").waitFor();
      let st = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze;
      const n = st.length;
      assert.ok(n > 20, `koordinatni sistem ima ${n} potez`);
      assert.equal(st[0].t[0] % 80, 0, "os x se začne na črti kvadratka");
      assert.equal(st[0].t[1] % 80, 0);
      await posnetek(p, "59-element-vstavljen");
      // Razveljavi vzame cel element
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "saved", null, { timeout: 15000 });
      st = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze;
      assert.equal(st.length, 0, "en korak zgodovine");
      // svoj element: nariši, izberi z lasom, shrani z imenom
      await p.locator('[data-orodje="pero"]').click();
      await poteza(p, crta([100, 300], [200, 300]));
      await poteza(p, crta([150, 260], [150, 340]));
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(150, 300, 80, 70));
      await p.locator('.zv-izbor-okence [data-uredi="element"]').click();
      const ime = p.locator('dialog.zv-okence input[name="naslov"]');
      await ime.fill("Križ");
      assert.ok((await narisana("dialog.zv-okence canvas")) > 20, "predogled elementa");
      await p.locator('dialog.zv-okence button[type="submit"]').click();
      await p.locator(".toast", { hasText: "Shranjeno med elemente" }).first().waitFor({ timeout: 10000 });
      const moji = await p.evaluate(async (sid) => (await (await fetch(`/api/students/${sid}/zvezek/elementi`)).json()).elementi, a.sid);
      assert.equal(moji.length, 1);
      assert.equal(moji[0].ime, "Križ");
      assert.equal(moji[0].vsebina.poteze.length, 2);
      assert.equal(Math.min(moji[0].vsebina.poteze[0].t[0], moji[0].vsebina.poteze[1].t[0]), 0, "levi rob v 0");
      // vstavi svojega (tipkovnica: izbira in »Vstavi«; brez izbire je »Vstavi« onemogočen)
      await p.keyboard.press("Escape");
      await p.locator('[data-orodje="pero"]').click();
      await odpriElemente();
      await d.locator(".zv-elementi-prazno").waitFor({ state: "hidden" });
      assert.equal(await d.locator('button[type="submit"]').isDisabled(), true);
      await d.locator(`input[value="m:${moji[0].id}"]`).focus();
      await p.keyboard.press("Space");
      await p.waitForTimeout(200);
      assert.equal(await d.isVisible(), true, "izbira s tipkovnico še ne vstavi");
      await d.locator('button[type="submit"]').click();
      await d.waitFor({ state: "detached" });
      await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "saved", null, { timeout: 15000 });
      st = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze;
      assert.equal(st.length, 4, "dva narisana in dva vstavljena");
      // izbriši svojega (s potrditvijo); na strani ostane
      await p.keyboard.press("Escape");
      await odpriElemente();
      await d.locator("[data-element-brisi]").click();
      await p.locator("dialog.zv-okence button.danger").click();
      await d.locator(".zv-elementi-prazno").waitFor({ state: "visible" });
      assert.equal(await d.locator(".zv-element").count(), 3);
      assert.equal((await p.evaluate(async (sid) => (await (await fetch(`/api/students/${sid}/zvezek/elementi`)).json()).elementi, a.sid)).length, 0);
      await d.locator("[data-zv-preklici]").click();
      assert.equal((await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze.length, 4);
      // na dnu strani: element ostane na strani in na kvadratkih
      await p.keyboard.press("Escape");
      await p.locator('[data-orodje="pero"]').click();
      const oder = await p.locator(".zv-oder").boundingBox();
      await p.mouse.move(oder.x + oder.width / 2, oder.y + oder.height / 2);
      for (let k = 0; k < 6; k++) await p.mouse.wheel(0, 1500);
      await p.waitForTimeout(300);
      await p.evaluate(() => document.querySelector("[data-elementi]").click());
      await d.waitFor({ state: "visible" });
      await d.locator('label:has(input[value="v:vezje"])').click();
      await d.waitFor({ state: "detached" });
      await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "saved", null, { timeout: 15000 });
      st = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze.slice(4);
      assert.ok(st.length > 5);
      const tocke = st.flatMap((x) => {
        const o = [];
        for (let k = 0, X = 0, Y = 0; k < x.t.length; k += 3) (X += x.t[k]), (Y += x.t[k + 1]), o.push([X / 4, Y / 4]);
        return o;
      });
      assert.ok(tocke.every(([x, y]) => x >= -1 && x <= 801 && y >= -1 && y <= 1121), "na strani");
      assert.ok(Math.max(...tocke.map(([, y]) => y)) > 900, "pri dnu strani");
      assert.equal(Math.min(...tocke.map(([x]) => x)) % 20, 0, "levi rob na črti kvadratka");
      assert.equal(Math.min(...tocke.map(([, y]) => y)) % 20, 0, "zgornji rob na črti kvadratka");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Danes ponovi (funkcija 11): sklopi kartic iz napak na vrsti v knjižnici, dotik začne ponavljanje", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const kartica = (topic, front) => a.c(`/api/students/${a.sid}/flashcards`, { method: "POST", body: { source: "zvezek", topic, front, back: "Poišči napako." } });
    // sklop je »Zvezek« v jeziku vmesnika, brez imena zvezka (pregled #1401); kartica v drugem jeziku je svoj sklop
    assert.equal((await kartica("Zvezek", "Je ta korak pravilen? 2x = 6 ⇒ x = 4")).status, 201);
    assert.equal((await kartica("Zvezek", "Je ta korak pravilen? x² = 9 ⇒ x = 3")).status, 201);
    assert.equal((await kartica("Notebook", "Je ta korak pravilen? α + β = 90°")).status, 201);
    // lastna kartica ni iz zvezka: ne šteje
    assert.equal((await a.c(`/api/students/${a.sid}/flashcards`, { method: "POST", body: { front: "Lastna", back: "x" } })).status, 201);
    await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Algebra" } });
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 390, height: 844 } });
    try {
      await vZvezek(p);
      const ponovi = p.locator(".zv-ponovi:not([hidden])");
      await ponovi.waitFor({ timeout: 20000 });
      assert.match(await ponovi.innerText(), /Na vrsti danes: 3\./);
      const sklopi = ponovi.locator(".zv-ponovi-sklop");
      assert.deepEqual(await sklopi.allInnerTexts(), ["Zvezek\n2", "Notebook\n1"], "največ kartic najprej");
      assert.equal(await sklopi.first().getAttribute("aria-label"), "Zvezek, na vrsti: 2");
      await posnetek(p, "12-ponovi");
      // dotik sklopa odpre Kartice in takoj začne ponavljati le ta sklop
      await sklopi.first().click();
      await p.waitForSelector("#view-cards:not([hidden]) .fc-front", { timeout: 20000 });
      assert.match(await p.locator(".fc-count").innerText(), /^1 \/ 2$/);
      assert.match(await p.locator(".fc-front").innerText(), /Je ta korak pravilen\?/);
      await posnetek(p, "13-ponovi-kartica");
      // »Končaj« vrne v zvezek (ne v pregled Kartic), knjižnica pa še vedno kaže oba sklopa (ocena ni bila dana)
      assert.equal((await p.locator(".fc-exit").innerText()).trim(), "Končaj");
      await p.locator(".fc-exit").click();
      await p.locator(".zv-ponovi:not([hidden])").waitFor({ timeout: 20000 });
      // dokončan sklop: gumb na koncu vaje pravi »Nazaj v zvezek«
      await p.locator(".zv-ponovi-sklop").last().click();
      await p.waitForSelector("#view-cards:not([hidden]) .fc-flip", { timeout: 20000 });
      await p.locator(".fc-flip").click();
      await p.locator('.fc-grade:not([inert]) [data-act="know"]').click();
      await p.locator(".fc-done [data-back]", { hasText: "Nazaj v zvezek" }).click();
      await p.locator(".zv-ponovi-sklop", { hasText: "Zvezek" }).waitFor({ timeout: 20000 });
      assert.equal(await p.locator(".zv-ponovi-sklop", { hasText: "Notebook" }).count(), 0, "ponovljena kartica ni več na vrsti");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: Preveri mojo skico (funkcija se prebere, lastnosti izračuna kalkulator, ocena v rob)", opts, async () => {
  const ocena = { ocena: "narobe", text: "Teme je pri (0, −4), na skici je nad osjo x." };
  await withServer(
    ["y=x^2-4"],
    async ({ base, signup }) => {
      const a = await signup(A);
      const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Skica" } })).body.zvezek;
      const { ctx, p, napake } = await odpri(base, a);
      try {
        await vZvezek(p);
        await p.locator(`[data-zv-odpri="${z.id}"]`).click();
        await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
        await napisiRacun(p, 100, 200);
        await p.locator('[data-orodje="laso"]').click();
        await poteza(p, elipsa(126, 215, 60, 40));
        await p.locator('.zv-izbor-okence [data-namen="skica"]').click();
        await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="skica"]')?.disabled, null, { timeout: 15000 });
        await p.locator('.zv-prepis [data-dejanje="skica"]').click();
        const el = p.locator('.zv-predmet[data-vrsta="namig"]');
        await el.waitFor({ state: "visible", timeout: 15000 });
        assert.equal((await el.textContent()).trim(), `✗ ${ocena.text}`);
        // model dobi funkcijo in lastnosti pravega grafa, ki jih je izračunal kalkulator
        assert.equal(ocena.dobil.vnos, "y=x^2-4");
        assert.match(ocena.dobil.lastnosti, /ničle: x = -2, x = 2/);
        assert.match(ocena.dobil.lastnosti, /minimum: \(0, -4\)/);
        await posnetek(p, "15-skica");
        const shranjeno = await streznik(p, a.sid, z.id);
        assert.equal(shranjeno.strani[0].vsebina.predmeti.find((x) => x.vrsta === "namig")?.vnos, `✗ ${ocena.text}`);
        assert.deepEqual(napake, []);
      } finally {
        await ctx.close();
      }
    },
    { skice: [ocena] },
  );
});

test("Zvezek: Preveri skico z Enter le preveri (krožnica ne nariše pravega grafa)", opts, async () => {
  const skice = [];
  await withServer(
    ["x^2+y^2=4"],
    async ({ base, signup }) => {
      const a = await signup(A);
      const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Skica" } })).body.zvezek;
      const { ctx, p, napake } = await odpri(base, a);
      try {
        await vZvezek(p);
        await p.locator(`[data-zv-odpri="${z.id}"]`).click();
        await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
        await napisiRacun(p, 100, 200);
        await p.locator('[data-orodje="laso"]').click();
        await poteza(p, elipsa(126, 215, 60, 40));
        await p.locator('.zv-izbor-okence [data-namen="skica"]').click();
        const polje = p.locator(".zv-prepis input");
        await p.waitForFunction(() => document.querySelector(".zv-prepis input")?.value === "x^2+y^2=4", null, { timeout: 15000 });
        await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="graf"]')?.disabled, null, { timeout: 15000 });
        assert.equal(await p.locator('.zv-prepis [data-dejanje="skica"]').isDisabled(), true, "krožnica ni graf funkcije y = f(x)");
        await polje.press("Enter");
        await p.waitForTimeout(300);
        assert.equal(await p.locator(".zv-prepis").isVisible(), true, "plošča ostane odprta");
        assert.equal(await p.locator(".zv-predmet").count(), 0, "Enter ne nariše pravega grafa");
        // funkcija: Enter preveri skico; ponaredek je ne zna oceniti → obvestilo, nič na strani
        await polje.fill("y=2x");
        await polje.press("Enter");
        await p.waitForFunction(() => /zanesljivo preveriti/.test(document.querySelector("#toast")?.textContent || ""), null, { timeout: 15000 });
        assert.equal(await p.locator(".zv-predmet").count(), 0);
        assert.deepEqual(napake, []);
      } finally {
        await ctx.close();
      }
    },
    { skice },
  );
});

test("Zvezek: spremenljivke na strani (a = 5 zgoraj, računi nižje ga uporabijo in se osvežijo)", opts, async () => {
  await withServer(["a=5", "2a+1"], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Spremenljivke" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    const polje = p.locator(".zv-prepis input");
    const izracunaj = async (y) => {
      await napisiRacun(p, 100, y);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, y + 15, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="racun"]').click();
      await p.waitForFunction(() => document.querySelector(".zv-prepis input")?.value, null, { timeout: 15000 });
    };
    const besedila = () => p.evaluate(() => [...document.querySelectorAll('.zv-predmet[data-vrsta="racun"]')].map((e) => e.textContent.replace(/\s+/g, "")));
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await izracunaj(200);
      await p.locator('.zv-prepis [data-dejanje="racun"]').click();
      await p.locator('.zv-predmet[data-vrsta="racun"]').waitFor({ state: "visible", timeout: 15000 });
      await izracunaj(300);
      // predogled že pozna a = 5
      await p.waitForFunction(() => /11/.test(document.querySelector(".zv-prepis-rez")?.textContent || ""), null, { timeout: 15000 });
      await p.locator('.zv-prepis [data-dejanje="racun"]').click();
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="racun"]').length === 2, null, { timeout: 15000 });
      await p.waitForFunction(() => [...document.querySelectorAll('.zv-predmet[data-vrsta="racun"]')].some((e) => /11/.test(e.textContent)), null, { timeout: 15000 });
      await posnetek(p, "11-spremenljivke");
      // popravek a = 5 → a = 2 (laso na predmet): račun nižje se osveži na 5
      await p.locator('[data-orodje="laso"]').click();
      const sredina = await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const r = oder.getBoundingClientRect();
        const el = [...document.querySelectorAll('.zv-predmet[data-vrsta="racun"]')].sort((x, y) => x.getBoundingClientRect().top - y.getBoundingClientRect().top)[0];
        const b = el.getBoundingClientRect();
        return [(b.left + b.width / 2 - r.left) / ks + kx, (b.top + b.height / 2 - r.top) / ks + ky];
      });
      await poteza(p, [sredina, [sredina[0] + 1, sredina[1]]]);
      await p.locator(".zv-prepis").waitFor({ state: "visible" });
      assert.equal(await polje.inputValue(), "a=5");
      await polje.fill("a=2");
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="racun"]')?.disabled, null, { timeout: 15000 });
      await p.locator('.zv-prepis [data-dejanje="racun"]').click();
      await p.waitForFunction(() => [...document.querySelectorAll('.zv-predmet[data-vrsta="racun"]')].some((e) => /^=?5$/.test(e.textContent.replace(/\s+/g, ""))), null, { timeout: 15000 });
      // razveljavi vrne a = 5 in 11
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => [...document.querySelectorAll('.zv-predmet[data-vrsta="racun"]')].some((e) => /11/.test(e.textContent)), null, { timeout: 15000 });
      assert.ok((await besedila()).length === 2);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: drsnik na grafu (y = a·x²: drsnik za a, graf se riše sproti, spuščen zapiše vrednost)", opts, async () => {
  await withServer(["y=a x^2"], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Drsnik" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="graf"]').click();
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="graf"]')?.disabled, null, { timeout: 15000 });
      await p.locator('.zv-prepis [data-dejanje="graf"]').click();
      const drsnik = p.locator('.zv-predmet[data-vrsta="graf"] .zv-drsniki input[data-par="a"]');
      await drsnik.waitFor({ state: "visible", timeout: 20000 });
      assert.equal(await p.locator(".zv-drsniki span").textContent(), "a = 1,00");
      const slika = () => p.evaluate(() => document.querySelector('.zv-predmet[data-vrsta="graf"] canvas').toDataURL());
      const prej = await slika();
      // drsnik je na vrhu (plast svežih potez ga ne prekrije): pravi poteg z miško
      const b = await drsnik.boundingBox();
      const [cx, cy] = [b.x + b.width / 2, b.y + b.height / 2];
      assert.equal(await p.evaluate(([x, y]) => document.elementFromPoint(x, y)?.dataset.par, [cx, cy]), "a");
      await p.mouse.move(cx, cy);
      await p.mouse.down();
      for (let k = 1; k <= 8; k++) await p.mouse.move(cx - (k * b.width) / 32, cy);
      await p.waitForFunction((s) => document.querySelector('.zv-predmet[data-vrsta="graf"] canvas')?.toDataURL() !== s, prej, { timeout: 15000 });
      await p.mouse.up();
      const vrednost = Math.round(Number(await drsnik.inputValue()) * 1e4) / 1e4;
      assert.ok(vrednost < 0, `a = ${vrednost}`);
      let s;
      await p.waitForFunction(() => document.querySelector(".zv-drsniki span")?.textContent !== "a = 1,00");
      await p.waitForFunction((v) => Number(document.querySelector('.zv-predmet[data-vrsta="graf"] .zv-drsniki input')?.value) === v && document.querySelector(".zv-stanje")?.dataset.stanje === "saved", vrednost, { timeout: 15000 });
      // nastavljena vrednost: −2,5 (s tipkovnico in dogodkom, kot na računalniku)
      await drsnik.evaluate((el) => {
        el.value = "-2.5";
        el.dispatchEvent(new Event("input", { bubbles: true }));
        el.dispatchEvent(new Event("change", { bubbles: true }));
      });
      await p.waitForFunction(() => document.querySelector(".zv-drsniki span")?.textContent === "a = −2,50");
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="graf"] .zv-drsniki input')?.value === "-2.5" && document.querySelector('.zv-predmet[data-vrsta="graf"]')?.dataset.ok === "1", null, { timeout: 15000 });
      await p.waitForTimeout(800);
      await posnetek(p, "12-drsnik");
      s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani[0].vsebina.predmeti.map((x) => x.par), [{ a: -2.5 }]);
      // en sam korak zgodovine za poteg in en za −2,5: razveljavi vrne vrednost s potega
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction((v) => Number(document.querySelector('.zv-predmet[data-vrsta="graf"] .zv-drsniki input')?.value) === v, vrednost, { timeout: 15000 });
      // razveljavi vrne a = 1
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => document.querySelector(".zv-drsniki span")?.textContent === "a = 1,00", null, { timeout: 15000 });
      s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani[0].vsebina.predmeti.map((x) => x.par), [{ a: 1 }]);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: točke na grafu (dotik temena ga označi s koordinatami, ponoven dotik oznako odstrani)", opts, async () => {
  await withServer(["y=x^2-4"], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Točke" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="graf"]').click();
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="graf"]')?.disabled, null, { timeout: 15000 });
      await p.locator('.zv-prepis [data-dejanje="graf"]').click();
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="graf"]')?.dataset.tocke, null, { timeout: 20000 });
      const tocke = Object.fromEntries((await p.locator('.zv-predmet[data-vrsta="graf"]').getAttribute("data-tocke")).split(" ").map((t) => [t.split(":")[0], t.split(":")[1].split(",").map(Number)]));
      // teme (0; −4) je hkrati presečišče z osjo y, ničli ±2
      assert.deepEqual(Object.keys(tocke).sort(), ["0ext0", "0root0", "0root1"]);
      let s = await streznik(p, a.sid, z.id);
      const g = s.strani[0].vsebina.predmeti[0];
      const potez = s.strani[0].vsebina.poteze.length;
      await p.locator('[data-orodje="pero"]').click();
      const dotik = async ([px, py]) => poteza(p, [[g.x + px + 3, g.y + py - 2], [g.x + px + 3.4, g.y + py - 2]]);
      const slika = () => p.evaluate(() => document.querySelector('.zv-predmet[data-vrsta="graf"] canvas').toDataURL());
      const prej = await slika();
      await dotik(tocke["0ext0"]);
      await p.waitForFunction(() => /\(0; −4\)/.test(document.querySelector('.zv-predmet[data-vrsta="graf"]')?.getAttribute("aria-label")), null, { timeout: 15000 });
      await dotik(tocke["0root1"]);
      await p.waitForFunction(() => /\(2; 0\)/.test(document.querySelector('.zv-predmet[data-vrsta="graf"]')?.getAttribute("aria-label")), null, { timeout: 15000 });
      assert.notEqual(await slika(), prej);
      await posnetek(p, "13-tocke");
      s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani[0].vsebina.predmeti.map((x) => x.oz), [["0ext0", "0root1"]]);
      // dotik ni pustil pike na strani
      assert.equal(s.strani[0].vsebina.poteze.length, potez);
      // ponoven dotik oznako odstrani, razveljavi jo vrne
      await dotik(tocke["0ext0"]);
      await p.waitForFunction(() => !/−4/.test(document.querySelector('.zv-predmet[data-vrsta="graf"]')?.getAttribute("aria-label")), null, { timeout: 15000 });
      s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani[0].vsebina.predmeti.map((x) => x.oz), [["0root1"]]);
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => /\(0; −4\)/.test(document.querySelector('.zv-predmet[data-vrsta="graf"]')?.getAttribute("aria-label")), null, { timeout: 15000 });
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: tabela vrednosti po kvadratkih (y = x² − 4: x od −3 do 3, y izračuna Evklid)", opts, async () => {
  await withServer(["y=x^2-4"], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Tabela" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="tabela"]').click();
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="tabela"]')?.disabled, null, { timeout: 15000 });
      assert.ok(await p.locator('.zv-prepis [data-dejanje="tabela"]').evaluate((b) => b.classList.contains("primary")));
      await p.locator('.zv-prepis [data-dejanje="tabela"]').click();
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="tabela"]')?.dataset.ok === "1", null, { timeout: 20000 });
      const opis = await p.locator('.zv-predmet[data-vrsta="tabela"]').getAttribute("aria-label");
      assert.match(opis, /−3 → 5, −2 → 0, −1 → −3, 0 → −4, 1 → −3, 2 → 0, 3 → 5/);
      await posnetek(p, "14-tabela");
      const s = await streznik(p, a.sid, z.id);
      const t = s.strani[0].vsebina.predmeti[0];
      assert.equal(t.vrsta, "tabela");
      assert.deepEqual(t.xs, [-3, -2, -1, 0, 1, 2, 3]);
      // na kvadratkih kara (20 točk): kot narisana v zvezek
      for (const v of [t.x, t.y, t.w, t.h]) assert.equal(v % 20, 0, JSON.stringify(t));
      // laso na tabelo jo odpre za urejanje; nov zapis da nove vrednosti
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[t.x + 30, t.y + 20], [t.x + 31, t.y + 20]]);
      const polje = p.locator(".zv-prepis input");
      await polje.waitFor({ state: "visible" });
      assert.equal(await polje.inputValue(), "y=x^2-4");
      await polje.fill("y=2x+1");
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="tabela"]')?.disabled, null, { timeout: 15000 });
      await p.locator('.zv-prepis [data-dejanje="tabela"]').click();
      await p.waitForFunction(() => /0 → 1, 1 → 3/.test(document.querySelector('.zv-predmet[data-vrsta="tabela"]')?.getAttribute("aria-label")), null, { timeout: 20000 });
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek 2: neprebran zapis se vpiše s tipkami; Prekliči ne doda ničesar", opts, async () => {
  await withServer([null], async ({ base, signup, slike }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Fizika" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p);
      await p.locator('[data-orodje="laso"]').click();
      // Laso, ki ne zajame ničesar, ne odpre okenca.
      await poteza(p, elipsa(500, 700, 60, 40));
      assert.equal(await p.locator(".zv-izbor-okence").isVisible(), false);
      await poteza(p, elipsa(141, 215, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="graf"]').click();
      await p.waitForFunction(() => /prebrati/.test(document.querySelector(".zv-prepis-stanje")?.textContent || ""), null, { timeout: 15000 });
      assert.equal(slike.length, 1);
      const polje = p.locator(".zv-prepis input");
      assert.equal(await polje.inputValue(), "");
      await polje.fill("2,5*4");
      await p.waitForFunction(() => /10/.test(document.querySelector(".zv-prepis-rez")?.textContent || ""), null, { timeout: 15000 });
      assert.equal(await p.locator('.zv-prepis [data-dejanje="graf"]').isDisabled(), true, "število nima grafa");
      assert.equal(await p.locator(".zv-prepis-koti").isVisible(), false, "brez kotov ni izbire stopinj");
      // Koti: privzeto stopinje, izbira radianov spremeni rezultat.
      await polje.fill("sin(30)");
      await p.waitForFunction(() => /0,5/.test(document.querySelector(".zv-prepis-rez")?.textContent || ""), null, { timeout: 15000 });
      assert.equal(await p.locator('.zv-prepis-koti [data-koti="deg"]').getAttribute("aria-pressed"), "true");
      await p.locator('.zv-prepis-koti [data-koti="rad"]').click();
      await p.waitForFunction(() => /0,988/.test(document.querySelector(".zv-prepis-rez")?.textContent || ""), null, { timeout: 15000 });
      // Esc zapre ploščo.
      await p.keyboard.press("Escape");
      await p.locator(".zv-prepis").waitFor({ state: "detached" });
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="racun"]').click();
      await p.locator(".zv-prepis").waitFor({ state: "visible" });
      await p.locator(".zv-prepis [data-zapri]").click();
      assert.equal(await p.locator(".zv-prepis").count(), 0);
      assert.equal(await p.locator(".zv-predmet").count(), 0);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek 2: zapis starejšega odjemalca (brez pr: 1) ne izbriše Evklidovih predmetov", async () => {
  await withServer([], async ({ signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "M" } })).body.zvezek;
    const pot = `/api/students/${a.sid}/zvezek/${z.id}`;
    const st = (await a.c(pot)).body.strani[0];
    const predmet = { vrsta: "racun", id: "p1", x: 200, y: 300, v: 24, vnos: "2+3", c: 1 };
    let r = await a.c(`${pot}/strani/${st.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [], predmeti: [predmet], pr: 1 }, razlicica: st.razlicica } });
    assert.equal(r.status, 200, JSON.stringify(r.body));
    // stari odjemalec: predmeti: [] brez oznake → predmeti ostanejo
    r = await a.c(`${pot}/strani/${st.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [{ o: "pero", b: "modra", d: 0, t: [400, 400, 50, 4, 4, 0] }], predmeti: [] }, razlicica: r.body.razlicica } });
    assert.equal(r.status, 200);
    let v = (await a.c(pot)).body.strani[0].vsebina;
    assert.equal(v.poteze.length, 1);
    assert.deepEqual(v.predmeti, [predmet]);
    // nov odjemalec: izbris predmetov velja
    r = await a.c(`${pot}/strani/${st.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [], predmeti: [], pr: 1 }, razlicica: r.body.razlicica } });
    v = (await a.c(pot)).body.strani[0].vsebina;
    assert.deepEqual(v.predmeti, []);
    assert.equal(v.pr, undefined, "oznaka se ne shrani");
  });
});

test("Zvezek: računi z enotami (5 km + 300 m = 5,3 km; 72 km/h → m/s = 20 m/s; različni količini ne gresta skupaj)", opts, async () => {
  await withServer(["5 km + 300 m", "72 km/h → m/s", "5 m + 2 s"], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Fizika" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    const izberi = async (y) => {
      await napisiRacun(p, 100, y);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, y + 15, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="racun"]').click();
      await p.waitForFunction(() => document.querySelector(".zv-prepis input")?.value, null, { timeout: 15000 });
    };
    const rezultati = () => p.evaluate(() => [...document.querySelectorAll('.zv-predmet[data-vrsta="racun"]')].map((e) => e.textContent.replace(/\s+/g, "")));
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await izberi(200);
      await p.waitForFunction(() => /5,3/.test(document.querySelector(".zv-prepis-rez")?.textContent || ""), null, { timeout: 15000 });
      await p.locator('.zv-prepis [data-dejanje="racun"]').click();
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="racun"]').length === 1, null, { timeout: 15000 });
      await izberi(320);
      await p.waitForFunction(() => /20/.test(document.querySelector(".zv-prepis-rez")?.textContent || ""), null, { timeout: 15000 });
      await p.locator('.zv-prepis [data-dejanje="racun"]').click();
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="racun"]').length === 2, null, { timeout: 15000 });
      await p.waitForFunction(() => [...document.querySelectorAll('.zv-predmet[data-vrsta="racun"]')].some((e) => /20m\/s/.test(e.textContent.replace(/\s+/g, ""))), null, { timeout: 15000 });
      const r = await rezultati();
      assert.ok(r.some((x) => /5,3km/.test(x)), JSON.stringify(r));
      await posnetek(p, "20-enote");
      // metri in sekunde: sporočilo kalkulatorja, nič se ne zapiše
      await izberi(440);
      await p.waitForFunction(() => /enot/i.test(document.querySelector(".zv-prepis")?.textContent || ""), null, { timeout: 15000 });
      assert.equal(await p.locator('.zv-prepis [data-dejanje="racun"]').isDisabled(), true);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: jeziček strani se shrani, starejši odjemalec (brez pj: 1) ga ne izbriše, nov ga lahko odstrani", async () => {
  await withServer([], async ({ signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "M" } })).body.zvezek;
    const pot = `/api/students/${a.sid}/zvezek/${z.id}`;
    const st = (await a.c(pot)).body.strani[0];
    const jz = { ime: "Odvodi", b: 2 };
    let r = await a.c(`${pot}/strani/${st.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [], predmeti: [], pr: 1, pj: 1, jz }, razlicica: st.razlicica } });
    assert.equal(r.status, 200, JSON.stringify(r.body));
    assert.deepEqual((await a.c(pot)).body.strani[0].vsebina.jz, jz);
    r = await a.c(`${pot}/strani/${st.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [{ o: "pero", b: "modra", d: 0, t: [400, 400, 50, 4, 4, 0] }], predmeti: [], pr: 1 }, razlicica: r.body.razlicica } });
    assert.equal(r.status, 200);
    let v = (await a.c(pot)).body.strani[0].vsebina;
    assert.equal(v.poteze.length, 1);
    assert.deepEqual(v.jz, jz, "starejši odjemalec jeziček pusti");
    r = await a.c(`${pot}/strani/${st.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [], predmeti: [], pr: 1, pj: 1, jz: { ime: "", b: 0 } }, razlicica: r.body.razlicica } });
    assert.equal(r.status, 400, "neveljaven jeziček");
    r = await a.c(`${pot}/strani/${st.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [], predmeti: [], pr: 1, pj: 1 }, razlicica: (await a.c(pot)).body.strani[0].razlicica } });
    assert.equal(r.status, 200);
    v = (await a.c(pot)).body.strani[0].vsebina;
    assert.equal(v.jz, undefined, "nov odjemalec jeziček odstrani");
    assert.equal(v.pj, undefined, "oznaka se ne shrani");
  });
});

test("Zvezek: kazalo in jezički (ime in barva strani, jeziček ob robu in na sličici, skok na stran)", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Analiza" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    const tekoca = () => p.evaluate(() => Number(document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i ?? -1));
    const jezicek = async (ime, barva) => {
      await p.locator("[data-zv-kazalo]").click();
      await p.locator(".zv-okence-kazalo input[name=ime]").fill(ime);
      if (barva !== undefined) await p.locator(`.zv-okence-kazalo input[name=b][value="${barva}"]`).check({ force: true });
      await p.locator('.zv-okence-kazalo button[value="ok"]').click();
      await p.locator(".zv-okence-kazalo").waitFor({ state: "detached" });
    };
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      assert.equal(await p.locator(".zv-jezicki").isHidden(), true, "brez jezičkov ni traku");
      await p.locator("[data-zv-kazalo]").click();
      await p.locator(".zv-okence-kazalo").getByText("Še nobena stran nima jezička", { exact: false }).waitFor();
      await p.keyboard.press("Escape");
      await p.locator(".zv-okence-kazalo").waitFor({ state: "detached" });
      await jezicek("Limite", 0);
      await p.locator(".zv-jezicek").waitFor();
      for (const ime of ["Odvodi", "Integrali"]) {
        await p.locator("[data-zv-nova]").click();
        await p.waitForFunction((n) => document.querySelectorAll(".zv-slicica").length === n, ime === "Odvodi" ? 2 : 3);
        await jezicek(ime, ime === "Odvodi" ? 3 : undefined);
      }
      await p.waitForFunction(() => document.querySelectorAll(".zv-jezicek").length === 3);
      assert.equal(await p.locator(".zv-jez-trak").count(), 3);
      assert.equal(await tekoca(), 2);
      assert.equal(await p.locator('.zv-jezicek[aria-current="page"]').textContent(), "Integrali");
      await p.locator(".zv-jezicek", { hasText: "Limite" }).click();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "0");
      // kazalo: seznam, skok na stran 2
      await p.locator("[data-zv-kazalo]").click();
      assert.deepEqual(await p.locator(".zv-kazalo-ime").allTextContents(), ["Limite", "Odvodi", "Integrali"]);
      await posnetek(p, "21-kazalo");
      // ime, natipkano pred dotikom strani v seznamu, se shrani
      await p.locator(".zv-okence-kazalo input[name=ime]").fill("Limite in zveznost");
      await p.locator(".zv-kazalo-vnos", { hasText: "Odvodi" }).click();
      await p.locator(".zv-okence-kazalo").waitFor({ state: "detached" });
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "1");
      await p.locator(".zv-jezicek", { hasText: "Limite in zveznost" }).waitFor();
      // strežnik: jezički shranjeni; prazno ime jeziček odstrani
      // iskanje (ideja 15): »ZVEZNOST« brez strešic najde stran 1, Enter skoči nanjo
      await p.locator("[data-zv-kazalo]").click();
      await p.locator(".zv-okence-kazalo input[name=q]").fill("ZVEZNOST");
      await p.locator(".zv-zadetek").first().waitFor();
      assert.equal(await p.locator(".zv-zadetek").count(), 1);
      assert.equal(await p.locator(".zv-kazalo-telo").isHidden(), true);
      await posnetek(p, "26-iskanje");
      await p.locator(".zv-okence-kazalo input[name=q]").press("Enter");
      await p.locator(".zv-okence-kazalo").waitFor({ state: "detached" });
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "0");
      await p.locator(".zv-jezicek", { hasText: "Odvodi" }).click();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "1");
      const s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani.map((x) => x.vsebina.jz), [{ ime: "Limite in zveznost", b: 0 }, { ime: "Odvodi", b: 3 }, { ime: "Integrali", b: 4 }]);
      await posnetek(p, "21-jezicki");
      await jezicek("");
      await p.waitForFunction(() => document.querySelectorAll(".zv-jezicek").length === 2);
      await p.waitForFunction(async ([sid, zid]) => !(await (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json()).strani[1].vsebina.jz, [a.sid, z.id], { timeout: 15000, polling: 300 });
      // brez povezave: jeziček ostane na napravi in ga ponovno odprt zvezek pokaže in pošlje strežniku
      await p.route("**/strani/**", (r) => (r.request().method() === "PUT" ? r.abort() : r.continue()));
      await jezicek("Brez povezave", 5);
      await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "offline", null, { timeout: 15000 });
      await p.unroute("**/strani/**");
      await p.reload();
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await p.locator(".zv-jezicek", { hasText: "Brez povezave" }).waitFor();
      await p.waitForFunction(async ([sid, zid]) => (await (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json()).strani[1].vsebina.jz?.ime === "Brez povezave", [a.sid, z.id], { timeout: 15000, polling: 300 });
      assert.deepEqual(napake.filter((m) => !/Failed to load resource|ERR_FAILED/.test(m)), []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: PDF in tisk (stran kot vektorska slika z Evklidovim zapisom, cel zvezek, en list A4 na stran)", opts, async () => {
  await withServer(["2+3", "y=x^2"], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Moj PDF" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    await p.addInitScript(() => (window.print = () => (window.__tiskano = (window.__tiskano || 0) + 1)));
    try {
      await p.reload();
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p, 100, 200);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="racun"]').click();
      await p.waitForFunction(() => document.querySelector(".zv-prepis-rez")?.textContent, null, { timeout: 15000 });
      await p.locator('.zv-prepis [data-dejanje="racun"]').click();
      await p.waitForFunction(() => document.querySelectorAll('.zv-predmet[data-vrsta="racun"]').length === 1, null, { timeout: 15000 });
      await napisiRacun(p, 100, 500);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 515, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="graf"]').click();
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="graf"]')?.disabled, null, { timeout: 15000 });
      await p.locator('.zv-prepis [data-dejanje="graf"]').click();
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="graf"] canvas'), null, { timeout: 20000 });
      await p.locator('[data-orodje="pero"]').click();
      // ena stran: brez izbire obsega
      await p.locator("[data-zv-tisk]").click();
      assert.equal(await p.locator('.zv-okence-izvoz input[name="obseg"]').count(), 0);
      await p.locator('.zv-okence-izvoz button[value="ok"]').click();
      await p.waitForFunction(() => window.__tiskano === 1, null, { timeout: 20000 });
      assert.equal(await p.locator(".zv-tisk-stran").count(), 1);
      assert.match(await p.locator('.zv-tisk .zv-predmet[data-vrsta="racun"]').textContent(), /5/, "zapis izrisan pred tiskom");
      assert.equal(await p.evaluate(() => document.title), "Moj PDF", "ime datoteke PDF");
      assert.equal(await p.locator(".zv-tisk svg path").count(), 2 + 8, "papir, delitev in osem potez");
      // graf: izrisan, platno postane slika (pomnilnik)
      assert.equal(await p.locator('.zv-tisk [data-vrsta="graf"] canvas').count(), 0);
      assert.ok(await p.evaluate(() => [...document.querySelectorAll('.zv-tisk [data-vrsta="graf"] img')].some((i) => i.complete && i.naturalWidth >= 600)), "graf kot slika v ostrini 2");
      // druga stran, cel zvezek
      await p.locator("[data-zv-nova]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 2);
      await poteza(p, crta([100, 100], [500, 400]));
      await p.locator("[data-zv-tisk]").click();
      await p.locator('.zv-okence-izvoz input[value="vse"]').check();
      await p.locator('.zv-okence-izvoz button[value="ok"]').click();
      await p.waitForFunction(() => window.__tiskano === 2, null, { timeout: 20000 });
      assert.equal(await p.locator(".zv-tisk").count(), 1, "prejšnja priprava odstranjena");
      assert.equal(await p.locator(".zv-tisk-stran").count(), 2);
      await p.emulateMedia({ media: "print" });
      assert.equal(await p.locator(".zv-urejevalnik").isVisible(), false, "ob tisku samo strani");
      await posnetek(p, "22-tisk");
      await p.emulateMedia({ media: null }); // »screen« bi veljal tudi za PDF
      // pravi PDF (Chromium): en list A4 na stran zvezka; po tisku (afterprint) se priprava pospravi
      const pdf = await p.pdf({ preferCSSPageSize: true, printBackground: true });
      if (POSNETKI) fs.writeFileSync(`${POSNETKI}/22-tisk.pdf`, pdf);
      assert.equal((pdf.toString("latin1").match(/\/Type\s*\/Page[^s]/g) || []).length, 2, "dva lista");
      // pospravi se ob prvem dotiku po tisku (afterprint na telefonu lahko pride prezgodaj)
      assert.equal(await p.locator(".zv-tisk").count(), 1);
      await p.mouse.click(5, 5);
      await p.waitForFunction(() => !document.querySelector(".zv-tisk"));
      assert.equal(await p.evaluate(() => document.title) === "Moj PDF", false, "naslov vrnjen");
      // skriti Evklidovi zapisi se ne natisnejo
      await p.locator("[data-evklid]").click();
      await p.locator("[data-zv-tisk]").click();
      await p.locator('.zv-okence-izvoz input[value="stran"]').check();
      await p.locator('.zv-okence-izvoz button[value="ok"]').click();
      await p.waitForFunction(() => window.__tiskano === 3, null, { timeout: 20000 });
      assert.equal(await p.locator(".zv-tisk .zv-predmet").count(), 0);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Kartice iz zvezka (ideja 19): vir »zvezek« s sklopom, prazen ali rezerviran sklop zavrnjen, drug vir ostane »own«", async () => {
  await withServer([], async ({ signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/flashcards`;
    let r = await a.c(pot, { method: "POST", body: { source: "zvezek", topic: " Zvezek:\nAnaliza ", front: "Je ta korak pravilen? `x=1` ⇒ `x=2`", back: "Ni." } });
    assert.equal(r.status, 201, JSON.stringify(r.body));
    assert.equal(r.body.source, "zvezek");
    assert.equal(r.body.topic, "Zvezek", "ime zvezka se ne shrani v nešifriran sklop (AUDIT-178)");
    r = await a.c(pot, { method: "POST", body: { source: "zvezek", topic: " Zvezek:\nAnaliza ", front: "Je ta korak pravilen? `x=1` ⇒ `x=2`", back: "Ni." } });
    assert.equal(r.status, 409, "isti korak drugič ne");
    for (const topic of ["", "   ", "__own", undefined, 5]) {
      r = await a.c(pot, { method: "POST", body: { source: "zvezek", topic, front: `F ${String(topic)}`, back: "B" } });
      assert.equal(r.status, 400, String(topic));
    }
    r = await a.c(pot, { method: "POST", body: { source: "tutor", topic: "Odvodi", front: "Kaj je odvod?", back: "Hitrost spreminjanja." } });
    assert.equal(r.status, 201);
    assert.equal(r.body.source, "own");
    assert.equal(r.body.topic, null);
  });
});

test("Zvezek: iskanje po rokopisu (ideja 15): stran, ki miruje, se v ozadju prepiše enkrat na različico, iskanje jo najde (tudi samo za branje)", opts, async () => {
  const rokopisi = ["Kvadratna enačba ima dve rešitvi", "Odvod produkta"];
  await withServer(
    [],
    async ({ base, signup, strani }) => {
      const a = await signup(A);
      const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Algebra" } })).body.zvezek;
      const { ctx, p, napake } = await odpri(base, a);
      const pocakajPrepis = async (n) => {
        for (let k = 0; k < 100 && strani.length < n; k++) await p.waitForTimeout(100);
        assert.equal(strani.length, n);
      };
      try {
        await p.clock.install();
        await vZvezek(p);
        await p.locator(`[data-zv-odpri="${z.id}"]`).click();
        await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
        await poteza(p, crta([100, 160], [400, 170]));
        await poteza(p, crta([100, 200], [380, 210]));
        await streznik(p, a.sid, z.id);
        // dve potezi: premalo za prepis
        await p.clock.runFor(70_000);
        await p.waitForTimeout(300);
        assert.equal(strani.length, 0, "stran z dvema potezama se ne pošlje");
        await poteza(p, crta([100, 240], [300, 250]));
        await streznik(p, a.sid, z.id);
        // med pisanjem (manj kot minuto po zadnji potezi) se ne pošlje
        await p.clock.runFor(31_000);
        await p.waitForTimeout(300);
        assert.equal(strani.length, 0, "stran, ki se je pravkar spremenila, se ne pošlje");
        await p.clock.runFor(60_000); // pregled je vsakih 30 s
        await pocakajPrepis(1);
        assert.equal(strani[0].mediaType, "image/jpeg");
        // iskanje: rokopis (brez strešic)
        await p.locator("[data-zv-kazalo]").click();
        await p.locator(".zv-okence-kazalo input[name=q]").fill("enacba resitvi");
        await p.locator(".zv-zadetek").first().waitFor();
        assert.equal(await p.locator(".zv-zadetek").count(), 1);
        assert.match(await p.locator(".zv-zadetek").first().innerText(), /Rokopis[\s\S]*Kvadratna enačba/);
        await posnetek(p, "26-iskanje-rokopis");
        await p.locator(".zv-okence-kazalo [data-zv-preklici]").click();
        await p.locator(".zv-okence-kazalo").waitFor({ state: "detached" });
        // nespremenjena stran se ne pošlje znova (ne strežniku, ne AI)
        const poslano = [];
        p.on("request", (r) => r.url().endsWith("/zvezek/prepis") && poslano.push(r.url()));
        await p.clock.runFor(65_000);
        await p.waitForTimeout(300);
        assert.deepEqual(poslano, [], "nespremenjena stran se ne pošlje znova");
        // sprememba: po minuti mirovanja nov prepis iste strani
        await poteza(p, crta([100, 280], [300, 290]));
        await streznik(p, a.sid, z.id);
        await p.clock.runFor(95_000);
        await pocakajPrepis(2);
        await p.locator("[data-zv-kazalo]").click();
        await p.locator(".zv-okence-kazalo input[name=q]").fill("kvadratna");
        await p.locator(".zv-iskanje-zadetki", { hasText: "Ni zadetkov" }).waitFor();
        await p.locator(".zv-okence-kazalo input[name=q]").fill("odvod");
        await p.locator(".zv-zadetek").first().waitFor();
        await p.locator(".zv-okence-kazalo [data-zv-preklici]").click();
        assert.deepEqual(napake, []);
      } finally {
        await ctx.close();
      }
      // računalnik (samo za branje): rokopis je najden, nič se ne pošlje
      const pc = await odpri(base, a, { viewport: { width: 1280, height: 900 }, hasTouch: false, isMobile: false });
      try {
        await vZvezek(pc.p);
        await pc.p.locator(`[data-zv-odpri="${z.id}"]`).click();
        await pc.p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
        await pc.p.locator("[data-zv-kazalo]").click();
        await pc.p.locator(".zv-okence-kazalo input[name=q]").fill("produkta");
        await pc.p.locator(".zv-zadetek", { hasText: "Rokopis" }).waitFor();
        assert.equal(strani.length, 2);
        assert.deepEqual(pc.napake, []);
      } finally {
        await pc.ctx.close();
      }
    },
    { rokopisi },
  );
});

test("rezultat samo na zahtevo (funkcija 5): skrit do dotika, izklopljen; nastavitev zvezka", opts, async () => {
  await withServer(["2+3*4", "2+3*4"], async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Vaja", rezultat: "predlagaj" } })).body.zvezek;
    assert.equal(z.rezultat, "predlagaj");
    const { ctx, p, napake } = await odpri(base, a);
    const vRezultatu = () => p.evaluate(() => document.querySelector('.zv-predmet[data-vrsta="racun"]')?.textContent || "");
    try {
      // nastavitev v okencu »Uredi zvezek« (knjižnica)
      await vZvezek(p);
      await p.locator(`[data-zv-preimenuj="${z.id}"]`).click();
      assert.equal(await p.locator('.zv-okence input[name="rezultat"][value="predlagaj"]').isChecked(), true);
      await p.locator(".zv-okence [data-zv-preklici]").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="racun"]').click();
      // plošča: predogled brez rezultata, opomba pove, da bo skrit
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="racun"]')?.disabled, null, { timeout: 15000 });
      assert.ok(!/14/.test(await p.locator(".zv-prepis-rez").textContent()), "predogled ne pokaže rezultata");
      assert.ok((await p.locator(".zv-prepis-opomba").textContent()).includes("skrit"));
      await p.locator('.zv-prepis [data-dejanje="racun"]').click();
      await p.locator('.zv-predmet[data-vrsta="racun"]').waitFor({ state: "visible", timeout: 15000 });
      assert.ok(!/14/.test(await vRezultatu()) && /\?/.test(await vRezultatu()), "na strani skrit");
      let s = await streznik(p, a.sid, z.id);
      assert.equal(s.strani[0].vsebina.predmeti[0].sk, 1);
      if (POSNETKI) await posnetek(p, "32-rezultat-skrit");
      // dotik s pisalom: rezultat se pokaže (pika ne nastane); razveljavi ga spet skrije
      const b = await p.locator('.zv-predmet[data-vrsta="racun"]').boundingBox();
      const [kx, ky, ks, ox, oy] = await p.evaluate(() => {
        const o = document.querySelector(".zv-oder");
        const r = o.getBoundingClientRect();
        return [...o.dataset.kamera.split(",").map(Number), r.left, r.top];
      });
      const tx = (b.x + b.width / 2 - ox) / ks + kx, ty = (b.y + b.height / 2 - oy) / ks + ky;
      await p.locator('[data-orodje="pero"]').click();
      // pika tik desno od »= ?« (učenčev odgovor) ostane pika in rezultata ne pokaže
      const desno = (b.x + b.width - ox) / ks + kx + 6;
      const prej = Number(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze));
      await poteza(p, [[desno, ty], [desno + 0.3, ty + 0.3]], { id: 8 });
      assert.equal(Number(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze)), prej + 1, "pika ob »= ?« ostane");
      assert.ok(!/14/.test(await vRezultatu()), "pika ob »= ?« ga ne pokaže");
      const poteze = await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze);
      await poteza(p, [[tx, ty], [tx + 0.3, ty + 0.3]], { id: 9 });
      await p.waitForFunction(() => /14/.test(document.querySelector('.zv-predmet[data-vrsta="racun"]')?.textContent || ""), null, { timeout: 15000 });
      assert.equal(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze), poteze, "dotik ni pika");
      s = await streznik(p, a.sid, z.id);
      assert.equal(s.strani[0].vsebina.predmeti[0].sk, undefined);
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => /\?/.test(document.querySelector('.zv-predmet[data-vrsta="racun"]')?.textContent || ""));
      // izklopljeno: plošča nima »Zapiši rezultat«, graf ostane
      assert.equal((await a.c(`${pot}/${z.id}`, { method: "PATCH", body: { rezultat: "izklop" } })).body.zvezek.rezultat, "izklop");
      await p.reload();
      await p.waitForFunction(() => !document.documentElement.hasAttribute("data-zacetek"), null, { timeout: 60000 });
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="graf"]').waitFor({ state: "visible" });
      assert.equal(await p.locator('.zv-izbor-okence [data-namen="racun"]').isVisible(), false, "izklop: brez Izračunaj ob izboru");
      await p.locator('.zv-izbor-okence [data-namen=""]').click();
      // urejanje obstoječega zapisa (laso na rezultat) tudi upošteva izklop: brez »Zapiši rezultat«
      await p.locator('[data-orodje="pero"]').click();
      await poteza(p, [[tx, ty], [tx + 0.3, ty + 0.3]], { id: 9 });
      await p.waitForFunction(() => /14/.test(document.querySelector('.zv-predmet[data-vrsta="racun"]')?.textContent || ""), null, { timeout: 15000 });
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[tx, ty], [tx + 0.3, ty + 0.3]], { id: 10 });
      await p.waitForFunction(() => document.querySelector(".zv-prepis input")?.value === "2+3*4", null, { timeout: 15000 });
      await p.locator(".zv-prepis input").fill("2+3");
      await p.waitForFunction(() => /Evklid/.test(document.querySelector(".zv-prepis-opomba")?.textContent || ""), null, { timeout: 15000 });
      assert.equal(await p.locator('.zv-prepis [data-dejanje="racun"]').isVisible(), false, "urejanje v izklopu: brez Zapiši rezultat");
      assert.equal((await p.locator(".zv-prepis-rez").textContent()).trim(), "");
      await p.locator(".zv-prepis input").press("Enter");
      await p.waitForTimeout(300);
      assert.ok(!/=\s*5\b/.test(await vRezultatu()), "Enter ne zapiše novega rezultata");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("rezultat samo na zahtevo (funkcija 5): v branju (računalnik z miško) klik pokaže skrit rezultat le na tej napravi", opts, async () => {
  await withServer([], async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Vaja", rezultat: "predlagaj" } })).body.zvezek;
    const st = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    const predmet = { vrsta: "racun", id: "r1", x: 200, y: 200, v: 24, vnos: "2+3*4", c: 1, sk: 1 };
    assert.equal((await a.c(`${pot}/${z.id}/strani/${st.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [], predmeti: [predmet], pr: 1 }, razlicica: st.razlicica } })).status, 200);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 1280, height: 800 }, isMobile: false, hasTouch: false });
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      const el = p.locator('.zv-predmet[data-vrsta="racun"]');
      await el.waitFor({ state: "visible", timeout: 20000 });
      assert.ok(!/14/.test(await el.textContent()));
      const b = await el.boundingBox();
      await p.mouse.click(b.x + b.width / 2, b.y + b.height / 2);
      await p.waitForFunction(() => /14/.test(document.querySelector('.zv-predmet[data-vrsta="racun"]')?.textContent || ""), null, { timeout: 15000 });
      const s = (await a.c(`${pot}/${z.id}`)).body.strani[0];
      assert.equal(s.vsebina.predmeti[0].sk, 1, "na strežniku ostane skrit");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: matrike in determinante (ideja 38): prebrana determinanta se izračuna in zapiše; matrika sama pove, kaj zvezek zna", opts, async () => {
  await withServer(["det([[1; 2]; [3; 4]])"], async ({ base, signup, slike }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Matrike" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="racun"]').click();
      const polje = p.locator(".zv-prepis input");
      await p.waitForFunction(() => document.querySelector(".zv-prepis input")?.value === "det([[1; 2]; [3; 4]])", null, { timeout: 15000 });
      await p.waitForFunction(() => /−2|-2/.test(document.querySelector(".zv-prepis-rez")?.textContent || ""), null, { timeout: 15000 });
      assert.equal(slike.length, 1);
      // predogled kot matrika (KaTeX pmatrix), ne kot oklepaji v oklepajih
      assert.equal(await p.locator(".zv-prepis-predogled .katex .mtable").count() > 0, true);
      await posnetek(p, "68-determinanta");
      // matrika sama: jasno sporočilo namesto »deljenje z 0«, Zapiši ni na voljo
      await polje.fill("[[1; 2]; [3; 4]]");
      await p.waitForFunction(() => /det\(…\)/.test(document.querySelector(".zv-prepis-stanje")?.textContent || ""), null, { timeout: 10000 });
      assert.equal(await p.locator('.zv-prepis [data-dejanje="racun"]').isDisabled(), true);
      await polje.fill("det([[1; 2]; [3; 4]])");
      await p.waitForFunction(() => !document.querySelector('.zv-prepis [data-dejanje="racun"]')?.disabled, null, { timeout: 10000 });
      await p.locator('.zv-prepis [data-dejanje="racun"]').click();
      await p.locator('.zv-predmet[data-vrsta="racun"]').waitFor({ state: "visible", timeout: 15000 });
      await p.waitForFunction(() => /−2|-2/.test(document.querySelector('.zv-predmet[data-vrsta="racun"]')?.textContent || ""), null, { timeout: 10000 });
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("Zvezek: 3D graf ploskve (ideja 39): z = x² + y² → Nariši graf → ploskev v prostoru, drsnika zasuka in nagiba se shranita", opts, async () => {
  await withServer(["z = x^2 + y^2"], async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Ploskve" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a);
    try {
      await vZvezek(p);
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await napisiRacun(p);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, elipsa(141, 215, 75, 40));
      await p.locator('.zv-izbor-okence [data-namen="racun"]').click();
      await p.waitForFunction(() => document.querySelector(".zv-prepis input")?.value === "z = x^2 + y^2", null, { timeout: 15000 });
      // ni računa, je ploskev: namig in »Nariši graf«
      await p.waitForFunction(() => /ploskev v prostoru/.test(document.querySelector(".zv-prepis")?.textContent || ""), null, { timeout: 15000 });
      assert.equal(await p.locator('.zv-prepis [data-dejanje="racun"]').isDisabled(), true);
      await p.locator('.zv-prepis [data-dejanje="graf"]').click();
      const graf = p.locator('.zv-predmet[data-vrsta="graf"]');
      await p.waitForFunction(() => document.querySelector('.zv-predmet[data-vrsta="graf"]')?.dataset.ploskev === "1", null, { timeout: 15000 });
      // barvna ploskev (modra do rumena), ne prazen okvir
      const barvnih = async () =>
        p.evaluate(() => {
          const cv = document.querySelector('.zv-predmet[data-vrsta="graf"] canvas');
          const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
          let n = 0;
          for (let i = 0; i < d.length; i += 4) if (d[i + 3] > 200 && Math.max(d[i], d[i + 1], d[i + 2]) - Math.min(d[i], d[i + 1], d[i + 2]) > 60) n++;
          return n;
        });
      assert.ok((await barvnih()) > 5000, "barvna ploskev");
      assert.match(await graf.getAttribute("aria-label"), /3D graf ploskve z = x\^2 \+ y\^2/);
      const drsniki = graf.locator(".zv-drsniki input[type=range]");
      assert.equal(await drsniki.count(), 2);
      assert.deepEqual(await graf.locator(".zv-drsnik span").allTextContents(), ["Zasuk −40°", "Nagib 30°"]);
      await posnetek(p, "70-ploskev");
      // zasuk: drsnik zapiše pogled ob spustu (en korak zgodovine), strežnik ga shrani
      const prej = await p.evaluate(() => document.querySelector('.zv-predmet[data-vrsta="graf"] canvas').toDataURL());
      await drsniki.first().evaluate((x) => {
        x.value = "60";
        x.dispatchEvent(new Event("input", { bubbles: true }));
        x.dispatchEvent(new Event("change", { bubbles: true }));
      });
      await p.waitForFunction(async () => true);
      await p.waitForFunction((d) => document.querySelector('.zv-predmet[data-vrsta="graf"] canvas')?.toDataURL() !== d, prej, { timeout: 10000 });
      const sv = await streznik(p, a.sid, z.id);
      assert.deepEqual(sv.strani[0].vsebina.predmeti.find((x) => x.vrsta === "graf").r3, [60, 30]);
      assert.match(await graf.locator(".zv-drsnik span").first().textContent(), /Zasuk 60°/);
      assert.equal(await graf.locator(".zv-drsniki input").first().getAttribute("aria-valuetext"), "Zasuk 60°");
      // s tipkovnico: puščica, po premoru zapis; fokus ostane na drsniku zasuka (nov element grafa)
      await graf.locator(".zv-drsniki input").first().focus();
      const pid = await p.evaluate(() => document.activeElement.closest("[data-pid]").dataset.pid);
      await p.keyboard.press("ArrowRight");
      await p.waitForFunction((star) => document.activeElement?.dataset.par === "a" && document.activeElement.closest("[data-pid]")?.dataset.pid !== star && document.activeElement.value === "61", pid, { timeout: 5000 });
      await p.waitForFunction(async () => true);
      const sv2 = await streznik(p, a.sid, z.id);
      assert.deepEqual(sv2.strani[0].vsebina.predmeti.find((x) => x.vrsta === "graf").r3, [61, 30]);
      assert.equal(await p.evaluate(() => document.activeElement?.dataset.par), "a", "fokus ostane na drsniku");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});
