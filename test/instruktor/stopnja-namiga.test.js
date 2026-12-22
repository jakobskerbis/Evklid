// P1-6: strežnik šteje zatike pri trenutni nalogi (server/instruktor/stopnja-namiga.js) in pove stopničko lestvice pomoči.
import test from "node:test";
import assert from "node:assert/strict";
import { stopnjaNamiga, prosiZaPomoc, STOPNICKE, neRazume, nerazumevanjeOpomba, opombaPomoci, opombePomociOn, POMOC_TAG, prosiZaPomocV2, delaSam, namigiV2On } from "../../server/instruktor/stopnja-namiga.js";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { isHiddenNote } from "../../server/instruktor/skrite-opombe.js";

const meta = ({ error = 0, mode = "A", topic = "linearne enačbe", done = 0, flag = "none" } = {}) => `<<META subject=MAT topic="${topic}" error=${error} mode=${mode} flag=${flag} done=${done}>>`;
const u = (text) => ({ role: "user", text });
const a = (m) => ({ role: "assistant", text: `Poglejva.\n${meta(m)}` });

test("brez zatika ni opombe (brez dodatnih žetonov)", () => {
  assert.equal(stopnjaNamiga([]), null);
  assert.equal(stopnjaNamiga([u("Reši 2x + 3 = 7"), a()]), null);
  assert.equal(stopnjaNamiga([u("2x = 4"), a({ error: 0 })], { besedilo: "x = 2" }), null);
});

test("šteje zaporedne zatike: napačen korak ali prošnja za pomoč", () => {
  const conv = [u("Reši 2x + 3 = 7"), a(), u("2x = 10"), a({ error: 1 }), u("ne vem"), a({ error: 0 })];
  const r = stopnjaNamiga(conv);
  assert.equal(r.zatikov, 2);
  assert.equal(r.stopnicka, 3);
  assert.match(r.opomba, /zataknil že 2-krat/);
  assert.match(r.opomba, /3\. stopnička/);
  assert.match(r.opomba, /ne izdaj končnega rezultata/);
  // trenutna prošnja za pomoč
  const z = stopnjaNamiga(conv, { besedilo: "Daj mi namig" });
  assert.match(z.opomba, /zdaj prosi za pomoč/);
  const prvi = stopnjaNamiga([u("Reši 2x + 3 = 7"), a()], { besedilo: "pomagaj" });
  assert.deepEqual([prvi.zatikov, prvi.stopnicka], [0, 1]);
});

test("stopnička ne preseže zadnje (4)", () => {
  const conv = [u("naloga"), a()];
  for (let i = 0; i < 7; i++) conv.push(u("x = 9"), a({ error: 1 }));
  const r = stopnjaNamiga(conv);
  assert.equal(r.zatikov, 7);
  assert.equal(r.stopnicka, STOPNICKE.length);
});

test("štetje se ustavi pri pravilnem koraku, done=1, načinu B, oznaki, drugi temi in brez META", () => {
  const za = [u("x = 9"), a({ error: 1 })];
  assert.equal(stopnjaNamiga([u("x"), a({ error: 1 }), u("2x = 4"), a({ error: 0 }), ...za]).zatikov, 1, "pravilen korak");
  assert.equal(stopnjaNamiga([u("x"), a({ error: 1 }), u("povzetek"), a({ done: 1 }), ...za]).zatikov, 1, "done");
  assert.equal(stopnjaNamiga([u("x"), a({ error: 1 }), u("reši"), a({ mode: "B" }), ...za]).zatikov, 1, "način B");
  assert.equal(stopnjaNamiga([u("x"), a({ error: 1, topic: "ulomki" }), ...za]).zatikov, 1, "druga tema");
  assert.equal(stopnjaNamiga([u("x"), { role: "assistant", text: "brez meta" }, ...za]).zatikov, 1, "brez META");
  assert.equal(stopnjaNamiga([u("x"), a({ error: 1, flag: "offtopic" }), ...za]).zatikov, 1, "oznaka");
  assert.equal(stopnjaNamiga([u("x"), a({ mode: "B", error: 1 })]), null);
});

test("vsebina API in že prebrana META", () => {
  const api = [{ role: "user", content: [{ type: "text", text: "ne razumem" }] }, { role: "assistant", content: [{ type: "text", text: `Hm.\n${meta()}` }] }];
  assert.equal(stopnjaNamiga(api).zatikov, 1);
  assert.equal(stopnjaNamiga([u("x = 1"), { role: "assistant", meta: { error: 1, mode: "A", flag: "none", done: 0, topic: null } }]).zatikov, 1);
});

