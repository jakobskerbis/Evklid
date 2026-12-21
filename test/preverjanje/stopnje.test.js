// Štiri stopnje preverjanja (j, 21. 12. 2026: »imena stopenj preverjanja so prezapletena«, »Preveč jih je«).
// Test varuje tri obljube:
//   1. vsak od sedmih statusov ima natanko eno od štirih stopenj, »preverjeno« pa je točno jePotrjeno (stopnja ne
//      obljubi več kot status, merilo »napačno potrjene« ostane enako);
//   2. učenec v skenerju in lekcijah vidi samo štiri imena, v vsakem živem jeziku enaka za isto stopnjo;
//   3. dokazi Lean v lekciji nimajo svoje oznake (posamezen dokaz ni dokaz cele lekcije), ostanejo v razlagi.
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { STATUSI, STOPNJE, stopnja, jePotrjeno, izSkenerja } from "../../public/preverjanje/statusi.js";
import { STATUSES } from "../../public/scan/status.js";
import { LIVE_UI_LANGUAGES } from "../../public/i18n/languages.js";
import SL from "../../public/i18n/sl.js";

const slovar = (code) => (code === "sl" ? SL : JSON.parse(fs.readFileSync(new URL(`../../public/i18n/ui/${code}.json`, import.meta.url), "utf8")));

test("vsak status ima eno od štirih stopenj; »preverjeno« je točno jePotrjeno", () => {
  assert.equal(STOPNJE.length, 4);
  for (const s of STATUSI) {
    assert.ok(STOPNJE.includes(stopnja(s)), s);
    assert.equal(stopnja(s) === "preverjeno", jePotrjeno(s), s);
  }
  assert.deepEqual(new Set(STATUSI.map(stopnja)), new Set(STOPNJE), "vsaka stopnja se uporablja");
  assert.equal(stopnja("numericno"), "delno", "preizkus s števili ni nikoli »preverjeno«");
  assert.equal(stopnja("v_teku"), "ni_preverjeno");
  for (const x of [undefined, null, "", "verified", "dokazan", "constructor", "toString"]) assert.equal(stopnja(x), "ni_preverjeno", String(x));
});

test("skener in lekcije: v vsakem živem jeziku samo štiri imena, isto ime za isto stopnjo", () => {
  for (const code of LIVE_UI_LANGUAGES) {
    const d = slovar(code);
    const ime = new Map(); // stopnja → besedilo
    const pripni = (st, kljuc) => {
      const b = d[kljuc];
      assert.ok(b, `${code}: ${kljuc}`);
      if (!ime.has(st)) ime.set(st, b);
      assert.equal(b, ime.get(st), `${code}: ${kljuc} ima drugo ime kot stopnja »${st}«`);
    };
    for (const s of STATUSES) pripni(stopnja(izSkenerja(s)), `scan.st.${s}`);
    pripni("delno", "oz.strojno"); // lekcija: program preračuna račune, ki jih zna; drugega ne
    assert.equal(new Set(ime.values()).size, 4, `${code}: ${[...ime.values()].join(", ")}`);
  }
  // Ista imena v vsakem jeziku pripeta: zamenjana imena (npr. »Verified« pri delnem) bi sicer prestala zgornje preverjanje.
  const IMENA = {
    sl: ["Preverjeno", "Delno preverjeno", "Ni preverjeno", "Napačno"],
    en: ["Verified", "Partly verified", "Not verified", "Wrong"],
    de: ["Überprüft", "Teilweise überprüft", "Nicht überprüft", "Falsch"],
    hr: ["Provjereno", "Djelomično provjereno", "Nije provjereno", "Netočno"],
    it: ["Verificato", "Verificato in parte", "Non verificato", "Sbagliato"],
    hu: ["Ellenőrizve", "Részben ellenőrizve", "Nincs ellenőrizve", "Hibás"],
  };
  assert.deepEqual(Object.keys(IMENA).sort(), [...LIVE_UI_LANGUAGES].sort());
  const KLJUC = { preverjeno: "scan.st.verified", delno: "scan.st.partial", ni_preverjeno: "scan.st.unverified", napaka: "scan.st.wrong" };
  for (const code of LIVE_UI_LANGUAGES) {
    const d = slovar(code);
    assert.deepEqual(STOPNJE.map((st) => d[KLJUC[st]]), IMENA[code], code);
    assert.equal(d["scan.verified"], IMENA[code][0], `${code}: zapiski (scan.verified)`);
  }
});

test("lekcija: dokazi Lean so v razlagi, ne v svoji oznaki", async () => {
  globalThis.document ??= { documentElement: { dataset: {} }, querySelectorAll: () => [] };
  await import("../../public/i18n.js");
  const { oznakeHtml } = await import("../../public/oznake-vsebine.js");
  const h = oznakeHtml([{ id: "strojno", koraki: 5 }, { id: "formalno", izreki: 7 }]);
  const cipi = /<span class="oz-cipi">(.*?)<\/summary>/s.exec(h)[1];
  assert.match(cipi, /Delno preverjeno/);
  assert.doesNotMatch(cipi, /oz-formalno|dokazano/i);
  assert.match(h, /Lean/);
  assert.match(h, /dokazanih trditev: 7/);
  assert.match(h, /To ni dokaz cele lekcije/);
  // pola: razlaga ne govori o »lekciji«
  const pola = oznakeHtml([{ id: "strojno", koraki: 3 }], { vrsta: "pola" });
  assert.match(pola, /Delno preverjeno/);
  // strokovni pregled brez datuma ni pregled: obvestilo »Brez pregleda učitelja« ostane
  assert.match(oznakeHtml([{ id: "strojno", koraki: 3 }, { id: "strokovno" }]), /Brez pregleda učitelja/);
  assert.doesNotMatch(pola.replace(/lekcij[a-z]* še ni pregledal/g, ""), /lekcij/);
});
