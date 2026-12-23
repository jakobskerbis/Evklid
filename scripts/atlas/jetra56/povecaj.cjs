// Povečave jeter v pravi aplikaciji (pregled gradnje): node scripts/atlas/jetra56/povecaj.cjs <mapa> [racunalnik|telefon] [ime,ime]
// UCNE=1 učne barve; IZBERI=id,id posnetki izbranega dela; TAP=<json [[id, [x, y, z]], …] v mm> šteje pravilne tape na rezu (CELOTA=1: na celih jetrih).
// Potrebuje playwright (NODE_PATH=$(npm root -g)).
const { spawn } = require("node:child_process"); const fs = require("fs"); const { chromium } = require("playwright");
const [mapa, nap = "racunalnik", izbor = ""] = process.argv.slice(2); const PORT = Number(process.env.POSNETKI_PORT) || 4398, root = require("path").join(__dirname, "../../..");
const S = { // ime: [prerez, levo, dol, [x,y,z], sirina mm] (telesne koordinate jeter)
  zareza: [0, 0, 0, [16, -30, 48], 70], povrsina: [0, 0, 0, [-50, 20, 60], 60], vez: [0, 3, 0, [20, 20, 55], 90], spodaj: [0, 0, 7, [-10, -30, 0], 170], vrata: [0, 18, 3, [0, -10, -10], 90], zadaj: [0, 18, 0, [0, 20, -45], 230], repasti: [0, 18, 0, [0, 25, -45], 80], desno: [0, -7, 0, [-90, 0, 0], 180], odspodaj: [0, 18, -5, [0, -10, -20], 230], zgoraj: [0, 0, -7, [0, 40, 0], 230],
  rez: [1, 0, 0, [0, 0, 0], 235], sotocje: [1, 0, 0, [-10, 56, -27], 80], razcep: [1, 0, 0, [-4, 4, 0], 70], triada: [1, 0, 0, [-46, -4, 4], 50], tkivo: [1, 0, 0, [-88, 0, 0], 26], zolcnik: [1, 0, 0, [-30, -46, 22], 80], kriz: [1, 0, 0, [-70, 14, -6], 44], levi: [1, 0, 0, [48, 44, -20], 90], posevno: [1, 4, 0, [0, 0, 0], 235], posevnoL: [1, -4, 1, [0, 0, 0], 235],
};
(async () => {
  fs.mkdirSync(mapa, { recursive: true }); const tmp = fs.mkdtempSync("/tmp/pov-");
  const srv = spawn(process.execPath, ["--disable-warning=ExperimentalWarning", "server/index.js"], { cwd: root, env: { ...process.env, PORT, EVKLID_MOCK: "1", EVKLID_DB: tmp + "/e.db" }, stdio: "ignore" });
  for (let i = 0; i < 80; i++) { try { if ((await fetch(`http://localhost:${PORT}/3d`)).ok) break; } catch {} await new Promise((r) => setTimeout(r, 250)); }
  const b = await chromium.launch({ args: ["--use-angle=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist"] });
  try {
    const tel = nap === "telefon"; const ctx = await b.newContext(tel ? { viewport: { width: 390, height: 844 }, deviceScaleFactor: 2, isMobile: true, hasTouch: true, reducedMotion: "reduce" } : { viewport: { width: 1280, height: 800 }, reducedMotion: "reduce" });
    await ctx.addInitScript(() => { try { localStorage.setItem("evklid.lang", "sl"); } catch {} });
    const p = await ctx.newPage(); p.on("pageerror", (e) => console.log("napaka", e.message)); p.on("console", (m) => m.type() === "error" && console.log("konzola", m.text().slice(0, 200)));
    await p.goto(`http://localhost:${PORT}/3d?preizkus=1&kakovost=${tel ? "nizka" : "visoka"}#organ-jetra`); await p.waitForSelector(".k3-platno"); await p.waitForFunction(() => !document.querySelector(".k3-nalaganje"), null, { timeout: 200000 }); await p.waitForTimeout(6000); const klik = async () => { const c = await p.locator('canvas').first().boundingBox(); await p.mouse.click(c.x + 12, c.y + c.height - 12); await p.waitForTimeout(800); }; await klik();
    const izh = [0, 0, 0]; const zam = await p.evaluate(() => { let g = null; globalThis.__scena.scene.traverse((o) => { if (o.userData?.merilo) g = o; }); let s = ""; g.traverse((o) => { if (o.userData?.tkivo && !s) s = o.parent.position.toArray().join(" ") + " | " + o.position.toArray().join(" "); }); return s; }); console.log("zamik", zam);
    const Z = (T) => T.map((x, i) => x + izh[i]);
    const tipke = async (t, n) => { await p.locator(".k3-platno").first().focus(); for (let i = 0; i < n; i++) await p.keyboard.press(t); };
    let pr = 0;
    if (process.env.UCNE) { await p.locator(".k3-stikalo", { hasText: "Učne barve" }).locator(".switch").first().click(); await p.waitForTimeout(1500); }
    const L = Object.entries(S).filter(([k]) => !izbor || izbor.split(",").includes(k)).sort((a, b) => a[1][0] - b[1][0]);
    for (const [ime, [c, levo, dol, T, w]] of L) {
      if (c !== pr) { await p.locator(".k3-stikalo", { hasText: "Prerez" }).locator(".switch").first().click(); pr = c; await p.waitForTimeout(4000); }
      await tipke(levo < 0 ? "ArrowRight" : "ArrowLeft", Math.abs(levo)); await tipke("ArrowDown", dol); await p.waitForTimeout(2500);
      const url = await p.evaluate(({ T, w }) => {
        const sc = globalThis.__scena, cam = sc.camera; let g = null; sc.scene.traverse((o) => { if (o.userData?.merilo) g = o; }); const V3 = cam.position.constructor; cam.updateMatrixWorld();
        const m = g.userData.merilo, P = (x) => { const v = g.localToWorld(new V3(...x).multiplyScalar(m / 1000)).project(cam); return [(v.x + 1) / 2, (1 - v.y) / 2]; };
        const o = P(T); const right = new V3(1, 0, 0).applyQuaternion(cam.quaternion); const q = g.localToWorld(new V3(...T).multiplyScalar(m / 1000)).add(right.multiplyScalar(w / 1000 * m)).project(cam); const sir = Math.abs((q.x + 1) / 2 - o[0]);
        const W = sc.canvas.width, H = sc.canvas.height; const ww = sir * W, hh = ww * H / W; cam.setViewOffset(W, H, o[0] * W - ww / 2, o[1] * H - hh / 2, ww, hh); cam.updateProjectionMatrix(); sc.renderer.render(sc.scene, cam); const u = sc.canvas.toDataURL("image/png"); cam.clearViewOffset(); cam.updateProjectionMatrix(); return u; }, { T: Z(T), w });
      fs.writeFileSync(`${mapa}/${nap}-${ime}.png`, Buffer.from(url.split(",")[1], "base64"));
      await tipke(levo < 0 ? "ArrowLeft" : "ArrowRight", Math.abs(levo)); await tipke("ArrowUp", dol);
    }
    if (process.env.IZBERI) for (const c of process.env.CELOTA ? [0] : [0, 1]) {
      if (c !== pr) { await p.locator(".k3-stikalo", { hasText: "Prerez" }).locator(".switch").first().click(); pr = c; await p.waitForTimeout(4000); }
      for (const d of process.env.IZBERI.split(",")) { await p.locator(`[data-del="${d}"]`).first().click(); await p.waitForTimeout(5000); await p.screenshot({ path: `${mapa}/izbira-${c}-${d}.png` }); await klik(); await p.waitForTimeout(3000); }
    }
    if (process.env.TAP) { // tap po točkah reza → izbrani del
      if (!pr && !process.env.CELOTA) { await p.locator(".k3-stikalo", { hasText: "Prerez" }).locator(".switch").first().click(); await p.waitForTimeout(4000); }
      const TT = JSON.parse(fs.readFileSync(process.env.TAP, "utf8")); let dobro = 0;
      for (const [ime, T] of TT) { await klik(); await p.waitForTimeout(1200);
        const [x, y] = await p.evaluate((T) => { const sc = globalThis.__scena; let g = null; sc.scene.traverse((o) => { if (o.userData?.merilo) g = o; }); const V3 = sc.camera.position.constructor; const r = sc.canvas.getBoundingClientRect(); const v = g.localToWorld(new V3(...T).multiplyScalar(g.userData.merilo / 1000)).project(sc.camera); return [r.left + (v.x + 1) / 2 * r.width, r.top + (1 - v.y) / 2 * r.height]; }, Z(T));
         await p.waitForTimeout(900); await p.mouse.click(x, y); await p.waitForTimeout(900); const d = await p.evaluate(() => document.querySelector('[data-del][aria-pressed="true"]')?.dataset.del || null); if (d === ime) dobro++; else console.log("tap", ime, T, "→", d);
      }
      console.log("tap pravilnih", dobro, "/", TT.length);
    }
  } finally { await b.close(); srv.kill(); fs.rmSync(tmp, { recursive: true, force: true }); }
})();
