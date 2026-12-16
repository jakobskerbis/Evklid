// Varovalo za živo zavrnitev pri računskih nalogah (server/preverjanje/varna-zavrnitev.js, 47. neodvisni pregled):
// vmesni korak po namigu, opis druge količine ali pravilna veriga dela naloge ne dobi »napačno«; prave napake ostanejo.
import { test, after } from "node:test";
import assert from "node:assert/strict";
import { casAvailable, casStop } from "../../server/cas.js";
import { presolve, looksLikeTask } from "../../server/live-check.js";
import { stepVerdict } from "../../server/sodba-koraka.js";
import { sodbaKlepeta } from "../../server/preverjanje/sodba-klepeta.js";

const HAVE = await casAvailable();
after(() => casStop());
const skip = !HAVE && "SymPy ni na voljo";
const kasneje = (naloga, text, prevTutorText = "Kaj dobiš?") =>
  sodbaKlepeta({ text, isFirst: false, claimAsked: true, earlier: [naloga], taskMsg: naloga, firstPre: presolve(naloga, { first: true, narrow: false }), prevTutorText, stepVerdict, presolve, looksLikeTask });
const prvo = (text) => sodbaKlepeta({ text, isFirst: true, claimAsked: false, earlier: [], firstPre: null, prevTutorText: "", stepVerdict, presolve, looksLikeTask });
const vrsta = (k) => (!k?.verdict ? null : k.verdict.wrong ? "napacno" : k.verdict.partial ? "nepopolno" : "pravilno");

test("47. pregled: vmesni korak po namigu, druga količina, veriga dela naloge: brez zavrnitve", { skip }, async () => {
  for (const [n, t, p] of [
    ["Izračunaj (12/18)^2.", "2/3", "Okrajšaj ulomek."], ["Poenostavi (2x + 4)/2.", "2(x + 2)", "Kar izpostavi."],
    ["Poenostavi 3(x+1)^2.", "x^2 + 2x + 1", "Uporabi obrazec."], ["Razstavi 3x^2 - 12.", "(x-2)(x+2)", "Uporabi obrazec."],
    ["Izračunaj (sin 30°)^2.", "1/2", "Koliko je sin?"], ["Izračunaj ∫ x(x+1) dx.", "x^2 + x", "Odpravi oklepaj."],
    ["Izračunaj 3/4 + 1/6.", "Skupni imenovalec je 12.", "Kaj dobiš?"], ["Izračunaj |3 - 4i| + 2.", "|3 - 4i| je 5.", "Kaj dobiš?"],
    ["Odvajaj f(x) = x^3 sin x.", "3x^2", "Uporabi pravilo za odvod produkta."], ["Razstavi x^3 - 4x.", "x^2 - 4 = (x - 2)(x + 2)", "Kaj dobiš?"],
    ["Izračunaj (3/4 + 1/6) · 12.", "9/12 + 2/12 = 11/12", "Kaj dobiš?"], ["Izračunaj ∫ (3x^2 + 2x) dx.", "∫ 3x^2 dx = x^3 + C", "Kaj dobiš?"],
    ["Poenostavi 3(x+1)^2.", "x^2 + 2x + 1", "Kako bi začel?"], ["Razstavi x^2 - 5x + 6.", "x_1 x_2 = 6", "Kaj dobiš?"],
    ["Razstavi 2x^2 - 18.", "2x^2 - 18 = 2(x^2 - 9)\nx^2 - 9 = (x-3)(x+3)\n= 2(x-3)(x+3)", "Kaj dobiš?"],
  ]) assert.notEqual(vrsta(await kasneje(n, t, p)), "napacno", `${n} | ${t} | ${p}`);
  assert.notEqual(vrsta(await prvo("Izračunaj ∫ (3x^2 + 2x) dx.\n∫ 3x^2 dx = x^3 + C\n∫ 2x dx = x^2 + C\nSkupaj: x^3 + x^2 + C")), "napacno");
});

