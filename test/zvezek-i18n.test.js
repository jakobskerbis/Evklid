// Zvezek: besedila samo v živih jezikih vmesnika (sl v public/zvezek/sl.js, en/de/hr/it/hu v public/zvezek/i18n/),
// vsak z istimi ključi in oznakami {…}; zamrznjeni jeziki nimajo datotek (padejo na živi jezik v verigi).
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import SL from "../public/zvezek/sl.js";
import SL0 from "../public/i18n/sl.js";
import { LIVE_UI_LANGUAGES } from "../public/i18n/languages.js";

const DIR = new URL("../public/zvezek/i18n/", import.meta.url);
const oznake = (s) => [...String(s).matchAll(/\{(\w+)\}/g)].map((m) => m[1]).sort();

test("Zvezek: živi jeziki imajo natanko slovenske ključe in oznake; drugih jezikov ni", () => {
  const datoteke = fs.readdirSync(DIR).filter((f) => f.endsWith(".json")).map((f) => f.replace(/\.json$/, "")).sort();
  assert.deepEqual(datoteke, LIVE_UI_LANGUAGES.filter((c) => c !== "sl").sort());
  for (const c of datoteke) {
    const d = JSON.parse(fs.readFileSync(new URL(`${c}.json`, DIR), "utf8"));
    assert.deepEqual(Object.keys(d).sort(), Object.keys(SL).sort(), c);
    for (const k of Object.keys(SL)) {
      assert.deepEqual(oznake(d[k]), oznake(SL[k]), `${c} ${k}`);
      assert.ok(d[k].trim(), `${c} ${k} prazno`);
    }
  }
});

test("Zvezek: vsak ključ, ki ga modul uporabi, obstaja (v sl.js ali v skupnem katalogu)", () => {
  const src = fs.readdirSync(new URL("../public/zvezek/", import.meta.url)).filter((f) => f.endsWith(".js")).map((f) => fs.readFileSync(new URL(`../public/zvezek/${f}`, import.meta.url), "utf8")).join("\n");
  const rabljeni = new Set([...src.matchAll(/\bt\(\s*"([\w.]+)"/g)].map((m) => m[1]));
  assert.ok(rabljeni.size > 20);
  for (const k of rabljeni) assert.ok(k in SL || k in SL0, k);
  // Ključi, sestavljeni v kodi (zv.tpl.*, zv.ink.*, zv.err.*), so v sl.js.
  for (const k of ["zv.tpl.karo", "zv.tpl.crte", "zv.tpl.prazno", "zv.ink.modra", "zv.ink.grafit", "zv.ink.rdeca", "zv.err.zvezek_strani"]) assert.ok(k in SL, k);
  for (const k of ["zvezek.title", "zvezek.meSub"]) assert.ok(k in SL0, k);
});

test("Zvezek: vsaka koda napake table iz kosov (strežnik in shramba kosov) ima besedilo zv.err.*, brez žargona", () => {
  const src = ["../server/zvezek-kosi.js", "../server/zvezek-kosi-razlicice.js", "../public/zvezek/shramba-kosi.js"].map((f) => fs.readFileSync(new URL(f, import.meta.url), "utf8")).join("\n");
  const kode = new Set([...src.matchAll(/(?:code: |\|\| )"(zvezek_\w+)"/g)].map((m) => m[1]));
  for (const k of ["zvezek_kos_kljuc", "zvezek_ni_kosi", "zvezek_neberljiva", "zvezek_ni_strani"]) assert.ok(kode.has(k), k);
  for (const k of kode) {
    assert.ok(`zv.err.${k}` in SL, `zv.err.${k}`);
    assert.doesNotMatch(SL[`zv.err.${k}`], /strežnik|\bAPI\b|\bmodel|žeton/i, k);
  }
});

test("Zvezek: noben ključ ni zapisan dvakrat (kasnejši bi tiho prepisal prejšnjega)", () => {
  const datoteke = [new URL("../public/zvezek/sl.js", import.meta.url), ...LIVE_UI_LANGUAGES.filter((l) => l !== "sl").map((l) => new URL(`${l}.json`, DIR))];
  for (const f of datoteke) {
    const kljuci = [...fs.readFileSync(f, "utf8").matchAll(/^\s*"([^"]+)"\s*:/gm)].map((m) => m[1]);
    const dvojni = kljuci.filter((k, i) => kljuci.indexOf(k) !== i);
    assert.deepEqual(dvojni, [], f.pathname);
  }
});

test("Zvezek: hitri zapisek (funkcija 27) pozna ime svojega zvezka v vseh živih jezikih", () => {
  const src = fs.readFileSync(new URL("../public/zvezek/zvezek.js", import.meta.url), "utf8");
  const imena = JSON.parse(/HITRI_IMENA = (\[[^\]]*\])/.exec(src)[1]);
  const prevodi = [SL["zv.quick.book"], ...LIVE_UI_LANGUAGES.filter((c) => c !== "sl").map((c) => JSON.parse(fs.readFileSync(new URL(`${c}.json`, DIR), "utf8"))["zv.quick.book"])];
  assert.deepEqual([...imena].sort(), [...new Set(prevodi)].sort());
  // gumb za nazaj v hitrem zapisku uporabi skupni »Nazaj«
  assert.ok(SL0["nav.back"]);
});
