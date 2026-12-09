// Skener: pet statusov preverjanja (P3-1) in AUDIT-001 do konca (P3-2). Pričakovani statusi izhajajo iz matematike
// naloge (znana celotna množica rešitev), ne iz izida kode: test pade, če kateri primer brez dokaza popolnosti
// dobi »Preverjeno«.
import { test } from "node:test";
import assert from "node:assert/strict";
import { statusOf, STATUSES } from "../../public/scan/status.js";
import { solve } from "../../public/scan/solvecore.js";
import { verifyAi } from "../../public/scan/verify.js";
import { Q, Surd, polyEquationProof, inequalityProof, inequalityCheck, sturmChain, sturmCount, exactRoots, surdOf, isolateRoots } from "../../public/scan/algebra.js";
import { parse } from "../../public/graph/math.js";
import { verifyAiFull } from "../../server/scan.js";
import { casAvailable } from "../../server/cas.js";

test("statusOf: pravila za pet statusov", () => {
  assert.deepEqual(STATUSES, ["verified", "partial", "numeric", "unverified", "wrong"]);
  assert.equal(statusOf({ holds: true, how: "exact", complete: "exact" }), "verified");
  assert.equal(statusOf({ holds: true, how: "exact", complete: "na" }), "verified");
  assert.equal(statusOf({ holds: true, how: "exact", complete: "unknown" }), "partial");
  assert.equal(statusOf({ holds: true, how: "numeric", complete: "unknown" }), "partial");
  // numerična potrditev nikoli ni »Preverjeno«, tudi ko je popolnost dokazana
  assert.equal(statusOf({ holds: true, how: "numeric", complete: "exact" }), "numeric");
  assert.equal(statusOf({ holds: true, how: "exact", complete: "numeric" }), "numeric");
  assert.equal(statusOf({ holds: true, how: "numeric", complete: "na" }), "numeric");
  assert.equal(statusOf({ holds: null }), "unverified");
  assert.equal(statusOf({}), "unverified");
  assert.equal(statusOf({ holds: false }), "wrong");
  assert.equal(statusOf({ holds: true, how: "exact", complete: false }), "wrong");
});

test("lastni reševalnik: status po vrsti naloge", () => {
  const cases = [
    ["2x+3=7", "verified"],
    ["x^2-5x+6=0", "verified"],
    ["x^2=2", "verified"], // ±√2 vstavljena točno (u + w√c)
    ["x^2+1=0", "verified"], // ni realnih rešitev: Sturm prešteje 0
    ["(x-1)^2*(x+3)=0", "verified"],
    ["x^4-5x^2+4=0", "verified"],
    ["1/x+1/(x-1)=0", "verified"],
    ["(x^2-1)/(x-1)=2", "verified"], // x = 1 izločen, drugih rešitev ni
    ["x^3-2=0", "numeric"], // približek ∛2: popolnost dokazana, vrednost le numerično
    ["x^3-3x+1=0", "numeric"],
    ["x^2-3x+2<0", "verified"],
    ["x^2>=2", "verified"],
    ["(x-1)^2>0", "verified"],
    ["2<x+1<5", "verified"],
    ["x+y=3;x-y=1", "verified"],
    ["x+y=2;2x+2y=4", "verified"],
    ["x+y=2;x+y=3", "verified"],
    ["2/3+1/4", "verified"],
    ["sin(30)", "numeric"],
    ["d/dx(x^3+2x)", "verified"],
    ["d/dx(sin(x))", "numeric"],
  ];
  for (const [t, st] of cases) {
    const r = solve(t);
    assert.equal(r.ok, true, t);
    assert.equal(r.status, st, t);
    assert.equal(r.verified, true, t);
  }
});

test("AUDIT-001: dvojna ničla brez spremembe predznaka ni več »∅, preverjeno« (gre k AI)", () => {
  // x⁴ − 4x² + 4 = (x² − 2)²: prej »x ∈ ∅« s statusom preverjeno, pravilno x = ±√2
  for (const t of ["x^4-4x^2+4=0", "(x^2-3)^2*(x^2+1)=0"]) {
    const r = solve(t);
    assert.equal(r.ok, false, t);
    assert.equal(r.reason, "unverified", t);
  }
});

test("AUDIT-001: sistem 2×2 z determinanto 0 se odloči po rangu, ne vedno »preverjeno«", () => {
  // 0 = 5 in 0 = 0: sistem nima rešitve (prej »neskončno rešitev«)
  const r = solve("0*x+0*y=5;0*x+0*y=0");
  if (r.ok) {
    assert.equal(r.answer.key, "scan.a.none");
    assert.equal(r.status, "verified");
  }
  assert.equal(solve("x+y=2;2x+2y=4").answer.key, "scan.a.sysMany");
  assert.equal(solve("x+y=2;2x+2y=5").answer.key, "scan.a.none");
});

test("algebra: Sturmov izrek, točni koreni in neenačbe", () => {
  const q = (n, d = 1n) => new Q(BigInt(n), BigInt(d));
  // (x − 2)(x − 2·10⁶): dve ničli, ena zunaj nekdanjega iskanja ±10⁶
  const cs = [q(4000000), q(-2000002), q(1)];
  assert.equal(sturmCount(sturmChain(cs)), 2);
  const one = polyEquationProof(cs, [{ s: new Surd(q(2)) }]);
  assert.equal(one.complete, false);
  assert.ok(Math.abs(one.missing[0] - 2000000) < 1e-3);
  assert.equal(polyEquationProof(cs, [{ s: new Surd(q(2)) }, { s: new Surd(q(2000000)) }]).complete, true);
  // napačna trditev
  assert.equal(polyEquationProof(cs, [{ s: new Surd(q(3)) }]).holds, false);
  // √2 točno
  const r2 = surdOf(parse("sqrt(8)/2"));
  assert.equal(r2.c, 2n);
  assert.equal(polyEquationProof([q(-2), q(0), q(1)], [{ s: r2 }, { s: r2.neg() }]).exact, true);
  assert.deepEqual(exactRoots([q(-2), q(0), q(1)]).map((x) => Math.round(x.num() * 1e6) / 1e6), [-1.414214, 1.414214]);
  // neenačba: (1, 2) da, [1, 2) ne, (x − 1)² ≥ 0 je ℝ, (x − 1)² > 0 ni ℝ
  const c12 = [q(2), q(-3), q(1)];
  const s = (n) => new Surd(q(n));
  assert.equal(inequalityProof([{ cs: c12, op: "<" }], [{ lo: s(1), hi: s(2) }]), true);
  assert.equal(inequalityProof([{ cs: c12, op: "<" }], [{ lo: s(1), hi: s(2), loClosed: true }]), false);
  assert.equal(inequalityProof([{ cs: [q(1), q(-2), q(1)], op: ">=" }], [{ lo: null, hi: null }]), true);
  assert.equal(inequalityProof([{ cs: [q(1), q(-2), q(1)], op: ">" }], [{ lo: null, hi: null }]), false);
  // stopnja > 2: ničle kot Sturmovi izolirajoči intervali (x³ < 2 je (−∞, ∛2), ne (−∞, 1))
  assert.equal(inequalityProof([{ cs: [q(-2), q(0), q(0), q(1)], op: "<" }], [{ lo: null, hi: s(1) }]), false);
  assert.equal(inequalityProof([{ cs: [q(-8), q(0), q(0), q(1)], op: "<" }], [{ lo: null, hi: s(2) }]), true);
  // krajišče ∛2 kot zaokroženo decimalno število: drži le približno
  assert.deepEqual(inequalityCheck([{ cs: [q(-2), q(0), q(0), q(1)], op: "<" }], [{ lo: null, hi: { s: new Surd(new Q(126n, 100n)), tol: 0.005 } }]), { holds: true, exact: false });
  assert.equal(inequalityProof([{ cs: [q(-2), q(0), q(0), q(1)], op: "<" }], [{ lo: null, hi: { s: new Surd(new Q(126n, 100n)), tol: 0.005 } }]), null);
});

