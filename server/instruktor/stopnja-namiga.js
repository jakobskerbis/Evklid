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

// Namigi v2: tudi »ne vem« z nadaljevanjem, ki pove, kje se je zataknil (»ne vem kje je napaka«, »ne vem kako se dela
// z vsaj«), je prošnja za pomoč. »ne vem, če/ali …« in »ne vem še« sta negotovost ob poskusu, ne prošnja.
const NE_VEM_KJE = /^(?:aha|hmm?|ok|ja|res|uf|joj)?[\s,.!-]*(?:ne\s*vem|ne\s*znam|nimam\s+pojma)(?!\p{L})[\s,.!?-]*(?!(?:(?:č|c)e|ali|al|a|(?:š|s)e|pa|to(?:č|c)no|zagotovo|(?:č|c)isto|zakaj|lepo)(?!\p{L}))\p{L}/iu;
// Poskus z razmislekom (»ne vem točno, ampak mislim …«) ni prošnja.
const POSKUS = /(?<!\p{L})(?:ampak|mislim|dobim|dobil|dobila)(?!\p{L})/iu;
export const prosiZaPomocV2 = (besedilo) => {
  const s = String(besedilo || "").trim();
  if (NE_RABIM.test(s) && !POMOC_ZNAK.test(s)) return false; // »ne rabim pomoč« je zavrnitev, ne prošnja
  return prosiZaPomoc(s) || (s.length <= 80 && !/[\d=]/.test(s) && !/hvala/i.test(s) && !POSKUS.test(s) && NE_VEM_KJE.test(s));
};

// Namigi v2: učenec je pri tej nalogi povedal, da dela sam (»ne rabim namiga«, »bom sam«, »samo povej, če je prav«).
// Ne: »brez pomoči ne znam«, »samo povej, kako naprej«, »kako bom sam vedel?«, »če bom sam, ne bom znal«.
const SAM_IZRAZ = /(?<!\p{L})(?:(?:ne\s+rabim|ne\s+potrebujem|no(?:č|c)em)\s+(?:(?:nobenega\s+)?namig\p{L}*|pomo(?:č|c)\p{L}*)|bom\s+(?:kar\s+|(?:š|s)e\s+)?(?:sam|sama)|(?:rezultat|ostalo|naprej|integral|ra(?:č|c)un)\s+bom\s+(?:kar\s+)?\p{L}+\s+(?:sam|sama)|sam(?:a)?\s+bom|samo\s+(?:mi\s+)?(?:povej|potrdi|preveri)\s*,?\s*(?:(?:č|c)e|ali|a))(?!\p{L})/iu;
const SAM_NE = /(?<!\p{L})(?:kako|kaj|ali|al|a|kdaj|zakaj|(?:č|c)e|ce)\s+(?:\p{L}+\s+)?(?:bom|sam|sama)(?!\p{L})|ne\s+bom|te(?:ž|z)ko/iu;
// Znak, da učenec pomoč potrebuje (»pomagaj, ne bom sam«, »ne rabim pomoči, samo ne vem kako naprej«): izjava ne velja.
const POMOC_ZNAK = /(?<!\p{L})(?:ne\s*vem|ne\s*znam|pomagaj\p{L}*|nimam\s+pojma|ne\s+gre)(?!\p{L})/iu;
const NE_RABIM = /(?<!\p{L})(?:ne\s+rabim|ne\s+potrebujem|no(?:č|c)em)\s+(?:(?:nobenega\s+)?namig\p{L}*|pomo(?:č|c)\p{L}*)(?!\p{L})/iu;
const SAM = { test: (s) => SAM_IZRAZ.test(s) && !SAM_NE.test(s) && !POMOC_ZNAK.test(s) };
export function delaSam(sporocila = [], { besedilo = "" } = {}) {
  if (prosiZaPomocV2(besedilo) || novaNaloga({ text: besedilo })) return false;
  if (SAM.test(String(besedilo || ""))) return true;
  const msgs = Array.isArray(sporocila) ? sporocila.slice(-MAX_SPOROCIL) : [];
  let tema;
  for (let k = msgs.length - 1; k >= 0; k--) {
    const m = msgs[k];
    if (m?.role === "assistant") {
      // Zaključena naloga ali druga tema: izjava velja le za nalogo, pri kateri jo je dal (kot štetje zatikov).
      const meta = m.meta ?? parseMeta(besediloOd(m));
      if (meta?.done) return false;
      const t = meta?.topic ? fold(meta.topic) : null;
      if (tema === undefined) tema = t;
      else if (t && tema && t !== tema) return false;
      continue;
    }
    if (m?.role !== "user") continue;
    const t = besediloOd(m);
    if (prosiZaPomocV2(t)) return false;
    if (SAM.test(t)) return true;
    if (novaNaloga(m)) return false;
  }
  return false;
}
const SAM_OPOMBA = "Koda: učenec je pri tej nalogi povedal, da dela sam. Pravilen korak kratko potrdi; pri napaki pokaži, kje je, brez pravilnega rezultata. Ne dodajaj namigov ali navodil za naslednji korak, dokler sam ne prosi za pomoč; sporočilo konča kratko vprašanje o njegovem naslednjem koraku, brez namiga. Če koraka brez postopka ne moreš preveriti, ga vprašaj po postopku. Ne izdaj končnega rezultata (razen ob izrecnem »Reši«).";

