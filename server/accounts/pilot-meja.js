// Meja inštruktorja za pilot in lastnika (j 2026-11-06 12:14).
// - Član pilota: potrjen e-naslov v EVKLID_PILOT_EMAILS ali porabljena koda vabila, ki je še na seznamu EVKLID_VABILA
//   (#751, server/accounts/vabila.js; koda se porabi šele ob potrditvi e-naslova), do vključno EVKLID_PILOT_DO (privzeto 2027-01-31, j 1. 12. 2026; po
//   slovenskem času). Do konca pilota ima VSAK profil računa (j 2026-11-06 17:0x) brezplačno mejo PLAČANEGA paketa
//   svoje stopnje (stopnja na začetku meseca, strošek AI krije j), potem samodejno spet svoj običajni paket.
// - Lastnik: potrjen e-naslov v EVKLID_ADMIN_EMAILS. Inštruktor brez meje (brez zaustavitve), poraba se še vedno
//   zapiše (server/poraba/usage.js log), poročilo marže jo prikaže ločeno (server/poraba/advice.js).
// Brez potrjenega e-naslova ne velja nič od tega: sicer bi se kdorkoli registriral s tujim naslovom.

import { inviteHashValid } from "./vabila-kode.js";

// Zadnji dan pilota (j 1. 12. 2026: 31. 1. 2027; prej 15. 12. 2026). Velja, kadar EVKLID_PILOT_DO ni nastavljen ali ni
// veljaven. render.yaml ne sme imeti zgodnejšega datuma (test/pilot/pilot-konec.test.js): ob podaljšanju spremeni oba.
export const PILOT_DO_DEFAULT = "2027-01-31";
// Največ profilov na računu člana pilota, dokler pilot traja (j 2026-11-06 18:3x). Po koncu pilota obstoječi profili
// ostanejo (nič se ne izbriše), novih pa ni več kot po paketu.
export const PILOT_PROFILES = 4;
// ODLOČITEV j (pregled #477 A3-2, odprto do j): ali se ob začetku meseca zaklene tudi oblika meje (en profil ali
// Družina). true (privzeto, varneje): oblika ob prvem pogledu v mesecu velja ves mesec – nov (tudi prazen) profil
// sredi meseca meje ne dvigne na Družino; profili si delijo zaklenjeno mejo. false: oblika sproti po številu profilov
// (drugi profil sredi meseca takoj da mejo Družine).
export const PILOT_LOCK_PROFILES = true;

// Seznam e-naslovov iz okolja (EVKLID_ADMIN_EMAILS, EVKLID_PILOT_EMAILS): ločila vejica, podpičje ali presledek,
// male črke. Edini razčlenjevalnik za oba seznama (pregled #477 B3: skrbnik in »brez meje« se morata ujemati).
export const emailList = (v) =>
  String(v || "")
    .split(/[,;\s]+/)
    .map((e) => e.trim().toLowerCase())
    .filter(Boolean);
const list = emailList;

const verifiedEmail = (p) => (p && !p.is_guest && p.email_verified_at ? String(p.email || "").trim().toLowerCase() : "");

// Odmik Europe/Ljubljana od UTC (ms) ob trenutku t (CET +1 h, CEST +2 h). Oblikovalnik je en sam za modul: nov
// Intl.DateTimeFormat na vsak klic je bil ~10 % procesorja na sporočilo inštruktorju (K-14, meritev 26. 11. 2026).
const LJ_PARTS = new Intl.DateTimeFormat("en-US", { timeZone: "Europe/Ljubljana", hourCycle: "h23", year: "numeric", month: "2-digit", day: "2-digit", hour: "2-digit", minute: "2-digit", second: "2-digit" });
function ljubljanaOffsetMs(t) {
  const parts = Object.fromEntries(LJ_PARTS.formatToParts(new Date(t)).map((x) => [x.type, x.value]));
  return Date.UTC(+parts.year, +parts.month - 1, +parts.day, +parts.hour, +parts.minute, +parts.second) - t;
}
// Polnoč (začetek dneva) po slovenskem času za dan "YYYY-MM-DD" (ms). Izid je odvisen samo od dneva: zapomnimo si ga
// (v praksi en sam dan, konec pilota; meja velikosti samo za vsak primer).
const midnights = new Map();
function ljubljanaMidnight(day) {
  let ms = midnights.get(day);
  if (ms === undefined) {
    const utc = Date.parse(`${day}T00:00:00Z`);
    ms = utc - ljubljanaOffsetMs(utc - ljubljanaOffsetMs(utc));
    if (midnights.size >= 64) midnights.clear();
    midnights.set(day, ms);
  }
  return ms;
}
const MAX_AHEAD_MS = 366 * 86400000;
const warned = new Set();