// Psevdonaključna števila z zrnom (ponovljiv test).
function rng(seed) {
  let x = seed >>> 0;
  return () => {
    x = (Math.imul(x ^ (x >>> 15), 2246822507) + 0x9e3779b9) >>> 0;
    x = (x ^ (x >>> 13)) >>> 0;
    return x / 2 ** 32;
  };
}
// ničla med 10⁻⁶ in 10¹² (racionalna, z naključnim predznakom) kot niz in kot Q
function randomRoot(r) {
  const exp = Math.floor(r() * 19) - 6; // 10^-6 … 10^12
  const mant = 1 + Math.floor(r() * 9);
  const neg = r() < 0.4;
  const num = exp >= 0 ? BigInt(mant) * 10n ** BigInt(exp) : BigInt(mant);
  const den = exp >= 0 ? 1n : 10n ** BigInt(-exp);
  const text = (neg ? "-" : "") + (exp >= 0 ? String(num) : `${mant}/${den}`);
  return { text, q: new Q(neg ? -num : num, den) };
}
function polyText(roots) {
  return roots.map((x) => `(x-(${x.text}))`).join("*") + "=0";
}

test("AUDIT-001: 200 naključnih polinomov z ničlami od 10⁻⁶ do 10¹², AI izpusti eno ničlo → nikoli »Preverjeno«", async () => {
  const r = rng(20261125);
  let checked = 0;
  for (let i = 0; i < 200; i++) {
    const deg = 2 + Math.floor(r() * 3);
    const roots = [];
    while (roots.length < deg) {
      const x = randomRoot(r);
      if (!roots.some((y) => y.q.eq(x.q))) roots.push(x);
    }
    const text = polyText(roots);
    const drop = Math.floor(r() * deg);
    const sol = { kind: "equation", variable: "x", solutions: roots.filter((_, j) => j !== drop).map((x) => x.text) };
    const n = verifyAi(text, sol);
    assert.notEqual(n.status, "verified", text);
    assert.equal(n.verified, false, text);
    const full = await verifyAiFull(text, sol, { cas: false });
    assert.notEqual(full.status, "verified", text);
    assert.equal(full.verified, false, text);
    // celoten odgovor dokaže točna algebra brez SymPy
    const all = verifyAi(text, { ...sol, solutions: roots.map((x) => x.text) });
    assert.equal(all.status, "verified", text);
    checked++;
  }
  assert.equal(checked, 200);
});

test("AUDIT-001: (x−2)(x−2000000)=0 z odgovorom samo x = 2, brez in s SymPy", async () => {
  const t = "(x-2)*(x-2000000)=0";
  const sol = { kind: "equation", variable: "x", solutions: ["x=2"] };
  const brez = await verifyAiFull(t, sol, { cas: false });
  assert.equal(brez.status, "wrong");
  assert.equal(brez.reason, "missing");
  if (!(await casAvailable())) return; // SymPy ni nameščen: del s SymPy preveri CI na Renderju podobnem okolju
  const z = await verifyAiFull(t, sol);
  assert.equal(z.status, "wrong");
  assert.equal(z.reason, "missing");
  assert.equal((await verifyAiFull(t, { ...sol, solutions: ["2", "2000000"] })).status, "verified");
});

test("AI neenačbe (P3-3): točno, numerično ali napačno; nikoli lažno »Preverjeno«", async () => {
  const cases = [
    ["x^2-3x+2<0", "(1, 2)", "verified"],
    ["x^2-3x+2<0", "[1, 2)", "wrong"],
    ["x^2>=2", "(-oo, -sqrt(2)] U [sqrt(2), oo)", "verified"],
    ["x^2+1<0", "{}", "verified"],
    ["x^2+1>0", "R", "verified"],
    ["1/x>2", "(0, 1/2)", "numeric"], // brez SymPy: ni polinom, mreža točk
    ["1/x>2", "(0, 1)", "wrong"],
    ["log(x)<1", "(0, 10)", "numeric"],
    ["x^3<8", "(-oo, 2)", "verified"], // stopnja 3: Sturm (izolirane ničle) in točno krajišče 2
  ];
  for (const [t, value, st] of cases) {
    const ai = { kind: "inequality", variable: "x", value };
    assert.equal(verifyAi(t, ai).status, st, `${t} ${value}`);
    const full = await verifyAiFull(t, ai, { cas: false });
    assert.equal(full.status, st, `${t} ${value}`);
  }
  if (!(await casAvailable())) return;
  // s SymPy (obstoječa operacija ineq) je racionalna neenačba dokazana
  assert.equal((await verifyAiFull("1/x>2", { kind: "inequality", variable: "x", value: "(0, 1/2)" })).status, "verified");
  assert.equal((await verifyAiFull("1/x>2", { kind: "inequality", variable: "x", value: "(0, 1)" })).status, "wrong");
});

test("SymPy pri periodičnih rešitvah da največ »Delno preverjeno«", async () => {
  if (!(await casAvailable())) return;
  const r = await verifyAiFull("sin(x)=0", { kind: "equation", variable: "x", solutions: ["k*pi"] });
  assert.equal(r.status, "partial");
  assert.equal(r.verified, false);
});

