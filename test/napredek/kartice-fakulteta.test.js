// AUDIT-383: »4!« in »4« sta različni vprašanji. Klicaj, ki je fakulteta, ostane v ključu za podvojene kartice; ločila na
// koncu se še vedno ne upoštevajo. Ključi obstoječih kartic se preračunajo ob odprtju baze, razpored ostane.
import test from "node:test";
import assert from "node:assert/strict";
import crypto from "node:crypto";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { openDb } from "../../server/db.js";
import { normCard } from "../../server/instruktor/flashcards.js";
import { blindIndex } from "../../server/varnost/crypto-polje.js";

const PARI = [["2+3!", "2+3"], ["(2+3)!", "(2+3)"], ["4!", "4"], ["n!", "n"], ["$4$!", "$4$"], ["x²!", "x²"], ["|x|!", "|x|"], ["\\pi!", "\\pi"]];
// Ključ, kot ga je naredila koda pred popravkom.
const stariKljuc = (s) => s.toLowerCase().replace(/\s+/g, " ").replace(/[\s.?!:;…]+$/, "").trim();
const dodaj = (store, sid, front, back = "x") => store.cards.add(sid, [{ front, back }], { source: "own" }).length;
const zMapo = (t) => {
  const mapa = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-kartice-"));
  t.after(() => fs.rmSync(mapa, { recursive: true, force: true }));
  return path.join(mapa, "a.db");
};

test("AUDIT-383: ključ loči fakulteto od ločila na koncu", () => {
  for (const [a, b] of PARI) assert.notEqual(normCard(a), normCard(b), `${a} ≠ ${b}`);
  for (const [a, b] of [["Kaj je ulomek?", "kaj je ulomek!"], ["Kaj je ulomek", "Kaj  je ulomek ?!…"], ["2+3!", "2+3!?"], ["4 !", "4!."], ["Koliko je 5?", "koliko je 5"], ["Pozor!!!", "pozor"]]) assert.equal(normCard(a), normCard(b), `${a} = ${b}`);
  assert.equal(normCard("!?"), "");
  assert.notEqual(normCard("5!!"), normCard("5!"));
});

for (const sifrirano of [false, true])
  test(`AUDIT-383: obe kartici se shranita v obeh vrstnih redih, stara baza se preračuna (${sifrirano ? "šifrirano" : "nešifrirano"})`, (t) => {
    const prej = process.env.EVKLID_DATA_KEY;
    if (sifrirano) process.env.EVKLID_DATA_KEY = crypto.randomBytes(32).toString("base64");
    else delete process.env.EVKLID_DATA_KEY;
    t.after(() => (prej === undefined ? delete process.env.EVKLID_DATA_KEY : (process.env.EVKLID_DATA_KEY = prej)));
    const file = zMapo(t);
    let store = openDb(file);
    const sveza = store.createStudent("Ana", {}).id;
    for (const [a, b] of PARI) {
      assert.equal(dodaj(store, sveza, a) + dodaj(store, sveza, b), 2, `${a}, ${b}`);
      const obratno = store.createStudent("Bor", {}).id;
      assert.equal(dodaj(store, obratno, b) + dodaj(store, obratno, a), 2, `${b}, ${a}`);
      assert.equal(dodaj(store, obratno, a) + dodaj(store, obratno, b), 0, "prava ponovitev je zavrnjena");
    }

    // Baza pred popravkom: ključi brez klicaja, kartica že ocenjena, oznake preračuna še ni.
    const stara = store.createStudent("Cene", {}).id;
    const besedila = ["4!", "2+3!", "Kaj je ulomek!", "7"];
    // Ista kartica dvakrat (nastane le ob menjavi ključa): preračun ne pusti ključa »9«.
    const [d1] = store.cards.add(stara, [{ front: "9!", back: "a" }], { source: "own" });
    store.db.prepare("UPDATE flashcards SET norm = ? WHERE id = ?").run(blindIndex(`9#${d1.id}`), d1.id);
    const [d2] = store.cards.add(stara, [{ front: "9!", back: "b" }], { source: "own" });
    store.db.prepare("UPDATE flashcards SET norm = ? WHERE id = ?").run(blindIndex("9"), d2.id);
    for (const f of besedila) {
      const [k] = store.cards.add(stara, [{ front: f, back: "odg" }], { source: "own" });
      store.cards.review(stara, k.id, true);
      store.cards.review(stara, k.id, true);
      store.db.prepare("UPDATE flashcards SET norm = ? WHERE id = ?").run(blindIndex(stariKljuc(f)), k.id);
    }
    store.db.prepare("DELETE FROM kv WHERE key = 'kartice_norm_fakulteta'").run();
    const brezKljuca = () => store.db.prepare("SELECT id, front, back, box, due, reviews, lapses, last_review FROM flashcards WHERE student_id = ? ORDER BY id").all(stara).map((r) => ({ ...r }));
    const pred = brezKljuca();
    store.db.close();
    store = openDb(file);
    assert.deepEqual(brezKljuca(), pred, "vprašanje, odgovor in razpored ostanejo");
    assert.equal(dodaj(store, stara, "4!"), 0, "stara »4!« je še vedno znana");
    assert.equal(dodaj(store, stara, "4"), 1);
    assert.equal(dodaj(store, stara, "9"), 1);
    assert.equal(dodaj(store, stara, "9!"), 0);
    assert.equal(dodaj(store, stara, "2+3"), 1);
    assert.equal(dodaj(store, stara, "kaj je ulomek?"), 0);
    assert.equal(dodaj(store, stara, "7!"), 1);
    // Ponovno odprtje ne spremeni ničesar več.
    const kljuci = () => store.db.prepare("SELECT id, norm FROM flashcards ORDER BY id").all().map((r) => ({ ...r }));
    const k = kljuci();
    store.db.close();
    store = openDb(file);
    assert.deepEqual(kljuci(), k);
    store.db.close();
  });

test("AUDIT-383: neberljiva kartica ne ustavi zagona; ko se ključ vrne, se preračuna", (t) => {
  const prej = process.env.EVKLID_DATA_KEY;
  const kljuc = crypto.randomBytes(32).toString("base64");
  process.env.EVKLID_DATA_KEY = kljuc;
  t.after(() => (prej === undefined ? delete process.env.EVKLID_DATA_KEY : (process.env.EVKLID_DATA_KEY = prej)));
  const file = zMapo(t);
  let store = openDb(file);
  const sid = store.createStudent("Ana", {}).id;
  dodaj(store, sid, "4!");
  store.db.prepare("UPDATE flashcards SET norm = ?").run(blindIndex("4"));
  store.db.prepare("DELETE FROM kv WHERE key = 'kartice_norm_fakulteta'").run();
  store.db.close();
  process.env.EVKLID_DATA_KEY = crypto.randomBytes(32).toString("base64");
  openDb(file).db.close();
  process.env.EVKLID_DATA_KEY = kljuc;
  store = openDb(file);
  assert.equal(store.db.prepare("SELECT norm FROM flashcards").get().norm, blindIndex("4!"));
  store.db.close();
});
