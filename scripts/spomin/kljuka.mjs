// Kljuki Claude Code (.claude/settings.json): SessionStart (zagon, nadaljevanje, po kompakciji) in PreCompact.
// Delujeta v lokalnem CLI in v samostojni seji v oblaku. V niti PROJEKTA se kljuke repozitorija ne naložijo (uradna
// dokumentacija, preverjeno 30. 12. 2026): tam isto naredi ukaz `zacni` iz CLAUDE.md. Kljuka nikoli ne ustavi dela.
import fs from "node:fs";
import { stanjeGita } from "./niti.mjs";
import { lokalne } from "./odlocitve.mjs";

const PO = [
  "Projektni spomin Evklida (docs/wiki/spomin/ZACNI-TUKAJ.md). Povzetek pogovora ni vir. Pred nadaljevanjem:",
  '1. poženi `node scripts/spomin.mjs zacni "<ime niti ali seje>"` in preberi izpis (spremenjene odločitve, tvoj zapis, blokade);',
  "2. primerjaj zapis z dejanskim stanjem (git status, odprti PR) in razlike reši;",
  "3. nadaljuj pri zadnjem nedokončanem koraku; ne ponavljaj opravljenega in ne sprašuj j za dokazljivo odobritev.",
];
const PRED = [
  "V povzetek nujno prenesi: (1) zadnja navodila j dobesedno in z datumom; (2) odobritve z njihovim obsegom (predlog ni odobritev);",
  "(3) natančen naslednji korak; (4) kaj je opravljeno, kateri testi so tekli in z izidom, kateri niso; (5) neuspele poskuse;",
  "(6) PR, vejo in commit; (7) kaj čaka j in kaj je blokirano; (8) ime niti za ukaz `node scripts/spomin.mjs zacni \"<nit>\"`.",
  "Prvi korak po povzetku je ta ukaz, ker povzetek ni vir.",
];

export function besedilo(dogodek, koren) {
  if (dogodek === "PreCompact") return PRED.join("\n");
  const g = stanjeGita(koren);
  return [...PO, "", `Veja ${g.veja} na ${g.commit}, necommitanih datotek: ${g.spremenjene.length}. Odločitev v registru na tej veji: ${lokalne(koren).length}.`].join("\n");
}

export function kljuka(koren) {
  let vhod = {};
  try { vhod = JSON.parse(fs.readFileSync(0, "utf8") || "{}"); } catch { /* brez vhoda */ }
  try { process.stdout.write(`${besedilo(vhod.hook_event_name, koren).slice(0, 9500)}\n`); } catch (e) { process.stderr.write(`spomin: ${e.message}\n`); }
}
