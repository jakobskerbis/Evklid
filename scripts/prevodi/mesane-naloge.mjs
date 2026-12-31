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
const semen = Number(process.argv[2]) || 6;
const dvojezicni = new Set(GENERATORS.filter((g) => g.langs).map((g) => g.id));
// Samo besede: formule brez \text{…}, simboli (kJ, NaCl), kratice (DNA) in imena sredi povedi (Ljubljana, Novak) odpadejo.
const izFormule = (f) => " ; " + [...f.matchAll(/\\text\s*\{([^{}]*)\}/g)].map((m) => m[1]).join(" ; ") + " ; ";
const samoBesede = (d) => {
  const vsa = !d.includes("$") && /\\[a-zA-Z]|[_^]/.test(d); // cel niz je formula
  return (vsa ? izFormule(d) : d.replace(/\$\$[\s\S]*?\$\$|\$[^$]*\$/g, izFormule))
    .replace(/(?<=[\p{Ll},]\s+[“(]?)\p{Lu}\p{Ll}+/gu, " ")
    .replace(/[\p{L}\p{N}]*\p{L}\p{Lu}[\p{L}\p{N}]*|\p{L}+[\d₀-₉⁺⁻]+\p{L}*/gu, " ");
};

await naloziAngleske();
const najdene = new Map(), ostale = [];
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
for (const [b, kje] of [...najdene].sort()) console.log(`${b} | ${kje}`);
if (ostale.length) console.log(`\nOstale slovenske:\n${[...new Set(ostale)].join("\n")}\n`);
console.log(`angleških nalog ${angleskih}, slovenskih ${ostale.length} (${((100 * ostale.length) / (angleskih + ostale.length)).toFixed(2)} %), sumljivih besed ${najdene.size}`);
