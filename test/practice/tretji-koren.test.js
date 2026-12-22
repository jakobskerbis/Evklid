// AUDIT-117: pravilni koraki s tretjim in četrtim korenom (»∛729 = 9«) so dobili WRONG, ker ∛ in ∜ nista bila v naboru
// znakov računa: koda je videla le »729 = 9«. Znaka sta na tipkovnici, zato ju učenci pišejo.
import test from "node:test";
import assert from "node:assert/strict";
import { arithmeticErrors, stepVerdict } from "../../server/sodba-koraka.js";

test("AUDIT-117: pravilni koraki s ∛ in ∜ niso napačni, napačni pa so", () => {
  for (const s of ["∛729 = 9", "∛8 = 2", "∜81 = 3", "∛(-8) = -2", "2∛8 = 4", "Torej ∛27 = 3."]) {
    assert.deepEqual(arithmeticErrors(s), [], s);
    assert.notEqual(stepVerdict(s, {})?.wrong, true, s);
  }
  assert.deepEqual(arithmeticErrors("∛729 = 8"), ["the student's calculation $∛729 = 8$ is wrong: $∛729 = 9$"]);
  assert.equal(stepVerdict("∜81 = 9", {})?.wrong, true);
});
