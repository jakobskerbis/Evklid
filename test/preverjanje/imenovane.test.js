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

test("33. pregled: vmesna količina, druga enačba v vprašanju, razdalja od izhodišča, dvoumen predpis: brez sodbe", { skip }, async () => {
  for (const [t, naloga, tutor = ""] of [
    ["f(1) = 0", "Dana je funkcija f(x) = x^2 - 3x + 2. Izračunaj f(1) in f(2).", "Kaj dobiš?"],
    ["f(1) = 0", "f(x) = x^2 - 3x + 2. Izračunaj f(1) - f(2)."],
    ["g(1) = 1", "Dani sta funkciji f(x) = x^2 - 4 in g(x) = 2x - 1. Izračunaj f(g(1))."],
    ["s5 = 15", "V aritmetičnem zaporedju je a1 = 1 in d = 1. Koliko je vsota členov od a5 do a10?"],
    ["s5 = 15", "V aritmetičnem zaporedju je a1 = 1 in d = 1. Kateri je 5. člen in koliko je vsota prvih 5 členov?"],
    ["a10 = 1", "V aritmetičnem zaporedju je a1 = 10 in d = -1. Izračunaj splošni člen."],
    ["D = 16", "Reši enačbo x^2 - 5x + 6 = 0.", "Za vajo: kolikšna je diskriminanta enačbe $x^2 - 2x - 3 = 0$?"],
    ["d = 2,24", "Dani sta točki A(1, 2) in B(4, 6). Izračunaj razdaljo točke A od izhodišča."],
    ["f(4) = 1/8", "Dana je funkcija f(x) = 1/2x. Izračunaj f(4)."],
    ["f(30) = 0,5", "Dana je funkcija f(x) = sin x. Izračunaj f(30)."],
  ]) assert.equal(await sodi(t, naloga, tutor), null, `${t} | ${naloga}`);
  assert.equal((await sodi("f(2) = 0", "Dana je funkcija f(x) = x^2 - 4. Izračunaj f(2)."))?.status, "pravilno");
  assert.equal((await sodi("s10 = 55", "V aritmetičnem zaporedju je a1 = 1 in d = 1. Izračunaj vsoto prvih 10 členov."))?.status, "pravilno");
});

test("34. pregled: odvod v točki brez odvoda, nedefinirana točka, odsekoma podana funkcija: brez sodbe", { skip }, async () => {
  for (const [t, naloga] of [
    ["f'(0) = 0", "f(x) = |x|. Izračunaj f'(0)."],
    ["f'(1) = 1", "f(x) = (x^2 - 1)/(x - 1). Izračunaj f'(1)."],
    ["f(3) = 7", "f(x) = 2x + 1 za x < 0 in x^2 za x ≥ 0. Izračunaj f(3)."],
    ["f(5) = 11", "f(x) = 2x + 1 na intervalu [0, 3]. Izračunaj f(5)."],
    ["f(9) = 3", "Dana je funkcija f(x) = x^1/2. Izračunaj f(9)."],
  ]) assert.equal(await sodi(t, naloga), null, t);
  assert.equal((await sodi("f'(2) = 12", "Dana je funkcija f(x) = x^3. Izračunaj f'(2)."))?.status, "pravilno");
});

test("35. pregled: definicijsko območje z ∈ ali puščico, »2^2x«: brez sodbe", { skip }, async () => {
  for (const [t, naloga] of [
    ["f(5) = 11", "f(x) = 2x + 1, x ∈ (0, 3). Izračunaj f(5)."],
    ["f(-1) = -1", "f(x) = 2x + 1, x ∈ ℕ. Izračunaj f(-1)."],
    ["f(5) = 11", "Funkcija f: (0, 3) → ℝ, f(x) = 2x + 1. Izračunaj f(5)."],
    ["f(2) = 8", "f(x) = 2^2x. Izračunaj f(2)."],
  ]) assert.equal(await sodi(t, naloga), null, t);
});

test("36. pregled: velika cela števila, zaokrožitev brez cifer, tretja točka, območje z besedami, »k =«: brez lažne sodbe", { skip }, async () => {
  for (const [t, naloga] of [
    ["s30 = 2^30 = 1073741824", "V geometrijskem zaporedju je a1 = 1 in q = 2. Izračunaj vsoto prvih 30 členov."],
    ["f(0,1) = 0,00", "Dana je funkcija f(x) = x^3. Izračunaj f(0,1)."],
    ["d = 5", "Dane so točke A(1, 1), B(4, 5) in C = (7, 9). Izračunaj razdaljo med A in C."],
    ["d = 10", "Mravlja leze iz točke A(1, 1) v točko B(4, 5) in nazaj. Kolikšno razdaljo prepleze?"],
    ["f(1/2) = 2", "f(x) = 2x + 1, kjer je x celo število. Izračunaj f(1/2)."],
    ["f(-2) = 5", "f(x) = x^2 + 1 za x med 1 in 4. Izračunaj f(-2)."],
    ["a4 = 162", "Za k = 4 izračunaj člen a4 geometrijskega zaporedja z a1 = 6 in q = 3."],
    ["f(2) = π", "Dana je funkcija f(x) = x/2π. Izračunaj f(2)."],
  ]) {
    const v = await sodi(t, naloga);
    // »2^30 = 1073741824« za s30 je napaka (prava vsota 1073741823), nikoli potrditev
    assert.ok(v === null || (t === "a4 = 162" && v.status === "pravilno") || (t.startsWith("s30") && v.wrong), `${t} | ${naloga}`);
  }
});

