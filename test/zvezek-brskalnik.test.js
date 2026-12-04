// Zvezek v pravem brskalniku (Chromium):
// - brez Zvezka (račun ni na seznamu EVKLID_ZVEZEK_EMAILS) je aplikacija kot prej: ni vstopa pod Jaz, ni zahtevka za
//   Zvezek (ne modul ne API), skrit vstop ne odpre ničesar, tuj zvezek ni berljiv;
// - iPad (820 × 1180, dotik): ustvari zvezek, pisalo (pointerType pen) riše, razveljavi in ponovi, radirka, čečka
//   briše, »zadrži za ravno« pripne daljico na karo, ravnilo, ponovno nalaganje ohrani poteze;
// - telefon (390 × 844) brez pisala: prst piše, dva prsta ne pišeta;
// - računalnik (miška, brez dotika): samo ogled.
import test from "node:test";
import assert from "node:assert/strict";
import crypto from "node:crypto";
import { createRequire } from "node:module";
import { openDb } from "../server/db.js";
import { createApp } from "../server/app.js";
import SL from "../public/zvezek/sl.js";
import { izZapisa, polmer, PERO_BARVE, TRAK_BARVA } from "../public/zvezek/poteza.js";
import { ROB_IZBORA } from "../public/zvezek/laso.js";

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
const C = "brez@primer.si";

async function withServer(fn, mozn = {}) {
  const prej = [process.env.EVKLID_ZVEZEK_EMAILS, process.env.EVKLID_DATA_KEY];
  process.env.EVKLID_ZVEZEK_EMAILS = A;
  process.env.EVKLID_DATA_KEY = crypto.randomBytes(32).toString("base64");
  const store = openDb(":memory:");
  const app = createApp(store, { accounts: true, scheduler: false, log: quiet, ...mozn });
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
    await fn({ base, signup, store });
  } finally {
    await new Promise((r) => server.close(r));
    store.db.close();
    [process.env.EVKLID_ZVEZEK_EMAILS, process.env.EVKLID_DATA_KEY] = prej;
    for (const [k, v] of [["EVKLID_ZVEZEK_EMAILS", prej[0]], ["EVKLID_DATA_KEY", prej[1]]]) if (v === undefined) delete process.env[k];
  }
}

async function odpri(base, racun, kontekst) {
  const ctx = await chromium.newContext({ locale: "sl-SI", serviceWorkers: "block", reducedMotion: "reduce", ...kontekst });
  await ctx.addCookies(Object.entries(racun.jar).map(([name, value]) => ({ name, value, url: base })));
  await ctx.addInitScript((id) => {
    localStorage.setItem("evklid.tour", "done");
    localStorage.setItem("evklid.lang", "sl");
    localStorage.setItem("studentId", String(id));
  }, racun.sid);
  const p = await ctx.newPage();
  const napake = [];
  const zahtevki = [];
  p.on("pageerror", (e) => napake.push(e.message));
  p.on("console", (m) => m.type() === "error" && napake.push(m.text()));
  p.on("request", (r) => zahtevki.push(r.url()));
  await p.goto(base + "/");
  await p.waitForFunction(() => !document.documentElement.hasAttribute("data-zacetek") && !!document.querySelector("#view-path:not([hidden]), #view-me"), null, { timeout: 60000 });
  return { ctx, p, napake, zahtevki };
}
// Na Jaz (telefon in tablica: zavihek spodaj; računalnik: zgoraj).
// Ravnilo, šestilo, kotomer: do 1023 px pod gumbom »Pripomočki« (okence), širše v vrstici.
async function pripomocek(p, ime) {
  if ((await p.locator("[data-prip]").isVisible()) && !(await p.locator(".zv-orodja.zv-prip-odprt").count())) await p.locator("[data-prip]").click();
  await p.locator(`[data-${ime}]`).click();
}

async function naJaz(p) {
  await p.evaluate(() => (document.querySelector('#tabbar [data-view="me"]:not([hidden])') || document.querySelector("#me-tab-top") || document.querySelector('[data-view="me"]'))?.click());
  await p.waitForSelector("#view-me:not([hidden])", { timeout: 20000 });
}

// Poteza s sintetičnimi dogodki kazalca (pisalo, prst ali miška) v točkah strani 1 (pretvorba s kamero pogona).
async function poteza(p, tocke, { tip = "pen", id = 7, zadrzi = 0, gumb = 0, pauza = 4 } = {}) {
  await p.evaluate(
    async ({ tocke, tip, id, zadrzi, gumb, pauza }) => {
      const oder = document.querySelector(".zv-oder");
      const r = oder.getBoundingClientRect();
      const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
      const xy = ([x, y]) => ({ clientX: r.left + (x - kx) * ks, clientY: r.top + (y - ky) * ks });
      const ev = (type, pt) => oder.dispatchEvent(new PointerEvent(type, { bubbles: true, cancelable: true, pointerId: id, pointerType: tip, isPrimary: true, pressure: type === "pointerup" ? 0 : 0.6, button: type === "pointermove" ? -1 : gumb, buttons: type === "pointerup" ? 0 : 1, ...xy(pt) }));
      ev("pointerdown", tocke[0]);
      for (const t of tocke.slice(1)) {
        ev("pointermove", t);
        if (pauza) await new Promise((ok) => setTimeout(ok, pauza));
      }
      if (zadrzi) {
        await new Promise((ok) => setTimeout(ok, zadrzi));
        ev("pointermove", tocke[tocke.length - 1]);
      }
      ev("pointerup", tocke[tocke.length - 1]);
    },
    { tocke, tip, id, zadrzi, gumb, pauza },
  );
}
const crta = (a, b, n = 24, amp = 0) => Array.from({ length: n + 1 }, (_, i) => [a[0] + ((b[0] - a[0]) * i) / n + amp * Math.sin(i * 1.7), a[1] + ((b[1] - a[1]) * i) / n + amp * Math.cos(i * 2.3)]);
const poteze = (p) => p.evaluate(() => Number(document.querySelector(".zv-urejevalnik")?.dataset.poteze ?? -1));
// Shranjeno na strežniku (po samodejnem shranjevanju).
async function streznik(p, sid, zid) {
  await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "saved", null, { timeout: 15000 });
  return p.evaluate(async ([sid, zid]) => (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json(), [sid, zid]);
}

test("brez Zvezka: aplikacija kot prej (brez vstopa in zahtevkov), tuj zvezek ni berljiv", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Skrito" } })).body.zvezek;
    const c = await signup(C);
    const { ctx, p, napake, zahtevki } = await odpri(base, c, { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.waitForTimeout(1500);
      assert.equal(await p.locator("#me-zvezek").isHidden(), true, "vstop pod Jaz je skrit");
      // hitri zapisek (funkcija 27): gumba na Učni poti in v glavi klepeta sta skrita
      assert.equal(await p.locator("#path-hitri").isHidden(), true);
      assert.equal(await p.locator("#chat-hitri").isHidden(), true);
      // Skrit vstop (ali stara povezava) ne odpre Zvezka.
      await p.evaluate(() => document.querySelector("#path-hitri").click());
      await p.waitForTimeout(300);
      assert.equal(await p.locator("#view-zvezek").isHidden(), true);
      await p.evaluate(() => document.querySelector("#me-zvezek").click());
      await p.waitForTimeout(800);
      assert.equal(await p.locator("#view-me").isVisible(), true);
      assert.equal(await p.locator("#view-zvezek").isHidden(), true);
      assert.deepEqual(zahtevki.filter((u) => /zvezek/i.test(u)), [], "noben zahtevek za Zvezek");
      // Tuj zvezek prek API: ne po poti tujega profila ne po svoji.
      const tuj = await p.evaluate(async ([sa, sc, zid]) => [(await fetch(`/api/students/${sa}/zvezek/${zid}`)).status, (await fetch(`/api/students/${sc}/zvezek/${zid}`)).status, (await fetch(`/api/students/${sc}/zvezek`)).status], [a.sid, c.sid, z.id]);
      assert.ok(tuj.every((s) => s === 404 || s === 403), JSON.stringify(tuj));
      assert.deepEqual(napake.filter((m) => !/404|403/.test(m)), []);
    } finally {
      await ctx.close();
    }
  });
});

