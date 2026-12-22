// REV-SRV-001: povezava HTTP in opravilo nimata istega življenjskega cikla (prekinjena povezava, opravilo teče naprej,
// zapis v bazo, sočasen SIGTERM). REV-SRV-002: poslušalke »close« se na povezavi keep-alive ne kopičijo.
// server/jedro/zaustavitev.js, server/proces/opravila.js.
import nodeTest from "node:test";
const test = (ime, fn) => nodeTest(ime, { timeout: 20_000 }, fn);
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import net from "node:net";
import http from "node:http";
import v8 from "node:v8";
import vm from "node:vm";
import { DatabaseSync } from "node:sqlite";
import { ustvariZaustavitev, sledenjeZahtevam } from "../../server/jedro/zaustavitev.js";
import { ustvariOpravila, kotOpravilo, opravila as procesnaOpravila, ZaustavitevVTeku } from "../../server/proces/opravila.js";

const cakaj = (ms) => new Promise((r) => setTimeout(r, ms));
// Omejeno čakanje: regresija test podre, ne obesi.
async function dokler(pogoj, ms = 5000) {
  const t0 = Date.now();
  while (!pogoj()) {
    if (Date.now() - t0 > ms) throw new Error(`pogoj ni izpolnjen v ${ms} ms`);
    await cakaj(5);
  }
}
const tih = { log() {}, error() {}, warn() {} };

function lazenZdravje() {
  const z = { cista: 0, sesutja: [] };
  return Object.assign(z, { cistaZaustavitev: () => z.cista++, sesutje: (err, origin) => z.sesutja.push(`${origin}: ${err.message}`) });
}

async function poslusaj(server) {
  await new Promise((r) => server.listen(0, "127.0.0.1", r));
  return server.address().port;
}

async function povezi(port) {
  const sock = net.connect(port, "127.0.0.1");
  await new Promise((r) => sock.once("connect", r));
  let prejeto = "";
  sock.on("data", (d) => (prejeto += d));
  sock.on("error", () => {});
  return { sock, prejeto: () => prejeto };
}

test("REV-SRV-001: prekinjena povezava, opravilo še teče, SIGTERM: zapis v bazo se izvede pred zaprtjem baze, izhod 0", async () => {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-opr-"));
  const db = new DatabaseSync(path.join(dir, "t.db"));
  db.exec("PRAGMA journal_mode=WAL; CREATE TABLE zapis (x TEXT)");
  const reg = ustvariOpravila();
  let zacel;
  const zacetek = new Promise((r) => (zacel = r));
  let sprosti;
  const zunanji = new Promise((r) => (sprosti = r)); // kot klic Stripa, ki traja
  const napake = [];
  const server = http.createServer(
    kotOpravilo(
      "plačilo",
      async (_req, res) => {
        zacel();
        await zunanji;
        try {
          db.prepare("INSERT INTO zapis VALUES ('po klicu')").run();
        } catch (e) {
          napake.push(e.message);
        }
        res.end("ok");
      },
      reg,
    ),
  );
  const port = await poslusaj(server);
  const zdravje = lazenZdravje();
  let koda = null;
  const konec = new Promise((r) => {
    const z = ustvariZaustavitev({ server, app: { locals: {} }, store: { db }, zdravje, rokMs: 3000, cakajMs: 500, korakMs: 10, log: tih, izhod: (c) => r((koda = c)), opravila: reg });
    globalThis.__z = z;
  });
  try {
    const { sock } = await povezi(port);
    sock.write("POST /placilo HTTP/1.1\r\nHost: x\r\nContent-Length: 0\r\n\r\n");
    await zacetek;
    sock.destroy(); // odjemalec prekine (izguba signala, rok Stripa)
    await cakaj(30);
    globalThis.__z.zaustavi("SIGTERM");
    globalThis.__z.zaustavi("SIGTERM"); // sočasen drugi signal nič ne spremeni
    await cakaj(150);
    assert.equal(koda, null, "zaustavitev ne konča, dokler opravilo teče");
    assert.equal(db.isOpen, true, "baza ostane odprta, dokler opravilo teče");
    assert.equal(reg.stevilo(), 1);
    sprosti();
    await konec;
    assert.equal(koda, 0);
    assert.deepEqual(napake, [], "zapis po klicu uspe (baza še odprta)");
    assert.equal(db.isOpen, false, "baza zaprta po koncu opravila");
    assert.equal(zdravje.cista, 1);
    assert.equal(fs.existsSync(path.join(dir, "t.db-wal")), false, "WAL zapisan v bazo");
    const r = new DatabaseSync(path.join(dir, "t.db"), { readOnly: true });
    assert.equal(r.prepare("SELECT COUNT(*) AS n FROM zapis").get().n, 1);
    r.close();
  } finally {
    delete globalThis.__z;
    server.close();
    if (db.isOpen) db.close();
    fs.rmSync(dir, { recursive: true, force: true });
  }
});

