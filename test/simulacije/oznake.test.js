// Oznake v slikah simulacij (public/sim/oznake.js) in pravi indeksi (public/sim/kit.js).
// Vse simulacije v brskalniku pregleda scripts/preverjanje/oznake-simulacij.cjs.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { crke, prekrita, vOkvir } from "../../public/sim/oznake.js";
import { deliIndeksa, imaIndeks, sz } from "../../public/sim/kit.js";
import { ATOM_COL, atomText } from "../../public/sim/kem-skupno.js";

const pogoni = path.join(import.meta.dirname, "..", "..", "public", "sim");

test("napis, ki sega malo čez rob, se vrne v sliko; oznaka daleč zunaj slike ostane", () => {
  const okvir = { left: 0, top: 0, right: 100, bottom: 100 };
  assert.equal(vOkvir({ left: 10, right: 40, top: 10, bottom: 20 }, okvir, 40), null);
  assert.deepEqual(vOkvir({ left: 80, right: 112, top: -5, bottom: 5 }, okvir, 40), [-12, 5]);
  assert.equal(vOkvir({ left: 150, right: 180, top: 10, bottom: 20 }, okvir, 40), null);
});

test("prekrivanje šteje črke, ne praznega prostora v vrstici", () => {
  const a = crke({ left: 0, right: 30, top: 0, bottom: 20 }, 10), b = crke({ left: 0, right: 30, top: 12, bottom: 32 }, 10);
  assert.ok(a.bottom - a.top < 10);
  assert.equal(prekrita(a, b), false);
  assert.equal(prekrita(a, crke({ left: 20, right: 50, top: 3, bottom: 23 }, 10)), true);
});

test("F_tr razdeli na črko, indeks in preostanek", () => {
  assert.ok(imaIndeks("F_g"));
  assert.ok(!imaIndeks("sila 5 N"));
  assert.deepEqual(deliIndeksa("F_tr = 5 N"), [{ t: "F" }, { t: "tr", sub: true }, { t: " = 5 N" }]);
});

test("napis na vsaki kroglici atoma ima kontrast vsaj 3 : 1", () => {
  const l = (hex) => [1, 3, 5].reduce((v, i, k) => {
    const c = (hex.length === 4 ? parseInt(hex[(i + 1) / 2] + hex[(i + 1) / 2], 16) : parseInt(hex.slice(i, i + 2), 16)) / 255;
    return v + [0.2126, 0.7152, 0.0722][k] * (c <= 0.04045 ? c / 12.92 : ((c + 0.055) / 1.055) ** 2.4);
  }, 0);
  for (const [sim, barva] of [...Object.entries(ATOM_COL), ["B", "#9aa5b8"]]) {
    const a = l(barva), b = l(atomText(sim));
    assert.ok((Math.max(a, b) + 0.05) / (Math.min(a, b) + 0.05) >= 3, sim);
  }
});

test("simulacije v besedilu nimajo surovih indeksov (F_g); prave indekse dajo <sub>, Unicode ali KaTeX", () => {
  for (const f of fs.readdirSync(pogoni).filter((x) => /^(fiz|kem|mat|bio|nar|vrzeli)[\w-]*\.js$/.test(x))) {
    const vrstice = fs.readFileSync(path.join(pogoni, f), "utf8").split("\n");
    vrstice.forEach((v, i) => {
      if (!/<p|<li|<b>/.test(v)) return;
      const brez = v.replace(/tex(?:Block)?\(`(?:[^`\\]|\\.)*`\)/g, "").replace(/\$\{[^{}]*\}/g, "");
      const m = /(?<![\w.${\\])(?:[A-Za-zα-ωρ]|log)_[a-zčšžA-Z]+\b(?!\s*\()/.exec(brez);
      assert.ok(!m || /\\(?:frac|text|cdot)/.test(brez), `${f}:${i + 1}: ${m?.[0]}`);
    });
  }
});

test("predlog s/z pred številom se ravna po prvi izgovorjeni besedi", () => {
  for (const n of [3, 5, 6, 7, 13, 24, 60, 100, 1000, 100000, 3600]) assert.equal(sz(n), "s", String(n));
  for (const n of [1, 2, 8, 9, 10, 11, 12, 18, 21, 80, 200, 10000, 1e6]) assert.equal(sz(n), "z", String(n));
});
