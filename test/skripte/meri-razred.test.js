// scripts/meritve/meri-razred.mjs (obremenitveni test »cel razred«): kratek krog s 3 učenci vrne vsa polja, brez napak,
// v preizkusnem načinu (0 $) in z zavrženo bazo.
import test from "node:test";
import assert from "node:assert/strict";
import { spawnSync } from "node:child_process";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { fileURLToPath } from "node:url";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..", "..");

test("meri-razred: kratek krog s 3 učenci", { timeout: 180_000 }, () => {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "meri-razred-test-"));
  try {
    const json = path.join(dir, "izid.json");
    const r = spawnSync(
      process.execPath,
      ["--disable-warning=ExperimentalWarning", path.join(ROOT, "scripts", "meritve", "meri-razred.mjs"), "--ucencev", "3", "--trajanje", "5", "--premor", "300", "--zacetek", "0", "--anglesko", "0.5", "--json", json],
      { cwd: ROOT, encoding: "utf8", env: { ...process.env, NODE_TEST_CONTEXT: "" }, timeout: 170_000 },
    );
    assert.equal(r.status, 0, r.stderr.slice(-2000));
    const izid = JSON.parse(fs.readFileSync(json, "utf8"));
    assert.equal(izid.preziveo, true);
    assert.equal(izid.skupaj.napak, 0, JSON.stringify(izid.vrste));
    assert.ok(izid.skupaj.n > 0);
    assert.match(r.stdout, /Angleški vmesnik: 1 učencev/);
    const vrste = izid.vrste.map((v) => v.vrsta);
    for (const v of ["odpri aplikacijo: stran z začetnimi podatki", "paket vaj brez povezave (enkrat na dan)"]) assert.ok(vrste.includes(v), v);
    for (const v of izid.vrste) assert.ok(v.p50 <= v.p95 && v.p95 <= v.max, v.vrsta);
    assert.match(r.stdout, /Skupaj \d+ zahtev/);
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
});
