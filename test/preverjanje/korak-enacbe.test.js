// Prehodi med enačbami v istem koraku (server/preverjanje/korak-enacbe.js, j 10. 12. 2026). Potrebuje SymPy.
import { test } from "node:test";
import assert from "node:assert/strict";
import { korakEnacbe } from "../../server/preverjanje/korak-enacbe.js";
import { casAvailable, casStop } from "../../server/cas.js";

const skip = !(await casAvailable()) && "SymPy ni na voljo";
const rok = () => Date.now() + 20000;
test.after(() => casStop());

test("napačen prehod: napačno; izgubljena rešitev pri čisti enačbi: nepopolno", { skip }, async () => {
  for (const t of ["32 = 2^5, torej x + 1 = 5 in x = 6", "k^3 = 162/6 = 27, k = 9", "2^(-x) > 2^3, torej -x > 3 in x > -3", "9 - y = 4, y = -5"])
    assert.equal((await korakEnacbe(t, { rok: rok() }))?.wrong, true, t);
  // »nepopolno« le pri nalogi »Reši …« brez pogoja (34. pregled); pri stacionarnih točkah brez sodbe
  const k = await korakEnacbe("x^2 - 3x = 0, x = 3", { naloga: "Reši enačbo x^2 = 3x.", rok: rok() });
  assert.equal(k?.partial, true);
  assert.equal(await korakEnacbe("f'(x) = 3x^2 - 6x = 0, x = 2", { naloga: "Poišči stacionarne točke funkcije f(x) = x^3 - 3x^2 + 1.", rok: rok() }), null);
});

test("pravilen prehod, seznam rešitev, oznaka operacije, istovetnost, namerna izguba: brez sodbe", { skip }, async () => {
  const brez = [
    ["3^(2x) = 3^3, torej 2x = 3 in x = 3/2", ""],
    ["(x - 2)(x - 3) = 0, x = 2, x = 3", "Reši x^2 - 5x + 6 = 0"],
    ["x^2 - 2x - 3x + 6 = 0\nx(x - 2) - 3(x - 2) = 0\n(x - 2)(x - 3) = 0\nx = 2, x = 3", ""],
    ["x - 1 = 0 → x = 1; x + 2 = 0 → x = -2\nx < -2 ali x > 1", ""],
    ["x > -2 in x < 2", ""],
    ["2x + 3 = 9 / -3\n2x = 6\nx = 3", ""],
    ["(x + 1)^2 = x^2 + 2x + 1, torej x^2 + 2x + 1 = 2x + 5, x^2 = 4, x = 2 ali x = -2", ""],
    ["x^2 = 9, x = 3", "Reši enačbo log_2(x - 1) + log_2(x + 1) = 3."],
    ["r² = 1,44, r = 1,2, p = 20 %", "Kapital se v dveh letih poveča s 500 € na 720 €. Kolikšna je obrestna mera?"],
    ["q^2 = 9, q = 3", "V geometrijskem zaporedju je a1 = 2 in a3 = 18. Določi q."],
    ["- x = 2\n- x = 3", ""],
    ["log(x + x - 3) = 1, torej 2x - 3 = 10", ""],
    ["Reši 2x = 6\n3x = 12\nx = 3\nx = 4", ""],
  ];
  for (const [t, naloga] of brez) assert.equal(await korakEnacbe(t, { naloga, rok: rok() }), null, t);
});

test("33. pregled: primeri razcepa (absolutna vrednost, analiza predznaka, bikvadratna) niso prehod", { skip }, async () => {
  for (const [t, naloga] of [
    ["x − 1 = 3\n-(x − 1) = 3", "Reši enačbo |x − 1| = 3."],
    ["4x − 5 = 7, -4x + 5 = 7", "Reši enačbo |4x − 5| = 7."],
    ["x − 1 < 2\nx − 1 > -2", "Reši neenačbo |x − 1| < 2."],
    ["x − 1 > 0 in x − 3 < 0", "Reši neenačbo (x − 1)(x − 3) < 0."],
    ["(x − 1)(x − 3) < 0\nx − 1 > 0, x − 3 < 0", "Reši neenačbo (x − 1)(x − 3) < 0."],
    ["x^2 = 1, x^2 = 4", "Reši enačbo x^4 - 5x^2 + 4 = 0."],
    ["2^x = 1, 2^x = 4", "Reši enačbo 4^x - 5·2^x + 4 = 0."],
  ]) assert.equal(await korakEnacbe(t, { naloga, rok: rok() }), null, t);
});

test("34. pregled: izbira ene rešitve, možna tuja rešitev, inštruktor vodi k primeru: brez sodbe »nepopolno«", { skip }, async () => {
  for (const [t, naloga, tutor = ""] of [
    ["x^2 - 5x + 6 = 0, x = 3", "Poišči največjo rešitev enačbe x^2 - 5x + 6 = 0."],
    ["x^2 - 2x = 0, x = 2", "Reši enačbo x^2 = 2x, x ≠ 0."],
    ["x^2 - 1 = 0, x = -1", "Za katere x velja $\\frac{x^2-1}{x-1}=0$?"],
    ["x + 2 = x^2, x = 2", "Reši enačbo koren iz (x + 2) = x."],
    ["x^4 = 81, x = 3", "Reši enačbo x^4 = 81.", "Najprej poišči pozitivno rešitev."],
  ]) assert.equal(await korakEnacbe(t, { naloga, tutor, rok: rok() }), null, t);
});

