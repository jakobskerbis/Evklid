// AUDIT-154: tek-diofant-ss, raven 3, veja x² − y² = N. Za vsak dovoljen N (30–600, N mod 4 ≠ 2)
// mora biti odgovor enak številu parov naravnih števil, preštetih z grobo silo, rešitev pa mora
// našteti natanko te pare. Prej je zanka »y² < N« izpustila rešitev z največjim y.
import test from "node:test";
import assert from "node:assert/strict";
import { TEK_MAT_SS } from "../../server/practice/generators/tek-mat-ss.js";
import { generateTask } from "../../server/practice/index.js";

const gen = TEK_MAT_SS.find((g) => g.id === "tek-diofant-ss");

// Nadomestni žreb: izbere vejo x² − y² = N (next() < 0.5) in vrne podani N.
const fiksenN = (N) => ({
  next: () => 0,
  int: (a, b) => {
    assert.ok(a <= N && N <= b, `N = ${N} zunaj [${a}, ${b}]`);
    return N;
  },
  pick: () => assert.fail("veja x² − y² = N ne žreba s pick"),
});

// Groba sila, neodvisna od generatorja: vsi pari naravnih (x, y) z x² − y² = N.
// x² − y² ≥ x² − (x − 1)² = 2x − 1, zato je x ≤ (N + 1)/2.
function grobaSila(N) {
  const pari = [];
  for (let x = 1; 2 * x - 1 <= N; x++) for (let y = 1; y < x; y++) if (x * x - y * y === N) pari.push(`(${x}, ${y})`);
  return pari;
}

const DOVOLJENI = [];
for (let N = 30; N <= 600; N++) if (N % 4 !== 2) DOVOLJENI.push(N);

test("x² − y² = N: odgovor in naštete rešitve se ujemajo z grobo silo za vsak dovoljen N", () => {
  assert.equal(DOVOLJENI.length, 428);
  for (const N of DOVOLJENI) {
    const t = gen.gen(3, fiksenN(N));
    const pari = grobaSila(N);
    assert.ok(pari.length > 0, `N = ${N} nima rešitve`);
    assert.ok(t, `N = ${N}: generator ni vrnil naloge`);
    assert.ok(t.text.includes(`x^2 - y^2 = ${N}$`), `N = ${N}: besedilo`);
    assert.equal(t.answer.value, pari.length, `N = ${N}: odgovor`);
    assert.ok(t.solution.endsWith(`Rešitve: ${pari.join(", ")}. Skupaj $${pari.length}$.`), `N = ${N}: rešitev ${t.solution}`);
  }
});

test("x² − y² = N: N = 45 ima tri rešitve (23, 22), (9, 6), (7, 2)", () => {
  const t = gen.gen(3, fiksenN(45));
  assert.equal(t.answer.value, 3);
  assert.match(t.solution, /\(7, 2\), \(9, 6\), \(23, 22\)/);
});

test("tek-diofant-ss raven 3 pri fiksnih semenih vedno ustvari nalogo s pravilnim odgovorom", () => {
  for (let seed = 0; seed < 3000; seed++) {
    const t = generateTask("MAT-TEK-SS/diofantske-enacbe", 3, seed, "sl", null, "tek-diofant-ss");
    const m = t.text.match(/x\^2 - y\^2 = (\d+)\$/);
    if (m) assert.equal(t.answer.value, grobaSila(Number(m[1])).length, `seme ${seed}`);
  }
});
