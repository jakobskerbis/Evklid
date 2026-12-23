// Lekcija zgradi 3D model v koraku, ki je še skrit (oder 0×0). Ko korak postane viden, mora biti kader enak kot pri
// modelu, ki je bil viden od začetka: sicer je na telefonu odrezan rob (ledvična arterija, pregled PR #1625).
import { test, before, after } from "node:test";
import assert from "node:assert/strict";
import path from "node:path";
import { fileURLToPath } from "node:url";
import express from "express";
import { mount3d } from "../../server/orodja/tri-d.js";
import { playwright } from "../laboratorij/laboratorij-pomoc.js";

const ROOT = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
const STRAN = `<!doctype html><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<link rel="stylesheet" href="/style.css"><link rel="stylesheet" href="/ui.css"><div id="m"></div>
<script type="module">
import { mountSim } from "/sim/index.js";
window.mount = (id) => mountSim(id, document.getElementById("m"), {});
window.ready = true;
</script>`;

// Ista postavitev poti kot v aplikaciji: mount3d streže tudi three pod /vendor/three (z zamenjanim uvozom).
function serve() {
  const app = express();
  app.get("/t-3d.html", (req, res) => res.type("html").send(STRAN));
  mount3d(app, { csp: { "script-src": ["'self'", "'unsafe-inline'"] }, modules: path.join(ROOT, "node_modules") });
  app.use("/vendor/three/build", express.static(path.join(ROOT, "node_modules/three/build")));
  app.use(express.static(path.join(ROOT, "public")));
  return new Promise((ok) => {
    const s = app.listen(0, "127.0.0.1", () => ok(s));
  });
}

let server, browser, base;
before(async () => {
  if (!playwright) return;
  server = await serve();
  base = `http://127.0.0.1:${server.address().port}`;
  browser = await playwright.chromium.launch({ args: ["--use-angle=swiftshader", "--enable-unsafe-swiftshader"] });
});
after(async () => {
  await browser?.close();
  server?.close();
});

async function kader(skrit) {
  const ctx = await browser.newContext({ viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true, reducedMotion: "reduce" });
  const p = await ctx.newPage();
  await p.goto(`${base}/t-3d.html`);
  await p.waitForFunction(() => window.ready);
  await p.evaluate((skrit) => {
    const m = document.getElementById("m");
    m.style.display = skrit ? "none" : "";
    window.mount("3d-organ-ledvica");
  }, skrit);
  const zgrajen = () => p.waitForFunction(() => [...document.querySelectorAll("#m, #m *")].some((e) => e.k3Pregled?.model?.deli) && !document.querySelector(".k3-nalaganje"), null, { timeout: 60000 });
  await zgrajen();
  if (skrit) {
    const sirina = await p.evaluate(() => [...document.querySelectorAll("#m, #m *")].find((e) => e.k3Pregled).k3Pregled.kit.velikost.w);
    assert.ok(sirina <= 1, "model je bil zgrajen v skritem koraku");
    await p.evaluate(() => { document.getElementById("m").style.display = ""; });
  }
  await p.waitForTimeout(1500);
  const r = await p.evaluate(() => {
    const { kit } = [...document.querySelectorAll("#m, #m *")].find((e) => e.k3Pregled).k3Pregled;
    return { razdalja: kit.camera.position.distanceTo(kit.controls.target), razmerje: kit.camera.aspect };
  });
  await ctx.close();
  return r;
}

test("model, zgrajen v skritem koraku lekcije, je ob prikazu na telefonu v istem kadru kot viden od začetka", { skip: !playwright, timeout: 180000 }, async () => {
  const viden = await kader(false);
  const skrit = await kader(true);
  assert.ok(Math.abs(skrit.razmerje - viden.razmerje) < 0.01, `razmerje ${skrit.razmerje} / ${viden.razmerje}`);
  assert.ok(Math.abs(skrit.razdalja - viden.razdalja) < 0.02 * viden.razdalja, `razdalja kamere ${skrit.razdalja} / ${viden.razdalja}`);
});
