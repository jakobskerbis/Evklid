// Ponovni pregled ChatGPT 24. 12. 2026 (#934, komentar 8021160204; j 24. 12. »Popravi vse«): ostanki skenerja po PR #1650.
// Regresiji #1650: 286 (∛(x − 0,123)² = 0,01 samo z 0,122 je dobil »Numerično«), 287 (∫₋₁¹ 1/∛x² dx = 6 je dobil
// »Napačno«, ker SymPy vzame kompleksno vejo ∛x). Starejše: 283 (1/(x − 0,123)² = 10⁶ samo z 0,122 brez SymPy),
// 284 (exp(ln x) = 0: »ni rešitve« »Napačno«, »0« »Numerično«), 285 (x = t²/t ali x = e^(ln t) izpusti točke) in
// 1/(x − 1)² > 0 z »R« brez SymPy »Numerično«.
// Pravilo: nikoli »Preverjeno« ali »Numerično« za napačen ali nepopoln odgovor; pravilen odgovor ne sme biti »Napačno«.
// Kjer pravilnega izida ni mogoče dokazati, zadošča »Ni preverjeno«.
import test from "node:test";
import assert from "node:assert/strict";
import { verifyAiFull } from "../../server/scan.js";
import { casAvailable } from "../../server/cas.js";

const CAS = await casAvailable();
const nacini = [false, ...(CAS ? [true] : [])];
const eq = (...solutions) => ({ kind: "equation", variable: "x", solutions });
const iq = (value) => ({ kind: "inequality", variable: "x", value });
const sy = (...solutions) => ({ kind: "system", solutions });
const ostalo = (value) => ({ kind: "other", value });
const POTRJENO = new Set(["verified", "numeric", "partial"]);

async function preveri(primeri, samoCas = false) {
  for (const cas of samoCas ? nacini.filter(Boolean) : nacini) {
    for (const [t, s, pricakovano] of primeri) {
      const dobljeno = (await verifyAiFull(t, s, { cas })).status;
      const sporocilo = `${t} ${JSON.stringify(s.solutions ?? s.value)} cas=${cas}: ${dobljeno}`;
      if (pricakovano === "potrjeno") assert.ok(POTRJENO.has(dobljeno), sporocilo);
      else if (pricakovano === "ne potrdi") assert.ok(!POTRJENO.has(dobljeno), sporocilo);
      else if (pricakovano === "ni napačno") assert.notEqual(dobljeno, "wrong", sporocilo);
      else assert.equal(dobljeno, pricakovano, sporocilo);
    }
  }
}

test("286: lihi koren, ena od dveh rešitev ni potrjena", async () => {
  await preveri([
    ["cbrt(x-0.123)^2=0.01", eq("0.122"), "wrong"],
    ["cbrt(x-0.123)^2=0.01", eq("0.124"), "wrong"],
    ["cbrt(x-0.123)^2=0.01", eq("0.122", "0.124"), "potrjeno"],
    ["cbrt(x-2)^2=4", eq("-6"), "wrong"],
    ["cbrt(x-2)^2=4", eq("-6", "10"), "potrjeno"],
  ]);
});

test("287: integral z lihim korenom negativnega števila ni »Napačno«", async () => {
  await preveri([
    ["∫_{-1}^{1} 1/cbrt(x)^2 dx", ostalo("6"), "ni napačno"],
    ["∫_{-1}^{1} 1/cbrt(x) dx", ostalo("0"), "ni napačno"],
    ["∫_{-1}^{8} cbrt(x) dx", ostalo("45/4"), "ni napačno"],
    ["∫_{-1}^{1} x^(2/3) dx", ostalo("6/5"), "ni napačno"],
    ["∫_{-1}^{1} 1/cbrt(x)^2 dx", ostalo("5"), "ne potrdi"],
    ["∫_{-8}^{-1} x^(1/5) dx", ostalo("5/6 - 20*2^(3/5)/3"), "ni napačno"],
    ["∫_{-27}^{8} 1/cbrt(x) dx", ostalo("-15/2"), "ni napačno"],
    ["∫_{-27}^{8} 1/cbrt(x) dx", ostalo("15/2"), "ne potrdi"],
    // napačna vrednost brez singularnosti ostane »Napačno«
    ["∫_{-1}^{8} cbrt(x) dx", ostalo("11"), "wrong"],
    ["∫_{-1}^{0} cbrt(x) dx", ostalo("3/4"), "wrong"],
    ["∫_{0}^{8} cbrt(x) dx", ostalo("12"), "potrjeno"],
  ]);
});

test("283: ničli tik ob polu: ena sama rešitev je nepopolna", async () => {
  await preveri([
    ["1/(x-0.123)^2=10^6", eq("0.122"), "wrong"],
    ["1/(x-0.123)^2=10^6", eq("0.124"), "wrong"],
    ["1/(x-0.123)^2=10^6", eq("0.122", "0.124"), "potrjeno"],
    ["1/(x-0.5)^2=10^4", eq("0.49"), "wrong"],
    ["1/(x-0.5)^2=10^4", eq("0.49", "0.51"), "potrjeno"],
    ["1/(x-10.001)^2=10^8", eq("10.0011"), "wrong"],
    ["1/x^2=10^20", eq("1e-10"), "ne potrdi"],
  ]);
});

