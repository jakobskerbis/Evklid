// Angleška naloga slovenskega generatorja. Isti generator z istim semenom teče dvakrat: slovensko (števila, pravi odgovor,
// preverjanje) in v prevedeni različici (?l=en, server/prevodi/moduli.js), iz katere vzamemo samo prikazano besedilo.
// Če se različici razlikujeta v številih ali številu možnosti, dobi učenec slovensko nalogo: napačna naloga bi bila slabša.
import fs from "node:fs";
import path from "node:path";
import { KOREN, uvoziEn } from "../prevodi/moduli.js";
import { neprevedene, prevajalec } from "../../public/prevod-kode.js";
import { besedeFormule } from "../vsebina/besede-formul.js";
import { imenaSpojin } from "../prevodi/imena-spojin.js";
import { steviloEn } from "../prevodi/stevilo-en.js";

let en = null; // prevedena različica server/practice/index.js
let nalaganje = null;
// Kratke besede, ki jih generator vstavi v stavek (»mu«, »navzgor«, »natrijevega klorida«): orodje za prevajalce jih izpusti, ker so
// lahko tudi oznake v kodi. Prevedejo se šele ob izpisu. Kaj še manjka: node scripts/prevodi/mesane-naloge.mjs
const SLOVARJI = path.join(KOREN, "server", "prevodi", "en");
const beriSlovar = (f) => JSON.parse(fs.readFileSync(path.join(SLOVARJI, f), "utf8"));
const { t: besedaEn } = prevajalec(beriSlovar("besede.json"), "", true);
// Beseda brez prevoda šteje za slovensko, če je ni v nobenem prevodu (»number« in »cm« sta v kodi, a nista slovenski).
function izlociAngleske() {
  const mapa = path.join("koda", "server", "practice", "generators");
  const nabora = ["nar-data.js.json", "bio-data.js.json"].map((x) => path.join("koda", "public", "sim", x)); // besedila razvrščanja
  const deli = new Map(), angleske = new Set();
  for (const f of ["besede.json", ...nabora, ...fs.readdirSync(path.join(SLOVARJI, mapa)).map((x) => path.join(mapa, x))])
    for (const [k, v] of Object.entries(beriSlovar(f))) {
      if (typeof v !== "string") continue;
      for (const b of v.match(/\p{L}+/gu) || []) angleske.add(b.toLowerCase());
      // Tudi beseda s prevodom je v angleški nalogi slovenska (»keton → sekundarni alkohol« iz dela, ki se ni prevedel).
      for (const b of k.replace(/\$[^$]*\$|\\[a-zA-Z]+(?:\{[^{}]*\})?|[\w.]*[\\/_-][\w./-]*/g, " ").match(/(?<!\p{L})\p{Ll}{3,}(?!\p{L})/gu) || []) neprevedene.add(b);
      if (k.length > 7 && /\p{L}\s+\S*\p{L}/u.test(k) && !/[⟨\n]/.test(k) && !deli.has(k.trim())) deli.set(k.trim(), v.trim());
    }
  DELI = [...deli].sort((a, b) => b[0].length - a[0].length);
  for (const b of [...angleske, ...ENOTE, ...ENAKO]) neprevedene.delete(b);
}
const ENOTE = "min mol mmol kmol rad bar atm cm mm dm km nm pm kg mg ml dl cl kn kj cal kcal ppm eur ct sr lm lx pi sin cos tan cot log ln lim max en de na ns ps fs µs µm µl µmol mv mw hz ev dpt ws mj dag".split(" ");
// Latinska imena vrst in predpone alkanov (»hept- means 7«) so v obeh jezikih enake.
// »xyi« in »uu« sta produkta v formuli brez $ ((x + yi)^2, (u^2)').
const ENAKO = "tetani cerevisiae coli sapiens erectus prop but pent hept non tetra xe sc riboflavin retinol xyi uu".split(" ");
// Beseda z dvema pomenoma: v kemiji in fiziki je bor element, v naravoslovju in biologiji drevo (besede.json: Bor = Pine).
const DVOUMNE = { KEM: { bor: "boron", Bor: "Boron" }, FIZ: { bor: "boron", Bor: "Boron" }, NAR: { bor: "pine" }, BIO: { bor: "pine" } };
const DA_NE = { Da: "Yes", Ne: "No", da: "yes", ne: "no" };
// Beseda pred oznako, ki jo generator vstavi z .replace(…): \\bar{t} → »povprečje t«.
const VSTAVLJENE = [[/(?<!\p{L})povprečje (?=\p{L}(?!\p{L}))/gu, "the mean of "]];
// Vrstica, sestavljena iz delov, ki jih koda še preizkuša (»${ime} ${je ? "je esencialna …" : "ni …"}.«), ostane ob izpisu slovenska, čeprav so
// deli v slovarju: zamenjamo najdaljši znani del, nato še besedilo pred njim in za njim.
let DELI = [];
const zacetnica = (s, v) => (/^\p{Lu}/u.test(s) ? v[0].toUpperCase() + v.slice(1) : v);
const rob = (s, i) => !/\p{L}/u.test(s[i] || "");
function poDelih(s) {
  const mala = s.toLowerCase();
  for (const [k, v] of DELI) {
    const i = k.length > s.length ? -1 : mala.indexOf(k.toLowerCase());
    if (i < 0 || s.slice(i + 1, i + k.length) !== k.slice(1) || !rob(s, i - 1) || !rob(s, i + k.length)) continue;
    const a = s.slice(0, i), b = s.slice(i + k.length);
    return (a && poDelih(a)) + zacetnica(s.slice(i, i + k.length), v) + (b && poDelih(b));
  }
  return besedaEn(s);
}
const sestavljene = (s) => (jeSlovensko(s) ? s.split("\n").map((x) => (jeSlovensko(x) ? poDelih(x) : x)).join("\n") : s);
/** Naloži prevedene generatorje (enkrat; pred prvo zahtevo angleškega učenca, server/practice/naloge-en-leno.js). */
export function naloziAngleske() {
  return (nalaganje ||= uvoziEn(path.join(KOREN, "server", "practice", "index.js")).then(
    (m) => (izlociAngleske(), (en = m)),
    (e) => {
      console.error("Angleški generatorji nalog se niso naložili (naloge ostanejo slovenske):", e?.message || e);
      return null;
    },
  ));
}
export const angleskeNalozene = () => en !== null;
// Prevedena različica tega modula (del grafa index.js?l=en) se ne sme nalagati znova.
const PREVEDEN = /[?&]l=en/.test(import.meta.url);

