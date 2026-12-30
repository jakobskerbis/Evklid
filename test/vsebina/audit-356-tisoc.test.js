import test from "node:test";
import assert from "node:assert/strict";
import { checkNumber } from "../../public/preveri-se.js";

const check = (value, unit = "", q = "") => ({ type: "stevilo", q, value, unit, tol: 1e-9 * Math.max(1, value), wrong: [] });

test("AUDIT-356: »tisoč«, »milijon«, »milijarda« pomnožijo vpisano število", () => {
  for (const input of ["10 tisoč", "0,01 milijona", "10 tisoč ljudi"]) assert.equal(checkNumber(check(10000), input).ok, true, input);
  for (const input of ["4 tisoč", "4 milijarde", "4 milijoni", "4 tisoč ljudi"]) assert.equal(checkNumber(check(4), input).ok, false, input);
  assert.equal(checkNumber(check(2.5e6), "2,5 milijona").ok, true);
  assert.equal(checkNumber(check(10000, "€"), "10 tisoč €").ok, true);
  assert.equal(checkNumber(check(5000, "m"), "5 tisoč m").ok, true);
});

test("AUDIT-356: naloga, ki že šteje v tisočih ali milijonih; %, ‰, ppm in enote kot prej", () => {
  assert.equal(checkNumber(check(2, "", "Koliko milijonov prebivalcev ima mesto?"), "2 milijona").ok, true);
  assert.equal(checkNumber(check(10, "tisoč €"), "10 tisoč €").ok, true);
  assert.equal(checkNumber(check(10, "tisoč"), "10 tisoč").ok, true);
  assert.equal(checkNumber(check(0.35), "35 %").ok, true);
  assert.equal(checkNumber(check(0.003), "3 ‰").ok, true);
  assert.equal(checkNumber(check(0.000003), "3 ppm").ok, true);
  assert.equal(checkNumber(check(5, "m"), "500 cm").ok, true);
});