test("284: točka zunaj definicijskega območja (ln 0) ni rešitev", async () => {
  await preveri([
    ["exp(ln(x))=0", eq(), "ni napačno"],
    ["exp(ln(x))=0", eq("0"), "ne potrdi"],
    ["exp(ln(x-1))=0", eq(), "ni napačno"],
    ["exp(ln(x-1))=0", eq("1"), "ne potrdi"],
    ["exp(ln(x-1))=2", eq("3"), "potrjeno"],
    ["x*ln(x)=0", eq("1"), "ni napačno"],
    ["x*ln(x)=0", eq("0", "1"), "ne potrdi"],
    // zaprt rob ostane rešitev, tudi kadar plavajoča vejica v robu da −4·10⁻¹⁶
    ["sqrt(x-60)=0", eq(), "wrong"],
    ["sqrt(0.7x-2.1)=x-3", eq("3.7"), "ne potrdi"],
    ["sqrt(1.2-0.4x)=x-3", eq(), "ne potrdi"],
  ]);
});

test("285: parameter, ki ni definiran za vsa realna števila, ne pokrije družine", async () => {
  await preveri([
    ["x+y=1; 2x+2y=2", sy("x=t^2/t, y=1-t"), "ne potrdi"],
    ["x+y=1; 2x+2y=2", sy("x=exp(ln(t)), y=1-t"), "ne potrdi"],
    ["x+y=1; 2x+2y=2", sy("x=1/t, y=1-1/t"), "ne potrdi"],
    ["x+y=1; 2x+2y=2", sy("x=t, y=1-t"), "potrjeno"],
    ["x+y=1; 2x+2y=2", sy("x=t/2, y=1-t/2"), "potrjeno"],
    ["x+y=1; 2x+2y=2", sy("x=(t^2+t)/t, y=1-t"), "wrong"],
  ], true);
});

test("pol ali ln 0 v navedeni množici neenačbe ni potrjen", async () => {
  await preveri([
    ["1/(x-1)^2>0", iq("R"), "ne potrdi"],
    ["1/(x-1)^2>0", iq("R\\{1}"), "potrjeno"],
    ["1/(x-1)^2>0", iq("(-oo,1)U(1,oo)"), "potrjeno"],
    ["x/(x-2)^2>=0", iq("[0,oo)"), "ne potrdi"],
    ["ln(x^2)>-1000", iq("R"), "ne potrdi"],
    ["1/(x-0.3)^2>=1", iq("[-0.7,1.3]"), "ne potrdi"],
    ["exp(x)>0", iq("R"), "potrjeno"],
  ]);
});

test("pregled: lihi koren na robu, vsota z vezano spremenljivko, dvojna rešitev, strma ničla", async () => {
  await preveri([
    // lihi koren je definiran tudi za negativna števila: rob √ ostane rešitev
    ["sqrt(7-3x)*(x-4)^(1/3)=0", eq(), "wrong"],
    ["sqrt(3x+1)*(x-2)^(1/3)=0", eq("2"), "wrong"],
    ["sqrt(3x+1)*(x-2)^(1/3)=0", eq("2", "-1/3"), "potrjeno"],
    // telo vsote ali integrala z vezano spremenljivko ni »nedefiniran podizraz«
    ["sum_{k=1}^{3} k*x=12", eq(), "wrong"],
    ["sum_{k=1}^{3} k*x=12", eq("2"), "potrjeno"],
    ["prod_{k=1}^{2} (x+k)=12", eq(), "wrong"],
    // dvojna rešitev, navedena dvakrat, ni »manjka rešitev«
    ["x*ln(x+1)=0", eq("0", "0"), "potrjeno"],
    ["(ln(x))^2=0", eq("1", "1"), "potrjeno"],
    ["x*(exp(x)-1)*(x-0.4)=0", eq("0", "0", "0.4"), "potrjeno"],
    ["(x-0.49)^3*(exp(x-0.49)-1)^3=0", eq("0.49"), "potrjeno"],
    // strma, a zvezna ničla lihega korena
    ["cbrt(x-0.6)*(x-3.4)=0", eq("0.6", "3.4"), "potrjeno"],
    ["cbrt(x-0.6)*(x-3.4)=0", eq("3.4"), "wrong"],
    // redkejši lihi koreni (1/11, 1/13) in luknja 0/0 ob ničli korena (ponovni pregled)
    ["sqrt(3x+1)*(x-2)^(1/11)=0", eq("2"), "wrong"],
    ["sqrt(7-3x)*(x-4)^(1/13)=0", eq(), "wrong"],
    ["(3x-1)/cbrt(3x-1)^2=0", eq(), "ni napačno"],
    ["cbrt(3x-1)*ln(abs(3x-1))=0", eq("0", "2/3"), "ni napačno"],
  ]);
});
