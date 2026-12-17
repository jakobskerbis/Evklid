// I-04 (načrt 9,5): naval prijav. scrypt (128 MB na izračun) teče po en naenkrat; vrsta je bila omejena na 8, zato je
// 30 hkratnih prijav dobilo 22 × 503. Zdaj vrsta sprejme, dokler je ocenjeno čakanje krajše od roka (in največ 64),
// izračun po roku se ne začne. server/accounts/auth.js.
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import crypto from "node:crypto";
import { hashPassword, verifyPassword, rehashPassword, SCRYPT_QUEUE_MAX, SCRYPT_CAKANJE_MS, _ponastaviVrsto, _vrsta } from "../../server/accounts/auth.js";

const tih = { error() {}, info() {}, warn() {} };

async function streznik(fn) {
  const store = openDb(":memory:");
  const app = createApp(store, { accounts: true, scheduler: false, resendKey: "re_x", fetchFn: async () => ({ ok: true, status: 200, json: async () => ({ id: "m" }) }), log: tih });
  const server = app.listen(0);
  try {
    await fn({ store, base: `http://127.0.0.1:${server.address().port}` });
  } finally {
    server.close();
    store.db.close?.();
  }
}

test("I-04: 30 hkratnih prijav 30 različnih računov: vse uspejo (prej 8 od 30, ostale 503)", async () => {
  _ponastaviVrsto();
  await streznik(async ({ store, base }) => {
    const h = await hashPassword("Geslo-1234");
    for (let i = 0; i < 30; i++)
      store.db.prepare("INSERT INTO parents (email, password_hash, privacy_version, unsubscribe_token, referral_code, email_verified_at) VALUES (?, ?, 'v', ?, ?, '2026-01-01')").run(`u${i}@primer.si`, h, `t${i}`, `R${i}`);
    const statusi = await Promise.all(
      Array.from({ length: 30 }, (_, i) =>
        fetch(`${base}/api/auth/login`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ email: `u${i}@primer.si`, password: "Geslo-1234" }) }).then(async (r) => (await r.text(), r.status)),
      ),
    );
    assert.deepEqual(statusi, Array(30).fill(200), statusi.join(","));
  });
});

test("I-04: vrsta ostane omejena: nad SCRYPT_QUEUE_MAX hkrati takoj SCRYPT_BUSY, vrsta se nato sprazni", async () => {
  _ponastaviVrsto();
  const stored = await hashPassword("geslo1234");
  const extra = 5;
  const vsi = await Promise.allSettled(Array.from({ length: SCRYPT_QUEUE_MAX + extra }, () => verifyPassword("geslo1234", stored)));
  assert.equal(vsi.filter((r) => r.status === "fulfilled" && r.value === true).length, SCRYPT_QUEUE_MAX);
  const zavrnjeni = vsi.filter((r) => r.status === "rejected");
  assert.equal(zavrnjeni.length, extra);
  assert.ok(zavrnjeni.every((r) => r.reason.code === "SCRYPT_BUSY" && r.reason.status === 503));
  assert.equal(await verifyPassword("geslo1234", stored), true);
});

