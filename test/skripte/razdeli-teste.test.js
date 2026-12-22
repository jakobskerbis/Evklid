// scripts/razdeli-teste.mjs: razdelitev npm test na dele CI po izmerjenem trajanju (.github/workflows/testi.yml).
import { test } from "node:test";
import assert from "node:assert/strict";
import { razdeli, vseDatoteke, zBrskalnikom } from "../../scripts/razdeli-teste.mjs";
import fs from "node:fs";

const trajanja = JSON.parse(fs.readFileSync(new URL("../trajanja.json", import.meta.url), "utf8"));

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

test("najdaljše datoteke gredo na različna mesta, nova datoteka brez meritve šteje kot povprečje izmerjenih", () => {
  const t = { "test/a.test.js": 100, "test/b.test.js": 90, "test/c.test.js": 1, "test/d.test.js": 2, "test/e.test.js": 3 };
  const deli = razdeli(["test/a.test.js", "test/b.test.js", "test/c.test.js", "test/d.test.js", "test/e.test.js", "test/nova.test.js"], t, 2, 1);
  const nova = 39.2; // (100 + 90 + 1 + 2 + 3) / 5
  assert.deepEqual(deli[0].datoteke, ["test/a.test.js", "test/e.test.js", "test/d.test.js", "test/c.test.js"]);
  assert.deepEqual(deli[1].datoteke, ["test/b.test.js", "test/nova.test.js"]);
  assert.equal(deli[0].ocena, 100 + 3 + 2 + 1);
  assert.equal(deli[1].ocena, 90 + nova);
  // Urejeno od najdaljše: node --test začne z najdaljšimi.
  for (const d of deli) assert.deepEqual(d.datoteke, [...d.datoteke].sort((x, y) => (t[y] ?? nova) - (t[x] ?? nova)));
});

test("nova datoteka dobi povprečje svoje vrste: brskalniški test ni ocenjen kot hiter test brez brskalnika", () => {
  const t = { "test/b1.test.js": 40, "test/b2.test.js": 20, "test/h1.test.js": 1, "test/h2.test.js": 2, "test/h3.test.js": 3 };
  const brskalniski = (f) => /\/(b\d|nova-b)\./.test(f);
  const vse = [...Object.keys(t), "test/nova-b.test.js", "test/nova-h.test.js"];
  const deli = razdeli(vse, t, 1, 1, brskalniski);
  assert.equal(deli[0].ocena, 40 + 20 + 1 + 2 + 3 + 30 + 2); // nova-b = (40 + 20) / 2, nova-h = (1 + 2 + 3) / 3
  assert.deepEqual(deli[0].datoteke, ["test/b1.test.js", "test/nova-b.test.js", "test/b2.test.js", "test/h3.test.js", "test/h2.test.js", "test/nova-h.test.js", "test/h1.test.js"]);
  assert.deepEqual(razdeli([...vse].reverse(), t, 1, 1, brskalniski), deli);
  // brez izmerjenih datotek iste vrste: povprečje vseh; brez meritev sploh: 1 s
  assert.equal(razdeli(["test/h1.test.js", "test/nova-b.test.js"], { "test/h1.test.js": 4 }, 1, 1, brskalniski)[0].ocena, 8);
  assert.equal(razdeli(["test/x.test.js", "test/y.test.js"], {}, 1, 1, brskalniski)[0].ocena, 2);
});

test("zBrskalnikom: Playwright v datoteki ali v pomožni datoteki, ki jo uvozi", () => {
  assert.equal(zBrskalnikom("test/skripte/razdeli-teste.test.js"), false);
  assert.equal(zBrskalnikom("test/ni-take-datoteke.test.js"), false);
  const vse = vseDatoteke();
  const z = vse.filter((f) => zBrskalnikom(f));
  assert.ok(z.length > 100 && z.length < vse.length / 2, `brskalniških ${z.length} od ${vse.length}`);
  // pomožna datoteka test/laboratorij/laboratorij-pomoc.js zažene brskalnik; test, ki jo uvozi, je brskalniški
  const prekoPomozne = vse.find((f) => /from\s+["']\.\/laboratorij-pomoc\.js["']/.test(fs.readFileSync(new URL(`../../${f}`, import.meta.url), "utf8")));
  if (prekoPomozne) assert.equal(zBrskalnikom(prekoPomozne), true);
  // pomožna datoteka v sosednji mapi test/pomocniki/ (uvoz ../pomocniki/…) šteje enako
  const izPomocnikov = vse.find((f) => /from\s+["']\.\.\/pomocniki\/maturant-splet-pomoc\.js["']/.test(fs.readFileSync(new URL(`../../${f}`, import.meta.url), "utf8")));
  assert.ok(izPomocnikov, "test, ki uvozi ../pomocniki/maturant-splet-pomoc.js");
  assert.equal(zBrskalnikom(izPomocnikov), true);
});