test("iPad s pisalom: zvezek, risanje, razveljavi, radirka, čečka, zadrži za ravno na karo, ravnilo, ponovno nalaganje", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").waitFor({ state: "visible", timeout: 20000 });
      await p.locator("#me-zvezek").click();
      await p.locator("[data-zv-nov]").click();
      await p.locator(".zv-okence input[name=naslov]").fill("Matematika");
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      assert.equal(await p.locator(".zv-naslov").innerText(), "Matematika");
      assert.equal(await p.locator(".tabbar").isVisible(), false, "brez spodnje vrstice");
      assert.equal(await p.locator("[data-slog]").isVisible(), false, "tablica: barve in debeline v vrstici, brez gumba za okence");
      assert.equal(await p.locator('[data-debelina="1"]').isVisible(), true);
      const zid = (await (await p.evaluate(async (sid) => (await fetch(`/api/students/${sid}/zvezek`)).json(), a.sid)).zvezki[0]).id;

      // Pisalo riše; razveljavi in ponovi.
      await poteza(p, crta([100, 100], [300, 180], 30, 6));
      assert.equal(await poteze(p), 1);
      await p.locator("[data-razveljavi]").click();
      assert.equal(await poteze(p), 0);
      await p.locator("[data-ponovi]").click();
      assert.equal(await poteze(p), 1);
      // Na platnu je modro črnilo (vzorec slikovnih točk ob potezi).
      const modro = await p.evaluate(() => {
        const cv = document.querySelector(".zv-osnova");
        const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
        let n = 0;
        for (let i = 0; i < d.length; i += 4) if (d[i + 2] > 120 && d[i] < 80 && d[i + 1] < 100) n++;
        return n;
      });
      assert.ok(modro > 50, `modrih točk: ${modro}`);

      // Druga poteza, radirka čez prvo.
      await poteza(p, crta([100, 300], [300, 300], 20, 3));
      assert.equal(await poteze(p), 2);
      await p.locator('[data-orodje="radirka"]').click();
      await poteza(p, crta([200, 60], [200, 220], 20));
      assert.equal(await poteze(p), 1, "radirka zbriše celo prvo potezo");
      await p.locator("[data-razveljavi]").click();
      assert.equal(await poteze(p), 2, "razveljavi vrne zbrisano");
      await p.locator('[data-orodje="pero"]').click();

      // Čečka čez drugo potezo jo zbriše (in sama ne ostane).
      const cik = Array.from({ length: 13 }, (_, i) => [150 + i * 10, i % 2 ? 330 : 270]).flatMap((q, i, v) => (i ? crta(v[i - 1], q, 4).slice(1) : [q]));
      await poteza(p, cik);
      assert.equal(await poteze(p), 1, "čečka briše");

      // Zadrži za ravno: tresoča poteza blizu presečišč postane daljica od (60, 400) do (260, 400).
      await poteza(p, crta([61, 402], [258, 397], 30, 1.5), { zadrzi: 700 });
      assert.equal(await poteze(p), 2);
      // Ravnilo: poteza ob robu postane daljica vzdolž roba.
      await pripomocek(p, "ravnilo");
      assert.equal(await p.locator(".zv-ravnilo").isVisible(), true);
      const rv = await p.evaluate(() => {
        const [kx, ky, ks] = document.querySelector(".zv-oder").dataset.kamera.split(",").map(Number);
        const r = document.querySelector(".zv-oder").getBoundingClientRect();
        return { x: kx + r.width / 2 / ks, y: ky + r.height / 2 / ks };
      });
      const robY = rv.y - 32; // zgornji rob (širina ravnila 64)
      await poteza(p, crta([rv.x - 150, robY - 4], [rv.x + 100, robY - 9], 25, 2));
      await pripomocek(p, "ravnilo");
      assert.equal(await poteze(p), 3);
      // Zravnaj like (ideja 10): krog s središčem na presečišču in polmerom 3 kvadratke, trikotnik z oglišči na karu.
      const krog = Array.from({ length: 61 }, (_, i) => {
        const t = 0.4 + (i / 60) * (2 * Math.PI + 0.3);
        const q = 61 * (1 + 0.04 * Math.sin(5 * t));
        return [402 + q * Math.cos(t), 598 + q * Math.sin(t)];
      });
      await poteza(p, krog, { zadrzi: 700 });
      const ogl = [[101, 501], [219, 522], [141, 619], [101, 501]];
      await poteza(p, ogl.slice(1).flatMap((q, i) => crta(ogl[i], q, 14, 1.2).slice(i ? 1 : 0)), { zadrzi: 700 });
      assert.equal(await poteze(p), 5);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/16-liki.png` });

      const s = await streznik(p, a.sid, zid);
      const ravne = s.strani[0].vsebina.poteze.filter((q) => q.r === 1);
      assert.equal(ravne.length, 4, JSON.stringify(s.strani[0].vsebina.poteze.map((q) => q.t.length)));
      // zapis: razlike v četrtinah točke (x, y, pritisk)
      const tocke = (t) => {
        const o = [];
        for (let k = 0, x = 0, y = 0; k < t.length; k += 3) o.push([(x += t[k]) / 4, (y += t[k + 1]) / 4]);
        return o;
      };
      const kr = tocke(ravne[2].t);
      assert.ok(kr.length > 60 && kr.every(([x, y]) => Math.abs(Math.hypot(x - 400, y - 600) - 60) < 0.5), "krog: središče (400, 600), polmer 60");
      assert.deepEqual(tocke(ravne[3].t), [[100, 500], [220, 520], [140, 620], [100, 500]], "trikotnik na presečiščih kara");
      const [x0, y0, , dx, dy] = ravne[0].t;
      assert.deepEqual([x0 / 4, y0 / 4, (x0 + dx) / 4, (y0 + dy) / 4], [60, 400, 260, 400], "daljica na presečiščih kara");
      const [, ry0, , , rdy] = ravne[1].t;
      assert.ok(Math.abs(ry0 / 4 - robY) < 0.6 && rdy === 0, `ob robu ravnila: ${ry0 / 4} ${robY} ${rdy}`);

      // Nova stran in ponovno nalaganje: vse ostane.
      await p.locator("[data-zv-nova]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 2);
      await poteza(p, crta([100, 1300], [300, 1400], 20, 4));
      await streznik(p, a.sid, zid);
      await p.reload();
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${zid}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      assert.equal(await poteze(p), 6);
      assert.equal(await p.locator(".zv-slicica").count(), 2);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("telefon brez pisala: prst piše, dva prsta ne; računalnik z miško samo gleda", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Fizika", predloga: "crte" } })).body.zvezek;
    const tel = await odpri(base, a, { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(tel.p);
      await tel.p.locator("#me-zvezek").click();
      await tel.p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await tel.p.locator(".zv-urejevalnik .zv-oder").waitFor();
      await poteza(tel.p, crta([120, 200], [400, 260], 20, 5), { tip: "touch", id: 3 });
      assert.equal(await poteze(tel.p), 1, "prst piše");
      // Dva prsta hkrati: drugi pride takoj, poteza se prekliče (kretnja).
      await tel.p.evaluate(async () => {
        const oder = document.querySelector(".zv-oder");
        const r = oder.getBoundingClientRect();
        const ev = (type, id, x, y) => oder.dispatchEvent(new PointerEvent(type, { bubbles: true, cancelable: true, pointerId: id, pointerType: "touch", isPrimary: id === 11, clientX: r.left + x, clientY: r.top + y, buttons: type === "pointerup" ? 0 : 1 }));
        ev("pointerdown", 11, 100, 300);
        ev("pointerdown", 12, 200, 300);
        for (let i = 1; i <= 10; i++) (ev("pointermove", 11, 100 - i * 5, 300), ev("pointermove", 12, 200 + i * 5, 300));
        ev("pointerup", 11, 50, 300);
        ev("pointerup", 12, 250, 300);
      });
      assert.equal(await poteze(tel.p), 1, "dva prsta ne pišeta");
      await streznik(tel.p, a.sid, z.id);
      // Brez povezave: poteza počaka na napravi (IndexedDB), ob vrnitvi povezave gre na strežnik.
      await tel.ctx.setOffline(true);
      await poteza(tel.p, crta([120, 500], [400, 560], 20, 5), { tip: "touch", id: 4 });
      await tel.p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "offline", null, { timeout: 15000 });
      assert.equal(await tel.p.locator(".zv-stanje").getAttribute("aria-label"), SL["zv.offline"]);
      const naNapravi = await tel.p.evaluate(
        () =>
          new Promise((ok) => {
            const r = indexedDB.open("evklid-zvezek");
            r.onsuccess = () => {
              const q = r.result.transaction("vrsta").objectStore("vrsta").getAll();
              q.onsuccess = () => ok(q.result.map((v) => v.vsebina.poteze.length));
            };
          }),
      );
      assert.deepEqual(naNapravi, [2]);
      await tel.ctx.setOffline(false);
      await tel.p.evaluate(() => dispatchEvent(new Event("online")));
      const s = await streznik(tel.p, a.sid, z.id);
      assert.equal(s.strani[0].vsebina.poteze.length, 2);
      assert.equal(s.strani[0].predloga, "crte");
      assert.deepEqual(tel.napake.filter((m) => !/ERR_INTERNET_DISCONNECTED|Failed to fetch/.test(m)), []);
    } finally {
      await tel.ctx.close();
    }
    const pc = await odpri(base, a, { viewport: { width: 1280, height: 800 } });
    try {
      await naJaz(pc.p);
      await pc.p.locator("#me-zvezek").click();
      await pc.p.locator(".zv-knjiznica").waitFor();
      assert.equal(await pc.p.locator("[data-zv-nov]").count(), 0, "brez ustvarjanja");
      assert.equal((await pc.p.locator(".zv-opomba").first().innerText()).includes(SL["zv.readOnly"]), true);
      await pc.p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await pc.p.locator(".zv-urejevalnik .zv-oder").waitFor();
      assert.equal(await pc.p.locator("[data-orodje]").count(), 0, "brez orodij");
      await poteza(pc.p, crta([120, 400], [400, 460], 10), { tip: "mouse", id: 1 });
      assert.equal(await poteze(pc.p), 2, "miška ne piše (ostaneta poteze s telefona)");
      assert.deepEqual(pc.napake, []);
    } finally {
      await pc.ctx.close();
    }
  });
});

// Pregled PR #1280 (točke 1, 2, 4): stran, ki je strežnik ne sprejme, ne izgine; poteza čez mejo točk se razdeli;
// brisanje baze ni blokirano, izbris profila pobriše njegove strani z naprave.
const vrstaNaNapravi = (p) =>
  p.evaluate(
    () =>
      new Promise((ok) => {
        const r = indexedDB.open("evklid-zvezek");
        r.onsuccess = () => {
          try {
            const q = r.result.transaction("vrsta").objectStore("vrsta").getAllKeys();
            q.onsuccess = () => (r.result.close(), ok(q.result));
          } catch {
            r.result.close();
            ok([]);
          }
        };
      }),
  );
test("zavrnjen zapis in dolga poteza: nič se ne izgubi, stanje ni »Shranjeno«; brisanje baze ni blokirano", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Meje" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      // Poteza s 4800 točkami (strežnik sprejme največ 4000 na potezo): razdeli se na dve, obe se shranita.
      const kaca = [];
      for (let r = 0; r < 4; r++) for (let k = 0; k <= 1200; k++) kaca.push([r % 2 ? 700 - k * 0.5 : 100 + k * 0.5, 500 + r * 20 + (k === 1200 ? 10 : 0)]);
      await poteza(p, kaca, { pauza: 0 });
      assert.equal(await poteze(p), 2);
      let s = await streznik(p, a.sid, z.id);
      assert.equal(s.strani[0].vsebina.poteze.length, 2);
      assert.ok(s.strani[0].vsebina.poteze.every((q) => q.t.length <= 3 * 4000));

      // Strežnik enkrat zavrne zapis (400): kopija ostane na napravi, stanje »Ni shranjeno«; naslednja poteza shrani vse.
      let zavrni = true;
      await p.route(/\/zvezek\/\d+\/strani\/\d+$/, (r) => (r.request().method() === "PUT" && zavrni ? ((zavrni = false), r.fulfill({ status: 400, contentType: "application/json", body: JSON.stringify({ error: "Poteza ni v pravilni obliki." }) })) : r.continue()));
      await poteza(p, crta([100, 200], [300, 260], 20, 4));
      await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "error", null, { timeout: 15000 });
      assert.equal((await p.locator(".zv-stanje").innerText()).trim(), SL["zv.notSaved"], "na tablici z besedilom");
      // Dotik stanja pove razlog in ponudi »Poskusi znova«.
      await p.locator(".zv-stanje").click();
      assert.match(await p.locator(".zv-okence").innerText(), new RegExp(SL["zv.why.error"].slice(0, 30)));
      await p.locator(".zv-okence [data-zv-preklici]").click();
      assert.equal((await vrstaNaNapravi(p)).length, 1, "kopija ostane na napravi");
      await poteza(p, crta([100, 300], [300, 360], 20, 4));
      s = await streznik(p, a.sid, z.id);
      assert.equal(s.strani[0].vsebina.poteze.length, 4);
      assert.deepEqual(await vrstaNaNapravi(p), [], "po uspehu ni več kopije");

      // Strežnik ne odgovori (502): stanje brez povezave, kopija ostane, ob »online« gre na strežnik.
      await p.unroute(/\/zvezek\/\d+\/strani\/\d+$/);
      let padec = true;
      await p.route(/\/zvezek\/\d+\/strani\/\d+$/, (r) => (r.request().method() === "PUT" && padec ? r.fulfill({ status: 502, body: "" }) : r.continue()));
      await poteza(p, crta([100, 400], [300, 460], 20, 4));
      await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "offline", null, { timeout: 15000 });
      assert.equal((await vrstaNaNapravi(p)).length, 1);
      padec = false;
      await p.evaluate(() => dispatchEvent(new Event("online")));
      s = await streznik(p, a.sid, z.id);
      assert.equal(s.strani[0].vsebina.poteze.length, 5);

      // Ponovno nalaganje: vse ostane.
      await p.reload();
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      assert.equal(await poteze(p), 5);

      // Odprt zvezek drži povezavo z bazo: brisanje (clearPrivate ob odjavi) ni blokirano.
      await poteza(p, crta([100, 600], [300, 660], 20, 4));
      await streznik(p, a.sid, z.id);
      const izbris = await p.evaluate(
        () =>
          new Promise((ok) => {
            const r = indexedDB.deleteDatabase("evklid-zvezek");
            r.onsuccess = () => ok("izbrisano");
            r.onblocked = () => setTimeout(() => ok("blokirano"), 1500);
          }),
      );
      assert.equal(izbris, "izbrisano");
      // Izbris profila (offline.js clearProfile) pobriše njegove strani z naprave, tuje ostanejo.
      padec = true;
      await poteza(p, crta([100, 700], [300, 760], 20, 4));
      await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "offline", null, { timeout: 15000 });
      await p.evaluate(
        () =>
          new Promise((ok) => {
            const r = indexedDB.open("evklid-zvezek");
            r.onsuccess = () => {
              const tr = r.result.transaction("vrsta", "readwrite");
              tr.objectStore("vrsta").put({ x: 1 }, "999:1:1");
              tr.oncomplete = () => (r.result.close(), ok());
            };
          }),
      );
      assert.equal((await vrstaNaNapravi(p)).length, 2);
      await p.evaluate(async (sid) => (await import("/offline.js")).clearProfile(sid), a.sid);
      await p.waitForFunction(async () => true);
      await p.waitForTimeout(300);
      assert.deepEqual(await vrstaNaNapravi(p), ["999:1:1"]);
      assert.deepEqual(napake.filter((m) => !/502|400|Bad Gateway|Bad Request/.test(m)), []);
    } finally {
      await ctx.close();
    }
  });
});

// Pregled PR #1280, 3. prehod: telefon 360 × 740 — glava (Nazaj, naslov, stanje, razveljavi in ponovi) in vsa orodja so
// v zaslonu v vsakem stanju shranjevanja; barva in debelina sta v okencu.
test("telefon 360: glava in orodja v zaslonu v vsakem stanju; barva in debelina v okencu", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Geometrija in trigonometrija" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 360, height: 740 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      const vZaslonu = (sel) =>
        p.evaluate((sel) => [...document.querySelectorAll(sel)].filter((e) => e.offsetParent).map((e) => {
          const r = e.getBoundingClientRect();
          return { sel: e.getAttribute("aria-label") || e.className, ok: r.left >= 0 && r.right <= innerWidth && r.width > 0, w: Math.round(r.width) };
        }), sel);
      const glava = async (stanje) => {
        const g = await vZaslonu(".zv-glava > button, .zv-zgodovina button, .zv-glava h1");
        assert.ok(g.length >= 5, stanje);
        for (const x of g) assert.ok(x.ok, `${stanje}: ${x.sel} izven zaslona`);
        const naslov = g.find((x) => x.sel === "zv-naslov");
        assert.ok(naslov.w >= 80, `${stanje}: naslov ${naslov.w} px`);
        const nazaj = g.find((x) => x.sel === SL["zv.library"]);
        assert.ok(nazaj.w <= 48, `${stanje}: Nazaj ${nazaj.w} px`);
      };
      await glava("saved");
      for (const x of await vZaslonu(".zv-orodja button")) assert.ok(x.ok, `orodje ${x.sel} izven zaslona`);
      // Barva in debelina: en gumb, okence v zaslonu, izbira ga zapre.
      await p.locator("[data-slog]").click();
      const okno = await vZaslonu(".zv-slog button");
      assert.equal(okno.length, 9, "tri barve, dve debelini, paleta, samo pisalo, e-papir, barva papirja");
      for (const x of okno) assert.ok(x.ok, `okence: ${x.sel}`);
      await p.locator('[data-debelina="1"]').click();
      assert.equal(await p.locator(".zv-slog").isVisible(), false);
      assert.equal(await p.locator('[data-debelina="1"]').getAttribute("aria-pressed"), "true");
      // Radirka (funkcija 2): gumb okenca kaže velikost radirke in se imenuje »Možnosti radirke«; izbira velikosti zapre
      // okence in vrne fokus na gumb.
      await p.locator('[data-orodje="radirka"]').click();
      assert.equal(await p.locator("[data-slog]").getAttribute("aria-label"), SL["zv.eraser.opts"]);
      assert.equal(await p.locator("[data-slog] .zv-slog-radirka svg").count(), 1);
      await p.locator("[data-slog]").click();
      const radOkno = await vZaslonu(".zv-slog button");
      assert.equal(radOkno.length, 8, "le del, samo označevalnik (funkcija 29), tri velikosti, samo pisalo, e-papir, barva papirja");
      for (const x of radOkno) assert.ok(x.ok, `okence radirke: ${x.sel}`);
      await p.locator('[data-radirka-v="0"]').click();
      assert.equal(await p.locator(".zv-slog").isVisible(), false);
      assert.equal(await p.evaluate(() => document.activeElement?.hasAttribute("data-slog")), true, "fokus na gumbu okenca");
      await p.locator('[data-orodje="pero"]').click();
      assert.equal(await p.locator("[data-slog]").getAttribute("aria-label"), SL["zv.style"]);
      // Brez povezave (502) in zavrnjeno (400).
      let odgovor = 502;
      await p.route(/\/zvezek\/\d+\/strani\/\d+$/, (r) => (r.request().method() === "PUT" && odgovor ? r.fulfill({ status: odgovor, contentType: "application/json", body: "{}" }) : r.continue()));
      await poteza(p, crta([100, 200], [300, 260], 20, 4), { tip: "touch", id: 3 });
      await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "offline", null, { timeout: 15000 });
      await glava("offline");
      odgovor = 400;
      await poteza(p, crta([100, 300], [300, 360], 20, 4), { tip: "touch", id: 4 });
      await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "error", null, { timeout: 15000 });
      await glava("error");
      odgovor = 0;
      await p.locator(".zv-stanje").click();
      await p.locator(".zv-okence button[type=submit]").click();
      await streznik(p, a.sid, z.id);
      await glava("saved po »Poskusi znova«");
      assert.deepEqual(napake.filter((m) => !/502|400|Bad Gateway|Bad Request/.test(m)), []);
    } finally {
      await ctx.close();
    }
  });
});

test("šestilo in kotomer (ideja 11): razpon s prstom na cel mm, lok ob šestilu, poltrak pod celo stopinjo iz kotomera", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator("[data-zv-nov]").click();
      await p.locator(".zv-okence input[name=naslov]").fill("Konstrukcije");
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      const zid = (await (await p.evaluate(async (sid) => (await fetch(`/api/students/${sid}/zvezek`)).json(), a.sid)).zvezki[0]).id;
      // zaslon → točke strani (prva stran je na vrhu sveta)
      const vSvet = (sel, ox = 0.5, oy = 0.5) =>
        p.evaluate(
          ([sel, ox, oy]) => {
            const oder = document.querySelector(".zv-oder");
            const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
            const r = oder.getBoundingClientRect(), e = document.querySelector(sel).getBoundingClientRect();
            return [kx + (e.left + e.width * ox - r.left) / ks, ky + (e.top + e.height * oy - r.top) / ks, ks];
          },
          [sel, ox, oy],
        );

      await pripomocek(p, "sestilo");
      assert.equal(await p.locator("[data-sestilo]").getAttribute("aria-pressed"), "true");
      await p.locator(".zv-sestilo").waitFor({ state: "visible" });
      assert.equal((await p.locator(".zv-s-razpon").innerText()).trim(), "3,0 cm");
      const [sx, sy] = await vSvet(".zv-sestilo");
      // prst na ročaju (desno na razponu) razpre šestilo na 4 cm
      await poteza(p, crta([sx + 120, sy], [sx + 161, sy], 10), { tip: "touch", id: 11 });
      assert.equal((await p.locator(".zv-s-razpon").innerText()).trim(), "4,0 cm");
      // pisalo ob krogu nariše četrt loka
      const lok = Array.from({ length: 31 }, (_, i) => {
        const t = (-i / 30) * (Math.PI / 2);
        const q = 160 + 5 * Math.sin(i);
        return [sx + q * Math.cos(t), sy + q * Math.sin(t)];
      });
      await poteza(p, lok);
      assert.equal(await poteze(p), 1);

      await pripomocek(p, "kotomer");
      await p.locator(".zv-kotomer").waitFor({ state: "visible" });
      // središče kotomera: na osnovnici, ROB_KOTOMERA (8) nad spodnjim robom slike
      const [kx0, ky0, ks] = await vSvet(".zv-kotomer", 0.5, 1);
      const kc = [kx0, ky0 - 8];
      const a60 = (60.3 * Math.PI) / 180;
      const zarek = Array.from({ length: 21 }, (_, i) => [kc[0] + 5 * i * Math.cos(a60) + (i % 2), kc[1] - 5 * i * Math.sin(a60)]);
      await poteza(p, zarek);
      assert.equal(await poteze(p), 2);
      assert.ok(ks > 0);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/17-sestilo-kotomer.png` });

      const s = await streznik(p, a.sid, zid);
      const tocke = (t) => {
        const o = [];
        for (let k = 0, x = 0, y = 0; k < t.length; k += 3) o.push([(x += t[k]) / 4, (y += t[k + 1]) / 4]);
        return o;
      };
      const [pl, pz] = s.strani[0].vsebina.poteze;
      assert.equal(pl.r, 1);
      const L = tocke(pl.t);
      assert.ok(L.length > 30 && L.every(([x, y]) => Math.abs(Math.hypot(x - sx, y - sy) - 160) < 0.6), "lok na razponu 4 cm");
      const [A0, B0] = tocke(pz.t);
      const kot = (Math.atan2(A0[1] - B0[1], B0[0] - A0[0]) * 180) / Math.PI;
      assert.ok(Math.abs(kot - 60) < 0.5, `poltrak pod 60°: ${kot}`);
      // izklop
      await pripomocek(p, "sestilo");
      await pripomocek(p, "kotomer");
      assert.equal(await p.locator(".zv-sestilo").isVisible(), false);
      assert.equal(await p.locator(".zv-kotomer").isVisible(), false);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("šestilo in kotomer na telefonu s prstom: krak iz središča kotomera, majhen šestilo se premakne iz središča", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 360, height: 740 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator("[data-zv-nov]").click();
      await p.locator(".zv-okence input[name=naslov]").fill("Prst");
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      const vSvet = (sel, ox = 0.5, oy = 0.5) =>
        p.evaluate(
          ([sel, ox, oy]) => {
            const oder = document.querySelector(".zv-oder");
            const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
            const r = oder.getBoundingClientRect(), e = document.querySelector(sel).getBoundingClientRect();
            return [kx + (e.left + e.width * ox - r.left) / ks, ky + (e.top + e.height * oy - r.top) / ks, ks];
          },
          [sel, ox, oy],
        );
      // pripomočki so na telefonu pod enim gumbom; izbira zapre okence, fokus ostane na gumbu okenca
      await p.locator("[data-prip]").click();
      await pripomocek(p, "kotomer");
      assert.equal(await p.locator("[data-prip]").getAttribute("aria-expanded"), "false");
      assert.equal(await p.locator("[data-prip]").getAttribute("aria-pressed"), null);
      await p.locator(".zv-kotomer").waitFor({ state: "visible" });
      const [kx0, ky0] = await vSvet(".zv-kotomer", 0.5, 1);
      const kc = [kx0, ky0 - 8];
      const pred = await vSvet(".zv-kotomer");
      const a120 = (120 * Math.PI) / 180;
      await poteza(p, Array.from({ length: 21 }, (_, i) => [kc[0] + 5 * i * Math.cos(a120), kc[1] - 5 * i * Math.sin(a120)]), { tip: "touch", id: 21 });
      assert.equal(await poteze(p), 1, "prst iz središča nariše krak");
      assert.deepEqual(await vSvet(".zv-kotomer"), pred, "kotomer se ne premakne");
      await p.locator("[data-prip]").click();
      await pripomocek(p, "kotomer");

      await p.locator("[data-prip]").click();
      await pripomocek(p, "sestilo");
      await p.locator(".zv-sestilo").waitFor({ state: "visible" });
      let [sx, sy] = await vSvet(".zv-sestilo");
      // ročaj k središču: razpon 0,2 cm (najmanj)
      await poteza(p, crta([sx + 120, sy], [sx + 8, sy], 12), { tip: "touch", id: 22 });
      assert.equal((await p.locator(".zv-s-razpon").innerText()).trim(), "0,2 cm");
      [sx, sy] = await vSvet(".zv-sestilo");
      // prst na središču premakne šestilo (razpon ostane)
      await poteza(p, crta([sx, sy], [sx + 60, sy + 100], 12), { tip: "touch", id: 23 });
      const [nx, ny] = await vSvet(".zv-sestilo");
      assert.ok(Math.hypot(nx - sx - 60, ny - sy - 100) < 12, `šestilo premaknjen: ${nx - sx}, ${ny - sy}`);
      assert.equal((await p.locator(".zv-s-razpon").innerText()).trim(), "0,2 cm");
      // Esc zapre okence pripomočkov
      await p.locator("[data-prip]").click();
      await p.keyboard.press("Escape");
      assert.equal(await p.locator("[data-prip]").getAttribute("aria-expanded"), "false");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("pola v zvezku (funkcija 13): vsaka naloga na svoji strani, točkovnik po oddaji", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator("[data-zv-pola]").click();
      await p.locator(".zv-okence select[name=pola]").selectOption("MATURA-MAT-OR-2025-spomladanski");
      await p.waitForFunction(() => {
        const s = document.querySelector(".zv-okence select[name=del]");
        return s && !s.disabled && [...s.options].some((o) => o.value === "2");
      });
      assert.deepEqual(await p.locator(".zv-okence select[name=del] option").allInnerTexts(), ["1. pola (90 min)", "2. pola (90 min)", "Cela pola (180 min)"]);
      // pripomočki izbranega dela, kot na naslovnici pole
      assert.match(await p.locator(".zv-pola-orodja").innerText(), /Računala ne smeš uporabljati/);
      await p.locator(".zv-okence select[name=del]").selectOption("2");
      assert.match(await p.locator(".zv-pola-orodja").innerText(), /računalo/);
      await p.locator(".zv-okence select[name=del]").selectOption("1");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/37-pola-izbira.png` });
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      // 14 nalog 1. pole: 14 strani, prva naloga na prvi strani
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 14, null, { timeout: 60000 });
      const { zvezki } = await p.evaluate(async (sid) => (await fetch(`/api/students/${sid}/zvezek`)).json(), a.sid);
      assert.equal(zvezki.length, 1);
      assert.match(zvezki[0].naslov, /^1\. pola · 2025/, "del najprej (dolga oznaka se v glavi odreže)");
      await p.waitForFunction(async ([sid, zid]) => {
        const s = await (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json();
        return s.strani.length === 14 && s.strani.every((st) => st.vsebina?.predmeti?.length === 1);
      }, [a.sid, zvezki[0].id], { timeout: 30000, polling: 500 });
      const s = await streznik(p, a.sid, zvezki[0].id);
      assert.deepEqual(s.strani.map((st) => st.vsebina.predmeti[0].vnos.split("#")[1]), ["1-A1", "1-A2", "1-A3", "1-A4", "1-A5", "1-A6", "1-A7", "1-A8", "1-B1", "1-B2", "1-B3", "1-B4", "1-B5", "1-B6"]);
      assert.ok(s.strani.every((st) => st.vsebina.predmeti[0].pz === 1 && Number.isInteger(st.vsebina.predmeti[0].zc) && st.predloga === "karo"));
      // prva naloga ni korak zgodovine: Razveljavi je ne odstrani
      assert.equal(await p.locator("[data-razveljavi]").isDisabled(), true);
      // med reševanjem ni namiga in inštruktorja (kot na izpitu)
      assert.equal(await p.locator(".zv-urejevalnik.zv-pola-tece").count(), 1);
      // pred oddajo ni točkovnika, le »Oddaj polo«
      const n = p.locator(".zv-predmet[data-vrsta=naloga]").first();
      await n.locator("[data-n-oddaj]").waitFor({ timeout: 15000 });
      assert.equal(await p.locator("[data-n-tockovnik]").count(), 0);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/38-pola-naloga.png` });
      // preklic oddaje ne spremeni ničesar
      await n.locator("[data-n-oddaj]").click();
      await p.locator(".zv-okence [data-zv-preklici]").click();
      assert.equal(await p.locator("[data-n-tockovnik]").count(), 0);
      // oddaja odklene točkovnik pri vseh nalogah
      await n.locator("[data-n-oddaj]").click();
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator("#toast", { hasText: /Pola je oddana.*Porabljen čas: \d+ min od 90 min/ }).waitFor();
      assert.equal(await p.locator(".zv-pola-tece").count(), 0, "po oddaji sta namig in inštruktor spet na voljo");
      await p.locator(".zv-predmet[data-vrsta=naloga] [data-n-tockovnik]").first().waitFor({ timeout: 15000 });
      await p.waitForFunction(async ([sid, zid]) => {
        const s = await (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json();
        return s.strani.every((st) => st.vsebina.predmeti.every((pr) => pr.pz === 2));
      }, [a.sid, zvezki[0].id], { timeout: 30000, polling: 500 });
      await p.locator(".zv-predmet[data-vrsta=naloga] [data-n-tockovnik]").first().click();
      await p.locator(".zv-okence-tockovnik .zv-n-odg").first().waitFor();
      // vsota cele pole pod vsoto naloge, sproti
      await p.locator(".zv-okence-tockovnik .zv-n-tpola:not([hidden])", { hasText: /Pola skupaj: 0 od \d+ t\./ }).waitFor();
      await p.locator('.zv-okence-tockovnik [data-n-d="1"]').first().click();
      await p.locator(".zv-okence-tockovnik .zv-n-tpola", { hasText: /Pola skupaj: 1 od / }).waitFor();
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("pola v zvezku (funkcija 13): premalo prostih strani – zvezek se ne ustvari, učenec izve, koliko jih rabi", opts, async () => {
  const prej = process.env.EVKLID_ZVEZEK_STRANI;
  process.env.EVKLID_ZVEZEK_STRANI = "10";
  try {
    await withServer(async ({ base, signup }) => {
      const a = await signup(A);
      const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
      try {
        await naJaz(p);
        await p.locator("#me-zvezek").click();
        await p.locator("[data-zv-pola]").click();
        await p.locator(".zv-okence select[name=pola]").selectOption("MATURA-MAT-OR-2025-spomladanski");
        await p.waitForFunction(() => !document.querySelector(".zv-okence select[name=del]")?.disabled);
        await p.locator(".zv-okence button[type=submit]").click();
        await p.locator("#toast", { hasText: "Za to polo potrebuješ 14 strani, prostih imaš 10." }).waitFor();
        const { zvezki } = await p.evaluate(async (sid) => (await fetch(`/api/students/${sid}/zvezek`)).json(), a.sid);
        assert.equal(zvezki.length, 0);
        assert.deepEqual(napake, []);
      } finally {
        await ctx.close();
      }
    });
  } finally {
    if (prej === undefined) delete process.env.EVKLID_ZVEZEK_STRANI;
    else process.env.EVKLID_ZVEZEK_STRANI = prej;
  }
});

test("naloga na strani (ideja 12): izbira pole in naloge, nova stran z nalogo, točkovnik in štetje točk", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator("[data-zv-nov]").click();
      await p.locator(".zv-okence input[name=naslov]").fill("Matura");
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      const zid = (await (await p.evaluate(async (sid) => (await fetch(`/api/students/${sid}/zvezek`)).json(), a.sid)).zvezki[0]).id;

      await p.locator("[data-zv-naloga]").click();
      await p.locator(".zv-okence select[name=pola]").selectOption("MATURA-MAT-OR-2025-spomladanski");
      await p.waitForFunction(() => {
        const s = document.querySelector(".zv-okence select[name=naloga]");
        return s && !s.disabled && [...s.options].some((o) => o.value === "1-A1");
      });
      assert.match(await p.locator(".zv-okence select[name=naloga] option[value='1-A1']").innerText(), /Naloga A1 · 1\. pola – Izraz/);
      await p.locator(".zv-okence select[name=naloga]").selectOption("1-A1");
      await p.locator(".zv-okence button[type=submit]").click();
      const n = p.locator(".zv-predmet[data-vrsta=naloga]");
      await n.locator(".zv-n-naslov").waitFor({ timeout: 15000 });
      assert.equal((await n.locator(".zv-n-naslov").innerText()).trim(), "1. pola · Naloga A1");
      assert.match(await n.locator(".zv-n-vir").innerText(), /Evklidova naloga v slogu: Splošna matura – Matematika/);
      assert.ok((await n.locator(".katex").count()) > 0, "formule so izrisane");
      // nova stran za prvo, naloga na vrhu
      const s0 = await streznik(p, a.sid, zid);
      assert.equal(s0.strani.length, 2);
      const [pr] = s0.strani[1].vsebina.predmeti;
      assert.equal(pr.vrsta, "naloga");
      assert.equal(pr.vnos, "MATURA-MAT-OR-2025-spomladanski#1-A1");
      assert.equal(pr.h % 20, 0);
      const vis = await n.evaluate((el) => el.offsetHeight);
      assert.ok(pr.h >= vis && pr.h <= vis + 40, `višina ${pr.h} za ${vis}`);

      // rešitev pod nalogo s pisalom (poteza pod nalogo ne zadene naloge)
      const [nx, ny] = await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const r = oder.getBoundingClientRect(), e = document.querySelector(".zv-predmet[data-vrsta=naloga]").getBoundingClientRect();
        return [kx + (e.left - r.left) / ks, ky + (e.top - r.top) / ks];
      });
      await poteza(p, crta([nx + 40, ny + pr.h + 40], [nx + 260, ny + pr.h + 30], 24, 3));
      assert.equal(await poteze(p), 1);
      // točkovnik v okencu: odgovor in točkovanje, štetje s + in − (fokus ostane na gumbu)
      await n.locator("[data-n-tockovnik]").click();
      const ok = p.locator(".zv-okence-tockovnik");
      await ok.waitFor();
      assert.match(await ok.innerText(), /Rešitev:[\s\S]*Točkovanje:/);
      assert.equal(await ok.locator("[data-zv-preklici]").count(), 0);
      await ok.locator("[data-n-d='1']").click();
      await ok.locator("[data-n-d='1']").click();
      assert.equal(await ok.locator("[data-n-d='1']").isDisabled(), true, "največ toliko, kot jih da del");
      assert.equal(await p.evaluate(() => document.activeElement?.dataset.nD), "-1", "fokus na drugem gumbu");
      assert.equal((await ok.locator(".zv-n-tvsota").innerText()).trim(), "2 od 2 t.");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/18-naloga-tockovnik.png` });
      await ok.locator("button[type=submit]").click();
      await ok.waitFor({ state: "detached" });
      await p.locator(".zv-predmet[data-vrsta=naloga] .zv-n-vsota").waitFor();
      assert.equal((await p.locator(".zv-predmet[data-vrsta=naloga] .zv-n-vsota").innerText()).trim(), "2 od 2 t.");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/18-naloga.png` });
      // iskanje po zvezku (ideja 15): naloga se najde po besedi iz svojega besedila, ne le po oznaki pole
      const beseda = await p.evaluate(async () => {
        const paper = await (await fetch("/api/exam-papers/ours/MATURA-MAT-OR-2025-spomladanski")).json();
        const tk = paper.tasks.find((x) => `${x.pola ? `${x.pola}-` : ""}${x.section || ""}${x.n}` === "1-A1");
        const besedilo = [tk.intro, ...tk.parts.map((x) => x.text)].filter(Boolean).join(" ").replace(/\$[^$]*\$/g, " ");
        return besedilo.match(/[A-Za-zčšžČŠŽ]{6,}/g).sort((a, b) => b.length - a.length)[0];
      });
      await p.locator("[data-zv-kazalo]").click();
      await p.locator(".zv-okence-kazalo input[name=q]").fill(beseda.toUpperCase());
      await p.locator(".zv-zadetek", { hasText: "Naloga" }).first().waitFor();
      assert.equal(await p.locator(".zv-zadetek").first().getAttribute("data-zv-na-stran"), "1", beseda);
      assert.match(await p.locator(".zv-okence-kazalo [data-zv-stevilo]").textContent(), /^Zadetkov: [1-9]/);
      await p.locator(".zv-okence-kazalo [data-zv-preklici]").click();
      await p.locator(".zv-okence-kazalo").waitFor({ state: "detached" });
      const s1 = await streznik(p, a.sid, zid);
      assert.deepEqual(s1.strani[1].vsebina.predmeti[0].tocke, { "-": 2 });
      // razveljavi vrne točko
      await p.locator("[data-razveljavi]").click();
      await p.waitForFunction(() => document.querySelector(".zv-predmet[data-vrsta=naloga] .zv-n-vsota")?.textContent.trim() === "1 od 2 t.");
      // radirka naloge ne zbriše
      await p.locator("[data-orodje=radirka]").click();
      await poteza(p, crta([nx + 600, ny + 10], [nx + 740, ny + 30], 30, 8));
      await poteza(p, crta([nx + 740, ny + 30], [nx + 600, ny + 10], 30, 8));
      assert.equal(await p.locator(".zv-predmet[data-vrsta=naloga]").count(), 1);
      await p.locator("[data-orodje=pero]").click();

      // dolga naloga s slikami: pomanjšana na višino strani, slike obdržijo <use> in svoje oznake
      await p.locator("[data-zv-naloga]").click();
      await p.locator(".zv-okence select[name=pola]").selectOption("MATURA-BIO-2025-spomladanski");
      await p.waitForFunction(() => [...(document.querySelector(".zv-okence select[name=naloga]")?.options || [])].some((o) => o.value === "2-B6"));
      await p.locator(".zv-okence select[name=naloga]").selectOption("2-B6");
      await p.locator(".zv-okence button[type=submit]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-predmet[data-vrsta=naloga] .zv-n-naslov").length === 2, null, { timeout: 15000 });
      // nova stran z nalogo: »shranjeno« lahko velja še za prejšnji zapis, zato počakaj, da je naloga res na strežniku
      let s2 = await streznik(p, a.sid, zid);
      for (let i = 0; i < 50 && !s2.strani[2]?.vsebina?.predmeti?.length; i++) {
        await p.waitForTimeout(200);
        s2 = await streznik(p, a.sid, zid);
      }
      const velika = s2.strani[2].vsebina.predmeti[0];
      assert.ok(velika.m >= 30 && velika.m < 100 && velika.h <= 1080, JSON.stringify({ m: velika.m, h: velika.h }));
      const mera = await p.evaluate(() => {
        const el = [...document.querySelectorAll(".zv-predmet[data-vrsta=naloga]")].find((e) => e.querySelector(".zv-n-vsebina"));
        const v = el.querySelector(".zv-n-vsebina").getBoundingClientRect(), o = el.getBoundingClientRect();
        return { vsebina: v.height, okvir: o.height, sirina: v.width, okvirW: o.width };
      });
      assert.ok(mera.vsebina <= mera.okvir + 2 && mera.sirina <= mera.okvirW + 2, JSON.stringify(mera));
      const npz = await p.evaluate(async () => {
        const { cistaSlika } = await import("/zvezek/naloga.js");
        const paper = await (await fetch("/api/exam-papers/ours/NPZ6-MAT-2026-redni")).json();
        const tk = paper.tasks.find((x) => x.n === 5);
        const svg = tk.figure || tk.parts.find((x) => x.figure)?.figure;
        const html = cistaSlika(svg);
        return { use: (svg.match(/<use/g) || []).length, ostane: (html.match(/<use/g) || []).length, predpona: /id="zn\d+-/.test(html) };
      });
      assert.ok(npz.use > 0 && npz.ostane === npz.use && npz.predpona, JSON.stringify(npz));
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("fotografija naloge (ideja 13): branje kot v Inštruktorju, pregled prepisa, naloga na vrhu nove strani", opts, async () => {
  const prebrane = [];
  const scanReadTaskFn = async ({ imageBase64, mediaType }) => {
    prebrane.push({ dolzina: imageBase64.length, mediaType });
    // drugo branje: model ni podvojil poševnic v JSON (\frac → U+000C, \beta → U+0008)
    if (prebrane.length === 2) return { text: "Izračunaj $\u000crac{1}{2}+\u0008eta$.", usage: null, model: "test" };
    return { text: "Reši enačbo $2x+3=7$.\r\na) Preizkusi rešitev.\nb) Nariši premico $y=2x+3$.", figure: true, more: true, tasks: 2, usage: null, model: "test" };
  };
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator("[data-zv-nov]").click();
      await p.locator(".zv-okence input[name=naslov]").fill("Iz učbenika");
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      const zid = (await (await p.evaluate(async (sid) => (await fetch(`/api/students/${sid}/zvezek`)).json(), a.sid)).zvezki[0]).id;
      const slika = await p.screenshot({ type: "png" });
      const [izbira] = await Promise.all([p.waitForEvent("filechooser"), p.locator("[data-zv-foto]").click()]);
      await izbira.setFiles({ name: "naloga.png", mimeType: "image/png", buffer: slika });
      // pregled prepisa pred lepljenjem
      const okno = p.locator(".zv-okence");
      await okno.locator(".zv-foto-predogled .katex").first().waitFor({ timeout: 15000 });
      assert.match(await okno.innerText(), /Je naloga prav prebrana\?[\s\S]*Reši enačbo[\s\S]*a\) Preizkusi rešitev\.[\s\S]*več nalog/);
      assert.equal(prebrane.length, 1);
      assert.equal(prebrane[0].mediaType, "image/jpeg", "fotografija gre kot pomanjšan JPEG");
      await okno.locator("button[type=submit]").click();
      const n = p.locator(".zv-predmet[data-vrsta=foto]");
      await n.locator(".katex").first().waitFor({ timeout: 15000 });
      assert.match(await n.innerText(), /Naloga s fotografije[\s\S]*Prepisal Evklid[\s\S]*Nariši jo pod nalogo/);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/19-foto.png` });
      const s = await streznik(p, a.sid, zid);
      assert.equal(s.strani.length, 2);
      const [f] = s.strani[1].vsebina.predmeti;
      assert.equal(f.vrsta, "foto");
      assert.equal(f.besedilo, "Reši enačbo $2x+3=7$.\na) Preizkusi rešitev.\nb) Nariši premico $y=2x+3$.");
      assert.equal(f.sl, 1);
      assert.equal(f.vnos, "Reši enačbo 2x+3=7. a) Preizkusi rešitev. b) Nariši premico y=2x+3.");
      // prepis s krmilnimi znaki: ukaza se vrneta, stran se shrani
      const [izbira2] = await Promise.all([p.waitForEvent("filechooser"), p.locator("[data-zv-foto]").click()]);
      await izbira2.setFiles({ name: "naloga.png", mimeType: "image/png", buffer: slika });
      await okno.locator(".zv-foto-predogled .katex").first().waitFor({ timeout: 15000 });
      await okno.locator("button[type=submit]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 3);
      const s2 = await streznik(p, a.sid, zid);
      assert.equal(s2.strani[2].vsebina.predmeti[0]?.besedilo, "Izračunaj $\\frac{1}{2}+\\beta$.");
      // preklic v pregledu ne doda strani
      const [izbira3] = await Promise.all([p.waitForEvent("filechooser"), p.locator("[data-zv-foto]").click()]);
      await izbira3.setFiles({ name: "naloga.png", mimeType: "image/png", buffer: slika });
      await okno.locator("[data-zv-preklici]").click();
      await okno.waitFor({ state: "detached" });
      assert.equal(prebrane.length, 3, "vsaka fotografija je eno branje");
      assert.equal(await p.locator(".zv-slicica").count(), 3);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  }, { scanReadTaskFn });
});

// Nastavitve zvezka (ideja 18, j 5. 12. 2026): pisanje s pisalom, s prstom ali samodejno
const pisanje = {
  // odpre okence, vrne [izbrano, besedilo »Zdaj …«] in ga zapre (Prekliči)
  async preberi(p) {
    await p.locator("[data-nastavitve]").click();
    const d = p.locator("dialog.zv-okence");
    await d.waitFor();
    const r = [await d.locator("input[name=pisanje]:checked").getAttribute("value"), await d.locator("[data-zv-pisanje-zdaj]").innerText()];
    await d.locator("[data-zv-preklici]").click();
    await d.waitFor({ state: "detached" });
    return r;
  },
  async izberi(p, v) {
    await p.locator("[data-nastavitve]").click();
    const d = p.locator("dialog.zv-okence");
    await d.locator(`input[name=pisanje][value="${v}"]`).check();
    await d.locator('button[type="submit"]').click();
    await d.waitFor({ state: "detached" });
  },
};

test("samo pisalo (ideja 18): v nastavitvah zvezka; prst ne piše ampak premika stran, izbira ostane na napravi, »S prstom« vrne pisanje s prstom", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Pisalo" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const kamera = () => p.evaluate(() => document.querySelector(".zv-oder").dataset.kamera);
    const vZvezek = async () => {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
    };
    try {
      await vZvezek();
      assert.deepEqual(await pisanje.preberi(p), ["", SL["zv.write.nowFinger"]], "privzeto samodejno, brez pisala piše prst");
      await poteza(p, crta([120, 200], [400, 260], 20, 5), { tip: "touch", id: 3 });
      assert.equal(await poteze(p), 1);
      await p.locator("[data-nastavitve]").click();
      await p.locator('dialog.zv-okence input[name=pisanje][value="samo"]').check();
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/23-nastavitve-pisanje.png` });
      await p.locator('dialog.zv-okence button[type="submit"]').click();
      await p.locator("#toast", { hasText: "prst in dlan ne pišeta" }).waitFor();
      assert.deepEqual(await pisanje.preberi(p), ["samo", SL["zv.write.nowPen"]]);
      const prej = await kamera();
      await poteza(p, crta([300, 700], [300, 400], 20), { tip: "touch", id: 4 });
      assert.equal(await poteze(p), 1, "prst ne piše");
      assert.notEqual(await kamera(), prej, "prst premakne stran");
      await poteza(p, crta([120, 300], [400, 360], 20, 5), { tip: "pen", id: 5 });
      assert.equal(await poteze(p), 2, "pisalo piše");
      // izbira ostane po ponovnem odprtju
      await p.reload();
      await vZvezek();
      assert.equal((await pisanje.preberi(p))[0], "samo");
      await poteza(p, crta([120, 450], [400, 500], 20, 5), { tip: "touch", id: 6 });
      assert.equal(await poteze(p), 2);
      // »S prstom ali s pisalom«: prst piše, tudi ko je naprava že videla pisalo
      await pisanje.izberi(p, "prst");
      await poteza(p, crta([120, 550], [400, 600], 20, 5), { tip: "touch", id: 7 });
      assert.equal(await poteze(p), 3, "prst spet piše");
      await poteza(p, crta([120, 650], [400, 700], 20, 5), { tip: "pen", id: 8 });
      assert.deepEqual(await pisanje.preberi(p), ["prst", SL["zv.write.nowFinger"]], "pisalo izbire ne povozi");
      await p.waitForTimeout(1600); // prst tik ob pisalu (1,5 s) je dlan
      await poteza(p, crta([120, 750], [400, 800], 20, 5), { tip: "touch", id: 9 });
      assert.equal(await poteze(p), 5);
      // nazaj na samodejno: naprava je pisalo že videla, zato prst ne piše
      await pisanje.izberi(p, "");
      await p.locator("#toast", { hasText: SL["zv.write.autoPen"] }).waitFor();
      await poteza(p, crta([120, 850], [400, 900], 20, 5), { tip: "touch", id: 10 });
      assert.equal(await poteze(p), 5);
      assert.equal(await p.evaluate(() => localStorage.getItem("evklid.pisalo.nacin")), null, "samodejno ne shrani izbire");
      // Prekliči ne spremeni ničesar
      await p.locator("[data-nastavitve]").click();
      await p.locator('dialog.zv-okence input[name=pisanje][value="prst"]').check();
      await p.locator("dialog.zv-okence [data-zv-preklici]").click();
      await p.locator("dialog.zv-okence").waitFor({ state: "detached" });
      assert.equal((await pisanje.preberi(p))[0], "");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("samo pisalo: brez izbire se vklopi samodejno, ko naprava zazna pisalo; računalnik z miško nastavitev pisanja nima", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Samodejno" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      assert.equal((await pisanje.preberi(p))[1], SL["zv.write.nowFinger"]);
      // »Samodejno« izbrano še pred pisalom: prst piše
      await pisanje.izberi(p, "prst");
      await pisanje.izberi(p, "");
      await p.locator("#toast", { hasText: SL["zv.write.autoFinger"] }).waitFor();
      await poteza(p, crta([120, 300], [400, 360], 20, 5), { tip: "pen", id: 5 });
      assert.deepEqual(await pisanje.preberi(p), ["", SL["zv.write.nowPen"]]);
      // dlan na strani pred pisalom: pisalo vseeno piše (ne gre v kretnjo dlani)
      await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        const r = oder.getBoundingClientRect();
        oder.dispatchEvent(new PointerEvent("pointerdown", { bubbles: true, cancelable: true, pointerId: 40, pointerType: "touch", isPrimary: true, clientX: r.left + 500, clientY: r.top + 800, buttons: 1 }));
      });
      await poteza(p, crta([120, 420], [400, 470], 20, 5), { tip: "pen", id: 41 });
      await p.evaluate(() => document.querySelector(".zv-oder").dispatchEvent(new PointerEvent("pointerup", { bubbles: true, pointerId: 40, pointerType: "touch" })));
      assert.equal(await poteze(p), 2, "pisalo ob dlani piše");
      // vrstica orodij gre v zaslon tudi pri 640–820 px (iPad Split View, telefon ležeče, iPad pokončno)
      for (const w of [640, 678, 700, 739, 740, 760, 799, 800, 820]) {
        await p.setViewportSize({ width: w, height: 900 });
        const o = await p.evaluate(() => {
          const el = document.querySelector(".zv-orodja");
          return [el.scrollWidth, el.clientWidth];
        });
        assert.ok(o[0] <= o[1] + 1, `${w} px: orodja ${o[0]} > ${o[1]}`);
      }
      // telefon: gumb nastavitev je v okencu »Slog«; okence nastavitev se odpre, »Slog« se zapre
      await p.setViewportSize({ width: 390, height: 844 });
      await p.locator("[data-slog]").click();
      await p.locator("[data-nastavitve]").click();
      await p.locator("dialog.zv-okence").waitFor();
      assert.equal(await p.locator(".zv-orodja.zv-slog-odprt").count(), 0);
      const vrstice = await p.locator("dialog.zv-okence .zv-izbira").evaluateAll((els) => els.map((e) => e.getBoundingClientRect().height));
      assert.equal(vrstice.length, 3);
      assert.ok(vrstice.every((h) => h >= 44), `vrstice ${vrstice}`);
      await p.locator("dialog.zv-okence [data-zv-preklici]").click();
      await p.locator("dialog.zv-okence").waitFor({ state: "detached" });
      assert.equal(await p.evaluate(() => document.activeElement?.hasAttribute("data-slog")), true, "fokus nazaj na »Slog«");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
    // računalnik z miško: gumba ni
    const pc = await odpri(base, a, { viewport: { width: 1280, height: 900 } });
    try {
      await naJaz(pc.p);
      await pc.p.locator("#me-zvezek").click();
      await pc.p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await pc.p.locator(".zv-urejevalnik .zv-oder").waitFor();
      assert.equal(await pc.p.locator("[data-nastavitve]").count(), 0);
    } finally {
      await pc.ctx.close();
    }
  });
});

