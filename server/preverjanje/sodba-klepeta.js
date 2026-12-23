// Sodba učenčevega koraka v klepetu: najprej sodba-cas.js (naloga in odgovor, zaprto branje), nato orodja za
// preverljive korake (j 10. 12. 2026: »100 % preverljivih korakov«), vsako za svojim stikalom:
//   računi v koraku (samo »napačno«), prehodi med enačbami, imenovane trditve iz naloge, končna rešitev naloge »Reši …«,
//   rezultat besedilne naloge (odstotki, obresti, statistika, trikotnik, povprečna hitrost), matematično jedro (jedro-klepet.js).
// Stikala so privzeto vklopljena (j 16. 12. 2026, kartica »Združi in vklopi vseh 5«); vrednost »0« posamezno orodje izklopi:
//   EVKLID_RACUNI_KORAKA, EVKLID_KORAK_ENACBE, EVKLID_IMENOVANE, EVKLID_RESITEV_NALOGE, EVKLID_RESEVALCI_BESEDIL,
//   EVKLID_JEDRO_BESEDILO (jedro, j 22. 12. 2026).
import { sodbaKlepeta as sodbaCas } from "./sodba-cas.js";
import { racuniKoraka, racuniKorakaOn } from "./racuni-koraka.js";
import { korakEnacbe, korakEnacbeOn } from "./korak-enacbe.js";
import { imenovane, imenovaneOn } from "./imenovane.js";
import { resitevNaloge, resitevNalogeOn } from "./resitev-naloge.js";
import { besedilnaNaloga, resevalciBesedilOn } from "./resevalci-besedil.js";
import { jedroKlepet, jedroBesediloOn } from "./jedro-klepet.js";
import { predNalogoCisto, tutorPredNalogo, tutorPozdrav } from "./naloga.js";
import { varnaZavrnitev } from "./varna-zavrnitev.js";
export { sodbaCasOn, zabeleziSodbo } from "./sodba-cas.js";

// naloga za orodja: le zadnje učenčevo sporočilo pred korakom (popravek, pogoj ali nova naloga za njim nalogo spremeni)
// in le, ko pred njim ni pogojev učenca ali inštruktorja (enaka varovala kot sodba-cas.js)
function nalogaZaOrodja({ earlier = [], zgodovina = [], textOf = String, looksLikeTask = () => false }) {
  const naloga = earlier.at(-1) || "";
  if (!naloga) return "";
  if (earlier.slice(0, -1).some((m) => !predNalogoCisto(m, looksLikeTask))) return "";
  if (tutorPredNalogo(zgodovina, textOf).some((t) => !tutorPozdrav(t))) return "";
  return naloga;
}

export async function sodbaKlepeta(args) {
  let k = await sodbaCas(args);
  // zavrnitev pri računski nalogi le ob splošnem vprašanju, brez proze in z verigo od naloge (47. pregled)
  if (k?.verdict && !varnaZavrnitev(args, k)) k = { ...k, verdict: null };
  if (k?.verdict || !args.claimAsked) return k;
  const naloga = nalogaZaOrodja(args);
  const opts = { naloga, ...(args.cas ? { cas: args.cas } : {}) };
  const tutor = args.prevTutorText || "";
  const v =
    (racuniKorakaOn() ? racuniKoraka(args.text) : null) ||
    (korakEnacbeOn() ? await korakEnacbe(args.text, { ...opts, tutor }) : null) ||
    (imenovaneOn() ? (await imenovane(args.text, { ...opts, tutor }))?.verdict : null) ||
    (resitevNalogeOn() && naloga ? (await resitevNaloge(args.text, { ...opts, tutor }))?.verdict : null) ||
    (resevalciBesedilOn() && naloga ? (await besedilnaNaloga(args.text, { ...opts, tutor }))?.verdict : null) ||
    (jedroBesediloOn() && naloga ? jedroKlepet(args.text, { naloga, tutor })?.verdict : null);
  return v ? { ...(k || {}), verdict: v } : k;
}
