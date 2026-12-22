// AUDIT-181 (j, generalna vaja 9. 12.): vpisana naloga »C(10,3)« je dobila cilj »odvod po C«, AI je odvajal konstanto
// (0) in preverjanje odvoda je to potrdilo kot »Preverjeno«. Pravilno: kombinacija = 120, odvod brez neznank ne sme
// biti nikoli »Preverjeno«.
import test from "node:test";
import assert from "node:assert/strict";
import { analyze, solve, kombinatorika } from "../../public/scan/solvecore.js";
import { verifyAiFull } from "../../server/scan.js";

test("AUDIT-181: C(n,k) in V(n,k) sama sta račun (izračunaj), ne odvod po C ali V", () => {
  for (const t of ["C(10,3)", "C(10, 3)", "V(5,2)", "2*C(5,2)"]) {
    const info = analyze(t);
    assert.equal(info.type, "arith", t);
    assert.deepEqual(info.goals, ["evaluate"], t);
    assert.notEqual(solve(t).goal, "derivative", t);
  }
  assert.equal(analyze("C(10,3)*x=240").type, "equation");
  assert.equal(analyze("C(10,3)*x=240").v, "x");
});

test("AUDIT-181: brez celih števil ali s C kot neznanko ostane, kot je bilo", () => {
  assert.equal(analyze("C(x)").type, "expr");
  assert.equal(analyze("x^2+C").type, "expr");
  assert.equal(analyze("C(10,3)+C").type, "func"); // C je tudi neznanka: ne prepišemo
});

test("AUDIT-181: odvod naloge brez neznank ni nikoli »Preverjeno«", async () => {
  const r = await verifyAiFull("C(10,3)", { kind: "derivative", value: "0" }, { cas: false });
  assert.notEqual(r.status, "verified");
  assert.notEqual(r.status, "wrong");
  assert.notEqual((await verifyAiFull("5", { kind: "derivative", value: "0" }, { cas: false })).status, "verified");
  // odvod z neznanko ostane preverljiv
  assert.notEqual((await verifyAiFull("x^2", { kind: "derivative", value: "2x" }, { cas: false })).status, "wrong");
  // pravilna kombinacija ni »Napačno« (AUDIT-091)
  assert.notEqual((await verifyAiFull("C(10,3)", { kind: "arith", value: "120" }, { cas: false })).status, "wrong");
});

test("AUDIT-181: slovenski zapis C_n^k in V_n^k (neodvisni pregled 9. 12.)", async () => {
  for (const t of ["C_{10}^{3}", "C_10^3", "V_5^2", "C_{10}^{3}+1"]) assert.equal(analyze(t).type, "arith", t);
  // z drugimi črkami ali n < k ostane, kot je bilo (prostornina V_1 v fiziki)
  assert.notEqual(analyze("p*V_1^2").type, "arith");
  assert.equal(analyze("V_1^2=4").type, "equation");
  assert.equal(kombinatorika("C_10^3.5"), "C_10^3.5"); // decimalni zgornji indeks ni kombinacija
  assert.notEqual((await verifyAiFull("C_{10}^{3}", { kind: "arith", value: "120" }, { cas: false })).status, "wrong");
  assert.equal((await verifyAiFull("C_{10}^{3}", { kind: "arith", value: "100" }, { cas: false })).status, "wrong");
  assert.notEqual((await verifyAiFull("C_{10}^{3}", { kind: "derivative", value: "0" }, { cas: false })).status, "verified");
});