test("posnetek pisanja (ideja 20): stran se predvaja potezo za potezo, ustavi, znova, hitrost; tudi samo za branje", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Posnetek" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    // črnilo na platnu posnetka (modri piksli), po želji le v pasu strani y0–y1
    const crnilo = (y0 = 0, y1 = 1120) =>
      p.evaluate(
        ([y0, y1]) => {
          const cv = document.querySelector(".zv-posnetek-platno");
          const k = cv.height / 1120;
          const d = cv.getContext("2d").getImageData(0, Math.floor(y0 * k), cv.width, Math.ceil((y1 - y0) * k)).data;
          let n = 0;
          for (let i = 0; i < d.length; i += 4) if (d[i + 2] > 100 && d[i] < 80 && d[i + 1] < 100) n++;
          return n;
        },
        [y0, y1],
      );
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      await p.locator("[data-zv-posnetek]").click();
      await p.locator("#toast", { hasText: "še ni pisanja" }).waitFor();
      for (let k = 0; k < 4; k++) await poteza(p, crta([100, 150 + 120 * k], [600, 200 + 120 * k], 60, 6), { tip: "pen", id: 20 + k });
      // označevalnik čez prvo črto (pozneje): na strani je pod črnilom, v posnetku tudi
      await p.locator('[data-orodje="oznacevalec"]').click();
      await poteza(p, crta([100, 150], [600, 200], 30), { tip: "pen", id: 30 });
      await p.locator('[data-orodje="pero"]').click();
      await streznik(p, a.sid, z.id);
      await p.locator("[data-zv-posnetek]").click();
      await p.locator(".zv-okence-posnetek canvas").waitFor();
      assert.equal(await p.locator('[data-pn-hitrost][aria-pressed="true"]').textContent(), "1×");
      // zmanjšano gibanje (ta preizkus): posnetek se ne začne sam
      await p.waitForTimeout(150);
      assert.equal(await p.locator("[data-pn-igraj]").getAttribute("aria-label"), "Predvajaj");
      assert.equal(await crnilo(), 0, "prazna stran pred predvajanjem");
      await p.locator("[data-pn-igraj]").click();
      await p.waitForFunction(() => document.querySelector("[data-pn-igraj]")?.classList.contains("zv-pn-igra"));
      await p.waitForTimeout(500);
      await p.locator("[data-pn-igraj]").click(); // ustavi
      const delno = await crnilo();
      await p.waitForTimeout(400);
      assert.equal(await crnilo(), delno, "ustavljeno se ne riše naprej");
      assert.ok(delno > 0, "nekaj je že narisano");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/25-posnetek.png` });
      await p.locator('[data-pn-hitrost="16"]').click();
      await p.locator("[data-pn-igraj]").click();
      await p.waitForFunction(() => document.querySelector(".zv-okence-posnetek")?.dataset.konec === "1", null, { timeout: 15000 });
      const vse = await crnilo();
      assert.ok(vse > delno * 1.5, `${vse} > ${delno}`);
      assert.ok((await crnilo(130, 220)) > 50, "črnilo prve črte je nad označevalnikom (kot na strani)");
      assert.equal(await p.locator("[data-pn-igraj]").getAttribute("aria-label"), "Znova");
      await p.locator('[data-pn-hitrost="1"]').click();
      await p.locator("[data-pn-znova]").click();
      await p.locator("[data-pn-igraj]").click(); // ustavi takoj
      assert.ok((await crnilo()) < vse, "znova od začetka");
      await p.locator("[data-pn-konec]").click();
      assert.equal(await crnilo(), vse, "do konca: cela stran");
      assert.equal(await p.locator("[data-pn-igraj]").getAttribute("aria-label"), "Znova");
      await p.keyboard.press("Escape");
      await p.locator(".zv-okence-posnetek").waitFor({ state: "detached" });
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
    // računalnik z miško (samo branje, brez zmanjšanega gibanja): posnetek se začne sam
    const pc = await odpri(base, a, { viewport: { width: 1280, height: 900 }, reducedMotion: "no-preference" });
    try {
      await naJaz(pc.p);
      await pc.p.locator("#me-zvezek").click();
      await pc.p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await pc.p.locator(".zv-urejevalnik .zv-oder").waitFor();
      await pc.p.locator("[data-zv-posnetek]").click();
      await pc.p.waitForFunction(() => document.querySelector(".zv-okence-posnetek")?.dataset.konec === "1", null, { timeout: 30000 });
      assert.deepEqual(pc.napake, []);
    } finally {
      await pc.ctx.close();
    }
    // telefon pokonci in ležeče, nizek računalniški zaslon: okence brez drsenja, gumbi in Zapri vidni
    for (const viewport of [{ width: 740, height: 360 }, { width: 360, height: 640 }, { width: 1280, height: 700 }]) {
      const m = viewport.width < 1000 ? { isMobile: true, hasTouch: true } : {};
      const x = await odpri(base, a, { viewport, ...m });
      try {
        await naJaz(x.p);
        await x.p.locator("#me-zvezek").click();
        await x.p.locator(`[data-zv-odpri="${z.id}"]`).click();
        await x.p.locator(".zv-urejevalnik .zv-oder").waitFor();
        await x.p.locator("[data-zv-posnetek]").click();
        await x.p.locator(".zv-okence-posnetek canvas").waitFor();
        const preveri = async (vp) => {
          const r = await x.p.evaluate(() => {
            const d = document.querySelector(".zv-okence-posnetek");
            const dno = (s) => d.querySelector(s).getBoundingClientRect().bottom;
            const cv = d.querySelector("canvas").getBoundingClientRect();
            return { drsi: d.scrollHeight - d.clientHeight, igraj: dno("[data-pn-igraj]"), hitrost: dno('[data-pn-hitrost="16"]'), zapri: dno(".zv-okence-gumbi .primary"), razmerje: cv.height / cv.width, sirina: cv.width };
          });
          const ime = `${vp.width}×${vp.height}`;
          assert.ok(r.drsi <= 1, `${ime}: okence ne drsi (${r.drsi})`);
          for (const k of ["igraj", "hitrost", "zapri"]) assert.ok(r[k] <= vp.height, `${ime}: ${k} viden (${r[k]})`);
          assert.ok(Math.abs(r.razmerje - 1.4) < 0.02, `${ime}: razmerje strani ${r.razmerje}`);
          assert.ok(r.sirina >= 120, `${ime}: platno ${r.sirina}`);
        };
        await preveri(viewport);
        if (process.env.ZVEZEK_POSNETKI && viewport.height === 360) await x.p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/25-posnetek-lezece.png` });
        // obrat zaslona med odprtim posnetkom: platno se prilagodi
        if (viewport.width === 360) {
          await x.p.setViewportSize({ width: 640, height: 360 });
          await x.p.waitForTimeout(100);
          await preveri({ width: 640, height: 360 });
        }
        assert.deepEqual(x.napake, []);
      } finally {
        await x.ctx.close();
      }
    }
  });
});

