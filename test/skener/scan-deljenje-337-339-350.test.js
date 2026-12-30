// Ponovni pregled ChatGPT 30. 12. 2026 (j »Popravi resni in srednje«; dokazi docs/revizija/najdbe-539-2026-12-30.md).
// AUDIT-337 (P1): prep (public/scan/solvecore.js) je »12/3.5« prebral kot (12/3)·.5: skener je potrdil 12/3.5 = 2,
// Inštruktor (stepVerdict, presolve) pa je učenčevo pravilno »100/2.5 = 40« zavrnil z »= 25«; enako x = 6/2.0.
// AUDIT-339 (P2): »10^-2/2« je bil 10^(-2/2) = 0,1 (prav 0,005); v Zvezku »3^2/2 m → cm« = 300 cm (prav 450 cm).
// AUDIT-350 (P2): pozen odziv prve fotografije je prepisal drugo (readImage v public/scan/scan.js brez zaporedja).
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { prep } from "../../public/scan/solvecore.js";
import { parse, compile } from "../../public/graph/math.js";
import { verifyAiFull } from "../../server/scan.js";
import { casAvailable } from "../../server/cas.js";
import { stepVerdict } from "../../server/sodba-koraka.js";
import { presolve } from "../../server/live-check.js";
import { izracunaj } from "../../public/zvezek/evklid.js";

const CAS = await casAvailable();
const nacini = [false, ...(CAS ? [true] : [])];
const vrednost = (t) => compile(parse(prep(t)))({});

test("AUDIT-337/339: prep bere decimalni imenovalec in potenco s predznakom", () => {
  for (const [t, v] of [
    ["12/3.5", 24 / 7],
    ["1/2.5", 0.4],
    ["6/2.0", 3],
    ["100/2.5", 40],
    // večmestni decimalni imenovalec (pregled: brez \d* je regex skrajšal imenovalec na 3 in dal (12/3)5.5)
    ["100/12.5", 8],
    ["12/35.5", 12 / 35.5],
    ["45/22.5", 2],
    ["1/23.5", 1 / 23.5],
    ["10^-2/2", 0.005],
    ["10^ -2/2", 0.005],
    ["10^−2/2", 0.005],
    ["3^2/2", 4.5],
    // nespremenjeno: ulomek dveh celih števil, znanstveni zapis, potenca brez predznaka
    ["3/4*2/5", 0.3],
    ["1/2+1/3", 5 / 6],
    ["2^3/4", 2],
    ["3.5/2", 1.75],
  ])
    assert.ok(Math.abs(vrednost(t) - v) < 1e-12, `${t} → ${prep(t)} = ${vrednost(t)}, pričakovano ${v}`);
  assert.equal(prep("3/4*2/5"), "(3/4)*(2/5)");
});

test("AUDIT-337/339: skener", async () => {
  for (const cas of nacini) {
    for (const [t, s, pricakovano] of [
      ["12/3.5", { kind: "arith", value: "2" }, "wrong"],
      ["12/3.5", { kind: "arith", value: "24/7" }, "verified"],
      ["100/2.5", { kind: "arith", value: "40" }, "verified"],
      ["100/12.5", { kind: "arith", value: "8" }, "verified"],
      ["100/12.5", { kind: "arith", value: "250" }, "wrong"],
      ["10^-2/2", { kind: "arith", value: "0.1" }, "wrong"],
      ["10^-2/2", { kind: "arith", value: "1/200" }, "potrjeno"],
      ["10^-2/2", { kind: "arith", value: "0.005" }, "potrjeno"], // decimalka: »Numerično« ali »Preverjeno«
      ["x = 6/2.0", { kind: "equation", variable: "x", solutions: ["3"] }, "verified"],
      ["x = 6/2.0", { kind: "equation", variable: "x", solutions: ["0"] }, "wrong"],
    ]) {
      const dobljeno = (await verifyAiFull(t, s, { cas })).status;
      const sporocilo = `${t} ${s.value ?? s.solutions} cas=${cas}: ${dobljeno}`;
      if (pricakovano === "potrjeno") assert.ok(["verified", "numeric"].includes(dobljeno), sporocilo);
      else assert.equal(dobljeno, pricakovano, sporocilo);
    }
  }
});

test("AUDIT-337/339: Inštruktor (stepVerdict, presolve)", () => {
  // pravilen učenčev račun ni več »napačno«, napačen pa je
  for (const t of ["100/2.5 = 40", "10^-2/2 = 0.005", "6/2.0 = 3", "100/12,5 = 8", "1/12,5 = 0,08"]) assert.notEqual(stepVerdict(t)?.wrong, true, t);
  for (const t of ["100/2.5 = 25", "12/3.5 = 2"]) assert.equal(stepVerdict(t)?.wrong, true, t);
  assert.equal(presolve("Izračunaj 100/2.5").problems[0].answer, "40");
  assert.notEqual(presolve("Izračunaj 100/12,5")?.problems?.[0]?.answer, "250");
  assert.match(presolve("Izračunaj 12/3.5").problems[0].answer, /\\frac\{24\}\{7\}/);
  assert.match(presolve("Izračunaj 10^-2/2").problems[0].answer, /\\frac\{1\}\{200\}/);
});

test("AUDIT-339: Zvezek, potenca pred ulomkom pred enoto", async () => {
  const r = async (s) => (await izracunaj(s, { comma: true })).rez;
  assert.equal(await r("3^2/2 m → cm"), "= 450\\,\\mathrm{cm}");
  assert.equal(await r("3^2/2 m"), "= 4{,}5\\,\\mathrm{m}");
  assert.equal(await r("10^-2/2 m → mm"), "= 5\\,\\mathrm{mm}");
  // nespremenjeno
  assert.equal(await r("2^3 m"), "= 8\\,\\mathrm{m}");
  assert.equal(await r("10^-2 m → mm"), "= 10\\,\\mathrm{mm}");
  assert.equal(await r("1/2 h → min"), "= 30\\,\\mathrm{min}");
  assert.equal(await r("3^2 m^2"), "= 9\\,\\mathrm{m^{2}}");
});

test("AUDIT-350: odziv prejšnje fotografije ne prepiše nove (zaporedje kot v readTask)", () => {
  const src = fs.readFileSync(new URL("../../public/scan/scan.js", import.meta.url), "utf8");
  const telo = src.slice(src.indexOf("async function readImage("), src.indexOf("async function readTask("));
  assert.match(telo, /const seq = \+\+aiSeq;\s*try \{/);
  // obe veji (odziv in napaka) preverita zaporedje
  assert.equal((telo.match(/if \(seq !== aiSeq \|\| S\.mode !== "reading"\) return;/g) || []).length, 2);
  assert.doesNotMatch(telo, /\n\s*if \(S\.mode !== "reading"\) return;/);
});