test("pregled 2: verige, zaokrožene rešitve, majhne ničle, velika števila, imenovalci", async () => {
  const eq = (t, sols) => verifyAi(t, { kind: "equation", variable: "x", solutions: sols });
  // veriga a = b = c: rešitev je samo skupna ničla (1), −1 ne drži
  assert.equal(eq("x^2 - 1 = 0 = x - 1", ["1", "-1"]).status, "wrong");
  assert.equal(eq("x^2 - 1 = 0 = x - 1", ["1"]).status, "verified");
  // zaokrožena decimalna rešitev je približek: »Numerično preverjeno«, ne »Napačno« in ne »Preverjeno«
  assert.equal(eq("x^3 - x - 1 = 0", ["1.324718"]).status, "numeric");
  assert.equal(eq("x^2 = 2", ["1.41421356", "-1.41421356"]).status, "numeric");
  assert.equal(eq("x^2 = 2", ["1.41421356"]).status, "wrong");
  assert.equal(eq("x^2 = 2", ["1.5", "-1.41421356"]).status, "wrong");
  assert.equal(eq("x^2 = 6.25", ["2.5", "-2.5"]).status, "verified"); // točna decimalka ostane točna
  // ničli 10⁻⁶ in 2·10⁻⁶ nista ena ničla
  assert.equal(eq("(x-0.000001)*(x-0.000002) = 0", ["1*10^(-6)", "2*10^(-6)"]).status, "verified");
  const one = eq("(x-0.000001)*(x-0.000002) = 0", ["0.000001"]);
  assert.equal(one.reason, "missing");
  assert.ok(Math.abs(one.missing[0] - 2e-6) < 1e-12);
  // število, ki ga double ne zapiše točno: lokalno ne odločamo (SymPy dobi besedilo)
  assert.equal(eq("x - 12345678901234567 = 0", ["12345678901234567"]).status, "unverified");
  assert.equal(solve("x - 12345678901234567 = 0").ok, false);
  assert.equal(solve("2x = 12345678901234567").ok, false);
  // imenovalec x² − 2 je pri ±√2 enak 0: rešitev ni (prej ±√2 »numerično«)
  assert.equal(solve("x^2/(x^2-2) = 2/(x^2-2)").ok, false);
  assert.equal(solve("1/(x^2-2) = 1").status, "verified");
  // hitrost: visoka stopnja brez trditev in velik koren ne zadržita strežnika
  const W = Array.from({ length: 16 }, (_, i) => `(x-${i + 1})`).join("*") + "=0";
  let t = Date.now();
  assert.equal(eq(W, []).status, "wrong");
  assert.equal(eq(W, ["1"]).status, "wrong");
  assert.equal(eq(W, Array.from({ length: 16 }, (_, i) => String(i + 1))).status, "verified");
  assert.ok(Date.now() - t < 1500, `${Date.now() - t} ms`);
  t = Date.now();
  solve("x^2 - 99999999999999999999999999 < 0");
  solve("x^2 - 9999999999999 < 0");
  assert.ok(Date.now() - t < 1500, `${Date.now() - t} ms`);
});

test("pregled 2: neenačbe višje stopnje in nepolinomske – krajišča in izolirane točke", () => {
  const iq = (t, value) => verifyAi(t, { kind: "inequality", variable: "x", value }).status;
  const cases = [
    ["x^3>8", "[2,oo)", "wrong"],
    ["x^3>8", "(2,oo)", "verified"],
    ["x^3>=8", "(2,oo)", "wrong"],
    ["x^4>=1", "(-oo,-1)U(1,oo)", "wrong"],
    ["x^4>=1", "(-oo,-1]U[1,oo)", "verified"],
    ["(x-1)^2*(x-2)>=0", "[2,oo)", "wrong"], // manjka izolirana rešitev x = 1
    ["(x-1)^2*(x-2)>=0", "{1} U [2,oo)", "verified"],
    ["x^3-2x<0", "(-oo,-sqrt(2)) U (0, sqrt(2))", "verified"],
    ["x^3-2x<0", "(-oo,-1.414) U (0, 1.414)", "numeric"],
    ["x^3-x-1>0", "(1.3247, oo)", "numeric"],
    ["x^3-x-1>0", "(1.4, oo)", "wrong"],
    ["1/x>1", "(0,1]", "wrong"],
    ["1/x>1", "(0,1)", "numeric"],
    ["sqrt(x)<2", "(0,4)", "wrong"],
    ["sqrt(x)<2", "[0,4)", "numeric"],
    // zapisi množic
    ["x^2<=4", "x ∈ [-2,2]", "verified"],
    ["x^2<4", "]-2,2[", "verified"],
    ["x^2>0", "R \\ {0}", "verified"],
  ];
  for (const [t, value, st] of cases) assert.equal(iq(t, value), st, `${t} ${value}`);
});

test("isolateRoots: sosednja ničla v levem krajišču intervala ne pokvari iskanja", () => {
  const q = (n) => new Q(BigInt(n));
  // (x − 1)²(x − 2): ločena intervala okoli 1 in 2 (prej sta bila oba pri 1)
  const r = isolateRoots([q(-2), q(5), q(-4), q(1)]);
  assert.deepEqual(r.map((x) => Math.round(x.x * 1e6) / 1e6), [1, 2]);
});

test("samodejne ponovitve: strežnik sam poskusi znova (do SOLVE_ATTEMPTS), učencu ni treba pritiskati", async () => {
  const { solveWithRetries, SOLVE_ATTEMPTS, retryFeedback } = await import("../../server/scan.js");
  assert.equal(SOLVE_ATTEMPTS, 3);
  const text = "sqrt(x+3)=x-3"; // pravilno samo x = 6 (x = 1 je lažna rešitev)
  const run = async (answers, opt = {}) => {
    const prompts = [];
    let i = 0;
    const ask = async (fb) => {
      prompts.push(fb);
      const a = answers[Math.min(i++, answers.length - 1)];
      if (a instanceof Error) throw a;
      return { sol: a && { kind: "equation", variable: "x", solutions: a }, usage: { n: i } };
    };
    const verify = (sol) => verifyAiFull(text, sol, { cas: false });
    return { ...(await solveWithRetries({ ask, verify, ...opt })), prompts };
  };
  // dvakrat lažna rešitev, tretjič pravilno: tri klici, obdrži se pravilna
  let r = await run([["1", "6"], ["1", "6"], ["6"]]);
  assert.equal(r.usage.length, 3);
  assert.deepEqual(r.out.sol.solutions, ["6"]);
  assert.notEqual(r.check.status, "wrong");
  // vsak ponovni poziv dobi vse prejšnje neuspehe in navedeni odgovor
  assert.equal(r.prompts[0].length, 0);
  assert.equal(r.prompts[2].length, 2);
  assert.match(r.prompts[1][0], /1; 6/);
  // pravilno že prvič: en klic
  r = await run([["6"]]);
  assert.equal(r.usage.length, 1);
  // vedno napačno: največ SOLVE_ATTEMPTS klicev, nato »Napačno«
  r = await run([["1"]]);
  assert.equal(r.usage.length, SOLVE_ATTEMPTS);
  assert.equal(r.check.status, "wrong");
  // neberljiv odgovor sproži ponovitev tudi pri nalogi s podatki; napačnost tam ne
  r = await run([null, ["6"]], { canRetry: false });
  assert.equal(r.usage.length, 2);
  r = await run([["1"]], { canRetry: false });
  assert.equal(r.usage.length, 1);
  // napaka ponovitve ne odnese plačanega prvega klica
  r = await run([["1", "6"], new Error("529")]);
  assert.equal(r.usage.length, 1);
  assert.deepEqual(r.out.sol.solutions, ["1", "6"]);
  assert.equal(retryFeedback(null, {}), "the answer was not the requested JSON");
  // odrezan odgovor (max_tokens): prosimo za krajšega
  assert.match(retryFeedback(null, {}, { cut: true }), /cut off/);
  // povratna informacija je omejena (dolg izpis SymPy ali dolge rešitve ne napihnejo poziva)
  assert.ok(retryFeedback({ solutions: ["1".repeat(900)] }, { reason: "wrong" }).length <= 600);
  // brez prostora v mejah porabe za naslednji klic: ni ponovitve, ostane prvi odgovor
  let afford = 0;
  r = await run([["1"]], { canAfford: () => afford++ < 1 });
  assert.equal(r.usage.length, 2);
  assert.equal(afford, 2);
});

