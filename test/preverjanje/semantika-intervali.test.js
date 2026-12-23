// AUDIT-254 (20. 12. 2026, #539): interval rešitev ni seznam vzorčenih točk; ConditionSet ni sodba.
import { test, after } from "node:test";
import assert from "node:assert/strict";
import { analyze, intervalsTex } from "../../public/graph/scisolve.js";
import { exactPiecewiseEquation } from "../../public/graph/intervali-enacbe.js";
import { verifyAiFull } from "../../server/scan.js";
import { casAvailable, casCheck, casStop } from "../../server/cas.js";

const HAVE = await casAvailable();
after(() => casStop());
const skip = !HAVE && "SymPy ni na voljo";
const equation = (n) => `abs(${n}*x-1)+abs(${n}*x+1)`;
const q = (p, d) => ({ p: String(p), q: String(d) });
const iv = (lo, hi) => ({ lo, loIn: Number.isFinite(lo), hi, hiIn: Number.isFinite(hi) });

test("AUDIT-254: kalkulator: celotno zaprto korito, tudi z racionalnima krajiščema", () => {
  for (const n of [2, 3]) {
    const r = analyze(`${equation(n)}=2`);
    assert.equal(r.kind, "ineq");
    assert.equal(r.exactEndpoints, true);
    assert.deepEqual(r.intervals, [{ ...iv(-1/n, 1/n), loQ: q(-1,n), hiQ: q(1,n) }]);
    const a = `-\\frac{1}{${n}}`, b = `\\frac{1}{${n}}`;
    assert.ok(intervalsTex(r, true).includes(`[${a};\\,${b}]`));
    assert.ok(intervalsTex(r, false).includes(`[${a},\\,${b}]`));
  }
  assert.deepEqual(analyze("abs(x-1)+abs(x+1)=2").intervals, [iv(-1,1)]);
  assert.deepEqual(analyze("abs(1-2*x)+abs(2*x+1)=2").intervals, [{ ...iv(-0.5,0.5), loQ:q(-1,2), hiQ:q(1,2) }]);
  assert.deepEqual(analyze("floor(x)=2").intervals, [{ ...iv(2,3), hiIn:false }]);
  assert.deepEqual(analyze("abs(3*x-1)-abs(3*x+1)=2").intervals, [{ ...iv(-Infinity,-1/3), hiQ:q(-1,3) }]);
  assert.deepEqual(analyze(`${equation(2)}=1`).roots, []);
  const points = analyze(`${equation(3)}=4`);
  assert.equal(points.kind,"solve");
  assert.deepEqual(points.roots, [-2/3,2/3]);
  assert.deepEqual(points.xf, [q(-2,3),q(2,3)]);
});

test("AUDIT-254: kalkulator: različna racionalna preloma, ki se zlijeta, nista točen interval", () => {
  const num = (v, raw = String(v)) => ({ k:"num", v, raw });
  const x = { k:"var", name:"x" };
  const bin = (k,a,b) => ({ k,a,b });
  const abs = (a) => ({ k:"call", f:"abs", args:[a] });
  // Oba spodnja preloma sta tik pod 1 in se v Number zlijeta.
  const a = abs(bin("-", bin("*",num(9007199254740991),x),num(9007199254740990)));
  const b = abs(bin("-", bin("*",num(9007199254740990),x),num(9007199254740989)));
  assert.equal((9007199254740990/9007199254740991),(9007199254740989/9007199254740990));
  assert.equal(exactPiecewiseEquation([bin("+",a,b),num(0)],"x",{}),null);
});

test("AUDIT-254: CAS: točen interval, napačna krajišča, prazna množica, unija in R", { skip }, async () => {
  const ineq = (e,c) => casCheck("ineq",[e,"x",c]);
  for (const n of [2,3]) {
    const e = `${equation(n)}<=2`;
    const right = `[-1/${n}, 1/${n}]`;
    const r = await ineq(e,right);
    assert.equal(r.ok,true, JSON.stringify(r));
    assert.equal(r.how,"symbolic");
    for (const wrong of [`(-1/${n}, 1/${n}]`,`[-1/${n}, 1/${n})`,`[-1/${n}, 0]`,`[-1, 1]`,`{-1/${n}, 1/${n}}`,"none","all"]) {
      assert.equal((await ineq(e,wrong)).ok,false,wrong);
    }
  }
  assert.equal((await ineq(`${equation(2)}<=2`,"[-0.5, 0.5]")).ok,true);
  assert.equal((await ineq(`${equation(2)}<2`,"none")).ok,true);
  assert.equal((await ineq(`${equation(2)}>2`,"(-oo, -1/2) U (1/2, oo)")).ok,true);
  assert.equal((await ineq(`${equation(2)}>=2`,"all")).ok,true);
  assert.equal((await ineq("abs(2*x)<=1","[-1/2, 1/2]")).ok,true);
});

