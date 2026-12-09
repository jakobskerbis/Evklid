// AUDIT-124: uvodni stavek pred nalogo (»Pomagaj mi pri tej nalogi, rada bi jo rešila sama.«) je skril besede naloge
// (»Izračunaj odvod«), zato presolve ni rešil odvoda in je napačen korak sodil le model (ped-p03).
import test from "node:test";
import assert from "node:assert/strict";
import { presolve, looksLikeTask } from "../../server/live-check.js";

const UVOD = "Pomagaj mi pri tej nalogi, rada bi jo rešila sama.\n\n";
const vrste = (t) => presolve(t, { first: true })?.problems.map((p) => `${p.type}:${p.answer}`) ?? null;

test("AUDIT-124: odvod z uvodnim stavkom se reši kot brez njega", () => {
  const brez = vrste("Izračunaj odvod funkcije $f(x) = x^2 e^x$.");
  assert.deepEqual(vrste(UVOD + "Izračunaj odvod funkcije $f(x) = x^2 e^x$."), brez);
  assert.match(brez[0], /^derivative:/);
  assert.match(vrste("Rada bi vadila. Izračunaj odvod funkcije $f(x) = x^3$.")?.[0] ?? "", /^derivative:f'\(x\) = 3x\^\{2\}/);
  // kvadratna enačba z uvodom ostane
  assert.deepEqual(vrste(UVOD + "Reši kvadratno enačbo $x^2 - 5x + 6 = 0$."), vrste("Reši kvadratno enačbo $x^2 - 5x + 6 = 0$."));
});

test("AUDIT-124: uvod ni »samo naloga« (whole) in pripoved z zapisom ni naloga", () => {
  assert.equal(presolve(UVOD + "Izračunaj odvod funkcije $f(x) = x^2 e^x$.", { first: true }).problems[0].whole, false);
  assert.equal(presolve("Danes smo imeli $f(x) = x^2$ pri uri. Ne razumem.", { first: true }), null);
  assert.equal(presolve("Ne razumem odvoda. Pri uri smo imeli $f(x) = x^2$.", { first: true }), null);
});

test("AUDIT-124: učenčev poročani rezultat za uvodom ni naloga, enačbe ostanejo kot na main (pregled #1269)", () => {
  for (const t of [
    "Imam težavo. Odvod mi je prišel $6x + 2$, je to prav?",
    "Imam vprašanje. Odvod $x^2+x$ je $2x+1$, kajne?",
    "Pozdravljeni. Odvod funkcije $f(x) = x^3$ sem izračunal kot $3x^2 + 1$. Je prav?",
    "Pri uri smo delali odvode. Odvod $\\frac{1}{x}$ je $-\\frac{1}{x^2}$?",
    "Imam nalogo. Odvod funkcije $f(x)=x^2$ v točki $x_0 = 3$, potem pa tangenta $y = 6x - 9$.",
    "Ne razumem. Odvod je nekaj čudnega, npr. $f(x) = x^2$ in $g(x) = 2x + 3$.",
  ])
    assert.equal(presolve(t, { first: true }), null, t);
  assert.match(vrste("Zdravo! Odvod sem že razumel, zdaj imam enačbo $x^2 - 5x + 6 = 0$.")?.[0] ?? "", /^equation:/);
  assert.match(vrste("Pozdrav. Odvod $f(x) = x^2$ je $2x$. Kje ima $f$ minimum, pri $2x = 0$?")?.[0] ?? "", /^equation:x = 0/);
});

test("AUDIT-124: za uvodom le glagol naloge, za zapisom le ločilo, reši se samo ta zapis (ponovni pregled #1269)", () => {
  for (const t of ["Živjo. Odvod $3x^2 + 2$ sem dobil. Je prav?", "Pozdravljeni.\n\nOdvod $3x^2 + 2$ mi je prišel, je to prav?", "Hi. Odvod $3x^2+2$ — ali je to pravilno?", "Hvala! Odvod: $2x e^x + x^2 e^x$.", "Ok. Odvod $6x+2$. Je prav?"]) {
    assert.equal(presolve(t, { first: true }), null, t);
    assert.equal(looksLikeTask(t), false, t);
  }
  assert.deepEqual(vrste("Živjo. Odvajaj $f(x) = x^4$. Dobil sem $4x^3$."), ["derivative:f'(x) = 4x^{3}"]);
  assert.match(vrste("Živjo. Odvajaj $\\cos(2x)$.")?.[0] ?? "", /^derivative:/);
});

test("AUDIT-124: skrajšano na zapis iz stavka ni »samo naloga« (whole)", () => {
  const p = presolve("Živjo. Izračunaj $7 \\cdot 8$. Je $54$?", { first: true });
  assert.ok(!p || p.problems.every((x) => !x.whole));
  assert.equal(presolve("Živjo. Odvajaj $x^3$. Je $3x^2$?", { first: true })?.problems[0].whole, false);
});
