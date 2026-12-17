// MAT-04 in MAT-22 (nit »Odpravi matematične napake in uskladi jedro«, 17. 12. 2026; /mnt/project-files/evklid/matematika-17-12):
//   MAT-04: plavajoča vejica ob polu zavrne pravilen točen odgovor (1/(x − 1000) = 10³⁰ z 1000 + 10⁻³⁰), iskanje ničel
//           zgreši −10⁻¹⁰ pri 1/x² = 10²⁰ (nepopoln odgovor potrjen), (−1)^(1/10¹³) = 1 potrjeno, čeprav v ℝ ni definirano.
//   MAT-22: cos(x°) = 0 z »90° + 180°·k«: stopinje pretvorjene dvakrat, pravilna rešitev »Napačno«.
// Pravilo: ob negotovosti brez sodbe, nikoli »Napačno« za pravilen odgovor ne »Preverjeno« za napačnega.
import test from "node:test";
import assert from "node:assert/strict";
import { verifyAiFull } from "../../server/scan.js";
import { casAvailable } from "../../server/cas.js";
import { negotovaPotenca, imenovalecTocnoNic, stopinjeNeznanke, negotovoBlizu, mesaneVelikosti } from "../../public/scan/natancnost.js";

const eq = (solutions) => ({ kind: "equation", variable: "x", solutions });
const nacini = async () => [false, ...((await casAvailable()) ? [true] : [])];
const status = async (t, s, cas) => (await verifyAiFull(t, s, { cas })).status;
const POTRJENO = new Set(["verified", "numeric", "partial"]);

test("MAT-04: pravilen točen odgovor ob polu ni »Napačno«", async () => {
  for (const cas of await nacini()) {
    for (const [t, s] of [
      ["1/(x-1000)=10^30", eq(["1000+10^(-30)"])],
      ["1/(x-1000)=10^30", eq(["x = 1000 + 10^(-30)"])],
      ["1/(x-1)=10^15", eq(["1+10^(-15)"])],
      ["1/x=10^16", eq(["10^(-16)"])],
    ]) assert.notEqual(await status(t, s, cas), "wrong", `${t} ${JSON.stringify(s.solutions)} cas=${cas}`);
  }
});

test("MAT-04: nepopoln odgovor tik ob polu ni potrjen (manjka −10⁻¹⁰)", async () => {
  for (const cas of await nacini()) {
    assert.equal(await status("1/x^2=10^20", eq(["10^(-10)"]), cas), "wrong", `cas=${cas}`);
    assert.ok(POTRJENO.has(await status("1/x^2=10^20", eq(["10^(-10)", "-10^(-10)"]), cas)), `cas=${cas}`);
  }
});

test("MAT-04: (−1)^(1/10¹³) v ℝ ni definirano: skener odgovora ne potrdi (od #1528 kalkulator potence računa točno)", async () => {
  for (const cas of await nacini()) {
    for (const [t, s] of [
      ["(-1)^(1/10^13)", { kind: "arith", value: "1" }],
      ["(-1)^(1/10^13)", { kind: "arith", value: "-1" }],
      ["x=(-1)^(1/10^13)", eq(["1"])],
      ["(-1)^(1/3 + 10^(-15))", { kind: "arith", value: "-1" }],
    ]) assert.ok(!POTRJENO.has(await status(t, s, cas)), `${t} ${JSON.stringify(s)} cas=${cas}`);
    // lih imenovalec nad 15: realni koren je pravilen, SymPy pa vzame glavno vrednost v ℂ (MAT-05): brez sodbe
    for (const [t, s] of [
      ["(-1)^(1/17)", { kind: "arith", value: "-1" }],
      ["(-1)^(2/999999999999)", { kind: "arith", value: "1" }],
    ]) assert.equal(await status(t, s, cas), "unverified", `${t} ${JSON.stringify(s)} cas=${cas}`);
  }
  assert.equal(negotovaPotenca("(-8)^(1/3)"), false); // kalkulator: −2, točno
  assert.equal(negotovaPotenca("(-1)^(1/2)"), false); // kalkulator: NaN, kar je prav (v ℝ ni definirano)
  assert.equal(negotovaPotenca("x^(1/2)"), false);
  assert.equal(negotovaPotenca("(-1)^(1/10^13)"), false); // kalkulator: NaN (sod imenovalec), točno
  assert.equal(negotovaPotenca("(-1)^(1/17)"), true);
});

