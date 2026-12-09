// Najdbe AUDIT-127 do AUDIT-132 (neodvisna preverjevalca PR #1262, predaja profila B 2. 12. 2026): decimalna vejica
// v besedilu naloge, v sistemih in intervalih, odpravljiva singularnost, en zaokrožen koren za dva, zaokrožene
// periodične rešitve in neberljiv člen seznama rešitev. Skener reče »Napačno« le z dokazom in »Preverjeno« le z dokazom.
import { test, after } from "node:test";
import assert from "node:assert/strict";
import { verifyAi } from "../../public/scan/verify.js";
import { verifyAiFull } from "../../server/scan.js";
import { casAvailable, casStop } from "../../server/cas.js";

const HAVE = await casAvailable();
after(() => casStop());
const eq = (solutions) => ({ kind: "equation", variable: "x", solutions });
const sys = (solutions) => ({ kind: "system", solutions });
const neq = (value) => ({ kind: "inequality", variable: "x", value });
// oba motorja: s SymPy (če je na voljo) in brez (izpad Pythona)
const motorji = HAVE ? [true, false] : [false];
const st = async (t, sol, cas) => (await verifyAiFull(t, sol, { cas })).status;
const NI_SODBE = ["unverified"];
const POTRJENO = ["verified", "partial", "numeric"];

test("AUDIT-127: decimalna vejica v besedilu naloge", async () => {
  for (const cas of motorji) {
    const m = cas ? "SymPy" : "lokalno";
    // »log(x+0,5)«: log ima lahko dva argumenta (osnova), zato koda ne sodi, ne glede na odgovor
    for (const s of ["1/2", "0,5", "0.5"]) assert.ok(NI_SODBE.includes(await st("log(x+0,5)=0", eq([s]), cas)), `${m} log ${s}`);
    // funkcija z enim argumentom in vejica na vrhnji ravni: decimalna
    assert.ok(POTRJENO.includes(await st("sin(pi*x)=0,5", eq(["1/6+2k", "5/6+2k"]), cas)), `${m} sin`);
    assert.ok(POTRJENO.includes(await st("arcsin(0,5)", { kind: "arith", value: "30°" }, cas)), `${m} arcsin`);
    assert.ok(POTRJENO.includes(await st("sqrt(x+0,25)=1,5", eq(["2"]), cas)), `${m} sqrt`);
    // kontrole: napačen odgovor ostane »Napačno«
    assert.equal(await st("sin(pi*x)=0,5", eq(["1/3+2k", "2/3+2k"]), cas), "wrong", `${m} sin napačno`);
    assert.equal(await st("arcsin(0,5)", { kind: "arith", value: "45°" }, cas), "wrong", `${m} arcsin napačno`);
    assert.equal(await st("sqrt(x+0,25)=1,5", eq(["3"]), cas), "wrong", `${m} sqrt napačno`);
    // dva argumenta: vejica je ločilo, ne decimalna
    assert.ok(!POTRJENO.includes(await st("Mod(7,3)", { kind: "arith", value: "4" }, cas)), `${m} Mod`);
    if (cas) assert.equal(await st("Mod(7,3)", { kind: "arith", value: "4" }, cas), "wrong", "Mod s SymPy");
    // neznano ime (pregled 1): vejica je lahko ločilo, zato pravilen odgovor ni »Napačno«
    for (const [t, v] of [["binom(5,2)", "10"], ["GCD(12,18)", "6"], ["pow(2,3)", "8"], ["hypot(3,4)", "5"], ["nthroot(8,3)", "2"]]) {
      assert.notEqual(await st(t, { kind: "arith", value: v }, cas), "wrong", `${m} ${t}`);
    }
    assert.notEqual(await st("binom(5,2)*x=20", eq(["2"]), cas), "wrong", `${m} binom enačba`);
  }
});

