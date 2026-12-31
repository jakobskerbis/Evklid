// AUDIT-328 (ponovni pregled ChatGPT, #539 komentar 8035993260; j 24. 12. »Popravi vseh pet«): izključeno krajišče je
// veljalo kot rešitev neenačbe. exp(ln(x)) ≥ 0, exp(ln(x − 1)) ≥ 0 in (1/(x − 1))^(−1) ≥ 0: napačni zaprti interval je bil
// »Numerično« (lokalno) in »Preverjeno« (SymPy), pravilni odprti pa »Napačno«. Vzrok: SymPy ob branju okrajša exp(ln(x)) v
// x (op_ineq v server/cas/worker.py), lokalno pa je exp(ln(0)) = 0 v plavajoči vejici končno (truthAt v verify.js).
// Pravilo: nikoli »Preverjeno« ali »Numerično« za napačen odgovor; pravilen odgovor ne sme biti »Napačno«.
import test from "node:test";
import assert from "node:assert/strict";
import { verifyAiFull } from "../../server/scan.js";
import { casAvailable } from "../../server/cas.js";

const CAS = await casAvailable();
const nacini = [false, ...(CAS ? [true] : [])];
const iq = (value) => ({ kind: "inequality", variable: "x", value });
const POTRJENO = new Set(["verified", "numeric", "partial"]);

async function preveri(primeri) {
  for (const cas of nacini) {
    for (const [t, vrednost, pricakovano] of primeri) {
      const dobljeno = (await verifyAiFull(t, iq(vrednost), { cas })).status;
      const sporocilo = `${t} ${vrednost} cas=${cas}: ${dobljeno}`;
      if (pricakovano === "potrjeno") assert.ok(POTRJENO.has(dobljeno), sporocilo);
      else if (pricakovano === "ne potrdi") assert.ok(!POTRJENO.has(dobljeno), sporocilo);
      else if (pricakovano === "ni napačno") assert.notEqual(dobljeno, "wrong", sporocilo);
      else assert.equal(dobljeno, pricakovano, sporocilo);
    }
  }
}

test("AUDIT-328: krajišče zunaj definicijskega območja ni rešitev", async () => {
  await preveri([
    ["exp(ln(x)) >= 0", "[0, oo)", "wrong"],
    ["exp(ln(x)) >= 0", "(0, oo)", "potrjeno"],
    ["exp(ln(x-1)) >= 0", "[1, oo)", "wrong"],
    ["exp(ln(x-1)) >= 0", "(1, oo)", "potrjeno"],
    ["(1/(x-1))^(-1) >= 0", "[1, oo)", "wrong"],
    ["(1/(x-1))^(-1) >= 0", "(1, oo)", "potrjeno"],
    ["exp(ln(x)) <= 1", "(0, 1]", "potrjeno"],
    ["exp(ln(x)) <= 1", "[0, 1]", "wrong"],
    ["x^2/x >= 0", "[0, oo)", "wrong"],
    ["x^2/x >= 0", "(0, oo)", "potrjeno"],
    ["sqrt(x)^2 <= 4", "[0, 4]", "potrjeno"],
    ["sqrt(x)^2 <= 4", "(-oo, 4]", "wrong"],
    // x/x ≥ 1 velja povsod razen v 0
    ["x/x >= 1", "R", "ne potrdi"],
    ["x/x >= 1", "(-oo,0) U (0,oo)", "ni napačno"],
    ["x*(1/x) <= 1", "R", "ne potrdi"],
    // prekoračitev (e^x pri x > 709) ni točka zunaj območja: krajišče se presodi kot prej (pregled 2 in 3)
    ["(x-800)/(1+e^x) >= 0", "(800, oo)", "wrong"],
    ["(x-800)/(1+e^x) > 0", "[800, oo)", "wrong"],
    ["(x-30)*(1+1/e^(x^2)) >= 0", "(30, oo)", "wrong"],
    ["1/(1+e^x) < 1", "R", "potrjeno"],
    ["x/exp(1/x^2) >= 0", "[0, oo)", "wrong"],
    // brez pogojev se nič ne spremeni
    ["x^2 - 4 >= 0", "(-oo,-2] U [2,oo)", "verified"],
    ["1/x > 0", "(0, oo)", "potrjeno"],
  ]);
});

test("AUDIT-328: tangens z eno periodo ni celotna rešitev", async () => {
  await preveri([["tan(x) > 0", "(0, pi/2)", "ne potrdi"]]);
});
