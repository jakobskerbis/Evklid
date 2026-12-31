// Service worker po objavi nove različice ne sme mešati stare vstopne strani / app.js z novimi lenimi moduli
// (pregled PR #481, točka 1, scenarij »swmix«). Pravi brskalnik (Playwright Chromium, service worker vklopljen).
// »Objavo« posnemamo s posredniškim strežnikom pred aplikacijo: v načinu »nova« ima stran drugo različico
// datotek (glava X-Evklid-App, <meta name="evklid-app">, APP v sw.js, /healthz/stanje) in spremenjene
// /, /app.js in /graph/tools.js. Datotek v public/ ne spreminjamo (testi tečejo vzporedno).
import test from "node:test";
import assert from "node:assert/strict";
import http from "node:http";
import { createRequire } from "node:module";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";
import { brskalnikBrezNadzora } from "../pomocniki/brskalnik-brez-nadzora.js";

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}

const NEW = "nova0000test";
const CHANGED = new Set(["/", "/index.html", "/sw.js", "/app.js", "/graph/tools.js", "/healthz/stanje"]);

async function withDeploy(fn) {
  const app = createApp(openDb(":memory:"), { scheduler: false, log: { error() {}, warn() {}, info() {} } });
  const upstream = app.listen(0);
  const up = `http://127.0.0.1:${upstream.address().port}`;
  const old = (await (await fetch(`${up}/healthz/stanje`)).json()).datoteke;
  assert.ok(old, "/healthz/stanje pove različico datotek");
  const state = { mode: "stara", delayEntry: 0 };
  const proxy = http.createServer(async (req, res) => {
    const url = new URL(req.url, up);
    const changed = state.mode === "nova" && CHANGED.has(url.pathname);
    const headers = { ...req.headers, host: new URL(up).host };
    if (changed) {
      delete headers["if-none-match"];
      delete headers["if-modified-since"];
      headers["accept-encoding"] = "identity";
    }
    if (changed && url.pathname === "/" && state.delayEntry > 0) {
      const ms = state.delayEntry;
      state.delayEntry = 0; // samo prva zahteva (počasno omrežje), ponovna je hitra
      await new Promise((r) => setTimeout(r, ms));
    }
    const r = await fetch(up + req.url, { method: req.method, headers, redirect: "manual" }).catch(() => null);
    if (!r) return res.writeHead(502).end();
    const out = {};
    r.headers.forEach((v, k) => {
      if (!["content-length", "content-encoding", "transfer-encoding", "connection", "etag"].includes(k) || !changed) out[k] = v;
    });
    let body = Buffer.from(await r.arrayBuffer());
    if (changed) {
      let text = body.toString("utf8").split(old).join(NEW);
      if (url.pathname === "/" || url.pathname === "/index.html") text = text.replace("</body>", "<!--NOVA-->\n</body>");
      // oznaka na začetku modula (za uvozi): app.js se lahko osveži (reloadOnceFor), preden pride do konca
      if (url.pathname === "/app.js") text = "window.__evklidNova = 1;\n" + text;
      if (url.pathname === "/graph/tools.js") text += "\n//NOVA\n";
      // nov service worker na vprašanje pove, da je nov (stari ne odgovori): test ve, kateri je res aktiven
      if (url.pathname === "/sw.js") text += '\nself.addEventListener("message", (e) => e.data?.type === "test-nov" && e.ports[0].postMessage(APP));\n';
      body = Buffer.from(text);
      out["cache-control"] = "no-store";
      // fetch() je že razpakiral telo
      delete out["content-encoding"];
    } else if (url.pathname === "/app.js" && r.ok) {
      // stari app.js ima svojo oznako (window.__evklidStara), da test ve, katero različico stran res izvaja
      body = Buffer.concat([Buffer.from("window.__evklidStara = 1;\n"), body]);
      for (const k of ["content-encoding", "content-length", "transfer-encoding", "etag"]) delete out[k];
    } else {
      delete out["content-encoding"];
      delete out["content-length"];
      delete out["transfer-encoding"];
    }
    // nova različica: vsak odgovor strežnika pove novo različico datotek (server/app.js X-Evklid-App)
    if (state.mode === "nova" && out["x-evklid-app"]) out["x-evklid-app"] = NEW;
    res.writeHead(r.status, out);
    res.end(req.method === "HEAD" ? undefined : body);
  });
  proxy.listen(0);
  const base = `http://localhost:${proxy.address().port}`;
  try {
    await fn(base, state);
  } finally {
    proxy.close();
    upstream.close();
  }
}

