// Preverjanje s pravim računalniškim algebrskim sistemom (server/cas.js, server/cas/worker.py) in skrit
// »račun za kodo« (server/racun.js). Brez SymPy (npr. Python ni nameščen) se testi SymPy preskočijo.
import test, { after } from "node:test";
import assert from "node:assert/strict";
import { casCheck, casAvailable, casStop } from "../../server/cas.js";
import { MAX_CLAIMS, parseClaims, checkAnswerClaims, chemBalanced, molarOk, STATS_KV } from "../../server/racun.js";
import { stripMeta, createStreamFilter } from "../../server/instruktor/meta.js";
import { stripRacunBlocks } from "../../server/vsebina/textbook.js";
import { verifyAiFull } from "../../server/scan.js";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { modeParams } from "../../server/instruktor/claude.js";

const HAVE = await casAvailable();
const cas = HAVE ? test : test.skip;
after(() => casStop());

const META = '\n<<META subject=MAT topic="enačbe" error=0 mode=B flag=none done=0>>';

test("blok RACUN: učenec ga ne vidi (končno besedilo in pretakanje)", () => {
  const t = "Rešitvi sta $2$ in $3$.\n<<RACUN\nresi: x^2-5*x+6=0 | x | 2, 3\nkemija: 2 H2 + O2 -> 2 H2O\n>>" + META;
  assert.equal(stripMeta(t), "Rešitvi sta $2$ in $3$.");
  const f = createStreamFilter();
  let shown = "";
  for (let i = 0; i < t.length; i += 7) shown += f.push(t.slice(i, i + 7));
  shown += f.end().rest;
  assert.equal(shown.trim(), "Rešitvi sta $2$ in $3$.");
  assert.doesNotMatch(shown, /RACUN|resi:/);
  // nedokončan blok (odrezan odgovor)
  assert.equal(stripMeta("Rezultat je $4$.\n<<RACUN\nresi: 2*x=8 | x"), "Rezultat je $4$.");
  // lekcija
  assert.equal(stripRacunBlocks("A\n<<RACUN\nvrednost: 1+1 | 2\n>>\nB"), "A\nB");
});

test("razčlenitev trditev: slovenske in angleške ključne besede, največ 16", () => {
  const c = parseClaims("x\n<<RACUN\n- resi: x+1=2 | x | 1\nodvod: x^2 | x | 2*x\nmolska masa: H2O | 18\nneznano: 1\nsolve: y=1 | y | 1\n>>");
  assert.deepEqual(c.map((x) => x.op), ["solve", "diff", "molar", "solve"]);
  assert.deepEqual(c[0].args, ["x+1=2", "x", "1"]);
  const many = parseClaims(`<<RACUN\n${Array.from({ length: 30 }, (_, i) => `vrednost: ${i} | ${i}`).join("\n")}\n>>`);
  assert.equal(many.length, 16);
});

test("kemija: urejenost enačbe (atomi in naboj) in molska masa, brez Pythona", () => {
  assert.equal(chemBalanced("2 H2 + O2 -> 2 H2O").ok, true);
  assert.equal(chemBalanced("CH4 + 2O2 → CO2 + 2H2O").ok, true);
  assert.equal(chemBalanced("Cu + 2Ag+ -> Cu2+ + 2Ag").ok, true);
  assert.equal(chemBalanced("Fe^3+ + e- -> Fe^2+").ok, true);
  assert.equal(chemBalanced("H2 + O2 -> H2O").ok, false);
  assert.equal(chemBalanced("Cu + Ag+ -> Cu2+ + Ag").ok, false, "naboj ni urejen");
  assert.equal(chemBalanced("brez puščice").ok, null);
  assert.equal(molarOk("H2SO4", "98.08").ok, true);
  assert.equal(molarOk("NaCl", "58.5").ok, true, "šolska tabela (Cl 35,5)");
  assert.equal(molarOk("NaCl", "60").ok, false);
  assert.equal(molarOk("CuSO4·5H2O", "249.7").ok, true);
});

cas("SymPy: enačbe, sistemi, periodične rešitve, neenačbe", async () => {
  assert.equal((await casCheck("solve", ["x^2-5*x+6=0", "x", "2, 3"])).ok, true);
  const miss = await casCheck("solve", ["x^2-5*x+6=0", "x", "2"]);
  assert.equal(miss.ok, false);
  assert.match(miss.why, /manjka rešitev 3/);
  assert.equal((await casCheck("solve", ["x^2-5*x+6=0", "x", "2, 3, 4"])).ok, false, "odvečna rešitev");
  assert.equal((await casCheck("solve", ["x^2+1=0", "x", "none"])).ok, true);
  assert.equal((await casCheck("solve", ["2*x+y=5, x-y=1", "x, y", "x=2, y=1"])).ok, true);
  assert.equal((await casCheck("solve", ["2*x+y=5, x-y=1", "x, y", "x=1, y=3"])).ok, false);
  assert.equal((await casCheck("solve", ["sin(x)=1/2", "x", "pi/6+2*k*pi, 5*pi/6+2*k*pi"])).ok, true);
  assert.equal((await casCheck("solve", ["sin(x)=1/2", "x", "pi/6+2*k*pi"])).ok, false, "manjka druga družina");
  assert.equal((await casCheck("solve", ["(x-2000000)*(x-1)=0", "x", "1"])).ok, false, "rešitev daleč od izhodišča");
  assert.equal((await casCheck("solve", ["log(x, 2)=3", "x", "8"])).ok, true);
  assert.equal((await casCheck("ineq", ["x^2<4", "x", "(-2, 2)"])).ok, true);
  assert.equal((await casCheck("ineq", ["x^2-1>0", "x", "(-oo, -1) U (1, oo)"])).ok, true);
  assert.equal((await casCheck("ineq", ["x^2-1>0", "x", "x<-1 or x>1"])).ok, true);
  assert.equal((await casCheck("ineq", ["x^2-1>0", "x", "(1, oo)"])).ok, false);
});

