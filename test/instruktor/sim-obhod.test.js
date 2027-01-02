import test from "node:test";
import assert from "node:assert/strict";
import { FUNKCIJE, PODROCJA, findFunkcije } from "../../sim/obhod/funkcije.js";
import { UPORABNIKI, findUporabniki, perspektiva } from "../../sim/obhod/uporabniki.js";
import { agentSystemPrompt, korakPrompt, elementIzDrevesa, naslednjiKorak, oceniFunkcijo, povzemi, DEJANJA } from "../../sim/obhod/agent.js";
import { contextOptions } from "../../sim/obhod/brskalnik.js";
import { povzetekObhoda, primerjajObhod, markdownObhod, htmlObhod, dnevnikMarkdown, celica } from "../../sim/obhod/porocilo.js";
import { funkcijeZa } from "../../sim/obhod/run.js";
import { setClient, setEngine } from "../../sim/llm.js";

const KORAKI = ["pojdi", "zavihek", "klik", "vpisi", "tipka", "cakaj"];

test("obhod: katalog funkcij je popoln in veljaven", () => {
  assert.equal(new Set(FUNKCIJE.map((f) => f.id)).size, FUNKCIJE.length);
  for (const f of FUNKCIJE) {
    for (const k of ["id", "ime", "podrocje", "cilj", "vidno"]) assert.ok(f[k], `${f.id}.${k}`);
    assert.ok(PODROCJA[f.podrocje], `${f.id}: neznano področje ${f.podrocje}`);
    assert.ok(f.vloge.length, f.id);
    assert.ok(f.novo === null || /^\d{4}-\d{2}$/.test(f.novo), `${f.id}.novo`);
    for (const k of f.pot) assert.ok(KORAKI.includes(Object.keys(k)[0]), `${f.id}: neznan korak ${JSON.stringify(k)}`);
  }
  // Vsako področje ima vsaj eno funkcijo; izbor po področju in po id-ju.
  for (const p of Object.keys(PODROCJA)) assert.ok(FUNKCIJE.some((f) => f.podrocje === p), p);
  assert.deepEqual(findFunkcije("kalkulator,skener").map((f) => f.id), ["kalkulator", "kalkulator-samostojen", "skener"]);
  assert.ok(findFunkcije("orodja").every((f) => f.podrocje === "orodja"));
  assert.throws(() => findFunkcije("neobstaja"));
});

test("obhod: uporabniki pokrijejo vse funkcije in veliko perspektiv", () => {
  assert.equal(new Set(UPORABNIKI.map((u) => u.id)).size, UPORABNIKI.length);
  const ids = new Set(FUNKCIJE.map((f) => f.id));
  for (const u of UPORABNIKI) {
    for (const k of ["ime", "starost", "vloga", "opis", "tehnika", "naprava", "zacetek"]) assert.ok(u[k], `${u.id}.${k}`);
    assert.ok(["OSNOVNA_SOLA", "SREDNJA_SOLA", "UNIVERZA"].includes(u.profil[0]), u.id);
    assert.ok(u.pomembno.length, u.id);
    for (const f of u.funkcije) assert.ok(ids.has(f), `${u.id}: neznana funkcija ${f}`);
  }
  // Vsaka funkcija kataloga je v izboru vsaj enega uporabnika (privzeti obhod pokrije cel Evklid).
  const pokrite = new Set(UPORABNIKI.flatMap((u) => u.funkcije));
  assert.deepEqual([...ids].filter((f) => !pokrite.has(f)), []);
  // Perspektive: vse vloge, vse naprave, dostopnost.
  for (const v of ["ucenec", "dijak", "student", "stars", "ucitelj", "obiskovalec"]) assert.ok(UPORABNIKI.some((u) => u.vloga === v), v);
  for (const n of ["telefon", "tablica", "racunalnik"]) assert.ok(UPORABNIKI.some((u) => u.naprava === n), n);
  for (const d of ["bralnik", "tipkovnica", "povecava", "vid", "pocasno"]) assert.ok(UPORABNIKI.some((u) => u.dostopnost?.[d]), d);
  assert.match(perspektiva(findUporabniki("ana")[0]), /bralnik zaslona, samo tipkovnica/);
  assert.throws(() => findUporabniki("neobstaja"));
  // --vse-funkcije: vse funkcije vloge in stopnje (fakultetne lekcije samo za UNI).
  const [gal, nik] = findUporabniki("gal,nik");
  assert.ok(funkcijeZa(gal, null, true).some((f) => f.id === "fakultetne-lekcije"));
  assert.ok(!funkcijeZa(nik, null, true).some((f) => f.id === "fakultetne-lekcije"));
  assert.deepEqual(funkcijeZa(nik, findFunkcije("kalkulator,ucbenik")).map((f) => f.id), ["ucbenik", "kalkulator"]);
});

