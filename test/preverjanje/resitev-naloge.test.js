// Končna rešitev koraka proti nalogi »Reši …« (server/preverjanje/resitev-naloge.js, j 10. 12. 2026). Potrebuje SymPy.
import { test } from "node:test";
import assert from "node:assert/strict";
import { resitevNaloge, relacijaNaloge } from "../../server/preverjanje/resitev-naloge.js";
import { sodbaKlepeta } from "../../server/preverjanje/sodba-klepeta.js";
import { casAvailable, casStop } from "../../server/cas.js";

const skip = !(await casAvailable()) && "SymPy ni na voljo";
const rok = () => Date.now() + 20000;
test.after(() => casStop());
const sodi = async (t, naloga, tutor = "") => (await resitevNaloge(t, { naloga, tutor, rok: rok() }))?.verdict ?? null;

test("branje naloge: enačba, neenačba, ničle, definicijsko območje; drugo ne", () => {
  assert.equal(relacijaNaloge("Reši |2x - 1| = 5")?.z, "Abs(2x - 1) = 5");
  assert.ok(relacijaNaloge("Poišči ničle polinoma p(x) = x^3 - 4x"));
  assert.equal(relacijaNaloge("Določi definicijsko območje funkcije f(x) = sqrt(6 - 2x)")?.z, "6 - 2x >= 0");
  for (const n of ["Reši sin x = 1/2 na intervalu [0, 2π)", "Reši n^2 = 9", "Reši z^3 = 1", "Reši 2x + 3 = 9 / -3", "Reši 2x = 6 in 3x = 12", "Reši enačbo 1/2x = 4."])
    assert.equal(relacijaNaloge(n), null, n);
});

test("napačna ali nepopolna končna rešitev", { skip }, async () => {
  assert.equal((await sodi("x = 5", "Reši 7 - 3x = 22", "Prav. Koliko je zdaj $x$?"))?.wrong, true);
  assert.equal((await sodi("x < -2 ali x > 3", "Reši x^2 - x - 6 < 0"))?.wrong, true);
  assert.equal((await sodi("delim z x in dobim x = 5", "x^2 = 5x reši", "Kaj narediš najprej?"))?.partial, true);
  // prvi primer razcepa (»2x − 1 = 5, x = 3«) ali vmesna vrstica, ki ni enakovredna nalogi: lahko je šele podprimer,
  // zato brez sodbe (33. pregled)
  assert.equal(await sodi("2x - 1 = 5, x = 3", "Reši |2x - 1| = 5"), null);
  assert.equal(await sodi("Prvi faktor: x - 3 = 0, torej x = 3", "Reši enačbo (x - 3)(x - 4) = 0."), null);
  assert.equal(await sodi("p(1) = 0, torej x = 1", "Poišči ničle polinoma p(x) = x^3 - 6x^2 + 11x - 6."), null);
  assert.equal((await sodi("x = 3", "Reši |2x - 1| = 5", "Kaj dobiš?"))?.partial, true);
});

test("pravilna končna rešitev: potrditev le ob čistem postopku in končni obliki", { skip }, async () => {
  assert.equal((await sodi("3^(2x) = 3^3, torej 2x = 3 in x = 3/2", "Reši 9^x = 27", "Zapiši obe strani kot potenci istega števila."))?.wrong, false);
  assert.equal((await sodi("-3 < x - 4 < 3, torej 1 < x < 7", "Reši |x - 4| < 3"))?.wrong, false);
  for (const [t, n] of [["x + 1 = 8\nx = 3", "Reši 2^(x + 1) = 16"], ["x > 18/3", "Reši neenačbo 3x - 7 > 11."], ["x = 2\nx = 3", "Reši x^2 - 5x + 6 = 0"],
    ["x_1 = 2, x_1 = 3", "Reši x^2 - 5x + 6 = 0"], ["x = -3.0", "Reši x + 4 = 1"], ["x = 6!", "Reši 3x - 7 = 11"], ["$x = 6\\,\\mathrm{cm}$", "Reši 3x - 7 = 11"]])
    assert.equal(await sodi(t, n), null, t);
});

test("inštruktor sprašuje po delu, izbiri ali drugi množici; učenec dvomi ali zavrže: brez sodbe", { skip }, async () => {
  const brez = [
    ["x = 5", "Reši enačbo x^2 - 3x - 10 = 0.", "Ker je x število prodanih izdelkov, smiselno izberi. Kako rešiš enačbo?"],
    ["x = 3", "Reši enačbo x^2 - 5x + 6 = 0.", "Kaj dobiš iz prvega faktorja?"],
    ["x = -2", "Reši enačbo log_2(x) + log_2(x - 2) = 3.", "Kateri x odpade?"],
    ["x1 = 3", "Reši enačbo x^2 - 5x + 6 = 0.", "Kaj je x1?"],
    ["x = 3 ali x = -3, torej x = 3", "Reši enačbo x^2 = 9.", ""],
    ["x = 3, x = -2 ne ustreza", "Reši x^2 - x - 6 = 0", ""],
    ["2x - 1 = 5, x = 3\n2x - 1 = -5, x = -2", "Reši |2x - 1| = 5", ""],
  ];
  for (const [t, n, p] of brez) assert.equal(await sodi(t, n, p), null, `${t} | ${p}`);
});

