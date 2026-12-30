import test from "node:test";
import assert from "node:assert/strict";
import { resultStatus } from "../../server/orodja/ustno.js";

const num = (value, unit) => ({ type: "number", value, unit, tolerance: 1e-9 });
const status = (spec, transcript) => resultStatus(spec, "", transcript).status;

test("AUDIT-353: števka iz ulomka, potence ali eksponenta v prepisu ne da točke", () => {
  const three = num(3);
  for (const t of ["1/3", "rezultat je 1/3", "1 / 3", "3^2", "3 ^ 2", "2^3", "3e2", "3·10^2", "3 × 10^-2", "x^3", "x/3 je rešitev", "1 3/4"]) assert.notEqual(status(three, t), "povedal", t);
  assert.notEqual(status(num(1), "1/3"), "povedal");
  assert.notEqual(status(num(2), "x^2"), "povedal");
});

test("AUDIT-353: pravilni govorjeni odgovori ostanejo sprejeti", () => {
  const three = num(3);
  for (const t of ["3", "x = 3", "dobim 3", "3 ali 5", "od 2 do 3", "6/2 = 3", "1/3 od 9 je 3", "to je 3, ker je 3^2 = 9"]) assert.equal(status(three, t), "povedal", t);
  assert.equal(status(num(3, "m/s"), "hitrost je 3 m/s"), "povedal");
  assert.equal(status(num(0.25, "A"), "teče 0,25 A"), "povedal");
  assert.equal(status(num(3, "m"), "dolg je 3 m"), "povedal");
  assert.equal(status(num(12000), "12 000"), "povedal");
});
