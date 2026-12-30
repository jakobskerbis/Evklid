import test from "node:test";
import assert from "node:assert/strict";
import { CONCEPTS, setNumberStyle, loadAllSubjects } from "../../public/games/topics.js";
import { kljuc } from "../../public/games/enake.js";

await loadAllSubjects();

test("AUDIT-355: kanonična oblika možnosti", () => {
  const same = [["(x + 1)(x + 7)", "(x + 7)(x + 1)"], ["0", "0/8"], ["1/2", "2/4"], ["{0}", "{0; 0}"], ["{−1; 2}", "{2; −1}"], ["4√2", "√32"], ["1 : 1", "6 : 6"], ["x = 0,5", "x = 1/2"], ["(1, 2/4)", "(1, 0,5)"]];
  for (const [a, b] of same) assert.equal(kljuc(a), kljuc(b), `${a} = ${b}`);
  const other = [["1 : 1", "9 : 3 : 3 : 1"], ["1010110101", "1010110100"], ["1,6·10⁻¹⁹ As", "9,1·10⁻³¹ As"], ["1s² 2s¹ 2p⁶", "1s¹ 2s² 2p⁶"], ["(1, 2)", "(2, 1)"], ["5 m", "5 km"], ["20 %", "0,2"], ["CO", "OC"], ["8 ost. 1", "8 ost. 2"]];
  for (const [a, b] of other) assert.notEqual(kljuc(a), kljuc(b), `${a} ≠ ${b}`);
  assert.equal(kljuc("10,000", { comma: false, groups: true }), "10000");
  assert.notEqual(kljuc("10,000", { comma: false, groups: true }), kljuc("10", { comma: false, groups: true }));
});

test("AUDIT-355: nobeno vprašanje v igrah nima dveh možnosti z isto vrednostjo", () => {
  let seed = 355;
  const random = Math.random;
  Math.random = () => {
    seed = (seed + 0x6d2b79f5) >>> 0;
    let t = Math.imul(seed ^ (seed >>> 15), seed | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
  try {
    for (const lang of ["sl", "en"]) {
      setNumberStyle(lang);
      const style = { comma: lang === "sl", groups: lang === "en" };
      for (const c of CONCEPTS)
        for (let tier = 1; tier <= 3; tier++)
          for (let i = 0; i < 200; i++) {
            const q = c.gen(tier);
            const keys = [q.a, ...q.w].map((x) => kljuc(x, style));
            const where = `${lang} ${c.id} ${tier}: ${q.q} → ${q.a} | ${q.w.join(" | ")}`;
            assert.equal(new Set(keys).size, keys.length, where);
            assert.ok(q.w.length >= 3, where);
          }
    }
  } finally {
    Math.random = random;
    setNumberStyle("sl");
  }
});
