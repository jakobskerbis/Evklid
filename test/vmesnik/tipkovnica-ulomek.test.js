// Tipka a/b za številom na pravi strani (UX-168): 5, a/b, 12 → (5)/(12), kot bi pisali na papir. Prej: 5(12)/().
import test from "node:test";
import { chromium, opts, TELEFON, streznik, racunZame, stran, zavihek } from "../pomocniki/maturant-splet-pomoc.js";

const srv = chromium ? streznik({}) : null;

test("klepet na telefonu: 5, a/b, 12 da pet dvanajstin, prazno polje pa prazen ulomek", opts, async () => {
  const { ctx, p } = await stran(srv.base, await racunZame(srv, "ulomek-tipka@test.si"), { ...TELEFON, viewport: { width: 390, height: 844 } });
  try {
    p.setDefaultTimeout(15000);
    await p.goto(srv.base + "/");
    await p.waitForSelector("#xp-card [data-danes-topic]", { state: "attached" });
    await zavihek(p, "chat");
    await p.waitForSelector("body > .tk", { state: "attached" });
    await p.tap("#input");
    await p.waitForSelector("body.tk-open", { state: "attached" });
    const tipka = (x) => p.locator("body > .tk button", { hasText: x }).first().tap();
    const jePolje = (v, k) => p.waitForFunction(([v, k]) => ((i) => i.value === v && i.selectionStart === k)(document.querySelector("#input")), [v, k]);
    await tipka(/^a\/b$/);
    await jePolje("()/()", 1);
    await p.fill("#input", "");
    await tipka(/^123$/);
    await tipka(/^5$/);
    await tipka(/^a\/b$/);
    await jePolje("(5)/()", 5);
    await p.locator("body > .tk button[aria-label='Briši znak']").first().tap(); // a/b po pomoti: ⌫ vrne 5
    await jePolje("5", 1);
    await tipka(/^a\/b$/);
    await jePolje("(5)/()", 5);
    await tipka(/^1$/);
    await tipka(/^2$/);
    await jePolje("(5)/(12)", 7);
  } finally {
    await ctx.close();
  }
});