cas("SymPy: identitete, odvodi, integrali, limite, vrste, matrike", async () => {
  assert.equal((await casCheck("equal", ["(a+b)^2", "a^2+2*a*b+b^2"])).ok, true);
  assert.equal((await casCheck("equal", ["(a+b)^2", "a^2+b^2"])).ok, false);
  assert.equal((await casCheck("equal", ["sin(x)^2+cos(x)^2", "1"])).ok, true);
  assert.equal((await casCheck("diff", ["x^2*sin(x)", "x", "2*x*sin(x)+x^2*cos(x)"])).ok, true);
  assert.equal((await casCheck("diff", ["x^2*sin(x)", "x", "2*x*cos(x)"])).ok, false);
  assert.equal((await casCheck("int", ["x*exp(x)", "x", "(x-1)*exp(x)+C"])).ok, true, "konstanta je poljubna");
  assert.equal((await casCheck("int", ["1/x", "x", "ln(abs(x))"])).ok, true);
  assert.equal((await casCheck("int", ["x^2", "x", "0", "3", "9"])).ok, true);
  assert.equal((await casCheck("int", ["x^2", "x", "0", "3", "8"])).ok, false);
  assert.equal((await casCheck("limit", ["sin(x)/x", "x", "0", "1"])).ok, true);
  assert.equal((await casCheck("limit", ["1/x", "x", "0+", "oo"])).ok, true);
  assert.equal((await casCheck("limit", ["(1+1/n)^n", "n", "oo", "e"])).ok, true);
  assert.equal((await casCheck("value", ["summation(1/n^2, (n, 1, oo))", "pi^2/6"])).ok, true);
  assert.equal((await casCheck("value", ["det(Matrix([[1,2],[3,4]]))", "-2"])).ok, true);
  assert.equal((await casCheck("value", ["inv(Matrix([[2,0],[0,4]]))", "Matrix([[1/2,0],[0,1/4]])"])).ok, true);
});

cas("SymPy: zaokroženi rezultati in enote", async () => {
  assert.equal((await casCheck("value", ["3.2*9.81", "31.4"])).ok, true, "zaokroženo na 1 decimalko");
  assert.equal((await casCheck("value", ["3.2*9.81", "31.5"])).ok, false);
  assert.equal((await casCheck("value", ["sqrt(2)", "1.41"])).ok, true);
  assert.equal((await casCheck("value", ["sqrt(2)", "1.42"])).ok, false);
  assert.equal((await casCheck("value", ["3/4+2/5", "23/20"])).ok, true);
  assert.equal((await casCheck("value", ["sin(30*pi/180)", "1/2"])).ok, true);
  // Meritev SŠ 18. 11. (KEM-SS-3): 17,46 mol je izpisan zaokrožen vmesni rezultat (17,4626), 1048,6 g je pravilno.
  assert.equal((await casCheck("value", ["17.46*60.05", "1048.6"])).ok, true, "zaokrožen vmesni rezultat s 4 mesti");
  assert.equal((await casCheck("value", ["17.46*60.05", "1049.5"])).ok, false, "prava napaka ostane napaka");
  assert.equal((await casCheck("value", ["1.0487*4.80", "5.05"])).ok, false);
  assert.equal((await casCheck("value", ["17.46*60.05", "1049"])).ok, true, "celo število: zaokrožitev 0,5");
  assert.equal((await casCheck("value", ["12.34*5.6", "69"])).ok, true);
  // FIZ-SS-2/notranja-energija-in-toplota (vrstici 404–405): zaokrožena temperatura zmesi 74,19 °C
  assert.equal((await casCheck("value", ["4200*(80-74.19)", "24402"])).ok, true);
  assert.equal((await casCheck("value", ["450*(74.19-20)", "24386"])).ok, true);
  // Ponovni pregled #835: celo število pri |vrednost| < 10 ni zaokrožitev (kot same_value)
  for (const [expr, claim] of [["2*3.1416", "6"], ["1.2345*0.3", "0"], ["1.2345*0.5", "1"], ["1.2345/4", "0"]]) {
    assert.equal((await casCheck("value", [expr, claim])).ok, false, `${expr} | ${claim}`);
  }
  // Pregled #835: odstopanje zaradi zaokroženih vmesnih rezultatov je omejeno (≤ 0,1 % vrednosti, presežek ≤ 0,05 %).
  for (const [expr, claim] of [["1234.5-1234.4", "0.2"], ["1234.5-1234.4", "0.15"], ["17.46*60.05", "1048.9"], ["1.0001^10000", "2.0"], ["1/(1.2345-1.2344)", "5000.0"], ["1/(1.2345-1.2344)", "12000.0"]]) {
    assert.equal((await casCheck("value", [expr, claim])).ok, false, `${expr} | ${claim}`);
  }
  assert.equal((await casCheck("units", ["3.2*kg*9.81*m/s^2", "31.4*N"])).ok, true);
  assert.equal((await casCheck("units", ["3.2*kg*9.81*m/s^2", "31.4*J"])).ok, false, "napačna enota");
  assert.equal((await casCheck("units", ["72*km/h", "20*m/s"])).ok, true);
  assert.equal((await casCheck("units", ["2*kg*9.81*m/s^2*1.5*m", "29.4*J"])).ok, true);
  assert.equal((await casCheck("units", ["12*V/(4*ohm)", "3*A"])).ok, true);
});

