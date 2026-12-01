// AUDIT-124: uvodni stavek pred nalogo (»Pomagaj mi pri tej nalogi, rada bi jo rešila sama.«) je skril besede naloge
// (»Izračunaj odvod«), zato presolve ni rešil odvoda in je napačen korak sodil le model (ped-p03).
import test from "node:test";
import assert from "node:assert/strict";
import { presolve } from "../server/live-check.js";

const UVOD = "Pomagaj mi pri tej nalogi, rada bi jo rešila sama.\n\n";
const vrste = (t) => presolve(t, { first: true })?.problems.map((p) => `${p.type}:${p.answer}`) ?? null;

test("AUDIT-124: odvod z uvodnim stavkom se reši kot brez njega", () => {
  const brez = vrste("Izračunaj odvod funkcije $f(x) = x^2 e^x$.");
  assert.deepEqual(vrste(UVOD + "Izračunaj odvod funkcije $f(x) = x^2 e^x$."), brez);
  assert.match(brez[0], /^derivative:/);
  assert.match(vrste("Rada bi vadila. Izračunaj odvod funkcije $f(x) = x^3$.")?.[0] ?? "", /^derivative:f'\(x\) = 3x\^\{2\}/);
  // kvadratna enačba z uvodom ostane
  assert.deepEqual(vrste(UVOD + "Reši kvadratno enačbo $x^2 - 5x + 6 = 0$."), vrste("Reši kvadratno enačbo $x^2 - 5x + 6 = 0$."));
});

test("AUDIT-124: uvod ni »samo naloga« (whole) in pripoved z zapisom ni naloga", () => {
  assert.equal(presolve(UVOD + "Izračunaj odvod funkcije $f(x) = x^2 e^x$.", { first: true }).problems[0].whole, false);
  assert.equal(presolve("Danes smo imeli $f(x) = x^2$ pri uri. Ne razumem.", { first: true }), null);
  assert.equal(presolve("Ne razumem odvoda. Pri uri smo imeli $f(x) = x^2$.", { first: true }), null);
});