test("AUDIT-128: decimalna vejica v rešitvi sistema in v krajišču intervala", async () => {
  for (const cas of motorji) {
    const m = cas ? "SymPy" : "lokalno";
    // zaokrožena rešitev sistema: SymPy jo potrdi numerično; lokalno se ujema le v toleranci, kar ni dokaz (»Nepreverjeno«)
    const ok128 = cas ? POTRJENO : NI_SODBE;
    assert.ok(ok128.includes(await st("3x+3y=2; x-y=0", sys(["x=0,33; y=0,33"]), cas)), `${m} sistem z vejico`);
    assert.ok(ok128.includes(await st("3x+3y=2; x-y=0", sys(["x=0.33; y=0.33"]), cas)), `${m} sistem s piko`);
    assert.ok(POTRJENO.includes(await st("3x<1", neq("(-oo, 0,33)"), cas)), `${m} interval`);
    // zapis »x < 0,33«: SymPy krajišče primerja točno, zato brez lokalnega dokaza ni »Napačno«
    assert.notEqual(await st("3x<1", neq("x<0,33"), cas), "wrong", `${m} neenačba`);
    // kontrole: zaokrožitev, ki je preveč stran, ni potrjena (s SymPy »Napačno«); »(0,1)« ostane interval od 0 do 1
    for (const r of ["x=0,4; y=0,4", "x=0,35; y=0,31"]) {
      if (cas) assert.equal(await st("3x+3y=2; x-y=0", sys([r]), cas), "wrong", `${m} sistem napačno ${r}`);
      else assert.ok(!POTRJENO.includes(await st("3x+3y=2; x-y=0", sys([r]), cas)), `${m} sistem napačno ${r}`);
    }
    // lokalno: enačba, ki ne velja niti v toleranci, ostane »Napačno«
    if (!cas) assert.equal(await st("x+y=1; 2x-y=0", sys(["x=0,5; y=0,5"]), cas), "wrong", `${m} sistem daleč`);
    // krajišče, ki je dlje od pol zadnjega mesta, ostane »Napačno« (pregled 1)
    if (cas) assert.equal(await st("3x<1", neq("x<0.5"), cas), "wrong", "SymPy x<0.5");
    assert.ok(!POTRJENO.includes(await st("3x<1", neq("x<0.5"), cas)), `${m} x<0.5`);
    if (cas) assert.equal(await st("x^2>2", neq("x<-1.41 ali x>1.5"), cas), "wrong", "SymPy x>1.5");
    // pravilni odgovori, ki niso iz golih števil ali imajo krajišče na meji območja, niso »Napačno« (pregled 3)
    for (const [t, v] of [["e^x>2.5", "x>ln(2.5)"], ["x^2<2.5", "-sqrt(2.5)<x<sqrt(2.5)"], ["3x<1", "x<3.3e-1"], ["sin(x)>0.5", "0.52+6.28k<x<2.62+6.28k"], ["sqrt(3x-1)<1", "0.33<=x<0.67"], ["log(3x-1)<0", "0.33<x<0.67"], ["x^2<2", "-1.41<x<1.41"], ["ln(abs(3x-1))<0", "0<x<0.33 ali 0.33<x<0.67"], ["ln((3x-1)^2)<0", "0<x<0.33 ali 0.33<x<0.67"]]) {
      assert.notEqual(await st(t, neq(v), cas), "wrong", `${m} ${t} ${v}`);
    }
    assert.equal(await st("3x<1", neq("(-oo, 0,5)"), cas), "wrong", `${m} interval napačno`);
    assert.ok(POTRJENO.includes(await st("1/x>1", neq("(0,1)"), cas)), `${m} (0,1)`);
  }
});

test("AUDIT-129: vrednost, pri kateri je imenovalec 0, ni rešitev", async () => {
  for (const cas of motorji) {
    const m = cas ? "SymPy" : "lokalno";
    assert.equal(await st("(x-2)^2/(x-2)=0", eq(["2"]), cas), "wrong", m);
    assert.equal(await st("x^2/x=0", eq(["0"]), cas), "wrong", m);
    assert.equal(await st("x+1/(x-1)=1+1/(x-1)", eq(["1"]), cas), "wrong", m);
    // kontrole: prava rešitev ostane, »ni rešitve« ni »Napačno«
    assert.ok(POTRJENO.includes(await st("(x^2-2x)/x=0", eq(["2"]), cas)), `${m} prava rešitev`);
    // »ni rešitve« je pravilno: SymPy po krajšanju trdi, da manjka 0, a pri 0 je imenovalec 0
    assert.notEqual(await st("x^2/x=0", eq([]), cas), "wrong", `${m} ni rešitve`);
  }
  // lokalno je to točen dokaz (imenovalec je točno 0)
  const r = verifyAi("x^2/x=0", eq(["0"]));
  assert.equal(r.status, "wrong");
  assert.equal(r.zunajObmocja, true);
  // zaokrožena vrednost ni točen dokaz
  assert.notEqual(verifyAi("1/(x-1.0001)=5", eq(["1.2001"])).zunajObmocja, true);
});

