// AUDIT-323: tangenta v točki brez odvoda. Simbolni odvod |x| je sign(x), floor(x) ima odvod 0, zato sta graf in
// vrstica pri x = 0 kazala »y = 0x«. Odvod v točki zdaj preveri levi in desni odvod (derivCheck iz math.js).
import { test } from "node:test";
import assert from "node:assert/strict";
import {
  buildModel,
  derivativeOf,
  emptyState,
} from "../../public/graph/model.js";
import { odvodVTocki } from "../../public/graph/odvod-tocka.js";

const vrstica = (text) => {
  const model = buildModel({
    ...emptyState(),
    items: [{ id: "a", type: "expr", text }],
  });
  const o = model.items[0];
  return derivativeOf(o, model);
};

test("AUDIT-323: brez tangente, kjer odvoda ni", () => {
  for (const [f, x] of [
    ["y = abs(x)", 0],
    ["y = floor(x)", 0],
    ["y = abs(x - 2)", 2],
    ["y = sqrt(x^2)", 0],
    ["y = x^(1/3)", 0],
    ["y = abs(sin(x))", Math.PI],
  ]) {
    const d = vrstica(f);
    assert.ok(d?.at, f);
    assert.ok(Number.isNaN(d.at(x)), `${f} pri ${x}: ${d.at(x)}`);
  }
});

test("AUDIT-323: gladke funkcije ohranijo odvod v točki", () => {
  for (const [f, x, k] of [
    ["y = x^2", 1, 2],
    ["y = abs(x)", 1, 1],
    ["y = abs(x)", -3, -1],
    ["y = floor(x)", 0.5, 0],
    ["y = sin(x)", 0, 1],
    ["y = e^x", 0, 1],
    ["y = x^3", 0, 0],
  ]) {
    const d = vrstica(f);
    assert.ok(Math.abs(d.at(x) - k) < 1e-9, `${f} pri ${x}: ${d.at(x)}`);
    assert.ok(Math.abs(d.fn(x) - k) < 1e-9, f);
  }
});

test("AUDIT-323: odvodVTocki ne vrže napake", () => {
  assert.ok(Number.isNaN(odvodVTocki((x) => Math.abs(x), 0, 0)));
  assert.equal(
    odvodVTocki((x) => x * x, 3, 6),
    6,
  );
  assert.ok(Number.isNaN(odvodVTocki((x) => Math.log(x), -1, -1)));
});
