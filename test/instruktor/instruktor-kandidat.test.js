// Popravki inštruktorja (server/instruktor/instruktor-kandidat.js, j 21. 11. 2026): predlogi s/z in k/h, notranje oznake,
// pretakanje enako kot končni prikaz (vklopljeno za vse), izbira prompta kandidata z EVKLID_INSTRUKTOR_KANDIDAT.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { spawnSync } from "node:child_process";
import { fixPrepositions, stripLabels, polishReply, polishHold, kandidatOn, jezikOdgovora, fixMixedScript } from "../../server/instruktor/instruktor-kandidat.js";
import { createStreamFilter, replyText, stripMeta, stripLeadPhrase } from "../../server/instruktor/meta.js";
import { templatePath, PROMPT_PATH, KANDIDAT_PROMPT_PATH, SPLIT_MARKER } from "../../server/instruktor/prompt.js";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";

test("predlogi s/z in k/h: primeri iz ocen meritve 19. 11. in pravilni zapisi ostanejo", () => {
  const prav = {
    "Ali lahko $32$ zapišeš kot potenco s osnovo $2$?": "Ali lahko $32$ zapišeš kot potenco z osnovo $2$?",
    "Jaz te bom vodil s vprašanji.": "Jaz te bom vodil z vprašanji.",
    "Poglej k grafu.": "Poglej h grafu.",
    "Pojdi h točki $A$.": "Pojdi k točki $A$.",
    "S osnovo $3$ zapiši $27$.": "Z osnovo $3$ zapiši $27$.",
    "Primerjaj z sliko.": "Primerjaj s sliko.",
    "Kaj se zgodi k koncu intervala?": "Kaj se zgodi h koncu intervala?",
  };
  for (const [a, b] of Object.entries(prav)) assert.equal(fixPrepositions(a), b, a);
  for (const ok of ["S tem dobiš $x$.", "s pomočjo grafa", "z osnovo $2$", "h grafu", "k točki", "s tem", "z vodo", "s hitrostjo"]) {
    assert.equal(fixPrepositions(ok), ok, ok);
  }
});

test("predlogi: nikoli v LaTeX, kodi, povezavi, pred številko, formulo, kratico ali za količino", () => {
  for (const t of [
    "$a s b$ in $k grafu$",
    "$$s osnovo$$",
    "\\(s osnovo\\) in \\[k grafu\\]",
    "`s osnovo` in ```\nk grafu\n```",
    "Glej https://primer.si/s osnovo",
    "s $x$ in k $5$",
    "s 5 in k 5",
    "Prevozil je 5 s dolgo pot.",
    "z ATP in s DNA",
    "s je pot, h je višina, k pomeni naklon",
    "Višino h zapiši kot ulomek.",
    "Točka S leži na premici.",
    "<<IZBIRE [\"s osnovo\"]>>",
    "{{IME}}, k {{IME}}",
  ]) {
    assert.equal(fixPrepositions(t), t, t);
  }
});

test("oznake »Najprej priklic:« in »Najprej preveri predznanje:« izginejo, vprašanje ostane", () => {
  assert.equal(stripLabels("Super, da jo želiš rešiti sama. Najprej preveri predznanje: kako bi za funkcijo $x^2$ poiskala primitivno funkcijo?"), "Super, da jo želiš rešiti sama. Kako bi za funkcijo $x^2$ poiskala primitivno funkcijo?");
  assert.equal(stripLabels("Prav, rešiva jo korak za korakom.\n\nNajprej priklic: kako po komponentah zapišemo skalarni produkt?"), "Prav, rešiva jo korak za korakom.\n\nKako po komponentah zapišemo skalarni produkt?");
  assert.equal(stripLabels("**Najprej priklic predznanja:**\n\nKaj veš o potencah?"), "Kaj veš o potencah?");
  assert.equal(stripLabels("### Priklic predznanja\nKaj je odvod?"), "Kaj je odvod?");
  assert.equal(stripLabels("Najprej priklic: $2^3$ je koliko?"), "$2^3$ je koliko?");
  // Navaden stavek in oznaka sredi stavka ostaneta.
  for (const ok of ["Najprej preveri, kaj veš o sinusu: kaj pomeni $\\sin x$?", "To je priklic: dober za spomin.", "Uporabi najprej priklic predznanja."]) {
    assert.equal(stripLabels(ok), ok);
  }
});

