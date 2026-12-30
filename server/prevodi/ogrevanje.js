// Nit v ozadju: pripravi prevedene module (razčlenjevanje ~5 MB kode generatorjev in modulov brskalnika vzame nekaj sekund),
// da glavna nit pretvorjeno kodo samo prebere z diska (server/prevodi/moduli.js). Konča se sama.
import { parentPort, workerData } from "node:worker_threads";
import { datotekeGeneratorjev, kodaZaStreznik, modulZaBrskalnik, prevedeniModuli } from "./moduli.js";

if (workerData?.generatorji) for (const f of datotekeGeneratorjev()) kodaZaStreznik(f);
if (workerData?.brskalnik) for (const rel of prevedeniModuli()) modulZaBrskalnik(rel);
parentPort?.postMessage([...prevedeniModuli()]);
