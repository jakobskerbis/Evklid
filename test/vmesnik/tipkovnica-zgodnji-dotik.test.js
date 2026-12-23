// Dotik polja, preden je Evklidova tipkovnica naložena (UX-192): ko pride, se odpre sama; kdor že tipka, je ne dobi vmes.
import test from "node:test";
import assert from "node:assert/strict";
import { chromium, opts, TELEFON, streznik, racunZame, stran, zavihek } from "../pomocniki/maturant-splet-pomoc.js";

const srv = chromium ? streznik({}) : null;

// Klepet na telefonu, tipkovnica.js čaka, dokler je ne spustimo.
async function klepet(email) {
  const s = await stran(srv.base, await racunZame(srv, email), { ...TELEFON, viewport: { width: 360, height: 740 } });
  s.p.setDefaultTimeout(15000);
  const vrata = Promise.withResolvers();
  await s.p.route(/\/tipkovnica\.js/, async (r) => (await vrata.promise, r.continue()));
  await s.p.goto(srv.base + "/");
  await s.p.waitForSelector("#xp-card [data-danes-topic]", { state: "attached" });
  await zavihek(s.p, "chat");
  await s.p.tap("#input");
  assert.equal(await s.p.evaluate(() => document.activeElement.id), "input");
  assert.equal(await s.p.locator("body > .tk").count(), 0, "tipkovnice še ni");
  return { ...s, spusti: vrata.resolve };
}

test("dotik polja pred prihodom tipkovnice jo odpre, ko pride", opts, async () => {
  const { ctx, p, spusti } = await klepet("zgodnji-dotik@test.si");
  try {
    spusti();
    await p.waitForSelector("body.tk-open", { state: "attached" });
    assert.equal(await p.evaluate(() => document.activeElement.id), "input");
    assert.equal(await p.getAttribute("#input", "inputmode"), "none");
    // Prava tipkovnica klepeta (plasti f(x) in Kem, predlogi), ne privzeta za navadna polja.
    assert.match(await p.locator("body > .tk").innerText(), /f\(x\)[\s\S]*Kem/);
    await p.waitForSelector("body > .tk .tk-ctx button", { state: "attached" });
  } finally {
    await ctx.close();
  }
});

test("sporočilo, poslano pred prihodom tipkovnice, je ne odpre", opts, async () => {
  const { ctx, p, spusti } = await klepet("zgodnje-poslano@test.si");
  try {
    await p.keyboard.type("Kaj je 2+2");
    await p.evaluate(() => document.querySelector("#composer").requestSubmit());
    await p.waitForFunction(() => document.querySelector("#input").value === "");
    spusti();
    await p.waitForSelector("body > .tk", { state: "attached" });
    assert.equal(await p.locator("body.tk-open").count(), 0);
  } finally {
    await ctx.close();
  }
});

test("kdor medtem že tipka s telefonovo tipkovnico, ostane pri njej do naslednjega dotika", opts, async () => {
  const { ctx, p, spusti } = await klepet("zgodnji-vnos@test.si");
  try {
    await p.keyboard.type("Kaj je");
    spusti();
    await p.waitForSelector("body > .tk", { state: "attached" });
    assert.equal(await p.locator("body.tk-open").count(), 0);
    assert.equal(await p.inputValue("#input"), "Kaj je");
    await p.tap("#input");
    await p.waitForSelector("body.tk-open", { state: "attached" });
  } finally {
    await ctx.close();
  }
});
