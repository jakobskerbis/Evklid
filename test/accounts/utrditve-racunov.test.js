// Utrditve računov iz pregleda strežnika (10. 12. 2026): SRV-001 … SRV-004.
import { test } from "node:test";
import assert from "node:assert/strict";
import http from "node:http";
import { withAccounts } from "../pomocniki/racuni-pomoc.js";
import { SCHOOL } from "../../server/accounts/schools.js";
import { NAJVEC_RAZREDOV } from "../../server/igre/leagues.js";

// Surova zahteva s poljubno glavo Host (fetch je ne dovoli spremeniti).
const surova = (base, pot, { host, body, cookie = "" }) =>
  new Promise((resolve, reject) => {
    const u = new URL(base);
    const data = JSON.stringify(body);
    const req = http.request(
      { host: u.hostname, port: u.port, path: pot, method: "POST", headers: { Host: host, "Content-Type": "application/json", "Content-Length": Buffer.byteLength(data), cookie } },
      (res) => {
        res.resume();
        res.on("end", () => resolve(res.statusCode));
      },
    );
    req.on("error", reject);
    req.end(data);
  });

const zadnjaPosta = (calls) => calls.filter((c) => c.host === "api.resend.com").at(-1)?.body;

test("SRV-001: v produkciji brez EVKLID_BASE_URL povezava za novo geslo ne vzame tuje glave Host", async () => {
  const opozorila = [];
  await withAccounts({ RENDER: "true", EVKLID_BASE_URL: "" }, async ({ base, calls }) => {
    assert.ok(opozorila.some((m) => /EVKLID_BASE_URL ni nastavljen/.test(m)), "ob zagonu opozori");
    const pred = calls.length;
    assert.equal(await surova(base, "/api/auth/forgot", { host: "zlobni.example", body: { email: "meja@x.si" } }), 200);
    assert.ok(calls.length > pred, "pošta za novo geslo je poslana");
    const posta = JSON.stringify(zadnjaPosta(calls));
    assert.doesNotMatch(posta, /zlobni\.example/);
    assert.match(posta, /https:\/\/evklid\.app\/\?reset=/);
  }, { log: { error() {}, warn: (m) => opozorila.push(m) } });
});

test("SRV-001: z EVKLID_BASE_URL velja ta naslov; razvoj brez njega ostane na naslovu zahteve", async () => {
  await withAccounts({ EVKLID_BASE_URL: "https://primer.evklid.test/" }, async ({ base, calls }) => {
    await surova(base, "/api/auth/forgot", { host: "zlobni.example", body: { email: "meja@x.si" } });
    assert.match(JSON.stringify(zadnjaPosta(calls)), /https:\/\/primer\.evklid\.test\/\?reset=/);
  });
  await withAccounts({ EVKLID_BASE_URL: "" }, async ({ base, call, calls }) => {
    await call("/api/auth/forgot", { method: "POST", body: { email: "meja@x.si" } });
    assert.match(JSON.stringify(zadnjaPosta(calls)), new RegExp(`${base.replace(/[./]/g, "\\$&")}/\\?reset=`));
  });
});

test("SRV-002: ročno tedensko poročilo največ trikrat na dan na račun", async () => {
  await withAccounts({}, async ({ call, calls }) => {
    const pred = calls.filter((c) => c.host === "api.resend.com").length;
    for (let i = 0; i < 3; i++) assert.equal((await call("/api/account/weekly-report/send", { method: "POST" })).status, 200);
    const r = await call("/api/account/weekly-report/send", { method: "POST" });
    assert.equal(r.status, 429);
    assert.equal(calls.filter((c) => c.host === "api.resend.com").length - pred, 3, "četrti klic ne pošlje e-pošte");
  });
});

test("SRV-003: stara pot /api/classes upošteva mejo razredov na učitelja", async () => {
  assert.equal(NAJVEC_RAZREDOV, SCHOOL.maxClassesPerTeacher, "meji morata biti enaki");
  await withAccounts({}, async ({ call, store }) => {
    for (let i = 0; i < NAJVEC_RAZREDOV; i++) assert.equal((await call("/api/classes", { method: "POST", body: { name: `R${i}` } })).status, 201);
    assert.equal((await call("/api/classes", { method: "POST", body: { name: "Preveč" } })).status, 400);
    assert.equal((await call("/api/teacher/classes", { method: "POST", body: { name: "Preveč 2" } })).status, 400);
    assert.equal(store.db.prepare("SELECT COUNT(*) AS n FROM classes WHERE kind = 'class'").get().n, NAJVEC_RAZREDOV);
  });
});

test("SRV-004: zaklenjen račun ne dovoli prijave na garancijo ali zahtevka (kot plačila)", async () => {
  await withAccounts({ EVKLID_ACCOUNT_LOCK: "1" }, async ({ call, kid }) => {
    await call("/api/account/lock", { method: "POST" });
    for (const pot of ["/api/guarantee/enroll", "/api/guarantee/claim"]) {
      const r = await call(pot, { method: "POST", body: { student_id: kid.id, subject: "MAT", grade: 2, terms: true } });
      assert.equal(r.status, 403, `${pot}: ${JSON.stringify(r.body)}`);
      assert.equal(r.body.account_locked, true);
    }
  });
});

test("SRV-005: na Renderju (brez NODE_ENV, brez https EVKLID_BASE_URL) e-pošta brez Resend ne izpiše povezave v dnevnik", async () => {
  const { Mailer } = await import("../../server/accounts/email.js");
  const prej = { RENDER: process.env.RENDER, NODE_ENV: process.env.NODE_ENV, EVKLID_BASE_URL: process.env.EVKLID_BASE_URL };
  const vrstice = [];
  try {
    process.env.RENDER = "true";
    delete process.env.NODE_ENV;
    process.env.EVKLID_BASE_URL = "http://notranji.test";
    await new Mailer({ apiKey: "", log: (m) => vrstice.push(m) }).send({ to: "a@x.si", subject: "Novo geslo", text: "https://evklid.app/?reset=SKRIVNO" });
  } finally {
    for (const [k, v] of Object.entries(prej)) v === undefined ? delete process.env[k] : (process.env[k] = v);
  }
  assert.equal(vrstice.length, 1);
  assert.doesNotMatch(vrstice[0], /SKRIVNO|a@x\.si/);
});
