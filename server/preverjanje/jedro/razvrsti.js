// Skupen vhod jedra za nalogo v besedilu in končni odgovor (j, 9. 12. 2026: »Naj jedro pokriva vsaj 13 sklopov«).
// Nalogo pošlje k delu jedra, ki ga izrecno prepozna (ključne besede in oblika), in vrne njegovo sodbo ali null.
// Napaka dela jedra pomeni »brez sodbe«; nepričakovane napake (TypeError …) se štejejo posebej, da jih vidimo.
// Stikalo EVKLID_JEDRO_BESEDILO=1 (privzeto izklopljeno): dokler ni vklopljeno, tega nihče v aplikaciji ne kliče.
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

export const jedroBesediloOn = () => process.env.EVKLID_JEDRO_BESEDILO === "1";
export const stevecBesedila = { klicev: 0, odloceno: 0, brezSodbe: 0, nepricakovanih: 0 };

// [ime, sklop kataloga, prepozna(naloga, odgovor), primerjaj(naloga, odgovor)]
const DELI = [
  ["stoznice", "4.11", (n) => /krožnic|elips/i.test(n), primerjajStoznico],
  ["analiza", "4.13–4.14", (n) => /odvaj|odvod|stacionarn|ekstrem|∫|tangent\w* na graf/i.test(n), primerjajAnalizo],
  ["zaporedja", "4.12", (n) => /zaporedj|geometrijsk\w* vrst/i.test(n), primerjajZaporedje],
  ["geometrija", "4.8–4.9", (n) => /\b[A-Z]\s*\(|\b[a-z]\s*=\s*\(/.test(n) && /razdalj|razpolovi|vektor|smern|naklon|plo[šs][čc]in\w* trikotnik/i.test(n), primerjajGeometrijo],
  ["telesa", "4.7", (n) => /prostornin|povr[šs]in|plo[šs][čc]in|obseg/i.test(n) && /krogl|\bkrog|kvadrat|pravokotnik|kock|kvad|valj|sto[žz]/i.test(n), primerjajTelo],
  ["parameter", "4.4", (n) => /parametr/i.test(n) || (/\ba\b|\ba[x(]|[x)]a\b/.test(n) && /\bx\b|\dx|x\b/.test(n) && !/[<>≤≥]/.test(n)), primerjajParameter],
  ["sistemi", "4.10.1", (n) => (n.match(/=/g) || []).length >= 2 && /[;]|\sin\s/.test(n) && /y/.test(n), primerjajSistem],
  ["kompleksne", "4.3.4", (n, o) => /(?:\d|\b)i\b/.test(o) && /=\s*0/.test(n), primerjajKompleksno],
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

/**
 * Sodba jedra za nalogo v besedilu in končni odgovor: { izid, lean, del, sklop } ali null (brez sodbe).
 * izid: enako (odgovor drži) | napaka | manjka | odvec | oboje.
 */
export function sodbaBesedila(naloga, odgovor) {
  stevecBesedila.klicev++;
  const n = String(naloga || "").trim();
  const o = String(odgovor || "").trim();
  // »9!« na koncu odgovora: klicaj ali fakulteta? brez sodbe
  // »1 + - 2i« (s presledkom) je v odgovoru lahko ±
  if (!n || !o || n.length > 600 || o.length > 300 || vecVprasanj(n) || /[\d)]\s*!+\s*$/.test(o) || /[+-]\s*[+-]/.test(o)) {
    stevecBesedila.brezSodbe++;
    return null;
  }
  const kandidati = DELI.filter(([, , prepozna]) => prepozna(n, o));
  // več delov hkrati: naloga ni enoznačna, raje brez sodbe
  if (kandidati.length !== 1) {
    stevecBesedila.brezSodbe++;
    return null;
  }
  const [[del, sklop, , primerjaj]] = kandidati;
  // zaprti svet: del mora razumeti vsako besedo in vsak podatek naloge
  const besedilo = razumeNalogo(del, n);
  if (besedilo === null) {
    stevecBesedila.brezSodbe++;
    return null;
  }
  try {
    const r = primerjaj(besedilo, o);
    // decimalno število v odgovoru, ki ni natanko pravo, je lahko zaokroženo: brez sodbe (velja za vse dele)
    if (r.izid !== "enako" && /\d[.,]\d/.test(o)) {
      stevecBesedila.brezSodbe++;
      return null;
    }
    stevecBesedila.odloceno++;
    return { izid: r.izid, lean: r.lean, razlog: r.razlog, del, sklop };
  } catch (e) {
    stevecBesedila.brezSodbe++;
    if (!(e instanceof Error) || e instanceof TypeError || e instanceof RangeError) {
      stevecBesedila.nepricakovanih++;
      if (process.env.EVKLID_JEDRO_DEBUG) console.warn("[jedro] nepričakovana napaka:", del, e);
    }
    return null;
  }
}