cas("SymPy: varnost (beli seznam imen) in nepreverljivo ni napaka", async () => {
  for (const evil of ["__import__('os').system('id')", "x.__class__", "open('/etc/passwd')", "eval(1)", "exec(1)"]) {
    const r = await casCheck("value", [evil, "1"]);
    assert.equal(r.ok, null, evil);
  }
  assert.equal((await casCheck("bla", ["1"])).ok, null, "neznan ukaz");
  assert.equal((await casCheck("value", ["x+1", "2"])).ok, null, "izraz z neznanko ni vrednost");
});

cas("odgovor z blokom RACUN: napačna trditev vrne opis za popravek", async () => {
  const r = await checkAnswerClaims("Rešitev je $x = 2$.\n<<RACUN\nresi: x^2-5*x+6=0 | x | 2\nvrednost: 2^10 | 1024\n>>" + META);
  assert.equal(r.claims, 2);
  assert.equal(r.checked, 2);
  assert.equal(r.failed.length, 1);
  assert.match(r.issue, /resi: x\^2-5\*x\+6=0 \| x \| 2.*manjka rešitev 3/);
  const ok = await checkAnswerClaims("<<RACUN\nodvod: x^3 | x | 3*x^2\nkemija: 2 H2 + O2 -> 2 H2O\n>>");
  assert.equal(ok.issue, null);
  assert.equal(ok.checked, 2);
});

cas("skeniranje: AI rešitev preverita numerika in SymPy", async () => {
  assert.equal((await verifyAiFull("x^2-5x+6=0", { kind: "equation", variable: "x", solutions: ["2", "3"] })).verified, true);
  const m = await verifyAiFull("x^2-5x+6=0", { kind: "equation", variable: "x", solutions: ["2"] });
  assert.equal(m.verified, false);
  assert.equal(m.reason, "missing");
  assert.equal((await verifyAiFull("(x-2000000)(x-1)=0", { kind: "equation", variable: "x", solutions: ["1"] })).verified, false);
  assert.equal((await verifyAiFull("2x+y=5; x-y=1", { kind: "system", solutions: ["x=2; y=1"] })).verified, true);
  assert.equal((await verifyAiFull("f(x) = x^2 sin(x)", { kind: "derivative", variable: "x", value: "2x sin(x) + x^2 cos(x)" })).verified, true);
  assert.equal((await verifyAiFull("\\frac{1}{2}+\\frac{1}{3}", { kind: "arith", value: "5/6" })).verified, true);
});

// AUDIT-001: SymPy preveri popolnost tudi pri sistemih z več rešitvami (prej jih je preskočil) in pri
// primerih, kjer numerika popolnosti ne preveri.
cas("AUDIT-001: SymPy rejects incomplete solution sets, accepts complete ones", async () => {
  const wrong = [
    ["x=10000000", { kind: "equation", variable: "x", solutions: [] }],
    ["x^2=4", { kind: "equation", variable: "x", solutions: ["x=2+0*k"] }],
    ["x^2=1; y=0", { kind: "system", solutions: ["x=1; y=0"] }],
    ["sin(x)=1/2", { kind: "equation", variable: "x", solutions: ["x=pi/6+2*k*pi"] }],
    ["x^2+y^2=25; x+y=7", { kind: "system", solutions: ["x=3; y=4"] }],
    ["x^2=1; y^2=1", { kind: "system", solutions: ["x=1; y=1", "x=-1; y=-1"] }],
  ];
  for (const [t, sol] of wrong) {
    const r = await verifyAiFull(t, sol);
    assert.equal(r.verified, false, t);
    assert.equal(r.reason, "missing", `${t}: ${r.cas}`);
  }
  const right = [
    ["x^2+y^2=25; x+y=7", { kind: "system", solutions: ["x=3; y=4", "x=4; y=3"] }],
    ["x^2=1; y^2=1", { kind: "system", solutions: ["x=1; y=1", "x=1; y=-1", "x=-1; y=1", "x=-1; y=-1"] }],
    ["sin(x)=1/2", { kind: "equation", variable: "x", solutions: ["x=pi/6+2*k*pi", "x=5*pi/6+2*k*pi"] }],
    ["x^2+1=0", { kind: "equation", variable: "x", solutions: [] }],
  ];
  // Periodične rešitve SymPy preveri samo na [−20, 20]: status »delno preverjeno«, ne »preverjeno« (skener P3-1).
  for (const [t, sol] of right) {
    const r = await verifyAiFull(t, sol);
    const periodic = t.startsWith("sin");
    assert.equal(r.status, periodic ? "partial" : "verified", t);
    assert.equal(r.verified, !periodic, t);
  }
});

