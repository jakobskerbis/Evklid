import { createRequire } from "node:module";
import { createApp } from "../server/app.js";
import { openDb } from "../server/db.js";
const { chromium } = createRequire(import.meta.url)("playwright");
const model = process.argv[2] || "celica-zivalska";
const T0 = Date.now(), log = (...a) => console.log(((Date.now()-T0)/1000).toFixed(1), model, ...a);
const b = await chromium.launch({ args: ["--use-gl=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist"] });
const app = createApp(openDb(":memory:"), { accounts: true, scheduler: false, log: { error() {}, info() {}, warn() {} } });
const s = app.listen(0);
const ctx = await b.newContext({ viewport: { width: +(process.argv[3]||640), height: +(process.argv[4]||520) }, reducedMotion: "reduce", locale: "sl-SI", serviceWorkers: "block" });
const p = await ctx.newPage(); p.setDefaultTimeout(60000);
p.on("console", m => /LONG|FRAME/.test(m.text()) && log(m.text()));
await p.addInitScript(() => { new PerformanceObserver(l => l.getEntries().forEach(e => e.duration > 700 && console.log("LONG " + Math.round(e.duration)))).observe({ type: "longtask", buffered: true }); });
await p.goto(`http://127.0.0.1:${s.address().port}/3d#${model}`, { waitUntil: "load" }); log("load");
await p.waitForSelector("canvas.k3-platno"); log("platno");
for (let i = 0; i < 4; i++) { await p.screenshot({ timeout: 90000 }).catch(e => log("ERR", e.message.slice(0,60))); log("posnetek", i); await p.waitForTimeout(300); }
await b.close(); s.close(); process.exit(0);
