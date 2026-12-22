// Predlog s/z pred številom v slovenskih nalogah: »s 5 %«, »z 8 dijaki«, »z 0,5 A«. Generator ne ve vnaprej, katero
// število bo žreb izbral, zato predlog popravimo na koncu, enako za vse generatorje (server/practice/index.js).
import { sz } from "./generators/tek-util.js";

/** Predlog pred zapisanim številom (»0{,}5«, »12\,000«, »100 000«), kot ga preberemo. */
export function predlogPred(stevilo) {
  const n = Number(stevilo.split(/\{?,\}?(?!\d{3}(?!\d))/)[0].replace(/\D/g, ""));
  return n >= 1e6 && n < 2e6 ? "z" : sz(n); // milijon
}

// Formula ($…$, $$…$$) je en kos, da »s« ali »z« v njej (sekunde, spremenljivka) ostane, kot je.
const FORMULA = /(\$\$[\s\S]+?\$\$|\$[^$\n]+\$)/;
const ZACETEK_STEVILA = /^(\$\$?)?\s*(\d+(?:(?:\\,|[  .])\d{3}(?!\d))*(?:(?:\{,\}|,)\d+)?)/;
// »t = 3 s 5 m« so sekunde, »z = 5« spremenljivka; velika črka je predlog samo na začetku povedi (»Z 12« ni).
const PREDLOG = /(^|[\s(»„])([szSZ])[  ]$/;

/** Popravi s/z pred števili v besedilu; vse drugo ostane nespremenjeno. */
export function popraviPredlog(besedilo) {
  if (typeof besedilo !== "string" || !/[szSZ][  ]\$*\s*\d/.test(besedilo)) return besedilo;
  // Kosi: navadno besedilo in formule; navadno besedilo še pred vsakim »s 5«.
  const kosi = besedilo.split(FORMULA).flatMap((k, i) => (i % 2 ? [k] : k.split(/(?<=(?:^|[\s(»„])[szSZ][  ])(?=\d)/)));
  for (let i = 1; i < kosi.length; i++) {
    const p = PREDLOG.exec(kosi[i - 1]);
    const stevilo = p && ZACETEK_STEVILA.exec(kosi[i])?.[2];
    if (!stevilo) continue;
    const prej = kosi.slice(0, i - 1).join("") + kosi[i - 1].slice(0, -2);
    if (/[\d}$]\s*$/.test(prej)) continue; // enota (sekunde) za številom ali formulo
    const velika = p[2] === p[2].toUpperCase();
    if (velika && !/(^|[.!?:\n»„]\s*)$/.test(prej)) continue;
    const prav = predlogPred(stevilo);
    kosi[i - 1] = kosi[i - 1].slice(0, -2) + (velika ? prav.toUpperCase() : prav) + kosi[i - 1].slice(-1);
  }
  return kosi.join("");
}
