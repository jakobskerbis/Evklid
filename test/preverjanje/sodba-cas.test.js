// Sodba s SymPy (server/preverjanje/sodba-cas.js, naloga.js), j 6. 12. 2026: pokritost matematičnega preverjanja.
// Privzeto vklopljeno (EVKLID_SODBA_CAS=0 izklopi). Načelo: nikoli lažna potrditev; ob dvomu brez sodbe.
import { test, after } from "node:test";
import assert from "node:assert/strict";
import { casAvailable, casStop, casCheck, casIzpadi } from "../../server/cas.js";
import { presolve, looksLikeTask } from "../../server/live-check.js";
import { stepVerdict } from "../../server/sodba-koraka.js";
import { vSympy, deliTrditev, razdeliSporocilo, prepoznajNalogo } from "../../server/preverjanje/naloga.js";
import { sodbaCas, sodbaKlepeta, sodbaCasOn, besedniKoraki, zabeleziSodbo, SODBE_KV, _oblika } from "../../server/preverjanje/sodba-cas.js";
import { generiraj } from "../../scripts/meritve/generiraj-sodbe.mjs";
import { nabori, izmeriCas, povzemiCas } from "../../scripts/meritve/pokritost-sodbe.mjs";

const HAVE = await casAvailable();
after(() => casStop());
const skip = !HAVE && "SymPy ni na voljo";

