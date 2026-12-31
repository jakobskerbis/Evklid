// Angleška sporočila strežnika (server/prevodi/sporocila.js): glava X-Evklid-Jezik prevede odgovor JSON na izhodu,
// slovenski odgovor je enak kot prej, učenčevi podatki in nastavitve pa ostanejo nedotaknjeni.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { jezikStrani, jezikZahteve, prevediOdgovor, prevediSporocilo, razcleniSlovar } from "../../server/prevodi/sporocila.js";
import { imeEn } from "../../server/prevodi/imena.js";
import { besediloPomoci } from "../../server/instruktor/pomoc-naloge.js";
import { getPath, listPaths, listPrograms, localTopic, localUnitTitle } from "../../server/vsebina/curriculum.js";

const beri = (p) => JSON.parse(fs.readFileSync(new URL(p, import.meta.url), "utf8"));
const SPOROCILA = beri("../../server/prevodi/en/sporocila.json");
const IMENA = beri("../../server/vsebina/imena-tem/en-faks.json");
const mesta = (s) => (s.match(/⟨\d+⟩/g) || []).sort().join();

test("slovar: ista mesta za vrednosti, brez slovenskih ostankov in pomišljajev —", () => {
  for (const [sl, en] of Object.entries(SPOROCILA)) {
    assert.equal(mesta(en), mesta(sl), sl);
    assert.ok(en.trim(), sl);
    assert.doesNotMatch(en, /—|»|«/, en);
    assert.doesNotMatch(en.replace(/\((?:IŠRM[^)]*)\)/g, ""), /[čšžČŠŽ]/, en);
  }
  for (const [sl, en] of Object.entries(IMENA)) assert.ok(en.trim() && !/—|»|«/.test(en), sl);
});

test("vzorci: vrednosti po angleško, natančno besedilo ima prednost", () => {
  assert.equal(prevediSporocilo("Pot ne obstaja."), "This address does not exist.");
  assert.equal(prevediSporocilo("Pot ne obstaja.", "sl"), "Pot ne obstaja.");
  assert.equal(prevediSporocilo("Neznano besedilo."), "Neznano besedilo.");
  assert.equal(prevediSporocilo("Naročnina: Srednja šola, 12,90 € na mesec, samodejno podaljšanje do preklica"), "Subscription: Secondary school, €12.90 per month, renews automatically until cancelled");
  assert.equal(prevediSporocilo("Naročnina Evklid, sklenjeno 12. 1. 2027, plačano 99,00 €"), "Evklid subscription, concluded on 12 January 2027, paid €99.00");
  const { vzorci, splosni } = razcleniSlovar({ "Meja ⟨1⟩": "Limit ⟨1⟩", "⟨1⟩ dni": "⟨1⟩ days" });
  assert.equal(vzorci.get("Meja").length, 1);
  assert.equal(splosni.length, 1);
});

test("odgovor: kopija, nastavitve in pogovori ostanejo", () => {
  const v = { error: "Pot ne obstaja.", settings: { level: "Pot ne obstaja." }, messages: ["Pot ne obstaja."], pot: { key: "MAT-OS-8", name: "Matematika, 8. razred" }, n: 3, prazno: null, datum: new Date(0) };
  const e = prevediOdgovor(v);
  assert.equal(v.error, "Pot ne obstaja.");
  assert.equal(e.error, "This address does not exist.");
  assert.equal(e.pot.name, "Mathematics, Year 8 (primary school)");
  assert.equal(e.settings, v.settings);
  assert.equal(e.messages, v.messages);
  assert.equal(e.datum, v.datum);
  assert.equal(prevediOdgovor(v, "en", { pot: "/api/teacher/classes/1" }).pot, v.pot);
  assert.equal(prevediOdgovor(v, "sl"), v);
});

