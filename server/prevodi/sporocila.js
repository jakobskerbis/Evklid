// Angleška sporočila strežnika (j, 30. 12. 2026). Moduli strežnika pišejo besedila slovensko; v angleščino jih prevede en
// sam vmesnik na izhodu, tik preden odgovor JSON zapusti strežnik. Zato slovenski odgovori ostanejo do bajta enaki, besedila,
// ki jih bere model ali baza, pa ostanejo slovenska.
//
// Jezik: glava X-Evklid-Jezik, ki jo doda public/i18n-osnova.js vsem klicem /api, kadar vmesnik ni slovenski (nameščena
// aplikacija brez glave dobi slovenska besedila kot prej). Slovar: server/prevodi/en/sporocila.json, { slovensko: angleško };
// ⟨1⟩, ⟨2⟩ … so mesta za vrednosti. Imena predmetov, sklopov in tem: server/prevodi/imena.js.
// Novo besedilo za učenca ali starša na strežniku: dodaj vrstico v slovar (test/jezik/sporocila-en.test.js).
import fs from "node:fs";
import { AsyncLocalStorage } from "node:async_hooks";
import { contentLanguage } from "../../public/i18n/languages.js";
import { imeEn } from "./imena.js";
import { jePogovor, pravilaPoti, smePrevesti, streznikovNaslov } from "./polja.js";

export const GLAVA_JEZIKA = "x-evklid-jezik";
const NAJDALJSE = 1200; // daljša besedila niso sporočila (lekcije, pogovori)
// Vsebina z lastnim prevodom in veliki deli: vanje ne gremo. Kaj se sme prevesti, našteva server/prevodi/polja.js.
const PRESKOCI = new Set(["settings", "content", "payload", "messages", "html", "svg", "md", "settings_json", "consent_text", "consent_self"]);

/** "en" ali "sl": jezik, v katerem naj bo odgovor na to zahtevo. */
export function jezikZahteve(req) {
  const h = req?.headers?.[GLAVA_JEZIKA];
  return typeof h === "string" && /^[A-Za-z-]{2,12}$/.test(h) ? contentLanguage(h) : "sl";
}
/** Jezik strani, ki jo brskalnik odpre neposredno (brez glave): ?lang= ali ?l=, sicer jezik brskalnika. */
export function jezikStrani(req) {
  const q = String(req?.query?.lang || req?.query?.l || "");
  if (/^[A-Za-z-]{2,12}$/.test(q)) return contentLanguage(q);
  const prvi = String(req?.headers?.["accept-language"] || "").split(",")[0].split(";")[0].trim().toLowerCase();
  return /^en(?:-|$)/.test(prvi) ? "en" : "sl";
}

