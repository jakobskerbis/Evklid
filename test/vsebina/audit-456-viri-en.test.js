// AUDIT-456: »Reference material« v angleščini: opisi virov, področja in pripisi so angleški, slovenski prikaz pa je enak.
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { allReferenceItems, loadReferences, programReferences, topicReferences } from "../../server/vsebina/references.js";
import { bookView, lessonView } from "../../server/vsebina/textbook.js";
import { imeEn } from "../../server/prevodi/imena.js";
import { virEn } from "../../server/prevodi/viri-en.js";

const TEMA = "UNI-ULFMF-STATTERMO/particijska-funkcija";
const slovensko = (s) => /[čšž]|\b(?:poglavje|zapiski|srečanje|predavanje|razdelek|navodila|izdaja|dostop|agencija|založba|drugi|avtorjev|(?:januar|februar|maj|junij|julij|oktober))\b/.test(s || "");

test("AUDIT-456: lekcija v angleščini ima angleške opise virov, v slovenščini pa nespremenjene", () => {
  const en = lessonView(TEMA, "en").references;
  const sl = lessonView(TEMA, "sl").references;
  assert.ok(sl.topic.length >= 2 && sl.course.length >= 2);
  assert.deepEqual(sl, topicReferences(TEMA));
  for (const del of ["topic", "course"])
    en[del].forEach((v, i) => {
      assert.equal(v.url, sl[del][i].url);
      assert.equal(v.desc, imeEn(sl[del][i].desc));
      assert.notEqual(v.desc, sl[del][i].desc);
    });
  assert.equal(en.topic[0].theme, "The partition function");
});

test("AUDIT-456: vsak vir in vsako področje imata angleški opis; slovenski pripisi pri tujih delih so prevedeni", () => {
  const viri = allReferenceItems();
  assert.deepEqual([...new Set(viri.filter((v) => !imeEn(v.desc)).map((v) => v.desc))], []);
  assert.deepEqual(Object.values(loadReferences().themes).map((t) => t.title).filter((s) => !imeEn(s)), []);
  for (const v of viri) {
    const e = virEn(v);
    if (v.lang === "sl") assert.equal(e.title, v.title, "naslov slovenskega dela ostane");
    if (v.lang === "en") assert.ok(!slovensko(e.title) && !/\d\. in\b/.test(e.title), e.title);
    assert.ok(!slovensko(e.license), e.license);
    assert.ok(!/založba|agencija|komisija|univerze|različica|dostop\b/i.test(e.source), e.source);
    assert.ok(!/ in drugi$|več avtorjev| idr\.|\(ur\.\)|prevod/.test(e.author || ""), e.author);
  }
  const naslov = (title) => virEn({ title, lang: "en" }).title;
  assert.equal(naslov("Angular Momentum (8.05, 9. poglavje zapiskov)"), "Angular Momentum (8.05, chapter 9 of the notes)");
  assert.equal(naslov("Oscillator (8.04, 14. in 15. predavanje)"), "Oscillator (8.04, lectures 14 and 15)");
  assert.equal(virEn({ title: "T", author: "Tobias Oetiker idr., prevod Bor Plestenjak", lang: "sl" }).author, "Tobias Oetiker et al., translated by Bor Plestenjak");
  assert.equal(naslov("Chemistry 2e, poglavje 12: Kinetics"), "Chemistry 2e, chapter 12: Kinetics");
});

test("AUDIT-456: skupine (letniki) virov programa so v obeh jezikih iste kot v kazalu, sicer je seznam v angleščini prazen", () => {
  for (const lang of ["sl", "en"]) {
    const kazalo = new Map(bookView("P-UL-FKKT-KEM", "SI", lang).parts.map((p) => [p.key, p.group]));
    const viri = programReferences("UL-FKKT-KEM", lang);
    assert.ok(viri.courses.length >= 10);
    for (const c of viri.courses) assert.equal(c.group, kazalo.get(c.key), `${lang} ${c.key}`);
  }
  const en = programReferences("UL-FKKT-KEM", "en");
  assert.equal(en.label, "UL FKKT – Chemistry (UN)");
  assert.deepEqual([...new Set(en.courses.map((c) => c.group))], ["Year 1", "Year 2", "Year 3", "Electives"]);
});

test("AUDIT-456: pot /api/references upošteva jezik vmesnika", async () => {
  const server = createApp(openDb(":memory:"), { streamFn: async () => ({ content: [], text: "", stopReason: "end_turn" }) }).listen(0);
  const beri = async (pot, jezik) => (await fetch(`http://127.0.0.1:${server.address().port}${pot}`, { headers: jezik ? { "x-evklid-jezik": jezik } : {} })).json();
  try {
    for (const pot of ["/api/references?course=UNI-ULFKKT-MAT", `/api/lesson?id=${TEMA}`]) {
      const sl = await beri(pot);
      const en = await beri(pot, "en");
      const opisi = (o) => (o.items || [...o.references.topic, ...o.references.course]).map((v) => v.desc);
      assert.deepEqual(opisi(en), opisi(sl).map(imeEn), pot);
    }
    assert.equal((await beri("/api/references?course=UNI-ULFKKT-MAT", "en")).label, "Mathematics (UL FKKT)");
    assert.equal((await beri("/api/references?course=UNI-ULFKKT-MAT")).label, "Matematika (UL FKKT)");
    assert.equal((await beri("/api/references?program=UL-FKKT-KEM", "en")).courses[0].group, "Year 1");
  } finally {
    server.close();
  }
});
