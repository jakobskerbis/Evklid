// Pomočnik za brskalniške teste Zvezka (test/zvezek-brskalnik-*.test.js, prej ena datoteka zvezek-brskalnik.test.js):
// Chromium, strežnik z računi v procesu (račun z Zvezkom in brez), odpiranje strani, sintetične poteze pisala in prsta.
import assert from "node:assert/strict";
import crypto from "node:crypto";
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
export const C = "brez@primer.si";
export async function withServer(fn, mozn = {}) {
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
export async function odpri(base, racun, kontekst) {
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
// Ravnilo, šestilo, kotomer: do 1099 px pod gumbom »Pripomočki« (okence), širše v vrstici.
export async function pripomocek(p, ime) {
  if ((await p.locator("[data-prip]").isVisible()) && !(await p.locator(".zv-orodja.zv-prip-odprt").count())) await p.locator("[data-prip]").click();
  await p.locator(`[data-${ime}]`).click();
}
export async function naJaz(p) {
  await p.evaluate(() => (document.querySelector('#tabbar [data-view="me"]:not([hidden])') || document.querySelector("#me-tab-top") || document.querySelector('[data-view="me"]'))?.click());
  await p.waitForSelector("#view-me:not([hidden])", { timeout: 20000 });
}
// Poteza s sintetičnimi dogodki kazalca (pisalo, prst ali miška) v točkah strani 1 (pretvorba s kamero pogona).
export async function poteza(p, tocke, { tip = "pen", id = 7, zadrzi = 0, gumb = 0, pauza = 4 } = {}) {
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
export const crta = (a, b, n = 24, amp = 0) => Array.from({ length: n + 1 }, (_, i) => [a[0] + ((b[0] - a[0]) * i) / n + amp * Math.sin(i * 1.7), a[1] + ((b[1] - a[1]) * i) / n + amp * Math.cos(i * 2.3)]);
export const poteze = (p) => p.evaluate(() => Number(document.querySelector(".zv-urejevalnik")?.dataset.poteze ?? -1));
// Shranjeno na strežniku (po samodejnem shranjevanju).
// Zvezek s strežnika; tabla iz kosov (korak 9) ima v vsebina.poteze in .predmeti črnilo vseh kosov (po kosih, kot
// kazalo: vrstica za vrstico), kot bi bila v enem zapisu.
export async function streznik(p, sid, zid) {
  await p.waitForFunction(() => document.querySelector(".zv-stanje")?.dataset.stanje === "saved", null, { timeout: 15000 });
  return zvezekSStreznika(p, sid, zid);
}
export const zvezekSStreznika = (p, sid, zid) =>
  p.evaluate(async ([sid, zid]) => {
    const r = await (await fetch(`/api/students/${sid}/zvezek/${zid}`)).json();
    for (const st of r.strani || []) {
      if (!Array.isArray(st.kosi)) continue;
      const pot = `/api/students/${sid}/zvezek/${zid}/strani/${st.id}/kosi`;
      const kosi = [];
      for (let i = 0; i < st.kosi.length; i += 32) kosi.push(...(await (await fetch(`${pot}?k=${encodeURIComponent(st.kosi.slice(i, i + 32).map((v) => `${v[0]},${v[1]}`).join(";"))}`)).json()).kosi);
      st.vsebina = { ...st.vsebina, poteze: kosi.flatMap((k) => k.vsebina?.poteze || []), predmeti: kosi.flatMap((k) => k.vsebina?.predmeti || []) };
    }
    return r;
  }, [sid, zid]);
// počaka, da ima stran i na strežniku n potez (tudi tabla iz kosov)
export async function potezNaStrezniku(p, sid, zid, n, i = 0) {
  for (let k = 0; k < 300; k++) {
    if ((await zvezekSStreznika(p, sid, zid)).strani[i]?.vsebina?.poteze?.length === n) return;
    await new Promise((ok) => setTimeout(ok, 50));
  }
  assert.fail(`stran ${i} nima ${n} potez`);
}
// Pregled PR #1280 (točke 1, 2, 4): stran, ki je strežnik ne sprejme, ne izgine; poteza čez mejo točk se razdeli;
// brisanje baze ni blokirano, izbris profila pobriše njegove strani z naprave.
export const vrstaNaNapravi = (p) =>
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
// Nastavitve zvezka (ideja 18, j 5. 12. 2026): pisanje s pisalom, s prstom ali samodejno
export const pisanje = {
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
// Kratek dotik z več prsti (sintetični dogodki); premik: koliko se prsti razmaknejo, trajanje: med prvim dol in zadnjim
// gor, zamik: med pristanki prstov, na: točka na strani za prvi prst, preklic: prvi prst konča s pointercancel.
export async function dotikPrstov(p, n, { premik = 0, trajanje = 80, zamik = 0, na = null, preklic = false } = {}) {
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