let SLOVAR = null;
const PREDPONA = 4;
export function razcleniSlovar(podatki) {
  const natancno = new Map();
  const vzorci = new Map(); // prve črke stalnega dela → vzorci
  const splosni = []; // vzorci, ki se začnejo z vrednostjo
  for (const [sl, en] of Object.entries(podatki)) {
    if (!/⟨\d+⟩/.test(sl)) {
      natancno.set(sl, en);
      continue;
    }
    const mesta = [];
    const re = sl
      .split(/(⟨\d+⟩)/)
      .map((d) => (/^⟨\d+⟩$/.test(d) ? (mesta.push(d), "([\\s\\S]*?)") : d.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")))
      .join("");
    const v = { re: new RegExp(`^${re}$`), mesta, en, stalno: sl.replace(/⟨\d+⟩/g, "").length };
    const zacetek = sl.slice(0, sl.indexOf("⟨"));
    if (zacetek.length >= PREDPONA) {
      const k = zacetek.slice(0, PREDPONA);
      (vzorci.get(k) || vzorci.set(k, []).get(k)).push(v);
    } else splosni.push(v);
  }
  // Najbolj določen vzorec prvi.
  for (const l of [splosni, ...vzorci.values()]) l.sort((a, b) => b.stalno - a.stalno);
  return { natancno, vzorci, splosni };
}
const slovar = () => (SLOVAR ||= razcleniSlovar(JSON.parse(fs.readFileSync(new URL("./en/sporocila.json", import.meta.url), "utf8"))));

const MESECI = ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"];
const MES = { jan: 0, feb: 1, mar: 2, apr: 3, maj: 4, jun: 5, jul: 6, avg: 7, sep: 8, okt: 9, nov: 10, dec: 11 };
/** Vrednost v prevedenem stavku: datumi, zneski in decimalna vejica po angleško, znana besedila prevedena. */
export function vrednostEn(x) {
  const s = String(x);
  const znano = slovar().natancno.get(s) ?? imeEn(s);
  if (znano) return znano;
  return s
    .replace(/(?<!\d)(\d{1,2})\. ?(\d{1,2})\. ?(\d{4})(?!\d)/g, (v, d, m, l) => (m >= 1 && m <= 12 ? `${+d} ${MESECI[m - 1]} ${l}` : v))
    .replace(/(?<!\d)(\d{1,2})\. (jan|feb|mar|apr|maj|jun|jul|avg|sep|okt|nov|dec)[a-z]*\.?(?: (\d{4}))?/g, (_, d, m, l) => `${+d} ${MESECI[MES[m]]}${l ? ` ${l}` : ""}`)
    .replace(/(\d),(\d)/g, "$1.$2");
}
export const zneski = (s) => s.replace(/(?<![\d.])(\d+(?:\.\d+)?)[ \u00a0]€/g, "€$1");

/** Prevod po slovarju (razcleniSlovar) ali null; vrednost(x) prevede vrednosti na mestih ⟨n⟩. */
export function poSlovarju({ natancno, vzorci, splosni }, s, vrednost = vrednostEn) {
  const v = natancno.get(s);
  if (v !== undefined) return v;
  const najdi = (l) => {
    for (const x of l || []) {
      const m = x.re.exec(s);
      if (!m) continue;
      const vrednosti = new Map(x.mesta.map((k, i) => [k, m[i + 1]]));
      return zneski(x.en.replace(/⟨\d+⟩/g, (k) => vrednost(vrednosti.get(k) ?? "")));
    }
    return null;
  };
  return najdi(vzorci.get(s.slice(0, PREDPONA))) ?? (/\p{L}/u.test(s) ? najdi(splosni) : null);
}
/** Prevod enega sporočila; neznano besedilo vrne nespremenjeno. */
export function prevediSporocilo(s, jezik = "en") {
  if (jezik !== "en" || typeof s !== "string" || s.length < 2 || s.length > NAJDALJSE) return s;
  return poSlovarju(slovar(), s) ?? s;
}

/**
 * Kopija odgovora z angleškimi sporočili in imeni iz učnega načrta (izvirnik se ne spremeni: moduli ga lahko hranijo).
 * Prevedejo se samo polja z dovolilnega seznama za pot zahteve (polja.js); uporabnikova besedila ostanejo, kot so.
 */
export function prevediOdgovor(v, jezik = "en", { pot = "" } = {}) {
  if (jezik !== "en") return v;
  const pravila = pravilaPoti(pot);
  const niz = (x, polje, kljuc, oce) => {
    if (jePogovor(pot, polje)) return streznikovNaslov(x, imeEn) ? prevediSporocilo(x) : x;
    if (!smePrevesti(pravila, polje, kljuc, oce)) return x;
    const p = prevediSporocilo(x);
    return p === x ? imeEn(x) ?? x : p;
  };
  const hodi = (x, polje, kljuc, oce, globina) => {
    if (typeof x === "string") return niz(x, polje, kljuc, oce);
    if (!x || typeof x !== "object" || globina > 12 || typeof x.toJSON === "function") return x;
    if (Array.isArray(x)) {
      let nov = null;
      for (let i = 0; i < x.length; i++) {
        const y = hodi(x[i], polje, kljuc, oce, globina + 1);
        if (y !== x[i]) (nov ||= x.slice())[i] = y;
      }
      return nov || x;
    }
    let nov = null;
    for (const k of Object.keys(x)) {
      if (PRESKOCI.has(k)) continue;
      const y = hodi(x[k], polje ? `${polje}.${k}` : k, k, x, globina + 1);
      if (y !== x[k]) (nov ||= { ...x })[k] = y;
    }
    return nov || x;
  };
  return hodi(v, "", "", null, 0);
}

// Jezik zahteve, ki teče: pošta novemu računu brez profila (server/prevodi/posta.js) nima druge sledi o jeziku.
const TEK = new AsyncLocalStorage();
export const jezikTeka = () => TEK.getStore() || "sl";

/** Vmesnik Express pred vsemi potmi: angleški odgovori JSON in kratka besedila za zahteve z glavo jezika. */
export function angleskaSporocila(req, res, next) {
  if (!req.path.startsWith("/api/")) return next();
  if (req.method === "GET") res.vary(GLAVA_JEZIKA);
  if (jezikZahteve(req) !== "en") return next();
  const pot = req.path; // ob izhodu je req.path lahko že drug (vgnezdene poti)
  // Poznejši vmesniki res.json zamenjajo (server/jedro/compress.js compressedJson): prevod ostane zunanja plast, telo pa
  // se prevede enkrat.
  let osnovni = res.json;
  let prevedeno = false;
  const zunanja = (notranja) => function (telo) {
    let v = telo;
    if (!prevedeno) {
      prevedeno = true;
      try {
        v = prevediOdgovor(telo, "en", { pot });
      } catch (e) {
        console.error("[evklid] prevod odgovora:", e?.message || e); // raje slovenski odgovor kot napaka
      }
    }
    return notranja.call(this, v);
  };
  Object.defineProperty(res, "json", { configurable: true, enumerable: true, get: () => zunanja(osnovni), set: (fn) => void (osnovni = fn) });
  TEK.run("en", next);
}
