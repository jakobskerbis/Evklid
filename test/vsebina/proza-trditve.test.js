// AUDIT-123: trditve s funkcijami (log, ln, sin s stopinjami) in koren z besedami (»$81$ je kvadratni koren iz $729$«)
// se preverijo kot račun; prej je codeFindings dal checked 0.
import test from "node:test";
import assert from "node:assert/strict";
import { checkArithmetic, proseRoots } from "../../server/lesson-math.js";
import { codeFindings } from "../../server/live-check.js";

const napaka = (t) => checkArithmetic(t).mismatches.map((m) => `${m.left}≠${m.right}`).join() || null;
const preverjeno = (t) => checkArithmetic(t).checked;

test("AUDIT-123: funkcije v računu – napačne trditve ujame", () => {
  assert.equal(napaka("$\\log 100 = 3$"), "2≠3");
  assert.equal(napaka("$-\\log(0{,}01) = 3$"), "2≠3");
  assert.equal(napaka("$\\sin 30^\\circ = 0{,}6$"), "0,5≠0,6");
  assert.equal(napaka("$\\log_{2} 8 = 4$"), "3≠4");
  assert.equal(napaka("$\\log_{10} 1000 = 2$"), "3≠2");
  assert.equal(napaka("$\\sin\\frac{\\pi}{6} = 0{,}7$"), "0,5≠0,7");
});

test("AUDIT-123: pravilne trditve s funkcijami so preverjene in brez napake", () => {
  for (const t of ["$\\log 100 = 2$", "$-\\log(0{,}01) = 2$", "$\\sin 30^\\circ = 0{,}5$", "$\\sin(30°) = \\frac{1}{2}$", "$\\cos 60° = 0{,}5$", "$\\tan 45^\\circ = 1$", "$\\sin 40^\\circ \\approx 0{,}64$", "$\\log_2 8 = 3$", "$\\log_2(8) = 3$", "$2 \\cdot \\log_2 8 = 6$", "$\\ln 1 = 0$", "$\\sin\\frac{\\pi}{6} = 0{,}5$", "$-\\log(10^{-3}) = 3$"]) {
    assert.equal(preverjeno(t), 1, t);
    assert.equal(napaka(t), null, t);
  }
  // »\log« brez osnove: tudi naravni logaritem (univerza)
  assert.equal(napaka("$\\log 2 \\approx 0{,}69$"), null);
});

test("AUDIT-123: dvoumno ostane brez sodbe", () => {
  // kot brez stopinj in brez π, potenca za funkcijo ali argumentom, funkcija ob »enoti« (pH, \operatorname)
  for (const t of ["$\\sin 30 = 0{,}5$", "$\\sin^2 30^\\circ = 0{,}25$", "$\\log 10^3 = 3$", "$\\mathrm{pH} - \\log\\dfrac{1{,}000}{1{,}500} = 4{,}2$", "$\\operatorname{arsh}\\frac{3}{4} = \\ln 2$", "$\\log x = 2$"])
    assert.equal(napaka(t), null, t);
});

test("AUDIT-123: koren z besedami", () => {
  assert.deepEqual(proseRoots("Torej je $81$ kvadratni koren iz $729$."), [{ tex: "\\sqrt{729} = 81" }]);
  assert.deepEqual(proseRoots("$9$ je tretji koren iz $729$."), [{ tex: "\\sqrt[3]{729} = 9" }]);
  assert.deepEqual(proseRoots("The cube root of $27$ is $3$."), [{ tex: "\\sqrt[3]{27} = 3" }]);
  for (const t of ["Torej je $81$ kvadratni koren iz $729$.", "$81$ je kvadratni koren iz $729$.", "Kvadratni koren iz $729$ je $81$.", "Koren števila $49$ je $8$.", "So $3$ is the square root of $16$.", "$1{,}5$ je kvadratni koren iz $2$."])
    assert.match(codeFindings(t).issue || "", /does not hold/, t);
  for (const t of ["Torej je $27$ kvadratni koren iz $729$.", "$9$ je tretji koren iz $729$.", "$1{,}41$ je kvadratni koren iz $2$.", "The cube root of $27$ is $3$."]) {
    const r = codeFindings(t);
    assert.equal(r.checked, 1, t);
    assert.ok(!r.issue, t);
  }
  // vprašanje, preizkus, zanikanje: ni trditev
  for (const t of ["Ali je $81$ kvadratni koren iz $729$?", "Preveri, ali je $81$ kvadratni koren iz $729$.", "$81$ ni kvadratni koren iz $729$.", "Is $81$ the square root of $729$?"]) assert.equal(codeFindings(t).checked, 0, t);
});

test("AUDIT-123: primeri iz prijave v codeFindings", () => {
  for (const t of ["Velja $\\log 100 = 3$.", "Velja $-\\log(0{,}01) = 3$.", "Velja $\\sin 30^\\circ = 0{,}6$.", "Torej je $81$ kvadratni koren iz $729$."]) assert.match(codeFindings(t).issue || "", /does not hold/, t);
});

// Pregled #1267: pravilna vsebina, ki je dala lažno napako (delno korenjenje, neznan red, operacija, dvoumen argument).
test("AUDIT-123: pravilni zapisi iz pregleda #1267 nimajo lažne napake", () => {
  for (const t of [
    "Koren iz $18$ je $3$ koren iz $2$.",
    "Koren iz $12$ je $2$ krat koren iz $3$.",
    "Koren iz $50$ je $5$-kratnik korena iz $2$.",
    "Koren iz $8$ je $2$ korena iz $2$.",
    "Koren iz $16$ je $2$-krat manjši od $8$.",
    "The square root of $18$ is $3$ times the square root of $2$.",
    "The square root of $8$ is $2$ root $2$.",
    "Peti koren iz $32$ je $2$.",
    "n-ti koren iz $32$ je $2$ za $n = 5$.",
    "Kvadratni koren iz $64$ je $8$, tretji koren iz $64$ je $4$, šesti koren iz $64$ je $2$.",
    "Kvadratni koren iz $2$ krat kvadratni koren iz $8$ je $4$.",
    "Recimo, da je $5$ koren iz $15$.",
    "$\\ln 2\\pi \\approx 1{,}84$",
    "$\\log 2 \\cdot 10^3 = 301$",
    "$\\log 25 \\cdot 4 = 2$",
    "$\\log 2 + \\log 5 = \\log 2 \\cdot 5 = \\log 10 = 1$",
  ])
    assert.ok(!codeFindings(t).issue, t);
  assert.equal(proseRoots("Tretji koren iz $8$ je $2$ in je $2$ tretji koren iz $8$.").length, 1);
  assert.equal(proseRoots("$4$ je kvadratni koren iz $16$ je $4$.").length, 1);
});

test("AUDIT-123: tisočice v prozi niso decimalke (pregled #1267)", () => {
  for (const t of ["The square root of $10,000$ is $100$.", "$100$ is the square root of $10,000$.", "Koren iz $10.000$ je $100$.", "The square root of $1,600$ is $40$."]) assert.ok(!codeFindings(t).issue, t);
  assert.match(codeFindings("$1{,}5$ je kvadratni koren iz $2{,}25$ in to je vse.").issue ?? "x", /^x$/);
  assert.match(codeFindings("$1{,}6$ je kvadratni koren iz $2{,}25$.").issue || "", /does not hold/);
});