test("MAT-04: dokazane napake ostanejo »Napačno«", async () => {
  for (const cas of await nacini()) {
    for (const [t, s] of [
      ["1/(3*x-1)=5", eq(["1/3"])], // imenovalec točno 0 (1/3 v plavajoči vejici ni točen)
      ["(x-2)^2/(x-2)=0", eq(["2"])],
      ["1/(x-1000)=10^30", eq(["1000"])],
      ["ln(x)=0", eq(["0"])],
      ["ln(x)+ln(x-3)=ln(4)", eq(["4", "-1"])], // tuja rešitev zunaj območja
      ["tan(x)=1", eq(["pi/2"])], // pol, ne rešitev
      ["3*x=2", eq(["1/3"])],
      ["1/x=10^16", eq(["10^(-15)"])],
      ["(-1)^(1/2)", { kind: "arith", value: "1" }],
    ]) assert.equal(await status(t, s, cas), "wrong", `${t} ${JSON.stringify(s)} cas=${cas}`);
  }
  assert.equal(imenovalecTocnoNic("1/(3*x-1)=5", "x", "1/3"), true);
  assert.equal(imenovalecTocnoNic("1/(x-1)=10^15", "x", "1+10^(-15)"), false);
  assert.equal(imenovalecTocnoNic("1/sin(x)=2", "x", "0"), null);
  assert.equal(negotovoBlizu((x) => 1 / (x - 1000) - 1e30, 1000), true);
  assert.equal(negotovoBlizu((x) => Math.log(x), -1), false); // zunaj območja na obeh straneh: ni negotovo
  assert.equal(negotovoBlizu((x) => 3 * x - 2, 1 / 3), false);
  assert.equal(mesaneVelikosti("1000+10^(-30)"), true);
  assert.equal(mesaneVelikosti("2*10^15/(10^15-1)"), true);
  assert.equal(mesaneVelikosti("pi/2"), false);
  assert.equal(mesaneVelikosti("-2+sqrt(5)"), false);
});

test("pregled MAT-04/22: brez novih lažnih potrditev s SymPy", async () => {
  for (const cas of await nacini()) {
    for (const [t, s] of [
      // nepopolne rešitve v stopinjah (SymPy popolnost preveri le na [−20, 20])
      ["sin(x°)=1/2", eq(["30°+360°*k"])],
      ["sin(x°)=1/2", eq(["30°", "150°"])],
      ["cos(x°)=0", eq(["90°+360°*k"])],
      ["tan(x°)=1", eq(["45°"])],
      ["sin(2*x°)=0", eq(["180°*k"])],
      // odpravljiva luknja v iracionalni točki: imenovalec je 0
      ["(x-pi)^2/(x-pi)=0", eq(["pi"])],
      ["x+sin(x)/sin(x)=pi+1", eq(["pi"])],
      ["x*(x-e)/(x-e)=e", eq(["e"])],
      // napačen odgovor na drugi strani pola (SymPy ga sprejme le številsko)
      ["1/x+1/(x-1)=10^16", eq(["(10^16-2+sqrt(10^32+4))/(2*10^16)", "(10^16-2-sqrt(10^32+4))/(2*10^16)"])],
      ["1/x^2=10^28", eq(["10^(-14)"])],
      ["1/(x-1000)=10^30", eq(["1000-10^(-30)"])],
    ]) assert.ok(!POTRJENO.has(await status(t, s, cas)), `${t} ${JSON.stringify(s.solutions)} cas=${cas}`);
  }
});