// Namigi v2 (načrt »Dvig AI-inštruktorja na 8,8«, j 9. 12. 2026 »K« na nadaljevanje): privzeto izklopljeno do j-jeve
// kartice po meritvi; EVKLID_NAMIGI_V2=1 ali EVKLID_KANDIDAT_KODA=1 (meritev) vklopi.
export const namigiV2On = (env = process.env) => env.EVKLID_NAMIGI_V2 === "1" || env.EVKLID_KANDIDAT_KODA === "1";

// Nova naloga (pregled 2): dolgo sporočilo, »nova/naslednja naloga«, slika. Tu se štetje ustavi (zatik pri prvem
// poskusu nove naloge še šteje, prejšnja naloga ne več).
const NOVA = /(?<!\p{L})(?:nova|novo|naslednja|naslednjo|druga|drugo|še\s+ena|še\s+eno)\s+nalog\p{L}*|^\s*naloga(?!\p{L})/iu;
export const novaNaloga = (m) => {
  const s = besediloOd(m).trim();
  return s.length > 150 || NOVA.test(s) || (Array.isArray(m?.content) && m.content.some((b) => b?.type === "image"));
};

const fold = (s) => String(s || "").toLowerCase().normalize("NFD").replace(/[̀-ͯ]/g, "").replace(/\s+/g, " ").trim();
// Besedilo sporočila: niz ali vsebina API ([{ type: "text", text }]) brez skritih opomb strežnika (server/instruktor/skrite-opombe.js).
// Opomba: messages.display_text nima vrstice META; podaj api_content (content) ali že prebrano meta.
function besediloOd(m) {
  if (typeof m?.text === "string") return m.text;
  if (Array.isArray(m?.content)) return m.content.filter((b) => b?.type === "text" && !isHiddenNote(b.text)).map((b) => b.text).join("\n");
  return typeof m?.content === "string" ? m.content : "";
}

/**
 * @param {{ role: "user"|"assistant", text?: string, content?: any, meta?: object }[]} sporocila zadnja sporočila pogovora (najstarejše prvo)
 * @param {{ besedilo?: string, nizjiRazredi?: boolean }} [zdaj] trenutno učenčevo sporočilo (še brez odgovora); OŠ 1.–5.
 * @returns {null | { zatikov: number, stopnicka: number, opomba: string }}
 */
