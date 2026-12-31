// Slovenske besede sredi angleške naloge, ki jih prevod celega niza ne ujame, ker jih koda zlepi (»radija-226«, »osemkotnika«)
// ali so v vrstici s samimi formulami (»1 l = 1000 cm³, ne 100 cm³«). Uporablja jih server/practice/naloga-en.js tik pred izpisom.
// Kaj še manjka: node scripts/prevodi/mesane-naloge.mjs; naloga z neprevedeno besedo se pokaže v celoti slovensko.
const pari = (s) => s.trim().split(/\s*;\s*/).map((x) => x.split("=").map((y) => y.trim()));
const zacetnica = (vzor, s) => (/^\p{Lu}/u.test(vzor) ? s[0].toUpperCase() + s.slice(1) : s);

// Cele besede (velika začetnica ostane).
const BESEDE = new Map(pari(`
  americija=americium; cezija=caesium; dušika=nitrogen; fosforja=phosphorus; helija=helium; joda=iodine; kisika=oxygen; kobalta=cobalt; litija=lithium;
  ogljika=carbon; plutonija=plutonium; polonija=polonium; radija=radium; radona=radon; stroncija=strontium; tehnecija=technetium; torija=thorium;
  baker=copper; berilij=beryllium; rubidij=rubidium; srebro=silver; zlato=gold; cezij=caesium; stroncij=strontium; barij=barium; kobalt=cobalt; nikelj=nickel;
  cistein=cysteine; histidin=histidine; etanal=ethanal; etanol=ethanol; metanol=methanol; segrevanje=heating; akva=aqua; heksa=hexa;
  urana=uranium; vodika=hydrogen; železa=iron; hemoglobinu=haemoglobin; fosfor=phosphorus; kalcij=calcium; železo=iron;
  trikotnika=triangle; štirikotnika=quadrilateral; petkotnika=pentagon; šestkotnika=hexagon; sedemkotnika=heptagon; osemkotnika=octagon;
  devetkotnika=nonagon; desetkotnika=decagon; dvanajstkotnika=dodecagon; petnajstkotnika=pentadecagon; dvajsetkotnika=icosagon;
  buten=butene; butin=butyne; penten=pentene; pentin=pentyne; heksen=hexene; heksin=hexyne; heksan=hexane; metilpropan=methylpropane;
  dimetilbutan=dimethylbutane; metoksipropan=methoxypropane; metoksibutan=methoxybutane; metoksietan=methoxyethane; butanon=butanone; propanon=propanone;
  cikloheksanol=cyclohexanol; kloro=chloro; halogeno=halo; keton=ketone; aldehid=aldehyde; alkohol=alcohol; primarni=primary; sekundarni=secondary;
  sekundarne=secondary; terciarni=tertiary; amid=amide; elektronov=electrons; linolenska=linolenic; temperatura=temperature; granit=granite; kis=vinegar;
  zrak=air; greben=crest; dolina=trough; vzhodu=east; zahodu=west; severu=north; jugu=south; rob=edge; DNK=DNA; ITM=BMI; DDV=VAT; KSK=ASA; SKS=SAS; SsK=SSA`));
const CELE = new RegExp(`(?<![\\p{L}\\\\])(?:${[...BESEDE.keys()].sort((a, b) => b.length - a.length).join("|")})(?!\\p{L})`, "giu");
const VELIKE = /^(?:DNK|ITM|DDV|KSK|SKS|SsK)$/; // kratice samo v tem zapisu (»SKs« in imena točk ostanejo)