// Stara različica se namesti in shrani (service worker nadzira stran, app.js in leni graph/tools.js v predpomnilniku).
async function installOld(ctx, base) {
  const p = await ctx.newPage();
  await p.goto(base + "/");
  await p.waitForFunction(() => navigator.serviceWorker?.controller, null, { timeout: 30000 });
  await p.reload();
  await p.waitForTimeout(2500);
  await p.evaluate(() => fetch("/graph/tools.js").then((r) => r.text()));
  await p.waitForTimeout(800);
  assert.equal(await p.evaluate(() => document.documentElement.outerHTML.includes("NOVA")), false);
  return p;
}

const opts = { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 120000 };

// N-08b (j 26. 11. 2026): shranjena vstopna stran se odpre takoj, zato je prvo odprtje po objavi lahko še stara
// stran (s starim app.js, brez mešanja), ki se v nekaj sekundah sama osveži v novo (public/app.js reloadOnceFor).
const novaStran = (p) =>
  p.waitForFunction(() => document.documentElement.outerHTML.includes("NOVA") && window.__evklidNova === 1, null, { timeout: 20000, polling: 200 });
// Vsaka stran (dokument), ki se odpre po objavi, ob zagonu app.js zapiše različico vstopne strani (<meta name="evklid-app">)
// in različico app.js, ki ga izvaja (oznaki __evklidNova / __evklidStara). Prej je test stran pogledal enkrat takoj po
// goto: nova stran po samodejni osvežitvi je bila tedaj lahko že »complete«, app.js (uvozi ga zagon.js) pa še ne
// izveden, kar je bila lažna mešanica (nestanoviten test). Zdaj se preveri vsaka stran, ko res teče njen app.js.
async function zapisujStrani(p) {
  const strani = [];
  await p.exposeFunction("__evklidZapis", (z) => void strani.push(z));
  await p.addInitScript((NEW) => {
    const t = setInterval(() => {
      const js = window.__evklidNova === 1 ? "nova" : window.__evklidStara === 1 ? "stara" : "";
      if (!js) return;
      clearInterval(t);
      window.__evklidZapis({ stran: document.querySelector('meta[name="evklid-app"]')?.content === NEW ? "nova" : "stara", js });
    }, 20);
  }, NEW);
  return strani;
}

test("po objavi: stran se v nekaj sekundah sama odpre v novi različici z novim app.js, leni modul tudi nov (brez mešanja)", opts, async () => {
  await withDeploy(async (base, state) => {
    const ctx = await chromium.newContext({ serviceWorkers: "allow" });
    try {
      const p = await installOld(ctx, base);
      const strani = await zapisujStrani(p);
      state.mode = "nova";
      await p.goto(base + "/");
      await novaStran(p);
      // stara stran (če se pokaže) izvaja stari app.js, nova novega: nobena stran ne meša različic
      await p.waitForTimeout(500);
      assert.ok(strani.length > 0 && strani.at(-1).js === "nova", JSON.stringify(strani));
      for (const s of strani) assert.equal(s.js, s.stran, `vstopna stran in app.js iste različice: ${JSON.stringify(strani)}`);
      await p.waitForTimeout(3000); // nov service worker se medtem namesti in prevzame stran
      assert.equal(await p.evaluate(() => fetch("/graph/tools.js").then((r) => r.text()).then((t) => t.includes("//NOVA"))), true, "leni modul nove različice");
      assert.equal(await p.evaluate(() => window.__evklidNova), 1, "stran izvaja novi app.js (ni mešanice)");
    } finally {
      await ctx.close();
    }
  });
});

// Pregled A2 P1-1: bližnjice ikone (/?pogled=), koda razreda (/?koda=), vir (/?ref=) po objavi.
for (const q of ["/?pogled=chat", "/?koda=ABC123"]) {
  test(`po objavi, vstop s poizvedbo ${q}: v nekaj sekundah nova stran z novim app.js (brez mešanja)`, opts, async () => {
    await withDeploy(async (base, state) => {
      const ctx = await chromium.newContext({ serviceWorkers: "allow" });
      try {
        const p = await installOld(ctx, base);
        const strani = await zapisujStrani(p);
        state.mode = "nova";
        await p.goto(base + q);
        await novaStran(p);
        await p.waitForTimeout(500);
        assert.ok(strani.length > 0 && strani.at(-1).js === "nova", JSON.stringify(strani));
        for (const s of strani) assert.equal(s.js, s.stran, `vstopna stran in app.js iste različice: ${JSON.stringify(strani)}`);
      } finally {
        await ctx.close();
      }
    });
  });
}

