// Število in člen v angleški nalogi. Slovenščina ima za »atom« štiri oblike (atom, atoma, atomi, atomov), slovar pa za vsako eno samo
// besedo, zato generator sestavi »2 atom of carbon« ali »1 molecules«. Popravimo ob izpisu, da velja za vse generatorje in vsa semena.
// Samo samostalniki s seznama in samo cela števila: »$2$ atom of …«, »4 solution.«, ne pa »25 apple trees« ali »$x = 2$ solution«.
const EDNINA = "atom molecule electron ion bond solution hour minute second day week month year time".split(" ");
const OBLIKE = new Map(EDNINA.flatMap((e) => [[e, `${e}s`]]));
const MNOZINE = new Map([...OBLIKE].map(([e, m]) => [m, e]));
// Število stoji samo: ne »0.1«, »1/1«, »C-1«, ne za računskim znakom (»n − 1 bonds«) in ne kot oznaka (»Method 2 solution«).
const PRED = String.raw`(?<=^|[\s(“])(?<![−–+=·×/*-]\s)(?<!\b(?:[Gg]roup|[Pp]eriod|[Tt]ype|[Mm]ethod|[Aa]tom|[Ss]tep)\s)`;
const KONEC = String.raw`(?= of |[.,;:?!)]|\n|$)`;
const VEC = new RegExp(`${PRED}(\\$(?:[2-9]|[1-9]\\d+)\\$|[2-9]|[1-9]\\d+) (${EDNINA.join("|")})${KONEC}`, "g");
// »each one bonds with«, »atom 1 bonds«, »1 times 5«: bonds in times sta lahko glagol oziroma množenje, zato ob njiju samo številka in konec dela stavka.
const brez = (...x) => [...MNOZINE.keys()].filter((m) => !x.includes(m)).join("|");
const ENA = new RegExp(`${PRED}(?:(\\$1\\$|1|[Oo]ne) (${brez("bonds", "times")})(?![\\p{L}-])|(\\$1\\$|1) (bonds|times)${KONEC})`, "gu");

export const steviloEn = (s) =>
  s
    .replace(/\bexactly (?:\$1\$|1) times(?![\p{L}-])/gu, "exactly once")
    .replace(VEC, (_, n, e) => `${n} ${OBLIKE.get(e)}`)
    .replace(ENA, (_, n, m, n2, m2) => `${n ?? n2} ${MNOZINE.get(m ?? m2)}`)
    .replace(/\b([Tt]here) are (\$1\$|1)(?= (?:of them|solution|atom|molecule|electron|ion|bond)\b)/g, "$1 is $2")
    .replace(/\ba (an? (?=\p{L}{3,}))/gu, "$1") // »So it is a a radical«: člen je v predlogi in v besedi
    .replace(/\ba (?=neither\b)/g, "");
