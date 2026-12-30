// Kateri modeli obstajajo: datoteke telesa (velikost in različica za napredek prenosa in predpomnilnik) in modeli iz
// kode po področjih (public/3d/modeli/<podrocje>/index.js, docs/3d.md). Strežnik pove, katera področja že obstajajo
// (server/orodja/tri-d.js), zato uvozimo samo ta; področje, ki ga ni ali se ne naloži, tiho preskočimo.
import { PODROCJA } from "./pogodba.js";
import { jsonAliNic } from "../odgovor.js";

// Seznam datotek in področij (server/orodja/tri-d.js); brez povezave zadnja shranjena kopija (service worker).
let seznamObljuba = null;
export function seznamDatotek() {
  // Neuspeh (npr. minuta izpada med objavo) se ne zapomni: naslednji klic poskusi znova; napaka: true za stran /3d.
  seznamObljuba ||= fetch(new URL("./modeli/seznam.json", import.meta.url).href)
    .then((r) => jsonAliNic(r))
    .catch(() => null)
    .then((j) => {
      if (j) return j;
      seznamObljuba = null;
      return { datoteke: {}, podrocja: [], napaka: true };
    });
  return seznamObljuba;
}

// Seznam modelov po področjih: vsako področje ima svoj public/3d/modeli/<podrocje>/index.js; manjkajoče preskočimo.
// Seznam ima lastnost napaka: true, če seznama ali katerega področja ni bilo mogoče naložiti (povezava).
export async function seznamModelov() {
  const { podrocja = [], napaka = false } = await seznamDatotek();
  let manjka = napaka;
  const vsi = await Promise.all(
    PODROCJA.filter((p) => podrocja.includes(p)).map(async (p) => {
      try {
        const m = await import(new URL(`./modeli/${p}/index.js`, import.meta.url).href);
        return (Array.isArray(m.default) ? m.default : []).map((x) => ({ ...x, podrocje: x.podrocje || p, url: new URL(`./modeli/${p}/${String(x.pot || `${x.id}.js`).replace(/^\.\//, "")}`, import.meta.url).href }));
      } catch {
        manjka = true;
        return [];
      }
    }),
  );
  return Object.assign(vsi.flat(), { napaka: manjka });
}

// Model z id-jem; null, če ga res ni. Če ga ni zaradi povezave (seznam ali datoteka se ni naložila), vrže napako s
// povezava: true (stran /3d pokaže »Ni povezave« in poskusi znova, ne »Ta 3D prikaz ne obstaja«).
export async function naloziModel(id) {
  const seznam = await seznamModelov();
  const x = seznam.find((m) => m.id === id);
  const povezava = () => Object.assign(new Error("povezava"), { povezava: true });
  if (!x) {
    if (seznam.napaka) throw povezava();
    return null;
  }
  let mod;
  try {
    mod = await import(x.url);
  } catch {
    throw povezava();
  }
  if (!mod?.info || typeof mod.zgradi !== "function") return null;
  return mod;
}


// Naprava na dotik: prst je glavni ali vsaj eden od kazalcev, ali zaslon zazna več prstov. iPad s tipkovnico Magic Keyboard,
// sledilno ploščico ali miško javi »pointer: fine«, Safari pa ne pozna deviceMemory, zato samo (pointer: coarse) ni dovolj:
// tak iPad je dobil visoko kakovost in podrobni nabor telesa in mu je zmanjkalo pomnilnika. maxTouchPoints > 1 ga ujame.
// Prenosnik z zaslonom na dotik zato tudi dobi »nizka« (ročno: ?kakovost=visoka).
export function naDotik(nav = typeof navigator !== "undefined" ? navigator : {}, mm = typeof matchMedia === "function" ? matchMedia : null) {
  if ((nav?.maxTouchPoints || 0) > 1) return true;
  if (!mm) return false;
  try {
    return mm("(pointer: coarse)").matches || mm("(any-pointer: coarse)").matches;
  } catch {
    return false;
  }
}

const shranjenaKakovost = () => {
  try {
    return localStorage.getItem("evklid.3d.kakovost");
  } catch {
    return null;
  }
};

// Kakovost 3D (scena.js, graditelji modelov): »visoka« samo na računalniku brez zaslona na dotik; telefon in tablica dobita
// »nizka« (60 sličic na sekundo in pomnilnik pred lepoto). Ročna izbira: ?kakovost=nizka|visoka ali shramba evklid.3d.kakovost.
export function kakovostNaprave() {
  const q = typeof location !== "undefined" ? new URLSearchParams(location.search).get("kakovost") : null;
  const izbrana = q || shranjenaKakovost();
  if (izbrana === "nizka" || izbrana === "visoka") return izbrana;
  const nav = typeof navigator !== "undefined" ? navigator : {};
  const jedra = nav.hardwareConcurrency || 4;
  const pomnilnik = nav.deviceMemory || 8; // Safari in Firefox ga ne poznata
  const lahki = nav.connection?.saveData === true;
  if (lahki || naDotik(nav) || jedra < 4 || pomnilnik < 4) return "nizka";
  return "visoka";
}

