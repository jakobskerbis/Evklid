// Pomočnik za brskalniške teste Zvezka 2 (test/zvezek-evklid-*.test.js, prej ena datoteka zvezek-evklid.test.js):
// Chromium, strežnik z ponaredkom branja (calc/read), odpiranje zvezka, poteze pisala in zapis računa.
import assert from "node:assert/strict";
import crypto from "node:crypto";
import fs from "node:fs";
import { createRequire } from "node:module";
import { openDb } from "../server/db.js";
import { createApp } from "../server/app.js";

const require = createRequire(import.meta.url);
export let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
export const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 240000 };
export const quiet = { error() {}, warn() {}, info() {}, log() {} };
export const YEAR = new Date().getFullYear();
export const A = "zvezek@primer.si";
export const POSNETKI = process.env.ZVEZEK_POSNETKI || ""; // mapa za posnetke (ročni pregled), prazno = brez
export async function withServer(prepisi, fn, { namigi = [], skice = [], rokopisi = [], crkovanja = [] } = {}) {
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
  // Ponaredek preverjanja črkovanja: naslednji seznam popravkov (popolno privzeto da, zamik v ms); zapomni si število besed.
  const zvezekCrkovanjeFn = async ({ besed, imageBase64 }) => {
    if (POSNETKI) fs.writeFileSync(`${POSNETKI}/79-crkovanje-slika.png`, Buffer.from(imageBase64, "base64")); // slika za model (ročni pregled)
    const o = crkovanja.length ? crkovanja.shift() : null;
    if (o) o.besed = besed;
    if (o?.zamik) await new Promise((r) => setTimeout(r, o.zamik));
    return { popravki: o?.popravki ?? null, popolno: o?.popolno ?? true, usage: null, model: "ponaredek" };
  };
  const app = createApp(store, { accounts: true, scheduler: false, log: quiet, readCalcFn, zvezekNamigFn, zvezekSkicaFn, zvezekPrepisFn, zvezekCrkovanjeFn });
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
export async function odpri(base, racun, kontekst = {}) {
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
export async function vZvezek(p) {
  await p.evaluate(() => (document.querySelector('#tabbar [data-view="me"]:not([hidden])') || document.querySelector('[data-view="me"]'))?.click());
  await p.waitForSelector("#view-me:not([hidden])", { timeout: 20000 });
  await p.locator("#me-zvezek").waitFor({ state: "visible", timeout: 20000 });
  await p.locator("#me-zvezek").click();
}
// Poteza s sintetičnimi dogodki kazalca v točkah strani 1 (pretvorba s kamero pogona).
export async function poteza(p, tocke, { tip = "pen", id = 7 } = {}) {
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
export const crta = (a, b, n = 16) => Array.from({ length: n + 1 }, (_, i) => [a[0] + ((b[0] - a[0]) * i) / n, a[1] + ((b[1] - a[1]) * i) / n]);
// Laso: elipsa okoli okvirja (cx, cy, rx, ry).
export const elipsa = (cx, cy, rx, ry, n = 40) => Array.from({ length: n + 1 }, (_, i) => [cx + rx * Math.cos((2 * Math.PI * i) / n), cy + ry * Math.sin((2 * Math.PI * i) / n)]);
// »2+3·4« narisano s črtami (vsebina ni pomembna: branje je ponaredek).
export async function napisiRacun(p, x = 100, y = 200) {
  await poteza(p, [...crta([x, y], [x + 20, y]), ...crta([x + 20, y], [x, y + 30]).slice(1), ...crta([x, y + 30], [x + 22, y + 30]).slice(1)]);
  await poteza(p, crta([x + 32, y + 15], [x + 52, y + 15]));
  await poteza(p, crta([x + 42, y + 5], [x + 42, y + 25]));
  await poteza(p, crta([x + 62, y], [x + 82, y + 30]));
}
export async function streznik(p, sid, zid) {
  await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "saved", null, { timeout: 15000 });
  return p.evaluate(async ([sid, zid]) => (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json(), [sid, zid]);
}
export const zelenihTock = (p, sel) =>
  p.evaluate((sel) => {
    const cv = document.querySelector(sel);
    if (!cv) return -1;
    const d = cv.getContext("2d").getImageData(0, 0, cv.width, cv.height).data;
    let n = 0;
    for (let i = 0; i < d.length; i += 4) if (d[i + 1] > 100 && d[i] < 80 && d[i + 2] < 120) n++;
    return n;
  }, sel);
export const posnetek = async (p, ime) => POSNETKI && (fs.mkdirSync(POSNETKI, { recursive: true }), await p.screenshot({ path: `${POSNETKI}/${ime}.png` }));