test("način E-papir: črno-belo črnilo in temnejši kvadratki, gumb ostane na napravi, posnetek le cele poteze, ob zaprtju zvezka izklopljen", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "E-papir" } })).body.zvezek;
    // 10,3-palčni e-bralnik (Boox Note Air): 702 × 936 točk
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 702, height: 936 }, isMobile: true, hasTouch: true });
    const gumb = () => p.locator("[data-epapir]");
    // pri 702 px sta barva, debelina in E-papir v okencu za gumbom »Slog« (klik na E-papir okence zapre)
    const preklopi = async () => {
      await p.locator("[data-slog]").click();
      // okence se odpre tik pod vrstico orodij in je v zaslonu (pri 640–739 px ga vrstica prej ni držala)
      const [vrsta, gb] = await p.evaluate(() => [document.querySelector(".zv-orodja").getBoundingClientRect().bottom, document.querySelector("[data-epapir]").getBoundingClientRect().toJSON()]);
      assert.ok(gb.top > vrsta && gb.bottom <= 936 && gb.right <= 702, `E-papir v okencu ${JSON.stringify(gb)}`);
      await gumb().click();
      assert.equal(await p.locator(".zv-slog").isVisible(), false);
    };
    // barva prve plasti platna v točki strani (x, y)
    const barva = (x, y) =>
      p.evaluate(
        ([x, y]) => {
          const oder = document.querySelector(".zv-oder");
          const cv = oder.querySelector("canvas");
          const r = cv.getBoundingClientRect();
          const or = oder.getBoundingClientRect();
          const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
          const k = cv.width / r.width;
          const px = Math.round((or.left - r.left + (x - kx) * ks) * k), py = Math.round((or.top - r.top + (y - ky) * ks) * k);
          return [...cv.getContext("2d").getImageData(px, py, 1, 1).data.slice(0, 3)];
        },
        [x, y],
      );
    const vZvezek = async () => {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
    };
    try {
      await vZvezek();
      assert.equal(await gumb().getAttribute("aria-pressed"), "false", "brez izbire je zvezek barven");
      await poteza(p, crta([100, 300], [500, 300], 40), { tip: "pen", id: 3 });
      const modra = await barva(300, 300);
      assert.ok(modra[2] > modra[0] + 40, `modro črnilo ${modra}`);
      await preklopi();
      assert.equal(await gumb().getAttribute("aria-pressed"), "true");
      await p.locator("#toast", { hasText: "črno-belo" }).waitFor();
      assert.equal(await p.evaluate(() => document.body.classList.contains("zv-epapir")), true);
      // kopija za tisk in PDF (tisk.js, .zv-tisk pod body) ostane barvna; sivine le na zaslonu urejevalnika
      assert.deepEqual(
        await p.evaluate(() => {
          const t = document.createElement("div");
          t.className = "zv-tisk";
          t.innerHTML = '<div class="zv-predmet"></div>';
          document.body.append(t);
          const u = document.createElement("div");
          u.className = "zv-predmet";
          document.querySelector(".zv-urejevalnik").append(u);
          const f = [getComputedStyle(t.firstChild).filter, getComputedStyle(u).filter === "none" ? "none" : "sivine"];
          t.remove();
          u.remove();
          return f;
        }),
        ["none", "sivine"],
      );
      const crna = await barva(300, 300);
      assert.ok(Math.max(...crna) < 60, `črno črnilo ${crna}`);
      // kvadratek (x = 200) temnejši kot prej, list bel
      let mreza = [255, 255, 255];
      for (let x = 198; x <= 202; x += 0.25) {
        const b = await barva(x, 410);
        if (b[0] < mreza[0]) mreza = b;
      }
      assert.ok(Math.max(...mreza) < 190 && Math.abs(mreza[0] - mreza[2]) < 8, `siva mreža ${mreza}`);
      assert.deepEqual(await barva(210, 410), [255, 255, 255]);
      // gumbi brez senc, izbran gumb črn
      assert.equal(await p.locator('[data-orodje="pero"]').evaluate((b) => getComputedStyle(b).backgroundColor), "rgb(0, 0, 0)");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/27-epapir.png` });
      // posnetek pisanja: le cele poteze (brez delnih slik)
      await p.locator("[data-zv-posnetek]").click();
      await p.locator(".zv-okence-posnetek canvas").waitFor();
      assert.equal(await p.locator(".zv-okence-posnetek").evaluate((d) => getComputedStyle(d).boxShadow), "none");
      await p.locator(".zv-okence-posnetek .primary").click();
      // izbira ostane na napravi
      await p.reload();
      await vZvezek();
      assert.equal(await gumb().getAttribute("aria-pressed"), "true");
      assert.ok(Math.max(...(await barva(300, 300))) < 60);
      // izklop: spet modro
      await preklopi();
      assert.equal(await p.evaluate(() => document.body.classList.contains("zv-epapir")), false);
      const spet = await barva(300, 300);
      assert.ok(spet[2] > spet[0] + 40, `spet modro ${spet}`);
      // ob zaprtju zvezka ostane aplikacija kot prej
      await preklopi();
      await p.locator(".zv-glava .back").click();
      await p.waitForFunction(() => !document.querySelector(".zv-urejevalnik"));
      assert.equal(await p.evaluate(() => document.body.classList.contains("zv-epapir")), false);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("laso ureja izbrano (funkcija 1): premakni, povečaj, pobarvaj, kopiraj in prilepi, izreži, izbriši; vse razveljavljivo", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Laso" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    // okvir potez strani 1 na strežniku (po shranjevanju), ko izpolni pogoj
    const naStrezniku = async (pogoj, opis) => {
      let zadnje = null;
      for (let k = 0; k < 60; k++) {
        const s = await p.evaluate(async ([sid, zid]) => (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json(), [a.sid, z.id]);
        zadnje = s.strani[0].vsebina.poteze.map((q) => {
          const pts = izZapisa(q).pts;
          return { b: q.b, x0: Math.min(...pts.map((t) => t[0])), y0: Math.min(...pts.map((t) => t[1])), x1: Math.max(...pts.map((t) => t[0])), y1: Math.max(...pts.map((t) => t[1])) };
        });
        if (pogoj(zadnje)) return zadnje;
        await p.waitForTimeout(250);
      }
      assert.fail(`${opis}: ${JSON.stringify(zadnje)}`);
    };
    const okence = () => p.locator(".zv-izbor-okence");
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      await poteza(p, crta([100, 300], [300, 300], 30, 3), { id: 2 });
      await poteza(p, crta([100, 330], [300, 330], 30, 3), { id: 3 });
      assert.equal(await poteze(p), 2);
      await naStrezniku((q) => q.length === 2, "dve potezi");
      // laso okoli obeh: okence z vrsto za urejanje
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[80, 280], [340, 280], [340, 350], [80, 350], [80, 282]], { id: 4 });
      await okence().waitFor();
      assert.equal(await p.locator(".zv-izbor-uredi").isVisible(), true);
      assert.equal(await p.locator(".zv-izbor-prilepi").isVisible(), false);
      // premik: vlek znotraj okvirja za 200 točk navzdol (okence se med vlekom skrije in vrne)
      await poteza(p, crta([200, 315], [200, 515], 20), { id: 5 });
      await okence().waitFor();
      let q = await naStrezniku((q) => q.length === 2 && q[0].y0 > 450, "premik");
      assert.ok(Math.abs(q[0].y0 - 497) < 4 && Math.abs(q[0].x0 - 100) < 4, `premaknjeno ${JSON.stringify(q[0])}`);
      // razveljavi vrne na staro mesto, ponovi spet premakne
      await p.locator("[data-razveljavi]").click();
      await naStrezniku((q) => q[0].y0 < 350, "razveljavi premik");
      await p.locator("[data-ponovi]").click();
      await naStrezniku((q) => q[0].y0 > 450, "ponovi premik");
      // znova izberi (razveljavi izbor počisti) in povečaj z ročajem (spodnji desni kot) za 2
      await poteza(p, [[80, 480], [340, 480], [340, 550], [80, 550], [80, 482]], { id: 6 });
      await okence().waitFor();
      q = await naStrezniku(() => true, "");
      const b = { x0: Math.min(q[0].x0, q[1].x0), y0: Math.min(q[0].y0, q[1].y0), x1: Math.max(q[0].x1, q[1].x1), y1: Math.max(q[0].y1, q[1].y1) };
      // okvir izbora ima še polmer črte (polmer(…, 1)); ročaj je ROB_IZBORA zunaj
      const pr = polmer({ o: "pero", d: 0 }, 1);
      const r = [b.x1 + pr + ROB_IZBORA, b.y1 + pr + ROB_IZBORA];
      const w = b.x1 - b.x0 + 2 * pr, h = b.y1 - b.y0 + 2 * pr;
      await poteza(p, crta(r, [r[0] + w, r[1] + h], 20), { id: 7 });
      q = await naStrezniku((q) => q[0].x1 - q[0].x0 > 300, "povečava");
      assert.ok(Math.abs(q[0].x1 - q[0].x0 - 2 * (b.x1 - b.x0)) < 12, `dvakrat širše ${JSON.stringify(q)}`);
      assert.ok(Math.abs(q[0].x0 - b.x0) < 3 && Math.abs(q[0].y0 - b.y0) < 3, "levi zgornji kot ostane");
      // pobarvaj rdeče (izbor ostane)
      await p.locator('[data-barva-izbora="rdeca"]').click();
      await naStrezniku((q) => q.every((s) => s.b === "rdeca"), "rdeča");
      assert.equal(await okence().isVisible(), true, "izbor ostane po barvanju");
      // razveljavi barvo (zamenjani potezi na istem mestu), ponovi
      await p.locator("[data-razveljavi]").click();
      await naStrezniku((q) => q.every((s) => s.b === "modra") && q[0].x1 - q[0].x0 > 300, "razveljavi barvo");
      await p.locator("[data-ponovi]").click();
      await naStrezniku((q) => q.every((s) => s.b === "rdeca"), "ponovi barvo");
      await poteza(p, [[60, 470], [780, 470], [780, 760], [60, 760], [60, 472]], { id: 10 });
      await okence().waitFor();
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/28-laso-uredi.png` });
      // kopiraj, dotik z lasom na prazno mesto pokaže le »Prilepi«
      await p.locator('[data-uredi="kopiraj"]').click();
      await p.locator("#toast", { hasText: SL["zv.sel.copied"] }).waitFor();
      // »Prilepi« izgine ob menjavi orodja in ob novi potezi
      await poteza(p, [[150, 900], [150.5, 900.5]], { id: 8, pauza: 0 });
      await p.locator(".zv-izbor-prilepi").waitFor();
      await p.locator('[data-orodje="pero"]').click();
      assert.equal(await okence().isVisible(), false, "menjava orodja skrije »Prilepi«");
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[150, 900], [150.5, 900.5]], { id: 8, pauza: 0 });
      await p.locator(".zv-izbor-prilepi").waitFor();
      assert.equal(await p.locator(".zv-izbor-uredi").isVisible(), false);
      await p.locator(".zv-izbor-prilepi").click();
      q = await naStrezniku((q) => q.length === 4, "prilepljeno");
      assert.ok(Math.abs(q[2].y0 - 900) < 6 || Math.abs(q[3].y0 - 900) < 6, `prilepljeno na dotik ${JSON.stringify(q.slice(2))}`);
      // prilepljeno je izbrano: tipka Delete ga izbriše
      await okence().waitFor();
      await p.keyboard.press("Delete");
      await naStrezniku((q) => q.length === 2, "Delete");
      // izreži prvotni dve, Ctrl+V ju prilepi nazaj (zamaknjeno), razveljavi ju odstrani
      await poteza(p, [[60, 470], [780, 470], [780, 760], [60, 760], [60, 472]], { id: 9 });
      await okence().waitFor();
      await p.locator('[data-uredi="izrezi"]').click();
      await naStrezniku((q) => q.length === 0, "izreži");
      await p.keyboard.press("Control+v");
      await naStrezniku((q) => q.length === 2, "Ctrl+V");
      await p.locator("[data-razveljavi]").click();
      await naStrezniku((q) => q.length === 0, "razveljavi lepljenje");
      await p.locator("[data-razveljavi]").click();
      await naStrezniku((q) => q.length === 2 && q.every((s) => s.b === "rdeca"), "razveljavi izrez");
      // Ctrl+C in Backspace; pero znotraj izbora piše (ne premakne)
      await poteza(p, [[60, 470], [780, 470], [780, 760], [60, 760], [60, 472]], { id: 11 });
      await okence().waitFor();
      await p.keyboard.press("Control+c");
      await p.locator("#toast", { hasText: SL["zv.sel.copied"] }).waitFor();
      await p.locator('[data-orodje="pero"]').click();
      assert.equal(await okence().isVisible(), false, "pero: izbor izgine");
      await poteza(p, crta([150, 520], [250, 540], 10), { id: 12 });
      q = await naStrezniku((q) => q.length === 3, "pero piše v izboru");
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[60, 470], [780, 470], [780, 760], [60, 760], [60, 472]], { id: 13 });
      await okence().waitFor();
      await p.keyboard.press("Backspace");
      await naStrezniku((q) => q.length === 0, "Backspace");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("laso na telefonu s prstom (funkcija 1): izbor, premik s prstom, okence v zaslonu, »Prilepi« izgine ob novi potezi", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Telefon" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 360, height: 740 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      await poteza(p, crta([100, 200], [300, 200], 30, 3), { tip: "touch", id: 2 });
      assert.equal(await poteze(p), 1);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[60, 150], [360, 150], [360, 260], [60, 260], [60, 152]], { tip: "touch", id: 3 });
      const okence = p.locator(".zv-izbor-okence");
      await okence.waitFor();
      // okence (z vrsto za urejanje) je v zaslonu, gumbi vsaj 44 točk
      const o = await okence.evaluate((el) => {
        const r = el.getBoundingClientRect();
        const gumbi = [...el.querySelectorAll(".zv-izbor-uredi button")].map((b) => b.getBoundingClientRect());
        const lx = el.querySelector('[data-namen="latex"]').getBoundingClientRect();
        return { l: r.left, d: r.right, h: r.height, g: gumbi.map((b) => b.width), desno: Math.max(...gumbi.map((b) => b.right)), lx: { w: lx.width, d: lx.right } };
      });
      console.log("# okence laso 360 px: višina", Math.round(o.h));
      assert.ok(o.h <= 251, `okence laso ni višje kot pred funkcijama 22 in 23 (manjše je boljše): ${o.h}`);
      assert.ok(o.l >= 0 && o.d <= 360 && o.desno <= o.d, JSON.stringify(o));
      // Pretvori ali kopiraj (funkciji 22 in 31): na telefonu le ikona (ime ostane za bralnik), okence ne zraste
      assert.ok(o.lx.w <= 48 && o.lx.d <= o.d, JSON.stringify(o));
      assert.equal(await p.getByRole("button", { name: "Pretvori ali kopiraj" }).count(), 1);
      // Označi (funkcija 23): prav tako le ikona
      assert.ok((await p.locator(".zv-izbor-okence [data-oznaci]").evaluate((b) => b.getBoundingClientRect().width)) <= 48);
      assert.equal(await p.getByRole("button", { name: "Označi" }).count(), 1);
      // tri barve, polnilo (funkcija 21), uredi diagram (ideja 43), kopiraj, izreži, shrani kot element (funkcija 28), izbriši
      assert.ok(o.g.length === 9 && o.g.every((w) => w >= 44), JSON.stringify(o.g));
      // prst v potezah premakne (tudi blizu desnega kota, ki je ročaj le zunaj potez)
      const y = async () => p.evaluate(() => document.querySelector(".zv-izbor-okence").getBoundingClientRect().y);
      const prej = await y();
      await poteza(p, crta([290, 200], [290, 400], 16), { tip: "touch", id: 4 });
      await okence.waitFor();
      assert.ok((await y()) - prej > 40, "premaknjeno navzdol");
      assert.equal(await poteze(p), 1);
      // kopiraj, »Prilepi« na prazno mesto, nova poteza ga skrije
      await p.locator('[data-uredi="kopiraj"]').click();
      await poteza(p, [[150, 700], [150.5, 700.5]], { tip: "touch", id: 5, pauza: 0 });
      await p.locator(".zv-izbor-prilepi").waitFor();
      await poteza(p, [[60, 800], [200, 800], [200, 900], [60, 900], [60, 802]], { tip: "touch", id: 6 });
      assert.equal(await okence.isVisible(), false, "nova poteza lasa skrije »Prilepi«");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("radirka (funkcija 2): briše le del poteze, tri velikosti, izbira ostane na napravi; privzeto cele poteze", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Radirka" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const vZvezek = async () => {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
    };
    try {
      await vZvezek();
      await poteza(p, crta([100, 300], [500, 300], 40), { id: 2 });
      await poteza(p, crta([100, 400], [500, 400], 40), { id: 3 });
      await poteza(p, crta([100, 600], [500, 600], 40), { id: 30 });
      assert.equal(await poteze(p), 3);
      // pero: možnosti radirke skrite; radirka: namesto debeline velikost in »le del«
      assert.equal(await p.locator(".zv-radirka-moznosti").isVisible(), false);
      await p.locator('[data-orodje="radirka"]').click();
      assert.equal(await p.locator(".zv-radirka-moznosti").isVisible(), true);
      assert.equal(await p.locator(".zv-debeline").isVisible(), false);
      assert.equal(await p.locator('[data-radirka-v="1"]').getAttribute("aria-pressed"), "true", "privzeto srednja");
      assert.equal(await p.locator("[data-radirka-del]").getAttribute("aria-pressed"), "false", "privzeto cele poteze");
      // cele poteze: navpičen poteg čez sredino zgornje črte jo zbriše vso
      await poteza(p, crta([300, 280], [300, 320], 8), { id: 4 });
      assert.equal(await poteze(p), 2);
      await p.locator("[data-razveljavi]").click();
      assert.equal(await poteze(p), 3);
      // le del poteze, velika radirka: čez obe črti (hitro, z dvema točkama) ostanejo štirje kosi
      await p.locator("[data-radirka-del]").click();
      await p.locator('[data-radirka-v="2"]').click();
      await poteza(p, [[300, 250], [300, 450]], { id: 5 });
      assert.equal(await poteze(p), 5, "vsaka črta v dveh kosih");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/29-radirka-del.png` });
      const prej = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze;
      // razveljavi vrne celi črti, ponovi spet kose na istem mestu v vrstnem redu (tretja črta ostane zgoraj)
      await p.locator("[data-razveljavi]").click();
      assert.equal(await poteze(p), 3);
      await p.locator("[data-ponovi]").click();
      assert.equal(await poteze(p), 5);
      // shranjeno: kosi na strežniku, levi konča pred radirko
      const s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani[0].vsebina.poteze, prej, "ponovi: isti kosi v istem vrstnem redu");
      const xs = s.strani[0].vsebina.poteze.map((q) => izZapisa(q).pts.map((t) => t[0]));
      assert.equal(xs.length, 5);
      assert.ok(xs.some((x) => Math.max(...x) < 290) && xs.some((x) => Math.min(...x) > 310), JSON.stringify(xs.map((x) => [Math.min(...x), Math.max(...x)])));
      // vrzel v prvi črti (velika radirka)
      const vrzel = (q) => {
        const [l, d] = q.map((z) => izZapisa(z).pts.map((t) => t[0]));
        return Math.min(...d) - Math.max(...l);
      };
      const velika = vrzel(s.strani[0].vsebina.poteze.slice(0, 2));
      // izbira radirke ostane na napravi
      await p.reload();
      await vZvezek();
      await p.locator('[data-orodje="radirka"]').click();
      assert.equal(await p.locator("[data-radirka-del]").getAttribute("aria-pressed"), "true");
      assert.equal(await p.locator('[data-radirka-v="2"]').getAttribute("aria-pressed"), "true");
      // mala radirka čez tretjo črto naredi ožjo vrzel kot velika
      await p.locator('[data-radirka-v="0"]').click();
      await poteza(p, [[300, 560], [300, 640]], { id: 6 });
      assert.equal(await poteze(p), 6);
      const s2 = await streznik(p, a.sid, z.id);
      const mala = vrzel(s2.strani[0].vsebina.poteze.slice(-2));
      assert.ok(mala > 0 && mala < velika / 2, `mala ${mala}, velika ${velika}`);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("radirka samo za označevalnik (funkcija 29): črnilo ostane, tudi z le delom poteze; izbira ostane na napravi", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Označevalnik" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const vZvezek = async () => {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
    };
    const vrste = async () => (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze.map((q) => izZapisa(q));
    try {
      await vZvezek();
      // črnilo in čezenj označevalnik
      await poteza(p, crta([100, 300], [500, 300], 40), { id: 2 });
      await p.locator('[data-orodje="oznacevalec"]').click();
      await poteza(p, crta([100, 302], [500, 302], 40), { id: 3 });
      // črnilo in čezenj trak (funkcija 3)
      await p.locator('[data-orodje="pero"]').click();
      await poteza(p, crta([100, 400], [500, 400], 40), { id: 30 });
      await p.locator('[data-orodje="trak"]').click();
      await poteza(p, [[150, 400], [450, 400]], { id: 31 });
      assert.equal(await poteze(p), 4);
      await p.locator('[data-orodje="radirka"]').click();
      const ozn = p.locator("[data-radirka-ozn]");
      assert.equal(await ozn.getAttribute("aria-pressed"), "false", "privzeto radirka briše vse");
      assert.equal(await ozn.getAttribute("aria-label"), "Briši le označevalnik");
      await ozn.click();
      assert.equal(await ozn.getAttribute("aria-pressed"), "true");
      // poteza radirke le čez črnilo in trak: nič se ne zbriše, obvestilo pove zakaj
      await poteza(p, crta([300, 380], [300, 420], 8), { id: 32 });
      assert.equal(await poteze(p), 4);
      await p.getByText("Radirka briše le označevalnik.", { exact: false }).waitFor();
      // cele poteze: poteg čez črnilo z označevalnikom zbriše le označevalnik
      await poteza(p, crta([300, 270], [300, 330], 8), { id: 4 });
      assert.equal(await poteze(p), 3);
      let q = await vrste();
      assert.deepEqual(q.map((s) => s.o).sort(), ["pero", "pero", "trak"], "črnilo in trak ostaneta");
      // razveljavi vrne označevalnik, trak ostane
      await p.locator("[data-razveljavi]").click();
      assert.equal(await poteze(p), 4);
      assert.ok((await vrste()).some((s) => s.o === "oznacevalec"));
      assert.ok((await vrste()).some((s) => s.o === "trak"));
      // le del poteze: označevalnik v dveh kosih, črnilo celo
      await p.locator("[data-radirka-del]").click();
      await poteza(p, [[300, 250], [300, 350]], { id: 5 });
      assert.equal(await poteze(p), 5);
      q = await vrste();
      assert.deepEqual(q.map((s) => s.o).sort(), ["oznacevalec", "oznacevalec", "pero", "pero", "trak"]);
      const pero = q.find((s) => s.o === "pero" && s.pts[0][1] < 350).pts.map((t) => t[0]);
      assert.ok(Math.min(...pero) < 120 && Math.max(...pero) > 480, "črnilo ni razrezano");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/60-radirka-oznacevalnik.png` });
      // izbira ostane na napravi; izklopljena radirka spet briše črnilo
      await p.reload();
      await vZvezek();
      await p.locator('[data-orodje="radirka"]').click();
      assert.equal(await p.locator("[data-radirka-ozn]").getAttribute("aria-pressed"), "true");
      // izklop samo tega stikala (le del poteze ostane vklopljen): radirka spet razreže črnilo
      await p.locator("[data-radirka-ozn]").click();
      await poteza(p, [[450, 270], [450, 330]], { id: 6 });
      q = await vrste();
      assert.equal(q.filter((s) => s.o === "pero").length, 3, JSON.stringify(q.map((s) => s.o)));
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("trak (funkcija 3): skrije rešitev, dotik jo pokaže, shrani se, ob odprtju je spet zaprt, radirka ga zbriše", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Trak" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const barva = (x, y) =>
      p.evaluate(
        ([x, y]) => {
          const oder = document.querySelector(".zv-oder");
          const cv = oder.querySelector("canvas");
          const r = cv.getBoundingClientRect();
          const or = oder.getBoundingClientRect();
          const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
          const k = cv.width / r.width;
          const px = Math.round((or.left - r.left + (x - kx) * ks) * k), py = Math.round((or.top - r.top + (y - ky) * ks) * k);
          return [...cv.getContext("2d").getImageData(px, py, 1, 1).data.slice(0, 3)];
        },
        [x, y],
      );
    const blizu = (c, hex) => {
      const t = [1, 3, 5].map((i) => parseInt(hex.slice(i, i + 2), 16));
      return c.every((v, i) => Math.abs(v - t[i]) <= 12);
    };
    const vZvezek = async () => {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
    };
    try {
      await vZvezek();
      // rešitev: debela modra črta
      await p.locator('[data-debelina="1"]').click();
      await poteza(p, crta([100, 300], [500, 300], 40), { id: 2 });
      await p.waitForTimeout(100);
      assert.ok(blizu(await barva(300, 300), PERO_BARVE.modra), String(await barva(300, 300)));
      // trak čez rešitev (malo daljši od nje): pas v barvi traku
      await p.locator('[data-orodje="trak"]').click();
      await poteza(p, crta([80, 302], [520, 298], 20), { id: 3 });
      assert.equal(await poteze(p), 2);
      // prvi trak na napravi: namig, da ga dotik odpre; trak ima svojo širino (pero ostane debelo)
      await p.locator("#toast", { hasText: SL["zv.tape.hint"] }).waitFor({ timeout: 3000 });
      assert.equal(await p.locator('[data-debelina="0"]').getAttribute("aria-pressed"), "true", "trak privzeto ožji");
      await p.waitForTimeout(100);
      assert.ok(blizu(await barva(300, 300), TRAK_BARVA), "rešitev skrita: " + (await barva(300, 300)));
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/30-trak.png` });
      // dotik s pisalom: trak se odpre (rešitev vidna); nova poteza ne nastane
      await p.locator('[data-orodje="pero"]').click();
      await poteza(p, [[300, 300], [300.5, 300.5]], { id: 4, pauza: 0 });
      await p.waitForTimeout(100);
      assert.equal(await poteze(p), 2, "dotik ni pika");
      assert.ok(blizu(await barva(300, 300), PERO_BARVE.modra), "odprt: " + (await barva(300, 300)));
      assert.equal(await p.locator("[data-zv-zivo]").textContent(), SL["zv.tape.shown"]);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/30-trak-odprt.png` });
      assert.equal(await p.locator('[data-debelina="1"]').getAttribute("aria-pressed"), "true", "pero ostane debelo");
      // na odprtem traku pero piše (pika pod trakom), trak ostane odprt
      await poteza(p, [[250, 310], [250.5, 310.5]], { id: 5, pauza: 0 });
      assert.equal(await poteze(p), 3, "pika na odprtem traku");
      await p.locator("[data-razveljavi]").click();
      assert.equal(await poteze(p), 2);
      // dotik z orodjem »Trak« ga zapre in spet odpre
      await p.locator('[data-orodje="trak"]').click();
      await poteza(p, [[300, 300], [300.5, 300.5]], { id: 8, pauza: 0 });
      await p.waitForTimeout(100);
      assert.ok(blizu(await barva(300, 300), TRAK_BARVA), "spet zaprt");
      assert.equal(await poteze(p), 2, "dotik z orodjem ni trak");
      // zapis čez zaprt trak ostane pod trakom (trak vedno zgoraj)
      await p.locator('[data-orodje="pero"]').click();
      await poteza(p, crta([290, 290], [310, 310], 10), { id: 9 });
      await p.waitForTimeout(100);
      assert.ok(blizu(await barva(300, 300), TRAK_BARVA), "nov zapis pod trakom");
      await p.locator("[data-razveljavi]").click();
      // odpre ga še enkrat; shranjen je kot trak (odprtost se ne shrani)
      await poteza(p, [[300, 300], [300.5, 300.5]], { id: 6, pauza: 0 });
      const s = await streznik(p, a.sid, z.id);
      const shranjene = s.strani[0].vsebina.poteze;
      assert.equal(shranjene.length, 2);
      assert.deepEqual({ o: shranjene[1].o, b: shranjene[1].b, r: shranjene[1].r }, { o: "trak", b: "trak", r: 1 });
      assert.ok(!JSON.stringify(shranjene).includes("odkrit"));
      // ob ponovnem odprtju je trak zaprt
      await p.reload();
      await vZvezek();
      await p.waitForTimeout(150);
      assert.ok(blizu(await barva(300, 300), TRAK_BARVA), "po odprtju zaprt");
      assert.equal(await p.locator('[data-orodje="pero"]').getAttribute("aria-pressed"), "true", "orodje trak se ne zapomni");
      // radirka čez konec traku (zunaj rešitve) zbriše le trak
      await p.locator('[data-orodje="radirka"]').click();
      await poteza(p, crta([512, 280], [512, 320], 8), { id: 7 });
      assert.equal(await poteze(p), 1);
      await p.waitForTimeout(100);
      assert.ok(blizu(await barva(300, 300), PERO_BARVE.modra), "trak zbrisan");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("koš (funkcija 4): izbrisana stran in zvezek gresta v koš, vrni in izbriši za vedno", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Algebra" } })).body.zvezek;
    await a.c(`${pot}/${z.id}/strani`, { method: "POST", body: {} });
    const g = (await a.c(pot, { method: "POST", body: { naslov: "Geometrija" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const vKnjiznico = async () => {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(".zv-seznam:not([aria-busy])").waitFor();
    };
    try {
      await vKnjiznico();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      // druga stran: zapis, nato v koš (okence pove 30 dni, obvestilo pove, kje je)
      await p.locator('.zv-slicica[data-i="1"]').click();
      await poteza(p, crta([100, 1348], [500, 1408], 30), { id: 2 }); // stran 2 je pod prvo (1120 + 28 razmika)
      await p.locator("[data-zv-brisi-stran]").click();
      assert.ok((await p.locator(".zv-okence p").innerText()).includes("30 dni"));
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator("#toast", { hasText: SL["zv.trash.movedPage"] }).waitFor();
      assert.equal(await p.locator(".zv-slicica").count(), 1);
      await p.locator("[data-zv-nazaj]").click();
      await p.locator(".zv-seznam:not([aria-busy])").waitFor();
      // zvezek v koš
      await p.locator(`[data-zv-izbrisi="${g.id}"]`).click();
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(`[data-zv-odpri="${g.id}"]`).waitFor({ state: "detached" });
      // gumb Koš je v glavi, nad seznamom (najdeš ga brez drsenja)
      const [yKos, ySeznam] = await Promise.all([p.locator("[data-zv-kos]"), p.locator(".zv-seznam")].map((l) => l.boundingBox().then((b) => b.y)));
      assert.ok(yKos < ySeznam, "Koš nad seznamom");
      // koš: zvezek in stran (z zapisom na sličici), datum za vedno
      await p.locator("[data-zv-kos]").click();
      await p.locator(".zv-kos .zv-seznam:not([aria-busy])").waitFor();
      assert.equal(await p.locator(".zv-kos h1").innerText(), SL["zv.trash"]);
      assert.equal(await p.locator(`.zv-kos [data-zvezek="${g.id}"]`).count(), 1);
      const vrsticaStrani = p.locator(".zv-kos [data-stran]");
      assert.equal(await vrsticaStrani.count(), 1);
      assert.ok((await vrsticaStrani.innerText()).includes("Algebra, 2. stran"));
      assert.ok((await vrsticaStrani.innerText()).includes("Izbrisano"), "čas izbrisa loči strani z istim mestom");
      // Vrni je z besedo (na dotik ni namigov), velik vsaj 44 px
      const vrni = vrsticaStrani.locator("[data-zv-vrni]");
      assert.equal(await vrni.innerText(), SL["zv.trash.restore"]);
      assert.ok((await vrni.getAttribute("aria-label")).includes("Izbrisano"));
      assert.ok((await vrni.boundingBox()).height >= 44);
      // v koš je šla zadnja različica (čakajoči zapis se je pred brisanjem shranil); sličica je narisana
      const vKosu = await p.evaluate(async (pot) => (await fetch(`${pot}/kos`)).json(), pot);
      assert.equal(vKosu.strani[0].vsebina.poteze.length, 1, "zapis je v košu");
      assert.ok(await vrsticaStrani.locator("canvas").evaluate((cv) => cv.width > 0 && cv.height > cv.width));
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/31-kos.png` });
      // ozek telefon: vrstice brez vodoravnega drsenja, »Izbriši za vedno« viden
      await p.setViewportSize({ width: 320, height: 700 });
      assert.ok(await p.evaluate(() => [...document.querySelectorAll(".zv-kos .zv-zvezek")].every((li) => li.getBoundingClientRect().right <= innerWidth + 0.5 && li.scrollWidth <= li.clientWidth + 1)));
      assert.ok(await p.evaluate(() => document.querySelector(".zv-kos [data-zv-za-vedno]").getBoundingClientRect().right <= innerWidth));
      await p.setViewportSize({ width: 820, height: 1180 });
      // vrni stran: spet v zvezku na svojem mestu z zapisom
      await vrsticaStrani.locator("[data-zv-vrni]").click();
      await p.locator("#toast", { hasText: "Algebra" }).waitFor();
      await p.locator(".zv-kos [data-stran]").waitFor({ state: "detached" });
      const s = (await p.evaluate(async (u) => (await fetch(u)).json(), `${pot}/${z.id}`)).strani;
      assert.equal(s.length, 2);
      assert.ok(s[1].vsebina.poteze.length >= 1);
      // zvezek za vedno (s potrditvijo), koš prazen
      await p.locator(`.zv-kos [data-zvezek="${g.id}"] [data-zv-za-vedno]`).click();
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(".zv-kos .zv-prazno", { hasText: SL["zv.trash.none"] }).waitFor();
      assert.equal(await p.locator("[data-zv-izprazni]").isVisible(), false);
      assert.equal((await p.evaluate(async (pot) => (await fetch(`${pot}/kos`)).json(), pot)).zvezki.length, 0);
      // nazaj v knjižnico: Algebra z dvema stranema
      await p.locator("[data-zv-v-knjiznico]").click();
      assert.ok((await p.locator(`[data-zv-odpri="${z.id}"]`).innerText()).includes("2"));
      assert.equal(await p.evaluate(() => document.activeElement?.hasAttribute("data-zv-kos")), true, "fokus nazaj na Koš");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

// Kratek dotik z več prsti (sintetični dogodki); premik: koliko se prsti razmaknejo, trajanje: med prvim dol in zadnjim
// gor, zamik: med pristanki prstov, na: točka na strani za prvi prst, preklic: prvi prst konča s pointercancel.
async function dotikPrstov(p, n, { premik = 0, trajanje = 80, zamik = 0, na = null, preklic = false } = {}) {
  await p.evaluate(
    async ({ n, premik, trajanje, zamik, na, preklic }) => {
      const oder = document.querySelector(".zv-oder");
      const r = oder.getBoundingClientRect();
      const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
      const [x0, y0] = na ? [(na[0] - kx) * ks, (na[1] - ky) * ks] : [120, 400];
      const ev = (type, id, x, y) => oder.dispatchEvent(new PointerEvent(type, { bubbles: true, cancelable: true, pointerId: id, pointerType: "touch", isPrimary: id === 40, clientX: r.left + x, clientY: r.top + y, buttons: type === "pointerup" || type === "pointercancel" ? 0 : 1 }));
      const ids = Array.from({ length: n }, (_, i) => 40 + i);
      for (const [i, id] of ids.entries()) {
        if (i && zamik) await new Promise((ok) => setTimeout(ok, zamik));
        ev("pointerdown", id, x0 + i * 60, y0);
      }
      for (let k = 1; k <= 5; k++) ids.forEach((id, i) => ev("pointermove", id, x0 + i * 60 + ((i - 1) * premik * k) / 5, y0));
      await new Promise((ok) => setTimeout(ok, trajanje));
      ids.forEach((id, i) => ev(preklic && !i ? "pointercancel" : "pointerup", id, x0 + i * 60 + (i - 1) * premik, y0));
    },
    { n, premik, trajanje, zamik, na, preklic },
  );
}

test("dotik z dvema prstoma razveljavi, s tremi ponovi (funkcija 6); premik ali počasen dotik ne; namig ob gumbu enkrat", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Prsti" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      // namig ob gumbu Razveljavi (na dotik), samo prvič
      await poteza(p, crta([120, 200], [400, 260], 20, 5), { tip: "touch", id: 3 });
      await p.locator("[data-razveljavi]").click();
      await p.locator("#toast", { hasText: SL["zv.fingers.hint"] }).waitFor();
      assert.equal(await poteze(p), 0);
      await dotikPrstov(p, 2);
      await p.locator("#toast", { hasText: SL["zv.fingers.noUndo"] }).waitFor();
      // dve potezi, dva prsta: ena manj (in ne nova poteza); trije prsti: spet dve
      await poteza(p, crta([120, 200], [400, 260], 20, 5), { tip: "touch", id: 3 });
      await poteza(p, crta([120, 300], [400, 360], 20, 5), { tip: "touch", id: 4 });
      assert.equal(await poteze(p), 2);
      await dotikPrstov(p, 2);
      assert.equal(await poteze(p), 1, "dva prsta razveljavita");
      await p.locator("#toast", { hasText: SL["zv.fingers.undone"] }).waitFor();
      await dotikPrstov(p, 3);
      assert.equal(await poteze(p), 2, "trije prsti ponovijo");
      await dotikPrstov(p, 3);
      await p.locator("#toast", { hasText: SL["zv.fingers.noRedo"] }).waitFor();
      // razmik (povečava) in počasen dotik nista razveljavitev
      await dotikPrstov(p, 2, { premik: 60 });
      assert.equal(await poteze(p), 2, "povečava ne razveljavi");
      await dotikPrstov(p, 2, { trajanje: 600 });
      assert.equal(await poteze(p), 2, "dolg dotik ne razveljavi");
      await dotikPrstov(p, 2, { premik: 15 });
      assert.equal(await poteze(p), 2, "hitra majhna povečava ne razveljavi");
      await dotikPrstov(p, 2, { zamik: 200 });
      assert.equal(await poteze(p), 2, "prst za prstom (dlan) ne razveljavi");
      await dotikPrstov(p, 2, { preklic: true });
      assert.equal(await poteze(p), 2, "preklican dotik (sistemska kretnja) ne razveljavi");
      // radirka s prstom: drugi prst takoj za prvim ne zbriše ničesar, dotik razveljavi zadnjo potezo
      await p.locator('[data-orodje="radirka"]').click();
      await dotikPrstov(p, 2, { na: [200, 217] });
      assert.equal(await poteze(p), 1, "radirka z dvema prstoma: razveljavi drugo, prva (pod prstom) ostane");
      await dotikPrstov(p, 3);
      assert.equal(await poteze(p), 2);
      // ista točka z enim prstom res zbriše prvo potezo (preverjanje, da je bil prst na njej)
      await poteza(p, [[200, 217], [202, 218]], { tip: "touch", id: 5 });
      assert.equal(await poteze(p), 1);
      await p.locator("[data-razveljavi]").click();
      assert.equal(await poteze(p), 2);
      await p.locator('[data-orodje="pero"]').click();
      // namig ob gumbu se ne ponovi
      await p.locator("[data-razveljavi]").click();
      await p.locator("[data-ponovi]").click();
      assert.equal(await p.locator("#toast", { hasText: SL["zv.fingers.hint"] }).count(), 0);
      // s pisalom (samo pisalo): dlan takoj po pisanju ne razveljavi, dva prsta pozneje da
      await poteza(p, crta([120, 500], [400, 560], 20, 5), { tip: "pen", id: 8 });
      assert.equal(await poteze(p), 3);
      await dotikPrstov(p, 2);
      assert.equal(await poteze(p), 3, "dlan ob pisalu ne razveljavi");
      await p.waitForTimeout(450);
      await dotikPrstov(p, 2);
      assert.equal(await poteze(p), 3, "dlan pol sekunde po dvigu pisala ne razveljavi");
      await p.waitForTimeout(250);
      await dotikPrstov(p, 2);
      assert.equal(await poteze(p), 2, "dva prsta s pisalom razveljavita");
      const s = await streznik(p, a.sid, z.id);
      assert.equal(s.strani[0].vsebina.poteze.length, 2);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("paleta (funkcija 7): 10 barv, lastna barva (ne zelena), kapalka, drsnik debeline; izbira ostane na napravi", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Barve" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    const zadnja = async () => (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze.at(-1);
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      // paleta: 10 barv, izberem oranžno; četrta pika v vrstici jo pokaže
      await p.locator("[data-paleta]").click();
      assert.equal(await p.locator(".zv-paleta-okence [data-p-barva]").count(), 10);
      assert.equal(await p.evaluate(() => document.activeElement?.dataset.pBarva), "modra", "fokus na izbrani barvi");
      await p.locator('.zv-paleta-okence [data-p-barva="oranzna"]').click();
      assert.equal(await p.locator('.zv-paleta-okence [data-p-barva="oranzna"]').getAttribute("aria-pressed"), "true");
      // drsnik debeline: 6 točk
      await p.locator(".zv-paleta-okence [name=sirina]").evaluate((r) => ((r.value = "6"), r.dispatchEvent(new Event("input", { bubbles: true }))));
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/33-paleta.png` });
      // iPad pokonci z dotikom in barvo iz palete (četrta pika): vrstica orodij gre v zaslon brez drsenja vstran
      for (const w of [800, 820, 834, 899, 900, 1024]) {
        await p.setViewportSize({ width: w, height: 1180 });
        const o = await p.evaluate(() => {
          const el = document.querySelector(".zv-orodja");
          return [el.scrollWidth, el.clientWidth, Math.round(Math.max(...[...el.querySelectorAll(".zv-gumb")].filter((g) => g.offsetParent).map((g) => g.getBoundingClientRect().right)))];
        });
        assert.ok(o[0] <= o[1] + 1 && o[2] <= w, `${w} px: orodja ${o[0]} > ${o[1]} ali gumb do ${o[2]}`);
      }
      await p.setViewportSize({ width: 820, height: 1180 });
      await p.locator(".zv-paleta-okence button[type=submit]").click();
      // pri 820 px (iPad pokonci) izbrano barvo iz palete pokaže gumb Paleta, širše je četrta pika ob osnovnih treh
      assert.equal(await p.locator("[data-barva-tekoca]").isVisible(), false);
      assert.equal(await p.locator("[data-paleta] .zv-paleta-pika").isVisible(), true);
      assert.equal(await p.locator("[data-paleta]").getAttribute("aria-description"), SL["zv.palette.currentIs"].replace("{ime}", SL["zv.ink.oranzna"]));
      await p.setViewportSize({ width: 1024, height: 1180 });
      assert.equal(await p.locator("[data-barva-tekoca]").isVisible(), true);
      assert.equal(await p.locator("[data-paleta] .zv-paleta-pika").isVisible(), false);
      assert.equal(await p.locator("[data-barva-tekoca]").getAttribute("aria-label"), SL["zv.palette.currentIs"].replace("{ime}", SL["zv.ink.oranzna"]));
      await p.setViewportSize({ width: 820, height: 1180 });
      // označevalnik riše v svoji barvi: gumb Paleta ne kaže barve peresa
      await p.locator('[data-orodje="oznacevalec"]').click();
      assert.equal(await p.locator("[data-paleta] .zv-paleta-pika").isVisible(), false);
      assert.equal(await p.locator("[data-paleta]").getAttribute("aria-description"), null);
      await p.locator('[data-orodje="pero"]').click();
      await poteza(p, crta([100, 200], [400, 230], 20, 4), { tip: "pen", id: 21 });
      let s = await zadnja();
      assert.deepEqual([s.b, s.w, s.d], ["oranzna", 6, 1]);
      // lastna barva: zelenkasta ni dovoljena (Evklidova), vijolično-rdeča je
      await p.locator("[data-paleta]").click();
      const lastna = p.locator(".zv-paleta-okence [name=lastna]");
      await lastna.evaluate((i) => ((i.value = "#2e7d32"), i.dispatchEvent(new Event("input", { bubbles: true }))));
      assert.equal(await p.locator(".zv-paleta-napaka").innerText(), SL["zv.palette.green"]);
      await lastna.evaluate((i) => ((i.value = "#b0306a"), i.dispatchEvent(new Event("input", { bubbles: true })), i.dispatchEvent(new Event("change", { bubbles: true }))));
      await p.locator(".zv-paleta-okence button[type=submit]").click();
      await poteza(p, crta([100, 320], [400, 350], 20, 4), { tip: "pen", id: 22 });
      s = await zadnja();
      assert.equal(s.b, "#b0306a");
      // gumb Tanko: širina z drsnika ne velja več
      await p.locator('[data-debelina="0"]').click();
      await poteza(p, crta([100, 440], [400, 470], 20, 4), { tip: "pen", id: 23 });
      s = await zadnja();
      assert.deepEqual([s.b, s.w, s.d], ["#b0306a", undefined, 0]);
      // kapalka: barva prve poteze (oranžna); dotik ne nariše ničesar
      await p.locator('[data-barva="modra"]').click();
      await p.locator("[data-paleta]").click();
      assert.equal(await p.locator('.zv-paleta-okence [data-p-barva="#b0306a"]').count(), 1, "zadnje lastne barve");
      await p.locator(".zv-paleta-okence [data-kapalka]").click();
      await p.locator("#toast", { hasText: SL["zv.palette.pickHint"] }).waitFor();
      const n = await poteze(p);
      await poteza(p, [[250, 215], [250.2, 215.2]], { tip: "pen", id: 24 });
      assert.equal(await poteze(p), n, "kapalka ne riše");
      await poteza(p, crta([100, 560], [400, 590], 20, 4), { tip: "pen", id: 25 });
      assert.equal((await zadnja()).b, "oranzna");
      // kapalka: dlan (samo pisalo je vklopljeno) je ne porabi; prazno mesto pove, da ni poteze
      await p.locator("[data-paleta]").click();
      await p.locator(".zv-paleta-okence [data-kapalka]").click();
      await p.waitForTimeout(1600); // dlan šele po pravilu »takoj po pisalu«
      await poteza(p, [[600, 900], [600.5, 900.5]], { tip: "touch", id: 26 });
      await poteza(p, [[600, 1000], [600.2, 1000.2]], { tip: "pen", id: 27 });
      await p.locator("#toast", { hasText: SL["zv.palette.none"] }).waitFor();
      // Esc in drug gumb orodne vrstice kapalko prekličeta: naslednja poteza se nariše
      for (const [ime, preklic] of [["Esc", () => p.keyboard.press("Escape")], ["orodje", () => p.locator('[data-orodje="pero"]').click()]]) {
        await p.locator("[data-paleta]").click();
        await p.locator(".zv-paleta-okence [data-kapalka]").click();
        await p.locator(".zv-oder.zv-kapalka").waitFor();
        await preklic();
        await p.locator(".zv-oder.zv-kapalka").waitFor({ state: "detached" });
        const m = await poteze(p);
        await poteza(p, crta([100, 680], [400, 700], 20, 4), { tip: "pen", id: 28 });
        assert.equal(await poteze(p), m + 1, `po preklicu kapalke (${ime}) pisalo spet piše`);
      }
      // ozek telefon: paleta brez vodoravnega drsenja
      await p.setViewportSize({ width: 320, height: 640 });
      await p.locator("[data-slog]").click();
      await p.locator("[data-paleta]").click();
      const preseg = await p.locator(".zv-paleta-okence").evaluate((d) => d.scrollWidth - d.clientWidth);
      assert.ok(preseg <= 0, `paleta pri 320 px drsi vodoravno (${preseg} px)`);
      await p.keyboard.press("Escape");
      await p.waitForFunction(() => document.activeElement?.hasAttribute("data-slog"), null, { timeout: 3000 }); // fokus na gumbu sloga
      await p.setViewportSize({ width: 820, height: 1180 });
      // izbira ostane na napravi
      await p.reload();
      await p.waitForFunction(() => !document.documentElement.hasAttribute("data-zacetek"), null, { timeout: 60000 });
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      assert.equal(await p.locator("[data-paleta] .zv-paleta-pika").isVisible(), true);
      assert.equal(await p.locator('[data-barva="modra"]').getAttribute("aria-pressed"), "false");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("matematični papirji (funkcija 8): zvezek s koordinatnim sistemom, nova stran z izbiro papirja, vsi papirji", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator("[data-zv-nov]").click();
      assert.equal(await p.locator(".zv-okence input[name=predloga]").count(), 11, "8 papirjev in 3 predloge strani (funkcija 25)");
      // ozek telefon: sličice v vrsticah, brez vodoravnega drsenja
      assert.ok(await p.locator(".zv-okence").evaluate((d) => d.scrollWidth <= d.clientWidth));
      await p.locator(".zv-okence input[name=naslov]").fill("Funkcije");
      await p.locator('.zv-okence label:has(input[value="koord"])').click();
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      // os x na sredini strani: temnejša od kara (barva osi, ne mreže)
      const os = await p.evaluate(() => {
        const cv = document.querySelector(".zv-oder canvas");
        const [kx, ky, ks] = document.querySelector(".zv-oder").dataset.kamera.split(",").map(Number);
        const dpr = cv.width / cv.clientWidth;
        const x = Math.round((300 - kx) * ks * dpr), y = Math.round((560 - ky) * ks * dpr);
        const c = cv.getContext("2d");
        let naj = 255;
        for (let d = -3; d <= 3; d++) naj = Math.min(naj, c.getImageData(x, y + d, 1, 1).data[0]);
        return naj;
      });
      assert.ok(os < 120, `os x ni narisana (${os})`);
      // nova stran z drugim papirjem: okence ponudi papir te strani, izberem milimetrskega
      await p.locator("[data-zv-nova-papir]").click();
      assert.equal(await p.locator('.zv-nova-stran input[name=predloga]:checked').getAttribute("value"), "koord");
      assert.equal(await p.evaluate(() => document.activeElement?.value), "koord", "fokus na izbranem papirju");
      await p.locator('.zv-nova-stran label:has(input[value="mm"])').click();
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/34-nova-stran-papir.png` });
      await p.locator(".zv-nova-stran button[type=submit]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 2);
      // preklic: strani ni več, fokus nazaj na gumb
      await p.locator("[data-zv-nova-papir]").click();
      await p.locator(".zv-nova-stran [data-zv-preklici]").click();
      assert.equal(await p.locator(".zv-slicica").count(), 2);
      assert.equal(await p.evaluate(() => document.activeElement?.hasAttribute("data-zv-nova-papir")), true);
      // »+« doda stran takoj, s papirjem tekoče strani (milimetrski)
      await p.locator("[data-zv-nova]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 3);
      // ozek telefon: spodnji trak z gumbom za papir ne drsi vodoravno, sličica ostane vidna
      await p.setViewportSize({ width: 320, height: 640 });
      const trak = await p.locator(".zv-trak").evaluate((n) => ({ preseg: n.scrollWidth - n.clientWidth, slicice: n.querySelector(".zv-slicice").getBoundingClientRect().width }));
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/36-trak-320.png` });
      assert.ok(trak.preseg <= 0 && trak.slicice >= 40, JSON.stringify(trak));
      await p.setViewportSize({ width: 390, height: 844 });
      const zid = await p.evaluate(async (sid) => (await (await fetch(`/api/students/${sid}/zvezek`)).json()).zvezki[0].id, a.sid);
      const s = await streznik(p, a.sid, zid);
      assert.deepEqual(s.strani.map((x) => x.predloga), ["koord", "mm", "mm"]);
      // vsi papirji in predloge strani (tisk.js, kot na papirju): pregled za posnetek in vsak ima svojo sliko
      const svg = await p.evaluate(async () => {
        const { svgStrani } = await import("/zvezek/tisk.js");
        const { PAPIRJI } = await import("/zvezek/oblike.js");
        return PAPIRJI.map((pr) => [pr, svgStrani({ predloga: pr, poteze: [] })]);
      });
      assert.equal(new Set(svg.map(([, x]) => x)).size, 11, "vsak papir je drugačen");
      assert.match(svg.find(([pr]) => pr === "cornell")[1], /Povzetek/, "napisi predlog v jeziku vmesnika");
      if (process.env.ZVEZEK_POSNETKI) {
        const q = await ctx.newPage();
        await q.setViewportSize({ width: 1240, height: 980 });
        await q.setContent(
          `<body style="margin:12px;font:15px system-ui;display:grid;grid-template-columns:repeat(4,1fr);gap:14px;background:#eef1f5">${svg
            .map(([pr, x]) => `<figure style="margin:0"><div style="border:1px solid #ccd;background:#fff">${x.replace(/width="800" height="1120"/, 'width="100%" style="display:block"')}</div><figcaption style="text-align:center;margin-top:4px">${SL[`zv.tpl.${pr}`]}</figcaption></figure>`)
            .join("")}</body>`,
        );
        await q.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/35-papirji.png` });
        await q.close();
      }
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("velikost in lega strani (funkcija 30): ležeč zvezek, nova stran A5 na sredini, predloge le A4, pisanje do desnega roba", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 1024, height: 768 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator("[data-zv-nov]").click();
      const formati = p.locator(".zv-okence input[name=format]");
      assert.equal(await formati.count(), 6, "5 velikosti in tabla (ideja 44)");
      assert.equal(await p.locator(".zv-okence input[name=format]:checked").getAttribute("value"), "a4", "privzeto A4 pokončno");
      // predloga strani (Cornell) je le na A4 pokončno: druge velikosti niso na voljo, opomba pove zakaj
      await p.locator('.zv-okence label:has(input[value="a4l"])').click();
      await p.locator('.zv-okence label:has(input[value="cornell"])').click();
      assert.equal(await p.locator(".zv-okence input[name=format]:checked").getAttribute("value"), "a4");
      assert.equal(await p.locator('.zv-okence input[value="a4l"]').isDisabled(), true);
      assert.equal(await p.locator(".zv-format-opomba").isVisible(), true);
      await p.locator('.zv-okence label:has(input[value="karo"])').click();
      assert.equal(await p.locator('.zv-okence input[value="a4l"]').isDisabled(), false);
      assert.equal(await p.locator(".zv-okence input[name=format]:checked").getAttribute("value"), "a4l", "spet izbrana velikost, ki jo je učenec izbral");
      assert.equal(await p.locator(".zv-format-opomba").isVisible(), false);
      await p.locator('.zv-okence label:has(input[value="a4l"])').click();
      await p.locator(".zv-okence input[name=naslov]").fill("Ležeči");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/61-velikost-strani.png` });
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      // ležeča stran zapolni širino zaslona (1120 točk); pisanje desno od nekdanjega roba A4 (800)
      const s0 = await p.evaluate(() => Number(document.querySelector(".zv-oder").dataset.kamera.split(",")[2]));
      assert.ok(Math.abs(s0 - (1024 - 48) / 1120) < 0.05, String(s0));
      await poteza(p, crta([900, 400], [1080, 400]), { id: 2 });
      const zid = await p.evaluate(async (sid) => (await (await fetch(`/api/students/${sid}/zvezek`)).json()).zvezki[0].id, a.sid);
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik")?.dataset.poteze === "1");
      let s = await streznik(p, a.sid, zid);
      assert.equal(s.strani[0].format, "a4l");
      await p.waitForFunction(async ([sid, zid]) => (await (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json()).strani[0].vsebina.poteze.length === 1, [a.sid, zid]);
      s = await streznik(p, a.sid, zid);
      const xs = izZapisa(s.strani[0].vsebina.poteze[0]).pts.map((t) => t[0]);
      assert.ok(Math.max(...xs) > 1050, JSON.stringify(xs));
      // nova stran A5: okence ponudi velikost te strani
      await p.locator("[data-zv-nova-papir]").click();
      assert.equal(await p.locator(".zv-nova-stran input[name=format]:checked").getAttribute("value"), "a4l");
      await p.locator('.zv-nova-stran label:has(input[value="a5"])').click();
      await p.locator(".zv-nova-stran button[type=submit]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 2);
      // A5 (560 točk) je na sredini pod ležečo stranjo: levi rob pri 280, vrh pri 800 + razmik 28
      await poteza(p, crta([380, 928], [580, 928]), { id: 3 });
      await p.waitForFunction(async ([sid, zid]) => (await (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json()).strani[1]?.vsebina.poteze.length === 1, [a.sid, zid]);
      s = await streznik(p, a.sid, zid);
      assert.deepEqual(s.strani.map((x) => x.format), ["a4l", "a5"]);
      const t2 = izZapisa(s.strani[1].vsebina.poteze[0]).pts;
      assert.ok(Math.abs(t2[0][0] - 100) < 2 && Math.abs(t2[0][1] - 100) < 2, JSON.stringify(t2[0]));
      // radirka na A5 strani na sredini zadene potezo na njenem mestu; razveljavi jo vrne
      await p.locator('[data-orodje="radirka"]').click();
      await poteza(p, crta([480, 900], [480, 960], 8), { id: 4 });
      assert.equal(await poteze(p), 1);
      await p.locator("[data-razveljavi]").click();
      assert.equal(await poteze(p), 2);
      // laso na ležeči strani: premik desno se ustavi ob njenem desnem robu (1120), ne ob robu A4
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[880, 370], [1100, 370], [1100, 430], [880, 430], [880, 372]], { id: 5 });
      await p.locator(".zv-izbor-okence").waitFor();
      await poteza(p, crta([990, 400], [1300, 400], 10), { id: 6 });
      await p.waitForFunction(async ([sid, zid]) => {
        const st = (await (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json()).strani[0];
        return st.razlicica > 2;
      }, [a.sid, zid]);
      s = await streznik(p, a.sid, zid);
      const xs2 = izZapisa(s.strani[0].vsebina.poteze[0]).pts.map((t) => t[0]);
      assert.ok(Math.max(...xs2) > 1100 && Math.max(...xs2) <= 1121, JSON.stringify([Math.min(...xs2), Math.max(...xs2)]));
      // tisk: ležeča stran na ležečem listu A4 (252 × 180 mm), A5 na A5 (126 × 180 mm); brskalnik pozna liste z imenom
      const tisk = await p.evaluate(async () => {
        const { natisni, pospraviTisk } = await import("/zvezek/tisk.js");
        const r = await natisni([{ predloga: "karo", format: "a4l", poteze: [] }, { predloga: "karo", format: "a5", poteze: [] }, { predloga: "karo", poteze: [] }], { tiskaj: () => {} });
        const mm = (px) => Math.round((px * 25.4) / 96);
        const out = { listi: CSS.supports("page", "zvezek"), strani: [...r.box.querySelectorAll(".zv-tisk-stran")].map((el) => [el.dataset.format || "a4", mm(el.offsetWidth), mm(el.offsetHeight), getComputedStyle(el).page]) };
        pospraviTisk();
        return out;
      });
      assert.deepEqual(tisk, { listi: true, strani: [["a4l", 252, 180, "zvezek-a4l"], ["a5", 126, 180, "zvezek-a5"], ["a4", 180, 252, "zvezek"]] });
      // sličici: ležeča in A5 v okvirju sličice
      assert.deepEqual(await p.locator(".zv-slicica canvas").evaluateAll((c) => c.map((x) => x.dataset.format || "")), ["a4l", "a5"]);
      // ponovno odprt zvezek obdrži velikosti
      await p.reload();
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${zid}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      assert.deepEqual(await p.locator(".zv-slicica canvas").evaluateAll((c) => c.map((x) => x.dataset.format || "")), ["a4l", "a5"]);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/62-lezeca-in-a5.png` });
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("zgodovina različic strani (funkcija 35): možnosti strani → Prejšnje različice, predogled, vrni; trenutno stanje ostane med različicami", opts, async () => {
  await withServer(async ({ base, signup, store }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Različice" } })).body.zvezek;
    const s = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    // stran s 60 potezami, nato skoraj vse zbrisano: strežnik shrani različico pred večjim brisanjem
    const pz = (x, y) => ({ o: "pero", b: "modra", d: 0, t: [x * 4, y * 4, 50, 8, 0, 0, 8, 4, 2, 60, 30, 3] });
    const pisi = (poteze, razlicica) => a.c(`${pot}/${z.id}/strani/${s.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze, predmeti: [], pr: 1, pj: 1, pf: 1, pt: 1 }, razlicica } });
    assert.equal((await pisi(Array.from({ length: 60 }, (_, k) => pz(60 + (k % 10) * 60, 100 + Math.floor(k / 10) * 80)), 1)).status, 200);
    assert.equal((await pisi([pz(100, 100)], 2)).status, 200);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      assert.equal(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze), "1");
      // prvi dotik skoči na vrh strani, drugi (po 400 ms) odpre možnosti strani
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.waitForTimeout(450);
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.locator(".zv-moznosti-okence").waitFor();
      await p.locator('.zv-moznosti-okence [data-akcija="razlicice"]').click();
      const okno = p.locator(".zv-razlicice-okence");
      await okno.waitFor();
      assert.equal(await okno.locator("input[name=v]").count(), 1);
      assert.match(await okno.locator("label").first().textContent(), /min.*\(\d{1,2}[:.]\d{2}\)/i);
      // predogled izbrane različice (60 potez na sličici)
      await p.waitForFunction(() => document.querySelector(".zv-razlicica-predogled")?.dataset.nalozeno === "1", null, { timeout: 10000 });
      const crnilo = await p.evaluate(() => {
        const cv = document.querySelector(".zv-razlicica-predogled");
        const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
        let n = 0;
        // črnilo (temnejše od mreže papirja): vsota r + g + b pod 560
        for (let i = 0; i < d.length; i += 4) if (d[i + 3] > 200 && d[i] + d[i + 1] + d[i + 2] < 560) n++;
        return n;
      });
      assert.ok(crnilo > 200, `modro črnilo na predogledu: ${crnilo}`);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/66-razlicice.png` });
      await okno.locator('button[value="ok"]').click();
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik").dataset.poteze === "60", null, { timeout: 10000 });
      // fokus nazaj na sličico vrnjene strani, zvezek po vrnitvi spet odklenjen
      await p.waitForFunction(() => document.activeElement?.matches('.zv-slicica[data-i="0"]'), null, { timeout: 5000 });
      assert.equal(await p.evaluate(() => document.querySelector(".zv-urejevalnik").inert), false);
      const sv = await streznik(p, a.sid, z.id);
      assert.equal(sv.strani[0].vsebina.poteze.length, 60);
      assert.equal(sv.strani[0].razlicica, 4);
      // stanje pred vrnitvijo (ena poteza) je zdaj med različicami
      const l = (await a.c(`${pot}/${z.id}/strani/${s.id}/razlicice`)).body.razlicice;
      assert.deepEqual(l.map((v) => v.razlicica), [3, 2]);
      // nadaljnje pisanje se shrani na vrnjeno stran (različica se ujema)
      await poteza(p, crta([120, 900], [300, 920], 20, 3), { tip: "pen" });
      const sv2 = await streznik(p, a.sid, z.id);
      assert.equal(sv2.strani[0].vsebina.poteze.length, 61);
      // 20 različic na telefonu: predogled je nad seznamom in ostane viden, ko se okence pomakne do najstarejše
      const vrsta = store.db.prepare("SELECT * FROM zvezek_razlicice ORDER BY id LIMIT 1").get();
      for (let k = 0; k < 18; k++) store.db.prepare(`INSERT INTO zvezek_razlicice (stran_id, student_id, razlicica, vsebina, velikost, created_at) VALUES (?, ?, ?, ?, ?, datetime('now', '-${(k + 1) * 50} minutes'))`).run(vrsta.stran_id, vrsta.student_id, 100 + k, vrsta.vsebina, vrsta.velikost);
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.locator(".zv-moznosti-okence").waitFor();
      await p.locator('.zv-moznosti-okence [data-akcija="razlicice"]').click();
      await okno.waitFor();
      assert.equal(await okno.locator("input[name=v]").count(), 20);
      const napisi = await okno.locator("label").allTextContents();
      assert.equal(new Set(napisi).size, 20, JSON.stringify(napisi));
      await okno.locator("input[name=v]").last().check();
      await okno.locator("label").last().scrollIntoViewIfNeeded();
      const lega = await p.evaluate(() => {
        const d = document.querySelector(".zv-razlicice-okence").getBoundingClientRect();
        const cv = document.querySelector(".zv-razlicica-predogled").getBoundingClientRect();
        return { vrh: cv.top - d.top, dno: d.bottom - cv.bottom, pomik: document.querySelector(".zv-razlicice-okence").scrollTop };
      });
      assert.ok(lega.pomik > 0 && lega.vrh >= 0 && lega.dno > 0, JSON.stringify(lega));
      await p.waitForFunction(() => document.querySelector(".zv-razlicica-predogled")?.dataset.nalozeno === "1", null, { timeout: 10000 });
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/67-razlicice-telefon.png` });
      await okno.locator("[data-zv-preklici]").click();
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("možnosti strani (funkcija 9): premakni, podvoji, kopiraj v drug zvezek; dotik tekoče sličice ali dolg pritisk", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Algebra" } })).body.zvezek;
    const z2 = (await a.c(pot, { method: "POST", body: { naslov: "Geometrija" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      // tri strani; na prvi ena poteza
      await poteza(p, crta([120, 200], [400, 260], 20, 5), { tip: "touch", id: 3 });
      await p.locator("[data-zv-nova]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 2);
      await p.locator("[data-zv-nova]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 3);
      const prej = (await streznik(p, a.sid, z.id)).strani.map((s) => s.id);
      // dotik prve sličice skoči nanjo, drugi dotik odpre možnosti; »Premakni na konec«
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[data-i="0"]')?.getAttribute("aria-current") === "page");
      await p.waitForTimeout(450); // dvojni dotik (drugi v 400 ms po skoku) možnosti ne odpre
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.locator(".zv-moznosti-okence").waitFor();
      assert.equal(await p.locator('.zv-moznosti-okence [data-akcija="prej"]').isDisabled(), true, "prva stran ne gre prej");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/37-moznosti-strani.png` });
      await p.locator('.zv-moznosti-okence [data-akcija="konec"]').click();
      await p.locator("#toast", { hasText: SL["zv.pageMenu.moved"].replace("{i}", "3") }).waitFor();
      let s = await streznik(p, a.sid, z.id);
      assert.deepEqual(s.strani.map((x) => x.id), [prej[1], prej[2], prej[0]]);
      assert.equal(await p.locator('.zv-slicica[aria-current="page"]').getAttribute("data-i"), "2", "tekoča ostane premaknjena stran");
      assert.equal(await poteze(p), 1);
      // podvoji: nova stran za njo, z isto potezo
      await p.locator('.zv-slicica[data-i="2"]').click();
      await p.locator('.zv-moznosti-okence [data-akcija="podvoji"]').click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 4);
      s = await streznik(p, a.sid, z.id);
      assert.equal(s.strani[3].vsebina.poteze.length, 1);
      assert.equal(await p.evaluate(() => document.activeElement?.dataset.i), "3", "fokus na podvojeni sličici");
      // dolg pritisk s prstom na drugo sličico (iPad: brez contextmenu) odpre možnosti te strani
      await p.locator('.zv-slicica[data-i="0"]').evaluate(async (b) => {
        const r = b.getBoundingClientRect();
        const o = { bubbles: true, pointerId: 9, pointerType: "touch", isPrimary: true, clientX: r.x + 20, clientY: r.y + 20 };
        b.dispatchEvent(new PointerEvent("pointerdown", o));
        await new Promise((ok) => setTimeout(ok, 650));
        b.dispatchEvent(new PointerEvent("pointerup", o));
      });
      await p.locator(".zv-moznosti-okence h2", { hasText: SL["zv.pageMenu.title"].replace("{i}", "1") }).waitFor();
      await p.keyboard.press("Escape");
      // desni klik na zadnjo sličico: možnosti te strani; kopiraj v Geometrijo
      await p.locator('.zv-slicica[data-i="3"]').click({ button: "right" });
      await p.locator('.zv-moznosti-okence [data-akcija="kopiraj"]').click();
      await p.locator(".zv-okence input[name=v]").first().waitFor(); // seznam zvezkov s strežnika
      assert.equal(await p.locator('.zv-okence input[name=v]').count(), 1, "le drugi zvezki");
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator("#toast", { hasText: "Geometrija" }).waitFor();
      const g = (await a.c(`${pot}/${z2.id}`)).body.strani;
      assert.equal(g.length, 2);
      assert.equal(g[1].vsebina.poteze.length, 1);
      assert.equal(await p.locator(".zv-slicica").count(), 4, "kopija v drug zvezek tega ne spremeni");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("podobna naloga za vajo (funkcija 14): gumb na nalogi, nova stran z vajo, rešitev v okencu, še ena podobna", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator("[data-zv-nov]").click();
      await p.locator(".zv-okence input[name=naslov]").fill("Vaja");
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      const zid = (await (await p.evaluate(async (sid) => (await fetch(`/api/students/${sid}/zvezek`)).json(), a.sid)).zvezki[0]).id;
      await p.locator("[data-zv-naloga]").click();
      await p.locator(".zv-okence select[name=pola]").selectOption("MATURA-MAT-OR-2025-spomladanski");
      await p.waitForFunction(() => [...(document.querySelector(".zv-okence select[name=naloga]")?.options || [])].some((o) => o.value === "1-A1"));
      await p.locator(".zv-okence select[name=naloga]").selectOption("1-A1");
      await p.locator(".zv-okence button[type=submit]").click();
      const n = p.locator(".zv-predmet[data-vrsta=naloga]");
      await n.locator("[data-n-podobna]").waitFor({ timeout: 15000 });
      assert.equal((await n.locator("[data-n-podobna]").innerText()).trim(), "Podobna naloga");
      await n.locator("[data-n-podobna]").click();
      const v = p.locator(".zv-predmet[data-vrsta=vaja]");
      await v.locator(".zv-n-naslov").waitFor({ timeout: 15000 });
      assert.equal((await v.locator(".zv-n-naslov").innerText()).trim(), "Podobna naloga za vajo");
      assert.match(await v.locator(".zv-n-vir").innerText(), /^Tema: .+ · nalogo je sestavil Evklid$/);
      assert.ok((await v.locator(".katex").count()) > 0, "formule so izrisane");
      // vaja na novi strani za nalogo, rešitev v predmetu, ne na strani
      let s = await streznik(p, a.sid, zid);
      assert.equal(s.strani.length, 3);
      const [pr] = s.strani[2].vsebina.predmeti;
      assert.equal(pr.vrsta, "vaja");
      assert.equal(pr.tema, "MAT-SS-1/potence-z-naravnimi-in-celimi-eksponenti");
      assert.ok(pr.resitev && pr.besedilo && pr.h % 20 === 0);
      const vis = await v.evaluate((el) => el.offsetHeight);
      assert.ok(pr.h >= vis && pr.h <= vis + 40, `višina ${pr.h} za ${vis}`);
      assert.equal(await v.locator(".zv-n-tockovanje").count(), 0);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/40-podobna.png` });
      // »Pokaži rešitev«: odgovor in postopek v okencu
      await v.locator("[data-v-resitev]").click();
      const ok = p.locator(".zv-okence-tockovnik");
      await ok.waitFor();
      assert.match(await ok.innerText(), pr.odgovor ? /Rešitev\s+Odgovor:[\s\S]+Postopek:/ : /Rešitev\s+Postopek:/);
      assert.ok((await ok.locator(".katex").count()) > 0);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/40-podobna-resitev.png` });
      await ok.locator("button[type=submit]").click();
      await ok.waitFor({ state: "detached" });
      // »Še ena podobna«: nova vaja iste teme na naslednji strani
      await v.locator("[data-v-se]").click();
      await p.locator(".zv-predmet[data-vrsta=vaja]").nth(1).waitFor({ timeout: 15000 });
      s = await streznik(p, a.sid, zid);
      assert.equal(s.strani.length, 4);
      assert.equal(s.strani[3].vsebina.predmeti[0].vrsta, "vaja");
      assert.equal(s.strani[3].vsebina.predmeti[0].tema, pr.tema);
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "3");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("okno za povečavo (funkcija 17): pišeš veliko spodaj, na stran gre drobno v okvir, okvir gre naprej, nova vrsta, razveljavi", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true, deviceScaleFactor: 3 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator("[data-zv-nov]").click();
      await p.locator(".zv-okence input[name=naslov]").fill("Povečava");
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      const zid = (await (await p.evaluate(async (sid) => (await fetch(`/api/students/${sid}/zvezek`)).json(), a.sid)).zvezki[0]).id;
      await p.locator("[data-orodje=radirka]").click();
      // na telefonu je gumb med pripomočki (vrstica orodij ostane v širini zaslona)
      const odpriOkno = async () => {
        await p.locator("[data-prip]").click();
        await p.locator("[data-povecava]").click();
      };
      await odpriOkno();
      const okno = p.locator(".zv-povecava");
      await okno.waitFor();
      assert.equal(await p.locator("[data-povecava]").getAttribute("aria-pressed"), "true");
      assert.equal(await p.locator("[data-orodje=pero]").getAttribute("aria-pressed"), "true", "okno piše s peresom");
      const okvir = async () => (await okno.getAttribute("data-okvir")).split(",").map(Number);
      const [i0, x0, y0, w0, h0] = await okvir();
      assert.deepEqual([i0, h0], [0, 60]);
      const cv = await p.locator(".zv-povecava-platno").boundingBox();
      assert.ok(Math.abs(w0 - cv.width / (cv.height / 60)) <= 2, `${w0} za ${cv.width}×${cv.height}`);
      // kamera: okvir je na zaslonu nad oknom
      const nadOknom = () =>
        p.evaluate(() => {
          const oder = document.querySelector(".zv-oder"), r = oder.getBoundingClientRect();
          const [, ky, ks] = oder.dataset.kamera.split(",").map(Number);
          const [, , y, , h] = document.querySelector(".zv-povecava").dataset.okvir.split(",").map(Number);
          return r.top + (y + h - ky) * ks < document.querySelector(".zv-povecava").getBoundingClientRect().top;
        });
      assert.ok(await nadOknom());
      // poteza s prstom v oknu (zaslonske točke okna)
      const pisi = (tocke) =>
        p.locator(".zv-povecava-platno").evaluate(async (c, tocke) => {
          const r = c.getBoundingClientRect();
          const ev = (type, [x, y]) => c.dispatchEvent(new PointerEvent(type, { bubbles: true, cancelable: true, pointerId: 3, pointerType: "touch", isPrimary: true, pressure: 0.5, button: type === "pointermove" ? -1 : 0, buttons: type === "pointerup" ? 0 : 1, clientX: r.left + x * r.width, clientY: r.top + y * r.height }));
          ev("pointerdown", tocke[0]);
          for (const t of tocke.slice(1)) (ev("pointermove", t), await new Promise((ok) => setTimeout(ok, 4)));
          ev("pointerup", tocke[tocke.length - 1]);
        }, tocke);
      // stran na strežniku, ko ima n potez (shranjevanje po potezi je zakasnjeno)
      const ko = async (n) => {
        for (let k = 0; k < 100; k++) {
          const s = await streznik(p, a.sid, zid);
          if (s.strani[0].vsebina.poteze.length === n) return s;
          await p.waitForTimeout(100);
        }
        assert.fail(`stran nima ${n} potez`);
      };
      await pisi([[0.1, 0.3], [0.2, 0.7], [0.3, 0.3], [0.4, 0.6]]);
      let s = await ko(1);
      // drobno v okvirju: točke strani znotraj okvirja
      const t = s.strani[0].vsebina.poteze[0].t;
      const xs = [], ys = [];
      for (let k = 0, x = 0, y = 0; k + 2 < t.length; k += 3) (x += t[k], y += t[k + 1], xs.push(x / 4), ys.push(y / 4));
      assert.ok(Math.min(...xs) >= x0 && Math.max(...xs) <= x0 + w0, `${Math.min(...xs)}–${Math.max(...xs)} v ${x0}–${x0 + w0}`);
      assert.ok(Math.min(...ys) >= y0 && Math.max(...ys) <= y0 + h0);
      assert.deepEqual([s.strani[0].vsebina.poteze[0].o, s.strani[0].vsebina.poteze[0].b], ["pero", "modra"]);
      assert.equal(await okvir().then((o) => o[1]), x0, "pisanje levo: okvir ostane");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/41-povecava.png` });
      // konec poteze v desni četrtini: okvir gre naprej šele po premoru; nova poteza (drugi del znaka) ga zadrži
      await pisi([[0.5, 0.2], [0.9, 0.2]]);
      await pisi([[0.6, 0.5], [0.7, 0.8]]);
      await p.waitForTimeout(1000);
      assert.equal((await okvir())[1], x0, "poteza po ulomkovi črti: okvir ostane");
      await pisi([[0.8, 0.3], [0.9, 0.6]]);
      await p.waitForFunction((x0) => Number(document.querySelector(".zv-povecava").dataset.okvir.split(",")[1]) > x0, x0);
      const [, x1] = await okvir();
      assert.ok(Math.abs(x1 - (x0 + w0 / 2)) < 1, `${x1}`);
      // nova vrsta in nazaj
      await okno.locator("[data-pv-vrsta]").click();
      assert.deepEqual((await okvir()).slice(1, 3), [20, y0 + 60]);
      assert.ok(await nadOknom());
      await okno.locator("[data-pv-naprej]").click();
      assert.ok(Math.abs((await okvir())[1] - (20 + w0 / 2)) < 1);
      await okno.locator("[data-pv-nazaj]").click();
      assert.equal((await okvir())[1], 20);
      // razveljavi odstrani zadnjo potezo (en korak na potezo)
      await ko(4);
      await p.locator("[data-razveljavi]").click();
      await ko(3);
      // zapri: okna ni več, gumb ni pritisnjen
      await okno.locator("[data-pv-zapri]").click();
      await okno.waitFor({ state: "detached" });
      assert.equal(await p.locator("[data-povecava]").getAttribute("aria-pressed"), "false");
      assert.equal(await p.evaluate(() => document.activeElement?.hasAttribute("data-prip")), true, "fokus na gumbu pripomočkov");
      const sirina = await p.evaluate(() => [document.querySelector(".zv-orodja").scrollWidth, innerWidth]);
      assert.ok(sirina[0] <= sirina[1], `vrstica orodij ${sirina[0]} px v ${sirina[1]} px`);
      // drugo orodje zapre okno
      await odpriOkno();
      await okno.waitFor();
      await p.locator("[data-orodje=radirka]").click();
      await okno.waitFor({ state: "detached" });
      // dotik strani s pisalom postavi okvir tja (pika ne nastane)
      await odpriOkno();
      await okno.waitFor();
      await poteza(p, [[400, 300], [400, 300]]);
      await p.waitForFunction(() => document.querySelector(".zv-povecava").dataset.okvir.split(",")[2] === "280");
      assert.equal((await okvir())[1], Math.round((400 - w0 / 2) / 20) * 20);
      await p.waitForTimeout(300);
      await ko(3);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("lekcija ob zvezku (funkcija 18): iskanje, lekcija levo in zvezek desno, pisanje ostane, zadnja lekcija ostane, na telefonu zgoraj", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Geometrija" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 1180, height: 820 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      // brez klicev AI: plošča bere le lekcijo in iskanje Učbenika
      const zahteve = [];
      p.on("request", (r) => zahteve.push(new URL(r.url()).pathname));
      // shranjena lekcija, ki je ni več: ponudi izbiro in je ne ponuja znova
      await p.evaluate(() => localStorage.setItem("evklid.zvezek.lekcija", "MAT-OS-8/ni-te-lekcije"));
      const gumb = p.locator("[data-zv-lekcija]");
      await gumb.click();
      const lk = p.locator(".zv-lekcija");
      await lk.waitFor();
      assert.equal(await gumb.getAttribute("aria-pressed"), "true");
      await lk.locator(".zv-lk-prazno").filter({ hasText: SL["zv.lesson.pick"] }).waitFor();
      assert.equal(await p.evaluate(() => localStorage.getItem("evklid.zvezek.lekcija")), null);
      // iskanje in izbira
      await lk.locator("input[type=search]").fill("pitagorov izrek");
      await lk.locator("input[type=search]").press("Enter");
      await lk.locator('[data-lk-id="MAT-OS-8/pitagorov-izrek"]').click();
      await lk.locator(".zv-lk-naslov").filter({ hasText: "Pitagorov izrek" }).waitFor();
      assert.ok(await lk.locator(".zv-lk-zadetki").isHidden());
      assert.ok((await lk.locator(".zv-lk-del").count()) >= 2, "razdelki lekcije");
      await p.waitForFunction(() => document.querySelector(".zv-lk-vsebina .katex"), null, { timeout: 15000 });
      assert.equal(await lk.locator(".zv-lk-vsebina details[open]").count(), 0, "odgovori »Premisli« so skriti");
      assert.ok((await lk.locator(".zv-lk-vsebina details").count()) >= 1, "lekcija ima skrite odgovore");
      assert.equal(await p.evaluate(() => localStorage.getItem("evklid.zvezek.lekcija")), "MAT-OS-8/pitagorov-izrek");
      // lekcija levo, zvezek desno, oba dovolj široka
      const [l, z1] = await Promise.all([lk.boundingBox(), p.locator(".zv-platno").boundingBox()]);
      assert.ok(l.x + l.width <= z1.x + 1 && l.width >= 260 && z1.width >= 500, `${l.width} | ${z1.width}`);
      // zvezek ob lekciji še piše (kamera se prilagodi novi širini)
      await poteza(p, crta([100, 100], [300, 160]));
      await p.waitForFunction(() => document.querySelector(".zv-urejevalnik").dataset.poteze === "1");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/42-lekcija.png` });
      // zapri: fokus nazaj na gumb
      await lk.locator("[data-lk-zapri]").click();
      await lk.waitFor({ state: "detached" });
      assert.equal(await gumb.getAttribute("aria-pressed"), "false");
      assert.equal(await p.evaluate(() => document.activeElement?.hasAttribute("data-zv-lekcija")), true);
      // ponovno odpri: zadnja lekcija na tej napravi; Esc zapre
      await gumb.click();
      await lk.locator(".zv-lk-naslov").filter({ hasText: "Pitagorov izrek" }).waitFor();
      await lk.locator("input[type=search]").press("Escape");
      await lk.waitFor({ state: "detached" });
      await gumb.click();
      await lk.locator(".zv-lk-naslov").filter({ hasText: "Pitagorov izrek" }).waitFor();
      // telefon: lekcija zgoraj, zvezek spodaj, glava v zaslonu
      await p.setViewportSize({ width: 390, height: 844 });
      await p.waitForFunction(() => {
        const a = document.querySelector(".zv-lekcija").getBoundingClientRect(), b = document.querySelector(".zv-platno").getBoundingClientRect();
        return a.bottom <= b.top + 1 && b.height >= 250 && a.width >= 380;
      }, null, { timeout: 3000 }).catch(async () => assert.fail(JSON.stringify(await p.evaluate(() => [".zv-lekcija", ".zv-platno", ".zv-platno-ovoj"].map((s) => document.querySelector(s).getBoundingClientRect())))));
      assert.ok(await gumb.isHidden(), "ozek telefon: gumb med pripomočki");
      await p.locator("[data-prip]").click();
      assert.equal(await p.locator(".zv-prip [data-lekcija]").getAttribute("aria-pressed"), "true");
      await p.locator(".zv-prip [data-lekcija]").click();
      await lk.waitFor({ state: "detached" });
      await p.locator("[data-prip]").click();
      await p.locator(".zv-prip [data-lekcija]").click();
      await lk.locator(".zv-lk-naslov").filter({ hasText: "Pitagorov izrek" }).waitFor();
      const glava = await p.evaluate(() => [...document.querySelectorAll(".zv-glava > button")].filter((e) => e.offsetParent).every((e) => e.getBoundingClientRect().right <= innerWidth));
      assert.ok(glava, "glava v zaslonu");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/42-lekcija-telefon.png` });
      const ai = zahteve.filter((z) => /\/(tutor|chat|ai|ask|prepis|skica|evklid)(\/|$)/i.test(z));
      assert.deepEqual(ai, [], "brez klicev AI");
      assert.ok(zahteve.includes("/api/lesson") && zahteve.includes("/api/textbook/search"));
      // edina pričakovana napaka: 404 za lekcijo, ki je ni več
      assert.deepEqual(napake.filter((n) => !/status of 404/.test(n)), []);
      assert.ok(napake.length <= 1);
    } finally {
      await ctx.close();
    }
  });
});

