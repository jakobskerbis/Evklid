// scripts/preverjanje/navidezni-datumi.mjs: kritični trenutki za nočni preizkus z navideznim datumom.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { navidezniDatumi } from "../../scripts/preverjanje/navidezni-datumi.mjs";

const po = (seznam) => Object.fromEntries(seznam.map((x) => [x.ime, x.cas]));

test("20. 12. 2026: konec februarja, silvestrovo, novo leto, premik ure 2027", () => {
  const d = po(navidezniDatumi(new Date("2026-12-20T14:00:00Z")));
  assert.equal(d["konec februarja"], "2027-02-28 21:30:00");
  assert.equal(d["silvestrovo 23.30"], "2026-12-31 22:30:00");
  assert.equal(d["novo leto 0.30"], "2026-12-31 23:30:00");
  assert.equal(d["premik ure (marec, po skoku)"], "2027-03-28 01:10:00");
  assert.equal(d["premik ure (oktober, 1. prehod)"], "2027-10-31 00:40:00");
  assert.equal(d["premik ure (oktober, 2. prehod)"], "2027-10-31 01:10:00");
});

test("premik ure tudi v drugem letu (2028: 26. 3. in 29. 10.)", () => {
  const d = po(navidezniDatumi(new Date("2027-12-01T00:00:00Z")));
  assert.equal(d["premik ure (marec, po skoku)"], "2028-03-26 01:10:00");
  assert.equal(d["premik ure (oktober, 1. prehod)"], "2028-10-29 00:40:00");
});

// Oznake se ujemajo z uro v Ljubljani (to bi ujelo napačen čas premika ure).
test("ura v Ljubljani ustreza oznaki", () => {
  const lj = (cas) => new Intl.DateTimeFormat("sl-SI", { timeZone: "Europe/Ljubljana", hour: "2-digit", minute: "2-digit", timeZoneName: "short", hourCycle: "h23" })
    .format(new Date(cas.replace(" ", "T") + "Z"));
  const d = po(navidezniDatumi(new Date("2026-12-20T14:00:00Z")));
  assert.match(lj(d["konec februarja"]), /^22:30 /);
  assert.match(lj(d["silvestrovo 23.30"]), /^23:30 /);
  assert.match(lj(d["novo leto 0.30"]), /^00:30 /);
  assert.match(lj(d["premik ure (marec, po skoku)"]), /^03:10 .*2$/); // poletni čas (UTC+2)
  assert.match(lj(d["premik ure (oktober, 1. prehod)"]), /^02:40 .*2$/);
  assert.match(lj(d["premik ure (oktober, 2. prehod)"]), /^02:10 .*1$/); // zimski čas (UTC+1)
});

test("po silvestrovem gre na naslednje leto", () => {
  const d = po(navidezniDatumi(new Date("2027-01-01T05:00:00Z")));
  assert.equal(d["silvestrovo 23.30"], "2027-12-31 22:30:00");
  assert.equal(d["novo leto 0.30"], "2027-12-31 23:30:00");
});

test("februar v prestopnem letu ima 29 dni; po zadnjem dnevu gre na naslednje leto", () => {
  assert.equal(po(navidezniDatumi(new Date("2028-02-10T00:00:00Z")))["konec februarja"], "2028-02-29 21:30:00");
  assert.equal(po(navidezniDatumi(new Date("2027-02-28T22:00:00Z")))["konec februarja"], "2028-02-29 21:30:00");
});

test("vsi časi so v obliki za libfaketime in različni", () => {
  const d = navidezniDatumi(new Date("2026-06-01T00:00:00Z"));
  for (const x of d) assert.match(x.cas, /^\d{4}-\d\d-\d\d \d\d:\d\d:00$/);
  assert.equal(new Set(d.map((x) => x.cas)).size, d.length);
});

test("navidezni datumi: deli zajamejo vsak test brez brskalnika natanko enkrat, brez izpuščenih", async () => {
  const { datotekeDela, IZPUSTI } = await import("../../scripts/preverjanje/navidezni-datumi.mjs");
  const vse = ["test/a.test.js", "test/b.test.js", "test/c.test.js", "test/brskalnik.test.js", Object.keys(IZPUSTI)[0]];
  const brskalnik = (f) => f.includes("brskalnik");
  const d1 = datotekeDela(1, 2, vse, brskalnik), d2 = datotekeDela(2, 2, vse, brskalnik);
  assert.deepEqual([...d1, ...d2].sort(), ["test/a.test.js", "test/b.test.js", "test/c.test.js"]);
  assert.throws(() => datotekeDela(3, 2, vse, brskalnik));
  for (const f of Object.keys(IZPUSTI)) assert.ok(fs.existsSync(f), `izpuščena datoteka ${f} ne obstaja več`);
});
