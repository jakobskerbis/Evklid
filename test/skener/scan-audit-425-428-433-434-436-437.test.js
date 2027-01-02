// Najdbe revizije 2. 1. 2027 v skenerju: AUDIT-425 (mešano število v odgovoru), AUDIT-428 (D in v treh števil s SymPy),
// AUDIT-433 in 434 (prenos odvoda na graf), AUDIT-436 (nedoločeni integral brez SymPy), AUDIT-437 (frac z ≈).
import test from "node:test";
import assert from "node:assert/strict";
import { verifyAiFull } from "../../server/scan.js";
import { casAvailable } from "../../server/cas.js";
import { verifyAi } from "../../public/scan/verify.js";
import { solve } from "../../public/scan/solvecore.js";
import { solve as resi } from "../../public/scan/resi.js";

const CAS = await casAvailable();
const nacini = CAS ? [false, true] : [false];

test("AUDIT-425: mešano število v odgovoru modela je vsota, ne zmnožek", async () => {
  for (const cas of nacini) {
    const racun = async (t, value) => (await verifyAiFull(t, { kind: "arith", value }, { cas })).status;
    assert.notEqual(await racun("Izračunaj 2 + 1/2", "2 1/2"), "wrong", `cas=${cas}`);
    assert.equal(await racun("Izračunaj 2 + 1/2", "2 1/4"), "wrong", `cas=${cas}`);
    assert.notEqual(await racun("Izračunaj 2 + 1/2", "2\\frac{1}{2}"), "wrong", `cas=${cas}`);
    assert.equal(await racun("Izračunaj 1/4 + 1/4", "2 1/4"), "wrong", `cas=${cas}`); // prej 2·1/4 = 1/2 »Preverjeno«
    const enacba = async (s) => (await verifyAiFull("Reši 2x = 5", { kind: "equation", variable: "x", solutions: [s] }, { cas })).status;
    assert.notEqual(await enacba("2 1/2"), "wrong", `cas=${cas}`);
    assert.equal(await enacba("2 1/4"), "wrong", `cas=${cas}`);
    // mešano število pred vejico v intervalu (pregled)
    const neenacba = async (t) => (await verifyAiFull(t, { kind: "inequality", variable: "x", value: "(1 1/2, \\infty)" }, { cas })).status;
    assert.equal(await neenacba("Reši 2x > 1"), "wrong", `cas=${cas}`);
    assert.notEqual(await neenacba("Reši 2x > 3"), "wrong", `cas=${cas}`);
  }
});

test("AUDIT-428: gcd in lcm treh števil s SymPy", { skip: !CAS && "SymPy ni na voljo" }, async () => {
  const st = async (t, value) => (await verifyAiFull(t, { kind: "arith", value }, { cas: true })).status;
  assert.equal(await st("gcd(12,18,5)", "1"), "verified");
  assert.equal(await st("gcd(12,18,5)", "6"), "wrong");
  assert.equal(await st("lcm(4,6,10)", "60"), "verified");
  assert.equal(await st("lcm(4,6,10)", "12"), "wrong");
  assert.equal(await st("gcd(12,18)", "6"), "verified");
  assert.equal(await st("gcd(12,18,24,30)", "6"), "verified");
});

test("AUDIT-433 in AUDIT-434: prenos odvoda na graf ohrani imena funkcij", () => {
  const graf = (t) => solve(t, {}).graph?.exprs;
  assert.deepEqual(graf("d/dt(sqrt(t))"), ["f(x)=sqrt(x)", "y=((1)/(2sqrt(x)))"]);
  assert.deepEqual(graf("d/ds(sin(s))"), ["f(x)=sin(x)", "y=cos(x)"]);
  assert.deepEqual(graf("d/dc(cos(c))"), ["f(x)=cos(x)", "y=-sin(x)"]);
  assert.equal(graf("d/dt(t*cos(t))")[0], "f(x)=xcos(x)");
  for (const fn of ["arctan", "arcsin", "arccos", "arccot"]) assert.equal(graf(`d/dx(${fn}(x))`)[0], `f(x)=${fn}(x)`, fn);
  assert.equal(graf("d/dt(arctan(t))")[0], "f(x)=arctan(x)");
});

test("AUDIT-436: nedoločeni integral brez SymPy ni odvisen od velikosti", () => {
  const st = (t, value) => verifyAi(t, { kind: "integral", value }).status;
  assert.equal(st("∫ 10^-9*x dx", "0 + C"), "wrong");
  assert.equal(st("∫ 10^-9*x dx", "10^-9*x^2 + C"), "wrong");
  assert.notEqual(st("∫ 10^-9*x dx", "10^-9*x^2/2 + C"), "wrong");
  assert.notEqual(st("∫ x dx", "x^2/2 + 10^7 + C"), "wrong");
  assert.equal(st("∫ x dx", "x^2 + 10^7 + C"), "wrong");
  // konstanta 10¹² in več pogoltne razliko: brez sodbe, nikoli potrjeno (pregled)
  for (const [t, v] of [["∫ sin(x) dx", "2*(-cos(x)) + 10^12 + C"], ["∫ x dx", "x^3 + 10^15 + C"]]) assert.ok(!["verified", "numeric"].includes(st(t, v)), v);
  assert.notEqual(st("∫ x dx", "x^2/2 + 10^15 + C"), "wrong");
  // odseki z zanemarljivim integrandom ne smejo pustiti potrditve le na preostalih (drugi pregled)
  assert.ok(!["verified", "numeric"].includes(st("∫ e^(-100x) dx", "-e^(-100x)/100 + x + C")));
  assert.notEqual(st("∫ sin(x) dx", "-cos(x) + C"), "wrong");
  assert.equal(st("∫ sin(x) dx", "cos(x) + C"), "wrong");
});

test("AUDIT-437: frac(0.99999999999) ni »= 1«", () => {
  assert.equal(resi("frac(0.99999999999)", {}).answer.tex, "\\approx 1");
  assert.equal(resi("frac(2.5)", {}).answer.tex, "0{,}5");
  assert.equal(resi("0.12345+0.00005", {}).answer.tex, "0{,}1235");
});
