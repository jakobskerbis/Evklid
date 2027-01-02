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

test("AUDIT-422: vejica za tisočice v angleščini ima eno samo branje", () => {
  for (const [value, v] of [[2400, "2,400"], [6500, "6,500"], [1000, "1,000"], [-2400, "-2,400"], [2400, "x = 2,400"]]) assert.equal(enako(value, v), true, `${v} = ${value}`);
  for (const [value, v] of [[6.5, "6,500"], [2.4, "2,400"], [1.25, "1,250"], [2, "2,000"]]) assert.equal(enako(value, v), false, `${v} ni ${value}`);
  for (const [value, v] of [[6.5, "6,5"], [2.4, "2.400"], [0.125, "0,125"]]) assert.equal(enako(value, v), true, `${v} = ${value}`);
  // Tipična napaka 2,4 ne sme ujeti pravilnega »2,400 W«.
  const c = { ...en(2400, "W"), wrong: [{ value: 2.4, tol: 0, why: "kW" }] };
  assert.equal(checkNumber(c, "2,400").ok, true);
  assert.equal(checkNumber(c, "2,400 W").ok, true);
  assert.equal(checkNumber(c, "2.4").ok, false);
});

test("AUDIT-422: tisočice tudi v imenovalcu ulomka", () => {
  for (const [v, x] of [["1,000/3,000", "1000/3000"], ["1,500 / 2,000", "1500 / 2000"], ["1/2,500", "1/2500"], ["10.000/3", "10,000/3"], ["2,400 m/s", "2400 m/s"], ["3/4", "3/4"]]) assert.equal(vnosAngleski(v), x, v);
});