test("REV-SRV-001: med zaustavitvijo nova zahteva na odprti povezavi keep-alive ne začne opravila (503, Connection: close)", async () => {
  const reg = ustvariOpravila();
  let izvedeno = 0;
  let sprosti;
  const prvo = new Promise((r) => (sprosti = r));
  const server = http.createServer(
    kotOpravilo(
      "izbris računa",
      async (req, res) => {
        izvedeno++;
        if (req.url === "/prvo") await prvo;
        res.end("ok");
      },
      reg,
    ),
  );
  const port = await poslusaj(server);
  let koda = null;
  const konec = new Promise((r) => {
    globalThis.__z = ustvariZaustavitev({ server, app: { locals: {} }, rokMs: 3000, cakajMs: 500, korakMs: 10, log: tih, izhod: (c) => r((koda = c)), opravila: reg });
  });
  try {
    const a = await povezi(port); // povezava z zahtevkom v teku
    a.sock.write("POST /prvo HTTP/1.1\r\nHost: x\r\nContent-Length: 0\r\n\r\n");
    const b = await povezi(port); // druga povezava keep-alive, trenutno brez zahtevka
    b.sock.write("GET /ogrevanje HTTP/1.1\r\nHost: x\r\n\r\n");
    await dokler(() => /ok$/.test(b.prejeto()));
    globalThis.__z.zaustavi("SIGTERM");
    // Nova zahteva na prvi povezavi (pipelining) med zaustavljanjem.
    a.sock.write("POST /novo HTTP/1.1\r\nHost: x\r\nContent-Length: 0\r\n\r\n");
    await cakaj(50);
    sprosti();
    await konec;
    await dokler(() => a.sock.destroyed || /\r\n\r\n.*\r\n\r\n/s.test(a.prejeto()));
    const odg = a.prejeto();
    const [prvi, drugi = ""] = odg.split(/(?=HTTP\/1\.1 )/);
    assert.match(prvi, /^HTTP\/1\.1 200/);
    assert.match(prvi, /connection: close/i, "prvi odgovor (v teku ob SIGTERM) zapre povezavo");
    // Nova zahteva na isti povezavi: povezava se po prvem odgovoru zapre (zahteva se ne prebere) ali pa dobi 503.
    if (drugi) assert.match(drugi, /^HTTP\/1\.1 503[\s\S]*Retry-After: 60[\s\S]*connection: close/i, drugi);
    assert.equal(izvedeno, 2, "obdelava nove zahteve se ni začela (ogrevanje + prvo)");
    assert.equal(koda, 0);
    a.sock.destroy();
    b.sock.destroy();
  } finally {
    delete globalThis.__z;
    server.close();
  }
});

