// Skupen vhod jedra za nalogo v besedilu in končni odgovor (j, 9. 12. 2026: »Naj jedro pokriva vsaj 13 sklopov«).
// Nalogo pošlje k delu jedra, ki ga izrecno prepozna (ključne besede in oblika), in vrne njegovo sodbo ali null.
// Napaka dela jedra pomeni »brez sodbe«; nepričakovane napake (TypeError …) se štejejo posebej, da jih vidimo.
// V klepetu ga kliče jedro-klepet.js (strožja varovala). Privzeto vklopljeno; EVKLID_JEDRO_BESEDILO=0 izklopi.
import { primerjajStoznico } from "./stoznice.js";
import { primerjajAnalizo } from "./analiza.js";
import { primerjajZaporedje } from "./zaporedja.js";
import { primerjajGeometrijo } from "./geometrija.js";
import { primerjajTelo } from "./telesa.js";
import { primerjajSistem } from "./sistemi.js";
import { primerjajParameter } from "./parameter.js";
import { primerjajKompleksno } from "./kompleksne.js";
import { primerjajVrednost } from "./vrednosti.js";
import { razumeNalogo } from "./zaprto.js";
import { prepoznaFunkcijo, primerjajFunkcijo } from "./funkcije.js";
import { preoblikuj, prepoznaBesedilno, primerjajBesedilno, verigaOdgovora, neporacunano } from "./predloge.js";

export const jedroBesediloOn = () => process.env.EVKLID_JEDRO_BESEDILO !== "0";
export const stevecBesedila = { klicev: 0, odloceno: 0, brezSodbe: 0, nepricakovanih: 0 };

