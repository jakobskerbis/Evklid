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

test("napačna druga rešitev ostane napaka, popoln odgovor ostane pravilen", () => {
  assert.equal(sodba("x_2 = 5", "Dobro. In x_2?", ["x_1 = 4"])?.wrong, true);
  const v = sodba("x_1 = 3, x_2 = 4", "Kaj dobiš?", []);
  assert.ok(v && !v.wrong && !v.partial);
});
