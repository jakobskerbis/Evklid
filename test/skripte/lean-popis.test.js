// Popis matematičnih trditev za Lean (scripts/lean-popis.mjs): kaj šteje kot trditev in kdaj je dokazana.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { trditveLekcije, dokazana, popis, splosenObrazec, citatiIzLeana, obrazciGeneratorjev, brezPrimera, vrsteObrazcev, VRSTE_OBRAZCEV } from "../../scripts/lean-popis.mjs";

test("trditve lekcije: vrstice z matematično relacijo, brez glave, podatkov in zgolj približkov", () => {
  const md = [
    "---",
    "stanje: osnutek",
    "x: $a = b$",
    "---",
    "## Razlaga",
    "Ploščina je $S = a^2$.",
    "**Podatki:** $v = 9\\,\\mathrm{m/s}$",
    "Približno $\\pi \\approx 3{,}14$.",
    "Velja $x \\le 3$ in $y$.",
    "Vsak kvadrat je pravokotnik.",
    "Samo izraz $a^2 + b^2$.",
  ].join("\n");
  assert.deepEqual(trditveLekcije(md), ["Ploščina je $S = a^2$.", "Velja $x \\le 3$ in $y$."]);
  // besedna trditev šteje, ko je dokazana
  assert.deepEqual(trditveLekcije(md, ["Vsakkvadratjepravokotnik."]).at(-1), "Vsak kvadrat je pravokotnik.");
});

test("dokazana: citat izreka v vrstici (presledki niso pomembni)", () => {
  assert.equal(dokazana("Deli: $600 : 4 = 150$. Povprečna masa je $150$ g.", ["Deli:$600:4=150$."]), true);
  assert.equal(dokazana("Ploščina je $S = a^2$.", ["$600:4=150$"]), false);
  assert.equal(dokazana("Ploščina je $S = a^2$.", ["S"]), false);
  // kratek citat (»($9$.)«) ne dokaže vrstice; vrstica, ki je le del daljšega citata, ni dokazana
  assert.equal(dokazana("Katero število je nasprotno številu $-9$? *($9$.)*", ["($9$.)"]), false);
  assert.equal(dokazana("$$y = \\frac{k}{x}$$", ["Obratnosorazmerje:$$y=\\frac{k}{x}$$,kjerjek≠0."]), false);
});

test("popis: vsa področja imajo števec, dokazanih ni več kot trditev", async () => {
  const p = await popis();
  for (const k of ["MAT", "FIZ", "KEM", "pravila jedra (navedena v sodbi)"]) assert.ok(p[k]?.trditev > 0, k);
  for (const [k, v] of Object.entries(p)) if (typeof v === "object" && "trditev" in v) assert.ok(v.dokazanih <= v.trditev, k);
  assert.ok(p.generatorjevBrezObrazca.UNI > 0); // vrzel ostane vidna
  assert.ok(p.izrekovJedra >= p["pravila jedra (navedena v sodbi)"].trditev);
  assert.ok(p.MAT.dokazanih > 0);
  assert.ok(p["obrazci generatorjev MAT"]?.dokazanih > 0);
  // »napacno« ostane v imenovalcu kot nedokazano (pošten imenovalec), definicije in enačbe nalog ne;
  // seznam napačnih je lahko prazen (cilj 0), natančen imenovalec spodaj pa ga vedno šteje
  assert.ok(Array.isArray(p.napacniObrazci));
  const vrste = vrsteObrazcev();
  // natančen imenovalec MAT: trditve + napacno + nerazvrščeni, brez »iz:« definicij iz Leana
  const mapa = new URL("../../lean/Evklid/Generatorji/", import.meta.url);
  const src = fs.readdirSync(mapa).filter((f) => f.endsWith(".lean")).map((f) => fs.readFileSync(new URL(f, mapa), "utf8")).join("\n");
  const iz = new Set(citatiIzLeana(src).definicije);
  let pricakovano = 0;
  for (const [f, predmet] of await obrazciGeneratorjev()) {
    if (predmet !== "MAT" || iz.has(f)) continue;
    if ([undefined, "trditev", "napacno"].includes(vrste[f])) pricakovano++;
  }
  assert.equal(p["obrazci generatorjev MAT"].trditev, pricakovano);
  assert.ok(pricakovano >= p.napacniObrazci.length);
  // vsak ključ razvrstitve je še obrazec generatorja (ni zastarel)
  const vsi = new Set([...(await obrazciGeneratorjev()).keys()]);
  for (const f of Object.keys(vrste)) assert.ok(vsi.has(f), `zastarel ključ: ${f}`);
  for (const f of p.napacniObrazci) assert.equal(vrste[f.replace(/\s+/g, "")], "napacno", f);
});

