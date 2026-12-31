// Angleška naloga slovenskega generatorja. Isti generator z istim semenom teče dvakrat: slovensko (števila, pravi odgovor,
// preverjanje) in v prevedeni različici (?l=en, server/prevodi/moduli.js), iz katere vzamemo samo prikazano besedilo.
// Če se različici razlikujeta v številih ali številu možnosti, dobi učenec slovensko nalogo: napačna naloga bi bila slabša.
import fs from "node:fs";
import path from "node:path";
import { KOREN, uvoziEn } from "../prevodi/moduli.js";
import { neprevedene, prevajalec } from "../../public/prevod-kode.js";
import { besedeFormule } from "../vsebina/besede-formul.js";

let en = null; // prevedena različica server/practice/index.js
let nalaganje = null;
// Kratke besede, ki jih generator vstavi v stavek (»mu«, »navzgor«, »natrijevega klorida«): orodje za prevajalce jih izpusti, ker so
// lahko tudi oznake v kodi. Prevedejo se šele ob izpisu. Kaj še manjka: node scripts/prevodi/mesane-naloge.mjs
const SLOVARJI = path.join(KOREN, "server", "prevodi", "en");
const beriSlovar = (f) => JSON.parse(fs.readFileSync(path.join(SLOVARJI, f), "utf8"));
const { t: besedaEn } = prevajalec(beriSlovar("besede.json"));
// Beseda brez prevoda šteje za slovensko, če je ni v nobenem prevodu (»number« in »cm« sta v kodi, a nista slovenski).
function izlociAngleske() {
  const mapa = path.join("koda", "server", "practice", "generators");
  for (const f of ["besede.json", ...fs.readdirSync(path.join(SLOVARJI, mapa)).map((x) => path.join(mapa, x))])
    for (const v of Object.values(beriSlovar(f))) if (typeof v === "string") for (const b of v.match(/\p{L}+/gu) || []) neprevedene.delete(b.toLowerCase());
  for (const b of ENOTE) neprevedene.delete(b);
}
const ENOTE = "min mol mmol kmol rad bar atm cm mm dm km nm pm kg mg ml dl cl kn kj cal kcal ppm eur ct sr lm lx pi sin cos tan cot log ln lim max en de na ns ps fs µs µm µl µmol mv mw hz ev dpt ws mj".split(" ");
/** Naloži prevedene generatorje (enkrat; ob zagonu v ozadju, sicer ob prvi angleški nalogi). */
export function naloziAngleske() {
  return (nalaganje ||= uvoziEn(path.join(KOREN, "server", "practice", "index.js")).then(
    (m) => (izlociAngleske(), (en = m)),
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
// \\text{celota} in indeksi (k_{tr} → k_{fr}) kot v lekcijah.
const vFormulah = (s) =>
  s.includes("\\") || s.includes("_") ? besedeFormule(s.replace(/\\text\{([^{}]+)\}/g, (vse, b) => (besedaEn(b) === b ? vse : `\\text{${besedaEn(b)}}`))) : s;
const besedilo = (x) => (typeof x === "string" ? samaFormula(vFormulah(besedaEn(x))) : Array.isArray(x) ? x.map(besedilo) : x);

// Besedilo, ki je (deloma) še slovensko, ker predloga nima prevoda: ostane v celoti slovensko, ne mešano (»Kolikšna je her hitrost«).
const SLOVENSKO = /(?<!\p{L})(?:je|ki|če|[Kk]aj|[Kk]ako|[Aa]li|iz|se|smo|sta|nista|ima|imata|pri|največ|[Pp]retvori|[Kk]olik\p{Ll}*|[Kk]ater\p{Ll}*|[Ii]zračunaj|[Dd]oloči|[Zz]apiši|[Rr]eši|[Uu]redi|[Pp]oenostavi|[Rr]azstavi|[Dd]opolni|[Uu]porabi|[Pp]okaži)(?!\p{L}|\s*[=(<>])|(?<!\p{L})\p{Ll}*[čšž]\p{Ll}*(?!\p{L})/u;
const Z_VELIKO = /(?<!\p{L})\p{Lu}\p{Ll}*[čšž]\p{Ll}*|(?<!\p{L})[ČŠŽ]\p{Ll}+/gu;
const IMENA = /^(?:Žan|Žana|Žiga|Špela|Saša|Maša|Nuša|Neža|Anže|Matjaž|Tomaž|Urška|Tjaša|Blaž|Aljaž|Luša|Jošt|Miloš|Uroš|Jaša|Anuška|Vračar|Domžale|Koršič|Hočevar|Bračič|Kočevje|Škofja|Šmarna|Škocjan|Žalec|Šentjur|Črnomelj|Štajerska|Pohorje|Bukovniško|Šport)$/;
export const jeSlovensko = (s) => {
  const b = String(s).split(FORMULA).filter((_, i) => i % 2 === 0).join(" ");
  if (neprevedene.size && (b.match(/(?<!\p{L})\p{Ll}{2,}(?!\p{L})/gu) || []).concat(/^\p{L}{2,}/u.exec(b)?.[0].toLowerCase() ?? []).some((x) => neprevedene.has(x))) return true;
  return SLOVENSKO.test(b) || (b.match(Z_VELIKO) || []).some((x) => !IMENA.test(x));
};
const poVrsticah = (en, sl) => {
  if (Array.isArray(en)) return en.map((x, i) => poVrsticah(x, sl?.[i]));
  if (typeof en !== "string" || typeof sl !== "string" || !jeSlovensko(en)) return en;
  const a = en.split("\n"), b = sl.split("\n");
  return a.length === b.length ? a.map((x, i) => (jeSlovensko(x) ? samaFormula(b[i]) : x)).join("\n") : samaFormula(sl);
};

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
  const text = besedilo(t.text);
  if (jeSlovensko(text) || moznosti?.some((x) => typeof x === "string" && jeSlovensko(x))) return sl;
  const enota = a.unit ? besedaEn(b.unit) : undefined;
  return {
    ...sl,
    text,
    hint: poVrsticah(besedilo(t.hint), sl.hint),
    solution: poVrsticah(besedilo(t.solution), sl.solution),
    ...(sl.inputHint ? { inputHint: besedilo(t.inputHint) } : {}),
    ...(sl.formula ? { formula: besedilo(t.formula) } : {}),
    ...(sl.data ? { data: { ...sl.data, ...(t.data?.given ? { given: besedilo(t.data.given) } : {}), ...(t.data?.find ? { find: besedilo(t.data.find) } : {}) } } : {}),
    textLang: "en",
    lang: "en", // decimalna pika v možnostih (choice.js)
    izvirnik: { text: sl.text, find: sl.data?.find }, // preverjanje odgovora bere slovensko besedilo (zaPreverjanje)
    answer: {
      ...a,
      ...(moznosti ? { options: moznosti } : {}),
      ...(a.why ? { why: poVrsticah(besedilo(b.why), a.why) } : {}),
      ...(a.mistakes ? { mistakes: a.mistakes.map((m, i) => (m ? { ...m, why: poVrsticah(besedilo(b.mistakes?.[i]?.why ?? m.why), m.why) } : m)) } : {}),
      ...(enota && enota !== a.unit ? { unit: enota, unitAlternatives: [...(a.unitAlternatives || []), a.unit, ...(b.unitAlternatives || []).map(besedaEn)] } : {}),
    },
  };
}

/** Besedilo in iskano za checkAnswer: pravila o odstotkih, enotah in pretvorbah so napisana za slovensko besedilo. */
export const zaPreverjanje = (naloga) => ({ text: naloga?.izvirnik?.text ?? naloga?.text, find: naloga?.izvirnik ? naloga.izvirnik.find : naloga?.data?.find });
