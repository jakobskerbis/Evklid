// Zvezek (1. različica; odločitev j 1. 12. 2026): samostojen del Evklida, beležnica s pisalom (knjižnica zvezkov,
// strani karo / črte / prazno, poteze s pritiskom). Odjemalec je public/zvezek/ (naloži se šele ob odprtju).
//
// Vidnost: od 9. 12. 2026 (j) je Zvezek odprt vsem računom s POTRJENIM e-naslovom, ko je EVKLID_ZVEZEK_VSEM=1
// (render.yaml). Sicer (j 1. 12. 2026) samo naslovom na seznamu EVKLID_ZVEZEK_EMAILS (isti razčlenjevalnik kot
// EVKLID_ADMIN_EMAILS); prazen seznam = Zvezek je izklopljen za vse. Za vse
// ostale poti /api/students/:id/zvezek… ne obstajajo: zahteva gre naprej kot neznana pot (404), ne 403, da del ni
// viden. /api/account/status pove le { zvezek: true|false } (server/accounts/index.js).
//
//   GET    /api/students/:id/zvezek                         → { zvezki, meje }
//   POST   /api/students/:id/zvezek            { naslov, predloga, rezultat?, format?, kosi? } → 201 { zvezek } (z eno prazno stranjo)
//   zvezek.format, stran.format (funkcija 30): velikost in lega strani (FORMATI); nova stran dobi format strani, za
//   katero pride, sicer format zvezka
//   PATCH  /api/students/:id/zvezek/:zid       { naslov?, rezultat? }       → { zvezek }
//   zvezek.rezultat (funkcija 5): »vstavi« (privzeto), »predlagaj« (rezultat skrit, dotik ga pokaže) ali »izklop«
//   DELETE /api/students/:id/zvezek/:zid                                    → { ok } (s stranmi v koš)
//   GET    /api/students/:id/zvezek/:zid                                    → { zvezek, strani: [{ …, vsebina }] }
//   POST   /api/students/:id/zvezek/:zid/strani { predloga?, za?, format?, kosi? } → 201 { stran } (za = id strani, za katero;
//          kosi: 1 = neskončna tabla takoj iz kosov, novaStran)
//   PUT    /api/students/:id/zvezek/:zid/strani/:sid { vsebina, razlicica } → { razlicica } ali 409 { razlicica }
//   DELETE /api/students/:id/zvezek/:zid/strani/:sid                        → { ok } (v koš; zadnje strani ni mogoče izbrisati)
//   GET|PUT /api/students/:id/zvezek/:zid/strani/:sid/kosi                   tabla iz kosov (korak 9): server/zvezek-kosi.js
//   POST   /api/students/:id/zvezek/:zid/strani/:sid/premakni { na }        → { strani: [id, …] } (funkcija 9)
//   POST   /api/students/:id/zvezek/:zid/strani/:sid/kopiraj { v? }         → 201 { stran, meje } (v = id zvezka; brez: podvoji)
//   GET    /api/students/:id/zvezek/kos                                     → { zvezki, strani: [{ …, vsebina }], dni }
//   POST   /api/students/:id/zvezek/kos/zvezki/:zid/obnovi                  → { zvezek }
//   POST   /api/students/:id/zvezek/kos/strani/:sid/obnovi                  → { stran, zid }
//   DELETE /api/students/:id/zvezek/kos/zvezki/:zid | kos/strani/:sid | kos → { ok } (za vedno)
//   POST   /api/students/:id/zvezek/namig { image, jezik }                   → { namig } ali { namig: null, code } (Haiku)
//   POST   /api/students/:id/zvezek/skica { image, jezik, vnos, lastnosti }  → { ocena, opis } ali { ocena: null, code }
//   POST   /api/students/:id/zvezek/crkovanje { image, besed }             → { popravki: [{ n, popravek }], popolno } ali { popravki: null, code } (Haiku)
//   POST   /api/students/:id/zvezek/prepis { zid, sid, razlicica, image }   → { besedilo, razlicica } ali { besedilo: null, code }
//   GET    /api/students/:id/zvezek/:zid/prepisi                            → { prepisi: [{ sid, razlicica, besedilo }] }
//   GET    /api/account/zvezek-iskanje                    → { profili: [{ id, ime, pod15, dovoljeno }] } (stikalo starša)
//   POST   /api/account/zvezek-iskanje { student_id, dovoli }               → { ok, dovoljeno }
// Prepis za iskanje (j 9. 12. 2026, »Izklop za <15, starš vklopi«): profil, mlajši od 15 let ali brez znane starosti,
// ga dobi šele, ko ga starš vklopi v zavihku Račun (vzor: glas pri ustnem, server/ustno-api.js). Brez vklopa /prepis
// vrne 403 zvezek_prepis_izklopljen brez klica AI; izklop izbriše že narejene prepise profila.
//   GET    /api/students/:id/zvezek/elementi                                → { elementi: [{ id, ime, vsebina }], najvec }
//   POST   /api/students/:id/zvezek/elementi { ime, vsebina }              → 201 { element } (funkcija 28)
//   DELETE /api/students/:id/zvezek/elementi/:eid                          → { ok }
//
// Vsebina strani (JSON, šifrirana s seal() kot prepis zapiskov; docs/varnost-podatkov.md):
//   { v: 1, poteze: [{ o, b, d, w?, k?, r?, f?, t }], predmeti: [ … ] }  (k: vrsta peresa, 1 nalivno, 2 svinčnik; f: 1 polnilo)  (odjemalec 2. različice pošlje še pr: 1, glej PUT)
//   o = orodje ("pero" | "oznacevalec" | "trak"), b = barva (PERO_BARVE ali pri peresu lastna »#rrggbb«, oznacevalec
//   samo "rumena", trak samo "trak"), w? = širina z drsnika (pero 1–8, označevalnik 6–30; funkcija 7),
//   d = debelina (0 | 1); trak (skrije rešitev, funkcija 3) je vedno ravna poteza (r = 1),
//   r = 1 za poravnano obliko (daljica, pravokotnik, ob ravnilu: brez glajenja in pritiska),
//   t = cela števila [x0, y0, p0, dx, dy, dp, …]: koordinate v četrtinah točke strani (stran je 800 × 1120),
//       prva točka absolutno, ostale kot razlike; p = pritisk 0–100.
//   predmeti: živi predmeti Evklida (2. različica, public/zvezek/evklid.js), zapis brez slike, največ MAX_PREDMETOV:
//     { vrsta: "racun", id, x, y, v, vnos, c, sk? } rezultat ob zapisu (x, y levi rob in sredina vrstice, v višina pisave;
//                                                  sk: 1 = skrit, dokler se ga učenec ne dotakne, funkcija 5)
//     { vrsta: "graf",  id, x, y, w, h, vnos, c, par?, oz?, r3? } graf v okvirju (r3: pogled 3D ploskve) (levi zgornji kot, širina, višina); par: parametri
//                                                  za drsnik (y = a·x²: { a: 1 }), do 3 črke, ne x in y; oz: označene
//                                                  posebne točke (»0ext0«), do 12
//     { vrsta: "korak", id, x, y, v, vnos, pred, c } ocena koraka (pred → vnos), sodba se ob odprtju izračuna znova
//     { vrsta: "namig", id, x, y, v, w, vnos, c } Evklidov namig v robu (vnos = besedilo namiga, w = širina vrstic)
//     { vrsta: "tabela", id, x, y, w, h, vnos, c, xs, s0? } tabela vrednosti (xs = 2–9 vrednosti x, y ob izrisu,
//                                                  s0 širina prvega stolpca)
//     vnos = prepis v zapisu kalkulatorja (do 200 znakov, brez nadzornih znakov), c = 1 decimalna vejica, 0 pika,
//     k = 1 koti v radianih (brez k stopinje).
//   Rezultat in graf strežnik ne hrani: odjemalec ju ob odprtju izračuna znova iz vnosa.
//   ob: [x0, y0, x1, y1] obseg neskončne table (format "neskoncna", obvezen, drugje ga ni; cistOb): poteze in predmeti
//   so v njem (z robom 100 točk), koordinate so lahko negativne. Zapis mora imeti pf: 3 (sicer zvezek_posodobi).
// Koš (funkcija 4 iz seznama 50): izbrisan zvezek ali stran dobi čas izbrisa (izbrisan) in ostane KOS_DNI dni, da ga
// učenec vrne; nato se izbriše za vedno (ob zagonu, vsakih 6 ur in ob ogledu koša). Koš ne šteje v meje zvezkov, strani
// in prostora; sam ima enake meje (ko jih preseže, se najprej za vedno izbriše najstarejše v košu). Vrnitev preveri meje.
// Čas izbrisa ima milisekunde, da je vrstni red v košu jasen tudi ob več izbrisih v isti sekundi.
// Sinhronizacija: vsaka stran ima različico. Zapis na staro različico se zavrne (409); odjemalec obdrži obe kopiji.
import express from "express";
import { seal, unseal } from "./varnost/crypto-polje.js";
import { emailList } from "./accounts/pilot-meja.js";
import { namigZvezka, skicaZvezka, prepisStraniZvezka, crkovanjeZvezka, OCR_MODEL } from "./instruktor/claude.js";
import { imageCallReserveUsd } from "./poraba/meje-ai.js";
import { temaNaloge, podobnaNaloga, TEMA } from "./zvezek-vaja.js";
import { VOICE_AGE } from "./orodja/ustno-api.js";
import { audit } from "./varnost/dnevnik-dostopov.js";
import { mountKosi } from "./zvezek-kosi.js";

// matematični papirji (funkcija 8): isti seznam kot PAPIRJI v public/zvezek/oblike.js
export const PREDLOGE = ["karo", "sirok", "mm", "tocke", "koord", "stolpca", "crte", "prazno", "cornell", "plan", "lab"]; // public/zvezek/oblike.js PAPIRJI (predloge strani: funkcija 25)
const PREDLOGE_STRANI = ["cornell", "plan", "lab"]; // public/zvezek/oblike.js PREDLOGE_STRANI: narisane za A4 pokončno
export const KOS_DNI = 30;
// Zgodovina različic strani (funkcija 35): ob zapisu se prejšnja vsebina shrani kot različica, če je zadnja starejša od
// minut ali če zapis odstrani večino strani (napačno brisanje, sinhronizacija). Hramba kot koš (KOS_DNI).
export const RAZLICICE = Object.freeze({ naStran: 20, minut: 15, brisMinut: 2, dni: KOS_DNI, delez: 1 / 3, velikBrisB: 2000 });
export const REZULTAT = ["vstavi", "predlagaj", "izklop"];
// Barve, ki jih zapiše učenec. Zelena je pridržana za dodatke Evklida (public/zvezek/evklid.js): ti pridejo kot živi
// predmeti s svojo potjo, zato je med potezami učenca strežnik ne sprejme.
export const PERO_BARVE = ["modra", "grafit", "rdeca", "crna", "svetlomodra", "turkizna", "vijolicna", "roza", "oranzna", "rjava"];
// lastna barva peresa (funkcija 7) in širina z drsnika (public/zvezek/poteza.js SIRINE)
const LASTNA_BARVA = /^#[0-9a-f]{6}$/;
// Zelena je Evklidova (ZELENA v public/zvezek/poteza.js): lastna barva peresa ji ne sme biti podobna (ista meja kot
// podobnaZeleni na odjemalcu).
function podobnaZeleni(hex) {
  const [r, g, b] = [1, 3, 5].map((i) => parseInt(hex.slice(i, i + 2), 16) / 255);
  const max = Math.max(r, g, b), min = Math.min(r, g, b), l = (max + min) / 2, d = max - min;
  if (!d) return false;
  const s = d / (1 - Math.abs(2 * l - 1));
  const h = max === r ? 60 * (((g - b) / d) % 6) : max === g ? 60 * ((b - r) / d + 2) : 60 * ((r - g) / d + 4);
  const hue = (h + 360) % 360;
  return hue >= 85 && hue <= 170 && s > 0.25 && l > 0.12 && l < 0.8;
}
const SIRINE = { pero: [1, 8], oznacevalec: [6, 30] };
const OZN_BARVE = ["rumena"];
export const STRAN_W = 800;
export const STRAN_H = 1120;
// Velikost in lega strani (funkcija 30; public/zvezek/poteza.js FORMATI): [širina, višina] v točkah strani. A4 je
// 800 × 1120 (karo 5 mm), A5 je polovica A4 na isti merili (na celih kvadratkih), široka 16 : 10. Tabla (ideja 44):
// velika ležeča ploskev 4 : 3 brez delitve na strani (za miselne vzorce in skice), ≈ 8,5 strani A4. Neskončna tabla
// (načrt neskoncna-tabla-nacrt.md): [W, H] je začetni obseg, pravi je v vsebini (ob, cistOb).
export const FORMATI = { a4: [800, 1120], a4l: [1120, 800], a5: [560, 800], a5l: [800, 560], siroka: [1280, 800], tabla: [3200, 2400], neskoncna: [3200, 2400] };
// vsebina se preveri v mejah največje strani (vsebina ne ve, na kateri strani je); tabla ima svoje meje (cistaVsebina
// z obliko strani), da druge strani ne sprejmejo potez daleč čez rob; neskončna tabla ima velikost predmetov kot tabla,
// lego pa v obsegu ob
const VELIKI = ["tabla", "neskoncna"];
export const MAX_W = Math.max(...Object.entries(FORMATI).filter(([f]) => !VELIKI.includes(f)).map(([, f]) => f[0]));
export const MAX_H = Math.max(...Object.entries(FORMATI).filter(([f]) => !VELIKI.includes(f)).map(([, f]) => f[1]));
export const mejeVsebine = (format) => (VELIKI.includes(format) ? FORMATI[format] : [MAX_W, MAX_H]);
// Obseg neskončne table (public/zvezek/poteza.js cistOb): ob = [x0, y0, x1, y1] v točkah strani, cela števila na mreži
// KARO (20), |koordinata| ≤ OB_MAX, vsaj OB_MIN × OB_MIN (800 × 800). Meja le prepreči nesmiselne vrednosti; vsebino
// omeji velikost strani (meje().stranB).
export const KARO = 20;
export const OB_MAX = 16000;
export const OB_MIN = 800;
export const cistOb = (ob) =>
  Array.isArray(ob) && ob.length === 4 && ob.every((v) => Number.isInteger(v) && Math.abs(v) <= OB_MAX && v % KARO === 0) && ob[2] - ob[0] >= OB_MIN && ob[3] - ob[1] >= OB_MIN ? ob.slice() : null;