// Konec pilota (ms): polnoč po slovenskem času na koncu dneva EVKLID_PILOT_DO (pozimi in poleti, pregled #477 B4).
// Neobstoječ dan (2026-11-31), napačen zapis ali datum več kot eno leto naprej (tipkarska napaka v letu): privzeti
// datum in opozorilo v dnevniku (pregled #477 B5), nikoli pilot brez konca.
export function pilotEndMs(env = process.env, now = Date.now()) {
  const next = new Date(Date.parse(`${pilotLastDay(env, now)}T00:00:00Z`) + 86400000).toISOString().slice(0, 10);
  return ljubljanaMidnight(next);
}
// Zadnji dan pilota "LLLL-MM-DD" (veljaven EVKLID_PILOT_DO ali privzeti), za prikaz v zavihku Račun.
export function pilotLastDay(env = process.env, now = Date.now()) {
  const raw = String(env.EVKLID_PILOT_DO || "").trim();
  let day = PILOT_DO_DEFAULT;
  if (raw) {
    const t = Date.parse(`${raw}T00:00:00Z`);
    const real = /^\d{4}-\d{2}-\d{2}$/.test(raw) && Number.isFinite(t) && new Date(t).toISOString().slice(0, 10) === raw;
    if (real && t - now <= MAX_AHEAD_MS) day = raw;
    else if (!warned.has(raw)) {
      warned.add(raw);
      console.warn(`[evklid] EVKLID_PILOT_DO="${raw}" ni veljaven datum (ali je več kot eno leto naprej); velja ${PILOT_DO_DEFAULT}.`);
    }
  }
  return day;
}
// Koliko koledarskih dni po slovenskem času je od danes do zadnjega dne pilota: zadnji dan 0, dan prej 1, po koncu
// negativno (za /healthz/stanje → pilot in Stražo, server/jedro/zdravje.js). Razlika dveh koledarskih datumov, ne ur, zato je
// dan s 25 ali 23 urami (prehod na zimski ali poletni čas) ne zamakne.
export function pilotDaysLeft(env = process.env, now = Date.now()) {
  const today = new Date(now + ljubljanaOffsetMs(now)).toISOString().slice(0, 10);
  return (Date.parse(`${pilotLastDay(env, now)}T00:00:00Z`) - Date.parse(`${today}T00:00:00Z`)) / 86400000;
}

// Ali je e-naslov na seznamu pilota ali skrbnikov (ne glede na potrditev ali datum): za takšne naslove strežnik
// nikoli ne vrne razvojne povezave za potrditev ali ponastavitev (pregled #477 A: devLinks).
export function privilegedEmail(email, env = process.env) {
  const e = String(email || "").trim().toLowerCase();
  return !!e && (list(env.EVKLID_PILOT_EMAILS).includes(e) || list(env.EVKLID_ADMIN_EMAILS).includes(e));
}

// Ali je račun (vrstica parents) član pilota ob času now. EVKLID_PILOT_EMAILS je ročni seznam lastnika: vanj sodijo
// samo polnoletni (pilot samo s polnoletnimi, N-11); naloge in meritve pilota mladoletnim zapre pilotMember.
export function isPilotParent(p, now = Date.now(), env = process.env) {
  const email = verifiedEmail(p);
  if (!email || now >= pilotEndMs(env, now)) return false;
  // Član iz kode: koda porabljena, še na seznamu in oznaka pilota (pilot_at) še stoji. Ko jo skrbnik odstrani
  // (»Odstrani«, server/pilot/pilot-naloge.js) ali ko je koda umaknjena (endRevokedInvites v server/accounts/index.js), se
  // konča tudi meja (#819).
  return list(env.EVKLID_PILOT_EMAILS).includes(email) || (!!p.pilot_invite_at && !!p.pilot_at && inviteHashValid(p.pilot_invite_hash, env));
}

// Ali je račun v pilotu za naloge, preizkus znanja, obvestila in mnenja (server/pilot/pilot-naloge.js pilotMember; AUDIT-143,
// j 1. 12. 2026 »Seznam = polno članstvo«): vsak, ki ima mejo pilota (isPilotParent zgoraj: potrjen naslov s seznama
// EVKLID_PILOT_EMAILS ali porabljena koda vabila), in račun, ki ga je skrbnik dodal (pilot_at, »Dodaj«; meje pilota
// nima). Konec pilota velja za vse: po EVKLID_PILOT_DO ni član nihče.
export function isPilotAccount(p, now = Date.now(), env = process.env) {
  if (!p || p.is_guest || now >= pilotEndMs(env, now)) return false;
  return !!p.pilot_at || isPilotParent(p, now, env);
}

// Ali je račun lastnik (skrbnik po EVKLID_ADMIN_EMAILS s potrjenim e-naslovom). Zastavica is_admin v bazi sama
// ne zadošča (j 2026-11-06: skrbniški račun brez potrjenega e-naslova ne dobi izjeme).
export function isOwnerParent(p, env = process.env) {
  const email = verifiedEmail(p);
  return !!email && list(env.EVKLID_ADMIN_EMAILS).includes(email);
}