// Pregled #935 (oba pregledovalca): pravilni odgovori, ki jih je SymPy po spremembi zavrnil ali ni odločil.
cas("AUDIT-001 pregled: log, implicitno množenje, √, »2x«, več rešitev v enem nizu, sistem brez rešitve", async () => {
  const ok = [
    ["2x^2+y=3; 3x+y=1", { kind: "system", solutions: ["x=2; y=-5", "x=-1/2; y=5/2"] }],
    ["2x+3y=7; 4x-y=0", { kind: "system", solutions: ["x=1/2; y=2"] }],
    ["log_10(x)+log_10(y)=1; x+y=11", { kind: "system", solutions: ["x=1; y=10", "x=10; y=1"] }],
    ["log(x)+log(y)=1; x+y=7", { kind: "system", solutions: ["x=2; y=5", "x=5; y=2"] }],
    ["x^2+y^2=13; xy=6", { kind: "system", solutions: ["x=2; y=3", "x=3; y=2", "x=-2; y=-3", "x=-3; y=-2"] }],
    ["x^2+y^2=4; y=x", { kind: "system", solutions: ["x=√2; y=√2", "x=-√2; y=-√2"] }],
    ["x+y=7; x*y=12", { kind: "system", solutions: ["x=3, y=4; x=4, y=3"] }],
    ["x+y=2; 2*x+2*y=5", { kind: "system", solutions: [] }],
    ["x-y=1; 2x-2y=3", { kind: "system", solutions: ["ni rešitve"] }],
    ["x-y=1; 2x-2y=3", { kind: "system", solutions: ["Sistem nima rešitve."] }],
    ["x+y=2; 2x+2y=4", { kind: "system", solutions: ["x=k; y=2-k"] }],
    ["log_10(x)=1", { kind: "equation", variable: "x", solutions: ["10"] }],
    ["log_2(x)+log_2(x-2)=3", { kind: "equation", variable: "x", solutions: ["4"] }],
    ["log(x)+log(x-3)=1", { kind: "equation", variable: "x", solutions: ["5"] }],
    ["log(x^2)=2", { kind: "equation", variable: "x", solutions: ["10", "-10"] }],
  ];
  for (const [t, sol] of ok) {
    const r = await verifyAiFull(t, sol);
    assert.equal(r.verified, true, `${t}: ${JSON.stringify(r)}`);
  }
  // Premica v ravnini rešitev ni cela množica rešitev.
  const plane = await verifyAiFull("x+y+z=1; 2*x+2*y+2*z=2; 3*x+3*y+3*z=3", { kind: "system", solutions: ["x=t; y=1-t; z=0"] });
  assert.equal(plane.verified, false);
  assert.equal(plane.reason, "missing");
  // Periodične rešitve v sistemu: SymPy ne odloča, numerika potrdi le dane rešitve (»delno preverjeno«, ne »napačno«).
  assert.deepEqual(await verifyAiFull("sin(x)=y; y=1/2", { kind: "system", solutions: ["x=pi/6+2*k*pi; y=1/2", "x=5*pi/6+2*k*pi; y=1/2"] }), { verified: false, reason: "unknown", status: "partial" });
  assert.deepEqual(await verifyAiFull("sin(x)=y; y=1/2", { kind: "system", solutions: ["x=pi/6+2k*pi; y=1/2", "x=5pi/6+2k*pi; y=1/2"] }), { verified: false, reason: "unknown", status: "partial" });
  // Nepopolno ostane nepopolno tudi z log in implicitnim množenjem.
  assert.equal((await verifyAiFull("x^2+y^2=13; xy=6", { kind: "system", solutions: ["x=2; y=3", "x=3; y=2"] })).reason, "missing");
});

// Pregled #581 (funkcija): pravilni šolski odgovori ne smejo sprožiti lažnega alarma.
cas("SymPy: brez lažnih alarmov (definicijsko območje, zaokroževanje, ±, sistemi, pravila za pozitivna števila)", async () => {
  const yes = [
    ["solve", ["ln(x)+ln(x-2)=ln(8)", "x", "4"]],
    ["solve", ["log(x,2)+log(x-2,2)=3", "x", "4"]],
    ["solve", ["x^2=2", "x", "1.414, -1.414"]],
    ["solve", ["x^2=2", "x", "±sqrt(2)"]],
    ["solve", ["x^2-4=0", "x", "2; -2"]],
    ["solve", ["2^x=5", "x", "2.32"]],
    ["solve", ["cos(x)=0.3", "x", "1.266+2*k*pi, -1.266+2*k*pi"]],
    ["solve", ["x^2+y^2=25, x+y=7", "x, y", "x=3, y=4; x=4, y=3"]],
    ["solve", ["x+y=2, 2*x+2*y=4", "x, y", "x=t, y=2-t"]],
    ["solve", ["1.2*x+0.8*y=4, x-y=0.5", "x, y", "x=2.2, y=1.7"]],
    ["value", ["1000*1.05^10", "≈1629"]],
    ["value", ["25% * 80", "20"]],
  ];
  for (const [op, args] of yes) assert.equal((await casCheck(op, args)).ok, true, args.join(" | "));
  const notWrong = [
    ["equal", ["ln(a*b)", "ln(a)+ln(b)"]],
    ["equal", ["sqrt(a*b)", "sqrt(a)*sqrt(b)"]],
    ["value", ["1000*1.05^10", "1629"]],
    ["units", ["100*km/h", "28*m/s"]],
  ];
  for (const [op, args] of notWrong) assert.notEqual((await casCheck(op, args)).ok, false, args.join(" | "));
  const no = [
    ["solve", ["ln(x)+ln(x-2)=ln(8)", "x", "4, -2"]],
    ["solve", ["x^2=2", "x", "1.42, -1.414"]],
    ["solve", ["cos(x)=0.3", "x", "1.266+2*k*pi"]],
    ["solve", ["x+y=2, 2*x+2*y=4", "x, y", "x=1, y=1"]],
    ["solve", ["x^2+y^2=25, x+y=7", "x, y", "x=3, y=4; x=5, y=2"]],
    ["units", ["3000*J", "2*10^3*J"]],
    ["value", ["7/2", "4"]],
  ];
  for (const [op, args] of no) assert.equal((await casCheck(op, args)).ok, false, args.join(" | "));
  // zapis z znaki, ki niso ASCII (npr. široki podčrtaji), se ne razčleni
  assert.equal((await casCheck("value", ["\uff3f\uff3fimport\uff3f\uff3f", "1"])).ok, null);
});

