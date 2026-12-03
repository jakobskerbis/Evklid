// Stopnja namiga v kodi (P1-6; načrt kakovosti pred obsegom, j 25. 11. 2026: »A gradi module, B jih vklopi«).
// Strežnik prešteje, kolikokrat se je učenec pri trenutni nalogi že zataknil, in inštruktorju v skriti opombi pove,
// katera stopnička »Lestvice pomoči« iz poziva (način A, točka 3) pride na vrsto. Tako model ne preskoči stopničke in
// ne izda rešitve zato, ker je pozabil, koliko namigov je že dal.
//
// Zatik: odgovor inštruktorja na učenčevo sporočilo ima META error=1 (vsebinska napaka) ali pa je učenec prosil za
// pomoč (»ne vem«, »namig«, »pomagaj«, »ne razumem« …). Štetje se ustavi pri prvem odgovoru brez zatika (učenec je
// naredil korak prav), pri done=1, pri načinu B, pri oznaki (flag) in pri drugi temi. Brez zatika vrne null (brez
// dodatnih žetonov). Brez AI, brez stanja; profil B odloči, kje opombo doda (#539).
import { parseMeta } from "./meta.js";
import { isHiddenNote } from "./skrite-opombe.js";

export const STOPNICKE = [
  "vprašanje, ki ga usmeri k lastnemu razmisleku",
  "splošen namig: kateri pojem, pravilo ali zveza tu pride v poštev",
  "natančen namig: kateri korak sledi in s katero količino, brez izračuna",
  "ta en korak narediš skupaj z njim, z razlogom; ostalo dokonča sam",
];
const MAX_SPOROCIL = 40;
// Prošnja za pomoč (pregled 2 in 3): celo sporočilo je »ne vem« ali podobno, ali pa je v njem izrecna prošnja
// (»pomagaj«, »daj mi namig«, »rabim pomoč«). Zahvala (»hvala za pomoč«) in poskus (»ne vem, če je prav: x = 3«,
// »ne znam si predstavljati, a mislim …«) nista prošnja: preveč štetja bi inštruktorja potisnilo previsoko po lestvici.
const CELA = /^(?:ne\s*vem|ne\s*znam|ne\s*razumem|ne\s*(?:š|s)tekam|ne\s*kapiram|nimam\s+pojma|ne\s+gre|kako\s+naprej|zataknil[ao]?\s+sem\s+se|obti(?:č|c)al[ao]?\s+sem|help|hint|idk)(?:\s+(?:več|vec|tega|naprej|kako|prosim|res|nič|nic))*[\s.!?…]*$/iu;
const PROSNJA = /(?<!\p{L})(?:pomagaj\p{L}*|(?:daj(?:te)?(?:\s+mi)?|rabim|potrebujem|prosim\s+za|lahko\s+dobim)\s+(?:(?:še\s+)?en\s+)?(?:namig|pomo(?:č|c))|namig\s+prosim|(?:a|ali)\s+(?:mi\s+)?lahko\s+pomaga(?:š|s)|zataknil[ao]?\s+sem\s+se|obti(?:č|c)al[ao]?\s+sem)(?!\p{L})/iu;

// Samo kratko sporočilo brez poskusa (do 80 znakov, brez števk in »=«) in brez zahvale.
export const prosiZaPomoc = (besedilo) => {
  const s = String(besedilo || "").trim();
  return s.length <= 80 && !/[\d=]/.test(s) && !/hvala/i.test(s) && (CELA.test(s) || PROSNJA.test(s));
};

// Nova naloga (pregled 2): dolgo sporočilo, »nova/naslednja naloga«, slika. Tu se štetje ustavi (zatik pri prvem
// poskusu nove naloge še šteje, prejšnja naloga ne več).
const NOVA = /(?<!\p{L})(?:nova|novo|naslednja|naslednjo|druga|drugo|še\s+ena|še\s+eno)\s+nalog\p{L}*|^\s*naloga(?!\p{L})/iu;
export const novaNaloga = (m) => {
  const s = besediloOd(m).trim();
  return s.length > 150 || NOVA.test(s) || (Array.isArray(m?.content) && m.content.some((b) => b?.type === "image"));
};

