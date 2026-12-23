// NPZ in matura na telefonu (docs/NACRT-UX-UI.md, UX-148, 151, 156, 181): začeta pola na čas je vidna na seznamu,
// »Shrani rezultat« brez ocene pove razlog, gumbi pole so poravnani, glava pole pokaže leto in rok.
import test from "node:test";
import assert from "node:assert/strict";
import { chromium, opts, streznik, racunZame, stran, zavihek } from "../pomocniki/maturant-splet-pomoc.js";

const srv = chromium ? streznik() : null;
const NAPIS = '[data-pp-sim="0"] span';

test("pola na čas: gumb pove »Nadaljuj« in »Oceni«, shranjevanje brez ocene pove razlog", opts, async () => {
  const { ctx, p } = await stran(srv.base, await racunZame(srv, "pola-gumb@test.si"));
  p.setDefaultTimeout(15000);
  const napis = () => p.locator(NAPIS).innerText();
  const klik = (sel) => p.evaluate((s) => [...document.querySelectorAll(s)].find((b) => b.offsetParent).click(), sel);
  try {
    await p.goto(srv.base + "/");
    await zavihek(p, "path");
    await p.evaluate(() => window.evklid.showView("exams"));
    await p.waitForSelector(NAPIS);
    assert.equal(await napis(), "Reši na čas");

    // Gumbi: dva enaka stolpca, »Reši našo polo« čez oba.
    const g = await p.evaluate(() => [...document.querySelector(".pp-row .pp-files").children].map((e) => { const r = e.getBoundingClientRect(); return [Math.round(r.left), Math.round(r.width), Math.round(r.height)]; }));
    assert.equal(new Set(g.slice(1).map((x) => x[1])).size, 1, `enaka širina: ${JSON.stringify(g)}`);
    assert.equal(new Set(g.map((x) => x[0])).size, 2, "dva stolpca");
    assert.ok(g[0][1] > g[1][1] * 1.9 && g.every((x) => x[2] >= 40), JSON.stringify(g));

    await klik('[data-pp-sim="0"]');
    await p.waitForSelector(".op-sim");
    await klik(".op-sim [data-sim-start], .op-sim button.primary");
    await p.waitForFunction(() => /\d+:\d\d/.test(document.querySelector(".op-sim .pv-bar")?.innerText || ""));
    const naslov = await p.evaluate(() => { const b = document.querySelector(".op-sim .pv-title b"); return { cel: b.scrollHeight <= b.clientHeight + 1, besedilo: b.textContent }; });
    assert.ok(naslov.cel && /20\d\d/.test(naslov.besedilo), `naslov z letom je cel: ${JSON.stringify(naslov)}`);
    await p.keyboard.press("Escape");
    await p.waitForFunction((s) => document.querySelector(s).textContent === "Nadaljuj polo", NAPIS);
    // Čas poteče ob zaprti poli: gumb pove, da čaka na oceno.
    const potek = (ms) => p.evaluate((x) => {
      const k = Object.keys(localStorage).find((y) => y.startsWith("evklid.sim."));
      const st = JSON.parse(localStorage.getItem(k));
      if (x === null) return st.konec - st.start;
      localStorage.setItem(k, JSON.stringify({ ...st, konec: x }));
      window.evklid.showView("path");
      window.evklid.showView("exams");
    }, ms);
    const trajanje = await potek(null);
    assert.ok(trajanje >= 45 * 60_000, `konec pole: ${trajanje} ms`);
    await potek(Date.now() - 1000);
    await p.waitForFunction((s) => document.querySelector(s)?.textContent === "Oceni polo", NAPIS);

    // Po »Končaj in oceni«: brez ene same ocene se nič ne shrani, razlog je ob gumbu in pogled ne skoči.
    await p.evaluate(() => {
      const k = Object.keys(localStorage).find((x) => x.startsWith("evklid.sim."));
      localStorage.setItem(k, JSON.stringify({ ...JSON.parse(localStorage.getItem(k)), phase: "grade", spent: 60 }));
    });
    await klik('[data-pp-sim="0"]');
    await p.waitForSelector("[data-sim-save]");
    await p.evaluate(() => document.querySelector("[data-sim-save]").scrollIntoView({ block: "center" }));
    const prej = await p.evaluate(() => document.querySelector(".op-sim .pv-scroll").scrollTop);
    await p.click("[data-sim-save]");
    assert.equal(await p.locator("[data-sim-rest]").innerText(), "Najprej oceni vsaj en del.");
    assert.ok(Math.abs((await p.evaluate(() => document.querySelector(".op-sim .pv-scroll").scrollTop)) - prej) < 40);
    await p.keyboard.press("Escape");
    await p.waitForFunction((s) => document.querySelector(s).textContent === "Oceni polo", NAPIS);
    assert.deepEqual(p.napake, []);
  } finally {
    await ctx.close();
  }
});
