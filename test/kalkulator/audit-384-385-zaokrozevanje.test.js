// AUDIT-384 (ostanek AUDIT-341): sistem z necelo rešitvijo blizu celega števila se ni smel zaokrožiti na celo
// (zaokroževanje z relativno mejo 10⁻⁹ v linearni-sistem.js in systemTex). AUDIT-385: zgodovina je vneseno število
// zapisala na 12 mest (1000000000001 − 1000000000000 kot dve enaki števili z izidom 1). ChatGPT, #539.
import test from "node:test";
import assert from "node:assert/strict";
import { analyze, systemTex } from "../../public/graph/scisolve.js";
import { evaluate } from "../../public/graph/scicore.js";

const sistem = (t) => {
  const r = analyze(t, { comma: true });
  return [r.values.map((v) => v + 0), systemTex(r, true)]; // −0 je 0
};

test("AUDIT-384: necela rešitev sistema ostane necela", () => {
  assert.deepEqual(sistem("2*x+y=2000000001;y=0"), [[1000000000.5, 0], "x = 1000000000{,}5,\\quad y = 0"]);
  assert.deepEqual(sistem("2*x+y=2000000001/1000000000;y=0"), [[1.0000000005, 0], "x = 1{,}0000000005,\\quad y = 0"]);
  const [v, tex] = sistem("x+y+y/2147483648=1073741824;y=1073741824");
  assert.deepEqual(v, [-0.5, 1073741824]);
  assert.match(tex, /^x = -\\frac\{1\}\{2\}/);
  // slabo pogojen sistem obdrži celo rešitev (pregled: napaki x in y sta povezani)
  assert.deepEqual(sistem("100x+99y=199;99x+98y=197"), [[1, 1], "x = 1,\\quad y = 1"]);
  assert.deepEqual(sistem("x+y=2;x+1.000001y=2.000001"), [[1, 1], "x = 1,\\quad y = 1"]);
  assert.equal(sistem("-8.00001*x+1.000001*y=136.000168;-8*x+1*y=136")[1], "x = -16,\\quad y = 8");
  // šum se oceni za vsako neznanko posebej: slabo pogojen del ne zaokroži drugih (potrditveni pregled)
  assert.match(sistem("x+y=2;x+1.0000001y=2.0000001;z=1000000.0001")[1], /z = 1000000\{,\}0001$/);
  assert.equal(sistem("x+y=12.000000001;x+1.0001y=12.000700001")[1], "x = 5{,}000000001,\\quad y = 7");
  assert.match(sistem("-15x+4.1y-12z=137.99999999985;-16x-12y-18z=167.99999999984;-15x+4y-12z=137.99999999985")[1], /^x = -5\{,\}99999999999,/);
  // kot prej: šum zaokrožitve da celo število ali ulomek
  assert.deepEqual(sistem("0.1x+0.2y=0.3;x-y=0"), [[1, 1], "x = 1,\\quad y = 1"]);
  assert.equal(sistem("3x+y=1;x+3y=2")[1], "x = \\frac{1}{8},\\quad y = \\frac{5}{8}");
  assert.equal(sistem("1.1x+2.3y=4.7;0.7x-1.9y=0.33")[1], "x = 2{,}618649,\\quad y = 0{,}791081");
});

test("AUDIT-385: zgodovina pokaže vneseno število v celoti", () => {
  assert.equal(evaluate("1000000000001-1000000000000", { comma: true }).tex, "1000000000001-1000000000000");
  assert.equal(evaluate("1,23456789012345", { comma: true }).tex, "1{,}23456789012345");
  assert.equal(evaluate("100000000000000,5-1", { comma: true }).tex, "100000000000000{,}5-1");
  // izračunano število s šumom ostane na 12 mest
  assert.equal(evaluate("0,1+0,2", { comma: true }).tex, "0{,}1+0{,}2");
});
