// AUDIT-387: po menjavi sloga iz Igriv v Čist se 3D ikone (public/globina.css) shranijo za delo brez povezave; če slik ni
// (menjava že brez povezave), se pokažejo črtne ikone, ob vrnitvi povezave spet 3D. Pravi Chromium s service workerjem.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import http from "node:http";
import { createRequire } from "node:module";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
test.after(() => chromium?.close());
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 120000 };

const VSE = [...fs.readFileSync(new URL("../../public/globina.css", import.meta.url), "utf8").matchAll(/--i3d: url/g)].length;

async function igriv(t, { style = "igriv", data_mode = "normal" } = {}) {
  const db = openDb(":memory:");
  const nova = () => createApp(db, { scheduler: false, log: { error() {}, warn() {}, info() {} } });
  let app = nova();
  const server = http.createServer((q, r) => app(q, r)).listen(0);
  const prej = process.env.EVKLID_RAZLICICA;
  const objavi = () => {
    process.env.EVKLID_RAZLICICA = "objava387nova";
    app = nova();
  };
  const base = `http://localhost:${server.address().port}`;
  const ctx = await chromium.newContext({ viewport: { width: 390, height: 844 }, serviceWorkers: "allow", reducedMotion: "reduce", locale: "sl-SI" });
  t.after(async () => {
    if (prej === undefined) delete process.env.EVKLID_RAZLICICA;
    else process.env.EVKLID_RAZLICICA = prej;
    await ctx.close();
    server.close();
  });
  const p = await ctx.newPage();
  await p.goto(base + "/healthz");
  await p.evaluate(async ({ style, data_mode }) => {
    const s = await fetch("/api/students", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify({ name: "Ikone", settings: { school: "SREDNJA_SOLA", grade: "2. letnik", tour_version: 99, interests: [], data_mode } }) }).then((r) => r.json());
    localStorage.setItem("studentId", String(s.id));
    localStorage.setItem("evklid.theme", JSON.stringify({ style, mode: "light" }));
    if (data_mode === "lite") localStorage.setItem("evklid.lite", "1");
  }, { style, data_mode });
  await p.goto(base + "/");
  await p.waitForSelector(".node");
  // Seznam ob zagonu je obdelan: pripravljenost pove shranjen zadnji modul, nato še odgovor service workerja na kos.
  await caka(p, async () => {
    for (const k of await caches.keys()) for (const r of await (await caches.open(k)).keys()) if (/\/laboratorij\.js/.test(r.url)) return true;
    return false;
  });
  await p.waitForTimeout(1500);
  return { ctx, p, objavi };
}
const caka = async (p, fn, arg) => {
  for (let i = 0; i < 120; i++) {
    if (await p.evaluate(fn, arg).catch(() => false)) return; // ob novi različici se stran lahko sama osveži
    await p.waitForTimeout(250);
  }
  assert.fail(`čakanje ni uspelo: ${String(fn).slice(0, 160)}`);
};
const vCist = (p) => p.evaluate(() => window.STEMTheme.save({ ...window.STEMTheme.load(), style: "cist" }));
const shranjene = (p) => p.evaluate(async () => {
  const s = new Set(), v = document.querySelector('meta[name="evklid-app"]')?.content;
  for (const k of await caches.keys()) {
    const c = await caches.open(k);
    for (const r of await c.keys()) if (/\/ikone-3d\//.test(r.url) && (await c.match(r))?.headers.get("X-Evklid-App") === v) s.add(r.url);
  }
  return s.size;
});
const vseShranjene = async (p) => {
  let n = 0;
  for (let i = 0; i < 120 && n < VSE; i++) {
    n = await shranjene(p).catch(() => 0);
    if (n < VSE) await p.waitForTimeout(250);
  }
  assert.equal(n, VSE, "vse ikone so shranjene z različico strani");
};
/** Ploščice zaslona Jaz: koliko jih kaže sliko, ki se naloži, koliko črtno ikono in koliko nič. */
const ikoneJaz = async (p) => {
  await p.evaluate(() => document.querySelector('.tab[data-view="me"]').click());
  await p.waitForTimeout(600);
  return p.evaluate(async () => {
    const r = { slika: 0, crte: 0, prazno: 0 };
    for (const svg of document.querySelectorAll("#view-me .ic > svg.i[data-i]")) {
      if (!svg.getClientRects().length) continue;
      const u = /url\("([^"]+)"\)/.exec(getComputedStyle(svg).backgroundImage)?.[1];
      const ok = u && (await new Promise((res) => { const i = new Image(); i.onload = () => res(true); i.onerror = () => res(false); i.src = u; }));
      if (ok) r.slika++;
      else if (getComputedStyle(svg.firstElementChild).visibility === "visible") r.crte++;
      else r.prazno++;
    }
    return r;
  });
};