test("ovoj: naloga je le zadnje učenčevo sporočilo pred korakom", { skip }, async () => {
  const prej = process.env.EVKLID_RESITEV_NALOGE;
  process.env.EVKLID_RESITEV_NALOGE = "1";
  try {
    const osnova = { text: "x = 3", isFirst: false, claimAsked: true, taskMsg: "", firstPre: null, prevTutorText: "Kaj dobiš?", stepVerdict: () => null, presolve: () => null, looksLikeTask: () => false };
    const z = await sodbaKlepeta({ ...osnova, earlier: ["Reši x^2 = 9"] });
    assert.equal(z?.verdict?.partial, true);
    assert.equal((await sodbaKlepeta({ ...osnova, earlier: ["Reši x^2 = 9", "samo pozitivne"] }))?.verdict ?? null, null);
  } finally {
    if (prej === undefined) delete process.env.EVKLID_RESITEV_NALOGE;
    else process.env.EVKLID_RESITEV_NALOGE = prej;
  }
});

test("34. pregled: kandidati in izbrana rešitev v novi vrstici, razstavljen produkt: brez napačne sodbe", { skip }, async () => {
  assert.equal(await sodi("x1 = 2, x2 = -1\nx = 2", "Reši √(x + 2) = x"), null);
  assert.equal(await sodi("x1 = 2; x2 = -1; x = 2", "Reši √(x + 2) = x"), null);
  assert.equal(await sodi("(x - 1)(x^2 - 5x + 6) = 0\nx = 1", "Reši x^3 - 6x^2 + 11x - 6 = 0"), null);
});

test("35. pregled: »2^2x«, »e^2x«: brez sodbe", { skip }, async () => {
  assert.equal(await sodi("x = 4", "Reši enačbo 2^2x = 16."), null);
  assert.equal(await sodi("x = 2", "Reši enačbo e^2x = e^4."), null);
});

test("37. pregled: kandidati pred preizkusom pri logaritmu ali korenu niso napaka", { skip }, async () => {
  assert.equal(await sodi("x = 2 ali x = -4", "Reši enačbo log_2(x) + log_2(x + 2) = 3.", "Reši jo."), null);
  assert.equal(await sodi("x = 3 ali x = -2", "Reši enačbo √(x + 6) = x.", "Kaj dobiš?"), null);
});

test("38. pregled: nedokončan račun ni končna rešitev, inštruktor vodi k podenačbi, decimalni približek", { skip }, async () => {
  assert.equal(await sodi("x = 5 - 2", "Reši 2x + 4 = 10"), null);
  assert.equal(await sodi("x = 9/2 - 3/2", "Reši 2x + 3 = 9"), null);
  assert.equal(await sodi("x = 2 ali x = 3", "Reši x^3 - 6x^2 + 11x - 6 = 0", "Reši jo."), null);
  assert.equal(await sodi("x = 0,33", "Reši 3x = 1"), null);
});

test("39. pregled: neizračunan logaritem in deljenje z negativnim nista končna rešitev", { skip }, async () => {
  for (const [t, n] of [["x = log(100)", "Reši 10^x = 100"], ["x = ln(32)/ln(2)", "Reši 2^x = 32"], ["x = log(8)/log(2)", "Reši 2^x = 8"],
    ["x = -6/-3", "Reši -3x = -6"], ["x = -6/(-3)", "Reši -3x = -6"], ["x < 6/-2", "Reši -2x > 6"]])
    assert.notEqual((await sodi(t, n))?.status, "pravilno", t);
});

test("40. pregled: »sqrt(9)«, »3·(-2)«, »e^(ln 5)«, »(sqrt(3))^2« niso končna rešitev", { skip }, async () => {
  for (const [t, n] of [["x = sqrt(9)", "Reši enačbo x - 3 = 0."], ["$x = \\sqrt{9}$", "Reši enačbo x - 3 = 0."], ["x = 3·(-2)", "Reši enačbo x + 6 = 0."],
    ["x = e^(ln 5)", "Reši enačbo x - 5 = 0."], ["x = (sqrt(3))^2", "Reši enačbo x - 3 = 0."]])
    assert.notEqual((await sodi(t, n))?.status, "pravilno", t);
});

test("41. pregled: točke »(2)« na koncu naloge, »e^x/2«, »6/x^2-1«, »x+1/2«: brez sodbe", { skip }, async () => {
  for (const [t, n] of [["x = 2", "Reši enačbo 2x + 3 = 7 (2)"], ["x = 17/3", "Reši enačbo 3x - 7 = 5 (2)."], ["x = 0", "Reši enačbo e^x/2 = 1."],
    ["x = 2 ali x = -2", "Reši enačbo 6/x^2-1 = 2."], ["x = 5", "Reši enačbo x+1/2 = 3."]])
    assert.equal(await sodi(t, n), null, t);
});

test("43. pregled: »3 +- 1« v izrazu: brez sodbe", { skip }, async () => {
  for (const [t, n] of [["x = 3 +- 1", "Reši (x - 3)^2 = 1."], ["x = (6 +- 2)/2", "Reši x^2 - 6x + 8 = 0."], ["x = 3 -+ 1", "Reši (x - 3)^2 = 1."]])
    assert.equal(await sodi(t, n), null, t);
});