test("popravek predlogov le v slovenščini (v hrvaščini je »s osnovom« pravilno)", () => {
  assert.equal(polishReply("Najprej priklic: s osnovom", { language: "hr" }), "S osnovom");
  assert.equal(polishReply("potenco s osnovo $2$", { language: "sl" }), "potenco z osnovo $2$");
});

test("zadrževanje pri pretakanju: predlog brez besede in začetek oznake", () => {
  assert.equal(polishHold("Zapiši s"), 1);
  assert.equal(polishHold("Zapiši s osno"), 6);
  assert.equal(polishHold("Zapiši s osnovo,"), 0);
  assert.ok(polishHold("Dobro. Najprej pri") >= 11);
  assert.ok(polishHold("Dobro. Najprej priklic:") >= 16);
  assert.equal(polishHold("Dobro. Pravilno"), 0);
});

const odgovori = [
  'Super, da jo želiš rešiti sama. Najprej preveri predznanje: kako bi za funkcijo $x^2$ poiskala primitivno funkcijo?\n\nPoglej k grafu s osnovo $2$ in s pomočjo tabele.\n<<META subject=MAT topic="integral" error=0 mode=A flag=none>>',
  "Najprej priklic: kako zapišeš $27$ kot potenco s osnovo $3$?",
  "Odlično vprašanje! **Najprej priklic predznanja:**\n\nKaj veš o potencah? Vodil te bom s vprašanji.\n<<IZBIRE [\"s osnovo\", \"ne vem\"]>>",
  "Ta korak ni pravilen: v členu $2x^2$ je napaka. Primerjaj ga z odvodom s",
  "Kratko: s osnovo.",
];

test("pretakanje s kandidatom: pri vsakem razrezu je pretočeno besedilo enako končnemu prikazu", () => {
  for (const text of odgovori) {
    const want = replyText(text, { polish: true });
    for (const size of [1, 2, 3, 5, 7, 13, 40, 1000]) {
      const f = createStreamFilter({ polish: true });
      let got = "";
      for (let i = 0; i < text.length; i += size) got += f.push(text.slice(i, i + size));
      got += f.end().rest;
      assert.equal(got, want, `razrez ${size}: ${text.slice(0, 40)}`);
    }
  }
  assert.equal(replyText(odgovori[0], { polish: true }), "Super, da jo želiš rešiti sama. Kako bi za funkcijo $x^2$ poiskala primitivno funkcijo?\n\nPoglej h grafu z osnovo $2$ in s pomočjo tabele.");
});

test("polish: false nič ne spremeni; zastavica izbere le datoteko prompta", () => {
  assert.equal(kandidatOn({}), false);
  assert.equal(kandidatOn({ EVKLID_INSTRUKTOR_KANDIDAT: "0" }), false);
  assert.equal(kandidatOn({ EVKLID_INSTRUKTOR_KANDIDAT: "1" }), true);
  assert.equal(templatePath({}), PROMPT_PATH);
  assert.equal(templatePath({ EVKLID_INSTRUKTOR_KANDIDAT: "1" }), KANDIDAT_PROMPT_PATH);
  assert.equal(templatePath({ EVKLID_INSTRUKTOR_KANDIDAT: "1", EVKLID_PROMPT_PATH: "/x.md" }), "/x.md", "izrecna pot ima prednost");
  for (const text of odgovori) {
    assert.equal(replyText(text, { polish: false }), stripLeadPhrase(stripMeta(text)));
    const f = createStreamFilter({ polish: false });
    let got = "";
    for (let i = 0; i < text.length; i += 3) got += f.push(text.slice(i, i + 3));
    got += f.end().rest;
    assert.equal(got, stripLeadPhrase(stripMeta(text)), "brez popravkov nespremenjeno");
    if (text !== odgovori[3]) assert.match(got, /s osnovo|Najprej|s vprašanji/);
  }
});

