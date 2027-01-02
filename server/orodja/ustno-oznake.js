// AUDIT-439: številka vprašanja, naloge ali koraka v povedanem odgovoru (»Vprašanje 2: odgovor je 8«, »Question no. 2«,
// »2. naloga«) ni rezultat. Številka ob besedi je oznaka samo na začetku povedi ali dela povedi (tudi »V koraku 2 …«) ali
// pred dvopičjem oziroma »je 8«. »V tem primeru 12«, »na primer 12«, »Trajanje vaje 45 min«, »Korak 80 cm« in »Rešil je
// 5 nalog« so rezultati. Ob dvomu število ostane: pravilen odgovor zaradi oznake ne sme izgubiti točke.
import { parseUnit } from "../../public/preveri-se-enote.js";

const BESEDA = "(?:nalog[aeio]|vaj[aeio]|primer(?:a|u|om)?|vpra[šs]anj(?:e|a|u|em)|korak(?:a|u|om)?|question|task|problem|exercise|example|step)";
const ZACETEK = "(?<=(?:^|[.!?;:,(\\n–]|(?<!\\p{L})(?:in|and|nato|potem|then)\\s)\\s{0,3}(?:(?:pri|v|po|in|at|on|(?:na|za)(?=\\s{1,3}(?:vpra|nalog|vaj))|for(?=\\s{1,3}(?:question|task|problem|exercise)))\\s{1,3})?)";
const ST = "\\s{0,3}(?:(?:(?<=\\s)(?:[šs]t|[šs]tevilka|number|no|nr)(?:\\.|(?=\\s))|#)\\s{0,3})?\\d{1,3}(?![\\d.,]?\\d)(?:\\s(?:od|of)\\s\\d{1,3}(?!\\d))?";
const IZID = "(?=\\s{0,3}(?::|(?:je|is)\\s{1,3}[-−]?\\d))";
const OZNAKA = new RegExp(
  [
    `(?<zacetek>${ZACETEK}${BESEDA}${ST})`,
    `(?<!\\p{L})${BESEDA}${ST}${IZID}`,
    `${ZACETEK}(?:točka|part|q)${ST}${IZID}`,
    `(?<vrstilni>(?<!\\d[.,]?)\\d{1,3}(?:\\.|st|nd|rd|th)\\s{1,3}${BESEDA}(?!\\p{L}))`,
    "^\\s{0,3}\\d{1,3}\\)(?=\\s)",
  ].join("|"),
  "giu",
);
const RED = new RegExp(`${ZACETEK}$|(?<!\\p{L})(?:pri|v|na|po|za|in|at|on|to)\\s{1,3}$`, "iu");
// »na primer 5: …«, »v tem primeru 12: …«: beseda ni oznaka.
const NI_OZNAKA = /(?<!\p{L})(?:na|za|for|t[aeio]|tem|tej|tega|(?:naš|zadnj|dan|moj|tak|prv|drug|konkretn|takšn|splošn)\p{L}{1,3}|this|that|last|our|my|given|first)\s{1,3}$/iu;
const ANGLESKA = /^(?:question|task|problem|exercise|step)/iu;
const PRIMER = /^(?:primer|example)/iu;

// Števke oznak zamenja z znakom iste dolžine, da se položaji v besedilu ne premaknejo.
export function brezOznak(s) {
  return s.replace(OZNAKA, (x, ...a) => {
    const { zacetek, vrstilni } = a.at(-1);
    const [at] = a.slice(-3);
    const pred = s.slice(Math.max(0, at - 24), at);
    const po = s.slice(at + x.length, at + x.length + 24);
    if (vrstilni) {
      // »Odgovor je 5. naloga je končana«, »5. Naloga je končana«: pika konča poved.
      if (!RED.test(pred) && !(/\.\s+(?:nalog[ei]|vaj[ei]|primer[au]|vpra[šs]anj[au]|korak[au])$/u.test(x) && /\p{L}\s+$/u.test(pred) && !/(?<!\p{L})(?:je|is|dobi\p{L}{1,3}|znaša)\s+$/iu.test(pred))) return x;
      if (/\.\s+\p{Lu}\p{Ll}/u.test(x) && !/^\s{0,3}:/.test(po)) return x;
    } else if (NI_OZNAKA.test(pred) && !(/(?<!\p{L})(?:na|za|for)\s+$/iu.test(pred) && !PRIMER.test(x)) && !(/(?<!\p{L})to\s+$/iu.test(pred) && ANGLESKA.test(x))) return x;
    // »Korak 80 cm«: mera, ne oznaka (»V koraku 2 s kalkulatorjem« je oznaka).
    if (zacetek) {
      const enota = /^\s?([\p{L}°%€µΩ][\p{L}°%€µΩ/²³]*)(?!\s\p{L})/u.exec(po)?.[1] || /^\s?((?!s\s)[\p{L}°%€µΩ][\p{L}°%€µΩ/²³]*)/u.exec(po)?.[1];
      if (enota && parseUnit(enota)) return x;
    }
    return x.replace(/\d/g, "¤");
  });
}
