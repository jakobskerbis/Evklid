// Inštruktor na telefonu (docs/NACRT-UX-UI.md, UX-124, 145, 159, 160, 161, 180): gumbi pod odgovorom so vidni, naslov ima
// prostor ob gumbih skrbnika, mehurček ne prekrije besedila lekcije, na ležečem telefonu se odpre cel klepet.
import test from "node:test";
import assert from "node:assert/strict";
import { chromium, opts, META, TELEFON, streznik, racunZame, stran, zavihek } from "../pomocniki/maturant-splet-pomoc.js";

const ODGOVOR = Array.from({ length: 14 }, (_, i) => `${i + 1}. korak: na obeh straneh enačbe odštejemo isto število in uredimo člene.`).join("\n\n");
const srv = chromium ? streznik({ streamFn: async ({ onText }) => (onText(ODGOVOR), { text: ODGOVOR + META, stopReason: "end_turn" }) }) : null;

async function odpri(email, ctxOpts = TELEFON) {
  const s = await stran(srv.base, await racunZame(srv, email), ctxOpts);
  s.p.setDefaultTimeout(15000);
  await s.ctx.addInitScript(() => localStorage.setItem("pace", "takoj"));
  await s.p.goto(srv.base + "/");
  await s.p.waitForSelector("#xp-card [data-danes-topic]", { state: "attached" });
  return s;
}
const poslji = (p, besedilo) => p.evaluate((b) => {
  const i = document.querySelector("#input");
  i.value = b;
  i.dispatchEvent(new Event("input", { bubbles: true }));
  document.querySelector("#composer").requestSubmit();
}, besedilo);
// Mehurček je na drugih zaslonih šele, ko obstaja pogovor.
async function zPogovorom(p) {
  await zavihek(p, "chat");
  await poslji(p, "Kaj je odvod?");
  await p.waitForSelector(".msg.assistant .msg-foot", { state: "attached" });
  await zavihek(p, "path");
  await p.waitForSelector("#chat-bubble:not([hidden]) .cb-main", { state: "attached" });
}

test("po odgovoru so gumbi pod njim vidni brez drsenja (UX-160), naslov ima prostor ob gumbih skrbnika (UX-159)", opts, async () => {
  const { ctx, p } = await odpri("gumbi@test.si");
  try {
    await zavihek(p, "chat");
    await poslji(p, "Kako rešim enačbo z eno neznanko, če je na obeh straneh?");
    await p.waitForSelector(".msg.assistant .msg-foot, .msg.assistant .deep-btn", { state: "attached" });
    await p.waitForFunction(() => {
      const b = document.querySelector("#messages");
      return b.scrollHeight > b.clientHeight && b.scrollHeight - b.scrollTop - b.clientHeight < 4;
    });
    const m = await p.evaluate(() => {
      for (const id of ["chat-bug", "chat-idea"]) document.getElementById(id).hidden = false; // kot pri skrbniku
      const r = (s) => document.querySelector(s).getBoundingClientRect();
      return { naslov: r("#chat-title").width, oznake: r("#chat-state"), napaka: r("#chat-bug"), ideja: r("#chat-idea"), glava: r(".chat-head").bottom, rob: innerWidth };
    });
    assert.ok(m.naslov > 100, `naslov ${m.naslov} px`);
    assert.ok(m.oznake.right <= m.napaka.left + 1 && m.napaka.right <= m.ideja.left + 1 && m.ideja.right <= m.rob, JSON.stringify(m));
    assert.ok(m.napaka.top < m.oznake.bottom && m.ideja.top < m.oznake.bottom, "gumba sta v vrstici oznak");
    assert.deepEqual(p.napake, []);
  } finally {
    await ctx.close();
  }
});

test("napaka strežnika v klepetu je napisana razumljivo, ne s številko (UX-161)", opts, async () => {
  const { ctx, p } = await odpri("napaka500@test.si");
  try {
    await zavihek(p, "chat");
    await p.route("**/api/conversations/*/messages", (r) => r.fulfill({ status: 500, contentType: "application/json", body: "{}" }));
    await poslji(p, "Kaj je odvod?");
    await p.waitForFunction(() => /preobremenjen|zaseden|ne odgovarja|poskusi/i.test(document.querySelector("#messages").innerText));
    assert.doesNotMatch(await p.locator("#messages").innerText(), /\b500\b/);
  } finally {
    await ctx.close();
  }
});

test("osnutek iz prejšnjega obiska ima v klepetu pravo višino (UX-145)", opts, async () => {
  const { ctx, p } = await odpri("osnutek-visina@test.si");
  try {
    await zavihek(p, "chat");
    await zavihek(p, "path");
    await p.evaluate(() => {
      const i = document.querySelector("#input");
      i.value = "Prva vrstica naloge\ndruga vrstica naloge\ntretja vrstica naloge";
      i.dispatchEvent(new Event("input", { bubbles: true }));
    });
    await zavihek(p, "chat");
    await p.waitForFunction(() => {
      const i = document.querySelector("#input");
      return i.clientHeight > 50 && i.scrollHeight - i.clientHeight < 4;
    });
  } finally {
    await ctx.close();
  }
});

test("v lekciji je mehurček na telefonu jeziček ob robu in ne prekrije besedila (UX-180)", opts, async () => {
  const { ctx, p } = await odpri("mehurcek-lekcija@test.si");
  try {
    await zPogovorom(p);
    await zavihek(p, "uci");
    await p.waitForSelector("#tb-body .tb-topic:not(.pending)", { state: "attached" });
    await p.evaluate(() => document.querySelector("#tb-body .tb-topic:not(.pending)").click());
    await p.waitForSelector(".tb-lesson-grid");
    await p.waitForFunction(() => {
      const m = document.querySelector("#chat-bubble");
      if (!m || m.hidden) return false;
      const r = m.getBoundingClientRect();
      return Math.min(r.right, innerWidth) - Math.max(r.left, 0) <= 30;
    });
  } finally {
    await ctx.close();
  }
});

test("ležeč telefon: mehurček odpre cel klepet, ne nizkega lista (UX-124)", opts, async () => {
  const { ctx, p } = await odpri("lezece-mehurcek@test.si", { ...TELEFON, viewport: { width: 844, height: 390 } });
  try {
    await zPogovorom(p);
    await zavihek(p, "uci");
    await p.waitForSelector("#tb-body .tb-topic");
    await p.click("#chat-bubble .cb-main");
    await p.waitForFunction(() => {
      const v = document.querySelector("#view-chat");
      return v && !v.hidden && !v.closest(".okno") && !v.classList.contains("in-okno") && document.querySelector("#messages").clientHeight > 100;
    });
  } finally {
    await ctx.close();
  }
});
