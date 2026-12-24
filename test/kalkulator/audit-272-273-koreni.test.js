// AUDIT-272, AUDIT-273 (P2) in AUDIT-301 (P3, acos x = 0,00001), ChatGPT na #539, ponovljeno 23. 12. 2026.
// Številsko iskanje rešitev enačb (scisolve.js) je kandidata priznalo za ničlo, če je bil |F| majhen glede na večjo
// od sosednjih vrednosti: ob skoku 2^(1/x) pri 0 (2^1000) je bila vsaka vrednost »majhna« (AUDIT-272), na ravnem repu
// tanh x = 1 pa šum zaokrožitve (AUDIT-273). Zaokroženi kandidat 1 je izrinil pravo rešitev 0,99999999995 (AUDIT-301).
// Zdaj prave-nicle.js: merilo je manjša sosednja vrednost, ničla brez menjave predznaka mora biti izrazit minimum,
// točne ničle na asimptoti niso rešitve; nezaokrožen kandidat ostane, kadar zaokroženi ni rešitev.
import { test } from "node:test";
import assert from "node:assert/strict";
import { analyze, solutionTex } from "../../public/graph/scisolve.js";
import { jeNicla } from "../../public/graph/prave-nicle.js";

const resitve = (t) => {
  const r = analyze(t, {});
  assert.equal(r.kind, "solve", t);
  return r.roots;
};
const blizu = (a, b, e = 1e-9) =>
  Math.abs(a - b) <= e * Math.max(1, Math.abs(b));

test("AUDIT-272: točka, kjer enačba ni definirana (skok 2^(1/x)), ni rešitev", () => {
  for (const [t, prav] of [
    ["2^(1/x)=2", [1]],
    ["2^(1/x)=1", []],
    ["2^(1/(x-1))=4", [1.5]],
    ["(1/2)^(1/x)=2", [-1]],
    ["e^(1/(2x-4))=8/5", [2 + 1 / (2 * Math.log(1.6))]],
    ["10^(1/(4x+6))=9/5", [(1 / Math.log10(1.8) - 6) / 4]],
  ]) {
    const r = resitve(t);
    assert.equal(r.length, prav.length, `${t}: ${JSON.stringify(r)}`);
    r.forEach((x, i) =>
      assert.ok(blizu(x, prav[i]), `${t}: ${x} namesto ${prav[i]}`),
    );
  }
});

test("AUDIT-272: Zvezek ne pohvali napačnega koraka in ne graja pravilnega", async () => {
  const { presodiKorak } = await import("../../public/zvezek/evklid-racun.js");
  assert.equal(await presodiKorak("2^(1/x)=2", "x=1"), "prav");
  assert.equal(await presodiKorak("2^(1/(x-1))=4", "x=3/2"), "prav");
  assert.notEqual(await presodiKorak("2^(1/x)=1", "x=0"), "prav");
});

test("AUDIT-273: raven rep (tanh, logistična, x/√(x² + 1)) nima izmišljenih rešitev", () => {
  for (const t of [
    "tanh(x)=1",
    "tanh(x)=1.00000000000001",
    "(e^x-e^(-x))/(e^x+e^(-x))=1",
    "x/sqrt(x^2+1)=1",
    "1/(1+e^(-x))=1",
    "tanh(2x+4)=1.00000000000001",
  ])
    assert.deepEqual(resitve(t), [], t);
  // prava rešitev ob ravnem repu ostane
  assert.ok(blizu(resitve("tanh(x)=0.5")[0], Math.atanh(0.5)));
  assert.equal(resitve("4/x^2+tanh(2x+2)=1").length, 1);
  assert.ok(blizu(resitve("x/sqrt(x^2+8)=1-10^(-9)")[0], 63245.55489, 1e-8));
  // samo funkcija, ki se osi le približa, nima rešitve (»dotik« ni pravi)
  assert.deepEqual(resitve("cos(x)-1/abs(2x-3)=1"), []);
});

