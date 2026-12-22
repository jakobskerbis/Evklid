// AUDIT-186 (P2, nit »Dvigni celoten Evklid na 9,5«, I-05, 10. 12. 2026): pika za tisočice pred decimalno vejico v
// zapisu LaTeX (»1.234{,}5«) je bila »1.234.5« in računa koda ni preverila, zato napačnega »1.234{,}5 · 3 = 3500«
// (prav 3703,5) ni popravila. Zdaj se tak zapis bere kot 1234,5; »1.234« brez vejice ostane nejasen (brez sodbe).
import test from "node:test";
import assert from "node:assert/strict";
import { checkArithmetic } from "../../server/lesson-math.js";
import { codeFindings, presolve, solverValues } from "../../server/live-check.js";
import { valueTex } from "../../server/preverjanje/besedilo-trditev.js";

test("AUDIT-186: račun s piko za tisočice in decimalno vejico", () => {
  for (const a of ["Izračunajmo: $1.234{,}5 \\cdot 3 = 3500$.", "Izračunajmo: $1.234,5 \\cdot 3 = 3500$."]) {
    const f = codeFindings(a);
    assert.match(f.issue || "", /3703,5 ≠ 3500/, a);
  }
  assert.equal(codeFindings("Izračunajmo: $1.234{,}5 \\cdot 3 = 3703{,}5$.").issue, null);
  assert.deepEqual(checkArithmetic("$12.345.678{,}9 + 0{,}1 = 12345679$").mismatches, []);
  assert.deepEqual(checkArithmetic("$2{,}5 \\cdot 3 = 7{,}5$").mismatches, []);
  // pika brez decimalne vejice ostane nejasna (tisočice ali decimalke): brez ugotovitve
  assert.equal(codeFindings("Izračunajmo: $1.234 \\cdot 3 = 3702$.").issue, null);
});

test("AUDIT-186: vrednost neznanke s piko za tisočice", () => {
  assert.deepEqual(solverValues("x = 1.234{,}5"), [{ v: "x", x: 1234.5 }]);
  const q = "Reši enačbo 2x = 2469.";
  const pre = presolve(q, { first: true });
  const f = codeFindings("Rešitev je $x = 1.240{,}5$.", pre, q);
  assert.match(f.issue || "", /correct solution/);
  // opomba ne kaže »1,240,5« (pregled)
  assert.doesNotMatch(JSON.stringify(f.fact || {}), /1\{,\}240/);
  assert.equal(valueTex("1.240{,}5"), "1.240{,}5");
  assert.equal(valueTex("1.240,5"), "1.240{,}5");
  assert.equal(valueTex("2.5"), "2{,}5");
  assert.equal(codeFindings("Rešitev je $x = 1.234{,}5$.", pre, q).issue, null);
});