test("obhod: naprava, povečava, jezik in tema v brskalniku", () => {
  const [vesna, liam, rok, gal] = findUporabniki("vesna,liam,rok,gal");
  const v = contextOptions(vesna);
  assert.equal(v.viewport.width, 195); // telefon 390 px pri 200 %
  assert.equal(v.deviceScaleFactor, 4);
  assert.equal(v.hasTouch, true);
  assert.equal(contextOptions(liam).locale, "en-GB");
  assert.equal(contextOptions(liam).timezoneId, "Europe/London");
  assert.equal(contextOptions(rok).colorScheme, "dark");
  assert.equal(contextOptions(rok).reducedMotion, "reduce");
  assert.equal(contextOptions(gal).isMobile, false);
});

test("obhod: pozivi AI uporabnika iz perspektive", () => {
  const [ana, marko, maja] = findUporabniki("ana,marko,maja");
  assert.match(agentSystemPrompt(ana), /SAMO iz drevesa dostopnosti/);
  assert.match(agentSystemPrompt(marko), /Dejanje »klik« ti ni na voljo/);
  assert.match(agentSystemPrompt(maja), /»klik« pomeni tap/);
  const drevo = '- main [ref=e1]:\n  - button "Naprej" [ref=e7] [cursor=pointer]\n  - textbox "Odgovor" [ref=e8]';
  assert.equal(elementIzDrevesa(drevo, "e7"), 'button "Naprej"');
  assert.equal(elementIzDrevesa(drevo, "e99"), "");
  const p = korakPrompt({ f: findFunkcije("vadnica")[0], snap: { url: "/", naslov: "Evklid", pogled: "view-path", fokus: null, drevo }, koraki: [{ i: 1, url: "/", dejanje: "klik", ref: "e3", element: 'button "Začni"', ok: false, sporocilo: "prekrit" }], i: 2, max: 14, opomba: "Prejšnje dejanje ni uspelo." });
  assert.match(p, /Reši vsaj dve nalogi/);
  assert.match(p, /NI USPELO: prekrit/);
  assert.match(p, /korak 2 od največ 14/);
  assert.ok(DEJANJA.includes("obupam"));
});

function fakeClient(responder) {
  const calls = [];
  return {
    calls,
    beta: { messages: { stream: (params) => (calls.push(params), { finalMessage: async () => ({ stop_reason: "end_turn", model: params.model, usage: { input_tokens: 1000, output_tokens: 100 }, content: [{ type: "text", text: JSON.stringify(responder(params)) }] }) }) } },
  };
}

