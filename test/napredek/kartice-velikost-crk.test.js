// AUDIT-445: velika in mala črka ločita enote, oznake in formule, zato karticam ne smeta dati istega ključa.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { openDb } from "../../server/db.js";
import { normCard } from "../../server/instruktor/flashcards.js";
import { blindIndex } from "../../server/varnost/crypto-polje.js";

const RAZLICNE = [
  ["Pretvori 1 mW v W.", "Pretvori 1 MW v W."], ["Convert 1 MN to N.", "Convert 1 mN to N."], ["1 mW v W", "1 MW v W"], ["Koliko W je $5\\,\\mathrm{mW}$?", "Koliko W je $5\\,\\mathrm{MW}$?"],
  ["Koliko g je 5 Mg?", "Koliko g je 5 mg?"], ["Kaj pomeni oznaka v?", "Kaj pomeni oznaka V?"], ["Kaj je $T$?", "Kaj je $t$?"], ["Kaj je Co?", "Kaj je CO?"], ["Kaj je $\\Delta$?", "Kaj je $\\delta$?"],
  ["Koliko g je $5$ Mg?", "Koliko g je $5$ mg?"], ["$5\\,\\text{Mg}$ v kg", "$5\\,\\text{mg}$ v kg"], ["$5~\\mathrm{Mm}$ v m", "$5~\\mathrm{mm}$ v m"], ["10³ Mg v g", "10³ mg v g"], ["Pretvori Mg v kg.", "Pretvori mg v kg."],
  ["Kolikšen odstotek osebkov ima genotip Aa?", "Kolikšen odstotek osebkov ima genotip aa?"], ["Genotip Aabb?", "Genotip aabb?"], ["Križamo Aa × aa. Kaj dobimo?", "Križamo Aa × Aa. Kaj dobimo?"],
];
const ENAKE = [
  ["Kaj je ulomek?", "kaj je Ulomek!"], ["V katerem letu je padel zid?", "v katerem letu je padel zid"], ["KAJ JE FOTOSINTEZA?", "Kaj je fotosinteza"], ["Kaj je celica? V čem se razlikuje od tkiva?", "kaj je celica? v čem se razlikuje od tkiva"],
  ["Pretvori 1 MW v W.", "pretvori 1 MW v W"], ["A car moves. Why?", "a car moves. why"], ["Glavno mesto Slovenije", "glavno mesto slovenije"], ["1 L = ? cm³", "1 l = ? cm³ "], ["Koliko je 5 mL vode?", "koliko je 5 ml vode"],
];

test("AUDIT-445: ključ loči enote in oznake, začetnica besede ne šteje", () => {
  for (const [a, b] of RAZLICNE) assert.notEqual(normCard(a), normCard(b), `${a} ≠ ${b}`);
  for (const [a, b] of ENAKE) assert.equal(normCard(a), normCard(b), `${a} = ${b}`);
  for (const [a, b] of [...RAZLICNE, ...ENAKE]) for (const x of [a, b]) assert.equal(normCard(x).toLowerCase(), x.toLowerCase().trim().replace(/[\s.?!]+$/, ""), "razlika je samo v velikosti črk");
});

test("AUDIT-445: obe kartici se shranita, stara baza se preračuna brez spremembe razporeda", (t) => {
  const mapa = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-kartice-"));
  t.after(() => fs.rmSync(mapa, { recursive: true, force: true }));
  const file = path.join(mapa, "a.db");
  let store = openDb(file);
  const sid = store.createStudent("Ana", {}).id;
  const dodaj = (front) => store.cards.add(sid, [{ front, back: "x" }], { source: "own" }).length;
  for (const [a, b] of RAZLICNE) assert.deepEqual([dodaj(a), dodaj(b), dodaj(a), dodaj(b)], [1, 1, 0, 0], `${a}, ${b}`);

  const stara = store.createStudent("Bor", {}).id;
  const [k] = store.cards.add(stara, [{ front: "Pretvori 1 MW v W.", back: "x" }], { source: "own" });
  store.cards.review(stara, k.id, true);
  store.db.prepare("UPDATE flashcards SET norm = ? WHERE id = ?").run(blindIndex("pretvori 1 mw v w"), k.id);
  store.db.prepare("DELETE FROM kv WHERE key = 'kartice_norm_crke'").run();
  store.db.prepare("INSERT OR IGNORE INTO kv (key, value) VALUES ('kartice_norm_fakulteta', 'prej')").run();
  const vrstica = () => ({ ...store.db.prepare("SELECT front, back, box, due, reviews, lapses, last_review FROM flashcards WHERE id = ?").get(k.id) });
  const pred = vrstica();
  store.db.close();
  store = openDb(file);
  assert.deepEqual(vrstica(), pred);
  const nova = (front) => store.cards.add(stara, [{ front, back: "x" }], { source: "own" }).length;
  assert.equal(nova("pretvori 1 MW v W"), 0);
  assert.equal(nova("Pretvori 1 mW v W."), 1);
  store.db.close();
});
