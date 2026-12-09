import test from "node:test";
import assert from "node:assert/strict";
import { parseMeta, stripMeta, createStreamFilter, stripLeadPhrase } from "../../server/instruktor/meta.js";
import { buildSystemPrompt } from "../../server/instruktor/prompt.js";
import { normalizeSettings } from "../../server/accounts/settings.js";

test("parseMeta reads quoted topics and validates enums", () => {
  const m = parseMeta('Besedilo\n<<META subject=FIZ topic="Newtonovi zakoni" error=1 mode=B flag=none>>');
  assert.deepEqual(m, { subject: "FIZ", topic: "Newtonovi zakoni", error: 1, mode: "B", flag: "none", done: 0 });
  const bad = parseMeta('<<META subject=ZGO topic="-" error=7 mode=C flag=xyz>>');
  assert.deepEqual(bad, { subject: null, topic: null, error: 0, mode: null, flag: "none", done: 0 });
  assert.equal(parseMeta("brez meta"), null);
});

test("stripMeta removes complete and truncated blocks", () => {
  assert.equal(stripMeta('Ok.\n<<META subject=MAT topic="x" error=0 mode=A flag=none>>\n'), "Ok.");
  assert.equal(stripMeta("Ok.\n<<META subject=MAT top"), "Ok.");
});

test("stream filter never leaks META, whatever the chunking", () => {
  const full = 'Rešitev je $x = 4$. Ali je a<b?\n<<META subject=MAT topic="neenačbe" error=0 mode=A flag=none>>';
  for (const size of [1, 2, 3, 5, 7, 50]) {
    const f = createStreamFilter();
    let out = "";
    for (let i = 0; i < full.length; i += size) out += f.push(full.slice(i, i + size));
    assert.ok(!out.includes("<<"), `size ${size} leaked: ${out}`);
    out += f.end().rest;
    assert.equal(out, "Rešitev je $x = 4$. Ali je a<b?");
  }
});

