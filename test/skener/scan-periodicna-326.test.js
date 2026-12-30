// AUDIT-326 (ponovni pregled ChatGPT, j 24. 12. »Popravi vseh deset«): periodično decimalno število. 3x = 2 z x = 0.(6) je
// bilo »Napačno« (kalkulator bere »0.(6)« kot 0·6 = 0), zapis 0,\overline{6} pa nepreverjen; 3x = 0.(6) z x = 0 je bilo
// celo »Preverjeno«. »0,(6)« z vejico ostane dvoumen (seznam ali perioda, AUDIT-106). Odgovor AI: zapis je periodično
// število (točen ulomek). Naloga: »2.(3)« je lahko tudi zmnožek s piko, zato koda sodi le, kadar obe branji dasta isto;
// zapis s črto je enoumen.
import test from "node:test";
import assert from "node:assert/strict";
import { verifyAiFull } from "../../server/scan.js";
import { casAvailable } from "../../server/cas.js";
import { ulomek, prepisi, periodicnoVOdgovoru } from "../../public/scan/periodicna.js";

const CAS = await casAvailable();
const nacini = [false, ...(CAS ? [true] : [])];
const eq = (...solutions) => ({ kind: "equation", variable: "x", solutions });
const POTRJENO = new Set(["verified", "numeric", "partial"]);

async function preveri(primeri) {
  for (const cas of nacini) {
    for (const [t, s, pricakovano] of primeri) {
      const dobljeno = (await verifyAiFull(t, s, { cas })).status;
      const sporocilo = `${t} ${JSON.stringify(s.solutions ?? s.value)} cas=${cas}: ${dobljeno}`;
      if (pricakovano === "ne potrdi") assert.ok(!POTRJENO.has(dobljeno), sporocilo);
      else assert.equal(dobljeno, pricakovano, sporocilo);
    }
  }
}

test("AUDIT-326: ulomek in prepis periodičnih zapisov", () => {
  assert.equal(ulomek("0", "", "6"), "(2/3)");
  assert.equal(ulomek("0", "1", "6"), "(1/6)");
  assert.equal(ulomek("0", "", "9"), "(1)");
  assert.equal(ulomek("1", "2", "3"), "(37/30)");
  assert.equal(ulomek("0", "", "142857"), "(1/7)");
  assert.equal(ulomek("0", "", "1".repeat(70)), null);
  for (const [vhod, izhod] of [
    ["0.(6)", "(2/3)"],
    ["0,(6)", "0,(6)"], // z vejico dvoumno (AUDIT-106)
    ["0.\\overline{6}", "(2/3)"],
    ["0,\\overline{142857}", "(1/7)"],
    ["0.1\\overline 6", "(1/6)"],
    ["0.6\u0305", "(2/3)"],
    ["0.16\u0305", "(1/6)"],
    ["-0.(3)", "-(1/3)"],
    ["[0.(3), 1)", "[(1/3), 1)"],
    ["2.5", "2.5"],
    ["3\\cdot0.(3)", "3\\cdot(1/3)"],
    ["2(3)", "2(3)"],
    ["0.( 6 )", "(2/3)"],
    ["0,1.(3)", "0,1.(3)"], // 0,1·3 ali seznam (AUDIT-106)
  ])
    assert.equal(prepisi(vhod).niz, izhod, vhod);
  assert.equal(periodicnoVOdgovoru(eq("0." + "(" + "1".repeat(70) + ")")), null);
  // za črko (»sin0.(3)«, »a1.(2)«) in neprepisan ostanek (»[1,1.(6)]«, »0,(6)«): koda ne sodi
  for (const niz of ["sin0.(3)", "a1.(2)", "[1,1.(6)]", "0,(6)", "0,1.(3)"]) assert.equal(prepisi(niz).ok, false, niz);
  assert.equal(periodicnoVOdgovoru(eq("0.(6)")).zmnozek, undefined);
  assert.deepEqual(periodicnoVOdgovoru(eq("1.5(2)")).zmnozek.solutions, ["1.5(2)"]);
});

