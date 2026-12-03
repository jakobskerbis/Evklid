// P1-6: strežnik šteje zatike pri trenutni nalogi (server/stopnja-namiga.js) in pove stopničko lestvice pomoči.
import test from "node:test";
import assert from "node:assert/strict";
import { stopnjaNamiga, prosiZaPomoc, STOPNICKE, neRazume, nerazumevanjeOpomba, opombaPomoci, opombePomociOn, POMOC_TAG } from "../server/stopnja-namiga.js";
import { openDb } from "../server/db.js";
import { createApp } from "../server/app.js";
import { isHiddenNote } from "../server/skrite-opombe.js";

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
  for (const t of ["ne razumem", "Še vedno ne razumem.", "še vedno ne", "ne stekam", "ni mi jasno zakaj", "zakaj?", "A zakaj", "razlozi drugace", "Tega ne razumem. Razloži podrobneje.", "ne razumem zakaj je x^2 > 9 isto kot x > 3"])
    assert.ok(neRazume(t), t);
  for (const t of ["razumem, hvala", "hvala, zdaj ne razumem več nič", "zakaj je 2x = 4 enako x = 2? ker deliš", "x = 3", "Nova naloga: reši 3x = 9, ne razumem", "", "a".repeat(161) + " ne razumem"])
    assert.ok(!neRazume(t), t);
});

test("nerazumevanjeOpomba: šteje zaporedne prošnje, od tretje nazaj k predznanju", () => {
  assert.equal(nerazumevanjeOpomba([u("Reši 2x + 3 = 7"), a()], { besedilo: "x = 2" }), null);
  const prva = nerazumevanjeOpomba([u("Reši x^2 > 9"), a()], { besedilo: "ne razumem" });
  assert.equal(prva.zapored, 1);
  assert.match(prva.opomba, /pristop, ki ga v tem pogovoru še nisi uporabil/);
  assert.doesNotMatch(prva.opomba, /predznanju/);
  const conv = [u("Reši x^2 > 9"), a(), u("ne razumem"), a(), u("še vedno ne"), a()];
  const tretja = nerazumevanjeOpomba(conv, { besedilo: "zakaj?" });
  assert.equal(tretja.zapored, 3);
  assert.match(tretja.opomba, /že 3-krat zapored/);
  assert.match(tretja.opomba, /predznanju/);
  // Vmesni poskus prekine zaporedje.
  const prekinjeno = [u("Reši x^2 > 9"), a(), u("ne razumem"), a(), u("x > 3"), a({ error: 1 })];
  assert.equal(nerazumevanjeOpomba(prekinjeno, { besedilo: "ne razumem" }).zapored, 1);
});

test("opombaPomoci: skrita opomba z obema deloma; lestvica le v načinu A brez prošnje za rešitev", () => {
  const conv = [u("Reši 2x + 3 = 7"), a(), u("2x = 10"), a({ error: 1 })];
  const n = opombaPomoci(conv, { besedilo: "ne razumem" });
  assert.ok(n.startsWith(`<${POMOC_TAG}>`) && isHiddenNote(n));
  assert.match(n, /stopnička lestvice pomoči/);
  assert.match(n, /pristop, ki ga v tem pogovoru še nisi uporabil/);
  assert.match(n, /Te opombe ne omenjaj/);
  const b = opombaPomoci(conv, { besedilo: "ne razumem", nacin: "B" });
  assert.doesNotMatch(b, /lestvice pomoči/);
  assert.match(b, /pristop/);
  assert.doesNotMatch(opombaPomoci(conv, { besedilo: "ne razumem", resi: true }), /lestvice pomoči/);
  assert.equal(opombaPomoci([u("Reši 2x + 3 = 7"), a()], { besedilo: "x = 2" }), "");
  assert.equal(opombePomociOn({}), false);
  assert.equal(opombePomociOn({ EVKLID_KANDIDAT_KODA: "1" }), true);
  assert.equal(opombePomociOn({ EVKLID_OPOMBE_POMOCI: "1" }), true);
});

test("klepet: opomba pomoči gre modelu le z vklopom, učenec je ne vidi", async () => {
  const prej = process.env.EVKLID_OPOMBE_POMOCI;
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
    delete process.env.EVKLID_OPOMBE_POMOCI;
    await say(c.id, "Kako rešim x^2 > 9?");
    await say(c.id, "ne razumem");
    assert.ok(!zadnje().some((t) => t.includes(`<${POMOC_TAG}>`)), "izklopljeno: brez opombe");
    process.env.EVKLID_OPOMBE_POMOCI = "1";
    await say(c.id, "še vedno ne razumem");
    const notes = zadnje();
    assert.equal(notes.at(-1), "še vedno ne razumem", "učenčevo besedilo ostane zadnje");
    const op = notes.find((t) => t.startsWith(`<${POMOC_TAG}>`));
    assert.ok(op, "vklopljeno: opomba gre modelu");
    assert.match(op, /že 2-krat zapored/);
    const conv = await (await fetch(`${base}/api/conversations/${c.id}`)).json();
    assert.ok(conv.messages.every((m) => !m.text.includes(POMOC_TAG)), "učenec opombe ne vidi");
  } finally {
    if (prej === undefined) delete process.env.EVKLID_OPOMBE_POMOCI;
    else process.env.EVKLID_OPOMBE_POMOCI = prej;
    server.close();
  }
});