test("obrazci generatorjev: splošen obrazec ima relacijo in nima danih števil", () => {
  assert.equal(splosenObrazec("(a + b)^2 = a^2 + 2ab + b^2"), true);
  assert.equal(splosenObrazec("m = n \\cdot M"), true);
  assert.equal(splosenObrazec("x = \\dfrac{12}{4} = 3"), false);
  assert.equal(splosenObrazec("v = 2{,}5 \\cdot 4"), false);
  assert.equal(splosenObrazec("\\text{ploščina = dolžina krat širina}"), false);
  assert.equal(splosenObrazec(["a = b"]), false);
  // stopinje in odstotki so del obrazca, ne dani podatki; pretvorba enot ostane izločena
  assert.equal(splosenObrazec("\\alpha + \\beta + \\gamma = 180^\\circ"), true);
  assert.equal(splosenObrazec("p = \\dfrac{d}{c} \\cdot 100\\,\\%"), true);
  assert.equal(splosenObrazec("1\\,\\mathrm{km} = 1000\\,\\mathrm{m}"), false);
  assert.equal(splosenObrazec("Q = mL_f + mc\\cdot 100 + mL_v"), false); // 100 brez % je dan podatek
  assert.equal(splosenObrazec("w = 100\\,\\%"), true);
});

test("citati Leana: »obrazec:« je dokazan, »iz:« je definicija, presledki niso pomembni", () => {
  const src = [
    "/-- obrazec: »a + b = b + a« -/",
    "theorem t1 : True := trivial",
    "/-- Opis.",
    "obrazec: »m = n \\cdot M«",
    "iz: »n = \\dfrac{m}{M}« -/",
    "theorem t2 : True := trivial",
  ].join("\n");
  const { dokazani, definicije } = citatiIzLeana(src);
  assert.deepEqual([...dokazani], ["a+b=b+a", "m=n\\cdotM"]);
  assert.deepEqual([...definicije], ["n=\\dfrac{m}{M}"]);
});

test("citati Leana: »pogoj:« označi obrazec, dokazan le s pogojem; izrek brez pogoja ga odznači", () => {
  const src = [
    "/-- obrazec: »\\sqrt{a^2} = a«",
    "obrazec: »x = y«",
    "pogoj: »a \\ge 0« -/",
    "theorem t1 : True := trivial",
    "/-- obrazec: »x = y« -/",
    "theorem t2 : True := trivial",
  ].join("\n");
  const { dokazani, sPogojem } = citatiIzLeana(src);
  assert.deepEqual([...dokazani].sort(), ["\\sqrt{a^2}=a", "x=y"]);
  assert.deepEqual([...sPogojem], ["\\sqrt{a^2}=a"]);
});

test("citati Leana: komentar, docstring brez izreka in »iz:« brez »obrazec:« ne štejejo", () => {
  const src = [
    "/-! obrazec: »p = -\\dfrac{b}{2a}« -/",
    "/- obrazec: »x_1 + x_2 = -\\dfrac{b}{a}« -/",
    "theorem a1 : True := trivial",
    "/-- obrazec: »a = b« -/",
    "example : True := trivial",
    "/-- iz: »c = d« -/",
    "theorem a2 : True := trivial",
    "  * obrazec: »<vzorec>«",
  ].join("\n");
  const { dokazani, definicije } = citatiIzLeana(src);
  assert.equal(dokazani.size, 0);
  assert.equal(definicije.size, 0);
});

