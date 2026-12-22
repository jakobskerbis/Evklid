// AUDIT-133: brez SymPy je »ceiling(2.1)« (zapis SymPy) dal lažni »Napačno«, ker math.js ni poznal imena ceiling.
import test from "node:test";
import assert from "node:assert/strict";
import { parse, compile, toTex } from "../../public/graph/math.js";
import { verifyAiFull } from "../../server/scan.js";

const v = (t) => compile(parse(t))({});

test("AUDIT-133: ceiling je sopomenka za ceil", () => {
  assert.equal(v("ceiling(2.1)"), 3);
  assert.equal(v("ceiling(-2.5)"), -2);
  assert.equal(v("2ceiling(1.2)"), 4);
  assert.equal(toTex(parse("ceiling(x)")), toTex(parse("ceil(x)")));
});

test("AUDIT-133: skener brez SymPy pri ceiling ne da lažnega »Napačno«", async () => {
  assert.notEqual((await verifyAiFull("ceiling(2.1)", { kind: "arith", value: "3" }, { cas: false })).status, "wrong");
  assert.equal((await verifyAiFull("ceiling(2.1)", { kind: "arith", value: "2" }, { cas: false })).status, "wrong");
});
