// Odtis izdane naloge (AUDIT-263). Naloga iz paketa brez povezave in vprašanje kviza v Zapiskih se ob oddaji znova
// sestavita iz (tema, raven, seme). Nov generator teme spremeni žreb, popravek generatorja pa samo nalogo, zato ob
// izdaji zapišemo id generatorja in odtis; če se odtis ob oddaji ne ujema, odgovora ne ocenimo (raje brez sodbe).
import crypto from "node:crypto";
import { generateTask } from "./index.js";

const kratek = (x) => crypto.createHash("sha256").update(x).digest("hex").slice(0, 16);
// Decimalni ostanek zadnjih mest (druga različica Node) ne sme spremeniti odtisa.
const stevilo = (k, v) => (typeof v === "number" && Number.isFinite(v) ? Number(v.toPrecision(12)) : v);

// Odtis izdane naloge v paketu: vprašanje, možnosti in vse, od česar je odvisna sodba (brez razlag napak). Nalogo vedno
// sestavi v slovenščini, ker lahko učenec med izdajo in oddajo zamenja jezik. Samo pravilni indeks ne zadošča: druga
// naloga z istim indeksom bi dala pravo sodbo, v »Moje napake« pa bi prišlo vprašanje, ki ga učenec ni videl.
// null = naloge ni mogoče sestaviti (generatorja ni več ali za to seme ne da naloge).
export function odtisIzdaje(topicId, level, seed, year, generatorId) {
  let task = null;
  try {
    task = generateTask(topicId, level, seed, "sl", year, generatorId);
  } catch {
    return null;
  }
  if (!task) return null;
  const { mistakes, why, ...a } = task.answer;
  return kratek(JSON.stringify([task.text, a], stevilo));
}

// Samo kar učenec vidi (besedilo in možnosti): id kviza gre k odjemalcu, zato odtis ne sme izdati pravilnega odgovora.
export const odtisVprasanja = (task) => kratek(JSON.stringify([task.text, task.answer.options || null]));

// Paketi, izdani pred stolpcem generator (veljajo še 14 dni): katero nalogo je učenec videl, ne vemo zanesljivo v temah,
// ki so od 8. 12. 2026 dobile nov generator (#1587 »…-oblike«, #1590 »…-druge«, dodatne naloge fizike v FIZ-IN) ali
// popravljenega (#1527, #1535, trki, kisline in baze, naboj in izmenični tok 22. 12.). Seznam je preverjen s primerjavo nalog vseh tem med različicami od 8. do 22. 12.
// Generatorjev, kjer se je popravila le oblika ob številu (AUDIT-318, 23. 12.), tu ni: številke, vprašanje in odgovor so isti,
// zato je sodba po stari nalogi še vedno prava, na seznamu pa bi učenec brez razloga ostal brez nje.
// Izdana naloga, ki že ima odtis, pa ob spremenjenem besedilu po objavi ostane brez sodbe (raje nobene kot napačne).
const SPREMENJENI = new Set(["gim-sistemi-dop", "dod-mat-ss12-podatki", "dod-mat-ss34-statistika", "dod-fiz-ss-zrcala-oko", "dod-fiz-ss-kineticna-teorija", "tek-fiz-trki", "dod-kem-ss-kisline-in-baze", "dod-kem-ss-sibke-kisline-in-baze", "dod-kem-ss-titracija", "dod-kem-ss-4-kemijsko-racunanje", "dod-kem-ss-4-splosna-ponovitev", "dod-os-elektricni-naboj", "exi-fiz-alternating-current", "gim-ph-dop", "tek-kem-ph", "uni-ph", "exk-ph",
  // 23. 12. 2026 (AUDIT-277, 279, 302): drugo besedilo ali druga zahtevana natančnost
  "gim-plinska-dop", "dod-fiz-ss-plinska-enacba", "tek-delo-hitrost", "ploscina-trikotnika", "tek-fiz-graf-gibanja", "bio-populacije", "bio-piramida", "dod-kem-ss-1-topnost-raztopin", "exk-mole", "exi-fiz-electric-power", "exi-bio-ecology-calc", "exi-mat-solids", "exi-mat-gst",
  "dod-kem-ss-plini", "tek-fiz-plin", "tek-fiz-energija-izkoristek", "dod-mat-os-kocka-kvader", "mat-ss4-matura-bernoulli",
  // 23. 12. 2026 (AUDIT-320): drug sprejeti odgovor (polovica centa navzgor); tretji generator je »telesa-druge«
  "odstotki", "mat-ss4-matura-anuitete",
  // 1. 1. 2027 (AUDIT-408): brez vzporednic, ki sovpadajo
  "mat-ss1-matura-linearna-funkcija",
  // 2. 1. 2027 (AUDIT-426, 443, 447): brez nemogočega trapeza, brez dveh enakih števil, vrsta sorazmerja po temi
  "dod-mat-os-vrste-stirikotnikov", "dod-mat-os-velika-stevila", "premo-sorazmerje"]);
export const spremenjenGenerator = (generatorId) => /-(oblike|druge)$/.test(generatorId) || SPREMENJENI.has(generatorId);
