// Predolg odgovor: ni poskus in se razčleni hitro; branje števila z enoto ostane enako.
import test from "node:test";
import assert from "node:assert/strict";
import * as MATH from "../../public/graph/math.js";
import { num } from "../../server/live-check.js";
import { value } from "../../server/sodba-koraka.js";
import { checkAnswer, parseNumberWithUnit } from "../../server/practice/check.js";

const ms = (f) => {
  const t = performance.now();
  f();
  return performance.now() - t;
};

test("branje števila z enoto je hitro tudi pri zelo dolgem vnosu", () => {
  for (const v of ["+" + "\t".repeat(90000) + "a\nb", "1" + " ".repeat(90000) + "a\nb", "1 000".repeat(18000), "1".repeat(90000) + "\nb"]) {
    assert.ok(ms(() => parseNumberWithUnit(v)) < 500, JSON.stringify(v.slice(0, 8)));
  }
});

test("odgovor, daljši od 300 znakov, je zapis za popravek, ne napačen poskus", () => {
  for (const answer of [{ type: "number", value: 5 }, { type: "fraction", num: 1, den: 2, value: 0.5 }, { type: "coefficients", values: [1, 2] }]) {
    for (const v of ["+" + "\t".repeat(20000) + "a\nb", "5" + " cm".repeat(100), "(".repeat(20000)]) {
      let r;
      assert.ok(ms(() => (r = checkAnswer(answer, v, { convert: true, text: "Koliko?" }))) < 500);
      assert.equal(r.kind, "format");
      assert.equal(r.code, "chk.number");
    }
  }
  assert.equal(checkAnswer({ type: "number", value: 5 }, "5" + " ".repeat(295)).kind, "correct");
});

test("branje števila z enoto: presledki, ločila in prelom vrstice", () => {
  const p = (v, o) => parseNumberWithUnit(v, o);
  assert.deepEqual(p(" + 5\ncm "), { value: 5, decimals: 0, unit: "cm" });
  assert.deepEqual(p("1.200,5  m²"), { value: 1200.5, decimals: 1, unit: "m²" });
  assert.deepEqual(p("−0.120 s", { dot: true }), { value: -0.12, decimals: 3, unit: "s" });
  assert.deepEqual(p("1.1484"), { value: 1.1484, decimals: 4, unit: "" });
  assert.deepEqual(p(",5km"), { value: 0.5, decimals: 1, unit: "km" });
  for (const v of ["5 a\nb", "cm", "+", "\n"]) assert.equal(p(v), null, JSON.stringify(v));
});

test("zapis namesto števila: gnezdene vsote, vrsta minusov in gnezdene funkcije se presodijo hitro", () => {
  const vsota = "sum(sum(1;n;1;99999);n;1;99999)";
  const minusi = "−".repeat(60);
  const opts = { convert: true, math: MATH };
  for (const [answer, v, text] of [
    [{ type: "number", value: 5 }, vsota],
    [{ type: "number", value: 5 }, "∑_(n=1)^(99999) ∑_(m=1)^(99999) 1"],
    [{ type: "number", value: 5 }, "nCr(3;".repeat(40) + "3" + ")".repeat(40)],
    [{ type: "number", value: 5 }, "nPr(1;".repeat(40) + "1" + ")".repeat(40)],
    [{ type: "number", value: 5 }, `${minusi}5`],
    [{ type: "number", value: 6 }, `y=${minusi}9x+6`, "Premica ima enačbo $y = kx + n$. Vpiši $n$."],
    [{ type: "number", value: 7, form: { expr: "5*sqrt(n)", vals: { n: 7 }, ask: "n" } }, `5√(${minusi}7)`],
  ]) {
    let r;
    const t = ms(() => (r = checkAnswer(answer, v, { ...opts, text: text || "Koliko?" })));
    assert.ok(t < 500, `${v.slice(0, 20)}: ${Math.round(t)} ms`);
    assert.ok(r.kind);
  }
  assert.equal(checkAnswer({ type: "number", value: 5 }, vsota, { ...opts, text: "Koliko?" }).kind, "format");
  assert.equal(checkAnswer({ type: "number", value: 10 }, "nCr(5; 2)", { ...opts, text: "Koliko?" }).kind, checkAnswer({ type: "number", value: 10 }, "2 + 8", { ...opts, text: "Koliko?" }).kind);
});

test("vsote, produkta in integrala sodba koraka in preverjanje odgovora ne računata", () => {
  for (const v of ["∑_(α=1)^(3) 2", "∏_(α=1)^(3) 2", "∫_(0)^(1) 2 dx"]) assert.deepEqual([value(v), num(v)], [null, null], v);
  assert.deepEqual([value("3 · 2"), num("3 · 2")], [6, 6]);
});
