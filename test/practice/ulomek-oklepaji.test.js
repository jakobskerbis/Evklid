// AUDIT-134 (P1 pilot): tipka a/b Evklidove tipkovnice vpiše ulomek kot »(5)/(12)«; Vadnica ga je zavrnila (chk.fraction),
// tipke »/« pa na tipkovnici ni, zato pravilnega ulomka ni bilo mogoče oddati.
import test from "node:test";
import assert from "node:assert/strict";
import { checkAnswer } from "../../server/practice/check.js";
import * as MATH from "../../public/graph/math.js";

const sodba = (ans, vnos) => {
  const r = checkAnswer(ans, vnos, { math: MATH });
  return r.kind === "wrong" ? "wrong" : r.code ? `${r.kind}:${r.code}` : r.kind;
};
const U = (num, den) => ({ type: "fraction", num, den });

test("AUDIT-134: ulomek z oklepaji okoli celih števil je ulomek", () => {
  assert.equal(sodba(U(5, 12), "(5)/(12)"), "correct");
  assert.equal(sodba(U(-5, 12), "(-5)/(12)"), "correct");
  assert.equal(sodba(U(-5, 12), "-(5)/(12)"), "correct");
  assert.equal(sodba(U(5, 4), "(5) : (4)"), "correct");
  assert.equal(sodba(U(5, 12), "(10)/(24)"), "simplify:chk.simplify");
  assert.equal(sodba(U(5, 12), "(5)/(13)"), "wrong");
  // brez oklepajev kot prej
  assert.equal(sodba(U(5, 12), "5/12"), "correct");
  assert.equal(sodba(U(5, 12), "5÷12"), "correct");
});

test("AUDIT-134: potenca pri številskem odgovoru je »izračunaj do konca« (ne porabi poskusa)", () => {
  assert.equal(sodba({ type: "number", value: 9 }, "3²"), "format:chk.calcFully");
  assert.equal(sodba({ type: "number", value: 1024 }, "2^(10)"), "format:chk.calcFully");
});

test("AUDIT-134: oklepaj ob števki je množenje, ne del števila", () => {
  // »2(3)/4« je 6/4, ne 23/4; »(2)(3)/(6)« je 1
  assert.notEqual(sodba(U(23, 4), "2(3)/4"), "correct");
  assert.notEqual(sodba(U(23, 6), "(2)(3)/(6)"), "correct");
});
