// I-09 (načrt 9,5): jedro kot druga, neodvisna sodba skenerja (server/scan-jedro.js, stikalo EVKLID_JEDRO_SKENER).
// Pravila: brez stikala nič ne spremeni; jedro status lahko le oslabi na »Nepreverjeno« (neskladje v načinu »vklop«),
// nikoli ga ne okrepi in ne obrne; na referenčnih naborih jedro ne da nobene napačne sodbe.
import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { verifyAiFull } from "../../server/scan.js";
import { sodbaJedraSkenerja, zJedrom, nacinJedra } from "../../server/scan-jedro.js";

const nabor = (ime) => JSON.parse(readFileSync(new URL(`../fixtures/preverjanje/${ime}`, import.meta.url), "utf8")).primeri.filter((p) => p.sol);
const eq = (solutions) => ({ kind: "equation", variable: "x", solutions });
const ineq = (value) => ({ kind: "inequality", variable: "x", value });

test("stikalo: privzeto izklopljeno, »senca« in »1« prepoznana", () => {
  const prej = process.env.EVKLID_JEDRO_SKENER;
  delete process.env.EVKLID_JEDRO_SKENER;
  try {
    assert.equal(nacinJedra(), "");
    assert.equal(nacinJedra("senca"), "senca");
    assert.equal(nacinJedra("1"), "vklop");
    assert.equal(nacinJedra("da"), "");
  } finally {
    if (prej !== undefined) process.env.EVKLID_JEDRO_SKENER = prej;
  }
});

test("jedro bere oblike odgovorov skenerja", async () => {
  const drzi = async (t, s) => (await sodbaJedraSkenerja(t, s))?.drzi;
  assert.equal(await drzi("3*x+5=0", eq(["-5/3"])), true);
  assert.equal(await drzi("3*x+5=0", eq(["x = -5/3"])), true);
  assert.equal(await drzi("x^2+4*x-1=0", eq(["-2+sqrt(5)"])), false); // manjka druga rešitev
  assert.equal(await drzi("ln(x)+ln(x+1)=ln(12)", eq(["3", "-4"])), false); // tuja rešitev
  assert.equal(await drzi("x^2+1=0", eq([])), true); // ni realne rešitve
  assert.equal(await drzi("x^2-1=0", eq([])), false);
  assert.equal(await drzi("x^2+3*x-4<0", ineq("(-4, 1)")), true);
  assert.equal(await drzi("x^2+3*x-4<0", ineq("[-4, 1]")), false);
  assert.equal(await drzi("x^2-1>0", ineq("(-oo, -1) U (1, oo)")), true);
  assert.equal(await drzi("f(x) = x^3", { kind: "derivative", variable: "x", value: "3*x^2" }), true);
  assert.equal(await drzi("∫_0^2 x^2 dx", { kind: "integral", variable: "x", value: "8/3" }), true);
  assert.equal(await drzi("C(10,3)", { kind: "arith", value: "120" }), true);
  assert.equal(await drzi("x+2*y=-1; 5*x=5", { kind: "system", solutions: ["x=1, y=-1"] }), true);
  // česar jedro ne bere natanko: brez sodbe
  for (const [t, s] of [
    ["(x+3)^2", { kind: "expression", variable: "x", value: "x^2+6*x+9" }],
    ["V_1^2=4", { ...eq(["2", "-2"]), variable: "V_1" }],
    ["x^2>0", ineq("(-oo, oo)")],
    ["x^2>0", ineq("(oo, 1)")],
    ["x^2>0", ineq("(-oo, 0] U [x, oo)")],
    ["x=1", eq(["1 ali 2"])],
    // zaokrožena rešitev (skener: »numerično«) ni neskladje (pregled I-09)
    ["x^2=2", eq(["1.41", "-1.41"])],
    ["3*x=1", eq(["0,33"])],
    ["x^2<2", ineq("(-1.41, 1.41)")],
  ]) assert.equal(await sodbaJedraSkenerja(t, s), null, t);
  assert.equal(await drzi("2*x=1", eq(["0.5"])), true); // točen decimalni odgovor jedro sodi
});