test("AUDIT-254: CAS: ConditionSet ni zavrnitev niti potrditev", { skip }, async () => {
  const r = await casCheck("ineq",["x+sin(x)>0","x","x>0"]);
  assert.equal(r.ok,null,JSON.stringify(r));
});

test("AUDIT-254: enotna semantika: enakost in neenačba imata isto množico, točke niso popolna rešitev", { skip }, async () => {
  const e = equation(2), r = analyze(`${e}=2`), i = analyze(`${e}<=2`);
  assert.equal(r.kind,"ineq");
  assert.equal(i.kind,"ineq");
  assert.deepEqual(r.intervals.map(({lo,loIn,hi,hiIn})=>({lo,loIn,hi,hiIn})),[iv(-0.5,0.5)]);
  assert.equal(i.intervals.length,1);
  assert.ok(Math.abs(i.intervals[0].lo+0.5)<1e-8 && Math.abs(i.intervals[0].hi-0.5)<1e-8);
  assert.equal(i.intervals[0].loIn,true);
  assert.equal(i.intervals[0].hiIn,true);
  const correct = await casCheck("korak",[`${e}=2`,"-1/2<=x<=1/2","x"]);
  assert.equal(correct.ok,true,JSON.stringify(correct));
  assert.equal(correct.vrsta,"ekvivalenca");
  assert.equal(correct.how,"symbolic");
  const eleven = Array.from({length:11},(_,k)=>`${k-5}/10`);
  const incomplete = await casCheck("solve",[`${e}=2`,"x",eleven.join(", ")]);
  assert.notEqual(incomplete.ok,true,JSON.stringify(incomplete));
  const missing = await casCheck("korak",[`${e}=2`,"x=-1/2 ali x=1/2","x"]);
  assert.equal(missing.ok,false,JSON.stringify(missing));
  const check = (value) => verifyAiFull(`${e}<=2`,{kind:"inequality",variable:"x",value});
  assert.equal((await check("[-1/2, 1/2]")).status,"verified");
  assert.equal((await check("(-1/2, 1/2)")).status,"wrong");
});

test("AUDIT-254: kalkulator: neenačbe z |…| po isti točni poti (pregled #1574)", async () => {
  // main: [−33/100; 33/100] in [1/10; 19/100]; pri > celo napačna unija
  const ex = (s) => analyze(s).intervals.map(({ lo, loIn, hi, hiIn }) => ({ lo, loIn, hi, hiIn }));
  assert.deepEqual(ex("abs(3*x-1)+abs(3*x+1)<=2"), [iv(-1/3, 1/3)]);
  assert.deepEqual(ex("abs(x-0.1)+abs(x-0.2)<=0.1"), [iv(0.1, 0.2)]);
  assert.deepEqual(ex("1/2*abs(2*x-4)+1/2*abs(-2*x-7/3)>19/6"), [{ ...iv(-Infinity, -7/6), hiIn: false }, { ...iv(2, Infinity), loIn: false }]);
  assert.deepEqual(ex("abs(x)>0"), [{ ...iv(-Infinity, 0), hiIn: false }, { ...iv(0, Infinity), loIn: false }]);
  assert.deepEqual(ex("abs(x)<=0"), [iv(0, 0)]);
  assert.deepEqual(ex("abs(x-1)+abs(x+1)<2"), []);
  assert.deepEqual(ex("x^2-abs(x)<0"), [{ ...iv(-1, 0), loIn: false, hiIn: false }, { ...iv(0, 1), loIn: false, hiIn: false }]);
  assert.deepEqual(analyze("abs(3*x-1)+abs(3*x+1)<2").intervals, []);
  // »≠« ne gre po točni poti (pregled lastnika kalkulatorja): vse razen 0 in 1 oziroma razen 1
  assert.deepEqual(ex("abs(2*x-1)!=1"), [{ ...iv(-Infinity, 0), hiIn: false }, { ...iv(0, 1), loIn: false, hiIn: false }, { ...iv(1, Infinity), loIn: false }]);
  assert.deepEqual(ex("abs(x-1)!=0"), [{ ...iv(-Infinity, 1), hiIn: false }, { ...iv(1, Infinity), loIn: false }]);
  assert.ok(intervalsTex(analyze("abs(3*x-1)+abs(3*x+1)<=2"), true).includes("[-\\frac{1}{3};\\,\\frac{1}{3}]"));
  // Zvezek: prehod enačba → neenačba ni več lažno »narobe«, približna krajišča niso »prav«
  const { presodiKorak } = await import("../../public/zvezek/evklid-racun.js");
  assert.equal(await presodiKorak("abs(3*x-1)+abs(3*x+1)=2", "abs(3*x-1)+abs(3*x+1)<=2"), "prav");
  assert.equal(await presodiKorak("abs(3*x-1)+abs(3*x+1)<=2", "-1/3<=x<=1/3"), "prav");
  assert.equal(await presodiKorak("abs(3*x-1)+abs(3*x+1)<=2", "-0.33<=x<=0.33"), "narobe");
});