// pf zapisa (celo število, starejši odjemalci 1 ali 2, brez = 0); novejši pf pozna vse starejše
const pfZapisa = (raw) => (Number.isInteger(raw?.pf) && raw.pf > 0 ? raw.pf : 0);
const cistFormat = (f, privzeto = "a4") => (Object.hasOwn(FORMATI, f) ? f : privzeto);
const MAX_NASLOV = 80;
export const MAX_POTEZ = 6000; // na stran (odjemalec: public/zvezek/poteza.js MAX_POTEZ)
export const MAX_TOCK = 4000; // na potezo (odjemalec daljše poteze razdeli: poteza.js razdeli)
const env = (k, d) => {
  const n = Number(process.env[k]);
  return Number.isFinite(n) && n > 0 ? n : d;
};
// Meje na profil (disk na Renderju ima 1 GB, v njem tudi baza in kopije): število zvezkov, strani, velikost strani in
// skupna velikost vseh strani. Telo zahteve za stran ima svojo mejo (server/app.js, 1 MB).
export const meje = () => ({
  zvezki: env("EVKLID_ZVEZEK_ZVEZKI", 50),
  strani: env("EVKLID_ZVEZEK_STRANI", 150),
  stranB: env("EVKLID_ZVEZEK_STRAN_B", 512_000),
  skupajB: env("EVKLID_ZVEZEK_SKUPAJ_B", 15_000_000),
});

// Zvezek je odprt računu s potrjenim e-naslovom: vsem, ko je EVKLID_ZVEZEK_VSEM=1 (j 9. 12. 2026, render.yaml),
// sicer samo naslovom na seznamu EVKLID_ZVEZEK_EMAILS. Oboje se prebere ob vsakem klicu: vrnitev je EVKLID_ZVEZEK_VSEM=0.
export function zvezekOdprt(parent, okolje = process.env) {
  if (!parent || parent.is_guest || !parent.email_verified_at) return false;
  if (String(okolje.EVKLID_ZVEZEK_VSEM || "").trim() === "1") return true;
  const seznam = emailList(okolje.EVKLID_ZVEZEK_EMAILS);
  return seznam.length > 0 && seznam.includes(String(parent.email || "").trim().toLowerCase());
}
export const ZVEZEK_POT = /^\/api\/students\/[^/]+\/zvezek(\/|$)/i;

const celo = (v, min, max) => Number.isInteger(v) && v >= min && v <= max;
const stevilo = (v, min, max) => typeof v === "number" && Number.isFinite(v) && v >= min && v <= max;
const z1 = (v) => Math.round(v * 10) / 10;

