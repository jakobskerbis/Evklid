// DATA-002: nadzorovana zaustavitev počaka tudi na zahteve, ki niso klici AI, in zapre bazo
// (server/jedro/zaustavitev.js, server/index.js).
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import net from "node:net";
import http from "node:http";
import { DatabaseSync } from "node:sqlite";
import { zazeniStreznik } from "../pomocniki/zagon-streznika.js";
import { ustvariZaustavitev } from "../../server/jedro/zaustavitev.js";

function okolje(dir, extra = {}) {
  const env = { ...process.env, EVKLID_MOCK: "1", EVKLID_NEWS: "0", EVKLID_PDF: "0", EVKLID_DB: path.join(dir, "t.db"), EVKLID_PASSWORD: "", EVKLID_ACCOUNTS: "0", ANTHROPIC_API_KEY: "", EVKLID_BACKUPS: "0", EVKLID_CAS: "0", ...extra };
  for (const k of ["EVKLID_DATA_KEY", "NODE_ENV", "EVKLID_BASE_URL", "RENDER", "EVKLID_ADMIN_EMAILS", "RESEND_API_KEY"]) delete env[k];
  return env;
}
const cakaj = (ms) => new Promise((r) => setTimeout(r, ms));

test("SIGTERM med počasnim ne-AI zahtevkom: zahtevek se konča in zapiše, baza je zaprta (brez -wal), izhod 0", async () => {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-zaust-"));
  try {
    const { srv, base, konec } = await zazeniStreznik(okolje(dir, { EVKLID_ZAUSTAVITEV_MS: "5000" }));
    if (!base) assert.fail((await konec).stderr);
    await fetch(`${base}/healthz`);
    // Nov profil po počasni povezavi (kot nalaganje s telefona): polovica telesa, nato objava (SIGTERM), nato ostanek.
    const body = JSON.stringify({ name: "Med objavo", settings: { subject: "MAT" } });
    const { port } = new URL(base);
    const sock = net.connect(Number(port), "127.0.0.1");
    await new Promise((r) => sock.once("connect", r));
    let odgovor = "";
    sock.on("data", (d) => (odgovor += d));
    const zaprt = new Promise((r) => sock.once("close", r));
    sock.write(`POST /api/students HTTP/1.1\r\nHost: x\r\nContent-Type: application/json\r\nContent-Length: ${Buffer.byteLength(body)}\r\nConnection: close\r\n\r\n${body.slice(0, 10)}`);
    await cakaj(200);
    const t0 = Date.now();
    srv.kill("SIGTERM");
    await cakaj(700);
    sock.write(body.slice(10));
    await zaprt;
    const izhod = await konec;
    assert.equal(izhod.code, 0, izhod.stderr);
    assert.match(odgovor, /^HTTP\/1\.1 20[01]/, odgovor);
    assert.ok(Date.now() - t0 < 5000, "ni čakal do roka");
    assert.equal(fs.existsSync(path.join(dir, "t.db-wal")), false, "baza zaprta: WAL zapisana in pobrisana");
    const db = new DatabaseSync(path.join(dir, "t.db"), { readOnly: true });
    assert.equal(db.prepare("SELECT COUNT(*) AS n FROM students WHERE name = 'Med objavo'").get().n, 1);
    db.close();
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
});

test("zahtevek, ki se ne konča: po roku in čakanju se povezave zaprejo, baza zapre, izhod 0 (ne visi do SIGKILL)", async () => {
  const server = http.createServer((_req, res) => res.write("začetek")); // nikoli res.end()
  await new Promise((r) => server.listen(0, "127.0.0.1", r));
  const db = new DatabaseSync(":memory:");
  const dnevnik = [];
  let koda = null;
  const konec = new Promise((r) => {
    const z = ustvariZaustavitev({
      server,
      app: { locals: {} },
      store: { db },
      rokMs: 150,
      cakajMs: 150,
      korakMs: 20,
      log: { log: (m) => dnevnik.push(m), error: (m) => dnevnik.push(m) },
      izhod: (c) => r((koda = c)),
    });
    globalThis.__z = z;
  });
  const req = http.get(`http://127.0.0.1:${server.address().port}/`);
  const odziv = await new Promise((r) => req.once("response", r));
  odziv.on("data", () => {});
  req.on("error", () => {});
  const t0 = Date.now();
  globalThis.__z.zaustavi("SIGTERM");
  globalThis.__z.zaustavi("SIGTERM"); // drugi signal ne začne druge zaustavitve
  await konec;
  delete globalThis.__z;
  assert.equal(koda, 0);
  assert.ok(Date.now() - t0 >= 300 && Date.now() - t0 < 2000, `${Date.now() - t0} ms`);
  assert.equal(db.isOpen, false);
  assert.ok(dnevnik.some((m) => /prekinjenih 1 zahtev HTTP/.test(m)), dnevnik.join("\n"));
});

test("klici AI v teku štejejo; po roku zaustaviOdgovore prekine, zaustavitev počaka, da se zapišejo", async () => {
  const server = http.createServer();
  await new Promise((r) => server.listen(0, "127.0.0.1", r));
  let tece = 1;
  const klici = [];
  const app = {
    locals: {
      odgovoriVTeku: () => tece,
      zaustaviOdgovore: (o) => {
        klici.push(o?.samoVrsta ? "vrsta" : "vse");
        if (!o?.samoVrsta) setTimeout(() => (tece = 0), 50); // prekinjen odgovor se zapiše malo pozneje
        return o?.samoVrsta ? 0 : 1;
      },
    },
  };
  let koda = null;
  await new Promise((r) => {
    ustvariZaustavitev({ server, app, rokMs: 100, cakajMs: 1000, korakMs: 20, log: { log() {}, error() {} }, izhod: (c) => r((koda = c)) }).zaustavi("SIGTERM");
  });
  assert.equal(koda, 0);
  assert.deepEqual(klici, ["vrsta", "vse"]);
  assert.equal(tece, 0, "izhod šele, ko je prekinjen odgovor zapisan");
});

test("HTTP pipelining in prekinjena povezava: zahtevki v vrsti se ne štejejo naprej (ni puščanja, zaustavitev ne čaka roka)", async () => {
  const server = http.createServer((req, res) => setTimeout(() => res.end("ok"), req.url === "/pocasi" ? 300 : 0));
  await new Promise((r) => server.listen(0, "127.0.0.1", r));
  const { sledenjeZahtevam } = await import("../../server/jedro/zaustavitev.js");
  const z = sledenjeZahtevam(server);
  const sock = net.connect(server.address().port, "127.0.0.1");
  await new Promise((r) => sock.once("connect", r));
  sock.on("error", () => {});
  sock.write("GET /pocasi HTTP/1.1\r\nHost: x\r\n\r\nGET /a HTTP/1.1\r\nHost: x\r\n\r\nGET /b HTTP/1.1\r\nHost: x\r\n\r\n");
  for (let i = 0; i < 50 && z.odprtih() < 3; i++) await cakaj(10);
  assert.equal(z.odprtih(), 3);
  sock.destroy();
  for (let i = 0; i < 100 && z.odprtih() > 0; i++) await cakaj(10);
  assert.equal(z.odprtih(), 0);
  server.close();
});