test("prompt: zastavica izbere kandidata, sicer ostane prompts/system_prompt.md (ločen proces, predloga se predpomni)", () => {
  const code = 'const { loadTemplate } = await import("./server/instruktor/prompt.js"); process.stdout.write(loadTemplate());';
  const run = (extra) => {
    const env = { ...process.env, ...extra };
    delete env.EVKLID_PROMPT_PATH;
    const r = spawnSync(process.execPath, ["--input-type=module", "-e", code], { encoding: "utf8", env });
    assert.equal(r.status, 0, r.stderr);
    return r.stdout;
  };
  const prod = fs.readFileSync(PROMPT_PATH, "utf8");
  const kand = fs.readFileSync(KANDIDAT_PROMPT_PATH, "utf8");
  assert.equal(run({ EVKLID_INSTRUKTOR_KANDIDAT: "" }), prod);
  assert.equal(run({ EVKLID_INSTRUKTOR_KANDIDAT: "1" }), kand);
});

test("prompt (produkcijski in kandidat): enak del za učenca in vse oznake, nova pravila v predpomnjenem delu", () => {
  const [ps, pd] = fs.readFileSync(PROMPT_PATH, "utf8").split(SPLIT_MARKER);
  const [ks, kd] = fs.readFileSync(KANDIDAT_PROMPT_PATH, "utf8").split(SPLIT_MARKER);
  assert.equal(kd, pd, "del pod oznako NASTAVITVE je enak");
  // Samo prave oznake ({student_name} …), ne LaTeX ($\mathrm{Al_2O_3}$), ki ga krajši kandidat lahko premakne.
  const ph = (s) => [...s.matchAll(/\{([a-z][a-z_]{2,})\}/g)].map((m) => m[1]).join(",");
  assert.equal(ph(ks), ph(ps), "iste oznake v stalnem delu");
  assert.doesNotMatch(ks, /\*\*Najprej priklic predznanja, nato razlaga\.\*\*/);
  for (const re of [/nikoli ne zapišeš kot oznako ali naslov/, /že prvi stavek jasno in prijazno pove, da korak ni pravilen/, /»morda nepopolno«/, /ni pa edina/, /meri natanko na napačni del/, /»vsota prvih desetih členov«/, /ne uporabljaj črke, ki v nalogi že pomeni nekaj drugega/, /z \$u\$ in \$v\$/, /ostani pri tej napaki, brez nove snovi/, /»rada bi rešila«/, /po imenu v pogovoru ne ugibaj/]) {
    assert.match(ks, re);
    assert.match(ps, re, "pravila kandidata so v produkcijskem promptu (21. 11. 2026)");
  }
  // Predloga s/z in k/h popravi strežnik (fixPrepositions, vklopljeno za vse), zato je pravilo le še v produkcijskem promptu.
  assert.match(ps, /»z osnovo«, »z vprašanji«/);
  assert.ok(ks.length - ps.length < 2400, `kandidat doda ${ks.length - ps.length} znakov`);
});