test("I-04: izračun, ki bi se začel po roku čakanja, se ne začne (SCRYPT_BUSY); ocena čakanja zavrne takoj", async () => {
  _ponastaviVrsto(1e-9); // ocena skoraj nič: vrsta sprejme vse, rok pa ustavi tiste, ki pridejo na vrsto prepozno
  const opts = { N: 2 ** 14, r: 8, p: 1 };
  const rok = 40;
  const s = _vrsta(rok);
  // Brez meritve (prvi naval): sprejme vse, tisti, ki pridejo na vrsto po roku, dobijo SCRYPT_BUSY brez izračuna.
  const t0 = performance.now();
  const izid = await Promise.allSettled(Array.from({ length: 12 }, () => s("x", "sol", 64, opts)));
  const ok = izid.filter((r) => r.status === "fulfilled").length;
  const busy = izid.filter((r) => r.status === "rejected" && r.reason.code === "SCRYPT_BUSY").length;
  assert.equal(ok + busy, 12);
  assert.ok(ok >= 1 && busy >= 1, `uspelih ${ok}, zavrnjenih ${busy}`);
  assert.ok(performance.now() - t0 < rok + ok * 500, "zavrnjeni po roku se niso računali");
  // Zdaj je trajanje izmerjeno: ko je v vrsti toliko, da ocena preseže rok, je zavrnitev takojšnja.
  const zasedi = Array.from({ length: 10 }, () => s("x", "sol", 64, opts).catch((e) => e));
  const a = performance.now();
  await assert.rejects(s("x", "sol", 64, opts), (e) => e.code === "SCRYPT_BUSY");
  assert.ok(performance.now() - a < 200, "takojšnja zavrnitev, brez čakanja na izračune v vrsti");
  await Promise.all(zasedi);
  assert.equal(SCRYPT_CAKANJE_MS, 60_000);
});

test("I-04: naval nad zmogljivostjo na strežniku: odvečne prijave dobijo 503 z Retry-After, ne čakanja brez meje", async () => {
  _ponastaviVrsto();
  await streznik(async ({ base }) => {
    const res = await Promise.all(
      Array.from({ length: SCRYPT_QUEUE_MAX + 16 }, (_, i) =>
        fetch(`${base}/api/auth/login`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ email: `naval${i}@primer.si`, password: "napacno123" }) }).then(async (r) => ({ s: r.status, b: await r.json().catch(() => ({})), ra: r.headers.get("retry-after") })),
      ),
    );
    assert.ok(res.every((r) => r.s === 401 || r.s === 503), res.map((r) => r.s).join(","));
    const polni = res.filter((r) => r.s === 503);
    // Vrsta se med prihajanjem zahtevkov že prazni, zato je zavrnjenih lahko nekaj manj kot 16; nekaj jih mora biti.
    assert.ok(polni.length > 0, `503: ${polni.length}`);
    for (const r of polni) {
      assert.match(r.b.error, /preobremenjen/);
      assert.equal(r.ra, "5");
    }
  });
});

test("I-04: ob navalu prijave s starim zapisom gesla ne čakajo še na neobvezno zamenjavo zapisa (samo ko je vrsta prazna)", async () => {
  _ponastaviVrsto();
  // Star zapis (Node privzeto, scrypt$sol$ključ, N = 2^14): prijava ga ob uspehu zamenja, če je vrsta prazna.
  const star = (pw) => {
    const sol = crypto.randomBytes(16).toString("base64");
    return ["scrypt", sol, crypto.scryptSync(pw, Buffer.from(sol, "base64"), 64, { N: 2 ** 14, r: 8, p: 1 }).toString("base64")].join("$");
  };
  await streznik(async ({ store, base }) => {
    for (let i = 0; i < 20; i++)
      store.db.prepare("INSERT INTO parents (email, password_hash, privacy_version, unsubscribe_token, referral_code, email_verified_at) VALUES (?, ?, 'v', ?, ?, '2026-01-01')").run(`s${i}@primer.si`, star("Geslo-1234"), `t${i}`, `S${i}`);
    const statusi = await Promise.all(
      Array.from({ length: 20 }, (_, i) =>
        fetch(`${base}/api/auth/login`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ email: `s${i}@primer.si`, password: "Geslo-1234" }) }).then(async (r) => (await r.text(), r.status)),
      ),
    );
    assert.deepEqual(statusi, Array(20).fill(200));
    const nov = (email) => store.db.prepare("SELECT password_hash AS h FROM parents WHERE email = ?").get(email).h.startsWith("scrypt2$");
    const zamenjanih = Array.from({ length: 20 }, (_, i) => nov(`s${i}@primer.si`)).filter(Boolean).length;
    assert.ok(zamenjanih < 20, `med navalom se zapis ne zamenja pri vseh (zamenjanih ${zamenjanih})`);
    // Sam, brez navala: zapis se zamenja.
    const brez = Array.from({ length: 20 }, (_, i) => `s${i}@primer.si`).find((e) => !nov(e));
    const r = await fetch(`${base}/api/auth/login`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ email: brez, password: "Geslo-1234" }) });
    assert.equal(r.status, 200);
    assert.ok(nov(brez), "brez navala se star zapis zamenja");
  });
  assert.equal(typeof (await rehashPassword("x")), "string", "prazna vrsta: zamenjava teče");
});

