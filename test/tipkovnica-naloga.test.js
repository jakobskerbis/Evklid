// AUDIT-105. Telefon pokončno (iPhone 13 v Safariju, 390 × 664): Evklidova tipkovnica se ob prvi nalogi v Vadnici odpre sama.
// Prej je tipkovnica.js lift() polje sredinil v celem oknu (scrollIntoView center), zato je pri daljšem besedilu
// naloge nad tipkovnico ostala vidna samo zadnja vrstica (»ulomek).«), polje pa je bilo pol pod tipkovnico
// (ovira za pilot, pregled 1. 12. 2026, main cfc2239). Zdaj: prva vrstica naloge pod zgornjim robom, polje nad
// tipkovnico; če naloga do polja ne gre nad tipkovnico, se ta sama ne odpre (odpre se ob dotiku polja).
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { createApp } from "../server/app.js";
import { openDb } from "../server/db.js";

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
test.after(() => chromium?.close());
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 300000 };

async function withApp(fn) {
  const app = createApp(openDb(":memory:"), { scheduler: false, log: { error() {}, warn() {}, info() {} } });
  const server = app.listen(0);
  try {
    await fn(`http://127.0.0.1:${server.address().port}`);
  } finally {
    server.close();
  }
}

// Naloga z besedilom dolžine prave besedilne naloge SŠ (štiri do pet vrstic na 390 px).
const DOLGO =
  "Zaporedje je podano s splošnim členom $a_n = \\dfrac{2n+3}{5n-1}$. Ana trdi, da so vsi členi večji od $\\dfrac{2}{5}$, " +
  "Bor pa, da se členi z naraščajočim $n$ manjšajo. Preveri obe trditvi in nato izračunaj člen $a_{7}$ (okrajšan ulomek).";

// Srednje dolga naloga (dve do tri vrstice): z odprto tipkovnico gre cela nad njo, a le, če je polje tik nad tipkovnico.
const SREDNJE = "Zaporedje je podano s splošnim členom $a_n = \\dfrac{2n+3}{5n-1}$. Izračunaj člen $a_{7}$ (okrajšan ulomek).";
const BESEDILO = { dolga: DOLGO, srednja: SREDNJE };

async function prvaNaloga(base, viewport, dolgo) {
  const ctx = await chromium.newContext({ viewport, isMobile: true, hasTouch: true, serviceWorkers: "block" });
  const p = await ctx.newPage();
  const errors = [];
  p.on("pageerror", (e) => errors.push(e.message));
  // Prva naloga dobi dolgo besedilo; preverjanje odgovora ostane strežniško (test ne odgovarja).
  await p.route("**/practice/next", async (route) => {
    const res = await route.fetch();
    const out = await res.json();
    if (out.task && BESEDILO[dolgo]) out.task.text = BESEDILO[dolgo];
    await route.fulfill({ response: res, json: out });
  });
  await p.goto(base + "/healthz");
  const id = await p.evaluate(() =>
    fetch("/api/students", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify({ name: "Nika", settings: { interests: [], educational_track: "SREDNJA_SOLA", curriculum_level: "3. letnik", subject: "MAT" } }) })
      .then((r) => r.json())
      .then((s) => s.id),
  );
  await p.evaluate((id) => (localStorage.setItem("studentId", String(id)), localStorage.setItem("evklid.tour", "1")), id);
  await p.goto(base + "/");
  await p.waitForFunction(() => window.evklid && window.evklid.showView, null, { timeout: 60000 });
  await p.waitForSelector("#view-path #xp-card .next-row[data-open]", { timeout: 60000 });
  await p.click("#xp-card .next-row[data-open]");
  await p.waitForSelector("#view-topic .topic-head, #view-topic #practice .task");
  // Test predznanja (»Ne vem« do konca) ali stran teme, nato »Vadi naloge«: rešen zgled, nato prva naloga, ob kateri
  // se tipkovnica na zaslonu na dotik odpre sama (pad.js attachPad).
  for (let i = 0; i < 8 && (await p.locator("#p-skip").isVisible()); i++) await p.click("#p-skip", { timeout: 4000 }).then(() => p.waitForTimeout(400));
  await p.click((await p.locator("#pt-practice").isVisible()) ? "#pt-practice" : "#t-practice");
  await p.waitForSelector("#ex-next, #practice .card.task[data-task-id] #answer", { timeout: 15000 });
  if (await p.locator("#ex-next").isVisible()) await p.click("#ex-next");
  await p.waitForSelector("#practice .card.task[data-task-id] #answer", { timeout: 15000 });
  return { ctx, p, errors };
}