test("ponovni pregled: tisočice s presledki, poli v iracionalnih krajiščih, zaokrožena krajišča, nepolinomski približki", () => {
  // skupine tisočic razčlenjevalnik združi v eno število nad 2⁵³: lokalno ne odločamo
  assert.equal(solve("2x = 12 345 678 901 234 567").ok, false);
  assert.equal(solve("x + 1 = 9 007 199 254 740 993").ok, false);
  assert.equal(verifyAi("x - 1 = 9 007 199 254 740 993", { kind: "equation", variable: "x", solutions: ["9 007 199 254 740 994"] }).status, "unverified");
  assert.match(solve("x^2 = 30001800027").answer.tex, /100003\\sqrt\{3\}/);
  const iq = (t, value) => verifyAi(t, { kind: "inequality", variable: "x", value }).status;
  const cases = [
    // pol v iracionalnem krajišču: v zaokroženi točki je imenovalec le skoraj 0 (prej lažno »napačno«)
    ["1/(x^2 - 2) > 0", "(-oo, -sqrt(2)) U (sqrt(2), oo)", "numeric"],
    ["(x+1)/(x^2 - 5) < 0", "(-oo, -sqrt(5)) U (-1, sqrt(5))", "numeric"],
    ["1/(49x-1) < 0", "(-oo, 1/49)", "numeric"],
    ["(x-300)^3*(x^2-2) >= 0", "[-sqrt(2), sqrt(2)] U [300, oo)", "verified"],
    // zaokroženo krajišče: oklepaj in izolirana točka se preverita v ničli
    ["(x^2-2)^2 < 0", "{1.414}", "wrong"],
    ["x^2 - 2 < 0", "[-1.414, 1.414]", "wrong"],
    ["x^2 - 2 < 0", "(-1.414, 1.414)", "numeric"],
    ["x^3 - 2 >= 0", "(1.259921, oo)", "wrong"],
    ["x^3 - 2 >= 0", "[1.259921, oo)", "numeric"],
    // iracionalno krajišče, ki je ničla višje stopnje: manjkajoča izolirana točka 5
    ["(x^2-3)*(x-5)^2 <= 0", "[-sqrt(3), sqrt(3)]", "wrong"],
    ["(x^2-3)*(x-5)^2 <= 0", "[-sqrt(3), sqrt(3)] U {5}", "verified"],
  ];
  for (const [t, value, st] of cases) assert.equal(iq(t, value), st, `${t} ${value}`);
  // visoka stopnja: brez sekund čakanja
  const t0 = Date.now();
  iq(Array.from({ length: 16 }, (_, i) => `(x-${i})`).join("*") + " > 0", "(15, oo)");
  iq(Array.from({ length: 8 }, (_, i) => `(x^2-${i + 2})`).join("*") + " > 0", "(3, oo)");
  assert.ok(Date.now() - t0 < 1500, `${Date.now() - t0} ms`);
  // nepolinomska enačba z zaokroženo rešitvijo: približek, ne »napačno«
  const eq = (t, s) => verifyAi(t, { kind: "equation", variable: "x", solutions: s }).status;
  assert.equal(eq("2^x = 3", ["1.585"]), "numeric");
  assert.equal(eq("cos(x) = x", ["0.739"]), "numeric");
  assert.equal(eq("2^x = 3", ["2"]), "wrong");
});

test("ponovni pregled 2: stopnja 9 točno v krajiščih, časovni rok, SymPy prevlada nad mrežo", async () => {
  const iq = (t, value) => verifyAi(t, { kind: "inequality", variable: "x", value }).status;
  assert.equal(iq("-54x^9 - 1134x^8 - 10224x^7 - 51640x^6 - 160210x^5 - 317194x^4 - 412696x^3 - 377280x^2 - 262656x - 110592 < 0", "(-4, -3) U (-8/3, oo)"), "verified");
  assert.equal(iq("-1458x^9 - 2187x^8 + 22113x^7 + 34074x^6 - 103302x^5 - 164457x^4 + 100683x^3 + 169722x^2 + 227556x + 370440 < 0", "(-5/2, -2) U [7/3, oo)"), "wrong");
  assert.equal(iq("(x - 7.5)^2*(x^9 - 3) <= 0", "(-oo, 1.1298]"), "wrong");
  // eksponentne neenačbe brez SymPy: prekoračitev daleč na mreži ni »zunaj območja«
  assert.equal(iq("10^x > 1000000", "(6, oo)"), "numeric");
  assert.equal(iq("2^x >= 0.125", "[-3, oo)"), "numeric");
  assert.equal(iq("10^x > 1000000", "(5, oo)"), "wrong");
  assert.equal(iq("sqrt(x) > 2", "(-oo, -200) U (4, oo)"), "wrong"); // NaN daleč na mreži ostane »zunaj območja«
  // časovni rok točnega dokaza: stopnja 16 v manj kot sekundi
  const t0 = Date.now();
  iq(Array.from({ length: 16 }, (_, i) => `(1000x-${1000 + i})`).join("*") + " > 0", "(1.015, oo)");
  assert.ok(Date.now() - t0 < 1000, `${Date.now() - t0} ms`);
  // izid same mreže (ne zaokrožena krajišča) SymPy-jevega »napačno« ne povozi
  if (!(await casAvailable())) return;
  assert.equal((await verifyAiFull("sqrt(x) * (x - 2.5)^2 <= 0", { kind: "inequality", variable: "x", value: "{0.0}" })).status, "wrong");
  assert.equal((await verifyAiFull("x^2 - 2 < 0", { kind: "inequality", variable: "x", value: "(-1.41421356, 1.41421356)" })).status, "numeric");
});

// AUDIT-106: decimalna vejica v rešitvi enačbe je dala lažno »Napačno« (SymPy je »1,5« bral kot rešitvi 1 in 5).
// Pričakovani statusi izhajajo iz matematike naloge (točna vrednost b/a, ničli kvadratne enačbe), ne iz izida kode.
// Vsak primer teče brez SymPy (kot ob izpadu Pythona) in, kjer je nameščen, s SymPy.
const enacba106 = (solutions) => ({ kind: "equation", variable: "x", solutions });
const nacini106 = async () => [{ ime: "brez SymPy", cas: false }, ...((await casAvailable()) ? [{ ime: "s SymPy", cas: true }] : [])];

