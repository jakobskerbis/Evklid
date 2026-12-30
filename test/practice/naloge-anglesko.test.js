// Angleške naloge: isto seme da enaka števila in enak pravi odgovor kot v slovenščini, preverjanje sprejme piko in vejico.
import { test, before } from "node:test";
import assert from "node:assert/strict";
import { GENERATORS, generateTask } from "../../server/practice/index.js";
import { checkAnswer } from "../../server/practice/check.js";
import { angleskaStevila, naloziAngleske, zaPreverjanje } from "../../server/practice/naloga-en.js";

before(() => naloziAngleske());
const JEDRO = ["type", "index", "value", "tolerance", "num", "den", "decimals", "form", "alsoAccept", "values"];
const jedro = (a) => JSON.stringify(JEDRO.map((k) => a[k]));

test("slovenska in angleška naloga istega semena: ista števila, isti pravi odgovor", () => {
  const nove = [];
  const prej = console.error;
  console.error = (x) => nove.push(String(x));
  let n = 0;
  try {
    for (const g of GENERATORS) {
      if (g.langs || /^exam-/.test(g.id)) continue;
      const t = g.topics[0];
      for (let r = 1; r <= 3; r++) {
        const seme = 7919 * r + g.id.length;
        const sl = generateTask(t, r, seme, "sl", g.maxYear ?? null, g.id);
        const en = generateTask(t, r, seme, "en-GB", g.maxYear ?? null, g.id);
        assert.equal(!!sl, !!en, g.id);
        if (!sl) continue;
        n++;
        assert.equal(jedro(en.answer), jedro(sl.answer), `${g.id} ${r} ${seme}`);
        assert.equal(en.answer.options?.length, sl.answer.options?.length, g.id);
        assert.equal(sl.textLang, undefined, "slovenska naloga ostane, kot je bila");
      }
    }
  } finally {
    console.error = prej;
  }
  assert.ok(n > 1500, `nalog ${n}`);
  assert.deepEqual(nove.slice(0, 10), [], "vse naloge imajo angleško različico");
});

test("prevedena naloga: besedilo angleško, odgovor s piko in z vejico velja", () => {
  const g = GENERATORS.find((x) => x.id === "molska-masa");
  for (let s = 1; s < 12; s++) {
    const t = generateTask(g.topics[0], 1, s, "en-GB", null, g.id);
    assert.equal(t.textLang, "en");
    assert.match(t.text, /molar mass/i);
    assert.doesNotMatch(`${t.text} ${t.hint} ${t.solution}`, /[čšž]|\d,\d/i);
    const v = t.answer.value.toFixed(2);
    for (const x of [`${v} g/mol`, `${v.replace(".", ",")} g/mol`]) {
      assert.ok(checkAnswer(t.answer, x, { convert: true, ...zaPreverjanje(t) }).kind === "correct", `${x}: ${t.text}`);
    }
  }
});

test("decimalna vejica v piko, seznami in imena spojin ostanejo", () => {
  for (const [a, b] of [
    ["meri 3,5 m", "meri 3.5 m"],
    ["$x = 1{,}25$", "$x = 1.25$"],
    ["točka $T(1,2)$", "točka $T(1,2)$"],
    ["2,3-dimetilbutan", "2,3-dimetilbutan"],
    ["1,2,3", "1,2,3"],
  ])
    assert.equal(angleskaStevila(a), b);
});