// Navodila naloge na karo ali črte (j 5. 12. 2026): vrstica je visoka kvadratek ali razmik črt, vsak blok naloge
// (glava, odstavek, ulomek, del, izbira) se začne na črti mreže strani.
test("navodila naloge so poravnana na karo (20) in na črte (30)", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true, deviceScaleFactor: 1 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator("[data-zv-nov]").click();
      await p.locator(".zv-okence input[name=naslov]").fill("Poravnava");
      await p.locator(".zv-okence button[type=submit]").click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      const dodajNalogo = async (n) => {
        await p.locator("[data-zv-naloga]").click();
        await p.locator(".zv-okence select[name=pola]").selectOption("MATURA-MAT-OR-2025-spomladanski");
        await p.waitForFunction(() => [...(document.querySelector(".zv-okence select[name=naloga]")?.options || [])].some((o) => o.value === "1-A1"));
        await p.locator(".zv-okence select[name=naloga]").selectOption("1-A1");
        await p.locator(".zv-okence button[type=submit]").click();
        await p.waitForFunction((n) => [...document.querySelectorAll(".zv-predmet[data-vrsta=naloga].zv-n-poravnano")].length >= n, n, { timeout: 15000 });
      };
      // začetki vsebine blokov v točkah strani (naloga je na y = 20), brez dviga na črtah
      const vrhovi = () =>
        p.evaluate(() =>
          [...document.querySelectorAll(".zv-predmet[data-vrsta=naloga].zv-n-poravnano")].filter((el) => el.offsetHeight > 0 && el.getBoundingClientRect().height > 0).map((el) => {
            const s = el.getBoundingClientRect().height / el.offsetHeight;
            const cs = getComputedStyle(el);
            const korak = parseFloat(cs.getPropertyValue("--zv-vr"));
            const dvig = el.classList.contains("zv-n-crte") ? parseFloat(cs.getPropertyValue("--zv-dvig")) : 0;
            const y0 = el.getBoundingClientRect().top;
            const bloki = [...el.querySelectorAll(".zv-n-glava, .zv-n-uvod > *, .zv-n-del, .zv-n-besedilo > *, .katex-display")].filter((b) => !b.parentElement.closest(".katex"));
            return { korak, lh: parseFloat(getComputedStyle(el.querySelector(".zv-n-besedilo")).lineHeight), vrhovi: [
                ...bloki.map((b) => 20 + (b.getBoundingClientRect().top - y0) / s + parseFloat(getComputedStyle(b).paddingTop) - dvig),
                // prikazana formula se konča na črti (besedilo za njo v istem odstavku sede v vrstico)
                ...[...el.querySelectorAll(".katex-display")].map((b) => 20 + (b.getBoundingClientRect().bottom - y0) / s - dvig),
              ],
            };
          }),
        );
      const preveri = (vse, korak) => {
        assert.ok(vse.some((n) => n.korak === korak), JSON.stringify(vse));
        for (const n of vse) {
          assert.equal(n.lh, n.korak, "vrstica je visoka kot kvadratek ali razmik črt");
          assert.ok(n.vrhovi.length >= 3);
          for (const y of n.vrhovi) {
            const ostanek = ((y % n.korak) + n.korak) % n.korak;
            assert.ok(Math.min(ostanek, n.korak - ostanek) < 1.01, `blok na ${y.toFixed(2)} ni na črti (${n.korak})`);
          }
        }
      };
      await dodajNalogo(1); // karo
      preveri(await vrhovi(), 20);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/41-poravnava-karo.png` });
      // nova stran s črtami, nato naloga (gre na novo stran s papirjem tekoče strani)
      await p.locator("[data-zv-nova-papir]").click();
      await p.locator('.zv-nova-stran label:has(input[value="crte"])').click();
      await p.locator(".zv-nova-stran button[type=submit]").click();
      await p.waitForFunction(() => document.querySelectorAll(".zv-slicica").length === 3);
      if ((await p.locator('.zv-slicica[aria-current="page"]').getAttribute("data-i")) !== "2") await p.locator('.zv-slicica[data-i="2"]').click();
      await p.waitForFunction(() => document.querySelector('.zv-slicica[aria-current="page"]')?.dataset.i === "2");
      await dodajNalogo(2);
      preveri((await vrhovi()).filter((n) => n.korak === 30), 30);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/42-poravnava-crte.png` });
      // glava je poravnana cela: naslov na vrhu glave, gumbi brez dodanega odmika (oblika gumba ostane)
      const glave = await p.evaluate(() =>
        [...document.querySelectorAll(".zv-predmet[data-vrsta=naloga].zv-n-poravnano .zv-n-glava")].filter((g) => g.offsetHeight > 0).map((g) => ({
          zamik: g.querySelector(".zv-n-naslov").getBoundingClientRect().top - g.getBoundingClientRect().top - parseFloat(getComputedStyle(g).paddingTop),
          odmiki: [...g.querySelectorAll("*")].filter((x) => x.style.paddingTop || x.style.paddingBottom).length,
        })),
      );
      assert.ok(glave.length >= 1);
      for (const g of glave) assert.ok(Math.abs(g.zamik) < 1 && g.odmiki === 0, JSON.stringify(g));
      // naloga, shranjena pred poravnavo (nižja višina h): ostane neporavnana in ne zraste čez pisanje pod njo
      const zid = (await p.evaluate(async (sid) => (await fetch(`/api/students/${sid}/zvezek`)).json(), a.sid)).zvezki.find((z) => z.naslov === "Poravnava").id;
      await streznik(p, a.sid, zid);
      await p.locator("[data-zv-nazaj]").click(); // zaprt zvezek (sicer bi ga odjemalec ob zaprtju shranil po svoje)
      await p.locator(".zv-seznam:not([aria-busy])").waitFor();
      await p.waitForTimeout(1500);
      const s = await p.evaluate(async ([sid, zid]) => (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json(), [a.sid, zid]);
      const st = s.strani.find((x) => x.predloga === "crte" && x.vsebina?.predmeti?.length);
      const stara = { ...st.vsebina, predmeti: st.vsebina.predmeti.map((x) => ({ ...x, h: 150 })), pr: 1, pj: 1 };
      assert.equal(await p.evaluate(async ([sid, zid, id, vsebina, razlicica]) => (await fetch(`/api/students/${sid}/zvezek/${zid}/strani/${id}`, { method: "PUT", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ vsebina, razlicica }) })).status, [a.sid, zid, st.id, stara, st.razlicica]), 200);
      await p.locator(`[data-zv-odpri="${zid}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor({ timeout: 20000 });
      await p.locator(`.zv-slicica[data-i="${s.strani.indexOf(st)}"]`).click();
      await p.waitForFunction(() => [...document.querySelectorAll(".zv-predmet[data-vrsta=naloga]")].filter((el) => el.offsetHeight === 150 && el.querySelector(".zv-n-glava")).length === 1, null, { timeout: 15000 });
      await p.waitForTimeout(500);
      const st150 = await p.evaluate(() => [...document.querySelectorAll(".zv-predmet[data-vrsta=naloga]")].filter((el) => el.offsetHeight === 150).map((el) => ({ por: el.classList.contains("zv-n-poravnano"), h: el.offsetHeight })));
      assert.deepEqual(st150, [{ por: false, h: 150 }]);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("vrste peresa (funkcija 20): kemični, nalivno, svinčnik v paleti; vrsta gre na stran in ostane na napravi", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Peresa" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      // val s pritiskom od rahlega do močnega (pisalo), v vrsti y
      // stalen pritisk 0,5: vse vrste enako debele (razlika v temnosti je le zrno in prosojnost svinčnika)
      const val = (y, id, stalen = false) =>
        p.evaluate(
          async ({ y, id, stalen }) => {
            const oder = document.querySelector(".zv-oder"), r = oder.getBoundingClientRect();
            const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
            const ev = (type, x, yy, pr) => oder.dispatchEvent(new PointerEvent(type, { bubbles: true, cancelable: true, pointerId: id, pointerType: "pen", isPrimary: true, pressure: pr, button: type === "pointermove" ? -1 : 0, buttons: type === "pointerup" ? 0 : 1, clientX: r.left + (x - kx) * ks, clientY: r.top + (yy - ky) * ks }));
            const n = 60;
            ev("pointerdown", 80, y, stalen ? 0.5 : 0.05);
            for (let i = 1; i <= n; i++) {
              const x = 80 + (i / n) * 420;
              ev("pointermove", x, y + 18 * Math.sin(i / 4), stalen ? 0.5 : 0.05 + 0.95 * Math.sin((Math.PI * i) / n));
              await new Promise((ok) => setTimeout(ok, 4));
            }
            ev("pointerup", 500, y, 0);
          },
          { y, id, stalen },
        );
      const strani = async (n) => {
        for (let k = 0; k < 100; k++) {
          const s = await streznik(p, a.sid, z.id);
          if (s.strani[0].vsebina.poteze.length === n) return s.strani[0].vsebina.poteze;
          await p.waitForTimeout(100);
        }
        assert.fail(`stran nima ${n} potez`);
      };
      const izberi = async (i) => {
        await p.locator("[data-paleta]").click();
        const g = p.locator(`.zv-paleta-okence [data-p-vrsta="${i}"]`);
        await g.click();
        assert.equal(await g.getAttribute("aria-pressed"), "true");
        return g;
      };
      // privzeto kemični
      await p.locator("[data-paleta]").click();
      assert.equal(await p.locator(".zv-paleta-okence [data-p-vrsta]").count(), 3);
      assert.equal(await p.locator('.zv-paleta-okence [data-p-vrsta="0"]').getAttribute("aria-pressed"), "true");
      await p.locator(".zv-paleta-okence button[type=submit]").click();
      await val(160, 31, true);
      await izberi(1);
      if (process.env.ZVEZEK_POSNETKI) await p.locator(".zv-paleta-okence").screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/43-peresa-paleta.png` });
      await p.locator(".zv-paleta-okence button[type=submit]").click();
      await val(300, 32);
      await izberi(2);
      await p.locator(".zv-paleta-okence button[type=submit]").click();
      await val(440, 33, true);
      const pz = await strani(3);
      assert.deepEqual(pz.map((s) => s.k), [undefined, 1, 2]);
      // nalivno: debelina sledi pritisku (od tanke do debele)
      const s1 = izZapisa(pz[1]);
      const rs = s1.pts.map((t) => polmer(s1, t[2]));
      assert.ok(Math.max(...rs) / Math.min(...rs) > 3, `${Math.max(...rs)} / ${Math.min(...rs)}`);
      // svinčnik je na platnu svetlejši od kemičnega (manj pokritih slikovnih točk ob isti barvi)
      const pokritost = await p.evaluate(() => {
        const cv = [...document.querySelectorAll(".zv-oder canvas")].find((c) => c.width > 400);
        const g = cv.getContext("2d");
        const oder = document.querySelector(".zv-oder"), r = oder.getBoundingClientRect(), cr = cv.getBoundingClientRect();
        const [kx, ky, ks] = oder.dataset.kamera.split(",").map(Number);
        const sk = cv.width / cr.width;
        const temno = (y) => {
          const x0 = Math.round((r.left - cr.left + (80 - kx) * ks) * sk), y0 = Math.round((r.top - cr.top + (y - 30 - ky) * ks) * sk);
          const d = g.getImageData(x0, y0, Math.round(420 * ks * sk), Math.round(60 * ks * sk)).data;
          let v = 0;
          for (let i = 0; i < d.length; i += 4) v += 255 - (d[i] + d[i + 1] + d[i + 2]) / 3;
          return v;
        };
        return [temno(160), temno(440)];
      });
      assert.ok(pokritost[1] < pokritost[0], `svinčnik ${pokritost[1]} < kemični ${pokritost[0]}`);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/43-peresa.png` });
      // izbira ostane na napravi
      assert.equal(JSON.parse(await p.evaluate(() => localStorage.getItem("evklid.zvezek.orodja"))).vrsta, 2);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("več oblik (funkcija 21): zadrži za ravno naredi elipso, mnogokotnik in puščico; laso zapolni lik", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Oblike" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      const strani = async (pogoj) => {
        let zadnje = null;
        for (let k = 0; k < 80; k++) {
          zadnje = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze;
          if (pogoj(zadnje)) return zadnje;
          await p.waitForTimeout(150);
        }
        assert.fail(JSON.stringify(zadnje?.map((q) => ({ r: q.r, f: q.f, n: q.t.length / 3 }))));
      };
      // elipsa (polosi 4 in 2,5 kvadratka), nagnjen štirikotnik, puščica
      const elipsa = Array.from({ length: 81 }, (_, i) => {
        const t = 0.3 + (i / 80) * (2 * Math.PI + 0.4), q = 1 + 0.03 * Math.sin(5 * t);
        return [201 + 81 * q * Math.cos(t), 199 + 49 * q * Math.sin(t)];
      });
      await poteza(p, elipsa, { zadrzi: 700, id: 41 });
      const kot = Math.PI / 6, sr = [580, 200];
      const ogl = [[-60, -60], [60, -60], [60, 60], [-60, 60], [-60, -60]].map(([x, y]) => [sr[0] + x * Math.cos(kot) - y * Math.sin(kot), sr[1] + x * Math.sin(kot) + y * Math.cos(kot)]);
      await poteza(p, ogl.slice(1).flatMap((q, i) => crta(ogl[i], q, 16, 1.2).slice(i ? 1 : 0)), { zadrzi: 700, id: 42 });
      const pot = [[81, 402], [379, 398], [347, 379], [380, 400], [348, 421]];
      await poteza(p, pot.slice(1).flatMap((q, i) => crta(pot[i], q, i ? 8 : 30, 0.8).slice(i ? 1 : 0)), { zadrzi: 700, id: 43 });
      let q = await strani((q) => q.length === 3 && q.every((s) => s.r === 1));
      const pts = q.map((s) => izZapisa(s).pts);
      assert.equal(pts[0].length, 73, "elipsa");
      const xs = pts[0].map((t) => t[0]);
      assert.ok(Math.abs(Math.min(...xs) - 120) < 1 && Math.abs(Math.max(...xs) - 280) < 1, `elipsa na kvadratke ${Math.min(...xs)}–${Math.max(...xs)}`);
      assert.equal(pts[1].length, 5, "štirikotnik (sklenjen)");
      assert.equal(pts[2].length, 5, "puščica");
      assert.deepEqual([pts[2][0].slice(0, 2), pts[2][1].slice(0, 2)], [[80, 400], [380, 400]]);
      // laso okoli elipse in puščice: zapolni le elipso (puščica ni sklenjena); drugič polnilo odstrani
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[60, 120], [420, 120], [420, 450], [60, 450], [60, 122]], { id: 44 });
      await p.locator(".zv-izbor-okence").waitFor();
      await p.locator('[data-uredi="zapolni"]').click();
      q = await strani((q) => q[0].f === 1);
      assert.equal(q[2].f, undefined, "puščica (izbrana) brez polnila");
      assert.equal(q[1].f, undefined, "štirikotnik ni v izboru");
      await p.locator('[data-uredi="zapolni"]').click();
      await strani((q) => q[0].f === undefined);
      await p.locator("[data-razveljavi]").click();
      await strani((q) => q[0].f === 1);
      // razveljavi počisti izbor: okence se skrije
      await p.locator(".zv-izbor-okence").waitFor({ state: "hidden" });
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/44-oblike.png` });
      // izbor brez sklenjenega lika: namig
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[70, 370], [395, 370], [395, 430], [70, 430], [70, 372]], { id: 45 });
      await p.locator(".zv-izbor-okence").waitFor();
      await p.locator('[data-uredi="zapolni"]').click();
      await p.locator("#toast", { hasText: SL["zv.sel.fillNone"] }).waitFor();
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("bralnik strani (pregled #1498): zastarel prepis rokopisa se ne pokaže in ne bere; nov prepis se prebere", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Branje" } })).body.zvezek;
    const s = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    const pz = (x, y) => ({ o: "pero", b: "modra", d: 0, t: [x * 4, y * 4, 50, 8, 0, 0, 8, 4, 2, 60, 30, 3] });
    const predmeti = [{ vrsta: "namig", id: "n1", x: 100, y: 300, vnos: "Tipkano ostane.", c: 1, v: 20, w: 300 }];
    const r = await a.c(`${pot}/${z.id}/strani/${s.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [pz(30, 30), pz(60, 30), pz(90, 30)], predmeti, pr: 1, pj: 1, pf: 1, pt: 1 }, razlicica: 1 } });
    assert.equal(r.status, 200);
    const razlicica = r.body.razlicica;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true });
    try {
      // prepis prejšnje različice (x = 2); nov prepis čaka, dokler ga test ne spusti
      await p.route(`**/zvezek/${z.id}/prepisi`, (rt) => rt.fulfill({ json: { prepisi: [{ sid: s.id, razlicica: razlicica - 1, besedilo: "x = 2" }] } }));
      let spusti;
      const nov = new Promise((ok) => (spusti = ok));
      await p.route("**/zvezek/prepis", async (rt) => rt.fulfill({ json: await nov }));
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      await p.evaluate(() => {
        window.__izreceno = [];
        const ss = {
          getVoices: () => [{ lang: "sl-SI", name: "Test", localService: true }],
          addEventListener() {},
          removeEventListener() {},
          cancel() {},
          speak(u) {
            window.__izreceno.push(u.text);
            setTimeout(() => (u.onstart?.(), u.onend?.()), 10);
          },
        };
        Object.defineProperty(window, "speechSynthesis", { value: ss, configurable: true });
        window.SpeechSynthesisUtterance = class {
          constructor(text) {
            this.text = text;
          }
        };
      });
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.waitForTimeout(450);
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.locator('.zv-moznosti-okence [data-akcija="beri"]').click();
      const okno = p.locator(".zv-bralnik-okence");
      await okno.waitFor();
      const besedilo = okno.locator(".zv-bralnik-besedilo");
      await p.waitForFunction(() => /Berem rokopis/.test(document.querySelector(".zv-bralnik-stanje")?.textContent || ""), null, { timeout: 5000 });
      await p.waitForTimeout(300); // seznam prepisov (star) je naložen
      assert.deepEqual(await besedilo.locator(".zv-bralnik-vir").allTextContents(), ["Namig"], "star prepis ni prikazan");
      assert.doesNotMatch(await besedilo.textContent(), /x = 2/);
      await okno.locator('[data-bralnik="glas"]').click();
      await p.waitForFunction(() => window.__izreceno.length === 1, null, { timeout: 5000 });
      assert.deepEqual(await p.evaluate(() => window.__izreceno), ["Tipkano ostane."]);
      await p.waitForFunction(() => document.querySelector('[data-bralnik="glas"]')?.textContent.trim() === "Preberi na glas", null, { timeout: 5000 });
      // prepis te različice prispe: bralnik ga pokaže in prebere
      spusti({ besedilo: "x = 3", razlicica });
      await p.waitForFunction(() => /x = 3/.test(document.querySelector(".zv-bralnik-besedilo")?.textContent || ""), null, { timeout: 5000 });
      assert.doesNotMatch(await okno.locator(".zv-bralnik-stanje").textContent(), /Berem rokopis/);
      await okno.locator('[data-bralnik="glas"]').click();
      await p.waitForFunction(() => window.__izreceno.length >= 3, null, { timeout: 5000 });
      const drugic = (await p.evaluate(() => window.__izreceno)).slice(1);
      assert.ok(drugic.includes("x je enako 3"), JSON.stringify(drugic));
      assert.ok(!drugic.some((x) => /enako 2/.test(x)), JSON.stringify(drugic));
      await okno.locator('button[value="ok"]').click();
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});
test("bralnik strani (ideja 40): možnosti strani → Preberi stran: velika pisava (ostane na napravi), branje na glas z besedami za matematiko", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Branje" } })).body.zvezek;
    const s = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    const predmeti = [
      { vrsta: "racun", id: "r1", x: 100, y: 200, vnos: "x^2 - 4 = 0", c: 1, v: 28 },
      { vrsta: "namig", id: "n1", x: 100, y: 300, vnos: "Pomisli na razliko kvadratov.", c: 1, v: 20, w: 300 },
    ];
    assert.equal((await a.c(`${pot}/${z.id}/strani/${s.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [], predmeti, pr: 1, pj: 1, pf: 1, pt: 1 }, razlicica: 1 } })).status, 200);
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      // govor brskalnika: zapomni si izgovorjeno (brez zvoka)
      await p.evaluate(() => {
        window.__izreceno = [];
        // kot Chrome: cancel() sproži onerror »interrupted« na izgovoru, ki teče
        let tece = null;
        const ss = {
          getVoices: () => [{ lang: "sl-SI", name: "Test", localService: true }],
          addEventListener() {},
          removeEventListener() {},
          cancel() {
            const u = tece;
            tece = null;
            u?.onerror?.({ error: "interrupted" });
          },
          speak(u) {
            window.__izreceno.push({ besedilo: u.text, jezik: u.lang });
            tece = u;
            setTimeout(() => tece === u && (u.onstart?.(), setTimeout(() => tece === u && ((tece = null), u.onend?.()), window.__trajanje || 30)), 10);
          },
        };
        Object.defineProperty(window, "speechSynthesis", { value: ss, configurable: true });
        window.SpeechSynthesisUtterance = class {
          constructor(text) {
            this.text = text;
          }
        };
      });
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.waitForTimeout(450);
      await p.locator('.zv-slicica[data-i="0"]').click();
      await p.locator(".zv-moznosti-okence").waitFor();
      await p.locator('.zv-moznosti-okence [data-akcija="beri"]').click();
      const okno = p.locator(".zv-bralnik-okence");
      await okno.waitFor();
      const besedilo = okno.locator(".zv-bralnik-besedilo");
      assert.deepEqual(await besedilo.locator(".zv-bralnik-vir").allTextContents(), ["Račun", "Namig"]);
      assert.match(await besedilo.locator("p").nth(1).textContent(), /Pomisli na razliko kvadratov\./);
      // račun kot formula (KaTeX), za bralnik zaslona zapis
      await besedilo.locator(".katex").first().waitFor({ timeout: 10000 });
      // KaTeX z MathML (bralnik zaslona prebere formulo)
      assert.equal(await besedilo.locator('[data-k="0"] .katex-mathml').count(), 1);
      assert.equal(await besedilo.evaluate((x) => x.style.fontSize), "26px");
      await okno.locator('[data-bralnik="vec"]').click();
      await okno.locator('[data-bralnik="vec"]').click();
      assert.equal(await besedilo.evaluate((x) => x.style.fontSize), "34px");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/71-bralnik.png` });
      await okno.locator('[data-bralnik="glas"]').click();
      await p.waitForFunction(() => window.__izreceno.length === 2, null, { timeout: 5000 });
      assert.deepEqual(await p.evaluate(() => window.__izreceno), [
        { besedilo: "x na kvadrat minus 4 je enako 0", jezik: "sl-SI" },
        { besedilo: "Pomisli na razliko kvadratov.", jezik: "sl-SI" },
      ]);
      // po koncu je gumb spet »Preberi na glas«
      await p.waitForFunction(() => document.querySelector('[data-bralnik="glas"]')?.textContent.trim() === "Preberi na glas", null, { timeout: 5000 });
      // dvojni dotik: drugi ustavi; branje ne teče naprej (tudi ne po zaprtju) in ne začne drugič
      await p.evaluate(() => (window.__trajanje = 2000));
      await okno.locator('[data-bralnik="glas"]').click();
      await okno.locator('[data-bralnik="glas"]').click();
      await p.waitForTimeout(300);
      assert.equal(await p.evaluate(() => window.__izreceno.length), 3, "po ustavitvi nič več");
      assert.equal(await okno.locator('[data-bralnik="glas"]').textContent(), "Preberi na glas");
      assert.equal(await besedilo.locator("p[aria-current]").count(), 0);
      // orodja ostanejo na zaslonu, pomika se le besedilo
      const orodja = await okno.locator(".zv-bralnik-orodja").boundingBox();
      assert.ok(orodja.y >= 0, "orodja vidna");
      await okno.locator('button[value="ok"]').click();
      // velikost pisave ostane na napravi
      assert.equal(await p.evaluate(() => localStorage.getItem("evklid.zvezek.bralnik")), "34");
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("predstavitev (ideja 42): ena stran čez cel zaslon, naprej in nazaj s tipkami, laserski kazalec zbledi in se ne shrani", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const pot = `/api/students/${a.sid}/zvezek`;
    const z = (await a.c(pot, { method: "POST", body: { naslov: "Predstavitev" } })).body.zvezek;
    const s = (await a.c(`${pot}/${z.id}`)).body.strani[0];
    const pz = (x, y) => ({ o: "pero", b: "modra", d: 0, t: [x * 4, y * 4, 50, 8, 0, 0, 8, 4, 2, 60, 30, 3] });
    assert.equal((await a.c(`${pot}/${z.id}/strani/${s.id}`, { method: "PUT", body: { vsebina: { v: 1, poteze: [pz(100, 100), pz(200, 300)], predmeti: [], pr: 1, pj: 1, pf: 1, pt: 1 }, razlicica: 1 } })).status, 200);
    await a.c(`${pot}/${z.id}/strani`, { method: "POST", body: {} });
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 1280, height: 720 } });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      const shranjeno = async () => (await a.c(`${pot}/${z.id}`)).body.strani.map((x) => x.razlicica);
      const prej = await shranjeno();
      // povečava in vodoravni pomik (navpično gre pogled na vrh strani, na kateri je predstavitev končala)
      const kamera = () => p.evaluate(() => document.querySelector(".zv-oder").dataset.kamera.split(",").filter((_, k) => k !== 1).join());
      const kameraPrej = await kamera();
      await p.locator("[data-zv-predstavi]").click();
      await p.locator(".zv-urejevalnik.zv-predstavitev").waitFor();
      assert.equal(await p.locator(".zv-glava").isVisible(), false);
      assert.equal(await p.locator(".zv-predstavitev-stran").textContent(), "1 / 2");
      // cela pokončna stran na ležečem zaslonu (višina strani ≤ višina zaslona)
      await p.waitForFunction(() => {
        const s = Number(document.querySelector(".zv-oder").dataset.kamera.split(",")[2]);
        return s * 1120 <= innerHeight + 1 && s * 1120 > innerHeight * 0.9;
      }, null, { timeout: 5000 });
      // laser: rdeča sled, ki zbledi
      const laser = p.locator(".zv-laser");
      const box = await laser.boundingBox();
      await p.mouse.move(box.x + 500, box.y + 300);
      await p.mouse.down();
      for (let k = 1; k <= 10; k++) await p.mouse.move(box.x + 500 + k * 20, box.y + 300 + k * 5);
      const rdecih = () =>
        p.evaluate(() => {
          const cv = document.querySelector(".zv-laser");
          const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
          let n = 0;
          for (let i = 0; i < d.length; i += 4) if (d[i + 3] > 60 && d[i] > 200 && d[i + 1] < 120) n++;
          return n;
        });
      await p.waitForFunction(() => {
        const cv = document.querySelector(".zv-laser");
        const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
        let n = 0;
        for (let i = 0; i < d.length; i += 4) if (d[i + 3] > 60 && d[i] > 200 && d[i + 1] < 120) n++;
        return n > 100;
      }, null, { timeout: 3000 });
      assert.ok((await rdecih()) > 100, "rdeča sled");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/72-predstavitev.png` });
      await p.mouse.up();
      await p.waitForFunction(() => {
        const cv = document.querySelector(".zv-laser");
        const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
        for (let i = 3; i < d.length; i += 4) if (d[i] > 0) return false;
        return true;
      }, null, { timeout: 3000 });
      // pregled #1515: sled ne ostane na naslednji strani; poteza, ki teče, na novi strani riše naprej
      const vidnih = () =>
        p.evaluate(() => {
          const cv = document.querySelector(".zv-laser");
          const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
          let n = 0;
          for (let i = 3; i < d.length; i += 4) if (d[i] > 0) n++;
          return n;
        });
      await p.mouse.move(box.x + 300, box.y + 300);
      await p.mouse.down();
      for (let k = 1; k <= 10; k++) await p.mouse.move(box.x + 300 + k * 20, box.y + 300);
      await p.waitForFunction(() => {
        const cv = document.querySelector(".zv-laser");
        const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
        let n = 0;
        for (let i = 0; i < d.length; i += 4) if (d[i + 3] > 60 && d[i] > 200 && d[i + 1] < 120) n++;
        return n > 100;
      }, null, { timeout: 3000 });
      await p.keyboard.press("ArrowRight");
      assert.equal(await p.locator(".zv-predstavitev-stran").textContent(), "2 / 2");
      assert.equal(await vidnih(), 0, "nova stran je čista");
      for (let k = 1; k <= 10; k++) await p.mouse.move(box.x + 500, box.y + 300 + k * 20);
      await p.waitForFunction(() => {
        const cv = document.querySelector(".zv-laser");
        const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
        for (let i = 3; i < d.length; i += 4) if (d[i] > 0) return true;
        return false;
      }, null, { timeout: 3000 });
      await p.mouse.up();
      await p.keyboard.press("ArrowLeft");
      assert.equal(await p.locator(".zv-predstavitev-stran").textContent(), "1 / 2");
      assert.equal(await vidnih(), 0, "nazaj: stran je čista");
      // naprej in nazaj; preslednica vedno naprej (tudi ko ima fokus gumb »nazaj«)
      await p.keyboard.press(" ");
      assert.equal(await p.locator(".zv-predstavitev-stran").textContent(), "2 / 2");
      await p.keyboard.press(" ");
      assert.equal(await p.locator(".zv-predstavitev-stran").textContent(), "2 / 2");
      assert.equal(await p.locator('[data-pr="naprej"]').isDisabled(), true);
      await p.keyboard.press("PageUp");
      assert.equal(await p.locator(".zv-predstavitev-stran").textContent(), "1 / 2");
      // Esc konča; na strani se ni nič spremenilo, povečava je kot prej
      await p.keyboard.press("Escape");
      await p.locator(".zv-urejevalnik.zv-predstavitev").waitFor({ state: "detached" });
      // pogled se vrne po izhodu iz celega zaslona (asinhrono)
      await p.waitForFunction((k) => document.querySelector(".zv-oder").dataset.kamera.split(",").filter((_, j) => j !== 1).join() === k, kameraPrej, { timeout: 3000 }).catch(() => {});
      assert.equal(await kamera(), kameraPrej);
      // glava in trak strani spet vidna (orodij na računalniku ni: zvezek je tam samo za gledanje)
      assert.equal(await p.locator(".zv-glava").isVisible(), true);
      assert.equal(await p.locator(".zv-trak").isVisible(), true);
      assert.equal(await p.locator(".zv-predstavitev-plast").count(), 0);
      assert.equal(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze), "2");
      // End in ✕: konča na zadnji strani; fokus nazaj na gumb predstavitve
      await p.locator("[data-zv-predstavi]").click();
      await p.locator(".zv-urejevalnik.zv-predstavitev").waitFor();
      await p.keyboard.press("End");
      assert.equal(await p.locator(".zv-predstavitev-stran").textContent(), "2 / 2");
      assert.equal(await p.evaluate(() => document.activeElement?.dataset.pr), "nazaj", "fokus z onemogočenega »naprej«");
      await p.locator('[data-pr="konec"]').click();
      await p.locator(".zv-urejevalnik.zv-predstavitev").waitFor({ state: "detached" });
      assert.equal(await p.evaluate(() => document.activeElement?.hasAttribute("data-zv-predstavi")), true);
      assert.equal(await p.locator('.zv-slicica[aria-current="page"]').getAttribute("data-i"), "1");
      await p.waitForTimeout(1500);
      assert.deepEqual(await shranjeno(), prej);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("predstavitev (ideja 42) na tablici: tipke za urejanje ne spremenijo strani, izbor se počisti", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Tablica" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true, deviceScaleFactor: 1 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      await poteza(p, crta([100, 100], [300, 160], 24, 1), { id: 61 });
      const st = async (n) => {
        for (let k = 0; k < 60; k++) {
          if ((await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze.length === n) return;
          await p.waitForTimeout(150);
        }
        assert.fail(`ni ${n} potez`);
      };
      await st(1);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[80, 80], [320, 80], [320, 180], [80, 180], [80, 82]], { id: 62 });
      await p.locator(".zv-izbor-okence").waitFor();
      await p.locator("[data-zv-predstavi]").click();
      await p.locator(".zv-urejevalnik.zv-predstavitev").waitFor();
      for (const k of ["Delete", "Backspace", "Control+z", "Meta+z", "Control+x"]) await p.keyboard.press(k);
      await p.keyboard.press("Escape");
      await p.locator(".zv-urejevalnik.zv-predstavitev").waitFor({ state: "detached" });
      assert.equal(await p.locator(".zv-izbor-okence").isVisible(), false);
      assert.equal(await p.evaluate(() => document.querySelector(".zv-urejevalnik").dataset.poteze), "1");
      await p.waitForTimeout(1200);
      await st(1);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("uredi diagram (ideja 43): skica sile na telo → pravokotnik in navpična puščica iz središča; Razveljavi vrne skico", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Diagram" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      const strani = async (pogoj) => {
        let zadnje = null;
        for (let k = 0; k < 80; k++) {
          zadnje = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze;
          if (pogoj(zadnje)) return zadnje;
          await p.waitForTimeout(150);
        }
        assert.fail(JSON.stringify(zadnje?.map((q) => ({ r: q.r, n: q.t.length / 3 }))));
      };
      const pot = (ogl, korak = 8) => ogl.slice(1).flatMap((q, i) => crta(ogl[i], q, Math.max(2, Math.round(Math.hypot(q[0] - ogl[i][0], q[1] - ogl[i][1]) / korak)), 1.2).slice(i ? 1 : 0));
      await poteza(p, pot([[300, 300], [500, 302], [498, 420], [301, 418], [303, 301]]), { id: 51 }); // telo
      await poteza(p, pot([[404, 364], [409, 540]]), { id: 52 }); // sila
      await poteza(p, pot([[394, 522], [409, 541], [424, 521]], 3), { id: 53 }); // konica posebej
      await strani((q) => q.length === 3);
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/73a-skica.png` });
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[270, 270], [540, 270], [540, 580], [270, 580], [270, 272]], { id: 54 });
      await p.locator(".zv-izbor-okence").waitFor();
      await p.locator('[data-uredi="diagram"]').click();
      await p.locator("#toast", { hasText: SL["zv.sel.diagramDone"] }).waitFor();
      const q = await strani((q) => q.length === 2 && q.every((s) => s.r === 1));
      const [telo, sila] = q.map((s) => izZapisa(s).pts.map(([x, y]) => [Math.round(x * 10) / 10, Math.round(y * 10) / 10]));
      assert.deepEqual(telo[0], [300, 300], "pravokotnik na karu");
      assert.equal(sila.length, 5, "puščica (daljica in konica v eni potezi)");
      assert.deepEqual(sila[0], [400, 360], "prijemališče v središču telesa");
      assert.equal(sila[1][0], 400, "navpično");
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/73-diagram.png` });
      await p.locator("[data-razveljavi]").click();
      await strani((q) => q.length === 3 && q.every((s) => !s.r));
      // izbor z le besedilom (brez likov): namig
      await p.locator('[data-orodje="pero"]').click();
      await poteza(p, pot([[600, 100], [604, 118], [612, 102]], 3), { id: 55 });
      await strani((q) => q.length === 4);
      await p.locator('[data-orodje="laso"]').click();
      await poteza(p, [[590, 90], [630, 90], [630, 130], [590, 130], [590, 92]], { id: 56 });
      await p.locator(".zv-izbor-okence").waitFor();
      await p.locator('[data-uredi="diagram"]').click();
      await p.locator("#toast", { hasText: SL["zv.sel.diagramNone"] }).waitFor();
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
});