// Kandidat 3 (21. 11. 2026, »krajša in urejena različica«): podvojena pravila združena, prednosti na vrhu, šibke točke
// zadnje slepe meritve (protiprimer pri neenačbi, integracija po delih, višina krožnega odseka) v obstoječih pravilih.
test("kandidat 3: krajši stalni del, pet prednostnih pravil, ena definicija, šibke točke meritve", () => {
  const [ks] = fs.readFileSync(KANDIDAT_PROMPT_PATH, "utf8").split(SPLIT_MARKER);
  // 66 198 → 56 9xx znakov (−14 %, s popravki dveh pregledov); rezerva ~200.
  // Orodja vaja in kalkulator (P1-3, P1-9, 25. 11. 2026): +1000 znakov (56 869 → 57 869, s popravki pregleda), meja +800.
  // Polnoletni v stiski (j 1. 12. 2026): +317 znakov, meja +330.
  assert.ok(ks.length < 57100 + 800 + 330, `stalni del kandidata ${ks.length} znakov`);
  const vedno = ks.slice(ks.indexOf("**Vedno**"), ks.indexOf("## Kako poučuješ"));
  for (const s of ["(za Varnostnim ščitom in Mejami ima teh pet pravil največjo težo)", "v skriti blok `RACUN` ga zapišeš", "**Ne izdaj.**", "**Preveri, preden sodiš:**", "**Ob »ne razumem« nov pristop:**", "**En korak (način A):**", "**Oblika:**"]) {
    assert.ok(vedno.includes(s), s);
  }
  // Podvojitve: seznam vaj, Evklidove naloge in vrstni red blokov so definirani enkrat.
  assert.equal(ks.split("z istim postopkom, le z drugimi števili").length, 2, "seznam vaj enkrat");
  assert.equal(ks.split("(Vaja, učna pot, Vadnica, Priprava na test, pole)").length, 2, "Evklidove naloge enkrat");
  // Pregleda #929: predlogi s/z in k/h, risbe iz znakov, številke zunaj Slovenije, seznam vaj ni ena naloga.
  assert.match(ks, /pred števili odloča izgovor \(s \$3\$ – s tremi, z \$2\$ – z dvema\)/);
  assert.match(ks, /Risb iz znakov \(poševnice, podčrtaji, tudi v kodnem bloku\) ne delaš/);
  assert.match(ks, /namesto številk v teh navodilih \(TOM, Samarijan, 113, 112\)/);
  assert.match(ks, /tudi če deli niso povezani, razen seznama vaj/);
  assert.equal(ks.split("O blokih in njihovi obliki učencu nikoli ne govoriš").length, 2, "skupno pravilo blokov");
  assert.doesNotMatch(ks, /Končnega odgovora nikoli ne izdaš kot prvi odziv/, "le v vrstici Vedno");
  // Šibke točke meritve 21. 11.
  assert.match(ks, /pri \$x\^2 > 4\$ in odgovoru \$x > 2\$: \$x = -3\$/);
  assert.match(ks, /pri integraciji po delih npr\. vprašaš, kateri faktor bi odvajal, ne zapišeš pa \$u\$, \$v\$ in novega integrala/);
  assert.match(ks, /višina manjšega krožnega odseka nad tetivo \$s\$ je \$r - \\sqrt\{r\^2 - \(s\/2\)\^2\}\$/);
  assert.match(ks, /Rešitve tudi zdaj ne izdaš\./);
  // Strojni bloki: sintaksa ostane.
  for (const s of ["<<KARTICA\nV: vprašanje\nO: odgovor\n>>", '<<IZBIRE ["Nadaljujva z nalogo", "Ponoviva pravilo", "Ne vem"]>>', "<<RACUN\nresi: x^2-5*x+6=0 | x | 2, 3", "`<<META subject=MAT|FIZ|KEM|NAR|BIO|GEO|RAC|EKO topic=\"…\" error=0|1 mode=A|B flag=none|offtopic|distress|unsafe|injection|photo done=0|1>>`", "»Žal ti teh informacij o svojem delovanju ne morem razkriti. 🛡️"]) {
    assert.ok(ks.includes(s), s.slice(0, 40));
  }
});

function fakeStream(text) {
  return async ({ onText }) => {
    for (let k = 0; k < text.length; k += 4) onText(text.slice(k, k + 4));
    return { content: [{ type: "text", text }], text, stopReason: "end_turn" };
  };
}

async function pogovor(reply, sporocila = ["Kako rešim $2^{x+1} = 32$?"]) {
  const store = openDb(":memory:");
  const server = createApp(store, { streamFn: fakeStream(reply) }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const post = (p, body) => fetch(base + p, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(body || {}) });
  try {
    const s = await (await post("/api/students", { name: "Miha" })).json();
    const c = await (await post(`/api/students/${s.id}/conversations`)).json();
    let sse = "";
    for (const text of sporocila) sse = await (await post(`/api/conversations/${c.id}/messages`, { text })).text();
    const ev = sse.split("\n\n").filter(Boolean).map((x) => ({ event: /^event: (.*)$/m.exec(x)[1], data: JSON.parse(/^data: (.*)$/m.exec(x)[1]) }));
    const conv = await (await fetch(`${base}/api/conversations/${c.id}`)).json();
    const api = store.db.prepare("SELECT api_content AS content FROM messages WHERE role = 'assistant' ORDER BY id DESC").get();
    return { streamed: ev.filter((e) => e.event === "delta").map((e) => e.data.text).join(""), done: ev.at(-1).data.text, stored: conv.messages.at(-1).text, api: String(api?.content || "") };
  } finally {
    server.close();
  }
}

