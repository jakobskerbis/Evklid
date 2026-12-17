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
