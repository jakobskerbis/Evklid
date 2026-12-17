// AUDIT-240 (P1, nit »Odpravi matematične napake in uskladi jedro«, 17. 12. 2026): v klepetu z nalogo v prvem sporočilu
// in rešitvijo v drugem je stepVerdict potrdil x = 0 za 1/x = 10¹² in x = 1 za 1/(x − 1) = 10¹². Vrednost je pol (F tam
// ni definirana), verifyAi jo točno zavrne (zunajObmocja), nearSolver pa jo je s toleranco 1e-9 štel za zaokrožitev
// rešitve 10⁻¹² oz. 1 + 10⁻¹². Pol ni zaokrožitev.
import test from "node:test";
import assert from "node:assert/strict";
import { presolve, claimNote } from "../../server/live-check.js";
import { stepVerdict } from "../../server/sodba-koraka.js";

function sodi(users, text) {
  const pre = presolve(users[0], { first: true, narrow: false });
  const v = stepVerdict(text, { pre, prevTutor: "Kaj dobiš?", seen: users.join("\n"), turns: users.length * 2 });
  return v ? (v.wrong ? "napačno" : v.partial ? "nepopolno" : "pravilno") : null;
}

test("AUDIT-240: vrednost na polu ni »pravilno« (ne velja za zaokrožitev rešitve)", () => {
  for (const [naloga, odg] of [
    ["Reši enačbo 1/x = 10^12.", "Dobil sem x = 0."],
    ["Reši enačbo 1/(x-1) = 10^12.", "Dobil sem x = 1."],
  ]) {
    assert.notEqual(sodi([naloga, odg], odg), "pravilno", `${naloga} ${odg}`);
    const pre = presolve(naloga, { first: true, narrow: false });
    if (pre) assert.notEqual(claimNote(odg, pre)?.right, true, `${naloga} ${odg} (claimNote)`);
  }
  // prava rešitev in zaokrožitev, ki ni pol, ostaneta
  assert.notEqual(sodi(["Reši enačbo 1/x = 10^12.", "x = 10^(-12)"], "x = 10^(-12)"), "napačno");
  assert.notEqual(sodi(["Reši enačbo x^2 = 2.", "x = 1,41 ali x = -1,41"], "x = 1,41 ali x = -1,41"), "napačno");
});
