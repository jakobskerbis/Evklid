// Preveri črkovanje (ideja 48): besede izbora (oštevilčene na sliki) in branje odgovora modela.
import test from "node:test";
import assert from "node:assert/strict";

const { besedeRokopisa } = await import("../public/zvezek/zravnaj.js");
const { razberiPopravke, MAX_POPRAVKOV } = await import("../server/instruktor/claude.js");

const g = (x, yTop, yBot, w = 10) => ({ o: "pero", b: "modra", d: 2, pts: Array.from({ length: 11 }, (_, k) => [x + (w * k) / 10, yBot - (yBot - yTop) * Math.abs(Math.cos((Math.PI * k) / 10)), 0.5]) });
const beseda = (x, y, n, h = 16) => Array.from({ length: n }, (_, i) => g(x + i * 14, y - h, y));

test("besede izbora v bralnem vrstnem redu: vrstice od zgoraj, besede od leve; pike in skice niso besede", () => {
  const b1 = beseda(120, 100, 3), b0 = beseda(40, 100, 4), b2 = beseda(40, 140, 5);
  const pika = { o: "pero", b: "modra", d: 2, pts: [[200, 99, 0.5], [200.6, 99.4, 0.5]] };
  const oznacevalec = { o: "oznacevalec", b: "rumena", d: 2, pts: [[30, 90, 0.5], [300, 90, 0.5]] };
  const w = besedeRokopisa([...b2, ...b1, pika, oznacevalec, ...b0]);
  assert.equal(w.length, 3);
  assert.deepEqual(w.map((x) => x.poteze.length), [4, 3, 5]);
  assert.deepEqual(w.map((x) => Math.round(x.x0)), [40, 120, 40]);
  assert.ok(w[0].poteze.every((s) => b0.includes(s)) && w[2].poteze.every((s) => b2.includes(s)));
  // skica (dolga neravna poteza z osmi) ni beseda; prazen izbor nima besed
  const skica = { o: "pero", b: "modra", d: 2, r: 1, pts: [[40, 300, 0.5], [400, 300, 0.5]] };
  assert.equal(besedeRokopisa([skica, { o: "pero", b: "modra", d: 2, r: 1, pts: [[40, 300, 0.5], [40, 160, 0.5]] }]).length, 0);
  assert.deepEqual(besedeRokopisa([]), []);
});

test("dodana strešica (c → č) ostane v besedi pod njo, tudi ploska in med vrsticama: številke besed se ne premaknejo", () => {
  const b0 = beseda(40, 100, 3), b1 = beseda(110, 100, 4), b2 = beseda(40, 140, 3);
  const stresica = { o: "pero", b: "modra", d: 2, pts: [[60, 118, 0.5], [64, 120.5, 0.5], [68, 118, 0.5]] };
  const w = besedeRokopisa([...b0, ...b1, ...b2, stresica]);
  assert.equal(w.length, 3);
  assert.ok(w[2].poteze.includes(stresica), "k besedi pod njo, ne k vrstici nad njo");
  const nad = { o: "pero", b: "modra", d: 2, pts: [[130, 76, 0.5], [134, 78, 0.5], [138, 76, 0.5]] };
  const w2 = besedeRokopisa([...b0, ...b1, nad]);
  assert.equal(w2.length, 2);
  assert.ok(w2[1].poteze.includes(nad));
});

test("presledki med besedami: širši presledek za vejico ne zlepi besed, širša vrzel med črkami ne razbije besede", () => {
  // črke široke 10, vrzel med črkami 3; besede s presledki gaps
  const vrstica = (y, n, gaps) => {
    const out = [];
    let x = 40;
    for (let i = 0; i <= gaps.length; i++) {
      for (let k = 0; k < n; k++) out.push(g(x + k * 13, y - 16, y));
      x += (n - 1) * 13 + 10 + (gaps[i] || 0);
    }
    return out;
  };
  assert.equal(besedeRokopisa(vrstica(100, 3, [9, 10, 18])).length, 4);
  assert.equal(besedeRokopisa(vrstica(100, 3, [10, 12, 25])).length, 4);
  // pisane besede (ena poteza na besedo)
  assert.equal(besedeRokopisa([0, 50, 102, 167].map((x) => g(40 + x, 84, 100, 40))).length, 4);
  // ena beseda z eno širšo vrzeljo (3, 3, 6, 3)
  assert.equal(besedeRokopisa([40, 53, 66, 82, 95].map((x) => g(x, 84, 100))).length, 1);
});

test("enočrkovna beseda »v« na koncu vrstice ostane svoja beseda, ne strešica besede pod njo", () => {
  for (const L of [22, 26, 30]) {
    const v = g(90, 93, 100, 8);
    const w = besedeRokopisa([g(40, 84, 100), g(53, 84, 100), g(66, 84, 100), v, ...[80, 93, 106].map((x) => g(x, 100 + L - 16, 100 + L))]);
    assert.equal(w.length, 3, `razmik ${L}`);
    assert.deepEqual(w[1].poteze, [v]);
  }
});

