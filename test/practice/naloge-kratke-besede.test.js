// Kratke slovenske besede, sestavljena imena in dvoumne besede v angleških nalogah (scripts/prevodi/mesane-naloge.mjs).
import { test, before } from "node:test";
import assert from "node:assert/strict";
import { GENERATORS, generateTask } from "../../server/practice/index.js";
import { angleska, jeSlovensko, naloziAngleske } from "../../server/practice/naloga-en.js";
import { imenaSpojin } from "../../server/prevodi/imena-spojin.js";
import { pretvori } from "../../server/prevodi/pretvornik.js";
import { besedila } from "../../scripts/prevodi/koda.mjs";
import { prevajalec } from "../../public/prevod-kode.js";

before(() => naloziAngleske());
const vse = (t) => JSON.stringify({ ...t, izvirnik: undefined });
/** Angleške naloge generatorja za semena 1 … n. */
const naloge = (id, n = 40) => {
  const g = GENERATORS.find((x) => x.id === id);
  assert.ok(g, `generator ${id}`);
  return Array.from({ length: n }, (_, i) => generateTask(g.topics[0], 1 + (i % 3), 101 * (i + 1), "en-GB", g.maxYear ?? null, id)).filter(Boolean);
};
const najdi = (id, re, n) => naloge(id, n).map(vse).filter((x) => re.test(x));

test("manj kot 0,5 % angleških nalog ostane slovenskih, namigi in rešitve so prevedeni", () => {
  let n = 0;
  const slovenske = [], vrstice = [];
  const prej = console.error;
  console.error = () => {};
  try {
    for (const g of GENERATORS) {
      if (g.langs || /^exam-/.test(g.id)) continue;
      for (let r = 1; r <= 3; r++) {
        const args = [g.topics[0], r, 6007 * r + g.id.length, "en", g.maxYear ?? null, g.id];
        const t = generateTask(...args);
        if (!t || t.textLang) continue;
        n++;
        const en = angleska(t, args, (beseda, _, namig) => namig && vrstice.push(`${g.id}: ${beseda}`));
        if (en.textLang !== "en") slovenske.push(g.id);
      }
    }
  } finally {
    console.error = prej;
  }
  assert.ok(n > 1500, `nalog ${n}`);
  assert.ok(slovenske.length < n * 0.005, `slovenskih ${slovenske.length} od ${n}: ${slovenske.slice(0, 8)}`);
  assert.ok(vrstice.length < n * 0.005, `slovenskih vrstic ${vrstice.length}: ${vrstice.slice(0, 8)}`);
});

test("imena spojin in izotopov, sestavljena v nalogi", () => {
  for (const [sl, en] of [
    ["heksan", "hexane"],
    ["butan-1-ol", "butan-1-ol"],
    ["but-2-en", "but-2-ene"],
    ["heks-2-in", "hex-2-yne"],
    ["2-bromo-2,3-dimetilbutan", "2-bromo-2,3-dimethylbutane"],
    ["1-halogeno-2-metilpropan", "1-halo-2-methylpropane"],
    ["pentan-3-on", "pentan-3-one"],
    ["propaneal", "propanal"],
    ["jedro cezija-137", "jedro caesium-137"],
    ["tehnecij-99m", "technetium-99m"],
    ["We heat but it stays.", "We heat but it stays."],
    ["figure-8, page-12", "figure-8, page-12"],
  ])
    assert.equal(imenaSpojin(sl), en);
});

test("izločanje vidi tudi besedila samo iz kratkih slovenskih besed", () => {
  const kljuci = new Set(besedila("server/practice/generators/tek-mat-os.js").map((b) => b.kljuc));
  assert.ok([...kljuci].some((k) => /⟩ in ⟨/.test(k)), "»⟨1⟩ in ⟨2⟩«");
});

