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

test("AUDIT-353: razmerje, koren in potenca z dvignjenimi števkami; ulomek s pravo vrednostjo je delno", () => {
  for (const t of ["1:3", "√3", "3⁴", "3⁻²", "3·10²", "3 · 10³ m", "\\sqrt{3}", "1 : 3", "\\frac{1}{3}"]) assert.notEqual(status(num(3), t), "povedal", t);
  assert.equal(status(num(0.5, "A"), "teče 1/2 A"), "delno");
  assert.equal(status(num(3), "9/3"), "delno");
  assert.equal(status(num(0.5), "\\frac{1}{2}"), "delno");
  assert.equal(status(num(2.5), "2\\frac{1}{2}"), "delno");
  assert.equal(status(num(0.5), "-\\frac{1}{2}"), "napacno", "minus pred ulomkom ostane");
  assert.equal(status(num(-0.5), "-\\frac{1}{2}"), "delno");
  for (const t of ["√9 = 3", "9:3 = 3", "rezultat: 3", "ker je 3² = 9, dobim 3"]) assert.equal(status(num(3), t), "povedal", t);
  // Pravilen račun pred napačnim izidom ne da točke (tudi kadar je napačen izid v polju).
  for (const [v, t] of [[3, "12/4 = 5"], [3, "12:4 = 5"], [25, "5² = 10"], [8, "2^3 = 6"], [300, "3·10² = 30"], [3, "12/4, torej 5"]]) assert.equal(status(num(v), t), "napacno", t);
  assert.equal(resultStatus(num(3), "5", "dobim 12/4").status, "napacno");
  assert.equal(resultStatus(num(3), "12/4", "").status, "delno");
  // Dvopičje za oznako ni razmerje.
  for (const [t, e] of [["F2: 3 N", "N"], ["x1: 3"], ["x1: 3, x2: 5"], ["naloga 1: 3"], ["naloga 1 : 3"], ["primer 1:3"], ["hitrost v1: 3 m/s", "m/s"], ["m1:3 kg", "kg"], ["ρ1:3 kg", "kg"]]) assert.equal(status(num(3, e), t), "povedal", t);
  assert.equal(status(num(3, "m²"), "ploščina je 3 m²"), "povedal");
  assert.equal(status(num(3, "m²"), "ploščina je 3 m^2"), "povedal");
  assert.equal(status(num(9.8, "m/s²"), "9,8 m/s^2"), "povedal");
  assert.equal(status(num(300), "3·10²"), "povedal");
});

test("ustno v angleščini: decimalna pika in vejice tisočic; slovenska naloga ostane, kot je", () => {
  const en = { ...num(12345.6, "m"), dot: true };
  for (const t of ["12,345.6 m", "12345.6 m", "it is 12,345.6 m"]) assert.equal(status(en, t), "povedal", t);
  assert.equal(status({ ...num(1234), dot: true }, "1,234"), "povedal");
  assert.notEqual(status(num(1234), "1,234"), "povedal");
});