test("REV-SRV-001: ovita pot, ki jo pokliče nova povezava med zaustavitvijo, odgovori 503 in obdelave ne začne", async () => {
  const reg = ustvariOpravila();
  let izvedeno = 0;
  const pot = kotOpravilo("plačilo", (_req, res) => ((izvedeno++), res.end("ok")), reg);
  const server = http.createServer(pot);
  const port = await poslusaj(server);
  reg.zapri();
  const r = await fetch(`http://127.0.0.1:${port}/`, { method: "POST" });
  assert.equal(r.status, 503);
  assert.equal(r.headers.get("retry-after"), "60");
  assert.equal(r.headers.get("connection"), "close");
  assert.match(r.headers.get("content-type"), /^text\/plain/, "brez JSON: odjemalec pokaže »se posodablja« in tiho ponovi (public/restart-retry.js)");
  assert.equal(izvedeno, 0);
  server.close();
});

test("REV-SRV-001: Express, odgovor v teku ob SIGTERM ima »Connection: close« (povezava keep-alive se ne nadaljuje)", async () => {
  const express = (await import("express")).default;
  const reg = ustvariOpravila();
  const app = express();
  let sprosti;
  const caka = new Promise((r) => (sprosti = r));
  let zacel = false;
  app.get("/pocasi", async (_req, res) => {
    zacel = true;
    await caka;
    res.json({ ok: true });
  });
  const server = app.listen(0, "127.0.0.1");
  await new Promise((r) => server.once("listening", r));
  let koda = null;
  const konec = new Promise((r) => {
    globalThis.__z = ustvariZaustavitev({ server, app, rokMs: 3000, cakajMs: 500, korakMs: 10, log: tih, izhod: (c) => r((koda = c)), opravila: reg });
  });
  try {
    const c = await povezi(server.address().port);
    c.sock.write("GET /pocasi HTTP/1.1\r\nHost: x\r\n\r\n");
    await dokler(() => zacel);
    globalThis.__z.zaustavi("SIGTERM");
    sprosti();
    await dokler(() => /\}$/.test(c.prejeto()));
    assert.match(c.prejeto(), /^HTTP\/1\.1 200/);
    assert.match(c.prejeto(), /connection: close/i, c.prejeto());
    await dokler(() => c.sock.destroyed || c.sock.readableEnded, 2000).catch(() => {});
    await konec;
    assert.equal(koda, 0);
    c.sock.destroy();
  } finally {
    delete globalThis.__z;
    server.close();
  }
});

test("REV-SRV-001: po roku ostane samo klic AI brez zapisa stroška: v dnevnik, izhod ostane čist (podatki niso izgubljeni)", async () => {
  const server = http.createServer();
  await poslusaj(server);
  const zdravje = lazenZdravje();
  const dnevnik = [];
  const app = { locals: { odgovoriVTeku: () => 1, zaustaviOdgovore: () => 1 } };
  let koda = null;
  await new Promise((r) => {
    ustvariZaustavitev({ server, app, zdravje, rokMs: 30, cakajMs: 30, korakMs: 10, log: { log: (m) => dnevnik.push(m), error: (m) => dnevnik.push(m) }, izhod: (c) => r((koda = c)), opravila: ustvariOpravila() }).zaustavi("SIGTERM");
  });
  assert.equal(koda, 0);
  assert.equal(zdravje.cista, 1);
  assert.ok(dnevnik.some((m) => /1 klicev AI brez zapisa stroška/.test(m)), dnevnik.join("\n"));
});

test("REV-SRV-001: razlog prekinitve ob roku nima »status« (ni videti kot odgovor 503 zunanje storitve)", () => {
  const reg = ustvariOpravila();
  reg.prekini();
  assert.equal(reg.signal.reason.status, undefined);
  assert.equal(reg.signal.reason.code, "EVKLID_ROK_ZAUSTAVITVE");
});