test("blok RAČUN (s šumnikom) in blok v oznakah kode se ne pokažeta", () => {
  const t = "Rezultat je $4$.\n```\n<<RAČUN\nvrednost: 2+2 | 4\n>>\n```" + META;
  assert.equal(stripMeta(t), "Rezultat je $4$.");
  for (const n of [1, 3, 8]) {
    const f = createStreamFilter();
    let shown = "";
    for (let i = 0; i < t.length; i += n) shown += f.push(t.slice(i, i + n));
    shown += f.end().rest;
    assert.equal(shown.trim(), "Rezultat je $4$.", `kos ${n}`);
  }
  assert.equal(parseClaims(t).length, 1);
});

cas("vzporedni klici čakajo v vrsti (rok teče šele ob pošiljanju)", async () => {
  const rs = await Promise.all(Array.from({ length: 30 }, (_, i) => casCheck("equal", [`(a+${i})^2`, `a^2+${2 * i}*a+${i * i}`])));
  assert.equal(rs.filter((r) => r.ok === true).length, 30);
});

// Celoten krog v klepetu: inštruktor napiše napačno trditev v skrit blok → en »Popravek:«, odgovor se ne shrani za druge.
cas("klepet: napačna trditev v bloku RACUN sproži en popravek; blok ni viden", async () => {
  const store = openDb(":memory:");
  const calls = [];
  const answer = "Enačbo razstaviva: $(x-2)(x-3)=0$, zato je $x = 2$." + "\n<<RACUN\nresi: x^2-5*x+6=0 | x | 2\n>>" + META;
  const streamFn = async ({ system, mode, onText, messages }) => {
    const isFix = typeof system === "string" && system.startsWith("You fix the mistakes");
    calls.push({ isFix, messages });
    const text = isFix ? "Popravek: rešitvi sta $x = 2$ in $x = 3$." : answer;
    if (!isFix) onText(text);
    return { content: [{ type: "text", text }], text, stopReason: "end_turn", model: modeParams(mode).model, usage: { input_tokens: 100, output_tokens: 20 } };
  };
  const server = createApp(store, { streamFn, reviewCreateFn: async (p) => ({ content: [{ type: "text", text: "OK" }], stop_reason: "end_turn", model: p.model, usage: { input_tokens: 10, output_tokens: 1 } }) }).listen(0);
  try {
    const base = `http://127.0.0.1:${server.address().port}`;
    const post = (p, b) => fetch(base + p, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(b) });
    const s = await (await post("/api/students", { name: "Ana", settings: {} })).json();
    const c = await (await post(`/api/students/${s.id}/conversations`, {})).json();
    const sse = await (await post(`/api/conversations/${c.id}/messages`, { text: "Pomagaj mi z nalogo iz zvezka, prosim." })).text();
    assert.doesNotMatch(sse, /RACUN|resi:/, "blok ni pretočen učencu");
    assert.equal(calls.filter((x) => x.isFix).length, 1, "en popravek");
    assert.match(calls.find((x) => x.isFix).messages[0].content[0].text, /manjka rešitev 3/);
    assert.match(sse, /Popravek:/);
    const a = store.listMessages(c.id).at(-1);
    assert.doesNotMatch(a.display_text, /RACUN/);
    const stats = JSON.parse(store.db.prepare("SELECT value FROM kv WHERE key = ?").get(STATS_KV).value);
    const day = Object.values(stats)[0];
    assert.equal(day.z_blokom, 1);
    assert.equal(day.napake, 1);
  } finally {
    server.close();
  }
});

test("parseClaims: odgovor inštruktorja do MAX_CLAIMS, lekcija (max = Infinity) vse trditve", () => {
  const lines = Array.from({ length: MAX_CLAIMS + 5 }, () => `kemija: H2 + Cl2 -> 2 HCl`).join("\n");
  const text = `<<RACUN\n${lines}\n>>`;
  assert.equal(parseClaims(text).length, MAX_CLAIMS);
  assert.equal(parseClaims(text, Infinity).length, MAX_CLAIMS + 5);
});