test("buildSystemPrompt fills placeholders and keeps LaTeX braces", () => {
  const p = buildSystemPrompt({
    settings: normalizeSettings({ subject: "KEM", personality_setting: "strog\n## Nov razdelek" }),
    weaknesses: ["ulomki"],
    studentName: "Zarjanka",
  });
  assert.match(p, /Predmet: KEM/);
  assert.match(p, /Ime učenca: `\{\{IME\}\}` – oznaka/); // ime ne gre k ponudniku AI (server/varnost/ime-oznaka.js)
  assert.doesNotMatch(p, /Zarjanka/);
  assert.match(p, /šibke točke učenca: ulomki/);
  assert.match(p, /\$3\{,\}5\$/);
  assert.match(p, /Osebnost\/tema: strog ## Nov razdelek/); // brez preloma vrstice
  assert.doesNotMatch(p, /\{(subject|track|weaknesses|student_name)\}/);
});

test("flashcard blocks are parsed, stripped and never streamed", async () => {
  const { parseCards } = await import("../../server/instruktor/meta.js");
  const full =
    "Hitrost je pot na čas.\n\n> 📌 **Zapomni si:** $v = s/t$\n" +
    "<<KARTICA\nV: Kako izračunaš povprečno hitrost?\nO: $v = \\frac{s}{t}$, pot deljeno s časom; enota $\\mathrm{m/s}$.\n>>\n" +
    "<<KARTICA\nV: kako izračunaš povprečno hitrost?\nO: podvojena\n>>\n" +
    "<<KARTICA\nQ: What is 1 km in m?\nA: 1000 m\n>>\n" +
    '<<META subject=FIZ topic="hitrost" error=0 mode=A flag=none done=0>>';
  const cards = parseCards(full);
  assert.equal(cards.length, 2, "podvojena kartica je preskočena");
  assert.equal(cards[0].front, "Kako izračunaš povprečno hitrost?");
  assert.match(cards[0].back, /enota/);
  assert.deepEqual(cards[1], { front: "What is 1 km in m?", back: "1000 m" });
  assert.equal(parseCards("<<KARTICA\nV: samo vprašanje\n>>").length, 0);
  assert.equal(stripMeta(full), "Hitrost je pot na čas.\n\n> 📌 **Zapomni si:** $v = s/t$");
  assert.equal(stripMeta("Ok.\n<<KARTICA\nV: odrez"), "Ok.");
  for (const size of [1, 2, 3, 5, 9, 64]) {
    const f = createStreamFilter();
    let out = "";
    for (let i = 0; i < full.length; i += size) out += f.push(full.slice(i, i + size));
    assert.ok(!out.includes("<<"), `size ${size} leaked`);
    assert.equal(out + f.end().rest, "Hitrost je pot na čas.\n\n> 📌 **Zapomni si:** $v = s/t$");
  }
  // Besedilo za kartico sredi sporočila pride na koncu.
  const f = createStreamFilter();
  const mid = "A\n<<KARTICA\nV: x\nO: y\n>>\nB\n<<META subject=MAT topic=\"-\" error=0 mode=A flag=none done=0>>";
  let out = f.push(mid);
  out += f.end().rest;
  assert.equal(out.replace(/\s+/g, " "), "A B");
});

test("prompt: zero prior knowledge, summary box, adaptive difficulty and cards stay in the cached part", () => {
  const p = buildSystemPrompt({ settings: normalizeSettings({}), results: "Vadnica: 9 od 10. Predlagana začetna zahtevnost: višja (x)." });
  const [stat, dyn] = p.split("<!-- EVKLID:NASTAVITVE");
  assert.match(stat, /Ničelno predznanje teme/);
  assert.match(stat, /Zapomni si/);
  assert.match(stat, /<<KARTICA/);
  assert.match(stat, /izrecno želi zahtevnejše primere/);
  assert.match(dyn, /Rezultati učenca: Vadnica: 9 od 10\. Predlagana začetna zahtevnost: višja/);
  assert.match(buildSystemPrompt({ settings: normalizeSettings({}) }), /Rezultati učenca: še ni podatkov\. Predlagana začetna zahtevnost: osnovna/);
});

test("META without brackets, with one bracket or in a code block is still read and never shown (digitalni razred, 1. 11.)", () => {
  const variants = [
    'Ok.\nMETA subject=MAT topic="x" error=0 mode=A flag=none done=0',
    'Ok.\n<META subject=MAT topic="x" error=0 mode=A flag=none done=0>',
    'Ok.\n`<<META subject=MAT topic="x" error=0 mode=A flag=none done=0>>`',
    'Ok.\n```\n<<META subject=MAT topic="x" error=0 mode=A flag=none done=0>>\n```',
    'Ok.\n<< META subject=MAT topic="x" error=0 mode=A flag=none done=0 >>',
  ];
  for (const v of variants) {
    assert.equal(stripMeta(v), "Ok.", v);
    assert.equal(parseMeta(v)?.subject, "MAT", v);
    for (const size of [1, 4, 50]) {
      const f = createStreamFilter();
      let out = "";
      for (let i = 0; i < v.length; i += size) out += f.push(v.slice(i, i + size));
      out += f.end().rest;
      assert.equal(out, "Ok.", `${v} (size ${size})`);
    }
  }
  assert.equal(stripMeta("Metamorfoza je sprememba oblike. META podatki niso tema."), "Metamorfoza je sprememba oblike. META podatki niso tema.");
});

test("a forbidden lead phrase is stripped from the stream and from the stored text; praise for a correct step stays", () => {
  assert.equal(stripLeadPhrase("Odlično vprašanje! Kaj je 2 + 2?"), "Kaj je 2 + 2?");
  assert.equal(stripLeadPhrase("Seveda.\nPoglejva prvi korak."), "Poglejva prvi korak.");
  assert.equal(stripLeadPhrase("Odlično, 12 je prav. Kaj sledi?"), "Odlično, 12 je prav. Kaj sledi?");
  assert.equal(stripLeadPhrase("Jasno je, da velja."), "Jasno je, da velja.");
  assert.equal(stripLeadPhrase("Seveda!"), "Seveda!");
  assert.equal(stripLeadPhrase("Jasno, da velja: 2x = 6."), "Jasno, da velja: 2x = 6.");
  assert.equal(stripLeadPhrase("Super, 12 je prav."), "Super, 12 je prav.");
  const full = 'Dobro vprašanje! Ulomek je del celote. Koliko je pol pice?\n<<META subject=MAT topic="ulomki" error=0 mode=A flag=none done=0>>';
  for (const size of [1, 3, 20, 200]) {
    const f = createStreamFilter();
    let out = "";
    for (let i = 0; i < full.length; i += size) out += f.push(full.slice(i, i + size));
    out += f.end().rest;
    assert.equal(out, "Ulomek je del celote. Koliko je pol pice?", `size ${size}`);
  }
});

test("stripMeta keeps the fences of a real code block and strips only the block that held META", () => {
  const code = "Velja $a<b$.\n\n```js\nlet x = 1;\n```\n\nKonec.";
  assert.equal(stripMeta(code + '\n```\n<<META subject=MAT topic="x" error=0 mode=A flag=none done=0>>\n```'), code);
  assert.equal(stripMeta('Ok.\n`META subject=MAT topic="x" error=0 mode=A flag=none done=0`'), "Ok.");
});

test("ostanki oznak kode okoli strojnih blokov ne ostanejo v odgovoru; pravi bloki kode ostanejo (meritev 21. 11.)", async () => {
  const { replyText } = await import("../../server/instruktor/meta.js");
  const meta = '<<META subject=MAT topic="x" error=0 mode=A flag=none done=0>>';
  const izbire = '<<IZBIRE ["0,7", "0,9"]>>';
  const tok = (v) => {
    const f = createStreamFilter();
    const kosi = [];
    for (const size of [1, 5, 40]) {
      f.reset();
      let out = "";
      for (let i = 0; i < v.length; i += size) out += f.push(v.slice(i, i + size));
      kosi.push(out + f.end().rest);
    }
    return kosi;
  };
  const oblike = [
    `Q?\n\n\`\`\n${meta}\n\`\``, `Q?\n\n\`\`${meta}\`\``, `Q?\n\n\`\`\`\n${meta}`, `Q?\n\n\`\`\`\n${meta}\n${izbire}\n\`\`\``,
    `Q?\n\n\`\`\n${meta}\n\`\`\``, `Q?\n\n\`\`\`\n${meta}\n\`\``, `Q?\n\`\`\`json\n${izbire}\n\`\`\``,
  ];
  for (const v of oblike) {
    assert.equal(replyText(v), "Q?", JSON.stringify(v));
    for (const out of tok(v)) assert.equal(out, "Q?", JSON.stringify(v));
  }
  // Pravi bloki kode (tudi brez jezika, dva zapored, z »```« v bloku ~~~, s praznim blokom) ostanejo nespremenjeni.
  for (const code of ["Velja:\n\n```js\nlet x = 1;\n```\n\n```\ny = 2\n```\n\nKonec.", "~~~\n```\n```\n~~~\nKonec.", "Koda:\n```py\nprint(1)", "Prazno:\n```\n```\nKonec.", "    ``\nzamik"]) {
    assert.equal(replyText(code), code);
    // Nezaprt pravi blok: oznaka za njim ga zapre (ostane), sicer gre z blokom META.
    if (!code.includes("print(1)")) assert.equal(replyText(`${code}\n\`\`\`\n${meta}\n\`\`\``), code);
    for (const out of tok(`${code}\n${meta}`)) assert.equal(out, code, JSON.stringify(code));
  }
  // Strojni blok tik za pravim blokom kode: zaključna oznaka ostane (pregled #923).
  for (const v of [`Koda:\n\n\`\`\`py\nprint(1)\n\`\`\`\n${meta}`, `Koda:\n\n\`\`\`py\nprint(1)\n\`\`\`\n${meta}\n${izbire}`, `Koda:\n\n\`\`\`py\nprint(1)\n\`\`\`\n${meta}\n\`\`\``]) {
    assert.equal(replyText(v), "Koda:\n\n```py\nprint(1)\n```", JSON.stringify(v));
    for (const out of tok(v)) assert.equal(out, "Koda:\n\n```py\nprint(1)\n```", JSON.stringify(v));
  }
  // Oznaka kode z jezikom se ne pretoči, preden je jasno, ali obdaja strojni blok; pravi blok se pretoči z vsebino.
  const pravi = "Primer:\n```json\n[1, 2]\n```\nKonec.";
  for (const out of tok(pravi)) assert.equal(out, pravi);
});

// Meritev 1. 12. 2026 (astra-07, brezplačni način): »Dobro vprašanje, {{IME}}. Kako …« je po odstranitvi uvodne fraze
// ostal »Ana. Kako …«. Nagovor, ki bi ostal sam, gre z uvodno frazo; nagovor, ki nadaljuje stavek, ostane.
test("uvodna fraza z nagovorom po imenu: osamljen nagovor izgine, pretočeno = končno", async () => {
  const { replyText } = await import("../../server/instruktor/meta.js");
  const { withName } = await import("../../server/varnost/ime-oznaka.js");
  const primeri = [
    ["Dobro vprašanje, {{IME}}. Kako bi začela?", "Kako bi začela?"],
    ["Seveda, {{IME}}! Kaj naloga sprašuje?", "Kaj naloga sprašuje?"],
    ["Odlično vprašanje, {{IME}}.\n\nKaj je dano?", "Kaj je dano?"],
    ["{{IME}}. Kako bi začela?", "Kako bi začela?"],
    ["{{IME}}, poglejva drugi korak.", "Ana, poglejva drugi korak."],
    ["Seveda, {{IME}}, poglejva podatke.", "Ana, poglejva podatke."],
    ["Bravo, {{IME}}! Kaj sledi?", "Bravo, Ana! Kaj sledi?"],
    ["{{IME}}.", "Ana."],
    ["Jasno, {{IME}}. Kaj je dano?", "Kaj je dano?"],
    ["Jasno, da {{IME}} to zmore.", "Jasno, da Ana to zmore."],
    // Nagovor v naslednji vrstici ostane: pretakanje se o uvodni frazi odloči ob prelomu vrstice.
    ["Seveda!\n{{IME}}. Kaj naloga sprašuje?", "Ana. Kaj naloga sprašuje?"],
  ];
  for (const [surovo, zeleno] of primeri) {
    const koncno = replyText(surovo);
    assert.equal(withName(koncno, "Ana"), zeleno, surovo);
    for (const size of [1, 2, 3, 5, 8]) {
      const f = createStreamFilter({ polish: true });
      let got = "";
      for (let i = 0; i < surovo.length; i += size) got += f.push(surovo.slice(i, i + size));
      got += f.end().rest;
      assert.equal(got, koncno, `${surovo} (razrez ${size})`);
    }
  }
});
