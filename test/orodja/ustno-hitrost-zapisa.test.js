// Dolg prepis z ulomki in potencami se prebere hitro; pomen zapisa se pri tem ne spremeni.
import test from "node:test";
import assert from "node:assert/strict";
import { resultStatus } from "../../server/orodja/ustno.js";

const status = (v, t) => resultStatus({ type: "number", value: v, tolerance: 1e-9 }, "", t).status;

test("ustno: dolg prepis s ponovljenimi izrazi se prebere v delu sekunde", () => {
  for (const kos of ["3/ ", "3 / ", "3^ ", "3·10^ ", "3/( ", "3 ^ ( ", "3 · 10 ^ { ", "1 3/4 ", "√ 3 ", "3e3 ", "3 : "]) {
    const zacetek = performance.now();
    status(7, `${kos.repeat(26)}3`); // kratek niz: tudi počasna različica test konča, namesto da bi obstal
    if (performance.now() - zacetek < 100) status(7, kos.repeat(3000).slice(0, 3000));
    assert.ok(performance.now() - zacetek < 1500, kos);
  }
});

test("ustno: izrazi s presledki in oklepaji se berejo kot prej", () => {
  for (const t of ["6/2", "6 / 2", "6/ 2", "6 /( 2)", "9^ (1/2)"]) assert.notEqual(status(6, t), "povedal", t);
  assert.equal(status(0.5, "1/2"), "delno"); // neizračunan ulomek
  assert.equal(status(0.5, "1 / 2"), "delno");
  assert.equal(status(300, "3·10^ 2"), "povedal");
  assert.equal(status(0.03, "3·10^( -2)"), "povedal");
});
