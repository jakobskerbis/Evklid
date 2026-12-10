// Gumb »Podobna naloga« (server/instruktor/vaja-po-razlagi.js) na obeh naborih primerov: nikoli napačna tema.
// primeri.json (26. 11. 2026, K-08, nanj so bili narejeni popravki) in primeri-2.json (10. 12. 2026, 120 primerov, napisal
// ga je agent, ki kode ni bral, ločen od prvega; meritev docs/meritve/vaja-po-razlagi-2026-12-10.md, pred vklopom
// EVKLID_VAJA_PO_RAZLAGI). Merilo: 0 gumbov z napačno temo (manjše je boljše, cilj 0); tema nižjega razreda iste šole
// samo pri znanem primeru V090 (j 26. 11.: ponovitev iz nižjega letnika iste šole da).
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { meri } from "../../scripts/meritve/meri-vaja-po-razlagi.mjs";

const nabor = (ime) => JSON.parse(fs.readFileSync(new URL(`../fixtures/instruktor-vaja/${ime}`, import.meta.url), "utf8"));

for (const [ime, nizji] of [["primeri.json", ["V090"]], ["primeri-2.json", []]]) {
  test(`»Podobna naloga« na ${ime}: nobene napačne teme, nižji razred le znani primeri`, () => {
    const v = meri(nabor(ime));
    assert.deepEqual(v.filter((x) => x.izid === "napacna tema").map((x) => `${x.id} ${x.poizvedba} → ${x.tema}`), []);
    assert.deepEqual(v.filter((x) => x.izid === "tema nizjega razreda").map((x) => x.id), nizji);
    // naloge gumba: koda sprejme svoj odgovor (ali odgovor ni številski)
    for (const n of v.flatMap((x) => x.naloge)) assert.ok(n.samopreverba == null || n.samopreverba === "correct", `${n.id}/${n.raven} ${n.samopreverba}`);
  });
}

test("»Podobna naloga« na primeri-2.json: ime teme da pravilen gumb (pokritost ne pade)", () => {
  const v = meri(nabor("primeri-2.json")).filter((x) => x.vrsta === "ime");
  assert.equal(v.length, 45);
  assert.ok(v.filter((x) => x.izid === "pravilno").length >= 43, "pravilen gumb pri imenu teme vsaj 43 od 45");
});
