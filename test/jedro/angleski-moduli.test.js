// Angleški vmesnik v brskalniku: strani se naložijo prevedeni moduli (naslov …?l=en), vsak modul en sam naslov, simulacija je
// angleška; slovenski vmesnik ne prenese nobenega prevedenega modula. Zgradba prevodov: test/vsebina/prevod-kode.test.js.
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { createRequire } from "node:module";
import { zazeniStreznik } from "../pomocniki/zagon-streznika.js";

const require = createRequire(import.meta.url);
let playwright = null;
try {
  playwright = require("playwright");
} catch {}

test("angleški učenec dobi prevedene module, slovenski izvirne", { skip: !playwright && "Playwright ni nameščen", timeout: 120_000 }, async () => {
  const mapa = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-en-"));
  const { srv, base } = await zazeniStreznik({ ...process.env, EVKLID_MOCK: "1", EVKLID_MOCK_DELAY_MS: "0", EVKLID_NEWS: "0", EVKLID_DB: path.join(mapa, "t.db"), EVKLID_PASSWORD: "", NODE_ENV: "test" });
  let browser = null;
  try {
    browser = await playwright.chromium.launch();
    const odpri = async (jezik) => {
      const st = await (
        await fetch(`${base}/api/students`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ name: "Test", settings: { language: jezik, school_system: "SI", subject: "FIZ", educational_track: "OSNOVNA", grade: 8 } }) })
      ).json();
      const ctx = await browser.newContext({ locale: jezik === "en" ? "en-GB" : "sl-SI", serviceWorkers: "block" });
      const p = await ctx.newPage();
      const napake = [];
      p.on("pageerror", (e) => napake.push(e.message));
      await p.addInitScript(([l, id]) => {
        localStorage.setItem("evklid.lang", l);
        localStorage.setItem("studentId", id);
      }, [jezik, String(st.id)]);
      await p.goto(`${base}/`);
      await p.waitForSelector("#view-path #xp-card", { state: "visible", timeout: 30_000 });
      await p.waitForLoadState("networkidle").catch(() => {});
      // Splošna stran brez računov ne ve za jezik in vnaprej prenese slovenske module (samo prenos): štejejo le izvedeni.
      const moduli = await p.evaluate(() => {
        const prenos = new Set([...document.querySelectorAll('link[rel="modulepreload"]')].map((x) => x.href));
        return performance.getEntriesByType("resource").filter((x) => /\.js(?:\?|$)/.test(x.name) && (/[?&]l=en/.test(x.name) || !prenos.has(x.name))).map((x) => x.name.replace(location.origin, ""));
      });
      return { ctx, p, napake, moduli };
    };
    const en = await odpri("en");
    const golo = (x) => x.split("?")[0];
    const prevedeni = new Set(en.moduli.filter((x) => /[?&]l=en/.test(x)).map(golo));
    const skupni = new Set(en.moduli.filter((x) => !/[?&]l=en/.test(x)).map(golo));
    assert.ok(prevedeni.has("/app.js"), `prevedenih modulov ${prevedeni.size}`);
    assert.ok(![...prevedeni].some((x) => /\/i18n-osnova\.js$/.test(x)), "jezikovni modul je en sam");
    assert.deepEqual([...prevedeni].filter((x) => skupni.has(x)), [], "isti modul naložen z ?l=en in brez");
    // Simulacija: naslov in razlaga iz slovarja (public/sim/fiz-magnet.js).
    const besedilo = await en.p.evaluate(async () => {
      const { mountSim } = await import("/sim/index.js?l=en");
      const m = document.createElement("div");
      document.body.append(m);
      await mountSim("magnet", m, {});
      return m.innerText;
    });
    assert.doesNotMatch(besedilo, /[čšž]/i);
    assert.match(besedilo, /field|magnet/i);
    assert.deepEqual(en.napake, []);
    await en.ctx.close();

    const sl = await odpri("sl");
    assert.deepEqual(sl.moduli.filter((x) => /[?&]l=en/.test(x)), []);
    assert.deepEqual(sl.napake, []);
  } finally {
    await browser?.close();
    srv.kill();
    fs.rmSync(mapa, { recursive: true, force: true });
  }
});
