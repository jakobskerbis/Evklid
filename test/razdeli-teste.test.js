// scripts/razdeli-teste.mjs: razdelitev npm test na dele CI po izmerjenem trajanju (.github/workflows/testi.yml).
import { test } from "node:test";
import assert from "node:assert/strict";
import { razdeli, vseDatoteke } from "../scripts/razdeli-teste.mjs";
import fs from "node:fs";

const trajanja = JSON.parse(fs.readFileSync(new URL("./trajanja.json", import.meta.url), "utf8"));

test("vsaka testna datoteka je v natanko enem od 8 delov, razdelitev je vedno enaka", () => {
  const vse = vseDatoteke();
  assert.ok(vse.length > 100);
  const deli = razdeli(vse, trajanja, 8);
  const skupaj = deli.flatMap((d) => d.datoteke);
  assert.equal(skupaj.length, vse.length);
  assert.deepEqual([...skupaj].sort(), vse);
  assert.deepEqual(razdeli([...vse].reverse(), trajanja, 8), deli);
  for (const d of deli) assert.ok(d.datoteke.length > 0);
});

test("najdaljše datoteke gredo na različna mesta, nova datoteka brez meritve šteje kot mediana", () => {
  const t = { "test/a.test.js": 100, "test/b.test.js": 90, "test/c.test.js": 1, "test/d.test.js": 2, "test/e.test.js": 3 };
  const deli = razdeli(["test/a.test.js", "test/b.test.js", "test/c.test.js", "test/d.test.js", "test/e.test.js", "test/nova.test.js"], t, 2, 1);
  assert.deepEqual(deli[0].datoteke, ["test/a.test.js"]);
  assert.deepEqual(deli[1].datoteke, ["test/b.test.js", "test/e.test.js", "test/nova.test.js", "test/d.test.js", "test/c.test.js"]);
  assert.equal(deli[1].ocena, 90 + 3 + 3 + 2 + 1);
  // Urejeno od najdaljše: node --test začne z najdaljšimi.
  for (const d of deli) assert.deepEqual(d.datoteke, [...d.datoteke].sort((x, y) => (t[y] ?? 3) - (t[x] ?? 3)));
});

