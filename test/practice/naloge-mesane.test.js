// Angleška naloga ni nikoli mešana: če je v prevedenem stavku še slovenska beseda, učenec dobi celo slovensko nalogo.
import test from "node:test";
import assert from "node:assert/strict";
import { jeSlovensko } from "../../server/practice/naloga-en.js";
import { besedeFormule } from "../../server/vsebina/besede-formul.js";
import { prevajalec } from "../../public/prevod-kode.js";
import { pregled } from "../../scripts/prevodi/mesane-naloge.mjs";
import { imenaSpojin } from "../../server/prevodi/imena-spojin.js";
import { pretvori } from "../../server/prevodi/pretvornik.js";

test("slovenske besede v angleškem besedilu: predloga brez prevoda, vstavljena beseda; imena in enote niso slovenske", () => {
  assert.ok(jeSlovensko("Kolikšna je her hitrost po $3\\ \\mathrm{s}$ padanja?"));
  assert.ok(jeSlovensko("Izračunaj na pamet: $2 + 3$."));
  assert.ok(!jeSlovensko("Žan drops a stone into a well and hears the splash $2$ s later. Mum's car is 5 cm away."));
  prevajalec({}, "vzporedno mu");
  assert.ok(jeSlovensko("The bulbs are connected vzporedno to a voltage of $230\\ \\mathrm{V}$."));
  assert.ok(!jeSlovensko("The bulbs are connected in parallel ($vzporedno$)."), "formula ne šteje");
});

test("pretvornik na strežniku pove, katere besede še nimajo prevoda; v brskalniku ne", () => {
  const src = 'export const f = (n, a) => `Hitrost ${a ? "navzgor" : "navzdol"} je ${n}`;\n';
  const slovar = { "Hitrost ⟨1⟩ je ⟨2⟩": "The speed ⟨1⟩ is ⟨2⟩", navzgor: "upwards" };
  const s = pretvori(src, slovar, { streznik: true });
  assert.match(s, /, "navzdol"\);/);
  assert.ok(!/"navzdol"\);/.test(pretvori(src, slovar, {}).split("\n")[0]));
});

test("indeks v formuli: ista kratica ob drugi oznaki pomeni drugo", () => {
  assert.equal(besedeFormule("F_{\\text{vz}} = \\rho_{\\text{tek}} g V_{\\text{izp}}"), "F_{\\text{b}} = \\rho_{\\text{liq}} g V_{\\text{disp}}");
  assert.equal(besedeFormule("A_{\\text{vz}}"), "A_{\\text{samp}}");
  assert.equal(besedeFormule("\\Delta H_{\\text{izp}}"), "\\Delta H_{\\text{vap}}");
});

test("vsi generatorji: v angleški nalogi (besedilo, namig, rešitev, podatki, možnosti, razlage) ni slovenske besede", async () => {
  const prej = console.error;
  console.error = () => {}; // neujemanje števil preverja naloge-anglesko.test.js
  try {
    const { angleskih, slovenskih, najdene } = await pregled(6);
    assert.deepEqual([...najdene], []);
    const celih = [...slovenskih.values()].reduce((a, b) => a + b, 0);
    // Danes 0 (AUDIT-458). Nova naloga brez prevoda sme biti začasno cela slovenska, a le redko; prevod sodi v isti PR.
    assert.ok(angleskih > 15000 && celih / (angleskih + celih) < 0.002, `angleških ${angleskih}, celih slovenskih ${celih}`);
  } finally {
    console.error = prej;
  }
});

test("zlepljena imena spojin in izotopov", () => {
  for (const [sl, en] of [
    ["A nucleus of urana-238 decays", "A nucleus of uranium-238 decays"],
    ["Name: heksen, but-2-en, butan-1-ol", "Name: hexene, but-2-ene, butan-1-ol"],
  ])
    assert.equal(imenaSpojin(sl), en);
});