// AUDIT-064: rešitev iz bloka RACUN se mora ujemati z vrednostjo neznanke v vidnem besedilu.
test("AUDIT-064: vidna »x = 5« ob bloku »| x | 4« je napaka; brez navedene vrednosti in ob ujemanju ne", async () => {
  const { visibleIssue } = await import("../../server/racun.js");
  const R = String.raw;
  const block = (b) => `\n<<RACUN\n${b}\n>>`;
  const cases = [
    [R`Torej $x = 5$.` + block("resi: 2*x+3=11 | x | 4"), true],
    [R`$x_1 = 2$, $x_2 = 4$` + block("resi: x^2-5*x+6=0 | x | 2, 3"), true], // ostanek AUDIT-064: oštevilčena korena, drugi je napačen (prej: ena vrednost se ujema → brez sodbe)
    [R`Torej $x = 4$.` + block("resi: 2*x+3=11 | x | 4"), false],
    ["Kaj narediš najprej?" + block("resi: 2*x+3=11 | x | 4"), false], // način A: rezultat ni naveden
    [R`Rešitvi sta $x_1 = 2$ in $x_2 = 3$.` + block("resi: x^2-5*x+6=0 | x | 2, 3"), false],
    [R`$x = \frac{8}{2} = 4$` + block("resi: 2*x=8 | x | 4"), false],
    [R`$x = 0{,}5$` + block("resi: 2*x=1 | x | 1/2"), false],
    [R`$x = \pm 2$` + block("resi: x^2=4 | x | -2, 2"), false],
  ];
  for (const [t, bad] of cases) assert.equal(!!visibleIssue(t, parseClaims(t)), bad, t);
});

test("AUDIT-064 (pregled): zaokrožene vrednosti in zapis števil kot v kalkulatorjih", async () => {
  const { visibleIssue } = await import("../../server/racun.js");
  const R = String.raw;
  const block = (b) => `\n<<RACUN\n${b}\n>>`;
  for (const t of [R`$x = 1{,}41$ (zaokroženo)` + block("resi: x^2=2 | x | sqrt(2)"), R`$x = 0{,}33$` + block("resi: 3*x=1 | x | 1/3"), R`$x = 2,5$` + block("resi: 2*x=5 | x | 5/2"), R`$x = 1\,000$` + block("resi: log10(x)=3 | x | 1000"), R`$x = 1.000$` + block("resi: log10(x)=3 | x | 1000"), R`$x = 7{,}39$` + block("resi: ln(x)=2 | x | exp(2)")]) {
    assert.equal(visibleIssue(t, parseClaims(t)), null, t);
  }
  assert.ok(visibleIssue(R`$x = 1{,}5$` + block("resi: x^2=2 | x | sqrt(2)"), parseClaims(R`$x = 1{,}5$` + block("resi: x^2=2 | x | sqrt(2)"))));
});

// Pregled prevzema (ugotovitev 4): vidno besedilo ob bloku RACUN po istih pravilih kot končne vrednosti v live-check.js;
// napaka je le končna navedena vrednost, ki ni enaka nobeni rešitvi iz blokov.
test("pregled prevzema: pogoj, poskus, učenčev zapis, ≐ in izbran koren niso napaka", async () => {
  const { visibleIssue } = await import("../../server/racun.js");
  const R = String.raw;
  const block = (b) => `\n<<RACUN\n${b}\n>>`;
  const none = [
    R`Za $x = 0$ je leva stran $3$. Kaj moraš narediti, da dobiš 11?` + block("resi: 2*x+3=11 | x | 4"),
    R`Vstavimo $x = 1$: $1 - 5 + 6 = 2 \neq 0$. Rešitvi sta $2$ in $3$.` + block("resi: x^2-5*x+6=0 | x | 2, 3"),
    R`Preizkus: pri $x = 1$ je leva stran 5, kar ni 11.` + block("resi: 2*x+3=11 | x | 4"),
    R`Ti si napisal $x = 5$. Kaj dobiš, če vstaviš?` + block("resi: 2*x+3=11 | x | 4"),
    R`Najprej poglej graf: presečišče z osjo $y$ je pri $x = 0$.` + block("resi: 2*x+3=11 | x | 4"),
    R`$x = \frac{1}{3} \doteq 0,33$` + block("resi: 3*x=1 | x | 1/3"),
    R`$x = \sqrt{2} \doteq 1{,}41$` + block("resi: x^2=2 | x | -sqrt(2), sqrt(2)"),
    R`Telo pade na tla po $t = 2$ s.` + block("resi: 5*t^2=20 | t | -2, 2"),
    R`Pozitivna rešitev je $x = 4$ (dolžina ne more biti negativna).` + block("resi: x^2=16 | x | -4, 4"),
    R`Na začetku je $x = 0$, nato dobimo rešitev $x = 4$.` + block("resi: 2*x+3=11 | x | 4"),
    R`Prva: $x = 4$. Druga: $x = 2$.` + block("resi: 3*x-2=10 | x | 4\nresi: x+1=3 | x | 2"),
  ];
  for (const t of none) assert.equal(visibleIssue(t, parseClaims(t)), null, t);
  for (const t of [R`Torej $x = 5$.` + block("resi: 2*x+3=11 | x | 4"), R`Rešitev je $t = 3$.` + block("resi: 5*t^2=20 | t | -2, 2"), R`Vstavimo $x = 1$: leva stran je 5. Rešitev je $x = 5$.` + block("resi: 2*x+3=11 | x | 4")]) {
    assert.ok(visibleIssue(t, parseClaims(t)), t);
  }
});