test("47. pregled: prave napake ostanejo (splošno vprašanje, napačen korak, vprašan del, imenovan rezultat)", { skip }, async () => {
  assert.equal(vrsta(await kasneje("Izračunaj 12/18 + 1/6.", "1")), "napacno");
  assert.equal(vrsta(await kasneje("Izračunaj (2 + 3i)(1 - i)", "2 - 2i + 3i - 3i^2 = 2 + i - 3 = -1 + i", "Zmnoži vsak člen z vsakim.")), "napacno");
  assert.equal(vrsta(await kasneje("Poenostavi (2a - 3)^2 - (a + 1)(a - 1)", "4a^2 - 9", "Začni s kvadratom binoma. Koliko je $(2a - 3)^2$?")), "napacno");
  assert.equal(vrsta(await kasneje("Odvajaj f(x) = (3x^2 - 1)^4", "f'(x) = 4(3x^2 - 1)^3", "Uporabi pravilo za odvod sestavljene funkcije. Kaj dobiš?")), "napacno");
  assert.equal(vrsta(await kasneje("Izračunaj ∫ x^3 dx", "3x^2 + C", "Katero pravilo za integral potence poznaš?")), "napacno");
  assert.equal(vrsta(await kasneje("Izračunaj 3/4 + 1/6.", "3/4 + 1/6 = 4/10")), "napacno");
});

test("48. pregled: dve vrednosti z »ne«/»da«/»ali« nista ena trditev: brez zavrnitve", { skip }, async () => {
  for (const [n, t, p] of [
    ["Izračunaj 2/3 + 5/6.", "Rezultat je 3/2, ne 5/3", "Kakšen je tvoj odgovor?"],
    ["Razstavi x^2 + 5x + 6.", "(x + 2)(x + 3) da, (x + 1)(x + 6) ne", "Kakšen je rezultat?"],
    ["Izračunaj ∫ cos x dx.", "sin x + C, ne -sin x + C", "Kakšen je rezultat?"],
    ["Izračunaj 2/3 + 5/6.", "Je rezultat 3/2 ali 5/3?", "Kaj dobiš?"],
    ["Reši enačbo 2x + 3 = 9.", "x = 3 da, x = 6 ne", "Kaj dobiš?"],
  ]) assert.notEqual(vrsta(await kasneje(n, t, p)), "napacno", `${n} | ${t} | ${p}`);
  assert.notEqual(vrsta(await prvo("Izračunaj 2/3 + 5/6. Rezultat je 3/2, ne 5/3")), "napacno");
  // ena vrednost ostane zavrnjena
  assert.equal(vrsta(await kasneje("Izračunaj 12/18 + 1/6.", "Torej je 1.")), "napacno");
});

test("49. pregled: »oz.«/»tj.« med rešitvama, tisočice s piko, kratka perioda: brez lažne zavrnitve", { skip }, async () => {
  const p = "Kakšen je tvoj odgovor?";
  for (const [n, t] of [
    ["Reši $x^2 + 2x - 24 = 0$.", "x = -6 oz. x = 4"], ["Reši enačbo |x - 3| = 5.", "x = 8 tj. x = -2"],
    ["Izračunaj 500 · 16.", "8.000,00"], ["Izračunaj 75 · 40.", "3,000.00"],
    ["Reši enačbo cos(2x) = 0.", "x = π/4 + kπ/2"], ["Reši enačbo sin(3x) = 0.", "x = k·60°"],
  ]) assert.ok(!["napacno", "nepopolno"].includes(vrsta(await kasneje(n, t, p))), `${n} | ${t}`);
  // napačna prva vrednost pred »oz.« se ne izgubi
  assert.equal(vrsta(await kasneje("Reši $x^2 + 2x - 24 = 0$.", "x = 1 oz. x = 4", p)), "napacno");
});