test("prošnja za pomoč: le izrecna prošnja, ne zahvala ali poskus (pregled 2 in 3)", () => {
  for (const x of ["ne vem", "nevem", "Ne vem.", "ne vem več", "ne štekam", "ne kapiram", "nimam pojma", "namig prosim", "pomagaj", "Pomagaj mi prosim", "Daj mi namig", "rabim pomoč", "a lahko pomagaš?", "ne razumem", "kako naprej?", "zataknil sem se", "hint"]) assert.ok(prosiZaPomoc(x), x);
  for (const x of ["x = 3", "pomočnik je rekel 5", "Hvala za pomoč!", "Super, hvala za pomoč, razumem", "Vem, da ne gre tako.", "Ne vidim napake, mislim da je prav", "Ne znam si predstavljati, a mislim da je sila teže", "ne vem ali je prav, mislim da je rezultat dve tretjini", "ne vem, če je prav: x = 3", "ne vem, če je prav, ampak najprej odštejem tri na obeh straneh in delim z dve, tako dobim rešitev"]) assert.ok(!prosiZaPomoc(x), x);
});

test("nova naloga ustavi štetje (pregled 2)", () => {
  const conv = [u("Reši 2x + 3 = 7"), a(), u("x = 9"), a({ error: 1 }), u("ne vem"), a(), u("x = 1"), a({ error: 1 })];
  assert.equal(stopnjaNamiga(conv).zatikov, 3);
  const nova = [...conv, u("Nova naloga: 3x - 1 = 8. x = 2"), a({ error: 1 })];
  const r = stopnjaNamiga(nova);
  assert.deepEqual([r.zatikov, r.stopnicka], [1, 2], "prvi poskus nove naloge šteje, prejšnja naloga ne");
  assert.equal(stopnjaNamiga(conv, { besedilo: "Naslednja naloga: reši 5x = 20" }), null);
  const slika = [...conv, { role: "user", content: [{ type: "image" }, { type: "text", text: "to" }] }, a({ error: 1 })];
  assert.equal(stopnjaNamiga(slika).zatikov, 1);
});

test("skrite opombe strežnika ne štejejo k učenčevemu besedilu", () => {
  const opomba = "<nacin>" + "x".repeat(300) + "</nacin>";
  const api = [{ role: "user", content: [{ type: "text", text: opomba }, { type: "text", text: "ne vem" }] }, { role: "assistant", content: [{ type: "text", text: `Hm.\n${meta()}` }] }];
  assert.equal(stopnjaNamiga(api)?.zatikov, 1);
});

// F4 (načrt »Dvig AI-inštruktorja na 8,8«, j 3. 12. 2026): zaporedno nerazumevanje in vklop v klepetu.
test("neRazume: kratka prošnja za drugačno razlago, ne zahvala, poskus ali nova naloga", () => {
  for (const t of ["ne razumem", "Še vedno ne razumem.", "še vedno ne", "ne stekam", "mi ni jasno", "ni mi jasno zakaj", "nisem razumela", "razlozi drugace", "Tega ne razumem dobro. Razloži podrobneje, korak za korakom.", "I don't really understand this. Explain it in more detail, step by step.", "Ovo ne razumijem dobro. Objasni detaljnije, korak po korak.", "ne razumem, zakaj se znak obrne"])
    assert.ok(neRazume(t), t);
  for (const t of ["razumem, hvala", "hvala, zdaj ne razumem več nič", "zakaj?", "ni mi jasno, ali je x = 2 prav", "še vedno ne dobim 5", "se vedno ne gre", "x = 3? ali še vedno ne?", "Nova naloga: reši 3x = 9, ne razumem", "", "a".repeat(161) + " ne razumem"])
    assert.ok(!neRazume(t), t);
});

test("nerazumevanjeOpomba: šteje zaporedne prošnje, ob drugi zapored nazaj k predznanju; golo »zakaj?« le za nerazumevanjem", () => {
  assert.equal(nerazumevanjeOpomba([u("Reši 2x + 3 = 7"), a()], { besedilo: "x = 2" }), null);
  assert.equal(nerazumevanjeOpomba([u("Reši 4x > 8"), a()], { besedilo: "zakaj?" }), null, "golo vprašanje po razlogu");
  const prva = nerazumevanjeOpomba([u("Reši 4x > 8"), a()], { besedilo: "ne razumem" });
  assert.equal(prva.zapored, 1);
  assert.match(prva.opomba, /pristop, ki ga v tem pogovoru še nisi uporabil/);
  assert.doesNotMatch(prva.opomba, /predznanju/);
  const druga = nerazumevanjeOpomba([u("Reši 4x > 8"), a(), u("ne razumem"), a()], { besedilo: "zakaj?" });
  assert.equal(druga.zapored, 2);
  assert.match(druga.opomba, /že 2-krat zapored/);
  assert.match(druga.opomba, /predznanju/);
  const tretja = nerazumevanjeOpomba([u("Reši 4x > 8"), a(), u("ne razumem"), a(), u("še vedno ne"), a()], { besedilo: "mi ni jasno" });
  assert.equal(tretja.zapored, 3);
  // Vmesni poskus prekine zaporedje.
  const prekinjeno = [u("Reši 4x > 8"), a(), u("ne razumem"), a(), u("x > 4"), a({ error: 1 })];
  assert.equal(nerazumevanjeOpomba(prekinjeno, { besedilo: "ne razumem" }).zapored, 1);
});

