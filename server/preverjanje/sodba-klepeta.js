// Sodba kode v klepetu: najprej sodba SymPy (sodba-cas.js), nato orodja za korake, ki jih ta ne bere (j 10. 12. 2026:
// »Mislil sem 100% preverljivih korakov odgovorov«). Vsako orodje ima svoje stikalo, privzeto izklopljeno, dokler ga
// ne potrdi neodvisni pregled. Napaka ima prednost pred potrditvijo.
import { sodbaKlepeta as sodbaCas } from "./sodba-cas.js";
import { racuniKoraka, racuniKorakaOn } from "./racuni-koraka.js";
import { korakEnacbe, korakEnacbeOn } from "./korak-enacbe.js";
import { imenovane, imenovaneOn } from "./imenovane.js";

export { sodbaCasOn, zabeleziSodbo } from "./sodba-cas.js";

export async function sodbaKlepeta(args) {
  const k = await sodbaCas(args);
  if (k?.verdict || !args.claimAsked) return k;
  const naloga = args.taskMsg || args.earlier?.at(-1) || "";
  const opts = { naloga, ...(args.cas ? { cas: args.cas } : {}) };
  const v =
    (racuniKorakaOn() ? racuniKoraka(args.text) : null) ||
    (korakEnacbeOn() ? await korakEnacbe(args.text, opts) : null) ||
    (imenovaneOn() ? (await imenovane(args.text, { ...opts, tutor: args.prevTutorText || "" }))?.verdict : null);
  return v ? { ...(k || {}), verdict: v } : k;
}
