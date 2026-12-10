// Imenovane trditve v koraku (server/preverjanje/imenovane.js, j 10. 12. 2026). Potrebuje SymPy.
import { test } from "node:test";
import assert from "node:assert/strict";
import { imenovane, ustreza } from "../../server/preverjanje/imenovane.js";
import { casAvailable, casStop } from "../../server/cas.js";

const skip = !(await casAvailable()) && "SymPy ni na voljo";
const rok = () => Date.now() + 20000;
test.after(() => casStop());
const sodi = async (t, naloga, tutor = "") => (await imenovane(t, { naloga, tutor, rok: rok() }))?.verdict ?? null;

test("napačna imenovana trditev: napačno", { skip }, async () => {
  const primeri = [
    ["D = 25 - 24 = 1", "Reši enačbo 2x^2 - 5x - 3 = 0.", "Izračunaj diskriminanto. Koliko je $D$?"],
    ["f'(x) = 4(3x^2 - 1)^3", "Odvajaj f(x) = (3x^2 - 1)^4.", "Uporabi pravilo za odvod sestavljene funkcije. Kaj dobiš?"],
    ["a20 = 7 + 20 * 3 = 67", "Aritmetično zaporedje ima a1 = 7 in d = 3. Izračunaj a20.", "Kako se glasi splošni člen aritmetičnega zaporedja?"],
    ["f(-1) = -6", "Dana je funkcija f(x) = 2^x - 4. Izračunaj f(-1).", "Vstavi $x = -1$. Koliko je $f(-1)$?"],
  ];
  for (const [t, n, p] of primeri) assert.equal((await sodi(t, n, p))?.wrong, true, t);
});

test("pravilna trditev, ki odgovarja na vprašanje: pravilno", { skip }, async () => {
  const v = await sodi("f'(x) = -2/(x-1)^2", "Odvajaj f(x) = (x + 1)/(x - 1).", "Uporabi pravilo za odvod kvocienta.");
  assert.equal(v?.wrong, false);
  assert.match(v.note, /was not checked/);
});

test("trditev o drugi količini, delni rezultat, nedokončana oblika, enačba = 0: brez potrditve", { skip }, async () => {
  const brez = [
    ["f'(x) = 2x", "Odvajaj f(x) = x^2 + 3x.", "Odvajaj $x^2$. Kaj dobiš?"],
    ["f'(x) = 3x^2", "Odvajaj f(x) = x^3 + 1.", "Odvajaj tvoj rezultat."],
    ["f'(x) = 3x^2", "Odvajaj f(x) = x^3 + 2x.", "Kaj dobiš za odvod prvega člena?"],
    ["f'(x) = 2x + 5 - 5", "Odvajaj f(x) = x^2 + 5.", "Kaj dobiš?"],
    ["f'(x) = 3x^2 - 2 = 0", "Odvajaj f(x) = x^3 - 2x.", ""],
    ["f(1) = 0", "Dana je f(x) = x^2 - 1. Izračunaj f(-1) in f(2).", ""],
    ["Ni res, da je f(2) = 3", "Dana je f(x) = x + 1.", ""],
  ];
  for (const [t, n, p] of brez) {
    const v = await sodi(t, n, p);
    assert.equal(v, null, `${t} | ${p} → ${v?.finding}`);
  }
});

test("ustreza: inštruktorjev drug izraz ali »v točki« prepreči sodbo", () => {
  assert.equal(ustreza("f'(x)", "Odvajaj $x^2$.", "Odvajaj f(x) = x^2 + 1.").zavrni, false);
  assert.equal(ustreza("f'(x)", "Koliko je odvod v točki x = 1?", "Odvajaj f(x) = x^2.").potrdi, false);
  assert.equal(ustreza("D", "Koliko je $D$?", "Reši x^2 - 5x + 6 = 0.").potrdi, true);
});
