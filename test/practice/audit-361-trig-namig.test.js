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
