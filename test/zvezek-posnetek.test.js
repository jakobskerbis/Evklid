// Posnetek pisanja (ideja 20): časovnica potez, stanje ob času, privzeta hitrost.
import { test } from "node:test";
import assert from "node:assert/strict";
import { casovnica, stanjeOb, privzetaHitrost, TOCKA_MS, PREMOR_MS, CILJ_MS, HITROSTI } from "../public/zvezek/posnetek.js";

const s = (n) => ({ o: "pero", b: "modra", d: 0, pts: Array.from({ length: n }, (_, i) => [i, i, 0.5]) });

test("časovnica: poteze po vrsti, trajanje po točkah, premor med njimi", () => {
  const c = casovnica([s(10), s(1), s(30)]);
  assert.deepEqual(c.deli.map((d) => d.d), [10 * TOCKA_MS, TOCKA_MS, 30 * TOCKA_MS]);
  assert.deepEqual(c.deli.map((d) => d.od), [0, 10 * TOCKA_MS + PREMOR_MS, 11 * TOCKA_MS + 2 * PREMOR_MS]);
  assert.equal(c.skupaj, 41 * TOCKA_MS + 2 * PREMOR_MS);
  assert.deepEqual(casovnica([]), { deli: [], skupaj: 0 });
});

test("stanje ob času: cele poteze in točke naslednje", () => {
  const c = casovnica([s(10), s(20)]);
  assert.deepEqual(stanjeOb(c, 0), { cele: 0, tock: 0 });
  assert.deepEqual(stanjeOb(c, 5 * TOCKA_MS), { cele: 0, tock: 5 });
  assert.deepEqual(stanjeOb(c, 10 * TOCKA_MS + 1), { cele: 1, tock: 0 }, "med premorom");
  assert.deepEqual(stanjeOb(c, 10 * TOCKA_MS + PREMOR_MS + 3 * TOCKA_MS), { cele: 1, tock: 3 });
  assert.deepEqual(stanjeOb(c, c.skupaj), { cele: 2, tock: 0 });
});

test("privzeta hitrost: posnetek do 90 s, sicer najhitrejša", () => {
  assert.equal(privzetaHitrost(10_000), 1);
  assert.equal(privzetaHitrost(CILJ_MS + 1), 2);
  assert.equal(privzetaHitrost(5 * CILJ_MS), 8);
  assert.equal(privzetaHitrost(1e9), HITROSTI.at(-1));
});
