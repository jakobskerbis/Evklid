// Vzdevki v ligah: pridevnik + žival + številka (»Zvedavi Orel 95«). Strežnik (server/igre/leagues.js) jih sestavi, shrani in
// preveri v slovenščini; angleški prikaz nastane šele tu, zato ga vsak vidi v svojem jeziku. Besede se ne smejo ponavljati:
// dva različna vzdevka morata ostati različna tudi v angleščini (test/igre/vzdevek.test.js).
import { contentLanguage } from "./i18n/languages.js";

export const PRIDEVNIKI = [
  ["Hitri", "Swift"], ["Bistri", "Bright"], ["Tihi", "Quiet"], ["Pogumni", "Brave"], ["Modri", "Wise"], ["Zvedavi", "Curious"],
  ["Iskrivi", "Witty"], ["Veseli", "Cheerful"], ["Drzni", "Bold"], ["Zlati", "Golden"], ["Srebrni", "Silver"], ["Spretni", "Nimble"],
  ["Mirni", "Calm"], ["Žareči", "Glowing"], ["Nebesni", "Celestial"], ["Vztrajni", "Tireless"],
];
export const ZIVALI = [
  ["Ris", "Lynx"], ["Sokol", "Falcon"], ["Delfin", "Dolphin"], ["Medved", "Bear"], ["Lisjak", "Fox"], ["Volk", "Wolf"],
  ["Jež", "Hedgehog"], ["Orel", "Eagle"], ["Tiger", "Tiger"], ["Pingvin", "Penguin"], ["Bober", "Beaver"], ["Kit", "Whale"],
  ["Gepard", "Cheetah"], ["Zmaj", "Dragon"], ["Jelen", "Deer"], ["Kozorog", "Ibex"],
];
const P = new Map(PRIDEVNIKI), Z = new Map(ZIVALI);

/** Vzdevek za prikaz v jeziku vmesnika `jezik`. Kar ni sestavljeno iz seznamov, ostane, kot je. */
export function vzdevekZaPrikaz(vzdevek, jezik) {
  if (contentLanguage(jezik) !== "en") return vzdevek;
  const [p, z, n, ...rep] = String(vzdevek ?? "").split(" ");
  return n && !rep.length && P.has(p) && Z.has(z) ? `${P.get(p)} ${Z.get(z)} ${n}` : vzdevek;
}
