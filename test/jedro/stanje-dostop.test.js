// SEC-003 (utrditev strežnika 9,5): /healthz/stanje javno samo z nujnimi polji, podrobnosti z žetonom ali z localhost.
import { test } from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { JAVNA_POLJA } from "../../server/jedro/stanje-dostop.js";
import { glave, presojaStanja } from "../../scripts/straza.mjs";
import brand from "../../brand.json" with { type: "json" };

const ZETON = "a".repeat(64);
const RENDER = { "X-Forwarded-For": "203.0.113.7" }; // Render (posrednik) vedno doda X-Forwarded-For

async function zStrežnikom(env, fn) {
  const prej = process.env.EVKLID_STANJE_TOKEN;
  if (env === undefined) delete process.env.EVKLID_STANJE_TOKEN;
  else process.env.EVKLID_STANJE_TOKEN = env;
  const app = createApp(openDb(":memory:"), { scheduler: false, backups: false, pomnilnik: false });
  const server = app.listen(0);
  await new Promise((ok) => server.once("listening", ok));
  const base = `http://127.0.0.1:${server.address().port}`;
  const dobi = async (pot, headers = {}) => {
    const r = await fetch(base + pot, { headers });
    return { status: r.status, cc: r.headers.get("cache-control"), telo: r.headers.get("content-type")?.includes("json") ? await r.json() : await r.text() };
  };
  try {
    await fn(dobi);
  } finally {
    server.close();
    if (prej === undefined) delete process.env.EVKLID_STANJE_TOKEN;
    else process.env.EVKLID_STANJE_TOKEN = prej;
  }
}

test("z žetonom: javni klic dobi samo nujna polja (odjemalci delajo naprej), podrobnosti ne", async () => {
  await zStrežnikom(ZETON, async (dobi) => {
    const { status, telo, cc } = await dobi("/healthz/stanje", RENDER);
    assert.equal(status, 200);
    assert.equal(cc, "no-store");
    // Seznam je zapisan tukaj (ne uvožen iz modula): nov javni podatek mora skozi pregled tega testa.
    assert.deepEqual(Object.keys(telo).sort(), ["aktivni", "datoteke", "gorMs", "id", "mirujeMs", "podrobno", "razlicica"]);
    assert.deepEqual([...JAVNA_POLJA, "podrobno"].sort(), Object.keys(telo).sort());
    assert.equal(telo.podrobno, false);
    for (const k of ["razlicica", "datoteke", "id"]) assert.equal(typeof telo[k], "string", k);
    for (const k of ["aktivni", "gorMs"]) assert.equal(typeof telo[k], "number", k);
    for (const k of ["posta", "kopije", "disk", "pomnilnik", "ai", "zagoni", "sifriranje", "preverjevalniki"]) assert.ok(!(k in telo), k);
    // Napačen žeton, prazen žeton ali drugačna oblika glave: enako kot javno.
    for (const a of [`Bearer ${"b".repeat(64)}`, "Bearer ", ZETON, `Basic ${ZETON}`, `Bearer ${ZETON}x`]) {
      assert.equal((await dobi("/healthz/stanje", { ...RENDER, Authorization: a })).telo.podrobno, false, a);
    }
  });
});

test("z žetonom: pravilen Bearer ali localhost brez posredniških glav dobi vse podrobnosti", async () => {
  await zStrežnikom(ZETON, async (dobi) => {
    const s = (await dobi("/healthz/stanje", { ...RENDER, Authorization: `Bearer ${ZETON}` })).telo;
    for (const k of ["posta", "kopije", "pomnilnik", "sifriranje", "preverjevalniki", "razlicica"]) assert.ok(k in s, k);
    assert.ok(!("podrobno" in s));
    // scripts/nadzor.js in scripts/vaja-obnove.mjs: isti računalnik.
    assert.ok("pomnilnik" in (await dobi("/healthz/stanje")).telo);
    // Posredovano (tudi z zanke, npr. lokalni posrednik): ni »isti računalnik«.
    for (const h of [{ Forwarded: "for=203.0.113.7" }, { "X-Real-IP": "203.0.113.7" }, { "CF-Connecting-IP": "203.0.113.7" }, RENDER]) assert.equal((await dobi("/healthz/stanje", h)).telo.podrobno, false, JSON.stringify(h));
  });
});

test("brez žetona (pred nastavitvijo v Renderju): vse kot prej", async () => {
  await zStrežnikom(undefined, async (dobi) => {
    const s = (await dobi("/healthz/stanje", RENDER)).telo;
    assert.ok("posta" in s && "pomnilnik" in s && !("podrobno" in s));
  });
});

test("/healthz/alarm in /healthz ostaneta javna (UptimeRobot, gostovanje)", async () => {
  await zStrežnikom(ZETON, async (dobi) => {
    assert.equal((await dobi("/healthz", RENDER)).telo, "ok");
    const a = await dobi("/healthz/alarm", RENDER);
    assert.ok(a.status === 200 || a.status === 503);
    assert.match(a.telo, /^(ok|alarm: [a-z,]+)$/);
  });
});

test("Straža: žeton pošlje samo na /healthz/* lastne domene ali Renderja po https; brez podrobnosti je napaka", () => {
  const env = { EVKLID_STANJE_TOKEN: ZETON };
  assert.equal(glave("/healthz/stanje", { osnova: `https://${brand.domain}`, env }).Authorization, `Bearer ${ZETON}`);
  assert.equal(glave("/healthz/stanje", { osnova: "https://evklid-a6az.onrender.com", env }).Authorization, `Bearer ${ZETON}`);
  for (const osnova of ["https://napadalec.example", `http://${brand.domain}`, "https://onrender.com.napadalec.example", "https://napadalec.onrender.com", "ni-naslov"]) {
    assert.equal(glave("/healthz/stanje", { osnova, env }).Authorization, undefined, osnova);
  }
  assert.equal(glave("/", { osnova: `https://${brand.domain}`, env }).Authorization, undefined, "ne na druge poti");
  assert.equal(glave("/healthz/stanje", { osnova: `https://${brand.domain}`, env: {} }).Authorization, undefined);
  const { napake } = presojaStanja({ id: "x", razlicica: "abc", datoteke: "d", aktivni: 0, mirujeMs: null, gorMs: 1, podrobno: false });
  assert.ok(napake.some((n) => /EVKLID_STANJE_TOKEN/.test(n)), JSON.stringify(napake));
});
