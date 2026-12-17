// MAT-01–03 (nit »Odpravi matematične napake in uskladi jedro«, 17. 12. 2026): potence.
// MAT-01: konstanten eksponent pri negativni osnovi se prebere točno kot okrajšan ulomek (prej ugibanje iz plavajoče
// vejice z lihim imenovalcem ≤ 15): (−1)^(1/10¹³) ni definirano, (−1)^(1/17) = −1.
// MAT-02: 0^negativno v kompleksnem računu ni 0, ampak ni definirano. MAT-03: i^n točno za vsak cel n.
import { test } from "node:test";
import assert from "node:assert/strict";
import { parse, compile, substitute } from "../../public/graph/math.js";
import { evalComplex } from "../../public/graph/toolscore.js";
import { tocenUlomek } from "../../public/graph/tocni-eksponent.js";

const r = (t) => compile(parse(t))({});

test("MAT-01: negativna osnova, eksponent kot točen okrajšan ulomek", () => {
  for (const t of ["(-1)^(1/10^13)", "(-1)^(333333333333/10^12)", "(-1)^(1/3+10^(-15))", "(-1)^(1/2)", "(-8)^(0.5)", "(-1)^π", "(-1)^(1/6)"]) assert.ok(Number.isNaN(r(t)), t);
  const prav = [["(-8)^(1/3)", -2], ["(-1)^(1/17)", -1], ["(-1)^(1/999999999999)", -1], ["(-1)^(2/999999999999)", 1], ["(-1)^(1/1000001)", -1], ["(-8)^(2/3)", 4], ["(-27)^(1/3)", -3], ["(-32)^(0.2)", -2], ["(-1)^(10^20+1)", -1], ["(-2)^3", -8], ["(-2)^(-2)", 0.25], ["(-8)^(-1/3)", -0.5]];
  for (const [t, v] of prav) assert.ok(Math.abs(r(t) - v) < 1e-12, `${t} = ${r(t)}`);
  // spremenljiv eksponent (graf): dosedanja pot
  assert.equal(compile(parse("(-8)^x"))({ x: 1 / 3 }), -2);
  assert.equal(r("2^0.5"), Math.SQRT2);
});

test("tocenUlomek: točna racionalna vrednost konstantnega izraza", () => {
  assert.deepEqual(tocenUlomek(parse("333333333333/10^12")), { p: 333333333333n, q: 1000000000000n });
  assert.deepEqual(tocenUlomek(parse("1/3 + 10^(-15)")), { p: 1000000000000003n, q: 3000000000000000n });
  assert.deepEqual(tocenUlomek(parse("0,35")), { p: 7n, q: 20n });
  assert.deepEqual(tocenUlomek(parse("166381621938133157")), { p: 166381621938133157n, q: 1n });
  for (const t of ["x/3", "π", "√2", "1/0", "0^(-1)", "2^(10^9)"]) assert.equal(tocenUlomek(parse(t)), null, t);
});

test("MAT-02, MAT-03: kompleksne potence", () => {
  for (const t of ["(i-i)^(-1)", "(0i)^(-2)", "0^(-1+i)"]) assert.ok(evalComplex(t).every(Number.isNaN), t);
  assert.deepEqual(evalComplex("0^2"), [0, 0]);
  assert.deepEqual(evalComplex("0^0"), [1, 0]);
  const tocno = [["i^1000000000000", [1, 0]], ["i^9007199254740991", [0, -1]], ["i^1000000", [1, 0]], ["i^1000000000002", [-1, 0]], ["i^(-1000000000000)", [1, 0]], ["i^9007199254740992", [1, 0]], ["i^9007199254740993", [0, 1]], ["(-i)^3", [0, 1]], ["(-1)^(10^30+1)", [-1, 0]], ["(1+i)^2", [0, 2]], ["(2i)^5", [0, 32]]];
  for (const [t, v] of tocno) assert.deepEqual(evalComplex(t), v, t);
  const z = evalComplex("(1+i)^100");
  assert.ok(Math.abs(z[0] + 2 ** 50) < 1e-3 && Math.abs(z[1]) < 1e-3, `(1+i)^100 = ${z}`);
});

test("pregled: brez zamrznitve, izračunani eksponenti po stari poti, 0^(1+i) = 0", () => {
  // ogromen točen ulomek pred potenciranjem → null (prej > 100 s blokade strežnika ob odgovoru učenca)
  for (const t of ["(-1)^((10^99/7^100)^4000)", "(-1)^((9^2000)^4000)", "(-1)^((10^1999)^4000)"]) {
    const t0 = performance.now();
    r(t);
    evalComplex(t);
    assert.ok(performance.now() - t0 < 1000, `${t}: ${performance.now() - t0} ms`);
  }
  // izračunan double kot eksponent (odvod x^1,2 v simplify, vstavljena spremenljivka A = 1/3 na grafu)
  assert.ok(Math.abs(compile(parse("d/dx(x^1.2)"))({ x: -1 }) + 1.2) < 1e-9);
  assert.ok(Math.abs(compile(parse("x^a"))({ x: -8, a: 1 / 3 }) + 2) < 1e-12);
  assert.equal(compile(substitute(parse("x^A"), { A: { k: "num", v: 1 / 3 } }))({ x: -8 }), -2);
  assert.equal(tocenUlomek({ k: "num", v: 1 / 3 }), null);
  assert.deepEqual(evalComplex("0^(1+i)"), [0, 0]);
  assert.ok(evalComplex("0^i").every(Number.isNaN));
});