export function stopnjaNamiga(sporocila = [], { besedilo = "", nizjiRazredi = false, env = process.env } = {}) {
  const msgs = Array.isArray(sporocila) ? sporocila.slice(-MAX_SPOROCIL) : [];
  const v2on = namigiV2On(env);
  const prosi = v2on ? prosiZaPomocV2 : prosiZaPomoc;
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
    const zatik = meta.error === 1 || (u >= 0 && prosi(besediloOd(msgs[u])));
    if (!zatik) break;
    zatikov++;
    if (u >= 0 && novaNaloga(msgs[u])) break; // prvi poskus nove naloge šteje, prejšnja naloga ne
    k = u; // en par (učenec, inštruktor) šteje enkrat
  }
  if (novaNaloga({ text: besedilo })) return null; // nova naloga: lestvica se začne znova
  // Namigi v2: zatiki, medtem ko je veljala izjava »dela sam«, ne štejejo (namigov takrat ni dobil; poziv: nikoli za
  // več hkrati). Prva prošnja za pomoč po izjavi začne lestvico pri 1. stopnički.
  if (v2on && delaSam(msgs)) zatikov = 0;
  const zdaj = prosi(besedilo);
  if (!zatikov && !zdaj) return null;
  // OŠ 1.–5.: poziv 1. stopničko (vprašanje o lastnem razmisleku) preskoči.
  const stopnicka = Math.min(STOPNICKE.length, zatikov + 1 + (nizjiRazredi ? 1 : 0));
  const pogoj = zdaj ? "Učenec zdaj prosi za pomoč, zato je" : "Če se zatakne tudi zdaj (napačen korak ali prosi za pomoč), je";
  const prej = zatikov ? `Koda: učenec se je pri tej nalogi zataknil že ${zatikov}-krat. ` : "Koda: ";
  // Namigi v2: prejšnji namig ni zadoščal, zato naslednji ne sme biti isti (izhodišče zlatega nabora: isto vprašanje
  // trikrat zapored, vprašanje po podatku iz besedila, preskok do cele enačbe po enem »ne vem«).
  const v2 = v2on && zdaj && zatikov > 0 && stopnicka < STOPNICKE.length
    ? " Prejšnji namig ni zadoščal: ne ponovi istega vprašanja ali namiga z drugimi besedami in ne sprašuj po podatku, ki je v besedilu naloge; dodaj eno novo, konkretnejšo informacijo. Izraza, enačbe ali koraka, ki ga mora sestaviti učenec, ne zapiši namesto njega."
    : "";
  return {
    zatikov,
    stopnicka,
    opomba: `${prej}${pogoj} na vrsti ${stopnicka}. stopnička lestvice pomoči (${STOPNICKE[stopnicka - 1]}). Ne preskoči stopničke in ne izdaj končnega rezultata (razen ob izrecnem »Reši«).${v2}`,
  };
}

