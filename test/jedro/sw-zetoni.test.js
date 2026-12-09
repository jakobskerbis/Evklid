// Service worker ne shrani naslova z žetonom ali kodo v poizvedbi (POLJA_ZETONA v public/sw.js): ne kot ključ, ne kot
// Response.url, ne v glavi. Povezave s strežnika: /?reset=, /?verify=, /?gost=, ?koda=, /?geslo=, /placaj.html?t= in
// &session_id= (vrnitev s Stripa). Ob počasnem omrežju je stran poslala location.href z žetonom v »precache«, preden ga je
// public/racun/account.js počistil iz naslova; ob aktivaciji se take kopije starejšega service workerja pobrišejo.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import vm from "node:vm";

const SRC = fs.readFileSync(new URL("../../public/sw.js", import.meta.url), "utf8");
const ORIGIN = "https://evklid.test";
const ZETON = /ZZTOK/;
const abs = (u) => new URL(typeof u === "string" ? u : u.url, ORIGIN).href;

function load({ okna = [], shranjeno = {} } = {}) {
  const handlers = {};
  const stores = new Map(Object.entries(shranjeno).map(([n, urls]) => [n, new Map(urls.map((u) => [abs(u), new Response("x")]))]));
  const caches = {
    open: async (n) => {
      if (!stores.has(n)) stores.set(n, new Map());
      const m = stores.get(n);
      return { put: async (req, res) => void m.set(abs(req), res), match: async (req) => m.get(abs(req)), keys: async () => [...m.keys()].map((url) => ({ url })), delete: async (r) => m.delete(abs(r)) };
    },
    keys: async () => [...stores.keys()],
    delete: async (n) => stores.delete(n),
    match: async (req) => {
      for (const m of stores.values()) if (m.has(abs(req))) return m.get(abs(req));
    },
  };
  const clients = { matchAll: async () => okna, claim: async () => {} };
  const self = { location: { origin: ORIGIN }, addEventListener: (t, fn) => (handlers[t] ||= []).push(fn), skipWaiting() {}, clients };
  const fetched = [];
  const fetchFn = async (req) => {
    const u = abs(req);
    fetched.push(u);
    const html = !/\.(js|css)$|^\/api\//.test(new URL(u).pathname);
    const res = new Response(html ? "<!doctype html><title>Evklid</title>" : "{}", { status: 200, headers: { "content-type": html ? "text/html" : "application/json", "cache-control": "no-cache" } });
    return Object.defineProperty(res, "type", { value: "basic" }); // v brskalniku »basic«
  };
  const ctx = vm.createContext({ self, caches, fetch: fetchFn, URL, Response, Headers, AbortController, setTimeout, clearTimeout, Promise, JSON, console });
  vm.runInContext(SRC, ctx);
  const fire = async (type, ev) => {
    const waits = [];
    for (const fn of handlers[type] || []) fn({ ...ev, waitUntil: (p) => waits.push(p), respondWith: (p) => waits.push((ev.responded = true, p)) });
    ev.results = await Promise.all(waits);
    await new Promise((r) => setTimeout(r, 10));
    return ev;
  };
  const nav = (path) => fire("fetch", { request: { method: "GET", url: abs(path), mode: "navigate" }, resultingClientId: "stran-1" });
  const get = (path) => fire("fetch", { request: { method: "GET", url: abs(path), mode: "cors" }, clientId: "stran-1" });
  // Vsi zapisi v vseh predpomnilnikih: ključ, Response.url in glave.
  const zapisi = () => [...stores.entries()].flatMap(([n, m]) => [...m.entries()].map(([key, res]) => ({ cache: n, key, resUrl: res.url, glave: [...res.headers.entries()].map(([k, v]) => `${k}: ${v}`) })));
  const zZetonom = () => zapisi().filter((z) => ZETON.test(z.key) || ZETON.test(z.resUrl) || z.glave.some((g) => ZETON.test(g)));
  return { stores, fire, nav, get, fetched, zapisi, zZetonom };
}