const fold = (s) => String(s || "").toLowerCase().normalize("NFD").replace(/[̀-ͯ]/g, "").replace(/\s+/g, " ").trim();
// Besedilo sporočila: niz ali vsebina API ([{ type: "text", text }]) brez skritih opomb strežnika (server/skrite-opombe.js).
// Opomba: messages.display_text nima vrstice META; podaj api_content (content) ali že prebrano meta.
function besediloOd(m) {
  if (typeof m?.text === "string") return m.text;
  if (Array.isArray(m?.content)) return m.content.filter((b) => b?.type === "text" && !isHiddenNote(b.text)).map((b) => b.text).join("\n");
  return typeof m?.content === "string" ? m.content : "";
}

/**
 * @param {{ role: "user"|"assistant", text?: string, content?: any, meta?: object }[]} sporocila zadnja sporočila pogovora (najstarejše prvo)
 * @param {{ besedilo?: string }} [zdaj] trenutno učenčevo sporočilo (še brez odgovora)
 * @returns {null | { zatikov: number, stopnicka: number, opomba: string }}
 */
export function stopnjaNamiga(sporocila = [], { besedilo = "" } = {}) {
  const msgs = Array.isArray(sporocila) ? sporocila.slice(-MAX_SPOROCIL) : [];
  let zatikov = 0;
  let tema;
  for (let k = msgs.length - 1; k >= 0; k--) {
    const m = msgs[k];
    if (m?.role !== "assistant") continue;
    const meta = m.meta ?? parseMeta(besediloOd(m));
    if (!meta || meta.done || meta.mode === "B" || (meta.flag && meta.flag !== "none")) break;
    const t = meta.topic ? fold(meta.topic) : null;
    if (tema === undefined) tema = t;
    else if (t && tema && t !== tema) break;
    let u = k - 1;
    while (u >= 0 && msgs[u]?.role !== "user") u--;
    const zatik = meta.error === 1 || (u >= 0 && prosiZaPomoc(besediloOd(msgs[u])));
    if (!zatik) break;
    zatikov++;
    if (u >= 0 && novaNaloga(msgs[u])) break; // prvi poskus nove naloge šteje, prejšnja naloga ne
    k = u; // en par (učenec, inštruktor) šteje enkrat
  }
  if (novaNaloga({ text: besedilo })) return null; // nova naloga: lestvica se začne znova
  const zdaj = prosiZaPomoc(besedilo);
  if (!zatikov && !zdaj) return null;
  const stopnicka = Math.min(STOPNICKE.length, zatikov + 1);
  const pogoj = zdaj ? "Učenec zdaj prosi za pomoč, zato je" : "Če se zatakne tudi zdaj (napačen korak ali prosi za pomoč), je";
  const prej = zatikov ? `Koda: učenec se je pri tej nalogi zataknil že ${zatikov}-krat. ` : "Koda: ";
  return {
    zatikov,
    stopnicka,
    opomba: `${prej}${pogoj} na vrsti ${stopnicka}. stopnička lestvice pomoči (${STOPNICKE[stopnicka - 1]}). Ne preskoči stopničke in ne izdaj končnega rezultata (razen ob izrecnem »Reši«).`,
  };
}