test("AUDIT-106: decimalna vejica v rešitvi enačbe: 8 primerov revizije", async () => {
  const primeri = [
    ["2x=3", ["1,5"], "verified"],
    ["4x=1", ["0,25"], "verified"],
    ["3x=1", ["0,33"], "numeric"], // zaokroženo: numerično, nikoli »Preverjeno«
    ["3x=1", ["0,333"], "numeric"],
    ["7x=22", ["3,14"], "numeric"],
    ["x^2-3x+1=0", ["2,62", "0,38"], "numeric"],
    ["2^x=10", ["3,32"], "numeric"],
    ["3x=1", ["0,5"], "wrong"], // res napačno: ostane
    ["7x=22", ["3,41"], "wrong"],
  ];
  for (const { ime, cas } of await nacini106())
    for (const [t, sols, st] of primeri) {
      const r = await verifyAiFull(t, enacba106(sols), { cas });
      assert.equal(r.status, st, `${t} ${sols} (${ime})`);
      assert.equal(r.verified, st === "verified", `${t} ${sols} (${ime})`);
      if (st === "wrong") assert.equal(r.reason, "wrong", `${t} ${sols} (${ime})`);
    }
});

test("AUDIT-106: eno decimalno število z vejico v vseh zapisih; pika in ulomek kot prej", async () => {
  const primeri = [
    ["2x=3", "x=1,5"],
    ["2x=3", "x = 1,5"],
    ["2x=3", "x_1 = 1,5"],
    ["2x=3", "x_{1}=1,5"],
    ["2x=3", "+1,5"],
    ["2x=3", " 1,5 "],
    ["2x=3", "1,50"],
    ["2x=-3", "-1,5"],
    ["2x=-3", "−1,5"], // unicode minus
    ["2x=-3", "- 1,5"],
    ["2x=2469", "1.234,5"], // pika za tisočice, vejica za decimalke
    ["2x=3", "1.5"],
    ["2x=3", "3/2"],
  ];
  for (const { ime, cas } of await nacini106()) {
    for (const [t, s] of primeri) assert.equal((await verifyAiFull(t, enacba106([s]), { cas })).status, "verified", `${t} »${s}« (${ime})`);
    // napačna vrednost v istih zapisih ostane »Napačno«
    for (const s of ["x=1,6", "x_1 = 1,4", "-1,5", "1,05"]) assert.equal((await verifyAiFull("2x=3", enacba106([s]), { cas })).status, "wrong", `2x=3 »${s}« (${ime})`);
  }
});

test("AUDIT-106: dvoumna vejica ni ne »Napačno« ne »Preverjeno«", async () => {
  // vejica med števkama, ki ni decimalna vejica enega samega števila: seznam ali decimalno število? Koda ne sodi.
  const dvoumno = [
    ["2x=3", "1, 5"],
    ["(x-1)*(x-5)=0", "1, 5"],
    ["2x=3", "1,5,2"],
    ["(2x-3)*(x-2)=0", "1,5,2"],
    ["2x=3", "1,5 ali 2"],
    ["2x=3", "sqrt(2,25)"],
    ["2x=3", "f(1,5)"],
    ["2x=3", "(1,5)"],
    ["5^x=7", "log(7,5)"],
    ["2x=3", "≈1,5"],
    ["2x=3", "x≈1,5"],
    ["2x=3", "1,5 cm"],
    ["3x=1", "0,(3)"], // periodični decimalni zapis
    ["(x-15)*(x-8)=0", "15,(8)"], // perioda ali seznam 15 in 8
    ["x^2-x-6=0", "-2, 3"], // kot »1, 5«: »-2,3« je lahko tudi −2,3
    ["x^3-x=0", "0,-1,1"], // »-1,1« je lahko tudi −1,1
    ["2x=2469", "1,234.5"], // tisočica ali seznam 1 in 234,5
    ["(2x-1)*(x-2)=0", "2,0.5"], // brez presledka lokalno preverjanje vejico med števkama bere kot decimalno
    ["(x-1.5)*(x-2.5)=0", "1.5,2.5"],
    // z neznanko (periodična rešitev, enota) ostane dvoumno: s piko (»0.17+2k«) koda že zdaj ne sodi zanesljivo
    ["sin(pi*x)=1", "0,5+2k"],
    ["sin(pi*x)=1", "1,5+2k"],
    ["sin(pi*x)=0,5", "0,17+2k"],
    ["2x=3", "1,5x"],
    // »1,5« je eno število; ker pa sta 1 in 5 celotna množica rešitev, »Napačno« ni dokazano (prej »Nepreverjeno«)
    ["(x-1)*(x-5)=0", "1,5"],
    ["x^2-5x+6=0", "2,3"],
  ];
  for (const { ime, cas } of await nacini106()) {
    for (const [t, s] of dvoumno) {
      const r = await verifyAiFull(t, enacba106([s]), { cas });
      assert.equal(r.status, "unverified", `${t} »${s}« (${ime})`);
      assert.equal(r.verified, false);
    }
    // napačno v obeh branjih (1,5 ni rešitev; 1 in 5 brez 7 nista vse rešitve): ostane »Napačno«
    assert.equal((await verifyAiFull("(x-1)*(x-5)*(x-7)=0", enacba106(["1,5"]), { cas })).status, "wrong", ime);
    // par sistema brez imen ostane brez sodbe (AUDIT-101)
    for (const s of ["2,1", "(2,1)"]) assert.equal((await verifyAiFull("2x+y=5; x-y=1", { kind: "system", solutions: [s] }, { cas })).status, "unverified", `${s} (${ime})`);
  }
  if (!(await casAvailable())) return;
  // vejica s presledkom v oklepaju loči argumenta in ločila, ki niso med števkama, ostanejo seznam: kot prej
  assert.equal((await verifyAiFull("5^x=7", enacba106(["log(7, 5)"]))).status, "verified");
  assert.equal((await verifyAiFull("7^x=5", enacba106(["log(7, 5)"]))).status, "wrong");
  assert.equal((await verifyAiFull("x^2-x-6=0", enacba106(["3, -2"]))).status, "verified");
  assert.equal((await verifyAiFull("x^2-5x+6=0", enacba106(["x_1=2, x_2=3"]))).status, "verified");
});

