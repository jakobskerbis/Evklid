// AUDIT-271 (P1, ChatGPT na #539, komentar 7886556055; ponovljeno 23. 12. 2026): neenačba s sodim polom.
// 1/(x − 1)² > 4 je dala »ni rešitve«, 1/(x − 1)² > 0 pa »vsa števila«: predznak se v polu ne spremeni, zato ga mreža
// ni našla, preizkusna točka sredi odseka pa je padla točno vanj. Zdaj criticalPoints najde sodi pol (dotiki-poli.js),
// pol ni nikoli rešitev, odsek pa presodi večina treh preizkusnih točk. Enako v Zvezku (presodiKorak).
import { test } from "node:test";
import assert from "node:assert/strict";
import { analyze } from "../../public/graph/scisolve.js";

const I = Infinity;
// vnos → pričakovani intervali [lo, loIn, hi, hiIn]
const PRIMERI = [
  ["1/(x-1)^2>4", [[0.5, false, 1, false], [1, false, 1.5, false]]],
  ["1/x^2>4", [[-0.5, false, 0, false], [0, false, 0.5, false]]],
  ["4/x^2>1", [[-2, false, 0, false], [0, false, 2, false]]],
  ["1/x^2>=1", [[-1, true, 0, false], [0, false, 1, true]]],
  ["1/x^2>0", [[-I, false, 0, false], [0, false, I, false]]],
  ["1/(x-1)^2>0", [[-I, false, 1, false], [1, false, I, false]]],
  ["(x+1)/(x-2)^2>0", [[-1, false, 2, false], [2, false, I, false]]],
  ["x^2/(x-1)^2>=0", [[-I, false, 1, false], [1, false, I, false]]],
  ["1/(x-3)^2>1", [[2, false, 3, false], [3, false, 4, false]]],
  ["1/(x-2)^2<0", []],
  ["1/x^4>16", [[-0.5, false, 0, false], [0, false, 0.5, false]]],
  ["1/abs(x)>1", [[-1, false, 0, false], [0, false, 1, false]]],
  ["ln(x^2)<0", [[-1, false, 0, false], [0, false, 1, false]]],
  ["1/(x^2-1)^2>0", [[-I, false, -1, false], [-1, false, 1, false], [1, false, I, false]]],
  // ničli sta en korak mreže (0,01) od pola: sosednja vzorca imata drug predznak (pregled #1644)
  ["1/x^2>10000", [[-0.01, false, 0, false], [0, false, 0.01, false]]],
  ["ln(abs(x))+5<0", [[-Math.exp(-5), false, 0, false], [0, false, Math.exp(-5), false]]],
  // hitro nihanje ni pol (pregled #1644: prej izključen x ≈ ±96,2567)
  ["cos(65.21x)+2>0", [[-I, false, I, false]]],
  ["cos(64.5x)>-2", [[-I, false, I, false]]],
  // ozek pas ob polu cel med dvema vzorcema mreže (drugi pregled #1644): prej ∅
  ["1/x^2>1000000", [[-0.001, false, 0, false], [0, false, 0.001, false]]],
  // skok in ploska konica nista pol (drugi pregled #1644)
  ["floor(x)+1/(x^2+1)>-5", [[-5, true, I, false]]],
  ["1-abs(x)^0.1>0", [[-1, false, 1, false]]],
  ["1-abs(x)^0.04>0", [[-1, false, 1, false]]],
  // končna, a strma funkcija ni pol (tretji pregled #1644)
  ["ln(abs(x)+10^(-10))>-30", [[-I, false, I, false]]],
  ["1/(x^2+10^(-14))>1", [[-1, false, 1, false]]],
  ["ln(abs(x-1/3))<0", [[-2 / 3, false, 1 / 3, false], [1 / 3, false, 4 / 3, false]]],
  // nedefinirana sredina odseka: pol (preliv v ∞ okoli 0), ki ga mreža ne vidi, ni rešitev; odsek okoli njega je
  ["e^(1/x^2)>2", [[-1 / Math.sqrt(Math.LN2), false, 0, false], [0, false, 1 / Math.sqrt(Math.LN2), false]]],
];

const blizu = (a, b) => (a === b ? true : Math.abs(a - b) <= 1e-9 * Math.max(1, Math.abs(b)));
const opis = (iv) => iv.map((r) => `${r.loIn ? "[" : "("}${r.lo}; ${r.hi}${r.hiIn ? "]" : ")"}`).join(" ∪ ");

test("AUDIT-271: sodi pol ni rešitev, odseka ob njem sta prav presojena", () => {
  for (const [vnos, prav] of PRIMERI) {
    const r = analyze(vnos, { vars: {}, comma: true });
    assert.equal(r.kind, "ineq", vnos);
    const ok =
      r.intervals.length === prav.length &&
      r.intervals.every((iv, i) => blizu(iv.lo, prav[i][0]) && iv.loIn === prav[i][1] && blizu(iv.hi, prav[i][2]) && iv.hiIn === prav[i][3]);
    assert.ok(ok, `${vnos}: dobil ${opis(r.intervals)}`);
  }
});