test("AUDIT-326: periodični odgovor je točna vrednost", async () => {
  await preveri([
    ["3x = 2", eq("0.(6)"), "verified"],
    ["3x = 2", eq("x = 0.(6)"), "verified"],
    ["3x = 2", eq("0,(6)"), "unverified"], // seznam 0 in 6 ali perioda (AUDIT-106)
    ["3x = 2", eq("0.\\overline{6}"), "verified"],
    ["3x = 2", eq("0,\\overline{6}"), "verified"],
    ["7x = 1", eq("0.(142857)"), "verified"],
    // »0.1(6)« je lahko tudi 0,1·6: branji se ne ujemata, koda ne sodi; »1.5(2)« = 1,5·2 = 3 ni »Napačno«
    ["6x = 1", eq("0.1(6)"), "unverified"],
    ["x = 3", eq("1.5(2)"), "unverified"],
    ["3x = 2", eq("0.( 6 )"), "verified"],
    ["x = 1", eq("0.(9)"), "verified"],
    ["x = 2", eq("0.(6)"), "wrong"],
    ["3x = 2", eq("0.(7)"), "wrong"],
    ["3x = 2", eq("0.66"), "wrong"],
    ["2/3", { kind: "arith", value: "0.(6)" }, "verified"],
    ["1 <= x <= 5/3", { kind: "inequality", variable: "x", value: "[1,1.(6)]" }, "unverified"],
    ["3x = 0", eq("2\\cdot0.(3)"), "wrong"],
  ]);
});

test("AUDIT-326: periodični zapis v nalogi", async () => {
  await preveri([
    // zapis s črto je enoumen
    ["3x = 0.\\overline{6}", eq("2/9"), "verified"],
    ["3x = 0.\\overline{6}", eq("0"), "wrong"],
    // »0.(6)« z oklepajem: periodično ali zmnožek s piko; nikoli več »Preverjeno« za x = 0
    ["3x = 0.(6)", eq("0"), "ne potrdi"],
    ["3x = 0.(6)", eq("2/9"), "ne potrdi"],
    ["0.(3) + 0.(6)", { kind: "arith", value: "0" }, "ne potrdi"],
    ["2.(3)", { kind: "arith", value: "6" }, "ne potrdi"],
    // za imenom funkcije bi ulomek v oklepaju spremenil argument (sin(1/3)·x): koda ne sodi
    ["\\sin 0.\\overline{3}x = 0", eq("3k\\pi"), "unverified"],
    ["\\frac{d}{dx} 0.\\overline{3}x^2", { kind: "derivative", value: "2x/3" }, "unverified"],
    // »\frac{d}{dx}(…)« je zapis odvoda kot »d/dx(…)« (prej zmnožek d/(dx)·…, pravilen odvod »Napačno«; pregled 3)
    ["\\frac{d}{dx}(0.\\overline{3}x^3)", { kind: "derivative", value: "x^2" }, "verified"],
    ["\\frac{d}{dx}(0.\\overline{3}x^3)", { kind: "derivative", value: "x^3/3" }, "wrong"],
    ["\\frac{d}{dx}(x^2)", { kind: "derivative", value: "2x" }, "verified"],
    ["\\dfrac{d}{dx}(x^2)", { kind: "derivative", value: "x" }, "wrong"],
    ["f(x) = 0.\\overline{3}x^2", { kind: "derivative", value: "0.(6)x" }, "verified"],
    ["2 \\cdot 0.\\overline{3}", { kind: "arith", value: "2/3" }, "verified"],
    ["x = 3\\cdot0.(3)", eq("0"), "ne potrdi"],
    ["sin0.(3) = x", eq("0"), "ne potrdi"],
  ]);
});

test("AUDIT-326 ostanek: lokalni reševalnik skenerja zapisa z oklepajem ne reši sam (3x=0.(6) ni x = 0)", async () => {
  const { solve } = await import("../../public/scan/resi.js");
  // perioda ali zmnožek s piko: odloči strežnik, ki preveri obe branji; lokalno nikoli »Preverjeno«
  for (const t of ["3x=0.(6)", "3x=0.1(6)", "0.(3)+0.(6)", "x=2.(3)", "1.5(2)", "3x = 0.( 6 )", "3x=0,1(6)", "2x=1,5(3)", "x+y=0,1(6); x-y=0", "P=0.5(6)(4)"]) assert.equal(solve(t, {}).ok, false, t);
  // nedvoumni zapisi ostanejo kot prej
  for (const [t, tex] of [["3x=0*(6)", "x = 0"], ["2*(3)", "6"], ["3x=0.6", "x = \\frac{1}{5}"], ["2(3)", "6"]]) {
    const r = solve(t, {});
    assert.equal(r.ok, true, t);
    assert.equal(r.answer.tex, tex, t);
  }
});