test("združitev: neskladje oslabi le v načinu vklop, jedro nikoli ne okrepi in ne obrne", async () => {
  const napacna = ["x^2-4=0", eq(["2"])]; // manjka −2
  const pravilna = ["x^2-4=0", eq(["2", "-2"])];
  const potrjeno = { verified: true, reason: null, status: "verified" };
  const napacno = { verified: false, reason: "wrong", status: "wrong" };
  const nepreverjeno = { verified: false, reason: "unknown", status: "unverified" };
  // izklopljeno: isti predmet
  assert.equal(await zJedrom(potrjeno, ...napacna, ""), potrjeno);
  // neskladje
  assert.equal((await zJedrom(potrjeno, ...napacna, "vklop")).status, "unverified");
  assert.equal((await zJedrom(napacno, ...pravilna, "vklop")).status, "unverified");
  assert.equal((await zJedrom({ ...potrjeno, status: "numeric", verified: false }, ...napacna, "vklop")).status, "unverified");
  const senca = await zJedrom(potrjeno, ...napacna, "senca");
  assert.equal(senca.status, "verified");
  assert.equal(senca.jedro, "neskladje");
  // skladje: dve poti, status ostane
  const dve = await zJedrom(potrjeno, ...pravilna, "vklop");
  assert.deepEqual([dve.status, dve.poti, dve.jedro], ["verified", 2, "drzi"]);
  const dveN = await zJedrom(napacno, ...napacna, "vklop");
  assert.deepEqual([dveN.status, dveN.poti, dveN.jedro], ["wrong", 2, "ne_drzi"]);
  const zaokr = { verified: false, reason: "unknown", status: "numeric" };
  assert.equal((await zJedrom(zaokr, "x^2=2", eq(["1.41", "-1.41"]), "vklop")).status, "numeric");
  // »Numerično« z jedrom »drži« ni druga pot odločene sodbe
  const num = await zJedrom({ verified: false, reason: "unknown", status: "numeric" }, ...pravilna, "vklop");
  assert.deepEqual([num.status, num.poti], ["numeric", undefined]);
  // skener ne odloči: jedro ne zapolni
  for (const t of [pravilna, napacna]) assert.equal((await zJedrom(nepreverjeno, ...t, "vklop")).status, "unverified");
});

test("referenčni nabori: jedro ne da nobene napačne sodbe in v načinu vklop ne spremeni statusa skenerja", async () => {
  let poti2 = 0;
  let odloceno = 0;
  for (const ime of ["nabor-v2.json", "nabor-skrit-2026-11-26.json"]) {
    for (const p of nabor(ime)) {
      const j = await sodbaJedraSkenerja(p.naloga, p.sol);
      if (j) assert.equal(j.drzi, p.pravilno, `${p.id} ${p.naloga} ${JSON.stringify(p.sol)}`);
      if (ime !== "nabor-v2.json") continue;
      const brez = await verifyAiFull(p.naloga, p.sol, { cas: false, jedro: "" });
      const z = await verifyAiFull(p.naloga, p.sol, { cas: false, jedro: "vklop" });
      assert.equal(z.status, brez.status, `${p.id} ${p.naloga}`);
      if (brez.status === "verified" || brez.status === "wrong") odloceno++;
      if (z.poti === 2) {
        assert.ok(["verified", "wrong"].includes(z.status), `${p.id}: dve poti le pri odločeni sodbi`);
        poti2++;
      }
    }
  }
  // merilo I-09: odločene sodbe skenerja (Preverjeno, Napačno) z dvema neodvisnima potema, večje je boljše
  // (10. 12.: 503 od 919 s SymPy, 402 od 636 brez SymPy, kot tu)
  assert.ok(poti2 >= 400, `dve poti: ${poti2} od ${odloceno}`);
});
