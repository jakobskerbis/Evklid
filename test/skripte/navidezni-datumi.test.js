// scripts/preverjanje/navidezni-datumi.mjs: kritični trenutki za nočni preizkus z navideznim datumom.
import test from "node:test";
import assert from "node:assert/strict";
import { navidezniDatumi } from "../../scripts/preverjanje/navidezni-datumi.mjs";

const po = (seznam) => Object.fromEntries(seznam.map((x) => [x.ime, x.cas]));

test("20. 12. 2026: konec februarja, silvestrovo, novo leto, premik ure 2027", () => {
  const d = po(navidezniDatumi(new Date("2026-12-20T14:00:00Z")));
  assert.equal(d["konec februarja"], "2027-02-28 21:30:00");
  assert.equal(d["silvestrovo 23.30"], "2026-12-31 22:30:00");
  assert.equal(d["novo leto 0.30"], "2026-12-31 23:30:00");
  assert.equal(d["premik ure (marec)"], "2027-03-28 00:40:00");
  assert.equal(d["premik ure (oktober)"], "2027-10-31 00:40:00");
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