test("AUDIT-106: seznam v enem nizu, kjer vejica ne more biti decimalna, ostane, kot je bil (pregled, krog 1)", async () => {
  if (!(await casAvailable())) return; // brez SymPy lokalno preverjanje seznama v enem nizu ne prebere (»unverified«)
  // decimalni del je iz števk: vejica pred predznakom, črko ali konstanto je ločilo rešitev, tudi brez presledka
  const prav = [
    ["x^2-x-6=0", "3,-2", "verified"],
    ["x^2-5x+6=0", "x_1=2,x_2=3", "verified"],
    ["4x^2=1", "1/2,-1/2", "verified"],
    ["(x-1)*(x-pi)=0", "1,pi", "verified"],
    ["x^2-3x+1=0", "(3+sqrt(5))/2,(3-sqrt(5))/2", "verified"], // pred izrazom v oklepaju (ne periodo »0,(3)«)
    // vejica s presledkom ob decimalni piki ni decimalna (»1.5, 2.5« ni eno število): numerično kot prej
    ["(x-1.5)*(x-2.5)=0", "1.5, 2.5", "numeric"],
  ];
  for (const [t, s, st] of prav) assert.equal((await verifyAiFull(t, enacba106([s]))).status, st, `${t} »${s}«`);
  // dokazano napačno ali nepopolno ostane »Napačno«, ne »Nepreverjeno«
  const narobe = [
    ["x^2-x-6=0", "3,-5", "wrong"],
    ["x^2-5x+6=0", "x_1=2,x_2=7", "wrong"],
    ["(x-2)*(x-3)=0", "x_1=2,x_2=4", "wrong"],
    ["4x^2=1", "1/2,-1/3", "wrong"],
    ["x^3-x=0", "0,-1", "missing"], // manjka 1
    ["(x-1)*(x-pi)=0", "1,e", "wrong"],
    ["x^2-3x+1=0", "(3+sqrt(5))/2,(3-sqrt(7))/2", "wrong"],
    ["(x-1.5)*(x-2.5)=0", "1.5, 3.5", "wrong"],
  ];
  for (const [t, s, razlog] of narobe) {
    const r = await verifyAiFull(t, enacba106([s]));
    assert.equal(r.status, "wrong", `${t} »${s}«`);
    assert.equal(r.reason, razlog, `${t} »${s}«`);
  }
});

test("AUDIT-106: predpona z indeksom »x_{1,2} =« (pregled, krog 2)", async () => {
  for (const { ime, cas } of await nacini106()) {
    // »x_{1,2} = 1,5«: indeks napove dve rešitvi, »1,5« je dvojna rešitev 1,5 ali rešitvi 1 in 5. Branji se ne ujemata:
    // koda ne sodi, ne »Preverjeno« (dvojna ničla 1,5 ali 2x = 3) ne »Napačno« ((x−1)(x−5) = 0)
    for (const [t, s] of [["4x^2-12x+9=0", "x_{1,2} = 1,5"], ["2x=3", "x_{1,2} = 1,5"], ["(x-1)*(x-5)=0", "x_{1,2} = 1,5"], ["x^2-6x+5=0", "x_1,2 = 1,5"], ["x^2-5x+6=0", "x_{1,2} = 2,3"], ["x^2=2.25", "x_{1,2} = ±1,5"]]) {
      const r = await verifyAiFull(t, enacba106([s]), { cas });
      assert.equal(r.status, "unverified", `${t} »${s}« (${ime})`);
      assert.equal(r.verified, false);
    }
    // napačno v obeh branjih (1,5 ni rešitev; 1 in 5 nista rešitvi ali nista vse): ostane »Napačno«
    for (const t of ["x^2=4", "(x-1)*(x-5)*(x-7)=0"]) assert.equal((await verifyAiFull(t, enacba106(["x_{1,2} = 1,5"]), { cas })).status, "wrong", `${t} (${ime})`);
  }
  if (!(await casAvailable())) return; // brez SymPy lokalno preverjanje »±« in seznama v enem nizu ne prebere (»unverified«)
  // vejica v indeksu ni decimalna vejica in ne ločilo rešitev: odloča vrednost za »=«, kot pred AUDIT-106
  const primeri = [
    ["x^2=4", "x_{1,2} = ±2", "verified"],
    ["x^2=4", "x_{1,2}=±2", "verified"],
    ["x^2=9", "x_{1,2} = ±2", "wrong"],
    ["x^2-x-6=0", "x_{1,2} = 3, -2", "verified"],
    ["x^2-x-6=0", "x_{1,2} = 3, -5", "wrong"],
    ["x^2-x-6=0", "x_{1,2} = 3; -2", "verified"],
    ["x^2-x-6=0", "x_{1,2} = 3; -5", "wrong"],
    ["x^2=2", "x_{1,2} = ±sqrt(2)", "verified"],
    ["x^2=3", "x_{1,2} = ±sqrt(2)", "wrong"],
    ["x^2=4", "x_1,2 = ±2", "verified"], // prej lažno »x_1 ni rešitev«
    ["x^2=9", "x_1,2 = ±2", "wrong"],
  ];
  for (const [t, s, st] of primeri) {
    const r = await verifyAiFull(t, enacba106([s]));
    assert.equal(r.status, st, `${t} »${s}«`);
    if (st === "wrong") assert.match(r.cas, / ni rešitev$/, `${t} »${s}«`);
  }
});

test("AUDIT-106: izraz z eno decimalno vejico (»1,5·10^3«, »0,5*sqrt(2)«, »1,5π«) se bere kot z decimalno piko", async () => {
  // pravilni: enak izid kot isti zapis z decimalno piko (lokalno preverjanje vejico med števkama bere kot decimalno)
  const prav = [
    ["0,5x=750", ["1,5·10^3"]],
    ["0,5x=750", ["1,5*10^3"]],
    ["0,5x=750", ["1,5e3"]],
    ["x/2=750", ["1,5·10^3"]],
    ["2x=3", ["1,5*10^0"]],
    ["x^2=0,5", ["0,5*sqrt(2)", "-0,5*sqrt(2)"]],
    ["2x^2=1", ["0,5*sqrt(2)", "−0,5*sqrt(2)"]],
    ["x/pi=1,5", ["1,5pi"]],
    ["x/pi=3/2", ["1,5*pi"]],
    ["x/pi=3/2", ["1,5π"]],
  ];
  const narobe = [
    ["0,5x=750", ["1,6·10^3"]],
    ["x/2=750", ["1,6e3"]],
    ["x^2=0,5", ["0,6*sqrt(2)", "-0,5*sqrt(2)"]],
    ["x/pi=3/2", ["1,6*pi"]],
  ];
  for (const { ime, cas } of await nacini106()) {
    for (const [t, sols] of prav) {
      const pika = await verifyAiFull(t, enacba106(sols.map((x) => x.replace(",", "."))), { cas });
      const r = await verifyAiFull(t, enacba106(sols), { cas });
      assert.ok(["verified", "numeric"].includes(r.status), `${t} ${sols} (${ime}): ${r.status}`);
      assert.equal(r.status, pika.status, `${t} ${sols} (${ime})`);
    }
    for (const [t, sols] of narobe) assert.equal((await verifyAiFull(t, enacba106(sols), { cas })).status, "wrong", `${t} ${sols} (${ime})`);
    // »Napačno« samo, če je napačno tudi branje kot seznam: 1 in 5·10³ sta vse rešitve
    assert.equal((await verifyAiFull("(x-1)*(x-5000)=0", enacba106(["1,5·10^3"]), { cas })).status, "unverified", ime);
    // druga števka ob vejici (»1,5 2«, »1,5.2«) ali vejica v oklepaju (»2*(0,5+1)«): ni eno število, koda ne sodi
    for (const s of ["1,5 2", "2*(0,5+1)"]) assert.equal((await verifyAiFull("2x=3", enacba106([s]), { cas })).status, "unverified", `»${s}« (${ime})`);
  }
});