// Največ slikovnih točk platna (širina × višina v točkah naprave) na napravi na dotik: 12,9-palčni iPad z gostoto 2 bi
// imel 2732 × 2048 = 5,6 M točk, z učinki (HalfFloat, 4× MSAA, GTAO) več kot 500 MB grafičnega pomnilnika. Gostoto zato
// znižamo, da platno ostane pod mejo, nikoli pa pod 1 (pod točko zaslona bi bila slika zamegljena). Računalnik (dotik
// false) ostane kot prej: polna gostota in MSAA (j: videz na računalniku se ne spremeni).
export const NAJVEC_TOCK = { visoka: 2.5e6, nizka: 1.6e6 };
// Nad tem številom točk sestavljalnik učinkov (scena.js pripraviAO) na napravi na dotik riše brez glajenja MSAA (4× pomnilnik).
export const MSAA_DO_TOCK = 2.1e6;
export function vzorciMSAA(tock, dotik = true) {
  return dotik && tock > MSAA_DO_TOCK ? 0 : 4;
}
export function locljivostPlatna(gostota, w, h, kakovost = "nizka", dotik = true) {
  if (!dotik) return gostota;
  const meja = NAJVEC_TOCK[kakovost] || NAJVEC_TOCK.nizka;
  const ploscina = Math.max(1, w) * Math.max(1, h);
  const g = Math.min(gostota, Math.sqrt(meja / ploscina));
  return Math.max(Math.min(1, gostota), Math.floor(g * 100) / 100);
}

// Ostra mirna slika (scena.js): po MIRNO_MS brez risanja en sam okvir z večjo gostoto, saj sta 1,5 in 1 (samodejna
// kakovost) na telefonu z gostoto 3 vidno zamegljena. Na dotik do 3 znotraj NAJVEC_TOCK (pomnilnik), na računalniku do 2.
// Vrne gostoto ali 0 = pusti sliko: premalo pridobitve (< 15 %), oder brez velikosti ali predrag okvir (čas
// okvirja `casOkvirja` v ms, povečan s številom točk, nad `mejaMs`).
export const MIRNO_MS = 300;
export function gostotaMirne({ dpr = 1, w, h, kakovost = "nizka", dotik = true, gostota, casOkvirja = 0, mejaMs = 250 }) {
  if (!(w > 1 && h > 1 && gostota > 0)) return 0;
  const g = dotik ? locljivostPlatna(Math.min(dpr || 1, 3), w, h, kakovost, dotik) : Math.min(dpr || 1, 2);
  if (!(g >= gostota * 1.15)) return 0;
  return casOkvirja * (g / gostota) ** 2 > mejaMs ? 0 : g;
}

// Čas okvirja za mejo stroška: najkrajši od zadnjih petih razmikov po narisanem okvirju. Povprečje bi si zapomnilo
// prevajanje senčilnikov ob prvem okvirju (2 s) in ostra slika dolgo ne bi prišla.
export function merilecOkvirja(n = 5) {
  const razmiki = [];
  return {
    dodaj: (ms) => {
      if (razmiki.push(ms) > n) razmiki.shift();
    },
    cas: () => (razmiki.length ? Math.min(...razmiki) : 0),
    pobrisi: () => (razmiki.length = 0),
  };
}

// Mapa modelov telesa: podrobni modeli (telo-hd, ~3,9 M trikotnikov, 33,3 MB) samo na računalniku, sicer telo (telefonski
// nabor, ~2,1 M, 21 MB). Pravilo: kakovost »visoka« (samodejno ali ročna izbira) in naprava brez zaslona na dotik
// (naDotik), vsaj 4 GB pomnilnika (ali neznano) in zaslon vsaj 1024 px po daljši strani. Telefon in tablica vedno telo.
export function mapaTelesa({ kakovost, grobKazalec = false, pomnilnik = null, zaslon = 0, varcno = false } = {}) {
  if (kakovost !== "visoka" || grobKazalec || varcno) return "telo";
  if (pomnilnik != null && pomnilnik < 4) return "telo";
  if (!(zaslon >= 1024)) return "telo";
  return "telo-hd";
}
export function mapaTelesaNaprave(kakovost) {
  const nav = typeof navigator !== "undefined" ? navigator : {};
  const scr = typeof screen !== "undefined" ? screen : {};
  return mapaTelesa({ kakovost, grobKazalec: naDotik(nav), pomnilnik: nav.deviceMemory ?? null, zaslon: Math.max(scr.width || 0, scr.height || 0), varcno: nav.connection?.saveData === true });
}
