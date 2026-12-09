// AUDIT-108 in AUDIT-109: zavajajoče sodbe Vadnice (pregled pripravljenosti pilota, 1. 12. 2026).
import test from "node:test";
import assert from "node:assert/strict";
import { checkAnswer, unitFactor } from "../../server/practice/check.js";

const sodba = (r) => (r.kind === "wrong" ? `wrong:${r.mistake?.code ?? ""}` : r.code ? `${r.kind}:${r.code}` : r.kind);

test("AUDIT-108: sestavljene enote se pretvorijo (72 km/h = 20 m/s), če naloga ne zahteva enote", () => {
  assert.ok(Math.abs(unitFactor("km/h", "m/s") - 1 / 3.6) < 1e-12);
  assert.ok(Math.abs(unitFactor("m/s", "km/h") - 3.6) < 1e-12);
  assert.equal(unitFactor("cm/s", "m/s"), 0.01);
  assert.ok(Math.abs(unitFactor("g/cm³", "kg/m³") - 1000) < 1e-9);
  // različni količini ali ne-sestavljena enota: ni pretvorbe
  assert.equal(unitFactor("km/h", "m"), null);
  assert.equal(unitFactor("m/s²", "km/h"), null);
  const v = { type: "number", value: 20, unit: "m/s" };
  assert.equal(sodba(checkAnswer(v, "72 km/h", { convert: true })), "correct");
  assert.equal(sodba(checkAnswer({ type: "number", value: 72, unit: "km/h" }, "20 m/s", { convert: true })), "correct");
  assert.equal(checkAnswer(v, "70 km/h", { convert: true }).kind, "wrong");
  // naloga zahteva enoto: pretvorba ni dovolj
  assert.equal(sodba(checkAnswer(v, "72 km/h", { convert: true, text: "Hitrost izrazi v m/s." })), "unit:chk.unit");
  // naloga za pretvorbo: prepisana dana vrednost ni odgovor (pregled #1253)
  assert.equal(sodba(checkAnswer(v, "72 km/h", { convert: true, text: "Koliko m/s je 72 km/h?" })), "unit:chk.unit");
  assert.equal(sodba(checkAnswer(v, "72 km/h", { convert: true, text: "Pretvori 72 km/h." })), "unit:chk.unit");
  assert.equal(sodba(checkAnswer({ type: "number", value: 72, unit: "km/h" }, "20 m/s", { convert: true, text: "Hitrost izrazi v kilometrih na uro." })), "unit:chk.unit");
  assert.equal(sodba(checkAnswer(v, "20 m/s", { convert: true, text: "Pretvori 72 km/h." })), "correct");
});

test("AUDIT-109: »1.000« za 1 pove, da pika loči tisočice (ne »1000-krat prevelik«)", () => {
  assert.equal(sodba(checkAnswer({ type: "number", value: 1 }, "1.000")), "wrong:chk.dotThousands");
  assert.equal(sodba(checkAnswer({ type: "number", value: 2.5 }, "2.500")), "wrong:chk.dotThousands");
  // tisočice so prav, kjer je rezultat res tisoč; brez pike ostane prejšnji namig
  assert.equal(sodba(checkAnswer({ type: "number", value: 1000 }, "1.000")), "correct");
  assert.equal(sodba(checkAnswer({ type: "number", value: 1 }, "1000")), "wrong:chk.magnitudeBig");
  // drug faktor kot 1000: ostane namig o velikostnem redu s pravim faktorjem (pregled #1253)
  assert.equal(sodba(checkAnswer({ type: "number", value: 25 }, "2.500")), "wrong:chk.magnitudeBig");
  assert.equal(sodba(checkAnswer({ type: "number", value: 0.1 }, "1.000")), "wrong:chk.magnitudeBig");
  // zgled v namigu ni rezultat naloge
  assert.doesNotMatch(checkAnswer({ type: "number", value: 2.5 }, "2.500").mistake.message, /2,5/);
  assert.equal(sodba(checkAnswer({ type: "number", value: 2.5 }, "2,500")), "correct");
});

test("AUDIT-109: »4½« in »4 1/2« sta mešano število, ne napačen odgovor", () => {
  const v = { type: "number", value: 4.5 };
  assert.equal(sodba(checkAnswer(v, "4 1/2")), "format:chk.calcFully");
  assert.equal(sodba(checkAnswer(v, "4½")), "format:chk.calcFully");
  assert.equal(checkAnswer(v, "4¼").kind, "wrong");
  // »1 000/4« je tisoč z razmikom, ne mešano število (pregled #1253)
  assert.equal(sodba(checkAnswer({ type: "number", value: 250 }, "1 000/4")), "format:chk.quotient");
  assert.equal(sodba(checkAnswer({ type: "fraction", num: 9, den: 2 }, "4½")), "correct");
  assert.equal(sodba(checkAnswer({ type: "fraction", num: 3, den: 4 }, "¾")), "correct");
});

test("AUDIT-109: »0,33« pri ulomku 1/3 dobi namig, da je decimalno število le približek", () => {
  const t = { type: "fraction", num: 1, den: 3 };
  assert.equal(sodba(checkAnswer(t, "0,33")), "wrong:chk.fractionExact");
  assert.equal(sodba(checkAnswer(t, "0,333")), "wrong:chk.fractionExact");
  assert.equal(sodba(checkAnswer({ type: "fraction", num: 2, den: 3 }, "0,67")), "wrong:chk.fractionExact");
  // napačno zaokroženo ali premalo decimalk: brez namiga (ne izda vrednosti)
  assert.equal(sodba(checkAnswer(t, "0,3")), "wrong:");
  assert.equal(sodba(checkAnswer({ type: "fraction", num: 2, den: 3 }, "0,66")), "wrong:");
  // točna decimalna vrednost ostane »zapiši kot ulomek«
  assert.equal(sodba(checkAnswer({ type: "fraction", num: 1, den: 4 }, "0,25")), "format:chk.fractionForm");
});

test("AUDIT-109: zapis ulomka (½) na dolgem nizu presledkov ni kvadraten (CI #1255)", () => {
  const t = performance.now();
  checkAnswer({ type: "number", value: 3 }, "0*10^(" + " ".repeat(40000));
  assert.ok(performance.now() - t < 150, `${(performance.now() - t).toFixed(0)} ms`);
  assert.equal(checkAnswer({ type: "number", value: 4.5 }, "4 ½").code, "chk.calcFully");
});