// [ime, sklop kataloga, prepozna(naloga, odgovor), primerjaj(naloga, odgovor)]
const DELI = [
  ["stoznice", "4.11", (n) => /krožnic|elips/i.test(n), primerjajStoznico],
  ["analiza", "4.13–4.14", (n) => /odvaj|odvod|stacionarn|ekstrem|∫|tangent\w* na graf/i.test(n), primerjajAnalizo],
  ["zaporedja", "4.12", (n) => /zaporedj|geometrijsk\w* vrst/i.test(n), primerjajZaporedje],
  ["geometrija", "4.8–4.9", (n) => /\b[A-Z]\s*\(|\b[a-z]\s*=\s*\(/.test(n) && /razdalj|razpolovi|vektor|smern|naklon|plo[šs][čc]in\w* trikotnik/i.test(n), primerjajGeometrijo],
  ["telesa", "4.7", (n) => /prostornin|povr[šs]in|plo[šs][čc]in|obseg|telesn\w* diagonal/i.test(n) && /krogl|\bkrog|kvadrat|pravokotnik|kock|kvad|valj|sto[žz]|trapez/i.test(n), primerjajTelo],
  ["parameter", "4.4", (n) => /parametr/i.test(n) || (/(?<![\p{L}\d_])a(?![\p{L}\d_])|(?<![\p{L}\d_])a[x(]|[x)]a(?![\p{L}\d_])/u.test(n) && /\bx\b|\dx|x\b/.test(n) && !/[<>≤≥]/.test(n)), primerjajParameter],
  ["sistemi", "4.10.1", (n) => (n.match(/=/g) || []).length >= 2 && /[;]|\sin\s/.test(n) && /y/.test(n), primerjajSistem],
  ["kompleksne", "4.3.4", (n, o) => /(?:\d|\b)i\b/.test(o) && /=\s*0/.test(n), primerjajKompleksno],
  ["besedilna", "4.7, 4.15–4.16", (n) => prepoznaBesedilno(n), primerjajBesedilno],
  ["funkcije", "4.8, 4.13–4.14", (n) => prepoznaFunkcijo(n), primerjajFunkcijo],
  ["vrednost", "4.15–4.16", (n) => /^[\d\s+\-*/^().,!√π·CVPbinomsqrtpi;]+$/.test(n.replace(/[A-Za-z]+/g, (w) => (["C", "V", "P", "binom", "sqrt", "pi"].includes(w) ? w : "§"))), primerjajVrednost],
];

// Naloga z več vprašanji ali z vprašanjem, ki ni »izračunaj točno vrednost« (dokaz, skica, da/ne, zaokrožitev):
// končni odgovor bi lahko bil pravilen le za en del, zato brez sodbe.
const VPRASALNI = /\b(?:izra[čc]unaj|dolo[čc]i|zapi[šs]i|re[šs]i|odvajaj|poi[šs][čc]i|koliko)\b/gi;
// (?<!\p{L}) in (?!\p{L}) namesto \b, ker \b ne pozna črk č, š, ž
const NI_RACUN = /(?<!\p{L})(?:dokaži|pokaži|utemelji|nariši|skiciraj|ali|zakaj|razloži|oceni|preveri|primerjaj|nato|potem|ter|še|tudi|najprej)(?!\p{L})|zaokro|pribli[žz]|decimal|(?<!\p{L})[a-d]\)/iu;
const VPRASANJE = "odvod|integral|vsot[oe]|člen|razdaljo|razpolovišče|ploščin[oe]|prostornin[oe]|površin[oe]|plašč|obseg|kot|naklon|smerni|dolžin[oe]|produkt|kvocient|diferenc[oe]|stacionarn\\w*|tangent[oe]|ekstrem\\w*|ničl[eo]|a_?\\d+\\b(?!\\s*=)";
const DVE_VPRASANJI = new RegExp(`(?:\\sin|,|\\s+ter)\\s+(?:${VPRASANJE})`, "i");
export function vecVprasanj(n) {
  if ((n.match(VPRASALNI) || []).length > 1) return true;
  if (NI_RACUN.test(n)) return true;
  // »Določi središče in polmer krožnice« je eno vprašanje stožnic
  return DVE_VPRASANJI.test(n.replace(/središče in polmer/i, "središče"));
}

// »a/b·c« je po šolskem dogovoru (a/b)·c, učenec pa z »-1/x·x« pogosto misli -1/(x·x).
// Drugo branje zapre izrecno množenje za ulomkovo črto v imenovalec; sodba velja le, če obe branji dasta isto.
// (?!\d): dolgo število ima eno samo branje, sicer čas iskanja raste eksponentno s številom števk
const ATOM = String.raw`(?:\d+(?:[.,]\d+)?(?!\d)|[a-zA-Zπ]|\((?:[^()]|\([^()]*\))*\))(?:\^(?:-?\d+(?!\d)|[a-zA-Z]|\([^()]*\)))?!?`;
const CLEN = String.raw`(?:√\s*)?${ATOM}(?:(?:√\s*)?${ATOM})*`;
const ZA_ULOMKOM = new RegExp(String.raw`\/\s*(${CLEN}(?:\s*[·*]\s*${CLEN})+)`, "g");
// je za kakšno ulomkovo črto v istem členu (na isti globini oklepajev) izrecno množenje?
function mnozenjeZaUlomkom(s) {
  for (let i = s.indexOf("/"); i >= 0; i = s.indexOf("/", i + 1)) {
    let globina = 0, zacetek = true;
    for (let j = i + 1; j < s.length; j++) {
      const c = s[j];
      if (/\s/.test(c)) continue;
      if (c === "(") globina++;
      else if (c === ")") { if (globina-- === 0) break; }
      // »a/b·c« in »a/b/c«: dvoumno
      else if (globina === 0 && (c === "·" || c === "*" || c === "/")) return true;
      else if (globina === 0 && c === "," && /\d/.test(s[j - 1]) && /\d/.test(s[j + 1] || "")) continue;
      else if (globina === 0 && /[+\-=,;<>≤≥]/.test(c) && !zacetek) break;
      zacetek = false;
    }
  }
  return false;
}
export function drugoBranje(s) {
  if (!mnozenjeZaUlomkom(s)) return s;
  const d = s.replace(ZA_ULOMKOM, (_, veriga) => `/(${veriga})`);
  return mnozenjeZaUlomkom(d) ? null : d;
}

function ena(n, o, veriga = false) {
  const kandidati = DELI.filter(([, , prepozna]) => prepozna(n, o));
  // več delov hkrati: naloga ni enoznačna, raje brez sodbe
  if (kandidati.length !== 1) return null;
  const [[del, sklop, , primerjaj]] = kandidati;
  // zaprti svet: del mora razumeti vsako besedo in vsak podatek naloge
  const besedilo = razumeNalogo(del, n);
  if (besedilo === null) return null;
  try {
    const r = primerjaj(besedilo, o);
    // veriga z isto vrednostjo kot pravi odgovor še ne pokaže pravega postopka (»V = π·3·4 = 12π« za stožec,
    // »k = (3 - 1)/(4 - 2) = 1«, »N = 5! = 120«): pravo število po napačnem obrazcu ni »pravilno«, zato brez sodbe;
    // napačna vrednost na koncu verige ostane napaka
    if (veriga && r.izid === "enako") return null;
    // decimalno število v odgovoru, ki ni natanko pravo, je lahko zaokroženo: brez sodbe (velja za vse dele)
    if (r.izid !== "enako" && /\d[.,]\d/.test(o)) return null;
    return { izid: r.izid, lean: r.lean, razlog: r.razlog, del, sklop };
  } catch (e) {
    if (!(e instanceof Error) || e instanceof TypeError || e instanceof RangeError) {
      stevecBesedila.nepricakovanih++;
      if (process.env.EVKLID_JEDRO_DEBUG) console.warn("[jedro] nepričakovana napaka:", del, e);
    }
    return null;
  }
}

/**
 * Sodba jedra za nalogo v besedilu in končni odgovor: { izid, lean, del, sklop } ali null (brez sodbe).
 * izid: enako (odgovor drži) | napaka | manjka | odvec | oboje.
 */
export function sodbaBesedila(naloga, odgovor) {
  stevecBesedila.klicev++;
  // »×«, »⋅«, »∙« so isto kot »·« (tudi za dvoumni »a/b·c«), »−« (U+2212) isto kot »-«: varovala spodaj berejo surovo besedilo
  const enotno = (s) => String(s || "").trim().replace(/[×⋅∙]/g, "·").replace(/\u2212/g, "-");
  // dolžina surovega vhoda pred vsem drugim (dolga veriga ne sme upočasniti strežnika)
  if (String(naloga || "").length > 600 || String(odgovor || "").length > 300) {
    stevecBesedila.brezSodbe++;
    return null;
  }
  // naraven zapis naloge → kanonični zapis delov jedra; veriga »P = 4/3 π r^3 = 36π«: samo čist račun (predloge.js)
  const n = enotno(preoblikuj(enotno(naloga)));
  const izvirni = enotno(odgovor);
  const o = verigaOdgovora(izvirni);
  const veriga = o !== null && o !== izvirni;
  // veriga: varovali »a/b·c« in »+ -« veljata za cel odgovor, ne le za zadnji člen
  if (veriga && (drugoBranje(izvirni) !== izvirni || /[+-]\s*[+-]/.test(izvirni))) {
    stevecBesedila.brezSodbe++;
    return null;
  }
  // »9!« ali »3i!« na koncu odgovora: klicaj ali fakulteta? brez sodbe
  // »1 + - 2i« (s presledkom) je lahko ±, »x^2 - -x« je nenavaden zapis: brez sodbe v odgovoru in v nalogi
  // besedilna predloga (predloge.js) je cel stavek z enim vprašanjem: »ali« v »dež ali veter« ni drugo vprašanje
  if (!n || o === null || !o || n.length > 600 || o.length > 300 || (vecVprasanj(n) && !prepoznaBesedilno(n)) || /!\s*$/.test(o) || /[+-]\s*[+-]/.test(o) || /[+-]\s*[+-]/.test(n)) {
    stevecBesedila.brezSodbe++;
    return null;
  }
  // obe branji »a/b·c« (naloga in odgovor neodvisno); ob neskladju ali nerazumljenem zapisu brez sodbe
  const n2 = drugoBranje(n), o2 = drugoBranje(o);
  let r = n2 === null || o2 === null ? null : ena(n, o, veriga);
  for (const [a, b] of [[n2, o], [n, o2], [n2, o2]]) {
    if (!r || (a === n && b === o)) continue;
    const r2 = ena(a, b, veriga);
    if (!r2 || r2.izid !== r.izid) r = null;
  }
  // tudi brez verige: »V = 4·π·3^2« (napačen obrazec, prava vrednost) ni »pravilno« (bere se zapis, kot ga je napisal učenec)
  // pri stožnicah je kvadrat števila običajen zapis (»(x - 1)^2 + (y + 2)^2 = 3^2«, »x^2/5^2«)
  const zapis = r?.del === "stoznice" ? o.replace(/(?<![\w^])\d+\s*\^\s*2(?![\d.,])/g, "a") : o;
  if (r && r.izid === "enako" && neporacunano(zapis)) r = null;
  if (!r) {
    stevecBesedila.brezSodbe++;
    return null;
  }
  stevecBesedila.odloceno++;
  return r;
}
