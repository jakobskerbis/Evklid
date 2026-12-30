// Tipkovnica v Vadnici na ozkem telefonu (UX-195): zavihki z dejanjem »Tega še ne znam« so jo raztegnili čez rob, zato
// so bili a/b, ⌫, → in »Preveri« na 360 px odrezani.
import test from "node:test";
import assert from "node:assert/strict";
import { chromium, opts, TELEFON, streznik, racunZame, stran } from "../pomocniki/maturant-splet-pomoc.js";

const srv = chromium ? streznik({}) : null;

test("Vadnica: vse tipke so na zaslonu pri 320, 360 in 390 px", opts, async () => {
  const { ctx, p } = await stran(srv.base, await racunZame(srv, "sirina-tipk@test.si"), { ...TELEFON, viewport: { width: 360, height: 740 } });
  try {
    p.setDefaultTimeout(15000);
    // Naloga z vpisom (ne izbira), da se odpre tipkovnica.
    await p.route(/\/(practice\/next|pretest)$/, async (r) => {
      const response = await r.fetch();
      const b = await response.json().catch(() => null);
      if (b?.task?.answerType !== "choice") return r.fulfill({ response });
      const { options, optionsTex, correctIndex, ...task } = b.task;
      return r.fulfill({ response, json: { ...b, task: { ...task, answerType: "number" } } });
    });
    await p.goto(srv.base + "/");
    await p.click("#view-path #xp-card .hero button.primary");
    await p.waitForSelector("body > .tk", { state: "attached" });
    for (let i = 0; i < 20 && !(await p.locator("#answer").isVisible()); i++) {
      for (const s of ["#pt-practice", "#t-practice", "#p-skip"])
        if (await p.locator(s).isVisible()) {
          await p.click(s, { timeout: 2000 }).catch(() => {});
          break;
        }
      await p.waitForTimeout(300);
    }
    await p.tap("#answer");
    await p.waitForSelector("body.tk-open", { state: "attached" });
    await p.waitForSelector("body > .tk .tk-k.dej");
    for (const width of [320, 360, 390]) {
      await p.setViewportSize({ width, height: 740 });
      const cez = () => p.evaluate(() => [...document.querySelectorAll("body > .tk .tk-k, body > .tk .tk-hide")].filter((x) => x.checkVisibility() && x.getBoundingClientRect().right > innerWidth).map((x) => x.textContent.trim() || x.getAttribute("aria-label")));
      assert.deepEqual(await cez(), [], `${width} px`);
      // Vsi zavihki (123, ABC, f(x), Σ) so vidni celi; krajši je raje napis dejanja.
      assert.ok(await p.evaluate(() => ((l) => l.scrollWidth <= l.clientWidth + 1)(document.querySelector("body > .tk .tk-tablist"))), `zavihki pri ${width} px`);
    }
  } finally {
    await ctx.close();
  }
});
