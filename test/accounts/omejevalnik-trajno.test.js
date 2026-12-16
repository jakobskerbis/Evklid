// REV-SRV-007 in SRV-002: omejevalniki zahtev (server/accounts/auth.js Throttle) z omejenim pomnilnikom, prednostnim
// izrinjanjem nezaklenjenih zapisov in trajnim zapisom (tabela omejitve), ki ga ponovni zagon ne ponastavi.
import { test } from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { Throttle } from "../../server/accounts/auth.js";

const URA = 3600_000;

test("REV-SRV-007: polna tabela izrine nezaklenjene zapise, tudi ko je pred njimi več kot 64 zaklepov", () => {
  const th = new Throttle(5, URA, { maxKeys: 100 });
  for (let z = 0; z < 70; z++) for (let i = 0; i < 5; i++) th.fail(`zaklep${z}`);
  for (let i = 0; i < 29; i++) th.fail(`enkrat${i}`);
  for (let i = 0; i < 1000; i++) th.fail(`napad${i}`);
  assert.equal(th.size, 100, "pomnilnik ostane omejen");
  for (let z = 0; z < 70; z++) assert.equal(th.blocked(`zaklep${z}`), true, `zaklep${z} ostane`);
  // Ko so vsi zapisi zaklepi, gre ven najstarejši zaklep (meja pomnilnika ima prednost).
  const polna = new Throttle(1, URA, { maxKeys: 3 });
  for (const k of ["a", "b", "c", "d"]) polna.fail(k);
  assert.equal(polna.size, 3);
  assert.equal(polna.blocked("a"), false);
  assert.equal(polna.blocked("d"), true);
});

test("REV-SRV-007: izrinjanje je hitro tudi pri polni tabeli zaklepov (brez pregleda vseh zapisov)", () => {
  const th = new Throttle(2, URA, { maxKeys: 20_000 });
  for (let z = 0; z < 19_000; z++) for (let i = 0; i < 2; i++) th.fail(`z${z}`);
  const t0 = performance.now();
  for (let i = 0; i < 50_000; i++) th.fail(`n${i}`);
  const ms = performance.now() - t0;
  assert.equal(th.size, 20_000);
  assert.equal(th.blocked("z0"), true, "zaklepi ostanejo, izrinjajo se enkratni neuspehi");
  assert.ok(ms < 2000, `50.000 neuspehov pri polni tabeli: ${Math.round(ms)} ms`);
});

