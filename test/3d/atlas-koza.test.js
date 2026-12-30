// Koža, oči in srce v atlasu telesa med uporabo: oči sledijo koži, koža po rentgenu in prerezu spet piše globino, podatek
// o tkivu (barva oglišč) berejo samo plasti, ki ga imajo (public/3d/koza-videz.js, tkiva.js, atlas.js).
import { test } from "node:test";
import assert from "node:assert/strict";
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

test("atlas: oči, globina kože, razredi tkiv in senčilniki", { skip: playwright ? false : "Playwright ni nameščen", timeout: 240000 }, async (t) => {
  let browser;
  try {
    browser = await playwright.chromium.launch({ args: ["--use-gl=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist"] });
  } catch {
    return t.skip("Chromium ni nameščen");
  }
  const app = createApp(openDb(":memory:"), { accounts: true, scheduler: false, log: { error() {}, info() {}, warn() {} } });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const ctx = await browser.newContext({ viewport: { width: 800, height: 600 }, reducedMotion: "reduce", serviceWorkers: "block" });
  try {
    const p = await ctx.newPage();
    const napake = [];
    p.on("pageerror", (e) => napake.push(String(e)));
    p.on("console", (m) => /Shader Error|VALIDATE_STATUS|INVALID_/.test(m.text()) && napake.push(m.text().slice(0, 400)));
    await p.goto(`${base}/3d?kakovost=nizka#atlas`, { waitUntil: "load" });
    await p.waitForFunction(() => window.__atlas?.kit, null, { timeout: 120000 });
    await p.evaluate(async () => {
      const A = window.__atlas;
      for (const x of ["koza", "misice", "okostje", "zile", "zivcevje"]) await A.preklopiSloj(x, true);
      const serije = () => A.kit.scene.getObjectsByProperty("isBatchedMesh", true);
      const koza = () => serije().find((b) => b.material.userData.razred === "koza");
      window.__k = {
        ociMisic: () => serije().filter((b) => b.userData.sloj === "misice").flatMap((b) => b.children).map((o) => [o.visible, o.material.transparent]),
        oci: () => koza().children.map((o) => ({ v: o.visible, y: +o.position.y.toFixed(4) })),
        globina: () => [koza().material.depthWrite, koza().material.transparent],
        // razredi z vzorcem iz barve oglišč smejo biti samo v plasteh s tem podatkom
        tuji: () => serije().filter((b) => ["misica", "kost"].includes(b.material.userData.razred) && !["misice", "okostje"].includes(b.userData.sloj)).map((b) => `${b.userData.sloj}: ${b.material.userData.razred}`),
        srce: () => serije().some((b) => b.material.userData.razred === "srcnica"),
      };
    });
    const k = (ime) => p.evaluate((ime) => window.__k[ime](), ime);
    assert.deepEqual(await k("tuji"), []);
    assert.equal(await k("srce"), true);
    const vidni = async () => (await k("oci")).map((o) => o.v);
    assert.deepEqual(await vidni(), [false, false], "z živčevjem sta prikazani pravi očesi");
    await p.evaluate(() => window.__atlas.preklopiSloj("zivcevje", false));
    const oci = await k("oci");
    assert.deepEqual(oci.map((o) => o.v), [true, true]);

    // izbran del za kožo očesa: koža je steklo, nadomestno zrklo ga ne sme zakriti; po izbiri je spet tam
    await p.evaluate(() => window.__atlas.izberi("Medial rectus muscle.r"));
    await p.waitForFunction(() => !window.__k.oci()[0].v, null, { timeout: 30000 });
    await p.evaluate(() => window.__atlas.izberi(null));
    await p.waitForFunction(() => window.__k.oci().every((o) => o.v), null, { timeout: 30000 });
    // izbrana skupina predelov obraza je neprosojna: oči ostanejo, sicer bi bili očesni votlini prazni
    await p.evaluate(() => window.__atlas.izberi("skupina:koza/Regions of head"));
    await p.waitForFunction(() => window.__atlas.kit.scene.getObjectsByProperty("isMesh", true).some((o) => o.userData.zid === "Orbital region.r"), null, { timeout: 30000 });
    assert.deepEqual(await vidni(), [true, true]);
    await p.evaluate(() => window.__atlas.izberi(null));

    // rentgen in prerez v obeh vrstah redov: na koncu mora koža spet pisati globino
    const nastavi = (n, v) => p.evaluate(([n, v]) => window.__atlas.nastavi(n, v), [n, v]);
    assert.deepEqual(await k("globina"), [true, true]);
    await nastavi("rentgen", true);
    assert.deepEqual(await k("globina"), [false, true]);
    await nastavi("rentgen", false);
    assert.deepEqual(await k("globina"), [true, true]);
    await nastavi("prerez", { on: true });
    await nastavi("rentgen", true);
    await nastavi("prerez", { on: false });
    await nastavi("rentgen", false);
    assert.deepEqual(await k("globina"), [true, true]);

    await nastavi("razmik", 0.8);
    assert.ok((await k("oci")).every((o, i) => Math.abs(o.y - oci[i].y) > 0.01), "oči se razmaknejo s kožo");
    await nastavi("razmik", 0);
    assert.deepEqual(await k("oci"), oci);
    await p.evaluate(() => window.__atlas.preklopiSloj("koza", false));
    assert.deepEqual((await k("oci")).map((o) => o.v), [false, false], "brez kože ni oči");
    // mišice brez kože: obraz ima svoji zrkli; neprosojni, ker se prosojni deli rišejo, ko so mišice skrite (scena.js)
    assert.deepEqual(await k("ociMisic"), [[true, false], [true, false]], "obraz iz mišic ima oči");
    // tap na neprosojno zrklo izbere krožno mišico, ne kosti, ki je za njim skrita
    const naOko = await p.evaluate(() => {
      const { scene, camera, renderer } = window.__atlas.kit, r = renderer.domElement.getBoundingClientRect();
      const o = scene.getObjectsByProperty("isMesh", true).find((x) => x.userData.podrocje === "Orbital part of orbicularis oculi.l"), v = o.getWorldPosition(camera.position.clone()).project(camera);
      return [r.left + ((v.x + 1) / 2) * r.width, r.top + ((1 - v.y) / 2) * r.height];
    });
    await p.mouse.click(...naOko);
    await p.waitForFunction(() => window.__atlas.izbran, null, { timeout: 15000 });
    assert.match(await p.evaluate(() => window.__atlas.izbran), /orbicularis oculi/);
    await p.evaluate(() => new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(r))));
    assert.deepEqual(napake, []);
  } finally {
    await ctx.close();
    await browser.close();
    server.close();
  }
});
