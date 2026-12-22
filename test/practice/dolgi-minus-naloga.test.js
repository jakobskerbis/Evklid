// AUDIT-155: tipka »−« Evklidove tipkovnice v Inštruktorju (TUTOR_BASE v public/tipkovnica-data.js) vpiše dolgi
// minus U+2212. presolve ga prej ni poznal, zato je naloga z minusom ostala brez preverjenega rezultata in sodbe
// koraka (AUDIT-092 se v praksi ni sprožil). Z dolgim minusom mora biti izid enak kot z navadnim »-«.
import test from "node:test";
import assert from "node:assert/strict";
import { presolve, looksLikeTask, taskModified } from "../../server/live-check.js";
import { stepVerdict } from "../../server/sodba-koraka.js";
import { TUTOR_BASE } from "../../public/tipkovnica-data.js";

const NALOGE = [
  "Reši enačbo x^6 = −64",
  "Reši 2x = −4",
  "Reši enačbo x − 5 = −2",
  "Reši enačbo x^2 − 4 = 0",
  "Koliko je −3·4?",
  "Izračunaj 7 − 12 + 3",
  "$x^2 − 5x + 6 = 0$",
];

test("AUDIT-155: tipka minus v Inštruktorju res vpiše U+2212 (predpostavka testa)", () => {
  const minus = TUTOR_BASE.find(([oznaka]) => oznaka === "−");
  assert.ok(minus, "tipka »−« v TUTOR_BASE");
  assert.equal(minus[1], "−");
});

test("AUDIT-155: naloga z dolgim minusom dobi isti preverjeni rezultat kot z »-«", () => {
  for (const n of NALOGE) {
    const kratki = presolve(n.replace(/−/g, "-"), { first: true });
    const dolgi = presolve(n, { first: true });
    assert.ok(kratki, `predpostavka: »${n}« z »-« je rešljiva naloga`);
    assert.deepEqual(dolgi, kratki, n);
  }
  assert.equal(presolve("Reši enačbo x^6 = −64", { first: true }).problems[0].answer, "x \\in \\emptyset");
});

test("AUDIT-155: rešena oblika z dolgim minusom ni naloga (ne potrdi učenčevega odgovora)", () => {
  for (const s of ["x = −2", "−3 = y", "x = −2,5"]) assert.equal(presolve(s, { first: true }), null, s);
  assert.equal(looksLikeTask("x = −2"), false);
});

test("AUDIT-155 (AUDIT-092): napačen odgovor na nalogo z dolgim minusom dobi sodbo kode", () => {
  const pre = presolve("Reši enačbo x^6 = −64", { first: true, narrow: false });
  assert.ok(pre);
  for (const a of ["x = 2", "x = −2"]) assert.equal(stepVerdict(a, { pre, turns: 2 })?.wrong, true, a);
  const lin = presolve("Reši 2x = −4", { first: true, narrow: false });
  assert.equal(stepVerdict("x = −2", { pre: lin, turns: 2 })?.wrong, false);
  assert.equal(stepVerdict("x = 2", { pre: lin, turns: 2 })?.wrong, true);
});

test("AUDIT-155: učenčeva vrstica z dolgim minusom dobi enako sodbo kot z »-«", () => {
  const PARI = [
    ["Reši enačbo x^6 = −64", ["x = 2", "x = −2", "x = ±2"]],
    ["Reši 2x = −4", ["x = −2", "x = 2", "x = −4"]],
    ["Reši enačbo x^2 − 5x + 6 = 0", ["x = 2 in x = 3", "x = −2 in x = −3"]],
    ["Reši enačbo x − 5 = −2", ["x = 3", "x = −3", "x = −7"]],
  ];
  const kratko = (s) => s.replace(/−/g, "-");
  for (const [naloga, odgovori] of PARI) {
    const pre = presolve(naloga, { first: true, narrow: false });
    const preK = presolve(kratko(naloga), { first: true, narrow: false });
    for (const a of odgovori) {
      const dolgi = stepVerdict(a, { pre, turns: 2 });
      const kratki = stepVerdict(kratko(a), { pre: preK, turns: 2 });
      assert.ok(kratki, `predpostavka: »${kratko(a)}« pri »${naloga}« ima sodbo`);
      assert.equal(dolgi?.wrong, kratki.wrong, `${naloga} | ${a}`);
    }
  }
});

// Pregled #1344: taskModified (vidna opomba verdictNoteSafe) je dolgi minus pred prvo ali za zadnjo števko štel za
// spremenjeno nalogo, zato se opomba o napačnem koraku ni pokazala, čeprav je bila sodba kode prava.
test("AUDIT-155: naloga z dolgim minusom ni »spremenjena« (taskModified enako kot z »-«)", () => {
  for (const n of ["Reši enačbo x − 5 = −2", "Reši enačbo 3 = 5 − x", "Reši 2x = −4", "Reši enačbo x^6 = −64"]) {
    const kratka = n.replace(/\u2212/g, "-");
    const pre = presolve(kratka, { first: true, narrow: false });
    assert.equal(taskModified(kratka, pre), false, `predpostavka: ${kratka}`);
    assert.equal(taskModified(n, pre), false, n);
  }
});
