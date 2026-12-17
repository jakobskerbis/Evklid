// AUDIT-190: reševanje enačb v javnem kalkulatorju. Vsaka prikazana rešitev mora veljati v izvirni enačbi; enačba,
// ki velja na intervalu, ima za rešitev interval; točna vrednost, ki je dvojna natančnost ne zapiše, ni »=«.
import { test } from "node:test";
import assert from "node:assert/strict";
import { analyze, solutionTex, intervalsTex } from "../../public/graph/scisolve.js";
import { infoFor } from "../../public/graph/sci-info.js";

const an = (s) => analyze(s, { comma: true });
const iv = (s) => an(s).intervals.map((I) => [I.lo, I.loIn, I.hi, I.hiIn]);

test("AUDIT-190: racionalna enačba ni premica ali konstanta iz vzorcev", () => {
  for (const [s, want] of [
    ["1/(1+(x-1000)^2)=1", 1000],
    ["1/(1+(x-2500)^2)=1", 2500],
    ["1/(1+(x+40000)^2)=1", -40000],
  ]) {
    const r = an(s);
    assert.equal(r.kind, "solve", s);
    assert.deepEqual(r.roots, [want], s);
    assert.ok(!r.none && !r.searched, s);
    assert.equal(r.poly ?? null, null, `${s}: števec ni polinom enačbe`);
  }
  // luknje ostanejo izključene, točno
  assert.equal(an("(x^2-1)/(x-1)=2").none, true);
  assert.equal(an("(x-1)^2/(x-1)=0").none, true);
  assert.equal(an("1/(1/x)=0").none, true);
  assert.deepEqual(an("(x^2-1)/(x-1)=3").roots, [2]);
  // rešitev tik ob polu dovolj natančno (AUDIT-080)
  assert.match(solutionTex(an("1/(x^2-4)=10^6")), /2\{,\}000000[23]/);
});

test("AUDIT-190: vsaka rešitev velja v izvirni enačbi", () => {
  const F = { "1/(1+(x-1000)^2)=1": (x) => 1 / (1 + (x - 1000) ** 2) - 1, "x/(x^2-4)=1": (x) => x / (x * x - 4) - 1, "exp(-(x-3)^2)=1": (x) => Math.exp(-((x - 3) ** 2)) - 1 };
  for (const [s, f] of Object.entries(F)) {
    const r = an(s);
    assert.ok(r.roots.length > 0, s);
    for (const x of r.roots) assert.ok(Math.abs(f(x)) < 1e-9, `${s}: ${x}`);
  }
});

test("AUDIT-190: enačba, ki velja na intervalu", () => {
  assert.deepEqual(iv("abs(x)=x"), [[0, true, Infinity, false]]);
  assert.deepEqual(iv("abs(x)=-x"), [[-Infinity, false, 0, true]]);
  assert.deepEqual(iv("floor(x)=0"), [[0, true, 1, false]]);
  assert.deepEqual(iv("abs(x-1)+abs(x+1)=2"), [[-1, true, 1, true]]);
  assert.deepEqual(iv("abs(x-300)=x-300"), [[300, true, Infinity, false]]);
  // osamljena rešitev ob intervalu
  assert.deepEqual(iv("(abs(x)-x)*(x+5)=0"), [
    [-5, true, -5, true],
    [0, true, Infinity, false],
  ]);
  assert.match(intervalsTex(an("abs(x)=x")), /0 \\le x/);
  // posamezne rešitve ostanejo posamezne
  assert.equal(an("x-floor(x)=0,5").kind, "solve");
  assert.equal(an("sin(x)=0").kind, "solve");
});

test("AUDIT-190: neenačba z ulomkom ohrani pol", () => {
  assert.match(intervalsTex(an("(x − 1)/(x + 2) > 0")), /\(-\\infty;\\,-2\) \\cup \(1;\\,\\infty\)/);
});

test("AUDIT-190: brez diskriminante in temena za racionalno enačbo", () => {
  const s = "1/(1+(x-1000)^2)=1";
  const info = infoFor(s, an(s), { comma: true, env: {} });
  const keys = (info?.rows || []).map((r) => r.key);
  assert.ok(!keys.includes("sc.infoDisc") && !keys.includes("sc.infoVertex"), keys.join());
});

test("AUDIT-190: točna vrednost, ki je prikaz ne zapiše, je »≈«", () => {
  assert.equal(an("1/20!+1").est, true);
  assert.equal(an("1/7+1/20!").est, true);
  // točne ostanejo »=«
  for (const s of ["1/3", "2/4", "3/8", "1/3+1/3+1/3", "1e-10+1", "0,1+0,2", "-1/2"]) assert.ok(!an(s).est, s);
});

test("AUDIT-190: podtek eksponentne funkcije ni interval ničel, oddaljeni rob absolutne vrednosti ostane končen", () => {
  for (const s of ["exp(-x^2)=0", "0=exp(-(x-3000)^2)"]) assert.equal(an(s).none, true);
  assert.deepEqual(iv("abs(x-2000000000000)=x-2000000000000"), [[2000000000000, true, Infinity, false]]);
  assert.deepEqual(iv("0=floor(x)"), [[0, true, 1, false]]);
});

test("AUDIT-190: velika sosednja krajišča ostanejo ločena tudi v prikazu", () => {
  for (const comma of [true, false]) {
    const tex = intervalsTex(an("floor(x)=1234567890123"), comma);
    assert.ok(tex.includes("1234567890123") && tex.includes("1234567890124"), tex);
    assert.ok(intervalsTex(an("abs(x-1234567890123)=x-1234567890123"), comma).includes("1234567890123"));
  }
});