// Kaj je res na zaslonu nad tipkovnico (glava, tipkovnica in drugo, kar leži čez, štejejo kot prekrivanje).
function izmeri() {
  const tk = document.querySelector(".tk:not([hidden])")?.getBoundingClientRect();
  const card = document.querySelector("#practice .card.task[data-task-id]");
  const text = card.querySelector(".task-text").getBoundingClientRect();
  const a = card.querySelector("#answer").getBoundingClientRect();
  const meja = tk ? tk.top : innerHeight;
  const vidno = (x, y) => y < meja && card.contains(document.elementFromPoint(x, y));
  return {
    tipkovnica: !!tk,
    tkTop: tk ? Math.round(tk.top) : null,
    textTop: Math.round(text.top),
    aBottom: Math.round(a.bottom),
    prvaVrstica: vidno(text.left + 20, text.top + 8),
    odgovor: vidno(a.left + 10, a.top + a.height / 2) && a.bottom <= meja + 1,
  };
}

// dolgo: dolžina besedila naloge; sama: ali se mora tipkovnica odpreti sama (naloga do polja gre nad njo).
// Na stari različici padeta srednja in dolga naloga pri 664 (besedilo nad zgornjim robom).
for (const [viewport, dolgo, sama] of [
  [{ width: 390, height: 664 }, "kratka", true],
  [{ width: 390, height: 664 }, "srednja", true],
  [{ width: 390, height: 844 }, "dolga", true],
  [{ width: 390, height: 664 }, "dolga", false],
]) {
  test(`AUDIT-105: telefon ${viewport.width} × ${viewport.height}, ${dolgo} naloga: tipkovnica ${sama ? "se odpre sama in ne prekrije" : "se ne odpre sama, ker bi prekrila"} besedila prve naloge`, opts, async () => {
    await withApp(async (base) => {
      const { ctx, p, errors } = await prvaNaloga(base, viewport, dolgo);
      await p.waitForTimeout(1200);
      if (process.env.POSNETEK) await p.screenshot({ path: process.env.POSNETEK.replace(/\.png$/, `-${viewport.height}-${dolgo}.png`) });
      const m = await p.evaluate(izmeri);
      assert.equal(m.tipkovnica, sama, `tipkovnica ${sama ? "odprta" : "zaprta"}: ${JSON.stringify(m)}`);
      assert.ok(m.prvaVrstica, `prva vrstica besedila naloge je vidna: ${JSON.stringify(m)}`);
      assert.ok(m.odgovor, `polje za odgovor je vidno${sama ? " nad tipkovnico" : ""}: ${JSON.stringify(m)}`);
      if (!sama) {
        // Dotik polja odpre tipkovnico; polje je potem nad njo.
        await p.locator("#practice .card.task[data-task-id] #answer").tap();
        await p.waitForSelector(".tk:not([hidden])", { timeout: 5000 });
        await p.waitForTimeout(600);
        const n = await p.evaluate(izmeri);
        assert.ok(n.odgovor, `po dotiku je polje nad tipkovnico: ${JSON.stringify(n)}`);
      }
      assert.deepEqual(errors, []);
      await ctx.close();
    });
  });
}