test("I-04: hkratni napačni poskusi za isti e-naslov ne obidejo meje ugibanja (poskusi v teku štejejo)", async () => {
  _ponastaviVrsto();
  await streznik(async ({ store, base }) => {
    const h = await hashPassword("Pravo-geslo-1");
    store.db.prepare("INSERT INTO parents (email, password_hash, privacy_version, unsubscribe_token, referral_code, email_verified_at) VALUES ('zrtev@primer.si', ?, 'v', 't', 'Z1', '2026-01-01')").run(h);
    const statusi = await Promise.all(
      Array.from({ length: 40 }, (_, i) =>
        fetch(`${base}/api/auth/login`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ email: "zrtev@primer.si", password: `napacno-${i}` }) }).then(async (r) => (await r.text(), r.status)),
      ),
    );
    const preverjenih = statusi.filter((s) => s === 401).length;
    assert.ok(preverjenih <= 10, `preverjenih gesel ${preverjenih} (meja 10 na e-naslov in IP v 15 min)`);
    assert.equal(statusi.filter((s) => s === 429).length, 40 - preverjenih, statusi.join(","));
    // Po navalu: meja velja (vsi neuspehi zabeleženi), tudi pravo geslo zdaj dobi 429.
    const r = await fetch(`${base}/api/auth/login`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ email: "zrtev@primer.si", password: "Pravo-geslo-1" }) });
    assert.equal(r.status, 429);
  });
});

test("I-04: poskus v teku: Throttle.zacni šteje k meji do konca, konec je idempotenten", async () => {
  const { Throttle } = await import("../../server/accounts/auth.js");
  const t = new Throttle(2, 60_000);
  const a = t.zacni("k");
  assert.equal(t.blocked("k"), false);
  const b = t.zacni("k");
  assert.equal(t.blocked("k"), true, "dva v teku pri meji 2");
  a();
  a();
  assert.equal(t.blocked("k"), false, "dvojni konec ne odšteje dvakrat");
  t.fail("k");
  assert.equal(t.blocked("k"), true, "en neuspeh + en v teku");
  b();
  assert.equal(t.blocked("k"), false);
  assert.equal(t.vTeku.size, 0, "brez puščanja ključev");
});

test("I-04: začetna ocena po zagonu je previdna: prvi naval nad rokom dobi 503 takoj, ne šele po roku", async () => {
  _ponastaviVrsto(); // začetna ocena: 1,5 s za N = 2^17, r = 8 → ~0,19 s za N = 2^14
  const s = _vrsta(1000);
  const opts = { N: 2 ** 14, r: 8, p: 1 };
  const t = performance.now();
  const obljube = Array.from({ length: 20 }, () => s("x", "sol", 64, opts));
  const izidi = await Promise.allSettled(obljube);
  const ok = izidi.filter((r) => r.status === "fulfilled").length;
  const busy = izidi.filter((r) => r.status === "rejected" && r.reason.code === "SCRYPT_BUSY").length;
  assert.equal(ok + busy, 20);
  assert.ok(ok >= 3 && ok <= 8, `sprejetih ${ok} (ocena ~5 v 1 s)`);
  assert.ok(performance.now() - t < 1000 + 2000, "zavrnjeni niso čakali na rok");
});
