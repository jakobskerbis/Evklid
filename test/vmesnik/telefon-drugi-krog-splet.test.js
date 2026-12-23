// Drugi krog pregleda UX (docs/NACRT-UX-UI.md, UX-116, 184, 185, 187, 189): telefon v pravem brskalniku.
import test from "node:test";
import assert from "node:assert/strict";
import { chromium, opts, streznik, racunZame, stran, zavihek } from "../pomocniki/maturant-splet-pomoc.js";

const srv = chromium ? streznik() : null;
test.after(async () => {
  await chromium?.close();
  srv?.close();
});
const LEZECE = { viewport: { width: 844, height: 390 }, isMobile: true, hasTouch: true, locale: "sl-SI", serviceWorkers: "block" };

async function odpri(email, ctxOpts) {
  const racun = await racunZame(srv, email);
  const { ctx, p } = await stran(srv.base, racun, ctxOpts);
  p.setDefaultTimeout(15000);
  await p.goto(srv.base + "/");
  await p.waitForSelector("#xp-card [data-danes-topic]", { state: "attached" });
  return { ctx, p, id: racun.id };
}
const klik = (p, sel) => p.evaluate((s) => document.querySelector(s).click(), sel);

test("Napredek: tabela tem ne sega čez rob telefona, predmet je pod temo (UX-184)", opts, async () => {
  const { ctx, p, id } = await odpri("tabela@test.si", { viewport: { width: 320, height: 640 }, isMobile: true, hasTouch: true, locale: "sl-SI", serviceWorkers: "block" });
  try {
    // Napredek z dvema temama, ena z dolgim imenom; prave podatke bi dali šele odgovori v klepetu.
    await p.route(`**/api/students/${id}/progress*`, async (r) => {
      const res = await r.fetch();
      const telo = await res.json();
      telo.topics = [
        { subject: "MAT", topic: "Aritmetično in geometrijsko zaporedje", turns: 12, errors: 5, rate: 5 / 12 },
        { subject: "FIZ", topic: "Elektromagnetno valovanje", turns: 10, errors: 10, rate: 1 },
      ];
      await r.fulfill({ response: res, json: telo });
    });
    await klik(p, '[data-view="progress"]');
    await p.waitForFunction(() => document.querySelectorAll("#topic-rows tr").length === 2);
    const m = await p.evaluate(() => {
      const w = document.querySelector(".prog-teme .md-table-wrap");
      const vidna = (e) => e.offsetParent !== null && e.getClientRects().length > 0;
      return { cez: w.scrollWidth - w.clientWidth, celic: [...document.querySelectorAll("#topic-rows tr:first-child td")].filter(vidna).length, pod: [...document.querySelectorAll(".tp-subj")].filter(vidna).map((e) => e.textContent) };
    });
    assert.ok(m.cez <= 0, `tabela sega ${m.cez} px čez rob`);
    assert.deepEqual(m, { cez: m.cez, celic: 3, pod: ["MAT", "FIZ"] });
    assert.deepEqual(p.napake, []);
  } finally {
    await ctx.close();
  }
});

test("Napredek na telefonu: mehurček je jeziček ob robu, ne krog čez besedilo (UX-185)", opts, async () => {
  const { ctx, p } = await odpri("jezicek@test.si");
  try {
    await zavihek(p, "chat");
    await p.fill("#input", "Kaj je odvod?");
    await p.evaluate(() => document.querySelector("#composer").requestSubmit());
    await p.waitForSelector("#messages .msg.assistant .msg-foot", { state: "attached" });
    await klik(p, '[data-view="progress"]');
    await p.waitForSelector("#view-progress:not([hidden])");
    await p.evaluate(() => (document.querySelector("#view-progress").scrollTop = 1e6)); // besedilo brez gumbov ob robu
    await p.waitForSelector(".chat-bubble:not([hidden])", { state: "attached" });
    await p.waitForFunction(() => document.querySelector(".chat-bubble").matches(".jezicek"));
    const b = await p.evaluate(() => document.querySelector(".chat-bubble").getBoundingClientRect().toJSON());
    assert.ok(b.width <= 24 && (b.left <= 0 || b.right >= 412), `ob robu: ${b.left}–${b.right}`);
    // Dolg pritisk pokaže × (prej je bil skrit in jeziček po njem ni odprl klepeta), × mehurček skrije.
    await p.evaluate(() => {
      const m = document.querySelector(".cb-main");
      m.setPointerCapture = () => {}; // sintetičen dotik nima aktivnega kazalca
      const r = m.getBoundingClientRect();
      m.dispatchEvent(new PointerEvent("pointerdown", { bubbles: true, pointerId: 5, pointerType: "touch", clientX: r.left + 10, clientY: r.top + 20 }));
    });
    await p.waitForSelector(".chat-bubble .cb-x", { state: "visible" });
    const x = await p.evaluate(() => document.querySelector(".cb-x").getBoundingClientRect().toJSON());
    assert.ok(x.left >= 0 && x.right <= 412 && x.width >= 40, "× je na zaslonu");
    await p.tap(".chat-bubble .cb-x");
    await p.waitForSelector(".chat-bubble", { state: "hidden" });
  } finally {
    await ctx.close();
  }
});

