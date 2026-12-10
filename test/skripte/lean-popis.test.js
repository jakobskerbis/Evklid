// Popis matematičnih trditev za Lean (scripts/lean-popis.mjs): kaj šteje kot trditev in kdaj je dokazana.
import test from "node:test";
import assert from "node:assert/strict";
import { trditveLekcije, dokazana, popis } from "../../scripts/lean-popis.mjs";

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
});
