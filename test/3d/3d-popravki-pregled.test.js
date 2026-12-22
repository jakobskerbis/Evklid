// Popravki po pregledu 3D (22. 12. 2026), v brskalniku: globok del atlasa se pokaže sam in se vse vrne (P2-4), oči v
// »Skupine struktur« sledijo plastem (P3-4), vložena slika vesolja na telefonu pod odrom (P2-2), namig ne prekriva organa
// (P3-5), dedni zapis v celi bakteriji (P2-3). Brez brskalnika: merilo (P3-7), sličice organov (P3-3), kader srca (P2-6).
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";

const require = createRequire(import.meta.url);
let playwright = null;
for (const p of ["playwright", process.env.PLAYWRIGHT, "/opt/npm-tools/node_modules/playwright"].filter(Boolean)) {
  try {
    playwright = require(p);
    break;
  } catch {}
}
const D3 = path.resolve("public/3d");

test("sličice: vsi organi iz datotek imajo svojo sličico", async () => {
  const organi = (await import("../../public/3d/modeli/organi/index.js")).default;
  for (const m of organi) assert.ok(fs.existsSync(path.join(D3, "slicice", `${m.id}.webp`)), m.id);
});

test("srce: na računalniku je kader širši od enotske krogle, da konica ni odrezana", () => {
  const { okvir } = JSON.parse(fs.readFileSync(path.join(D3, "modeli/organi-3d/srce.json"), "utf8")).pogledi.celota;
  assert.ok(okvir.polmer >= 1.08, `polmer ${okvir.polmer}`);
});

