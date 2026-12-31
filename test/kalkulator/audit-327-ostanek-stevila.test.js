// AUDIT-327 (P2, server/practice/check.js): pri nalogi z odgovorom 3 je veljal kot pravilen tudi vnos, ki se le začne
// s 3 (»3!«, »3e999«, »3x«, »3 ali 4«; pri angleških nalogah s piko še »3^2«, »3^(-1)«, »3+1«, »3·2«).
import test from "node:test";
import assert from "node:assert/strict";
import { checkAnswer } from "../../server/practice/check.js";
import * as MATH from "../../public/graph/math.js";

const sodba = (a, v) => {
  const r = checkAnswer({ type: "number", ...a }, v, { math: MATH });
  return r.kind === "wrong"
    ? `wrong:${r.mistake?.code ?? ""}`
    : r.code
      ? `${r.kind}:${r.code}`
      : r.kind;
};

test("AUDIT-327: ostanek za številom ni prezrt (slovenske in angleške naloge)", () => {
  for (const dot of [false, true]) {
    const a = { value: 3, dot };
    for (const v of ["3!", "3x²", "3^2", "3^(-1)", "3+1", "3·2", "3*2", "3²"])
      assert.equal(sodba(a, v), "wrong:chk.expression", `${v} (dot=${dot})`);
    assert.equal(sodba(a, "3e999"), "format:chk.number", `3e999 (dot=${dot})`);
    for (const v of ["3 ali 4", "3 or 4", "3; 4"])
      assert.equal(sodba(a, v), "format:chk.oneNumber", `${v} (dot=${dot})`);
    // pravi odgovori ostanejo pravilni
    for (const v of ["3", "3,0", "3e0", "3 cm"])
      assert.equal(sodba(a, v), "correct", `${v} (dot=${dot})`);
  }
  assert.equal(sodba({ value: 3, dot: true }, "3.0"), "correct");
});

test("AUDIT-327: izraz s pravo vrednostjo je »izračunaj do konca«, tudi pri nalogah s piko", () => {
  for (const dot of [false, true]) {
    assert.equal(sodba({ value: 6, dot }, "3!"), "format:chk.calcFully");
    assert.equal(sodba({ value: 9, dot }, "3^2"), "format:chk.calcFully");
    assert.equal(sodba({ value: 4, dot }, "3+1"), "format:chk.calcFully");
  }
});

test("AUDIT-327: »4x« je 4-krat (kolikokrat, povečava, faktor; pregled #1699)", () => {
  const r = (a, v, text) =>
    checkAnswer({ type: "number", ...a }, v, { math: MATH, text }).kind;
  for (const v of ["4x", "4 x", "4×", "4X"]) {
    assert.equal(
      r({ value: 4 }, v, "Kolikokrat se poveča energija?"),
      "correct",
      v,
    );
    assert.equal(
      r({ value: 4, dot: true }, v, "How many times larger is it?"),
      "correct",
      v,
    );
  }
  for (const v of ["3X²", "3x^2", "3xy", "3 x²", "3x!"])
    assert.equal(sodba({ value: 3 }, v), "wrong:chk.expression", v);
  // povečava mikroskopa, faktor: »400x« je 400-krat tudi brez besede »kolikokrat«
  assert.equal(
    r({ value: 400 }, "400x", "Kolikšna je skupna povečava?"),
    "correct",
  );
  assert.equal(
    r({ value: 1.25 }, "1,25x", "Izračunaj Lorentzov faktor."),
    "correct",
  );
  assert.equal(sodba({ value: 3 }, "3±1"), "format:chk.number");
});

test("AUDIT-327: brez modula math (ustno, uganka) izraz za številom ni število (»3√2«)", () => {
  const r = (v) => checkAnswer({ type: "number", value: 3 }, v).kind;
  for (const v of ["3√2", "3 √2", "3!", "3+1", "3·2", "3^2"])
    assert.notEqual(r(v), "correct", v);
  assert.equal(
    checkAnswer({ type: "number", value: 2 }, "2√5").kind === "correct",
    false,
  );
  for (const v of ["3", "3,0"]) assert.equal(r(v), "correct", v);
});

test("AUDIT-327: dolg ostanek z »!« ali »^« se preveri hitro (CodeQL, #1704)", () => {
  const t0 = Date.now();
  // prej eksponentno: 30 znakov »^« je trajalo več deset sekund
  for (const v of ["3x^" + "^".repeat(30) + " a", "3x^" + "^".repeat(3000) + " a", "3x" + "!".repeat(3000) + " a"])
    for (const opts of [{}, { math: MATH }]) checkAnswer({ type: "number", value: 3 }, v, opts);
  assert.ok(Date.now() - t0 < 2000, `${Date.now() - t0} ms`);
});

test("AUDIT-327 ostanek: primerjava za številom (»3=4«, »3<4«) ni odgovor 3 (ChatGPT 8213437188)", () => {
  for (const opts of [{}, { math: MATH }])
    for (const dot of [false, true])
    for (const v of ["3=4", "3<4", "3≠4", "3=9^0", "3=3", "3 = 3", "3>2", "3≤4", "3==3", "3≈4", "3~4", "3⩽4", "3→4", "3＝4"]) {
      const r = checkAnswer({ type: "number", value: 3, dot }, v, opts);
      assert.equal(`${r.kind}:${r.code}`, "format:chk.oneNumber", `${v} ${opts.math ? "(math)" : ""}`);
    }
  assert.equal(checkAnswer({ type: "number", value: 3 }, "3!=4", {}).kind, "format");
  // naloga z enoto: primerjava ostane napaka enote, kot prej
  const z = checkAnswer({ type: "number", value: 3, unit: "cm" }, "3=4", {});
  assert.equal(`${z.kind}:${z.code}`, "unit:chk.unit");
  for (const v of ["3", "3,0", "3 cm"]) assert.equal(sodba({ value: 3 }, v), "correct", v);
});

test("AUDIT-378: izraz s spremenljivko in besedo za njim (»3x^2 a«, »3x! a«) ni odgovor 3", () => {
  for (const opts of [{}, { math: MATH }])
    for (const dot of [false, true])
      for (const v of ["3x^2 a", "3x! a", "3x² a", "3xy a", "3x^2 m", "3x+1", "3x-2 a", "3x ^2"]) {
        const r = checkAnswer({ type: "number", value: 3, dot }, v, opts);
        assert.equal(`${r.kind}:${r.mistake?.code}`, "wrong:chk.expression", `${v} ${JSON.stringify({ dot, math: !!opts.math })}`);
      }
  // »3x« (3-krat) in naloga z enoto ostaneta kot prej
  assert.equal(checkAnswer({ type: "number", value: 3 }, "3x", {}).kind, "correct");
  assert.equal(checkAnswer({ type: "number", value: 3 }, "3x a", {}).kind, "correct");
  assert.equal(checkAnswer({ type: "number", value: 3, unit: "cm" }, "3 cm", {}).kind, "correct");
});
