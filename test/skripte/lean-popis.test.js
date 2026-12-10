// Popis matematičnih trditev za Lean (scripts/lean-popis.mjs): kaj šteje kot trditev in kdaj je dokazana.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { trditveLekcije, dokazana, popis, splosenObrazec, citatiIzLeana, obrazciGeneratorjev } from "../../scripts/lean-popis.mjs";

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
  for (const [k, v] of Object.entries(p)) if (typeof v === "object") assert.ok(v.dokazanih <= v.trditev, k);
  assert.ok(p.izrekovJedra >= p["pravila jedra (navedena v sodbi)"].trditev);
  assert.ok(p.MAT.dokazanih > 0);
  assert.ok(p["obrazci generatorjev MAT"]?.dokazanih > 0);
});

test("obrazci generatorjev: splošen obrazec ima relacijo in nima danih števil", () => {
  assert.equal(splosenObrazec("(a + b)^2 = a^2 + 2ab + b^2"), true);
  assert.equal(splosenObrazec("m = n \\cdot M"), true);
  assert.equal(splosenObrazec("x = \\dfrac{12}{4} = 3"), false);
  assert.equal(splosenObrazec("v = 2{,}5 \\cdot 4"), false);
  assert.equal(splosenObrazec("\\text{ploščina = dolžina krat širina}"), false);
  assert.equal(splosenObrazec(["a = b"]), false);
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
