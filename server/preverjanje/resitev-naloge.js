// Končna rešitev učenčevega koraka proti nalogi »Reši …« (enačba ali neenačba z eno neznanko), »Poišči ničle polinoma
// p(x) = …« in »Določi definicijsko območje funkcije f(x) = √(…)« / »log(…)«. Zadnji zapis v koraku, ki je rešena oblika
// (»x = 3 ali x = -2«, »1 < x < 7«, »x ≥ 2«), primerjamo z nalogo z operacijo SymPy »korak«:
//   enakovredno → pravilno (le na splošno vprašanje inštruktorja in v končni obliki),
//   manjka rešitev ali del → nepopolno, druga množica ali tuja rešitev → napačno.
// j 10. 12. 2026: »Mislil sem 100% preverljivih korakov odgovorov«.
import { casCheck } from "../cas.js";
import { NOTE_TAG } from "../live-check.js";
import { WRONG_RULES, PARTIAL_RULES, RIGHT_RULES } from "../sodba-koraka.js";
import { texToText } from "../../public/scan/solvecore.js";
import { dvoumenZapis, dvoumnaPotenca, dvoumenKoren } from "./naloga.js";
import { TUTOR_NEVTRALNE, neizracunano, dvoumnoDeljenje } from "./sodba-oblika.js";

export const resitevNalogeOn = () => process.env.EVKLID_RESITEV_NALOGE !== "0";

