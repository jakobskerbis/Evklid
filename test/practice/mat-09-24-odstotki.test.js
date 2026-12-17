// MAT-09, MAT-24 (nit »Odpravi matematične napake in uskladi jedro«, 17. 12. 2026): odstotki in ulomki v Vadnici.
// Pri nalogi brez enote je »35 %« = 0,35 (prej napačno »100-krat prevelik«), »0,35 %« = 0,0035 (prej pravilno);
// okrajšan ulomek »7/20« je končen odgovor (prej »izračunaj do konca«). Naloga v odstotkih: »0,35« je opomba o zapisu.
import { test } from "node:test";
import assert from "node:assert/strict";
import { checkAnswer } from "../../server/practice/check.js";
import * as MATH from "../../public/graph/math.js";

const sodba = (ans, text, vnos) => {
  const r = checkAnswer(ans, vnos, { convert: true, text, math: MATH });
  return r.kind === "correct" || r.kind === "wrong" ? r.kind : `${r.kind}:${r.code}`;
};
const VERJ = "Luka zadene tarčo z verjetnostjo $0{,}7$, Žan pa z verjetnostjo $0{,}5$. Oba ustrelita enkrat. Kolikšna je verjetnost, da oba zadeneta?";

test("MAT-09: naloga brez enote, odstotek je delež", () => {
  const a = { type: "number", value: 0.35 };
  for (const v of ["0,35", "35 %", "35%", "350 ‰", "7/20", "7 : 20"]) assert.equal(sodba(a, VERJ, v), "correct", v);
  for (const v of ["0,35 %", "3,5 %", "-7/20"]) assert.equal(sodba(a, VERJ, v), "wrong", v);
  assert.equal(sodba(a, VERJ, "14/40"), "format:chk.quotient"); // neokrajšan ulomek: še izračunaj
  // zahteva po decimalnem zapisu: opomba o zapisu, ne napaka
  const dec = `${VERJ} Vpiši kot decimalno število.`;
  assert.equal(sodba(a, dec, "0,35"), "correct");
  assert.equal(sodba(a, dec, "35 %"), "format:chk.decimalForm");
  assert.equal(sodba(a, dec, "7/20"), "format:chk.quotient");
  assert.equal(sodba(a, dec, "0,35 %"), "wrong");
  // z zaokroževanjem: odstotek prav, ulomek ostane »izračunaj do konca«
  const zaokr = { type: "number", value: 0.33, decimals: 2 };
  assert.equal(sodba(zaokr, "Kolikšna je verjetnost? Zaokroži na dve decimalki.", "33 %"), "correct");
  assert.equal(sodba(zaokr, "Kolikšna je verjetnost? Zaokroži na dve decimalki.", "1/3"), "format:chk.quotient");
});

test("MAT-09: ulomek, prepisan iz naloge, ali račun z decimalnimi števili ni končen odgovor", () => {
  const a = { type: "number", value: 1.25 };
  for (const t of ["Izračunaj 5 : 4.", "Izračunaj $\\frac{5}{4}$.", "Izračunaj: $0{,}5 + 0{,}75$"]) assert.equal(sodba(a, t, "5/4"), "format:chk.quotient", t);
  assert.equal(sodba(a, "Izračunaj 3/4 + 1/2.", "5/4"), "correct");
  assert.equal(sodba(a, "Izračunaj 5 : 4.", "1,25"), "correct");
});

test("MAT-09: vprašanje po odstotkih brez enote v generatorju ostane kot prej", () => {
  const a = { type: "number", value: 13 };
  const t = "In a double-stranded DNA molecule, guanine makes up 37% of the bases. What percentage of the bases is thymine?";
  for (const v of ["13 %", "13%", "13"]) assert.equal(sodba(a, t, v), "correct", v);
  assert.equal(sodba({ type: "number", value: 90 }, "A machine has velocity ratio 6 and mechanical advantage 5.4. Find its efficiency in %.", "90 %"), "correct");
  assert.equal(sodba({ type: "number", value: 40 }, "Za koliko odstotnih točk je delež večji?", "40 %"), "correct");
  // odstotek v podatkih ni vprašanje po odstotkih
  assert.equal(sodba({ type: "number", value: 0.75, decimals: 2 }, "Med izdelki stroja B je $1\\,\\%$ pokvarjenih. Kolikšna je verjetnost, da ga je izdelal stroj A? Zaokroži na dve decimalki.", "75 %"), "correct");
});