const PRAVILA = [
  [/(?<![\p{L}\\])([DL])-alanin(?!\p{L})/gu, "$1-alanine"],
  [/(?<!\p{L})(\d+)-kotnika?(?!\p{L})/gu, "$1-gon"],
  [/(\d)-krat(?!\p{L})/gu, "$1 times"],
  [/(?<!\p{L})okt(?=-\d)/gu, "oct"],
  [/(-\d)-en(?!\p{L})/gu, "$1-ene"],
  [/(-\d)-in(?!\p{L})/gu, "$1-yne"],
  [/(-\d)-on(?!\p{L})/gu, "$1-one"],
  [/(-\d-ol)a(?!\p{L})/gu, "$1"],
  [/Beljakovine gradijo L-aminokisline/g, "Proteins are built from L-amino acids"],
  [/ per en (?=\p{Ll})/gu, " per "],
  [/T-oblika/g, "T-shape"],
  [/than tri times/g, "than three times"],
  [/(?<!\p{L})(1) od (?=\d)/gu, "$1 in "],
  [/(?<![\p{L}\\{$])ne(?![\p{L}}])/gu, "not"],
  [/(\$|^|[.\n] ?)Iz (?=\(\d'?\))/g, "$1From "],
  [/\bIz (?=\(\d'?\):)/g, "From "],
  [/(\$[^$\n]+\$) za (?=\$)/g, "$1 for "],
  [/(\\mathrm\{\w+\}\$) in (?=\$[-−+])/g, "$1 and "],
  [/\\text\{ in \}/g, "\\text{ and }"],
  [/\\text\{ od \}/g, "\\text{ of }"],
  [/\\text\{ za \}/g, "\\text{ for }"],
  [/\\text\{ le za \}/g, "\\text{ only for }"],
  [/\\text\{ v mm\}/g, "\\text{ in mm}"],
  [/\\text\{v\}/g, "\\text{in}"],
  [/\\text\{z DDV\}/g, "\\text{with VAT}"],
  [/\\text\{ lih: \}/g, "\\text{ odd: }"],
  [/\\text\{ sod: \}/g, "\\text{ even: }"],
  [/\\text\{zapis\}/g, "\\text{written form}"],
  [/\\text\{podatki\}/g, "\\text{data}"],
  [/\(os\)/g, "(axis)"],
  [/_\{ok\}/g, "_{eyepiece}"],
  [/P_\{ob\}/g, "P_{objective}"],
  [/([Fk])_tr(?!\p{L})/gu, "$1_fr"],
  [/ρ_tek(?!\p{L})/gu, "ρ_liq"],
  [/V_\{izt\}/g, "V_{out}"],
];

const NI_V_FORMULI = String.raw`(?![^$]*\$(?:[^$]*\$[^$]*\$)*[^$]*$)`; // sodo število $ do konca: beseda je zunaj formule
const KRATKE = [["To je", "This is"], ["to je", "this is"], ["Tu je", "Here"], ["Tu pa", "Here"], ["je", "is"], ["ni", "is not"], ["za", "for"], ["ur", "hours"], ["T je", "T is"], ["od", "from"]].map(([sl, en]) => [new RegExp(`(?<![\\p{L}\\\\{_|])${sl}(?![\\p{L}}|])${NI_V_FORMULI}`, "gu"), en]);
/** Kratke besede (»je«, »za«), ki same ne povedo, ali je vrstica slovenska: klicatelj preveri, da potem ni več slovenska. */
export const kratkeSlovenske = (s) => (/(?<!\p{L})(?:je|ni|za|ur|od|Tu)(?!\p{L})/u.test(s) ? KRATKE.reduce((t, [re, v]) => t.replace(re, v), s).replace(/(exactly \$(?!1\$)\d+\$) is /g, "$1 are ").replace(/ is (?=(?:transition|basic|alkaline?) )/g, (_, i, c) => (c.startsWith("alka", i + 4) ? " is an " : " is a ")) : s);

/** Angleško besedilo naloge s prevedenimi posameznimi besedami. */
export function besedeNaloge(s) {
  if (!/\p{L}/u.test(s)) return s;
  for (const [re, v] of PRAVILA) s = s.replace(re, v);
  return s.replace(CELE, (b) => {
    const natancno = BESEDE.get(b);
    if (natancno) return natancno;
    const en = VELIKE.test(b.toUpperCase()) || /^\p{Lu}{2}/u.test(b) ? undefined : BESEDE.get(b.toLowerCase());
    return en ? zacetnica(b, en) : b;
  });
}
