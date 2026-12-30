// AUDIT-276 (P2, ChatGPT na #539, ponovljeno 23. 12. 2026, j kartica »Popravi vse«): orodje Limita je vzorčilo samo
// v x = 10⁻ᵏ, kjer je cos(2π/x) = cos(2π·10ᵏ) = 1, zato je trdilo, da je limita cos(2π/x) pri 0 enaka 1
// (prav: ne obstaja); sin(π/x) je dal enostranski »limiti« ±0,0000024, cos(2πx) v ∞ pa 1.
import { test } from "node:test";
import assert from "node:assert/strict";
import { limit } from "../../public/graph/anacore.js";

const P = Math.PI;

test("AUDIT-276: nihanje s periodo v mreži 10⁻ᵏ nima limite", () => {
  for (const [ime, f] of [
    ["cos(2π/x)", (x) => Math.cos((2 * P) / x)],
    ["cos(π/x)", (x) => Math.cos(P / x)],
    ["sin(π/x)", (x) => Math.sin(P / x)],
    ["cos(2π/x)/x", (x) => Math.cos((2 * P) / x) / x],
  ])
    for (const side of [-1, 1])
      assert.ok(Number.isNaN(limit(f, 0, side)), `${ime}, stran ${side}`);
  assert.ok(
    Number.isNaN(limit((x) => Math.cos((2 * P) / (x - 2)), 2, 1)),
    "cos(2π/(x − 2)) pri 2",
  );
  for (const c of [Infinity, -Infinity]) {
    assert.ok(
      Number.isNaN(limit((x) => Math.cos(2 * P * x), c)),
      `cos(2πx) v ${c}`,
    );
    assert.ok(Number.isNaN(limit((x) => Math.sin(P * x), c)), `sin(πx) v ${c}`);
  }
});

test("AUDIT-276: prave limite ostanejo", () => {
  const blizu = (v, w, m) => assert.ok(Math.abs(v - w) < 1e-6, `${m}: ${v}`);
  blizu(
    limit((x) => x * Math.cos((2 * P) / x), 0, 1),
    0,
    "x·cos(2π/x)",
  );
  blizu(
    limit((x) => Math.sin(x) / x, 0, -1),
    1,
    "sin x / x",
  );
  blizu(
    limit((x) => (1 + 1 / x) ** x, Infinity),
    Math.E,
    "(1 + 1/x)^x",
  );
  blizu(
    limit((x) => x * Math.sin(1 / x), Infinity),
    1,
    "x·sin(1/x)",
  );
  assert.equal(
    limit((x) => 1 / x, 0, 1),
    Infinity,
  );
  assert.equal(
    limit((x) => 1 / x + Math.cos((2 * P) / x), 0, -1),
    -Infinity,
  );
  assert.equal(
    limit((x) => Math.log(x), 0, 1),
    -Infinity,
  );
  assert.equal(
    limit((x) => Math.floor(x), 0, -1),
    -1,
  );
  // ±∞ z ničlo daleč od c ostane ±∞ (pregled #1661)
  assert.equal(
    limit((x) => x / 1000 - 1000, Infinity),
    Infinity,
  );
  assert.equal(
    limit((x) => x - 450000, Infinity),
    Infinity,
  );
  assert.equal(
    limit((x) => 1 / x - 1e8, 0, 1),
    Infinity,
  );
  assert.equal(
    limit((x) => Math.log(x) + 18, 0, 1),
    -Infinity,
  );
  // niha, a raste: +∞ (pregled 2)
  assert.equal(
    limit((x) => x * (1.1 + Math.sin(x / 3)), Infinity),
    Infinity,
  );
  assert.equal(
    limit((x) => (1.02 + Math.sin(0.1 / x)) / x, 0, 1),
    Infinity,
  );
});

test("AUDIT-276: rastoča ali premaknjena nihanja nimajo limite (pregled 2)", () => {
  assert.ok(
    Number.isNaN(limit((x) => x * Math.cos(2 * P * x), Infinity)),
    "x·cos(2πx)",
  );
  for (const side of [-1, 1])
    assert.ok(
      Number.isNaN(limit((x) => Math.cos((2 * P) / (x + 5)), -5, side)),
      "cos(2π/(x + 5)) pri −5",
    );
});