const SUP = { "⁰": "0", "¹": "1", "²": "2", "³": "3", "⁴": "4", "⁵": "5", "⁶": "6", "⁷": "7", "⁸": "8", "⁹": "9" };
const SUB = { "₀": "0", "₁": "1", "₂": "2", "₃": "3" };
export function navaden(text) {
  const raw = String(text || "").replace(/\\pm(?![a-z])/g, "±").replace(/\\mp(?![a-z])/g, "∓");
  // le znani ukazi TeX; drugi (»\\lvert«, »\\bar«, »\\mathrm«, »\\Rightarrow«) lahko spremenijo pomen: brez sodbe
  if ([...raw.matchAll(/\\([a-zA-Z]+)/g)].some((m) => !/^(?:[dt]?frac|sqrt|cdot|le|ge|leq|geq|pi|left|right|ln|log)$/.test(m[1]))) return "";
  if (/\\(?:sqrt|[dt]?frac)(?!\s*[{[])|\\[dt]?frac\s*\{[^{}]*\}(?!\s*\{)|\\text|\\to|\\times|\\emptyset/.test(raw)) return "";
  return raw
    .replace(/\\([a-zA-Z]+)\s+(?=\{)/g, "\\$1")
    .replace(/\$\$([\s\S]+?)\$\$|\$([^$\n]+?)\$/g, (_, a, b) => ` ${texToText(a ?? b)} `)
    .replace(/(?<=[\w)])[⁰¹²³⁴⁵⁶⁷⁸⁹]+/g, (m) => `^${[...m].map((c) => SUP[c]).join("")}`)
    .replace(/(?<=[a-z])[₀₁₂₃]/g, (c) => SUB[c])
    .replace(/[   ]/g, " ")
    .replace(/[−–]/g, "-");
}

// učenec dvomi, zavrača, preverja ali navaja drug vir: brez sodbe
export const DVOM = /(?<!\p{L})(?:ni|ne|nisem|narobe|napačn\p{L}*|napak\p{L}*|zmot\p{L}*|ampak|vendar|toda|če|bi|morda|mogoče|recimo|denimo|predpostav\p{L}*|knjig\p{L}*|piše|pravi|učitelj\p{L}*|sošol\p{L}*|preizkus\p{L}*|preveri\p{L}*|kandidat\p{L}*|primer\p{L}*|pogoj\p{L}*|odpade|odpadeta|ustreza|velja|izloč\p{L}*|zavrž\p{L}*|približn\p{L}*|okrog|pribl)(?!\p{L})|≠|!=|\?|≈/iu;
const PODPRIMER = /faktor|oklepaj|(?<!\p{L})(?:prv|drug|tretj|četrt)\p{L}*|horner|razcep|možnost|substituc\p{L}*|uvedem\p{L}*|vstavi\p{L}*|(?<![a-zA-Z])[a-zA-Z]\s*\(\s*[-−]?\d/iu;
const NALOGA_V_KORAKU = /(?<!\p{L})(?:reši|izračunaj|poenostavi|naloga|sistem\p{L}*|poišči|določi)(?!\p{L})/iu;
// besede za končnim zapisom, ki ne spremenijo trditve (»…, obe sta rešitvi«, »… in to je edina rešitev«)
const REP = /^(?:to|je|sta|so|obe|oba|edina|edini|rešitev|rešitvi|rešitve|vse|torej|zato|končno)$/iu;
const UVOD = /^(?:(?:torej|zato|potem|nato|sledi|dobim\p{L}*|dobiš|dobil\p{L}*\s+sem|imam|vidim|in|ter|oziroma|oz\.?|tako|je|pa|končno|→|⇒|=>)\s+|(?:rešitev|rešitve|rešitvi|ničla|ničli|ničle|definicijsko\s+območje)\s+(?:je|sta|so)?\s*:?\s*)/iu;
const FUN = /(?:sqrt|ln|exp|log)/g;

// izraz (vrednost ali leva/desna stran) v zapis za SymPy; null, če ga ne znamo prebrati enoumno
function sympy(s, x) {
  // tisočice s presledkom (»1 000«, »2 500«): SymPy bi bral produkt
  let z = s.trim().replace(/(\d)\s(?=\d{3}(?!\d))/g, "$1").replace(/(\d),(\d)/g, "$1.$2").replace(/[·×]/g, "*").replace(/π/g, "pi").replace(/≤/g, "<=").replace(/≥/g, ">=");
  // »3 +- 1«, »(6 +- 2)/2«, »3 -+ 1« (± v izrazu; 43. pregled)
  if (/\+\s*\/?\s*[-−–]|[-−–]\s*\/?\s*\+/.test(z) || /\d,\s*\d|[;:∓!]|\d[.,]\(/.test(z) || dvoumenZapis(z) || dvoumnoDeljenje(z) || /\s\/\s*[-+*]?\s*\d+(?:[.,]\d+)?\s*$/.test(z)) return null;
  // |a| → Abs(a): le en par
  const bars = (z.match(/\|/g) || []).length;
  if (bars === 2) z = z.replace(/\|([^|]+)\|/, "Abs($1)");
  else if (bars) return null;
  z = z.replace(/√\s*\(/g, "sqrt(").replace(/√\s*(\d+(?:\.\d+)?|[a-z])/g, "sqrt($1)");
  if (/√/.test(z)) return null;
  // ln7, ln 7, log_2 8, log_2(x - 1), log(x) (desetiški)
  z = z.replace(/(?<![a-z])(ln|sqrt|exp)\s*(\d+(?:\.\d+)?|[a-z])(?![\w(])/g, "$1($2)");
  z = z.replace(/(?<![a-z])log_\{?(\d+)\}?\s*(\d+(?:\.\d+)?|[a-z])(?![\w(])/g, "log($2, $1)");
  for (let i = 0; i < 4; i++) {
    const m = /(?<![a-z])(log_\{?(\d+)\}?|log|lg)\s*\(/.exec(z);
    if (!m) break;
    let d = 0, j = m.index + m[0].length - 1;
    for (; j < z.length; j++) if (z[j] === "(") d++; else if (z[j] === ")" && --d === 0) break;
    if (j >= z.length) return null;
    const arg = z.slice(m.index + m[0].length, j);
    if (/,/.test(arg)) return null;
    z = `${z.slice(0, m.index)}LOG(${arg}, ${m[2] || 10})${z.slice(j + 1)}`;
  }
  if (/(?<![a-zA-Z])(?:log|lg)(?![a-zA-Z])/.test(z)) return null;
  z = z.replace(/LOG\(/g, "log(");
  const brez = z.replace(FUN, "").replace(/Abs|log|pi/g, "").replace(/(?<![a-z])e(?![a-z])/g, "");
  if (!/^[\da-z\s+\-*/^().,<>=]+$/.test(brez)) return null;
  const crke = new Set(brez.match(/[a-z]/g) || []);
  if ([...crke].some((c) => c !== x)) return null;
  return z.replace(/(?<![a-z])e\^/g, "E^").replace(/(?<![a-zA-Z])E\^/g, "exp(1)^");
}

// relacija naloge: { z, x } ali null
export function relacijaNaloge(naloga) {
  // »Reši enačbo 2x + 3 = 7 (2)«: točke ali faktor? brez sodbe (41. pregled)
  if (/\s\(\s*\d+\s*(?:t\.?|točk\p{L}*)?\s*\)\s*[.!]?\s*$/u.test(String(naloga || ""))) return null;
  const n = navaden(naloga).trim().replace(/[.!]+$/, "").replace(/\s+/g, " ");
  if (!n || n.length > 200 || /(?<![a-z])(?:sin|cos|tan|tg|ctg|cot)(?![a-z])/.test(n)) return null;
  let rel = null;
  let m;
  if ((m = /^(?:reši(?:\s+(?:enačbo|neenačbo))?|poišči\s+(?:vse\s+)?rešitve(?:\s+(?:enačbe|neenačbe))?)\s*:?\s+(.+)$/iu.exec(n))) rel = m[1];
  else if ((m = /^(.+?)\s*[,:]?\s*reši$/iu.exec(n))) rel = m[1];
  else if ((m = /^(?:poišči|določi|izračunaj)\s+(?:vse\s+)?ničle\s+(?:polinoma|funkcije)\s+[a-z]\(\s*([a-z])\s*\)\s*=\s*(.+)$/iu.exec(n))) rel = `${m[2]} = 0`;
  else if ((m = /^določi\s+definicijsko\s+območje\s+funkcije\s+[a-z]\(\s*([a-z])\s*\)\s*=\s*(.+)$/iu.exec(n))) {
    // samo √(g) ali log/ln(g) kot cel predpis
    const f = m[2].trim();
    const k = /^(?:√|sqrt)\s*\((.+)\)$/.exec(f), l = /^(?:ln|log)\s*\((.+)\)$/.exec(f);
    const notr = k?.[1] ?? l?.[1];
    if (!notr || /[()]/.test(notr.replace(/\([^()]*\)/g, ""))) return null;
    rel = `${notr} ${k ? ">=" : ">"} 0`;
  }
  if (!rel || /\p{L}{2,}/u.test(rel.replace(/sqrt|ln|log(?:_\d+)?|lg|exp/g, ""))) return null;
  const ops = rel.replace(/<=|>=/g, "≤").match(/[=<>≤≥]/g) || [];
  if (ops.length !== 1) return null;
  const crke = new Set(rel.replace(/sqrt|ln|log|lg|exp|pi/g, "").replace(/(?<![a-z])e(?![a-z])/g, "").match(/[a-z]/g) || []);
  if (crke.size !== 1) return null;
  const x = [...crke][0];
  // samo neznanka x: »z«, »w« sta pogosto kompleksni, »n«, »k« naravni števili (drugačna množica rešitev)
  if (x !== "x") return null;
  const z = sympy(rel, x);
  return z ? { z, x, s: rel.trim() } : null;
}

// rešena oblika: { vrsta: "=", vrednost } ali { vrsta: "<", z } ali null
function resena(seg, x) {
  let s = seg.trim().replace(/[.!]+$/, "");
  for (let i = 0; i < 3 && UVOD.test(s); i++) s = s.replace(UVOD, "").trim();
  const ime = new RegExp(`^${x}(_?\\{?[1-4]\\}?)?\\s*=\\s*(.+)$`);
  let m;
  if ((m = ime.exec(s))) {
    const oznaka = (m[1] || "").replace(/\D/g, "");
    m = [m[0], m[2]];
    if (new RegExp(`(?<![a-z])${x}(?![a-z])|[<>≤≥=]`).test(m[1])) return null;
    // »x = ±3«, »x = +-3«: dve rešitvi
    const pm = /^(?:±|\+\s*-|-\s*\+|\+\/-)\s*(.+)$/.exec(m[1].trim());
    if (pm) {
      const z = sympy(pm[1], x);
      return z && !/±/.test(pm[1]) && !oznaka ? [{ vrsta: "=", z: `${x} = ${z}`, v: pm[1].trim(), pm: true }, { vrsta: "=", z: `${x} = -(${z})`, v: `-${pm[1].trim()}`, pm: true }] : null;
    }
    if (/±/.test(m[1])) return null;
    const z = sympy(m[1], x);
    return z ? [{ vrsta: "=", z: `${x} = ${z}`, v: m[1].trim(), oznaka }] : null;
  }
  // neenačba: »x ≥ 2«, »3 > x«, »1 < x < 7«
  const t = s.replace(/<=/g, "≤").replace(/>=/g, "≥");
  const deli = t.split(/([<>≤≥])/).map((u) => u.trim());
  const jeX = (u) => u === x;
  const stevilo = (u) => !!u && !new RegExp(`(?<![a-z])${x}(?![a-z])`).test(u) && sympy(u, x) !== null;
  if ((deli.length === 3 && ((jeX(deli[0]) && stevilo(deli[2])) || (jeX(deli[2]) && stevilo(deli[0])))) ||
      (deli.length === 5 && stevilo(deli[0]) && jeX(deli[2]) && stevilo(deli[4]))) {
    const z = sympy(t, x);
    return z ? [{ vrsta: "<", z, v: t }] : null;
  }
  return null;
}

// inštruktorjevo zadnje vprašanje: zaprt seznam besed (splošno vprašanje ali namig o metodi, »Zapiši obe strani kot
// potenci istega števila.«). Vse drugo (»Kateri x odpade?«, »Iščemo daljšo stranico.«, »Rešitev zaokroži.«, »Kaj je
// x1?«, »Reši dobljeno kvadratno enačbo.«) lahko sprašuje po delu ali drugi množici rešitev: brez sodbe.
const METODA = new Set(("rešitev rešitve rešitvi katere enačbe neenačbe enačbo neenačbo sam sama potem postopek kar zapiši " +
  "zapišeš obe strani stranema kot potenci potenco istega števila števil osnove osnovo logaritmiraj logaritmiramo z s " +
  "obema prenesi na desno levo narediš naredil najprej odpravi oklepaj oklepaje korenim koreni koreniš izpostavi skupni faktor " +
  "pomeni absolutna vrednost absolutne vrednosti kako brez " +
  "uporabi pravilo pravila vsoto logaritmov pokaži mi delimo deli pomnoži pomnožiš obe uredi razstavi preoblikuj " +
  "dobiš zdaj sedaj naprej prav dobro odlično super tako je to x").split(/\s+/));
function tutorDopusca(tutor, x) {
  const t = String(tutor || "").trim();
  if (!t) return true;
  // matematika v vprašanju: le števila, neznanka ali ime funkcije (»Koliko je zdaj $x$?«, »Prenesi $-7$ na desno.«)
  const obj = [...t.matchAll(/\$([^$]+)\$/g)].map((m) => m[1].trim());
  const brez = t.replace(/\$[^$]*\$/g, " ");
  if (/[=<>≤≥|\\\d]/.test(brez)) return false;
  if (!obj.every((o) => /^-?\d+(?:[.,]\d+)?$/.test(o) || o === x || /^\\?(?:ln|log)$/.test(o))) return false;
  return (brez.match(/\p{L}+/gu) || []).every((w) => TUTOR_NEVTRALNE.has(w.toLowerCase()) || METODA.has(w.toLowerCase()));
}

// končna oblika odgovora za potrditev: izračunane vrednosti (ne »18/3«, »√9«, »-3,0«), brez ponovitev, oznake x1, x2 …
// različne in po vrsti, več rešitev v ločenih vrsticah le z oznakami (»x = 2\nx = 3« je lahko popravek)
function koncnaOblika(kon, x) {
  const vrednosti0 = kon.flatMap((u) => u.vrsta === "=" ? [u.v] : u.v.split(/[<>≤≥]/).map((d) => d.trim()).filter((d) => d && d !== x));
  // »\sqrt{9}«, »sqrt(9)« kot »√(9)«; »\pm«, »\cdot« (40. pregled)
  const vrednosti = vrednosti0.map((v) => v.replace(/\\sqrt\s*\{([^{}]*)\}/g, "√($1)").replace(/sqrt\s*\(/g, "√(").replace(/\\pm/g, "±").replace(/\\cdot/g, "·"));
  // produkt z oklepajem (»3·(-2)«), potenca z negativnim ali e (»2^(-1)«, »e^(ln 5)«, »exp(0)«), logaritem korena, oklepaj okoli
  // celote (»(5)«, »-(3)«): ni končna oblika (40. pregled)
  if (vrednosti.some((v) => /[·*×]\s*\(|\)\s*[·*×(]|\^\s*\(?\s*[-−]|(?<![a-z])e\s*\^|exp\s*\(|(?:ln|log|lg)\s*\(?\s*(?:√|e(?![a-z]))|^\s*[-−+]?\s*\(.*\)\s*$|\)\s*\^/.test(v.trim()))) return false;
  if (vrednosti.some((v) => /\(\s*-?\d+(?:[.,]\d+)?\s*[-+*/·]\s*\d/.test(v))) return false;
  if (vrednosti.some((v) => neizracunano(v) || /[.,]\d*0$|^\+/.test(v.trim()) || /\(.*\)\s*\/|\/\s*1(?!\d)|\d\s*\/\s*\d+\s*$/.test(v) && neizracunano(v))) return false;
  if (vrednosti.some((v) => /√\s*\d+/.test(v) && [...v.matchAll(/√\s*\(?\s*(\d+)/g)].some((m) => Number.isInteger(Math.sqrt(+m[1]))))) return false;
  // nedokončan račun (»x = 5 - 2«, »9/2 - 3/2«) ali koren z kvadratnim faktorjem (»√8«): ni končna oblika (38. pregled)
  if (vrednosti.some((v) => /\d\s*[-+·*×]\s*\d+(?:[.,]\d+)?(?!\s*[√π]|\s*[a-zA-Z]|[.,\d])/.test(v.trim().replace(/^[-+−]\s*/, "")))) return false;
  // »x = -6/-3«, »3/(-1)«: deljenje z negativnim ni končna oblika (39. pregled)
  if (vrednosti.some((v) => /\/\s*\(?\s*[-−]/.test(v))) return false;
  // neizračunan logaritem (»log(100)«, »ln(32)/ln(2)«, »2·log(10)«, »log_4 2«): ni končna oblika (39. pregled)
  if (vrednosti.some((v) => (v.match(/log|ln|lg/g) || []).length > 1 || [...v.matchAll(/(log|ln|lg)\s*(?:_\s*\{?\s*(\d+)\s*\}?)?\s*\(?\s*(\d+(?:[.,]\d+)?)/g)].some((m) => {
    const a = +m[3].replace(",", "."), b = m[1] === "ln" ? Math.E : +(m[2] || 10);
    if (a === 1 || !(a > 0) || !(b > 1)) return true;
    const n = Math.log(a) / Math.log(b);
    return m[1] !== "ln" && [1, 2, 3, 4, 5, 6, 8, 12].some((q) => Math.abs(n * q - Math.round(n * q)) < 1e-9);
  }))) return false;
  const kvFaktor = (n) => { for (let q = 2; q * q <= n; q++) if (n % (q * q) === 0) return true; return false; };
  if (vrednosti.some((v) => [...v.matchAll(/√\s*\(?\s*(\d+)/g)].some((m) => kvFaktor(+m[1])))) return false;
  const zz = kon.map((u) => u.z.replace(/\s+/g, ""));
  if (new Set(zz).size !== zz.length) return false;
  const oz = kon.filter((u) => u.vrsta === "=" && !u.pm).map((u) => u.oznaka || "");
  if (oz.some(Boolean) && oz.join(",") !== oz.map((_, i) => String(i + 1)).join(",")) return false;
  if (kon.filter((u) => u.vrsta === "=").length > 1 && kon.some((u, i) => i && u.loc === "\n" && !u.oznaka && !u.pm)) return false;
  if (kon.some((u) => u.vrsta === "<") && !kon.every((u) => new RegExp(`^${x}\\s*[<>≤≥]|^[^<>≤≥]+[<>≤≥]\\s*${x}\\s*[<>≤≥]`).test(u.v))) return false;
  return true;
}

// potrditev: vsak zapis pred končnim odgovorom je samo beseda (»korenim«) ali relacija, enakovredna nalogi (ali njena
// posledica: kvadriranje, množenje); napačen vmesni zapis s pravilnim koncem (»x + 1 = 8, x = 3«) ni potrjen korak
async function prejCisto(prej, nal, cas, rok) {
  if (prej.length > 6) return false;
  for (const p0 of prej) {
    let p = p0.trim().replace(/[.!:]+$/, "");
    for (let i = 0; i < 3 && UVOD.test(p); i++) p = p.replace(UVOD, "").trim();
    if (!p) continue;
    if (!/[\d=<>≤≥]/.test(p)) {
      if ((p.match(/\p{L}+/gu) || []).length > 5) return false;
      continue;
    }
    const ops = p.replace(/<=|>=/g, "≤").match(/[=<>≤≥]/g) || [];
    // ena relacija ali dvojna neenačba v isti smeri (»-3 < x - 4 < 3«)
    const dvojna = ops.length === 2 && (ops.every((o) => /[<≤]/.test(o)) || ops.every((o) => /[>≥]/.test(o)));
    const z = ops.length === 1 || dvojna ? sympy(p, nal.x) : null;
    if (!z) return false;
    const r = await cas("korak", [nal.z, z, nal.x, ""], { rok });
    if (!(r?.how === "symbolic" && ["ekvivalenca", "posledica"].includes(r.vrsta))) return false;
  }
  return true;
}

/**
 * Končna rešitev v koraku proti nalogi: { verdict } ali null.
 */
export async function resitevNaloge(text, { naloga = "", tutor = "", rok = Date.now() + 1500, cas = casCheck } = {}) {
  const nal = relacijaNaloge(naloga);
  if (!nal || !tutorDopusca(tutor, nal.x)) return null;
  // »2^2x = 16« (2^(2x) ali 4x?), tisočice s piko: brez sodbe (35. pregled)
  if (dvoumnaPotenca(naloga) || dvoumnaPotenca(text) || dvoumenKoren(naloga) || dvoumenKoren(text) || /\d\.\d{3}(?!\d)/.test(`${naloga} ${text}`)) return null;
  // »x = ln7/2 ≈ 0,973«: približek za točnim zapisom odpade
  const priblizek = /[≈≐]/.test(String(text));
  const t = navaden(text).replace(/([^\s≈≐])\s*(?:≈|≐)\s*-?\d+(?:[.,]\d+)?(?=\s*(?:$|\n|;|,\s))/g, "$1");
  // »x = 6!« (fakulteta ali poudarek?): brez sodbe
  if (!t.trim() || t.length > 1200 || DVOM.test(t) || NALOGA_V_KORAKU.test(t) || /\d\s*!/.test(t)) return null;
  const kosi = t.split(/(\n|;|,?\s+(?:in|ter|torej|zato|nato|potem|oziroma|sledi|ali|or)\s+|,\s+|\.\s+(?=\p{L})|→|⇒|=>)/u);
  const seg = [], loc = [];
  for (let i = 0; i < kosi.length; i += 2) {
    seg.push(kosi[i]);
    loc.push(kosi[i - 1] === "\n" ? "\n" : (kosi[i - 1] || "").replace(/^,/, "").trim());
  }
  // konec: besede brez trditve
  let k = seg.length - 1;
  while (k >= 0 && /^[\p{L}\s.,!]+$/u.test(seg[k]) && (seg[k].match(/\p{L}+/gu) || []).every((w) => REP.test(w))) k--;
  if (k >= 0 && /[→⇒∅×]|=>/.test(seg.slice(k).join(" ") + (kosi.at(-1) || ""))) return null;
  if (k < 0) return null;
  // zaporedje rešenih oblik na koncu; »torej«, »zato«, »končno« začne končni odgovor (»x = 2 ali x = 3, torej x = 2«)
  const kon = [];
  let j = k;
  for (; j >= 0; j--) {
    const r = resena(seg[j], nal.x);
    if (!r) break;
    kon.unshift(...r.map((u, i) => ({ ...u, loc: i ? "ali" : loc[j] })));
    // nova vrstica brez veznika začne končni odgovor (»x1 = 2, x2 = -1\nx = 2«; 34. pregled)
    if (loc[j] === "\n") {
      j--;
      break;
    }
    if (/^(?:torej|zato|sledi|končno|potem|nato|→|⇒|=>)$/i.test(loc[j]) || /^\s*(?:torej|zato|sledi|končno|rešitev\s+je|rešitve\s+so|rešitvi\s+sta)(?!\p{L})/iu.test(seg[j])) {
      j--;
      break;
    }
  }
  if (!kon.length) return null;
  const enacbe = kon.every((r) => r.vrsta === "=");
  // pri neenačbi so enačbe na koncu ničle (»x1 = 2, x2 = 3«), ne odgovor (32. pregled)
  if (enacbe && /[<>]/.test(nal.z)) return null;
  if (!enacbe) {
    // neenačbe: ena sama ali dve, povezani z »ali« (unija)
    if (kon.some((r) => r.vrsta === "=") || kon.length > 2 || (kon.length === 2 && !/^(?:ali|or)$/i.test(kon[1].loc))) return null;
  }
  // prej v koraku: rešena oblika ali zapis neznanke (»x1,2 = …«), ki ga končni zapis ne ponovi → razbitje na primere,
  // zavržena rešitev ali delni rezultat: brez sodbe »nepopolno«/»napačno«
  const prej = seg.slice(0, j + 1);
  const vse = new Set(kon.map((r) => r.z.replace(/\s+/g, "")));
  const izpusceno = prej.some((p) => {
    const r = resena(p, nal.x);
    return r ? r.some((u) => !vse.has(u.z.replace(/\s+/g, ""))) : new RegExp(`(?<![a-zA-Z])${nal.x}(?:_?\\{?[\\d,]+\\}?)?\\s*=`).test(p);
  });
  const potem = kon.map((r) => r.z).join(" ali ");
  const r = await cas("korak", [nal.z, potem, nal.x, ""], { rok });
  if (!r || typeof r.ok !== "boolean" || r.how !== "symbolic") return null;
  const zapis = kon.map((u) => u.v.startsWith(nal.x) || u.vrsta === "<" ? u.v : `${nal.x} = ${u.v}`).join(", ");
  if (r.vrsta === "ekvivalenca") {
    // približek za točnim zapisom je odstranjen; potrditev bi potrdila tudi napačen približek (»x = ln 7 ≈ 7,39«)
    if (!koncnaOblika(kon, nal.x) || priblizek) return null;
    if (kon.some((u) => (u.vrsta === "=" && neizracunano(u.v)) || (u.vrsta === "<" && !new RegExp(`^${nal.x}\\s*[<>≤≥]|^[^<>≤≥]+[<>≤≥]\\s*${nal.x}\\s*[<>≤≥]`).test(u.v))) || !(await prejCisto(prej, nal, cas, rok))) return null;
    const finding = `the student's final answer »${zapis}« is exactly the solution set of the task »${nal.s}«`;
    return { verdict: { wrong: false, finding, fact: null, how: "symbolic", status: "pravilno", vir: "sympy", izvor: "resitev",
      note: `<${NOTE_TAG}>\nAn exact check (computer algebra) compared the student's final answer with the task: ${finding}. Only this final answer was checked, not every line before it.\n${RIGHT_RULES}\n</${NOTE_TAG}>` } };
  }
  if (izpusceno) return null;
  // podprimer (33. pregled): »Prvi faktor: x − 3 = 0, torej x = 3«, »p(1) = 0, torej x = 1«, »x2 = 2, x3 = 3« pri kubični;
  // sodba »napačno«/»nepopolno« le, ko je vse pred odgovorom enakovredno nalogi in so oznake 1 … n
  const oznake = kon.map((u) => u.oznaka).filter(Boolean).map(Number);
  // ista vrednost dvakrat ali mešane oznake (»x1 = 2; x2 = -1; x = 2«): kandidati in izbrani odgovor skupaj (34. pregled)
  if (vse.size < kon.length || (oznake.length && oznake.length < kon.length)) return null;
  if (PODPRIMER.test(t) || (oznake.length && (oznake.length < 2 || oznake.some((o, i) => o !== i + 1))) || !(await prejCisto(prej, nal, cas, rok))) return null;
  // nepopolno le, ko je v koraku samo končni odgovor: pred njim razcep (»(x − 1)(x² − 5x + 6) = 0, x = 1«) je lahko podprimer
  if (r.vrsta === "izguba" && prej.some((p) => /[=<>≤≥]/.test(p))) return null;
  // inštruktor z izrazom ali »zdaj« (»Koliko je zdaj $x$?«) lahko sprašuje po enem faktorju (35. pregled)
  if (r.vrsta === "izguba" && /\$|zdaj|sedaj|faktor|oklepaj|primer/iu.test(tutor)) return null;
  // »nepopolno« le brez inštruktorja ali ob vprašanju po vseh rešitvah (»Reši jo.« lahko meri na podenačbo; 38. pregled)
  if (r.vrsta === "izguba" && String(tutor).trim() && !/^(?:(?:dobro|super|odlično|prav|lepo)[.,!]?\s*)?(?:kaj\s+dobiš|kaj\s+narediš(?:\s+najprej)?|katere\s+so\s+(?:vse\s+)?rešitve|kakšn\p{L}*\s+(?:je|so)\s+(?:končn\p{L}*\s+)?(?:rezultat|rešitv\p{L}*|odgovor))\s*\??$/iu.test(String(tutor).trim())) return null;
  // decimalni približek z »=« (»x = 0,33« za 3x = 1): brez sodbe »napačno« (38. pregled)
  if (kon.some((u) => /\d[.,]\d/.test(u.v))) return null;
  if (r.vrsta === "izguba") {
    const finding = `the student's final answer »${zapis}« is incomplete for the task »${nal.s}«: ${r.why}`;
    return { verdict: { wrong: false, partial: true, finding, fact: null, how: "symbolic", status: "delno", vir: "sympy", izvor: "resitev",
      note: `<${NOTE_TAG}>\nAn exact check (computer algebra) compared the student's final answer with the task: ${finding}.\n${PARTIAL_RULES}\n</${NOTE_TAG}>` } };
  }
  // kandidati pred preizkusom (»x = 2 ali x = −4« pri logaritmu ali korenu): tuja rešitev še ni zavržena (37. pregled)
  if ((r.vrsta === "posledica" || /ni rešitev prvotne|tuj/i.test(r.why || "")) && /log|sqrt|Abs|\//.test(nal.z)) return null;
  if (r.vrsta === "napaka" || r.vrsta === "posledica") {
    const finding = `the student's final answer »${zapis}« is not the solution set of the task »${nal.s}«: ${r.why}`;
    return { verdict: { wrong: true, finding, fact: null, how: "symbolic", status: "napaka", vir: "sympy", izvor: "resitev",
      note: `<${NOTE_TAG}>\nAn exact check (computer algebra) found an error in the student's last message: ${finding}.\n${WRONG_RULES}\n</${NOTE_TAG}>` } };
  }
  return null;
}
