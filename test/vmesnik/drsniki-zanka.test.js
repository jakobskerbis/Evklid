// AUDIT-171 (nočna matrika, telefon v WebKitu, 9. 12. 2026): ob zasuku telefona v kalkulatorju je WebKit javil »ResizeObserver
// loop completed with undelivered notifications«. Ročni zagon z dnevnikom opazovalcev (10. 12.) je pokazal, da klic
// opazovalca v public/drsniki.js (razredi drs*, --drs-*) v isti sličici spremeni širino spodnje vrstice zavihkov, ki je
// bila tisto sličico že javljena. Zdaj opazovalec v svojem klicu postavitve ne spreminja; oznake nastavi v naslednji sličici.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";

const require = createRequire(import.meta.url);
let playwright = null;
try {
  playwright = require("playwright");
} catch {}

test("drsniki: klic opazovalca velikosti ne spremeni razredov ali slogov (oznake v naslednji sličici)", { skip: !playwright && "ni Playwrighta" }, async () => {
  const src = fs.readFileSync(path.resolve("public/drsniki.js"), "utf8");
  const b = await playwright.chromium.launch();
  try {
    const p = await b.newPage({ viewport: { width: 400, height: 300 } });
    await p.route("http://evklid.test/**", (r) =>
      r.request().url().endsWith("/drsniki.js")
        ? r.fulfill({ contentType: "text/javascript", body: src })
        : r.fulfill({ contentType: "text/html", body: '<div class="seg" style="overflow-x:auto;white-space:nowrap;width:300px"><span style="display:inline-block;width:200px">a</span></div>' }),
    );
    await p.goto("http://evklid.test/");
    const r = await p.evaluate(async () => {
      // Opazovalec velikosti, ki po vsakem klicu prebere spremembe razredov in slogov, narejene med klicem.
      const RO = window.ResizeObserver;
      const med = [];
      window.ResizeObserver = class extends RO {
        constructor(cb) {
          const mo = new MutationObserver(() => {});
          super((v, o) => {
            mo.observe(document.body, { subtree: true, attributes: true, attributeFilter: ["class", "style"] });
            cb(v, o);
            med.push(...mo.takeRecords().map((m) => `${m.target.className}:${m.attributeName}`));
            mo.disconnect();
          });
        }
      };
      const { initDrsniki } = await import("/drsniki.js");
      initDrsniki();
      const seg = document.querySelector(".seg");
      const frames = (n) => new Promise((res) => { const f = () => (n-- ? requestAnimationFrame(f) : res()); f(); });
      await frames(3);
      med.length = 0;
      seg.style.width = "120px"; // vrstica postane drsna
      await frames(4);
      return { med, drs: seg.classList.contains("drs") };
    });
    assert.deepEqual(r.med, [], "brez sprememb postavitve v klicu opazovalca");
    assert.equal(r.drs, true, "vrstica je označena v naslednji sličici");
  } finally {
    await b.close();
  }
});
