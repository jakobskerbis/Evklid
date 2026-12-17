// AUDIT-236: počasnejši odgovor GET /api/conversations/:id za prej kliknjeni pogovor je po prikazu drugega pogovora
// preklopil naslov, sporočila in izbrano vrstico nazaj na prvega (openConversation je state.conversationId nastavil šele
// po odgovoru, brez žetona zahteve). Zdaj zadnji klik zmaga, tudi »Nov pogovor« med čakanjem.
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
test.after(() => chromium?.close());
const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 180000 };

async function pripravi(fn) {
  const store = openDb(":memory:");
  const app = createApp(store, { scheduler: false, log: { error() {}, warn() {}, info() {} } });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const ctx = await chromium.newContext({ viewport: { width: 1280, height: 800 }, locale: "sl-SI", serviceWorkers: "block" });
  try {
    const st = await (await fetch(base + "/api/students", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify({ name: "Menjava", settings: { school: "SREDNJA_SOLA", grade: "1. letnik", interests: [] } }) })).json();
    const a = store.createConversation(st.id, { title: "Pogovor A" });
    store.addMessage(a.id, "user", [{ type: "text", text: "Sporočilo A" }], "Sporočilo A");
    const b = store.createConversation(st.id, { title: "Pogovor B" });
    store.addMessage(b.id, "user", [{ type: "text", text: "Sporočilo B" }], "Sporočilo B");
    await ctx.addInitScript(() => {
      localStorage.setItem("evklid.tour", "1");
      localStorage.setItem("evklid.lang", "sl");
    });
    const p = await ctx.newPage();
    const napake = [];
    p.on("pageerror", (e) => napake.push(e.message));
    // odgovor za pogovor A zadržimo do spusti() (počasno omrežje), B pride takoj
    let spusti;
    const zadrzano = new Promise((r) => (spusti = r));
    await p.route(new RegExp(`/api/conversations/${a.id}$`), async (route) => {
      await zadrzano;
      await route.continue();
    });
    await p.goto(base + "/healthz");
    await p.evaluate((id) => localStorage.setItem("studentId", String(id)), st.id);
    await p.goto(base + "/");
    await p.waitForSelector("#view-path #xp-card .hero", { timeout: 60000 });
    await p.evaluate(() => document.querySelector('.tab[data-view="chat"]').click());
    await p.waitForSelector("#input", { state: "visible", timeout: 30000 });
    // spusti(): odgovor A pride; počakamo, da ga brskalnik prejme, in še dve sličici za obdelavo
    const spustiInPocakaj = async () => {
      const odgovor = p.waitForResponse((r) => r.url().endsWith(`/api/conversations/${a.id}`));
      spusti();
      await odgovor;
      await p.evaluate(() => new Promise((ok) => requestAnimationFrame(() => requestAnimationFrame(ok))));
      await p.waitForTimeout(300);
    };
    await fn(p, { spusti: spustiInPocakaj });
    assert.deepEqual(napake, []);
  } finally {
    await ctx.close();
    server.close();
  }
}

const vidno = (p) =>
  p.evaluate(() => ({
    naslov: document.querySelector("#chat-title").textContent.trim(),
    sporocila: [...document.querySelectorAll("#messages .msg")].map((m) => m.textContent.trim()).join(" | "),
  }));

test("AUDIT-236: klik A (počasen), nato B: po prihodu odgovora A ostane prikazan B", opts, async () => {
  await pripravi(async (p, { spusti }) => {
    await p.locator("#conversation-list li", { hasText: "Pogovor A" }).first().click();
    await p.locator("#conversation-list li", { hasText: "Pogovor B" }).first().click();
    await p.waitForFunction(() => document.querySelector("#chat-title").textContent.includes("Pogovor B"), null, { timeout: 30000 });
    await spusti();
    const v = await vidno(p);
    assert.equal(v.naslov, "Pogovor B", JSON.stringify(v));
    assert.match(v.sporocila, /Sporočilo B/);
    assert.doesNotMatch(v.sporocila, /Sporočilo A/);
  });
});

test("AUDIT-236: klik A (počasen), nato »Nov pogovor«: odgovor A ne odpre pogovora A", opts, async () => {
  await pripravi(async (p, { spusti }) => {
    await p.locator("#conversation-list li", { hasText: "Pogovor A" }).first().click();
    await p.evaluate(() => document.querySelector("#new-chat").click());
    await spusti();
    const v = await vidno(p);
    assert.notEqual(v.naslov, "Pogovor A", JSON.stringify(v));
    assert.doesNotMatch(v.sporocila, /Sporočilo A/);
    assert.equal(await p.evaluate(() => document.querySelectorAll("#conversation-list li.active").length), 0, "nobena vrstica ni izbrana");
  });
});
