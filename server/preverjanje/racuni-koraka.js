// Računi v učenčevem koraku, ki jih stepVerdict (server/sodba-koraka.js, lastnik kalkulatorja) ne bere: kotne funkcije
// (»2·7·5·cos120«, stopinje ali radiani), enota na koncu (»2,5 · 0,8 = 20 m²«), pretvorbe enot (»64 cm³ = 0,64 l«)
// in »je« namesto »=« (»4^3 je 2^5«). Samo »napačno«: pravilen račun ne pomeni pravilnega koraka (formula ali pomen
// je lahko napačen), zato koda tu nikoli ne potrdi. Ob vsakem dvomu (več branj, beseda, nejasen zapis) brez sodbe.
// j 10. 12. 2026: »Mislil sem 100% preverljivih korakov odgovorov«.
import { value } from "../sodba-koraka.js";
import { NOTE_TAG } from "../live-check.js";
import { WRONG_RULES } from "../sodba-koraka.js";
import { texToText } from "../../public/scan/solvecore.js";
import { dvoumenZapis, deljenjeDvoumno } from "./naloga.js";

export const racuniKorakaOn = () => process.env.EVKLID_RACUNI_KORAKA !== "0";

const SUP = { "⁰": "0", "¹": "1", "²": "2", "³": "3", "⁴": "4", "⁵": "5", "⁶": "6", "⁷": "7", "⁸": "8", "⁹": "9" };
function navaden(text) {
  // »\sqrt(16)«, »\frac 12«: pretvornik TeX ukaz brez zavitih oklepajev tiho izpusti (dvajseti pregled): brez sodbe
  if (/\\(?:sqrt|[dt]?frac)(?!\s*[{[])/.test(String(text || ""))) return "";
  return String(text || "")
    .replace(/\\([a-zA-Z]+)\s+(?=\{)/g, "\\$1")
    .replace(/\$\$([\s\S]+?)\$\$|\$([^$\n]+?)\$/g, (_, a, b) => ` ${texToText(a ?? b)} `)
    .replace(/(?<=[\d)])[⁰¹²³⁴⁵⁶⁷⁸⁹]+/g, (m) => `^${[...m].map((c) => SUP[c]).join("")}`)
    .replace(/[   ]/g, " ")
    // vrstica, ki se konča z operatorjem, se nadaljuje v naslednji (»3/4 −\n1/6 = 7/12«)
    .replace(/([+\-−–*/^·×÷:])[ \t]*\n/g, "$1 ")
    // pika za števko pred presledkom je konec stavka ali oštevilčenje (»7. 2·3 + 1 = 7«), ne decimalna pika
    .replace(/(\d)\.(?=\s|$)/g, "$1;");
}

// Dvom, zanikanje, hipoteza ali tuj zapis v delu besedila: tam koda ne sodi.
const DVOM = /(?<!\p{L})(?:ni|ne|nisem|narobe|napačn\p{L}*|napak\p{L}*|zmot\p{L}*|ampak|vendar|toda|če|ali|bi|morda|mogoče|recimo|denimo|predpostav\p{L}*|knjig\p{L}*|rešitv\p{L}*|piše|pravi|učitelj\p{L}*|sošolec|sošolka|približno)(?!\p{L})|≠|=\/=|!=/iu;
const NEGACIJA = /(?<!\p{L})(?:narobe|napačn\p{L}*|zmot\p{L}*|ni\s+(?:prav|res|tako|mogoče)|ne\s+(?:velja|drži|more))(?!\p{L})/iu;

// Enote na koncu dela: [dimenzija, faktor v osnovni enoti].
const DOLZINA = { mm: 1e-3, cm: 1e-2, dm: 1e-1, m: 1, km: 1e3 };
const PROSTORNINA = { ml: 1e-6, cl: 1e-5, dl: 1e-4, l: 1e-3, hl: 1e-1 };
const MASA = { mg: 1e-6, g: 1e-3, dag: 1e-2, kg: 1, t: 1e3 };
const CAS = { s: 1, min: 60, h: 3600 };
export function enota(u) {
  const s = u.replace(/\s+/g, "");
  let m = /^(mm|cm|dm|km|m)(?:\^?([23])|([²³]))?$/.exec(s);
  if (m) {
    const p = Number(m[2] || (m[3] === "²" ? 2 : m[3] === "³" ? 3 : 1));
    return [`L${p}`, DOLZINA[m[1]] ** p];
  }
  if ((m = /^(ml|cl|dl|hl|l)$/.exec(s))) return ["L3", PROSTORNINA[m[1]]];
  if (/^(?:liter|litr[aiovem]*|litre)$/iu.test(s)) return ["L3", 1e-3];
  if (s === "km/h") return ["v", 1 / 3.6];
  if (s === "m/s") return ["v", 1];
  if ((m = /^(mg|dag|kg|g|t)$/.exec(s))) return ["M", MASA[m[1]]];
  if ((m = /^(min|s|h)$/.exec(s))) return ["T", CAS[m[1]]];
  if (/^(?:ur[aieo]?)$/iu.test(s)) return ["T", 3600];
  if (/^(?:€|eur|evr\p{L}*|eur\p{L}*)$/iu.test(s)) return ["€", 1];
  return null;
}
const ENOTA_NA_KONCU = /^(.*?[\d)π!%°])\s*((?:mm|cm|dm|km|m)(?:\^?[23]|[²³])?|ml|cl|dl|hl|l|liter|litr\p{L}*|litre|km\/h|m\/s|mg|dag|kg|g|t|min|s|h|ur[aieo]?|€|eur\p{L}*|evr\p{L}*)\.?$/u;

// Dovoljeni znaki čistega računa; edine črke so imena funkcij in π.
const FUNKCIJE = /(?:sqrt|sin|cos|tan|tg|ctg|cot|ln|log(?:_\d+)?)/g;
const RACUN = /^[\d\s+\-−–*/^().,·×÷:√∛π!%°]+$/;
const OPERACIJA = /[\d)]\s*[+\-−–*/^·×÷:!]|[√∛π]|(?:sqrt|sin|cos|tan|tg|ctg|cot|ln|log)/;

