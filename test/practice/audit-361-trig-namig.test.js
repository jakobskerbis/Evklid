// AUDIT-361: obrazci iz namiga, uporabljeni dobesedno, dajo sprejeti odgovor (tudi pri negativnem sin in tan).
import test from "node:test";
import assert from "node:assert/strict";
import { generateTask } from "../../server/practice/index.js";

const TOPIC = "MAT-SS-3/trigonometrijske-enacbe";
const ID = "gim-trig-enacbe-dop";
const ARC = { arcsin: Math.asin, arccos: Math.acos, arctan: Math.atan };

// Desna stran obrazca iz namiga (LaTeX) → število; half = 180 (stopinje) ali π (radiani).
function evaluate(tex, vars, half) {
  const js = tex
    .replace(/\\left|\\right/g, "")
    .replace(/\\dfrac|\\frac/g, "F")
    .replace(/F\{\\sqrt\{(\d)\}\}\{(\d)\}/g, "(Math.sqrt($1)/$2)")
    .replace(/F\{(\d+)\}\{(\d+)\}/g, "($1/$2)")
    .replace(/\\sqrt\{(\d)\}/g, "Math.sqrt($1)")
    .replace(/\{,\}|,(?=\d)/g, ".")
    .replace(/360\^\\circ|2\\pi/g, "(2*half)")
    .replace(/180\^\\circ|\\pi/g, "half")
    .replace(/\\alpha/g, "alpha")
    .replace(/([xy])_1/g, "$11")
    .replace(/\\(arcsin|arccos|arctan) c\b/g, "\\$1(c)")
    .replace(/\\(arcsin|arccos|arctan)\s*\(/g, "(half/Math.PI)*ARC.$1(");
  try {
    return Function("ARC", "half", ...Object.keys(vars), `return ${js};`)(ARC, half, ...Object.values(vars));
  } catch (e) {
    throw new Error(`${tex} → ${js}: ${e.message}`);
  }
}

// Vse vrstice »ime = izraz« iz obrazcev, po vrsti.
function apply(formula, vars, half) {
  for (const line of [].concat(formula).join(",\\ ").split(/,\\ /)) {
    const m = /^(?:\\sin y = c(?: < 0)?:\\ |\\cos y = c:\\ )?(\\alpha|x_1|x_2|y_1|y_2) = (.*)$/.exec(line);
    if (m) vars[m[1].replace(/[\\_]/g, "")] = evaluate(m[2], vars, half);
  }
  return vars;
}

test("AUDIT-361: obrazci iz namiga dajo zahtevano rešitev pri 6000 semenih na raven", () => {
  const seen = { calc: 0, exact: 0, tide: 0, negative: {} };
  for (const level of [1, 2]) {
    for (let seed = 1; seed <= 6000; seed++) {
      const task = generateTask(TOPIC, level, seed, "sl", null, ID);
      const { text, formula } = task;
      const where = () => `raven ${level}, seme ${seed}: ${text} | ${[].concat(formula).join(" | ")}`;
      const eq = /^Reši enačbo \$\\(sin|cos|tan) x = (.*?)\$/.exec(text);
      const exact = text.includes("v radianih, zaokroženo");
      if (level === 1 && eq) {
        const [, fn, right] = eq;
        const half = exact ? Math.PI : 180;
        const vars = {};
        // kjer obrazec nima α ali x₁, je x₁ kot iz računala
        const own = [].concat(formula).some((l) => /^(\\alpha|x_1) =/.test(l));
        if (!own) vars.x1 = evaluate(`\\arc${fn}(${right})`, {}, half);
        const v = apply(formula, vars, half);
        const got = text.includes("večjo") ? v.x2 : v.x1;
        assert.ok(Math.abs(got - task.answer.value) <= (exact ? 0.006 : 0.051), `${where()} → ${got}, prav ${task.answer.value}`);
        seen[exact ? "exact" : "calc"]++;
        if (right.startsWith("-")) seen.negative[fn] = (seen.negative[fn] || 0) + 1;
      } else if (level === 2 && /morske gladine/.test(text)) {
        const c = task.solution.includes("= -\\frac{1}{2}") ? -0.5 : 0.5;
        const v = apply(formula, { c }, Math.PI);
        const t = (6 * (text.includes("drugič") ? v.y2 : v.y1)) / Math.PI;
        assert.ok(Math.abs(t - task.answer.value) < 1e-6, `${where()} → ${t}, prav ${task.answer.value}`);
        seen.tide++;
      }
    }
  }
  assert.ok(seen.calc > 500 && seen.exact > 500 && seen.tide > 500, JSON.stringify(seen));
  assert.ok(seen.negative.sin > 100 && seen.negative.tan > 100 && seen.negative.cos > 100, JSON.stringify(seen));
});

test("AUDIT-361: a sin x = b cos x in sorodni generator; obrazec da zahtevano rešitev", () => {
  let negTan = 0, neg = 0, homogene = 0;
  for (let seed = 1; seed <= 6000; seed++) {
    const a = generateTask(TOPIC, 2, seed, "sl", null, ID);
    if (/^Reši enačbo \$.*\\sin x = .*\\cos x\$/.test(a.text)) {
      const v = apply(a.formula, {}, 180);
      const got = a.text.includes("večjo") ? v.x2 : v.x1;
      assert.ok(Math.abs(got - a.answer.value) <= 0.051, `seme ${seed}: ${a.text} | ${a.formula} → ${got}, prav ${a.answer.value}`);
      if ("alpha" in v) negTan++;
    }
    const h = generateTask(TOPIC, 3, seed, "sl", null, ID);
    if ([].concat(h.formula).some((l) => l.includes("\\arctan m"))) {
      // arctan m + k · 180° z m iz rešitve da tudi iskano rešitev
      const m = [...h.solution.matchAll(/\\tan x = (-?\d+)\$/g)].map((x) => Number(x[1]));
      const vse = m.flatMap((k) => [0, 1, 2].map((n) => (Math.atan(k) * 180) / Math.PI + n * 180)).filter((x) => x >= 0 && x < 360);
      assert.ok(m.length && Math.abs((h.text.includes("največjo") ? Math.max(...vse) : Math.min(...vse)) - h.answer.value) <= 0.051, `seme ${seed}: ${h.text}`);
      homogene++;
    }
    const s = generateTask(TOPIC, 1, seed, "sl", null, "dod-mat-ss34-trigonometrijske-enacbe");
    const eq = /^Reši enačbo \$\\(sin|cos|tan) x = (.*?)\$/.exec(s.text);
    assert.ok(eq, s.text);
    const kot = evaluate(`\\arc${eq[1]}(${eq[2]})`, {}, 180);
    const fi = [].concat(s.formula).some((l) => l.includes("\\varphi"));
    const v = apply([].concat(s.formula).map((l) => l.replace(/\\varphi/g, "\\alpha")).filter((l) => !l.includes("ostri kot")), fi ? { alpha: Math.abs(kot) } : { x1: kot }, 180);
    const got = s.text.includes("večjo") ? v.x2 : v.x1;
    assert.ok(Math.abs(got - s.answer.value) < 1e-6, `seme ${seed}: ${s.text} | ${s.formula} → ${got}, prav ${s.answer.value}`);
    if (fi) neg++;
  }
  assert.ok(negTan > 100 && neg > 100 && homogene > 100, `${negTan} ${neg} ${homogene}`);
});

test("AUDIT-361: naloga o številu rešitev ne da obrazca, ki pri negativnem sinusu ne velja", () => {
  for (let seed = 1; seed <= 3000; seed++) {
    const t = generateTask(TOPIC, 1, seed, "sl", null, ID);
    if (t.text.startsWith("Koliko rešitev")) assert.doesNotMatch([].concat(t.formula).join(), /x_2/);
  }
});
