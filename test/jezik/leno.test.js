// Angleški generatorji nalog (server/practice/naloge-en-leno.js) se naložijo šele ob prvem angleškem učencu; že njegova prva naloga je
// angleška. Slovenski učenec in stran brez učenca jih ne naložita (pomnilnik strežnika).
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { angleskeNalozene } from "../../server/practice/naloga-en.js";

const SOLA = { school_system: "SI", subject: "MAT", educational_track: "OSNOVNA", grade: 8 };

test("brez angleškega učenca se ne naložijo, prva naloga angleškega učenca pa je že angleška", async () => {
  const store = openDb(":memory:");
  const server = createApp(store, { scheduler: false }).listen(0);
  const klic = async (pot, telo, glave = {}) => {
    const r = await fetch(`http://127.0.0.1:${server.address().port}${pot}`, telo ? { method: "POST", headers: { "Content-Type": "application/json", ...glave }, body: JSON.stringify(telo) } : { headers: glave });
    return { status: r.status, telo: await r.text() };
  };
  const naloga = async (id) => {
    const topic_id = /"id":"(MAT-OS-8\/[^"]+)"/.exec((await klic(`/api/students/${id}/path`)).telo)[1];
    const d = JSON.parse((await klic(`/api/students/${id}/practice/next`, { topic_id })).telo);
    return d.task || d.example;
  };
  try {
    const sl = store.createStudent("Ana", { ...SOLA, language: "sl" });
    const en = store.createStudent("Ann", { ...SOLA, language: "en" });
    assert.match((await naloga(sl.id)).text, /Izračunaj|Koliko|Določi|Zapiši|Poenostavi/);
    await klic("/api/paths?subject=MAT", null, { "X-Evklid-Jezik": "en" });
    await klic("/api/students/999/practice/next", { topic_id: "x" }, { "X-Evklid-Jezik": "en" });
    assert.equal(angleskeNalozene(), false, "slovenski učenec, stran brez učenca in neznan profil");
    // Brez glave (nameščena aplikacija): šteje jezik profila. Naloga zahtevana takoj, brez čakanja na predhodno nalaganje.
    const n = await naloga(en.id);
    assert.equal(angleskeNalozene(), true);
    assert.doesNotMatch(n.text, /Izračunaj|Koliko|Določi|Zapiši|Poenostavi|[čšž]/);
  } finally {
    server.close();
    store.db.close?.();
  }
});

test("ob zagonu strežnika se koda samo pripravi na disku, v ločenem procesu", () => {
  const index = fs.readFileSync(new URL("../../server/index.js", import.meta.url), "utf8");
  assert.doesNotMatch(index, /naloziAngleske|naloziGeneratorje|naloga-en/);
  assert.match(index, /setTimeout\(ogrejPrevode, \d+\)\.unref\(\)/);
});