test("jezik zahteve in strani", () => {
  assert.equal(jezikZahteve({ headers: {} }), "sl");
  assert.equal(jezikZahteve({ headers: { "x-evklid-jezik": "en" } }), "en");
  assert.equal(jezikZahteve({ headers: { "x-evklid-jezik": "de" } }), "sl");
  assert.equal(jezikZahteve({ headers: { "x-evklid-jezik": "<x>" } }), "sl");
  assert.equal(jezikStrani({ query: {}, headers: { "accept-language": "en-GB,en;q=0.9,sl;q=0.8" } }), "en");
  assert.equal(jezikStrani({ query: {}, headers: { "accept-language": "sl-SI,en;q=0.9" } }), "sl");
  assert.equal(jezikStrani({ query: { lang: "sl" }, headers: { "accept-language": "en" } }), "sl");
});

test("imena: vsaka slovenska pot, sklop in tema šole ter vsi programi imajo angleško ime", () => {
  for (const p of listPrograms()) for (const x of [p.label, p.name, p.facultyName, p.universityName]) assert.ok(imeEn(x), x);
  for (const s of ["MAT", "FIZ", "KEM", "BIO", "NAR"])
    for (const p of listPaths(s)) {
      assert.ok(imeEn(p.label), p.label);
      for (const u of getPath(p.key).units) {
        assert.doesNotMatch(localUnitTitle(u, "en"), /[čšž]/i, u.title);
        for (const t of u.topics) {
          const e = localTopic(t, "en");
          assert.doesNotMatch(`${e.name} ${e.goals}`.replace(/Vieta|Cauchy/g, ""), /[čšž]/i, t.id);
          assert.equal(localTopic(t, "sl").name, t.name);
          assert.equal(e.id, t.id);
        }
      }
    }
  assert.equal(imeEn("Učenčev naslov"), null);
});

test("strežnik: z glavo angleško, brez nje slovensko", async () => {
  const store = openDb(":memory:");
  const server = createApp(store, { scheduler: false }).listen(0);
  try {
    const get = async (url, jezik) => {
      const r = await fetch(`http://127.0.0.1:${server.address().port}${url}`, { headers: jezik ? { "X-Evklid-Jezik": jezik } : {} });
      return { r, d: await r.json() };
    };
    const sl = await get("/api/topic?id=ni");
    const en = await get("/api/topic?id=ni", "en");
    assert.equal(sl.d.error, "Tema ne obstaja.");
    assert.equal(en.d.error, "This topic does not exist.");
    assert.equal(en.r.status, sl.r.status);
    assert.match(en.r.headers.get("vary") || "", /x-evklid-jezik/i);
    assert.equal((await get("/api/paths?subject=MAT")).d[0].label, "Matematika, 6. razred");
    const poti = (await get("/api/paths?subject=MAT", "en")).d;
    assert.equal(poti[0].label, "Mathematics, Year 6 (primary school)");
    assert.equal(poti[0].key, "MAT-OS-6");
    const programi = (await get("/api/programs", "en")).d;
    assert.equal(programi.find((p) => p.id === "UL-FKKT-KEM").label, "UL FKKT – Chemistry (UN)");
  } finally {
    server.close();
    store.db.close?.();
  }
});

test("»Vprašaj Evklida«: slovensko besedilo enako kot prej, angleško brez slovenščine", () => {
  const n = { naloga: "x + 1 = 2", odgovor: "3", imaOdgovor: true, delo: "x = 3" };
  assert.equal(besediloPomoci({ ...n, kind: null }), "Rešujem nalogo iz Vadnice:\n\nx + 1 = 2\n\nMoji vmesni koraki:\nx = 3\n\nMoj odgovor je bil: 3. Ni pravilen. Mi pomagaš najti, kje se zatakne? Rešitve mi ne povej.");
  for (const kind of [null, "explain", "review"]) assert.doesNotMatch(besediloPomoci({ ...n, kind }, "en"), /[čšž]|naloga|odgovor/i);
});