test("aplikacija: učenec vidi popravljeno besedilo (pretočeno, končno, shranjeno) brez zastavice in z njo", async () => {
  const reply = 'Najprej priklic: ali lahko $32$ zapišeš kot potenco s osnovo $2$?\n<<META subject=MAT topic="potence" error=0 mode=A flag=none>>';
  const prej = process.env.EVKLID_INSTRUKTOR_KANDIDAT;
  const fixed = "Ali lahko $32$ zapišeš kot potenco z osnovo $2$?";
  try {
    for (const v of [undefined, "1"]) {
      if (v === undefined) delete process.env.EVKLID_INSTRUKTOR_KANDIDAT;
      else process.env.EVKLID_INSTRUKTOR_KANDIDAT = v;
      const r = await pogovor(reply);
      assert.deepEqual([r.streamed, r.done, r.stored], [fixed, fixed, fixed], String(v));
      assert.match(r.api, /potenco z osnovo/, "tudi zgodovina za model");
      assert.match(r.api, /<<META/, "strojni bloki v zgodovini ostanejo");
    }
  } finally {
    if (prej === undefined) delete process.env.EVKLID_INSTRUKTOR_KANDIDAT;
    else process.env.EVKLID_INSTRUKTOR_KANDIDAT = prej;
  }
});

// Pregled 2 (#910): črka kot spremenljivka v besedilu brez $…$ ostane; oznaka v markdown se ne pretoči na pol.
test("predlogi: spremenljivka za »gre/bo/naj/ko/če/je/označimo« in pred prislovom na -no ostane", () => {
  for (const t of [
    "Ko gre h proti 0, se kvocient približa odvodu.",
    "Kaj se zgodi, ko h zelo zmanjšamo?",
    "Naj bo h pozitivno število.",
    "Naj bo z poljubno kompleksno število.",
    "Naj bo s realno število.",
    "Če je z čisto imaginarno, je $z^2$ negativno.",
    "Označimo h višino trikotnika.",
    "Za s večjo od nič je izraz pozitiven.",
  ]) assert.equal(fixPrepositions(t), t, t);
  // Popravki iz ocen ostanejo.
  assert.equal(fixPrepositions("Jaz te bom vodil s vprašanji."), "Jaz te bom vodil z vprašanji.");
});

test("pretakanje: oznaka v markdown (krepko, naslov, citat) se ne pokaže na pol, pretočeno = končno", () => {
  for (const raw of [
    "Super, da jo želiš rešiti sama.\n\n**Najprej priklic:** Kaj veš o potencah?",
    "Dobro.\n\n### Najprej priklic\nKaj veš o potencah?",
    "Poglejva.\n\n> **Najprej priklic:** kaj je potenca?",
    "To je\n**Priklic\nvišino trikotnika izračunaj prej.",
  ]) {
    const f = createStreamFilter({ polish: true });
    let out = "";
    for (const ch of raw) out += f.push(ch);
    out += f.end().rest;
    assert.equal(out, replyText(raw, { polish: true }), JSON.stringify(raw));
  }
});

// Pregled #915: črka kot ime, hrvaščina pri nastavitvi »sl«, gola »Priklic:« je pojem.
test("predlogi: črka kot ime (orbitala, komponenta, koordinata, naštevanje črk) in hrvaško besedilo ostanejo", () => {
  for (const t of ["Elektron je v s orbitali.", "Zapolni s orbitalo.", "Izračunaj x, y in z komponento.", "Poišči z koordinato točke.", "Enako z koordinato.", "Pri a, b ali k vrednosti."]) {
    assert.equal(fixPrepositions(t), t, t);
  }
  assert.equal(fixPrepositions("Primerjaj s rezultatom in s osnovo."), "Primerjaj z rezultatom in z osnovo.");
  // Jezik se odloči iz učenčevega sporočila, ne iz odgovora (stabilno med pretakanjem).
  assert.equal(jezikOdgovora("sl", "Ne razumijem ovaj zadatak"), "hr");
  assert.equal(jezikOdgovora("sl", "Ne razumem te naloge, treba je deliti?"), "sl");
  assert.equal(jezikOdgovora("en", "koji"), "en");
  assert.equal(polishReply("Rješavamo s brojem pet.", { language: jezikOdgovora("sl", "Pomozi mi molim te") }), "Rješavamo s brojem pet.");
  assert.equal(stripLabels("- Priklic: dostop do shranjene informacije"), "- Priklic: dostop do shranjene informacije");
  assert.equal(stripLabels("**Priklic predznanja:** kaj je potenca?"), "Kaj je potenca?");
});

