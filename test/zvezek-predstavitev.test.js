import { test } from "node:test";
import assert from "node:assert/strict";
import { vidnaSled, LASER } from "../public/zvezek/predstavitev.js";

test("laserski kazalec: sled zbledi v LASER.zbledi ms, mlajše točke so bolj prosojne le s starostjo", () => {
  const tocke = [{ x: 0, y: 0, cas: 0 }, { x: 1, y: 1, cas: 350 }, { x: 2, y: 2, cas: 700 }];
  const v = vidnaSled(tocke, 700);
  assert.deepEqual(v.map((t) => t.x), [1, 2]); // stara točka (700 ms) ni več vidna
  assert.equal(v[0].alfa, 0.5);
  assert.equal(v[1].alfa, 1);
  assert.deepEqual(vidnaSled(tocke, 700 + LASER.zbledi), []);
  assert.deepEqual(vidnaSled([], 0), []);
});

test("AUDIT-231: dva prsta hkrati rišeta vsak svojo sled (točke se v seznamu izmenjujejo)", async () => {
  const { daljiceSledi } = await import("../public/zvezek/predstavitev.js");
  // prst 1 vodoravno, prst 2 navpično; točke izmenično, kot jih pošlje brskalnik
  const vidne = [];
  for (let k = 0; k < 5; k++) {
    vidne.push({ x: k * 10, y: 0, cas: k * 16, poteza: 1 });
    vidne.push({ x: 100, y: k * 10, cas: k * 16 + 8, poteza: 2 });
  }
  const { daljice, zadnja } = daljiceSledi(vidne);
  assert.equal(daljice.length, 8, "4 daljice na prst");
  assert.ok(daljice.every(([a, b]) => a.poteza === b.poteza), "nobena daljica ne veže dveh prstov");
  assert.deepEqual(daljice.filter(([a]) => a.poteza === 1).map(([a, b]) => [a.x, b.x]), [[0, 10], [10, 20], [20, 30], [30, 40]]);
  assert.deepEqual([zadnja.get(1).x, zadnja.get(2).y], [40, 40]);
  // en prst kot prej; premor več kot 80 ms prekine črto
  assert.equal(daljiceSledi([{ x: 0, y: 0, cas: 0, poteza: 1 }, { x: 5, y: 0, cas: 16, poteza: 1 }, { x: 9, y: 0, cas: 200, poteza: 1 }]).daljice.length, 1);
  assert.deepEqual(daljiceSledi([]).daljice, []);
});
