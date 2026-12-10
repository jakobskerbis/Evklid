// I-04 (načrt 9,5): naval prijav. scrypt (128 MB na izračun) teče po en naenkrat; vrsta je bila omejena na 8, zato je
// 30 hkratnih prijav dobilo 22 × 503. Zdaj vrsta sprejme, dokler je ocenjeno čakanje krajše od roka (in največ 64),
// izračun po roku se ne začne. server/accounts/auth.js.
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { hashPassword, verifyPassword, SCRYPT_QUEUE_MAX, SCRYPT_CAKANJE_MS, _ponastaviVrsto, _vrsta } from "../../server/accounts/auth.js";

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
  _ponastaviVrsto();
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
  assert.ok(performance.now() - a < 20, "takojšnja zavrnitev, brez čakanja");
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