test("MAT-22: neznanka v stopinjah se ne pretvori dvakrat", async () => {
  for (const cas of await nacini()) {
    for (const [t, s] of [
      ["cos(x°)=0", eq(["90°+180°*k"])],
      ["cos(x°)=0", eq(["x = 90° + 180°k"])],
      ["sin(x°)=1/2", eq(["30°+360°*k", "150°+360°*k"])],
      ["cos(x°)=0", eq(["90+180*k"])],
      ["cos(x)=0", eq(["90°+180°*k"])], // brez ° v nalogi: 90° je π/2
    ]) assert.ok(POTRJENO.has(await status(t, s, cas)), `${t} ${JSON.stringify(s.solutions)} cas=${cas}`);
    assert.equal(await status("cos(x°)=0", eq(["45°+180°*k"]), cas), "wrong", `cas=${cas}`);
  }
  assert.deepEqual(stopinjeNeznanke("cos(x°)=0", eq(["90°+180°*k"])).solutions, ["90+180*k"]);
  assert.deepEqual(stopinjeNeznanke("cos(x)=0", eq(["90°"])).solutions, ["90°"]);
});

test("SEM-132: 1/(x − 1) = 10¹² z 1 + 10⁻¹² ni »Napačno« (točen izračun; brez SymPy brez sodbe), x = 1 in bližnji napačni ostanejo »Napačno«", async () => {
  for (const cas of await nacini()) {
    for (const s of [eq(["1+10^(-12)"]), eq(["x = 1 + 10^(-12)"])]) {
      const st = await status("1/(x-1)=10^12", s, cas);
      assert.ok(cas ? POTRJENO.has(st) : st === "unverified", `${JSON.stringify(s.solutions)} cas=${cas}: ${st}`);
    }
    for (const r of ["1", "1+10^(-11)", "1-10^(-12)"]) assert.equal(await status("1/(x-1)=10^12", eq([r]), cas), "wrong", `${r} cas=${cas}`);
  }
});

test("MAT-04: ničli na obeh straneh pola 1 (1/(x − 1)² = 10²⁰): ena sama ni dovolj, obe sta potrjeni", async () => {
  for (const cas of await nacini()) {
    assert.equal(await status("1/(x-1)^2=10^20", eq(["1+10^(-10)"]), cas), "wrong", `ena cas=${cas}`);
    assert.equal(await status("1/(x-1)^2=10^20", eq(["1+10^(-10)", "1+10^(-10)"]), cas), "wrong", `podvojena cas=${cas}`);
    assert.ok(POTRJENO.has(await status("1/(x-1)^2=10^20", eq(["1+10^(-10)", "1-10^(-10)"]), cas)), `obe cas=${cas}`);
  }
});

test("Pregled SEM-132: točna polovica odgovora ob polu ni potrjena, skok (floor) ni ničla", async () => {
  for (const cas of await nacini()) {
    for (const [t, s] of [
      ["1/(x-100)^2=10^16", ["100+10^(-8)"]],
      ["sqrt(x^2-2*12345*x+12345^2)=10^(-4)", ["12345-10^(-4)"]],
      ["1/sqrt((x-1)^2)=1/(10^(-16))", ["1+10^(-16)"]],
    ]) assert.ok(!POTRJENO.has(await status(t, eq(s), cas)), `${t} ${s} cas=${cas}`);
    for (const t of ["floor(x)+100000x=300002.5", "x + floor(x)/10 + 10^4 = 10^4 + 5.45"]) assert.notEqual(await status(t, eq([]), cas), "wrong", `${t} cas=${cas}`);
  }
  assert.notEqual(await status("floor(x) + 10^6 = 10^6 + 1/2", eq([]), false), "wrong");
});