const FORMULA = /(\$\$[\s\S]+?\$\$|\$[^$\n]+\$)/;
// Decimalna vejica v piko: {,} povsod; »1,5« v besedilu in v formuli, razen parov »(1,2)« in indeksov »_{1,2}«.
const vFormuli = (s) =>
  s.replace(/(\d)\{,\}(?=\d|\\overline)/g, "$1.").replace(/(^|[^\d,])(\d+),(\d+)(?![\d,])/g, (vse, pred, a, b, i, cel) => {
    const zadaj = cel.slice(0, i + pred.length), naprej = cel.slice(i + vse.length);
    return /(?:[([|]|\\\{|_\{)\s*$/.test(zadaj) && /^\s*(?:[)\]}|]|\\\})/.test(naprej) ? vse : `${pred}${a}.${b}`;
  });
// V besedilu tudi ne pri mestnih številih v imenih spojin (2,3-dimetilbutan).
const vBesedilu = (s) => s.replaceAll("{,}", ".").replace(/(^|[^\d,])(\d+),(\d+)(?![\d,]|-[a-zA-Z(])/g, "$1$2.$3");
export const angleskaStevila = (s) => (/\d(?:,\d|\{,\})/.test(s) ? s.split(FORMULA).map((x, i) => (i % 2 ? vFormuli(x) : vBesedilu(x))).join("") : s);
const samaFormula = (s) => (/\\[a-zA-Z]|[_^]\{/.test(s) && !s.includes("$") ? vFormuli(s) : angleskaStevila(s));
// \\text{celota} in indeksi (k_{tr} → k_{fr}) kot v lekcijah.
const vFormulah = (s) =>
  s.includes("\\") || s.includes("_") ? besedeFormule(s.replace(/\\text\{([^{}]+)\}/g, (vse, b) => (besedaEn(b) === b ? vse : `\\text{${besedaEn(b)}}`))) : s;
// Podvojena beseda (»the the second«) in nedoločni člen pred vstavljeno besedo: v slovarju »This is a(n) ⟨1⟩.« → »a rectangle«, »an acute angle«.
const clen = (s) =>
  /\b[Aa]\(n\) |saccharide|\b(the|double) \1\b/.test(s)
    ? s.replace(/\b(the|double) \1\b/g, "$1").replace(/\b([Aa])\(n\) (?=(\S*))/g, (_, a, b) => (/^\W*(?:[aeio]|un(?!i)|8|11(?!\d)|18(?!\d))/i.test(b) ? `${a}n ` : `${a} `)).replace(/\bis (?=(?:mono|di|poly)saccharide\b)/g, "is a ")
    : s;
// »A pravilna, B nepravilna« (vrstica pravilnostne tabele): v angleščini z glagolom.
const izjave = (s) => (/\b[A-C] (?:true|false)\b/.test(s) ? s.replace(/(?<!\b(?:is|are) )\b([A-C]) (true|false)\b/gi, (z, a, b) => (/[A-C]/.test(a) ? `${a} is ${b}` : z)) : s);
// Števila z besedami po britansko: »eight hundred and three thousand and five«.
const STEVNIK = "(?:one|two|three|four|five|six|seven|eight|nine|ten|eleven|twelve|\\w+teen|(?:twen|thir|for|fif|six|seven|eigh|nine)ty(?:-\\w+)?)\\b";
const STO = new RegExp(`\\bhundred (?=${STEVNIK})|\\b(?:thousand|million) (?=${STEVNIK}(?!-| (?:hundred|thousand)))`, "g");
const stevniki = (s) => (/\bhundred|thousand|million/.test(s) ? s.replace(STO, "$&and ") : s);
const vstavljene = (s) => VSTAVLJENE.reduce((x, [re, v]) => x.replace(re, v), s);
const besedilo = (x) => (typeof x === "string" ? samaFormula(imenaSpojin(vFormulah(stevniki(izjave(steviloEn(clen(sestavljene(vstavljene(besedaEn(x)))))))))) : Array.isArray(x) ? x.map(besedilo) : x);

// Besedilo, ki je (deloma) še slovensko, ker predloga nima prevoda: ostane v celoti slovensko, ne mešano (»Kolikšna je her hitrost«).
const SLOVENSKO = /(?<!\p{L})(?:je|ki|če|[Kk]aj|[Kk]ako|[Aa]li|iz|se|smo|sta|nista|ima|imata|pri|največ|[Pp]retvori|[Kk]olik\p{Ll}*|[Kk]ater\p{Ll}*|[Ii]zračunaj|[Dd]oloči|[Zz]apiši|[Rr]eši|[Uu]redi|[Pp]oenostavi|[Rr]azstavi|[Dd]opolni|[Uu]porabi|[Pp]okaži)(?!\p{L}|\s*[=(<>])|(?<!\p{L})\p{Ll}*[čšž]\p{Ll}*(?!\p{L})/u;
const Z_VELIKO = /(?<!\p{L})\p{Lu}\p{Ll}*[čšž]\p{Ll}*|(?<!\p{L})[ČŠŽ]\p{Ll}+/gu;
const IMENA = /^(?:Žan|Žana|Žiga|Špela|Saša|Maša|Nuša|Neža|Anže|Matjaž|Tomaž|Urška|Tjaša|Blaž|Aljaž|Luša|Jošt|Miloš|Uroš|Jaša|Anuška|Vračar|Domžale|Koršič|Hočevar|Bračič|Kočevje|Škofja|Šmarna|Škocjan|Žalec|Šentjur|Črnomelj|Štajerska|Pohorje|Bukovniško|Mošancelj|Kovač|Krško|Študent|Šport)$/;
/** Prva slovenska beseda v besedilu zunaj formul (za orodje mesane-naloge.mjs), sicer null. */
export const slovenskaBeseda = (s) => {
  const b = String(s).split(FORMULA).filter((_, i) => i % 2 === 0).join(" ").replace(/\\[a-zA-Z]+/g, " ").replace(/\|iz\|/g, " "); // \neg ni beseda; |iz| je absolutna vrednost
  const x = neprevedene.size ? (b.match(/(?<!\p{L})\p{Ll}{2,}(?!\p{L})/gu) || []).concat(/^\p{L}\p{Ll}+/u.exec(b)?.[0].toLowerCase() ?? []).find((x) => neprevedene.has(x)) : null;
  return x ?? SLOVENSKO.exec(b)?.[0] ?? (b.match(Z_VELIKO) || []).find((x) => !IMENA.test(x)) ?? null;
};
export const jeSlovensko = (s) => slovenskaBeseda(s) !== null;
// Čista formula (brez $): slovenske so lahko samo besede v \text{…} in indeksih; »iz« v |iz| je produkt.
const vidnoBesedilo = (s) => (/\\[a-zA-Z]|[_^]\{/.test(s) && !s.includes("$") ? [...s.matchAll(/\\(?:text|mathrm)\{([^{}]*)\}/g)].map((m) => m[1]).join(" ; ") : s);
const slovensko = (x) => (Array.isArray(x) ? x.some(slovensko) : typeof x === "string" && jeSlovensko(vidnoBesedilo(x)));
const poVrsticah = (en, sl, zakaj) => {
  if (Array.isArray(en)) return en.map((x, i) => poVrsticah(x, sl?.[i], zakaj));
  if (typeof en !== "string" || typeof sl !== "string" || !jeSlovensko(en)) return en;
  const a = en.split("\n"), b = sl.split("\n");
  if (zakaj) for (const x of a) if (jeSlovensko(x)) zakaj(slovenskaBeseda(x), x, true);
  return a.length === b.length ? a.map((x, i) => (jeSlovensko(x) ? samaFormula(b[i]) : x)).join("\n") : samaFormula(sl);
};

const enak = (a, b) => JSON.stringify(a) === JSON.stringify(b);
const STEVILA = ["type", "index", "value", "tolerance", "num", "den", "decimals", "form", "alsoAccept", "values"];

/** zakaj(beseda, besedilo, vNamigu): orodju pove, zakaj je naloga (ali vrstica namiga oziroma rešitve) ostala slovenska. */
export function angleska(sl, args, zakaj = null) {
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
  const dvoumne = DVOUMNE[sl.topicId?.slice(0, 3)] || {};
  const daNe = b.options?.includes("Da") || b.options?.includes("da") ? DA_NE : {}; // sicer je »Ne« neon
  const moznosti = a.options ? b.options?.map((x) => dvoumne[x] ?? daNe[x] ?? besedilo(x)) : undefined;
  if (t.generator !== sl.generator || STEVILA.some((k) => !enak(a[k], b[k])) || (a.options && (moznosti?.length !== a.options.length || new Set(moznosti).size !== new Set(a.options).size))) {
    console.error(`Angleška naloga ${sl.generator} (raven ${args[1]}, seme ${args[2]}) se ne ujema s slovensko.`);
    return sl;
  }
  const text = besedilo(t.text);
  const ostalo = [text, ...(moznosti || [])].find((x) => typeof x === "string" && jeSlovensko(x));
  if (ostalo !== undefined) {
    zakaj?.(slovenskaBeseda(ostalo), ostalo);
    return sl;
  }
  const enota = a.unit ? besedaEn(b.unit) : undefined;
  const nova = {
    ...sl,
    text,
    hint: poVrsticah(besedilo(t.hint), sl.hint, zakaj),
    solution: poVrsticah(besedilo(t.solution), sl.solution, zakaj),
    ...(sl.inputHint ? { inputHint: besedilo(t.inputHint) } : {}),
    ...(sl.formula ? { formula: besedilo(t.formula) } : {}),
    ...(sl.data ? { data: { ...sl.data, ...(t.data?.given ? { given: besedilo(t.data.given) } : {}), ...(t.data?.find ? { find: besedilo(t.data.find) } : {}) } } : {}),
    textLang: "en",
    lang: "en", // decimalna pika v možnostih (choice.js)
    izvirnik: { text: sl.text, find: sl.data?.find }, // preverjanje odgovora bere slovensko besedilo (zaPreverjanje)
    answer: {
      ...a,
      ...(a.type === "number" || a.type === "fraction" ? { dot: true } : {}), // decimalna pika (check.js); »1,234«: public/enote-izbira.js preveriOdgovor
      ...(moznosti ? { options: moznosti } : {}),
      ...(a.why ? { why: poVrsticah(besedilo(b.why), a.why, zakaj) } : {}),
      ...(a.mistakes ? { mistakes: a.mistakes.map((m, i) => (m ? { ...m, why: poVrsticah(besedilo(b.mistakes?.[i]?.why ?? m.why), m.why, zakaj) } : m)) } : {}),
      ...(enota && enota !== a.unit ? { unit: enota, unitAlternatives: [...(a.unitAlternatives || []), a.unit, ...(b.unitAlternatives || []).map(besedaEn)] } : {}),
    },
  };
  // Ena slovenska vrstica kjer koli (namig, rešitev, razlaga napake) → cela slovenska naloga: naloga ni nikoli mešana.
  const { why, options, mistakes, unit } = nova.answer;
  const ostanek = [text, nova.hint, nova.solution, nova.inputHint, nova.formula, nova.data?.given, nova.data?.find, why, options, mistakes?.map((m) => m?.why), unit].flat().find(slovensko);
  if (ostanek === undefined) return nova;
  zakaj?.(slovenskaBeseda(vidnoBesedilo(ostanek)), ostanek);
  return sl;
}

/** Besedilo in iskano za checkAnswer: pravila o odstotkih, enotah in pretvorbah so napisana za slovensko besedilo. */
export const zaPreverjanje = (naloga) => ({ text: naloga?.izvirnik?.text ?? naloga?.text, find: naloga?.izvirnik ? naloga.izvirnik.find : naloga?.data?.find });
