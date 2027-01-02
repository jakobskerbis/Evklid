// AUDIT-459 (»au« v angleški lekciji), 460 (težja raven pri premem in obratnem sorazmerju, enačba tangente brez »0(x − 3)«),
// 465 (stopnja programa je v imenu samo enkrat).
import test from "node:test";
import assert from "node:assert/strict";
import { checkNumber } from "../../public/preveri-se.js";
import { withUnit } from "../../public/enote-izbira.js";
import { generateTask } from "../../server/practice/index.js";
import { naloziAngleske } from "../../server/practice/naloga-en.js";
import { checkAnswer } from "../../server/practice/check.js";
import { PROGRAMS } from "../../server/vsebina/university-data.js";
import { imeEn } from "../../server/prevodi/imena.js";

await naloziAngleske();
const SEMENA = Array.from({ length: 300 }, (_, i) => i + 1);
const naloge = (tema, raven, jezik, gen) => SEMENA.map((s) => generateTask(tema, raven, s, jezik, null, gen));
const st = (x) => Number(String(x).replace("{,}", "."));

test("AUDIT-459: astronomska enota velja tudi kot »au«", () => {
  const c = { type: "stevilo", q: "How far?", answer: "9.55", value: 9.55, tol: 0.01, unit: "a. e.", wrong: [], why: "" };
  for (const v of ["9.55 au", "9.55au", "9.55 AU", "9,55 a. e.", "9,55 ae"]) assert.equal(checkNumber(c, v).ok, true, v);
  for (const v of ["9.55 km", "9.55 cau"]) assert.equal(checkNumber(c, v).ok, false, v);
  assert.equal(withUnit("9.55 au", "km"), withUnit("9.55 AU", "km")); // izbira enote staro zamenja, ne doda
});

test("AUDIT-460: premo sorazmerje, 2. raven ima tudi obratno vprašanje (iz zneska v maso)", () => {
  for (const jezik of ["sl", "en-GB"]) {
    const vse = naloge("MAT-OS-7/premo-sorazmerje", 2, jezik, "premo-sorazmerje");
    const nove = vse.filter((t) => t.answer.unit === "kg");
    assert.ok(nove.length > 120 && nove.length < 280, `${jezik}: ${nove.length}`);
    for (const t of nove) {
      if (jezik === "sl") {
        const [, kg, a, b] = /za (\d+) kg jabolk \S+ \$([\d{,}]+)\$ €.* za \$([\d{,}]+)\$ €\?$/.exec(t.text);
        assert.ok(Math.abs((st(b) * kg) / st(a) - t.answer.value) < 1e-9, t.text);
      } else assert.match(t.text, /How many kilograms of the same apples would/);
      assert.equal(checkAnswer(t.answer, `${t.answer.value} kg`).kind, "correct");
      for (const m of t.answer.mistakes) assert.notEqual(m.value, t.answer.value, t.text);
    }
  }
  assert.ok(naloge("MAT-OS-7/premo-sorazmerje", 1, "sl", "premo-sorazmerje").every((t) => t.answer.unit !== "kg"));
});

test("AUDIT-460: obratno sorazmerje, 3. raven vpraša po dodatnih delavcih", () => {
  for (const t of naloge("MAT-OS-7/obratno-sorazmerje", 3, "sl", "premo-sorazmerje")) {
    const [n1, t1, t2] = t.text.match(/\d+/g).map(Number);
    assert.equal(t.answer.value, (n1 * t1) / t2 - n1, t.text);
    assert.ok(Number.isInteger(t.answer.value) && t.answer.value > 0 && t2 > 1, t.text);
    assert.ok(t.answer.mistakes.length >= 1 && t.answer.mistakes.every((m) => m.value !== t.answer.value), t.text);
    assert.equal(checkAnswer(t.answer, String(t.answer.value)).kind, "correct");
  }
  for (const t of naloge("MAT-OS-7/obratno-sorazmerje", 3, "en-GB", "premo-sorazmerje")) assert.match(t.text, /How many workers must be added/);
  // 1. in 2. raven ter sklepni račun ostanejo enaki
  for (const [tema, raven] of [["MAT-OS-7/obratno-sorazmerje", 1], ["MAT-OS-7/obratno-sorazmerje", 2], ["MAT-OS-6/sklepni-racun", 3]])
    assert.ok(naloge(tema, raven, "sl", "premo-sorazmerje").every((t) => !/treba dodati/.test(t.text)), tema);
});

test("AUDIT-460: enačba tangente je zapisana brez »0(x − 3)« in »+ 0«", () => {
  let vodoravnih = 0, skozi = 0;
  for (const jezik of ["sl", "en-GB"]) for (let s = 1; s <= 1500; s++) {
    const t = generateTask("MAT-SS-4/uporaba-odvoda", 3, s, jezik, null, "dod-mat-ss34-uporaba-odvoda-tangenta-ekstremi");
    if (!/^(Tangenta na graf funkcije|A tangent to the graph of the function) .*y = kx \+ n/.test(t.text)) continue;
    const e = /\n\$y = ([^$]*)\$ \$\\Rightarrow\$ \$n = (-?\d+)\$$/.exec(t.solution);
    assert.ok(e, t.solution);
    assert.doesNotMatch(e[1], /(^|[^\d])0\(|[+-] 0$|(^|[^\d])1\(/, t.solution);
    if (!e[1].includes("x")) { vodoravnih++; assert.equal(e[1], e[2]); }
    else if (e[1].endsWith(")")) skozi++;
    assert.equal(Number(e[2]), t.answer.value);
  }
  assert.ok(vodoravnih > 5 && skozi > 5, `${vodoravnih} ${skozi}`);
});

test("AUDIT-465: stopnja je v oznaki programa enkrat, v obeh jezikih", () => {
  for (const p of Object.values(PROGRAMS)) for (const s of [p.label, imeEn(p.label)]) {
    assert.ok(s, p.label);
    assert.equal(s.split("(UN)").length - 1, p.label.endsWith("(UN)") ? 1 : 0, s);
  }
  assert.equal(imeEn("UM FE – Energetika (UN)"), "UM FE – Energy Technology (UN)");
});