test("citati Leana: zakomentiran izrek, vrstični komentar in besedilo za #exit ne štejejo", () => {
  const src = [
    "-- /-- obrazec: »a = b« -/ theorem x : True := trivial",
    "/- /-- obrazec: »c = d« -/",
    "theorem y : True := trivial -/",
    "#exit",
    "/-- obrazec: »e = f« -/",
    "theorem z : True := trivial",
  ].join("\n");
  assert.equal(citatiIzLeana(src).dokazani.size, 0);
});

test("Generatorji: vsak izrek s predpostavkami ima primer izpolnljivosti; »iz:« le s seznama definicij", () => {
  const dir = path.join(import.meta.dirname, "..", "..", "lean", "Evklid", "Generatorji");
  // vsaka nova definicija ali zakon (»iz:«) se doda sem, da je izločitev iz imenovalca vidna v pregledu
  const DOVOLJENE_DEFINICIJE = [
    "M=\\dfrac{m}{n}", "V=n\\cdotV_m", "c=\\dfrac{n}{V}", "pV=nRT", "v=\\dfrac{s}{t}", "P=\\dfrac{Q}{t}",
    "c=\\lambda\\nu", "U=R\\cdotI",
  ];
  for (const f of fs.readdirSync(dir).filter((f) => f.endsWith(".lean"))) {
    const src = fs.readFileSync(path.join(dir, f), "utf8");
    assert.deepEqual(brezPrimera(src), [], f);
    for (const d of citatiIzLeana(src).definicije) assert.ok(DOVOLJENE_DEFINICIJE.includes(d), `${f}: »iz: ${d}« ni na seznamu`);
  }
  // izrek s predpostavko brez primera pade
  assert.deepEqual(brezPrimera("theorem t (x : ℝ) (hx : 0 < x) : 0 ≤ x := hx.le\nexample : (1 : ℝ) = 1 := rfl"), ["t"]);
  assert.deepEqual(brezPrimera("theorem t (x : ℝ) (hx : 0 < x) : 0 ≤ x := hx.le\nexample : (0 : ℝ) ≤ 1 := t 1 (by norm_num)"), []);
});

test("vsak obrazec in vsaka definicija v lean/Evklid/Generatorji je dobesedno obrazec generatorja", async () => {
  const dir = path.join(import.meta.dirname, "..", "..", "lean", "Evklid", "Generatorji");
  const obrazci = await obrazciGeneratorjev();
  let n = 0;
  for (const f of fs.readdirSync(dir).filter((f) => f.endsWith(".lean"))) {
    const { dokazani, definicije } = citatiIzLeana(fs.readFileSync(path.join(dir, f), "utf8"));
    for (const c of [...dokazani, ...definicije]) {
      n++;
      assert.ok(obrazci.has(c), `${f}: »${c}« ni obrazec nobenega generatorja (tipkarska napaka?)`);
    }
  }
  assert.ok(n > 0);
});

test("razvrstitev obrazcev generatorjev: le znane vrste, dokazan obrazec ni »napacno«", async () => {
  const vrste = vrsteObrazcev();
  assert.ok(Object.keys(vrste).length > 1000);
  for (const [f, v] of Object.entries(vrste)) {
    assert.ok(VRSTE_OBRAZCEV.includes(v), `${f}: ${v}`);
    assert.ok(!/\s/.test(f), `ključ brez presledkov: ${f}`);
  }
  const mapa = new URL("../../lean/Evklid/Generatorji/", import.meta.url);
  const src = fs.readdirSync(mapa).filter((f) => f.endsWith(".lean")).map((f) => fs.readFileSync(new URL(f, mapa), "utf8")).join("\n");
  for (const f of citatiIzLeana(src).dokazani) assert.notEqual(vrste[f.replace(/\s+/g, "")], "napacno", f);
});

test("AUDIT-307: popis zajame obrazce iz vseh tem generatorja (komentar 7946901944)", async () => {
  // stožec je četrta tema generatorja »telesa-druge«
  assert.ok((await obrazciGeneratorjev()).has("s=\\sqrt{r^2+v^2}"));
});