// Zaporedno nerazumevanje (F4, načrt »Dvig AI-inštruktorja na 8,8«, j 3. 12. 2026). Poziv (»Tega ne razumem«) zahteva ob
// vsaki prošnji nov pristop, ob ponovni prošnji zapored pa vrnitev k predznanju; izhodiščna meritev zlatega nabora v2
// (3. 12.) kaže, da model pristopa ne zamenja (nova_metoda 8/24), zato koda prešteje, kolikokrat zapored učenec pove,
// da razlage ne razume, in to pove v skriti opombi.
// Kratko sporočilo (do 160 znakov) z »ne razumem«, »mi ni jasno«, »še vedno ne (razumem)«, »razloži drugače« ali gumb
// »Razloži podrobneje« (besedilo gumba v živih jezikih, public/i18n chat.deeperMsg). Golo »zakaj?« šteje le za prejšnjim
// nerazumevanjem (sicer je navadno vprašanje po razlogu). Zahvala, nova naloga in poskus (»ni mi jasno, ali je x = 2«,
// »še vedno ne dobim 5«) niso nerazumevanje.
const NERAZUME = /(?<!\p{L})(?:ne\s*(?:razumem|razumen|razumemo|(?:š|s)tekam|kapiram|dojamem)|nisem\s+(?:razumel|razumela|dojel|dojela)|(?:ni\s+mi|mi\s+ni|ni)\s+jasno|(?:š|s)e\s+vedno\s+ne(?:\s+(?:razumem|vem|(?:š|s)tekam|kapiram|dojamem))?\s*[.!?…]*\s*$|razlo(?:ž|z)i\s+(?:podrobneje|preprosteje|drugače|drugace|(?:š|s)e\s+enkrat|bolj\s+preprosto))(?!\p{L})/iu;
const GUMB = /^(?:i don't really understand this|das verstehe ich nicht gut|ovo ne razumijem dobro|non ho capito bene|ezt nem igazán értem)\b/i;
const ZAKAJ = /^\s*(?:a\s+|ampak\s+|pa\s+)?zakaj(?:\s+(?:tako|pa|to|ravno\s+\S{1,12}))?\s*[?!.…]*\s*$/iu;
const mozno = (s) => s.length > 0 && s.length <= 160 && !/hvala/i.test(s) && !novaNaloga({ text: s });
// Poskus ali vprašanje o rezultatu (»=«, število z »?«) ni nerazumevanje razlage.
const poskus = (s) => /=/.test(s) || /\d[^\n]*\?/.test(s);
export const neRazume = (besedilo) => {
  const s = String(besedilo || "").trim();
  return mozno(s) && (GUMB.test(s) || (NERAZUME.test(s) && !poskus(s)));
};
const zakaj = (besedilo) => {
  const s = String(besedilo || "").trim();
  return mozno(s) && ZAKAJ.test(s);
};

/**
 * @param {{ role: "user"|"assistant", text?: string, content?: any }[]} sporocila zadnja sporočila pogovora (najstarejše prvo)
 * @param {{ besedilo?: string }} [zdaj] trenutno učenčevo sporočilo
 * @returns {null | { zapored: number, opomba: string }}
 */
export function nerazumevanjeOpomba(sporocila = [], { besedilo = "" } = {}) {
  if (!neRazume(besedilo) && !zakaj(besedilo)) return null;
  const msgs = Array.isArray(sporocila) ? sporocila.slice(-MAX_SPOROCIL) : [];
  const veriga = [besedilo];
  for (let k = msgs.length - 1; k >= 0; k--) {
    if (msgs[k]?.role !== "user") continue;
    const t = besediloOd(msgs[k]);
    if (!neRazume(t) && !zakaj(t)) break;
    veriga.push(t);
  }
  // Veriga brez pravega »ne razumem« (samo »zakaj?«) je navadno vprašanje.
  const zapored = veriga.findLastIndex((t) => neRazume(t)) + 1;
  if (!zapored) return null;
  const deli = [
    zapored === 1 ? "Koda: učenec pove, da razlage ne razume." : `Koda: učenec že ${zapored}-krat zapored pove, da ne razume; dosedanje razlage niso pomagale.`,
    "Ne ponovi iste razlage ali istega primera z drugimi besedami: uporabi pristop, ki ga v tem pogovoru še nisi uporabil (konkreten primer z majhnimi števili, skica ali tabela, analogija iz vsakdana, manjši koraki), in začni pri zadnjem koraku, ki ga je razumel.",
  ];
  if (zapored >= 2) deli.push("Ker prosi zapored, se vrni korak nazaj k predznanju, na katerem ta del gradi, in ga razloži od začetka.");
  deli.push("Okvirja »Zapomni si« z istim dejstvom ne ponovi.");
  return { zapored, opomba: deli.join(" ") };
}

// Vklop v klepetu (server/app.js): privzeto vklopljeno (j 3. 12. 2026 »Vklopi zdaj«, po meritvi #1337: nova_metoda
// javno 8→14/24, skrito 14→17/24, napačne sodbe enake). Izklop brez nove objave: EVKLID_OPOMBE_POMOCI=0 v Renderju.
// EVKLID_KANDIDAT_KODA=1 jih vklopi tudi ob izklopu (meritev, scripts/meritve/meri-zlati-nabor.mjs --kandidat-koda).
export const opombePomociOn = (env = process.env) => env.EVKLID_OPOMBE_POMOCI !== "0" || env.EVKLID_KANDIDAT_KODA === "1";
export const POMOC_TAG = "stopnja_pomoci";

/**
 * Skrita opomba za trenutno sporočilo: stopnička lestvice pomoči (samo način A brez prošnje za rešitev) ali, ko učenec
 * pove, da ne razume, zahteva po novem pristopu (poziv ima za »Tega ne razumem« svoje pravilo, zato tedaj brez
 * stopničke, le meja: rezultata ne izdaj). nizjiRazredi: OŠ 1.–5., kjer poziv 1. stopničko preskoči.
 * Prazen niz, ko koda nima kaj povedati.
 */
export function opombaPomoci(sporocila = [], { besedilo = "", nacin = "A", resi = false, nizjiRazredi = false, env = process.env } = {}) {
  const vodenje = nacin === "A" && !resi;
  const ner = nerazumevanjeOpomba(sporocila, { besedilo });
  const sam = vodenje && !ner && namigiV2On(env) && delaSam(sporocila, { besedilo });
  const lestvica = vodenje && !ner && !sam ? stopnjaNamiga(sporocila, { besedilo, nizjiRazredi, env }) : null;
  const deli = ner ? [ner.opomba, ...(vodenje ? ["Končnega rezultata ne izdaj (razen ob izrecnem »Reši«)."] : [])] : sam ? [SAM_OPOMBA] : lestvica ? [lestvica.opomba] : [];
  if (!deli.length) return "";
  return [`<${POMOC_TAG}>`, ...deli, "Te opombe ne omenjaj.", `</${POMOC_TAG}>`].join("\n");
}
