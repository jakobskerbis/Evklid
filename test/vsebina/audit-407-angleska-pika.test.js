// AUDIT-407: v angleški lekciji je »10.000« deset (decimalna pika), »10,000« pa deset tisoč; v slovenski je obratno.
import test from "node:test";
import assert from "node:assert/strict";
import { checkNumber, vnosAngleski } from "../../public/preveri-se.js";
import { answerOk } from "../../server/napredek/weaknesses.js";

const sl = (value, unit = "") => ({ type: "stevilo", q: "Koliko je?", answer: String(value), value, tol: 0, unit, wrong: [], why: "" });
const en = (value, unit = "") => ({ ...sl(value, unit), q: "What is it?", vir: { q: "Koliko je?", unit } });
// Odjemalec in strežnik (ki dobi že pretvorjen niz) sodita enako.
const enako = (value, v, unit) => {
  const a = checkNumber(en(value, unit), v).ok;
  assert.equal(answerOk(sl(value, unit), { v: vnosAngleski(v) }), a, `strežnik: ${v}`);
  return a;
};

test("AUDIT-407: decimalna pika s tremi števkami v angleščini ni ločilo tisočic", () => {
  for (const [value, v] of [[10, "10.000"], [2, "2.000"], [-2, "-2.000"], [-2, "−2.000"], [2, "x = 2.000"], [2, "+2.000"], [1.5, "1.500"], [1.234, "1.234"]]) assert.equal(enako(value, v), true, `${v} = ${value}`);
  for (const [value, v] of [[10000, "10.000"], [2000, "2.000"], [1500, "1.500"], [10000, "x = 10.000"]]) assert.equal(enako(value, v), false, `${v} ni ${value}`);
  assert.equal(enako(2, "2.000 m", "m"), true);
});

test("AUDIT-407: tisočice z vejico in navadne decimalke v angleščini ostanejo", () => {
  for (const [value, v] of [[10000, "10,000"], [10000, "10000"], [10000, "10 000"], [1250000, "1,250,000"], [12345.6, "12,345.6"], [2, "2.00"], [2, "2.0000"], [0.125, "0.125"], [0.4, "0,4"], [10000, "x = 10,000"]]) assert.equal(enako(value, v), true, `${v} = ${value}`);
});

test("AUDIT-407: slovenski vnos ostane, kot je", () => {
  assert.equal(checkNumber(sl(10000), "10.000").ok, true);
  assert.equal(checkNumber(sl(10), "10,000").ok, true);
  assert.equal(checkNumber(sl(10), "10.000").ok, false);
});