test("opombaPomoci: ob »ne razumem« nov pristop brez stopničke, sicer lestvica (način A); OŠ 1.–5. začne pri 2. stopnički", () => {
  const conv = [u("Reši 2x + 3 = 7"), a(), u("2x = 10"), a({ error: 1 })];
  const n = opombaPomoci(conv, { besedilo: "ne razumem" });
  assert.ok(n.startsWith(`<${POMOC_TAG}>`) && isHiddenNote(n));
  assert.match(n, /pristop, ki ga v tem pogovoru še nisi uporabil/);
  assert.doesNotMatch(n, /stopnička/, "poziv ima za »ne razumem« svoje pravilo");
  assert.match(n, /Končnega rezultata ne izdaj/);
  assert.match(n, /Te opombe ne omenjaj/);
  const l = opombaPomoci(conv, { besedilo: "ne vem" });
  assert.match(l, /2\. stopnička lestvice pomoči/);
  assert.match(opombaPomoci(conv, { besedilo: "ne vem", nizjiRazredi: true }), /3\. stopnička/);
  assert.match(opombaPomoci([u("Koliko je 3 + 4?"), a()], { besedilo: "pomagaj", nizjiRazredi: true }), /2\. stopnička/);
  const b = opombaPomoci(conv, { besedilo: "ne razumem", nacin: "B" });
  assert.match(b, /pristop/);
  assert.doesNotMatch(b, /Končnega rezultata/);
  assert.equal(opombaPomoci(conv, { besedilo: "ne vem", nacin: "B" }), "");
  assert.equal(opombaPomoci(conv, { besedilo: "ne vem", resi: true }), "");
  assert.equal(opombaPomoci([u("Reši 2x + 3 = 7"), a()], { besedilo: "x = 2" }), "");
  assert.equal(opombePomociOn({}), true, "privzeto vklopljeno (j 3. 12.)");
  assert.equal(opombePomociOn({ EVKLID_OPOMBE_POMOCI: "0" }), false);
  assert.equal(opombePomociOn({ EVKLID_OPOMBE_POMOCI: "0", EVKLID_KANDIDAT_KODA: "1" }), true);
});