test("obhod: korak, ocena in povzetek prek modela (strukturiran JSON), poročilo", async () => {
  const [ana] = findUporabniki("ana");
  const [f] = findFunkcije("vadnica");
  const client = fakeClient((params) => {
    const props = params.output_config.format.schema.properties;
    if (props.dejanje) return { misel: "Gumb nima imena.", dejanje: "tipka", ref: "", besedilo: "Tab", opazke: [{ vrsta: "dostopnost", opis: "Gumb brez imena" }] };
    if (props.uspelo) return { uspelo: "delno", ocena: 2, vtis: "Nisem našla oddaje.", dobro: ["Naloga je kratka."], tezave: [{ resnost: "visoka", vrsta: "dostopnost", opis: "Gumb za oddajo brez imena.", kje: "Vadnica, gumb ob polju", predlog: "aria-label »Preveri odgovor«." }], predlogi: ["Obvestilo o pravilnem odgovoru v aria-live."] };
    return { povzetek: "Bralnik zaslona obtiči pri oddaji.", predlogi: [{ funkcija: "vadnica", predlog: "Poimenuj gumb za oddajo.", zakaj: "Ana ni mogla oddati.", kdo: ["ana-bralnik"], resnost: "visoka", trud: "majhen" }] };
  });
  setEngine("api");
  setClient(client);
  try {
    const snap = { url: "/", naslov: "Evklid", pogled: "view-topic", fokus: null, drevo: '- button [ref=e2]' };
    const d = await naslednjiKorak({ u: ana, f, snap, koraki: [], i: 1, max: 5, model: "claude-opus-5-5", effort: "low" });
    assert.equal(d.dejanje, "tipka");
    assert.ok(client.calls[0].system[0].text.includes("Ana"));
    const rez = { funkcija: f.id, uporabnik: ana.id, koraki: [{ i: 1, url: "/", pogled: "view-topic", misel: d.misel, dejanje: "tipka", besedilo: "Tab", opazke: d.opazke, ok: true }], najdbe: [{ id: "axe:button-name", vir: "axe-core", resnost: "visoka", opis: "Buttons must have discernible text", primeri: ["#oddaj"], stevilo: 2, wcag: "4.1.2", zasloni: ["view-topic"] }], dogodki: [{ vrsta: "HTTP", opis: "500 POST /api/x", url: "/" }], slike: [], dosezeno: true, konec: "uporabnik je obupal", cost: 0, casKoraka: 300, najdaljse: 900 };
    rez.ocena = await oceniFunkcijo({ u: ana, f, rezultat: rez, model: "claude-opus-5-5", effort: "high", mock: true });
    assert.equal(rez.ocena.ocena, 2);
    assert.match(client.calls[1].messages[0].content, /Buttons must have discernible text/);
    assert.match(client.calls[1].messages[0].content, /500 POST/);
    const pov = await povzemi({ rezultati: [rez], model: "claude-opus-5-5", effort: "high" });
    assert.equal(pov.predlogi[0].funkcija, "vadnica");

    const meta = { zacetek: "2027-01-02", aplikacija: "lokalno", model: "m", ocenjevalec: "o", axe: true, uporabniki: [{ id: ana.id, ime: ana.ime, starost: 16, vloga: "dijak", perspektiva: perspektiva(ana) }], povzetekAi: pov };
    const s = povzetekObhoda([rez], meta);
    const fv = s.funkcije.find((x) => x.id === "vadnica");
    assert.equal(fv.povprecnaOcena, 2);
    assert.equal(fv.obupali, 1);
    assert.equal(s.dostopnost[0].id, "axe:button-name");
    assert.ok(s.nepreizkuseno.includes("kalkulator"));
    assert.equal(s.uporabniki[0].obupal[0], "vadnica");
    const md = markdownObhod(s, null);
    assert.match(md, /Prednostni predlogi izboljšav/);
    assert.match(md, /Poimenuj gumb za oddajo/);
    assert.match(md, /Gumb za oddajo brez imena/);
    const html = htmlObhod(s, null, [rez]);
    assert.match(html, /<table>/);
    assert.ok(!html.includes("<script"));
    assert.match(dnevnikMarkdown(ana, [rez]), /Gumb brez imena/);
    // Primerjava: boljša ocena, odpravljena najdba.
    const s2 = povzetekObhoda([{ ...rez, najdbe: [], ocena: { ...rez.ocena, ocena: 4 } }], meta);
    const cmp = primerjajObhod(s2, s);
    assert.equal(cmp.funkcije[0].razlika, 2);
    assert.deepEqual(cmp.odpravljeneNajdbe, ["axe:button-name"]);
    assert.match(markdownObhod(s2, cmp), /Odpravljene najdbe: axe:button-name/);
  } finally {
    setClient(null);
  }
});

test("obhod: celica tabele ubeži poševnice in navpičnice (CodeQL), HTML jih vrne", () => {
  assert.equal(celica("a|b\\c\nd"), "a\\|b\\\\c d");
  const meta = { uporabniki: [], povzetekAi: { povzetek: "-", predlogi: [{ funkcija: "vadnica", predlog: "x | y \\ z", zakaj: "-", kdo: [], resnost: "nizka", trud: "majhen" }] } };
  const html = htmlObhod(povzetekObhoda([], meta), null, []);
  assert.match(html, /<td>x \| y \\ z<\/td>/);
});