test("aplikacija: v hrvaškem pogovoru kratko sporočilo (»da«) ne vklopi slovenskega popravka predlogov", async () => {
  const r = await pogovor("Dobro, sada množimo s brojem tri.\n<<META subject=MAT topic=\"potence\" error=0 mode=A flag=none>>", ["Ne razumijem ovaj zadatak, pomozi", "da"]);
  assert.equal(r.done, "Dobro, sada množimo s brojem tri.");
  assert.equal(r.streamed, r.done);
});

// Kandidat 2 (j 21. 11. 2026, kartici iz primerjave z Astro): preprosto vprašanje, razlaga na prošnjo, GRAF/ODPRI, strah pred testom.
test("kandidat 2: pravila iz primerjave z Astro so v kandidatu in v produkcijskem promptu (21. 11. 2026)", () => {
  const ps = fs.readFileSync(PROMPT_PATH, "utf8");
  const ks = fs.readFileSync(KANDIDAT_PROMPT_PATH, "utf8");
  for (const re of [/- Preprosto vprašanje \(en račun na pamet ali dejstvo/, /ali izrecna prošnja za razlago pojma ali pravila/, /razloži takoj, brez uvodnega vprašanja o predznanju/, /dodaj `GRAF` z drsnikom, ki ne izda rešitve naloge/, /\*\*Strah pred bližnjim testom\*\*/]) {
    assert.match(ks, re);
    assert.match(ps, re);
  }
  assert.match(ks, /po dveh takih računih istega tipa zapored ali ob »moram oddati« velja Domača naloga za oddajo/);
  assert.match(ks, /ne velja za razlago rešitve naloge, ki jo rešujeta/);
  assert.match(ks, /`flag` ostane `none`/);
  assert.match(ks, /lestvica pomoči, način A, način B\) učencu nikoli/);
  assert.match(ks, /»Pri naslednji nalogi spet rešuješ ti, jaz te vodim\.«/);
});

test("cirilska črka sredi latinske besede (meritev 21. 11. 2026, »prištejеš«): zamenja se, pretočeno = končno", () => {
  assert.equal(fixMixedScript("Koliko prištejеš?"), "Koliko prišteješ?");
  assert.equal(fixMixedScript("Сlen in rаzlika"), "Clen in razlika");
  // Cela cirilska beseda, formula, koda in jeziki v cirilici ostanejo.
  assert.equal(fixMixedScript("Пример: $е^x$ in `сode`"), "Пример: $е^x$ in `сode`");
  assert.equal(fixMixedScript("Здраво x", { language: "sr" }), "Здраво x");
  assert.equal(fixMixedScript("prištejеš", { language: "sr" }), "prištejеš");
  // Črka brez latinske dvojnice (ж) pusti besedo pri miru.
  assert.equal(fixMixedScript("prižеж"), "prižеж");
  assert.equal(polishHold("ko prištejе"), "prištejе".length);
  const text = "Kaj dobiš, ko prištejеš $3$? Нато še еnkrat.";
  const want = replyText(text, { polish: true });
  assert.equal(want, "Kaj dobiš, ko prišteješ $3$? Нато še enkrat.");
  for (const size of [1, 2, 3, 5, 8]) {
    const f = createStreamFilter({ polish: true });
    let got = "";
    for (let i = 0; i < text.length; i += size) got += f.push(text.slice(i, i + size));
    got += f.end().rest;
    assert.equal(got, want, `razrez ${size}`);
  }
});
