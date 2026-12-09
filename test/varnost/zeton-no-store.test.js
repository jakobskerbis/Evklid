// Strani z žetonom ali kodo v poizvedbi (POLJA_ZETONA v server/app.js in public/sw.js) dobijo Cache-Control: no-store,
// da jih brskalnikov predpomnilnik HTTP ne hrani pod polnim naslovom z žetonom. Vsebina, preusmeritve in ETag ostanejo;
// strani brez žetona ostanejo nespremenjene (no-cache + ETag). Velja tudi za stran za prijavo skupnega gesla (server/accounts/gate.js).
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { openDb } from "../../server/db.js";
import { createApp, POLJA_ZETONA } from "../../server/app.js";

const ROOT = path.join(import.meta.dirname, "..", "..");
const quiet = { error() {}, warn() {}, info() {}, log() {} };
const POLJA = ["reset", "verify", "gost", "token", "koda", "geslo", "t", "session_id"];

async function streznik(fn, env = {}) {
  const prej = Object.fromEntries(Object.keys(env).map((k) => [k, process.env[k]]));
  Object.assign(process.env, env);
  const store = openDb(":memory:");
  let server;
  try {
    server = createApp(store, { accounts: !env.EVKLID_PASSWORD, scheduler: false, resendKey: "", log: quiet }).listen(0);
    await new Promise((r) => server.once("listening", r));
    await fn(`http://127.0.0.1:${server.address().port}`);
  } finally {
    server?.close();
    for (const [k, v] of Object.entries(prej)) v === undefined ? delete process.env[k] : (process.env[k] = v);
  }
}
const get = (base, p, o = {}) => fetch(base + p, { redirect: "manual", ...o, headers: { accept: "text/html", ...o.headers } });

test("strežnik: stran s poljem žetona v poizvedbi → no-store, vsebina, status in ETag kot brez žetona", () =>
  streznik(async (base) => {
    const strani = ["/", "/index.html", "/vabilo", "/placaj.html"];
    const brez = {};
    for (const s of strani) {
      const r = await get(base, s);
      brez[s] = { status: r.status, etag: r.headers.get("etag"), cc: r.headers.get("cache-control"), body: await r.text() };
      assert.equal(brez[s].status, 200, s);
      assert.notEqual(brez[s].cc, "no-store", s);
      assert.ok(brez[s].etag, `${s}: ETag`);
    }
    for (const s of strani) {
      for (const polje of POLJA) {
        for (const q of [`?${polje}=ZZTOK`, `?vir=pilot&${polje}=ZZTOK`]) {
          const r = await get(base, s + q);
          assert.equal(r.headers.get("cache-control"), "no-store", s + q);
          assert.equal(r.status, brez[s].status, s + q);
          assert.equal(r.headers.get("etag"), brez[s].etag, s + q);
          assert.equal(await r.text(), brez[s].body, s + q);
        }
      }
      // Pogojna zahteva (ETag) ostane 304, a brez shranjevanja.
      const h = await get(base, `${s}?t=ZZTOK`, { headers: { "if-none-match": brez[s].etag } });
      assert.equal(h.status, 304, s);
      assert.equal(h.headers.get("cache-control"), "no-store", s);
      assert.equal((await get(base, `${s}?t=ZZTOK`, { method: "HEAD" })).headers.get("cache-control"), "no-store", `HEAD ${s}`);
    }
    // Plačilna stran z vrnitvijo s Stripa, kot jo pošlje strežnik.
    assert.equal((await get(base, "/placaj.html?t=ZZTOK&session_id=cs_test_1")).headers.get("cache-control"), "no-store");
    // Strani brez polja žetona (tudi podobna imena) ostanejo nespremenjene.
    for (const [p, s] of [["/?days=7", "/"], ["/?utm_source=splet&vir=pilot", "/"], ["/?treset=1&tokens=2&kodaa=3", "/"], ["/vabilo?ime=Miha", "/vabilo"], ["/placaj.html?l=en", "/placaj.html"]]) {
      const r = await get(base, p);
      assert.equal(r.status, brez[s].status, p);
      assert.equal(r.headers.get("cache-control"), brez[s].cc, p);
      assert.equal(r.headers.get("etag"), brez[s].etag, p);
    }
    // /api ima svoja pravila (javni API no-cache, osebni no-store), polje žetona jih ne spremeni.
    assert.equal((await get(base, "/api/paths?t=1")).headers.get("cache-control"), (await get(base, "/api/paths")).headers.get("cache-control"));
    // Polja obrazca (POLJA_OBRAZCA) imajo še vedno prednost: 303 na isto pot brez poizvedbe.
    const o = await get(base, "/?reset=ZZTOK&password=x");
    assert.equal(o.status, 303);
    assert.equal(o.headers.get("cache-control"), "no-store");
  }));

test("strežnik s skupnim geslom (server/accounts/gate.js): stran za prijavo, /?geslo= in strani po prijavi z žetonom → no-store", () =>
  streznik(
    async (base) => {
      const napacno = await get(base, "/?geslo=narobe&reset=ZZTOK");
      assert.equal(napacno.status, 401);
      assert.equal(napacno.headers.get("cache-control"), "no-store");
      const prav = await get(base, "/?geslo=skrivno%20geslo&reset=ZZTOK");
      assert.equal(prav.status, 303);
      assert.equal(prav.headers.get("cache-control"), "no-store");
      const cookie = (prav.headers.get("set-cookie") || "").split(";")[0];
      assert.ok(cookie);
      for (const polje of POLJA.filter((p) => p !== "geslo")) {
        const r = await get(base, `/?${polje}=ZZTOK`, { headers: { cookie } });
        assert.equal(r.status, 200, polje);
        assert.equal(r.headers.get("cache-control"), "no-store", polje);
      }
      const doma = await get(base, "/", { headers: { cookie } });
      assert.equal(doma.status, 200);
      assert.equal(doma.headers.get("cache-control"), "no-cache");
      assert.ok(doma.headers.get("etag"));
    },
    { EVKLID_PASSWORD: "skrivno geslo", EVKLID_ACCOUNTS: "0", EVKLID_GATE: "" },
  ));

test("service worker ima isti seznam polj žetona kot strežnik", () => {
  const sw = fs.readFileSync(path.join(ROOT, "public/sw.js"), "utf8").match(/^const POLJA_ZETONA = (\/.+\/);$/m);
  assert.ok(sw, "public/sw.js: const POLJA_ZETONA");
  assert.equal(sw[1], String(POLJA_ZETONA));
  for (const p of POLJA) assert.ok(POLJA_ZETONA.test(p), p);
});
