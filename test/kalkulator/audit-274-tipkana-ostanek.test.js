// AUDIT-274 ostanek (ChatGPT 24. 12. 2026, j kartica »Popravi vseh deset«): natipkana »1 · 10⁻⁹ m → nm« (eksponent z
// nadpisanimi števkami) in »1.234,5 m → km« (pike med tisočicami) sta dobila le navodilo za meni Enote, ne pretvorbe.
import { test } from "node:test";
import assert from "node:assert/strict";
import { evaluate } from "../../public/graph/scicore.js";

const vrednost = (s) => {
  const r = evaluate(s, {});
  assert.ok(!r.error, `${s}: ${JSON.stringify(r.error)}`);
  return { v: Number(r.value.toPrecision(12)), u: r.unit?.sym };
};

test("AUDIT-274: natipkana pretvorba z nadpisanim eksponentom in pikami med tisočicami", () => {
  for (const [s, v, u] of [
    ["1 · 10⁻⁹ m → nm", 1, "nm"],
    ["1·10⁻⁹ m -> nm", 1, "nm"],
    ["1,5·10³ g → kg", 1.5, "kg"],
    ["-2·10⁺³ m → km", -2, "km"],
    ["5·10² km/h → m/s", 138.888888889, "m/s"],
    ["1.234,5 m → km", 1.2345, "km"],
    ["1.234.567,25 mm → km", 1.23456725, "km"],
  ])
    assert.deepEqual(vrednost(s), { v, u }, s);
});

test("AUDIT-274: brez decimalne vejice je pika decimalna, nejasen zapis ostane navodilo", () => {
  assert.deepEqual(vrednost("1.234 m → mm"), { v: 1234, u: "mm" });
  for (const s of ["12.34,5 m → km", "1·10⁻ m → nm"])
    assert.equal(evaluate(s, {}).error?.code, "unitTarget", s);
});

test("AUDIT-274: pri decimalni piki (angleščina) »1.234,5« ni število, ostane navodilo", () => {
  assert.equal(
    evaluate("1.234,5 m → km", { comma: false }).error?.code,
    "unitTarget",
  );
  assert.equal(evaluate("1 · 10⁻⁹ m → nm", { comma: false }).value, 1);
});