test("38. pregled: potrditev le končne oblike", { skip }, async () => {
  for (const [t, naloga] of [
    ["f(2) = 8 - 4 + 1", "Dana je funkcija f(x) = x^3 - 2x + 1. Izračunaj f(2)."],
    ["f(3) = 4/2", "Dana je funkcija f(x) = (x + 1)/(x - 1). Izračunaj f(3)."],
    ["|a| = √169", "Dan je vektor a = (5, 12). Izračunaj dolžino vektorja a."],
  ]) assert.equal(await sodi(t, naloga), null, t);
  assert.equal((await sodi("f(2) = 5", "Dana je funkcija f(x) = x^3 - 2x + 1. Izračunaj f(2)."))?.status, "pravilno");
});

test("39. pregled: inštruktorjeva enačba ali podatek brez »$«: drug izraz, brez zavrnitve", { skip }, async () => {
  assert.equal(await sodi("D = 16", "Reši enačbo x^2 - 5x + 6 = 0.", "Izračunaj diskriminanto enačbe x^2 - 2x - 3 = 0."), null);
  assert.equal(await sodi("D = 16", "Reši enačbo x^2 - 5x + 6 = 0.", "Izračunaj diskriminanto enačbe \\(x^2 - 2x - 3 = 0\\)."), null);
  assert.equal(await sodi("f(2) = 5", "Dana je funkcija f(x) = x^2. Izračunaj f(2).", "Za vajo vzemi f(x) = 2x + 1. Koliko je f(2)?"), null);
  assert.equal(await sodi("a5 = 15", "V aritmetičnem zaporedju je a1 = 3 in d = 2. Izračunaj a5.", "Kaj pa, ko je d = 3? Koliko je a5?"), null);
  assert.equal(await sodi("f(3) = 2", "Dana je funkcija f(x) = √x + 1. Izračunaj f(3)."), null);
});

test("40. pregled: inštruktor opisno spremeni podatek ali funkcijo: brez zavrnitve; nedokončana oblika ni potrjena", { skip }, async () => {
  const n = "V aritmetičnem zaporedju je a1 = 3 in d = 2. Izračunaj a10.";
  for (const p of ["Kaj pa, če bi bila razlika 4? Koliko bi bil potem a10?", "Kaj pa, če je $d = 3$?", "Naj bo razlika za dve večja. Koliko je a10?"])
    assert.equal(await sodi("a10 = 39", n, p), null, p);
  assert.equal((await sodi("a10 = 39", n, "Koliko je $a_{10}$?"))?.wrong, true);
  assert.notEqual((await sodi("f'(x) = 3x^2 - sqrt(4)", "Odvajaj f(x) = x^3 - 2x."))?.status, "pravilno");
});

test("41. pregled: »f(x) = 1/x+1«, »4/x-1«, »log_2 x+1« v nalogi: brez sodbe", { skip }, async () => {
  for (const [t, n] of [["f(1) = 1/2", "Dana je funkcija f(x) = 1/x+1. Izračunaj f(1)."], ["f(1) = 2", "Dana je funkcija f(x) = 1/x+1. Izračunaj f(1)."],
    ["f(3) = 2", "Dana je funkcija f(x) = 4/x-1. Izračunaj f(3)."]])
    assert.equal(await sodi(t, n), null, t);
});

test("42. pregled: ime, podano dvakrat v nalogi: brez sodbe", { skip }, async () => {
  const n = "Aritmetično zaporedje ima a1 = 3 in d = 2. Zdaj vzemi a1 = 5 in d = 4. Izračunaj a20.";
  for (const t of ["a20 = 41", "a20 = 81"]) assert.equal(await sodi(t, n), null, t);
  assert.equal(await sodi("a·b = 11", "Dana sta vektorja a = (1, 2) in b = (3, 4). Izračunaj a·b. Nato vzemi a = (2, 2)."), null);
});