test("MAT-09: brez besedila naloge le nedvoumni primer", () => {
  const a = { type: "number", value: 0.35 };
  assert.equal(checkAnswer(a, "35 %").kind, "correct");
  assert.equal(checkAnswer({ type: "number", value: 35 }, "35 %").kind, "correct");
});

test("MAT-24: naloga v odstotkih, vpisan delež", () => {
  const a = { type: "number", value: 35, unit: "%" };
  const t = "Koliko odstotkov kroglic je rdečih?";
  assert.equal(sodba(a, t, "35 %"), "correct");
  assert.equal(sodba(a, t, "0,35"), "format:chk.percentForm");
  assert.equal(sodba(a, t, "35"), "unit:chk.addUnit");
  assert.equal(sodba(a, t, "0,35 %"), "wrong");
  assert.equal(sodba({ type: "number", value: 0, unit: "%" }, t, "0"), "unit:chk.addUnit");
});

test("pregled: vprašanje po odstotkih z ukazom sredi stavka in v hindijščini, »Give it as a decimal«, prepisan ulomek v TeX", () => {
  assert.equal(sodba({ type: "number", value: 0.2 }, "Taking the least count as the absolute error, find the percentage error of this measurement.", "0,2 %"), "correct");
  assert.equal(sodba({ type: "number", value: 93.75, decimals: 1 }, "Ignoring friction, find the efficiency, in %.", "93,8 %"), "correct");
  assert.equal(sodba({ type: "number", value: 10 }, "एक वस्तु का मूल्य 200 से 220 हो गया। कितने प्रतिशत परिवर्तन हुआ?", "10 %"), "correct");
  // »what« le na začetku stavka: »… 81 % of what is left.« ni vprašanje po odstotkih
  assert.equal(sodba({ type: "number", value: 0.5 }, "A filter removes 81 % of what is left. What is the probability?", "50 %"), "correct");
  const dec = "What is the exact value of $\\cos 60^\\circ$? Give it as a decimal.";
  assert.equal(sodba({ type: "number", value: 0.5 }, dec, "1/2"), "format:chk.quotient");
  assert.equal(sodba({ type: "number", value: 0.5 }, dec, "50 %"), "format:chk.decimalForm");
  for (const t of ["Izračunaj $\\dfrac{7}{20}$.", "Izračunaj $7\\,:\\,20$.", "Izračunaj $7 \\mathbin{:} 20$.", "Izračunaj ${7}/{20}$.", "Izračunaj $7 \\div 20$.", "Calculate 0.7 × 0.5."]) assert.equal(sodba({ type: "number", value: 0.35 }, t, "7/20"), "format:chk.quotient", t);
});

test("SEM-083: odstotek v podatkih ni vprašanje po odstotkih (»20 % od 50« = 10, ne 10 %)", () => {
  const a = { type: "number", value: 10 };
  for (const t of ["Izračunaj 20 % od 50.", "Koliko je $20\\,\\%$ od 50?", "Find 20% of 50.", "Izračunaj 20 odstotkov od 50."]) {
    assert.equal(sodba(a, t, "10"), "correct", t);
    assert.equal(sodba(a, t, "10 %"), "wrong", t);
  }
  // po odstotkih se res sprašuje: »%« ostane oznaka
  const b = { type: "number", value: 40 };
  for (const t of ["Koliko odstotkov je 20 od 50?", "Koliko % je 20 od 50?", "Za koliko odstotkov se cena 50 € poveča za 20 €?", "What percent of 50 is 20?"]) assert.equal(sodba(b, t, "40 %"), "correct", t);
});