test("AUDIT-271: pol pri iracionalnem številu in v trigonometrični neenačbi", () => {
  // 1/(x − √2)² > 1: (√2 − 1; √2) ∪ (√2; √2 + 1), prej en interval s polom √2 v sredini
  const a = analyze("1/(x-sqrt(2))^2>1", { vars: {}, comma: true }).intervals;
  assert.equal(a.length, 2, opis(a));
  assert.ok(blizu(a[0].hi, Math.SQRT2) && blizu(a[1].lo, Math.SQRT2) && !a[0].hiIn && !a[1].loIn, opis(a));
  // pol √2 med ničlama √2 ± 0,005 (daleč od pola je |f| večja kot ob njem)
  const b = analyze("1/(x-sqrt(2))^2>40000", { vars: {}, comma: true }).intervals;
  assert.equal(b.length, 2, opis(b));
  assert.ok(blizu(b[0].hi, Math.SQRT2) && blizu(b[1].lo, Math.SQRT2), opis(b));
  // pol reda 1/3 pri √2 ob hitrem nihanju (pregled #1644): √2 ni v rešitvi
  const c = analyze("1/abs(x-sqrt(2))^(1/3)+sin(150x)>4", { vars: {}, comma: true }).intervals;
  assert.equal(c.length, 2, opis(c));
  assert.ok(blizu(c[0].hi, Math.SQRT2) && blizu(c[1].lo, Math.SQRT2) && !c[0].hiIn && !c[1].loIn, opis(c));
  // tg² x > 1 na eni periodi: (π/4; π/2) ∪ (π/2; 3π/4) ∪ (5π/4; 3π/2) ∪ (3π/2; 7π/4); prej je manjkal del okoli π/2
  const t = analyze("tan(x)^2>1", { vars: {}, comma: true });
  const meje = t.intervals.flatMap((iv) => [iv.lo, iv.hi]).map((x) => x / Math.PI);
  assert.deepEqual(meje.map((x) => Math.round(x * 4)), [1, 2, 2, 3, 5, 6, 6, 7], opis(t.intervals));
  // 1/sin² x > 4: (0; π/6) ∪ (5π/6; π) ∪ (π; 7π/6) ∪ (11π/6; 2π); prej je manjkal odsek okoli π
  const s = analyze("1/sin(x)^2>4", { vars: {}, comma: true }).intervals;
  assert.equal(s.length, 4, opis(s));
  assert.ok(s.every((iv) => !iv.loIn && !iv.hiIn), opis(s));
});

test("AUDIT-271: pol zunaj ±100 ni rešitev", () => {
  // tam pola ne iščemo; sredina odseka pade nanj in ostane zunaj rešitve
  for (const vnos of ["1/(x-150)^2>4", "1/(x-1000)^2>1"]) {
    const r = analyze(vnos, { vars: {}, comma: true });
    assert.ok(r.intervals.every((iv) => !(iv.lo < 150 && iv.hi > 150) && !(iv.lo < 1000 && iv.hi > 1000)), `${vnos}: ${opis(r.intervals)}`);
  }
});

test("AUDIT-271: pravilnih rešitev brez pola se popravek ne dotakne", () => {
  // lih pol (menjava predznaka) in dotikališče (dvojna ničla) ostaneta, kot sta bila
  assert.deepEqual(analyze("1/(x-1)>0", { vars: {}, comma: true }).intervals, [{ lo: 1, loIn: false, hi: Infinity, hiIn: false }]);
  assert.deepEqual(analyze("(x-1)^2>0", { vars: {}, comma: true }).intervals, [
    { lo: -Infinity, loIn: false, hi: 1, hiIn: false },
    { lo: 1, loIn: false, hi: Infinity, hiIn: false },
  ]);
  assert.deepEqual(analyze("1/(x^2+1)>1/2", { vars: {}, comma: true }).intervals, [{ lo: -1, loIn: false, hi: 1, hiIn: false }]);
  // enačbe uporabljajo isto iskanje kritičnih točk, a brez polov: 1/x² = 4 ima rešitvi ±1/2, 0 ni med njimi
  const e = analyze("1/x^2=4", { vars: {}, comma: true });
  assert.deepEqual(e.roots.map((x) => x.re ?? x), [-0.5, 0.5]);
});

test("AUDIT-271: Zvezek presodi korak pri neenačbi s sodim polom", async () => {
  const { presodiKorak } = await import("../../public/zvezek/evklid-racun.js");
  assert.equal(await presodiKorak("1/x^2>1", "0<x^2<1"), "prav");
  assert.equal(await presodiKorak("1/(x-1)^2>4", "0<abs(x-1)<1/2"), "prav");
  assert.equal(await presodiKorak("1/x^2>1", "x^2<0"), "narobe");
  assert.equal(await presodiKorak("1/(x-1)^2>4", "abs(x-1)<1/2"), "narobe");
});