test("pretvornik: pomen besede po sosedi v seznamu ali pogoju, veznik v .replace", () => {
  const src = 'const D = ["pet", "sob"]; const E = ["pet", "šest"]; export const f = (n, x) => `${D[n]} ${E[n]} ${x ? "Da" : "Ne"}: ${E.join(", ").replace(/, ([^,]*)$/, " in $1")}`;\n';
  const s = pretvori(src, { pet: "five", "pet|sob": "Fri", "sob|pet": "Sat", šest: "six", Da: "Yes", "Ne|Da": "No" }, { streznik: true });
  assert.match(s, /D = \["Fri", "Sat"\]/);
  assert.match(s, /E = \["pet", "šest"\]/, "brez ključa s sosedo se beseda prevede ob izpisu");
  assert.match(s, /"Da" : "No"/);
  assert.match(s, /" and \$1"/);
});

test("dvočrkovni ključ velja samo v svojem modulu, simboli elementov ostanejo", () => {
  const kem = prevajalec({ as: "an ace", in: "yne" });
  assert.equal(kem.t("as"), "an ace");
  const drug = prevajalec({});
  for (const x of ["As", "Ne", "Ga"]) assert.equal(drug.t(x), x);
  assert.equal(drug.t("in"), "and", "iz skupnega slovarja, ne iz tujega modula");
});

test("dvoumne besede v nalogah: sobe, dnevi, da in ne, izreki, neon", () => {
  assert.ok(najdi("dod-mat-ss12-sistemi", /hotel/i, 90).every((x) => /rooms/.test(x) && !/\bSat\b/.test(x)));
  const dnevi = najdi("dod-mat-os-prikazi-podatkov", /\bMon\b/, 90);
  assert.ok(dnevi.length && dnevi.every((x) => /Thu -?\d+ °C, Fri -?\d+ °C, Sat/.test(x)));
  const deli = naloge("deljivost", 60).map(vse);
  assert.ok(deli.some((x) => /\\nNo: /.test(x)) && deli.every((x) => !/\bNe: /.test(x)));
  const izreki = najdi("dod-mat-os-konstrukcije-trikotnikov", /congruence theorem/, 60);
  assert.ok(izreki.length && izreki.every((x) => !/SKS|KSK|SsK|K = angle/.test(x)));
  assert.ok(naloge("dod-os-razporeditev-elektronov", 60).every((t) => !t.answer.options?.includes("No")));
});

test("števila z besedami in sestavljene povedi so naravna angleščina", () => {
  const stevila = najdi("dod-mat-os-velika-stevila", /in digits: |heard the number|in words: /, 200);
  assert.ok(stevila.length);
  for (const x of stevila) assert.doesNotMatch(x, /hundred (?!and |thousand|million)[a-z]+ty|[a-z]+in(?:dvajset|trideset|štirideset)|million and [a-z-]+ thousand/);
  const delo = najdi("tek-delo-hitrost", /paints a fence/, 90);
  assert.ok(delo.length && delo.every((x) => !/hours in [A-Z]/.test(x)));
  for (const id of ["tek-delo-hitrost", "tek-simetrija-os", "vrz-logika", "tek-fiz-lorentz", "dod-kem-ss-3-mehanizmi"])
    for (const t of naloge(id)) {
      assert.equal(t.textLang, "en", id);
      assert.ok(!jeSlovensko(t.text), t.text);
      assert.doesNotMatch(vse(t), /a\(n\)|\bthe the\b|(?:true|false) in [A-C]\b/);
    }
});

test("kovine: angleški odgovor je enak slovenskemu (ime spojine nastane z zamenjavo besede)", () => {
  for (const s of [55433, 79190, ...Array.from({ length: 60 }, (_, i) => 331 * i + 7)]) {
    const t = GENERATORS.find((x) => x.id === "kovine-druge").topics[0];
    const [sl, en] = ["sl", "en-GB"].map((l) => generateTask(t, 1 + (s % 3), s, l, null, "kovine-druge"));
    if (!sl) continue;
    assert.equal(en.textLang, "en", `seme ${s}`);
    assert.equal(en.answer.index, sl.answer.index);
    assert.equal(new Set(en.answer.options).size, sl.answer.options?.length ?? 0);
  }
});
