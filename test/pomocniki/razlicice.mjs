// Različice generatorja: [tema, razred], pri katerih isto seme da drugo nalogo (energija-druge ima za vsako temo svoje
// naloge, tekmovalni generatorji za vsak razred). Pregled samo prve teme bi preostale naloge izpustil.
import { generateTask } from "../../server/practice/index.js";

export const jezikGeneratorja = (g) => (g.langs ? "en" : "sl");

export function razlicice(g, semen = 6) {
  const najdene = new Map();
  const osnovni = g.minYear ?? g.maxYear ?? null;
  for (const tema of g.topics) for (const razred of [osnovni, ...[1, 2, 3, 4, 5, 6, 7, 8, 9].filter((y) => y !== osnovni)]) {
    if (razred !== osnovni && (g.gen.length < 5 || razred < (g.minYear ?? 0) || razred > (g.maxYear ?? 9))) continue;
    let kljuc = "";
    for (const raven of [1, 2, 3]) for (let seme = 1; seme <= semen; seme++) {
      const t = generateTask(tema, raven, seme, jezikGeneratorja(g), razred, g.id);
      kljuc += t ? `${t.text}\n${JSON.stringify(t.solution)}\n` : "-";
    }
    if (kljuc.length > 3 * semen && !najdene.has(kljuc)) najdene.set(kljuc, [tema, razred]);
  }
  return [...najdene.values()];
}