// Pregled B2 P1-2: nov service worker ne sme obviseti v »waiting« – nov zavihek po objavi se odpre takoj.
// Brez Playwrighta: njegov razhroščevalnik na service workerju je med menjavo sam povzročil zastoj osvežitve
// (test/pomocniki/brskalnik-brez-nadzora.js).
test("po objavi: nov zavihek in osvežitev se odpreta takoj (nov service worker ne obvisi)", opts, async () => {
  await withDeploy(async (base, state) => {
    const ctx = await brskalnikBrezNadzora(require("playwright").chromium.executablePath());
    try {
      const p = await installOld(ctx, base);
      state.mode = "nova";
      await p.goto(base + "/");
      await p.waitForFunction(() => window.__evklidNova === 1, null, { timeout: 15000 });
      const p2 = await ctx.newPage();
      const t0 = Date.now();
      await p2.goto(base + "/", { timeout: 10000 });
      await p2.waitForFunction(() => window.__evklidNova === 1, null, { timeout: 10000 });
      await p.reload({ timeout: 10000 });
      await p.waitForFunction(() => window.__evklidNova === 1, null, { timeout: 10000 });
      assert.ok(Date.now() - t0 < 15000, `nov zavihek in osvežitev: ${Date.now() - t0} ms`);
      // Nov service worker je prevzel strani in nobeden ne čaka. Samo »nobeden ne čaka« velja tudi, preden brskalnik novega
      // sploh začne nameščati, zato mora aktivni povedati novo različico.
      // 60 s: na obremenjenem stroju Chromium starega včasih zamenja šele po svojih 30 s mirovanja (izmerjeno 31. 12. 2026:
      // 3 s ali okoli 33 s, največ 36 s). Strani medtem delajo, stari bere z omrežja; to, da ne čakajo, je preverjeno zgoraj.
      await p.waitForFunction(
        async (NEW) => {
          const r = await navigator.serviceWorker.getRegistration();
          if (!r?.active || r.waiting || r.installing) return false;
          const ch = new MessageChannel();
          const v = new Promise((ok) => ((ch.port1.onmessage = (e) => ok(e.data)), setTimeout(ok, 700, "")));
          r.active.postMessage({ type: "test-nov" }, [ch.port2]);
          return (await v) === NEW;
        },
        NEW,
        { timeout: 60000, polling: 300 },
      );
    } finally {
      await ctx.close();
    }
  });
});

test("po objavi ob počasnem omrežju: stara stran iz predpomnilnika se sama osveži v novo", opts, async () => {
  await withDeploy(async (base, state) => {
    const ctx = await chromium.newContext({ serviceWorkers: "allow" });
    try {
      const p = await installOld(ctx, base);
      state.mode = "nova";
      state.delayEntry = 6000; // shranjena (stara) stran pride iz predpomnilnika takoj; počasno omrežje zadrži tudi preverjanje v ozadju
      await p.goto(base + "/");
      // do osvežitve stara stran dobiva lene module svoje različice (pregled B2 P2-1)
      const mixed = await p
        // samo na stari strani (meta stare različice; nova stran ima lahko app.js še nenaložen)
        .evaluate((NEW) => {
          const old = () => document.querySelector('meta[name="evklid-app"]')?.content !== NEW;
          return old() ? fetch("/graph/tools.js").then((r) => r.text()).then((t) => old() && t.includes("//NOVA")) : null;
        }, NEW)
        .catch(() => null); // stran se je medtem že osvežila
      assert.notEqual(mixed, true, "stara stran ne sme dobiti novega lenega modula");
      // stara stran ve, da je stara (meta), strežnik pove novo različico -> osvežitev, nato nova stran in app.js
      await p.waitForFunction(() => window.__evklidNova === 1 && document.documentElement.outerHTML.includes("NOVA"), null, { timeout: 30000 });
    } finally {
      await ctx.close();
    }
  });
});

test.after(() => chromium?.close());
