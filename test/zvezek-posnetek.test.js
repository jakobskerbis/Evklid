// Posnetek pisanja (ideja 20): časovnica potez, stanje ob času, privzeta hitrost.
import { test } from "node:test";
import assert from "node:assert/strict";
import {
  casovnica,
  stanjeOb,
  privzetaHitrost,
  delPoti,
  TOCKA_MS,
  RAVNA_TOCKA,
  PREMOR_MS,
  CILJ_MS,
  HITROSTI,
} from "../public/zvezek/posnetek.js";

const s = (n) => ({
  o: "pero",
  b: "modra",
  d: 0,
  pts: Array.from({ length: n }, (_, i) => [i, i, 0.5]),
});

test("časovnica: poteze po vrsti, trajanje po točkah, premor med njimi", () => {
  const c = casovnica([s(10), s(1), s(30)]);
  assert.deepEqual(
    c.deli.map((d) => d.d),
    [10 * TOCKA_MS, TOCKA_MS, 30 * TOCKA_MS],
  );
  assert.deepEqual(
    c.deli.map((d) => d.od),
    [0, 10 * TOCKA_MS + PREMOR_MS, 11 * TOCKA_MS + 2 * PREMOR_MS],
  );
  assert.equal(c.skupaj, 41 * TOCKA_MS + 2 * PREMOR_MS);
  assert.deepEqual(casovnica([]), { deli: [], skupaj: 0 });
});

test("stanje ob času: cele poteze in točke naslednje", () => {
  const c = casovnica([s(10), s(20)]);
  assert.deepEqual(stanjeOb(c, 0), { cele: 0, tock: 0, f: 0 });
  assert.deepEqual(stanjeOb(c, 5 * TOCKA_MS), { cele: 0, tock: 5, f: 0.5 });
  assert.deepEqual(
    stanjeOb(c, 10 * TOCKA_MS + 1),
    { cele: 1, tock: 0, f: 0 },
    "med premorom",
  );
  assert.deepEqual(stanjeOb(c, 10 * TOCKA_MS + PREMOR_MS + 3 * TOCKA_MS), {
    cele: 1,
    tock: 3,
    f: 3 / 20,
  });
  assert.deepEqual(stanjeOb(c, c.skupaj), { cele: 2, tock: 0, f: 0 });
});

test("privzeta hitrost: posnetek do 90 s, sicer najhitrejša", () => {
  assert.equal(privzetaHitrost(10_000), 1);
  assert.equal(privzetaHitrost(CILJ_MS + 1), 2);
  assert.equal(privzetaHitrost(5 * CILJ_MS), 8);
  assert.equal(privzetaHitrost(1e9), HITROSTI.at(-1));
});

test("ravna črta in lik: trajanje po dolžini, riše se postopno (ne naenkrat)", () => {
  const ravna = {
    o: "pero",
    b: "modra",
    d: 0,
    r: 1,
    pts: [
      [0, 0, 0.5],
      [500, 0, 0.5],
    ],
  };
  assert.equal(casovnica([ravna]).deli[0].d, (500 / RAVNA_TOCKA) * TOCKA_MS);
  assert.deepEqual(delPoti(ravna.pts, 0.5), [
    [0, 0, 0.5],
    [250, 0, 0.5],
  ]);
  assert.equal(delPoti(ravna.pts, 1), ravna.pts);
  // lik (lomljenka): polovica obsega kvadrata se konča v nasprotnem oglišču
  const kv = [
    [0, 0],
    [100, 0],
    [100, 100],
    [0, 100],
    [0, 0],
  ].map(([x, y]) => [x, y, 0.5]);
  assert.deepEqual(delPoti(kv, 0.5), [
    [0, 0, 0.5],
    [100, 0, 0.5],
    [100, 100, 0.5],
  ]);
  assert.deepEqual(delPoti(kv, 0.625), [
    [0, 0, 0.5],
    [100, 0, 0.5],
    [100, 100, 0.5],
    [50, 100, 0.5],
  ]);
  assert.deepEqual(delPoti(kv, 0), [
    [0, 0, 0.5],
    [0, 0, 0.5],
  ]);
});
