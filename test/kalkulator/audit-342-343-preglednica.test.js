// AUDIT-342, 343 (P2, ChatGPT na #539, ponovljeno 30. 12. 2026): funkcija v funkciji v preglednici in obseg, ki ni cel
// argument (=sum(A1:A3*2) je pomnožil le zadnjo celico).
import { test } from "node:test";
import assert from "node:assert/strict";
import { evalSheet } from "../../public/graph/sheetcore.js";

const B1 = (f, cells) => evalSheet({ ...cells, B1: f }).B1;

test("AUDIT-342: funkcija v funkciji (A2 prazna)", () => {
  const c = { A1: "12", A3: "6" };
  assert.deepEqual(B1("=mean(sum(A1:A3);A3)", c), { v: 12 });
  assert.deepEqual(B1("=sum(A1;mean(A2;A3))", c), { v: 18 });
  assert.deepEqual(B1("=max(sum(A1:A3);A4)", c), { v: 18 });
  assert.deepEqual(B1("=round(mean(A1:A3);1)", c), { v: 9 });
  assert.deepEqual(B1("=sum(A1:A3)/count(A1:A3)", c), { v: 9 });
  assert.deepEqual(B1("=mean()", c), { err: "undef" });
});

test("AUDIT-343: obseg z računom ni več tiho napačen", () => {
  const c = { A1: "2", A2: "3", A3: "4" };
  for (const f of [
    "=sum(A1:A3*2)",
    "=sum(2*A1:A3)",
    "=mean(A1:A3+1)",
    "=sum(A1:A3^2)",
    "=A1:A3",
  ])
    assert.ok(B1(f, c).err, f);
  assert.deepEqual(B1("=sum(A1:A3)*2", c), { v: 18 });
  assert.deepEqual(B1("=sum( A1:A3 ;A1)", c), { v: 11 });
});

test("AUDIT-343: obseg z vejico kot ločilom argumentov (Excel) ostane veljaven", () => {
  const c = { A1: "2", A2: "3", A3: "4", B1: "1", B2: "5" };
  assert.deepEqual(evalSheet({ ...c, C1: "=SUM(A1:A3, B1:B3)" }, { comma: true }).C1, { v: 15 });
  assert.deepEqual(evalSheet({ ...c, C1: "=sum(A1:A3,B1:B3)" }, { comma: false }).C1, { v: 15 });
  assert.ok(evalSheet({ ...c, C1: "=sum(A1:A3,B1:B3)" }, { comma: true }).C1.err); // 4,1 bi bila decimalka (prej 14,1)
});