test("AUDIT-106: kontrole: manjkajoča rešitev ostane »Napačno«, AUDIT-001 in AUDIT-101 nespremenjena", async () => {
  for (const { ime, cas } of await nacini106()) {
    const s = async (t, sol) => verifyAiFull(t, sol, { cas });
    // ena rešitev manjka: »wrong« z razlogom »missing«, tudi ko navedena vrednost drži
    for (const [t, sols] of [["(2x-3)*(x-2)=0", ["1,5"]], ["(2x-3)*(2x-5)=0", ["2,5"]], ["x^2=2", ["1,41"]], ["x^4-4x^2+4=0", ["1,41"]], ["x^2=2.25", ["1,5"]]]) {
      const r = await s(t, enacba106(sols));
      assert.equal(r.status, "wrong", `${t} ${sols} (${ime})`);
      assert.equal(r.reason, "missing", `${t} ${sols} (${ime})`);
    }
    // dve rešitvi, ena napačna
    assert.equal((await s("(2x-3)*(2x-5)=0", enacba106(["1,5", "2,6"]))).status, "wrong", ime);
    assert.equal((await s("(2x-3)*(x-2)=0", enacba106(["1,5", "3"]))).status, "wrong", ime);
    assert.equal((await s("x^2=2", enacba106(["1,45", "-1,45"]))).status, "wrong", ime);
    // obe pravilni: točni »Preverjeno«, zaokroženi največ »Numerično« (AUDIT-001: dvojna ničla ±√2)
    assert.equal((await s("(2x-3)*(2x-5)=0", enacba106(["1,5", "2,5"]))).status, "verified", ime);
    assert.equal((await s("(2x-3)*(x-2)=0", enacba106(["1,5", "2"]))).status, "verified", ime);
    assert.equal((await s("x^4-4x^2+4=0", enacba106(["1,41", "-1,41"]))).status, "numeric", ime);
    assert.equal((await s("x^2=2", enacba106(["sqrt(2)", "-1,41"]))).status, "numeric", ime);
    // AUDIT-001 brez vejice: kot prej
    assert.equal((await s("(x-2)*(x-2000000)=0", enacba106(["x=2"]))).reason, "missing", ime);
    assert.equal((await s("(x-2)*(x-2000000)=0", enacba106(["2", "2000000"]))).status, "verified", ime);
    assert.equal((await s("x^4-4x^2+4=0", enacba106(["sqrt(2)"]))).reason, "missing", ime);
    assert.equal((await s("x^4-4x^2+4=0", enacba106(["sqrt(2)", "-sqrt(2)"]))).status, "verified", ime);
    // AUDIT-101: račun z vejico in napačna računa kot prej
    assert.equal((await s("2,5+1", { kind: "arith", value: "3,5" })).status, "verified", ime);
    assert.equal((await s("(2+3)*4", { kind: "arith", value: "21" })).status, "wrong", ime);
    assert.equal((await s("C(5,2)", { kind: "arith", value: "11" })).status, "wrong", ime);
    assert.equal((await s("2x+y=5; x-y=1", { kind: "system", solutions: ["x=3; y=1"] })).status, "wrong", ime);
  }
  // AUDIT-101 lokalno: vejica v log (en ali dva argumenta) ostane brez sodbe. AUDIT-127: v funkciji z enim argumentom je
  // vejica decimalna (»arcsin(0,5)«, »sqrt(2,25)«), zato strežnik sodi po branju s piko.
  assert.equal((await verifyAiFull("log(0,5)", { kind: "arith", value: "-0,30103" }, { cas: false })).status, "unverified");
  for (const [t, v, st] of [["arcsin(0,5)", "30°", "numeric"], ["sqrt(2,25)", "1,5", "numeric"], ["arcsin(0,5)", "45°", "wrong"], ["sqrt(2,25)", "1,6", "wrong"]])
    assert.equal((await verifyAiFull(t, { kind: "arith", value: v }, { cas: false })).status, st, `${t} = ${v}`);
});

test("AUDIT-106: 68 enačb z decimalno vejico, polovica napačnih: 0 lažnih »Napačno«, 0 lažnih »Preverjeno«", async () => {
  // b/a na d decimalk z decimalno vejico (cela števila, brez plavajoče vejice); premik = napaka v enotah zadnjega mesta
  const zapis = (b, a, d, premik = 0) => {
    const [B, A] = [Math.abs(b), Math.abs(a)];
    const n = String(Math.floor((2 * B * 10 ** d + A) / (2 * A)) + premik).padStart(d + 1, "0");
    return `${b < 0 !== a < 0 ? "-" : ""}${n.slice(0, -d)},${n.slice(-d)}`;
  };
  const primeri = []; // [naloga, rešitve, pričakovani status]
  // linearna a·x = b s končnim decimalnim zapisom rešitve (točno) in z neskončnim (zaokroženo na d mest)
  const koncne = [[2, 3, 1], [4, 1, 2], [8, 5, 3], [5, 12, 1], [20, 7, 2], [16, 3, 4], [25, 4, 2], [40, 9, 3], [2, -7, 1], [4, -9, 2], [50, 3, 2], [125, 2, 3]];
  const neskoncne = [[3, 1, 2], [7, 22, 2], [6, 5, 2], [9, 4, 3], [11, 3, 2], [13, 40, 2], [3, -2, 2], [7, -10, 2], [12, 7, 3], [14, 3, 2], [15, 2, 2], [17, 100, 1]];
  for (const [vrsta, st] of [[koncne, "verified"], [neskoncne, "numeric"]])
    for (const [a, b, d] of vrsta) {
      primeri.push([`${a}x=${b}`, [zapis(b, a, d)], st]);
      // zadnje mesto za 1 narobe: od točne vrednosti več kot pol enote zadnjega mesta
      primeri.push([`${a}x=${b}`, [zapis(b, a, d, 1)], "wrong"]);
    }
  // kvadratna x² − p·x + q = 0 z iracionalnima ničlama, zaokroženima na 2 mesti
  const vejica = (v) => v.toFixed(2).replace(".", ",");
  for (const [p, q] of [[3, 1], [5, 2], [4, 1], [6, 4], [7, 3], [5, 5], [2, -1], [1, -1], [3, -2], [4, -3]]) {
    const koren = Math.sqrt(p * p - 4 * q);
    const [x1, x2] = [(p + koren) / 2, (p - koren) / 2];
    const t = `x^2-${p}x${q < 0 ? "-" : "+"}${Math.abs(q)}=0`;
    primeri.push([t, [vejica(x1), vejica(x2)], "numeric"]);
    primeri.push([t, [vejica(x1 + 0.02), vejica(x2)], "wrong"]); // ena od dveh rešitev napačna
  }
  assert.equal(primeri.length, 68);
  assert.equal(primeri.filter((p) => p[2] === "wrong").length, 34);
  assert.ok(primeri.every((p) => p[1].every((s) => /^-?\d+,\d+$/.test(s))));
  for (const { ime, cas } of await nacini106()) {
    const lazniAlarm = [];
    const laznoPotrjeno = [];
    for (const [t, sols, st] of primeri) {
      const r = await verifyAiFull(t, enacba106(sols), { cas });
      if (st !== "wrong" && r.status === "wrong") lazniAlarm.push(`${t} ${sols}`);
      if (st === "wrong" && r.status !== "wrong") laznoPotrjeno.push(`${t} ${sols}: ${r.status}`);
      assert.equal(r.status, st, `${t} ${sols} (${ime})`);
    }
    assert.deepEqual(lazniAlarm, [], `lažno »Napačno« (${ime})`);
    assert.deepEqual(laznoPotrjeno, [], `napačna rešitev brez »Napačno« (${ime})`);
  }
});

