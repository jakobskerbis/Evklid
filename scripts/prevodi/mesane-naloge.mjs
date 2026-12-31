// Slovenske besede, ki so ostale v angleških nalogah: generator jih vstavi v preveden stavek (server/prevodi/en/besede.json).
//   node scripts/prevodi/mesane-naloge.mjs [<semen na generator, privzeto 6>]
// Beseda je sumljiva, če je v slovenskih lekcijah veliko pogostejša kot v angleških. Med izpisanimi so tudi pravilne (kratice, simboli).
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { generateTask, generatorIds, topicsWithGenerators } from "../../server/practice/index.js";
import { naloziAngleske } from "../../server/practice/naloga-en.js";

const KOREN = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..", "content");
const besede = (mapa) => {
  const m = new Map();
  for (const f of fs.readdirSync(path.join(KOREN, mapa), { recursive: true }))
    if (f.endsWith(".md")) for (const b of fs.readFileSync(path.join(KOREN, mapa, f), "utf8").replace(/\$[^$]*\$/g, " ").toLowerCase().split(/[^\p{L}]+/u)) m.set(b, (m.get(b) || 0) + 1);
  return m;
};
const sl = besede("lessons"), en = besede("prevodi/en/lessons");
await naloziAngleske();
const semen = Number(process.argv[2]) || 6;
const najdene = new Map();
let angleskih = 0, slovenskih = 0;
for (const tema of topicsWithGenerators())
  for (const g of generatorIds(tema)) {
    if (/^exam-/.test(g)) continue;
    for (let s = 1; s <= semen; s++) {
      const n = generateTask(tema, 1 + (s % 3), s * 7919, "en-GB", null, g);
      if (!n) continue;
      if (!n.izvirnik) {
        slovenskih++;
        continue;
      }
      angleskih++;
      const deli = [n.text, ...(n.answer.options || []), ...(n.data?.given || []), ...[n.data?.find].flat()].filter((x) => typeof x === "string");
      for (const d of deli) {
        const x = d.replace(/\\(?:text|mathrm|operatorname)\s*\{/g, " ").replace(/\\[a-zA-Z]+/g, " ");
        for (const m of x.matchAll(/\p{L}{2,}/gu)) {
          const b = m[0].toLowerCase();
          if (!najdene.has(b) && (sl.get(b) || 0) > 6 * (en.get(b) || 0) + 1) najdene.set(b, `${g}: ${x.slice(Math.max(0, m.index - 45), m.index + 45).replace(/\s+/g, " ")}`);
        }
      }
    }
  }
for (const [b, kje] of [...najdene].sort()) console.log(`${b} | ${kje}`);
console.log(`angleških nalog ${angleskih}, slovenskih ${slovenskih}, sumljivih besed ${najdene.size}`);
