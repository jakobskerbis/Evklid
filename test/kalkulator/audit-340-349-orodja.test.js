// AUDIT-340, 345, 346, 347, 348, 349 (P2, ChatGPT na #539, ponovljeno 30. 12. 2026): perioda hitrega sinusa, premica, neveljaven podatek v
// statističnem testu, sorazmerje z 0 v delitelju, Ax = B z več stolpci B.
import { test } from "node:test";
import assert from "node:assert/strict";
import { periodOf } from "../../public/graph/sci-info.js";
import { sample } from "../../public/graph/testcore.js";
import { solveRatio, solveAXB } from "../../public/graph/toolscore.js";

const blizu = (a, b) => Math.abs(a - b) <= 1e-9 * Math.max(1, Math.abs(b));

test("AUDIT-340: perioda iz koeficienta (sin 314x je 2π/314, ne π)", () => {
  for (const [fn, env, P] of [
    ["sin(314*x)", {}, (2 * Math.PI) / 314],
    ["sin(100*x)", {}, (2 * Math.PI) / 100],
    ["sin(200*x)", { deg: true }, 1.8],
    ["tan(50x)", {}, Math.PI / 50],
    ["sin(314x)+cos(157x)", {}, (2 * Math.PI) / 157],
    ["sin(100x)^2", {}, Math.PI / 100],
    ["abs(sin(100x))", {}, Math.PI / 100],
    ["sin(314x)*cos(314x)", {}, Math.PI / 314],
    ["sin(-314x)", {}, (2 * Math.PI) / 314],
    // kot prej
    ["sin(30*x)", {}, (2 * Math.PI) / 30],
    ["cos(13x)", {}, (2 * Math.PI) / 13],
    ["sin(x/3)", {}, 6 * Math.PI],
    ["sin(3x)+sin(5x)", {}, 2 * Math.PI],
  ])
    assert.ok(blizu(periodOf(fn, env), P), `${fn}: ${periodOf(fn, env)}`);
});

test("AUDIT-346: vzorec pove število neveljavnih vnosov", () => {
  assert.equal(sample([10, 11, 12, 13, 14, NaN]).bad, 1);
  assert.equal(sample([10, 11, 12, 13, 14]).bad, 0);
});

test("AUDIT-347: sorazmerje z 0 v delitelju razmerja", () => {
  const N = NaN;
  assert.deepEqual(solveRatio([2, 3, 0, N]), { error: "zero" }); // 2 : 3 = 0 : x
  assert.deepEqual(solveRatio([2, 0, 3, N]), { error: "zero" }); // 2 : 0 = 3 : x
  assert.deepEqual(solveRatio([0, 3, 0, N]), { error: "all" }); // 0 : 3 = 0 : x velja za vsak x ≠ 0
  assert.deepEqual(solveRatio([0, 3, N, 4]), { i: 2, value: 0 }); // 0 : 3 = x : 4
  assert.deepEqual(solveRatio([2, 3, 4, N]), { i: 3, value: 6 });
});

test("AUDIT-348: AX = B rešimo za vsak stolpec B", () => {
  assert.deepEqual(
    solveAXB(
      [
        [1, 0],
        [0, 1],
      ],
      [
        [2, 7],
        [3, 11],
      ],
    ),
    {
      X: [
        [2, 7],
        [3, 11],
      ],
    },
  );
  assert.deepEqual(
    solveAXB(
      [
        [1, 1],
        [2, 2],
      ],
      [
        [1, 1],
        [2, 3],
      ],
    ),
    { none: true },
  ); // drugi stolpec je protisloven
  assert.deepEqual(
    solveAXB(
      [
        [1, 1],
        [2, 2],
      ],
      [[1], [2]],
    ),
    { many: true },
  );
});

test("AUDIT-349: diferencialna enačba s polom na poti", async () => {
  const { fn, odeSolve } = await import("../../public/graph/anacore.js");
  const resi = (f, x0, y0, x1, N = 4, order = 1) => odeSolve(fn(f).f, { order, x0, y0, x1, N });
  for (const [f, x0, x1, pol] of [
    ["1/(x-1)^2", 0, 3, 1],
    ["1/x", -1, 2, 0],
    ["tan(x)", 0, 3, Math.PI / 2],
    ["y^2", 0, 2, 1],
  ]) {
    for (const N of [4, 100]) {
      const r = resi(f, x0, f === "y^2" ? 1 : 0, x1, N).ref;
      assert.ok(r?.pol != null && Math.abs(r.pol - pol) < 1e-6, `${f}, N = ${N}: ${JSON.stringify(r)}`);
    }
  }
  // brez pola: primerjalni račun se ujema s pravo vrednostjo
  for (const [f, x0, y0, x1, prav, order] of [
    ["y", 0, 1, 2, Math.exp(2), 1],
    ["1/(x^2+0.000001)", -1, 0, 1, 2000 * Math.atan(1000), 1],
    ["-1000*y", 0, 1, 2, 0, 1],
    ["-y", 0, 1, 10, Math.cos(10), 2],
    ["sign(x)", -1, 0, 1, 0, 1],
  ]) {
    const r = resi(f, x0, y0, x1, 100, order).ref;
    assert.ok(r?.s && Math.abs(r.s[0] - prav) < 1e-5 * Math.max(1, Math.abs(prav)), `${f}: ${JSON.stringify(r)}`);
  }
});

test("AUDIT-345: številska premica upošteva »x = 2« in definicijsko območje istovetnosti", async () => {
  const { solutionSet, intersect } = await import("../../public/graph/trialscore.js");
  const zapis = (I) => I.map((i) => `${i.loIn ? "[" : "("}${i.lo};${i.hi}${i.hiIn ? "]" : ")"}`).join("∪") || "∅";
  const presek = (...vrstice) => zapis(vrstice.map((v) => solutionSet(v, { comma: false }).intervals).reduce(intersect));
  assert.equal(presek("x=2", "x>3", "x<5"), "∅");
  assert.equal(presek("ln(x)=ln(x)", "x<=0"), "∅");
  assert.equal(presek("x/x=1", "x>=0", "x<=0"), "∅");
  assert.equal(presek("ln(x)>=ln(x)", "x<1"), "(0;1)");
  assert.equal(presek("sqrt(x)=sqrt(x)", "x<2"), "[0;2)");
  assert.equal(presek("x=2", "x>=1"), "[2;2]");
  assert.equal(presek("x>=2", "x<=2"), "[2;2]");
  assert.equal(solutionSet("tan(x)=tan(x)", { comma: false }).error, "line"); // pogoja cos x ≠ 0 ne prikažemo kot ℝ
});
