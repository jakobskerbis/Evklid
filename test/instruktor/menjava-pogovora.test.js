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

// tema: pogovor A je o temi učne poti; zadrži se samo PRVA zahteva /api/topic (setChatFx, drugo čakanje openConversation),
// sicer odgovor GET /api/conversations/A.
async function pripravi(fn, { tema = null } = {}) {
  const store = openDb(":memory:");
  const app = createApp(store, { scheduler: false, log: { error() {}, warn() {}, info() {} } });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const ctx = await chromium.newContext({ viewport: { width: 1280, height: 800 }, locale: "sl-SI", serviceWorkers: "block" });
  try {
    const st = await (await fetch(base + "/api/students", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify({ name: "Menjava", settings: { school: "SREDNJA_SOLA", grade: "1. letnik", interests: [] } }) })).json();
    const a = store.createConversation(st.id, { title: "Pogovor A", pathTopic: tema });
    store.addMessage(a.id, "user", [{ type: "text", text: "Sporočilo A" }], "Sporočilo A");
    const b = store.createConversation(st.id, { title: "Pogovor B" });
    store.addMessage(b.id, "user", [{ type: "text", text: "Sporočilo B" }], "Sporočilo B");
    if (tema) store.createConversation(st.id, { title: "Pogovor C" });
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
    const zadrzi = tema ? new RegExp(`/api/topic\\?id=${encodeURIComponent(tema)}$`) : new RegExp(`/api/conversations/${a.id}$`);
    let zahtev = 0;
    await p.route(zadrzi, async (route) => {
      if (!tema || ++zahtev === 1) await zadrzano;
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
      const odgovor = p.waitForResponse((r) => zadrzi.test(r.url()));
      spusti();
      await odgovor;
      await p.evaluate(() => new Promise((ok) => requestAnimationFrame(() => requestAnimationFrame(ok))));
      await p.waitForTimeout(300);
    };
    await fn(p, { spusti: spustiInPocakaj, store, a, zadrzi });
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

// Ponovni pregled 18. 12. 2026: žeton je bil preverjen le po prvem čakanju; po await setChatFx (prenos lekcije teme)
// samo id pogovora. Zaporedje A₁ → B → A₂: id je spet A, zato je zastarelo odprtje A₁ še izrisalo pogovor in vrnilo
// »uspeh« (Vadnica bi poslala besedilo, čeprav je učenec medtem izbral drug pogovor).
const TEMA = "BIO-OS-8/biologija-in-raziskovanje"; // tema druge poti: lekcije ni v topicCache
const naKlik = (p, ime) => p.locator("#conversation-list li", { hasText: ime }).first().click();

test("AUDIT-236: A₁ (čaka na lekcijo) → B → A₂: zastarelo odprtje A₁ vrne false (Vadnica ne pošlje)", opts, async () => {
  await pripravi(async (p, { spusti, a, zadrzi }) => {
    const zahteva = p.waitForRequest((r) => zadrzi.test(r.url()));
    // A₁ kot iz Vadnice (pomoč pri nalogi): klicatelj pošlje besedilo, če openConversation ne vrne false
    await p.evaluate((id) => import("/app.js").then((m) => {
      window.__m = m;
      window.__a1 = m.openConversation(id).then((r) => (window.__a1r = r)); // brez čakanja: odgovor lekcije je zadržan
    }), a.id);
    await zahteva;
    await naKlik(p, "Pogovor B");
    await p.waitForFunction(() => document.querySelector("#chat-title").textContent.includes("Pogovor B"), null, { timeout: 30000 });
    await naKlik(p, "Pogovor A");
    // A₂ je prestal prvo čakanje (id je spet A) in čaka na isto lekcijo kot A₁
    await p.waitForFunction((id) => window.__m.state.conversationId === id, a.id, { timeout: 30000 });
    await spusti();
    await p.waitForFunction(() => document.querySelector("#chat-title").textContent.includes("Pogovor A"), null, { timeout: 30000 });
    await p.evaluate(() => window.__a1);
    assert.equal(await p.evaluate(() => window.__a1r), false, "zastarelo odprtje A₁ ne sme vrniti uspeha");
  }, { tema: TEMA });
});

test("AUDIT-236: A₁ (čaka na lekcijo) → B → A₂ (že izrisan): odgovor A₁ ne izriše starejšega posnetka pogovora A", opts, async () => {
  await pripravi(async (p, { spusti, store, a, zadrzi }) => {
    const zahteva = p.waitForRequest((r) => zadrzi.test(r.url()));
    await naKlik(p, "Pogovor A");
    await zahteva; // A₁ ima posnetek pogovora A (eno sporočilo) in čaka na lekcijo teme
    await naKlik(p, "Pogovor B");
    await p.waitForFunction(() => document.querySelector("#chat-title").textContent.includes("Pogovor B"), null, { timeout: 30000 });
    store.addMessage(a.id, "user", [{ type: "text", text: "Novejše A2" }], "Novejše A2"); // pogovor A se medtem spremeni
    // Zahteva, ki ni GET (tu brisanje tretjega pogovora), pozabi GET v teku: A₂ lekcijo prenese znova, ne čaka na A₁.
    const brisanje = p.waitForResponse((r) => r.request().method() === "DELETE");
    await p.locator("#conversation-list li", { hasText: "Pogovor C" }).first().locator("button").click();
    await brisanje;
    await naKlik(p, "Pogovor A");
    await p.waitForFunction(() => /Novejše A2/.test(document.querySelector("#messages").textContent), null, { timeout: 30000 });
    await spusti();
    const v = await vidno(p);
    assert.equal(v.naslov, "Pogovor A", JSON.stringify(v));
    assert.match(v.sporocila, /Novejše A2/, "zastarelo odprtje A₁ je prepisalo novejši prikaz");
  }, { tema: TEMA });
});
