// AUDIT-455: 1 cal je v kalkulatorju 4,184 J; zDrugoKalorijo izračuna z 4,1868 J in nato vrne 4,184 J.
import test from "node:test";
import assert from "node:assert/strict";
import { parseUnit, zDrugoKalorijo } from "../../public/graph/enote.js";
import { analyze } from "../../public/graph/scisolve.js";

test("AUDIT-455: druga kalorija le znotraj zDrugoKalorijo", () => {
  assert.equal(parseUnit("kcal").f, 4184);
  assert.equal(zDrugoKalorijo(() => parseUnit("kcal").f), 4186.8);
  assert.equal(zDrugoKalorijo(() => analyze("1⟦cal⟧→⟦J⟧", { comma: true }).value), 4.1868);
  assert.equal(parseUnit("kcal").f, 4184);
  assert.equal(parseUnit("cal/g").f, 4184);
  assert.equal(analyze("1⟦cal⟧→⟦J⟧", { comma: true }).value, 4.184);
  // tudi ob napaki v fn
  assert.throws(() => zDrugoKalorijo(() => { parseUnit("cal"); throw new Error("x"); }));
  assert.equal(parseUnit("cal").f, 4.184);
});
