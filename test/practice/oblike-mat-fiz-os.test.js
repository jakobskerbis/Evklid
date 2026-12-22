// Dodatne oblike nalog za matematiko in fiziko OŠ (generatorji …-druge): vsaka tema ima nov generator, naloge so
// veljavne, rešitev se konča z enakim številom kot odgovor, napačni odgovori ne vsebujejo pravilnega.
import test from "node:test";
import assert from "node:assert/strict";
import { GENERATORS, generateTask } from "../../server/practice/index.js";

const DRUGE = GENERATORS.filter((g) => g.id.endsWith("-druge") && !g.topics[0].startsWith("KEM"));
const IDJI = ["odstotki", "koti-trikotnika", "potence", "kvadratni-koren", "telesa", "podobnost", "teza", "hitrost", "pospesek", "newton2", "energija"].map((s) => `${s}-druge`);

const stevila = (s) => [...s.replace(/\\mathrm\{[^}]*\}/g, " ").replace(/\\[a-zA-Z]+/g, " ").replace(/\{,\}/g, ".").replace(/(\d)\s(?=\d{3}\b)/g, "$1").matchAll(/-?\d+(?:\.\d+)?/g)].map((m) => Number(m[0]));

test("oblike MAT/FIZ OŠ: vseh 11 generatorjev obstaja z enoličnimi id", () => {
  assert.deepEqual(DRUGE.map((g) => g.id).sort(), [...IDJI].sort());
  for (const g of DRUGE) assert.ok(g.topics.length >= 1, g.id);
});

test("oblike MAT/FIZ OŠ: vsaka naloga je veljavna, z enim pravilnim odgovorom, ki je tudi zadnje število v rešitvi", () => {
  for (const g of DRUGE) {
    for (const topic of g.topics) {
      for (const level of [1, 2, 3]) {
        for (let seed = 1; seed <= 40; seed++) {
          const t = generateTask(topic, level, seed, "sl", undefined, g.id);
          const kje = `${g.id} ${topic} L${level} s${seed}`;
          assert.ok(t && t.text && t.solution, kje);
          assert.ok(!/NaN|undefined|Infinity/.test(JSON.stringify(t)), kje);
          const a = t.answer;
          if (a.type === "number") {
            assert.ok(Number.isFinite(a.value), kje);
            const zadnja = stevila(t.solution.split("\n").pop()).pop();
            assert.ok(Math.abs(zadnja - a.value) <= Math.max(1e-9, Math.abs(a.value) * 1e-9, a.decimals != null ? 0.5 * 10 ** -a.decimals + 1e-9 : 0), `${kje}: rešitev ${zadnja} ≠ odgovor ${a.value}`);
            for (const m of a.mistakes ?? []) {
              assert.ok(Number.isFinite(m.value) && Math.abs(m.value - a.value) > 1e-9, `${kje}: napačni odgovor ${m.value}`);
              assert.ok(m.why && m.why.length > 5, kje);
            }
            if (a.decimals == null) assert.ok(!/zaokroži na (eno|dve) decimalk|zaokroži na cent|zaokroži na celo/i.test(t.text), `${kje}: navodilo za zaokroževanje pri natančnem rezultatu`);
          } else {
            assert.equal(a.type, "choice", kje);
            assert.ok(a.options.length >= 2 && a.index >= 0 && a.index < a.options.length, kje);
            assert.equal(new Set(a.options).size, a.options.length, `${kje}: podvojene možnosti`);
          }
        }
      }
    }
  }
});

test("oblike MAT/FIZ OŠ: isto seme da isto nalogo, več semen da več različnih besedil", () => {
  for (const g of DRUGE) {
    const topic = g.topics[0];
    for (const level of [1, 2, 3]) {
      assert.deepEqual(generateTask(topic, level, 7, "sl", undefined, g.id), generateTask(topic, level, 7, "sl", undefined, g.id));
      const besedila = new Set();
      for (let s = 1; s <= 30; s++) besedila.add(generateTask(topic, level, s, "sl", undefined, g.id).text);
      assert.ok(besedila.size >= 10, `${g.id} L${level}: samo ${besedila.size} različnih besedil`);
    }
  }
});
