// Predlog s/z pred številom v slovenskih nalogah: »s 5 %«, »z 8 dijaki«, »z 0,5 A«. Generator ne ve vnaprej, katero
// število bo žreb izbral, zato predlog popravimo na koncu, enako za vse generatorje (server/practice/index.js).
import { sz } from "./generators/tek-util.js";

/** Predlog pred zapisanim številom (»0{,}5«, »12\,000«, »100 000«, »-3«), kot ga preberemo. */
export function predlogPred(stevilo) {
  if (/^[-−]/.test(stevilo)) return "z"; // minus
  if (stevilo.startsWith("+")) return "s"; // plus
  let n = Number(stevilo.split(/\{,\}|(?<!\\),/)[0].replace(/\D/g, ""));
  if (!Number.isFinite(n)) return "z"; // več kot 308 števk, česar nihče ne prebere
  if (n >= 1e6) {
    while (n >= 1000) n = Math.floor(n / 1000);
    if (n === 1) return "z"; // milijon, milijarda, bilijon
  }
  return sz(n);
}

// Formula ($…$, $$…$$) je en kos, da »s« ali »z« v njej (sekunde, spremenljivka) ostane, kot je.
const FORMULA = /(\$\$[\s\S]+?\$\$|\$[^$\n]+\$)/;
const STEVILO = String.raw`\d+(?:(?:\\,|[  .])\d{3}(?!\d))*(?:(?:\{,\}|,)\d+)?`;
const V_BESEDILU = new RegExp(String.raw`^([-−+]?${STEVILO})(\. (?=\p{Ll}))?`, "u");
// Na začetku formule: število, ulomek ali binomski simbol s številom, urejena trojica »(4, 2, 4)« ali koren.
const V_FORMULI = new RegExp(String.raw`^\$+\s*(?:\((?=[^()]*[,;][^()]*\)))?([-−+]?)(?:\\[dt]?(?:frac|binom)\{)?(${STEVILO})`);
const KOREN = /^\$+\s*\\sqrt/;
// Velika črka je predlog samo na začetku povedi (»element Z 14« ni).
const PREDLOG = /(^|[\s(»„])([szSZ])[  ]$/;
const SAMO_STEVILO = /^\$+[\s\d{},.]*\$+$/;

function predlogKosa(kos) {
  if (KOREN.test(kos)) return "s";
  const f = V_FORMULI.exec(kos);
  if (f) return predlogPred(f[1] + f[2]);
  const b = V_BESEDILU.exec(kos);
  if (!b) return null;
  return b[2] && b[1] === "1" ? "s" : predlogPred(b[1]); // »s 1. januarjem« (prvim)
}

/** Popravi s/z pred števili v besedilu; vse drugo ostane nespremenjeno. */
export function popraviPredlog(besedilo) {
  if (typeof besedilo !== "string" || !/(?:^|[\s(»„])[szSZ][  ][$\d+−-]/.test(besedilo)) return besedilo;
  // Kosi: navadno besedilo in formule; navadno besedilo še pred vsakim »s 5«.
  const kosi = besedilo.split(FORMULA).flatMap((k, i) => (i % 2 ? [k] : k.split(/(?<=(?:^|[\s(»„])[szSZ][  ])(?=[-−+]?\d)/)));
  for (let i = 1; i < kosi.length; i++) {
    const p = PREDLOG.exec(kosi[i - 1]);
    const prav = p && predlogKosa(kosi[i]);
    if (!prav || p[2].toLowerCase() === prav) continue;
    const prej = kosi[i - 1].slice(0, -2);
    // »3 s 8 m« in »$3$ s 8 m« so sekunde; po formuli z enoto ali črko (»$x$ s 8«) je predlog
    if (p[2] === "s" && (/\d\s*$/.test(prej) || (!prej.trim() && SAMO_STEVILO.test(kosi[i - 2] || "")))) continue;
    const velika = p[2] === p[2].toUpperCase();
    if (velika && !/(^|[.!?\n»„]\s*)$/.test(kosi.slice(0, i - 1).join("") + prej)) continue;
    kosi[i - 1] = prej + (velika ? prav.toUpperCase() : prav) + kosi[i - 1].slice(-1);
  }
  return kosi.join("");
}
