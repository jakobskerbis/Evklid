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

test("AUDIT-417: člen s spremenljivko je del odgovora, v enačbi s številom pa ne", () => {
  const DA = [[12, "y = -3x + 12"], [12, "y je minus 3 x plus 12"], [-3, "y = -3x + 12"], [54, "9x² + 54x + 81"], [54, "9 x na kvadrat plus 54 x plus 81"], [81, "9x^2 + 54x + 81"], [54, "(3x+9)^2 = 9x^2 + 54x + 81"],
    [9, "-3 + 9i"], [-3, "-3 + 9i"], [12, "y = -3x + 12, k = -3"], [12, "y = -3x + 12 ker je k = -3"], [12, "y = -3x + 12. Za x = 4 je y = 0"], [6, "x² + 6x + 9, D = 0"], [3, "z = 3 + 7i, |z|^2 = 58"],
    [12, "s = 3t + 12"], [12, "v = 3t + 12"], [12, "A = 3r + 12"], [12, "y = -3X + 12"], [12, "y = x/2 + 12"], [54, "9x^2 + 54"]];
  for (const [v, t] of DA) assert.equal(status(v, t), "povedal", `${v}: ${t}`);
  for (const [v, t] of [[16, "2x + 16 = 48"], [16, "2x = 48 - 16"], [3, "2x + 3 + 5"]]) assert.notEqual(status(v, t), "povedal", `${v}: ${t}`);
});

test("AUDIT-417: predznak za besedo ni odštevanje", () => {
  for (const t of ["2 minus 7 equals -5", "5 − 10 enako −5", "5 − 10 torej −5", "2 minus 7 dobim -5", "2 minus 7 da -5", "za 2 dobim -5", "5 − 10 je −5", "2 − 7 = −5"]) assert.equal(status(-5, t), "povedal", t);
  assert.equal(status(-5, "s 3 na −5 °C", "°C"), "povedal");
});

test("AUDIT-417: različni količini, oznaka naloge in števili v dveh vrsticah niso račun", () => {
  for (const t of ["po 2 h -5 °C", "ob 20 h -5 °C"]) assert.equal(status(-5, t, "°C"), "povedal", t);
  assert.equal(status(3, "pot v 2 s - 3 m", "m"), "povedal");
  for (const t of ["question 1 - 3", "task 2 - 3", "problem 1 – 3", "step 2 - 3", "korak 2 - 3"]) assert.equal(status(3, t), "povedal", t);
  assert.equal(status(118, "N = 1 · 118 = 118\n118"), "povedal");
  for (const v of [3, 5]) assert.notEqual(status(v, "3 cm^2 + 5 cm^2", "cm^2"), "povedal");
});

test("AUDIT-417: drugi znaki za množenje in deljenje so računski", () => {
  for (const t of ["3 x 5 = 15", "3x5 = 15", "3 • 5 = 15", "3 ⋅ 5 = 15", "3 \\cdot 5", "3 pomnoženo s 5 je 15", "3 multiplied by 5", "3 manj 2 je 1", "3 deljeno z 2", "3 divided by 2", "3 — 2", "3 Plus 5", "3 plus 5 je 8", "3 kilogrami krat 5"]) assert.notEqual(status(3, t), "povedal", t);
  assert.equal(status(15, "3 x 5 = 15"), "povedal");
  assert.equal(status(3e8, "3 x 10^8"), "povedal");
});

test("AUDIT-417: dolg prepis se prebere hitro", () => {
  const zacetek = performance.now();
  for (const t of ["3 ", "3x + ", "1 - ", "(3", "2x+16=", "3 x ", " - ", "9x^2 "]) status(3, t.repeat(3000).slice(0, 3000));
  assert.ok(performance.now() - zacetek < 2000);
});
