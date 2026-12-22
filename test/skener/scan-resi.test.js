// Reševanje brez AI na zaslonu Skeniraj (public/scan/resi.js, naloga 5 načrta 9,5, 10. 12. 2026): dodatne poti za naloge,
// ki jih osnovni reševalnik (solvecore.js) ne zna, in brez napačnih lokalnih odgovorov (»15 % od 240« → »36do«, »∫x^2dx«
// → »f'(x) = x²«).
import test from "node:test";
import assert from "node:assert/strict";
import { execFileSync } from "node:child_process";
import { mkdtempSync, readFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { solve } from "../../public/scan/resi.js";
import { solve as osnova } from "../../public/scan/solvecore.js";

const ROOT = join(import.meta.dirname, "..", "..");
const ans = (t, o) => {
  const r = solve(t, o);
  assert.ok(r.ok, `${t}: ${r.reason}`);
  assert.equal(r.status, "verified", t);
  return r.answer.tex;
};

test("naloge iz načrta: V_1^2=4, nCr(10;3), binom(10,3), √(x+5)=4", () => {
  assert.equal(ans("V_1^2=4"), "V_{1} = -2,\\quad V_{1} = 2");
  assert.equal(ans("nCr(10;3)"), "120");
  assert.equal(ans("binom(10,3)"), "120");
  assert.equal(ans("√(x+5)=4"), "x = 11");
  assert.equal(ans("C_{10}^{3}"), "120");
  assert.equal(ans("V(5,2) + 1"), "21");
});

test("korenska enačba: lažna rešitev se izloči, desna stran < 0 nima rešitve", () => {
  const r = solve("√(x+5) = x - 1");
  assert.equal(r.answer.tex, "x = 4"); // x = −1 da √4 = 2 ≠ −2
  assert.ok(r.methods[0].steps.some((s) => s.title.k === "scan.s.extraneous"));
  assert.equal(solve("sqrt(x-1) = -2").answer.key, "scan.a.none");
  assert.equal(ans("sqrt(x^2 - 2x - 1) = x + 2"), "x = -\\frac{5}{6}");
  assert.equal(ans("2*sqrt(x) + 1 = 7"), "x = 9");
});

test("absolutna, eksponentna in logaritemska enačba", () => {
  assert.equal(ans("|x - 3| = 5"), "x_{1} = -2,\\quad x_{2} = 8");
  assert.equal(solve("|x+2| = -5").answer.key, "scan.a.none");
  assert.equal(ans("|2x - 1| = x + 4"), "x_{1} = -1,\\quad x_{2} = 5");
  assert.equal(ans("2^x = 8"), "x = 3");
  assert.equal(ans("3^(x+1) = 27"), "x = 2");
  assert.equal(ans("4^x = 2^(x+3)"), "x = 3");
  assert.equal(ans("(1/2)^x = 8"), "x = -3");
  assert.equal(ans("log_3(x) = 2"), "x = 9");
  assert.equal(ans("log(x^2, 10) = 2"), "x_{1} = -10,\\quad x_{2} = 10");
});

test("računi: logaritmi, koreni, fakulteta, odstotek od, mešana števila", () => {
  assert.equal(ans("log_2(8)"), "3");
  assert.equal(ans("√50"), "5\\sqrt{2}");
  assert.equal(ans("sqrt(50) - sqrt(18)"), "2\\sqrt{2}");
  assert.equal(ans("15 % od 240"), "36");
  assert.equal(ans("2 1/2 + 1 1/4"), "\\frac{15}{4}");
  assert.equal(ans("2*nCr(5;2) + 1"), "21");
});

test("integral polinoma, krajšanje, f(x) = …", () => {
  assert.equal(ans("∫_0^2 x^2 dx"), "\\frac{8}{3}");
  assert.equal(ans("∫ x^2 dx"), "\\frac{x^{3}}{3} + C");
  assert.equal(ans("Izračunaj ∫ (2x+1) dx"), "x^{2} + x + C");
  assert.equal(ans("(x^2 - 1)/(x - 1)", { goal: "simplify" }), "x + 1,\\quad x \\ne 1");
  assert.match(solve("f(x) = x*e^x", { goal: "derivative" }).answer.tex, /^f'\(x\) = /);
});

test("brez napačnih lokalnih odgovorov: besede, nedoločeni integral, ki ni polinom, limita", () => {
  for (const t of ["x^2 dx", "∫x^2dx", "∫ cos(x) dx", "koliko je 2 + 2", "lim_(x->2) x^2", "15 % of x"]) {
    const r = solve(t);
    assert.ok(!r.ok || !/f'\(x\)|do|dx/.test(r.answer.tex), `${t}: ${r.answer?.tex}`);
  }
  assert.equal(solve("∫x^2dx").answer?.tex ?? null, "\\frac{x^{3}}{3} + C");
  assert.equal(solve("∫ cos(x) dx").ok, false);
  assert.equal(solve("koliko je 2 + 2").ok, false);
});

test("neodvisna pregleda 10. 12.: dvoumni ali nejasni zapisi gredo AI, ne dobijo napačnega odgovora", () => {
  for (const t of [
    "√(12 34)", "|x - 12 34| = 5", "1.2.3 + sqrt(4)", "sqrt(100000000000000000001)", "2^x = 9007199254740993", "∫_0^1 9007199254740993 x dx",
    "log3(x)=2", "log5(x)=2", "log(x+0,5)=0", "log(2x+1,5)=0", // log₃ ali log(3x); decimalna vejica ali osnova (AUDIT-127)
    "a(n) = a(n-1) + 3", "f(x) = f(x-1) + 2", "f(x) = 2f(x)", // rekurzija ni zmnožek
    "∫_0^12x dx", "√72/16", "√2/2", "3√8/2", "sqrt 2/2", "log 2(x) = 3", "log 10(100)", "a / 1 / 7", "x ÷ 2 ÷ 3 = 1", "2. 2x+3=7", "f(x) = F(x) + 1", "x^2 dx", "log(1/3,3) / 1 / 7", "V(9,8)/21!", "Odgovor: 3 1/3", "Izračunaj ∫ od 0 do 2 x^2 dx", "a_{10} = 21",
  ]) assert.equal(solve(t).ok, false, `${t}: ${solve(t).answer?.tex}`);
  // zelo majhna vrednost: nikoli »= 0«; od AUDIT-187 (#1461) osnovni reševalnik pokaže pravilen približek
  for (const [t, prib] of [["1/20!", "4{,}110 \\cdot 10^{-19}"], ["e^(-60)", "8{,}757 \\cdot 10^{-27}"]]) {
    const r = solve(t);
    if (r.ok) assert.equal(r.answer.tex, `\\approx ${prib}`, t);
  }
  // dvojni indeks iz korakov osnovnega reševalnika (x_{1,2}) se ne pokvari v V_{1}_{1,2}
  const r = solve("V_1^2 - 5V_1 + 6 = 0");
  assert.equal(r.answer.tex, "V_{1} = 2,\\quad V_{1} = 3");
  assert.ok(!JSON.stringify(r.methods).includes("}_{"), "dvojni indeks");
  // predpis s funkcijo: naloga se ne ponovi (»f(x) = f(x) = …«)
  assert.equal(solve("f(x) = sin(3x)").problemTex.match(/f\(x\)/g).length, 1);
  assert.equal(ans("(x+1)/(x^2-1)"), "\\frac{1}{x - 1},\\quad x \\ne -1,\\ x \\ne 1");
  assert.equal(ans("nCr(5,2)/2/5"), "1");
  // to ostane: desetiški logaritem s presledkom, ulomek deljen z ulomkom, zmnožek dveh črk, koren deljen s korenom
  assert.equal(solve("log 100").answer.tex, "2");
  assert.equal(ans("6/8 ÷ 4/9"), "\\frac{27}{16}");
  assert.equal(ans("x^2 + Cx + C"), "Cx + x^{2} + C");
  assert.equal(ans("√16 / √4"), "2");
  assert.equal(ans("log_10(x)=2"), "x = 100");
});

test("kjer osnovni reševalnik zna, je izid enak", () => {
  const ser = (r) => JSON.stringify(r, (k, v) => (typeof v === "bigint" ? String(v) : v));
  for (const t of ["2x + 3 = 11", "x^2 - 5x + 6 = 0", "x^2 - 4 < 0", "x + y = 5; x - y = 1", "(x + 3)^2", "d/dx (x^3 - 2x)", "3/4 + 2/5", "x^3 - x = 0", "sin(30°)"]) {
    assert.equal(ser(solve(t)), ser(osnova(t)), t);
  }
});

test("meritev 50 šolskih nalog: ≥ 45 rešenih brez AI, 0 napačnih", () => {
  const out = join(mkdtempSync(join(tmpdir(), "sken50-")), "izid.json");
  execFileSync(process.execPath, [join(ROOT, "scripts/meritve/meri-skener-lokalno.mjs"), "--json", out], { stdio: "pipe" });
  const r = JSON.parse(readFileSync(out, "utf8"));
  assert.equal(r.vse, 50);
  assert.equal(r.napacne, 0);
  assert.ok(r.resene >= 45, `rešenih ${r.resene}`);
});