test("35. pregled: več vrednosti za enim »=«, poševnica, tisočice s piko, »2^2x«: brez sodbe", { skip }, async () => {
  for (const [t, naloga] of [
    ["x^2 - 5x + 6 = 0, x = 2, 3", "Reši x^2 - 5x + 6 = 0"],
    ["x^2 = 9 → x = 3 in -3", "Reši x^2 = 9"],
    ["x^2 - 5x + 6 = 0, x = 2 / x = 3", "Reši x^2 - 5x + 6 = 0"],
    ["x - 200 = 1.000, x = 1.200", ""],
    ["2^2x = 16, 2x = 4, x = 2", ""],
  ]) assert.equal(await korakEnacbe(t, { naloga, rok: rok() }), null, t);
});

test("36. pregled: zapis operacije v oklepaju ali za zvezdico, dvoumno deljenje: brez sodbe", { skip }, async () => {
  for (const t of ["2x + 3 = 7   (−3)\n2x = 4", "x - 5 = 2 (+5)\nx = 7", "2x + 3 = 7 *(-1)\n-2x - 3 = -7", "x/2π = 1, x = 2π", "1/2x = 3, x = 1/6"])
    assert.equal(await korakEnacbe(t, { rok: rok() }), null, t);
});

test("37. pregled: drugi primer |L| z obrnjenim predznakom, dve različni enačbi, pogoji: brez sodbe", { skip }, async () => {
  for (const t of ["x − 1 = 3, 1 − x = 3", "2x − 3 = 5\n3 − 2x = 5", "x − 1 < 2\n1 − x < 2", "f(x) = x^2 − 4 = 0\nf'(x) = 2x = 0", "x^2 − 5x + 6 = 0 in 2x − 5 = 0", "x^2 − 4 > 0, x + 1 > 0", "2x + 3 = 7 − 3, 2x = 4"])
    assert.equal(await korakEnacbe(t, { naloga: "Kako naprej?", rok: rok() }), null, t);
});

test("38. pregled: dva pogoja, enačbi funkcije in odvoda; napačen obrat znaka ostane napaka", { skip }, async () => {
  for (const t of ["x - 1 > 0, x ≤ 4", "x - 3 > 0 in x < 5", "x^2 > 4, x > 1", "x - 1 > 0\nx ≤ 4", "2x - 6 = 0\nx^2 - 6x + 5 = 0", "x^2 - 4x + 3 = 0\n2x - 4 = 1"])
    assert.equal(await korakEnacbe(t, { rok: rok() }), null, t);
  assert.equal((await korakEnacbe("-2x > 4, x > -2", { rok: rok() }))?.wrong, true);
});

test("39. pregled: drug pogoj z drugo mejo ni prehod; obrat znaka ostane napaka", { skip }, async () => {
  for (const t of ["4 - x > 0, x ≥ 1", "x + 1 > 0, x ≥ -3", "-x + 4 > 0\nx ≥ 1"])
    assert.equal(await korakEnacbe(t, { rok: rok() }), null, t);
  assert.equal((await korakEnacbe("-2x > 4, x > -2", { rok: rok() }))?.wrong, true);
});

test("40. pregled: unija ali presek z dvojno neenačbo, »x^1/2«, decimalna osnova logaritma: brez sodbe", { skip }, async () => {
  for (const t of ["(x + 1)x(x - 1) > 0\n-1 < x < 0\nx > 1", "x^2 - 9 < 0\n-3 < x < 3\nx - 1 > 0\n1 < x < 3", "4 - x^2 > 0\n-2 < x < 2\nx > 0\n0 < x < 2",
    "x^1/2 = 3, x = 9", "log_0,5(x) > 1\n0 < x < 0,5", "√x+1 = 3, x+1 = 9"])
    assert.equal(await korakEnacbe(t, { rok: rok() }), null, t);
  assert.equal((await korakEnacbe("x^2 < 4\n-4 < x < 4", { rok: rok() }))?.wrong, true);
});

test("41. pregled: druga rešitev z besedami ni izgubljena; »4^x/2«, »√x/2«: brez sodbe", { skip }, async () => {
  for (const [t, n] of [["x^2 = 4, torej x = 2 in tudi x = -2.", "Reši enačbo x^2 = 4."], ["x² = 4 → x = 2, druga rešitev je x = −2", "Reši enačbo x^2 = 4."],
    ["(x - 2)(x - 3) = 0 → x = 2, še x = 3", "Reši enačbo x^2 - 5x + 6 = 0."], ["√x/2 = 3, x/2 = 9, x = 18", ""]])
    assert.equal(await korakEnacbe(t, { naloga: n, rok: rok() }), null, t);
  assert.equal((await korakEnacbe("x^2 = 3x, x = 3", { naloga: "Reši enačbo x^2 = 3x.", rok: rok() }))?.partial, true);
});