export function racun(del) {
  let s = del.trim().replace(/^(?:torej|zato|potem|nato|tako|skupaj|sledi|dobim\p{L}*|dobiš|imam|in|je|=)\s+/iu, "").trim();
  if (!s) return null;
  let u = null;
  const m = ENOTA_NA_KONCU.exec(s);
  let ut = "";
  if (m && enota(m[2])) {
    u = enota(m[2]);
    ut = m[2];
    s = m[1].trim();
  }
  if (!RACUN.test(s.replace(FUNKCIJE, "")) || /\\/.test(s) || dvoumenZapis(s) || deljenjeDvoumno(s)) return null;
  // »2: 4 - 10 + 6« (oznaka) ali deljenje? brez sodbe
  if (/\d:\s|\s:\d/.test(s)) return null;
  // odstotek le kot samostojno število (»75 %«), nikoli v računu (»102 + 15 %« je okrajšava, ne 102,15)
  if (/%/.test(s) && !/^[-−]?\d+(?:[.,]\d+)?\s*%$/.test(s)) return null;
  // »16^1/2« (koren ali polovica?), »√9 + 16« (izgubljena črta korena?): brez sodbe (35. pregled); »√16·4«, »∛8·27«,
  // »sin π/6«, »sin 2·30°« (koren ali kotna funkcija na produktu ali kvocientu?; 37. pregled)
  if (/\^\s*\d+\s*\/\s*\d/.test(s) || /[√∛]\s*\d+(?:[.,]\d+)?\s*[+\-−·*×\/]/.test(s) ||
    /(?:sin|cos|tan|tg|ctg|cot)\s*(?!\()[\dπ.,°\s]*[\/·*×]/.test(s) ||
    // negativen kot brez stopinj (»sin(-30)«, »cos -60«) in »÷« z ulomkom (»6 ÷ 2/3«): brez sodbe (38. pregled)
    /(?:sin|cos|tan|tg|ctg|cot)\s*\(?\s*[-−]\s*\d+(?:[.,]\d+)?(?!\s*°)(?!\d)/.test(s) || /÷\s*\d+(?:[.,]\d+)?\s*\//.test(s) ||
    // potenca kotne funkcije pred argumentom (»sin^2(30)«, »cos²60«): branja v stopinjah ne znamo zanesljivo dodati (MAT-14)
    /(?:sin|cos|tan|tg|ctg|cot)\s*(?:\^|[²³⁻¹])/.test(s)) return null;
  // presledek med števili (razen tisočic »50 000«): »1 1/2«, »7 8« sta nejasna
  if (/\d\s+\d/.test(s.replace(/(\d)\s(?=\d{3}(?!\d))/g, "$1"))) return null;
  if (/^[*/^·×÷:)]|[+\-−–*/^·×÷:(]$/.test(s.replace(/\s+/g, ""))) return null;
  // kot kot izraz v oklepaju (»sin(180 - 30)«, »cos(2·60)«, »sin((30))«): branja v stopinjah ne dodamo, brez sodbe,
  // razen ko je kot izrecno v radianih (π) ali so vsa števila v stopinjah (MAT-14)
  for (const m of s.matchAll(/(?:sin|cos|tan|tg|ctg|cot)\s*\(([^()]*(?:\([^()]*\)[^()]*)*)\)/g)) {
    const plain = /^\s*\d+(?:[.,]\d+)?\s*°?\s*$/.test(m[1]);
    const brezStopinj = /\d+(?:[.,]\d+)?(?![\d.,])(?!\s*°)/.test(m[1]);
    if (!plain && !/π|pi/.test(m[1]) && brezStopinj) return null;
  }
  const vrednosti = branja(s);
  if (!vrednosti.length) return null;
  return { s, u, ut, vrednosti, gol: !OPERACIJA.test(s), dec: /\d[.,]\d/.test(s) };
}

// Vsa smiselna branja: kotne funkcije v stopinjah in radianih, funkcija na naslednjem številu ali na ulomku za njim.
function branja(s) {
  // zaklepaj pobere le, če je bil odprt (»(sin 30)^2« ohrani zunanji oklepaj, MAT-14)
  const kotOkl = /(sin|cos|tan|tg|ctg|cot)\s*\(\s*(\d+(?:[.,]\d+)?)(?!\s*[°\d.,])\s*\)/g;
  const kotPresl = /(sin|cos|tan|tg|ctg|cot)\s*(\d+(?:[.,]\d+)?)(?!\s*[°\d.,])/g;
  const stopinje = (t) => t.replace(kotOkl, (_, f, n) => `${f}(${n}°)`).replace(kotPresl, (_, f, n) => `${f}(${n}°)`);
  const tesna = /(sqrt|sin|cos|tan|tg|ctg|cot|ln|log(?:_\d+)?)\s*(\d+(?:[.,]\d+)?)(?![\d.,])/g;
  // stopinje najprej (prikaz v ugotovitvi), kot s π je v radianih
  const variante = new Set(/π/.test(s) || !/sin|cos|tan|tg|ctg|cot/.test(s) ? [s] : [stopinje(s), s]);
  for (const v of [...variante]) variante.add(v.replace(tesna, "$1($2)"));
  // π ≈ 3,14 ali 22/7 (33. pregled): učenec sme računati s približkom
  if (/π/.test(s)) for (const v of [...variante]) for (const p of ["(3.14)", "(22/7)", "(3.1416)"]) variante.add(v.replace(/π/g, p));
  const out = [];
  for (const v of variante) {
    const x = value(v);
    if (x === null || !Number.isFinite(x)) {
      if (value(s) === null) return [];
      continue;
    }
    out.push(x);
  }
  return out;
}

const GOL = /^[-−]?\d+(?:[.,](\d+))?\s*(%)?$/;
function enako(a, va, b, vb, ka = 1, priblizno = false) {
  const diff = Math.abs(va - vb);
  if (diff <= 1e-9 * Math.max(1, Math.abs(va), Math.abs(vb))) return true;
  let tol = 0;
  // »1000/3 ≈ 330«: zaokrožitev na veljavne cifre (33. pregled)
  for (const [x, vo] of [[a, vb], [b, va]]) {
    const z = /^[-−]?\d*[1-9](0+)$/.exec(x.s.replace(/\s+/g, ""));
    if (z && (priblizno || Math.abs(vo - Math.round(vo)) > 1e-9)) tol = Math.max(tol, 0.505 * 10 ** z[1].length * (x === a ? ka : 1));
  }
  for (const [x, vo, o] of [[a, vb, b], [b, va, a]]) {
    const m = GOL.exec(x.s.replace(/\s+/g, ""));
    if (!m) continue;
    const dec = m[1]?.length ?? 0;
    // dopustno odstopanje v enoti zapisa; leva stran je pretvorjena v enoto desne (ka)
    if (dec) tol = Math.max(tol, 1.01 * 10 ** -dec * (m[2] ? 0.01 : 1) * (x === a ? ka : 1));
    else if (Math.abs(vo - Math.round(vo)) > 1e-9) tol = Math.max(tol, 0.51 * (m[2] ? 0.01 : 1));
    // zaokrožene vrednosti v računu (»10 · 0,5 / 0,707«) prenesejo napako zaokrožitve
    if (o.dec) tol = Math.max(tol, 0.005 * Math.abs(vo));
  }
  if (a.dec || b.dec) tol = Math.max(tol, 0.005 * Math.max(Math.abs(va), Math.abs(vb)));
  return diff <= tol;
}
// Vsa branja leve proti vsem branjem desne: napaka le, ko se nobeno ne ujema.
function razlicna(a, b, fa = 1, fb = 1, priblizno = false) {
  for (const va of a.vrednosti) for (const vb of b.vrednosti) if (enako(a, (va * fa) / fb, b, vb, fa / fb, priblizno)) return false;
  return true;
}
const fmt = (v) => String(Number(v.toPrecision(6))).replace(".", ",");

// število u je zapis vrednosti v: točno ali pravilno zaokroženo na svoje decimalke (»√2 = 1,41 · 3«; 41. pregled)
const zapisVrednosti = (u, v) => {
  const k = /[.,](\d+)$/.exec(u)?.[1]?.length ?? 0;
  return Math.abs(v - value(u)) <= Math.max(1e-9 * Math.max(1, Math.abs(v)), k ? 0.5 * 10 ** -k * 1.0001 : 0);
};
function napakaVerige(deli, priblizno = false) {
  const r = deli.map(racun);
  for (let i = 0; i + 1 < r.length; i++) {
    const a = r[i], b = r[i + 1];
    if (!a || !b) continue;
    // tekoča veriga (»5 + 3 = 8 - 2 = 6«): desna stran se začne z vrednostjo leve; zaokrožena glava (»√2 = 1,41 · 3 = 4,23«):
    // naslednji člen sme računati s točno ali z zaokroženo vrednostjo (41. pregled)
    const glava = /^\s*([-−]?\d+(?:[.,]\d+)?)\s*[+\-−–*/·×÷:^]/.exec(b.s);
    if (glava && a.vrednosti.some((v) => zapisVrednosti(glava[1], v))) {
      const tocna = value(`(${a.s})${b.s.slice(glava[0].length - 1)}`);
      if (tocna !== null && Number.isFinite(tocna) && !b.vrednosti.includes(tocna)) b.vrednosti = [...b.vrednosti, tocna];
      continue;
    }
    if (a.u && b.u) {
      if (a.u[0] !== b.u[0] || merilo(a, b) || !razlicna(a, b, a.u[1], b.u[1], priblizno)) continue;
      return { a, b };
    }
    // enota le na levi (»72 km/h = 72 · 3,6«): začetek pretvorbe, cilj ni znan
    if (a.u && !b.u) continue;
    // golo število za golim (»x + 3 = 7 = 4«): površen zapis naslednjega koraka, ne račun
    if (a.gol && b.gol && !(a.u && b.u)) continue;
    if (a.gol && i > 0 && r[i - 1] === null) continue;
    // zaokrožen vmesni člen (»10 · sin 20° = 10 · 0,34«, »√2 · 3 ≈ 1,4 · 3«, »1/3 · 9 = 0,33 · 9«): desna stran računa z
    // zaokroženimi vrednostmi leve, napake zaokrožitve ne znamo omejiti (37. pregled)
    const transc = /sin|cos|tan|tg|ctg|cot|ln|log|sqrt|√|∛|π|\//;
    if (!b.gol && transc.test(a.s) && (b.dec || !transc.test(b.s)) &&
      a.vrednosti.some((v) => b.vrednosti.some((w) => Math.abs(v - w) <= 0.05 * Math.max(Math.abs(v), Math.abs(w))))) {
      // naslednji člen sme nadaljevati s točno vrednostjo (»1/3 · 300 = 0,33 · 300 = 100«; 41. pregled)
      b.vrednosti = [...new Set([...b.vrednosti, ...a.vrednosti])];
      continue;
    }
    // površna tekoča veriga (»9 + 16 = √25 = 5«, »1/2 + 1/3 = 5/6 · 6 = 5«): desna stran računa z vrednostjo leve (36. pregled)
    if (!a.gol && (b.s.match(/\d+(?:[.,]\d+)?/g) || []).some((u) => a.vrednosti.some((v) => zapisVrednosti(u, v)))) continue;
    if (!a.gol && a.vrednosti.some((v) => { const f = /^\s*(\d+)\s*\/\s*(\d+)/.exec(b.s); return f && Math.abs(v - Number(f[1]) / Number(f[2])) <= 1e-9; })) continue;
    // »12/48 · 100 = 25 %«, »1/3 · 100 = 33,3 %«: šolski zapis odstotka (× 100 brez znaka %, zaokroženo; 35., 38. pregled)
    if (/%/.test(b.s) && !/%/.test(a.s)) {
      const kb = /[.,](\d+)\s*%/.exec(b.s)?.[1]?.length ?? 0;
      const tolO = b.gol ? 0.5 * 10 ** -kb * 1.0001 : 1e-9;
      if (a.vrednosti.some((v) => b.vrednosti.some((w) => Math.abs(v - 100 * w) <= Math.max(tolO, 1e-9 * Math.max(1, Math.abs(v)))))) continue;
    }
    // sklepni račun (»1 % = 80 : 100 = 0,8 €«, »15 % = 15 · 0,8 = 12 €«): odstotek na levi je oznaka deleža (38. pregled)
    if (/%/.test(a.s) && a.gol && !/%/.test(b.s)) continue;
    if (razlicna(a, b, 1, 1, priblizno)) return { a, b };
  }
  // pretvorba čez celo verigo (»72 km/h = 72 · 3,6 = 259,2 m/s«): vsak par z enotama iste dimenzije
  const z = r.filter((x) => x?.u);
  for (let i = 0; i < z.length; i++)
    for (let j = i + 1; j < z.length; j++)
      if (z[i].u[0] === z[j].u[0] && z[i].u[0] !== "€" && !merilo(z[i], z[j]) && razlicna(z[i], z[j], z[i].u[1], z[j].u[1], priblizno)) return { a: z[i], b: z[j] };
  return null;
}

/**
 * Napačen račun ali pretvorba v učenčevem koraku: sodba { wrong: true, … } ali null (brez sodbe).
 */
// merilo zemljevida (»1 cm = 250 m«, »4 cm = 1 km«): različni enoti, vrednosti tisočkrat ali več narazen (32. pregled)
function merilo(a, b) {
  // gola števila v isti enoti (»1 cm = 50 cm«): zapis merila (40. pregled)
  if (a.ut === b.ut) return a.u[0] === "L1" && a.gol && b.gol && a.vrednosti[0] !== b.vrednosti[0];
  // isto število v drugi enoti (»4 cm = 4 m«): zapis merila, ne pretvorba
  if (a.vrednosti[0] === b.vrednosti[0]) return true;
  const x = a.vrednosti[0] * a.u[1], y = b.vrednosti[0] * b.u[1];
  if (!(x > 0 && y > 0)) return false;
  const q = Math.log10(Math.max(x / y, y / x));
  // »3 cm = 6 m«, »1 cm = 5 m«: razmerje ni potenca števila 10, torej merilo, ne napačna pretvorba (40. pregled)
  return q >= 3 || (a.u[0] === "L1" && a.gol && b.gol && Math.abs(q - Math.round(q)) > 1e-9);
}
// ura (»10:15 − 8:30 = 1:45«, »10.15 − 8.30«) ni račun z ulomki ali decimalkami (32. pregled)
const URA = /(?<![\d.,])\d{1,2}:[0-5]\d(?![\d.,])|(?<![\d.,])\d{1,2}\.[0-5]\d(?![\d.,]).*(?<![\d.,])\d{1,2}\.[0-5]\d(?![\d.,])|(?<!\p{L})(?:ura|ure|uri|ob)(?!\p{L})/u;

export function racuniKoraka(text) {
  let t = navaden(text);
  if (!t.trim() || t.length > 1500 || NEGACIJA.test(t)) return null;
  // alineja ali minus na začetku vrstice (»- 3 + 4 = 7«) je dvoumna: brez sodbe; »• 2 · 7 = 14« odstranimo (36. pregled)
  if (/^[ \t]*[-−–][ \t]+\S/m.test(t)) return null;
  t = t.replace(/^[ \t]*[•*][ \t]+(?=\S)/gm, "");
  // periodična decimalka »0,1(6)«, »0,333…« ni produkt ali zaokrožitev (33. pregled)
  if (/\d[.,]\d*\(\d+\)|…|\.\.\./.test(t)) return null;
  // merilo načrta ali zemljevida (»Merilo 1 : 100, 4 cm = 4 m«): enakost ni pretvorba enot (35. pregled)
  if (/meril|načrt|zemljevid|maket|skic|(?<![\d.,])1\s*:\s*\d/iu.test(t)) return null;
  // deljenje z ostankom (»23 : 4 = 5, ostanek 3«) in razmerje treh členov (»6 : 9 : 15 = 2 : 3 : 5«, »a : b : c«; 39. pregled)
  if (/(?<!\p{L})ost(?:an\p{L}*|\.|(?!\p{L}))/iu.test(t) || /[\w)]\s*:\s*[\w(]+(?:[.,]\d+)?\s*:\s*[\w(]/u.test(t)) return null;
  // odseki: vrstice, podpičja, vejica s presledkom (decimalna vejica je brez presledka)
  let dvom = false;
  for (const odsek of t.split(/\n|;|,\s+|\.\s+(?=\p{L})/u)) {
    // dvom velja tudi za odsek za njim (»ne vem, ali je …«, »ni res, da je …«)
    const prej = dvom;
    dvom = DVOM.test(odsek);
    // klicaj na koncu (»17/3 ≈ 6!«): fakulteta ali vzklik? brez sodbe (39. pregled)
    if (dvom || prej || /==/.test(odsek) || URA.test(odsek) || /!(?=\s*$|\s+\p{L})/u.test(odsek)) continue;
    const deli = odsek.split(/\s*(?:=|≈|≐)\s*|\s+je\s+/u);
    if (deli.length < 2 || deli.length > 7) continue;
    const n = napakaVerige(deli, /≈|≐/.test(odsek));
    if (!n) continue;
    // pika med števkama je lahko množenje (»2.5 + 3 = 13«): napaka le, ko je napačno tudi to branje (39. pregled)
    if (/\d\.\d/.test(odsek) && !napakaVerige(odsek.replace(/(\d)\.(\d)/g, "$1·$2").split(/\s*(?:=|≈|≐)\s*|\s+je\s+/u), /≈|≐/.test(odsek))) continue;
    // »1/2·3 = 1/6«: učenec je imenovalec bral kot produkt; napaka le, ko je napačno tudi to branje (39. pregled)
    const imenovalec = odsek.replace(/(\/\s*)(\d+(?:[.,]\d+)?(?:\s*[·*×]\s*\d+(?:[.,]\d+)?)+)/g, "$1($2)");
    if (imenovalec !== odsek && imenovalec.split(/\s*(?:=|≈|≐)\s*|\s+je\s+/u).every((d) => racun(d)) && !napakaVerige(imenovalec.split(/\s*(?:=|≈|≐)\s*|\s+je\s+/u), /≈|≐/.test(odsek))) continue;
    const z = (x) => `${x.s}${x.ut ? " " + x.ut : ""}`;
    const prav = n.a.u && n.b.u ? `${fmt((n.a.vrednosti[0] * n.a.u[1]) / n.b.u[1])} ${n.b.ut}` : fmt(n.a.vrednosti[0]);
    const finding = `the student's calculation »${z(n.a)} = ${z(n.b)}« is wrong: ${z(n.a)} = ${prav}`;
    return {
      wrong: true,
      finding,
      fact: null,
      how: "numeric",
      status: "napaka",
      // ista pravila kot sodba SymPy (server/app.js): vprašanje s to sodbo ni trditev, brez zadržanega in ponovnega odgovora
      vir: "sympy",
      izvor: "racun",
      note: `<${NOTE_TAG}>\nA numeric check found an error in the student's last message: ${finding}.\n${WRONG_RULES}\n</${NOTE_TAG}>`,
    };
  }
  return null;
}
