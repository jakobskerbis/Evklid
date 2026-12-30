// AUDIT-323 ostanek (ChatGPT, komentar 8209694030 na #539): znanstveni kalkulator je odvod v točki še presojal s
// starim derivCheck (stalna toleranca 10⁻³): sprejel je majhen vogal in zavrnil gladko funkcijo z velikim odmikom ali
// tik ob robu. Zdaj presoja odvod-preverba.js (hitra stopnja + polna presoja iz grafa), reševalnik ostane hiter.
import { test } from "node:test";
import assert from "node:assert/strict";
import { evaluate } from "../../public/graph/scicore.js";
import { analyze } from "../../public/graph/scisolve.js";

const odvod = (s, env = {}) => {
  const r = evaluate(s, { comma: false, ...env });
  return r?.error ? r.error.code : r.value;
};

test("AUDIT-323: majhen vogal ni odvod, velik odmik in rob da odvod", () => {
  assert.equal(odvod("d/dx(abs(x)/2000; 0)"), "noDeriv");
  assert.equal(odvod("d/dx(0.0001*abs(x); 0)"), "noDeriv");
  assert.equal(odvod("d/dx(1000x+abs(x); 0)"), "noDeriv");
  // vogal drugje kot pri 0 in ob velikem odmiku (pregled: bližnjica »šum« ga je sprejela)
  assert.equal(odvod("d/dx(abs(x-1)/2000; 1)"), "noDeriv");
  assert.equal(odvod("d/dx(abs(x-1)+1000x; 1)"), "noDeriv");
  assert.equal(odvod("d/dx(abs(x)+10^6; 0)"), "noDeriv");
  assert.equal(odvod("d/dx(abs(x)/10+10^6; 0)"), "noDeriv");
  assert.equal(odvod("d/dx(x+10^12; 0)"), 1);
  assert.ok(Math.abs(odvod("d/dx(sqrt(x); 10^-10)") - 50000) < 1e-6);
  assert.equal(odvod("f'(0)", { funcs: { f: { param: "x", body: "abs(x)/2000" } } }), "noDeriv");
  assert.equal(odvod("f'(1)", { funcs: { f: { param: "x", body: "x+10^12" } } }), 1);
});

test("AUDIT-323: kar je bilo prav, ostane", () => {
  assert.equal(odvod("d/dx(x^2; 3)"), 6);
  assert.equal(odvod("d/dx(ln(x); 10^-6)"), 1000000);
  assert.equal(odvod("d/dx(x^3-3x; 1)"), 0);
  assert.equal(odvod("d/dx(x*abs(x); 10^-9)"), 2e-9);
  assert.equal(odvod("d/dx(round(x); 10^9)"), 0);
  assert.equal(odvod("d/dx(abs(x); 0)"), "noDeriv");
  assert.equal(odvod("d/dx(floor(x); 0)"), "noDeriv");
  assert.equal(odvod("d/dx(sqrt(x); 0)"), "noDeriv");
  assert.equal(odvod("d/dx(x^(1/3); 0)"), "noDeriv");
  assert.equal(odvod("d/dx(1/x; 0)"), "noDerivDomain");
  const r = evaluate("d/dx(abs(x-1)+x; 1)", { comma: false });
  assert.deepEqual([r.error.code, r.error.info.left, r.error.info.right], ["noDeriv", 0, 2]); // enostranska odvoda v sporočilu
});

test("AUDIT-323: reševalnik f'(x) = 0 ostane hiter (pregled #1709: prej ~110 vrednosti f na vzorec)", () => {
  const t0 = performance.now();
  const r = analyze("f'(x)=0", { comma: false, funcs: { f: { param: "x", body: "x^3-3x" } } });
  assert.deepEqual(r.roots, [-1, 1]);
  assert.ok(performance.now() - t0 < 3000, "reševalnik prepočasen");
});