test("klepet: opomba pomoči gre modelu le z vklopom, učenec je ne vidi", async () => {
  const prej = [process.env.EVKLID_OPOMBE_POMOCI, process.env.EVKLID_KANDIDAT_KODA];
  delete process.env.EVKLID_KANDIDAT_KODA;
  const store = openDb(":memory:");
  const seen = [];
  const streamFn = async ({ messages, onText }) => {
    seen.push(messages);
    const text = `Poglejva drugače.\n<<META subject=MAT topic="neenačbe" error=0 mode=A flag=none>>`;
    onText(text);
    return { content: [{ type: "text", text }], text, stopReason: "end_turn", usage: { input_tokens: 10, output_tokens: 5 } };
  };
  const app = createApp(store, { streamFn });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const call = (method, p, body) => fetch(base + p, { method, headers: { "Content-Type": "application/json" }, body: JSON.stringify(body) });
  const say = async (cid, text) => (await call("POST", `/api/conversations/${cid}/messages`, { text })).text();
  const zadnje = () => seen.at(-1).at(-1).content.filter((b) => b.type === "text").map((b) => b.text);
  try {
    const s = await (await call("POST", "/api/students", { name: "Eva", settings: { curriculum_level: "2. letnik", solving_mode: "A" } })).json();
    const c = await (await call("POST", `/api/students/${s.id}/conversations`, {})).json();
    process.env.EVKLID_OPOMBE_POMOCI = "0";
    await say(c.id, "Kako rešim x^2 > 9?");
    await say(c.id, "ne razumem");
    assert.ok(!zadnje().some((t) => t.includes(`<${POMOC_TAG}>`)), "izklopljeno: brez opombe");
    delete process.env.EVKLID_OPOMBE_POMOCI; // privzeto vklopljeno
    await say(c.id, "še vedno ne razumem");
    const notes = zadnje();
    assert.equal(notes.at(-1), "še vedno ne razumem", "učenčevo besedilo ostane zadnje");
    const op = notes.find((t) => t.startsWith(`<${POMOC_TAG}>`));
    assert.ok(op, "vklopljeno: opomba gre modelu");
    assert.match(op, /že 2-krat zapored/);
    const conv = await (await fetch(`${base}/api/conversations/${c.id}`)).json();
    assert.ok(conv.messages.every((m) => !m.text.includes(POMOC_TAG)), "učenec opombe ne vidi");
    // Gumb »Razloži podrobneje« (deep): brez opombe, izbira modela in rezerva ostaneta kot pred vklopom.
    await call("POST", `/api/conversations/${c.id}/messages`, { text: "Razloži podrobneje.", deep: true });
    assert.equal(zadnje().at(-1), "Razloži podrobneje.");
    assert.ok(!zadnje().some((t) => t.includes(`<${POMOC_TAG}>`)), "gumb: brez opombe");
    // Fotografija nove naloge: lestvica in štetje se začneta znova, brez opombe.
    const img = { media_type: "image/png", data: "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==" };
    await call("POST", `/api/conversations/${c.id}/messages`, { text: "ne razumem", image: img });
    assert.ok(!zadnje().some((t) => t.includes(`<${POMOC_TAG}>`)), "slika: brez opombe");
  } finally {
    for (const [k, v] of [["EVKLID_OPOMBE_POMOCI", prej[0]], ["EVKLID_KANDIDAT_KODA", prej[1]]]) {
      if (v === undefined) delete process.env[k];
      else process.env[k] = v;
    }
    server.close();
  }
});

