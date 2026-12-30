// Angleška naloga slovenskega generatorja. Isti generator z istim semenom teče dvakrat: slovensko (števila, pravi odgovor,
// preverjanje) in v prevedeni različici (?l=en, server/prevodi/moduli.js), iz katere vzamemo samo prikazano besedilo.
// Če se različici razlikujeta v številih ali številu možnosti, dobi učenec slovensko nalogo: napačna naloga bi bila slabša.
import path from "node:path";
import { KOREN, uvoziEn } from "../prevodi/moduli.js";
import { prevajalec } from "../../public/prevod-kode.js";

let en = null; // prevedena različica server/practice/index.js
let nalaganje = null;
const { t: besedaEn } = prevajalec();
/** Naloži prevedene generatorje (enkrat; ob zagonu v ozadju, sicer ob prvi angleški nalogi). */
export function naloziAngleske() {
  return (nalaganje ||= uvoziEn(path.join(KOREN, "server", "practice", "index.js")).then(
    (m) => (en = m),
    (e) => {
      console.error("Angleški generatorji nalog se niso naložili (naloge ostanejo slovenske):", e?.message || e);
      return null;
    },
  ));
}
// Prevedena različica tega modula (del grafa index.js?l=en) se ne sme nalagati znova.
const PREVEDEN = /[?&]l=en/.test(import.meta.url);

const FORMULA = /(\$\$[\s\S]+?\$\$|\$[^$\n]+\$)/;
// Decimalna vejica v piko: {,} povsod; »1,5« v besedilu in v formuli, razen parov »(1,2)« in indeksov »_{1,2}«.
const vFormuli = (s) =>
  s.replace(/(\d)\{,\}(?=\d)/g, "$1.").replace(/(^|[^\d,])(\d+),(\d+)(?![\d,])/g, (vse, pred, a, b, i, cel) => {
    const zadaj = cel.slice(0, i + pred.length), naprej = cel.slice(i + vse.length);
    return /(?:[([|]|\\\{|_\{)\s*$/.test(zadaj) && /^\s*(?:[)\]}|]|\\\})/.test(naprej) ? vse : `${pred}${a}.${b}`;
  });
// V besedilu tudi ne pri mestnih številih v imenih spojin (2,3-dimetilbutan).
const vBesedilu = (s) => s.replaceAll("{,}", ".").replace(/(^|[^\d,])(\d+),(\d+)(?![\d,]|-[a-zA-Z(])/g, "$1$2.$3");
export const angleskaStevila = (s) => (/\d(?:,|\{,\})\d/.test(s) ? s.split(FORMULA).map((x, i) => (i % 2 ? vFormuli(x) : vBesedilu(x))).join("") : s);
const samaFormula = (s) => (/\\[a-zA-Z]|[_^]\{/.test(s) && !s.includes("$") ? vFormuli(s) : angleskaStevila(s));
const besedilo = (x) => (typeof x === "string" ? samaFormula(besedaEn(x)) : Array.isArray(x) ? x.map(besedilo) : x);

const enak = (a, b) => JSON.stringify(a) === JSON.stringify(b);
const STEVILA = ["type", "index", "value", "tolerance", "num", "den", "decimals", "form", "alsoAccept", "values"];

export function angleska(sl, args) {
  if (!sl || sl.textLang || PREVEDEN) return sl;
  if (!en) {
    naloziAngleske();
    return sl;
  }
  let t;
  try {
    const r = en.surovaNaloga(...args);
    if (!r || r.dvojezicna) return sl; // izpitni generatorji so angleški že v izvirniku
    t = r.naloga;
  } catch (e) {
    console.error(`Angleška naloga ${sl.generator}: ${e?.message || e}`);
    return sl;
  }
  const a = sl.answer, b = t.answer;
  const moznosti = a.options ? b.options?.map(besedilo) : undefined;
  if (t.generator !== sl.generator || STEVILA.some((k) => !enak(a[k], b[k])) || (a.options && (moznosti?.length !== a.options.length || new Set(moznosti).size !== new Set(a.options).size))) {
    console.error(`Angleška naloga ${sl.generator} (raven ${args[1]}, seme ${args[2]}) se ne ujema s slovensko.`);
    return sl;
  }
  const enota = a.unit ? besedaEn(b.unit) : undefined;
  return {
    ...sl,
    text: besedilo(t.text),
    hint: besedilo(t.hint),
    solution: besedilo(t.solution),
    ...(sl.inputHint ? { inputHint: besedilo(t.inputHint) } : {}),
    ...(sl.formula ? { formula: besedilo(t.formula) } : {}),
    ...(sl.data ? { data: { ...sl.data, ...(t.data?.given ? { given: besedilo(t.data.given) } : {}), ...(t.data?.find ? { find: besedilo(t.data.find) } : {}) } } : {}),
    textLang: "en",
    lang: "en", // decimalna pika v možnostih (choice.js)
    izvirnik: { text: sl.text, find: sl.data?.find }, // preverjanje odgovora bere slovensko besedilo (zaPreverjanje)
    answer: {
      ...a,
      ...(moznosti ? { options: moznosti } : {}),
      ...(a.why ? { why: besedilo(b.why) } : {}),
      ...(a.mistakes ? { mistakes: a.mistakes.map((m, i) => (m ? { ...m, why: besedilo(b.mistakes?.[i]?.why ?? m.why) } : m)) } : {}),
      ...(enota && enota !== a.unit ? { unit: enota, unitAlternatives: [...(a.unitAlternatives || []), a.unit, ...(b.unitAlternatives || []).map(besedaEn)] } : {}),
    },
  };
}

/** Besedilo in iskano za checkAnswer: pravila o odstotkih, enotah in pretvorbah so napisana za slovensko besedilo. */
export const zaPreverjanje = (naloga) => ({ text: naloga?.izvirnik?.text ?? naloga?.text, find: naloga?.izvirnik ? naloga.izvirnik.find : naloga?.data?.find });