test("3D v brskalniku: atlas, vesolje na telefonu, bakterija", { skip: playwright ? false : "Playwright ni nameščen", timeout: 300000 }, async (t) => {
  let browser;
  try {
    browser = await playwright.chromium.launch({ args: ["--use-gl=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist"] });
  } catch {
    return t.skip("Chromium ni nameščen");
  }
  const app = createApp(openDb(":memory:"), { accounts: true, scheduler: false, log: { error() {}, info() {}, warn() {} } });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const stran = async (opt) => {
    const ctx = await browser.newContext({ reducedMotion: "reduce", serviceWorkers: "block", locale: "sl-SI", ...opt });
    const p = await ctx.newPage();
    const napake = [];
    p.on("pageerror", (e) => napake.push(String(e)));
    return { ctx, p, napake };
  };
  const TELEFON = { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true };
  const model = async (p, id) => {
    await p.goto("about:blank"); // sicer se zamenja le #naslov in čakanje spodaj ujame še prejšnji model
    await p.goto(`${base}/3d?kakovost=nizka#${id}`, { waitUntil: "load" });
    await p.waitForFunction((id) => location.hash === `#${id}` && document.querySelector(".k3-pregled")?.k3Pregled?.model?.group && !document.querySelector(".k3-nalaganje"), id, { timeout: 120000 });
  };
  try {
    await t.test("atlas: izbrana stegnenica pod mišicami postane vidna, ob zaprtju se vse vrne; srce kot celota", async () => {
      const { ctx, p, napake } = await stran({ viewport: { width: 900, height: 640 } });
      await p.goto(`${base}/3d?kakovost=nizka#atlas`, { waitUntil: "load" });
      await p.waitForFunction(() => window.__atlas?.kit, null, { timeout: 120000 });
      await p.locator(".a3-brskaj").click();
      const oko = (ime) => p.evaluate((ime) => [...document.querySelectorAll(".a3-drevo > .a3-vozel")].find((x) => x.querySelector(".a3-vozel-ime").textContent === ime).querySelector(".a3-oko").getAttribute("aria-pressed"), ime);
      assert.equal(await oko("Mišice"), "false");
      await p.evaluate(() => window.__atlas.preklopiSloj("misice", true));
      assert.equal(await oko("Mišice"), "true", "oko sledi stikalu plasti");
      const vidni = () => p.evaluate(() => window.__atlas.kit.scene.getObjectsByProperty("isBatchedMesh", true).reduce((n, b) => n + Object.keys(b.userData).filter((k) => /^\d+$/.test(k) && b.getVisibleAt(+k)).length, 0));
      const prej = await vidni();
      const r = await p.evaluate(async () => {
        await window.__atlas.izberiIzSeznama("Femur.r");
        return { izbran: window.__atlas.izbran, stekleni: window.__atlas.stekleni };
      });
      assert.equal(r.izbran, "Femur.r");
      assert.ok(r.stekleni.length >= 3, `pred stegnenico: ${r.stekleni}`);
      assert.ok(r.stekleni.some((id) => /Rectus femoris|Vastus/.test(id)), `${r.stekleni}`);
      assert.equal(await vidni(), prej - 1 - r.stekleni.length, "ostalo telo ostane");
      // izbrani del z obeh strani: skozi odprtino v mreži (levi prekat) se ne vidi obris kot modra ploskev (2 = DoubleSide)
      assert.deepEqual(await p.evaluate(() => { const s = []; window.__atlas.kit.scene.traverse((o) => o.visible && o.isMesh && o.material.userData?.sij && s.push(o.material.side)); return s; }), [2]);
      // rentgen že sam vse naredi prosojno: posebnega stekla takrat ni
      await p.evaluate(() => window.__atlas.nastavi("rentgen", true));
      await p.waitForFunction(() => window.__atlas.stekleni.length === 0, null, { timeout: 20000 });
      await p.evaluate(() => window.__atlas.nastavi("rentgen", false));
      await p.waitForFunction(() => window.__atlas.stekleni.length > 0, null, { timeout: 20000 });
      await p.evaluate(() => window.__atlas.izberi(null));
      assert.deepEqual(await p.evaluate(() => window.__atlas.stekleni), []);
      assert.equal(await vidni(), prej, "po preklicu so vsi deli spet na svojem mestu");
      // cel organ iz iskanja
      await p.evaluate(async () => {
        document.querySelector(".a3-iskanje input").value = "srce";
        document.querySelector(".a3-iskanje input").dispatchEvent(new Event("input"));
        document.querySelector(".a3-rez").click();
      });
      await p.waitForFunction(() => /^skupina:zile\//.test(window.__atlas.izbran || ""), null, { timeout: 60000 });
      assert.equal(await p.locator(".a3-kartica h2").textContent(), "Srce");
      assert.ok((await p.evaluate(() => window.__atlas.stekleni)).length > 0, "kosti prsnega koša ali pljuča pred srcem");
      await p.keyboard.press("Escape");
      assert.equal(await p.evaluate(() => window.__atlas.izbran), null);
      assert.deepEqual(napake, []);
      await ctx.close();
    });

    await t.test("telefon: slika »Kako Luno vidimo« in namig sta pod odrom, na računalniku je slika na odru", async () => {
      const stanje = () => {
        const v = document.querySelector(".k3-vlozek"), pl = document.querySelector("canvas.k3-platno").getBoundingClientRect();
        const m = document.querySelector(".k3-pregled").k3Pregled.model.vlozek;
        const n = document.querySelector(".k3-namig");
        return { skrit: v.hidden, pod: v.getBoundingClientRect().top >= pl.bottom - 1, sprite: m.sprite.layers.test(document.querySelector(".k3-pregled").k3Pregled.kit.camera.layers), namig: n ? n.getBoundingClientRect().top >= pl.bottom - 1 : null };
      };
      const tel = await stran(TELEFON);
      for (const id of ["lunine-mene", "letni-casi", "mrki"]) {
        await model(tel.p, id);
        assert.deepEqual(await tel.p.evaluate(stanje), { skrit: false, pod: true, sprite: false, namig: true }, id);
      }
      // »Zakaj ni mrka vsak mesec« slike nima
      await tel.p.locator(".k3-seg button", { hasText: "Zakaj" }).evaluate((b) => b.click());
      assert.equal(await tel.p.evaluate(() => document.querySelector(".k3-vlozek").hidden), true);
      assert.deepEqual(tel.napake, []);
      await tel.ctx.close();
      const pc = await stran({ viewport: { width: 1280, height: 800 } });
      await model(pc.p, "lunine-mene");
      const s = await pc.p.evaluate(stanje);
      assert.equal(s.skrit, true);
      assert.equal(s.sprite, true);
      // merilo: velike razdalje z besedo; namigni sij na organu ne presvetli belega dela
      const m = await pc.p.evaluate(async () => {
        const { lepaDolzina, stevilkaMerila } = await import("/3d/scena.js");
        const { mocSija } = await import("/3d/pregledovalnik.js");
        const belo = { r: 1, g: 1, b: 1 };
        return { d: lepaDolzina(6e12).oznaka, v: [0.5, 200, 50000].map((x) => stevilkaMerila(x, "sl")), en: stevilkaMerila(5e9, "en"), sij: [mocSija(belo, true), mocSija(belo, false)] };
      });
      assert.equal(m.d, "5 milijard km");
      assert.deepEqual(m.v, ["0,5", "200", "50\u00a0000"]);
      assert.equal(m.en, "5 billion");
      assert.ok(m.sij[0] < 0.1 && m.sij[1] === 0.55, `${m.sij}`);
      await pc.ctx.close();
    });

    await t.test("bakterija: »Cela celica« in »Dedni zapis« skrijeta membrano pred nukleoidom", async () => {
      const { ctx, p, napake } = await stran({ viewport: { width: 640, height: 520 } });
      await model(p, "celica-bakterijska");
      const vidnaMembrana = () =>
        p.evaluate(() => {
          const { model, kit } = document.querySelector(".k3-pregled").k3Pregled;
          const m = model.deli.find((d) => d.id === "membrana");
          return m && m.meshes.some((x) => x.visible && x.layers.test(kit.camera.layers));
        });
      await p.locator(".k3-seg button", { hasText: "Cela celica" }).evaluate((b) => b.click());
      assert.equal(await vidnaMembrana(), true);
      await p.locator(".k3-del", { hasText: "Dedni zapis" }).evaluate((b) => b.click());
      assert.equal(await vidnaMembrana(), false);
      await p.locator(".k3-info-zapri").evaluate((b) => b.click());
      assert.equal(await vidnaMembrana(), true, "po zaprtju je celica spet cela");
      assert.deepEqual(napake, []);
      await ctx.close();
    });
    await t.test("oko: brez mišic beločnica nima njihove pečene sence, z njimi jo ima", async () => {
      const { ctx, p, napake } = await stran({ viewport: { width: 640, height: 520 } });
      await model(p, "organ-oko");
      const senca = () => p.evaluate(() => document.querySelector(".k3-pregled").k3Pregled.model.deli.find((d) => d.id === "belocnica").meshes.map((m) => m.material.aoMapIntensity));
      const prej = await senca();
      assert.ok(prej.length && prej.every((x) => x > 0), `${prej}`);
      await p.locator(".k3-del", { hasText: "Ovojnice zrkla" }).evaluate((b) => b.click());
      assert.ok((await senca()).every((x) => x === 0));
      await p.locator(".k3-info-zapri").evaluate((b) => b.click());
      assert.deepEqual(await senca(), prej);
      assert.deepEqual(napake, []);
      await ctx.close();
    });
  } finally {
    await browser.close();
    await new Promise((r) => server.close(r));
  }
});

test("atlas: nobena struktura nima imena z vprašaji iz vira (»????????«, »?x«), vsaka ima slovensko ime", () => {
  const beri = (f) => JSON.parse(fs.readFileSync(new URL(`../../public/3d/${f}`, import.meta.url), "utf8"));
  const imena = beri("atlas-imena.json");
  for (const r of beri("atlas-strukture.json")) {
    assert.doesNotMatch(r.ime, /\?/, r.id);
    assert.ok(imena[r.ime]?.sl, r.ime);
  }
});

test("vložena slika vesolja: smer besedila ni podedovana (arabščina: »osvetljeno 26 %«)", () => {
  assert.match(fs.readFileSync(new URL("../../public/3d/pregledovalnik.js", import.meta.url), "utf8"), /vlozekEl\.dir = "ltr"/);
});