test("Ležeč telefon: vsak nov namig je viden v celoti (UX-116)", opts, async () => {
  const { ctx, p } = await odpri("namig@test.si", LEZECE);
  try {
    await klik(p, "#xp-card [data-danes-topic]");
    await p.waitForSelector("#practice .pretest-head", { state: "attached" });
    while (await p.locator("#p-skip").count()) {
      const prej = await p.evaluate(() => document.querySelector("#practice").innerHTML);
      await klik(p, "#p-skip");
      await p.waitForFunction((h) => document.querySelector("#practice").innerHTML !== h, prej);
      await p.waitForSelector("#practice :is(#p-skip, #pt-practice)", { state: "attached" });
    }
    await klik(p, "#pt-practice");
    await p.waitForSelector("#practice :is(#ex-next, #hint-btn)", { state: "attached" });
    if (await p.locator("#ex-next").count()) await klik(p, "#ex-next");
    await p.waitForSelector("#hint-btn", { state: "attached" });
    // Tipkovnica je odprta, ko naloga sprašuje po vpisu.
    if (await p.locator("#answer").count()) await p.locator("#answer").tap();
    // Učenec med čakanjem na namig sam premakne pogled: ostane, kjer je.
    await p.route("**/hint", async (r) => {
      await new Promise((ok) => setTimeout(ok, 400));
      await r.continue();
    }, { times: 1 });
    await klik(p, "#hint-btn");
    const vrh = await p.evaluate(() => {
      const m = document.querySelector("#hint-btn").closest("main");
      dispatchEvent(new WheelEvent("wheel"));
      return (m.scrollTop = 0);
    });
    await p.waitForFunction(() => document.querySelectorAll("#hint-box > *").length === 1);
    await p.waitForTimeout(600);
    assert.equal(await p.evaluate(() => document.querySelector("#hint-box").closest("main").scrollTop), vrh, "pogled se ne premakne proti učencu");
    for (let i = 2; i <= 3 && (await p.locator("#hint-btn").count()); i++) {
      await klik(p, "#hint-btn");
      await p.waitForFunction((n) => document.querySelectorAll("#hint-box > *").length === n, i);
      await p.waitForFunction(() => {
        const r = document.querySelector("#hint-box").lastElementChild.getBoundingClientRect();
        const m = document.querySelector("#hint-box").closest("main").getBoundingClientRect();
        return r.height > m.height ? Math.abs(r.top - m.top) < 3 : r.top >= m.top - 3 && r.bottom <= m.bottom + 3;
      });
    }
    assert.deepEqual(p.napake, []);
  } finally {
    await ctx.close();
  }
});

test("Seznam »Kaj še ne deluje« se ob odhodu na drug pogled zloži (UX-189)", opts, async () => {
  const { ctx, p } = await odpri("pas@test.si");
  try {
    await p.waitForSelector("#test-notice:not([hidden])", { state: "attached" });
    await klik(p, ".tn-more");
    assert.equal(await p.locator("#test-notice-list").isVisible(), true);
    await zavihek(p, "me");
    assert.equal(await p.locator("#test-notice-list").isVisible(), false);
    // Povezava v »Jaz« in tipka Nazaj (nista zavihka).
    await klik(p, ".tn-more");
    await klik(p, '#view-me [data-go="settings"]');
    await p.waitForSelector("#view-settings:not([hidden])");
    assert.equal(await p.locator("#test-notice-list").isVisible(), false);
    await klik(p, ".tn-more");
    await p.goBack();
    await p.waitForSelector("#view-settings", { state: "hidden" });
    assert.equal(await p.locator("#test-notice-list").isVisible(), false);
    assert.equal(await p.getAttribute(".tn-more", "aria-expanded"), "false");
  } finally {
    await ctx.close();
  }
});