// Živi predmeti Evklida na strani (public/zvezek/evklid.js ZIVI_PREDMETI, MAX_PREDMETOV, MAX_VNOS).
export const ZIVI_PREDMETI = ["racun", "graf", "korak", "namig", "tabela", "naloga", "foto", "vaja", "oznaka", "povezava", "tisk"];
export const MAX_PREDMETOV = 60;
export const CILJ_POVEZAVE = /^(s:[1-9]\d{0,11}|l:[A-Z]{2,6}-[A-Z0-9-]{1,20}\/[a-z0-9-]{1,120})$/; // public/zvezek/povezave.js CILJ
export const OZNAKE_ZAPISOV = ["ponovi", "vprasaj", "pomembno"]; // public/zvezek/oznake.js OZNAKE
export const MAX_VNOS = 200;
// Preveri skico: lastnosti grafa so le vrstice, ki jih sestavi public/zvezek/evklid.js lastnostiGrafa.
export const VRSTICE_LASTNOSTI = /^(funkcija: |definirana za |ničle: |ničel na x |presečišče z osjo y: |os y: |minimum: |maksimum: |navpična asimptota: |levo \(x = )[^\u0000-\u001f\u007f]*$/;
// Očisti en predmet: samo znana polja v mejah strani; drugače null (stran se zavrne). [MAX_W, MAX_H] omeji velikost,
// [X0, Y0, X1, Y1] lego (obsegVsebine: neskončna tabla ima lahko negativno izhodišče), privzeto [0, 0, MAX_W, MAX_H].
export function cistPredmet(p, [MAX_W, MAX_H] = mejeVsebine(), [X0, Y0, X1, Y1] = [0, 0, MAX_W, MAX_H]) {
  if (!p || typeof p !== "object" || Array.isArray(p) || !ZIVI_PREDMETI.includes(p.vrsta)) return null;
  if (typeof p.id !== "string" || !/^[a-z0-9]{1,24}$/i.test(p.id)) return null;
  if (typeof p.vnos !== "string" || !p.vnos.trim() || p.vnos.length > MAX_VNOS || /[\u0000-\u001f\u007f]/.test(p.vnos)) return null;
  if (!(p.c === 0 || p.c === 1)) return null;
  if (!stevilo(p.x, X0 - 100, X1 + 100) || !stevilo(p.y, Y0 - 100, Y1 + 100)) return null;
  if (p.k !== undefined && p.k !== 0 && p.k !== 1) return null;
  const osnova = { vrsta: p.vrsta, id: p.id, x: z1(p.x), y: z1(p.y), vnos: p.vnos, c: p.c, ...(p.k === 1 ? { k: 1 } : {}) };
  if (p.vrsta === "racun") return stevilo(p.v, 8, 120) && (p.sk === undefined || p.sk === 1) ? { ...osnova, v: z1(p.v), ...(p.sk === 1 ? { sk: 1 } : {}) } : null;
  // natisnjen zapis (funkcija 31): v = velikost pisave, b = barva črnila kot pri peresu (ne Evklidova zelena)
  if (p.vrsta === "tisk") {
    const b = typeof p.b === "string" && (PERO_BARVE.includes(p.b) || (LASTNA_BARVA.test(p.b) && !podobnaZeleni(p.b)));
    return b && stevilo(p.v, 8, 120) ? { ...osnova, v: z1(p.v), b: p.b } : null;
  }
  // korak (preveri korak): vnos je vrstica »potem«, pred vrstica »prej«
  if (p.vrsta === "korak") {
    const pred = typeof p.pred === "string" && p.pred.trim() && p.pred.length <= MAX_VNOS && !/[\u0000-\u001f\u007f]/.test(p.pred);
    return pred && stevilo(p.v, 8, 120) ? { ...osnova, pred: p.pred, v: z1(p.v) } : null;
  }
  // naloga na strani (ideja 12): vnos »<pola>#<naloga>«, w × h, tocke = { del: točke } (učenec si jih šteje sam)
  if (p.vrsta === "naloga") {
    const tocke = p.tocke === undefined ? undefined : cistiTockeNaloge(p.tocke);
    if (!NALOGA_VNOS.test(p.vnos) || tocke === null || !(stevilo(p.w, 100, MAX_W) && stevilo(p.h, 40, MAX_H))) return null;
    // m: velika naloga, pomanjšana na višino strani (odstotki)
    if (!(p.m === undefined || celo(p.m, 30, 99))) return null;
    // pola v zvezku (funkcija 13): pz 1 = točkovnik zaklenjen do oddaje, 2 = pola oddana; zc = začetek (minute od 1970)
    if (!(p.pz === undefined || p.pz === 1 || p.pz === 2)) return null;
    if (!(p.zc === undefined || (p.pz !== undefined && Number.isInteger(p.zc) && p.zc >= 0 && p.zc <= 1e9))) return null;
    return { ...osnova, w: z1(p.w), h: z1(p.h), ...(p.m !== undefined ? { m: p.m } : {}), ...(tocke ? { tocke } : {}), ...(p.pz ? { pz: p.pz } : {}), ...(p.zc !== undefined ? { zc: p.zc } : {}) };
  }
  // naloga s fotografije (ideja 13): besedilo (prepis Evklida, do 3000 znakov, z novimi vrsticami), vnos je kratek
  // povzetek (opis za bralnik zaslona); sl = naloga ima sliko, ki je prepis ne nadomesti
  if (p.vrsta === "foto") {
    if (!pravoBesedilo(p.besedilo) || !(stevilo(p.w, 100, MAX_W) && stevilo(p.h, 40, MAX_H)) || !(p.sl === undefined || p.sl === 1)) return null;
    if (!(p.m === undefined || celo(p.m, 30, 99))) return null;
    return { ...osnova, w: z1(p.w), h: z1(p.h), ...(p.m !== undefined ? { m: p.m } : {}), besedilo: p.besedilo, ...(p.sl === 1 ? { sl: 1 } : {}) };
  }
  // podobna naloga za vajo (funkcija 14): vnos = ime teme, besedilo naloge, resitev in odgovor (pokaže ju učenec),
  // tema = tema Vadnice za »Še ena podobna« (server/zvezek-vaja.js)
  if (p.vrsta === "vaja") {
    if (!pravoBesedilo(p.besedilo) || !pravoBesedilo(p.resitev) || !(stevilo(p.w, 100, MAX_W) && stevilo(p.h, 40, MAX_H))) return null;
    if (typeof p.tema !== "string" || !TEMA.test(p.tema) || !(p.odgovor === undefined || (pravoBesedilo(p.odgovor) && p.odgovor.length <= 300 && !p.odgovor.includes("\n")))) return null;
    if (!(p.m === undefined || celo(p.m, 30, 99))) return null;
    return { ...osnova, w: z1(p.w), h: z1(p.h), ...(p.m !== undefined ? { m: p.m } : {}), besedilo: p.besedilo, resitev: p.resitev, ...(p.odgovor !== undefined ? { odgovor: p.odgovor } : {}), tema: p.tema };
  }
  // povezava (funkcija 24): vnos = ime ob nastanku, cilj = »s:<id strani>« ali »l:<id teme>«, ob kot pri oznaki
  if (p.vrsta === "povezava") {
    const ob = p.ob === undefined ? undefined : Array.isArray(p.ob) && p.ob.length === 4 && stevilo(p.ob[0], X0 - 100, X1 + 100) && stevilo(p.ob[2], X0 - 100, X1 + 100) && stevilo(p.ob[1], Y0 - 100, Y1 + 100) && stevilo(p.ob[3], Y0 - 100, Y1 + 100) && p.ob[2] > p.ob[0] && p.ob[3] > p.ob[1] ? p.ob.map(z1) : null;
    return typeof p.cilj === "string" && CILJ_POVEZAVE.test(p.cilj) && stevilo(p.v, 8, 120) && ob !== null ? { ...osnova, v: z1(p.v), cilj: p.cilj, ...(ob ? { ob } : {}) } : null;
  }
  // oznaka zapisa (funkcija 23): vnos = vrsta oznake, v = višina značke, ob = označeni del strani [x0, y0, x1, y1]
  if (p.vrsta === "oznaka") {
    const ob = p.ob === undefined ? undefined : Array.isArray(p.ob) && p.ob.length === 4 && stevilo(p.ob[0], X0 - 100, X1 + 100) && stevilo(p.ob[2], X0 - 100, X1 + 100) && stevilo(p.ob[1], Y0 - 100, Y1 + 100) && stevilo(p.ob[3], Y0 - 100, Y1 + 100) && p.ob[2] > p.ob[0] && p.ob[3] > p.ob[1] ? p.ob.map(z1) : null;
    return OZNAKE_ZAPISOV.includes(p.vnos) && stevilo(p.v, 8, 120) && ob !== null ? { ...osnova, v: z1(p.v), ...(ob ? { ob } : {}) } : null;
  }
  // namig: besedilo v vrsticah širine w
  if (p.vrsta === "namig") return stevilo(p.v, 8, 120) && stevilo(p.w, 40, MAX_W) ? { ...osnova, v: z1(p.v), w: z1(p.w) } : null;
  // tabela vrednosti (ideja 8): xs = 2–9 vrednosti x, y se izračunajo ob izrisu; par kot pri grafu
  if (p.vrsta === "tabela") {
    const xs = Array.isArray(p.xs) && p.xs.length >= 2 && p.xs.length <= MAX_STOLPCEV && p.xs.every((v) => stevilo(v, -1e6, 1e6)) ? p.xs.slice() /* brez zaokroževanja: pol tan(7x) pri 90/7° ostane pol */ : null;
    const par = p.par === undefined ? undefined : cistiParametri(p.par);
    if (!xs || par === null || !(stevilo(p.w, 40, MAX_W) && stevilo(p.h, 20, 200))) return null;
    if (p.s0 !== undefined && !stevilo(p.s0, 20, 400)) return null;
    return { ...osnova, w: z1(p.w), h: z1(p.h), xs, ...(p.s0 !== undefined ? { s0: z1(p.s0) } : {}), ...(par ? { par } : {}) };
  }
  if (!(stevilo(p.w, 80, MAX_W) && stevilo(p.h, 60, MAX_H))) return null;
  // graf s parametri (drsnik na grafu, ideja 6): par = { a: 1.5 }, do 3 črke (ne x, y), na 4 decimalke
  // oz: označene posebne točke grafa (točke na grafu, ideja 7), do 12 ključev kot »0ext0«
  const oz = p.oz === undefined ? undefined : cistiOznake(p.oz);
  if (oz === null) return null;
  // r3: pogled 3D grafa ploskve (ideja 39) [zasuk −180–180, nagib 0–85] v celih stopinjah
  const r3 = p.r3 === undefined ? undefined : Array.isArray(p.r3) && p.r3.length === 2 && Number.isInteger(p.r3[0]) && Number.isInteger(p.r3[1]) && p.r3[0] >= -180 && p.r3[0] <= 180 && p.r3[1] >= 0 && p.r3[1] <= 85 ? [p.r3[0], p.r3[1]] : null;
  if (r3 === null) return null;
  const graf = { ...osnova, w: z1(p.w), h: z1(p.h), ...(oz ? { oz } : {}), ...(r3 ? { r3 } : {}) };
  if (p.par === undefined) return graf;
  const par = cistiParametri(p.par);
  return par ? { ...graf, par } : null;
}
const MAX_OZNAK = 12;
const MAX_STOLPCEV = 9; // tabela vrednosti
// Naloga s fotografije (public/zvezek/naloga.js MAX_BESEDILA): kot prepis branja naloge (server/scan.js MAX_TASK_TEXT).
export const MAX_BESEDILA = 3000;
const pravoBesedilo = (v) => typeof v === "string" && !!v.trim() && v.length <= MAX_BESEDILA && !/[\u0000-\u0008\u000b-\u001f\u007f]/.test(v);
// Naloga na strani (public/zvezek/naloga.js NALOGA_VNOS): pola in naloga; točke po delih (»a« … ali »-«), cela 0–20.
export const NALOGA_VNOS = /^([A-Za-z0-9-]{3,80})#((?:\d+-)?[A-Z]?\d{1,3})$/;
export function cistiTockeNaloge(t) {
  if (!t || typeof t !== "object" || Array.isArray(t)) return null;
  const e = Object.entries(t);
  if (!e.length || e.length > 12 || !e.every(([k, v]) => /^(?:[a-z]|-)$/.test(k) && celo(v, 0, 20))) return null;
  return Object.fromEntries(e);
}
function cistiOznake(oz) {
  const prav = (k) => typeof k === "string" && /^\d(?:ext|int|root|yint)\d{1,2}$/.test(k);
  if (!Array.isArray(oz) || !oz.length || oz.length > MAX_OZNAK || !oz.every(prav) || new Set(oz).size !== oz.length) return null;
  return oz.slice();
}
const MAX_PARAMETROV = 3;
function cistiParametri(par) {
  if (!par || typeof par !== "object" || Array.isArray(par)) return null;
  const e = Object.entries(par);
  if (!e.length || e.length > MAX_PARAMETROV || e.some(([l, v]) => !/^(?!r$)[a-wzA-WZ]$/.test(l) || !stevilo(v, -1e6, 1e6))) return null;
  return Object.fromEntries(e.map(([l, v]) => [l, Math.round(v * 1e4) / 1e4]));
}

// Preveri in očisti vsebino strani; vrne { json } ali { napaka }.
export function cistaVsebina(raw, { stranB = meje().stranB, format = "a4" } = {}) {
  const [MAX_W, MAX_H] = mejeVsebine(format);
  if (!raw || typeof raw !== "object" || raw.v !== 1 || !Array.isArray(raw.poteze)) return { napaka: "Stran ni v pravilni obliki." };
  // obseg: neskončna tabla ga zahteva (veljaven ob), druge strani ga nimajo; poteze in predmeti v njem z robom
  let ob;
  if (format === "neskoncna") {
    ob = cistOb(raw.ob);
    if (!ob) return { napaka: "Stran ni v pravilni obliki." };
  } else if (raw.ob !== undefined) return { napaka: "Stran ni v pravilni obliki." };
  const [X0, Y0, X1, Y1] = ob || [0, 0, MAX_W, MAX_H];
  // prva točka je absolutna, ostale razlike (obe največ čez ves obseg z robom)
  const X_MAX = Math.max(Math.abs(X0), Math.abs(X1), X1 - X0) * 4 + 800, Y_MAX = Math.max(Math.abs(Y0), Math.abs(Y1), Y1 - Y0) * 4 + 800;
  if (raw.poteze.length > MAX_POTEZ) return { napaka: "Na strani je preveč potez." };
  if (raw.predmeti !== undefined && !(Array.isArray(raw.predmeti) && raw.predmeti.length <= MAX_PREDMETOV)) return { napaka: "Stran ni v pravilni obliki." };
  const predmeti = [];
  for (const p of raw.predmeti || []) {
    const c = cistPredmet(p, [MAX_W, MAX_H], [X0, Y0, X1, Y1]);
    if (!c) return { napaka: "Stran ni v pravilni obliki." };
    predmeti.push(c);
  }
  const poteze = [];
  for (const p of raw.poteze) {
    if (!p || typeof p !== "object") return { napaka: "Poteza ni v pravilni obliki." };
    const barve = p.o === "pero" ? PERO_BARVE : p.o === "oznacevalec" ? OZN_BARVE : p.o === "trak" ? ["trak"] : null;
    const barvaOk = barve && (barve.includes(p.b) || (p.o === "pero" && typeof p.b === "string" && LASTNA_BARVA.test(p.b) && !podobnaZeleni(p.b)));
    if (!barvaOk || !(p.d === 0 || p.d === 1) || (p.o === "trak" && p.r !== 1)) return { napaka: "Poteza ni v pravilni obliki." };
    if (p.w !== undefined && !(SIRINE[p.o] && Number.isFinite(p.w) && p.w >= SIRINE[p.o][0] && p.w <= SIRINE[p.o][1])) return { napaka: "Poteza ni v pravilni obliki." };
    // vrsta peresa (funkcija 20): 1 nalivno, 2 svinčnik; brez nje kemični
    if (p.k !== undefined && !(p.o === "pero" && (p.k === 1 || p.k === 2))) return { napaka: "Poteza ni v pravilni obliki." };
    // polnilo (funkcija 21): samo raven lik peresa
    if (p.f !== undefined && !(p.f === 1 && p.o === "pero" && p.r === 1)) return { napaka: "Poteza ni v pravilni obliki." };
    const t = p.t;
    if (!Array.isArray(t) || t.length < 3 || t.length % 3 || t.length > 3 * MAX_TOCK) return { napaka: "Poteza ni v pravilni obliki." };
    // Vsaka točka (vsota razlik) na strani z robom 100 točk, pritisk 0–100.
    let x = 0, y = 0, pr = 0;
    for (let i = 0; i < t.length; i += 3) {
      if (!celo(t[i], -X_MAX, X_MAX) || !celo(t[i + 1], -Y_MAX, Y_MAX) || !celo(t[i + 2], -100, 100)) return { napaka: "Poteza ni v pravilni obliki." };
      x += t[i];
      y += t[i + 1];
      pr += t[i + 2];
      if (x < X0 * 4 - 400 || x > X1 * 4 + 400 || y < Y0 * 4 - 400 || y > Y1 * 4 + 400 || pr < 0 || pr > 100) return { napaka: "Poteza ni v pravilni obliki." };
    }
    poteze.push({ o: p.o, b: p.b, d: p.d, ...(p.w !== undefined ? { w: Math.round(p.w * 10) / 10 } : {}), ...(p.k !== undefined ? { k: p.k } : {}), ...(p.r === 1 ? { r: 1 } : {}), ...(p.f === 1 ? { f: 1 } : {}), t: t.slice() });
  }
  // jeziček strani (ideja 16): ime (do 40 znakov) in barva 0–5; pj: 1 = odjemalec pozna jezičke
  let jz;
  if (raw.jz !== undefined) {
    jz = cistJezicek(raw.jz);
    if (!jz) return { napaka: "Stran ni v pravilni obliki." };
  }
  const json = JSON.stringify({ v: 1, ...(ob ? { ob } : {}), poteze, predmeti, ...(jz ? { jz } : {}) });
  if (json.length > stranB) return { napaka: "Stran je prevelika. Nadaljuj na novi strani.", koda: "zvezek_stran_velika" };
  // pr: 1 = odjemalec pozna predmete (2. različica). Starejši odjemalec (odprt zavihek, vrsta na napravi) vedno pošlje
  // predmeti: [] in bi jih ob vsaki potezi izbrisal; zato PUT njegovemu zapisu pusti shranjene predmete.
  // pf: 1 = odjemalec pozna velikost strani (funkcija 30); starejši bi poteze ležeče ali široke strani stisnil na A4.
  // pf: 2 = pozna tudi tablo (ideja 44), pf: 3 = pozna tudi neskončno tablo (obseg ob); vsak pozna tudi starejše
  const pf = pfZapisa(raw);
  return { json, poznaPredmete: raw.pr === 1, poznaJezicek: raw.pj === 1, poznaFormat: pf >= 1, poznaTablo: pf >= 2, poznaNeskoncno: pf >= 3, poznaTisk: raw.pt === 1 };
}
// Jeziček strani (public/zvezek/kazalo.js cistJezicek): ime brez krmilnih znakov, barva 0–5.
export const MAX_JEZICEK = 40;
export function cistJezicek(jz) {
  if (!jz || typeof jz !== "object" || Array.isArray(jz)) return null;
  const ime = typeof jz.ime === "string" ? jz.ime.replace(/\s+/g, " ").trim() : "";
  if (!ime || ime.length > MAX_JEZICEK || /[\u0000-\u001f\u007f]/.test(ime) || !celo(jz.b, 0, 5)) return null;
  return { ime, b: jz.b };
}
const PRAZNA = JSON.stringify({ v: 1, poteze: [], predmeti: [] });
// prazna stran danega formata: neskončna tabla z začetnim obsegom
const prazna = (format) => (format === "neskoncna" ? JSON.stringify({ v: 1, ob: [0, 0, ...FORMATI.neskoncna], poteze: [], predmeti: [] }) : PRAZNA);
// Elementi (funkcija 28): shranjen naris učenca (samo poteze peresa in označevalca, levi zgornji kot v 0, 0) za ponovno
// rabo na kateri koli strani. Meje: število na profil, potez in znakov na element (public/zvezek/elementi.js).
export const MAX_ELEMENTOV = 40;
export const MAX_ELEMENT_POTEZ = 800;
export const MAX_ELEMENT_B = 48_000;
export const MAX_IME_ELEMENTA = 40;
export function cistElement(raw) {
  const ime = typeof raw?.ime === "string" ? raw.ime.replace(/\s+/g, " ").trim() : "";
  if (!ime || ime.length > MAX_IME_ELEMENTA || /[\u0000-\u001f\u007f]/.test(ime)) return { napaka: "Element potrebuje ime.", koda: "zvezek_element_ime" };
  const v = raw?.vsebina;
  if (!v || typeof v !== "object" || !Array.isArray(v.poteze) || !v.poteze.length || v.poteze.length > MAX_ELEMENT_POTEZ || v.poteze.some((p) => p?.o === "trak") || v.predmeti?.length || v.jz !== undefined)
    return { napaka: "Element ni v pravilni obliki.", koda: "zvezek_element" };
  const c = cistaVsebina({ v: 1, poteze: v.poteze, predmeti: [] }, { stranB: MAX_ELEMENT_B });
  if (c.napaka) return { napaka: c.koda === "zvezek_stran_velika" ? "Element je prevelik." : c.napaka, koda: c.koda === "zvezek_stran_velika" ? "zvezek_element_velik" : "zvezek_element" };
  return { ime, json: c.json };
}
// Ime zvezka: samo besedilo (drugo, npr. seznam ali predmet, je neveljavno in da prazno ime → 400).
const cistNaslov = (v) => (typeof v === "string" ? v.replace(/\s+/g, " ").trim().slice(0, MAX_NASLOV) : "");
// Id iz telesa zahteve: celo število ali niz števk; drugo je neveljavno (NaN).
const idTelesa = (v) => (Number.isSafeInteger(v) && v > 0 ? v : typeof v === "string" && /^\d{1,15}$/.test(v) ? Number(v) : NaN);

// Namig v robu (ideja 3): največ NAMIG_MAX namigov v minuti na profil (odjemalec ga sproži le z gumbom).
const NAMIG_MAX = 6;
// Preveri črkovanje (ideja 48): največ toliko besed v enem izboru (odjemalec jih oštevilči na sliki)
export const MAX_BESED_CRKOVANJA = 80;
// Prepis rokopisa za iskanje (ideja 15): odjemalec ga zahteva sam za spremenjene strani, največ PREPIS_MAX v minuti.
const PREPIS_MAX = 12;
// Neskončna tabla (odločitev 6, j 18. 12. 2026): rokopis gre v največ PREPIS_IZREZOV izrezih (public/zvezek/poteza.js
// NAJVEC_IZREZOV), vsak izrez je en klic AI (v omejitvi PREPIS_MAX in v mesečni meji porabe). Druge strani: ena slika.
export const PREPIS_IZREZOV = 4;
export function mountZvezek(app, store, { loadStudent, usage = null, accounts = null, namigFn = namigZvezka, skicaFn = skicaZvezka, prepisFn = prepisStraniZvezka, crkovanjeFn = crkovanjeZvezka }) {
  const db = store.db;
  db.exec(`
    -- Zvezek (server/zvezek.js): naslov in vsebina strani šifrirana (seal), izbris profila pobriše vse (CASCADE).
    CREATE TABLE IF NOT EXISTS zvezki (
      id INTEGER PRIMARY KEY,
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      naslov TEXT NOT NULL,
      predloga TEXT NOT NULL DEFAULT 'karo',
      created_at TEXT NOT NULL DEFAULT (datetime('now')),
      updated_at TEXT NOT NULL DEFAULT (datetime('now'))
    );
    CREATE INDEX IF NOT EXISTS idx_zvezki_student ON zvezki(student_id, updated_at);
    CREATE TABLE IF NOT EXISTS zvezek_strani (
      id INTEGER PRIMARY KEY,
      zvezek_id INTEGER NOT NULL REFERENCES zvezki(id) ON DELETE CASCADE,
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      polozaj INTEGER NOT NULL,
      predloga TEXT NOT NULL DEFAULT 'karo',
      vsebina TEXT NOT NULL,
      velikost INTEGER NOT NULL DEFAULT 0,
      razlicica INTEGER NOT NULL DEFAULT 1,
      created_at TEXT NOT NULL DEFAULT (datetime('now')),
      updated_at TEXT NOT NULL DEFAULT (datetime('now'))
    );
    CREATE INDEX IF NOT EXISTS idx_zvezek_strani ON zvezek_strani(zvezek_id, polozaj);
    CREATE INDEX IF NOT EXISTS idx_zvezek_strani_student ON zvezek_strani(student_id);
    -- Iskanje po rokopisu (ideja 15): prepis rokopisa strani (Haiku), samo za iskanje, šifriran (seal); en na stran,
    -- z različico strani, ki je bila prepisana. Izbris strani, zvezka ali profila ga pobriše (CASCADE).
    CREATE TABLE IF NOT EXISTS zvezek_prepisi (
      stran_id INTEGER PRIMARY KEY REFERENCES zvezek_strani(id) ON DELETE CASCADE,
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      razlicica INTEGER NOT NULL,
      besedilo TEXT NOT NULL,
      updated_at TEXT NOT NULL DEFAULT (datetime('now'))
    );
    CREATE INDEX IF NOT EXISTS idx_zvezek_prepisi_student ON zvezek_prepisi(student_id);
    -- Stikalo starša »Dovoli iskanje po rokopisu« za profile mlajše od 15 let (privzeto izklopljeno).
    CREATE TABLE IF NOT EXISTS zvezek_iskanje (
      student_id INTEGER PRIMARY KEY REFERENCES students(id) ON DELETE CASCADE,
      dovoljeno INTEGER NOT NULL DEFAULT 0,
      spremenjeno TEXT NOT NULL DEFAULT (datetime('now'))
    );
    -- Elementi (funkcija 28): ime in vsebina šifrirana (seal); izbris profila pobriše vse (CASCADE).
    CREATE TABLE IF NOT EXISTS zvezek_elementi (
      id INTEGER PRIMARY KEY,
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      ime TEXT NOT NULL,
      vsebina TEXT NOT NULL,
      velikost INTEGER NOT NULL DEFAULT 0,
      created_at TEXT NOT NULL DEFAULT (datetime('now'))
    );
    CREATE INDEX IF NOT EXISTS idx_zvezek_elementi_student ON zvezek_elementi(student_id, id);
    -- Zgodovina različic strani (funkcija 35): prejšnja vsebina strani (šifrirana, seal, kopija zapisa strani), največ
    -- RAZLICICE.naStran na stran, RAZLICICE.dni dni in RAZLICICE.delez prostora učenca. Izbris strani, zvezka ali profila
    -- jo pobriše (CASCADE).
    CREATE TABLE IF NOT EXISTS zvezek_razlicice (
      id INTEGER PRIMARY KEY,
      stran_id INTEGER NOT NULL REFERENCES zvezek_strani(id) ON DELETE CASCADE,
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      razlicica INTEGER NOT NULL,
      vsebina TEXT NOT NULL,
      velikost INTEGER NOT NULL DEFAULT 0,
      created_at TEXT NOT NULL DEFAULT (datetime('now'))
    );
    CREATE INDEX IF NOT EXISTS idx_zvezek_razlicice_stran ON zvezek_razlicice(stran_id, id);
    CREATE INDEX IF NOT EXISTS idx_zvezek_razlicice_student ON zvezek_razlicice(student_id, id);
  `);
  // Prepis za iskanje: brez računov (lokalno) vedno; sicer 15+ ali stikalo starša (neznana starost velja kot pod 15),
  // ista meja starosti kot glas pri ustnem (VOICE_AGE).
  const pod15 = (sid) => {
    const age = accounts.ageOfStudent(sid);
    return !(age != null && age >= VOICE_AGE);
  };
  const dovoljenoStars = (sid) => !!db.prepare("SELECT dovoljeno FROM zvezek_iskanje WHERE student_id = ?").get(sid)?.dovoljeno;
  // Ne dovoljen prepis tudi pobriše prepise profila, ki so ostali (narejeni pred tem pravilom ali preden je starš
  // popravil letnico tako, da je profil pod 15 let; pregled #1401).
  const prepisDovoljen = (sid) => {
    if (!accounts?.ageOfStudent || !pod15(sid) || dovoljenoStars(sid)) return true;
    db.prepare("DELETE FROM zvezek_prepisi WHERE student_id = ?").run(sid);
    return false;
  };
  // Ob zagonu in vsakih 6 ur (s čiščenjem koša): prepisi profilov pod 15 let brez vklopa starša.
  const pocistiPrepisePod15 = () => {
    if (!accounts?.ageOfStudent) return 0;
    let n = 0;
    for (const { student_id: sid } of db.prepare("SELECT DISTINCT student_id FROM zvezek_prepisi").all()) if (!prepisDovoljen(sid)) n++;
    return n;
  };
  // Kartice iz napak (pregled #1401, AUDIT-178): sklop je bil »Zvezek: <ime zvezka>« v nešifriranem flashcards.topic.
  // Ime zvezka odstranimo (ostane »Zvezek« v jeziku, v katerem je bila kartica narejena), kot pri Mojih zapiskih.
  db.prepare("UPDATE flashcards SET topic = substr(topic, 1, instr(topic, ': ') - 1) WHERE source = 'zvezek' AND instr(topic, ': ') > 1").run();
  // Koš (funkcija 4): stolpec izbrisan (datetime, NULL = ni v košu) v obeh tabelah, tudi v starejši bazi.
  for (const tabela of ["zvezki", "zvezek_strani"])
    if (!db.prepare(`PRAGMA table_info(${tabela})`).all().some((c) => c.name === "izbrisan")) db.exec(`ALTER TABLE ${tabela} ADD COLUMN izbrisan TEXT`);
  // delni indeks: čiščenje koša ne bere vseh strani (vsebina je velika)
  db.exec(`
    CREATE INDEX IF NOT EXISTS idx_zvezki_kos ON zvezki(izbrisan) WHERE izbrisan IS NOT NULL;
    CREATE INDEX IF NOT EXISTS idx_zvezek_strani_kos ON zvezek_strani(izbrisan) WHERE izbrisan IS NOT NULL;
  `);
  // Rezultat samo na zahtevo (funkcija 5): nastavitev zvezka.
  if (!db.prepare("PRAGMA table_info(zvezki)").all().some((c) => c.name === "rezultat")) db.exec("ALTER TABLE zvezki ADD COLUMN rezultat TEXT NOT NULL DEFAULT 'vstavi'");
  // Velikost in lega strani (funkcija 30): zvezek (za nove strani) in vsaka stran posebej; starejše so A4 pokončno.
  for (const tabela of ["zvezki", "zvezek_strani"])
    if (!db.prepare(`PRAGMA table_info(${tabela})`).all().some((c) => c.name === "format")) db.exec(`ALTER TABLE ${tabela} ADD COLUMN format TEXT NOT NULL DEFAULT 'a4'`);

  // node:sqlite nima db.transaction: BEGIN / COMMIT, ob napaki ROLLBACK (gnezdeno v že odprti transakciji brez nje).
  const transakcija = (fn) => () => {
    if (db.isTransaction) return fn();
    db.exec("BEGIN IMMEDIATE");
    try {
      const v = fn();
      db.exec("COMMIT");
      return v;
    } catch (e) {
      db.exec("ROLLBACK");
      throw e;
    }
  };
  const id = (v) => (/^\d+$/.test(String(v)) ? Number(v) : NaN);
  // poraba: strani zunaj koša (ne izbrisane in ne v izbrisanem zvezku); vKosu: obratno
  const poraba = (sid) =>
    db.prepare("SELECT COUNT(*) AS strani, COALESCE(SUM(st.velikost), 0) AS bajti FROM zvezek_strani st JOIN zvezki z ON z.id = st.zvezek_id WHERE st.student_id = ? AND st.izbrisan IS NULL AND z.izbrisan IS NULL").get(sid);
  const vKosu = (sid) =>
    db.prepare("SELECT COUNT(*) AS strani, COALESCE(SUM(st.velikost), 0) AS bajti FROM zvezek_strani st JOIN zvezki z ON z.id = st.zvezek_id WHERE st.student_id = ? AND (st.izbrisan IS NOT NULL OR z.izbrisan IS NOT NULL)").get(sid);
  const mejeZa = (sid) => {
    const m = meje();
    const p = poraba(sid);
    return { strani: { used: p.strani, limit: m.strani }, bajti: { used: p.bajti, limit: m.skupajB } };
  };
  const zvezekJson = (z) => ({
    id: z.id,
    naslov: unseal(z.naslov),
    predloga: z.predloga,
    format: cistFormat(z.format),
    rezultat: REZULTAT.includes(z.rezultat) ? z.rezultat : "vstavi",
    strani: db.prepare("SELECT COUNT(*) AS n FROM zvezek_strani WHERE zvezek_id = ? AND izbrisan IS NULL").get(z.id).n,
    posodobljen: z.updated_at,
  });
  const stranJson = (s, zVsebino = true) => ({
    id: s.id,
    polozaj: s.polozaj,
    predloga: s.predloga,
    format: cistFormat(s.format),
    razlicica: s.razlicica,
    posodobljen: s.updated_at,
    // neberljiva vsebina: prazna stran svojega formata (neskončna tabla z začetnim obsegom, sicer je odjemalec ne sprejme)
    ...(zVsebino ? { vsebina: JSON.parse(unseal(s.vsebina, prazna(s.format)) || prazna(s.format)) } : {}),
    // tabla iz kosov (server/zvezek-kosi.js): vsebina je glava, kosi kazalo kosov
    ...(zVsebino && s.kosi ? kosi.kazalo(s) : {}),
  });
  // kosi: odjemalec zna shraniti tablo iz kosov (zahteva kosi: 1, korak 9): nova neskončna tabla je takoj tabla iz kosov
  // (glava brez kosov, server/zvezek-kosi.js); starejši odjemalec dobi tablo v enem zapisu, novejši jo pretvori ob
  // prvem zapisu
  const novaStran = (zid, sid, polozaj, predloga, format = "a4", vKosih = false) => {
    const zKosi = vKosih && format === "neskoncna";
    const vsebina = zKosi ? JSON.stringify({ ...JSON.parse(prazna(format)), kosi: 1 }) : prazna(format);
    return db.prepare("INSERT INTO zvezek_strani (zvezek_id, student_id, polozaj, predloga, format, vsebina, velikost, kosi) VALUES (?, ?, ?, ?, ?, ?, ?, ?)").run(zid, sid, polozaj, predloga, format, seal(vsebina), vsebina.length, zKosi ? 1 : 0).lastInsertRowid;
  };
  const dotakni = (zid) => db.prepare("UPDATE zvezki SET updated_at = datetime('now') WHERE id = ?").run(zid);

  // Vse poti so v svojem usmerjevalniku; brez dovoljenja (vrata) gre zahteva mimo njih kot neznana pot.
  const r = express.Router({ mergeParams: true });
  const profil = (req, res) => loadStudent(req, res);
  const svoj = (req, res) => {
    const s = profil(req, res);
    if (!s) return null;
    const z = db.prepare("SELECT * FROM zvezki WHERE id = ? AND student_id = ? AND izbrisan IS NULL").get(id(req.params.zid), s.id);
    if (!z) {
      // v košu (morda z druge naprave): koda pove učencu, da ga lahko vrne
      const vKosu = db.prepare("SELECT 1 FROM zvezki WHERE id = ? AND student_id = ? AND izbrisan IS NOT NULL").get(id(req.params.zid), s.id);
      return void res.status(404).json({ error: "Zvezek ne obstaja.", ...(vKosu ? { code: "zvezek_v_kosu" } : {}) });
    }
    return { s, z };
  };
  const svojaStran = (req, res) => {
    const o = svoj(req, res);
    if (!o) return null;
    const st = db.prepare("SELECT * FROM zvezek_strani WHERE id = ? AND zvezek_id = ? AND student_id = ? AND izbrisan IS NULL").get(id(req.params.sid), o.z.id, o.s.id);
    if (!st) {
      const vKosu = db.prepare("SELECT 1 FROM zvezek_strani WHERE id = ? AND zvezek_id = ? AND student_id = ? AND izbrisan IS NOT NULL").get(id(req.params.sid), o.z.id, o.s.id);
      return void res.status(404).json({ error: "Stran ne obstaja.", ...(vKosu ? { code: "zvezek_stran_v_kosu" } : {}) });
    }
    return { ...o, st };
  };

  // Namig v robu (ideja 3, j 3. 12. 2026, kartica »Haiku, vsem v limitu«): slika obkroženega zapisa → en kratek namig
  // (Haiku, claude.js namigZvezka), skozi isto mejo porabe AI kot branje pisave. code: "mock" (AI ni na voljo),
  // "neberljivo" (zapisa ni mogel prebrati) ali brez (namig).
  const namigi = new Map();
  const prepisi = new Map();
  // Brisanja strani po učencu in id strani (v pomnilniku; strežnik je en proces): prepis, ki je bil v teku, ko je učenec
  // izbrisal to stran, se ne zapiše, saj lahko njen id v isti sekundi dobi učenčeva nova stran (created_at ima sekundno
  // natančnost). Brisanje drugih strani prepisa ne zavrže.
  const brisanja = new Map(); // student_id → Map(stran_id → število brisanj)
  const stBrisanj = (s, sid) => brisanja.get(s)?.get(sid) || 0;
  // Različica strani (funkcija 35): st = vrstica strani pred zapisom (šifrirana vsebina se kopira, ne odpre). Shrani se,
  // ko je zadnja starejša od RAZLICICE.minut; brisanje (nova vsebina manjša) shrani stanje pred njim, če je stran od zadnje
  // različice zrasla: večji izbris takoj, manjši po RAZLICICE.brisMinut (tako tudi brisanje v več majhnih zapisih ohrani
  // najpolnejše stanje, ponavljanje izbriši–razveljavi pa ne izrine zgodovine). nujno: vedno (vrnitev). Prazna stran ne.
  // Tabla iz kosov: glava in kazalci na žive kose (server/zvezek-kosi-razlicice.js). redci: false (vrnitev in zapis
  // table iz kosov) redčenje prepusti klicatelju (urediRazlicice). → true, če je različica shranjena.
  const zadnjaRazlicica = (sid) => db.prepare("SELECT razlicica, velikost, (julianday('now') - julianday(created_at)) * 1440 AS min FROM zvezek_razlicice WHERE stran_id = ? ORDER BY id DESC LIMIT 1").get(sid);
  const shraniRazlicico = (st, { nova = null, nujno = false, redci = true } = {}) => {
    if (st.kosi ? !kosi.imaKose(st.id) : !st.velikost || st.velikost <= prazna(st.format).length) return false;
    const z = zadnjaRazlicica(st.id);
    if (z && z.razlicica === st.razlicica) return false;
    if (z && !nujno && z.min < RAZLICICE.minut) {
      const brise = nova != null && nova < st.velikost && z.velikost < st.velikost;
      const velik = brise && st.velikost >= RAZLICICE.velikBrisB && nova < st.velikost / 2;
      if (!velik && !(brise && z.min >= RAZLICICE.brisMinut)) return false;
    }
    if (st.kosi) kosi.posnemi(st);
    else db.prepare("INSERT INTO zvezek_razlicice (stran_id, student_id, razlicica, vsebina, velikost) VALUES (?, ?, ?, ?, ?)").run(st.id, st.student_id, st.razlicica, st.vsebina, st.velikost);
    if (redci) urediRazlicice(st);
    return true;
  };
  const urediRazlicice = (st) => {
    redciRazlicice(st.id);
    omejiRazlicice(st.student_id);
  };
  // Nad RAZLICICE.naStran na stran se ne izbriše najstarejša, ampak ena iz najgostejšega dela zgodovine: iz para
  // najbližjih različic novejša (najnovejša ostane), tako da gosto shranjevanje ne izrine včerajšnjih različic.
  const redciRazlicice = (sid) => {
    const v = db.prepare("SELECT id, julianday(created_at) AS t FROM zvezek_razlicice WHERE stran_id = ? ORDER BY id").all(sid);
    const brisi = db.prepare("DELETE FROM zvezek_razlicice WHERE id = ?");
    while (v.length > RAZLICICE.naStran) {
      let k = 0;
      for (let j = 1; j < v.length - 1; j++) if (v[j + 1].t - v[j].t < v[k + 1].t - v[k].t) k = j;
      const x = k + 1 === v.length - 1 ? k : k + 1; // najnovejša ostane
      brisi.run(v[x].id);
      v.splice(x, 1);
    }
    kosi.pocistiArhiv({ stran: sid });
  };
  // prostor različic učenca (z glavami in arhiviranimi kosi tabel iz kosov): najstarejše gredo, dokler niso pod deležem
  // prostora zvezkov. Prostor se sešteje enkrat; vsak izbris odšteje svojo velikost (glava ali vsa) in sproščen arhiv.
  const omejiRazlicice = (sid) => {
    const meja = Math.floor(meje().skupajB * RAZLICICE.delez);
    let prostor = kosi.prostorRazlicic(sid);
    if (prostor <= meja) return;
    const brisi = db.prepare("DELETE FROM zvezek_razlicice WHERE id = ?");
    for (const r of db.prepare("SELECT id, stran_id, COALESCE(glava, velikost) AS b FROM zvezek_razlicice WHERE student_id = ? ORDER BY id").all(sid)) {
      brisi.run(r.id);
      prostor -= r.b + kosi.pocistiArhiv({ stran: r.stran_id });
      if (prostor <= meja) break;
    }
  };
  // Tabla iz kosov (korak 9): GET in PUT …/strani/:sid/kosi, kazalo ob odprtju, kopija kosov
  const kosi = mountKosi(r, { db, transakcija, svojaStran, poraba, meje, cistaVsebina, cistOb, cistJezicek, shraniRazlicico, urediRazlicice, dotakni });
  const pobrisano = (s, ids) => {
    if (!brisanja.has(s)) brisanja.set(s, new Map());
    const m = brisanja.get(s);
    for (const sid of ids) m.set(sid, (m.get(sid) || 0) + 1);
  };
  // skupna pot namiga, preverjanja skice in prepisa strani: profil, slika, meja porabe AI, največ max klicev v minuti
  // (namig in skica skupaj NAMIG_MAX, prepis posebej). pred(s): odgovor brez AI (napaka ali shranjen prepis) ali null.
  // slik > 1 (prepis neskončne table): telo ima lahko slike (seznam do slik slik) namesto image; vsaka slika je svoj
  // klic AI (izvedi), ki se šteje v omejitev in v mejo porabe posebej; zdruzi(izhodi) iz njih naredi en odgovor.
  async function klicAi(req, res, { kind, izvedi, prazno, preveri, pred = null, omejitev = { klici: namigi, max: NAMIG_MAX }, izhod = 300, napakaAi = "Evklid trenutno ne more pogledati zapisa.", slik = 1, zdruzi = (izhodi) => izhodi[0] }) {
    const s = profil(req, res);
    if (!s) return;
    const napaka = preveri?.(req.body || {});
    if (napaka) return res.status(400).json({ error: napaka });
    const takoj = pred?.(s);
    if (takoj) return res.status(takoj.status || 200).json(takoj.body);
    if (!usage) return res.status(503).json({ error: napakaAi, code: "mock" });
    const vir = slik > 1 && Array.isArray(req.body?.slike) ? req.body.slike : [req.body?.image];
    const slike = vir.length <= slik ? vir.map((v) => /^data:(image\/(?:png|jpeg|webp));base64,(.+)$/.exec(String(v || ""))) : [null];
    if (!slike.length || slike.some((m) => !m || m[2].length > 2 * 1024 * 1024)) return res.status(400).json({ error: "Slika zapisa manjka ali je prevelika." });
    const blocked = usage.blockInfo(s.id);
    if (blocked) return res.status(429).json(blocked);
    const zdaj = Date.now();
    const { klici, max } = omejitev;
    for (const [k, ts] of klici) if (zdaj - ts[ts.length - 1] >= 60_000) klici.delete(k);
    const nedavni = (klici.get(s.id) || []).filter((x) => zdaj - x < 60_000);
    if (nedavni.length + slike.length > max) return res.status(429).json({ error: "Preveč prošenj v kratkem času. Počakaj minuto.", code: "prevec" });
    nedavni.push(...slike.map(() => zdaj));
    klici.set(s.id, nedavni);
    // rezervacija za vse klice zahteve (vsaka slika en klic)
    const hold = usage.guard(s.id, imageCallReserveUsd(OCR_MODEL, izhod, 1, 2000) * slike.length);
    if (!hold) return res.status(429).json(usage.guardBlock(s.id));
    try {
      const jezik = /^[a-z]{2}$/.test(String(req.body?.jezik || "")) ? req.body.jezik : "sl";
      const izhodi = [];
      for (const m of slike) {
        const out = await izvedi({ imageBase64: m[2], mediaType: m[1], jezik }, s);
        if (out.mock) return res.json({ ...prazno, code: "mock" });
        if (out.usage) usage.log(s.id, out.model, out.usage, kind);
        izhodi.push(out);
      }
      const out = zdruzi(izhodi, s);
      // zapis rezultata šele po zapisu porabe (plačan klic AI se šteje v mejo tudi, če zapis ne uspe)
      const odgovor = out.poLogu ? out.poLogu() : out.odgovor;
      if (odgovor?.zavrni) return void res.status(odgovor.zavrni.status).json(odgovor.zavrni.body);
      res.json(odgovor || { ...prazno, code: "neberljivo" });
    } catch (err) {
      console.error(`[evklid] ${kind}:`, err?.message || err);
      res.status(502).json({ error: napakaAi, code: "mock" });
    } finally {
      hold.release();
    }
  }
  // Podobna naloga za vajo (funkcija 14): { vnos: naloga na strani } ali { tema: tema prejšnje vaje } → { vaja }.
  // Generator Vadnice na strežniku, brez AI (nič ne stane); 404 ni_teme, ko naloga nima teme z generatorjem.
  r.post("/podobna", (req, res) => {
    const s = profil(req, res);
    if (!s) return;
    const b = req.body || {};
    const tema = typeof b.tema === "string" && TEMA.test(b.tema) ? b.tema : typeof b.vnos === "string" ? temaNaloge(b.vnos) : null;
    const jezik = /^[a-z]{2}$/.test(String(b.jezik || "")) ? b.jezik : "sl";
    let vaja = null;
    try {
      vaja = tema ? podobnaNaloga(tema, { jezik }) : null;
    } catch (err) {
      console.error("[evklid] zvezek-podobna:", err?.message || err);
    }
    if (!vaja) return res.status(404).json({ error: "Za to nalogo še ni podobnih nalog.", code: "ni_teme" });
    res.json({ vaja });
  });
  r.post("/namig", (req, res) =>
    klicAi(req, res, {
      kind: "zvezek-namig",
      prazno: { namig: null },
      napakaAi: "Namig trenutno ni na voljo.",
      izvedi: async (slika) => {
        const out = await namigFn(slika);
        return { ...out, odgovor: out.text ? { namig: out.text } : null };
      },
    }),
  );
  // Preveri črkovanje (ideja 48, j 4. 12. 2026, kartica »Na zahtevo z lasom (AI)«): slika izbora z oštevilčenimi besedami
  // → napačno črkovane besede s popravkom (Haiku, claude.js crkovanjeZvezka); skupna omejitev z namigom in skico, en klic
  // na izbor, v meji porabe AI učenca.
  r.post("/crkovanje", (req, res) =>
    klicAi(req, res, {
      kind: "zvezek-crkovanje",
      prazno: { popravki: null },
      izhod: 400,
      napakaAi: "Preverjanje črkovanja trenutno ni na voljo.",
      preveri: (b) => (Number.isInteger(b.besed) && b.besed >= 1 && b.besed <= MAX_BESED_CRKOVANJA ? null : "Izbor nima besed ali jih ima preveč."),
      izvedi: async (slika) => {
        const out = await crkovanjeFn({ ...slika, besed: req.body.besed });
        // popolno: false (zavržen ali prekinjen odgovor) ni »brez napak«; odjemalec to pove učencu, brez ponovnega klica
        return { ...out, odgovor: out.popravki ? { popravki: out.popravki, popolno: out.popolno === true } : null };
      },
    }),
  );
  // Preveri mojo skico (ideja 9, j 3. 12. 2026): slika skice + funkcija + lastnosti pravega grafa (izračunal jih je
  // kalkulator na napravi) → ocena »prav« / »narobe« in en stavek (Haiku, claude.js skicaZvezka).
  // vnos kot pri predmetih (brez kontrolnih znakov), lastnosti le znane vrstice (VRSTICE_LASTNOSTI)
  const preveriSkico = (b) => {
    const { vnos, lastnosti } = b;
    if (typeof vnos !== "string" || !vnos.trim() || vnos.length > MAX_VNOS || /[\u0000-\u001f\u007f]/.test(vnos)) return "Manjka funkcija ali lastnosti grafa.";
    if (typeof lastnosti !== "string" || !lastnosti.trim() || lastnosti.length > 800 || !lastnosti.split("\n").every((v) => VRSTICE_LASTNOSTI.test(v)))
      return "Manjka funkcija ali lastnosti grafa.";
    return null;
  };
  r.post("/skica", (req, res) =>
    klicAi(req, res, {
      kind: "zvezek-skica",
      prazno: { ocena: null, opis: null },
      preveri: preveriSkico,
      izvedi: async (slika) => {
        const out = await skicaFn({ ...slika, vnos: req.body.vnos, lastnosti: req.body.lastnosti });
        return { ...out, odgovor: out.ocena && out.text ? { ocena: out.ocena, opis: out.text } : null };
      },
    }),
  );

  // Iskanje po rokopisu (ideja 15, j 3. 12. 2026, kartica »Haiku, vsem v limitu«): slika rokopisa ene strani → prepis
  // (Haiku, claude.js prepisStraniZvezka), shranjen šifrirano in vezan na različico strani. Odjemalec pošlje stran šele,
  // ko je shranjena (ista različica kot na strežniku), in le, če se je od zadnjega prepisa spremenila; že prepisana
  // različica se vrne brez AI. Stran brez berljivega besedila dobi prazen prepis (ne pošlje se znova).
  const stranZaPrepis = (s, b) => {
    const z = db.prepare("SELECT id FROM zvezki WHERE id = ? AND student_id = ? AND izbrisan IS NULL").get(id(b.zid), s.id);
    const st = z && db.prepare("SELECT id, razlicica, format FROM zvezek_strani WHERE id = ? AND zvezek_id = ? AND student_id = ? AND izbrisan IS NULL").get(id(b.sid), z.id, s.id);
    return st && { ...st, brisanja: stBrisanj(s.id, st.id) };
  };
  // Zapis prepisa le, če je stran še učenčeva (id izbrisane strani lahko dobi nova stran, tudi drugega učenca), ista ali
  // novejša različica in učenec med prepisom ni izbrisal te strani. Prazen prepis (neberljivo) se shrani, da se ta različica
  // ne pošilja znova.
  const shraniPrepis = (s, st, razlicica, besedilo) =>
    stBrisanj(s.id, st.id) === st.brisanja &&
    db
      .prepare(
        `INSERT INTO zvezek_prepisi (stran_id, student_id, razlicica, besedilo)
         SELECT id, student_id, ?, ? FROM zvezek_strani WHERE id = ? AND student_id = ? AND razlicica >= ?
         ON CONFLICT(stran_id) DO UPDATE SET razlicica = excluded.razlicica, besedilo = excluded.besedilo, updated_at = datetime('now')
         WHERE excluded.razlicica >= zvezek_prepisi.razlicica`,
      )
      .run(razlicica, seal(besedilo), st.id, s.id, razlicica).changes > 0;
  const IZKLOPLJEN = { status: 403, body: { error: "Iskanje po rokopisu mora najprej vklopiti starš.", code: "zvezek_prepis_izklopljen" } };
  r.post("/prepis", (req, res) => {
    let st = null;
    return klicAi(req, res, {
      kind: "zvezek-prepis",
      prazno: { besedilo: null },
      omejitev: { klici: prepisi, max: PREPIS_MAX },
      izhod: 900,
      napakaAi: "Prepis strani trenutno ni na voljo.",
      slik: PREPIS_IZREZOV,
      preveri: (b) => (Number.isInteger(b.razlicica) && b.razlicica > 0 ? null : "Manjka stran ali njena različica."),
      pred: (s) => {
        if (!prepisDovoljen(s.id)) return IZKLOPLJEN;
        st = stranZaPrepis(s, req.body);
        if (!st) return { status: 404, body: { error: "Stran ne obstaja." } };
        // več izrezov le na neskončni tabli (druge strani so ena slika, en klic)
        if (Array.isArray(req.body.slike) && req.body.slike.length > 1 && st.format !== "neskoncna") return { status: 400, body: { error: "Slika zapisa manjka ali je prevelika." } };
        if (req.body.razlicica !== st.razlicica) return { status: 409, body: { error: "Stran je bila medtem spremenjena.", code: "zvezek_razlicica", razlicica: st.razlicica } };
        const prej = db.prepare("SELECT razlicica, besedilo FROM zvezek_prepisi WHERE stran_id = ? AND student_id = ?").get(st.id, s.id);
        return prej?.razlicica === st.razlicica ? { body: { besedilo: unseal(prej.besedilo, ""), razlicica: prej.razlicica } } : null;
      },
      izvedi: (slika) => prepisFn(slika),
      // izrezi neskončne table: besedila po vrsti izrezov v en prepis strani (brez spremembe sheme); neberljivo, ko ni
      // prebran noben izrez. Ena slika: kot doslej.
      zdruzi: (izhodi, s) => {
        // stran se je med prepisom morda spremenila: prepis velja za poslano različico (odjemalec pošlje novo, ko stran miruje)
        const besedila = izhodi.map((o) => o.text).filter((t) => t != null);
        const besedilo = besedila.filter(Boolean).join(" ");
        return {
          poLogu: () => {
            // starš je morda izklopil prepis, medtem ko je tekel klic AI: ne zapiši (pregled #1401)
            if (!prepisDovoljen(s.id)) return { zavrni: IZKLOPLJEN };
            shraniPrepis(s, st, req.body.razlicica, besedilo);
            return { besedilo, razlicica: req.body.razlicica, ...(besedila.length ? {} : { code: "neberljivo" }) };
          },
        };
      },
    });
  });
  r.get("/:zid/prepisi", (req, res) => {
    const o = svoj(req, res);
    if (!o) return;
    if (!prepisDovoljen(o.s.id)) return res.json({ prepisi: [] });
    const vrstice = db.prepare("SELECT p.stran_id AS sid, p.razlicica, p.besedilo FROM zvezek_prepisi p JOIN zvezek_strani st ON st.id = p.stran_id WHERE st.zvezek_id = ? AND p.student_id = ? AND st.izbrisan IS NULL").all(o.z.id, o.s.id);
    res.json({ prepisi: vrstice.map((v) => ({ sid: v.sid, razlicica: v.razlicica, besedilo: unseal(v.besedilo, "") })) });
  });

  // --- Koš (funkcija 4) ---
  const stZvezkov = (sid) => db.prepare("SELECT COUNT(*) AS n FROM zvezki WHERE student_id = ? AND izbrisan IS NULL").get(sid).n;
  // Za vedno: zvezek (strani in prepisi: CASCADE) ali stran (prepis: CASCADE). Prepis v teku se ne zapiše na stran, ki
  // bi dobila isti id.
  const zaVednoZvezek = (sid, zid) => {
    pobrisano(sid, db.prepare("SELECT id FROM zvezek_strani WHERE zvezek_id = ?").all(zid).map((r) => r.id));
    db.prepare("DELETE FROM zvezki WHERE id = ? AND student_id = ?").run(zid, sid);
  };
  const zaVednoStran = (sid, stid) => {
    pobrisano(sid, [stid]);
    db.prepare("DELETE FROM zvezek_strani WHERE id = ? AND student_id = ?").run(stid, sid);
  };
  const KOS_STAREJSI = `datetime('now', '-${KOS_DNI} days')`;
  // Po KOS_DNI dneh za vedno (en učenec ali vsi).
  const pocistiKos = (sid = null) => {
    const kdo = sid == null ? "" : " AND student_id = ?";
    const arg = sid == null ? [] : [sid];
    for (const z of db.prepare(`SELECT id, student_id FROM zvezki WHERE izbrisan IS NOT NULL AND izbrisan < ${KOS_STAREJSI}${kdo}`).all(...arg)) zaVednoZvezek(z.student_id, z.id);
    for (const st of db.prepare(`SELECT id, student_id FROM zvezek_strani WHERE izbrisan IS NOT NULL AND izbrisan < ${KOS_STAREJSI}${kdo}`).all(...arg)) zaVednoStran(st.student_id, st.id);
    // različice strani (funkcija 35): hramba kot koš
    db.prepare(`DELETE FROM zvezek_razlicice WHERE created_at < datetime('now', '-${RAZLICICE.dni} days')${kdo}`).run(...arg);
    kosi.pocistiArhiv({ student: sid });
  };
  // Koš ima enake meje kot zvezki (število zvezkov, strani, prostor): čez mejo se najstarejše v košu izbriše za vedno.
  const omejiKos = (sid) => {
    const m = meje();
    for (let i = 0; i < 1000; i++) {
      const p = vKosu(sid);
      const nz = db.prepare("SELECT COUNT(*) AS n FROM zvezki WHERE student_id = ? AND izbrisan IS NOT NULL").get(sid).n;
      if (nz <= m.zvezki && p.strani <= m.strani && p.bajti <= m.skupajB) return;
      const z = db.prepare("SELECT id, izbrisan FROM zvezki WHERE student_id = ? AND izbrisan IS NOT NULL ORDER BY izbrisan, id LIMIT 1").get(sid);
      // tudi strani, ki so bile v koš dane pred svojim zvezkom (sicer bi šel za vedno ravnokar izbrisan zvezek)
      const st = db.prepare("SELECT id, izbrisan FROM zvezek_strani WHERE student_id = ? AND izbrisan IS NOT NULL ORDER BY izbrisan, id LIMIT 1").get(sid);
      if (z && (!st || z.izbrisan <= st.izbrisan || nz > m.zvezki)) zaVednoZvezek(sid, z.id);
      else if (st) zaVednoStran(sid, st.id);
      else return;
    }
  };
  pocistiKos();
  pocistiPrepisePod15();
  setInterval(() => {
    try {
      pocistiKos();
      pocistiPrepisePod15();
    } catch (e) {
      console.error("[evklid] koš zvezka:", e?.message || e);
    }
  }, 6 * 3600_000).unref?.();
  const potece = (izbrisan) => {
    const t = Date.parse(String(izbrisan).replace(" ", "T") + "Z");
    return Number.isFinite(t) ? new Date(t + KOS_DNI * 86_400_000).toISOString() : null;
  };
  // Vrnitev iz koša: le če je zunaj koša še prostor (zvezki, strani, bajti).
  const prostorZa = (sid, { zvezki = 0, strani = 0, bajti = 0 }) => {
    const m = meje();
    const p = poraba(sid);
    return stZvezkov(sid) + zvezki <= m.zvezki && p.strani + strani <= m.strani && p.bajti + bajti <= m.skupajB;
  };
  const brezProstora = (res) => res.status(400).json({ error: "Za vrnitev ni prostora. Izbriši kaj drugega in poskusi znova.", code: "zvezek_kos_prostor" });
  // Elementi (funkcija 28)
  const elementJson = (e) => ({ id: e.id, ime: unseal(e.ime, ""), vsebina: JSON.parse(unseal(e.vsebina, PRAZNA) || PRAZNA) });
  r.get("/elementi", (req, res) => {
    const s = profil(req, res);
    if (!s) return;
    const elementi = db.prepare("SELECT * FROM zvezek_elementi WHERE student_id = ? ORDER BY id").all(s.id).map(elementJson);
    res.json({ elementi, najvec: MAX_ELEMENTOV });
  });
  r.post("/elementi", (req, res) => {
    const s = profil(req, res);
    if (!s) return;
    const c = cistElement(req.body);
    if (c.napaka) return res.status(400).json({ error: c.napaka, code: c.koda });
    if (db.prepare("SELECT COUNT(*) AS n FROM zvezek_elementi WHERE student_id = ?").get(s.id).n >= MAX_ELEMENTOV)
      return res.status(400).json({ error: "Imaš že največ elementov. Izbriši kakšnega in poskusi znova.", code: "zvezek_elementi" });
    const eid = db.prepare("INSERT INTO zvezek_elementi (student_id, ime, vsebina, velikost) VALUES (?, ?, ?, ?)").run(s.id, seal(c.ime), seal(c.json), c.json.length).lastInsertRowid;
    res.status(201).json({ element: elementJson(db.prepare("SELECT * FROM zvezek_elementi WHERE id = ?").get(eid)) });
  });
  r.delete("/elementi/:eid", (req, res) => {
    const s = profil(req, res);
    if (!s) return;
    const n = db.prepare("DELETE FROM zvezek_elementi WHERE id = ? AND student_id = ?").run(id(req.params.eid), s.id).changes;
    if (!n) return res.status(404).json({ error: "Elementa ni." });
    res.json({ ok: true });
  });
  r.get("/kos", (req, res) => {
    const s = profil(req, res);
    if (!s) return;
    pocistiKos(s.id);
    const zvezki = db
      .prepare("SELECT * FROM zvezki WHERE student_id = ? AND izbrisan IS NOT NULL ORDER BY izbrisan DESC, id DESC")
      .all(s.id)
      .map((z) => ({ ...zvezekJson(z), izbrisan: z.izbrisan, potece: potece(z.izbrisan) }));
    // stran v košu: zvezek (ni v košu), mesto, kamor se vrne (št. strani pred njo + 1), vsebina za sličico
    const strani = db
      .prepare(
        `SELECT st.*, z.naslov AS z_naslov,
           (SELECT COUNT(*) FROM zvezek_strani d WHERE d.zvezek_id = st.zvezek_id AND d.izbrisan IS NULL AND (d.polozaj < st.polozaj OR (d.polozaj = st.polozaj AND d.id < st.id))) + 1 AS mesto
         FROM zvezek_strani st JOIN zvezki z ON z.id = st.zvezek_id
         WHERE st.student_id = ? AND st.izbrisan IS NOT NULL AND z.izbrisan IS NULL ORDER BY st.izbrisan DESC, st.id DESC`,
      )
      .all(s.id)
      .map((st) => ({ ...stranJson(st), zid: st.zvezek_id, zvezek: unseal(st.z_naslov), mesto: st.mesto, izbrisan: st.izbrisan, potece: potece(st.izbrisan) }));
    res.json({ zvezki, strani, dni: KOS_DNI });
  });
  r.post("/kos/zvezki/:zid/obnovi", (req, res) => {
    const s = profil(req, res);
    if (!s) return;
    const z = db.prepare("SELECT * FROM zvezki WHERE id = ? AND student_id = ? AND izbrisan IS NOT NULL").get(id(req.params.zid), s.id);
    if (!z) return res.status(404).json({ error: "Zvezka ni v košu." });
    const p = db.prepare("SELECT COUNT(*) AS strani, COALESCE(SUM(velikost), 0) AS bajti FROM zvezek_strani WHERE zvezek_id = ? AND izbrisan IS NULL").get(z.id);
    if (!prostorZa(s.id, { zvezki: 1, ...p })) return brezProstora(res);
    db.prepare("UPDATE zvezki SET izbrisan = NULL, updated_at = datetime('now') WHERE id = ?").run(z.id);
    res.json({ zvezek: zvezekJson(db.prepare("SELECT * FROM zvezki WHERE id = ?").get(z.id)) });
  });
  r.post("/kos/strani/:sid/obnovi", (req, res) => {
    const s = profil(req, res);
    if (!s) return;
    const st = db
      .prepare("SELECT st.* FROM zvezek_strani st JOIN zvezki z ON z.id = st.zvezek_id WHERE st.id = ? AND st.student_id = ? AND st.izbrisan IS NOT NULL AND z.izbrisan IS NULL")
      .get(id(req.params.sid), s.id);
    if (!st) return res.status(404).json({ error: "Strani ni v košu." });
    if (!prostorZa(s.id, { strani: 1, bajti: st.velikost })) return brezProstora(res);
    db.prepare("UPDATE zvezek_strani SET izbrisan = NULL WHERE id = ?").run(st.id);
    dotakni(st.zvezek_id);
    res.json({ stran: stranJson(db.prepare("SELECT * FROM zvezek_strani WHERE id = ?").get(st.id)), zid: st.zvezek_id });
  });
  r.delete("/kos/zvezki/:zid", (req, res) => {
    const s = profil(req, res);
    if (!s) return;
    const z = db.prepare("SELECT id FROM zvezki WHERE id = ? AND student_id = ? AND izbrisan IS NOT NULL").get(id(req.params.zid), s.id);
    if (!z) return res.status(404).json({ error: "Zvezka ni v košu." });
    zaVednoZvezek(s.id, z.id);
    res.json({ ok: true });
  });
  r.delete("/kos/strani/:sid", (req, res) => {
    const s = profil(req, res);
    if (!s) return;
    const st = db.prepare("SELECT id FROM zvezek_strani WHERE id = ? AND student_id = ? AND izbrisan IS NOT NULL").get(id(req.params.sid), s.id);
    if (!st) return res.status(404).json({ error: "Strani ni v košu." });
    zaVednoStran(s.id, st.id);
    res.json({ ok: true });
  });
  r.delete("/kos", (req, res) => {
    const s = profil(req, res);
    if (!s) return;
    transakcija(() => {
      for (const z of db.prepare("SELECT id FROM zvezki WHERE student_id = ? AND izbrisan IS NOT NULL").all(s.id)) zaVednoZvezek(s.id, z.id);
      for (const st of db.prepare("SELECT id FROM zvezek_strani WHERE student_id = ? AND izbrisan IS NOT NULL").all(s.id)) zaVednoStran(s.id, st.id);
    })();
    res.json({ ok: true });
  });

  r.get("/", (req, res) => {
    const s = profil(req, res);
    if (!s) return;
    const zvezki = db.prepare("SELECT * FROM zvezki WHERE student_id = ? AND izbrisan IS NULL ORDER BY updated_at DESC, id DESC").all(s.id).map(zvezekJson);
    res.json({ zvezki, meje: mejeZa(s.id) });
  });
  r.post("/", (req, res) => {
    const s = profil(req, res);
    if (!s) return;
    const naslov = cistNaslov(req.body?.naslov);
    const predloga = PREDLOGE.includes(req.body?.predloga) ? req.body.predloga : "karo";
    const rezultat = REZULTAT.includes(req.body?.rezultat) ? req.body.rezultat : "vstavi";
    if (req.body?.format !== undefined && !Object.hasOwn(FORMATI, req.body.format)) return res.status(400).json({ error: "Velikost strani ni v pravilni obliki." });
    // predloge strani (Cornell, plan, poročilo) so narisane za A4 pokončno
    const format = PREDLOGE_STRANI.includes(predloga) ? "a4" : cistFormat(req.body?.format);
    if (!naslov) return res.status(400).json({ error: "Zvezek potrebuje ime.", code: "zvezek_ime" });
    const m = meje();
    if (stZvezkov(s.id) >= m.zvezki) return res.status(400).json({ error: "Imaš že največ zvezkov.", code: "zvezek_zvezki" });
    if (poraba(s.id).strani >= m.strani) return res.status(400).json({ error: "Imaš že največ strani.", code: "zvezek_strani" });
    const zid = transakcija(() => {
      const z = db.prepare("INSERT INTO zvezki (student_id, naslov, predloga, rezultat, format) VALUES (?, ?, ?, ?, ?)").run(s.id, seal(naslov), predloga, rezultat, format).lastInsertRowid;
      novaStran(z, s.id, 1, predloga, format, req.body?.kosi === 1);
      return z;
    })();
    res.status(201).json({ zvezek: zvezekJson(db.prepare("SELECT * FROM zvezki WHERE id = ?").get(zid)) });
  });
  r.get("/:zid", (req, res) => {
    const o = svoj(req, res);
    if (!o) return;
    const strani = db.prepare("SELECT * FROM zvezek_strani WHERE zvezek_id = ? AND izbrisan IS NULL ORDER BY polozaj, id").all(o.z.id).map((st) => stranJson(st));
    res.json({ zvezek: zvezekJson(o.z), strani, meje: mejeZa(o.s.id), prepis: prepisDovoljen(o.s.id) });
  });
  r.patch("/:zid", (req, res) => {
    const o = svoj(req, res);
    if (!o) return;
    // ime in/ali nastavitev rezultata (funkcija 5); vsaj eno
    const b = req.body || {};
    if (b.rezultat !== undefined && !REZULTAT.includes(b.rezultat)) return res.status(400).json({ error: "Nastavitev ni v pravilni obliki." });
    const naslov = b.naslov === undefined && b.rezultat !== undefined ? null : cistNaslov(b.naslov);
    if (naslov === "") return res.status(400).json({ error: "Zvezek potrebuje ime.", code: "zvezek_ime" });
    if (naslov) db.prepare("UPDATE zvezki SET naslov = ?, updated_at = datetime('now') WHERE id = ?").run(seal(naslov), o.z.id);
    if (b.rezultat !== undefined) db.prepare("UPDATE zvezki SET rezultat = ? WHERE id = ?").run(b.rezultat, o.z.id);
    res.json({ zvezek: zvezekJson(db.prepare("SELECT * FROM zvezki WHERE id = ?").get(o.z.id)) });
  });
  r.delete("/:zid", (req, res) => {
    const o = svoj(req, res);
    if (!o) return;
    const ids = db.prepare("SELECT id FROM zvezek_strani WHERE zvezek_id = ?").all(o.z.id).map((r) => r.id);
    // v koš (strani ostanejo z njim); prepis, ki je v teku, se ne zapiše
    db.prepare("UPDATE zvezki SET izbrisan = strftime('%Y-%m-%d %H:%M:%f', 'now') WHERE id = ?").run(o.z.id);
    pobrisano(o.s.id, ids);
    omejiKos(o.s.id);
    res.json({ ok: true });
  });
  r.post("/:zid/strani", (req, res) => {
    const o = svoj(req, res);
    if (!o) return;
    if (poraba(o.s.id).strani >= meje().strani) return res.status(400).json({ error: "Imaš že največ strani.", code: "zvezek_strani" });
    const predloga = PREDLOGE.includes(req.body?.predloga) ? req.body.predloga : o.z.predloga;
    const zaId = req.body?.za == null ? null : idTelesa(req.body.za);
    if (Number.isNaN(zaId)) return res.status(400).json({ error: "Stran ni v pravilni obliki." });
    const za = zaId == null ? null : db.prepare("SELECT polozaj, format FROM zvezek_strani WHERE id = ? AND zvezek_id = ? AND izbrisan IS NULL").get(zaId, o.z.id);
    if (req.body?.za != null && !za) return res.status(404).json({ error: "Stran ne obstaja." });
    if (req.body?.format !== undefined && !Object.hasOwn(FORMATI, req.body.format)) return res.status(400).json({ error: "Velikost strani ni v pravilni obliki." });
    // izbrana velikost, sicer kot stran, za katero pride, sicer kot zvezek; predloge strani le na A4 pokončno
    const format = PREDLOGE_STRANI.includes(predloga) ? "a4" : cistFormat(req.body?.format ?? za?.format, cistFormat(o.z.format));
    const sid = transakcija(() => {
      let polozaj;
      if (za) {
        db.prepare("UPDATE zvezek_strani SET polozaj = polozaj + 1 WHERE zvezek_id = ? AND polozaj > ?").run(o.z.id, za.polozaj);
        polozaj = za.polozaj + 1;
      } else polozaj = (db.prepare("SELECT MAX(polozaj) AS m FROM zvezek_strani WHERE zvezek_id = ?").get(o.z.id).m || 0) + 1;
      dotakni(o.z.id);
      return novaStran(o.z.id, o.s.id, polozaj, predloga, format, req.body?.kosi === 1);
    })();
    res.status(201).json({ stran: stranJson(db.prepare("SELECT * FROM zvezek_strani WHERE id = ?").get(sid)), meje: mejeZa(o.s.id) });
  });
  r.put("/:zid/strani/:sid", (req, res) => {
    const o = svojaStran(req, res);
    if (!o) return;
    // tabla iz kosov: zapis cele strani (katera koli aplikacija) bi jo prepisal; kosi: 1 pove novejši, da jo naloži znova
    if (o.st.kosi) return res.status(400).json({ error: "Za to stran posodobi aplikacijo (osveži stran).", code: "zvezek_posodobi", kosi: 1 });
    // neskončna tabla: starejša aplikacija (pf < 3) ne pozna obsega ob in bi tablo obrezala; zavrne se pred preverjanjem
    // vsebine (brez ob vsebina ni veljavna), da dobi isto sporočilo kot pri tabli in drugih velikostih
    if (o.st.format === "neskoncna" && pfZapisa(req.body?.vsebina) < 3) return res.status(400).json({ error: "Za to stran posodobi aplikacijo (osveži stran).", code: "zvezek_posodobi" });
    const c = cistaVsebina(req.body?.vsebina, { format: o.st.format });
    if (c.napaka) return res.status(c.koda ? 413 : 400).json({ error: c.napaka, ...(c.koda ? { code: c.koda } : {}) });
    // starejša aplikacija (pred funkcijo 30) strani druge velikosti ne shrani: zapis bi odrezal vse desno ali spodaj
    if ((!c.poznaFormat && cistFormat(o.st.format) !== "a4") || (!c.poznaTablo && o.st.format === "tabla") || (!c.poznaNeskoncno && o.st.format === "neskoncna")) return res.status(400).json({ error: "Za to stran posodobi aplikacijo (osveži stran).", code: "zvezek_posodobi" });
    if (!c.poznaPredmete || !c.poznaJezicek || !c.poznaTisk) {
      const prej = JSON.parse(unseal(o.st.vsebina, PRAZNA) || PRAZNA);
      if (!c.poznaPredmete && prej.predmeti?.length) c.json = JSON.stringify({ ...JSON.parse(c.json), predmeti: prej.predmeti });
      // odjemalec brez natisnjenega zapisa (pred funkcijo 31) ga ne pozna in bi ga izpustil: rokopisa, ki ga je
      // nadomestil, ni več, zato zapis ostane
      else if (!c.poznaTisk && prej.predmeti?.some((p) => p.vrsta === "tisk")) {
        const nova = JSON.parse(c.json);
        const ids = new Set(nova.predmeti.map((p) => p.id));
        nova.predmeti = [...nova.predmeti, ...prej.predmeti.filter((p) => p.vrsta === "tisk" && !ids.has(p.id))].slice(0, MAX_PREDMETOV);
        c.json = JSON.stringify(nova);
      }
      // odjemalec brez jezičkov (starejša različica) jeziček strani pusti
      if (!c.poznaJezicek && prej.jz) c.json = JSON.stringify({ ...JSON.parse(c.json), jz: prej.jz });
      if (c.json.length > meje().stranB) return res.status(413).json({ error: "Stran je prevelika. Nadaljuj na novi strani.", code: "zvezek_stran_velika" });
    }
    if (req.body?.razlicica !== o.st.razlicica) return res.status(409).json({ error: "Stran je bila medtem spremenjena drugje.", code: "zvezek_razlicica", razlicica: o.st.razlicica });
    if (poraba(o.s.id).bajti - o.st.velikost + c.json.length > meje().skupajB) return res.status(413).json({ error: "Zvezki so polni. Izbriši kakšno staro stran.", code: "zvezek_poln" });
    const razlicica = o.st.razlicica + 1;
    // Pogoj na različico tudi v zapisu: dva hkratna zapisa ne prepišeta drug drugega.
    const n = db.prepare("UPDATE zvezek_strani SET vsebina = ?, velikost = ?, razlicica = ?, updated_at = datetime('now') WHERE id = ? AND razlicica = ?").run(seal(c.json), c.json.length, razlicica, o.st.id, o.st.razlicica).changes;
    if (!n) return res.status(409).json({ error: "Stran je bila medtem spremenjena drugje.", code: "zvezek_razlicica", razlicica: db.prepare("SELECT razlicica FROM zvezek_strani WHERE id = ?").get(o.st.id).razlicica });
    // prejšnja vsebina kot različica (funkcija 35)
    try {
      shraniRazlicico(o.st, { nova: c.json.length });
    } catch (e) {
      console.error("[evklid] različica strani:", e?.message || e);
    }
    dotakni(o.z.id);
    res.json({ razlicica });
  });
  // Zgodovina različic strani (funkcija 35): seznam (najnovejša prva), vsebina ene in vrnitev. Vrnitev shrani trenutno
  // vsebino kot različico (vrnitev se da preklicati z drugo različico) in vsebino različice zapiše kot novo različico
  // strani; razlicica = različica strani na napravi (stran, spremenjena drugje, se ne prepiše).
  r.get("/:zid/strani/:sid/razlicice", (req, res) => {
    const o = svojaStran(req, res);
    if (!o) return;
    const vrstice = db.prepare(`SELECT id, razlicica, velikost, created_at FROM zvezek_razlicice WHERE stran_id = ? AND student_id = ? AND created_at > datetime('now', '-${RAZLICICE.dni} days') ORDER BY created_at DESC, id DESC`).all(o.st.id, o.s.id);
    res.json({ razlicice: vrstice.map((v) => ({ id: v.id, razlicica: v.razlicica, velikost: v.velikost, cas: `${v.created_at.replace(" ", "T")}Z` })), minut: RAZLICICE.minut, dni: RAZLICICE.dni });
  });
  const svojaRazlicica = (req, res) => {
    const o = svojaStran(req, res);
    if (!o) return null;
    const v = db.prepare(`SELECT * FROM zvezek_razlicice WHERE id = ? AND stran_id = ? AND student_id = ? AND created_at > datetime('now', '-${RAZLICICE.dni} days')`).get(id(req.params.rid), o.st.id, o.s.id);
    if (!v) return void res.status(404).json({ error: "Te različice ni več.", code: "zvezek_razlicica_ni" });
    return { ...o, v };
  };
  r.get("/:zid/strani/:sid/razlicice/:rid", (req, res) => {
    const o = svojaRazlicica(req, res);
    if (!o) return;
    // različica table iz kosov: vsebina je glava, kosi vsi kosi različice
    res.json({ id: o.v.id, razlicica: o.v.razlicica, cas: `${o.v.created_at.replace(" ", "T")}Z`, vsebina: JSON.parse(unseal(o.v.vsebina, PRAZNA) || PRAZNA), ...(o.v.glava != null ? { kosi: kosi.kosiRazlicice(o.v.id) } : {}) });
  });
  r.post("/:zid/strani/:sid/razlicice/:rid/obnovi", (req, res) => {
    const o = svojaRazlicica(req, res);
    if (!o) return;
    // tabla iz kosov: server/zvezek-kosi-razlicice.js (tudi različica pred pretvorbo, razdeljena na kose)
    if (o.st.kosi || o.v.glava != null) {
      let k;
      try {
        k = kosi.obnovi(o, req.body?.razlicica);
      } catch (e) {
        console.error("[evklid] vrnitev table iz kosov:", e?.message || e);
        return res.status(500).json({ error: "Različice ni bilo mogoče vrniti." });
      }
      if (!k.st) return res.status(k.status).json(k.body);
      dotakni(o.z.id);
      return res.json({ stran: stranJson(k.st) });
    }
    if (req.body?.razlicica !== o.st.razlicica) return res.status(409).json({ error: "Stran je bila medtem spremenjena drugje.", code: "zvezek_razlicica", razlicica: o.st.razlicica });
    if (poraba(o.s.id).bajti - o.st.velikost + o.v.velikost > meje().skupajB) return res.status(413).json({ error: "Zvezki so polni. Izbriši kakšno staro stran.", code: "zvezek_poln" });
    const nova = transakcija(() => {
      const n = db.prepare("UPDATE zvezek_strani SET vsebina = ?, velikost = ?, razlicica = ?, updated_at = datetime('now') WHERE id = ? AND razlicica = ?").run(o.v.vsebina, o.v.velikost, o.st.razlicica + 1, o.st.id, o.st.razlicica).changes;
      if (!n) return null;
      shraniRazlicico(o.st, { nujno: true });
      return db.prepare("SELECT * FROM zvezek_strani WHERE id = ?").get(o.st.id);
    })();
    if (!nova) return res.status(409).json({ error: "Stran je bila medtem spremenjena drugje.", code: "zvezek_razlicica", razlicica: db.prepare("SELECT razlicica FROM zvezek_strani WHERE id = ?").get(o.st.id).razlicica });
    dotakni(o.z.id);
    res.json({ stran: stranJson(nova) });
  });
  // Prerazporedi (funkcija 9): stran gre na mesto »na« (0 = prva) med živimi stranmi zvezka; položaji se oštevilčijo
  // znova (1 … n). Vrne nov vrstni red id-jev.
  r.post("/:zid/strani/:sid/premakni", (req, res) => {
    const o = svojaStran(req, res);
    if (!o) return;
    const na = req.body?.na;
    if (!Number.isSafeInteger(na) || na < 0) return res.status(400).json({ error: "Mesto ni v pravilni obliki." });
    const ids = transakcija(() => {
      const ids = db.prepare("SELECT id FROM zvezek_strani WHERE zvezek_id = ? AND izbrisan IS NULL ORDER BY polozaj, id").all(o.z.id).map((x) => x.id);
      ids.splice(ids.indexOf(o.st.id), 1);
      ids.splice(Math.min(na, ids.length), 0, o.st.id);
      const pos = db.prepare("UPDATE zvezek_strani SET polozaj = ? WHERE id = ?");
      ids.forEach((id, k) => pos.run(k + 1, id));
      dotakni(o.z.id);
      return ids;
    })();
    res.json({ strani: ids });
  });
  // Podvoji ali kopiraj v drug zvezek (funkcija 9): kopija vsebine (šifrirana kot je) in papirja; v istem zvezku za
  // izvirnikom (brez jezička), v drugem na koncu. Prepis za iskanje gre zraven, ko je za zadnjo različico. Šteje v meje
  // kot nova stran.
  r.post("/:zid/strani/:sid/kopiraj", (req, res) => {
    const o = svojaStran(req, res);
    if (!o) return;
    const vId = req.body?.v == null ? o.z.id : idTelesa(req.body.v);
    if (Number.isNaN(vId)) return res.status(400).json({ error: "Zvezek ni v pravilni obliki." });
    const cilj = db.prepare("SELECT * FROM zvezki WHERE id = ? AND student_id = ? AND izbrisan IS NULL").get(vId, o.s.id);
    if (!cilj) return res.status(404).json({ error: "Zvezek ne obstaja." });
    const p = poraba(o.s.id);
    if (p.strani >= meje().strani) return res.status(400).json({ error: "Imaš že največ strani.", code: "zvezek_strani" });
    if (p.bajti + o.st.velikost > meje().skupajB) return res.status(413).json({ error: "Zvezki so polni. Izbriši kakšno staro stran.", code: "zvezek_poln" });
    const sid = transakcija(() => {
      let polozaj;
      if (cilj.id === o.z.id) {
        db.prepare("UPDATE zvezek_strani SET polozaj = polozaj + 1 WHERE zvezek_id = ? AND polozaj > ?").run(o.z.id, o.st.polozaj);
        polozaj = o.st.polozaj + 1;
      } else polozaj = (db.prepare("SELECT MAX(polozaj) AS m FROM zvezek_strani WHERE zvezek_id = ?").get(cilj.id).m || 0) + 1;
      dotakni(cilj.id);
      // podvojena stran v istem zvezku brez jezička (v kazalu bi bila dva enaka, kot pri sporu različic)
      let vsebina = o.st.vsebina, velikost = o.st.velikost;
      if (cilj.id === o.z.id) {
        const v = JSON.parse(unseal(o.st.vsebina, PRAZNA) || PRAZNA);
        if (v.jz) {
          delete v.jz;
          const json = JSON.stringify(v);
          [vsebina, velikost] = [seal(json), json.length];
        }
      }
      const nova = db.prepare("INSERT INTO zvezek_strani (zvezek_id, student_id, polozaj, predloga, format, vsebina, velikost) VALUES (?, ?, ?, ?, ?, ?, ?)").run(cilj.id, o.s.id, polozaj, o.st.predloga, cistFormat(o.st.format), vsebina, velikost).lastInsertRowid;
      if (o.st.kosi) kosi.kopiraj(o.st.id, nova);
      // prepis za iskanje gre zraven (brez novega klica AI), če je bil narejen za to različico strani in je prepis dovoljen
      if (prepisDovoljen(o.s.id)) db.prepare("INSERT INTO zvezek_prepisi (stran_id, student_id, razlicica, besedilo) SELECT ?, student_id, 1, besedilo FROM zvezek_prepisi WHERE stran_id = ? AND student_id = ? AND razlicica = ?").run(nova, o.st.id, o.s.id, o.st.razlicica);
      return nova;
    })();
    res.status(201).json({ stran: stranJson(db.prepare("SELECT * FROM zvezek_strani WHERE id = ?").get(sid)), meje: mejeZa(o.s.id) });
  });
  r.delete("/:zid/strani/:sid", (req, res) => {
    const o = svojaStran(req, res);
    if (!o) return;
    if (db.prepare("SELECT COUNT(*) AS n FROM zvezek_strani WHERE zvezek_id = ? AND izbrisan IS NULL").get(o.z.id).n <= 1) return res.status(400).json({ error: "Zvezek mora imeti vsaj eno stran.", code: "zvezek_zadnja" });
    db.prepare("UPDATE zvezek_strani SET izbrisan = strftime('%Y-%m-%d %H:%M:%f', 'now') WHERE id = ?").run(o.st.id);
    pobrisano(o.s.id, [o.st.id]);
    omejiKos(o.s.id);
    dotakni(o.z.id);
    res.json({ ok: true });
  });

  app.use("/api/students/:id/zvezek", (req, res, next) => (zvezekOdprt(req.parent) ? r(req, res, next) : next()));

  // Stikalo starša v zavihku Račun (vzor: /api/account/ustno-glas): samo računi z Zvezkom, sicer pot ne obstaja.
  app.get("/api/account/zvezek-iskanje", (req, res, next) => {
    if (!accounts?.ageOfStudent || !zvezekOdprt(req.parent)) return next();
    const kids = db.prepare("SELECT s.id, s.name, g.dovoljeno FROM students s LEFT JOIN zvezek_iskanje g ON g.student_id = s.id WHERE s.parent_id = ? ORDER BY s.id").all(req.parent.id);
    res.json({ profili: kids.map((k) => ({ id: k.id, ime: k.name, pod15: pod15(k.id), dovoljeno: !!k.dovoljeno })) });
  });
  app.post("/api/account/zvezek-iskanje", (req, res, next) => {
    if (!accounts?.ownerOf || !zvezekOdprt(req.parent)) return next();
    const sid = Number(req.body?.student_id);
    if (!Number.isInteger(sid) || accounts.ownerOf(sid) !== req.parent.id) return res.status(404).json({ error: "Učenec ne obstaja." });
    if (typeof req.body?.dovoli !== "boolean") return res.status(400).json({ error: "Manjka izbira." });
    transakcija(() => {
      db.prepare("INSERT INTO zvezek_iskanje (student_id, dovoljeno, spremenjeno) VALUES (?, ?, datetime('now')) ON CONFLICT(student_id) DO UPDATE SET dovoljeno = excluded.dovoljeno, spremenjeno = excluded.spremenjeno").run(sid, req.body.dovoli ? 1 : 0);
      // preklic privolitve: že narejeni prepisi profila se izbrišejo (stran se ob ponovnem vklopu prepiše znova)
      if (!req.body.dovoli && pod15(sid)) db.prepare("DELETE FROM zvezek_prepisi WHERE student_id = ?").run(sid);
    })();
    // Dokaz privolitve starša: vklop in izklop v dnevnik dostopov (kot ustno_glas_on/off).
    audit(db, { req, parentId: req.parent.id, action: req.body.dovoli ? "zvezek_iskanje_on" : "zvezek_iskanje_off", target: `student:${sid}` });
    res.json({ ok: true, dovoljeno: req.body.dovoli });
  });
}
