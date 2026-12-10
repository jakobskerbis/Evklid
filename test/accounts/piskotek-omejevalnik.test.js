// SEC-001 (neveljavno kodiran piškotek seje) in SEC-002 (pomnilnik omejevalnika poskusov), server/accounts/auth.js.
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { readCookie, Throttle, COOKIE } from "../../server/accounts/auth.js";
import { DEVICE_COOKIE } from "../../server/accounts/devices.js";

const req = (cookie) => ({ headers: { cookie } });

test("readCookie: neveljavno kodiran piškotek je brez vrednosti, veljavni ostanejo enaki", () => {
  assert.equal(readCookie(req(`${COOKIE}=%E0%A4%A`)), null);
  assert.equal(readCookie(req(`${COOKIE}=%ZZ; x=1`)), null);
  assert.equal(readCookie(req(`${DEVICE_COOKIE}=%`), DEVICE_COOKIE), null);
  assert.equal(readCookie(req(`a=1; ${COOKIE}=abc_-123`)), "abc_-123");
  assert.equal(readCookie(req(`${COOKIE}=a%20b`)), "a b");
  assert.equal(readCookie(req("")), null);
  assert.equal(readCookie({ headers: {} }), null);
});

test("strežnik: neveljaven piškotek seje ali naprave da odgovor kot brez seje (401/200), ne 500", async () => {
  const store = openDb(":memory:");
  const app = createApp(store, { accounts: true, scheduler: false, log: { error() {} } });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  try {
    for (const cookie of [`${COOKIE}=%E0%A4%A`, `${DEVICE_COOKIE}=%ZZ`, `${COOKIE}=%; ${DEVICE_COOKIE}=%`]) {
      const h = { cookie };
      assert.equal((await fetch(`${base}/api/config`, { headers: h })).status, 200, cookie);
      assert.equal((await fetch(`${base}/api/account`, { headers: h })).status, 401, cookie);
      assert.equal((await fetch(`${base}/api/students`, { headers: h })).status, 401, cookie);
      const prijava = await fetch(`${base}/api/login`, { method: "POST", headers: { ...h, "Content-Type": "application/json" }, body: JSON.stringify({ email: "ni@primer.si", password: "napacno-geslo" }) });
      assert.ok(prijava.status < 500, `${cookie} prijava ${prijava.status}`);
    }
  } finally {
    server.close();
  }
});

test("Throttle: zaklep po max neuspehih v oknu, po oknu znova; reset", () => {
  let t = 0;
  const th = new Throttle(3, 1000, { now: () => t });
  for (let i = 0; i < 3; i++) th.fail("a");
  assert.equal(th.blocked("a"), true);
  assert.equal(th.blocked("b"), false);
  t = 1001;
  assert.equal(th.blocked("a"), false, "okno poteklo");
  assert.equal(th.size, 0, "potekli zapis pobrisan ob branju");
  th.fail("a");
  assert.equal(th.blocked("a"), false);
  th.reset("a");
  assert.equal(th.size, 0);
});

test("Throttle: pomnilnik strogo omejen tudi ob naključnih ključih znotraj okna; zaklenjen ključ ostane zaklenjen", () => {
  let t = 0;
  const th = new Throttle(5, 60_000, { maxKeys: 1000, now: () => t });
  for (let i = 0; i < 5; i++) th.fail("zrtev@primer.si");
  t = 10; // napad: 50.000 naključnih e-naslovov v isti sekundi
  for (let i = 0; i < 50_000; i++) th.fail(`r${i}@x.si`);
  assert.ok(th.size <= 1000, `${th.size} zapisov`);
  // Z manj kot maxKeys ključi žrtev ostane zaklenjena (z več tudi: test spodaj).
  const th2 = new Throttle(5, 60_000, { maxKeys: 1000, now: () => t });
  for (let i = 0; i < 5; i++) th2.fail("zrtev@primer.si");
  for (let i = 0; i < 998; i++) th2.fail(`r${i}@x.si`);
  assert.equal(th2.blocked("zrtev@primer.si"), true);
});

test("Throttle: potekli zapisi se pometejo brez pregleda vse tabele ob vsakem neuspehu (čas je omejen)", () => {
  let t = 0;
  const th = new Throttle(5, 60_000, { maxKeys: 20_000, now: () => t });
  for (let i = 0; i < 20_000; i++) th.fail(`a${i}`);
  // Polna tabela, vsi zapisi še veljajo: 20.000 novih neuspehov (prej vsak pregledal vseh 20.000 zapisov).
  const t0 = process.hrtime.bigint();
  for (let i = 0; i < 20_000; i++) th.fail(`b${i}`);
  const ms = Number(process.hrtime.bigint() - t0) / 1e6;
  assert.ok(th.size <= 20_000);
  assert.ok(ms < 2000, `${ms} ms`);
  t = 120_000; // vse poteklo: naslednji neuspeh pomete
  th.fail("c");
  assert.equal(th.size, 1);
});

test("Throttle: novo okno istega ključa gre na konec vrstnega reda (pometanje ne ustavi pri njem)", () => {
  let t = 0;
  const th = new Throttle(5, 1000, { now: () => t });
  th.fail("a");
  t = 500;
  th.fail("b");
  t = 1200; // a poteklo, b še ne
  th.fail("a"); // a znova, zdaj za b
  t = 1600; // b poteklo, a ne
  th.fail("c");
  t = 1601 + 100; // pometanje (1/10 okna)
  th.fail("d");
  assert.equal(th.blocked("b"), false);
  assert.deepEqual([...th.hits.keys()], ["a", "c", "d"]);
});

test("Throttle: dolg ključ (npr. 100 kB e-naslov) se hrani zgoščen, zaklep velja enako; kratki in številčni ključi nespremenjeni", () => {
  const th = new Throttle(2, 60_000);
  const dolg = `${"a".repeat(100_000)}@x.si`;
  th.fail(dolg);
  th.fail(dolg);
  assert.equal(th.blocked(dolg), true);
  assert.ok([...th.hits.keys()].every((k) => String(k).length <= 65));
  th.reset(dolg);
  assert.equal(th.blocked(dolg), false);
  th.fail(42);
  assert.equal(th.hits.get(42).count, 1, "številčni ključ (poti-prijava.js bere hits.get) ostane enak");
  th.fail("kratek@primer.si");
  assert.ok(th.hits.has("kratek@primer.si"));
});

test("Throttle: polna tabela izrine najprej nezaklenjene zapise, zaklep žrtve ostane", () => {
  let t = 0;
  const th = new Throttle(5, 60_000, { maxKeys: 100, now: () => t });
  for (let i = 0; i < 5; i++) th.fail("zrtev@primer.si");
  for (let i = 0; i < 10_000; i++) th.fail(`r${i}@x.si`);
  assert.equal(th.size, 100);
  assert.equal(th.blocked("zrtev@primer.si"), true);
});
