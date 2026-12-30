// AUDIT-338 (P1, ChatGPT na #539, ponovljeno 30. 12. 2026): enačba z neznanko z indeksom (v₀, a₁, x_1) ni imela rešitve,
// neenačba pa je veljala za vse x ali za noben x. identityOf (scisolve.js) je neznanko iskal v TeX-u kot »x_1«, tam pa piše
// »x_{1}«, zato je razliko strani razglasil za konstanto. Zdaj še številsko: konstanta je le, če je razlika povsod enaka.
import { test } from "node:test";
import assert from "node:assert/strict";
import { analyze, solutionTex } from "../../public/graph/scisolve.js";
import katex from "katex";
import { presodiKorak } from "../../public/zvezek/evklid-racun.js";

test("AUDIT-338: enačbe z neznanko z indeksom", () => {
  for (const [t, prav] of [
    ["10=v₀+2*3", [4]],
    ["19=a₁+(4-1)*3", [10]],
    ["x_1+3=5", [2]],
    ["t_1/2=4", [8]],
    ["x_1^2-4=0", [-2, 2]],
    ["φ₀+1=3", [2]],
    ["x_{12}+1=3", [2]],
    ["a_n+1=3", [2]],
  ]) {
    const r = analyze(t, {});
    assert.equal(r.kind, "solve", t);
    assert.deepEqual(r.roots, prav, t);
  }
  // konstantna razlika ostane »ni rešitve«, istovetnost ostane istovetnost
  assert.equal(analyze("x_1/x_1=1", {}).all, true);
  // pregled #1703: odštevanje velikih števil na eni strani ni »ni konstanta«
  for (const t of [
    "x_1+1=x_1",
    "10^x+1=10^x",
    "x+1=x+2",
    "(10^x+5)-10^x=4",
    "(10^x_1+5)-10^x_1=4",
  ])
    assert.equal(analyze(t, {}).none, true, t);
});

test("AUDIT-338: neenačbe z neznanko z indeksom", () => {
  const iv = (t) =>
    JSON.stringify(analyze(t, {}).intervals.map((i) => [i.lo, i.hi]));
  assert.equal(iv("2*x_1<6"), JSON.stringify([[null, 3]]));
  assert.equal(iv("2*x_1>6"), JSON.stringify([[3, null]]));
});

test("AUDIT-338: Zvezek pravilen korak z indeksom označi kot pravilen", async () => {
  assert.equal(await presodiKorak("x_1+3=5", "x_1=2"), "prav");
  assert.equal(await presodiKorak("10=v₀+2*3", "v₀=4"), "prav");
  assert.equal(await presodiKorak("x_1+3=5", "x_1=3"), "narobe");
});

test("AUDIT-338: več rešitev z indeksom brez dvojnega indeksa (pregled #1703)", () => {
  for (const [t, del] of [
    ["x_1^2-4=0", "{x_1}_{1} = -2"],
    ["x_1^2=-1", "{x_1}_{1,2}"],
    ["v₀^2=9", "{v_0}_{2} = 3"],
  ]) {
    const tex = solutionTex(analyze(t, {}));
    assert.ok(tex.includes(del), `${t}: ${tex}`);
    assert.doesNotThrow(
      () => katex.renderToString(tex, { throwOnError: true }),
      t,
    );
  }
  // grško ime: odštevanje velikih števil ni »ni konstanta«
  assert.equal(analyze("10^(φ₀)+5-10^(φ₀)=4", {}).none, true);
});
