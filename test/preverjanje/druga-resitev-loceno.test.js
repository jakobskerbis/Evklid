// Druga rešitev v svojem sporočilu (pregled 49 niti »Povečaj pokritost matematičnega preverjanja«, 16. 12. 2026):
// učenec pove »x_1 = 4«, inštruktor »Dobro. In x_2?«, učenec »x_2 = 3«. stepVerdict je to označil kot nepopoln odgovor
// (INCOMPLETE), čeprav je druga rešitev že v pogovoru. Zdaj brez sodbe kode; napačna druga rešitev ostane napaka.
import { test } from "node:test";
import assert from "node:assert/strict";
import { stepVerdict } from "../../server/sodba-koraka.js";
import { presolve } from "../../server/live-check.js";

const naloga = "Reši $x^2 - 7x + 12 = 0$.";
const pre = presolve(naloga, { first: true });
const sodba = (text, prevTutor, prej) => stepVerdict(text, { pre, prevTutor, seen: [naloga, ...prej, prevTutor].join("\n"), turns: prej.length + 2 });

test("druga rešitev v ločenem sporočilu ni označena kot nepopoln odgovor", () => {
  assert.equal(sodba("x_2 = 3", "Dobro. In x_2?", ["x_1 = 4"]), null);
  assert.equal(sodba("x = 3", "Še druga rešitev?", ["x = 4"]), null);
  assert.equal(sodba("$x_2 = 4$", "Prav. Še druga?", ["$x_1 = 3$"]), null);
  assert.equal(sodba("x = 3", "Še druga rešitev?", ["4"]), null);
});

test("brez druge rešitve v pogovoru ostane opomba INCOMPLETE", () => {
  for (const [t, prev, prej] of [["x_1 = 4", "Kaj dobiš?", []], ["x = 3", "Kaj dobiš?", []], ["x = 3", "In druga?", ["x = 5"]], ["x = 3", "Še druga?", ["x = 4 ni rešitev"]]]) {
    const v = sodba(t, prev, prej);
    assert.ok(v && !v.wrong && v.partial && /INCOMPLETE/.test(v.finding), `${t} po ${prej.join(" | ")}`);
  }
});

test("rešitev v nalogi, namigu, dvomu ali vmesnem koraku ni učenčeva rešitev: INCOMPLETE ostane", () => {
  const nepopolno = (v) => v && !v.wrong && v.partial && /INCOMPLETE/.test(v.finding);
  const zNalogo = (n, t, prej = []) => stepVerdict(t, { pre: presolve(n, { first: true }), prevTutor: "Kaj dobiš?", seen: [n, ...prej].join("\n"), turns: 2 });
  assert.ok(nepopolno(zNalogo("Reši $x^2 - x = 0$.", "x = 1")), "x = 0 v nalogi");
  assert.ok(nepopolno(zNalogo("Reši $x^2 + x = 0$.", "x = -1", ["x(x+1) = 0"])), "x = 0 v nalogi po koraku");
  for (const prej of [["Ali je x = 4 rešitev?"], ["x = 3", "Dobro. Je to vse? Kaj pa x = 4?"], ["x = 4?", "Vstavi in preveri."], ["x = 4 je narobe"], ["Koliko je D?", "4", "Prav. Zdaj formula."]]) {
    assert.ok(nepopolno(sodba("x = 3", "Kaj dobiš?", prej)), prej.join(" | "));
  }
  const pre2 = presolve("Reši $x^2 - 6x + 8 = 0$.", { first: true });
  assert.ok(nepopolno(stepVerdict("x = 2", { pre: pre2, prevTutor: "Prav. Zdaj formula.", seen: "Reši $x^2 - 6x + 8 = 0$.\nKoliko je D?\n4\nPrav. Zdaj formula.", turns: 4 })));
  assert.equal(sodba("x_2 = 3", "Super, še druga?", ["$x_1 = 4$."]), null);
});

test("ohlapni inštruktorjevi stavki, prejšnja naloga in dolge vrstice ne štejejo (2. pregled)", () => {
  const nepopolno = (v) => v && !v.wrong && v.partial && /INCOMPLETE/.test(v.finding);
  const n2 = "Reši $x^2 - 6x + 8 = 0$.";
  const pre2 = presolve(n2, { first: true });
  for (const prev of ["Prav. Zdaj vstavi še v formulo.", "Prav. Poskusi drugače: razstavi.", "Prav. Drugi korak je formula.", "Prav. $x_2 = \\frac{6-2}{2}$, kaj dobiš?", "Še enkrat preveri. Kaj dobiš?"]) {
    assert.ok(nepopolno(stepVerdict("x = 2", { pre: pre2, prevTutor: prev, seen: [n2, "Koliko je D?", "4", prev].join("\n"), turns: 4 })), prev);
  }
  assert.equal(sodba("x = 3", "In $x_2$?", ["4"]), null);
  assert.equal(sodba("x = 3", "Kaj pa druga rešitev?", ["x = 4"]), null);
  // prejšnja naloga »2x = 8« z »x = 4« ni del te naloge
  assert.ok(nepopolno(stepVerdict("x = 3", { pre, prevTutor: "Kaj dobiš?", seen: ["Reši 2x = 8.", "x = 4", "Odlično! Naslednja naloga.", naloga, "Kaj dobiš?"].join("\n"), turns: 5 })));
  const t0 = Date.now();
  assert.ok(nepopolno(sodba("x = 3", "Še druga rešitev?", ["x = 4" + " ".repeat(3990) + "a", "4" + " ".repeat(3990) + "a"])));
  assert.ok(Date.now() - t0 < 500, `dolga vrstica: ${Date.now() - t0} ms`);
});

test("pregled ChatGPT na #1503: ulomek v TeX in golo število za vmesnim vprašanjem", () => {
  const r = (n, prej, prev, t) => stepVerdict(t, { pre: presolve(n, { first: true }), prevTutor: prev, seen: [n, ...prej, prev].join("\n"), turns: prej.length + 2 });
  assert.equal(r("Reši $2x^2 - 5x + 2 = 0$.", ["$x_1 = \\frac{1}{2}$"], "In x_2?", "x_2 = 2"), null);
  assert.equal(r("Reši $2x^2 - 5x + 2 = 0$.", ["x_1 = 1/2"], "In x_2?", "x_2 = 2"), null);
  const v = r("Reši $x^2 - 10x + 24 = 0$.", ["Koliko je diskriminanta D?", "4"], "Katera je druga rešitev?", "x = 6");
  assert.ok(v && !v.wrong && v.partial && /INCOMPLETE/.test(v.finding));
  assert.equal(r("Reši $x^2 - 10x + 24 = 0$.", ["x_1 = 4"], "Katera je druga rešitev?", "x = 7")?.wrong, true);
});

test("napačna druga rešitev ostane napaka, popoln odgovor ostane pravilen", () => {
  assert.equal(sodba("x_2 = 5", "Dobro. In x_2?", ["x_1 = 4"])?.wrong, true);
  const v = sodba("x_1 = 3, x_2 = 4", "Kaj dobiš?", []);
  assert.ok(v && !v.wrong && !v.partial);
});
