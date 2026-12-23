// Most SymPy ↔ matematično jedro mature (server/preverjanje/jedro-vr.js), j 9. 12. 2026.
// Brez SymPy: worker je ponarejen, jedro je pravo. Načelo: nikoli lažna potrditev; neskladje = brez sodbe.
import { test } from "node:test";
import assert from "node:assert/strict";
import { sodbaJedra, intervaliOdgovora, relacijaNaloge, zJedrom, jedroVrOn, LEAN_PODLAGA } from "../../server/preverjanje/jedro-vr.js";

const izid = async (naloga, claim, obm = "") => (await sodbaJedra(naloga, claim, "x", obm))?.izid ?? null;

test("jedro presodi končne odgovore v rešeni obliki", async () => {
  const P = [
    ["x^2 - 5x + 6 = 0", "x = 2 ali x = 3", "enako"],
    ["x^2 - 5x + 6 = 0", "x = 3", "manjka"],
    ["x^2 = 5x", "x = 5", "manjka"],
    ["x^2 - 2 = 0", "x = sqrt(2) ali x = -sqrt(2)", "enako"],
    ["x^2 - 2 = 0", "x = √2 ali x = -√2", "enako"],
    ["x^2 - x - 6 < 0", "-2 < x < 3", "enako"],
    ["x^2 - x - 6 < 0", "x < -2 ali x > 3", "oboje"],
    ["-3x + 2 >= 11", "x <= -3", "enako"],
    ["-3x + 2 >= 11", "x >= -3", "oboje"],
    ["-3x + 2 >= 11", "-3 >= x", "enako"],
    ["(x - 1)/(x + 2) <= 0", "-2 < x <= 1", "enako"],
    ["(x - 1)/(x + 2) <= 0", "-2 <= x <= 1", "odvec"],
    ["sqrt(x + 3) = x - 3", "x = 6", "enako"],
    ["sqrt(x + 3) = x - 3", "x = 6 ali x = 1", "odvec"],
    ["2^(x+1) = 8", "x = 2", "enako"],
    ["2^(x+1) = 8", "x = 3", "oboje"],
    ["sin(x) = 1/2", "x = pi/6 ali x = 5pi/6", "enako", "[0, 2pi)"],
    ["sin(x) = 1/2", "x = pi/6", "manjka", "[0, 2pi)"],
    ["tan(x) = sqrt(3)", "x = pi/3 + k*pi", "enako"],
    ["tan(x) = sqrt(3)", "x = pi/3 + 2k*pi", "manjka"],
    ["cos(2x) = -1/2", "x = pi/3 + k*pi ali x = -pi/3 + k*pi", "enako"],
    ["cos(2x) = -1/2", "x = pi/3 + kπ", "manjka"],
    ["sin(x) = 0", "x = kπ", "enako"],
    ["sin(x) = 0", "x = 2kπ", "manjka"],
    // točna celična razdelitev (jedro/resi.js): absolutna vrednost, vsote logaritmov, višje stopnje, skupna osnova
    ["Abs(2x - 1) = 5", "x = 3 ali x = -2", "enako"],
    ["Abs(2x - 1) = 5", "x = 3", "manjka"],
    ["Abs(x - 1) = 2x + 4", "x = -1", "enako"],
    ["Abs(x - 1) = 2x + 4", "x = -5 ali x = -1", "odvec"],
    ["Abs(x - 3) >= 2", "x <= 1 ali x >= 5", "enako"],
    ["Abs(x - 3) < 2", "1 <= x < 5", "odvec"],
    ["x^3 - 4x = 0", "x = 0 ali x = 2 ali x = -2", "enako"],
    ["x^3 - 4x = 0", "x = 2 ali x = -2", "manjka"],
    ["x^4 - 5x^2 + 4 = 0", "x = 1 ali x = -1 ali x = 2 ali x = -2", "enako"],
    ["lg(x) + lg(x - 3) = 1", "x = 5", "enako"],
    ["lg(x) + lg(x - 3) = 1", "x = 5 ali x = -2", "odvec"],
    ["log_2(x+3) - log_2(x-1) = 2", "x = 7/3", "enako"],
    ["2 ln(x) = ln(x + 6)", "x = 3", "enako"],
    ["lg(x^2) = 2", "x = 10", "manjka"],
    ["lg(x - 1) < 1", "1 < x < 11", "enako"],
    ["x/(x-2) - 1/(x+2) = 8/(x^2 - 4)", "x = -3", "enako"],
    ["2/(x - 1) - 1/(x + 1) = 4/(x^2 - 1)", "x = 1", "odvec"],
    ["(x^2 - 1)/(x - 1) = 0", "x = -1 ali x = 1", "odvec"],
    ["sqrt(x+5) + x = 7", "x = 4", "enako"],
    ["sqrt(2x+1) = sqrt(x+4)", "x = 3", "enako"],
    ["sqrt(x) < 2", "x < 4", "odvec"],
    ["9^x = 27", "x = 3/2", "enako"],
    ["9^x = 27", "x = 3", "oboje"],
    ["2^(x^2 - 1) = 8", "x = 2 ali x = -2", "enako"],
    ["(1/2)^x > 4", "x < -2", "enako"],
  ];
  for (const [n, c, e, obm] of P) assert.equal(await izid(n, c, obm), e, `${n} | ${c}`);
});

test("dvoumen ali nepodprt zapis: jedro ne sodi", async () => {
  const P = [
    ["x/2x = 1", "x = 1"], // »x/2x« je dvoumen
    ["log(x, 2) = 3", "x = 8"], // vrstni red argumentov ni enoznačen
    ["2sin^2 x - 5 sin(x) + 2 = 0", "x = pi/6"],
    ["x^2 + y = 1", "x = 1"], // druga spremenljivka
    ["x^3 - 2 = 0", "x = 1"], // ostanek brez racionalnih ničel: točnih ničel ne znamo
    ["2^x = 3", "x = 1"], // 3 ni potenca 2
    ["sqrt(x) + sqrt(x + 1) = 3", "x = 16/9"], // dva korena v vsoti
    ["x^2 - 5x + 6 = 0", "x = 2, 3"], // seznam brez »ali«
    ["x^2 - 5x + 6 = 0", "x ≈ 2"],
    ["ln(x) = 1", "x = e"],
    ["x^2 - 4 = 0", "x = ±2"],
    ["sin(x) = 1/2", "x = pi/6 + 2kπ ali x = 5pi/6 + 2kπ", "[0, 2pi)"], // družina na intervalu
    ["sin(x) = 0.3", "x = 0.3047"], // vrednost ni posebna
    ["x^2 - 5x + 6 = 0", "x = 2 ali x = 3", "[0, 5]"], // algebrska naloga na intervalu
  ];
  for (const [n, c, obm] of P) assert.equal(await izid(n, c, obm), null, `${n} | ${c}`);
  assert.equal(relacijaNaloge("x/2x = 1", "x"), null);
  assert.equal(intervaliOdgovora("x < 2 < 3", "x"), null);
  assert.equal(intervaliOdgovora("2 = x", "x"), null);
});

test("lastnost: kvadratne enačbe in neenačbe z znanimi ničlami (neodvisno od jedra)", async () => {
  let n = 0;
  for (const r1 of [-4, -1, 0, 2, 5])
    for (const r2 of [-3, 0, 1, 5])
      for (const k of [1, -2]) {
        if (r1 === r2) continue;
        // k(x - r1)(x - r2) = k x^2 - k(r1 + r2) x + k r1 r2
        const naloga = `${k}x^2 + ${-k * (r1 + r2)}x + ${k * r1 * r2} = 0`.replace(/\+ -/g, "- ");
        const [a, b] = [Math.min(r1, r2), Math.max(r1, r2)];
        assert.equal(await izid(naloga, `x = ${a} ali x = ${b}`), "enako", naloga);
        assert.equal(await izid(naloga, `x = ${b} ali x = ${a}`), "enako", naloga);
        assert.equal(await izid(naloga, `x = ${a}`), "manjka", naloga);
        assert.equal(await izid(naloga, `x = ${a} ali x = ${b} ali x = ${b + 7}`), "odvec", naloga);
        // znak k(x - a)(x - b) < 0: med ničlama, ko k > 0, zunaj, ko k < 0
        const neen = naloga.replace("= 0", "< 0");
        const med = `${a} < x < ${b}`;
        const zunaj = `x < ${a} ali x > ${b}`;
        assert.equal(await izid(neen, k > 0 ? med : zunaj), "enako", neen);
        assert.equal(await izid(neen, k > 0 ? zunaj : med), "oboje", neen);
        assert.equal(await izid(neen, k > 0 ? `${a} <= x <= ${b}` : `x <= ${a} ali x >= ${b}`), "odvec", neen);
        n += 7;
      }
  assert.ok(n >= 200);
});