test("AUDIT-106: nasprotje motorjev v drugo smer: SymPy »ni rešitev«, lokalni točni dokaz → »Nepreverjeno«", async () => {
  // brez SymPy: lokalna točna algebra »1 000« prebere kot 1000 in dokaže celo množico rešitev
  assert.equal((await verifyAiFull("x=1000", enacba106(["1 000"]), { cas: false })).status, "verified");
  if (!(await casAvailable())) return;
  // SymPy »1 000« prebere drugače in javi »1 000 ni rešitev«: motorja se ne strinjata, koda ne sodi
  // (če bo worker kdaj »1 000« bral kot tisoč, bo tu »verified«: takrat izberi drug primer nasprotja)
  for (const [t, sols] of [["x=1000", ["1 000"]], ["(x-1000)*(x-2)=0", ["1 000", "2"]], ["x^3=1000000000", ["1 000"]]]) {
    const r = await verifyAiFull(t, enacba106(sols));
    assert.equal(r.status, "unverified", `${t} ${sols}`);
    assert.equal(r.verified, false);
  }
  // ne velja za nepopolno množico: manjkajoča rešitev ostane »Napačno« z razlogom »missing« (AUDIT-001)
  const manjka = await verifyAiFull("(x-1000)*(x-2)=0", enacba106(["1 000"]));
  assert.equal(manjka.status, "wrong");
  assert.equal(manjka.reason, "missing");
  // ne velja, kadar točna lokalna algebra trditev ovrže
  assert.equal((await verifyAiFull("(x-1000)*(x-2)=0", enacba106(["1 000", "3"]))).status, "wrong");
  // ne velja za numerično lokalno potrditev: 10³ ≠ 1000,0000000001, lokalna numerika ga sprejme, SymPy ovrže
  assert.equal(verifyAi("10^x=1000.0000000001", enacba106(["3"])).status, "numeric");
  assert.equal((await verifyAiFull("10^x=1000.0000000001", enacba106(["3"]))).status, "wrong");
  // ne velja za »manjka rešitev« niti, ko je lokalna potrditev točna: lokalno preverjanje pri z^3 = 8 dokaže realno
  // množico {2}, SymPy (spremenljivka z) javi manjkajočo kompleksno rešitev
  const z = { kind: "equation", variable: "z" };
  assert.equal(verifyAi("z^3=8", { ...z, solutions: ["2"] }).status, "verified");
  for (const [t, sols] of [["z^3=8", ["2"]], ["8z^3=27", ["1,5"]]]) {
    const r = await verifyAiFull(t, { ...z, solutions: sols });
    assert.equal(r.status, "wrong", `${t} ${sols}`);
    assert.equal(r.reason, "missing", `${t} ${sols}`);
    assert.match(r.cas, /^manjka rešitev/, `${t} ${sols}`);
  }
});

test("AUDIT-106: račun z besedo, ki je koda ne razume (»15 % od 240«), ni »Napačno«", async () => {
  for (const { ime, cas } of await nacini106()) {
    const s = async (t, value) => (await verifyAiFull(t, { kind: "arith", value }, { cas })).status;
    // »od« razčlenjevalnika bereta kot zmnožek neznank o·d: besedila koda ni prebrala kot račun
    for (const t of ["15 % od 240", "15 % of 240", "15 % von 240"]) for (const v of ["36", "37"]) assert.equal(await s(t, v), "unverified", `${t} = ${v} (${ime})`);
    assert.equal(await s("3 krat 4", "12"), "unverified", ime);
    // beseda pred oklepajem ostane beseda: pravilen rezultat ni »Napačno« (pregled, krog 2: »Abs (-3)« s presledkom
    // zato ostane brez sodbe, ne da bi »od (240)« dobil lažno »Napačno«)
    for (const [t, v] of [["15 % od (240)", "36"], ["15 % of (240)", "36"], ["3 krat (4)", "12"], ["koren iz (16)", "4"]]) assert.notEqual(await s(t, v), "wrong", `${t} = ${v} (${ime})`);
    // račun, ki ga koda prebere, se preveri kot prej
    assert.equal(await s("15% * 240", "36"), "verified", ime);
    assert.equal(await s("15% * 240", "37"), "wrong", ime);
    // črke, ki jih ima tudi rezultat, ali ena sama neznanka niso »beseda«: napačen račun ostane »Napačno«
    assert.equal(await s("3 cm * 2", "7 cm"), "wrong", ime);
    assert.equal(await s("2a+3a", "6a"), "wrong", ime);
    assert.equal(await s("2a+3a", "5"), "wrong", ime);
    assert.equal(await s("sin(x)^2+cos(x)^2", "2"), "wrong", ime);
    // zmnožek neznank ob računski operaciji ni beseda (pregled, krog 1)
    assert.equal(await s("2ab - 2ab", "1"), "wrong", ime);
    assert.equal(await s("ab - ab", "1"), "wrong", ime);
    // pravilo velja samo za račun brez neznank: vrsta »expression« ostane, kot je bila
    assert.equal((await verifyAiFull("15 % od 240", { kind: "expression", value: "37" }, { cas })).status, "wrong", ime);
  }
  if (!(await casAvailable())) return;
  // ime funkcije, ki ga pozna samo SymPy, ni beseda: dokazano napačna vrednost ostane »Napačno« (pregled, krog 1)
  const s = async (t, value) => (await verifyAiFull(t, { kind: "arith", value })).status;
  for (const [t, prav, narobe] of [["Abs(-3)", "3", "6"], ["Abs(2-7)", "5", "8"], ["ceiling(2.1)", "3", "2"], ["Max(2,7)", "7", "2"], ["Mod(7,3)", "1", "4"]]) {
    assert.equal(await s(t, narobe), "wrong", `${t} = ${narobe}`);
    assert.notEqual(await s(t, prav), "wrong", `${t} = ${prav}`);
  }
});

test("AUDIT-106: integral ali limita, ki ju AI označi kot enačbo, se presodita po besedilu naloge", async () => {
  // vrsta iz besedila (kindOfText) ima prednost pred vrsto, ki jo da AI: seznam rešitev »1, 5« tu ni pomemben
  const sol = (value) => ({ kind: "equation", variable: "x", solutions: ["1, 5"], value });
  for (const { ime, cas } of await nacini106()) {
    assert.ok(["verified", "numeric"].includes((await verifyAiFull("∫_0^1 3x dx", sol("1,5"), { cas })).status), ime);
    assert.equal((await verifyAiFull("∫_0^1 3x dx", sol("1,6"), { cas })).status, "wrong", ime);
  }
});
