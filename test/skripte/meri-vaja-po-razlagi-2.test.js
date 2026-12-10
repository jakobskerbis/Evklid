// Gumb »Podobna naloga« na drugem, neodvisnem naboru (10. 12. 2026, 120 primerov; napisal ga je agent, ki kode ni bral,
// brez ponovljenih poizvedb iz prvega nabora): docs/meritve/vaja-po-razlagi-2026-12-10.md, podlaga za vklop
// EVKLID_VAJA_PO_RAZLAGI (render.yaml). Prvi nabor drži test/skripte/meri-vaja-po-razlagi.test.js.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { getTopic, pathKeyFor } from "../../server/vsebina/curriculum.js";
import { meri, nastavitve } from "../../scripts/meritve/meri-vaja-po-razlagi.mjs";

const primeri = JSON.parse(fs.readFileSync(new URL("../fixtures/instruktor-vaja/primeri-2.json", import.meta.url), "utf8"));
const v = meri(primeri);

test("nabor 2: 120 primerov, enkratni id-ji, sprejemljive teme obstajajo in so na učenčevi poti", () => {
  assert.equal(primeri.length, 120);
  assert.equal(new Set(primeri.map((p) => p.id)).size, 120);
  for (const p of primeri) for (const t of p.sprejemljive) {
    assert.ok(getTopic(t), `${p.id}: ${t}`);
    assert.ok(t.startsWith(`${pathKeyFor(nastavitve(p))}/`), `${p.id}: ${t} ni na poti`);
  }
});

test("nabor 2: 0 gumbov z napačno temo in brez tem nižjega razreda", () => {
  assert.deepEqual(v.filter((x) => x.izid === "napacna tema").map((x) => `${x.id} »${x.poizvedba}« → ${x.tema}`), []);
  assert.deepEqual(v.filter((x) => x.izid === "tema nizjega razreda").map((x) => x.id), []);
});

test("nabor 2: ime teme da pravilen gumb vsaj 43 od 45 (pokritost ne pade)", () => {
  const ime = v.filter((x) => x.vrsta === "ime");
  assert.equal(ime.length, 45);
  assert.ok(ime.filter((x) => x.izid === "pravilno").length >= 43);
});

test("nabor 2: vsaka naloga za gumb ima odgovor, ki ga koda sprejme (ali ni številski)", () => {
  for (const n of v.flatMap((x) => x.naloge)) assert.ok(n.samopreverba == null || n.samopreverba === "correct", `${n.id}/${n.raven} ${n.samopreverba}`);
});
