// Slovenske besede v angleških nalogah in naloge, ki so ostale v celoti slovenske (generator vstavi besedo, ki je ni v slovarju).
//   node scripts/prevodi/mesane-naloge.mjs [<semen na generator, privzeto 6>]
// Beseda je sumljiva, če je v slovenskih lekcijah veliko pogostejša kot v angleških; simboli, enote, kratice in lastna imena niso.
// Dvojezični (izpitni) generatorji so angleški že v izvirniku, zato jih ne štejemo.
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { GENERATORS, generateTask, generatorIds, topicsWithGenerators } from "../../server/practice/index.js";
import { angleska, naloziAngleske } from "../../server/practice/naloga-en.js";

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
const sl = besede("lessons"), en = besede("prevodi/en/lessons");
// Beseda, ki jo uporablja kak angleški prevod (»program«, »inhibitor«), ni slovenska.
const SLOVARJI = path.join(KOREN, "..", "server", "prevodi", "en");
const vPrevodih = new Set();
for (const f of fs.readdirSync(SLOVARJI, { recursive: true })) {
  if (!f.endsWith(".json")) continue;
  for (const v of Object.values(JSON.parse(fs.readFileSync(path.join(SLOVARJI, f), "utf8")))) for (const b of String(v).toLowerCase().match(/\p{L}{3,}/gu) || []) vPrevodih.add(b);
}
const dvojezicni = new Set(GENERATORS.filter((g) => g.langs).map((g) => g.id));
// Samo besede: formule brez \text{…}, simboli (kJ, NaCl), kratice (DNA) in imena sredi povedi (Ljubljana, Novak) odpadejo.
const izFormule = (f) => " ; " + [...f.matchAll(/\\text\s*\{([^{}]*)\}/g)].map((m) => m[1]).join(" ; ") + " ; ";
const samoBesede = (d) => {
  const vsa = !d.includes("$") && /\\[a-zA-Z]|[_^]/.test(d); // cel niz je formula
  return (vsa ? izFormule(d) : d.replace(/\$\$[\s\S]*?\$\$|\$[^$]*\$/g, izFormule))
    .replace(/(?<=[\p{Ll},]\s+[“(]?)\p{Lu}\p{Ll}+/gu, " ")
    .replace(/[\p{L}\p{N}]*\p{L}\p{Lu}[\p{L}\p{N}]*|\p{L}+[\d₀-₉⁺⁻]+\p{L}*/gu, " ");
};

/** Vsi slovenski generatorji: { angleskih, slovenskih: Map(generator → število), ostale: [razlog], najdene: Map(beseda → kje) }. */
export async function pregled(semen = 6) {
  await naloziAngleske();
  const najdene = new Map(), ostale = [], slovenskih = new Map();
  let angleskih = 0;
  const izpisiNapako = console.error;
  console.error = () => {}; // neujemanja izpišemo med ostalimi
  for (const tema of topicsWithGenerators())
    for (const g of generatorIds(tema)) {
      if (dvojezicni.has(g)) continue;
      for (let s = 1; s <= semen; s++) {
        const arg = [tema, 1 + (s % 3), s * 7919];
        const izvirnik = generateTask(...arg, "sl", null, g);
        if (!izvirnik) continue;
        let razlog = "številke, možnosti ali predloga se ne ujemajo";
        const n = angleska(izvirnik, [...arg, "en-GB", null, g], (beseda, besedilo, vNamigu) => {
          const kos = besedilo.replace(/\s+/g, " ").slice(0, 110);
          if (vNamigu) najdene.set(beseda, `${g} (namig ali rešitev): ${kos}`);
          else razlog = `»${beseda}« v: ${kos}`;
        });
        if (!n.izvirnik) {
          ostale.push(`${g}: ${razlog}`);
          slovenskih.set(g, (slovenskih.get(g) || 0) + 1);
          continue;
        }
        angleskih++;
        for (const d of [n.text, n.hint, n.solution, n.answer.options, n.data?.given, n.data?.find].flat()) {
          if (typeof d !== "string") continue;
          const x = samoBesede(d);
          for (const m of x.matchAll(/(?<!\p{L})\p{L}{3,}(?!\p{L})/gu)) {
            const b = m[0].toLowerCase();
            if (b === "cys" || b === "halo") continue; // cistein v zapisu peptida; predpona »1-halo-«
            if (!vPrevodih.has(b) && !najdene.has(b) && (sl.get(b) || 0) > 6 * (en.get(b) || 0) + 1) najdene.set(b, `${g}: ${x.slice(Math.max(0, m.index - 45), m.index + 45).replace(/\s+/g, " ")}`);
          }
        }
      }
    }
  console.error = izpisiNapako;
  return { angleskih, slovenskih, ostale, najdene };
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  const { angleskih, ostale, najdene } = await pregled(Number(process.argv[2]) || 6);
  for (const [b, kje] of [...najdene].sort()) console.log(`${b} | ${kje}`);
  if (ostale.length) console.log(`\nOstale slovenske:\n${[...new Set(ostale)].join("\n")}\n`);
  console.log(`angleških nalog ${angleskih}, slovenskih ${ostale.length} (${((100 * ostale.length) / (angleskih + ostale.length)).toFixed(2)} %), sumljivih besed ${najdene.size}`);
}