// ponarejen worker: vrne vnaprej dani izid
const worker = (r) => async () => r;

test("stikalo izklopljeno: ovoj ne spremeni ničesar", async () => {
  const cas = worker({ ok: true, vrsta: "ekvivalenca", how: "symbolic" });
  assert.equal(zJedrom(cas, ""), cas);
  assert.equal(zJedrom(cas, "kaj"), cas);
  const old = process.env.EVKLID_JEDRO_VR;
  process.env.EVKLID_JEDRO_VR = "0";
  assert.equal(jedroVrOn(), false);
  delete process.env.EVKLID_JEDRO_VR;
  assert.equal(jedroVrOn(), true); // privzeto vklopljeno (j 22. 12. 2026)
  if (old !== undefined) process.env.EVKLID_JEDRO_VR = old;
});

test("strinjanje: sodba SymPy ostane, doda se jedro in Lean izreki", async () => {
  const r = await zJedrom(worker({ ok: true, vrsta: "ekvivalenca", how: "symbolic" }), "1")("korak", ["x^2 - 5x + 6 = 0", "x = 2 ali x = 3", "x", ""]);
  assert.equal(r.ok, true);
  assert.equal(r.jedro, "drzi");
  assert.deepEqual(r.lean, LEAN_PODLAGA.popolnost_racionalnih_intervalov_R);
  const z = await zJedrom(worker({ ok: false, vrsta: "izguba", how: "symbolic", why: "izgubljena rešitev x = 2" }), "1")("korak", ["x^2 - 5x + 6 = 0", "x = 3", "x", ""]);
  assert.equal(z.ok, false);
  assert.equal(z.vrsta, "izguba");
  assert.equal(z.jedro, "ne_drzi");
});

test("neskladje: brez sodbe v obeh smereh (lažna potrditev in lažna zavrnitev)", async () => {
  for (const nacin of ["1", "preveri"]) {
    const a = await zJedrom(worker({ ok: true, vrsta: "ekvivalenca", how: "symbolic" }), nacin)("korak", ["x^2 - 5x + 6 = 0", "x = 3", "x", ""]);
    assert.equal(a.ok, null);
    assert.equal(a.jedro, "neskladje");
    const b = await zJedrom(worker({ ok: false, vrsta: "napaka", how: "symbolic" }), nacin)("korak", ["x^2 - 5x + 6 = 0", "x = 2 ali x = 3", "x", ""]);
    assert.equal(b.ok, null);
    // izguba proti »odveč«: tudi neskladje
    const c = await zJedrom(worker({ ok: false, vrsta: "izguba", how: "symbolic" }), nacin)("korak", ["x^2 - 5x + 6 = 0", "x = 2 ali x = 3 ali x = 4", "x", ""]);
    assert.equal(c.ok, null);
  }
});

test("SymPy ne odloči: v načinu 1 odloči jedro, v načinu preveri ne", async () => {
  const nic = worker({ ok: null, why: "proračun časa" });
  const r = await zJedrom(nic, "1")("korak", ["tan(x) = sqrt(3)", "x = pi/3 + 2k*pi", "x", ""]);
  assert.equal(r.ok, false);
  assert.equal(r.vrsta, "izguba");
  assert.deepEqual(r.lean, LEAN_PODLAGA.trig_periodicno);
  const p = await zJedrom(nic, "1")("korak", ["x^2 - 5x + 6 = 0", "x = 2 ali x = 3", "x", ""]);
  assert.equal(p.ok, true);
  assert.equal(p.vrsta, "ekvivalenca");
  assert.equal((await zJedrom(nic, "preveri")("korak", ["x^2 - 5x + 6 = 0", "x = 2 ali x = 3", "x", ""])).ok, null);
  // zaokrožen decimalni odgovor: jedro ga ne zavrne samo
  assert.equal((await zJedrom(nic, "1")("korak", ["x^2 - 2 = 0", "x = 1.4142 ali x = -1.4142", "x", ""])).ok, null);
  // vmesni korak (ne rešena oblika): jedro ne sodi, izid SymPy ostane
  const k = await zJedrom(worker({ ok: true, vrsta: "posledica", how: "symbolic" }), "1")("korak", ["lg(x) + lg(x - 3) = 1", "x^2 - 3x = 10", "x", ""]);
  assert.equal(k.ok, true);
  assert.equal(k.jedro, undefined);
});

test("družina s k prek ukaza solve", async () => {
  const ok = await zJedrom(worker({ ok: true, how: "symbolic" }), "1")("solve", ["cos(2x) = -1/2", "x", "pi/3 + k*pi, -pi/3 + k*pi"]);
  assert.equal(ok.ok, true);
  assert.equal(ok.jedro, "drzi");
  const manjka = await zJedrom(worker({ ok: false, how: "symbolic", why: "manjka veja" }), "1")("solve", ["cos(2x) = -1/2", "x", "pi/3 + k*pi"]);
  assert.equal(manjka.jedro, "ne_drzi");
  const neskladje = await zJedrom(worker({ ok: true, how: "symbolic" }), "1")("solve", ["cos(2x) = -1/2", "x", "pi/3 + k*pi"]);
  assert.equal(neskladje.ok, null);
});

test("vsaka pot jedra ima Lean izreke, ki obstajajo v MaturaVR.lean", async () => {
  const { readFileSync } = await import("node:fs");
  const lean = readFileSync(new URL("../../lean/Evklid/Jedro/MaturaVR.lean", import.meta.url), "utf8");
  for (const [pot, izreki] of Object.entries(LEAN_PODLAGA)) {
    assert.ok(izreki.length, pot);
    for (const i of izreki) assert.match(lean, new RegExp(`^theorem ${i}\\b`, "m"), `${pot}: ${i}`);
  }
});

test("SymPy zapisa ne razčleni: jedro ne odloči samo", async () => {
  const r = await zJedrom(worker({ ok: null, why: "SyntaxError: invalid syntax (<string>, line 1)" }), "1")("korak", ["x^2 - 5x + 6 = 0", "x = 2 ali x = 3", "x", ""]);
  assert.equal(r.ok, null);
  assert.equal(r.jedro, undefined);
});

test("SymPy namenoma ne sodi (zapis, območje, napaka): jedro ne odloči samo", async () => {
  for (const why of ["TypeError: unsupported operand", "korak z verigo relacij", "preverjevalnik ni na voljo", "lihi koren spremenljivke"]) {
    const r = await zJedrom(worker({ ok: null, why }), "1")("korak", ["x^2 - 5x + 6 = 0", "x = 2 ali x = 3", "x", ""]);
    assert.equal(r.ok, null, why);
  }
});

test("posledica (odveč pri vmesnem koraku) proti »enako«: neskladje", async () => {
  const r = await zJedrom(worker({ ok: true, vrsta: "posledica", how: "symbolic" }), "1")("korak", ["x^2 - 5x + 6 = 0", "x = 2 ali x = 3", "x", ""]);
  assert.equal(r.ok, null);
});