// Pregled prevzema 2 (AUDIT-064): premica, os ali asimptota ni rešitev; brez potrditve SymPy ni primerjave vidnega besedila.
test("pregled prevzema 2 (AUDIT-064): asimptota in os simetrije, le potrjeni bloki", async () => {
  const { visibleIssue, checkAnswerClaims } = await import("../../server/racun.js");
  const R = String.raw;
  const block = (b) => `\n<<RACUN\n${b}\n>>`;
  for (const t of [R`Ničla: $x = -1$. Navpična asimptota: $x = 1$, vodoravna: $y = 1$.` + block("resi: (x+1)/(x-1)=0 | x | -1"), R`Os simetrije je premica $x = 2$, ničli sta $x_1 = 1$ in $x_2 = 3$.` + block("resi: x^2-4*x+3=0 | x | 1, 3"), R`Pol funkcije je pri $x = 1$, ničla je $x = -1$.` + block("resi: (x+1)/(x-1)=0 | x | -1")]) {
    assert.equal(visibleIssue(t, parseClaims(t)), null, t);
  }
  const wrong = R`Ničla je $x = 1$.` + block("resi: (x+1)/(x-1)=0 | x | -1");
  assert.ok(visibleIssue(wrong, parseClaims(wrong)), "napačna ničla ostane ujeta");
  // nepotrjen ali napačen blok: brez »the answer text states …« (s SymPy ga ujame preverba bloka sama)
  for (const t of [R`$2x = 8$, torej $x = 4$.` + block("resi: 2*x+3=11 | x | 5"), R`Rešitvi sta $x_1 = 2$ in $x_2 = 3$.` + block("resi: x^2-5*x+6=0 | x | 2")]) {
    const r = await checkAnswerClaims(t);
    assert.doesNotMatch(r.issue || "", /answer text states/, t);
  }
});

// Pregled prevzema 3 (26. 11.): vaja, izločena vrednost, teme in druge vrednosti v razlagi niso navedena rešitev.
test("pregled prevzema 3 (AUDIT-064): vaja, izločena vrednost, teme in ničle druge funkcije niso napaka", async () => {
  const { visibleIssue } = await import("../../server/racun.js");
  const R = String.raw;
  const c = (...args) => [{ op: "solve", args }];
  const A = c("2*x+3=11", "x", "4");
  const Q = c("x^2-5*x+6=0", "x", "2, 3");
  const F = c("1/(x-1)=2", "x", "3/2");
  const none = [
    [c("2*x-6=0", "x", "3"), R`Rešitev je $x = 3$. Ničli parabole pa sta $x = 0$ in $x = 6$.`],
    [A, "Rešitev je $x = 4$.\n\n" + R`Za vajo: reši $3x = 15$. Rešitev: $x = 5$.`],
    [A, "Rešitev je $x = 4$.\n\n" + R`**Vaja:** reši $3x = 15$ → $x = 5$`],
    [A, "Rešitev je $x = 4$.\n\n" + R`Podobna naloga: $3x + 1 = 10$ ima rešitev $x = 3$.`],
    [A, R`Rešitev je $x = 4$. Na intervalu od $x = 0$ do $x = 10$ je to edina.`],
    [F, R`Izločimo $x = 1$. Rešitev je $x = 3/2$.`],
    [F, R`Vrednost $x = 1$ ni dovoljena. Torej $x = \frac{3}{2}$.`],
    [F, R`Ne sme biti $x = 1$. Rešitev: $x = 1{,}5$.`],
    [Q, R`Rešitvi sta $x_1 = 2$, $x_2 = 3$. Teme je v $x = 2{,}5$.`],
    [Q, "$x_1 = 2$, $x_2 = 3$\n" + R`Sredina: $x = 2{,}5$.`],
  ];
  for (const [cl, t] of none) assert.equal(visibleIssue(t, cl), null, t);
  for (const [cl, t] of [[A, R`Rešitev je $x = 5$.`], [A, R`$x = 5$`], [Q, R`Rešitvi sta $x_1 = 4$ in $x_2 = 5$.`]]) assert.ok(visibleIssue(t, cl), t);
});

// Pregled prevzema 4 (26. 11.): pravilna vrednost kjerkoli v besedilu in naloga za vajo ali zgled druge naloge.
test("pregled prevzema 4 (AUDIT-064): pravilna vrednost v preskočeni vrstici, druga naloga in »Zdaj ti« niso napaka", async () => {
  const { visibleIssue } = await import("../../server/racun.js");
  const R = String.raw;
  const A = [{ op: "solve", args: ["2*x+3=11", "x", "4"] }];
  const L = [{ op: "solve", args: ["2*x-6=0", "x", "3"] }];
  const none = [
    [L, R`Rešitev enačbe $f'(x) = 0$: $x = 3$.` + "\n" + R`Ničla funkcije, ki ni v izhodišču, je $x = 6$.`],
    [A, R`**Zdaj ti:** $3x + 1 = 16$` + "\n\n$x = 5$"],
    [A, R`Podobna naloga: reši $3x + 1 = 16$.` + "\n$x = 5$"],
    [A, R`Naloga 2: $3x = 15$` + "\n$x = 5$"],
    [A, R`Druga naloga: rešitev je $x = 5$.`],
  ];
  for (const [cl, t] of none) assert.equal(visibleIssue(t, cl), null, t);
  assert.ok(visibleIssue(R`Rešitev je $x = 5$.`, A));
  // Hitrost branja vrednosti, najkrajši od treh poskusov po ogrevanju, z različnimi vrednostmi (»$x = 0$, $x = 1$, …«):
  // razmerje 8000 : 1000 ujame rast hitrejšo od linearne (linearno ≈ 5–8, kvadratno ≈ 60), meja 500 ms za 8000 vrednosti
  // pa več kot ~12-krat počasnejše branje (lokalno ~40 ms, pri 8 hkratnih zagonih do ~105 ms; ostrejša meja bi bila v CI
  // spet nestabilna, 6-krat počasnejše branje ~220 ms ostane neopaženo). Prej en hladen poskus z mejo
  // 200 ms: v CI z 8 vzporednimi deli je občasno padel (ponovitev na #1250–#1252, 1. 12. 2026).
  const time = (n) => {
    const t = Array.from({ length: n }, (_, i) => `$x = ${i % 97}$, `).join("");
    return Math.min(...[0, 1, 2].map(() => {
      const s = performance.now();
      visibleIssue(t, A);
      return performance.now() - s;
    }));
  };
  time(1000);
  const [small, big] = [time(1000), time(8000)];
  assert.ok(big / Math.max(small, 1) < 25, `8000 vrednosti ${big.toFixed(0)} ms, 1000 vrednosti ${small.toFixed(0)} ms`);
  assert.ok(big < 500, `8000 vrednosti ${big.toFixed(0)} ms`);
});