test("precache: location.href z žetonom (preden ga account.js počisti) se ne prenese in ne shrani, drugi naslovi da", async () => {
  const sw = load();
  const urls = ["/?reset=ZZTOK1", "/?verify=ZZTOK2", "/?gost=ZZTOK3", "/?koda=ZZTOK4", "/vabilo?koda=ZZTOK5", "/placaj.html?t=ZZTOK6&session_id=cs_ZZTOK7", "/?billing=success&session_id=cs_ZZTOK8", "/?geslo=ZZTOK9", "/?pogled=chat", "/app.js"];
  await sw.fire("message", { data: { type: "precache", urls: urls.map(abs) }, ports: [] });
  assert.deepEqual(sw.zZetonom(), [], "zapisi z žetonom");
  assert.deepEqual(sw.fetched.filter((u) => ZETON.test(u)), [], "service worker žetona ne pošlje še enkrat na strežnik");
  const kljuci = sw.zapisi().map((z) => z.key);
  for (const u of ["/?pogled=chat", "/app.js"]) assert.ok(kljuci.includes(abs(u)), `${u} je shranjen`);
});

test("navigacija na stran z žetonom: odgovor z omrežja, kopija se ne shrani; ista stran brez žetona se shrani", async () => {
  const sw = load();
  for (const p of ["/vabilo?koda=ZZTOK5", "/placaj.html?t=ZZTOK6", "/placaj.html?t=ZZTOK6&session_id=cs_ZZTOK7", "/?geslo=ZZTOK9", "/?reset=ZZTOK1", "/?verify=ZZTOK2", "/?gost=ZZTOK3"]) {
    const ev = await sw.nav(p);
    assert.ok(ev.responded, p);
    assert.equal(ev.results[0].status, 200, p);
  }
  assert.deepEqual(sw.zZetonom(), [], "zapisi z žetonom");
  // Vstopna stran (/?reset=, /?gost= …) je shranjena pod »/«, kot prej.
  assert.ok(sw.zapisi().some((z) => z.key === abs("/")), "kopija vstopne strani");
  await sw.nav("/vabilo");
  assert.ok(sw.zapisi().some((z) => z.key === abs("/vabilo")), "stran brez žetona se shrani kot prej");
});

test("javni API, datoteka, knjižnica ali 3D model z žetonom v poizvedbi se ne shrani", async () => {
  const sw = load();
  for (const p of ["/api/topic?id=1&token=ZZTOK10", "/app.js?t=ZZTOK11", "/vendor/x.js?token=ZZTOK12", "/3d/modeli/a.glb?v=1&koda=ZZTOK13"]) {
    const ev = await sw.get(p);
    assert.ok(ev.responded, p);
    assert.equal(ev.results[0].status, 200, p);
  }
  for (const p of ["/api/topic?id=1", "/vendor/x.js", "/3d/modeli/a.glb?v=1"]) await sw.get(p);
  assert.deepEqual(sw.zZetonom(), []);
  const kljuci = sw.zapisi().map((z) => z.key);
  for (const p of ["/api/topic?id=1", "/vendor/x.js", "/3d/modeli/a.glb?v=1"]) assert.ok(kljuci.includes(abs(p)), `${p} brez žetona se shrani kot prej`);
});

test("aktivacija pobriše kopije z žetonom starejšega service workerja (tudi ob odprti strani), drugo ostane", async () => {
  const static_ = SRC.match(/^const VERSION = "(.+)";$/m)[1] + "-static";
  const sw = load({ okna: [{ id: "stran-1", postMessage() {} }], shranjeno: { [static_]: ["/", "/app.js", "/?reset=ZZTOK1", "/?gost=ZZTOK3", "/vabilo?koda=ZZTOK5", "/vabilo"] } });
  await sw.fire("activate", {});
  assert.deepEqual(sw.zZetonom(), []);
  assert.deepEqual(sw.zapisi().map((z) => z.key).sort(), ["/", "/app.js", "/vabilo"].map(abs).sort());
});

test("POLJA_ZETONA: polja povezav z žetonom da, javna polja povezav ne", () => {
  const m = SRC.match(/^const POLJA_ZETONA = (\/.+\/);$/m);
  assert.ok(m, "public/sw.js: const POLJA_ZETONA");
  const re = vm.runInNewContext(m[1]);
  for (const k of ["reset", "verify", "gost", "token", "koda", "geslo", "t", "session_id"]) assert.ok(re.test(k), k);
  for (const k of ["pogled", "ref", "vir", "utm_source", "billing", "verified", "lang", "id", "r", "v", "starsi", "app", "theme", "subject", "tokens", "kode"]) assert.ok(!re.test(k), k);
});
