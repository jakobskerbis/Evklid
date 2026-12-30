// UX-197 (#1633): ob odprtju lekcije na telefonu gumb »Začni test« (Test predznanja) ni pod krogi Nazaj · 1/12 · Naprej.
// Nočni preizkus v WebKitu (390 × 664) je padal 26.–29. 12. 2026; na 360 × 640 je krog s številom korakov gumb prekril.
import test from "node:test";
import assert from "node:assert/strict";
import { chromium, opts, TELEFON, streznik, racunZame, stran } from "../pomocniki/maturant-splet-pomoc.js";

test.after(() => chromium?.close());

test("telefon 360 × 640 in 390 × 664: gumb za test predznanja je ob odprtju lekcije ves viden in nad krogi", opts, async () => {
  const srv = streznik();
  try {
    const racun = await racunZame(srv, "predznanje@test.si");
    const { p, ctx } = await stran(srv.base, racun, { ...TELEFON, viewport: { width: 360, height: 640 } });
    await p.goto(srv.base + "/");
    await p.waitForSelector("#xp-card [data-danes-topic]", { state: "attached" });
    await p.evaluate(() => window.evklid.openLesson("MAT-SS-1/linearna-funkcija"));
    await p.waitForSelector("#tb-pretest");
    for (const [width, height] of [[360, 640], [390, 664]]) {
      await p.setViewportSize({ width, height });
      const m = await p.evaluate(async () => {
        await document.fonts.ready;
        scrollTo(0, 0);
        await new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(r)));
        const gumb = document.querySelector("#tb-pretest");
        const g = gumb.getBoundingClientRect();
        const tocke = [[g.left + 8, g.top + 8], [g.right - 8, g.top + 8], [g.left + 8, g.bottom - 8], [g.right - 8, g.bottom - 8]];
        return {
          dno: g.bottom,
          krogi: document.querySelector("#view-textbook > .tb-stepper").getBoundingClientRect().top,
          zadet: tocke.every(([x, y]) => gumb.contains(document.elementFromPoint(x, y))),
        };
      });
      // 40 px rezerve: WebKit in daljši prevodi besedilo prelomijo drugače kot Chromium.
      assert.ok(m.dno + 40 <= m.krogi, `${width} × ${height}: gumb do ${m.dno}, krogi od ${m.krogi}`);
      assert.ok(m.zadet, `${width} × ${height}: gumb je prekrit`);
    }
    await ctx.close();
  } finally {
    srv.close();
  }
});