test("način preveri pri solve: neskladje brez sodbe, brez odločitve jedra", async () => {
  const a = await zJedrom(worker({ ok: true, how: "symbolic" }), "preveri")("solve", ["tan(x) = sqrt(3)", "x", "pi/3 + 2k*pi"]);
  assert.equal(a.ok, null);
  const b = await zJedrom(worker({ ok: null, why: "proračun časa" }), "preveri")("solve", ["tan(x) = sqrt(3)", "x", "pi/3 + 2k*pi"]);
  assert.equal(b.ok, null);
  assert.equal(b.jedro, undefined);
});

test("razlog jedra je berljiv (brez JSON), mešan izid pri družini ni »manjka«", async () => {
  const nic = worker({ ok: null, why: "proračun časa" });
  const r = await zJedrom(nic, "1")("korak", ["x^2 - 5x + 6 < 0", "x < 2", "x", ""]);
  assert.equal(r.why, "odveč: x ∈ (-∞, 2); izpuščeno: x ∈ (2, 3)");
  const s = await zJedrom(nic, "1")("korak", ["x^2 - 2 = 0", "x = sqrt(2)", "x", ""]);
  assert.equal(s.why, "manjka del rešitve: x = -√2");
  const t = await zJedrom(nic, "1")("korak", ["sin(x) = 1/2", "x = pi/6", "x", "[0, 2pi)"]);
  assert.equal(t.why, "manjka del rešitve: x = 5π/6");
  const f = await zJedrom(worker({ ok: null, why: "korak s parametrom ne znam preveriti" }), "1")("korak", ["sin(x) = 1/2", "x = pi/6 + 2k*pi", "x", ""]);
  assert.equal(f.why, "manjka del rešitve: x = 5π/6 (in vse vrednosti, ki se od nje razlikujejo za periodo)");
  const m = await zJedrom(nic, "1")("solve", ["sin(x) = 1/2", "x", "pi/6 + 2k*pi, 7pi/6 + 2k*pi"]);
  assert.equal(m.ok, false);
  assert.doesNotMatch(m.why, /manjka/);
  for (const v of [r, s, t, f, m]) assert.doesNotMatch(v.why, /[{}"]/);
});

test("od začetka do konca: sodbaCas z jedrom, ko SymPy ne utegne", async () => {
  const { sodbaCas } = await import("../../server/preverjanje/sodba-cas.js");
  const old = process.env.EVKLID_JEDRO_VR;
  const nic = async () => ({ ok: null, why: "proračun časa" });
  try {
    process.env.EVKLID_JEDRO_VR = "1";
    const prav = await sodbaCas("x = 2 ali x = 3", { naloga: "Reši enačbo x^2 - 5x + 6 = 0", cas: nic });
    const del = await sodbaCas("x = 3", { naloga: "Reši enačbo x^2 - 5x + 6 = 0", cas: nic });
    const nap = await sodbaCas("x = 2 ali x = 4", { naloga: "Reši enačbo x^2 - 5x + 6 = 0", cas: nic });
    process.env.EVKLID_JEDRO_VR = "";
    const brez = await sodbaCas("x = 2 ali x = 3", { naloga: "Reši enačbo x^2 - 5x + 6 = 0", cas: nic });
    // brez stikala SymPy ni odločil: ni sodbe; s stikalom odloči jedro (ali ne sodi), nikoli napačno
    assert.ok(!brez || brez.sodba === null || brez.sodba === undefined);
    assert.ok(!prav || prav.sodba === null || (!prav.wrong && !prav.partial), JSON.stringify(prav));
    assert.ok(!del || del.sodba === null || del.partial || del.wrong, JSON.stringify(del));
    assert.ok(!nap || nap.sodba === null || nap.wrong, JSON.stringify(nap));
  } finally {
    if (old === undefined) delete process.env.EVKLID_JEDRO_VR;
    else process.env.EVKLID_JEDRO_VR = old;
  }
});

test("točno jedro (jedro/resi.js) se ujema s SymPy solveset na 749 naključnih nalogah", async () => {
  const { readFileSync } = await import("node:fs");
  const { primerjaj } = await import("../../server/preverjanje/jedro/resi.js");
  const { primeri } = JSON.parse(readFileSync(new URL("../fixtures/preverjanje/jedro-resi-sympy.json", import.meta.url), "utf8"));
  let odlocenih = 0;
  for (const p of primeri) {
    const iv = intervaliOdgovora(p.claim, "x");
    if (!iv) continue;
    let r;
    try {
      r = primerjaj(p.naloga, iv, "x").izid;
    } catch {
      continue; // brez sodbe je dovoljeno
    }
    odlocenih++;
    assert.equal(r, p.e, `${p.naloga} | ${p.claim}`);
  }
  assert.ok(odlocenih >= 700, `odločenih ${odlocenih}`);
});

test("šolsko definicijsko območje: odstranljiva luknja in 2·ln(u) = ln(v)", async () => {
  assert.equal(await izid("(x - 5)(x + 1)/(x - 5) >= -3", "x >= -4"), "odvec"); // x = 5 ni v območju
  assert.equal(await izid("(x - 5)(x + 1)/(x - 5) >= -3", "-4 <= x < 5 ali x > 5"), "enako");
  assert.equal(await izid("2ln(3x + 2) = ln(2x + 5)", "x = -5/9 + sqrt(34)/9"), "enako");
  assert.equal(await izid("2ln(3x + 2) = ln(2x + 5)", "x = -5/9 + sqrt(34)/9 ali x = -5/9 - sqrt(34)/9"), "odvec");
});

test("dve poti jedra: neskladje = brez sodbe, strinjanje = poti 2 in združeni Lean izreki", async () => {
  const { zdruziPoti, stevecJedra } = await import("../../server/preverjanje/jedro-vr.js");
  const pred = stevecJedra.neskladijPoti;
  assert.equal(zdruziPoti({ izid: "enako", obseg: "popolnost_racionalnih_intervalov_R" }, { izid: "manjka", lean: ["fun_017"] }), null);
  assert.equal(stevecJedra.neskladijPoti, pred + 1);
  const z = zdruziPoti({ izid: "enako", obseg: "popolnost_korenskih_intervalov_R" }, { izid: "enako", lean: ["fun_017"] });
  assert.equal(z.poti, 2);
  assert.deepEqual(z.lean, [...LEAN_PODLAGA.popolnost_korenskih_intervalov_R, "fun_017"]);
  assert.equal(zdruziPoti(null, { izid: "enako", lean: [] }).poti, 1);
  assert.equal(zdruziPoti(null, null), null);
});

test("sam (ob časovni meji SymPy) jedro odloči le, ko se strinjata obe poti", async () => {
  const nic = worker({ ok: null, why: "proračun časa" });
  // lg-vsota zna le točna pot: ena pot ni dovolj
  assert.equal((await zJedrom(nic, "1")("korak", ["lg(x) + lg(x - 3) = 1", "x = 5", "x", ""])).ok, null);
  // kvadratno enačbo znata obe poti
  assert.equal((await zJedrom(nic, "1")("korak", ["x^2 - 5x + 6 = 0", "x = 2 ali x = 3", "x", ""])).ok, true);
});

test("omejitve: velike vhodne vrednosti hitro odpovejo (brez zastoja strežnika)", async () => {
  const { primerjaj } = await import("../../server/preverjanje/jedro/resi.js");
  const P = [
    ["1000000000000 lg(1) + lg(x) = 1", "x = 10"],
    ["100000000lg(2) + lg(x) = 0", "x = 1"],
    ["963761198400 x^4 + 963761198400 = 0", "x = 1"],
    ["735134400x^4 + x + 735134400 = 0", "x = 1"],
    ["lg(x^2 + 3215042x - 1) + lg(10336495061765 - 33232265756370284172x) - lg(10336495061765 - 33232265756370284172x) < 0", "-1607521 - sqrt(2584123765443) < x < -1607521 - 1136689sqrt(2)"],
  ];
  for (const [n, c] of P) {
    const t = performance.now();
    assert.throws(() => primerjaj(n, intervaliOdgovora(c, "x"), "x"), n);
    assert.ok(performance.now() - t < 500, n);
  }
  // 0^0 ni definirano tudi pri konstantni osnovi: enačba nima rešitev
  assert.equal(await izid("x + 0^0 = 1", "x = 0"), "odvec");
  // tudi v odgovoru 0^0 ni število: brez sodbe
  assert.equal(await sodbaJedra("x - 1 = 0", "x = 0^0", "x"), null);
  // velik korenski eksponent: takoj brez sodbe (pregled 4)
  for (const n of ["lg(x) = 1/1073741789", "lg(x) - 1/32771*1/32749 = 0"]) {
    const t = performance.now();
    assert.equal((await sodbaJedra(n, "x = 10", "x"))?.izid ?? null, null, n);
    assert.ok(performance.now() - t < 100, n);
  }
});

test("eksponentne enačbe in neenačbe z zamenjavo t = g^x", async () => {
  const P = [
    ["4^x - 3*2^x + 2 = 0", "x = 0 ali x = 1", "enako"],
    ["4^x - 3*2^x + 2 = 0", "x = 1", "manjka"],
    ["4^x - 3*2^x + 2 < 0", "0 < x < 1", "enako"],
    ["2^x + 2^(-x) = 5/2", "x = -1 ali x = 1", "enako"],
    ["(1/2)^x - 2*(1/4)^x = 0", "x = 1", "enako"],
    ["4^x + 2^x + 1 = 0", "x = 1", "odvec"],
    ["1/(2^x - 1) > 0", "x > 0", "enako"],
    ["1/(2^x - 1) > 0", "x >= 0", "odvec"],
  ];
  for (const [n, c, e] of P) assert.equal(await izid(n, c), e, `${n} | ${c}`);
  // t = 3 da x = log_2 3: ni racionalen, zato brez sodbe
  assert.equal(await izid("4^x - 5*2^x + 6 = 0", "x = 1"), null);
});

test("dvojne neenačbe in sistemi: presek množic rešitev", async () => {
  const P = [
    ["-1 < 2x + 1 < 5", "-1 < x < 2", "enako"],
    ["-1 < 2x + 1 < 5", "-1 <= x < 2", "odvec"],
    ["x^2 - 4 < 0; x - 1 > 0", "1 < x < 2", "enako"],
    ["x^2 - 4 < 0 in x - 1 > 0", "-2 < x < 2", "odvec"],
    ["0 <= x^2 - 1 < 3", "-2 < x <= -1 ali 1 <= x < 2", "enako"],
    ["x^2 > 1; 1/(x-3) > 0", "x > 3", "enako"],
  ];
  for (const [n, c, e] of P) assert.equal(await izid(n, c), e, `${n} | ${c}`);
  const r = await sodbaJedra("-1 < 2x + 1 < 5", "-1 < x < 2", "x");
  assert.equal(r.obseg, "resi_sistem");
  assert.ok(r.lean.includes("alg_014"));
});

test("nabor SymPy: zamenjava, sistemi, dvojne neenačbe (0 napačnih, popačen odgovor nikoli »enako«)", async () => {
  const { readFileSync } = await import("node:fs");
  const { primerjaj } = await import("../../server/preverjanje/jedro/resi.js");
  const nabor = JSON.parse(readFileSync(new URL("../fixtures/preverjanje/jedro-sistemi-sympy.json", import.meta.url)));
  const popaci = (c) => (c.includes("<=") ? c.replace("<=", "<") : c.includes(">=") ? c.replace(">=", ">") : c.includes(" < ") ? c.replace(" < ", " <= ") : c.includes(" > ") ? c.replace(" > ", " >= ") : c.includes(" ali ") ? c.split(" ali ").slice(1).join(" ali ") : null);
  let odloceno = 0;
  for (const z of nabor.primeri) {
    const r = primerjaj(z.naloga, intervaliOdgovora(z.claim, "x"), "x");
    assert.equal(r.izid, z.e, `${z.naloga} | ${z.claim}`);
    odloceno++;
    const m = popaci(z.claim);
    if (m) assert.notEqual(primerjaj(z.naloga, intervaliOdgovora(m, "x"), "x").izid, "enako", `${z.naloga} | ${m}`);
  }
  assert.equal(odloceno, nabor.primeri.length);
});

test("sistemi linearnih enačb: točna Gaussova eliminacija", async () => {
  const { primerjajSistem } = await import("../../server/preverjanje/jedro/sistemi.js");
  const P = [
    ["2x + y = 5; x - y = 1", "x = 2, y = 1", "enako"],
    ["2x + y = 5 in x - y = 1", "(2, 1)", "enako"],
    ["2x + y = 5; x - y = 1", "x = 1, y = 3", "oboje"],
    ["x + y = 1; 2x + 2y = 3", "ni rešitve", "enako"],
    ["x + y = 1; 2x + 2y = 2", "x = 0, y = 1", "manjka"],
    ["x + y + z = 6; x - y = 0; x + z = 4", "x = 2, y = 2, z = 2", "enako"],
    ["x + y + z = 6; x - y = 0; 2x + z = 7", "x = 2, y = 2, z = 3", "odvec"],
    ["x + y + z = 6; x - y = 0; x + z = 4", "ni rešitve", "manjka"],
  ];
  for (const [n, c, e] of P) assert.equal(primerjajSistem(n, c).izid, e, `${n} | ${c}`);
  // nelinearen člen in nejasen odgovor: brez sodbe
  assert.throws(() => primerjajSistem("xy = 2; x + y = 3", "x = 1, y = 2"));
  assert.throws(() => primerjajSistem("2x + y = 5; x - y = 1", "x = 2"));
});

test("kompleksne rešitve polinomskih enačb (tudi bikvadratne)", async () => {
  const { primerjajKompleksno } = await import("../../server/preverjanje/jedro/kompleksne.js");
  const P = [
    ["x^2 + 2x + 5 = 0", "x = -1 ± 2i", "enako"],
    ["x^2 + 2x + 5 = 0", "x₁ = -1 + 2i, x₂ = -1 - 2i", "enako"],
    ["x^2 + 2x + 5 = 0", "x = -1 + 2i", "manjka"],
    ["x^3 - 1 = 0", "x = 1 ali x = -1/2 ± (√3/2)i", "enako"],
    ["x^3 - 1 = 0", "x = 1", "manjka"],
    ["x^4 + 5x^2 + 4 = 0", "x = ±i ali x = ±2i", "enako"],
    ["x^2 + 4 = 0", "x = 2 ali x = -2", "oboje"],
  ];
  for (const [n, c, e] of P) assert.equal(primerjajKompleksno(n, c).izid, e, `${n} | ${c}`);
  // gnezdeni koreni (x^4 + 5x^2 + 3): brez sodbe
  assert.throws(() => primerjajKompleksno("x^4 + 5x^2 + 3 = 0", "x = i"));
});

test("linearne enačbe s parametrom: splošna rešitev in izjeme", async () => {
  const { primerjajParameter } = await import("../../server/preverjanje/jedro/parameter.js");
  const P = [
    ["ax = 3 + 2x", "za a ≠ 2: x = 3/(a - 2); za a = 2 ni rešitve", "enako"],
    ["ax = 3 + 2x", "x = 3/(a - 2)", "manjka"],
    ["ax = 3 + 2x", "x = 3/(a + 2); za a = 2 ni rešitve", "oboje"],
    ["(a - 1)x = a^2 - 1", "za a ≠ 1: x = a + 1; za a = 1 vsak x", "enako"],
    ["(a - 1)x = a^2 - 1", "za a ≠ 1: x = a + 1; za a = 1 ni rešitve", "oboje"],
    ["(a^2 - 4)x = a - 2", "x = 1/(a + 2); za a = 2 vsak x; za a = -2 ni rešitve", "enako"],
    ["x/a = 2", "za a ≠ 0: x = 2a; za a = 0 enačba ni definirana", "enako"],
    // 0/a ni enako 0 pri a = 0
    ["(a - 1)x = 0", "x = 0/a; za a = 1 vsak x", "oboje"],
  ];
  for (const [n, c, e] of P) assert.equal(primerjajParameter(n, c).izid, e, `${n} | ${c}`);
});

test("točne vrednosti: kombinatorika, verjetnost, koreni in π", async () => {
  const { primerjajVrednost } = await import("../../server/preverjanje/jedro/vrednosti.js");
  const P = [
    ["C(10,3)", "120", "enako"],
    ["C(10, 3)", "100", "napaka"],
    ["10!/(3!*7!)", "120", "enako"],
    ["V(5,2)", "20", "enako"],
    ["C(5,2)/C(10,2)", "2/9", "enako"],
    ["C(10, 3)*0,5^10", "15/128", "enako"],
    ["4/3*π*3^3", "36π", "enako"],
    ["√2*√6", "2√3", "enako"],
    ["1/√2", "√2/2", "enako"],
    ["0,5*0,5", "0,25", "enako"],
  ];
  for (const [a, b, e] of P) assert.equal(primerjajVrednost(a, b).izid, e, `${a} = ${b}`);
  // zaokrožen decimalni odgovor ni »napaka«: brez sodbe
  assert.throws(() => primerjajVrednost("1/3", "0,33"));
});

test("koordinate in vektorji iz besedila naloge", async () => {
  const { primerjajGeometrijo } = await import("../../server/preverjanje/jedro/geometrija.js");
  const P = [
    ["Izračunaj razdaljo med točkama A(1, 2) in B(3, 5).", "√13", "enako"],
    ["Izračunaj razdaljo med točkama A(1, 2) in B(4, 6).", "25", "napaka"],
    ["Določi razpolovišče daljice AB, A(1, 2), B(4, 6).", "(2,5; 4)", "enako"],
    ["Izračunaj ploščino trikotnika ABC: A(0, 0), B(4, 0), C(0, 3).", "6", "enako"],
    ["Izračunaj smerni koeficient premice skozi A(1, 2) in B(3, 8).", "k = 3", "enako"],
    ["Določi koordinate vektorja AB, A(1, 2, 3), B(4, 0, 5).", "(3, -2, 2)", "enako"],
    ["Izračunaj dolžino vektorja a = (2, 3, 6).", "7", "enako"],
    ["Izračunaj skalarni produkt vektorjev a = (1, 2, 3) in b = (4, -5, 6).", "12", "enako"],
    ["Izračunaj kot med vektorjema a = (1, 0) in b = (1, 1).", "45°", "enako"],
    ["Izračunaj kot med vektorjema a = (1, 0) in b = (1, 1).", "60°", "napaka"],
  ];
  for (const [n, c, e] of P) assert.equal(primerjajGeometrijo(n, c).izid, e, `${n} | ${c}`);
  // »A(1,5, 2)« je dvoumen zapis: brez sodbe
  assert.throws(() => primerjajGeometrijo("Izračunaj razdaljo med točkama A(1,5, 2) in B(3, 5).", "5"));
});

test("liki in telesa: točne ploščine, površine in prostornine", async () => {
  const { primerjajTelo } = await import("../../server/preverjanje/jedro/telesa.js");
  const P = [
    ["Izračunaj prostornino krogle s polmerom r = 3 cm.", "36π cm³", "enako"],
    ["Izračunaj prostornino krogle s polmerom r = 3 cm.", "27π", "napaka"],
    ["Izračunaj površino valja z r = 2 in v = 5.", "28π", "enako"],
    ["Izračunaj ploščino kvadrata s stranico a = 4.", "16", "enako"],
    ["Izračunaj prostornino kvadra z robovi a = 2, b = 3 in c = 4.", "24 cm³", "enako"],
    ["Izračunaj obseg kroga s premerom d = 6.", "6π", "enako"],
  ];
  for (const [n, c, e] of P) assert.equal(primerjajTelo(n, c).izid, e, `${n} | ${c}`);
  assert.throws(() => primerjajTelo("Izračunaj prostornino krogle s polmerom r = 3 cm.", "113,1 cm³"));
});

test("zaporedja: členi, vsote, splošni člen (dokaz z dovolj točkami), vrsta", async () => {
  const { primerjajZaporedje } = await import("../../server/preverjanje/jedro/zaporedja.js");
  const P = [
    ["Aritmetično zaporedje ima a1 = 3 in d = 2. Izračunaj a10.", "21", "enako"],
    ["Aritmetično zaporedje ima a1 = 3 in d = 2. Izračunaj a10.", "a10 = 23", "napaka"],
    ["V aritmetičnem zaporedju je a3 = 7 in a7 = 15. Zapiši splošni člen.", "a_n = 2n + 1", "enako"],
    ["V aritmetičnem zaporedju je a3 = 7 in a7 = 15. Zapiši splošni člen.", "2n + 3", "napaka"],
    ["V aritmetičnem zaporedju je a3 = 7 in a7 = 15. Izračunaj vsoto prvih 10 členov.", "120", "enako"],
    ["Geometrijsko zaporedje: a1 = 3, q = 2. Zapiši splošni člen.", "3/2·2^n", "enako"],
    ["Geometrijsko zaporedje: a1 = 3, q = 2. Zapiši splošni člen.", "3·2^n", "napaka"],
    ["Geometrijsko zaporedje: a1 = 3, q = 2. Izračunaj vsoto prvih 5 členov.", "93", "enako"],
    ["V geometrijskem zaporedju je a2 = 6 in a5 = 48. Določi kvocient.", "q = 2", "enako"],
    ["Izračunaj vsoto geometrijske vrste z a1 = 4 in q = 1/2.", "8", "enako"],
    ["Izračunaj vsoto geometrijske vrste z a1 = 4 in q = 2.", "vsota ne obstaja", "enako"],
  ];
  for (const [n, c, e] of P) assert.equal(primerjajZaporedje(n, c).izid, e, `${n} | ${c}`);
  // q² = 4 ima dve rešitvi: brez sodbe
  assert.throws(() => primerjajZaporedje("V geometrijskem zaporedju je a2 = 6 in a4 = 24. Določi kvocient.", "q = 2"));
});

test("odvod, tangenta, stacionarne točke, integral racionalnih funkcij", async () => {
  const { primerjajAnalizo } = await import("../../server/preverjanje/jedro/analiza.js");
  const P = [
    ["Odvajaj f(x) = x^3 - 2x.", "f'(x) = 3x^2 - 2", "enako"],
    ["Odvajaj f(x) = x^3 - 2x.", "3x^2", "napaka"],
    ["Odvajaj f(x) = 0.5x^2.", "x", "enako"],
    ["Odvajaj f(x) = (x + 1)/(x - 1).", "-2/(x - 1)^2", "enako"],
    ["Zapiši enačbo tangente na graf f(x) = x^2 v točki x0 = 1.", "y = 2x - 1", "enako"],
    ["Zapiši enačbo tangente na graf f(x) = x^2 v točki x0 = 1.", "y = 2x + 1", "napaka"],
    ["Določi stacionarne točke funkcije f(x) = x^3 - 3x.", "x = 1 ali x = -1", "enako"],
    ["Določi stacionarne točke funkcije f(x) = x^3 - 3x.", "x = 1", "manjka"],
    ["Izračunaj ∫ (3x^2 + 2x) dx.", "x^3 + x^2 + C", "enako"],
    ["Izračunaj ∫ (x+1)(x-1) dx.", "x^3/3 - x + C", "enako"],
    ["Izračunaj ∫_0^2 x^2 dx.", "8/3", "enako"],
    ["Izračunaj ∫_0^2 x^2 dx.", "3", "napaka"],
  ];
  for (const [n, c, e] of P) assert.equal(primerjajAnalizo(n, c).izid, e, `${n} | ${c}`);
  assert.throws(() => primerjajAnalizo("Izračunaj ∫_0^2 x^2 dx.", "2,67"));
  assert.throws(() => primerjajAnalizo("Odvajaj f(x) = sin(x).", "cos(x)"));
});

test("stožnice: enakovredne enačbe krožnice, elipse in tangente", async () => {
  const { primerjajStoznico } = await import("../../server/preverjanje/jedro/stoznice.js");
  const P = [
    ["Zapiši enačbo krožnice s središčem S(1, -2) in polmerom r = 3.", "(x - 1)^2 + (y + 2)^2 = 9", "enako"],
    ["Zapiši enačbo krožnice s središčem S(1, -2) in polmerom r = 3.", "x^2 + y^2 - 2x + 4y - 4 = 0", "enako"],
    ["Zapiši enačbo krožnice s središčem S(1, -2) in polmerom r = 3.", "(x + 1)^2 + (y - 2)^2 = 9", "napaka"],
    ["Zapiši enačbo krožnice s središčem S(0, 0), ki gre skozi točko T(3, 4).", "x^2 + y^2 = 25", "enako"],
    ["Določi središče in polmer krožnice x^2 + y^2 - 4x + 6y - 3 = 0.", "S(2, -3), r = 4", "enako"],
    ["Določi središče in polmer krožnice x^2 + y^2 - 4x + 6y - 3 = 0.", "S(-2, 3), r = 4", "napaka"],
    ["Zapiši enačbo elipse s polosema a = 5 in b = 3.", "x^2/25 + y^2/9 = 1", "enako"],
    ["Zapiši enačbo tangente na krožnico s središčem S(0, 0) v točki T(3, 4).", "3x + 4y = 25", "enako"],
  ];
  for (const [n, c, e] of P) assert.equal(primerjajStoznico(n, c).izid, e, `${n} | ${c}`);
});

test("razvrsti: naloga gre k enemu delu jedra, dvoumne in posebne naloge ostanejo brez sodbe", async () => {
  const { sodbaBesedila, jedroBesediloOn, vecVprasanj } = await import("../../server/preverjanje/jedro/razvrsti.js");
  assert.equal(jedroBesediloOn(), process.env.EVKLID_JEDRO_BESEDILO !== "0");
  const P = [
    ["Zapiši enačbo krožnice s središčem S(1, -2) in polmerom r = 3.", "x^2 + y^2 - 2x + 4y - 4 = 0", "stoznice", "enako"],
    ["Odvajaj f(x) = x^3 - 2x.", "3x^2", "analiza", "napaka"],
    ["Aritmetično zaporedje ima a1 = 3 in d = 2. Izračunaj a10.", "21", "zaporedja", "enako"],
    ["Izračunaj razdaljo med točkama A(1, 2) in B(3, 5).", "√13", "geometrija", "enako"],
    ["Izračunaj prostornino krogle s polmerom r = 3 cm.", "36π cm³", "telesa", "enako"],
    ["ax = 3 + 2x", "za a ≠ 2: x = 3/(a - 2); za a = 2 ni rešitve", "parameter", "enako"],
    ["2x + y = 5; x - y = 1", "x = 1, y = 3", "sistemi", "oboje"],
    ["Reši enačbo x^2 + 2x + 5 = 0 v množici kompleksnih števil.", "x = -1 ± 2i", "kompleksne", "enako"],
    ["C(10,3)", "120", "vrednost", "enako"],
  ];
  for (const [n, o, del, izid] of P) {
    const r = sodbaBesedila(n, o);
    assert.ok(r, n);
    assert.equal(r.del, del, n);
    assert.equal(r.izid, izid, n);
    assert.ok(r.lean.length > 0, n);
  }
  // brez sodbe: več vprašanj, dokaz ali da/ne, zaokrožitev, del telesa, odvod v točki, ekstremi, drug zapis enot
  const BREZ = [
    ["Aritmetično zaporedje ima a1 = 3 in d = 2. Izračunaj a10. Nato še vsoto.", "21"],
    ["Geometrijsko zaporedje: a1 = 3, q = 2. Izračunaj a4 in vsoto prvih 4 členov.", "24"],
    ["Izračunaj razdaljo med točkama A(1, 2) in B(3, 5) ter razpolovišče.", "√13"],
    ["Izračunaj ∫_0^1 (x^2 + 1) dx in odvod f(x) = x.", "4/3"],
    ["Izračunaj prostornino polkrogle z r = 3.", "36π"],
    ["Izračunaj prostornino krogle z r = 3. Rezultat zaokroži na cela števila.", "113"],
    ["Izračunaj prostornino valja z r = 2 cm in v = 30 mm.", "120π"],
    ["Izračunaj prostornino krogle z r = 3 cm.", "36π dm³"],
    ["Določi odvod funkcije f(x) = x^2 v točki x = 3.", "6"],
    ["Določi ekstreme funkcije f(x) = x^3.", "x = 0"],
    ["Dokaži, da je C(4, 2) = 6.", "6"],
    ["Reši enačbo 2x + 3 = 7.", "x = 2"],
    ["", "1"],
  ];
  for (const [n, o] of BREZ) assert.equal(sodbaBesedila(n, o), null, n);
  assert.equal(vecVprasanj("Določi središče in polmer krožnice x^2 + y^2 = 4."), false);
  assert.equal(vecVprasanj("V geometrijskem zaporedju je a2 = 6 in a5 = 48. Določi kvocient."), false);
});

test("zaprti svet (pregled #1429): naloga, ki je jedro ne razume v celoti, ostane brez sodbe", async () => {
  const { sodbaBesedila } = await import("../../server/preverjanje/jedro/razvrsti.js");
  const { razumeNalogo } = await import("../../server/preverjanje/jedro/zaprto.js");
  // vsaka od teh je pred popravkom dobila napačno sodbo (večinoma lažno potrditev)
  const BREZ = [
    ["Izračunaj ploščino kvadrata s stranico a = 3√2 cm.", "9 cm²"],
    ["Izračunaj prostornino valja s polmerom r = 2 cm in višino v = 2r.", "8π cm³"],
    ["Zapiši enačbo krožnice s središčem S(1, -2) in polmerom r = 2√2.", "(x-1)^2+(y+2)^2=4"],
    ["Geometrijsko zaporedje: a1 = 3, q = 2√2. Izračunaj a3.", "12"],
    ["V aritmetičnem zaporedju je a1 + a5 = 20 in d = 3. Izračunaj a10.", "35"],
    ["Izračunaj dolžino vektorja a + b, če je a = (1, 2) in b = (3, -2).", "√5"],
    ["Izračunaj naklonski kot premice skozi točki A(0, 0) in B(1, 1).", "1"],
    ["Izračunaj drugi odvod funkcije f(x) = x^3 - 2x.", "3x^2 - 2"],
    ["Določi stacionarne točke funkcije f(x) = x^3 - 3x, ki ležijo na intervalu (0, 2).", "x = 1 ali x = -1"],
    ["Izračunaj ∫ 2x dx, če je F(1) = 3.", "x^2 + 5"],
    ["Izračunaj površino odprtega valja (brez pokrova) z r = 2 cm in v = 5 cm.", "28π cm²"],
    ["Izračunaj prostornino krogle s polmerom r = 3 cm. Kolikšna je masa, če je gostota 2 g/cm³?", "36π cm³"],
    ["Krožnica ima središče S(1, -2) in polmer r = 3. Zapiši enačbo premice skozi središče in izhodišče.", "(x-1)^2+(y+2)^2=9"],
    ["Izračunaj dolžino vektorja a = (3, 4) in vektorja b = (1, 0).", "5"],
    ["Zapiši enačbo tangente na krožnico s središčem S(0, 0) skozi točko T(5, 5).", "x + y = 10"],
    ["P(5,2)", "10"],
    // 2. pregled: vloga podatka iz besed, ne iz črke; drug predmet ali vprašanje v isti nalogi
    ["Zapiši enačbo krožnice s polmerom r = 3, ki gre skozi točko S(1, 2).", "(x-1)^2 + (y-2)^2 = 9"],
    ["Zapiši enačbo krožnice s središčem T(1, 2), ki gre skozi točko S(4, 6).", "(x-4)^2+(y-6)^2=25"],
    ["Zapiši enačbo krožnice s središčem S(1, 2) in polmerom r = 3 in elipse s polosema a = 5 in b = 3.", "(x-1)^2+(y-2)^2=9"],
    ["Določi polmer krožnice s središčem S(1, 2), ki gre skozi točko T(4, 6).", "(x-1)^2+(y-2)^2=25"],
    ["Zapiši enačbo krožnice s središčem S(1,5,2) in polmerom r = 3.", "(x-1)^2+(y-26/5)^2=9"],
    ["V geometrijskem zaporedju je kvocient q = 2 in a1 = 3. Določi a5.", "2"],
    ["V aritmetičnem zaporedju je a1 = 3, d = 2 in d = 5. Izračunaj a10.", "21"],
    ["Izračunaj prostornino valja s premerom r = 6 in višino v = 2.", "72π"],
    ["Odvajaj ∫ (x^2) dx.", "x^3/3"],
    ["Odvajaj f(x) = x^2, f(x) = x^3.", "2x"],
    ["Odvajaj funkcijo f(x) = x^3, x0 = 2.", "3x^2"],
    ["Določi razpolovišče daljice AB, A(1, 2), B(4, 4).", "(2,5,3)"],
    ["x^2 + 1 = 0", "x = ±i"],
    ["C(5,2)", "(((400!)^64)^64)^64"],
    ["√4!", "2"],
    // 3. pregled: število v obliki se bere v celoti, dolžine pozitivne, enota tudi s piko na koncu
    ["Zapiši enačbo krožnice s središčem S(1, 2) in polmerom 3 / 2.", "(x - 1)^2 + (y - 2)^2 = 9"],
    ["Zapiši enačbo tangente na krožnico s središčem S(0, 0) in polmerom 4 v točki T(3, 4).", "3x + 4y = 25"],
    ["Zapiši enačbo krožnice s središčem S(1, 2), ki gre skozi točko T(1, 2).", "(x - 1)^2 + (y - 2)^2 = 0"],
    ["Zapiši enačbo elipse s polosema a = 5 in b = 0.", "y^2 = 0"],
    ["Izračunaj vsoto geometrijske vrste z a1 = 0/7 in q = 3.", "ne obstaja"],
    ["V geometrijskem zaporedju je a0 = 3 in q = 2. Izračunaj vsoto prvih 3 členov.", "42"],
    ["Odvajaj funkcijo f(x) = x^1/2.", "1/2"],
    ["Odvajaj funkcijo f(x) = x^2.", "2x^2/x"],
    ["Izračunaj ploščino kroga s polmerom r = 3 m.", "9π cm²."],
    // 4. pregled: pika kot množenje, odvečen podatek, pokrajšana spremenljivka, konstanta, gnezdene potence
    ["Odvajaj f(x) = 2 . x^3", "0"],
    ["Odvajaj funkcijo f(x) = x^3 . 2", "3x^2"],
    ["Odvajaj f(x) = 1.000x^2", "2x"],
    ["Izračunaj ploščino kvadrata s stranicama a = 3 in b = 4", "9"],
    ["Izračunaj ploščino kvadrata s stranico a = 3 cm in d = 6 cm", "9 cm²"],
    ["Reši sistem: x + y + 0z = 3; x - y = 1", "x = 2, y = 1"],
    ["Določi stacionarne točke funkcije f(x) = 5", "x = 0"],
    ["Reši enačbo ax = ((((99999/77777)^12)^12)^12)^12", "x = 1/a"],
    // 5. pregled: dvoumni zapisi (»2^3x«, »9!« na koncu, prepisana naloga, vrstni red v paru, izrojen trikotnik)
    ["Odvajaj funkcijo f(x) = 2^3x", "8"],
    ["Reši sistem: 2^2x + y = 5; x - y = 0", "x = 1, y = 1"],
    ["Izračunaj ∫_0^3 2x dx", "9!"],
    ["Izračunaj razdaljo med točkama A(0, 0) in B(6, 0)", "3!"],
    ["C(10, 3)", "C(10, 3)"],
    ["2^3!", "64"],
    ["Reši sistem: x + y = 3; x - y = 1; c = 5", "(5, 2, 1)"],
    ["Izračunaj ploščino trikotnika ABC: A(0, 0), B(1, 1), C(2, 2)", "0"],
    // 6. pregled: »+-«, »√2i«, »2^-3π«, zaokroženi odgovori, nepoenostavljena vrednost
    ["Zapiši enačbo tangente na graf funkcije f(x) = x^2 v točki x0 = 1", "y = 2x +- 1"],
    ["Reši enačbo x^2 - 2x + 5 = 0 v ℂ", "x = 1 + - 2i"],
    ["Reši enačbo x^2 + 2 = 0 v ℂ", "x = ±√2i"],
    ["2^-3π", "π/8"],
    ["Reši sistem: 2x + y = 6; x - y = 1", "x = 2.33, y = 1.33"],
    ["Izračunaj prostornino krogle s polmerom r = 3 cm", "113 cm³"],
    ["1/2 + 1/3", "1/3 + 1/2"],
    ["C(10,3)", "720/6"],
    ["√16·2", "8"],
    ["Geometrijsko zaporedje ima a1 = 2 in q = -2. Zapiši splošni člen", "2·-2^(n-1)"],
    ["Izračunaj prostornino krogle s polmerom r = 3 cm.", "36π cm²"],
    // 7. pregled: »a^1/2«, nepoenostavljena vrednost, napačna oznaka v odgovoru
    ["√25", "25^1/2"],
    ["√10", "10^1/2"],
    ["Zapiši enačbo krožnice s središčem S(0, 0) in polmerom r = 2√2.", "x^2 + y^2 = 8^1/2"],
    ["Geometrijsko zaporedje ima a1 = 3 in q = 2. Zapiši splošni člen.", "a_n = 3·2^n/2"],
    ["√3/2 + 0", "2√3/4"],
    ["√12", "4√3/2"],
    ["2π", "π + π"],
    ["√8", "√2 + √2"],
    ["1", "√1"],
    ["2", "2/1"],
    ["V aritmetičnem zaporedju je a1 = 3 in d = 2. Izračunaj a10.", "a9 = 21"],
    ["Določi koordinate vektorja AB, A(1, 2, 3) in B(4, 0, 5).", "BA = (3, -2, 2)"],
    ["Izračunaj ploščino kvadrata s stranico a = 5.", "a = 25"],
    ["Določi razpolovišče daljice AB, A(1, 2), B(4, 6).", "A(2,5; 4)"],
    // »a/b·c«: (a/b)·c ali a/(b·c)? sodba le, če obe branji dasta isto
    ["Odvajaj funkcijo f(x) = 1/x.", "-1/x·x"],
    ["Odvajaj funkcijo f(x) = 1/(2x).", "-1/2·x^-2"],
    ["Izračunaj nedoločeni integral ∫ x^-3 dx.", "-1/2·x^2 + C"],
    ["Izračunaj prostornino krogle s polmerom r = 3 cm.", "4/3·π·27"],
    ["V geometrijskem zaporedju je a1 = 2 in q = 3. Zapiši splošni člen.", "2/3·3^n"],
    ["Izračunaj razdaljo med točkama A(0, 0) in B(1, 1).", "1/2·√8"],
    ["6/2·3", "9"],
    ["C(6,2)/C(4,2)·2", "5"],
    ["1/-2·x", "1"],
    // dvojni predznak v nalogi, klicaj na koncu, »+ 0«, nezapisana izključitev nedefinirane vrednosti
    ["3 - -2", "5"],
    ["Odvajaj funkcijo f(x) = x^2 - -x.", "2x + 1"],
    ["Izračunaj ploščino kroga s polmerom r = 2.", "4π!"],
    ["Reši enačbo x^2 + 9 = 0 v množici kompleksnih števil.", "x = ±3i!"],
    ["√8", "2√2 + 0"],
    ["Reši enačbo x/a = 2 v odvisnosti od parametra a.", "x = 2a"],
    // 8. pregled: »×« kot »·«, »a/b/c«, oznake po imenih iz naloge, C(n, k) pri k > n, zaokrožitve, »2^5-1«
    ["Izračunaj prostornino krogle s polmerom r = 3 cm.", "4/3×π×27"],
    ["Izračunaj ploščino trikotnika ABC: A(0, 0), B(4, 0), C(0, 3).", "1/2×4×3"],
    ["Izračunaj ∫_0^1 x^2 dx.", "2/2×3"],
    ["Izračunaj obseg kroga s polmerom r = 1/6.", "2π/2×3"],
    ["1/2/3", "1/6"],
    ["Izračunaj razdaljo med točkama C(1, 2) in D(4, 6).", "|AB| = 5"],
    ["Izračunaj dolžino vektorja a = (3, 4).", "|b| = 5"],
    ["C(5,6)", "0"],
    ["Izračunaj ploščino kroga s polmerom r = 10 m.", "310 m²"],
    ["100π", "300"],
    ["Geometrijsko zaporedje ima a1 = 3 in q = 2. Izračunaj a5.", "3·2^5-1"],
    ["(1/2)^3/2", "1/16"],
    // 9. pregled: »−« (U+2212) skozi ista varovala kot »-«
    ["Geometrijsko zaporedje ima a1 = 3 in q = 2. Izračunaj a5.", "3·2^5\u22121"],
    ["Reši enačbo x^2 - 2x + 5 = 0 v ℂ.", "x = 1 + \u2212 2i"],
    ["Zapiši enačbo tangente na graf funkcije f(x) = x^2 v točki x0 = 1", "y = 2x + \u2212 1"],
    ["Odvajaj funkcijo f(x) = x^2 \u2212 \u2212x.", "2x + 1"],
  ];
  for (const [n, o] of BREZ) assert.equal(sodbaBesedila(n, o), null, n);
  assert.equal(razumeNalogo("telesa", "Izračunaj površino kocke z robom a = 2."), "Izračunaj površino kocke z robom a = 2.");
  assert.equal(razumeNalogo("telesa", "Izračunaj površino kocke brez pokrova z robom a = 2."), null);
  // pravilni zapisi, ki so bili prej zavrnjeni
  const { primerjajKompleksno } = await import("../../server/preverjanje/jedro/kompleksne.js");
  assert.equal(primerjajKompleksno("x^2 + x + 1 = 0", "x = (-1 ± i√3)/2").izid, "enako");
  assert.equal(primerjajKompleksno("x^2 + 2x + 5 = 0", "x = ±2i - 1").izid, "enako");
  const { primerjajParameter } = await import("../../server/preverjanje/jedro/parameter.js");
  assert.equal(primerjajParameter("ax = 3 + 2x", "za a ≠ 2: x = 3/(a - 2); za a = 2 ni rešitve; za a = 0 x = -3/2").izid, "enako");
  assert.throws(() => primerjajParameter("ax = 3 + 2x", "za a ≠ 5: x = 3/(a - 2); za a = 2 ni rešitve"));
  const { primerjajStoznico } = await import("../../server/preverjanje/jedro/stoznice.js");
  const prazna = "Določi središče in polmer krožnice x^2 + y^2 - 4x + 6y + 20 = 0.";
  assert.equal(primerjajStoznico(prazna, "Enačba ne predstavlja krožnice.").izid, "enako");
  assert.throws(() => primerjajStoznico(prazna, "To ni krožnica, ampak S(2, -3), r = 4"));
  assert.throws(() => primerjajStoznico("Določi središče in polmer krožnice x^2 + y^2 - 4x + 6y - 3 = 0.", "S(2, -3), S(2, 3), r = 4"));
  assert.equal(primerjajStoznico("Določi središče in polmer krožnice 4x^2 + 4y^2 = 25.", "S(0, 0), r = 2,5").izid, "enako");
  const { primerjajAnalizo } = await import("../../server/preverjanje/jedro/analiza.js");
  const tg = "Zapiši enačbo tangente na graf funkcije f(x) = x^2 v točki x0 = 1,5.";
  assert.equal(primerjajAnalizo(tg, "y = 3x - 2,25").izid, "enako");
  assert.equal(primerjajAnalizo(tg, "y = 2x - 1").izid, "napaka");
  assert.equal(primerjajParameter("x/a = 2", "za a ≠ 0: x = 2a").izid, "enako");
  const t0 = performance.now();
  assert.equal(sodbaBesedila("Reši enačbo x^2 + 1 = 0 v ℂ", "x = ((((99999/77777+√99999989·i)^12)^12)^12)^12"), null);
  assert.ok(performance.now() - t0 < 200, "gnezdene potence odpovejo hitro");
  assert.equal(sodbaBesedila("Odvajaj f(x) = (x^2 + 1)^3", "6x(x^2 + 1)^2").izid, "enako");
  assert.equal(primerjajStoznico("Zapiši enačbo elipse s polosema a = 5/2 in b = 3.", "4x^2/25 + y^2/9 = 1").izid, "enako");
  assert.equal(primerjajStoznico("Določi središče in polmer krožnice 4x^2 + 4y^2 = 25.", "r = 2,5; S(0, 0)").izid, "enako");
  assert.equal(primerjajStoznico("Določi središče in polmer krožnice x^2 - 3x + y^2 = 0.", "S(1,5; 0), r = 1,5").izid, "enako");
  // 7. pregled: pravilne oznake in poenostavljene vrednosti ostanejo »enako«
  const ENAKO = [
    ["√3/2 + 0", "√3/2"],
    ["(1+√2)^2", "3 + 2√2"],
    ["V aritmetičnem zaporedju je a1 = 3 in d = 2. Izračunaj a10.", "a10 = 21"],
    ["V aritmetičnem zaporedju je a1 = 3 in d = 2. Izračunaj a10.", "a_{10} = 21"],
    ["Določi koordinate vektorja AB, A(1, 2, 3) in B(4, 0, 5).", "AB = (3, -2, 2)"],
    ["Izračunaj ploščino kvadrata s stranico a = 5.", "S = 25"],
    ["Izračunaj prostornino krogle s polmerom r = 3 cm.", "V = 36π cm³"],
    ["Določi razpolovišče daljice AB, A(1, 2), B(4, 6).", "S(2,5; 4)"],
    ["Izračunaj ∫ x^2 dx.", "x^3/3 + C"],
    // obe branji »a/b·c« dasta isto
    ["Reši enačbo 2x^2 + 1 = 0 v množici kompleksnih števil.", "x = ±1/√2·i"],
    ["Zapiši enačbo elipse s polosema a = 5 in b = 3", "x^2/25 + y^2/9·1 = 1"],
    ["Izračunaj razdaljo med točkama C(1, 2) in D(4, 6).", "|DC| = 5"],
    ["Izračunaj dolžino vektorja a = (3, 4).", "|a| = 5"],
    ["Izračunaj ploščino trikotnika ABC: A(0, 0), B(4, 0), C(0, 3).", "6"],
  ];
  for (const [n, o] of ENAKO) assert.equal(sodbaBesedila(n, o)?.izid, "enako", `${n} | ${o}`);
  assert.equal(sodbaBesedila("Izračunaj ploščino kroga s polmerom r = 2.", "16/2·π")?.izid, "napaka");
  assert.equal(sodbaBesedila("Izračunaj ploščino kroga s polmerom r = 10 m.", "200 m²")?.izid, "napaka");
  assert.equal(sodbaBesedila("Reši enačbo ax = 3 + 2x v odvisnosti od parametra a.", "x = 3/(a - 2)")?.izid, "manjka");
  const { drugoBranje } = await import("../../server/preverjanje/jedro/razvrsti.js");
  assert.equal(drugoBranje("x = -1/2·x^2 + C"), "x = -1/(2·x^2) + C");
  assert.equal(drugoBranje("C(6,2)/C(4,2)·2"), "C(6,2)/(C(4,2)·2)");
  assert.equal(drugoBranje("3·2/4 + (1/2, 3)"), "3·2/4 + (1/2, 3)");
  assert.equal(drugoBranje("1/-2·x"), null);
});
