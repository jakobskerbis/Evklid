// AUDIT-266 (kot med vektorjema: NaN pri vzporednih vektorjih) in AUDIT-267 (popust: rešitev je
// zaokrožila popust na cente, Vadnica pa zahteva točno ceno, zaokroženo enkrat; j 22. 12. 2026:
// zaokroži samo končno ceno).
import { test } from "node:test";
import assert from "node:assert/strict";
import { generateTask } from "../../server/practice/index.js";
import { checkAnswer } from "../../server/practice/check.js";

const zadnjaCena = (sol) => sol.split("\n").pop().match(/(?:=|\\approx) ([\d{},]+)\\ \\text\{€\}\$$/)[1].replace("{,}", ",");

test("AUDIT-267: rešitev popusta ne zaokroži vmes in se ujema z Vadnico", () => {
  let n = 0;
  for (let seed = 1; seed <= 3000; seed++)
    for (const lvl of [2, 3]) {
      const t = generateTask("MAT-OS-7/odstotni-racun", lvl, seed, "sl");
      if (!/popusta/.test(t.text)) continue;
      n++;
      const v = zadnjaCena(t.solution);
      assert.equal(checkAnswer(t.answer, `${v} €`).kind, "correct", `raven ${lvl}, seme ${seed}: ${t.solution}`);
    }
  assert.ok(n > 500, `premalo nalog s popustom: ${n}`);
});

test("AUDIT-267: 58,50 € s 5 % popusta je 55,58 € (popust 2,925 € ni zaokrožen na 2,93 €)", () => {
  const t = generateTask("MAT-OS-7/odstotni-racun", 2, 49, "sl");
  assert.match(t.text, /\$58\{,\}5\$ €.*\$5\\ \\%\$ popusta/);
  assert.match(t.solution, /= 2\{,\}925\\ \\text\{€\}/);
  assert.equal(zadnjaCena(t.solution), "55,58");
  assert.equal(checkAnswer(t.answer, "55,58 €").kind, "correct");
});

test("AUDIT-266: kot med vzporednima ali nasprotnima vektorjema ni NaN", () => {
  for (let seed = 1; seed <= 20000; seed++) {
    const t = generateTask("UNI-ULFKKT-MAT/vektorji", 2, seed, "sl");
    assert.ok(Number.isFinite(t.answer.value), `seme ${seed}: ${t.text}`);
    assert.doesNotMatch(t.solution, /NaN/);
  }
  const t = generateTask("UNI-ULFKKT-MAT/vektorji", 2, 11922265, "sl");
  assert.equal(t.answer.value, 180);
  assert.equal(checkAnswer(t.answer, "180°").kind, "correct");
});
