// Sodba kode v klepetu: najprej sodba SymPy (sodba-cas.js), nato orodja za korake, ki jih ta ne bere (j 10. 12. 2026:
// »Mislil sem 100% preverljivih korakov odgovorov«). Vsako orodje ima svoje stikalo, privzeto izklopljeno, dokler ga
// ne potrdi neodvisni pregled.
import { sodbaKlepeta as sodbaCas } from "./sodba-cas.js";
import { racuniKoraka, racuniKorakaOn } from "./racuni-koraka.js";
import { korakEnacbe, korakEnacbeOn } from "./korak-enacbe.js";

export { sodbaCasOn, zabeleziSodbo } from "./sodba-cas.js";

export async function sodbaKlepeta(args) {
  const k = await sodbaCas(args);
  if (k?.verdict || !args.claimAsked) return k;
  const naloga = args.taskMsg || args.earlier?.at(-1) || "";
  const v = (racuniKorakaOn() ? racuniKoraka(args.text) : null) || (korakEnacbeOn() ? await korakEnacbe(args.text, { naloga, ...(args.cas ? { cas: args.cas } : {}) }) : null);
  return v ? { ...(k || {}), verdict: v } : k;
}