test("REV-SRV-007: trajni omejevalnik: zaklep in delno štetje preživita ponovni zagon; potek in reset ju pobrišeta", () => {
  const db = openDb(":memory:").db;
  let t = 1_000_000;
  const nov = () => new Throttle(3, URA, { trajno: { db, ime: "prijava" }, now: () => t });
  const a = nov();
  for (let i = 0; i < 3; i++) a.fail("ana@primer.si|10.0.0.1");
  a.fail("bor@primer.si|10.0.0.2");
  a.fail("bor@primer.si|10.0.0.2");
  const b = nov(); // »ponovni zagon«
  assert.equal(b.blocked("ana@primer.si|10.0.0.1"), true);
  assert.equal(b.blocked("bor@primer.si|10.0.0.2"), false);
  b.fail("bor@primer.si|10.0.0.2");
  assert.equal(nov().blocked("bor@primer.si|10.0.0.2"), true, "2 pred zagonom + 1 po = meja");
  // V bazi ni e-naslova ali IP, samo zgoščen ključ; drug omejevalnik z istim ključem ne deli zapisa.
  const vrstice = db.prepare("SELECT razred, kljuc FROM omejitve").all();
  assert.ok(vrstice.length >= 2 && vrstice.every((v) => /^#[0-9a-f]{64}$/.test(v.kljuc) && v.razred === "prijava"));
  assert.ok(!JSON.stringify(vrstice).includes("primer.si"));
  assert.equal(new Throttle(3, URA, { trajno: { db, ime: "drugo" }, now: () => t }).blocked("ana@primer.si|10.0.0.1"), false);
  nov().reset("ana@primer.si|10.0.0.1");
  assert.equal(nov().blocked("ana@primer.si|10.0.0.1"), false, "reset pobriše tudi zapis v bazi");
  t += URA + 1;
  assert.equal(nov().blocked("bor@primer.si|10.0.0.2"), false, "okno poteče");
  assert.equal(db.prepare("SELECT COUNT(*) AS n FROM omejitve WHERE razred = 'prijava'").get().n, 0, "potekli zapisi pobrisani ob zagonu");
});

test("REV-SRV-007: ob zagonu se pri polni tabeli naložijo najprej zaklepi", () => {
  const db = openDb(":memory:").db;
  let t = 1_000_000;
  const a = new Throttle(2, URA, { maxKeys: 10, trajno: { db, ime: "x" }, now: () => t });
  for (let i = 0; i < 2; i++) a.fail("zrtev");
  for (let i = 0; i < 9; i++) {
    t += 1000;
    a.fail(`n${i}`); // novejši enkratni neuspehi
  }
  const b = new Throttle(2, URA, { maxKeys: 3, trajno: { db, ime: "x" }, now: () => t });
  assert.equal(b.size, 3);
  assert.equal(b.blocked("zrtev"), true, "zaklep ostane, čeprav je najstarejši");
});

test("REV-SRV-007: trajni omejevalnik: izrinjen zapis gre tudi iz baze (baza ostane omejena); zaprta baza ne ustavi omejevanja", () => {
  const store = openDb(":memory:");
  const db = store.db;
  const napake = [];
  const th = new Throttle(2, URA, { maxKeys: 10, trajno: { db, ime: "x" }, log: { error: (m) => napake.push(m) } });
  for (let i = 0; i < 500; i++) th.fail(`k${i}`);
  assert.equal(db.prepare("SELECT COUNT(*) AS n FROM omejitve").get().n, 10);
  db.close();
  th.fail("po-zaprtju");
  th.fail("po-zaprtju");
  assert.equal(th.blocked("po-zaprtju"), true, "v pomnilniku velja naprej");
  assert.ok(napake.length <= 1, "največ ena vrstica v dnevniku");
});

// Strežnik z računi, katerega pošta (Resend) po želji ne uspe; drugi zagon na isti bazi z isto sejo.
async function streznik(store, posta) {
  const app = createApp(store, {
    accounts: true,
    scheduler: false,
    resendKey: "re_x",
    postaKvota: false, // samo meja na račun; skupna kvota in premor po okvarah: test/accounts/posta-kvota.test.js
    log: { error() {} },
    fetchFn: async (url, init = {}) => {
      const body = init.body ? JSON.parse(init.body) : null;
      posta.klici.push(body);
      if (posta.zamik) await new Promise((r) => setTimeout(r, posta.zamik));
      return posta.padec ? { ok: false, status: 500, json: async () => ({}), text: async () => "napaka" } : { ok: true, status: 200, json: async () => ({ id: "x" }) };
    },
  });
  const server = app.listen(0);
  await new Promise((r) => server.once("listening", r));
  const base = `http://127.0.0.1:${server.address().port}`;
  return { server, base };
}

test("SRV-002: meja treh ročnih poročil na dan preživi ponovni zagon; neuspelo pošiljanje ne šteje, poskusov največ 10", async () => {
  const store = openDb(":memory:");
  const posta = { klici: [], padec: false };
  let s = await streznik(store, posta);
  const jar = {};
  const klic = async (pot, opts = {}) => {
    const cookie = Object.entries(jar).map(([k, v]) => `${k}=${v}`).join("; ");
    const r = await fetch(s.base + pot, { method: opts.method || "GET", redirect: "manual", headers: { "Content-Type": "application/json", cookie }, body: opts.body ? JSON.stringify(opts.body) : undefined });
    for (const c of r.headers.getSetCookie()) {
      const [kv] = c.split(";");
      jar[kv.slice(0, kv.indexOf("="))] = kv.slice(kv.indexOf("=") + 1);
    }
    await r.arrayBuffer();
    return r.status;
  };
  try {
    assert.equal(await klic("/api/auth/register", { method: "POST", body: { email: "porocilo@x.si", password: "geslo1234", accept_privacy: true, birth_date: "1985-04-12" } }), 201);
    const povezava = /\/api\/auth\/verify\?token=[\w-]+/.exec(posta.klici.at(-1).text)[0];
    await klic(povezava);
    assert.equal(await klic("/api/students", { method: "POST", body: { name: "Lan", birth_year: new Date().getFullYear() - 13, consent: true } }), 201);
    const poslji = () => klic("/api/account/weekly-report/send", { method: "POST" });
    // Dva neuspela poskusa (Resend ne deluje) ne porabita meje treh poslanih.
    posta.padec = true;
    assert.equal(await poslji(), 502);
    assert.equal(await poslji(), 502);
    posta.padec = false;
    assert.equal(await poslji(), 200);
    assert.equal(await poslji(), 200);
    // Ponovni zagon (objava): tretje uspe, četrto ne.
    s.server.close();
    s = await streznik(store, posta);
    assert.equal(await poslji(), 200);
    const pred = posta.klici.length;
    assert.equal(await poslji(), 429);
    assert.equal(posta.klici.length, pred, "brez e-pošte nad mejo");
    // Poskusi: skupaj največ 10 na dan, tudi neuspeli (ponavljanje ob izpadu ne pošilja v nedogled).
    store.db.prepare("DELETE FROM omejitve WHERE razred = 'porocilo-poslano'").run();
    s.server.close();
    s = await streznik(store, posta);
    posta.padec = true;
    const statusi = [];
    for (let i = 0; i < 6; i++) statusi.push(await poslji());
    assert.deepEqual(statusi, [502, 502, 502, 502, 502, 429], "5 poskusov pred zagonom + 5 po = 10");
    // Hkratni kliki: pošiljanje v teku šteje k meji (1 poslano + 2 v teku = 3), četrti dobi 429 z besedilom »poteka«.
    store.db.prepare("DELETE FROM omejitve").run();
    s.server.close();
    s = await streznik(store, posta);
    posta.padec = false;
    assert.equal(await poslji(), 200);
    posta.zamik = 300;
    const pred2 = posta.klici.length;
    const hkrati = await Promise.all([poslji(), poslji(), poslji()]);
    posta.zamik = 0;
    assert.deepEqual(hkrati.sort(), [200, 200, 429]);
    assert.equal(posta.klici.length - pred2, 2, "samo dve e-pošti");
    // Prijava z »e-naslovom« export1 z istega omrežja ne šteje k izvozu računa 1 (ključ export1|IP v istem omejevalniku).
    for (let i = 0; i < 10; i++) await klic("/api/auth/login", { method: "POST", body: { email: "export1", password: "napacno" } });
    assert.notEqual(await klic("/api/account/export", { method: "POST", body: { password: "geslo1234" } }), 429);
  } finally {
    s.server.close();
  }
});

test("REV-SRV-007: števci omejitev ne gredo v varnostno kopijo", async () => {
  const fs = await import("node:fs");
  const os = await import("node:os");
  const path = await import("node:path");
  const { makeBackup, listBackups } = await import("../../server/varnost/kopije.js");
  const { DatabaseSync } = await import("node:sqlite");
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-omejitve-"));
  const file = path.join(dir, "evklid.db");
  const store = openDb(file);
  const th = new Throttle(3, URA, { trajno: { db: store.db, ime: "prijava" } });
  for (let i = 0; i < 3; i++) th.fail("ana@primer.si|10.0.0.1");
  for (let i = 0; i < 2000; i++) th.fail(`10.0.${i >> 8}.${i & 255}`);
  const kljuci = store.db.prepare("SELECT kljuc FROM omejitve").all().map((r) => r.kljuc);
  assert.equal(kljuci.length, 2001);
  assert.equal(makeBackup(store.db, file).made, true);
  const datoteka = listBackups(file)[0].file;
  const kopija = new DatabaseSync(datoteka, { readOnly: true });
  assert.equal(kopija.prepare("SELECT COUNT(*) AS n FROM omejitve").get().n, 0);
  kopija.close();
  // Tudi v prostih straneh kopije ni nobenega ključa (izbris brez prepisa bi jih pustil berljive).
  const bajti = fs.readFileSync(datoteka).toString("latin1");
  assert.equal(kljuci.filter((k) => bajti.includes(k)).length, 0);
  assert.equal(store.db.prepare("SELECT COUNT(*) AS n FROM omejitve").get().n, 2001, "baza ostane");
  store.db.close();
  fs.rmSync(dir, { recursive: true, force: true });
});

test("REV-SRV-007: ključ v bazi je HMAC s skrivnostjo (ni golega SHA-256 imena in ključa)", async () => {
  const crypto = await import("node:crypto");
  const db = openDb(":memory:").db;
  new Throttle(3, URA, { trajno: { db, ime: "prijava-ip" } }).fail("10.0.0.1");
  const kljuc = db.prepare("SELECT kljuc FROM omejitve").get().kljuc;
  assert.notEqual(kljuc, `#${crypto.createHash("sha256").update("prijava-ip\u000010.0.0.1").digest("hex")}`);
});
