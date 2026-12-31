// AUDIT-330 (ostanek): prvi odgovori iz učbenika, ki jih strežnik ob odjavi ne sprejme, se ne izbrišejo tiho. Učenec
// dobi vprašanje; »Prekliči« pusti odgovor na napravi in učenca prijavljenega. Prava aplikacija v Chromiumu, obe poti
// odjave (zavihek Račun in zaslon zaklenjenega profila). Merilo: tiho izgubljeni odgovori (manjše je boljše, cilj 0).
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { loadLesson } from "../../server/vsebina/textbook.js";
import SL from "../../public/i18n/sl.js";

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 240000 };
test.after(() => chromium?.close());

const TEMA = "FIZ-OS-9/upor-in-ohmov-zakon";
const danes = () => new Date().toISOString().slice(0, 10);
const A = "ucbenik@primer.si";
const GESLO = "geslo1234";

test("AUDIT-330: odjava vpraša, preden izbriše odgovor iz učbenika, ki ga strežnik ni sprejel", opts, async () => {
  const store = openDb(":memory:");
  const server = createApp(store, { accounts: true, scheduler: false, log: { error() {}, warn() {}, info() {}, log() {} } }).listen(0);
  await new Promise((ok) => server.once("listening", ok));
  const base = `http://127.0.0.1:${server.address().port}`;
  let jar = {};
  const c = async (path, body, method = "POST") => {
    const res = await fetch(base + path, { method, redirect: "manual", headers: { "Content-Type": "application/json", cookie: Object.entries(jar).map(([k, v]) => `${k}=${v}`).join("; ") }, body: body ? JSON.stringify(body) : undefined });
    for (const ck of res.headers.getSetCookie()) {
      const [kv] = ck.split(";");
      jar[kv.slice(0, kv.indexOf("="))] = kv.slice(kv.indexOf("=") + 1);
    }
    return { status: res.status, body: await res.json().catch(() => null) };
  };
  const zapisi = () => store.db.prepare("SELECT COALESCE(SUM(n), 0) AS n FROM skill_results WHERE source = 'lesson'").get().n;
  const vprasanja = loadLesson(TEMA).checks.map((v, q) => ({ v, q })).filter(({ v }) => Array.isArray(v.options) && Number.isInteger(v.correct));
  const vrsta = (n, od = 0) => vprasanja.slice(od, od + n).map(({ v, q }) => ({ o: v.correct, topic: TEMA, q, dan: danes() }));
  assert.ok(vprasanja.length >= 3);

  // Nova naprava s prijavljenim računom in (izpad) strežnikom, ki odgovorov ne sprejme. cakaj(n): n čakajočih odgovorov,
  // šele po zagonu, ker ta pobriše podatke, ki niso od prijavljenega računa (checkOwner).
  const naprava = async (sid, fn) => {
    const ctx = await chromium.newContext({ locale: "sl-SI", serviceWorkers: "block", reducedMotion: "reduce", viewport: { width: 390, height: 844 } });
    await ctx.addCookies(Object.entries(jar).map(([name, value]) => ({ name, value, url: base })));
    const p = await ctx.newPage();
    const o = { p, izpad: true, dialogi: [], sprejmi: false, napake: [], cakaj: (n, od) => p.evaluate(([k, v]) => localStorage.setItem(k, JSON.stringify(v)), [`evklid.offline.prvi.${sid}`, vrsta(n, od)]), naNapravi: () => p.evaluate((k) => JSON.parse(localStorage.getItem(k) || "[]").length, `evklid.offline.prvi.${sid}`) };
    p.on("pageerror", (e) => o.napake.push(e.message));
    p.on("dialog", (d) => (o.dialogi.push(d.message()), o.sprejmi ? d.accept() : d.dismiss()));
    await p.route("**/lesson-check", (r) => (o.izpad ? r.fulfill({ status: 503, contentType: "text/html", body: "ni na voljo" }) : r.continue()));
    try {
      await p.goto(base + "/manifest.webmanifest");
      await p.evaluate(
        (sid) => {
          localStorage.setItem("evklid.tour", "done");
          localStorage.setItem("evklid.lang", "sl");
          localStorage.setItem("studentId", String(sid));
        },
        sid,
      );
      await p.goto(base + "/");
      await fn(o);
      assert.deepEqual(o.napake, []);
    } finally {
      await ctx.close();
    }
  };
  const racun = async (p) => {
    await p.waitForFunction(() => !document.documentElement.hasAttribute("data-zacetek") && !!document.querySelector("#view-path:not([hidden]), #view-me"), null, { timeout: 60000 });
    await p.evaluate(() => (document.querySelector('#tabbar [data-view="me"]:not([hidden])') || document.querySelector('[data-view="me"]'))?.click());
    await p.evaluate(() => document.querySelector('#view-me [data-go="account"]').click());
    await p.waitForSelector("#view-account:not([hidden]) #logout-btn", { timeout: 30000 });
  };
  const klik = (p, s) => p.evaluate((s) => document.querySelector(s).click(), s);
  const odjavljen = (p, s) => Promise.all([p.waitForURL(/odjava=1/, { timeout: 30000 }), klik(p, s)]);
  const vprasa = async (o, s, besedilo) => {
    const prej = o.dialogi.length;
    await Promise.all([o.p.waitForEvent("dialog", { timeout: 30000 }), klik(o.p, s)]);
    await o.p.waitForTimeout(500);
    assert.deepEqual(o.dialogi.slice(prej), [besedilo]);
  };

  try {
    const r = await c("/api/auth/register", { email: A, password: GESLO, accept_privacy: true, birth_date: "1985-04-12" });
    assert.equal(r.status, 201, JSON.stringify(r.body));
    const u = new URL(r.body.dev_verify_url);
    await c(u.pathname + u.search, undefined, "GET");
    const s = await c("/api/students", { name: "Ana", birth_year: new Date().getFullYear() - 17, consent: true });
    assert.equal(s.status, 201, JSON.stringify(s.body));
    const sid = s.body.id;
    await c(`/api/students/${sid}`, { settings: { interests: [], game_childhood: [], tour_version: 99 } }, "PUT");
    await c(`/api/students/${sid}/anketa-teden/pozneje`, {});

    await naprava(sid, async (o) => {
      const { p } = o;
      await racun(p);
      await o.cakaj(2);
      // Strežnik ne sprejme: vprašanje; »Prekliči« pusti odgovora in prijavo.
      await vprasa(o, "#logout-btn", SL["logout.answersUnsaved"].two.replace("{n}", "2"));
      assert.equal(p.url().includes("odjava=1"), false, "brez potrditve ni odjave");
      assert.equal(await o.naNapravi(), 2, "odgovora ostaneta na napravi");
      assert.equal((await c(`/api/students/${sid}`, undefined, "GET")).status, 200, "seja velja");
      // Učenec ostane: ko strežnik spet dela, gresta odgovora nanj sama.
      o.izpad = false;
      await p.waitForFunction((k) => !localStorage.getItem(k), `evklid.offline.prvi.${sid}`, { timeout: 20000 });
      assert.equal(zapisi(), 2, "odgovora sta shranjena");
      // Brez povezave: samo obvestilo, brez vprašanja.
      await o.cakaj(1, 2);
      await p.context().setOffline(true);
      await klik(p, "#logout-btn");
      await p.waitForFunction((b) => document.querySelector("#toast:not([hidden])")?.textContent === b, SL["lock.offline"], { timeout: 20000 });
      assert.equal(o.dialogi.length, 1, "brez povezave ni vprašanja");
      assert.equal(await o.naNapravi(), 1);
      // S povezavo: odgovor gre na strežnik, odjava brez vprašanja.
      await p.context().setOffline(false);
      await odjavljen(p, "#logout-btn");
      assert.equal(o.dialogi.length, 1, "brez vprašanja");
      assert.equal(zapisi(), 3, "izgubljenih odgovorov: 0");
    });

    // AUDIT-380: vaja, rešena brez povezave, ki je strežnik ob odjavi ne sprejme; po »Prekliči« gre nanj sama.
    jar = {};
    assert.equal((await c("/api/auth/login", { email: A, password: GESLO })).status, 200);
    assert.equal((await c(`/api/students/${sid}/claim`, {})).status, 200); // prejšnja naprava ima profil še odprt
    await naprava(sid, async (o) => {
      const poslano = [];
      await o.p.route("**/offline-sync", (r) => (poslano.push(r.request().postDataJSON().results.length), poslano.length === 1 ? r.fulfill({ status: 503, contentType: "text/html", body: "ni na voljo" }) : r.continue()));
      await racun(o.p);
      const k = `evklid.offline.queue.${sid}`;
      await o.p.evaluate((k) => localStorage.setItem(k, JSON.stringify([{ topic_id: "MAT-OS-8/kvadratni-koren", level: 1, seed: 1, answer: "3", at: new Date().toISOString() }])), k);
      await vprasa(o, "#logout-btn", SL["logout.answersUnsaved"].one.replace("{n}", "1"));
      await o.p.waitForFunction((k) => localStorage.getItem(k) === "[]", k, { timeout: 20000 });
      assert.deepEqual(poslano, [1, 1], "vaja ostane na napravi in gre po preklicu na strežnik");
      assert.equal(o.p.url().includes("odjava=1"), false);
    });

    // Potrditev: učenec se odjavi, odgovor gre z naprave.
    jar = {};
    assert.equal((await c("/api/auth/login", { email: A, password: GESLO })).status, 200);
    await naprava(sid, async (o) => {
      await racun(o.p);
      await o.cakaj(1);
      // Naprava misli, da ima povezavo, strežnik pa ni dosegljiv: obvestilo, brez vprašanja o izbrisu.
      await o.p.route("**/healthz", (r) => r.abort("connectionrefused"));
      await klik(o.p, "#logout-btn");
      await o.p.waitForFunction((b) => document.querySelector("#toast:not([hidden])")?.textContent === b, SL["lock.offline"], { timeout: 20000 });
      assert.deepEqual(o.dialogi, []);
      assert.equal(await o.naNapravi(), 1);
      await o.p.unroute("**/healthz");
      o.sprejmi = true;
      await Promise.all([o.p.waitForURL(/odjava=1/, { timeout: 30000 }), o.p.evaluate(() => [1, 2].forEach(() => document.querySelector("#logout-btn").click()))]); // dvojni dotik: eno vprašanje
      assert.deepEqual(o.dialogi, [SL["logout.answersUnsaved"].one.replace("{n}", "1")]);
      assert.equal(await o.naNapravi(), 0);
    });

    // Zaslon zaklenjenega profila (nova prijava, račun z dvema profiloma): strežnik odgovora zaklenjenega profila ne sprejme (423).
    jar = {};
    assert.equal((await c("/api/auth/login", { email: A, password: GESLO })).status, 200);
    const drugi = await c("/api/students", { name: "Bor", birth_year: new Date().getFullYear() - 16, consent: true });
    assert.equal(drugi.status, 201, JSON.stringify(drugi.body));
    const g = await c("/api/account/profile-password", { student_id: sid, auth: GESLO, password: "profil123" });
    assert.equal(g.status, 200, JSON.stringify(g.body));
    jar = {};
    assert.equal((await c("/api/auth/login", { email: A, password: GESLO })).status, 200);
    await naprava(sid, async (o) => {
      o.izpad = false;
      await o.p.waitForSelector("#lock-overlay #lock-logout", { timeout: 30000 });
      await o.cakaj(1);
      await vprasa(o, "#lock-logout", SL["logout.answersUnsaved"].one.replace("{n}", "1"));
      assert.equal(await o.naNapravi(), 1);
      // Brez povezave: obvestilo v oknu (toast je pod njim), odgovor ostane.
      await o.p.context().setOffline(true);
      await klik(o.p, "#lock-logout");
      await o.p.waitForSelector(".lock-logout .form-error:visible", { timeout: 20000 });
      assert.equal(await o.p.textContent(".lock-logout .form-error"), SL["lock.offline"]);
      assert.equal(o.dialogi.length, 1);
      assert.equal(await o.naNapravi(), 1);
      await o.p.context().setOffline(false);
      o.sprejmi = true;
      await odjavljen(o.p, "#lock-logout");
      assert.equal(await o.naNapravi(), 0);
    });

    // Odprt je Bor, čaka odgovor zaklenjene Ane: po preklicu Anino okno ne prekrije Bora.
    jar = {};
    assert.equal((await c("/api/auth/login", { email: A, password: GESLO })).status, 200);
    const bor = drugi.body.id;
    assert.equal((await c(`/api/students/${bor}/unlock`, { password: "profil456", set: true })).status, 200);
    await c(`/api/students/${bor}`, { settings: { interests: [], game_childhood: [], tour_version: 99 } }, "PUT");
    await c(`/api/students/${bor}/anketa-teden/pozneje`, {});
    await naprava(bor, async (o) => {
      o.izpad = false;
      // Nova naprava odpre prvi profil (Ana, zaklenjen); na njegovem zaslonu izberemo Bora.
      const izbira = `#lock-overlay .lock-others [data-id="${bor}"]`;
      await o.p.waitForSelector(izbira, { timeout: 30000 });
      await klik(o.p, izbira);
      await o.p.waitForFunction((id) => !document.querySelector("#lock-overlay") && localStorage.getItem("studentId") === String(id), bor, { timeout: 30000 });
      await racun(o.p);
      await o.p.evaluate(([k, v]) => localStorage.setItem(k, JSON.stringify(v)), [`evklid.offline.prvi.${sid}`, vrsta(1)]);
      await vprasa(o, "#logout-btn", SL["logout.answersUnsaved"].one.replace("{n}", "1"));
      assert.equal(await o.p.locator("#lock-overlay").count(), 0);
    });
  } finally {
    await new Promise((ok) => server.close(ok));
    store.db.close();
  }
});