// Pregled prevzema 6 (AUDIT-064): zapisi, ki jih branje vrednosti ne razume zanesljivo, in logaritemske enačbe brez sodbe.
test("pregled prevzema 6 (AUDIT-064): \\frac12, periodični zapis, mešani ulomek, kot, enota in log brez sodbe", async () => {
  const { visibleIssue } = await import("../../server/racun.js");
  const R = String.raw;
  const block = (b) => `\n<<RACUN\n${b}\n>>`;
  const none = [
    R`Rešitev: $x = \frac12$` + block("resi: 2*x=1 | x | 1/2"),
    R`Rešitev: $x = 0{,}\overline{6}$` + block("resi: 3*x=2 | x | 2/3"),
    R`Rešitev: $x = 0{,}(6)$` + block("resi: 3*x=2 | x | 2/3"),
    R`Rešitev: $x = 0{,}66\ldots$` + block("resi: 3*x=2 | x | 2/3"),
    R`Rešitev: $x = 1\tfrac12$` + block("resi: 2*x=3 | x | 3/2"),
    R`Rešitev: $x = 30°$` + block("resi: 2*x=60 | x | 30"),
    R`Rešitev: $x = 30^\circ$` + block("resi: 2*x=60 | x | 30"),
    R`Rešitev: $x = 5$ cm` + block("resi: 2*x=10 | x | 5"),
    R`Rešitev: $x = 5\,\text{cm}$` + block("resi: 2*x=10 | x | 5"),
    R`Rešitev: $x = 3$` + block("resi: log(x, 2)=2 | x | 4"),
    R`Rešitev: $x = 3$` + block("resi: ln(x)=1 | x | E"),
  ];
  for (const t of none) assert.equal(visibleIssue(t, parseClaims(t)), null, t);
  for (const t of [R`Rešitev: $x = 3$.` + block("resi: 2*x=10 | x | 5"), R`**Rešitev:** $x = 3$` + block("resi: 2*x=10 | x | 5")]) assert.ok(visibleIssue(t, parseClaims(t)), t);
});

// AUDIT-064 (ostanek): oštevilčena korena v besedilu proti bloku RACUN z drugačnimi koreni, tudi ko je en koren pravilen.
test("AUDIT-064: navedena korena x₁, x₂ se ne ujemata z blokom RACUN", async () => {
  const { visibleIssue } = await import("../../server/racun.js");
  const R = String.raw;
  const Q = [{ op: "solve", args: ["x^2-5*x+6=0", "x", "2, 3"] }];
  const Q2 = [{ op: "solve", args: ["x^2-5*x+6=0", "x", "2"] }, { op: "solve", args: ["x^2-5*x+6=0", "x", "3"] }];
  const issue = [
    [Q, R`Rešitvi sta $x_1 = 2$ in $x_2 = 4$.`],
    [Q, R`$x_1 = 2$, $x_2 = 4$`],
    [Q2, R`Rešitvi sta $x_1 = 4$ in $x_2 = 2$.`],
    [Q, R`Rešitvi sta $x_{1,2} = 1, 6$.`],
    [Q, R`Rešitvi sta $x_{1,2} = 2, 4$.`],
    [Q, R`Rešitvi sta $x_1 = 2$ in $x_2 = 2$.`],
    [Q, R`Teme je pri $x_0 = 2{,}5$, rešitvi sta $x_1 = 2$ in $x_2 = 4$.`],
  ];
  for (const [cl, t] of issue) assert.ok(visibleIssue(t, cl), t);
  const none = [
    [Q, R`Rešitvi sta $x_1 = 2$ in $x_2 = 3$.`],
    [Q, R`Rešitvi sta $x_1 = 3$ in $x_2 = 2$.`],
    [Q, R`Rešitvi sta $x_{1,2} = 3, 2$.`],
    [Q, R`Rešitvi sta $x_1 = 2$, $x_2 = 3$.` + "\n" + R`**Zdaj ti:** $x^2 - 7x + 12 = 0$, $x_1 = 3$, $x_2 = 4$`],
    [Q, R`Rešitev je $x = 2$.`], // en sam koren ni oštevilčen: brez sodbe (kot prej)
    [Q, R`Prva ničla je $x_1 = 2$, teme je pri $x_0 = 2{,}5$.`], // x₀ ni koren
  ];
  for (const [cl, t] of none) assert.equal(visibleIssue(t, cl), null, t);
});
