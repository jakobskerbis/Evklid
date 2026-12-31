// Slovenske besede, ki so ostale v angleških nalogah: generator jih vstavi v preveden stavek (server/prevodi/en/besede.json,
// server/prevodi/besede-nalog.js).
//   node scripts/prevodi/mesane-naloge.mjs [<semen na generator, privzeto 6>] [--slovenske]
// Beseda je sumljiva, če je v slovenskih lekcijah veliko pogostejša kot v angleških in je ni med DOVOLJENE (kratice, simboli,
// imena). Pregleda vse, kar učenec vidi: besedilo, namig, rešitev, podatke, možnosti in razlage napak.
// --slovenske: generatorji, katerih naloge se (zaradi manjkajočega prevoda) pokažejo v celoti slovensko.
// Isto preverja test/practice/naloge-mesane.test.js.
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { GENERATORS, generateTask, generatorIds, topicsWithGenerators } from "../../server/practice/index.js";
import { naloziAngleske } from "../../server/practice/naloga-en.js";

const KOREN = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..", "content");
// Pravilne tudi v angleščini: elementi in spojine, količine in enote, točke, osebna in tuja imena, angleške besede.
// »en«: elektronegativnost EN(Na)
const DOVOLJENE = new Set(
  `ca cas co cr cs cu cuso cys arg mgco mgcl mgo mno kcl ki naf nas hf hg hs na ne ni mo os pb pt ra rb rf ro se si sn sr te ti zr po och ona ph xe br oh sh
  absorbance aligned determinant pmatrix drug echo ene yne hexan butan pentan propan metan buta impedance inhibitor led meso oat ohmmeter omega pest pet police pot print
  program disk rotor self substituent turgor val vap vat von le de der tri edta vsepr amp atp dna rna
  bézout broglie cauchy ceres ceva clausius fermat fourier hasselbalch henderson laplace lyman michaelis otto reynolds schwarz gay lussac menelaus arrhenius
  halo sp en
  ananas kenguru logika matematika matura matematik banana
  abd acb ah ap bac bcd bd ab ac bc cp cv da def eg mc md ob oa od ok pd ta am gm cz bi dq dt ix kt kz nx nb pk pq rc re im rr rt sy tr xyz xⁿ δw ωt mgr dom el aa bb
  dl dag gpa mpa ha js kwh mah mb mj mw nc ns pa pf µm µmol db gb tb`.split(/\s+/),
);
const besede = (mapa) => {
  const m = new Map();
  for (const f of fs.readdirSync(path.join(KOREN, mapa), { recursive: true }))
    if (f.endsWith(".md")) for (const b of fs.readFileSync(path.join(KOREN, mapa, f), "utf8").replace(/\$[^$]*\$/g, " ").toLowerCase().split(/[^\p{L}]+/u)) m.set(b, (m.get(b) || 0) + 1);
  return m;
};
/** Vsa besedila naloge, ki jih vidi učenec. */
export const vidnaBesedila = (n) =>
  [n.text, n.hint, n.solution, n.inputHint, n.formula, n.data?.given, n.data?.find, n.answer.options, n.answer.why, n.answer.unit, n.answer.mistakes?.map((m) => m?.why)].flat(3).filter((x) => typeof x === "string");

/** Vsi slovenski generatorji: { angleskih, slovenskih: Map(generator → število), najdene: Map(beseda → kje) }. */
export async function pregled(semen = 6) {
  const sl = besede("lessons"), en = besede("prevodi/en/lessons");
  await naloziAngleske();
  const najdene = new Map(), slovenskih = new Map();
  let angleskih = 0;
  for (const tema of topicsWithGenerators())
    for (const g of generatorIds(tema)) {
      if (GENERATORS.find((x) => x.id === g)?.langs) continue; // izpitni: angleški že v izvirniku
      for (let s = 1; s <= semen; s++) {
        const n = generateTask(tema, 1 + (s % 3), s * 7919, "en-GB", null, g);
        if (!n) continue;
        if (!n.izvirnik) {
          slovenskih.set(g, (slovenskih.get(g) || 0) + 1);
          continue;
        }
        angleskih++;
        for (const d of vidnaBesedila(n)) {
          const x = d.replace(/\\(?:text|mathrm|operatorname)\s*\{/g, " ").replace(/\\[a-zA-Z]+/g, " ");
          for (const m of x.matchAll(/\p{L}{2,}/gu)) {
            const b = m[0].toLowerCase();
            if (!DOVOLJENE.has(b) && !najdene.has(b) && (sl.get(b) || 0) > 6 * (en.get(b) || 0) + 1) najdene.set(b, `${g}: ${x.slice(Math.max(0, m.index - 45), m.index + 45).replace(/\s+/g, " ")}`);
          }
        }
      }
    }
  return { angleskih, slovenskih, najdene };
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  const { angleskih, slovenskih, najdene } = await pregled(Number(process.argv[2]) || 6);
  for (const [b, kje] of [...najdene].sort()) console.log(`${b} | ${kje}`);
  if (process.argv.includes("--slovenske")) for (const [g, n] of [...slovenskih].sort((a, b) => b[1] - a[1])) console.log(`${g}: ${n}`);
  console.log(`angleških nalog ${angleskih}, slovenskih ${[...slovenskih.values()].reduce((a, b) => a + b, 0)}, sumljivih besed ${najdene.size}`);
}
