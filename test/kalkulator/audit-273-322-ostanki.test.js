// Odobreni ostanki najdb ChatGPT (#539; j »Popravi vseh deset« in »Popravi vseh pet«, 24. 12. 2026):
// AUDIT-273 (ničla daleč na ravnem repu: (x − 30)·e^(−x²) > 0 je dal ∅), AUDIT-322 (max(x; 0) = 0: 12 drobnih rešitev),
// AUDIT-324 (√x = −10⁻⁸ je dal x = 0), AUDIT-329 (exp(ln x) ≥ 0 je vključil 0), AUDIT-325 (pravilno zaokrožena
// približna rešitev x⁴ − 3x² + x = 0 je bila »napačna«), AUDIT-301 (kvantili v skrajnih repih).
import test from "node:test";
import assert from "node:assert/strict";
import { analyze, solutionTex, intervalsTex } from "../../public/graph/scisolve.js";
import { presolve, codeFindings } from "../../server/live-check.js";
import { stepVerdict } from "../../server/sodba-koraka.js";
import { studentT, chi2, fisherF } from "../../public/graph/probcore.js";
import { sodbaPribliznih } from "../../server/preverjanje/priblizne-resitve.js";

const izid = (t) => {
  const r = analyze(t, { comma: true });
  return r.kind === "solve" ? solutionTex(r, true) : intervalsTex(r, true);
};

test("AUDIT-273: pozitiven faktor e^(…) ne izgubi ničle na ravnem repu", () => {
  assert.equal(izid("(x-30)*e^(-x^2)>0"), "30 < x \\quad\\Leftrightarrow\\quad x \\in (30;\\,\\infty)");
  assert.equal(izid("(x-30)*e^(-x^2)<0"), "x < 30 \\quad\\Leftrightarrow\\quad x \\in (-\\infty;\\,30)");
  assert.equal(izid("(x-30)*e^(-x^2)=0"), "x = 30");
  assert.equal(izid("(x-30)exp(-x^2)=0"), "x = 30");
  assert.equal(izid("x*(x-13)*e^(-(x-19)^2)=0"), "x_{1} = 0,\\quad x_{2} = 13");
  // kot prej
  assert.equal(izid("(x-20)*e^(-x^2)>0"), "20 < x \\quad\\Leftrightarrow\\quad x \\in (20;\\,\\infty)");
  assert.equal(izid("x*e^(-x)=0"), "x = 0");
});

test("AUDIT-322: max in min z linearnima argumentoma točno", () => {
  assert.equal(izid("max(x;0)=0"), "x \\le 0 \\quad\\Leftrightarrow\\quad x \\in (-\\infty;\\,0]");
  assert.equal(izid("max(x;0)>0"), "0 < x \\quad\\Leftrightarrow\\quad x \\in (0;\\,\\infty)");
  assert.equal(izid("max(x;0)<=0"), "x \\le 0 \\quad\\Leftrightarrow\\quad x \\in (-\\infty;\\,0]");
  assert.equal(izid("min(x;0)>=0"), "0 \\le x \\quad\\Leftrightarrow\\quad x \\in [0;\\,\\infty)");
});

test("AUDIT-324: koren ni enak negativnemu številu", () => {
  assert.equal(izid("sqrt(x)=-0.00000001"), "x = \\text{?}"); // kot √x = −1: rešitve ni najti
  assert.equal(izid("sqrt(x)<=-0.000000000001"), "x \\in \\varnothing");
  assert.equal(izid("sqrt(1-x^2)<=-0.000000000001"), "x \\in \\varnothing");
  // prave rešitve na robu območja ostanejo
  assert.equal(izid("sqrt(x)=0"), "x = 0");
  assert.match(izid("sqrt(x^2-2)=0"), /^x_\{1\} \\approx -1\{,\}414214/);
  assert.match(izid("sqrt(1-x^2)=0.000000000001"), /x_\{1\} \\approx -1,\\quad x_\{2\} \\approx 1/);
  assert.equal(izid("acos(x)=0.00001"), "x \\approx 0{,}99999999995");
  // strme potence na robu območja (pregled 1)
  for (const t of ["sqrt(x^2-2)^5=0", "(2-x^2)^(5/2)=0", "(x^2-2)^(5/4)=0"]) assert.match(izid(t), /x_\{2\} \\approx 1\{,\}414/, t);
});

