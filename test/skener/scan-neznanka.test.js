// AUDIT-182 in AUDIT-183 (najdeno ob pregledu #1407, 9. 12.): lažno »Napačno« v skenerju.
//   182: »C_{10}^{3} = 120« je po prepisu 120 = 120, enačba brez neznanke: seznam rešitev o njej ne pove ničesar.
//   183: »V_1^2 = 4« z rešitvama 2 in −2: preverjanje je vstavljalo x (AI ime neznanke odreže na 2 znaka), zato »2 ni rešitev«.
// Isti razred: »a^2 = 4« z »variable: x« (AI napačno poimenuje neznanko) je bil »Napačno«, »ni rešitve« pa celo »Preverjeno«.
import test from "node:test";
import assert from "node:assert/strict";
import { verifyAiFull } from "../../server/scan.js";
import { casAvailable } from "../../server/cas.js";
import { svezaCrka, vzorecImena, preimenujIndeks } from "../../public/scan/neznanka.js";

const eq = (solutions, variable) => ({ kind: "equation", solutions, ...(variable ? { variable } : {}) });
const nacini = async () => [false, ...((await casAvailable()) ? [true] : [])];
const status = async (t, s, cas) => (await verifyAiFull(t, s, { cas })).status;

test("AUDIT-182: enačba brez neznanke ni nikoli »Napačno« ne »Preverjeno«", async () => {
  for (const cas of await nacini()) {
    for (const [t, s] of [
      ["C_{10}^{3} = 120", eq([])],
      ["C_{10}^{3} = 120", eq(["1"])],
      ["C(10,3) = 120", eq([])],
      ["3 = 3", eq([])],
      ["2 + 2 = 5", eq([])], // napačna trditev: prazen seznam rešitev je ne »potrdi«
      ["5 < 7", { kind: "inequality", value: "(-oo, oo)" }],
    ]) assert.equal(await status(t, s, cas), "unverified", `${t} ${JSON.stringify(s)} cas=${cas}`);
  }
});

test("AUDIT-183: neznanka z indeksom (V_1, x_0, a_n) se preveri kot neznanka", async () => {
  for (const cas of await nacini()) {
    for (const [t, s] of [
      ["V_1^2=4", eq(["2", "-2"])],
      ["V_1^2=4", eq(["V_1 = 2", "V_1 = -2"], "V_")],
      ["V_{1}^{2}=4", eq(["V_{1} = 2", "V_{1} = -2"])],
      ["x_0^2-9=0", eq(["3", "-3"], "x_")],
      ["a_n + 3 = 5", eq(["2"])],
      ["V_1^2<4", { kind: "inequality", value: "(-2,2)" }],
    ]) assert.equal(await status(t, s, cas), "verified", `${t} ${JSON.stringify(s)} cas=${cas}`);
    // napačni odgovori ostanejo »Napačno«
    for (const [t, s] of [
      ["V_1^2=4", eq(["2"])],
      ["V_1^2=4", eq(["3", "-3"])],
      ["x_0^2-9=0", eq(["3"], "x_")],
      ["a_n + 3 = 5", eq(["3"])],
      ["V_1^2<4", { kind: "inequality", value: "(-3,3)" }],
    ]) assert.equal(await status(t, s, cas), "wrong", `${t} ${JSON.stringify(s)} cas=${cas}`);
  }
});

test("neodvisni pregled 10. 12.: koeficient pred imenom, kombinatorika s črko v indeksu", async () => {
  for (const cas of await nacini()) {
    for (const [t, s] of [
      ["2V_1 = 5", eq(["2.5"])],
      ["4V_1 = 8", eq(["2"])],
      ["3x_0 - 6 = 0", eq(["x_0 = 2"])],
      ["V_1^2 = 4V_1", eq(["0", "4"])],
      ["F_1 = 2F_1 - 3", eq(["3"])],
    ]) assert.equal(await status(t, s, cas), "verified", `${t} cas=${cas}`);
    assert.equal(await status("4V_1 = 8", eq(["3"]), cas), "wrong");
    // »V_n^2«, »C_n^2«, »P_n«: lahko variacije, kombinacije, permutacije n elementov, ne potenca: ne sodimo
    for (const [t, s] of [
      ["V_n^2=16", eq(["4", "-4"])],
      ["C_n^2=4", eq(["2", "-2"])],
      ["P_n=6", eq(["6"])],
      ["P_n=6", eq(["3"])],
      ["C_n^2=10", eq(["5"])],
    ]) assert.equal(await status(t, s, cas), "unverified", `${t} ${JSON.stringify(s)} cas=${cas}`);
  }
});

test("edina neznanka z eno črko: vstavljamo v njo, ne v x iz odgovora AI", async () => {
  for (const cas of await nacini()) {
    assert.equal(await status("a^2=4", eq(["2", "-2"], "x"), cas), "verified");
    assert.equal(await status("a^2=4", eq(["2", "-2"]), cas), "verified");
    assert.equal(await status("a^2=4", eq(["2"], "x"), cas), "wrong");
    // »ni rešitve« ni več lažno potrjen, ker se a ne vstavlja v x
    assert.equal(await status("a^2=4", eq([], "x"), cas), "wrong");
  }
});

test("neznanka.js: vzorec imena zadene le celo ime, sveža črka je ni v besedilu", () => {
  const re = vzorecImena("V_1");
  const zad = (s) => s.match(re) || [];
  assert.deepEqual(zad("V_1^2 + V_{1} + V_(1) = 3"), ["V_1", "V_{1}", "V_(1)"]);
  assert.deepEqual(zad("V_12 + AV_1 + V_1a + \\V_1"), []);
  assert.deepEqual(zad("2V_1 + 0,5V_{1}"), ["V_1", "V_{1}"]);
  assert.equal(vzorecImena("x"), null);
  assert.equal(vzorecImena("V_1+2"), null);
  assert.equal(svezaCrka(["V_1^2=4"]), "x");
  assert.equal(svezaCrka(["exp(V_1)=2"]), "u");
  assert.equal(svezaCrka(["xuwztyqsrpmn"]), null);
  assert.deepEqual(preimenujIndeks("V_1", ["V_1^2=4", "V_1 = 2"]), { crka: "x", besedila: ["x^2=4", "x = 2"] });
  assert.equal(preimenujIndeks("V_1", ["y=4", "2"]), null); // ime ni v nalogi
});