test("AUDIT-387: Igriv → Čist s povezavo: ikone se shranijo, zaslon Jaz jih ima brez povezave ob prvem odprtju", opts, async (t) => {
  const { ctx, p } = await igriv(t);
  assert.equal(await shranjene(p), 0, "slog Igriv 3D ikon ne prenaša");
  await vCist(p);
  await vseShranjene(p);
  await p.waitForTimeout(500);
  // Menjava barve ne pošlje ikon service workerju še enkrat.
  await p.evaluate(() => {
    window.poslano = 0;
    const post = ServiceWorker.prototype.postMessage;
    ServiceWorker.prototype.postMessage = function (m, ...o) {
      if (JSON.stringify(m?.urls || "").includes("ikone-3d")) window.poslano++;
      return post.call(this, m, ...o);
    };
    window.STEMTheme.save({ ...window.STEMTheme.load(), accent: "#0f766e" });
  });
  await p.waitForTimeout(1000);
  assert.equal(await p.evaluate(() => window.poslano), 0, "menjava barve ikon ne prenaša znova");
  await ctx.setOffline(true);
  await p.reload();
  await p.waitForSelector(".node");
  const r = await ikoneJaz(p);
  assert.ok(r.slika > 4 && r.crte === 0 && r.prazno === 0, JSON.stringify(r));
});

test("AUDIT-387: Igriv → Čist že brez povezave: črtne ikone namesto praznih ploščic, ob povezavi 3D ikone", opts, async (t) => {
  const { ctx, p } = await igriv(t);
  await ctx.setOffline(true);
  await vCist(p);
  await caka(p, () => document.documentElement.classList.contains("brez-3d"));
  let r = await ikoneJaz(p);
  assert.ok(r.crte > 4 && r.slika === 0 && r.prazno === 0, `brez povezave: ${JSON.stringify(r)}`);
  await ctx.setOffline(false);
  await caka(p, () => !document.documentElement.classList.contains("brez-3d"));
  r = await ikoneJaz(p);
  assert.ok(r.slika > 4 && r.crte === 0 && r.prazno === 0, `s povezavo: ${JSON.stringify(r)}`);
  await vseShranjene(p);
});

for (const prazen of [true, false])
  test(`AUDIT-387: po objavi nove različice se ikone shranijo znova (predpomnilnik brskalnika ${prazen ? "prazen" : "s staro različico"})`, opts, async (t) => {
    const { ctx, p, objavi } = await igriv(t, { style: "cist" });
    await vseShranjene(p);
    const stara = await p.evaluate(() => document.querySelector('meta[name="evklid-app"]').content);
    objavi();
    if (prazen) await (await ctx.newCDPSession(p)).send("Network.clearBrowserCache");
    await p.reload();
    await p.waitForSelector(".node");
    await caka(p, (s) => document.querySelector('meta[name="evklid-app"]')?.content !== s, stara);
    await vseShranjene(p);
    await ctx.setOffline(true);
    const r = await ikoneJaz(p);
    assert.ok(r.slika > 4 && r.crte === 0 && r.prazno === 0, JSON.stringify(r));
  });

test("AUDIT-387: izklop lahkega načina shrani ikone", opts, async (t) => {
  const { ctx, p } = await igriv(t, { style: "cist", data_mode: "lite" });
  assert.equal(await p.evaluate(() => document.documentElement.classList.contains("lite")), true);
  assert.equal(await shranjene(p), 0, "lahek način 3D ikon ne prenaša");
  await p.evaluate(() => document.documentElement.classList.remove("lite")); // kot applyLite v app.js
  await vseShranjene(p);
  await ctx.setOffline(true);
  const r = await ikoneJaz(p);
  assert.ok(r.slika > 4 && r.crte === 0 && r.prazno === 0, JSON.stringify(r));
});