test("tabla (ideja 44): velika ploskev se odpre na sredini v naravni velikosti, piše se kjer koli, pomanjša se na celo", opts, async () => {
  await withServer(async ({ base, signup }) => {
    const a = await signup(A);
    const z = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Miselni vzorec", format: "tabla", predloga: "tocke" } })).body.zvezek;
    const { ctx, p, napake } = await odpri(base, a, { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true });
    try {
      await naJaz(p);
      await p.locator("#me-zvezek").click();
      await p.locator(`[data-zv-odpri="${z.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      const kamera = () => p.evaluate(() => document.querySelector(".zv-oder").dataset.kamera.split(",").map(Number));
      const [kx, ky, ks] = await kamera();
      // povečava kot pri strani A4 na tem zaslonu (pisava enako velika), ne cela tabla
      assert.ok(Math.abs(ks - Math.min(1, (820 - 48) / 800)) < 0.01, `povečava ${ks}`);
      const sredina = await p.evaluate(() => {
        const r = document.querySelector(".zv-oder").getBoundingClientRect();
        return [r.width / 2, r.height / 2];
      });
      assert.ok(Math.abs(kx + sredina[0] / ks - 1600) < 2 && Math.abs(ky + sredina[1] / ks - 1200) < 2, `sredina table ${kx},${ky}`);
      // poteza na sredini table se shrani v točkah table
      await poteza(p, crta([1500, 1150], [1700, 1250], 24, 1), { id: 71 });
      let q = null;
      for (let k = 0; k < 60 && !q?.length; k++) {
        q = (await streznik(p, a.sid, z.id)).strani[0].vsebina.poteze;
        if (!q.length) await p.waitForTimeout(150);
      }
      const t = izZapisa(q[0]).pts;
      assert.ok(Math.abs(t[0][0] - 1500) < 3 && Math.abs(t[0][1] - 1150) < 3, `poteza na tabli ${t[0]}`);
      // dva prsta pomanjšata do cele table (najmanjša povečava: tabla v celoti na zaslonu)
      await p.evaluate(() => {
        const oder = document.querySelector(".zv-oder");
        oder.dispatchEvent(new WheelEvent("wheel", { bubbles: true, cancelable: true, deltaY: 4000, ctrlKey: true, clientX: 410, clientY: 500 }));
      });
      // do cele table na zaslonu (ne le do pol prileganja)
      await p.waitForFunction(() => {
        const o = document.querySelector(".zv-oder"), r = o.getBoundingClientRect();
        return Number(o.dataset.kamera.split(",")[2]) <= 0.95 * Math.min(r.width / 3200, r.height / 2400) + 0.002;
      }, null, { timeout: 3000 });
      if (process.env.ZVEZEK_POSNETKI) await p.screenshot({ path: `${process.env.ZVEZEK_POSNETKI}/74-tabla.png` });
      // zvezek A4 z dodano tablo: strani A4 ostanejo v velikosti A4 (prej ¼ širine), tudi ob ponovnem odprtju
      const z2 = (await a.c(`/api/students/${a.sid}/zvezek`, { method: "POST", body: { naslov: "Mešan", predloga: "karo" } })).body.zvezek;
      const r = await a.c(`/api/students/${a.sid}/zvezek/${z2.id}/strani`, { method: "POST", body: { format: "tabla" } });
      assert.equal(r.status, 201);
      await p.locator(".zv-nazaj").click();
      await p.locator(`[data-zv-odpri="${z2.id}"]`).click();
      await p.locator(".zv-urejevalnik .zv-oder").waitFor();
      await p.waitForFunction(() => document.querySelector(".zv-oder").dataset.kamera);
      const [, , ks2] = await kamera();
      assert.ok(Math.abs(ks2 - Math.min(1.5, (820 - 48) / 800)) < 0.01, `povečava v mešanem zvezku ${ks2}`);
      assert.deepEqual(napake, []);
    } finally {
      await ctx.close();
    }
  });
  const imena = (await import("../public/zvezek/poteza.js")).IMENA_FORMATOV;
  assert.ok(imena.includes("tabla"));
});