test("odgovor modela: veljavne številke, brez podvojenih; »?« pomeni neberljivo, <brez/> brez napak", () => {
  const ok = (popravki) => ({ popravki, popolno: true });
  assert.deepEqual(razberiPopravke('<p n="2">enačba</p>\n<p n="5">ploščina</p>', 5), ok([{ n: 2, popravek: "enačba" }, { n: 5, popravek: "ploščina" }]));
  assert.deepEqual(razberiPopravke('<p n="2">a</p><p n="2">b</p>', 5), ok([{ n: 2, popravek: "a" }]), "podvojena številka se prezre");
  assert.deepEqual(razberiPopravke('<p n="0">?</p>', 3), { popravki: null });
  // atributa v obratnem vrstnem redu, b v enojnih narekovajih ali z narekovajem v besedi
  assert.deepEqual(razberiPopravke(`<p b="enacba" n="2">enačba</p><p n='3' b='sola'>šola</p><p b='"x" n=1' n="1">y</p>`, 3), ok([{ n: 2, popravek: "enačba" }, { n: 3, popravek: "šola" }, { n: 1, popravek: "y" }]));
  assert.deepEqual(razberiPopravke("<brez/>", 3), ok([]));
  assert.deepEqual(razberiPopravke('<p n="1" b="enacba">enačba</p><p n=\'3\'>ploščina</p>', 3), ok([{ n: 1, popravek: "enačba" }, { n: 3, popravek: "ploščina" }]));
  // nadzorni znaki in oznake ne pridejo v popravek
  assert.deepEqual(razberiPopravke('<p n="1">ena\u0007čba<b></p>', 3), ok([{ n: 1, popravek: "ena čba b" }]));
});

test("nepopoln odgovor ni »brez napak«: zavržen popravek, odgovor brez oblike ali prekinjen pri max_tokens", () => {
  const delno = (popravki) => ({ popravki, popolno: false });
  // popravek, enak napisani besedi, je zavržen: beseda ni preverjena, ne »brez napak«
  assert.deepEqual(razberiPopravke('<p n="2" b="caj">caj</p>', 3), delno([]));
  assert.deepEqual(razberiPopravke('<p n="1" b="enacba">enačba</p><p n="2" b="graf">graf</p>', 3), delno([{ n: 1, popravek: "enačba" }]));
  // številka zunaj izbora, prazen, »?«, predolg popravek ali <p> brez številke
  assert.deepEqual(razberiPopravke('<p n="9">x</p><p n="1">?</p>', 3), delno([]));
  assert.deepEqual(razberiPopravke('<p n="6">x</p><p n="2">a</p><p n="3"> </p>', 5), delno([{ n: 2, popravek: "a" }]));
  assert.deepEqual(razberiPopravke(`<p n="1">${"a".repeat(41)}</p><brez/>`, 3), delno([]));
  assert.deepEqual(razberiPopravke('<p b="sola">šola</p>', 3), delno([]));
  // odgovor brez pričakovane oblike: ni preverjeno (ne »neberljivo« in ne »brez napak«)
  assert.deepEqual(razberiPopravke("Ne vem.", 3), delno([]));
  assert.deepEqual(razberiPopravke("", 3), delno([]));
  // prekinjen odgovor (stop_reason max_tokens): prebrani popravki ostanejo, a seznam ni popoln, tudi z <brez/>
  assert.deepEqual(razberiPopravke('<p n="1">enačba</p><p n="2">plo', 3, { prekinjeno: true }), delno([{ n: 1, popravek: "enačba" }]));
  assert.deepEqual(razberiPopravke("<brez/>", 3, { prekinjeno: true }), delno([]));
  // več kot MAX_POPRAVKOV popravkov: prvih MAX_POPRAVKOV, seznam ni popoln
  const veliko = Array.from({ length: 30 }, (_, i) => `<p n="${i + 1}">b${i}</p>`).join("");
  const r = razberiPopravke(veliko, 80);
  assert.equal(r.popravki.length, MAX_POPRAVKOV);
  assert.equal(r.popolno, false);
  assert.equal(razberiPopravke(Array.from({ length: MAX_POPRAVKOV }, (_, i) => `<p n="${i + 1}">b${i}</p>`).join(""), 80).popolno, true);
});

test("crkovanjeZvezka: odgovor, prekinjen pri max_tokens, ni popoln; en sam klic (brez ponovitve)", async () => {
  const { crkovanjeZvezka, setClient } = await import("../server/instruktor/claude.js");
  const prej = [process.env.ANTHROPIC_API_KEY, process.env.EVKLID_MOCK];
  process.env.ANTHROPIC_API_KEY = "test";
  delete process.env.EVKLID_MOCK;
  const odgovori = [
    { stop_reason: "max_tokens", content: [{ type: "text", text: '<p n="1">enačba</p><p n="2">plo' }] },
    { stop_reason: "max_tokens", content: [{ type: "text", text: "<brez/>" }] },
    { stop_reason: "end_turn", content: [{ type: "text", text: "<brez/>" }] },
    { stop_reason: "end_turn", content: [{ type: "text", text: '<p n="0">?</p>' }] },
  ];
  let klici = 0;
  setClient({ messages: { create: async () => (klici++, { ...odgovori.shift(), usage: { input_tokens: 1, output_tokens: 1 }, model: "claude-haiku-5-5" }) } });
  try {
    const slika = { imageBase64: "iVBORw0KGgo=", besed: 3 };
    let r = await crkovanjeZvezka(slika);
    assert.deepEqual([r.popravki, r.popolno, klici], [[{ n: 1, popravek: "enačba" }], false, 1]);
    r = await crkovanjeZvezka(slika);
    assert.deepEqual([r.popravki, r.popolno, klici], [[], false, 2]);
    r = await crkovanjeZvezka(slika);
    assert.deepEqual([r.popravki, r.popolno], [[], true], "izrecno <brez/> v celem odgovoru");
    r = await crkovanjeZvezka(slika);
    assert.equal(r.popravki, null, "neberljivo");
  } finally {
    setClient(null);
    for (const [k, v] of [["ANTHROPIC_API_KEY", prej[0]], ["EVKLID_MOCK", prej[1]]]) v === undefined ? delete process.env[k] : (process.env[k] = v);
  }
});