// --- branje zapisa (brez SymPy) ---
test("vSympy: slovenski zapis", () => {
  const v = (x) => vSympy(x)?.replace(/\s+/g, "");
  assert.equal(v("2,5 · 4"), "2.5*4");
  assert.equal(v("−3x + 1"), v("-3x + 1")); // U+2212 (lastnik kalkulatorja, 6. 12.)
  assert.equal(v("6/8 : 4/9"), "(6/8)/(4/9)"); // ulomkova črta veže močneje kot »:«
  assert.equal(v("6/8 ÷ 4/9"), "(6/8)/(4/9)");
  assert.equal(vSympy("2 1/2 + 1"), null); // mešano število (AUDIT-105): brez sodbe
  assert.equal(vSympy("1,2,3"), null);
  assert.match(vSympy("log(x) + 1"), /^lg\(/); // »log« je desetiški
});

test("deliTrditev: predznak ostane, alineja ne; puščica loči; pogoj je označen", () => {
  const d = deliTrditev("-x - 3y = 14\n- x = 3");
  assert.equal(d[0].zapis, "-x - 3y = 14");
  assert.equal(d[1].zapis, "x = 3");
  assert.deepEqual(deliTrditev("x = (7 ± 3)/2 → x = 5").map((x) => x.zapis), ["x = (7 ± 3)/2", "x = 5"]);
  const p = deliTrditev("pogoj: x > 1\nx = 7/3");
  assert.equal(p[0].pogoj, true);
  assert.ok(!p[1].pogoj);
});

test("razdeliSporocilo (AUDIT-119): glagol, prva oseba, gola enačba, pripone", () => {
  assert.equal(razdeliSporocilo("Izračunaj 6 : 1/2. Dobil sem 3. Je prav?").n.vrsta, "vrednost");
  assert.equal(razdeliSporocilo("Odvajam f(x) = x^3\nf'(x) = 3x^2").n.vrsta, "odvod");
  const g = razdeliSporocilo("4^(x+1) = 8^(x-1)\n\n(2^2)^(x+1) = (2^3)^(x-1)\nx = 5");
  assert.equal(g.n.vrsta, "enacba");
  assert.equal(g.implicitna, true);
  assert.equal(razdeliSporocilo("tan x = √3, vse rešitve\nx = π/3 + kπ").n.vrsta, "enacba");
  assert.match(razdeliSporocilo("sin 2x = 1/2 na [0, 2π)\nx = π/12").n.obm, /^\[0, 2\*?pi\)$/);
  // že rešena oblika ali definicija funkcije ni naloga
  assert.equal(razdeliSporocilo("x = 5\nx + 1 = 6"), null);
  assert.equal(razdeliSporocilo("f(x) = x^2\nf(2) = 4"), null);
});

test("besedni korak postopka se prepozna", () => {
  assert.deepEqual(besedniKoraki("prečrtam 9 zgoraj in spodaj\n19/95 = 1/5\nje prav?"), ["prečrtam 9 zgoraj in spodaj"]);
  assert.deepEqual(besedniKoraki("3x = 6\nx = 2"), []);
});

test("stikalo je privzeto vklopljeno, EVKLID_SODBA_CAS=0 izklopi", () => {
  const prej = process.env.EVKLID_SODBA_CAS;
  delete process.env.EVKLID_SODBA_CAS;
  assert.equal(sodbaCasOn(), true, "privzeto vklopljeno");
  process.env.EVKLID_SODBA_CAS = "0";
  assert.equal(sodbaCasOn(), false);
  process.env.EVKLID_SODBA_CAS = "1";
  assert.equal(sodbaCasOn(), true);
  if (prej === undefined) delete process.env.EVKLID_SODBA_CAS;
  else process.env.EVKLID_SODBA_CAS = prej;
});

test("zabeleziSodbo: anonimen dnevni števec brez besedila", () => {
  const rows = new Map();
  const db = { prepare: (sql) => ({ get: (k) => (rows.has(k) ? { value: rows.get(k) } : undefined), run: (k, v) => rows.set(k, v) }) };
  zabeleziSodbo(db, { vir: "prvo", status: "napaka", ms: 12 });
  zabeleziSodbo(db, { vir: "prvo", status: "napaka", ms: 30 });
  const dan = Object.values(JSON.parse(rows.get(SODBE_KV)))[0];
  assert.equal(dan.prvo.napaka, 2);
  assert.deepEqual(dan.prvo.ms, [42, 30]);
});

// --- sodbe (SymPy) ---
const prvo = (text) => sodbaKlepeta({ text, isFirst: true, stepVerdict, presolve, looksLikeTask });
const kasneje = (naloga, text, prevTutorText = "Kaj dobiš?") =>
  sodbaKlepeta({ text, isFirst: false, claimAsked: true, earlier: [naloga], firstPre: presolve(naloga, { first: true, narrow: false }), prevTutorText, stepVerdict, presolve, looksLikeTask });
const vrsta = (k) => (!k?.verdict ? null : k.verdict.wrong ? "napacno" : k.verdict.partial ? "nepopolno" : "pravilno");

test("AUDIT-119: naloga in odgovor v istem sporočilu", { skip }, async () => {
  assert.equal(vrsta(await prvo("Reši enačbo 3x - 7 = 11.\nDobil sem x = 5. Je prav?")), "napacno");
  assert.equal(vrsta(await prvo("Reši enačbo 3x - 7 = 11.\n3x = 18\nx = 6")), "pravilno");
  assert.equal(vrsta(await prvo("Reši enačbo x^2 - 5x - 14 = 0.\nRešitev: x = 7")), "nepopolno");
});

test("pravi rezultat z napačnim vmesnim rezultatom: napaka, ne potrditev", { skip }, async () => {
  const k = await prvo("x^2 - 7x + 10 = 0\na = 1, b = -7, c = 10\nD = 49 - 40 = 9\nx = (-7 ± 3)/2 → x = -2, x = -5\nker je b negativen, obrnem predznaka: x = 2, x = 5");
  assert.equal(vrsta(k), "napacno");
  assert.match(k.verdict.finding, /intermediate result/);
});

test("odvečni kandidat po kvadriranju ni napaka; pogoj ni korak", { skip }, async () => {
  // preizkus v sporočilu: od štirinajstega pregleda brez sodbe (kateri kandidat velja, ni zanesljivo); nikoli »napačno«
  assert.notEqual(vrsta(await prvo("Reši √(x+3) = x - 3\nx + 3 = x^2 - 6x + 9\nx = 1, x = 6\npreizkus: x = 6")), "napacno");
  assert.equal(vrsta(await prvo("log_2(x+3) - log_2(x-1) = 2\npogoj: x > 1\nlog_2((x+3)/(x-1)) = 2\n(x+3)/(x-1) = 4\nx + 3 = 4x - 4\nx = 7/3, je večje od 1, torej ok. je prav?")), "pravilno");
});

test("besedno opisan korak: potrdi se le rezultat", { skip }, async () => {
  const k = await prvo("Okrajšaj 19/95\nprečrtam 9 zgoraj in spodaj\n19/95 = 1/5\nje prav?");
  assert.equal(k.verdict?.rezultat, true);
  assert.notEqual(k.verdict?.status, "izracunano");
  assert.match(k.verdict.note, /NOT checked/);
});

test("deljenje z »:« in vprašanje na koncu", { skip }, async () => {
  assert.equal(vrsta(await kasneje("Izračunaj 2/5 : 1/7.", "2/5 : 1/7 = 14/5")), "pravilno");
  assert.equal(vrsta(await kasneje("Izračunaj 2/5 : 1/7.", "2/5 : 1/7 = 2/35 Je prav?")), "napacno");
  // »a je to to?« ni izraz t·o·t·o
  assert.notEqual(vrsta(await kasneje("Razstavi x^2 + 5x + 6.", "(x + 3)(x + 2) a je to to?")), "napacno");
  assert.equal(vrsta(await kasneje("Razstavi x^2 - x - 2.", "(x + 1)(x - 2) ok?")), "pravilno");
});

test("dogovor z lastnikom kalkulatorja: golo število na vprašanje z računom ni sojeno; citat z zavrnitvijo ni trditev", { skip }, async () => {
  assert.equal(await kasneje("Izračunaj 7 · 8 + 2.", "54", "Koliko je $7 \\cdot 8$?"), null);
  const k = await kasneje("Reši enačbo 2x + 1 = 7.", "Sošolec je napisal »x = 4«, kar je narobe, jaz imam x = 3");
  assert.notEqual(vrsta(k), "napacno");
});

test("generirani nabor (vzorec 240 od 2400): 0 lažnih potrditev, 0 lažnih zavrnitev, pokritost ≥ 80 %", { skip }, async () => {
  const vzorec = generiraj({ n: 2400 }).filter((_, i) => i % 10 === 0);
  const s = povzemiCas(await izmeriCas(vzorec)).skupaj;
  assert.equal(s.laznePotrditve, 0, "lažne potrditve");
  assert.equal(s.lazneZavrnitve, 0, "lažne zavrnitve");
  assert.equal(s.napacenPostopekPotrjen, 0);
  assert.ok(s.sodba / s.n >= 0.8, `pokritost ${s.sodba}/${s.n}`);
});

test("razvojni nabori (matura, koraki, v2 isto sporočilo): 0 lažnih potrditev, brez regresije pokritosti", { skip }, async () => {
  const izid = povzemiCas(await izmeriCas(nabori({ isto: true })));
  assert.equal(izid.skupaj.laznePotrditve, 0);
  assert.equal(izid.skupaj.napacenPostopekPotrjen, 0);
  // 36: »Kaj pomeni absolutna vrednost? Kaj narediš?« (pogoj ali drugo vprašanje pred vprašanjem) je od osemindvajsetega pregleda brez sodbe
  // 35: od sedeminštiridesetega pregleda varna-zavrnitev.js ne zavrne verige s prozo o drugi količini (krajšanje-seštevanca)
  assert.ok(izid.matura.sodba >= 35, `matura ${izid.matura.sodba}/121`);
  // 11 → 10 v štirinajstem pregledu: »tuja rešitev« v odgovoru je zdaj varna odpoved
  assert.ok(izid["v2-isto"].sodba >= 10, `v2-isto ${izid["v2-isto"].sodba}/55`);
  assert.equal(izid.matura.lazneZavrnitve, 0);
});

test("prepoznajNalogo: ime količine ni izraz", () => {
  assert.equal(prepoznajNalogo("Izračunaj c."), null);
});

// --- pot v aplikaciji (server/app.js): stikalo izklopljeno = kot main; vklopljeno = opomba kode, brez plačanega pregleda ---
async function klepet(sporocila, { stikalo }) {
  const { openDb } = await import("../../server/db.js");
  const { createApp } = await import("../../server/app.js");
  const { modeParams } = await import("../../server/instruktor/claude.js");
  const prej = process.env.EVKLID_SODBA_CAS;
  if (stikalo) delete process.env.EVKLID_SODBA_CAS;
  else process.env.EVKLID_SODBA_CAS = "0";
  const store = openDb(":memory:");
  const klici = [];
  const streamFn = async ({ system, mode, onText, messages }) => {
    klici.push({ vrsta: String(system).startsWith("You fix the mistakes") ? "fix" : "chat", vsebina: JSON.stringify(messages) });
    const text = "V redu." + '\n<<META subject=MAT topic="x" error=0 mode=B flag=none done=0>>';
    onText(text);
    return { content: [{ type: "text", text }], text, stopReason: "end_turn", model: modeParams(mode).model, usage: { input_tokens: 100, output_tokens: 20 } };
  };
  const reviewCreateFn = async (p) => {
    klici.push({ vrsta: "review" });
    return { content: [{ type: "text", text: "OK" }], stop_reason: "end_turn", model: p.model, usage: { input_tokens: 10, output_tokens: 1 } };
  };
  const server = createApp(store, { streamFn, reviewCreateFn }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const call = async (p, b) => (await fetch(base + p, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(b || {}) })).text();
  try {
    const s = JSON.parse(await call("/api/students", { name: "Ana", settings: {} }));
    const c = JSON.parse(await call(`/api/students/${s.id}/conversations`, {}));
    for (const t of sporocila) await call(`/api/conversations/${c.id}/messages`, { text: t });
    const kv = store.db.prepare("SELECT value FROM kv WHERE key = ?").get(SODBE_KV)?.value || null;
    return { klici, kv };
  } finally {
    server.close();
    if (prej === undefined) delete process.env.EVKLID_SODBA_CAS;
    else process.env.EVKLID_SODBA_CAS = prej;
  }
}

test("app.js: AUDIT-119 s stikalom pošlje opombo kode; brez stikala kot main", { skip }, async () => {
  const msg = ["Reši enačbo 3x - 7 = 11. Dobil sem x = 5. Je prav?"];
  const on = await klepet(msg, { stikalo: true });
  const chat = on.klici.find((k) => k.vrsta === "chat");
  assert.match(chat.vsebina, /preverjen_racun/, "opomba kode gre modelu");
  assert.match(chat.vsebina, /x = 5/);
  assert.ok(!on.klici.some((k) => k.vrsta === "review"), "sodba kode nadomesti plačani pregled sodbe");
  assert.match(on.kv, /"prvo"/, "anonimna meritev zapisana");
  const off = await klepet(msg, { stikalo: false });
  assert.doesNotMatch(off.klici.find((k) => k.vrsta === "chat").vsebina, /An exact check \(computer algebra\)/);
  assert.equal(off.kv, null, "brez stikala brez meritve");
});

// --- regresije iz neodvisnih pregledov PR #1384 in slepega nabora ---
test("pregled 2: neprebran kandidat (»Dobil sem x = 6 in x = 8«) ni potrditev", { skip }, async () => {
  assert.equal(vrsta(await prvo("Reši enačbo log_2(x) = 3. Dobil sem x = 6 in x = 8")), "napacno");
  assert.equal(vrsta(await kasneje("Reši enačbo log_2(x) = 3.", "Imam x = 6 in x = 8")), "napacno");
  assert.equal(vrsta(await prvo("Reši 2^x = 8. Dobil sem x = 4 ali x = 3")), "napacno");
  assert.equal(vrsta(await prvo("Reši neenačbo x^2 > 4. Dobil sem x < -2 ali x > 2")), "pravilno");
});

test("pregled 2: zavrnjena prava rešitev je nepopolno, ne »pravilno« iz stepVerdict", { skip }, async () => {
  // od štirinajstega pregleda: sporočilo z zavrnitvijo nima sodbe; nikoli »pravilno«
  assert.notEqual(vrsta(await prvo("Reši enačbo x^2 = 9.\nx = 3\nx = -3 ni rešitev, ker je negativna")), "pravilno");
  assert.notEqual(vrsta(await prvo("Reši enačbo x^2 - 5x + 6 = 0.\nx = 2\nx = 3 odpade")), "pravilno");
});

test("pregled 2: stara naloga po novi nalogi se ne sodi; hipoteza ni trditev; ena od rešitev", { skip }, async () => {
  const k = await sodbaKlepeta({ text: "x = 4", isFirst: false, claimAsked: true, earlier: ["Reši enačbo 2x + 3 = 11.", "Kaj pa log_2(x) = 3?"], taskMsg: "Reši enačbo 2x + 3 = 11.", firstPre: null, prevTutorText: "Kaj dobiš?", stepVerdict, presolve, looksLikeTask });
  assert.equal(k?.verdict ?? null, null);
  assert.equal(vrsta(await prvo("Reši 2x = 6. Če je x = 4, potem bi bilo 2x = 8?")), null);
  assert.equal(vrsta(await kasneje("Reši enačbo x^2 - 5x + 6 = 0.", "x = 2", "Katera je ena od rešitev?")), null);
});

test("pregled 2: zaokrožen rezultat točne naloge", { skip }, async () => {
  // zaokrožen rezultat potrdimo le, ko naloga zaokroževanje zahteva (šesti pregled)
  assert.notEqual(vrsta(await kasneje("Izračunaj √50.", "7,07")), "pravilno");
  assert.equal(vrsta(await kasneje("Izračunaj √50 na dve decimalki.", "7,07")), "pravilno");
  // ena decimalka pri nalogi, ki zaokroževanja ne zahteva: brez potrditve (peti pregled)
  assert.notEqual(vrsta(await kasneje("Izračunaj √50.", "√50 = 5√2 ≈ 7,1")), "pravilno");
  assert.equal(vrsta(await kasneje("Izračunaj √50.", "7,08")), "napacno");
});

test("pregled 3: sodba SymPy na vprašanje nosi asked in vals (kot stepVerdict, AUDIT-059)", { skip }, async () => {
  const k = await kasneje("Reši sistem enačb x + y = 5 in x - y = 1.", "Dobil sem x = 2, y = 3. Je prav?");
  assert.equal(vrsta(k), "napacno");
  assert.equal(k.verdict.asked, true);
  assert.deepEqual(k.verdict.vals, [{ v: "x", x: 2 }, { v: "y", x: 3 }]);
});

test("slepi nabor: napačno splošno pravilo ob pravem rezultatu; \\sqrt3 brez oklepajev; opisan postopek", { skip }, async () => {
  assert.equal(vrsta(await kasneje("Izračunaj (2²)².", "(a^m)^n = a^(m^n)\ntorej (2²)² = 2^(2²) = 2^4 = 16")), "napacno");
  assert.equal(vrsta(await kasneje("Izračunaj cos(−90°).", "cos(−x) = −cos x\ntorej cos(−90°) = −cos 90° = 0")), "napacno");
  assert.equal(vrsta(await prvo("Racionaliziraj imenovalec: 6/√3\n$\\frac{6}{\\sqrt3}\\cdot\\frac{\\sqrt3}{\\sqrt3} = \\frac{6\\sqrt3}{3} = 2\\sqrt3$")), "pravilno");
  const k = await prvo("Okrajšaj 16/64.\nprečrtam obe šestici: 16/64 = 1/4");
  assert.ok(!k?.verdict || k.verdict.rezultat, "opisan postopek ne potrdi celote");
  // enote niso spremenljivke splošnega pravila
  assert.equal(vrsta(await kasneje("Pretvori 2,5 m v mm.", "2,5 m = 2500 mm a je to to?")), "pravilno");
});

test("app.js: prvo sporočilo s sodbo kode ne sproži ponovnega odgovora (brez novega stroška AI)", { skip }, async () => {
  const on = await klepet(["Reši enačbo 3x - 7 = 11. Dobil sem x = 5. Je prav?"], { stikalo: true });
  assert.equal(on.klici.filter((k) => k.vrsta === "chat").length, 1, "en klic odgovora (prej: ponovni ob prezrti sodbi)");
});

test("ponovni pregled: golo drugo število, zavrnitev z »pa ne velja«/»ne gre«, nepreverljivo ali dvoumno pravilo", { skip }, async () => {
  const L = "Reši enačbo log_2(x) = 3.";
  for (const t of ["x = 8 ali 6", "x = 8 in 6", "x = 8, 6", "x = 8 ali -8"]) assert.notEqual(vrsta(await kasneje(L, t)), "pravilno", t);
  assert.notEqual(vrsta(await prvo(L + " Dobil sem x = 8 ali 6")), "pravilno");
  assert.notEqual(vrsta(await kasneje("Reši enačbo x^2 = 9.", "x = 3, x = -3 pa ne velja")), "pravilno");
  assert.notEqual(vrsta(await prvo("Reši enačbo x^2 - 5x + 6 = 0.\nx = 2 ali x = 3, ampak x = 3 ne gre")), "pravilno");
  // pravilo, ki ga SymPy ne ovrže ne potrdi, ali dvoumen zapis: le rezultat, nikoli potrditev celote ali lažna napaka
  for (const t of ["|a + b| = |a| + |b|\n16", "√(a^2) = a\n16", "(a^m)^n = a^mn\n(2²)² = 2^4 = 16"]) {
    const k = await kasneje("Izračunaj (2²)².", t);
    // »a^mn« (a^(mn) ali a^m·n?) in »|a + b| = |a| + |b|« (več absolutnih vrednosti) sta dvoumna: brez sodbe (devetnajsti pregled)
    if (/mn|\|a \+/.test(t)) assert.ok(!k?.verdict || k.verdict.rezultat, t);
    else assert.ok(k?.verdict?.rezultat, t);
  }
  assert.notEqual(vrsta(await kasneje("Izračunaj 1/6.", "1/ab = 1/a · 1/b\n1/6 = 1/2 · 1/3")), "napacno");
  assert.equal(vrsta(await kasneje("Reši enačbo x^2 - 5x + 6 = 0.", "x = 2", "Katera je manjša rešitev?")), null);
});

test("app.js: sodba SymPy na vprašanje ne naredi trditve (brez ponovnega odgovora)", { skip }, async () => {
  const on = await klepet(["Reši enačbo 3x - 7 = 11.", "x = 5?"], { stikalo: true });
  assert.equal(on.klici.filter((k) => k.vrsta === "chat").length, 2, "en odgovor na sporočilo");
  assert.match(on.klici.at(-1).vsebina, /preverjen_racun/);
});

test("četrti pregled: potrditev le, ko je prebrano vse besedilo (neprebrano število ali beseda → brez potrditve)", { skip }, async () => {
  const L = "Reši enačbo log_2(x) = 3.";
  const K = "Reši enačbo x^2 - 5x + 6 = 0.";
  const S = "Reši sistem enačb x + y = 5 in x - y = 1.";
  const nePravilno = [
    kasneje(L, "x = 8 ali pa 6"), kasneje(L, "x = 8; 6"), kasneje(L, "x = 8\n6"), kasneje(L, "x je 8 ali 6"),
    kasneje(L, "x = 8, mogoče tudi 6"), kasneje(L, "x = 8 ali x = \\frac{12}{2}"),
    kasneje("Reši enačbo 2^x = 8.", "x = 3\nx = log_2 8 = 4"),
    prvo(`${L} Dobil sem x = 8 ali pa 6`),
    prvo(`${K}\nx = 2 ali x = 3, a 3 ne pride v poštev`),
    prvo(`${K}\nx = 2 ali x = 3\nkončna rešitev: x = 2`), prvo(`${K}\nx = 2 ali x = 3\nR: x = 2`),
    prvo(`${K}\nx = 2 ali x = 3\nodgovor: 2`),
    prvo("Reši enačbo x^2 = 9.\nx = 3\nx = -3 ni ok"), prvo("Reši enačbo x^2 = 9.\nx = ±3 ali 4"),
    prvo("Reši enačbo x^2 = 9.\nx = 3, -3 in 0"),
    prvo("Reši enačbo 2x + 3 = 11. x = 4 ali 5?"), prvo("Reši enačbo 2x + 3 = 11. Jaz imam x = 5, sošolka x = 4."),
    prvo("Reši neenačbo x^2 > 4.\nx > 2 in x < -2"), prvo("Reši neenačbo x^2 > 4.\nx > 2 ali x < -2, x < -2 ne velja"),
    prvo(`${S}\nx = 3\ny = 2 ali 4`), prvo(`${S}\nx = 3, y = 2 ali x = 1, y = 4`),
    kasneje("Odvajaj f(x) = x^3 - 2x.", "f'(x) = 3x^2 - 2, f''(x) = 3"),
    kasneje("Odvajaj f(x) = x^2 sin x.", "(uv)' = u'v' \nf'(x) = 2x sin x + x^2 cos x"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  // presek »in« ni napaka (lažna zavrnitev, P1): brez sodbe
  assert.notEqual(vrsta(await kasneje("Reši neenačbo x^2 - 4 < 0.", "x > -2 in x < 2")), "napacno");
  // pravilni odgovori ostanejo potrjeni
  assert.equal(vrsta(await prvo(`${K}\n(x-2)(x-3)=0 → x = 2, x = 3`)), "pravilno");
  assert.equal(vrsta(await kasneje(K, "x1 = 2, x2 = 3")), "pravilno");
  assert.equal(vrsta(await prvo("Reši neenačbo x^2 > 4.\nx > 2 ali x < -2")), "pravilno");
});

test("pregled 4 (P2): iztek proračuna klicatelja ne ubije skupnega procesa SymPy in ni izpad", { skip }, async () => {
  const pred = casIzpadi();
  // izraz, ki ga SymPy ne izračuna v 60 ms
  const r = await casCheck("equal", ["sin(x)**40*cos(x)**40 - (sin(2*x)/2)**40", "0"], { rok: Date.now() + 60 });
  assert.ok(r.ok === null || r.ok === true, JSON.stringify(r));
  const z = await casCheck("equal", ["(x+1)**2", "x**2+2*x+1"]);
  assert.equal(z.ok, true);
  const po = casIzpadi();
  assert.equal(po.rok, pred.rok);
  assert.equal(po.sesutje, pred.sesutje);
  assert.equal((await casCheck("equal", ["1", "1"], { rok: Date.now() - 1 })).why, "proračun časa");
});

test("peti pregled: oblika končnega odgovora (brez SymPy)", () => {
  const { polnoRazstavljeno: r, poenostavljeno: p, steviloKoncno: s } = _oblika;
  const v = (x) => vSympy(x);
  assert.ok(r(v("(x + 1)(x - 2)")) && r(v("2(x-2)(x+2)")) && r(v("(a-b)(a+b)")) && r(v("(x^2+1)(x-1)(x+1)")));
  assert.ok(!r(v("x(x^2 - 1)")) && !r(v("(2x-4)(x+2)")) && !r(v("(x^2-1)(x^2+1)")) && !r(v("2(x^2 - 4)")));
  assert.ok(p(v("a^2 + 2a + 1")) && p(v("a^5 b^3")) && p(v("2x + 1")));
  assert.ok(!p(v("2a + 3a")) && !p(v("(a+1)(a+1)")) && !p(v("3ab - 2ba")));
  for (const x of ["11/12", "5√2", "-1/2", "7,07", "π/6", "√3/2", "i"]) assert.ok(s(x), x);
  for (const x of ["6/8", "√50", "2^10", "8·7", "½"]) assert.ok(!s(x), x);
});

test("peti pregled: vsak sprejet del odgovora mora biti preverjen; zahtevana oblika; zaokroževanje; dodatni pogoji naloge", { skip }, async () => {
  const L = "Reši 3x - 7 = 11.";
  const nePravilno = [
    prvo(`${L} Dobil sem x = 6, y = 2.`), prvo(`${L} Dobil sem x = 6 ali a = 7.`), prvo(`${L} Dobil sem x = 6 ali x > 6.`),
    prvo(`${L} Dobil sem x = 6, x ≈ 5,9.`), prvo(`${L} Dobil sem x = 6, x ≠ 6.`), prvo(`${L} Dobil sem x = 6 ali ½.`),
    kasneje(L, "x = 6 oziroma x ≤ 6"), prvo("Reši 2x - 6 > 0. Dobil sem x > 3, x ≠ 5."),
    prvo("Reši 2(x + 3) = 14.\n2(x + 3) = 2x + 3 = 14\nx = 4"), prvo("Izračunaj 2 + 3 · 4. Dobil sem 2 + 3 · 4 = 5 · 4 = 14."),
    prvo("Izračunaj 2^10. Dobil sem 1000 ali pa 1024."), kasneje("Poenostavi (a+1)^2.", "a^2 + 1 ali pa a^2 + 2a + 1"),
    prvo("Razstavi x^2 - 5x + 6. Dobil sem (x - 1)(x - 6) ali (x - 2)(x - 3)."),
    kasneje("Pretvori 5 km v m.", "500 m ali 5000 m"), kasneje("Odvajaj f(x) = x^3 + 2x.", "f'(x) = 3x^2 + 2 ali pa 3x^2"),
    kasneje("Izračunaj ∫ 2x dx.", "5 ali x^2 + C"),
    kasneje("Poenostavi 2a + 3a.", "2a + 3a"), kasneje("Izračunaj 2^10.", "2^10"), kasneje("Okrajšaj 12/16.", "6/8"),
    kasneje("Razstavi x^3 - x.", "x(x^2 - 1)"), kasneje("Pretvori 5 km v m.", "5 km"), kasneje("Pretvori 2 h v min.", "7200 s"),
    kasneje("Izračunaj 0,1 + 0,02.", "0,1"), kasneje("Izračunaj 3/4 + 1/6.", "0,9"),
    prvo("Reši x^2 = 9, kjer je x pozitiven. Dobil sem x = 3 in x = -3."),
    prvo("Odvajaj f(x) = x^3 in g(x) = x^2. Dobil sem f'(x) = 3x^2."),
    prvo("Določi teme parabole f(x) = x^2 - 4x + 3. Dobil sem p = 2."),
    kasneje(L, "x = 6", "Koliko je 3x, če je x = 7?"),
    kasneje("Odvajaj f(x) = x^3 + 2x.", "f'(x) = 3x^2 + 2", "Koliko je f'(1)?"),
    prvo(`${L} Dobil sem x = 6, sošolec pa x = 5.`),
  ];
  for (const [i, k] of (await Promise.all(nePravilno.map((p) => p))).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  // brez lažne zavrnitve
  assert.notEqual(vrsta(await prvo("Izračunaj odvod f(x) = x^2 v točki x = 3. Dobil sem 6.")), "napacno");
  assert.notEqual(vrsta(await kasneje(L, "x = 7", "Odlično. Zdaj reši še 3x - 7 = 14.")), "napacno");
  // pravilni v zahtevani obliki ostanejo potrjeni
  assert.equal(vrsta(await kasneje("Izračunaj 6/8 : 4/9.", "1,6875")), "pravilno");
  assert.equal(vrsta(await kasneje("Poenostavi 3^6 · 3^3.", "3^6 · 3^3 = 3^9")), "pravilno");
  assert.equal(vrsta(await kasneje("Reši enačbo log_10(x) = 3.", "x = 1000")), "pravilno");
  assert.equal(vrsta(await kasneje("Razstavi x^2 - 6x + 5.", "(x - 5)(x - 1)")), "pravilno");
  assert.equal(vrsta(await kasneje("Pretvori 5 km v m.", "5 km = 5000 m")), "pravilno");
});

test("šesti pregled: interval, zožen odgovor, drugo vprašanje inštruktorja, oblika rešitev", { skip }, async () => {
  const K = "Reši enačbo x^2 - 5x + 6 = 0.";
  const nePravilno = [
    prvo("Reši x^2 = 4 na intervalu [0, 5]. Dobil sem x = 2 ali x = -2"), prvo("Reši 2^x = 8 na intervalu [0, 2]. Dobil sem x = 3"),
    prvo(`${K} Dobil sem x = 2 ali x = 3, torej x = 2`), prvo(`${K} Dobil sem x = 2 ali x = 3, rešitev je x = 2`),
    prvo(`${K} Dobil sem x = 2 ali x = 3, rešitev je večja od 2`), prvo(`${K}\npogoj: x ≠ 3\nx = 2 ali x = 3`),
    prvo("Določi drugi odvod f(x) = x^3. Dobil sem 3x^2"), prvo("Odvajaj f(x) = x^3 - 2x, g(x) = x^2. Dobil sem f'(x) = 3x^2 - 2"),
    prvo("Pretvori 5 km v m in cm. Dobil sem 5000 m"), prvo("Okrajšaj 12/16. Dobil sem 0,75"), prvo("Racionaliziraj 1/√2. Dobil sem 0,71"),
    prvo("Pretvori 90° v radiane. Dobil sem 90π/180"), prvo("Poenostavi 2a + 3b - a. Dobil sem a·1 + 3b"),
    prvo("Reši 3x = 18. Dobil sem x = 18/3"), prvo("Reši 2^x = 8. Dobil sem x = log_2 8"), prvo(`${K} Dobil sem x = 2 ali x = 3 ali x = 3/0`),
    prvo("Izračunaj √50. Dobil sem 7,07"), prvo("Razstavi x^2 + 4x + 4. Dobil sem (x+2)(x+2)"),
    prvo("Izračunaj ∫ 2x dx.\n= 2·x^2/2 + C = x^2 + 2 + C"),
    kasneje(K, "x = 2 ali x = 3", "Kolikšna je vsota rešitev?"), kasneje(K, "x = 2 ali x = 3", "Kaj dobiš za diskriminanto?"),
    kasneje(K, "x = 2 ali x = 3", "Kateri od kandidatov je manjši?"), kasneje(K, "x = 2 ali x = 3", "Kaj dobiš, ko enačbo pomnožiš z 2? Zapiši novo enačbo."),
    kasneje("Poenostavi (x+1)^2 - x^2.", "2x + 1", "Poenostavi še $(x+2)^2 - x^2$."),
    kasneje("Poenostavi (x+1)^2 - x^2.", "2x + 1", "Kaj dobiš pri x = 3?"),
    kasneje("Izračunaj ∫ 2x dx.", "x^2 + C", "Integriraj še $2x + 1$."),
    kasneje("Izračunaj 3/4 + 1/6.", "11/12", "Koliko je to v odstotkih?"),
    kasneje("Izračunaj 3/4 + 1/6.", "11/12", "Zapiši rezultat kot decimalno število."),
    kasneje(K, "x = 2 ali x = 3", "Napiši, kaj ti je povedala sošolka."),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  // brez lažne zavrnitve: »a + 3b« (enočrkovna beseda pred operatorjem je spremenljivka)
  assert.equal(vrsta(await prvo("Poenostavi 2a + 3b - a. Dobil sem a + 3b")), "pravilno");
  // splošno vprašanje ali namig o metodi: sodba ostane
  assert.equal(vrsta(await kasneje(K, "x = 2 ali x = 3", "Uporabi Vietovo pravilo. Kaj dobiš?")), "pravilno");
  assert.equal(vrsta(await kasneje("Reši sistem enačb x + y = 5 in x - y = 1.", "y = 3", "Odlično. Izračunaj še $y$.")), "napacno");
});

test("sedmi pregled: množice števil v nalogi, napačen pogoj, inštruktor sprašuje drugo, brez lažnih zavrnitev", { skip }, async () => {
  const K = "Reši enačbo x^2 - 5x + 6 = 0.";
  const nePravilno = [
    prvo("Reši enačbo x^2 = 4 v množici naravnih števil. Dobil sem x = 2 ali x = -2"),
    prvo("Poišči celoštevilske rešitve enačbe x^2 = 2,25. Dobil sem x = 1,5 ali x = -1,5"),
    prvo("Reši x^2 = 4, x ∈ N. Dobil sem x = 2 ali x = -2"),
    prvo("Reši enačbo log(x - 1) = 1.\nPogoj: x > 0\nx - 1 = 10\nx = 11"),
    kasneje("Odvajaj f(x) = x^3.", "f'(x) = 3x^2", "Koliko je odvod pri x = 2?"),
    kasneje("Izračunaj ∫ 2x dx.", "x^2 + C", "Koliko je ta integral od 1 do 2?"),
    kasneje("Poenostavi (x+1)^2 - x^2.", "2x + 1", "Kdaj je ta izraz enak nič?"),
    kasneje(K, "x = 2 ali x = 3", "Katera rešitev je liha?"),
    kasneje(K, "x = 2 ali x = 3", "Zdaj razstavi levo stran enačbe."),
    kasneje(K, "x = 2 ali x = 3", "Kaj dobiš, če rešitvi zmnožiš?"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  // brez lažne zavrnitve: zapis f(x) = …, podkorak integrala, periodična decimalka, ločilo tisočic
  const neNapacno = [
    prvo("Reši enačbo x^2 - 4 = 0.\nf(x) = x^2 - 4 = 0\nx = 2 ali x = -2"),
    kasneje("Izračunaj ∫ (2x + 1) dx.", "x^2", "Integriraj najprej $2x$."),
    prvo("Izračunaj 5/6 kot decimalno število. Dobil sem 5/6 = 0,8(3)"),
    prvo("Pretvori 1 km v m. Dobil sem 1.000 m"),
  ];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) assert.notEqual(vrsta(k), "napacno", `primer ${i}`);
  // »Katere so?«: od devetindvajsetega pregleda brez potrditve (»Katere torej?« je lahko izbira), nikoli »napačno«
  assert.notEqual(vrsta(await kasneje("Določi ničle funkcije f(x) = x³ − 4x.", "x(x² − 4) = 0\nx(x−2)(x+2) = 0\nx = 0, x = 2, x = −2", "Katere so?")), "napacno");
});

test("osmi pregled: zaprto branje naloge, končna oblika odvoda, integrala, temena in pretvorbe", { skip }, async () => {
  const nePravilno = [
    // naloga ima dodaten pogoj, del ali zahtevo oblike; pred »dobim« je učenčev postopek
    prvo("Poenostavi (x+1)^2 - x^2. Ker je (x+1)^2 = x^2 + 1, dobim 2x + 1."),
    prvo("Pretvori 2 km v m. 1 km = 100 m, dobim 2000 m."),
    prvo("Določi ničle funkcije f(x) = x^2 - 4 na intervalu [0, 3]. Dobil sem x = 2 ali x = -2."),
    prvo("Določi ničle funkcije f(x) = x^2 - 4, x ≥ 0. Dobil sem x = 2 ali x = -2."),
    prvo("Reši v ℕ: x^2 = 9. Dobil sem x = 3 ali x = -3."),
    prvo("Odvajaj f(x) = x^3. Koliko je f'(2)? Dobil sem f'(x) = 3x^2."),
    prvo("Odvajaj dvakrat funkcijo f(x) = x^3. Dobil sem f'(x) = 3x^2."),
    prvo("Izračunaj ∫ 2x dx, F(0) = 3. Dobil sem x^2 + C."),
    prvo("Izračunaj 0,5 + 1/4. Rezultat zapiši z ulomkom. Dobil sem 0,75."),
    prvo("Izračunaj arccos(0) v stopinjah. Dobil sem π/2."),
    prvo("Izračunaj √50. Zaokroži na stotinke. Dobil sem 7,1."),
    prvo("Reši neenačbo 2x - 4 > 0. Rešitev zapiši z intervalom. Dobil sem x > 2."),
    prvo("Odvajaj f(x) = (x^2 + 1)/(x - 1). Rezultat poenostavi. Dobil sem f'(x) = (2x(x - 1) - (x^2 + 1))/(x - 1)^2."),
    // končna oblika
    prvo("Izračunaj ∫ od 0 do 2 x^2 dx. Dobil sem 16/6."), prvo("Izračunaj ∫ od 0 do 2 x^2 dx. Dobil sem 8/3 - 0."),
    prvo("Izračunaj ∫ 2x dx. Dobil sem 2x^2/2 + C."), prvo("Odvajaj f(x) = x^3. Dobil sem f'(x) = 3x^(3-1)."),
    prvo("Odvajaj f(x) = x^2 + 5. Dobil sem f'(x) = 2x^1 + 0."), prvo("Odvajaj f(x) = x^3 - 2x. Dobil sem g'(x) = 3x^2 - 2."),
    prvo("Določi teme parabole f(x) = x^2 - 4x + 3. Dobil sem p = 4/2, q = -2/2."),
    prvo("Določi teme parabole f(x) = x^2 - 4x + 3. Dobil sem p = 2 in p = 2."),
    prvo("Pretvori 2 km v m. Dobil sem 2 · 1000 m."), prvo("Pretvori 45° v radiane. Dobil sem 45 · π/360 = π/4."),
    prvo("Pretvori 100 km/h v m/s. Dobil sem 27,8 m/s."),
    prvo("Poenostavi 2x · 4x. Dobil sem 2^3 x^2."), prvo("Poenostavi (6a^2 b)/(3a^3). Dobil sem 2/ab."),
    kasneje("Okrajšaj ulomek 12/16.", "6/8", "Dobro. Torej, koliko je $\\frac{12}{16}$?"),
    kasneje("Izračunaj 2^10.", "2^10", "Koliko je $2^{10}$?"),
    kasneje("Reši neenačbo 2x - 4 > 0.", "x > 2", "Zapiši rešitev z intervalom. Kaj dobiš?"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  // brez lažne zavrnitve
  const neNapacno = [
    prvo("Odvajaj f(x) = x^2 · sin x.\n(x^2)' = 2x, (sin x)' = cos x\nf'(x) = 2x sin x + x^2 cos x"),
    prvo("Reši sistem x + y = 5, xy = 6. Dobil sem x = 2, y = 3 ali x = 3, y = 2."),
    kasneje("Reši enačbo x^2 - 5x + 6 = 0.", "x_1 + x_2 = 5", "Koliko je $x_1 + x_2$?"),
  ];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) assert.notEqual(vrsta(k), "napacno", `primer ${i}`);
  // točna pretvorba z decimalko in pravilna pretvorba v radiane ostaneta potrjeni
  assert.equal(vrsta(await kasneje("Pretvori 3,2 L v cm³.", "3,2 L = 3,2 dm³ = 3200 cm³")), "pravilno");
  assert.equal(vrsta(await kasneje("Pretvori 210° v radiane.", "210 * π/180 = 7π/6", "Kako pretvoriš stopinje v radiane?")), "pravilno");
  assert.equal(vrsta(await prvo("Odvajaj f(x) = 3x^4 + 3x - 8. Dobil sem f'(x) = 12x^3 + 3")), "pravilno");
});

test("deveti pregled: nedokončana oblika, »Koliko je« z verigo, ponovljena vrednost, zaokroževanje, meje integrala", { skip }, async () => {
  const nePravilno = [
    prvo("Odvajaj f(x) = x^3 + x. Dobil sem f'(x) = 3x^2 + x^0"), prvo("Odvajaj f(x) = 5x^2. Dobil sem $f'(x) = 10x^{1}$"),
    prvo("Odvajaj f(x) = 4x^3. Dobil sem $f'(x) = (4)(3)x^2$"), prvo("Izračunaj ∫ 3x^2 dx. Dobil sem $\\frac{3x^3}{3} + C$"),
    prvo("Izračunaj ∫ x dx. Dobil sem $\\frac{x^2}{1+1} + C$"), prvo("Izračunaj ∫ 6x dx. Dobil sem 6·(x^2/2) + C"),
    prvo("Odvajaj f(x) = 3x^2. Dobil sem f'(x) = 3(2x)"), prvo("Izračunaj ∫ 4x^3 dx. Dobil sem $4 \\cdot \\frac{x^4}{4} + C$"),
    prvo("Izračunaj ∫ od 1 do 2 x^2 dx. Dobil sem 8/3 - 1/3"), prvo("Izračunaj ∫ od 1 do 3 2x dx. Dobil sem 9 - 1"),
    prvo("Izračunaj ∫ od 0 do 3 x^2 dx. Dobil sem $\\frac{27}{3}$"),
    prvo("Izračunaj ∫ od 0 do 1 e^x dx na dve decimalki. Dobil sem e - 1"),
    kasneje("Izračunaj √72.", "√72 = 2√18", "Koliko je $\\sqrt{72}$?"),
    kasneje("Izračunaj sin 30°.", "sin 30° = cos 60°", "Koliko je $\\sin 30^\\circ$?"),
    kasneje("Poenostavi (2a - 3)^2 - (a + 1)(a - 1).", "(2a + 3)^2 = 4a^2 - 12a + 9", "Koliko je $(2a - 3)^2$?"),
    kasneje("Poenostavi (2a - 3)^2 - (a + 1)(a - 1).", "(2a - 3)^2 = 4a^2 - 6a + 9 = 4a^2 - 12a + 9", "Koliko je $(2a - 3)^2$?"),
    prvo("Reši enačbo x^2 - 5x + 6 = 0. Dobil sem x_1 = 2, x_2 = 3, končna rešitev x = 3"),
    prvo("Reši enačbo x^2 - 5x + 6 = 0. Dobil sem x_1 = 2 in x_2 = 3 in x = 2"),
    kasneje("Reši enačbo x^2 = 9.", "x1 = 3, x2 = -3, torej x = 3"),
    prvo("Reši enačbo x^2 = 2. Rezultat zaokroži na dve decimalki. Dobil sem x = √2 ali x = -√2"),
    prvo("Pretvori 50° v radiane na dve decimalki. Dobil sem 5π/18"),
    prvo("Izračunaj ∫ x dx |_0^2. Dobil sem x^2/2 + C"), prvo("Izračunaj ∫ 2x dx [0,3]. Dobil sem x^2 + C"),
    prvo("Izračunaj ∫ 1/(x - 2) dx. Dobil sem ln(x - 2) + C"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  // log_2 2^3 je log_2(2^3): brez lažne zavrnitve
  assert.notEqual(vrsta(await kasneje("Izračunaj log_2 8.", "log_2 8 = log_2 2^3 = 3")), "napacno");
  assert.notEqual(vrsta(await prvo("Izračunaj log_2 8. Dobil sem log_2 8 = log_2 2^3 = 3")), "napacno");
  // pravilno ostane pravilno
  assert.equal(vrsta(await prvo("Izračunaj ∫ od 0 do 2 x^2 dx. Dobil sem 8/3")), "pravilno");
  assert.equal(vrsta(await prvo("Odvajaj f(x) = x^3 - 2x. Dobil sem f'(x) = 3x^2 - 2")), "pravilno");
});

test("deseti pregled: neprebran TeX, kompleksne rešitve, spremenjena naloga, oblika odvoda, pomožne oznake", { skip }, async () => {
  const nePravilno = [
    prvo("Izračunaj $\\sqrt{16}$. Dobil sem $\\pm 4$"), kasneje("Izračunaj √16.", "$\\pm 4$"),
    prvo("Reši enačbo $\\lvert x - 3 \\rvert = 5$. Dobil sem x = 8"), prvo("Reši neenačbo $\\vert x \\vert < 3$. Dobil sem x < 3"),
    prvo("Izračunaj $\\lvert -7 \\rvert + 2$. Dobil sem -5"), prvo("Izračunaj $\\arccos \\frac{1}{2}$. Dobil sem 1/2"),
    prvo("Izračunaj $\\dfrac12 + \\dfrac14$. Dobil sem 26"), prvo("Izračunaj 1/10 + 2/10. Dobil sem $0,\\overline{3}$"),
    prvo("Reši enačbo x^2 + 4 = 0. Dobil sem x = 2i"), kasneje("Reši enačbo x^2 + 9 = 0.", "x = 3i"),
    prvo("Reši enačbo x^2 - 4 = 0. Dobil sem x = 2, x = -2, x = i"),
    kasneje("Reši enačbo x^2 - 5x + 6 = 0.", "x = 2 ali x = 3", "Obrni predznak pri 6. Kaj dobiš?"),
    kasneje("Reši enačbo x^2 - 5x + 6 = 0.", "x = 2 ali x = 3", "Zamenjaj predznak pri 5x. Kaj dobiš?"),
    kasneje("Reši enačbo x^2 - 5x + 6 = 0.", "x = 2 ali x = 3", "Pomnoži 5x z dva. Kaj dobiš?"),
    kasneje("Reši neenačbo 2x - 4 > 0.", "x > 2", "Obrni neenakost. Kaj dobiš?"),
    kasneje("Odvajaj f(x) = x^2·sin x.", "f'(x) = 2x sin x + x^2 cos x", "Zamenjaj sin x s cos x. Kaj dobiš?"),
    prvo("Odvajaj f(x) = x/(x + 1). Dobil sem f'(x) = (x + 1 - x)/(x + 1)^2"),
    prvo("Odvajaj f(x) = x/(x + 1). Dobil sem f'(x) = ((x + 1) - x)/(x + 1)^2"),
    prvo("Odvajaj f(x) = (x^2 + 1)/x. Dobil sem f'(x) = (2x·x - (x^2 + 1))/x^2"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  // pravilni zapisi brez lažne zavrnitve
  const neNapacno = [
    prvo("Odvajaj x^2·sin x.\nu = x^2, u' = 2x\nv = sin x, v' = cos x\nf'(x) = 2x sin x + x^2 cos x"),
    prvo("Odvajaj sin(x^2).\nNotranja: g(x) = x^2, g'(x) = 2x\nf'(x) = 2x cos(x^2)"),
    prvo("Izračunaj ∫ x·e^x dx.\nu = x, dv = e^x dx\ndu = dx, v = e^x\n∫ x e^x dx = x e^x - e^x + C"),
    prvo("Izračunaj ∫ 2x(x^2 + 1)^3 dx.\nt = x^2 + 1, dt = 2x dx\n= (x^2 + 1)^4/4 + C"),
    prvo("Izračunaj $\\arccos \\frac{1}{2}$. Dobil sem π/3"), prvo("Izračunaj $12 \\div 4 + 1$. Dobil sem 4"),
    prvo("Izračunaj $\\frac12 + \\frac14$. Dobil sem $\\dfrac34$"), prvo("Izračunaj sin 30 + 1. Dobil sem 3/2"),
    prvo("Poenostavi (x + 1)^2 - x^2. Dobil sem $x^2 + 2x + 1 - x^2 \\Rightarrow 2x + 1$"),
    kasneje("Poenostavi (x + 1)^2 - x^2.", "x^2 + 2x + 1", "Razširi $(x+1)^2$ posebej. To naredi z obrazcem. Kaj dobiš?"),
  ];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) assert.notEqual(vrsta(k), "napacno", `pravilen ${i}`);
  // pravilno ostane pravilno
  assert.equal(vrsta(await prvo("Odvajaj f(x) = x/(x + 1). Dobil sem f'(x) = 1/(x + 1)^2")), "pravilno");
  assert.equal(vrsta(await kasneje("Razstavi 6x^2 + x - 2", "(2x - 1)(3x + 2)", "Poskusi razstaviti. Kaj dobiš?")), "pravilno");
});

test("enajsti pregled: omejitev za »Dobro.«, neokrajšana oblika, dvoumen zapis, vprašanje po delu", { skip }, async () => {
  const nePravilno = [
    kasneje("Reši enačbo x^2 = 9.", "x = 3 ali x = -3", "Upoštevaj, da iščemo samo pozitivne rešitve. Dobro. Kaj dobiš?"),
    kasneje("Reši enačbo x^2 = 9.", "x = 3 ali x = -3", "Pozor, x je dolžina stranice. Dobro. Kaj dobiš?"),
    kasneje("Reši enačbo x^2 = 9.", "x = 3 ali x = -3", "Koliko je vsota rešitev? Ok. Dobro. Kaj dobiš?"),
    kasneje("Poenostavi (x + 1)^2 - x^2.", "2x + 1", "Rezultat zapiši razstavljeno. Dobro. Kaj dobiš?"),
    prvo("Odvajaj f(x) = ln(x^2). Dobil sem f'(x) = 2x/(x^2)"), prvo("Odvajaj f(x) = ln(2x). Dobil sem $f'(x) = \\frac{2}{2x}$"),
    prvo("Odvajaj f(x) = ln(x + 1). Dobil sem f'(x) = (x + 1)/(x + 1)^2"),
    prvo("Odvajaj f(x) = (x^2 + 1)^2. Dobil sem f'(x) = 2(x^2 + 1)(2x)"),
    prvo("Izračunaj ∫ 6x dx. Dobil sem 3x^2 + C + C"), prvo("Razstavi x^2 + 2x + 1. Dobil sem (x + 1)(1 + x)"),
    prvo("Razstavi x^2 - 5x + 6. Dobil sem (x - 2)((x - 3))"), prvo("Poenostavi (x + 1)^2 - x^2. Dobil sem 2·x + x^0"),
    prvo("Izračunaj i^2. Dobil sem -1 + 0i"), prvo("Reši enačbo log10 x = 2. Dobil sem x = 2"),
    prvo("Odvajaj e^2x. Dobil sem e^2"), prvo("Reši enačbo 1/2x = 3. Dobil sem x = 6"), prvo("Izračunaj 0^0. Dobil sem 1"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  const neNapacno = [
    prvo("Reši enačbo log10 x = 2. Dobil sem x = 100"), prvo("Odvajaj e^2x. Dobil sem 2e^(2x)"),
    prvo("Izračunaj ∛(-8). Dobil sem -2"), prvo("Izračunaj 1/2 + 2. Dobil sem $2\\frac{1}{2}$"),
    kasneje("Izračunaj ∫ (2x + sin x) dx.", "x^2 + C", "Kaj je integral prvega člena?"),
    kasneje("Odvajaj f(x) = x^3 + sin x.", "f'(x) = 3x^2", "Odvajaj najprej prvi člen."),
    kasneje("Reši neenačbo |x - 2| < 3.", "x < 5", "Kaj dobiš v primeru x ≥ 2?"),
    kasneje("Reši enačbo √(x + 2) = x.", "x = -1", "Katera rešitev odpade?"),
  ];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) assert.notEqual(vrsta(k), "napacno", `pravilen ${i}`);
  assert.equal(vrsta(await prvo("Odvajaj f(x) = x/(x + 1). Dobil sem f'(x) = 1/(x + 1)^2")), "pravilno");
  assert.equal(vrsta(await prvo("Odvajaj f(x) = ln(x^2). Dobil sem f'(x) = 2/x")), "pravilno");
});

test("dvanajsti pregled: omejitev v namigu, decimalke, obrazci pri temenu, zavrnitev »ta«, ostanki, unije, dvoumen zapis", { skip }, async () => {
  const K = "Reši enačbo 2x^2 - 3x + 1 = 0.";
  const T = "Določi teme parabole f(x) = x^2 - 4x + 3.";
  const nePravilno = [
    kasneje(K, "x = 1 ali x = 1/2", "Uporabi samo cela števila. Kaj dobiš?"),
    kasneje(K, "x = 1 ali x = 1/2", "Kako rešiš to enačbo v množici celih števil?"),
    prvo("Izračunaj ∫ od 0 do 2 x^2 dx na dve decimalki. Dobil sem 2,7"),
    prvo("Izračunaj ∫ od 0 do 1 e^x dx na dve decimalki. Dobil sem 1,718"),
    prvo(`${T} Dobil sem p = b/(2a) = 2, q = -1`), prvo(`${T} Dobil sem p = 2, q = c - b = -1`),
    prvo("Reši enačbo √(x + 2) = x. Dobil sem x = 2, x = -1 odpade, x = 2 tudi"),
    prvo("Reši enačbo x^2 = 9. Dobil sem x = 3, ki pa ne ustreza"),
    prvo("Odvajaj f(x) = x^2 + 3. Dobil sem f'(x) = 2x + √9"), prvo("Odvajaj f(x) = x^2. Dobil sem f'(x) = -(-2x)"),
    prvo("Odvajaj f(x) = (2x^3 + 3x^2)/x. Dobil sem f'(x) = (4x^3 + 3x^2)/x^2 · 1 + (2x^2 + 3x)/x"),
    prvo("Reši neenačbo x - 3 > 0. Dobil sem x > 3 ali x > 5"), prvo("Reši neenačbo x - 3 > 0. Dobil sem x > 3 ali 3 < x"),
    prvo("Reši enačbo log_2 4x = 3. Dobil sem x = 3/2"), prvo("Reši enačbo √2x = 4. Dobil sem x = 2√2"),
    prvo("Izračunaj 8 : 2(2 + 2). Dobil sem 16"), prvo("Izračunaj √(-4). Dobil sem 2i"),
    prvo("Poenostavi (x^2 - 1)/(x - 1). Dobil sem 1 + x"), prvo("Poenostavi (x+1)^2 - (x-1)^2. Dobil sem x·4"),
    kasneje("Izračunaj 3/4 + 5/4.", "= 2", "Pomnoži z dve. Koliko je $\\frac{3}{4} + \\frac{5}{4}$?"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  const neNapacno = [
    prvo("Odvajaj f(x) = √x. Dobil sem f' = 1/2√x"), prvo("Odvajaj f(x) = e^(-2x). Dobil sem f'(x) = -2e^-2x"),
    prvo("Izračunaj 2000 + 0,5. Dobil sem 2 000,5"), prvo("Pretvori 1,5 L v dl. Dobil sem 15 dl"),
    prvo("Reši enačbo 2x - 6 = 2. Dobil sem x = 3\nne, popravek: x = 4"),
  ];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) assert.notEqual(vrsta(k), "napacno", `pravilen ${i}`);
  assert.equal(vrsta(await prvo("Pretvori 1,5 L v dl. Dobil sem 15 dl")), "pravilno");
  assert.equal(vrsta(await kasneje("Določi teme parabole f(x) = 2x^2 - 8x + 3", "p = -b/2a = 8/4 = 2, q = f(2) = 8 - 16 + 3 = -5", "Kako izračunaš prvo koordinato temena $p$?")), "pravilno");
});

test("trinajsti pregled: »ni rešitev« ni račun, umik v besednem koraku, kandidati, vprašanje po delu", { skip }, async () => {
  const nePravilno = [
    prvo("Reši enačbo x^2 = 9. Dobil sem x = 3 ali x = -3. Ni rešitev."), prvo("Reši enačbo 2x = 12. Dobil sem x = 6 → ni rešitev"),
    kasneje("Reši enačbo 2x = 12.", "x = 6 → ni rešitev"), prvo("Reši neenačbo x - 3 > 0. Dobil sem x > 3. Ni rešitev."),
    prvo("Reši enačbo 3x = 18. Delim s 3 in dobim x = 6, ampak to ni prav"),
    prvo("Reši enačbo x^2 = 9. Ker je x^2 = 9, x = 3 ali x = -3, a negativna rešitev ne obstaja"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  const neNapacno = [
    prvo("Reši enačbo √(x + 6) = x. Kandidata sta x = 3 in x = -2"), prvo("Reši enačbo √(x + 6) = x. Dobil sem x = 3, x = -2 izpade"),
    kasneje("Reši enačbo √(x + 6) = x.", "x = 3 ali x = -2", "Kako rešiš dobljeno enačbo?"),
    kasneje("Izračunaj ∫ od 0 do 2 (2x + 1) dx.", "6", "Kaj dobiš, ko vstaviš zgornjo mejo?"),
    kasneje("Odvajaj f(x) = x^2 + 3x.", "f'(x) = 2x", "Odvajaj $x^2$. Kaj dobiš?"),
    prvo("Poenostavi (x+1)^2 - (x-1)^2. (x+1)^2 = x^2 + 2x + 1"),
    prvo("Reši enačbo 2x = 3. Dobil sem x = 1½"), prvo("Reši enačbo 3x - 7 = 11.\n3x - 7 = 11 / +7\n3x = 18 / :3\nx = 6"),
  ];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) assert.notEqual(vrsta(k), "napacno", `pravilen ${i}`);
  assert.notEqual(vrsta(await prvo("Reši enačbo √(x + 6) = x. Dobil sem x = 3, x = -2 ni rešitev")), "napacno");
});

test("štirinajsti pregled: sporočilo z zavrnitvijo, popravkom ali tujim virom nima sodbe", { skip }, async () => {
  const K = "Reši enačbo x^2 - 5x + 6 = 0.";
  const nePravilno = [
    kasneje(K, "x1 = 2, x2 = 3, x1 odpade"), kasneje(K, "x = 2 ali x = 3, x = 6/2 ne ustreza"),
    kasneje("Reši enačbo √(x + 3) = x - 3.", "x1 = 6, x2 = 1 (x1 ne ustreza)"),
    prvo("Reši enačbo √(x + 3) = x - 3. Dobil sem x = 6 in x = 1 (x = 6 ne ustreza)"),
    kasneje("Reši enačbo x^2 = 2.", "x = √2 ali x = -√2, -\\sqrt2 odpade"),
    prvo("Izračunaj ∫ 3x^2 + 2 dx. Dobil sem x^3 + 2x + C + 1"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  const neNapacno = [
    kasneje(K, "x = 2 in x = 3, x = 1 je tuja rešitev"), kasneje(K, "x = 1, ah ne, x = 2 in x = 3"),
    kasneje(K, "Photomath pravi x = 1, jaz pa x = 2 in x = 3"), prvo(`${K} Dobil sem x = 2 in x = 3, pri b) pa x = 1 in x = 4`),
    kasneje("Reši neenačbo x^2 - 5x + 6 > 0.", "x^2 - 5x + 6 = 0, x = 2 ali x = 3"),
    kasneje(K, "(x - 2)(x - 3) = x^2 - 5x + 6"), kasneje(K, "x = 2 in x = 3", "Kaj, če bi bil srednji člen +5x?"),
  ];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) assert.notEqual(vrsta(k), "napacno", `pravilen ${i}`);
  assert.equal(vrsta(await kasneje(K, "x = 2 ali x = 3")), "pravilno");
});

test("petnajsti pregled: zavrnitev z znakom (∅, ✖, 🚫, (−)) nima sodbe", { skip }, async () => {
  const K = "Reši enačbo x^2 = 9.";
  const nePravilno = [
    kasneje(K, "x = 3, x = -3 → ∅"), kasneje(K, "x = 3, x = -3\n∅"), kasneje(K, "x = 3, x = -3 → 🚫"),
    kasneje(K, "x = 3 → ✓, x = -3 → ✕"), kasneje(K, "x = 3 → (+), x = -3 → (-)"), kasneje(K, "x = 3, x = -3 → {}"),
    prvo(`${K} Dobil sem x = 3, x = -3 → ∅`), kasneje("Odvajaj f(x) = x^2.", "f'(x) = 2x → ✖"),
    kasneje("Reši sistem x + y = 5 in x - y = 1.", "x = 3, y = 2 → ⊘"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  assert.equal(vrsta(await kasneje(K, "x = 3 ali x = -3")), "pravilno");
  assert.notEqual(vrsta(await kasneje(K, "x = ±3")), "napacno");
});

test("šestnajsti pregled: račun z enotami, neznana predpona enote, negativna osnova", { skip }, async () => {
  const nePravilno = [
    prvo("Izračunaj 2 dm · 3 m. Dobil sem 6 dm^2"), prvo("Izračunaj 5 m · 20 cm. Dobil sem 100 cm^2"),
    kasneje("Izračunaj 3 km · 2 m.", "6 km^2"), prvo("Izračunaj 1,5 m · 2 m · 30 cm. Dobil sem 90 cm^3"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  const neNapacno = [
    prvo("Izračunaj 2 cm · 3 cm. Dobil sem 6 cm^2"), prvo("Izračunaj 2,5 m + 30 cm. Dobil sem 2,8 m"),
    prvo("Pretvori 50 dg v g. Dobil sem 5 g"), prvo("Pretvori 5 mN v N. Dobil sem 0,005 N"),
    prvo("Izračunaj (-8)^(2/3). Dobil sem 4"),
  ];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) assert.notEqual(vrsta(k), "napacno", `pravilen ${i}`);
  assert.equal(vrsta(await prvo("Pretvori 2,5 km v m. Dobil sem 2500 m")), "pravilno");
});

test("sedemnajsti pregled: konstanta ni prištevek, ukaz za drugo operacijo, vrednost dela z neznanko, dvoumen zapis", { skip }, async () => {
  const nePravilno = [
    prvo("Integriraj ∫ 3x^2 dx. Dobil sem x^3 + Cx"), prvo("Integriraj ∫ 3x^2 dx. Dobil sem (x + C)^3"),
    prvo("Integriraj ∫ 2x dx. Dobil sem x^2 + e^C"), kasneje("Integriraj ∫ 2x dx.", "x^2 + Cx + C"),
    kasneje("Odvajaj f(x) = x^3.", "3x^2", "Super. Odvajaj rezultat."), kasneje("Odvajaj f(x) = x^3.", "3x^2", "Zdaj ga odvajaj."),
    kasneje("Razširi (x + 2)(x + 3).", "x^2 + 5x + 6", "Lepo. Zdaj razstavi rezultat."),
    kasneje("Poenostavi 2x + 3x.", "5x", "Odlično. Reši."), kasneje("Reši enačbo x^2 - 5x + 6 = 0.", "x = 2 ali x = 3", "Koliko je rešitev?"),
    prvo("Reši sistem x + y = 5 in x - y = 1. Dobil sem x = 3 ali y = 2"), prvo("Reši enačbo 5x + 2 = 17. Dobil sem x = 3!"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  const neNapacno = [
    kasneje("Reši enačbo 2x + 3 = 7.", "4", "Koliko je $2x$?"), kasneje("Reši enačbo 2sin x - 1 = 0.", "1/2", "Koliko je $\\sin x$?"),
    kasneje("Odvajaj f(x) = x^3.", "6x", "Zdaj ga odvajaj."), kasneje("Razstavi x^2 - 5x + 6.", "x = 2 ali x = 3", "Zdaj reši."),
    prvo("Izračunaj ∫_0^1 2x dx. Dobil sem F(x) = x^2, torej 1"), prvo("Integriraj ∫ 2x dx. Dobil sem x^2 + ln C"),
    prvo("Reši enačbo x^2 - 5x + 6 = 0. Dobil sem x = 2 x = 3"), prvo("Reši enačbo x^2 = 9\nx > 0\nx = 3"),
  ];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) assert.equal(vrsta(k), null, `pravilen ${i}`);
  assert.equal(vrsta(await prvo("Izračunaj $\\int_0^2 x^2 dx$. Dobil sem 8/3")), "pravilno");
  assert.notEqual(vrsta(await prvo("Integriraj ∫ 2x dx. Dobil sem x^2 + C")), "napacno");
});

test("osemnajsti pregled: argument funkcije brez oklepaja, meja neenačbe, dvoumno vprašanje inštruktorja", { skip }, async () => {
  const nePravilno = [
    prvo("Poenostavi log_3 9^x. Dobil sem 2^x"), prvo("Izračunaj log_2 1/8. Dobil sem 0"), prvo("Izračunaj log_2 2^-3. Dobil sem 1"),
    prvo("Reši enačbo ln e^x + x = 3. Dobil sem x = 2"), kasneje("Odvajaj f(x) = ln e^(2x).", "f'(x) = 1/x"),
    prvo("Reši neenačbo 3x - 7 > 11. Dobil sem x > 18/3"), prvo("Reši neenačbo 3x - 7 > 11. Dobil sem x > 4 + 2"),
    prvo("Reši neenačbo -2x ≤ 6. Dobil sem x ≥ -6/2"), prvo("Reši neenačbo e^x > 1. Dobil sem x > ln 1"),
    prvo("Reši neenačbo x^2 > 8. Dobil sem x < -√8 ali x > √8"), kasneje("Poenostavi 2a + 3a.", "3a^2", "Koliko je $6a/2a$?"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  const neNapacno = [
    prvo("Reši enačbo log 10^x = 3. Dobil sem x = 3"), prvo("Izračunaj log_2 1/8. Dobil sem -3"), prvo("Izračunaj sin 3π/2. Dobil sem -1"),
    prvo("Reši enačbo x^2 = 8. Dobil sem x = ±2√2"), kasneje("Poenostavi 2a + 3a.", "2 ln|a|", "Koliko je $\\ln a^2$?"),
  ];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) assert.notEqual(vrsta(k), "napacno", `pravilen ${i}`);
  assert.equal(vrsta(await prvo("Reši neenačbo 3x - 7 > 11. Dobil sem x > 6")), "pravilno");
  // »ln e^2«: (ln e)^2 ali ln(e^2)? od petindvajsetega pregleda brez sodbe, nikoli »napačno«
  assert.notEqual(vrsta(await prvo("Izračunaj ln e^2. Dobil sem 2")), "napacno");
});

test("devetnajsti pregled: \\frac z mešanimi oklepaji, Unicode potence, »sin 2 x«, dvoumne navpičnice", { skip }, async () => {
  const nePravilno = [
    prvo("Izračunaj $\\frac{1}2 + \\frac{1}3$. Dobil sem $\\frac{2}5$"), prvo("Reši enačbo $\\frac{2}x = 4$. Dobil sem x = 2"),
    prvo("Reši enačbo √x² = 9. Dobil sem x = 9"), prvo("Odvajaj f(x) = √x². Dobil sem f'(x) = 1"), prvo("Izračunaj 2³². Dobil sem 512"),
    prvo("Odvajaj f(x) = x²³. Dobil sem f'(x) = 8x^7"), prvo("Reši enačbo sin 2 x = 0. Dobil sem x = 0"),
    prvo("Odvajaj f(x) = ln 2 x. Dobil sem f'(x) = ln 2"), prvo("Izračunaj |2|-3|-5|. Dobil sem -13"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  const neNapacno = [
    prvo("Izračunaj sin 60°. Dobil sem $\\frac{\\sqrt{3}}2$"), prvo("Reši enačbo 2x = 3. Dobil sem $x = \\frac{3}2$"),
    prvo("Poenostavi (2πr)^2. Dobil sem 4π²r²"), prvo("Poenostavi (2^a)^b. Dobil sem 2^ab"), prvo("Reši enačbo 3x = 1. Dobil sem x = 0,(3)"),
    prvo("Izračunaj |2|-3|-5|. Dobil sem 1"), prvo("Reši enačbo x^2 = 9. Dobil sem x = +-3"),
  ];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) assert.notEqual(vrsta(k), "napacno", `pravilen ${i}`);
  assert.equal(vrsta(await prvo("Reši enačbo |x - 1| = |x + 1|. Dobil sem x = 0")), "pravilno");
  assert.equal(vrsta(await prvo("Izračunaj $\\frac{1}{2} + \\frac{1}{3}$. Dobil sem $\\frac{5}{6}$")), "pravilno");
});

test("dvajseti pregled: ostanek TeX, ki bi ga pretvornik izbrisal, deljenje s številom pred π, decimalke zaokrožitve", { skip }, async () => {
  const nePravilno = [
    prvo("Izračunaj $\\sqrt(16) + \\sqrt(9)$. Dobil sem 25"), prvo("Reši enačbo $\\sqrt (x+1) = 2$. Dobil sem x = 1"),
    prvo("Izračunaj $\\frac {1}{2} + \\frac {1}{4}$. Dobil sem 26"), prvo("Izračunaj ${2^{3}}^{2}$. Dobil sem 512"),
    prvo("Odvajaj $f(x) = \\cos{3x - 1}$. Dobil sem $-3\\sin(3x)$"), prvo("Izračunaj $\\sqrt\\sqrt{16}$. Dobil sem 16"),
    prvo("Izračunaj $\\sqrt 16$. Dobil sem 6"), prvo("Izračunaj 4/2π. Dobil sem 2π"), kasneje("Izračunaj 2 + 3.", "1/4", "Koliko je $\\sqrt\\frac{1}{4}$?"),
    prvo("Izračunaj 0,333 · 3 na dve decimalki. Dobil sem 1"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  const neNapacno = [
    prvo("Izračunaj $\\frac {3}{4} + 0$. Dobil sem $\\frac {3}{4}$"), prvo("Izračunaj cos 2π. Dobil sem 1"), prvo("Izračunaj π/2π. Dobil sem 1"),
    prvo("Izračunaj ${2^{3}}^{2}$. Dobil sem 64"), prvo("Izračunaj $\\sqrt\\sqrt{16}$. Dobil sem 2"),
  ];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) assert.notEqual(vrsta(k), "napacno", `pravilen ${i}`);
  assert.equal(vrsta(await prvo("Izračunaj $\\frac{1}{2} + \\frac{1}{4}$. Dobil sem $\\frac{3}{4}$")), "pravilno");
});

test("enaindvajseti pregled: kotna funkcija golega števila pred besedo, primitivna funkcija s skokom, negativna osnova v TeX", { skip }, async () => {
  const nePravilno = [
    prvo("Izračunaj sin 30 na dve decimalki. Dobil sem -0,99"), kasneje("Izračunaj cos 60 na eno decimalko.", "-1,0"),
    kasneje("Izračunaj ∫ 1/(1 + x^2) dx.", "-arctan(1/x) + C"), kasneje("Izračunaj ∫ 1/(1 + x^2) dx.", "arctan((1 + x)/(1 - x)) + C"),
    prvo("Izračunaj $\\sqrt{-4}$. Dobil sem 2i"), prvo("Izračunaj sin 30°^2. Dobil sem 1/4"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  const neNapacno = [
    prvo("Izračunaj sin 30 na dve decimalki. Dobil sem 0,50"), kasneje("Izračunaj 2 + 3.", "1/2", "Koliko je $\\sin 30$?"),
    prvo("Izračunaj $(-8)^{\\frac{1}{3}}$. Dobil sem -2"), prvo("Izračunaj (-32)^0,2. Dobil sem -2"),
    kasneje("Izračunaj ∫ -1/(1 + x^2) dx.", "arcctg x + C"),
  ];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) assert.notEqual(vrsta(k), "napacno", `pravilen ${i}`);
  assert.equal(vrsta(await prvo("Izračunaj √((-3)^2). Dobil sem 3")), "pravilno");
});

test("dvaindvajseti pregled: »log (x)« s presledkom je desetiški, fakulteta na koncu naloge, deljenje » : « pred odgovorom", { skip }, async () => {
  const nePravilno = [
    prvo("Izračunaj ∫ 2/x dx. Dobil sem 2 log (|x|) + C"), prvo("Odvajaj f(x) = x ln x. Dobil sem f'(x) = log (x) + 1"),
    prvo("Izračunaj 2 · 3! Dobil sem 6"), prvo("Izračunaj 5!/3! Dobil sem 40"), prvo("Izračunaj 4 + 4 : 4 + 4 = 8"),
    prvo("Izračunaj e^(-∞). Dobil sem 0"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  const neNapacno = [
    prvo("Reši enačbo log (x + 1) = 1. Dobil sem x = 9"), prvo("Izračunaj log (100). Dobil sem 2"), prvo("Izračunaj 3/4 : 3/8 = 2"),
    prvo("Izračunaj 2 · 3! Dobil sem 12"),
  ];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) assert.notEqual(vrsta(k), "napacno", `pravilen ${i}`);
  assert.equal(vrsta(await prvo("Izračunaj 5!/3!. Dobil sem 20")), "pravilno");
  assert.equal(vrsta(await prvo("Izračunaj 3/4 : 3/8. Dobil sem 2")), "pravilno");
});

test("triindvajseti pregled: puščica, zapis operacije in številka v oklepaju v nalogi, nadaljevanje naloge v novi vrstici", { skip }, async () => {
  const nePravilno = [
    prvo("Reši enačbo 2^x = 8 → 16. Dobil sem x = 3"), prvo("2x + 3 = 9 → 4\nx = 3"), kasneje("Reši enačbo 3x - 1 = 8 → 9", "x = 3"),
    prvo("Reši 2x + 3 = 9 / -3\nx = -3"), prvo("Reši enačbo x - 2 = 4 / +2. Rezultat je x = 4"), kasneje("Reši 2x + 3 = 9 / -3", "x = -3"),
    prvo("Reši 2x = 10 /2\nx = 5/2"), prvo("Reši x^2 - 5x + 6 = 0\nx = 2\n(še x = 3?)"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  const neNapacno = [
    prvo("Reši 2x + 3 = 9 / -3. Dobil sem x = 3"), prvo("Izračunaj 2/3 + 1/4\n- 1/6\n= 3/4"), prvo("Reši 3(x - 2) = 2x + 1 (5)\nx = 7"),
    prvo("Reši 2x + 3 = 9 → 7. Dobil sem x = 2"),
  ];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) assert.notEqual(vrsta(k), "napacno", `pravilen ${i}`);
  assert.equal(vrsta(await prvo("Reši enačbo x^2 - 5x + 6 = 0.\n- x = 2\n- x = 3")), "pravilno");
  assert.equal(vrsta(await prvo("Izračunaj log (100). Dobil sem 2")), "pravilno");
});

// kot app.js: firstPre in taskMsg iz zadnjega učenčevega sporočila, ki ga presolve prepozna
async function pogovor(earlier, text, prevTutorText = "Kaj dobiš?") {
  let firstPre = null, taskMsg = "", at = -1;
  for (let i = earlier.length - 1; i >= 0 && !firstPre; i--) { firstPre = presolve(earlier[i], { first: i === 0, narrow: false }); at = i; }
  if (firstPre) taskMsg = earlier[at];
  if (firstPre && earlier.slice(at + 1).some(looksLikeTask)) firstPre = null;
  return sodbaKlepeta({ text, isFirst: false, claimAsked: true, earlier, taskMsg, firstPre, prevTutorText, stepVerdict, presolve, looksLikeTask });
}

test("štiriindvajseti pregled: učenčevo sporočilo za nalogo (popravek, pogoj, druga zahteva) in izgovorjeni »minus«", { skip }, async () => {
  const nePravilno = [
    pogovor(["Izračunaj √8.", "na 2 decimalki prosim"], "2√2"), pogovor(["Odvajaj f(x) = x^3 - 3x.", "drugi odvod prosim"], "f'(x) = 3x^2 - 3"),
    pogovor(["Reši enačbo x^2 - 5x + 6 = 0.", "Popravek: x^2 + 5x + 6 = 0"], "x = 2, x = 3"), pogovor(["Reši enačbo 3x + 5 = 14.", "pa 3x + 5 = 20?"], "x = 3"),
    pogovor(["Izračunaj log 100.", "z osnovo 2"], "2"), pogovor(["Reši enačbo x^2 = 16.", "x > 0"], "x = 4, x = -4"), pogovor(["Izračunaj 2/3 + 1/4.", "Ups, 2/3 - 1/4"], "11/12"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  const neNapacno = [
    kasneje("Izračunaj 2 - 3.", "minus 1"), kasneje("Izračunaj 1/2 - 1/3 - 1/2.", "minus 1/3"), prvo("Izračunaj 2 - 7. Dobim minus 5."),
    pogovor(["Reši enačbo 3x + 5 = 14.", "Pomota: enačba je 3x + 5 = 11."], "x = 2"), pogovor(["Izračunaj 3 · 4 + 2.", "oklepaj: 3 · (4 + 2)"], "18"),
  ];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) assert.notEqual(vrsta(k), "napacno", `pravilen ${i}`);
  assert.equal(vrsta(await pogovor(["Reši enačbo 3x + 5 = 14."], "x = 3")), "pravilno");
  assert.equal(vrsta(await pogovor(["Reši enačbo 3x + 5 = 14.", "Reši enačbo 3x + 5 = 20."], "x = 5")), "pravilno");
});

test("petindvajseti pregled: namig »Kako …?« o drugi količini, nezračunan produkt, številki s presledkom, »lahko«", { skip }, async () => {
  const nePravilno = [
    pogovor(["Odvajaj f(x) = sin x."], "cos x", "Kako odvajaš tangens?"), pogovor(["Izračunaj ∫ cos x dx."], "sin x + C", "Kako integriraš sin x?"),
    pogovor(["Izračunaj 2/3 + 1/4."], "11/12", "Kako izračunaš obratno vrednost?"), pogovor(["Odvajaj f(x) = sin x."], "cos x", "Uporabi tabelo odvodov in povej f'(π)."),
    pogovor(["Reši enačbo 3x + 5 = 14."], "x = 3", "Kako rešiš drugo enačbo?"), pogovor(["Reši enačbo x^2 - 5x + 6 = 0."], "x = 2, x = 3", "Uporabi obrazec za D. Kaj dobiš?"),
    kasneje("Izračunaj 3 · 4 + 2.", "7*2"), kasneje("Izračunaj 2^5.", "(4)(8)"), kasneje("Reši enačbo 3x = 54.", "x = 2*9"), kasneje("Izračunaj 7 · 8.", "7 8"),
    kasneje("Izračunaj 2 + 3.", "1 5"), prvo("Izračunaj 3 4 + 1. Dobil sem 13."), kasneje("Reši enačbo 2x + 3 = 11.", "lahko da x = 4"), kasneje("Izračunaj 1/2 + 1/3.", "5/6 lahko"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  const neNapacno = [pogovor(["Odvajaj f(x) = sin x."], "-sin x", "Kako odvajaš cos x?"), pogovor(["Izračunaj 2/3 + 1/4."], "12/11", "Kaj je obratna vrednost rezultata?")];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) assert.notEqual(vrsta(k), "napacno", `pravilen ${i}`);
  assert.equal(vrsta(await pogovor(["Odvajaj f(x) = (x + 1)/(x - 1)"], "f'(x) = -2/(x-1)^2", "Uporabi pravilo za odvod kvocienta.")), "pravilno");
  assert.equal(vrsta(await kasneje("Izračunaj 1000,5 + 1000.", "2 000,5")), "pravilno");
  assert.equal(vrsta(await prvo("Izračunaj ∫ od 1 do 3 2x dx. Dobil sem 8.")), "pravilno");
});

test("šestindvajseti pregled: logaritem z osnovo in potenco, deljenje pred produktom brez znaka, dvojna potenca s črko, oštevilčena naloga", { skip }, async () => {
  const nePravilno = [
    prvo("Izračunaj log_2 8^2. Dobil sem 6."), kasneje("Izračunaj log_3 27^2.", "6"), prvo("Reši enačbo log_2 x^2 = 4. Dobil sem x = 4, x = -4."),
    prvo("Izračunaj 6 ÷ 2(1 + 2). Dobil sem 9."), prvo("Izračunaj 1 ÷ 2π. Dobil sem π/2."), kasneje("Izračunaj 12 : 2√3.", "6√3"),
    prvo("Odvajaj f(x) = e^x^2. Dobil sem 2x e^(x^2)."), kasneje("Izračunaj ∫ 2x e^x^2 dx.", "e^(x^2) + C"), prvo("Reši enačbo 2^x-1 = 7. Dobil sem x = 3."),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  const neNapacno = [kasneje("Poenostavi 12x^2 : 4x.", "3x"), prvo("4. x^2 = 16\nx = ±4"), prvo("2. 2x = 8\nx = 4"), prvo("Reši enačbo x^2 - 6x + 5 = 0. Dobil sem x = 1,5.")];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) assert.notEqual(vrsta(k), "napacno", `pravilen ${i}`);
  assert.equal(vrsta(await prvo("Pretvori 6,75 m v mm.\nRešitev: 6,75 m = 6750 mm ok?")), "pravilno");
});

test("sedemindvajseti pregled: pogoj v učenčevem sporočilu pred nalogo, neznanka z, w, n, k", { skip }, async () => {
  const nePravilno = [
    pogovor(["Enačbe rešujemo v množici naravnih števil.", "Reši x^2 - x - 6 = 0."], "x = 3, x = -2"), pogovor(["Pogoj: x > 0", "Reši enačbo x^2 = 4."], "x = 2, x = -2"),
    pogovor(["Rezultat mora biti v obliki ulomka.", "Izračunaj 0,25 + 0,5."], "0,75"), pogovor(["Rešitev zapiši v stopinjah.", "Reši enačbo sin x = 1/2."], "π/6"),
    prvo("Reši enačbo z^3 = 1. Dobila sem z = 1."), kasneje("Reši enačbo z^4 = 16.", "z = 2, z = -2"), kasneje("Reši enačbo n^2 - n - 6 = 0.", "n = 3, n = -2"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  assert.equal(vrsta(await pogovor(["Živjo", "Imam test jutri", "Reši enačbo 3x - 7 = 11."], "x = 6")), "pravilno");
  assert.equal(vrsta(await pogovor(["Reši enačbo 2x = 4.", "x = 2", "Reši enačbo 3x - 7 = 11."], "x = 6")), "pravilno");
});

test("osemindvajseti pregled: pogoj v inštruktorjevi povedi pred namigom o metodi ali pred »koliko je $…$?«", { skip }, async () => {
  const nePravilno = [
    kasneje("Reši enačbo x^2 - 9 = 0.", "x = 3, x = -3", "Iščemo nenegativne rešitve. Kako rešiš enačbo?"), kasneje("Izračunaj 3/4 + 1/2.", "5/4", "Rezultat podaj v procentih. Kako izračunaš?"),
    kasneje("Reši enačbo x^2 - 9 = 0.", "x = 3, x = -3", "Naloga zahteva rešitev v prvem kvadrantu. Kako rešiš enačbo?"),
    kasneje("Izračunaj 7/3.", "7/3", "Na dve decimalki natančno, koliko je $\\frac{7}{3}$?"), kasneje("Izračunaj √50.", "5√2", "Zaokroženo na desetinke, koliko je $\\sqrt{50}$?"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  const neNapacno = [kasneje("Reši enačbo x^2 - 9 = 0.", "x = 3", "Iščemo nenegativne rešitve. Kaj dobiš?"), kasneje("Reši enačbo 2x + 3 = 8.", "x = 250", "Rešitev potrebujemo v centimetrih, x je podan v metrih. Kako rešiš enačbo?")];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) assert.equal(vrsta(k), null, `pravilen ${i}`);
  assert.equal(vrsta(await kasneje("Odvajaj f(x) = (3x^2 - 1)^4", "f'(x) = 24x(3x^2 - 1)^3", "Uporabi pravilo za odvod sestavljene funkcije. Kaj dobiš?")), "pravilno");
});

test("devetindvajseti pregled: pretvorba z napačnim vmesnim korakom, izbira rešitve, naloga inštruktorja prej", { skip }, async () => {
  const nePravilno = [
    kasneje("Pretvori 72 km/h v m/s.", "72 km/h · 3,6 = 20 m/s"), prvo("Pretvori 5 km v m.\n5 x 100 = 5000 m"), prvo("Pretvori 72 km/h v m/s. Prišla sem do 72 · 3,6 = 20 m/s."),
    kasneje("Reši enačbo x^2 - 9 = 0.", "x = 3, x = -3", "Katera rešitev torej?"), kasneje("Reši enačbo x^2 - 5x + 6 = 0.", "x = 2, x = 3", "Koliko je a?"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  const zgodovina = [{ role: "assistant", content: "Ploščina pravokotnika je 10, ena stranica je za 3 daljša. Zapiši enačbo." }, { role: "user", content: "Reši x^2 + 3x - 10 = 0" }, { role: "assistant", content: "Kaj dobiš?" }, { role: "user", content: "x1 = 2, x2 = -5" }];
  const earlier = ["Reši x^2 + 3x - 10 = 0"];
  assert.equal(vrsta(await sodbaKlepeta({ text: "x1 = 2, x2 = -5", isFirst: false, claimAsked: true, earlier, zgodovina, textOf: (m) => m.content, taskMsg: earlier[0], firstPre: presolve(earlier[0], { first: true, narrow: false }), prevTutorText: "Kaj dobiš?", stepVerdict, presolve, looksLikeTask })), null);
  assert.equal(vrsta(await kasneje("Pretvori 72 km/h v m/s.", "72 : 3,6 = 20 m/s")), "pravilno");
  assert.notEqual(vrsta(await kasneje("Izračunaj (2/3 + 1/4) · 12.", "11/12", "Kaj dobiš, ko sešteješ ulomka?")), "napacno");
});

test("trideseti pregled: pogoj z besedami v starejšem sporočilu inštruktorja, izgubljen eksponent, vektor (1,2)", { skip }, async () => {
  const zg = (pred, naloga) => [...pred.map((c) => ({ role: "assistant", content: c })), { role: "user", content: naloga }, { role: "assistant", content: "Kaj dobiš?" }];
  const zZgodovino = (pred, naloga, text) => sodbaKlepeta({ text, isFirst: false, claimAsked: true, earlier: [naloga], zgodovina: [...zg(pred, naloga), { role: "user", content: text }], textOf: (m) => m.content, taskMsg: naloga, firstPre: presolve(naloga, { first: true, narrow: false }), prevTutorText: "Kaj dobiš?", stepVerdict, presolve, looksLikeTask });
  const nePravilno = [
    zZgodovino(["Vse rezultate zaokroži na dve decimalki. Pošlji prvo nalogo."], "Izračunaj ∫ od 0 do 2 x^2 dx", "8/3"),
    zZgodovino(["Pazi, x je število učencev, zato je naravno število."], "Reši neenačbo 2x - 3 > -9", "x > -3"),
    kasneje("Razširi (x + 1)2", "2x + 2"), prvo("Reši enačbo x 2 − 3 x = 0. Dobil sem x = 0"), kasneje("Reši enačbo (x - 3)2 = 16", "x = 11"), kasneje("Izračunaj (1,2)·(3,4)", "4,08"),
  ];
  for (const [i, k] of (await Promise.all(nePravilno)).entries()) assert.notEqual(vrsta(k), "pravilno", `primer ${i}`);
  const neNapacno = [kasneje("Razširi (x + 1)2", "x^2 + 2x + 1"), prvo("Reši enačbo x2 − 5x + 6 = 0. Dobil sem x = 2 in x = 3"), prvo("Izračunaj 3/4 −\n1/6 = 7/12"), kasneje("Izračunaj 7 : 4.", "1 ost. 3")];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) assert.notEqual(vrsta(k), "napacno", `pravilen ${i}`);
  assert.equal(vrsta(await zZgodovino(["Živjo! Kako ti lahko pomagam?"], "Reši enačbo 3x - 7 = 11.", "x = 6")), "pravilno");
});

test("enaintrideseti pregled: dvojna neenačba v uniji in »a ± b« nista lažno zavrnjena", { skip }, async () => {
  const neNapacno = [prvo("Reši neenačbo x^3 > x. Dobil sem -1 < x < 0 ali x > 1."), kasneje("Reši neenačbo x^3 > x", "-1 < x < 0 ali x > 1"), prvo("Reši x^2 - 5x + 6 = 0\nx = 5/2 ± 1/2")];
  for (const [i, k] of (await Promise.all(neNapacno)).entries()) {
    assert.notEqual(vrsta(k), "napacno", `pravilen ${i}`);
    assert.notEqual(k?.verdict?.partial, true, `ne delno ${i}`);
  }
  // »x = ±3« ostane ujeta napaka (stepVerdict)
  assert.equal(vrsta(await prvo("Reši enačbo x^3 = -27. Dobil sem x = ±3")), "napacno");
});

test("najdba niti kalkulatorja (10. 12.): inštruktorjevo »kaj bi dobil, če bi …« je druga naloga: brez sodbe", { skip }, async () => {
  for (const [n, t, p] of [
    ["Razstavi x^2 - 6x + 8", "(x - 3)^2", "Kaj bi dobil, če bi bilo zadnje število devet?"],
    ["Razstavi x^2 - 6x + 8", "(x + 2)(x + 4)", "Kaj bi dobil, če bi bil pred šest iks plus?"],
    ["Poenostavi (a + 2)^2 - a^2", "6a + 9", "Kaj bi dobil, če bi bila na mestu dvojke trojka?"],
    ["Razstavi x^2 - 6x + 8", "(x - 3)^2", "What would you get if the last number were nine?"],
  ]) assert.equal((await kasneje(n, t, p))?.verdict ?? null, null, p);
  assert.equal((await kasneje("Razstavi x^2 - 6x + 8", "(x - 3)^2"))?.verdict?.wrong, true);
});

test("42. pregled: inštruktor spremeni nalogo z glagolom ali besedo za število (»ponovi z devetko«, »z enajst na desni«): brez sodbe", { skip }, async () => {
  for (const [t, p] of [["x = 3", "Kaj dobiš, če desno stran povečaš za dva?"], ["x = 3", "Ponovi z devetko."], ["x = 4", "Kaj dobiš z enajst na desni?"],
    ["x = 4", "Try eleven instead."], ["x = 1", "Kaj dobiš s koeficientom štiri?"], ["x = 4", "Pa z dvajset na koncu?"]])
    assert.equal((await kasneje("Reši enačbo 2x + 3 = 7.", t, p))?.verdict ?? null, null, p);
  assert.equal((await kasneje("Reši enačbo 2x + 3 = 7.", "x = 3"))?.verdict?.wrong, true);
});

test("43. pregled: inštruktorjevo vprašanje zunaj zaprtega besednjaka (drug jezik, ukaz, »tista z minusom«): brez sodbe", { skip }, async () => {
  for (const [n, t, p] of [["Reši enačbo x^2 = 9.", "x = 3", "Which solution is positive?"], ["Reši enačbo x^2 = 9.", "x = 3", "Welche Lösung ist positiv?"],
    ["Reši enačbo 2x + 3 = 11.", "x = 19/2", "Podvoji desno stran."], ["Reši enačbo x^2 = 16.", "x = -4", "Tista z minusom?"],
    ["Reši enačbo x^2 - 3x = 0.", "x = 3", "Kaj je neničelna rešitev?"]])
    assert.equal((await kasneje(n, t, p))?.verdict ?? null, null, p);
  assert.equal((await kasneje("Reši enačbo 2x + 3 = 11.", "x = 5", "Prenesi $3$ na desno stran."))?.verdict?.wrong, true);
});

test("46. pregled: namig ali ukaz za en člen sestavljene naloge, več vmesnih vrednosti: brez sodbe", { skip }, async () => {
  for (const [n, t, p] of [["Izračunaj |3 - 4i| + 2.", "5", "Uporabi obrazec za absolutno vrednost."], ["Izračunaj 12/18 + 1/6.", "2/3", "Okrajšaj ulomek."],
    ["Poenostavi (x^2 + x)/x + 2x.", "x + 1", "Izpostavi x."], ["Izračunaj 2 tg 45°.", "1", "Koliko je tangens?"], ["Izračunaj 2 log_3 9 - 1.", "2", "Izračunaj vrednost logaritma."],
    ["Izračunaj ∫ (3x^2 + 2x) dx.", "x^3 + C", "Integriraj potenco."], ["Odvajaj f(x) = x^2 sin x + 3x.", "2x sin x + x^2 cos x", "Uporabi pravilo za odvod produkta."],
    ["Izračunaj 3/4 + 1/6.", "$\\frac{9}{12}$ in $\\frac{2}{12}$", "Kaj dobiš?"], ["Izračunaj 3/4 + 1/6.", "9/12 oziroma 2/12", "Kaj dobiš?"]])
    assert.equal((await kasneje(n, t, p))?.verdict ?? null, null, p);
  assert.equal((await kasneje("Odvajaj f(x) = 5x^3 - 2x + 7", "f'(x) = 15x^2 - 2 + 7", "Odvajaj člen za členom."))?.verdict?.wrong, true);
  assert.equal((await kasneje("Izračunaj 12/18 + 1/6.", "1", "Kaj dobiš?"))?.verdict?.wrong, true);
});

test("45. pregled: matematika inštruktorja zunaj $…$, ukaz za podoperacijo, odvod odvoda: brez sodbe", { skip }, async () => {
  for (const [n, t, p] of [["Izračunaj √64 + 2^3.", "8", "Koliko je \\(\\sqrt{64}\\)?"], ["Reši enačbo x^2 - 5x + 6 = 0.", "x = 3", "Koliko je x₁?"],
    ["Reši enačbo x^2 - 5x + 6 = 0.", "x = 3", "Kaj dobiš z »+«?"], ["Reši enačbo 2x + 6 = 0.", "x = 3", "Reši 2x = 6."],
    ["Izračunaj sin 30° + cos 60°.", "1/2", "Koliko je sin 30°?"], ["Izračunaj (3 + 4i)(1 - 2i).", "5√5", "Izračunaj absolutno vrednost."],
    ["Izračunaj (3 + 4i)(1 - 2i).", "5√5", "Kako izračunaš absolutno vrednost?"], ["Izračunaj 1/2 + 1/4 · 2/3.", "1/6", "Zmnoži ulomka."],
    ["Poenostavi (x - 1)(x + 1) + 2x.", "x^2 - 1", "Kar zmnoži."], ["Odvajaj f(x) = x^3 - 2x.", "6x", "Odvajaj odvod."],
    ["Izračunaj 3/4 + 1/6.", "9/12 in 2/12", "Kaj dobiš?"], ["Izračunaj 3/4 + 1/6.", "12", "Razširi ulomka."]])
    assert.equal((await kasneje(n, t, p))?.verdict ?? null, null, p);
  assert.equal((await kasneje("Izračunaj (2 + 3i)(1 - i)", "2 - 2i + 3i - 3i^2 = 2 + i - 3 = -1 + i", "Zmnoži vsak člen z vsakim."))?.verdict?.wrong, true);
});

test("44. pregled: vprašanje po drugem delu (»Kateri x ni rešitev?«, »Kaj dobiš na desni?«, »Kaj mora veljati za x?«), gol ukaz: brez sodbe", { skip }, async () => {
  for (const [n, t, p] of [["Reši enačbo log_2(x) + log_2(x - 2) = 3.", "x = -2", "Kateri x ni rešitev?"],
    ["Poenostavi (x + 1)^2 + (x - 1)^2.", "x^2 - 2x + 1", "Kaj dobiš na desni?"], ["Reši neenačbo log_3(x - 2) > 1.", "x > 2", "Kaj mora veljati za x?"],
    ["Poenostavi (x - 2)^2 + 4x.", "x^2 - 4x + 4", "Zmnoži."], ["Izračunaj 2/3 + 1/4.", "3/12", "Razširi ulomek s 3."]])
    assert.equal((await kasneje(n, t, p))?.verdict ?? null, null, p);
  assert.equal((await kasneje("Reši neenačbo -3x + 2 ≥ 11", "x ≥ -3", "Prav. Kaj dobiš za $x$?"))?.verdict?.wrong, true);
});
