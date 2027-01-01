// AUDIT-404: racionalna neenačba z dotikalno (dvojno) ničlo; AUDIT-418: eksponentna enačba, katere strani na repu
// padeta v 0 (podkoračitev). Obe v lokalnem preverjanju skenerja brez SymPy (public/scan/verify.js).
import test from "node:test";
import assert from "node:assert/strict";
import { verifyAi } from "../../public/scan/verify.js";

const neenacba = (t, value) => verifyAi(t, { kind: "inequality", variable: "x", value });
const enacba = (t, solutions) => verifyAi(t, { kind: "equation", variable: "x", solutions });
const potrjeno = (r) => r.status === "verified" || r.status === "numeric";

test("AUDIT-404: osamljena rešitev ali izločena točka v racionalni neenačbi", () => {
  // ≤: 5 je rešitev (števec 0), < : 5 ni rešitev
  assert.equal(neenacba("(x^2-10*x+25)/(x-2)<=0", "(-inf,2)").status, "wrong");
  assert.ok(potrjeno(neenacba("(x^2-10*x+25)/(x-2)<=0", "(-inf,2) ∪ {5}")));
  assert.ok(potrjeno(neenacba("(x^2-10*x+25)/(x-2)<0", "(-inf,2)")));
  assert.equal(neenacba("(x^2-10*x+25)/(x-2)<0", "(-inf,2) ∪ {5}").status, "wrong");
  // dotik z druge strani: −(x − 3)²/(x² + 1) < 0 velja povsod razen v 3
  assert.equal(neenacba("-(x-3)^2/(x^2+1)<0", "R").status, "wrong");
  assert.ok(potrjeno(neenacba("-(x-3)^2/(x^2+1)<0", "(-inf,3) ∪ (3,inf)")));
  // iracionalen dotik (±√2): brez točne vrednosti ne sodimo, a nikoli ne potrdimo manjkajoče izločitve
  assert.ok(!potrjeno(neenacba("(x^2-2)^2/(x-5)<0", "(-inf,5)")));
  assert.ok(potrjeno(neenacba("(x^2-2)^2/(x-5)<=0", "(-inf,5)")));
});

test("AUDIT-418: podkoračitev na repu ni ničla eksponentne enačbe", () => {
  assert.ok(potrjeno(enacba("5^(x+1)=25^(x+2)", ["-3"])));
  assert.equal(enacba("5^(x+1)=25^(x+2)", ["-4"]).status, "wrong");
  assert.ok(potrjeno(enacba("2^x=4^(x-1)", ["2"])));
  assert.ok(potrjeno(enacba("3^(2*x)=27^(x+1)", ["-3"])));
  // prava ničla, kjer sta obe strani 0, ostane: x² = x³ ima ničli 0 in 1
  assert.equal(enacba("x^2=x^3", ["1"]).status, "wrong");
  assert.ok(potrjeno(enacba("x^2=x^3", ["0", "1"])));
});
