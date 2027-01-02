// AUDIT-431: kadar v samodejnem pregledu (scripts/preveri-aplikacijo.cjs) pade priprava profila, je v dnevniku ena
// napaka z izbirnikom klika, ne še okoli 25 napak telefonskega obhoda, ki brez profila ne more uspeti.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import sqlite from "node:sqlite";
import { spawn } from "node:child_process";
import { createRequire } from "node:module";
import { fileURLToPath } from "node:url";

const require = createRequire(import.meta.url);
const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
const { profilAliNeizvedeno, opisNapake } = require("../../scripts/preverjanje/predpogoj.cjs");

let brskalnik = false;
try {
  brskalnik = fs.existsSync(require("playwright").chromium.executablePath());
} catch {}

const zazeni = (...zastavice) =>
  new Promise((resolve) => {
    const c = spawn(process.execPath, ["--require", path.join(ROOT, "test/fixtures/uvod-brez-izbire.cjs"), "scripts/preveri-aplikacijo.cjs", ...zastavice], { cwd: ROOT, detached: true });
    let izpis = "";
    // Če bi se skripta kljub izpadu lotila celega obhoda, jo s strežnikom vred ustavimo (skupina procesov), test pa pokaže izpis.
    const ura = setTimeout(() => process.kill(-c.pid, "SIGKILL"), 90000);
    c.stdout.on("data", (d) => (izpis += d));
    c.stderr.on("data", (d) => (izpis += d));
    c.on("close", (koda) => (clearTimeout(ura), resolve({ koda, izpis })));
  });

for (const [del, ime] of [["telefon", "telefon"], ["racunalnik-1", "računalnik"]])
  test(`AUDIT-431: brez profila je »${del}« rdeč z eno napako in izbirnikom, odvisni koraki ne tečejo`, { skip: !brskalnik && "ni Chromiuma", timeout: 120000 }, async () => {
    const { koda, izpis } = await zazeni("--samo", del);
    const napake = izpis.split("\n").filter((v) => v.startsWith("NAPAKA "));
    assert.equal(koda, 1, izpis);
    assert.equal(napake.length, 1, izpis);
    assert.match(napake[0], /^NAPAKA pc uvod-OS: .*#onboard-form \.lp-opt\[data-val="OSNOVNA_SOLA"\]/);
    assert.match(izpis, new RegExp(`^NEIZVEDENO ${ime}: `, "m"));
  });

test("AUDIT-431: tudi v tujem jeziku je neuspel uvod ena napaka", { skip: !brskalnik && "ni Chromiuma", timeout: 120000 }, async () => {
  const { koda, izpis } = await zazeni("--jezik", "en", "--samo", "telefon");
  assert.equal(koda, 1, izpis);
  const napake = izpis.split("\n").filter((v) => v.startsWith("NAPAKA "));
  assert.equal(napake.length, 1, izpis);
  assert.match(napake[0], /^NAPAKA tel-en jezik-uvod: /);
  assert.match(izpis, /^NEIZVEDENO tel-en: /m);
});

test("AUDIT-431: o nadaljevanju odloča profil v bazi, ne izid koraka uvoda", (t) => {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-431-"));
  try {
    const pot = path.join(dir, "t.db");
    const db = new sqlite.DatabaseSync(pot);
    db.exec("CREATE TABLE students (id INTEGER PRIMARY KEY)");
    const izpis = t.mock.method(console, "log", () => {});
    const nove = [], znane = [{ where: "pc uvod-OS", what: "x" }];
    assert.equal(profilAliNeizvedeno(sqlite, pot, "telefon", nove), false);
    assert.equal(nove.length, 1, "izpuščeni koraki brez druge napake so napaka");
    assert.equal(profilAliNeizvedeno(sqlite, pot, "telefon", znane), false);
    assert.equal(znane.length, 1, "znana napaka priprave ostane edina");
    assert.equal(izpis.mock.callCount(), 2);
    db.exec("INSERT INTO students DEFAULT VALUES");
    assert.equal(profilAliNeizvedeno(sqlite, pot, "telefon", znane), true);
    assert.deepEqual([znane.length, izpis.mock.callCount()], [1, 2]);
    db.close();
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
});

test("AUDIT-431: opis napake pove izbirnik in oviro, kratke napake pusti take, kot so", () => {
  const e = new Error(
    "locator.click: Timeout 5000ms exceeded.\nCall log:\n\u001b[2m  - waiting for locator('#a .b').first()\u001b[22m\n\u001b[2m    - locator resolved to <button>…</button>\u001b[22m\n  - attempting click action\n    2 × waiting for element to be visible, enabled and stable\n      - element is visible, enabled and stable\n      - scrolling into view if needed\n      - done scrolling\n      - <div id=\"toast\">…</div> intercepts pointer events\n    - retrying click action\n      - waiting 100ms\n",
  );
  assert.equal(opisNapake(e), "locator.click: Timeout 5000ms exceeded; waiting for locator('#a .b').first(); <div id=\"toast\">…</div> intercepts pointer events");
  const skrit = "a: Timeout.\n  - waiting for locator('#a') to be visible\n    16 × locator resolved to hidden <p id=\"a\"></p>\n";
  assert.equal(opisNapake(new Error(skrit)), "a: Timeout; waiting for locator('#a') to be visible; locator resolved to hidden <p id=\"a\"></p>");
  assert.equal(opisNapake(new Error("ni vidno: učna pot")), "ni vidno: učna pot");
  assert.equal(opisNapake(new Error("x".repeat(500))).length, 200);
  assert.ok(opisNapake(new Error(`a\n  - waiting for locator('${"y".repeat(900)}')`)).length <= 400);
});