test("AUDIT-329: krajišče z nedefiniranim podizrazom ni rešitev", () => {
  assert.equal(izid("exp(ln(x))>=0"), "0 < x \\quad\\Leftrightarrow\\quad x \\in (0;\\,\\infty)");
  assert.equal(izid("exp(ln(x-1))>=0"), "1 < x \\quad\\Leftrightarrow\\quad x \\in (1;\\,\\infty)");
  assert.equal(izid("sqrt(x)>=0"), "0 \\le x \\quad\\Leftrightarrow\\quad x \\in [0;\\,\\infty)");
  assert.equal(izid("ln(x)<=0"), "0 < x \\le 1 \\quad\\Leftrightarrow\\quad x \\in (0;\\,1]");
  // vsota veže svojo spremenljivko: krajišče ostane (pregled 1; enako integral, ki je za test prepočasen)
  assert.equal(izid("∑_(n=1)^(5) x/n >= 137/60"), "1 \\le x \\quad\\Leftrightarrow\\quad x \\in [1;\\,\\infty)");
});

test("AUDIT-325: pravilno zaokrožena približna rešitev ni napačna", () => {
  const naloga = "Reši x^4 - 3x^2 + x = 0.";
  const pre = presolve(naloga, { first: true });
  const korak = (t) => {
    const v = stepVerdict(t, { pre, prevTutor: "", seen: naloga, turns: 1 });
    return v ? (v.wrong ? "napačno" : "pravilno") : null;
  };
  assert.equal(codeFindings("Rešitve so $x_1 \\approx -1{,}8794$, $x_2 = 0$, $x_3 \\approx 0{,}3473$, $x_4 \\approx 1{,}5321$.", pre, naloga).issue, null);
  assert.equal(korak("x = 0,3473"), "pravilno");
  assert.equal(korak("x = 0,35"), "pravilno"); // združljivo z zaokrožitvijo (j 20. 12. »Sprejmi vse združljive«)
  assert.equal(korak("x = 0,4"), "napačno");
  assert.equal(korak("x = 2"), "napačno"); // brez decimalk je točna vrednost (AUDIT-237), ne zaokrožen 1,5321
});

test("AUDIT-301: kvantili v skrajnih repih", () => {
  const blizu = (a, b, e) => assert.ok(Math.abs(a - b) <= e * Math.abs(b), `${a} ≠ ${b}`);
  blizu(chi2(2).inv(1e-15), 2e-15, 1e-12);
  blizu(studentT(1).inv(1e-10), -1 / Math.tan(Math.PI * 1e-10), 1e-12);
  blizu(fisherF(1, 1).inv(1e-12), Math.tan((1e-12 * Math.PI) / 2) ** 2, 1e-12);
  blizu(fisherF(1, 1).inv(0.999999999), 4.0528e17, 1e-3); // 1 − p ima v vnosu le ~7 točnih mest
  // običajni kvantili kot prej
  blizu(studentT(5).inv(0.975), 2.570581835636314, 1e-12);
  blizu(chi2(3).inv(0.95), 7.814727903251178, 1e-12);
  assert.equal(studentT(5).inv(0.5), 0);
  assert.equal(fisherF(1, 1).inv(1), 9007199254742400); // p = 1 kot prej
});

test("AUDIT-325: le polinomska enačba z naravnimi eksponenti", () => {
  const p = (problem, answerTex) => ({ problem, answerTex });
  assert.equal(sodbaPribliznih("ne", p("x^3-2=0", "x \\approx 1{,}259921"), "x", "1,26"), "da");
  assert.equal(sodbaPribliznih("ne", p("x^3-2=0", "x \\approx 1{,}259921"), "x", "1"), "ne");
  assert.equal(sodbaPribliznih("ne", p("(x-0.3)^(-1)=x", "x_1 \\approx -0{,}4405,\\quad x_2 \\approx 0{,}7405"), "x", "0,3"), "ne");
  assert.equal(sodbaPribliznih("da", p("x^3-2=0", "x \\approx 1{,}259921"), "x", "7"), "da"); // le sodba »ne«
});