test("42. pregled: druga rešitev za b, »±« kot »+-«, neenačba ob pogoju naloge ali sporočila: brez sodbe", { skip }, async () => {
  for (const [t, n] of [["x^2 = 9, x = 3, pa še −3", "Reši enačbo x^2 = 9."], ["x^2 = 9, x = 3, negativna rešitev je −3", "Reši enačbo x^2 = 9."],
    ["x^2 = 9 → x = +-3", "Reši enačbo x^2 = 9."], ["x^2 = 9, x = 3 in –3", "Reši enačbo x^2 = 9."], ["x^2 = 9 → x = 3.\nx = −3.", "Reši enačbo x^2 = 9."],
    ["1/x > 2 → 1 > 2x → x < 1/2", "Reši 1/x > 2 za x > 0."], ["x > 0, zato 1/x > 2 → 1 > 2x", ""]])
    assert.equal(await korakEnacbe(t, { naloga: n, rok: rok() }), null, t);
  assert.equal((await korakEnacbe("2^(-x) > 2^3, torej -x > 3 in x > -3", { naloga: "Reši neenačbo (1/2)^x > 8", rok: rok() }))?.wrong, true);
});

test("43. pregled: pogoj primera pri neenačbi, »//« kot zapis operacije: brez sodbe", { skip }, async () => {
  const n = "Reši neenačbo (x-1)/x > 2.";
  for (const [t, p] of [["x<0:\n(x-1)/x > 2\nx - 1 < 2x", ""], ["(x-1)/x > 2\nx - 1 > 2x", "Obravnavaj primer x > 0."], ["(x-1)/x > 2\nx > 0\nx - 1 > 2x", ""]])
    assert.equal(await korakEnacbe(t, { naloga: n, tutor: p, rok: rok() }), null, t);
  assert.equal(await korakEnacbe("x - 3 > 0\n2x + 1 < x - 3", { naloga: "Reši neenačbo (2x + 1)/(x - 3) < 1.", rok: rok() }), null);
  assert.equal(await korakEnacbe("2x + 3 = 7 //-3\n2x = 4", { rok: rok() }), null);
});

test("44. pregled: predpostavka z besedo, pogoj za korakom: brez sodbe", { skip }, async () => {
  for (const t of ["Naj bo x < 3.\n6/(x - 3) > 3\n6 < 3(x - 3)", "1/x < 2\n1 > 2x\nx < 1/2 in x < 0", "Množim z x, ki je < 0. 1/x < 2 → 1 > 2x"])
    assert.equal(await korakEnacbe(t, { rok: rok() }), null, t);
});

test("MAT-15: zaokrožen približek rešitve ni napačen prehod", { skip }, async () => {
  assert.equal(await korakEnacbe("3x = 10, x = 3.33", { naloga: "Reši enačbo 3x + 2 = 12 in rezultat zaokroži na dve decimalki.", tutor: "Kaj dobiš?", rok: rok() }), null);
  assert.equal(await korakEnacbe("7x = 22, x = 3.14", { naloga: "Reši enačbo 7x = 22.", tutor: "Kaj dobiš?", rok: rok() }), null);
  assert.equal((await korakEnacbe("3x = 10, x = 4", { naloga: "Reši enačbo 3x + 2 = 12.", tutor: "Kaj dobiš?", rok: rok() }))?.wrong, true);
  // naloga zahteva zaokrožitev na celo število: »x = 3« ni napačen prehod
  assert.equal(await korakEnacbe("3x = 10, x = 3", { naloga: "Reši enačbo 3x + 2 = 12 in rezultat zaokroži na celo število.", tutor: "Kaj dobiš?", rok: rok() }), null);
  assert.equal(await korakEnacbe("3x = 10, x = 3", { naloga: "Reši enačbo 3x + 2 = 12.", tutor: "Zaokroži na celo število. Kaj dobiš?", rok: rok() }), null);
  for (const [naloga, tutor] of [["Reši enačbo 3x + 2 = 12. Rešitev podaj na najbližje celo število.", "Kaj dobiš?"], ["Reši enačbo 3x + 2 = 12 v celih številih.", "Kaj dobiš?"],
    ["Reši enačbo 3x + 2 = 12 na enice natančno.", "Kaj dobiš?"], ["Reši enačbo 3x + 2 = 12.", "Zapiši x kot celo število."], ["Solve 3x + 2 = 12 and round to the nearest whole number.", "What do you get?"],
    ["Löse 3x + 2 = 12 und runde auf ganze Zahlen.", "Was bekommst du?"]])
    assert.equal(await korakEnacbe("3x = 10, x = 3", { naloga, tutor, rok: rok() }), null, naloga);
});
