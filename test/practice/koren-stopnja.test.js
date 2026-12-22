// AUDIT-167 (nit Zvezek, »Kopiraj kot LaTeX«, 4. 12. 2026): »sqrt[3](27)« se je prebralo kot √([3] · 27) in tiho dalo 9
// namesto 3, »√[3](27)« pa √[3] · 27 ≈ 46,77. Stopnja korena v oglatem oklepaju (zapis LaTeX \sqrt[n]{x}) je zdaj
// n-ti koren; brez argumenta za »]« (»√[4]«) ostane oklepaj vrednost pod korenom kot prej.
import test from "node:test";
import assert from "node:assert/strict";
import { analyze } from "../../public/graph/scisolve.js";
import { parse, compile } from "../../public/graph/math.js";

const env = { vars: {}, funcs: {}, ans: 0, angle: "rad", comma: true };
const val = (t) => analyze(t, env);

test("AUDIT-167: sqrt[n](x) in √[n](x) sta n-ti koren", () => {
  for (const [t, v, tex] of [
    ["sqrt[3](27)", 3, "\\sqrt[3]{27}"],
    ["√[3](27)", 3, "\\sqrt[3]{27}"],
    ["√[4]{16}", 2, "\\sqrt[4]{16}"],
    ["sqrt[3]{-8}", -2, "\\sqrt[3]{-8}"],
    ["√[3]27", 3, "\\sqrt[3]{27}"],
    ["2sqrt[3](8)", 4, "2\\sqrt[3]{8}"],
    ["sqrt[2+1](27)", 3, "\\sqrt[2+1]{27}"],
  ]) {
    const r = val(t);
    assert.equal(r.kind, "value", t);
    assert.ok(Math.abs(r.value - v) < 1e-12, `${t}: ${r.value}`);
    assert.equal(r.tex, tex, t);
  }
  assert.ok(Math.abs(val("sqrt[3](8)^2").value - 4) < 1e-12);
  assert.deepEqual(val("√[3](x)=2").solutions ?? val("√[3](x)=2").roots, [8]);
  // isto v risanju grafa (parse + evaluate)
  assert.ok(Math.abs(compile(parse("sqrt[3](x)"))({ x: -27 }) + 3) < 1e-12);
});

test("AUDIT-167: brez argumenta za ] je oklepaj pod korenom (kot prej), √ in ∛ nespremenjena", () => {
  assert.equal(val("√[4]").value, 2);
  assert.equal(val("√[4]·2").value, 4);
  assert.equal(val("sqrt(9)").value, 3);
  assert.equal(val("√9").value, 3);
  assert.equal(val("∛(27)").value, 3);
  assert.equal(val("root(27;3)").value, 3);
});

test("AUDIT-167: gnezdeni oglati oklepaji za korenom se preberejo v linearnem času (pregled)", () => {
  const t0 = performance.now();
  for (const n of [22, 60]) {
    try {
      parse("√[".repeat(n) + "4" + "]".repeat(n));
      parse("sqrt[".repeat(n) + "4" + "]".repeat(n));
    } catch {}
  }
  assert.ok(performance.now() - t0 < 500, `${Math.round(performance.now() - t0)} ms`);
  assert.ok(Math.abs(compile(parse("√[3](√[3](512))"))({}) - 2) < 1e-12);
});