// Zaporedno nerazumevanje (F4, načrt »Dvig AI-inštruktorja na 8,8«, j 3. 12. 2026). Poziv (»Tega ne razumem«) zahteva ob
// vsaki prošnji nov pristop; izhodiščna meritev zlatega nabora v2 (3. 12.) kaže, da ga model ne zamenja (nova_metoda
// 8/24), zato koda prešteje, kolikokrat zapored učenec pove, da razlage ne razume, in to pove v skriti opombi.
// Kratko sporočilo (do 160 znakov) z »ne razumem«, »še vedno ne«, »razloži drugače« ali samo »zakaj?«; zahvala in nova
// naloga nista nerazumevanje.
const NERAZUME = /(?<!\p{L})(?:ne\s*(?:razumem|razumen|(?:š|s)tekam|kapiram|dojamem)|ni\s+mi\s+jasno|(?:š|s)e\s+vedno\s+ne|razlo(?:ž|z)i\s+(?:podrobneje|preprosteje|drugače|drugace|(?:š|s)e\s+enkrat|bolj\s+preprosto))(?!\p{L})/iu;
const ZAKAJ = /^\s*(?:a\s+|ampak\s+|pa\s+)?zakaj\s*[?!.…]*\s*$/iu;
export const neRazume = (besedilo) => {
  const s = String(besedilo || "").trim();
  return s.length > 0 && s.length <= 160 && !/hvala/i.test(s) && (NERAZUME.test(s) || ZAKAJ.test(s)) && !novaNaloga({ text: s });
};

/**
 * @param {{ role: "user"|"assistant", text?: string, content?: any }[]} sporocila zadnja sporočila pogovora (najstarejše prvo)
 * @param {{ besedilo?: string }} [zdaj] trenutno učenčevo sporočilo
 * @returns {null | { zapored: number, opomba: string }}
 */
export function nerazumevanjeOpomba(sporocila = [], { besedilo = "" } = {}) {
  if (!neRazume(besedilo)) return null;
  const msgs = Array.isArray(sporocila) ? sporocila.slice(-MAX_SPOROCIL) : [];
  let prej = 0;
  for (let k = msgs.length - 1; k >= 0; k--) {
    if (msgs[k]?.role !== "user") continue;
    if (!neRazume(besediloOd(msgs[k]))) break;
    prej++;
  }
  const zapored = prej + 1;
  const deli = [
    zapored === 1 ? "Koda: učenec pove, da razlage ne razume." : `Koda: učenec že ${zapored}-krat zapored pove, da ne razume; dosedanje razlage niso pomagale.`,
    "Ne ponovi iste razlage ali istega primera z drugimi besedami: uporabi pristop, ki ga v tem pogovoru še nisi uporabil (konkreten primer z majhnimi števili, skica ali tabela, analogija iz vsakdana, manjši koraki), in začni pri zadnjem koraku, ki ga je razumel.",
  ];
  if (zapored >= 3) deli.push("Vrni se korak nazaj k predznanju, na katerem ta del gradi, in ga razloži od začetka.");
  deli.push("Okvirja »Zapomni si« z istim dejstvom ne ponoviš.");
  return { zapored, opomba: deli.join(" ") };
}

// Vklop v klepetu (server/app.js): privzeto izklopljeno, dokler meritev (3 zagoni prej, 3 potem) in kartica j ne
// odločita. EVKLID_KANDIDAT_KODA=1 vklopi kandidata kode za meritev (scripts/meri-zlati-nabor.mjs --kandidat-koda).
export const opombePomociOn = (env = process.env) => env.EVKLID_OPOMBE_POMOCI === "1" || env.EVKLID_KANDIDAT_KODA === "1";
export const POMOC_TAG = "stopnja_pomoci";

/**
 * Skrita opomba za trenutno sporočilo: stopnička lestvice pomoči (samo način A brez prošnje za rešitev) in zaporedno
 * nerazumevanje (oba načina). Prazen niz, ko kode nima kaj povedati.
 */
export function opombaPomoci(sporocila = [], { besedilo = "", nacin = "A", resi = false } = {}) {
  const lestvica = nacin === "A" && !resi ? stopnjaNamiga(sporocila, { besedilo }) : null;
  const ner = nerazumevanjeOpomba(sporocila, { besedilo });
  const deli = [lestvica?.opomba, ner?.opomba].filter(Boolean);
  if (!deli.length) return "";
  return [`<${POMOC_TAG}>`, ...deli, "Te opombe ne omenjaj.", `</${POMOC_TAG}>`].join("\n");
}