test("43. pregled: naloga sama spremeni podatke: brez sodbe", { skip }, async () => {
  assert.equal(await sodi("a5 = 26", "Aritmetično zaporedje ima a1 = 6 in d = 5. Vsakemu členu prištejemo 5. Izračunaj a5."), null);
  assert.equal(await sodi("a5 = 34", "Aritmetično zaporedje ima a1 = 6 in d = 5. Izračunaj a5 zaporedja z razliko 7."), null);
  assert.equal(await sodi("|a| = 5", "Vektor a = (3, 4) pomnožimo s 2. Izračunaj dolžino vektorja a."), null);
  assert.equal(await sodi("f(2) = 7", "Dana je funkcija f(x) = x^2 + 1. Koliko je f(2), če v predpisu 1 zamenjamo s 3?"), null);
});

test("45. pregled: inštruktor vpraša po drugem zaporedju, enačbi ali vektorju ali po drugem odvodu: brez zavrnitve", { skip }, async () => {
  assert.equal(await sodi("a10 = 47", "Aritmetično zaporedje ima a1 = 3 in d = 4. Izračunaj a10.", "Izračunaj a10 drugega zaporedja."), null);
  assert.equal(await sodi("D = 49", "Izračunaj diskriminanto enačbe x^2 - 5x + 6 = 0.", "Izračunaj diskriminanto druge enačbe."), null);
  assert.equal(await sodi("f'(x) = 6x", "Dana je funkcija f(x) = x^3 - 2x. Odvajaj funkcijo f.", "Odvajaj odvod."), null);
});

test("44. pregled: inštruktor imenuje količino, vprašanje naloge pa ni čisto: brez zavrnitve", { skip }, async () => {
  assert.equal(await sodi("a5 = 31", "Aritmetično zaporedje ima a1 = 3 in d = 2. Izračunaj a5 zaporedja z razliko 7.", "Koliko je $a_5$?"), null);
});

test("MAT-16: odvod v točki potrdi le točen izračun (limita v SymPy), ne končna razlika", { skip }, async () => {
  const s = async (f, t) => (await imenovane(t, { naloga: `Dana je funkcija f(x) = ${f}. Izračunaj ${t.split(" =")[0]}.`, tutor: "Kaj dobiš?", rok: Date.now() + 20000 }))?.verdict ?? null;
  assert.equal(await s("x^2 + 0.0000001x", "f'(1) = 2"), null);
  assert.equal(await s("1.0000001x^2", "f'(1) = 2"), null);
  const ok = await s("x^3 - 2x", "f'(2) = 10");
  assert.equal(ok?.wrong, false);
  assert.equal((await s("x^2 + 3x", "f'(1) = 4"))?.wrong, true);
  // pregled MAT: ost v točki (enostranski limiti se razlikujeta), veriga z zaokroženo vmesno vrednostjo
  assert.equal(await s("x^2 + sqrt(x^2 - 2x + 1)/1000000", "f'(1) = 2,000001"), null);
  assert.equal(await s("x^3", "f'(2) = 12,00001 = 12"), null);
  const ost2 = await imenovane("f''(0) = 2", { naloga: "Dana je funkcija f(x) = x^2 + x*sqrt(x^2)/1000. Izračunaj f''(0).", tutor: "Kaj dobiš?", rok: rok() });
  assert.equal(ost2?.verdict ?? null, null);
  // zavrnitev le s točno dvostransko limito; brez izmišljene vrednosti, ko odvod ne obstaja (2. pregled MAT)
  assert.equal(await s("100000000x^3", "f'(0) = 0"), null);
  assert.equal(await s("x^(1/3)", "f'(0) = 0"), null);
  const sq = await s("sqrt(x)", "f'(4) = 1");
  assert.equal(sq?.wrong, true);
  assert.match(sq.finding, /f'\(4\) = 1\/4/);
  for (const [f, t] of [["abs(x)", "f''(0) = 0"], ["x^2 + abs(x)", "f''(0) = 2"]])
    assert.equal((await imenovane(t, { naloga: `Dana je funkcija f(x) = ${f}. Izračunaj f''(0).`, tutor: "Kaj dobiš?", rok: rok() }))?.verdict ?? null, null, f);
  const d2 = await imenovane("f''(1) = 6", { naloga: "Dana je funkcija f(x) = x^3 + 1. Izračunaj f''(1).", tutor: "Kaj dobiš?", rok: rok() });
  assert.equal(d2?.verdict?.wrong, false);
});

test("MAT-17: potrditev z numerično preverjenim računom ni označena kot točna", { skip }, async () => {
  const r = (await imenovane("f'(x) = 3x^2; 1/3 = 0,33", { naloga: "Dana je funkcija f(x) = x^3. Odvajaj f.", tutor: "Kaj dobiš?", rok: rok() }))?.verdict;
  assert.equal(r?.how, "numeric");
  assert.equal((await imenovane("f'(x) = 3x^2", { naloga: "Dana je funkcija f(x) = x^3. Odvajaj f.", tutor: "Kaj dobiš?", rok: rok() }))?.verdict?.how, "symbolic");
});