test("AUDIT-301: rešitev tik pod 1 (acos, asin, √) se najde in izpiše z dovolj mesti", () => {
  for (const [t, prav, izpis] of [
    ["acos(x)=0.00001", Math.cos(1e-5), "0{,}99999999995"],
    ["sqrt(1-x)=0.00001", 1 - 1e-10, "0{,}9999999999"],
    ["acos(x)=0.001", Math.cos(1e-3), "0{,}9999995"],
    ["asin(x)=pi/2-10^(-7)", Math.cos(1e-7), "0{,}99999999999999"],
  ]) {
    const r = analyze(t, {});
    assert.equal(r.roots.length, 1, t);
    assert.ok(blizu(r.roots[0], prav, 1e-12), `${t}: ${r.roots[0]}`);
    const tex = solutionTex(r);
    assert.ok(tex.includes(izpis), `${t}: ${tex}`);
    assert.ok(
      !/= 1(?![\d{])/.test(tex) && !/\\approx 1$/.test(tex),
      `${t}: ${tex}`,
    );
  }
});

test("prave rešitve ostanejo: dotik, par ob polu, daleč od 0, rob območja, interval", () => {
  assert.deepEqual(resitve("e^x=x+1"), [0]);
  assert.deepEqual(resitve("cos(x)=1"), [0]);
  assert.deepEqual(resitve("abs(x)=0"), [0]);
  const par = resitve("e^(-4x+6)=1/abs(-3x-6)");
  assert.equal(par.length, 3, JSON.stringify(par));
  assert.ok(
    blizu(par[0], -2 - 2.771759e-7, 1e-9) &&
      blizu(par[1], -2 + 2.771776e-7, 1e-9),
  );
  const e = resitve("e^x-1-x=10^(-7)");
  assert.equal(e.length, 2);
  assert.ok(blizu(e[1], 0.00044718026, 1e-6));
  assert.ok(blizu(resitve("ln((x+6)^2)-ln((-x+1)^2)=10^(-7)")[1], 1.4e8, 1e-3));
  assert.deepEqual(resitve("(4x+5)/(2x-4)^2*e^(-x^2)=0"), [-1.25]);
  assert.deepEqual(resitve("sqrt(x)=0"), [0]);
});

test("jeNicla: merilo in ravni del", () => {
  assert.equal(
    jeNicla((x) => 2 ** (1 / x) - 2, -0),
    false,
  );
  assert.equal(
    jeNicla((x) => Math.tanh(x) - 1, 30),
    false,
  );
  assert.equal(
    jeNicla((x) => Math.max(x, 0), -5),
    true,
  ); // pravi interval rešitev (max(x, 0) = 0) ni rep
  assert.equal(
    jeNicla((x) => x * x - 2, Math.SQRT2),
    true,
  );
});

// najdbe neodvisnega pregleda 23. 12. (skoki, daleč od 0, rob območja, neenačbe na repu, bližnje ničle, ožje okno)
test("AUDIT-272/273 pregled: skoki, ploski dotiki, rob območja in tik ob skoku", () => {
  const ima = (t, x, e = 1e-9) =>
    assert.ok(
      resitve(t).some((r) => blizu(r, x, e)),
      `${t}: ${x} manjka v ${resitve(t)}`,
    );
  // ničla ob skoku ali v osamljeni točki
  ima("floor(x)=x", 2);
  ima("ceil(cos(x))=cos(x)", Math.PI / 2, 1e-7);
  ima("floor(e^x)=e^x", Math.LN2, 1e-7);
  ima("floor(ln(x))=ln(x)", Math.E, 1e-7);
  ima("x-floor(x)=cos(x)/e^x", 11.0000000739, 1e-10);
  ima("x-floor(x)=1e-8", 1.00000001, 1e-12);
  assert.ok(!resitve("x-floor(x)=1").length);
  // zelo ploski dotik: daleč od 0 in na ravnem delu okoli 0 (ena rešitev, ne cel ravni del)
  ima("1-cos((x-1e7)/1e7)=0", 1e7);
  ima("(ln(x)-27.6)^2=0", Math.exp(27.6), 1e-6);
  assert.deepEqual(resitve("(1-cos(x/1e6))*e^x=0"), [0]);
  // ožje okno (1000 kritičnih točk) ohrani že najdene rešitve
  ima("(x+95)/sin(x^2)=0", -95);
  // bližnji ničli pri velikem merilu
  ima("1e14*(sin(x)-0.5)*(sin(x)-sin(pi/6+0.001))=0", Math.PI / 6);
  ima(
    "1e14*(sin(x)-0.5)*(sin(x)-sin(pi/6+0.001))=0",
    (5 * Math.PI) / 6 - 0.001,
  );
  // rob območja: prava rešitev tik ob robu da, meja, h kateri se F le bliža, ne
  assert.deepEqual(resitve("sqrt(x)*ln(x)=0"), [1]);
  ima("sqrt(x-4)=1e-5", 4.0000000001, 1e-12);
  // »dotik«, ki os zgreši za manj kot 10⁻¹⁵, a je v dvojni natančnosti še ločljiv, ni rešitev
  assert.ok(
    resitve("x/sqrt(x^2+9)*sin(x)=1").every((r) => Math.abs(r) > 1e8),
    "x/√(x² + 9) · sin x = 1",
  );
  // ceil x = 0 velja na (−1, 0]: ravni del s skokom ni dotik, ne skrči se na −1/2
  assert.notDeepEqual(resitve("ceil(x)=0"), [-0.5]);
  // majhna rešitev se ne izpiše kot »≈ 0«
  assert.match(solutionTex(analyze("sqrt(x)=0.00001", {})), /10\^\{-10\}/);
});

// drugi pregled 23. 12.: F se skoku le bliža (1,9999999999999998 pri floor(x) · x = 2, F(2) = 2), to ni rešitev
test("AUDIT-272 pregled 2: kandidat nekaj ulp od skoka ni rešitev", () => {
  for (const t of [
    "floor(x)*x=2",
    "x*ceil(x)=2",
    "ceil(x)-x=1",
    "floor(x)+x=3",
    "floor(x)+x^3=1",
    "sign(x)+x=1",
    "e^(-x)-sign(x)=2",
    "e^x-ceil(x)=0",
    "2^(1/x)*floor(x)=-1",
    "floor(sqrt(x))=sqrt(x)-1",
  ])
    assert.deepEqual(resitve(t), [], t);
  assert.deepEqual(resitve("sign(x)-x=1"), [-2]);
  assert.equal(resitve("ceil(x)=x^2-1").length, 1);
  assert.ok(blizu(resitve("ceil(x)=x^2-1")[0], Math.sqrt(3)));
  assert.equal(resitve("ceil(x)-atan(x)=1").length, 1);
});

// tretji pregled 23. 12.: skok pri necelem številu, zelo majhna desna stran
test("AUDIT-272 pregled 3: skok pri necelem številu in zelo majhna desna stran", () => {
  for (const t of ["floor(2*x)*x=3", "floor(2*x)*x=10", "ceil(2*x)*x=1"])
    assert.deepEqual(resitve(t), [], t);
  assert.deepEqual(resitve("sign(x-0.5)*x=0.5"), [-0.5]);
  assert.deepEqual(resitve("round(x)*x=3"), [1.5]);
  assert.ok(blizu(resitve("e^x=1e-300")[0], Math.log(1e-300)));
  assert.ok(blizu(resitve("e^x=1e-310")[0], -713.801378828, 1e-9));
  assert.equal(resitve("e^(-x^2)=1e-300").length, 2);
});

test("AUDIT-273 pregled: neenačbe na ravnem repu", () => {
  const iv = (t) => {
    const r = analyze(t, {});
    assert.equal(r.kind, "ineq", t);
    return r.intervals;
  };
  const R = [{ lo: -Infinity, loIn: false, hi: Infinity, hiIn: false }];
  assert.deepEqual(iv("x/sqrt(x^2+1)>=1"), []);
  assert.deepEqual(iv("tanh(x)>=1"), []);
  assert.deepEqual(iv("x/sqrt(x^2+1)<1"), R);
  assert.deepEqual(iv("tanh(x)<1"), R);
  assert.deepEqual(iv("e^(-x^2)<=0"), []);
  // ravni del zaradi podkoračitve (e^(−x²) = 0 za |x| > 27) ne ustavi iskanja pri −90
  assert.deepEqual(iv("x*e^(-x^2)>0"), [
    { lo: 0, loIn: false, hi: Infinity, hiIn: false },
  ]);
  assert.deepEqual(iv("e^(-x^2)*tanh(-4x-4)>0"), [
    { lo: -Infinity, loIn: false, hi: -1, hiIn: false },
  ]);
  assert.deepEqual(iv("x^2*e^(-x^2)<=0"), [
    { lo: 0, loIn: true, hi: 0, hiIn: true },
  ]);
  // e^(5 − x) − x·e^(−x) je med 745 in 750 pozitivna le zaradi podkoračitve: rešitev ostane [e⁵, ∞), 745 ni ničla
  assert.equal(iv("e^(-x+5)<=x*e^(-x)")[0].hi, Infinity);
  assert.equal(resitve("e^(-x+5)=x*e^(-x)").length, 1);
});
