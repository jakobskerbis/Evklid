// AUDIT-078 (ponovni pregled ChatGPT, 16. 12. 2026): checkAnswer je sprejel »37,2 PF« za pF, »20,0 ML«/»20,0 Ml« za mL
// in »50 pA« za Pa. Velikost črke je pomembna, ko učenčev zapis pomeni drugo enoto s predpono (peta-, mega-, piko-).
import { test } from "node:test";
import assert from "node:assert/strict";
import { checkAnswer, sameUnit } from "../../server/practice/check.js";

const kind = (a, i, o) => checkAnswer(a, i, o).kind;

test("AUDIT-078: enota s predpono v napačni velikosti črk je napačna enota", () => {
  const pF = { type: "number", value: 37.2, unit: "pF", decimals: 1 };
  assert.equal(kind(pF, "37,2 pF"), "correct");
  assert.equal(kind(pF, "37,2 PF"), "unit");
  const mL = { type: "number", value: 20, unit: "mL", decimals: 1, unitAlternatives: ["ml"] };
  for (const i of ["20,0 mL", "20,0 ml"]) assert.equal(kind(mL, i), "correct", i);
  for (const i of ["20,0 ML", "20,0 Ml"]) assert.equal(kind(mL, i), "unit", i);
  const tlak = { type: "number", value: 50, unit: "Pa", decimals: 0 };
  const o = { convert: true, text: "Sila 100 N pritiska na ploskev s ploščino 2 m^2. Kolikšen je tlak? Zaokroži na celo število." };
  for (const i of ["50 Pa", "50 pa", "0,05 kPa"]) assert.equal(kind(tlak, i, o), "correct", i);
  for (const i of ["50 pA", "50 N"]) assert.equal(kind(tlak, i, o), "unit", i);
});

test("AUDIT-078: zapisi, ki niso druga enota, ostanejo sprejeti", () => {
  for (const [a, b] of [["mm", "MM"], ["mg", "MG"], ["MHz", "mhz"], ["m/s", "M/S"], ["kPa", "kpa"], ["kPa", "KPA"], ["mol", "Mol"], ["min", "Min"], ["ms", "mS"], ["km/h", "Km/h"], ["°C", "°c"], ["l", "L"], ["kg", "Kg"], ["mM", "mm"], ["Ns", "ns"], ["g/cm³", "G/CM3"], ["Pa", "PA"], ["ms", "MS"], ["ps", "PS"]]) {
    assert.ok(sameUnit(a, b), `${a} ← ${b}`);
  }
  for (const [a, b] of [["mm", "Mm"], ["ms", "Ms"], ["mA", "MA"], ["mJ", "MJ"], ["pF", "PF"], ["Pa", "pA"], ["mL", "ML"], ["ml", "Ml"], ["g/ml", "g/ML"], ["pJ", "PJ"], ["mg/L", "Mg/L"], ["mW/m²", "MW/M²"]]) {
    assert.ok(!sameUnit(a, b), `${a} ← ${b}`);
  }
});