test("namigi v2 (izklopljeno brez stikala): »ne vem kje …« je prošnja, prejšnji namig se ne ponovi, »bom sam« utiša lestvico", () => {
  const on = { EVKLID_NAMIGI_V2: "1" };
  const A = (e) => ({ role: "assistant", content: `x\n<<META subject=MAT topic="enačbe" error=${e} mode=A flag=none>>` });
  const conv = [{ role: "user", content: "Oče je 3-krat starejši od sina." }, A(0), { role: "user", content: "a je sin x?" }, A(0), { role: "user", content: "3x + 12 = 2x?" }, A(1)];
  for (const t of ["ne vem kje je napaka", "ne vem kako se dela z vsaj", "aha ne vem kaj naj"]) assert.ok(prosiZaPomocV2(t), t);
  for (const t of ["ne vem, če je prav", "ne vem ali je x prav", "ne vem še", "ne vem kaj naj s 3^(x+1)", "hvala, ne vem več"]) assert.ok(!prosiZaPomocV2(t), t);
  const v2 = opombaPomoci(conv, { besedilo: "ne vem kje je napaka", env: on });
  assert.match(v2, /Učenec zdaj prosi za pomoč/);
  assert.match(v2, /ne ponovi istega vprašanja/);
  // Brez stikala ostane kot doslej (živo besedilo se ne spremeni brez j-jeve kartice).
  const prej = opombaPomoci(conv, { besedilo: "ne vem kje je napaka", env: {} });
  assert.match(prej, /Če se zatakne tudi zdaj/);
  assert.doesNotMatch(prej, /ne ponovi istega|dela sam/);
  assert.equal(namigiV2On({}), false);
  assert.equal(namigiV2On({ EVKLID_KANDIDAT_KODA: "1" }), true);
  // Brez zatika: brez dodatka o prejšnjem namigu.
  assert.doesNotMatch(opombaPomoci([{ role: "user", content: "x" }, A(0)], { besedilo: "ne vem", env: on }), /Prejšnji namig/);
  // 4. stopnička (korak skupaj z njim): brez prepovedi zapisa koraka.
  const stiri = [...conv, { role: "user", content: "ne vem" }, A(1), { role: "user", content: "ne vem" }, A(1)];
  assert.doesNotMatch(opombaPomoci(stiri, { besedilo: "ne vem", env: on }), /Prejšnji namig/);
  // Učenec dela sam: kratka potrditev namesto lestvice; prošnja za pomoč ali nova naloga to prekliče.
  const sam = [{ role: "user", content: "Ploščina med y = x^2 - 2x in y = x. Rezultat bom izračunal sam, samo povej, če je pristop ok." }, A(0)];
  assert.ok(delaSam(sam, { besedilo: "Na [0, 3] je premica zgoraj." }));
  assert.match(opombaPomoci(sam, { besedilo: "ne rabim namiga, bom sam. ok?", env: on }), /povedal, da dela sam/);
  assert.equal(opombaPomoci(sam, { besedilo: "ne rabim namiga, bom sam. ok?", env: {} }), "");
  assert.ok(!delaSam(sam, { besedilo: "ne vem kako naprej" }));
  assert.ok(!delaSam([...sam, { role: "user", content: "Nova naloga: reši 2x = 4." }, A(0)], { besedilo: "a je x = 2?" }));
  assert.ok(!delaSam([], { besedilo: "to je samo primer" }));
  // Pregled #1403: lažno pozitivni primeri ne utišajo pomoči.
  for (const t of ["brez pomoči tega ne znam", "brez pomoči ne bom zmogel", "samo mi povej kako naprej", "samo povej, kaj je naslednji korak", "Kaj bom izračunal najprej?", "Kako bom sam vedel, ali je prav?", "Ali bom sama zmogla?", "Če bom sam, ne bom znal", "samo še to", "sama sem rešila x=2"]) assert.ok(!delaSam([], { besedilo: t }), t);
  for (const t of ["samo povej, če je prav", "ne rabim pomoč", "bom kar sama"]) assert.ok(delaSam([], { besedilo: t }), t);
  for (const t of ["Ne vem točno, ampak mislim da je pozitivno", "ne vem zakaj, ampak dobim negativno", "ne vem al je prav", "ne vem pa", "ne rabim pomoč"]) assert.ok(!prosiZaPomocV2(t), t);
  for (const t of ["ne vem, kje je napaka", "aha, ne vem kje"]) assert.ok(prosiZaPomocV2(t), t);
  // Izjava velja le za nalogo, pri kateri je bila dana: nova naloga zdaj, done=1 ali druga tema jo končajo.
  const h = [{ role: "user", content: "Reši 2x+3=7, bom sam." }, A(0)];
  assert.ok(delaSam(h, { besedilo: "a je x = 2?" }));
  assert.ok(!delaSam(h, { besedilo: "Nova naloga: reši 3x = 9" }));
  const konec = { role: "assistant", content: `x\n<<META subject=MAT topic="enačbe" error=0 mode=A flag=none done=1>>` };
  assert.ok(!delaSam([...h, { role: "user", content: "x = 2" }, konec], { besedilo: "kaj pa 3x-1=8?" }));
  const ulomki = { role: "assistant", content: `x\n<<META subject=MAT topic="ulomki" error=0 mode=A flag=none>>` };
  assert.ok(!delaSam([...h, { role: "user", content: "x" }, ulomki], { besedilo: "a" }));
  // Drugi pregled #1403: znak, da pomoč potrebuje, izjavo prekliče; »pomagaj« ostane prošnja.
  for (const t of ["ne bom sam zmogel", "tega ne bom sam", "sam bom težko rešil", "a bom sam to rešil?", "kdaj bom sam znal", "ne rabim pomoči, samo ne vem kako naprej", "samo povej, ali je prav, ker ne vem kako naprej", "pomagaj, ne bom sam"]) assert.ok(!delaSam([], { besedilo: t }), t);
  for (const t of ["pomagaj, ne bom sam", "ne vem. kje je napaka", "ne vem - kje", "Ja ne vem kako"]) assert.ok(prosiZaPomocV2(t), t);
  assert.ok(!prosiZaPomocV2("ne vemo"));
  // Zatiki med samostojnim delom ne štejejo: prva prošnja po izjavi je 1. stopnička, brez dodatka.
  const samNap = [...h, { role: "user", content: "x = 3" }, A(1), { role: "user", content: "x = 4" }, A(1)];
  const pr = stopnjaNamiga(samNap, { besedilo: "ne vem", env: on });
  assert.deepEqual([pr.zatikov, pr.stopnicka], [0, 1]);
  assert.doesNotMatch(pr.opomba, /Prejšnji namig/);
  assert.match(opombaPomoci(sam, { besedilo: "bom sam", env: on }), /brez pravilnega rezultata[\s\S]*Ne izdaj končnega rezultata/);
  // Dodatek o prejšnjem namigu le ob prošnji za pomoč, ne ob poskusu.
  assert.doesNotMatch(opombaPomoci(conv, { besedilo: "x = 12", env: on }), /Prejšnji namig/);
  // Način B ali »Reši«: brez opombe o samostojnem delu.
  assert.equal(opombaPomoci(sam, { besedilo: "bom sam", nacin: "B", env: on }), "");
});
