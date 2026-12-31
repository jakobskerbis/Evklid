// Ločen proces, ki po zagonu strežnika pripravi prevedene module na disku (razčlenjevanje ~5 MB kode generatorjev in modulov
// brskalnika vzame nekaj sekund); strežnik jih potem samo prebere (server/prevodi/moduli.js, server/practice/naloge-en-leno.js). Konča se sam.
import { datotekeGeneratorjev, kodaZaStreznik, modulZaBrskalnik, prevedeniModuli } from "./moduli.js";

for (const f of datotekeGeneratorjev()) kodaZaStreznik(f);
process.send?.("generatorji", () => {}); // starš je lahko že končal
for (const rel of prevedeniModuli()) modulZaBrskalnik(rel);