test("AUDIT-130: en zaokrožen koren za dva bližnja korena ni potrjen", async () => {
  for (const cas of motorji) {
    const m = cas ? "SymPy" : "lokalno";
    for (const s of ["0,3", "0.3"]) assert.ok(!POTRJENO.includes(await st("(x-0.31)*(x-0.34)=0", eq([s]), cas)), `${m} ${s}`);
    // kontrola: oba korena ostaneta potrjena
    assert.ok(POTRJENO.includes(await st("(x-0.31)*(x-0.34)=0", eq(["0.31", "0.34"]), cas)), `${m} oba`);
  }
});

test("AUDIT-131: zaokrožene periodične rešitve niso »Napačno«", async () => {
  for (const cas of motorji) {
    const m = cas ? "SymPy" : "lokalno";
    for (const t of ["sin(pi*x)=0,5", "sin(pi*x)=0.5"]) assert.ok(POTRJENO.includes(await st(t, eq(["0.17+2k", "0.83+2k"]), cas)), `${m} ${t}`);
    assert.ok(POTRJENO.includes(await st("cos(x)=0,5", eq(["1.05+2*k*pi", "-1.05+2*k*pi"]), cas)), `${m} cos`);
    // kontrole: preveč zaokroženo ali manjkajoča veja ostane »Napačno«
    assert.equal(await st("sin(pi*x)=0.5", eq(["0.25+2k", "0.75+2k"]), cas), "wrong", `${m} 0.25`);
    assert.equal(await st("cos(x)=0.5", eq(["1.05+2*k*pi"]), cas), "wrong", `${m} manjka veja`);
    // pregled 2: pol (asimptota) ni ničla in ena družina ne pokrije dveh ničel
    assert.equal(await st("tan(x)=1", eq(["pi/2+k*pi"]), cas), "wrong", `${m} asimptota`);
    assert.ok(!POTRJENO.includes(await st("sin(pi*x)=0.99", eq(["0.5+2k"]), cas)), `${m} ena družina za dve ničli`);
  }
});

test("AUDIT-132: neberljiv člen seznama rešitev ni izpuščen", async () => {
  for (const cas of motorji) {
    const m = cas ? "SymPy" : "lokalno";
    assert.ok(NI_SODBE.includes(await st("2^x=10", eq(["x∈{√2}", "3.32"]), cas)), `${m} množica`);
    assert.ok(NI_SODBE.includes(await st("x^2=2", eq(["pi\nx_2=1 000.", "x_1=1.41", "$2k ∨ 1.000$"]), cas)), `${m} seznam`);
    // »ni rešitve« je berljiv odgovor (pregled 2)
    // »ni rešitve« ni neberljiv člen (pregled 2): SymPy ga potrdi, lokalno ostane, kot je bil (ni »Napačno«)
    assert.ok((cas ? POTRJENO : NI_SODBE).includes(await st("x^2=-1", eq(["ni rešitve"]), cas)), `${m} ni rešitve`);
    // kontrole: berljivi zapisi ostanejo, kot so bili
    // »±2« lokalno ni berljiv že od prej (»Nepreverjeno«), SymPy ga potrdi; nikoli ni »Napačno«
    assert.ok((cas ? POTRJENO : NI_SODBE).includes(await st("x^2=4", eq(["x_{1,2} = ±2"]), cas)), `${m} ±`);
    assert.ok((cas ? POTRJENO : [...POTRJENO, ...NI_SODBE]).includes(await st("x^2-5x+6=0", eq(["x_1=2,x_2=3"]), cas)), `${m} seznam v nizu`);
    assert.ok((cas ? POTRJENO : [...POTRJENO, ...NI_SODBE]).includes(await st("x^2=2000000", eq(["≈1414", "≈-1414"]), cas)), `${m} ≈`);
  }
});
