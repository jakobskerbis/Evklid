// AUDIT-417: člen vsote, razlike ali zmnožka v prepisu ni povedan rezultat (ostanek AUDIT-353).
import test from "node:test";
import assert from "node:assert/strict";
import { resultStatus } from "../../server/orodja/ustno.js";

const num = (value, unit) => ({ type: "number", value, unit, tolerance: 1e-9 });
const status = (v, t, unit, polje = "") => resultStatus(num(v, unit), polje, t).status;

test("AUDIT-417: člen računa ne da točke za rezultat", () => {
  for (const t of ["3+5", "3 − 2", "3 × 2", "3+2=5", "3 + 5", "3 plus 5", "3 krat 2", "3-krat 5", "3 times 2", "3-2", "5 - 3", "3 – 5", "9/3 + 1", "3(2+1)", "3+5+1", "2 + 3 je 5"]) assert.notEqual(status(3, t), "povedal", t);
  for (const t of ["20 + (−17)", "20-17", "20 − 17"]) for (const v of [20, 17, -17]) assert.notEqual(status(v, t), "povedal", `${v}: ${t}`);
  assert.notEqual(status(3, "3 m + 5 m", "m"), "povedal");
  assert.notEqual(status(3, "20 kg − 3 kg = 17 kg", "kg"), "povedal");
  // Primeri najdbe: napačno število v polju in račun v prepisu.
  for (const [polje, t] of [["8", "3+5"], ["1", "3 − 2"], ["6", "3 × 2"], ["5", "3+2=5"]]) assert.equal(status(3, t, undefined, polje), "napacno", t);
  let lazne = 0;
  for (let a = 1; a <= 20; a++) for (let b = 2; b <= 6; b++) for (const [z, r] of [["+", a + b], ["−", a - b], ["·", a * b]]) {
    if (r !== a && status(a, `${a} ${z} ${b}`) === "povedal") lazne++;
    if (r !== a && status(a, `${a} ${z} ${b} = ${r}`) === "povedal") lazne++;
    assert.equal(status(r, `${a} ${z} ${b} = ${String(r).replace("-", "−")}`), "povedal", `${a} ${z} ${b} = ${r}`);
  }
  assert.equal(lazne, 0);
});

test("AUDIT-417: pravilni odgovori z računom, predznakom, naštevanjem in oznako ostanejo", () => {
  for (const t of ["1+2=3", "20 + (−17) = 3", "20 minus 17 je 3", "3, ker je 20 − 17 = 3", "Rezultat − 3", "3 = 20 − 17", "x1 - 3", "3 (20 − 17)", "3 in 5", "rešitvi sta 3 in −2", "3; −2", "krat 3", "naloga 1 - 3"]) assert.equal(status(3, t), "povedal", t);
  for (const t of ["x = -3", "dobim −3", "2 − 5 = −3"]) assert.equal(status(-3, t), "povedal", t);
  assert.equal(status(3, "3 m, ker je 5 m − 2 m", "m"), "povedal");
  assert.equal(status(3, "F1 - 3 N", "N"), "povedal");
  assert.equal(status(3, "hitrost je 3 m/s - to je malo", "m/s"), "povedal");
  assert.equal(status(300, "3·10^2"), "povedal");
});