test("REV-SRV-001: opravilo, ki ob roku ne konča: izhod 1, oznaka teka ostane z razlogom (ni čista zaustavitev)", async () => {
  const reg = ustvariOpravila();
  const server = http.createServer();
  await poslusaj(server);
  const db = new DatabaseSync(":memory:");
  const zdravje = lazenZdravje();
  const dnevnik = [];
  reg.zacni("kopija v shrambo"); // nikoli ne konča in ne posluša signala
  let koda = null;
  await new Promise((r) => {
    ustvariZaustavitev({ server, app: { locals: {} }, store: { db }, zdravje, rokMs: 60, cakajMs: 60, korakMs: 10, log: { log: (m) => dnevnik.push(m), error: (m) => dnevnik.push(m) }, izhod: (c) => r((koda = c)), opravila: reg }).zaustavi("SIGTERM");
  });
  assert.equal(koda, 1);
  assert.equal(zdravje.cista, 0, "oznaka teka ni pobrisana");
  assert.equal(zdravje.sesutja.length, 1);
  assert.match(zdravje.sesutja[0], /^zaustavitev_nepopolna: nedokončana opravila: kopija v shrambo/);
  assert.equal(db.isOpen, false, "baza je vseeno zaprta (WAL zapisan)");
  assert.ok(dnevnik.some((m) => /prekinjam klice opravil v teku \(kopija v shrambo/.test(m)), dnevnik.join("\n"));
  assert.equal(reg.signal.aborted, true, "signal opravil sprožen ob roku");
});

test("REV-SRV-001: opravilo, ki ob roku posluša signal, konča z obdelavo napake: zaustavitev je čista", async () => {
  const reg = ustvariOpravila();
  const server = http.createServer();
  await poslusaj(server);
  const zdravje = lazenZdravje();
  let obdelanaNapaka = false;
  const delo = reg.sledi("Stripe POST", () => new Promise((_res, rej) => reg.signal.addEventListener("abort", () => rej(reg.signal.reason)))).catch((e) => {
    obdelanaNapaka = e?.code === "EVKLID_ROK_ZAUSTAVITVE";
  });
  let koda = null;
  await new Promise((r) => {
    ustvariZaustavitev({ server, app: { locals: {} }, zdravje, rokMs: 40, cakajMs: 500, korakMs: 10, log: tih, izhod: (c) => r((koda = c)), opravila: reg }).zaustavi("SIGTERM");
  });
  await delo;
  assert.equal(obdelanaNapaka, true);
  assert.equal(koda, 0);
  assert.equal(zdravje.cista, 1);
});

test("REV-SRV-001: neuspešno zapiranje baze ni čista zaustavitev (izhod 1, oznaka ostane)", async () => {
  const server = http.createServer();
  await poslusaj(server);
  const zdravje = lazenZdravje();
  const db = {
    isOpen: true,
    close() {
      throw new Error("database is locked");
    },
  };
  let koda = null;
  await new Promise((r) => {
    ustvariZaustavitev({ server, app: { locals: {} }, store: { db }, zdravje, rokMs: 100, korakMs: 10, log: tih, izhod: (c) => r((koda = c)), opravila: ustvariOpravila() }).zaustavi("SIGTERM");
  });
  assert.equal(koda, 1);
  assert.equal(zdravje.cista, 0);
  assert.match(zdravje.sesutja[0], /baza ni zaprta/);
});

test("REV-SRV-001: rok + čakanje morata biti krajša od SIGKILL na Renderju (30 s)", () => {
  const server = http.createServer();
  assert.throws(() => ustvariZaustavitev({ server, app: { locals: {} }, rokMs: 28_000, cakajMs: 2000, opravila: ustvariOpravila() }), /Render SIGKILL/);
  assert.doesNotThrow(() => ustvariZaustavitev({ server, app: { locals: {} }, rokMs: 25_000, cakajMs: 2000, opravila: ustvariOpravila() }));
});

test("opravila: med zaustavitvijo se novo opravilo ne začne, nadaljevanje (klic znotraj začetega dela) se; konec je idempotenten", async () => {
  const reg = ustvariOpravila();
  const k1 = reg.zacni("a");
  const k2 = reg.zacni("b");
  k1();
  k1(); // drugi konec istega opravila ne pobriše opravila b
  assert.equal(reg.stevilo(), 1);
  reg.zapri();
  assert.throws(() => reg.zacni("c"), ZaustavitevVTeku);
  await assert.rejects(reg.sledi("c", async () => 1), ZaustavitevVTeku);
  assert.equal(await reg.sledi("e-pošta", async () => 7, { nadaljevanje: true }), 7);
  assert.equal(reg.stevilo(), 1);
  k2();
  assert.equal(reg.stevilo(), 0);
  // Zavrnjeno opravilo se tudi odšteje.
  await assert.rejects(reg.sledi("d", () => Promise.reject(new Error("x")), { nadaljevanje: true }), /x/);
  assert.equal(reg.stevilo(), 0);
});

test("procesni register: klic Stripa in pošte šteje kot opravilo (nadaljevanje) in posluša signal zaustavitve", async () => {
  const { Stripe } = await import("../../server/accounts/stripe.js");
  const { Mailer } = await import("../../server/accounts/email.js");
  let med = -1;
  let signal = null;
  const fetchFn = async (_url, init) => {
    med = procesnaOpravila.stevilo();
    signal = init.signal;
    return { ok: true, status: 200, json: async () => ({ id: "x" }) };
  };
  await new Stripe({ secretKey: "sk_test_x", fetchFn }).request("GET", "/customers/x");
  assert.equal(med, 1);
  assert.equal(procesnaOpravila.stevilo(), 0);
  assert.equal(signal.aborted, false);
  med = -1;
  await new Mailer({ apiKey: "re_x", fetchFn, log() {} }).send({ to: "a@b.si", subject: "s", text: "t" });
  assert.equal(med, 1);
  assert.equal(procesnaOpravila.stevilo(), 0);
});

test("REV-SRV-002: 2.000 zahtev na eni povezavi keep-alive: ena poslušalka »close«, odgovori se sprostijo", async () => {
  const server = http.createServer((_req, res) => res.end("ok"));
  const sledenje = sledenjeZahtevam(server);
  let vticnica = null;
  server.on("connection", (s) => (vticnica = s));
  const port = await poslusaj(server);
  const agent = new http.Agent({ keepAlive: true, maxSockets: 1 });
  const zahteva = () =>
    new Promise((r, j) => {
      http.get({ port, host: "127.0.0.1", agent, path: "/" }, (res) => {
        res.resume();
        res.on("end", r);
      }).on("error", j);
    });
  const N = 2000;
  // Šibke reference na odgovore: ko so končani, jih sledenje ne sme več držati (spomin).
  const refs = [];
  server.on("request", (_req, res) => refs.length < 200 && refs.push(new WeakRef(res)));
  for (let i = 0; i < N; i++) await zahteva();
  try {
    assert.ok(vticnica, "ena sama povezava");
    assert.equal(sledenje.odprtih(), 0);
    const n = vticnica.listenerCount("close");
    assert.ok(n <= 3, `poslušalk »close« na povezavi: ${n} (prej ena na zahtevek)`);
    v8.setFlagsFromString("--expose-gc");
    const gc = vm.runInNewContext("gc");
    for (let i = 0; i < 3; i++) {
      gc();
      await cakaj(10);
    }
    const zivih = refs.filter((r) => r.deref()).length;
    assert.ok(zivih <= 2, `končanih odgovorov še v pomnilniku: ${zivih} od ${refs.length}`);
  } finally {
    agent.destroy();
    server.close();
  }
});

test("REV-SRV-002: pipelining in prekinjena povezava: zahtevki v vrsti se odštejejo, ko se povezava zapre", async () => {
  let drzi;
  const server = http.createServer((req, res) => {
    if (req.url === "/1") drzi = res; // prvi ne odgovori
    else res.end("ok");
  });
  const sledenje = sledenjeZahtevam(server);
  const port = await poslusaj(server);
  const { sock } = await povezi(port);
  sock.write("GET /1 HTTP/1.1\r\nHost: x\r\n\r\nGET /2 HTTP/1.1\r\nHost: x\r\n\r\nGET /3 HTTP/1.1\r\nHost: x\r\n\r\n");
  await dokler(() => drzi);
  assert.ok(sledenje.odprtih() >= 1);
  sock.destroy();
  for (let i = 0; i < 100 && sledenje.odprtih(); i++) await cakaj(5);
  assert.equal(sledenje.odprtih(), 0);
  server.close();
});

test("REV-SRV-001: tedenska poročila med zaustavitvijo ne zasedejo naslednjih prejemnikov (pošljejo se ob naslednjem teku)", async () => {
  const { mountAccounts } = await import("../../server/accounts/index.js");
  const { openDb } = await import("../../server/db.js");
  const express = (await import("express")).default;
  const store = openDb(":memory:");
  const poslano = [];
  const fetchFn = async (url) => {
    if (String(url).includes("resend")) poslano.push(1);
    return { ok: true, status: 200, json: async () => ({ id: "e" }) };
  };
  const api = mountAccounts(express(), store, { accounts: true, scheduler: false, resendKey: "re_x", fetchFn, log: { error() {} } });
  for (const i of [1, 2]) {
    store.db.prepare(`INSERT INTO parents (email, password_hash, privacy_version, unsubscribe_token, referral_code, email_verified_at) VALUES ('p${i}@p.si', 'x', 'v', 't${i}', 'C${i}', '2026-01-01')`).run();
    const s = store.createStudent(`Otrok${i}`);
    store.db.prepare("UPDATE students SET parent_id = ? WHERE id = ?").run(i, s.id);
    store.db.prepare("INSERT INTO xp_events (student_id, amount, reason) VALUES (?, 10, 'test')").run(s.id);
  }
  procesnaOpravila.zapri();
  try {
    assert.equal(await api.sendWeeklyAll(), 0);
    assert.equal(poslano.length, 0);
    assert.equal(store.db.prepare("SELECT COUNT(*) AS n FROM email_log WHERE kind = 'weekly'").get().n, 0, "nihče ni zaseden");
  } finally {
    procesnaOpravila.ponastavi();
  }
  assert.equal(await api.sendWeeklyAll(), 2, "naslednji tek pošlje vsem");
});

test("REV-SRV-001: dnevna opravila plačil med zaustavitvijo ne zasedejo opomnikov; oznaka dneva se vrne za ponovni tek", async () => {
  const { mountAccounts } = await import("../../server/accounts/index.js");
  const { openDb } = await import("../../server/db.js");
  const express = (await import("express")).default;
  const store = openDb(":memory:");
  const fetchFn = async () => ({ ok: true, status: 200, json: async () => ({ id: "e" }) });
  const api = mountAccounts(express(), store, { accounts: true, scheduler: false, resendKey: "re_x", fetchFn, log: { error() {} } });
  const cez3 = new Date(Date.now() + 3 * 864e5).toISOString().replace("T", " ").slice(0, 19);
  store.db.prepare(`INSERT INTO parents (email, password_hash, privacy_version, unsubscribe_token, referral_code, email_verified_at, promo_until) VALUES ('a@p.si', 'x', 'v', 't', 'C1', '2026-01-01', ?)`).run(cez3);
  const zjutraj = new Date();
  zjutraj.setUTCHours(10, 0, 0, 0);
  procesnaOpravila.zapri();
  try {
    const r = await api.billing.billingDaily(zjutraj);
    assert.equal(r.promo_end, 0);
    assert.equal(store.db.prepare("SELECT COUNT(*) AS n FROM email_log").get().n, 0, "nihče ni zaseden (ok = 0 se ne bi nikoli ponovil)");
  } finally {
    procesnaOpravila.ponastavi();
  }
  const r2 = await api.billing.billingDaily(zjutraj);
  assert.ok(r2, "isti dan tek znova (oznaka dneva vrnjena)");
  assert.equal(r2.promo_end, 1);
});

test("REV-SRV-001: preklic šolske naročnine tik pred zaustavitvijo: obvestilo staršu gre vseeno (sprememba je že zapisana)", async () => {
  const { mountAccounts } = await import("../../server/accounts/index.js");
  const { openDb } = await import("../../server/db.js");
  const { SCHOOL_PLANS } = await import("../../server/accounts/plans.js");
  const express = (await import("express")).default;
  const store = openDb(":memory:");
  const poste = [];
  const fetchFn = async (url, init = {}) => {
    const u = new URL(url);
    if (u.host === "api.resend.com") poste.push(JSON.parse(init.body).subject);
    // SIGTERM med klicem Stripa (preklic že sprejet): od tu naprej je register zaprt.
    if (u.pathname.startsWith("/v1/subscriptions/") && init.method === "POST") procesnaOpravila.zapri();
    return { ok: true, status: 200, json: async () => ({ id: "x", data: [] }) };
  };
  const api = mountAccounts(express(), store, {
    accounts: true,
    scheduler: false,
    stripeKey: "sk_test_x",
    resendKey: "re_x",
    fetchFn,
    log: { error() {} },
    schoolSource: { access: () => null, students: () => [], membership: () => null },
  });
  const db = store.db;
  db.prepare("INSERT INTO parents (email, password_hash, privacy_version, unsubscribe_token, referral_code, email_verified_at) VALUES ('s@p.si', 'x', 'v', 't', 'S1', '2026-01-01')").run();
  const konec = new Date(Date.now() + 100 * 864e5).toISOString();
  db.prepare("UPDATE parents SET sub_status = 'active', sub_plan = ?, sub_seats = 1, sub_period_end = ?, sub_id = 'sub_1', trial_ends_at = '2020-01-01T00:00:00Z' WHERE id = 1").run(SCHOOL_PLANS[0].key, konec);
  db.prepare("INSERT INTO students (name, settings, parent_id) VALUES ('Ana', '{}', 1)").run();
  try {
    const out = await api.billing.billingDaily(new Date(), { force: true });
    assert.equal(out?.school_ended, 1, "preklic zapisan");
    assert.equal(db.prepare("SELECT sub_cancel_at_period_end AS c FROM parents WHERE id = 1").get().c, 1);
    assert.equal(poste.filter((x) => /šolski licenci/i.test(x)).length, 1, "obvestilo poslano kljub zaustavitvi");
  } finally {
    procesnaOpravila.ponastavi();
  }
});

test("REV-SRV-001: neovita pot, zahtevek prispe med zaustavitvijo (glave napol poslane pred SIGTERM): odgovor zapre povezavo", async () => {
  const server = http.createServer((req, res) => res.end("ok"));
  const port = await poslusaj(server);
  let koda = null;
  const konec = new Promise((r) => {
    globalThis.__z = ustvariZaustavitev({ server, app: { locals: {} }, rokMs: 3000, cakajMs: 500, korakMs: 10, log: tih, izhod: (c) => r((koda = c)), opravila: ustvariOpravila() });
  });
  try {
    const b = await povezi(port);
    b.sock.write("GET /ogrevanje HTTP/1.1\r\nHost: x\r\n\r\n");
    await dokler(() => /ok$/.test(b.prejeto()));
    b.sock.write("GET /drugo HTTP/1.1\r\nHost: x\r\n"); // povezava ni mirujoča: zahtevek se še bere
    await cakaj(30);
    globalThis.__z.zaustavi("SIGTERM");
    b.sock.write("\r\n");
    await konec;
    await dokler(() => b.sock.destroyed || (b.prejeto().match(/HTTP\/1\.1 /g) || []).length === 2);
    const drugi = b.prejeto().split(/(?=HTTP\/1\.1 )/)[1] || "";
    assert.match(drugi, /^HTTP\/1\.1 200[\s\S]*connection: close/i, `drugi odgovor: ${JSON.stringify(drugi.slice(0, 200))}`);
    assert.equal(koda, 0);
    b.sock.destroy();
  } finally {
    delete globalThis.__z;
    server.close();
  }
});
