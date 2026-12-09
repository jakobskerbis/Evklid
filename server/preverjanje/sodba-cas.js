// Sodba učenčevega koraka s SymPy (naročilo j, 6. 12. 2026: »čim več matematičnih sodb naj temelji na neodvisnem,
// determinističnem in preverljivem matematičnem sistemu«). Dopolnjuje server/sodba-koraka.js (stepVerdict): kliče se
// samo, ko stepVerdict ne sodi, in uporablja obstoječe ukaze workerja (server/cas/worker.py): korak (PV-06), solve,
// diff, int, equal, value, units. Nove matematike ni: ta modul samo prebere nalogo in trditve (naloga.js) in izbere ukaz.
//
// Načela (docs/preverjanje.md):
//   - »pravilno« samo, ko je učenčev KONČNI odgovor primerjan z rezultatom NALOGE in ga je SymPy potrdil simbolno
//     (how "symbolic"; pri zaokroženih vrednostih "numeric", status numericno); notranja skladnost verige (»5 + 12 = 17«)
//     nikoli ne pomeni, da je korak pravilen (formula je lahko napačna);
//   - »napačno« ob protiprimeru ali drugačni množici rešitev (tudi s številsko primerjavo, how pove način);
//   - »nepopolno«, ko manjkajo rešitve (izguba) v končnem odgovoru;
//   - sicer null: raje brez sodbe kot napačna sodba. Tudi ob vsakem dvomu (hipoteza, citat, zavrnjen kandidat).
import { casCheck } from "../cas.js";
import { NOTE_TAG } from "../live-check.js";
import { WRONG_RULES, PARTIAL_RULES, RIGHT_RULES } from "../sodba-koraka.js";
import { OTHER_SYSTEM, SKIP_LINE } from "./besedilo-trditev.js";
import { parse as mparse, compile as mcompile } from "../../public/graph/math.js";
import { zJedrom } from "./jedro-vr.js";
import { izTeX, vSympy, neznanke, deliTrditev, relacija, prepoznajNalogo, razdeliSporocilo, ZAVRNE, decimalke, ARG_DVOUMEN } from "./naloga.js";

export const sodbaCasOn = () => process.env.EVKLID_SODBA_CAS === "1";
const PRORACUN_MS = () => Number(process.env.EVKLID_SODBA_CAS_MS) || 2500;

// Predpomnilnik izidov workerja (isti ukaz z istimi argumenti da vedno isti izid; brez osebnih podatkov, samo zapis).
const PREDPOMNILNIK = new Map();
const MAX_PP = 2000;
export const stevec = { klicev: 0, zadetkov: 0 };

function casKlic(cas, rok) {
  return async (op, args) => {
    const kljuc = `${op}\u0000${args.join("\u0001")}`;
    if (PREDPOMNILNIK.has(kljuc)) {
      stevec.zadetkov++;
      return PREDPOMNILNIK.get(kljuc);
    }
    const ostane = rok - Date.now();
    if (ostane <= 50) return { ok: null, why: "proračun časa" };
    stevec.klicev++;
    let timer;
    const r = await Promise.race([cas(op, args, { rok }), new Promise((res) => (timer = setTimeout(() => res({ ok: null, why: "proračun časa" }), ostane)))]);
    clearTimeout(timer);
    if (r && r.ok !== null && r.ok !== undefined) {
      if (PREDPOMNILNIK.size >= MAX_PP) PREDPOMNILNIK.delete(PREDPOMNILNIK.keys().next().value);
      PREDPOMNILNIK.set(kljuc, r);
    }
    return r || { ok: null };
  };
}

// Številska vrednost zapisa za worker v JS (math.js kalkulatorja), za zaokroževanje in koeficiente. null ob dvomu.
function jsVrednost(sym, scope = {}) {
  try {
    const t = String(sym).replace(/\blg\(/g, "log10(").replace(/\*\*/g, "^");
    const v = mcompile(mparse(t))(scope);
    return typeof v === "number" && Number.isFinite(v) ? v : null;
  } catch {
    return null;
  }
}
const zamenjaj = (sym, x, a) => String(sym).replace(new RegExp(`(?<![a-zA-Z_])${ubezi(x)}(?![a-zA-Z_(])`, "g"), `(${a})`);

// Koeficienti kvadratne funkcije (a, b, c) iz vrednosti v točkah; null, če ni kvadratna (ali ni polinom).
function kvadratna(sym, x = "x") {
  const f = (t) => jsVrednost(zamenjaj(sym, x, t));
  const [y0, y1, ym, y2, y3, y5] = [0, 1, -1, 2, 3, 5].map(f);
  if ([y0, y1, ym, y2, y3, y5].some((v) => v === null)) return null;
  const c = y0;
  const a = (y1 + ym) / 2 - c;
  const b = (y1 - ym) / 2;
  const ok = (t, y) => Math.abs(a * t * t + b * t + c - y) <= 1e-9 * Math.max(1, Math.abs(y));
  if (!ok(2, y2) || !ok(3, y3) || !ok(5, y5) || Math.abs(a) < 1e-12) return null;
  const r = (v) => (Math.abs(v - Math.round(v)) < 1e-9 ? Math.round(v) : v);
  return { a: r(a), b: r(b), c: r(c) };
}

// ---------------------------------------------------------------------------
// Inštruktorjevo zadnje sporočilo

// Inštruktor sprašuje po delu naloge (števec, faktor, notranja funkcija …): učenčev izraz ni rezultat vse naloge.
const DEL_NALOGE = /(?<!\p{L})(?:števec|števc\p{L}*|imenovalec|imenovalc\p{L}*|faktor\p{L}*|člen\p{L}*|oklepaj\p{L}*|kvadrat binoma|notranj\p{L}*|zunanj\p{L}*|skupn\p{L}*|koeficient\p{L}*|osnov\p{L}*|eksponent\p{L}*|potenc\p{L}*|prv\p{L}*|drug\p{L}*|najprej|vmesn\p{L}*|del\p{L}*|zamenjav\p{L}*|substituc\p{L}*|nov\p{L}* spremenljiv\p{L}*|kandidat\p{L}*|vstavi\p{L}*|preizkus\p{L}*|preveri\p{L}*|diskriminant\p{L}*|teme\p{L}*|primer\p{L}*)(?!\p{L})/iu;
// Hipoteza ali nova naloga v inštruktorjevem sporočilu: sodba proti nalogi ne velja.
// vprašanje po enem členu (»integral prvega člena«, »Odvajaj najprej prvi člen.«; enajsti pregled)
const DEL_PO_VRSTI = /(?<!\p{L})(?:prv\p{L}*|drug\p{L}*|tretj\p{L}*|zadnj\p{L}*|najprej|posamezn\p{L}*)(?!\p{L})/iu;
const DRUGA_NALOGA = /(?<!\p{L})(?:če je|reši še|zdaj reši|naslednj\p{L}*|recimo|denimo|kaj,?\s+če|kaj pa|namesto|predstavljaj si|na primer|npr|podobn\p{L}*|vaja|dodatna|zdaj pa|še ena|nova naloga|let's try|what if)(?!\p{L})|(?:^|\n)[ \t>*_]*(?:dodatna vaja|vaja|za vajo)[*_ \t]*[:：]/iu;
// »Koliko je $(2a - 3)^2$?«, »Kaj dobiš za $\sin 150^\circ$?«: vprašanje po vrednosti enega zapisa.
const DODATNO = /[∈∊]\s*[NZQRCℕℤℚℝℂ]|(?<!\p{L})(?:celoštevil\p{L}*|racionaln\p{L}*|iracionaln\p{L}*|realn\p{L}*|kompleksn\p{L}*|množic\p{L}*|drug\p{L}*|tretj\p{L}*|inverz\p{L}*|višj\p{L}*|ploščin\p{L}*|pol(?:e|i|ov|ih)|kjer|pri čemer|pozitiv\p{L}*|negativ\p{L}*|naravn\p{L}*|cel\p{L}* števil\p{L}*|vsot\p{L}*|produkt\p{L}*|razlik\p{L}*|nato|potem|še|v točk\p{L}*|največj\p{L}*|najmanjš\p{L}*|manjš\p{L}*|večj\p{L}*|samo|edin\p{L}*|nariši|skiciraj|utemelji|pojasni|preveri|ki)(?!\p{L})|[,\s](?:in|ter)\s+(?:izračunaj|zapiši|določi|odvajaj|reši|poišči|nariši|preveri|[a-z]\s*\()/iu;
const DRUGA_OSEBA = /(?<!\p{L})(?:sošol\p{L}*|učitelj\p{L}*|profesor\p{L}*|prijatelj\p{L}*|brat\p{L}*|sestr\p{L}*|mami|mama|oči|ata|knjig\p{L}*|rešitv\p{L}* (?:pravi|piše)|v rešitvah|piše|rekel|rekla|chatgpt|internet\p{L}*)(?!\p{L})/iu;
const VPRASA_ZAPIS = /(?:koliko je|koliko znaša|koliko dobiš za|kaj dobiš za|izračunaj|what is|compute)\s*\$([^$\n]{1,120})\$\s*\?*[*_\s]*$/iu;

function vprasanZapis(prevTutor, stopinje, vars) {
  const tail = String(prevTutor || "").trim().slice(-300);
  const m = VPRASA_ZAPIS.exec(tail);
  if (!m) return null;
  const plain = izTeX(`$${m[1]}$`).trim();
  // ena sama črka (»$p$«, »$D$«, »$x$«) je ime količine, ne zapis
  if (/_/.test(plain) || /^[a-zA-Z](?:_?\d)?$/.test(plain) || /[=<>≤≥]/.test(plain) || /(?<![a-zA-Z])d[a-z](?![a-zA-Z])/.test(plain)) return null;
  // »$6a/2a$«, »$\\ln e^x$« brez oklepaja: dvoumen zapis, ne sodimo (osemnajsti pregled)
  // »$\\ln a^2$« proti »2 ln|a|«: območje simbola ni znano, logaritem ne primerjamo
  if (dvoumnoDeljenje(plain) || ARG_DVOUMEN.test(plain) || /(?<![a-zA-Z])(?:ln|lg|log)/.test(plain)) return null;
  // »Koliko je $\\sin 30$?«: stopinje ali radiani? (enaindvajseti pregled)
  if (!stopinje && /(?<![a-zA-Z])(?:sin|cos|tan|tg|cot|ctg)\s*\(?\s*[-+]?\d/.test(plain) && !/°/.test(plain)) return null;
  const sym = vSympy(plain, { stopinje });
  // le neznanke naloge (»$dt$«, »$u'$« pri substituciji so druga količina)
  return sym && neznanke(sym).every((c) => vars.includes(c)) ? sym : null;
}

// Inštruktorjevo zadnje vprašanje (zadnja dva stavka): »splosno« (»Kaj dobiš?«, namig o metodi »Uporabi pravilo za
// odvod kvocienta.«, »Izračunaj še $y$.«), »del« (zapis, ki je del naloge: »Prenesi $-7$ na desno.«, »Razširi
// $(x+1)^2$.«: učenčev izraz je morda le ta del) ali »drugo« (druga količina ali nov račun: »Kolikšna je vsota
// rešitev?«, »Integriraj še $2x + 1$.«, »Kje so ničle?«, »Kaj dobiš pri x = 3?«): pri »drugo« ne sodimo (šesti pregled).
const DRUGA_KOLICINA = /(?<!\p{L})(?:dobljen\p{L}*|mej[aeio]\p{L}*|zgornj\p{L}*|spodnj\p{L}*|cel(?!otn)\p{L}+|množic\p{L}*|lih\p{L}*|sod[aeio]\p{L}*|samo|le|eno|ena|linearn\p{L}*|brez|faktor\p{L}*|tretj\p{L}*|odpad\p{L}*|tuj\p{L}*|ustreza\p{L}*|poštev|definiran\p{L}*|kvadrir\p{L}*|odlogaritm\p{L}*|logaritmir\p{L}*|sinus\p{L}*|kosinus\p{L}*|pozitiv\p{L}*|negativ\p{L}*|naravn\p{L}*|celoštevil\p{L}*|razstavljen\p{L}*|pravzaprav|resnic\p{L}*|dolžin\p{L}*|obravnav\p{L}*|razširi\s+(?!ulom)\p{L}+|v\s+primer\p{L}*|ko\s+rešiš|ko\s+odvajaš|ko\s+integriraš|ko\s+vstaviš|te\s+enačb\p{L}*|na\s+kvadrat|kvadratn\p{L}*\s+enačb\p{L}*|skozi|izhodišč\p{L}*|pazi|pozor|upoštevaj|obrn\p{L}*|zamenja\p{L}*|spremeni\p{L}*|namesto|interval\p{L}*|zaokro\p{L}*|točk\p{L}*|vsot\p{L}*|produkt\p{L}*|razlik\p{L}*|diskriminant\p{L}*|ničl\p{L}*|pol(?:e|i|ov|ih)|odstot\p{L}*|mešan\p{L}*|razcepljen\p{L}*|oblik\p{L}*|ekstrem\p{L}*|stacionar\p{L}*|tangent\p{L}*|ploščin\p{L}*|učbenik\p{L}*|piše|določen\p{L}*|nedoločen\p{L}*|povprečj\p{L}*|graf\p{L}*|preizkus\p{L}*|kandidat\p{L}*|manjš\p{L}*|večj\p{L}*|najmanjš\p{L}*|največj\p{L}*|nov\p{L}*|decimal\p{L}*|povedal\p{L}*|pogoj\p{L}*|definicijsk\p{L}*|kdaj|odvod\p{L}*|integral\p{L}*|integrir\p{L}*|odvaja\p{L}*)(?!\p{L})|zapiši\b[^.?!]*\bkot\b|(?<!\p{L})(?:pri|ko je|če je)\s+[a-z]\s*=|(?<!\p{L})od\s+\S+\s+do(?!\p{L})|enak\p{L}*\s+(?:nič|0)|(?:z|kot|v obliki|v)\s+(?:ulomk\p{L}*|potenc\p{L}*|stopinj\p{L}*|radian\p{L}*)(?!\p{L})/iu;
const PODROCNE = { pretvori: /(?<!\p{L})(?:stopinj\p{L}*|radian\p{L}*)(?!\p{L})/giu, teme: /(?<!\p{L})(?:tem\p{L}*|koordinat\p{L}*)(?!\p{L})/giu, odvod: /(?<!\p{L})(?:odvod\p{L}*|odvaja\p{L}*)(?!\p{L})/giu, integral: /(?<!\p{L})(?:integral\p{L}*|integrir\p{L}*)(?!\p{L})/giu, dolocen: /(?<!\p{L})(?:integral\p{L}*|integrir\p{L}*|določen\p{L}*)(?!\p{L})/giu };
const plosko = (x) => izTeX(String(x)).replace(/[\s(){}*·]/g, "").replace(/\^/g, "").replace(/[−–—]/g, "-");
// Ukaz za operacijo, ki ni operacija naloge (»Zdaj razstavi.« pri razširjanju, »Reši.« pri poenostavljanju), ukaz na
// dobljenem rezultatu (»Odvajaj rezultat.«, »Zdaj ga odvajaj.«: drugi odvod) ali vprašanje po številu rešitev:
// učenčev odgovor ni odgovor na nalogo, ne potrditve ne napake (sedemnajsti pregled).
const OPERACIJA = { odvod: /odvaj/iu, ekstrem: /odvaj/iu, integral: /integrir/iu, dolocen: /integrir/iu, enacba: /reš/iu, neenacba: /reš/iu, sistem: /reš/iu, razstavi: /razstav/iu, izraz: /poenostav/iu };
const GLAGOL_OPERACIJE = /(?<!\p{L})(?:odvaj\p{L}*|integrir\p{L}*|razstav\p{L}*|poenostav\p{L}*|reš(?:i|iti|iš|ita|ite|imo))(?!\p{L})/giu;
function drugaOperacija(proza, n) {
  if (/(?<!\p{L})koliko\s+(?:\p{L}+\s+){0,2}(?:rešit\p{L}*|ničel|ničl\p{L}*|korenov|možnosti)(?!\p{L})|(?<!\p{L})(?:število|števila)\s+rešit\p{L}*/iu.test(proza)) return true;
  for (const stavek of proza.split(/(?<=[.!?])\s+/)) {
    const glagoli = stavek.match(GLAGOL_OPERACIJE) || [];
    if (!glagoli.length) continue;
    if (glagoli.some((g) => !(OPERACIJA[n.vrsta] && OPERACIJA[n.vrsta].test(g)))) return true;
    if (/(?<!\p{L})(?:rezultat\p{L}*|ga|jo|ju|jih|tvoj\p{L}*|dobljen\p{L}*|to|tega|ta|izraz\p{L}*|odgovor\p{L}*)(?!\p{L})/iu.test(stavek)) return true;
  }
  return false;
}
function vprasanjeInstruktorja(prevTutor, n) {
  const t = String(prevTutor || "").replace(/\s+/g, " ").trim();
  if (!t) return "splosno";
  // vse povedi: omejitev se lahko skrije za »Dobro. Kaj dobiš?« (enajsti pregled)
  const stavki = t;
  const dovoljene = new Set([...nalogaVars(n), ...(n.vars || []), ...(n.vrsta === "teme" ? ["p", "q"] : [])]);
  const naloga = plosko(n.besedilo || "");
  let izid = "splosno";
  let spremenljivka = false;
  for (const m of stavki.matchAll(/\$([^$]+)\$/g)) {
    const c = m[1].trim();
    if (dovoljene.has(c)) {
      spremenljivka = true;
      continue;
    }
    const z = plosko(`$${c}$`);
    if (!z || !naloga.includes(z)) return "drugo";
    if (!/^[-+]?\d+$/.test(z)) izid = "del";
  }
  const proza = stavki.replace(/\$[^$]+\$/g, " ");
  if (DRUGA_OSEBA.test(proza)) return "drugo";
  if (drugaOperacija(proza, n)) return "drugo";
  // zapis v besedilu brez $ (»ko integriraš 2x«, »3/4 kot dvanajstine«): del naloge ali drugo
  const OP = String.raw`(?<![\p{L}\d])(?:\d+(?:[.,]\d+)?[a-z]?|[a-z])(?:\^\d+)?(?!\p{L})`;
  for (const m of proza.matchAll(new RegExp(String.raw`${OP}(?:\s*[-+*/·:]\s*${OP})+|(?<![\p{L}\d])\d+[a-z](?:\^\d+)?(?!\p{L})|(?<!\p{L})[a-z]\^\d+`, "gu"))) {
    const z = plosko(m[0]);
    if (!naloga.includes(z)) return "drugo";
    izid = "del";
  }
  // število v besedilu mora biti samostojno število naloge (»z 2« ni »x^2«)
  const nalogaT = izTeX(n.besedilo || "").replace(/[−–—]/g, "-");
  for (const d of proza.match(/\d+(?:[.,]\d+)?/g) || []) {
    if (!new RegExp(`(?<![\\d.,^_])${ubezi(d)}(?![\\d.,])`).test(nalogaT) && !new RegExp(`(?<![\\d.,^_])${ubezi(d.replace(",", "."))}(?![\\d.,])`).test(nalogaT)) return "drugo";
  }
  let besede = proza;
  if (PODROCNE[n.vrsta]) besede = besede.replace(PODROCNE[n.vrsta], " ");
  if (DRUGA_KOLICINA.test(besede)) return "drugo";
  // »še« brez neznanke naloge (»Integriraj še …«, »Zdaj izračunaj še določeni integral.«): nov račun
  if (/(?<!\p{L})še(?!\p{L})/u.test(proza) && !spremenljivka) return "drugo";
  return izid;
}

// Potrditev na poznejšem sporočilu le na splošno vprašanje (zaprt seznam besed: »Kaj dobiš?«, »Kako bi nadaljeval?«,
// »Odlično, kar izračunaj.«, »Izračunaj še $y$.«): pri »Katera rešitev je liha?«, »Zdaj razstavi levo stran.« učenčev
// odgovor na nalogo ni odgovor na vprašanje (sedmi pregled). Napake in nepopolnost sodi vprasanjeInstruktorja zgoraj.
const TUTOR_NEVTRALNE = new Set(("kaj dobiš dobite dobil dobila dobimo dobiva kako bi nadaljeval nadaljevala nadaljuješ nadaljuj " +
  "nadaljujva začel začela začneš začni pokaži pokažeš odlično dobro super lepo prav tako točno je to kar izračunaj izračunaš " +
  "reši rešiš rezultat končni končno odgovor poskusi poskusiš zdaj naprej lahko mi poveš povej napiši a ali si da " +
  "pravilno ok okej no torej res kajne tvoj tvoja tvoje rešitev rešitve celotno do konca in pa kakšen kakšna kakšno kakšne " +
  "kakšni gremo še koliko ga jo sedaj ti postopek nalogo katere kateri katera so razstavi razstaviti razstaviš izračunati rešiti " +
  "poenostavi poenostaviti odvajaj odvajati integriraj integrirati").split(/\s+/));
const METODA = /^(?:\p{L}+[.!,]\s+){0,2}(?:kako\s+(?:bi\s+)?(?:zdaj\s+)?(?:izračunaš|pretvoriš|rešiš|odvajaš|integriraš|poenostaviš|razstaviš|nadaljuješ|začneš)|uporabi\s|katero pravilo|kateri obrazec|razširi ulomek)/iu;
function splosnoVprasanje(prevTutor, n) {
  const t = String(prevTutor || "").replace(/\s+/g, " ").trim();
  if (!t) return true;
  const stavki = t.split(/(?<=[.!?])\s+/).filter(Boolean);
  const dovoljene = new Set([...nalogaVars(n), ...(n.vars || []), ...(n.vrsta === "teme" ? ["p", "q"] : [])]);
  const brezVar = (x) => x.replace(/\$([^$]{1,6})\$/g, (m, v) => (dovoljene.has(v.trim()) ? " VAR " : m));
  // stavek pred vprašanjem z zapisom (»Razširi $(x+1)^2$. Kaj dobiš?«): vprašanje velja za tisti zapis
  // vse povedi pred vprašanjem iz zaprtega seznama ali namig o metodi (»Obrni predznak pri 6. Kaj dobiš?«; deseti pregled;
  // »Upoštevaj, da iščemo samo pozitivne rešitve. Dobro. Kaj dobiš?«; enajsti pregled)
  for (const stavek of stavki.slice(0, -1)) {
    const prej = brezVar(stavek);
    if (/\$/.test(prej)) return false;
    if (!METODA.test(prej) && ((/[\d=<>+*/^√∫]/.test(prej)) || !(prej.match(/\p{L}+/gu) || []).every((w) => w === "VAR" || TUTOR_NEVTRALNE.has(w.toLowerCase())))) return false;
  }
  const z = brezVar(stavki.at(-1) || "");
  if (/[$\d=<>+*/^√∫]/.test(z)) return false;
  return (z.match(/\p{L}+/gu) || []).every((w) => w === "VAR" || TUTOR_NEVTRALNE.has(w.toLowerCase()));
}

// Pogoj, ki ga učenec zapiše (»pogoj: x > 1«), je pravi rob definicijskega območja naloge: tik ob meji na dovoljeni
// strani je naloga definirana, na drugi ne (sedmi pregled: »log(x - 1) = 1, pogoj x > 0« ni prebran pogoj).
function pravPogoj(n, rel, a) {
  const e = n.enacba || n.neenacba || "";
  const [l, d] = e.split(/<=|>=|=|<|>|≤|≥/);
  if (!l || !d || a === null) return false;
  const f = (t) => jsVrednost(zamenjaj(`(${l}) - (${d})`, n.x || "x", t));
  const h = 1e-6 * Math.max(1, Math.abs(a));
  const ok = (t) => f(t) !== null;
  if (rel === ">") return ok(a + h) && !ok(a - h);
  if (rel === "<") return ok(a - h) && !ok(a + h);
  if (rel === "≥") return ok(a) && ok(a + h) && !ok(a - h);
  if (rel === "≤") return ok(a) && ok(a - h) && !ok(a + h);
  if (rel === "≠") return !ok(a) && ok(a - h) && ok(a + h);
  return false;
}

// Interval naloge (»na [0, 5]«): vse končne vrednosti morajo biti v njem (worker »korak« zunanje tiho izpusti).
function vIntervalu(obm, vrednosti) {
  const m = /^([[(])\s*(.+?)\s*,\s*(.+?)\s*([\])])$/.exec(String(obm).trim());
  if (!m) return false;
  const meja = (v) => (/^-?(?:oo|∞|inf)/i.test(v) ? (v.startsWith("-") ? -Infinity : Infinity) : jsVrednost(v));
  const [a, b] = [meja(m[2]), meja(m[3])];
  if (a === null || b === null) return false;
  return vrednosti.every((y) => y !== null && (m[1] === "[" ? y >= a - 1e-12 : y > a) && (m[4] === "]" ? y <= b + 1e-12 : y < b));
}

// ---------------------------------------------------------------------------
// Trditve

const ODVOD_OZNAKA = /^(?:[a-z]\s*'{1,2}\s*(?:\(\s*x\s*\))?|y\s*'{1,2}|\(.*\)\s*'|odvod)$/;
const INT_OZNAKA = /∫|∫/;

// Neznanke naloge (za vprašanja po delu zapisa in verige).
// Zaprto branje naloge (osmi pregled): vse besedilo naloge mora biti prebrano. Besede le iz seznama navodil, en sam
// matematični zapis (pri sistemu en na enačbo), interval in zaokroževanje le v obliki, ki jo prepoznajNalogo upošteva.
// Sicer naloga skriva dodaten pogoj ali del (»na intervalu [0, 3]« pri ničlah, »v ℕ:«, »Koliko je f'(2)?«, »F(0) = 3«,
// »Rezultat zapiši z ulomkom.«, »Zaokroži na stotinke.«) ali pa je pred »dobim« že učenčev postopek (»Ker je …«).
const NALOGA_BESEDE = new Set(("reši rešite rešimo enačbo enačbe enačba enačb neenačbo neenačbe neenačba neenačb sistem " +
  "sistema izračunaj izračunajte poenostavi poenostavite izraz izraza razstavi razstavite okrajšaj ulomek ulomka " +
  "racionaliziraj imenovalec imenovalca ulomku odvajaj odvajajte funkcijo funkcije funkcija odvod odvoda določi določite " +
  "poišči poiščite integral integrala integriraj integrirajte nedoločeni nedoločen nedoločenega določeni določenega " +
  "ničle ničlo teme temena parabole parabolo pretvori koliko je dana dano dan podana " +
  "podano seštej odštej zmnoži razširi in ter enačbi polinoma ekstrem ekstreme ekstremov lokalne lokalni lokalnih").split(/\s+/));
const NALOGA_IMENA = /^(?:sin|cos|tan|tg|cot|ctg|log|ln|lg|sqrt|exp|arcsin|arccos|arctan|arctg|abs|pi|d[a-z])$/i;
function nalogaZaprta(n) {
  let t = String(n.besedilo || "").replace(/[−–—]/g, "-");
  // zahteva oblike pri drugi vrsti naloge (»Odvajaj … Rezultat poenostavi.«): oblike ne preverjamo
  if (/poenostav|razstav|okrajš|racionaliz|razširi/iu.test(t) && !["izraz", "vrednost", "razstavi"].includes(n.vrsta)) return false;
  if (n.vrsta === "dolocen") t = t.replace(/(?<!\p{L})od\s+\S+\s+do\s+/u, " ");
  if (n.obm) t = t.replace(/(?:na\s+)?interval\p{L}*\s*[[(][^\])]*[\])]|(?:,\s*)?(?:[a-z]\s*)?∈\s*[[(][^\])]*[\])]/giu, " ");
  // zaokroževanje le, kjer ga sodba upošteva (vrednost, izraz, določen integral; deveti pregled)
  if (["vrednost", "izraz", "dolocen"].includes(n.vrsta)) t = t.replace(/(?<!\p{L})(?:(?:rezultat\s+)?zaokroži\s+)?na\s+(?:\d|eno|ena|dve|dva|tri|štiri|pet)\s+(?:decimalk\p{L}*|decimaln\p{L}*\s+mest\p{L}*)(?:\s+natančno)?/iu, " ");
  if (n.vrsta === "pretvori") t = t.replace(/(?<=pretvori\s+)\d+(?:[.,]\d+)?\s*[a-zA-Zµ°/^²³]+\s+v\s+[a-zA-Zµ/^²³]+/iu, " X ");
  const dovoljene = new Set([...nalogaVars(n), ...(n.vars || []), ...Object.keys(n.def || {}), n.x || "x", "e", "i", "X"]);
  // besede: le navodila; ločila stavkov in besede ločijo zapise
  let zapisi = "";
  for (const kos of t.split(/((?<![\p{L}\d])\p{L}{2,}(?![\p{L}\d]))/u)) {
    if (/^\p{L}{2,}$/u.test(kos) && !NALOGA_IMENA.test(kos) && ![...kos].every((c) => dovoljene.has(c))) {
      if (!NALOGA_BESEDE.has(kos.toLowerCase())) return false;
      zapisi += "\u0001";
    } else zapisi += kos;
  }
  const runs = [];
  for (const r of zapisi.split(/\u0001|[.;?!](?:\s|$)|(?<=[\p{L}\u0001])\s*:(?:\s|$)|,\s/u)) {
    const z = r.trim().replace(/[.,;:?!]+$/, "").trim();
    if (!z) continue;
    for (const c of z.match(/(?<![\p{L}])\p{L}(?!\p{L})/gu) || []) if (!dovoljene.has(c) && !/^[π∫√]$/u.test(c)) return false;
    runs.push(z);
  }
  // pri sistemu en zapis na enačbo (»x + y = 5 in x - y = 1«); sicer en sam zapis
  const dovoljeno = n.vrsta === "sistem" ? (n.enacbe || []).length : 1;
  // integral: zapis se konča z »dx« (meje za njim, »|_0^2«, »[0, 3]«, niso prebrane; deveti pregled)
  if (["integral", "dolocen"].includes(n.vrsta) && !runs.every((z) => /d[a-z]$/.test(z) && !/[|[\]]/.test(z))) return false;
  if (runs.length !== dovoljeno) return false;
  return true;
}

function nalogaVars(n) {
  const z = [n.izraz, n.f, n.enacba, n.neenacba, ...(n.enacbe || [])].filter(Boolean).join(" ");
  return neznanke(z);
}

// Učenčeve trditve: verige (»a = b = c«) in relacije; dvomljive in hipotetične izpustimo.
function trditve(text) {
  const t = normaliziraj(text);
  // citat z zavrnitvijo (»sošolec je napisal »x = 5«, kar je narobe«): ni učenčeva trditev (kot SKIP_LINE v live-check)
  const vrstice = t.split(/\n+/);
  return deliTrditev(t).filter((d) => {
    if (d.dvom) return false;
    const vr = vrstice[d.vr ?? 0] || "";
    return d.zavrnjen || !(/[»«"„“”]/.test(vr) && SKIP_LINE.test(vr));
  });
}

function normaliziraj(text) {
  // »8 je 2^3«, »f(-x) je -x^3 - x«: »je« med zapisoma je enačaj
  // vrstica, ki se začne z »=«, nadaljuje verigo prejšnje (»f'(x) = …\n= …«)
  return izTeX(text)
    // odgovor, ki se začne z »=« (»= x^2 + 2x + 1 - x^2 …«), nadaljuje nalogo: enačaj spredaj ni del zapisa
    .replace(/^\s*=\s*/, "")
    .replace(/\n[ \t]*(?==)/g, " ")
    // vprašanje na koncu vrstice (»… a je to to?«, »… je prav?«, »… ok?«) ni del zapisa
    .replace(/[,\s]+(?:(?:a|ali)\s+)?(?:je\s+)?(?:to\s+)?(?:to|prav|pravilno|ok|okej|res|kajne|ne)\s*\?+[ \t]*$/gimu, "?")
    // »je« med zapisoma je enačaj, za besedo (»rezultat je f'(x) = …«) pa ne
    .replace(/(\S*[\d)a-zA-Z²³^])\s+je\s+(?=[-+(]?[\d(a-zA-Z√π])/g, (m, pred) => (/\p{L}{3,}$/u.test(pred) ? m : `${pred} = `));
}

// Potrditev celote (»pravilno«) le, ko je prebrano VSE učenčevo besedilo (četrti neodvisni pregled: krpanje posameznih
// besed ne zadošča). Vsak zapis mora biti razumljen, vsako število mora biti v zapisu, ki smo ga prebrali, vsaka beseda
// zunaj zapisov pa nevtralna (uvod, vezniki, imena nalog). Karkoli drugega (»sošolka x = 4«, »x = 8 ali pa 6«,
// »x = ±3«, »f''(x) = 3«, »mogoče«, »izpade«) pomeni: brez potrditve. Napake (»napačno«) to ne omejuje.
const NEVTRALNE = new Set(("dobil dobila dobili dobim dobimo dobiš dobi sem si je so sta smo ste imam mam ima imaš rezultat rezultata " +
  "rezultati moj moja moje moji moj rešitev rešitvi rešitve odgovor odgovora torej zato potem nato tako in ali oziroma ozr pa ter " +
  "sledi ostane ostaneta skupaj prav pravilno ok okej oke a to tega kajne res mislim da prišel prišla izšlo mi končno končni " +
  "končna končen enačba enačbe enačbo neenačba neenačbe sistem sistema odvod odvoda integral integrala zdaj najprej preizkus " +
  "pogoj pogoji kandidat kandidata kandidati vstavim vstavimo rešujem računam izračunam rešim odvajam integriram poenostavim " +
  "razstavim izračunal izračunala rešil rešila za tudi še že hvala prosim lahko preveriš preveri vrednost vrednosti funkcija " +
  "funkcije ničla ničle ničli teme ekstrem definicijsko definicijskem območje območju v na ga jo je pravilen pravilna " +
  "večje večji večja manjše manjši manjša od").split(/\s+/));
const IMENA_FN = /^(?:sin|cos|tan|tg|cot|ctg|log|ln|lg|sqrt|exp|arcsin|arccos|arctan|arctg|abs|π|pi)$/i;
const ENOTA_BESEDA = /^(?:[kcmdµ]?(?:m|g|s|l|L)|h|min|t|ha|mol|N|J|W|V|A|Pa|Hz|K|eur\p{L}*|evr\p{L}*|lit\p{L}*)$/u;
// Vsak sprejet del (ne zavrnjen, ne pogoj, ne v besedno opisanem koraku, ne primerjava z mejo) je sodba res prebrala.
function vsiDeliPrebrani(besedilo, deli, prebrani) {
  const besedni = new Set(besedniKoraki(besedilo));
  const vrstice = String(besedilo).split("\n");
  return deli.every((d) => d.zavrnjen || prebrani.has(d) || besedni.has((vrstice[d.vr ?? 0] || "").trim()) || (d.pogoj && !/[=<>≤≥≠]/.test(d.zapis)));
}

function vsePrebrano(besedilo, deli, n) {
  // besedno opisan korak (»prečrtam 9 zgoraj in spodaj«) da le sodbo »rezultat«: ni del branja odgovora
  const besedni = new Set(besedniKoraki(besedilo));
  const vrstice = String(besedilo).split("\n");
  deli = deli.filter((d) => !besedni.has((vrstice[d.vr ?? 0] || "").trim()));
  besedilo = vrstice.filter((v) => !besedni.has(v.trim())).join("\n");
  // primerjava kandidata z mejo (»x = 7/3, je večje od 1«) je preizkus pogoja, ne odgovor
  deli = deli.map((d) => (/^od\s/.test(d.zapis) && /(?:večj|manjš)\p{L}*$/u.test(d.pred) ? { ...d, pogoj: true } : d));
  let ostanek = izTeX(normaliziraj(besedilo)).replace(/[−–—]/g, "-").replace(/\s*(?:→|⇒|⟹|=>)\s*/g, ", ");
  // daljši zapisi najprej, da »9« ne odreže dela »19/95«
  for (const d of [...deli].sort((a, b) => b.zapis.length - a.zapis.length)) {
    const i = ostanek.indexOf(d.zapis);
    if (i >= 0) ostanek = `${ostanek.slice(0, i)} ${ostanek.slice(i + d.zapis.length)}`;
  }
  if (/\p{N}/u.test(ostanek)) return false;
  if (deli.some((d) => d.zavrnjen)) ostanek = ostanek.replace(new RegExp(ZAVRNE.source, "giu"), " ");
  const nv = nalogaVars(n);
  for (const w of ostanek.match(/\p{L}+/gu) || []) {
    if (NEVTRALNE.has(w.toLowerCase()) || IMENA_FN.test(w) || ENOTA_BESEDA.test(w)) continue;
    if (/^[a-zA-Z]$/.test(w) && (nv.includes(w) || /[knC]/.test(w))) continue;
    return false;
  }
  const enacbe = ["enacba", "neenacba", "sistem"].includes(n.vrsta);
  // zavrnjen kandidat, ki je hkrati v odgovoru (»x = 2 ali x = 3, a 3 ne pride v poštev«): odgovor si nasprotuje
  const vrednost = (z) => (n.x && resena(z, n.x)) || vSympy(z) || z.replace(/\s+/g, "");
  const sprejete = new Set(deli.filter((d) => !d.zavrnjen && !d.pogoj).map((d) => vrednost(d.zapis)));
  if (enacbe && deli.some((d) => d.zavrnjen && sprejete.has(vrednost(d.zapis)))) return false;
  for (const d of deli) {
    if (d.zavrnjen || d.pogoj) continue;
    const r = relacija(d.zapis);
    if (!r) return false;
    // golo število pri enačbi (»x = 8 ali pa 6«, »odgovor: 2«, »y = 2 ali 4«): ne vemo, čemu pripada
    if (enacbe && !r.rels.length) return false;
    for (const p of r.rels.length ? r.deli : [d.zapis]) {
      // oznake »f'(x)«, »y'«, »f(2)«; drugi odvod (»f''(x)«) in pravila s črtico (»(uv)'«) niso prebrani
      if (/^\s*(?:[a-z]\s*'\s*\(\s*x\s*\)|y\s*'|[a-z]\s*\([^()']*\))\s*$/.test(p)) continue;
      if (!vSympy(p.replace(/≤/g, "<=").replace(/≥/g, ">="), { stopinje: n.stopinje })) return false;
    }
    // rešena oblika neznanke z več deli (»x = log_2 8 = 4«) ni končni odgovor, ki bi ga prebrali
    if (["enacba", "neenacba", "sistem"].includes(n.vrsta) && r.deli.length > 2 && nv.includes(r.deli[0].trim())) return false;
  }
  return true;
}

// Golo število (»58«, »58?«, »58, ne?«) na inštruktorjevo vprašanje z računom (»Koliko je $7 \\cdot 8$?«): sodba-koraka ga
// namenoma ne sodi proti temu računu (morda je odgovor na kaj drugega); pot SymPy ga zato tudi ne sodi (dogovor z lastnikom kalkulatorja, 6. 12.).
const GOLO_STEVILO = /^\s*[-−+]?\d+(?:[.,]\d+)?\s*(?:[,.]?\s*(?:ne|kajne|a ne|je (?:to )?prav|prav|ok)?\s*\??)?\s*$/iu;

// Ali je zapis rešena oblika »x = 5«, »x1 = 2«, »x = π/2 + 2kπ«?
// Ime spremenljivke v regularnem izrazu (enočrkovno iz neznanke(), a vseeno ubežano).
const ubezi = (s) => String(s).replace(/[.*+?^${}()|[\]\\]/g, "\\$&");

function resena(zapis, x) {
  const m = new RegExp(`^\\s*${ubezi(x)}(?:_?\\{?\\d\\}?)?\\s*=\\s*(.+)$`).exec(zapis);
  if (!m || /=/.test(m[1])) return null;
  const v = vSympy(m[1]);
  if (!v) return null;
  const free = neznanke(v).filter((c) => c !== "k" && c !== "n");
  return free.length ? null : v;
}

// ---------------------------------------------------------------------------
// Sodba

/**
 * Sodba s SymPy o učenčevem sporočilu. null, ko koda ne more soditi.
 * opts: { naloga (besedilo naloge) ali n (prepoznana naloga), prevTutor, pre (presolve naloge, za sisteme), cas, prvo (naloga in
 * odgovor v istem sporočilu, brez inštruktorja vmes) }.
 * Vrne { wrong, partial, finding, note, fact: null, how, status, ugotovitve } kot stepVerdict (server/app.js ga uporabi enako).
 */
export async function sodbaCas(text, opts = {}) {
  const t0 = Date.now();
  const rok = t0 + (opts.proracunMs ?? PRORACUN_MS());
  const cas = casKlic(zJedrom(opts.cas || casCheck), rok);
  const besedilo = String(text || "").replace(/−/g, "-");
  if (!besedilo.trim() || besedilo.length > 1500) return null;
  const n = opts.n || prepoznajNalogo(opts.naloga || "");
  if (!n) return null;
  const prevTutor = String(opts.prevTutor || "");
  if (OTHER_SYSTEM.test(besedilo) || OTHER_SYSTEM.test(prevTutor)) return null;
  // naloga z dodatnim pogojem ali delom (»kjer je x pozitiven«, »v točki x = 3«, »in zapiši vsoto«, »nato še«) in odgovor
  // z zapisom druge osebe (»sošolec je dobil …«): ne sodimo (peti pregled)
  if (DODATNO.test(n.besedilo || "") || DRUGA_OSEBA.test(besedilo)) return null;
  // neprebran ukaz TeX (⍰ iz izTeX: »\\binom«, »\\overline«, »\\sqrt[3]«) v nalogi ali odgovoru: ne sodimo (deseti pregled)
  if (/⍰/.test(n.besedilo || "") || /⍰/.test(izTeX(besedilo)) || /⍰/.test(izTeX(prevTutor))) return null;
  // dvoumna potenca ali logaritem v odgovoru (»2e^2x«, »x^1/2«, »log2 x«): ne sodimo (enajsti pregled)
  if (/log\d|log_\{?\w+\}?\s*\d+(?:[.,]\d+)?[a-zA-Z]|√\s*\d+(?:[.,]\d+)?[a-zA-Z]|√\s*[a-zA-Z]\s*[-+]|:\s*\d+(?:[.,]\d+)?\s*\(|\^\s*-?\d+(?:[.,]\d+)?[a-zA-Z√]|\^\s*-?\d+\s*\/\s*\d|\/\d+(?:[.,]\d+)?[a-zA-Z√(]/.test(izTeX(besedilo).replace(/[-−]?\s*[bD]\s*\/\s*[24]\s*a(?![a-zA-Z])/g, " "))) return null;
  if (ARG_DVOUMEN.test(izTeX(besedilo))) return null;
  // zapis operacije ob enačbi (»3x - 7 = 11 / +7«, »3x = 18 / :3«): ni deljenje (trinajsti pregled)
  if (/\/\s*[-+−·:*×]\s*\d/.test(besedilo)) return null;
  // Sporočilo z zavrnitvijo, popravkom, tujim virom ali drugo nalogo (štirinajsti pregled: »x1 odpade«, »x = 6/2 ne
  // ustreza«, »(x1 ne ustreza)«, »ah ne«, »Photomath«, »prejšnja naloga«): kateri kandidat velja, iz zapisa ni zanesljivo;
  // ne sodimo ne potrditve ne napake.
  if (NI_CISTO.test(izTeX(besedilo)) || ZAVRNE.test(izTeX(besedilo)) || neznanZnak(besedilo) || neznanZnak(izTeX(besedilo))) return null;
  if (dvoumenOdgovor(izTeX(besedilo))) return null;
  // »Reši x^2 = 9« in vrstica »x > 0«: pogoj ali korak, ni zanesljivo (sedemnajsti pregled)
  if (n.vrsta === "enacba" && /^[ \t]*[a-z]\s*[<>≤≥]/m.test(izTeX(besedilo))) return null;
  // »Kandidata sta x = 3 in x = -2«: kandidati niso končni odgovor (trinajsti pregled)
  if (/(?<!\p{L})kandidat\p{L}*/iu.test(besedilo)) return null;
  // učenec se popravlja (»ne, popravek: x = 3«): ne sodimo (dvanajsti pregled)
  if (/(?<!\p{L})(?:popravek|popravim|popravljam|pomot\p{L}*|oprosti|pardon|zmotil\p{L}*)(?!\p{L})/iu.test(besedilo)) return null;
  if (!nalogaZaprta(n)) {
    if (process.env.EVKLID_SODBA_DEBUG) console.error("NZ", JSON.stringify(n.besedilo));
    return null;
  }
  // naloga z več deli (»… in ∫ x dx«, »v m in cm«, dve funkciji, »f''«): sodimo le sistem, ki ima »in« med enačbama
  if (n.vrsta !== "sistem" && (/(?<!\p{L})(?:in|ter)(?!\p{L})|''/u.test(n.besedilo || "") || Object.keys(n.def || {}).length > 1 || (String(n.besedilo).match(/∫/g) || []).length > 1)) return null;
  const drugaNaloga = DRUGA_NALOGA.test(prevTutor);
  const vprasanje = opts.prvo ? "splosno" : vprasanjeInstruktorja(prevTutor, n);
  // namig o metodi za to nalogo (»Uporabi pravilo za odvod kvocienta.«, »Kako izračunaš prvo koordinato temena $p$?«):
  // učenec nadaljuje nalogo; potrditev, če vprašanje ni o drugi količini (vprasanjeInstruktorja)
  const metoda = vprasanje === "splosno" && METODA.test(String(prevTutor).replace(/\s+/g, " ").trim().split(/(?<=[.!?])\s+/).at(-1) || "");
  const potrdi = !!opts.prvo || metoda || splosnoVprasanje(prevTutor, n);
  const delNaloge = !opts.prvo && (DEL_NALOGE.test(prevTutor) || vprasanje === "del");
  const ug = []; // ugotovitve: { ok: true|false|"delno", kaj, how, ref }
  const dodaj = (u) => ug.push(u);
  // deli, ki jih je sodba res prebrala (preverila); potrditev le, ko so prebrani vsi sprejeti deli (peti pregled)
  const prebrani = new Set();
  const beri = (d) => prebrani.add(d);
  const st = n.stopinje;
  const deli = trditve(besedilo);
  if (!deli.length) return null;

  // 1. Inštruktor je vprašal po vrednosti enega zapisa (»Koliko je $(2a - 3)^2$?«): zadnja učenčeva vrednost proti njemu.
  // »Pomnoži z dve. Koliko je $…$?«: tudi povedi pred vprašanjem morajo biti splošne (dvanajsti pregled)
  const predVprasanjem = String(prevTutor).replace(/\s+/g, " ").trim().split(/(?<=[.!?])\s+/).filter(Boolean).slice(0, -1);
  const pred = predVprasanjem.every((x) => !/[$\d=<>+*/^√∫]/.test(x) && (x.match(/\p{L}+/gu) || []).every((w) => TUTOR_NEVTRALNE.has(w.toLowerCase())));
  const vz = !opts.prvo && !drugaNaloga ? vprasanZapis(prevTutor, st, nalogaVars(n)) : null;
  // »Koliko je $2x$?« pri enačbi: vrednost dela z neznanko ni izraz, ki ga lahko primerjamo (sedemnajsti pregled)
  if (vz && neznanke(vz).length && !["izraz", "razstavi", "vrednost"].includes(n.vrsta)) return null;
  if (vz) {
    const zad = deli.at(-1);
    const r = relacija(zad.zapis);
    const kandidat = r && !r.rels.length ? zad.zapis : r && r.rels.every((x) => x === "=") ? r.deli.at(-1) : null;
    const sym = kandidat && vSympy(kandidat, { stopinje: st });
    if (sym && !zad.zavrnjen) {
      const c = await cas("equal", [vz, sym]);
      // vsi deli verige so enaki vprašanemu zapisu (»(2a + 3)^2 = 4a^2 - 12a + 9«, »… = 4a^2 - 6a + 9 = …«; deveti pregled)
      let veriga = true;
      for (const q of r?.rels.length ? r.deli.slice(0, -1) : []) {
        const a = vSympy(q, { stopinje: st });
        if (!a || (await cas("equal", [vz, a])).ok !== true) veriga = false;
      }
      if (c.ok === false) dodaj({ ok: false, kaj: `the student's value $${kandidat}$ for $${vz}$ is wrong`, how: c.how });
      else if (c.ok === true && c.how === "symbolic" && pred) {
        dodaj({ ok: true, kaj: `the student's value $${kandidat}$ for $${vz}$ is correct`, how: c.how, ref: true });
        // izračunana vrednost v končni obliki (»6/8« za $\frac{12}{16}$, »2^10«, »(2a - 3)(2a - 3)« niso izračun; osmi pregled)
        const oblika = /[a-zA-Z]/.test(sym.replace(/sqrt|pi|log|ln|sin|cos|tan|exp|E\b/g, "")) ? poenostavljeno(sym) : vrednostKoncna(kandidat);
        if (oblika && veriga && String(sym).replace(/\s+/g, "") !== String(vz).replace(/\s+/g, "")) beri(zad);
      }
    }
    return sklep(ug, deli, { koncni: true, besedilo, n, prebrani }, t0);
  }

  // inštruktor je vprašal nekaj drugega kot nalogo (ne vrednosti zapisa zgoraj): ne sodimo
  if (vprasanje === "drugo") return null;

  // 2. Definicije funkcij (»f(2) = 8 - 16 + 3 = -5«, »f(-x) = x^2 - 3«): vrednost proti definiciji naloge.
  for (const d of deli) {
    const r = relacija(d.zapis);
    if (!r || !r.rels.length || r.rels.some((x) => x !== "=") || d.zavrnjen) continue;
    const i = r.deli.findIndex((p) => /^([a-z])\s*\(([^()]+)\)$/.test(p) && n.def[p[0]] && !/'/.test(p));
    if (i < 0) continue;
    const [, fn, arg] = /^([a-z])\s*\(([^()]+)\)$/.exec(r.deli[i]);
    // »f(x) = x^2 - 4 = 0«: oznaka funkcije, ne vrednost (»= 0« je enačba)
    if (/^\s*[a-z]\s*$/.test(arg)) continue;
    const a = vSympy(arg, { stopinje: st });
    if (!a) continue;
    const ref = zamenjaj(n.def[fn], "x", a);
    let vsi = i === 0;
    for (const p of r.deli.slice(i + 1)) {
      const sym = vSympy(p, { stopinje: st });
      if (!sym || /[a-wyz]/.test(neznanke(sym).join(""))) {
        vsi = false;
        continue;
      }
      const c = await cas("equal", [ref, sym]);
      if (c.ok === false) {
        dodaj({ ok: false, kaj: `$${r.deli[i]} = ${p}$ is wrong`, how: c.how });
        vsi = false;
        break;
      }
      if (c.ok === true) dodaj({ ok: true, kaj: `$${r.deli[i]} = ${p}$`, how: c.how });
      else vsi = false;
    }
    if (vsi) beri(d);
  }

  // 2b. Splošno pravilo, ki ga učenec zapiše (»(a^m)^n = a^(m^n)«, »cos(-x) = -cos x«, »tg x = cos x / sin x«): enakost
  // v spremenljivkah, ki niso v nalogi, z enakimi spremenljivkami na obeh straneh. Protiprimer SymPy (equal: false) je
  // zanesljiv; »pravilo velja« ne potrdi ničesar. Ime količine na levi (»b = a·sin β/sin α«, »v = s/t«) ni pravilo.
  const nvNaloge = nalogaVars(n);
  let nepreverjenoPravilo = "";
  for (const d of deli) {
    if (d.zavrnjen) continue;
    const r = relacija(d.zapis);
    if (!r || r.rels.length !== 1 || r.rels[0] !== "=") continue;
    if (/^\s*[a-zA-Z](?:_?\w)?\s*(?:\([^()]*\))?\s*$/.test(r.deli[0])) continue;
    // enote (»0,1 m = 100 mm«) niso spremenljivke
    if (n.vrsta === "pretvori" || /\d\s*(?:[kcmdµun]?(?:m|g|s|l|L|N|J|W|V|A|Pa|Hz|mol)|h|min|t|ha|K)(?:\^?[23²³])?(?![a-zA-Z(])/.test(d.zapis)) continue;
    // dvoumen zapis (»a^mn«, »1/ab«, »√ab«) in kotne funkcije v nalogi s stopinjami (»sin(90 - b)« brez °): ne sodimo
    // (pravilo ostane nepreverjeno: potrdi se le rezultat)
    if (r.deli.some((p) => dvoumnoDeljenje(p) || /\^\s*[a-zA-Z]{2,}|\^\s*\d+[a-zA-Z]|√\s*[a-zA-Z]{2,}|\/\s*[a-zA-Z]{2,}/.test(p)) || (st && /sin|cos|tan|tg|cot|ctg/.test(d.zapis) && /\d/.test(d.zapis))) {
      if (/[a-zA-Z]/.test(d.zapis.replace(/sin|cos|tan|tg|cot|ctg|log|ln|sqrt/g, "")) && !neznanke(vSympy(r.deli[0].replace(/\^\s*([a-zA-Z]{2,})/g, "^($1)")) || "").some((c) => nvNaloge.includes(c))) nepreverjenoPravilo = d.zapis;
      continue;
    }
    const [L, R] = r.deli.map((p) => vSympy(p, { stopinje: st }));
    if (!L || !R) continue;
    const vl = neznanke(L);
    const vd = neznanke(R);
    if (!vl.length || vl.some((c) => nvNaloge.includes(c)) || [...vl].sort().join() !== [...vd].sort().join()) continue;
    const c = await cas("equal", [L, R]);
    if (c.ok === false) {
      dodaj({ ok: false, kaj: `the general rule $${d.zapis}$ the student wrote is not valid (a counterexample exists)`, how: c.how });
      break;
    }
    // pravila, ki ga SymPy ne zna ne potrditi ne ovreči (»|a + b| = |a| + |b|«, »√(a^2) = a«), ni preverjeno: potrdi se le rezultat
    if (c.ok !== true) nepreverjenoPravilo = d.zapis;
    else beri(d);
  }

  // 3. Po vrsti naloge.
  const opts2 = { n, deli, cas, dodaj, ug, prevTutor, drugaNaloga, delNaloge, delZapis: vprasanje === "del", prvo: !!opts.prvo, pre: opts.pre, st, besedilo, beri };
  let koncni = false;
  switch (n.vrsta) {
    case "odvod":
      koncni = await odvod(opts2);
      break;
    case "integral":
    case "dolocen":
      koncni = await integral(opts2);
      break;
    case "izraz":
    case "razstavi":
    case "vrednost":
      koncni = await izraz(opts2);
      break;
    case "enacba":
    case "neenacba":
      koncni = await enacba(opts2);
      break;
    case "sistem":
      koncni = await sistem(opts2);
      break;
    case "teme":
      koncni = await teme(opts2);
      break;
    case "ekstrem":
      koncni = await ekstrem(opts2);
      break;
    case "pretvori":
      koncni = await pretvori(opts2);
      break;
    default:
      break;
  }
  // 4. Diskriminanta (»D = 25 - 24 = 1«) pri kvadratni enačbi.
  await diskriminanta(opts2, besedilo);
  // 5. Verige z enotami (»72 km/h = 72 · 3,6 = 259,2 m/s«): le napaka, nikoli potrditev.
  await enote(opts2);
  return sklep(ug, deli, { koncni, besedilo, nepreverjenoPravilo, n, prebrani, potrdi }, t0);
}

// Izid iz ugotovitev: prva napaka odloči; sicer nepopolno; »pravilno« le s potrjenim končnim odgovorom proti nalogi.
// Besedno opisan korak postopka (»prečrtam 9 zgoraj in spodaj«, »delim z 2«, »obrnem predznak«): koda ga ne preveri.
// Pravilen končni rezultat ob takem koraku ne potrdi postopka (»pravi rezultat z napačnim postopkom«).
// Znak zunaj zaprtega seznama (»∅«, »✖«, »🚫«, »✓«, »¬«) ali osamljen operator (»x = 3 → −«, »→ ×«) je lahko zavrnitev,
// ki je koda ne prebere: brez sodbe (petnajsti pregled).
const DOVOLJENI_ZNAK = /[\p{L}\p{N}\s+\-−–—*/·×:^=<>≤≥≠≈()[\]{}|,.;?!'′"„“”»«√∛π∞∫°%€$\\_`&→⇒⟹⇔↔#²³⁻¹½⅓⅔¼¾⅕⅖⅗⅘⅙⅚⅛⅜⅝⅞⍰±∓∈∪∩…’ʹ]/u;
// »x = 3!« (fakulteta?), »x = 2 x = 3« (veriga ali dve rešitvi?), »x = 3 ali y = 2« (sistem z »ali«): ne sodimo
// (sedemnajsti pregled)
function dvoumenOdgovor(t) {
  return /\d\s*!/.test(t) || /=[ \t]*[-−]?\d+(?:[.,]\d+)?[ \t]+[a-zA-Z][ \t]*=/.test(t) || /(?<![a-zA-Z])([a-z])\s*=\s*[^=\n]{1,40}?\s(?:ali|oziroma)\s+(?!\1(?![a-zA-Z]))[a-z]\s*=/.test(t);
}
function neznanZnak(t) {
  const z = String(t || "");
  for (const c of z) if (!DOVOLJENI_ZNAK.test(c)) return true;
  if (/\{\s*\}|\\\{\s*\\\}/.test(z)) return true;
  return /(?:^|[,;:\n→⇒⟹!?])\s*\(?\s*[-+−·×*/]\s*\)?\s*(?=$|[,;:.!?\n])/m.test(z);
}
const NI_CISTO = /(?<!\p{L})(?:tuj\p{L}*|navidezn\p{L}*|lažn\p{L}*|neustrezn\p{L}*|izključ\p{L}*|ni\s+dovoljen\p{L}*|ni\s+v\s+D|vendar|ampak|toda|narobe|napačn\p{L}*|pravilno\s+je|ah|oh|ups|ne,|ne\s+\p{L}|pa\s+ne|prvič|drugič|ana|gemini|photomath|chatgpt|sošol\p{L}*|prijatelj\p{L}*|učitelj\p{L}*|profesor\p{L}*|zvezk\p{L}*|učbenik\p{L}*|rešitv\p{L}*\s+(?:v|na)\s|prejšnj\p{L}*|naslednj\p{L}*|nalog\p{L}*\s+[a-z]\)|del\s+[a-z](?!\p{L})|primerjav\p{L}*|preveril\p{L}*|preizkus\p{L}*|za\s+x\s*=|pri\s+x\s*=|teme\p{L}*|vsot\p{L}*|produkt\p{L}*|najprej|potem|opazil\p{L}*|ugibal\p{L}*|nikakor|ne\s+pa|ni\s+(?:definiran|možen|mogoč)\p{L}*|pri|med\s+njima|ali\s+bi)(?!\p{L})|\((?:ne|da)\)|x_?\{?1\}?\s*[+·*]\s*x_?\{?2|✗|✘|❌|R\s*=\s*\{|≠|(?:^|\n)\s*[a-z]\)\s/iu;
const DVOM = /(?<!\p{L})(?:ampak|vendar|toda|nisem\s+(?:prepričan|siguren|gotov)\p{L}*|dvom\p{L}*|mogoče|morda|ne vem)(?!\p{L})/iu;
const BESEDNI_KORAK = /(?<!\p{L})(?:prečrt\p{L}*|krajš\p{L}*|okrajša\p{L}*|delim|delimo|množim|množimo|pomnož\p{L}*|kvadrir\p{L}*|korenim\p{L}*|odštejem|odštejemo|prištejem|prištejemo|prenes\p{L}*|obrnem|obrnemo|zamenja\p{L}*|uporab\p{L}*|vstav\p{L}*|logaritmir\p{L}*|izpostav\p{L}*|ker\s+je|pravilo|po\s+pravilu|krajšam\p{L}*|poenostavim|združim|odpravim)(?!\p{L})/iu;
export function besedniKoraki(text) {
  return String(text || "")
    .split(/\n+/)
    .map((v) => v.trim())
    .filter((v) => v && BESEDNI_KORAK.test(v.replace(/[^:]*$/, (m) => (/[=<>≤≥]/.test(m) ? "" : m)) || v));
}

function sklep(ug, deli, { koncni, besedilo = "", nepreverjenoPravilo = "", n = null, prebrani = null, potrdi = true }, t0) {
  const napaka = ug.find((u) => u.ok === false);
  const how = (us) => (us.some((u) => u.how === "sampled") ? "sampled" : us.some((u) => u.how === "numeric") ? "numeric" : "symbolic");
  const ms = Date.now() - t0;
  if (napaka) {
    const finding = napaka.kaj + (ug.some((u) => u.ok === true && u.ref && ug.indexOf(u) > ug.indexOf(napaka)) ? " (the final result is right, but this step is wrong)" : "");
    return { wrong: true, partial: false, finding, fact: null, how: napaka.how || "symbolic", status: "napaka", ugotovitve: ug, ms, vir: "sympy",
      note: `<${NOTE_TAG}>\nAn exact check (computer algebra) found an error in the student's last message: ${finding}.\n${WRONG_RULES}\n</${NOTE_TAG}>` };
  }
  const delno = ug.find((u) => u.ok === "delno");
  // »nepopolno« le, ko ni neprebranega števila (»f(x) = 0 pri x = 2 ali x = -2«: »x = 2« ni bil prebran)
  if (delno && n && !vsePrebrano(besedilo, deli, n)) return { sodba: null, status: "delno_preverjeno", ugotovitve: ug, ms, vir: "sympy" };
  if (delno) {
    return { wrong: false, partial: true, finding: delno.kaj, fact: null, how: delno.how || "symbolic", status: "delno", ugotovitve: ug, ms, vir: "sympy",
      note: `<${NOTE_TAG}>\nAn exact check (computer algebra) compared the student's last message with the task: ${delno.kaj}.\n${PARTIAL_RULES}\n</${NOTE_TAG}>` };
  }
  const ref = ug.filter((u) => u.ok === true && u.ref);
  if (koncni && ref.length && ref.every((u) => u.how === "symbolic" || u.zaokrozeno)) {
    const finding = ref.map((u) => u.kaj).slice(0, 2).join("; ");
    const h = how(ref);
    // brez potrditve, ko ni prebrano vse besedilo (vsePrebrano)
    if (!potrdi || (n && (!vsePrebrano(besedilo, deli, n) || (prebrani && !vsiDeliPrebrani(besedilo, deli.filter((d) => d.zapis !== nepreverjenoPravilo), prebrani))))) return { sodba: null, status: "delno_preverjeno", ugotovitve: ug, ms, vir: "sympy" };
    // zavrnitev ali dvom, ki ga nismo pripisali kandidatu (»x = 6 → ni rešitev«, »… ampak to ni prav«): brez potrditve
    // (trinajsti pregled)
    if ((ZAVRNE.test(izTeX(besedilo)) && !deli.some((d) => d.zavrnjen)) || DVOM.test(besedilo) || besedniKoraki(besedilo).some((v) => ZAVRNE.test(v))) return { sodba: null, status: "delno_preverjeno", ugotovitve: ug, ms, vir: "sympy" };
    const opis = nepreverjenoPravilo ? [nepreverjenoPravilo] : besedniKoraki(besedilo);
    if (opis.length) {
      // rezultat je preverjen, besedno opisan postopek pa ne: ni potrditve celote
      const korak = opis[0].slice(0, 120);
      return { wrong: false, partial: true, rezultat: true, finding, fact: null, how: h, status: "rezultat", ugotovitve: ug, ms, vir: "sympy",
        note: `<${NOTE_TAG}>\nAn exact check (computer algebra) confirmed only the student's final result: ${finding}. The method the student described in words (»${korak}«) was NOT checked. Judge that step yourself: if it is not a valid method (for example cancelling digits instead of common factors), say clearly that the result is right only by chance and show the valid method; if it is valid, confirm briefly. Never mention a program, a check or this note.\n</${NOTE_TAG}>` };
    }
    return { wrong: false, partial: false, finding, fact: null, how: h, status: h === "symbolic" ? "izracunano" : "numericno", ugotovitve: ug, ms, vir: "sympy",
      note: `<${NOTE_TAG}>\nAn exact check (computer algebra) compared the student's last message with the task: ${finding}.\n${RIGHT_RULES}\n</${NOTE_TAG}>` };
  }
  // Brez sodbe; ugotovitve (npr. delno preverjen račun) ostanejo za meritev.
  return ug.length ? { sodba: null, status: ug.some((u) => u.ok === true) ? "delno_preverjeno" : "nepreverjeno", ugotovitve: ug, ms, vir: "sympy" } : null;
}

// Ali učenec rezultat predstavi kot rezultat vse naloge (ne dela)?
const KONCNO = /(?<!\p{L})(?:torej|zato|ostane|ostaneta|rezultat\p{L}*|rešitev|rešitvi|rešitve|odgovor|dobim|dobimo|sledi|skupaj|končn\p{L}*|je)(?!\p{L})/iu;
function zaCelo({ prvo, delNaloge, drugaNaloga, prevTutor }) {
  if (drugaNaloga) return false;
  if (prvo) return true;
  return !delNaloge;
}

async function odvod({ n, deli, cas, dodaj, prevTutor, drugaNaloga, delNaloge, delZapis, prvo, beri }) {
  // inštruktor je vprašal po odvodu dela (»Odvajaj $x^2$. Kaj dobiš?«; trinajsti pregled)
  if (delZapis) return false;
  // »Odvajaj najprej prvi člen.«: odgovor je odvod dela (enajsti pregled)
  if (drugaNaloga || DEL_PO_VRSTI.test(prevTutor)) return false;
  // inštruktor sprašuje po vrednosti odvoda v točki ali po drugem odvodu (»Koliko je f'(1)?«): odvod ni odgovor
  if (/[a-z]'+\s*\(\s*[-+]?\d|''|drug\p{L}*\s+odvod/u.test(String(prevTutor).slice(-300))) return false;
  let koncni = false;
  const enIzraz = deli.length === 1 && !relacija(deli[0].zapis)?.rels.length;
  for (const d of deli) {
    if (d.zavrnjen) continue;
    const r = relacija(d.zapis);
    if (!r || r.rels.some((x) => x !== "=")) continue;
    let parts;
    if (r.rels.length && ODVOD_OZNAKA.test(r.deli[0].replace(/\s+/g, ""))) {
      if (/''/.test(r.deli[0])) continue; // drugi odvod: ni ta naloga
      // odvod dela (»(x^2)' = 2x«) ali pravilo (»(uv)' = u'v'«): ni odvod naloge, ni prebrano (osmi pregled)
      if (/^\(.*\)'$/.test(r.deli[0].replace(/\s+/g, ""))) continue;
      // oznaka druge funkcije (»g'(x)« pri nalogi s f): ni odvod naloge
      const crka = /^([a-z])\s*'/.exec(r.deli[0].trim())?.[1];
      // brez imenovane funkcije v nalogi štejeta le f' in y'; u', v', g' so pomožni odvodi (deseti pregled)
      if (crka && crka !== "y" && (Object.keys(n.def || {}).length ? !(crka in n.def) : crka !== "f")) continue;
      parts = r.deli.slice(1);
    } else if (!r.rels.length && enIzraz && zaCelo({ prvo, delNaloge, drugaNaloga, prevTutor }) && (prvo || /odvod|odvaj/iu.test(prevTutor))) parts = [d.zapis];
    else continue;
    // »f'(x) = 3x^2 - 6x = 0«: »0« je enačba, ne odvod
    let vsi = true;
    // »f'(x) = 3x^2 - 2 = 0« pri nalogi »Odvajaj«: enačba ni del odgovora (ni prebrana)
    if (parts.length > 1 && /^0$/.test(parts.at(-1).trim())) {
      parts = parts.slice(0, -1);
      vsi = false;
    }
    for (const [i, p] of parts.entries()) {
      const sym = vSympy(p);
      if (!sym || neznanke(sym).some((c) => c !== n.x)) {
        vsi = false;
        continue;
      }
      const c = await cas("diff", [n.f, n.x, sym]);
      if (c.ok !== true) vsi = false;
      if (c.ok === false) {
        dodaj({ ok: false, kaj: `the student's derivative $${p}$ is wrong (${c.why || "it is not the derivative"})`, how: c.how });
        return false;
      }
      if (c.ok === true) {
        const zadnji = i === parts.length - 1;
        dodaj({ ok: true, kaj: `the student's derivative $${p}$ is correct`, how: c.how, ref: zadnji });
        // končni zapis v poenostavljeni obliki (»3x^(3-1)«, »2x^1 + 0« nista odgovor; osmi pregled)
        if (zadnji && oblikaIzraza(p)) koncni = true;
        else if (zadnji) vsi = false;
      }
    }
    if (vsi) beri(d);
  }
  return koncni;
}

async function integral({ n, deli, cas, dodaj, drugaNaloga, delZapis, prevTutor, beri }) {
  // inštruktor je vprašal po delu naloge (»Integriraj najprej $2x$.«, »ko integriraš 2x«, »integral prvega člena«;
  // enajsti pregled): odgovor ni integral naloge
  if (drugaNaloga || delZapis || DEL_PO_VRSTI.test(prevTutor)) return false;
  let koncni = false;
  let brezC = false;
  for (const d of deli) {
    if (d.zavrnjen || /\bd[a-z]\b/.test(d.zapis.replace(/∫.*?d[a-z]\b/, ""))) continue;
    const r = relacija(d.zapis);
    if (!r || r.rels.some((x) => x !== "=")) continue;
    // oznaka substitucije ali per partes (»u = x«, »t = x^2 + 1«, »dv = e^x dx«): ni nedoločeni integral (deseti pregled)
    if (r.rels.length && /^d?[a-z]$/.test(r.deli[0].trim()) && r.deli[0].trim() !== n.x) continue;
    const parts = (r.rels.length ? r.deli : [d.zapis]).filter((p) => !INT_OZNAKA.test(p) && !/^[A-Z]\s*\(/.test(p.trim()));
    let vsi = true;
    // zaporedna dela verige morata biti enaka (»2·x^2/2 + C = x^2 + 2 + C« sta oba nedoločena integrala, a nista enaka)
    for (let i = 0; i + 1 < parts.length; i++) {
      const [a, b] = [vSympy(parts[i]), vSympy(parts[i + 1])];
      if (!a || !b || (await cas("equal", [a, b])).ok !== true) vsi = false;
    }
    for (const [i, p] of parts.entries()) {
      const zadnji = i === parts.length - 1 && d === deli.at(-1);
      if (n.vrsta === "dolocen") {
        const sym = vSympy(p);
        if (!sym || neznanke(sym).length) {
          vsi = false;
          continue;
        }
        const c = await cas("int", [n.f, n.x, n.a, n.b, sym]);
        if (c.ok === false) {
          dodaj({ ok: false, kaj: `the value $${p}$ of the definite integral is wrong`, how: c.how });
          return false;
        }
        const zaokr = /\d[.,]\d/.test(p) && c.how === "numeric";
        // zahtevano število decimalk (»na dve decimalki« → »2,67«, ne »2,7« ali »2,667«; dvanajsti pregled)
        const nd = decimalke(n.besedilo || "");
        if (zaokr && nd !== null && (/[.,](\d+)/.exec(p)?.[1].length ?? 0) !== nd) {
          vsi = false;
          continue;
        }
        if (c.ok === true && (!zaokr || dovoliZaokrozitev(n))) {
          dodaj({ ok: true, kaj: `the value $${p}$ of the definite integral is correct`, how: c.how, ref: true, zaokrozeno: zaokr });
          // naloga zahteva zaokroževanje: odgovor je decimalno število (»e - 1« ni odgovor »na dve decimalki«)
          if (zadnji && (zaokr || (vrednostKoncna(p) && !/decimal/iu.test(n.besedilo)))) koncni = true;
          else if (zadnji) vsi = false;
        } else vsi = false;
      } else {
        const sym = vSympy(p);
        const vs = sym ? neznanke(sym) : [];
        // druga spremenljivka (substitucija t = x²), golo število: ni prebrano
        if (!sym || vs.some((c) => c !== n.x) || (!vs.length && !/\bC\b|\bK\b/.test(sym))) {
          vsi = false;
          continue;
        }
        // primitivna funkcija s skokom na definicijskem območju integranda (»-arctan(1/x) + C«,
        // »arctan((1 + x)/(1 - x))«, »arctan(tan(x/2)/√3)«): odvod se ujema, a ni primitivna na ℝ (enaindvajseti pregled)
        if (arctanSkok(izTeX(p), n.x)) {
          vsi = false;
          continue;
        }
        // konstanta le kot en prištevek na koncu (»x^3 + Cx«, »(x + C)^3«, »x^2 + e^C«, »2C«, »1/C«: ne sodimo; sedemnajsti pregled)
        const pt = izTeX(p).trim();
        const nC = (pt.match(/[CK]/g) || []).length;
        if (nC > 1 || (nC === 1 && !/(?<![-+*/^·(])\+\s*[CK]\s*$/.test(pt))) {
          vsi = false;
          continue;
        }
        const c = await cas("int", [n.f, n.x, sym]);
        // »ln(x - 2) + C« brez absolutne vrednosti: ne potrdimo (deveti pregled)
        if (/(?<![a-z])(?:ln|log)(?!\s*(?:\||\(\s*\||\(\s*abs|abs))/.test(izTeX(p))) vsi = false;
        if (c.ok !== true) vsi = false;
        if (c.ok === false) {
          dodaj({ ok: false, kaj: `the antiderivative $${p}$ is wrong (its derivative is not the integrand)`, how: c.how });
          return false;
        }
        if (c.ok === true) {
          brezC = !/\bC\b|\bK\b/.test(sym);
          dodaj({ ok: true, kaj: `the antiderivative $${p}$ is correct`, how: c.how, ref: true });
          // konstanta le enkrat (»3x^2 + C + C« ni končna oblika; enajsti pregled)
          if (zadnji && vsi && (p.match(/(?<![a-zA-Z])[CK](?![a-zA-Z])/g) || []).length <= 1 && !/[CK]\s*[-+]\s*\d|\d\s*[-+]\s*[CK](?![a-zA-Z])/.test(p) && oblikaIzraza(p.replace(/\s*\+\s*[CK]\s*$/, ""))) koncni = true;
          else if (zadnji) vsi = false;
        }
      }
    }
    if (vsi) beri(d);
  }
  if (koncni && brezC && n.vrsta === "integral") dodaj({ ok: "delno", kaj: "the antiderivative is right but the constant of integration (+ C) is missing", how: "symbolic" });
  return koncni;
}

// Argument arkus tangensa (ali kotangensa) z neznanko v imenovalcu ali s tangensom v njem: primitivna funkcija ima
// lahko skok (enaindvajseti pregled); tangens v argumentu (»arctan(tan(x/2)/√3)«) prav tako.
function arctanSkok(p, x) {
  const t = String(p).replace(/\s+/g, "");
  const xr = new RegExp(`(?<![a-zA-Z])${ubezi(x)}(?![a-zA-Z])`);
  for (const m of t.matchAll(/(?:arctan|arctg|atan|arccot|arcctg|acot)/g)) {
    let i = m.index + m[0].length;
    let arg = "";
    if (t[i] === "(") {
      let g = 0;
      for (; i < t.length; i++) {
        if (t[i] === "(") g++;
        if (t[i] === ")") g--;
        arg += t[i];
        if (g === 0) break;
      }
    } else arg = (/^[^+\-*/]+/.exec(t.slice(i)) || [""])[0];
    if (/(?<![a-z])(?:tan|tg|cot|ctg)/.test(arg)) return true;
    const deli = arg.split("/");
    if (deli.slice(1).some((d) => xr.test(d))) return true;
  }
  return false;
}

// Poenostavi, razstavi, izračunaj: verige proti nalogi; zaporedni deli verige morajo biti enaki.
async function izraz({ n, deli, cas, dodaj, prevTutor, drugaNaloga, delNaloge, prvo, st, beri }) {
  const ref = n.izraz;
  const nv = nalogaVars(n);
  let koncni = false;
  const celo = zaCelo({ prvo, delNaloge, drugaNaloga, prevTutor });
  for (const [di, d] of deli.entries()) {
    if (d.zavrnjen) continue;
    const r = relacija(d.zapis);
    if (!r || r.rels.some((x) => x !== "=" && x !== "≈")) continue;
    const parts = r.rels.length ? r.deli : [d.zapis];
    const syms = parts.map((p) => vSympy(p, { stopinje: st }));
    // vsi pari verige so preverjeno enaki (sicer del ni prebran in potrditve ni)
    let pari = true;
    // zaporedni pari: identiteta (pri vrednosti: enaka števila)
    for (let i = 0; i + 1 < parts.length; i++) {
      if (!syms[i] || !syms[i + 1] || r.rels[i] === "≈") {
        pari = false;
        continue;
      }
      // osnovna aritmetika brez funkcij je področje stepVerdict (tam so namerni izjeme: ura, ostanek …): ne sodimo je
      // kot napako, potrditev pa le, ko sta strani enaki (»2 + 3 · 4 = 5 · 4 = 14« ni potrjen)
      if (!/[a-zA-Z]/.test(syms[i] + syms[i + 1])) {
        if ((await cas("equal", [syms[i], syms[i + 1]])).ok !== true) pari = false;
        continue;
      }
      // neznanka, ki je ni v nalogi (»c^2 = 49 + …«: ime količine), ni identiteta
      if (neznanke(syms[i] + " " + syms[i + 1]).some((c) => !nv.includes(c)) || dvoumnoDeljenje(parts[i]) || dvoumnoDeljenje(parts[i + 1])) {
        pari = false;
        continue;
      }
      // zaokroženo število na eni strani (»log 20 / log 3 = 2,727«): primerjava z dovoljeno zaokrožitvijo
      const dec = [i, i + 1].find((j) => /^[-+]?\d+[.,]\d+$/.test(parts[j].trim()));
      const c = dec !== undefined ? await cas("value", [syms[dec === i ? i + 1 : i], syms[dec]]) : await cas("equal", [syms[i], syms[i + 1]]);
      if (c.ok === false) {
        dodaj({ ok: false, kaj: `the student's step $${parts[i]} = ${parts[i + 1]}$ is wrong: the two sides are not equal`, how: c.how });
        return false;
      }
      if (c.ok !== true) pari = false;
    }
    // končni del proti nalogi: veriga se začne z nalogo, ali je to zadnja trditev in jo učenec poda kot rezultat
    const zadnja = di === deli.length - 1;
    const zacneZNalogo = syms[0] && parts.length > 1 ? (await cas("equal", [ref, syms[0]])).ok === true : false;
    // veriga za del naloge (»(x+1)^2 = x^2 + 2x + 1« pri »(x+1)^2 − (x−1)^2«): vmesni račun, ne rezultat (trinajsti pregled)
    const zaDel = parts.length > 1 && !zacneZNalogo && plosko(parts[0]).length > 1 && plosko(n.besedilo || "").includes(plosko(parts[0]));
    if ((!zacneZNalogo && !(celo && zadnja)) || zaDel) {
      // vmesni zapis (ne zadnji): prebran, ko je enak nalogi (»x^2 + 2x + 1 - x^2« … »2x + 1«)
      if (pari && syms[0] && !neznanke(syms[0]).some((c) => !nv.includes(c)) && (await cas("equal", [ref, syms[0]])).ok === true) beri(d);
      continue;
    }
    const p = parts.at(-1);
    const sym = syms.at(-1);
    if (!sym || dvoumnoDeljenje(p)) continue;
    if (n.vrsta === "vrednost" && neznanke(sym).length) continue;
    if (n.vrsta !== "vrednost" && !neznanke(sym).length && !zacneZNalogo) continue;
    // spremenljivke rezultata morajo biti spremenljivke naloge (»a je to to?« ni izraz t·o·t·o)
    if (neznanke(sym).some((c) => !nv.includes(c))) continue;
    if (n.vrsta === "vrednost" && n.dec != null) {
      const v = jsVrednost(ref);
      const y = Number(p.replace(/\s/g, "").replace(",", "."));
      if (v === null || !Number.isFinite(y) || !/^[-+]?\d+(?:[.,]\d+)?$/.test(p.trim())) continue;
      const k = 10 ** n.dec;
      if (Math.abs(Math.abs(v * k) % 1 - 0.5) < 1e-6) continue; // na meji zaokroževanja: ne sodimo
      const prav = Math.round(v * k) / k;
      const decStud = (p.split(/[.,]/)[1] || "").length;
      if (Math.abs(prav - y) > 1e-9 * Math.max(1, Math.abs(y)) || decStud > n.dec) {
        dodaj({ ok: false, kaj: `the student's rounded result ${p} is wrong: rounded to ${n.dec} decimal places it is ${String(prav).replace(".", ",")}`, how: "numeric" });
        return false;
      }
      // »1« pri »na dve decimalki« (1,00): vrednost drži, oblika ni zahtevana; ne potrdimo (dvajseti pregled)
      if (decStud < n.dec) continue;
      dodaj({ ok: true, kaj: `the student's rounded result ${p} is correct`, how: "numeric", ref: true, zaokrozeno: true });
      koncni = true;
      if (pari) beri(d);
      continue;
    }
    // zaokrožen rezultat (»7,07«, »≈ 7,1«) pri točni nalogi (»Izračunaj √50.«): primerjava z dovoljeno zaokrožitvijo
    // decimalni zapis, ki je točno enak (»6/8 : 4/9« → »1,6875«), ni zaokrožen
    const tocenDec = r.rels.at(-1) !== "≈" && /^[-+]?\d+[.,]\d+$/.test(p.trim()) && !/okrajš|racionaliz/iu.test(n.besedilo) && !neznanke(ref).length && (await cas("equal", [ref, sym])).ok === true;
    const zaokrozen = !tocenDec && (r.rels.at(-1) === "≈" || /^[-+]?\d+[.,]\d+$/.test(p.trim()));
    if (zaokrozen) {
      if (neznanke(sym).length || neznanke(ref).length) continue;
      const cv = await cas("value", [ref, sym]);
      if (cv.ok === false) {
        dodaj({ ok: false, kaj: `the student's rounded result ${p} is wrong: it does not round from the exact value of the task`, how: "numeric" });
        return false;
      }
      // zaokrožitev, ki je naloga ne zahteva (»0,1 + 0,02« → »0,1«, »3/4 + 1/6« → »0,9«): brez sodbe
      if (cv.ok === true && dovoliZaokrozitev(n)) {
        dodaj({ ok: true, kaj: `the student's rounded result ${p} agrees with the exact value of the task`, how: "numeric", ref: true, zaokrozeno: true });
        if (zadnja) koncni = true;
        if (pari) beri(d);
      }
      continue;
    }
    const c = await cas("equal", [ref, sym]);
    if (c.ok === false) {
      dodaj({ ok: false, kaj: `the student's result $${p}$ is wrong: it is not equal to the task expression`, how: c.how });
      return false;
    }
    if (c.ok === true) {
      if (n.vrsta === "razstavi" && !razstavljeno(sym)) {
        dodaj({ ok: "delno", kaj: `the student's expression $${p}$ is equal to the task, but it is not factored`, how: c.how });
        continue;
      }
      // enak nalogi, a ne v zahtevani obliki (neizračunan, neokrajšan, ne do konca razstavljen): brez sodbe
      if (!koncnaOblika(n, p, sym)) continue;
      dodaj({ ok: true, kaj: `the student's result $${p}$ is equal to the task expression`, how: c.how, ref: true });
      if (zadnja) koncni = true;
      if (pari) beri(d);
    }
  }
  return koncni;
}

// Končna oblika (peti pregled): rezultat, ki je enak nalogi, še ni odgovor (»Izračunaj 2^10.« → »2^10«, »Okrajšaj 12/16«
// → »6/8«, »Razstavi x^3 - x« → »x(x^2 - 1)«). Potrdimo le obliko, ki jo naloga zahteva; drugače brez sodbe.
const gcd = (a, b) => (b ? gcd(b, a % b) : Math.abs(a));
const kvadratProst = (k) => {
  for (let i = 2; i * i <= k; i++) if (k % (i * i) === 0) return false;
  return true;
};
// Zapis vSympy ima implicitno množenje (»(x + 1)(x - 2)«, »2x«) in »^«: za polinome ga zapišemo izrecno.
const eksplicitno = (s) => String(s).replace(/\s+/g, "").replace(/\^/g, "**").replace(/(\d)(?=[a-zA-Z(])/g, "$1*").replace(/([a-zA-Z)])(?=[a-zA-Z(\d])/g, "$1*");
function steviloKoncno(p) {
  const z = izTeX(p).replace(/\s+/g, "").replace(/[−–—]/g, "-").replace(/\*/g, "").replace(/sqrt\((\d+)\)/g, "√$1").replace(/\bpi\b/g, "π")
    .replace(/\(([-+]?(?:√?\d+|\d*π))\)/g, "$1").replace(/^([-+]?)\(([^()]*)\)$/, "$1$2");
  let m;
  if (/^[-+]?\d+(?:[.,]\d+)?°?$/.test(z)) return true;
  if ((m = /^[-+]?(\d+)\/(\d+)$/.exec(z))) return gcd(+m[1], +m[2]) === 1 && +m[2] > 1;
  if ((m = /^[-+]?(\d*)√(\d+)(?:\/(\d+))?$/.exec(z))) return kvadratProst(+m[2]) && +m[2] > 1 && (!m[3] || gcd(+(m[1] || 1), +m[3]) === 1);
  if ((m = /^[-+]?(\d*)π(?:\/(\d+))?$/.exec(z))) return !m[2] || gcd(+(m[1] || 1), +m[2]) === 1;
  // kompleksno število a + bi
  if (/^(?:[-+]?\d+(?:[.,]\d+)?)?(?:[-+]?\d*i)?$/.test(z) && /i$/.test(z)) return true;
  return false;
}
// Polinom s celimi koeficienti iz zapisa SymPy (»(x - 3)*(x + 3)«): Map »x2y1« → koeficient; null ob dvomu.
function polinom(src) {
  src = eksplicitno(src);
  const t = String(src).match(/\d+|\*\*|[a-zA-Z]|[-+*()]/g);
  if (!t || t.join("") !== String(src).replace(/\s+/g, "")) return null;
  let i = 0;
  const kljuc = (m) => Object.keys(m).sort().map((v) => `${v}${m[v]}`).join("");
  const izKljuca = (k) => Object.fromEntries([...k.matchAll(/([a-zA-Z])(\d+)/g)].map((x) => [x[1], +x[2]]));
  const sestej = (a, b, f = 1) => {
    const o = new Map(a);
    for (const [k, v] of b) o.set(k, (o.get(k) || 0) + f * v);
    for (const [k, v] of o) if (!v) o.delete(k);
    return o;
  };
  const zmnozi = (a, b) => {
    let o = new Map();
    for (const [ka, va] of a) for (const [kb, vb] of b) {
      const m = izKljuca(ka);
      for (const [v, e] of Object.entries(izKljuca(kb))) m[v] = (m[v] || 0) + e;
      o = sestej(o, new Map([[kljuc(m), va * vb]]));
    }
    return o;
  };
  const atom = () => {
    const x = t[i++];
    if (x === "(") {
      const v = vsota();
      if (t[i++] !== ")") throw 0;
      return v;
    }
    if (/^\d+$/.test(x)) return new Map([["", +x]]);
    if (/^[a-zA-Z]$/.test(x)) return new Map([[`${x}1`, 1]]);
    if (x === "-") return sestej(new Map(), atom(), -1);
    throw 0;
  };
  const potenca = () => {
    let a = atom();
    if (t[i] === "**") {
      i++;
      const e = t[i++];
      if (!/^\d+$/.test(e) || +e > 8) throw 0;
      let o = new Map([["", 1]]);
      for (let k = 0; k < +e; k++) o = zmnozi(o, a);
      a = o;
    }
    return a;
  };
  const produkt = () => {
    let a = potenca();
    while (t[i] === "*") {
      i++;
      a = zmnozi(a, potenca());
    }
    return a;
  };
  const vsota = () => {
    let a = t[i] === "-" ? (i++, sestej(new Map(), produkt(), -1)) : (t[i] === "+" && i++, produkt());
    while (t[i] === "+" || t[i] === "-") {
      const f = t[i++] === "-" ? -1 : 1;
      a = sestej(a, produkt(), f);
    }
    return a;
  };
  try {
    const v = vsota();
    return i === t.length ? v : null;
  } catch {
    return null;
  }
}
// Faktorji na vrhu produkta (»2*(x - 2)*(x + 2)«, »(x - 3)**2«).
function faktorji(sym) {
  const out = [];
  let d = 0;
  let z = 0;
  const s = eksplicitno(sym).replace(/^-/, "");
  for (let i = 0; i < s.length; i++) {
    if (s[i] === "(") d++;
    else if (s[i] === ")") d--;
    else if (d === 0 && s[i] === "*" && s[i + 1] !== "*" && s[i - 1] !== "*") {
      out.push(s.slice(z, i));
      z = i + 1;
    }
  }
  out.push(s.slice(z));
  return out;
}
// Popolnoma razstavljen nad celimi števili: vsak faktor je število, monom, linearen s skupnim deliteljem 1 ali
// kvadraten brez racionalnih ničel. Višje stopnje: ne vemo (brez sodbe).
function polnoRazstavljeno(sym) {
  if (!razstavljeno(sym)) return false;
  const vsi = faktorji(sym).map((f) => f.replace(/\*\*\d+$/, ""));
  // enak faktor dvakrat (»(x+2)(x+2)« namesto »(x+2)^2«): ni zahtevana oblika
  if (new Set(vsi).size !== vsi.length) return false;
  for (const f of faktorji(sym)) {
    const notr = /^\((.*)\)(?:\*\*\d+)?$/.exec(f)?.[1] ?? f;
    const pol = polinom(notr);
    if (!pol || (pol.size === 1 && pol.get("") === 1)) return false; // faktor 1
    const st = (k) => [...k.matchAll(/\d+/g)].reduce((a, x) => a + +x[0], 0);
    const deg = Math.max(...[...pol.keys()].map(st));
    if (pol.size === 1) continue; // število ali monom
    const vsebina = [...pol.values()].reduce((a, v) => gcd(a, v), 0);
    if (vsebina !== 1) return false;
    // vodilni koeficient faktorja negativen (»(3 - x)«): zapis ni urejen, ne potrdimo
    const vodilni = [...pol.entries()].filter(([k]) => st(k) === deg).sort(([a], [b]) => (a < b ? -1 : 1))[0]?.[1];
    if (vodilni < 0) return false;
    if (deg === 1) continue;
    if (deg !== 2) return false;
    // kvadratna forma v eni ali dveh spremenljivkah: a u^2 + b u v + c v^2 (ali a x^2 + b x + c)
    const vars = [...new Set([...pol.keys()].flatMap((k) => [...k.matchAll(/[a-zA-Z]/g)].map((x) => x[0])))];
    let a;
    let b;
    let c;
    if (vars.length === 1) {
      const [x] = vars;
      a = pol.get(`${x}2`) || 0;
      b = pol.get(`${x}1`) || 0;
      c = pol.get("") || 0;
    } else if (vars.length === 2 && [...pol.keys()].every((k) => st(k) === 2)) {
      const [u, v] = vars.sort();
      a = pol.get(`${u}2`) || 0;
      b = pol.get(`${u}1${v}1`) || 0;
      c = pol.get(`${v}2`) || 0;
    } else return false;
    const D = b * b - 4 * a * c;
    if (D >= 0 && Number.isInteger(Math.sqrt(D))) return false;
  }
  return true;
}
// Poenostavljeno: brez oklepajev, brez podobnih členov, v členu največ eno število in vsaka črka enkrat.
function poenostavljeno(sym) {
  const s = eksplicitno(sym);
  if (/[()]/.test(s)) return false;
  const podpisi = new Set();
  for (const clen of s.replace(/^[-+]/, "").split(/(?<!\*)[-+]/)) {
    const f = clen.split(/(?<!\*)\*(?!\*)|\//).filter(Boolean);
    if (f.filter((x) => /^\d/.test(x)).length > 1 || f.some((x) => /^\d+\*\*\d/.test(x))) return false;
    // »a·1«, »x^1«, »+ 0«: ni poenostavljeno
    const mn = clen.split(/(?<!\*)\*(?!\*)/);
    if ((mn.length > 1 && mn.includes("1")) || /\/1$/.test(clen) || f.some((x) => /\*\*[01]$/.test(x)) || clen === "0") return false;
    // število za črko v členu (»x·4«): ni urejen zapis (dvanajsti pregled)
    if (mn.findIndex((x) => /^\d/.test(x)) > 0) return false;
    const crke = f.filter((x) => /^[a-zA-Z]/.test(x)).map((x) => x.split("**")[0]);
    if (new Set(crke).size !== crke.length) return false;
    const pod = f.filter((x) => /^[a-zA-Z]/.test(x)).sort().join("*");
    if (podpisi.has(pod)) return false;
    podpisi.add(pod);
  }
  return true;
}
// Očiten neizračunan ostanek (osmi pregled): »3x^(3-1)«, »2x^1 + 0«, »2·3x«, »16/6«, »2^3/3«, »8/3 - 0«, »x/1«.
// Funkcija posebne vrednosti ali številski ostanek (dvanajsti pregled): »sin(0)«, »sin(π/2)«, »ln(e)«, »ln 1«, »√9«, »|3|«,
// »−(−2x)«: zapis še ni izračunan.
function posebnaVrednost(p) {
  const z = izTeX(p).replace(/[−–—]/g, "-").replace(/\\pi|\bpi\b/g, "π");
  for (const m of z.matchAll(/(?:sin|cos|tan|tg|cot|ctg)\s*(\([^()]*\)|[-+]?[\dπ][\d.,π/]*(?!\s*[a-zA-Z(]))/g)) if (!/[a-zA-Z]/.test(m[1])) return true;
  if (/(?<![a-zA-Z])(?:ln|log\w*|lg)\s*\(?\s*(?:1|e)(?![\w.,])/.test(z)) return true;
  if (/\|\s*[-+]?\d/.test(z) || /-\s*\(\s*-/.test(z) || /--|\+\s*-|-\s*\+/.test(z.replace(/\s+/g, ""))) return true;
  for (const m of z.matchAll(/√\s*\(?\s*(\d+)(?![\d.,])/g)) if (Number.isInteger(Math.sqrt(+m[1]))) return true;
  return false;
}
function neizracunano(p) {
  if (posebnaVrednost(p)) return true;
  // oklepaji okrog števil (»x^(1)«, »(4)(3)«, »+ (0)«, »/(1)«): najprej izrecno množenje, nato brez oklepajev
  let s = izTeX(p).replace(/\s+/g, "").replace(/[·⋅×]/g, "*").replace(/[−–—]/g, "-")
    .replace(/\)\(/g, ")*(").replace(/\)(?=[\da-zA-Z])/g, ")*").replace(/(?<=\d)\(/g, "*(");
  for (let i = 0; i < 3; i++) s = s.replace(/\(([-+]?\d+(?:[.,]\d+)?|[a-zA-Z](?:\^\d+)?)\)/g, "$1");
  // produkt s številom v oklepaju ali dvema številskima faktorjema (»3(2x)«, »2(2x+1)·2«; deveti pregled)
  if (/\d\*\(\d+\*?[a-zA-Z][^()+\-]*\)|\d\*\([^()]*\)\*\d/.test(s)) return true;
  if (/\^[01](?![\d.,])|\/\([^()]*(?<![\^\d.,])\d+(?:[.,]\d+)?[-+*/]\d[^()]*\)|\/\(\d+[-+*/]\d+\)/.test(s)) return true;
  // koeficient pred oklepajem z ulomkom, ki se okrajša (»6·(x^2/2)«)
  for (const m of s.matchAll(/(?<![\d.,^])(\d+)\*\([^()]*\/(\d+)\)/g)) if (gcd(+m[1], +m[2]) !== 1) return true;
  if (/\^\([-+]?\d+(?:[.,]\d+)?[-+*/]\d|\^1(?![\d.,])|(?<![\d.,])1\*|\*1(?![\d.,])|[-+]0(?![\d.,*/^])|(?<![\d.,])0\*|\d\*\d|\/1(?![\d.,])/.test(s)) return true;
  if (/(?<![\p{L}\d.,^])\d+(?:[.,]\d+)?\^\(?\d/u.test(s)) return true; // številska potenca (»2^3/3«, »1^2/2«)
  for (const m of s.matchAll(/(?<![\d.,^])(\d+)\/(\d+)(?![\d.,^])/g)) if (gcd(+m[1], +m[2]) !== 1) return true;
  // koeficient, ki se okrajša z imenovalcem (»2x^2/2«)
  for (const m of s.matchAll(/(?<![\d.,^])(\d+)\*?[a-zA-Z][^-+/]*\/(\d+)(?![\d.,^])/g)) if (gcd(+m[1], +m[2]) !== 1) return true;
  return false;
}
// Končna oblika odvoda, nedoločenega integrala: brez funkcij in oklepajev poenostavljen polinom, sicer brez očitnega ostanka.
function oblikaIzraza(p) {
  const sym = vSympy(p);
  if (!sym || neizracunano(p)) return false;
  if (!/[()]|[a-zA-Z]{2}/.test(sym)) return poenostavljeno(sym);
  return skupineKoncne(sym) && !neokrajsano(sym);
}
// Neokrajšan člen (enajsti pregled): ulomek s skupnim faktorjem števca in imenovalca (»2x/(x^2)«, »2/(2x)«,
// »(x + 1)/(x + 1)^2«), dve števili v istem produktu (»2(x^2 + 1)(2x)«), dvojni oklepaj (»((x − 3))«), enak faktor
// dvakrat (»(x + 1)(1 + x)«), konstanta C dvakrat. Klici funkcij (»sin(x)«) so en sam faktor.
function neokrajsano(sym) {
  let s = String(sym).replace(/\s+/g, "").replace(/\^/g, "**");
  if (((s.match(/(?<![a-zA-Z])C(?![a-zA-Z])/g) || []).length) > 1) return true;
  if (/\(\([^()]*\)\)/.test(s)) return true;
  // klici funkcij → Φk (njihovi argumenti ostanejo nedotaknjeni)
  const klici = [];
  for (let k = 0; k < 20; k++) {
    const m = /[a-zA-Z]{2,}\(/.exec(s);
    if (!m) break;
    let d = 0;
    let j = m.index + m[0].length - 1;
    for (; j < s.length; j++) {
      if (s[j] === "(") d++;
      else if (s[j] === ")" && --d === 0) break;
    }
    klici.push(s.slice(m.index, j + 1));
    s = s.slice(0, m.index) + `Φ${klici.length - 1}Ψ` + s.slice(j + 1);
  }
  s = s.replace(/(\d)(?=[a-zA-Z(Φ])/g, "$1*").replace(/([a-zA-ZΨ)])(?=[a-zA-Z(\dΦ])/g, "$1*").replace(/Φ\*(\d+)\*?Ψ/g, "Φ$1Ψ");
  const vrh = (x, znaki) => {
    const out = [];
    let d = 0;
    let z = 0;
    for (let i = 0; i < x.length; i++) {
      const c = x[i];
      if (c === "(") d++;
      else if (c === ")") d--;
      else if (!d && znaki.includes(c)) {
        if (c === "*" && (x[i + 1] === "*" || x[i - 1] === "*")) continue;
        if ((c === "+" || c === "-") && (i === 0 || /[*/(eE]/.test(x[i - 1]))) continue;
        out.push([x.slice(z, i), x[i - 1] === undefined ? "" : c]);
        z = i + 1;
      }
    }
    out.push([x.slice(z), ""]);
    return out;
  };
  const kljuc = (g) => {
    const pol = polinom(g);
    return pol ? [...pol.entries()].sort().join(";") : g;
  };
  const clenNeokrajsan = (clen) => {
    // faktorji: [besedilo, v imenovalcu?]; enočlenski oklepaj se razpre
    const fak = [];
    const razpri = (x, imen) => {
      let prej = "*";
      for (const [f, ločilo] of vrh(x.replace(/^[-+]/, ""), "*/")) {
        const v = prej === "/" ? !imen : imen;
        prej = ločilo || prej;
        const m = /^\((.*)\)(?:\*\*(\d+))?$/.exec(f);
        if (m && vrh(m[1].replace(/^[-+]/, ""), "+-").length === 1 && !m[2]) razpri(m[1], v);
        else fak.push([f, v]);
      }
    };
    razpri(clen, false);
    const st = (imen) => fak.filter(([f, v]) => v === imen && /^\d+(?:\.\d+)?$/.test(f)).map(([f]) => +f);
    if (st(false).length > 1 || st(true).length > 1) return true;
    const [a, b] = [st(false)[0], st(true)[0]];
    if (Number.isInteger(a) && Number.isInteger(b) && gcd(a, b) !== 1) return true;
    const osnova = (f) => {
      const m = /^\((.*)\)(?:\*\*\d+)?$/.exec(f);
      if (m) return "(" + kljuc(m[1]);
      return f.replace(/\*\*\d+$/, "");
    };
    const zgoraj = fak.filter(([f, v]) => !v && !/^\d/.test(f)).map(([f]) => osnova(f));
    const spodaj = fak.filter(([f, v]) => v && !/^\d/.test(f)).map(([f]) => osnova(f));
    if (zgoraj.some((f) => spodaj.includes(f))) return true;
    // vsota v števcu, ki ima skupen faktor z imenovalcem (»(2x^2 + 3x)/x«)
    for (const [f, v] of fak) {
      const m = !v && /^\((.*)\)$/.exec(f);
      const pol = m && polinom(m[1]);
      if (!pol || pol.size < 2) continue;
      if (spodaj.some((g) => /^[a-zA-Z]$/.test(g) && [...pol.keys()].every((k) => k.includes(g)))) return true;
    }
    if (new Set(zgoraj).size !== zgoraj.length || new Set(spodaj).size !== spodaj.length) return true;
    return false;
  };
  for (const [clen] of vrh(s, "+-")) if (clen && clenNeokrajsan(clen)) return true;
  return false;
}
// Oklepaji v končnem zapisu (deseti pregled): vsota v najglobljem oklepaju mora biti poenostavljena (»(x + 1 - x)«),
// oklepaj z notranjim oklepajem in vsoto na svoji ravni ni končen (»((x + 1) - x)«, »(2x·x - (x^2 + 1))«).
function skupineKoncne(sym) {
  const s = String(sym).replace(/\s+/g, "").replace(/\^/g, "**");
  const sklad = [];
  for (let i = 0; i < s.length; i++) {
    if (s[i] === "(") sklad.push({ od: i, notranji: false, funkcija: /[a-zA-Z]{2}$/.test(s.slice(0, i)) });
    else if (s[i] === ")") {
      const g = sklad.pop();
      if (!g) return false;
      // argument funkcije (»sin(x)«) ni notranji oklepaj vsote
      if (sklad.length && !g.funkcija) sklad.at(-1).notranji = true;
      const vsebina = s.slice(g.od + 1, i);
      // vsota na ravni tega oklepaja (ne v notranjih oklepajih, ne predznak na začetku ali za *, /, **)
      let globina = 0;
      let vsota = false;
      for (let j = 0; j < vsebina.length; j++) {
        const c = vsebina[j];
        if (c === "(") globina++;
        else if (c === ")") globina--;
        else if (!globina && (c === "+" || c === "-") && j > 0 && !/[*/(eE]/.test(vsebina[j - 1])) vsota = true;
      }
      if (!vsota) continue;
      if (g.notranji) return false;
      if (/[a-zA-Z]/.test(vsebina) && !/[a-zA-Z]{2}/.test(vsebina) && !poenostavljeno(vsebina)) return false;
    }
  }
  return !sklad.length;
}
// Končna številska vrednost (določen integral, teme): okrajšana oblika ali izraz brez očitnega ostanka (»e - 1«, »ln 2«).
// Zapis le iz števil, korenov in operacij (»9 - 1«, »2√18«, »8/3 - 1/3«, »\frac{27}{3}«) mora biti okrajšano število; kotne
// funkcije števila (»cos 60°«) niso izračunane (deveti pregled).
const vrednostKoncna = (p) => {
  if (steviloKoncno(p)) return true;
  const z = izTeX(p).replace(/\s+/g, "");
  if (/^[-+\d.,/*·()√^]*$/.test(z.replace(/sqrt/g, "√"))) return false;
  if (/(?:sin|cos|tan|tg|cot|ctg)\s*\(?\s*[-+]?\d/.test(z)) return false;
  if (posebnaVrednost(p)) return false;
  return !neizracunano(p) && !/[-+]\s*0\s*$/.test(p);
};

function koncnaOblika(n, p, sym) {
  const naloga = String(n.izraz || "").replace(/\s+/g, "");
  if (String(sym).replace(/\s+/g, "") === naloga) return false;
  // neizračunan ostanek ali neokrajšan člen (»2·x + x^0«, »−1 + 0i«, »(x + 1)(1 + x)«; enajsti pregled)
  if (/[-+]\s*0\s*\*?\s*i(?![a-zA-Z])/.test(String(sym))) return false;
  if (n.vrsta !== "vrednost" && (neizracunano(p) || neokrajsano(sym))) return false;
  if (n.vrsta === "vrednost") {
    // »Poenostavi 3^6 · 3^3« → »3^9«: ena potenca je zahtevana oblika
    if (/poenostav/iu.test(n.besedilo) && /^[-+]?\d+\^\(?\d+\)?$/.test(izTeX(p).replace(/\s+/g, ""))) return true;
    if (/racionaliz/iu.test(n.besedilo) && /√[^/]*\/[^/]*√|\/\s*\(?[^/]*√/.test(izTeX(p))) return false;
    return steviloKoncno(p);
  }
  if (n.vrsta === "razstavi") return polnoRazstavljeno(sym);
  // ulomljen izraz s spremenljivko v imenovalcu: okrajšan rezultat brez pogoja (»x ≠ 1«) ni cel odgovor (dvanajsti pregled)
  if (n.vrsta === "izraz" && /\/\s*\(?[^/]*[a-zA-Z]/.test(String(n.izraz || "")) && !/≠|!=|\\ne/.test(p)) return false;
  if (n.vrsta === "izraz") return poenostavljeno(sym);
  return true;
}
// Zaokrožen rezultat je odgovor le, ko naloga zaokroževanje zahteva ali je točna vrednost iracionalna (vsaj 2 decimalki).
function dovoliZaokrozitev(n) {
  // le, ko naloga zaokroževanje zahteva (šesti pregled: »Izračunaj √50.« → »7,07« ni odgovor v zahtevani obliki)
  return /zaokro|decimal|približ|na \d+ mest/iu.test(n.besedilo) && !/okrajš|racionaliz|poenostav|razstav/iu.test(n.besedilo);
}

// »a / x(x+3)«, »1/2x«: deljenje s produktom brez oklepaja je dvoumno.
const dvoumnoDeljenje = (p) => /\/\s*(?:\d+(?:[.,]\d+)?\s*[a-zA-Z(√]|[a-zA-Z]\s*\(|(?!(?:sin|cos|tan|tg|cot|ctg|log|ln|lg|sqrt|exp|arc)[^a-zA-Z])[a-zA-Z]\s*[a-zA-Z√])/.test(p);

// Razstavljen izraz: produkt (ali potenca) na vrhu, brez + ali - zunaj oklepajev (razen predznaka spredaj).
function razstavljeno(sym) {
  let d = 0;
  const s = String(sym).replace(/^\s*-/, "");
  for (let i = 0; i < s.length; i++) {
    const c = s[i];
    if (c === "(") d++;
    else if (c === ")") d--;
    else if (d === 0 && (c === "+" || c === "-") && i > 0 && !/[eE^(*]/.test(s[i - 1].trim() ? s[i - 1] : s[i - 2] || "")) return false;
  }
  return /[()]/.test(s);
}

// Enačba ali neenačba z eno neznanko: koraki (relacije z neznanko) in končni odgovor (rešena oblika) s PV-06 »korak«.
async function enacba({ n, deli, cas, dodaj, prevTutor, drugaNaloga, delNaloge, prvo, besedilo = "", beri }) {
  if (drugaNaloga) return false;
  const x = n.x;
  const naloga = n.vrsta === "enacba" ? n.enacba : n.neenacba;
  const obm = n.obm || "";
  // inštruktor je zastavil drugo enačbo z isto neznanko (»Reši najprej $x^2 = 4$.«): ne sodimo proti nalogi
  for (const m of prevTutor.matchAll(/\$([^$\n]+)\$/g)) {
    const z = izTeX(`$${m[1]}$`).trim();
    if (!/[=<>≤≥]/.test(z) || resena(z, x)) continue;
    const sym = vSympy(z.replace(/≤/g, "<=").replace(/≥/g, ">="));
    if (!sym || neznanke(sym).join() !== x) continue;
    const c = await cas("korak", [naloga, sym, x, obm]);
    if (c.ok === false && c.vrsta === "napaka") return false;
  }
  const koncne = [];
  const poVrsticah = [];
  const poKosih = {}; // vrednosti po delih sporočila (»x = 2 ali x = 3, torej x = 2«: dva dela)
  // zavrnjeni kandidati (»x = -3 ni v definicijskem območju«) niso del končnega odgovora
  const zavrnjeni = deli.filter((d) => d.zavrnjen).map((d) => resena(d.zapis, x)).filter((v) => v !== null);
  for (const d of deli) {
    if (d.zavrnjen || d.pogoj) continue;
    const r = relacija(d.zapis);
    if (!r || !r.rels.length || r.rels.includes("≠") || r.rels.includes("≈")) continue;
    // pri enačbi je neenačba pogoj ali preizkus (»x = 7/3, je večje od 1«), ne korak reševanja
    if (n.vrsta === "enacba" && r.rels.some((q) => q !== "=")) continue;
    // »f'(x) = 3x^2 - 6x = 0«: oznaka odvoda spredaj; »… = 0« je enačba
    let z = d.zapis;
    if (r.deli.length === 3 && ODVOD_OZNAKA.test(r.deli[0].replace(/\s+/g, "")) && n.f) {
      const s1 = vSympy(r.deli[1]);
      if (s1) {
        const c = await cas("diff", [n.f, x, s1]);
        if (c.ok === false) {
          dodaj({ ok: false, kaj: `the student's derivative $${r.deli[1]}$ is wrong`, how: c.how });
          return false;
        }
      }
      z = `${r.deli[1]} = ${r.deli[2]}`;
    } else if (r.deli.length > 2) continue;
    const v = resena(z, x);
    // kompleksna vrednost (»x = 3i«) pri enačbi nad realnimi števili: worker jo izpusti, zato ne sodimo (deseti pregled)
    if (v !== null && /(?<![a-zA-Z])[iI](?![a-zA-Z])/.test(v)) return false;
    if (v !== null) {
      if (!zavrnjeni.includes(v) && !koncne.includes(v)) koncne.push(v);
      const g = (poVrsticah[d.vr ?? 0] ||= []);
      if (!zavrnjeni.includes(v) && !g.includes(v)) g.push(v);
      // odvod v verigi je preverjen zgoraj (diff); rešena oblika je prebrana, ko je vrednost v končni obliki
      // (»x = 18/3«, »x = √4«, »x = log_2 8« niso končni odgovor; družine s k ostanejo)
      const surova = z.split("=").at(-1).trim();
      if ((z === d.zapis || r.deli.length === 3) && (steviloKoncno(surova) || /(?<![a-z])[kn](?![a-z])/.test(surova))) beri(d);
      const sk = (poKosih[`${d.vr ?? 0}:${d.del ?? 0}`] ||= []);
      // ista vrednost dvakrat v istem delu (»x_1 = 2 in x_2 = 3 in x = 2«): ne vemo, kateri je odgovor
      if (sk.includes(v)) return false;
      sk.push(v);
      continue;
    }
    const sym = vSympy(z.replace(/≤/g, "<=").replace(/≥/g, ">="));
    if (!sym || neznanke(sym).join() !== x) continue;
    // rešena neenačba (»x < 3«, »1 < x < 7«) je končni odgovor; združimo dele istega stavka (»x < -2 ali x > 3«)
    if (n.vrsta === "neenacba" && new RegExp(`^(?:[-+\\d.\\s/a-z()*^]*[<>]=?\\s*)?${ubezi(x)}\\s*[<>]=?\\s*[-+\\d.\\s/()*^a-z]+$|^[-+\\d.\\s/()*^]+[<>]=?\\s*${ubezi(x)}$`).test(sym) && neznanke(sym.replace(new RegExp(`(?<![a-z])${ubezi(x)}(?![a-z])`, "g"), "")).length === 0) {
      // meja mora biti končno število (»x > 18/3«, »x > 4 + 2«, »x > ln 1«, »x > √8« niso končni; osemnajsti pregled)
      if (z.split(/<=|>=|[<>≤≥]/).map((q) => q.trim()).filter((q) => q !== x).some((q) => !steviloKoncno(q) && !/^[-+]?e(?:\^\d+)?$/.test(q.replace(/\s+/g, "")))) continue;
      koncne.push({ rel: sym, del: d.del });
      beri(d);
      continue;
    }
    // pomožna enačba pri neenačbi (»x^2 - 5x + 6 = 0«, »x - 1 = 0«) in istovetnost (»(x+1)^2 = x^2 + 2x + 1«) nista
    // korak reševanja: ne sodimo ju proti nalogi (štirinajsti pregled)
    const rz = relacija(z);
    if (n.vrsta === "neenacba" && rz && rz.rels.every((q) => q === "=")) continue;
    if (rz && rz.deli.length === 2) {
      const [L, R] = rz.deli.map((q) => vSympy(q));
      if (L && R && (await cas("equal", [L, R])).ok === true) continue;
    }
    const c = await cas("korak", [naloga, sym, x, obm]);
    if (c.ok === false && c.vrsta === "napaka") {
      dodaj({ ok: false, kaj: `the student's step $${z}$ does not follow from the task $${naloga}$ (${c.why})`, how: c.how });
      return false;
    }
    // izguba pri vmesnem koraku je lahko razcep na primere: brez sodbe; ekvivalenca ali posledica: korak drži
    if (c.ok === true) {
      dodaj({ ok: true, kaj: `the step $${z}$ is ${c.vrsta === "posledica" ? "a valid consequence (candidates must be checked)" : "equivalent to the task"}`, how: c.how });
      beri(d);
    }
  }
  if (!koncne.length) return false;
  // zožen odgovor (»x = 2 ali x = 3, torej x = 2«, »… rešitev je x = 2«): deli se prekrivajo, a niso enaki: brez sodbe
  const kosi = Object.values(poKosih).map((g) => g.filter((v) => !zavrnjeni.includes(v)).sort().join("|")).filter(Boolean);
  if (kosi.some((a, i) => kosi.some((b, j) => i !== j && a !== b && a.split("|").some((v) => b.split("|").includes(v))))) return false;
  // ponovljena vrednost (»x_1 = 2, x_2 = 3, končna rešitev x = 3« je nepopoln odgovor; deveti pregled)
  const vse = [...new Set(kosi.flatMap((k) => k.split("|")))].sort().join("|");
  // ponovljena vrednost (»x = 1, x = 6, preizkus: x = 6«): končni odgovor je zadnji del, ki ga primerjamo z rešitvami
  if (kosi.flatMap((k) => k.split("|")).length > vse.split("|").length && kosi.at(-1) !== vse) {
    const zad = kosi.at(-1).split("|");
    for (let i = koncne.length - 1; i >= 0; i--) if (typeof koncne[i] === "string" && !zad.includes(koncne[i])) koncne.splice(i, 1);
  }
  // interval naloge: vse vrednosti v njem (sicer jih worker izpusti in odgovor »x = 2 ali x = -2« na [0, 5] bi bil potrjen)
  if (obm && (n.vrsta !== "enacba" || !vIntervalu(obm, koncne.map((k) => (typeof k === "string" ? jsVrednost(k) : null))))) return false;
  // pogoj (»pogoj: x > 1«, »x ≠ 3«) in primerjava z mejo (»x = 7/3, je večje od 1«) sta prebrana, ko ju izpolnjujejo vse
  // končne vrednosti (»x1 = 2, x2 = 3, pogoj x > 2« ni, »x = 2 ali x = 3, rešitev je večja od 2« ni)
  const vrKoncne = koncne.map((k) => (typeof k === "string" ? jsVrednost(k) : null));
  const izpolni = (rel, meja) => meja !== null && vrKoncne.every((y) => y !== null && { "<": y < meja, ">": y > meja, "≤": y <= meja, "≥": y >= meja, "≠": Math.abs(y - meja) > 1e-9 }[rel]);
  for (const d of deli) {
    if (d.zavrnjen) continue;
    const pr = /^od\s+(.+)$/.exec(d.zapis);
    if (pr && /(?:večj|manjš)\p{L}*$/u.test(d.pred)) {
      if (izpolni(/večj/u.test(d.pred) ? ">" : "<", jsVrednost(vSympy(pr[1]) || ""))) beri(d);
      continue;
    }
    if (!d.pogoj) continue;
    const r = relacija(d.zapis);
    if (!r || r.rels.length !== 1 || !/[<>≤≥≠]/.test(r.rels[0]) || r.deli[0].trim() !== x) continue;
    const meja = jsVrednost(vSympy(r.deli[1]) || "");
    if (izpolni(r.rels[0], meja) && pravPogoj(n, r.rels[0], meja)) beri(d);
  }
  // končni odgovor
  let claim;
  if (n.vrsta === "enacba") {
    if (koncne.some((k) => typeof k !== "string")) return false;
    // varovalo: vsaka rešena oblika »x = število« v besedilu mora biti prebrana (končna ali zavrnjena); sicer je del
    // odgovora ostal neprebran in sodba o celoti ni zanesljiva (pregled 2, »Dobil sem x = 6 in x = 8«)
    const prebrane = new Set([...koncne, ...zavrnjeni]);
    // tudi golo število v naštevanju za njo (»x = 8 ali 6«, »x = 8, 6«, »x = 8 in -8«)
    const STEV = "-?\\d+(?:[.,]\\d+)?(?:\\s*/\\s*\\d+)?";
    const besedilo2 = izTeX(besedilo).replace(/[−–—]/g, "-");
    for (const m of besedilo2.matchAll(new RegExp(`(?<![\\p{L}\\d'])${ubezi(x)}(?:_?\\{?\\d\\}?)?\\s*=\\s*(${STEV}(?:(?:\\s*,\\s*|\\s+(?:ali|in|oziroma|ter|pa|ozr\\.?)\\s+)${STEV})*)(?![\\d.,/]|\\s*[a-zA-Z(√^·*])`, "giu"))) {
      for (const st of m[1].split(/\s*,\s+|\s*,(?=\s*-?\d+(?:[.,]\d+)?\s*(?:$|,|\s))|\s+(?:ali|in|oziroma|ter|pa|ozr\.?)\s+/iu)) {
        const v = vSympy(st);
        if (v && !prebrane.has(v)) return false;
      }
    }
    // zavrnitev v besedilu, ki je nismo pripisali nobenemu kandidatu (»…, ampak tisti drugi ne gre«): brez sodbe
    if (ZAVRNE.test(besedilo2) && !deli.some((d) => d.zavrnjen)) return false;
    // zavrnitev, ki se lahko nanaša na več kandidatov (»x = 4 tudi«, »odpadeta«, »ta ne ustreza«; dvanajsti pregled)
    if (ZAVRNE.test(besedilo2) && /(?<!\p{L})(?:tudi|prav tako|odpadeta|obe|oba|obeh|nobena|noben\p{L}*|ta|ki|te|tisti|tista|drug\p{L}*|vse|vsi)(?!\p{L})/iu.test(besedilo2)) return false;
    claim = koncne.map((v) => `${x} = ${v}`).join(" ali ");
    if (koncne.some((v) => /\bk\b|\bn\b/.test(v))) {
      const c = await cas("solve", [naloga, x, koncne.join(", ")]);
      return zabelezi(c, claim, dodaj, { druzina: true, prevTutor, delNaloge });
    }
    // Več vrstic z rešenimi oblikami (»x = -2, x = -5« … »x = 2, x = 5«): če je zadnja vrstica sama natanko množica
    // rešitev, je ona končni odgovor; prejšnje so vmesni kandidati. Vmesni kandidati, ki niso niti nadmnožica niti
    // podmnožica rešitev (korak »napaka«), so napačen vmesni rezultat; odvečni kandidati po kvadriranju (»posledica«) niso.
    const skupine = poVrsticah.filter((g) => g && g.length);
    if (skupine.length >= 2) {
      const zadnja = skupine.at(-1);
      const zc = zadnja.map((v) => `${x} = ${v}`).join(" ali ");
      const cz = await cas("korak", [naloga, zc, x, obm]);
      // vrstice se prekrivajo (»x = 2 ali x = 3« … »končna rešitev: x = 2«), zadnja pa ni množica rešitev: ne
      // združujemo (združimo le dopolnjujoče se vrstice »x1 = 2« / »x2 = 5«)
      const prekrivanje = skupine.some((g, i) => skupine.slice(i + 1).some((h) => h.some((v) => g.includes(v))));
      if (prekrivanje && !(cz.ok === true && cz.vrsta === "ekvivalenca")) return false;
      if (cz.ok === true && cz.vrsta === "ekvivalenca") {
        for (const g of skupine.slice(0, -1)) {
          if (g.every((v) => zadnja.includes(v))) continue;
          // vsak kandidat posebej: rešitev (»izguba« ali »ekvivalenca«) ali ne
          const res = [];
          const ne = [];
          for (const v of g) {
            const c = await cas("korak", [naloga, `${x} = ${v}`, x, obm]);
            if (c.ok === true || (c.ok === false && c.vrsta === "izguba")) res.push(v);
            else if (c.ok === false && c.vrsta === "napaka") ne.push({ v, how: c.how });
            else { res.length = 0; ne.length = 0; break; } // brez zanesljive sodbe za kandidata
          }
          // vsebuje vse rešitve + odvečne (kvadriranje) ali le del rešitev: ni napaka; manjka rešitev IN ima odvečno: napaka
          if (ne.length && res.length < zadnja.length) {
            const gc = g.map((v) => `${x} = ${v}`).join(", ");
            dodaj({ ok: false, kaj: `the student's intermediate result $${gc}$ is wrong ($${ne.map((u) => `${x} = ${u.v}`).join(", ")}$ ${ne.length > 1 ? "are not solutions" : "is not a solution"} of the task)`, how: ne[0].how });
            break;
          }
        }
        return zabelezi(cz, zc, dodaj, { prevTutor, delNaloge });
      }
    }
  } else {
    if (koncne.some((k) => typeof k === "string")) return false;
    const dels = new Set(koncne.map((k) => k.del));
    if (dels.size !== 1) return false; // končni odgovor mora biti v enem delu sporočila
    // »x > 2 in x < -2« je presek, ne unija: ne beremo ga kot »ali«
    if (koncne.length > 1 && /(?<!\p{L})(?:in|ter|and|hkrati)(?!\p{L})|∧/iu.test(normaliziraj(besedilo))) return false;
    // unija z istosmernima deloma (»x > 3 ali x > 5«, »x > 3 ali 3 < x«) ni končna oblika (dvanajsti pregled)
    const smeri = koncne.map((k) => {
      const t = String(k.rel).replace(/\s+/g, "").replace(/≤/g, "<=").replace(/≥/g, ">=");
      if (new RegExp(`^${ubezi(x)}[<>]`).test(t)) return t[x.length];
      if (new RegExp(`[<>]=?${ubezi(x)}$`).test(t)) return /</.test(t) ? ">" : "<";
      return "?";
    });
    if (koncne.length > 1 && (smeri.includes("?") || new Set(smeri).size !== smeri.length)) return false;
    claim = koncne.map((k) => k.rel).join(" ali ");
  }
  const c = await cas("korak", [naloga, claim, x, obm]);
  return zabelezi(c, claim, dodaj, { prevTutor, delNaloge });
}

function zabelezi(c, claim, dodaj, { druzina = false, prevTutor = "", delNaloge = false } = {}) {
  if (c.ok === true && (c.vrsta === "ekvivalenca" || druzina)) {
    dodaj({ ok: true, kaj: `the student's final answer $${claim}$ is exactly the solution set of the task`, how: c.how, ref: true });
    return true;
  }
  const manjka = (c.ok === false && c.vrsta === "izguba") || (druzina && c.ok === false && /manjka/.test(c.why || ""));
  if (manjka) {
    // inštruktor je vprašal po eni rešitvi ali kandidatu: nepopolnost ne velja
    if (/(?<!\p{L})(?:prv\p{L}*|drug\p{L}*|eno|ena|en\p{L}*\s+(?:od\s+)?rešit\p{L}*|kandidat\p{L}*|preveri|vstavi|manjš\p{L}*|večj\p{L}*|najmanjš\p{L}*|največj\p{L}*|pozitivn\p{L}*|negativn\p{L}*)(?!\p{L})/iu.test(prevTutor) || delNaloge) return false;
    dodaj({ ok: "delno", kaj: `the student's answer $${claim}$ is correct but INCOMPLETE: ${c.why}`, how: c.how });
    return false;
  }
  if (c.ok === false || (c.ok === true && c.vrsta === "posledica")) {
    dodaj({ ok: false, kaj: `the student's final answer $${claim}$ is wrong (${c.why || "it contains a value that is not a solution"})`, how: c.how });
    return false;
  }
  return false;
}

async function sistem({ n, deli, cas, dodaj, drugaNaloga, pre, beri }) {
  if (drugaNaloga) return false;
  const vals = {};
  let nepreverjeno = false; // nasprotujoči si vrednosti (»y = 2 … y = 4«) ali korak, ki ga ne preverimo (»2x = 7«)
  let vecVrednosti = false;
  for (const d of deli) {
    if (d.zavrnjen) continue;
    let resen = false;
    for (const v of n.vars) {
      const r = resena(d.zapis, v);
      if (r === null) continue;
      if (/(?<![a-zA-Z])[iI](?![a-zA-Z])/.test(r)) return false;
      resen = true;
      if (!(v in vals)) vals[v] = r;
      else if (vals[v] !== r) nepreverjeno = vecVrednosti = true;
    }
    if (!resen && /[=<>]/.test(d.zapis)) nepreverjeno = true;
  }
  const imena = Object.keys(vals);
  if (!imena.length) return false;
  if (imena.length === n.vars.length) {
    const claim = n.vars.map((v) => `${v}=${vals[v]}`).join(", ");
    const c = await cas("solve", [n.enacbe.join(", "), n.vars.join(", "), claim]);
    if (c.ok === true && c.how === "symbolic") {
      if (nepreverjeno) return false;
      dodaj({ ok: true, kaj: `the student's solution ${claim} is the solution of the system`, how: c.how, ref: true });
      for (const d of deli) if (!d.zavrnjen && n.vars.some((v) => resena(d.zapis, v) !== null) && steviloKoncno(d.zapis.split("=").at(-1))) beri(d);
      return true;
    }
    // več parov rešitev (»x = 2, y = 3 ali x = 3, y = 2«): prebran je le prvi par, »manjka rešitev« ni napaka (osmi pregled)
    if (c.ok === false && !vecVrednosti) dodaj({ ok: false, kaj: `the student's solution ${claim} is wrong (${c.why})`, how: c.how });
    return false;
  }
  // ena sama vrednost (»y = 5«, x je že znan): proti edini rešitvi sistema iz preverjenega reševalnika (presolve)
  const p = (pre?.problems || []).find((q) => q.type === "system");
  if (!p) return false;
  const ans = Object.fromEntries([...String(p.answerTex).matchAll(/([a-z])\s*=\s*([-−]?\d+(?:[.,]\d+)?)/g)].map((m) => [m[1], Number(m[2].replace("−", "-").replace(",", "."))]));
  for (const v of imena) {
    const y = jsVrednost(vals[v]);
    if (!(v in ans) || y === null) continue;
    if (Math.abs(ans[v] - y) > 1e-9 * Math.max(1, Math.abs(y))) {
      dodaj({ ok: false, kaj: `the student's value ${v} = ${vals[v]} is wrong: the system gives ${v} = ${ans[v]}`, how: "symbolic" });
      return false;
    }
  }
  return false;
}

// Teme parabole: p = -b/(2a), q = f(p).
async function teme({ n, deli, dodaj, drugaNaloga, beri }) {
  if (drugaNaloga) return false;
  const k = kvadratna(n.f);
  if (!k) return false;
  const p = -k.b / (2 * k.a);
  const q = k.c - (k.b * k.b) / (4 * k.a);
  const prav = { p, q };
  const koncni = new Set();
  for (const d of deli) {
    if (d.zavrnjen) continue;
    const r = relacija(d.zapis);
    if (!r || r.rels.some((x) => x !== "=") || r.deli.length < 2) continue;
    const ime = r.deli[0].trim();
    if (!(ime in prav)) continue;
    // del verige s formulo (»p = b/(2a) = 2«, »q = D/4a«): ni prebran, potrditve ni (dvanajsti pregled)
    let formula = false;
    for (const [i, part] of r.deli.slice(1).entries()) {
      const sym = vSympy(part);
      if (!sym || neznanke(sym).length) {
        // znan pravilen obrazec (»p = -b/2a«, »q = -D/4a«, »q = f(2)«) je razlaga, ne račun
        const z = izTeX(part).replace(/[−–—]/g, "-").replace(/[\s·*]/g, "").replace(/\((\d[a-z])\)/g, "$1");
        const obrazec = ime === "p" ? /^-b\/2a$/.test(z) : /^-D\/4a$|^c-b\^2\/4a$/.test(z) || z === `f(${fmt(p)})`;
        if (!obrazec) formula = true;
        continue;
      }
      const y = jsVrednost(sym);
      if (y === null) continue;
      if (Math.abs(y - prav[ime]) > 1e-9 * Math.max(1, Math.abs(y))) {
        dodaj({ ok: false, kaj: `the student's ${ime} = ${part} is wrong: the vertex has ${ime} = ${fmt(prav[ime])}`, how: "symbolic" });
        return false;
      }
      // končna vrednost v okrajšani obliki (»p = 4/2«, »q = 4 - 8 + 3« nista odgovor; osmi pregled)
      if (i === r.deli.length - 2 && steviloKoncno(part) && !formula) {
        dodaj({ ok: true, kaj: `the vertex coordinate ${ime} = ${part} is correct`, how: "symbolic", ref: true });
        koncni.add(ime);
        beri(d);
      }
    }
  }
  // teme ima dve koordinati: potrditev le z obema (»p = 2« sam ali »p = 2 in p = 2« ni odgovor)
  return koncni.size >= 2;
}

// Ekstrem: stacionarna točka in vrsta (maksimum ali minimum) po predznaku drugega odvoda.
async function ekstrem({ n, deli, cas, dodaj, drugaNaloga }) {
  if (drugaNaloga) return false;
  const besedilo = deli.map((d) => `${d.pred} ${d.zapis} ${d.za}`).join(" ");
  // odvodi v verigi (»f'(x) = 2x - 6 = 0«, »f''(x) = 2 > 0«)
  for (const d of deli) {
    const r = relacija(d.zapis);
    if (!r || !r.rels.length || !ODVOD_OZNAKA.test(r.deli[0].replace(/\s+/g, ""))) continue;
    const red = /''/.test(r.deli[0]) ? "2" : "1";
    const sym = vSympy(r.deli[1]);
    if (!sym) continue;
    const c = await cas("diff", [n.f, "x", sym, red]);
    if (c.ok === false) {
      dodaj({ ok: false, kaj: `the student's ${red === "2" ? "second " : ""}derivative $${r.deli[1]}$ is wrong`, how: c.how });
      return false;
    }
  }
  const xs = deli.map((d) => resena(d.zapis.split(/[,;]/)[0], "x")).filter((v) => v !== null);
  if (xs.length !== 1) return false;
  const x0 = jsVrednost(xs[0]);
  const c = await cas("korak", [`diff(${n.f}, x) = 0`, `x = ${xs[0]}`, "x", ""]);
  if (c.ok === false && c.vrsta === "napaka") {
    dodaj({ ok: false, kaj: `x = ${xs[0]} is not a stationary point (f'(${xs[0]}) ≠ 0)`, how: c.how });
    return false;
  }
  if (x0 === null) return false;
  const maks = /(?<!\p{L})maksim\p{L}*/iu.test(besedilo);
  const mini = /(?<!\p{L})minim\p{L}*/iu.test(besedilo);
  if (maks === mini) return false;
  const h = 1e-3;
  const f = (t) => jsVrednost(zamenjaj(n.f, "x", t));
  const [a, b, cc] = [f(x0 - h), f(x0), f(x0 + h)];
  if ([a, b, cc].some((v) => v === null)) return false;
  const d2 = (a - 2 * b + cc) / (h * h);
  if (Math.abs(d2) < 1e-2) return false;
  const jeMaks = d2 < 0;
  if (jeMaks !== maks) {
    dodaj({ ok: false, kaj: `the extremum at x = ${xs[0]} is a ${jeMaks ? "maximum" : "minimum"}, not a ${maks ? "maximum" : "minimum"} (sign of the second derivative)`, how: "numeric" });
    return false;
  }
  return false; // vrsta drži; koordinate preveri del 2 (f(x0)), potrditve celote ne dajemo
}

// Diskriminanta kvadratne enačbe: »D = 25 - 24 = 1« proti zadnji kvadratni enačbi oblike »… = 0« pred njo.
async function diskriminanta({ n, deli, dodaj, ug, beri }, besedilo) {
  if (ug.some((u) => u.ok === false)) return;
  let enacba = n.vrsta === "enacba" ? n.enacba : null;
  for (const d of deli) {
    const r = relacija(d.zapis);
    if (!r || r.rels.some((x) => x !== "=")) continue;
    if (r.deli.length === 2 && /^0$/.test(r.deli[1].trim()) && /x/.test(r.deli[0])) {
      const s = vSympy(r.deli[0]);
      if (s && kvadratna(s)) enacba = `${s} = 0`;
      continue;
    }
    if (!/^D$/.test(r.deli[0].trim()) || !enacba) continue;
    const [l, rr] = enacba.split("=");
    if (rr.trim() !== "0") continue;
    const k = kvadratna(l.trim());
    if (!k) continue;
    const D = k.b * k.b - 4 * k.a * k.c;
    for (const part of r.deli.slice(1)) {
      const sym = vSympy(part);
      if (!sym || neznanke(sym).length) continue;
      const y = jsVrednost(sym);
      if (y === null) continue;
      if (Math.abs(y - D) > 1e-9 * Math.max(1, Math.abs(D))) {
        dodaj({ ok: false, kaj: `the discriminant is wrong: $D = ${part}$, but for $${enacba}$ it is $D = ${fmt(D)}$`, how: "symbolic" });
        return;
      }
    }
    if (r.deli.slice(1).every((part) => {
      const y = jsVrednost(vSympy(part) || "");
      return y !== null && Math.abs(y - D) <= 1e-9 * Math.max(1, Math.abs(D));
    })) beri(d);
  }
}

const ENOTE = { litrov: "L", litra: "L", liter: "L", litri: "L", l: "L", L: "L", "m^2": "m^2", "m^3": "m^3", "cm^2": "cm^2", "cm^3": "cm^3", "dm^3": "dm^3", "km/h": "km/h", "m/s": "m/s" };
function zEnoto(p) {
  const m = /^(.+?)\s*([a-zA-Zµ]+(?:\^[23]|²|³)?(?:\/[a-zA-Z]+)?|litr\p{L}*|liter)$/u.exec(p.trim());
  if (!m) return null;
  let e = m[2].replace("²", "^2").replace("³", "^3");
  e = ENOTE[e] || e;
  if (!/^(?:k|c|m|d|µ|u)?(?:m|g|s|L|l|N|J|W|V|A|Pa)(?:\^[23])?$|^km\/h$|^m\/s$|^h$|^min$/.test(e)) return null;
  const num = vSympy(m[1]);
  if (!num || neznanke(num).length) return null;
  return { num, e: e.replace(/^l$/, "L"), raw: m[1] };
}
const enotaZapis = (e) => e.replace(/\^/g, "**");
async function enote({ deli, cas, dodaj, ug }) {
  if (ug.some((u) => u.ok === false)) return;
  for (const d of deli) {
    const r = relacija(d.zapis);
    if (!r || r.rels.some((x) => x !== "=") || r.deli.length < 2) continue;
    const z = r.deli.map((p) => zEnoto(p));
    if (z.filter(Boolean).length < 1 || !z.some(Boolean)) continue;
    // delom brez enote damo enoto najbližjega dela z enoto na desni (»2,5 · 0,8 = 20 m²«)
    const pol = r.deli.map((p, i) => z[i] || (() => {
      const j = z.findIndex((q, k) => k > i && q);
      const num = vSympy(p);
      if (j < 0 || !num || neznanke(num).length) return null;
      return { num, e: z[j].e, privzeto: true };
    })());
    for (let i = 0; i + 1 < pol.length; i++) {
      const a = pol[i];
      const b = pol[i + 1];
      if (!a || !b || (a.privzeto && b.privzeto)) continue;
      const c = await cas("units", [`(${a.num})*${enotaZapis(a.e)}`, `(${b.num})*${enotaZapis(b.e)}`]);
      if (c.ok === false) {
        dodaj({ ok: false, kaj: `the student's step $${r.deli[i]} = ${r.deli[i + 1]}$ is wrong (${c.why || "the quantities are not equal"})`, how: c.how });
        return;
      }
    }
  }
}

async function pretvori({ n, deli, cas, dodaj, beri }) {
  const zad = deli.at(-1);
  if (!zad || zad.zavrnjen) return false;
  const r = relacija(zad.zapis);
  const p = r?.rels.length ? r.deli.at(-1) : zad.zapis;
  if (/radian/i.test(n.enota)) {
    const sym = vSympy(p);
    const [num] = n.kolicina.split(" ");
    if (!sym || neznanke(sym).length || !/°/.test(n.kolicina) || /\d[.,]\d/.test(p)) return false;
    const c = await cas("equal", [`${num}*pi/180`, sym]);
    if (c.ok === false) dodaj({ ok: false, kaj: `the conversion $${p}$ is wrong`, how: c.how });
    // vsi deli verige so enaki (»45 · π/360 = π/4«, »30/180 = π/6« nista pravilna pretvorba; osmi pregled)
    for (const q of r?.rels.length ? r.deli.slice(0, -1) : []) {
      const a = vSympy(q);
      if (!a || (await cas("equal", [a, sym])).ok !== true) return false;
    }
    // v radianih: brez stopinj (»90°« je enako, a ni pretvorjeno)
    if (c.ok === true && c.how === "symbolic" && !/°|stopinj/iu.test(p) && steviloKoncno(p)) {
      dodaj({ ok: true, kaj: `the conversion $${p}$ is correct`, how: c.how, ref: true });
      beri(zad);
      return true;
    }
    return false;
  }
  const z = zEnoto(p);
  const q = zEnoto(n.kolicina);
  if (!z || !q) return false;
  const c = await cas("units", [`(${q.num})*${enotaZapis(q.e)}`, `(${z.num})*${enotaZapis(z.e)}`]);
  if (c.ok === false) dodaj({ ok: false, kaj: `the conversion ${p} is wrong`, how: c.how });
  // v zahtevani enoti (»5 km v m« → »5 km« je enako, a ni pretvorjeno)
  const cilj = (ENOTE[n.enota] || n.enota).replace("²", "^2").replace("³", "^3").replace(/^l$/, "L");
  // pretvorjeno število brez računa (»2 · 1000 m«) in zaokroženo le, ko naloga to zahteva (»27,8 m/s«; osmi pregled)
  // točnost: decimalna števila kot ulomki (»3,2 L = 3200 cm³« je točno, »27,8 m/s« za 100 km/h ni)
  const ulomki = (x) => String(x).replace(/(\d+)\.(\d+)/g, (m, a, b) => `(${BigInt(a + b)}/1${"0".repeat(b.length)})`);
  const tocno = c.how === "symbolic" || (c.ok === true && (await cas("units", [`(${ulomki(q.num)})*${enotaZapis(q.e)}`, `(${ulomki(z.num)})*${enotaZapis(z.e)}`])).how === "symbolic");
  if (c.ok === true && z.e === cilj && steviloKoncno(z.raw) && (tocno || dovoliZaokrozitev(n))) {
    dodaj({ ok: true, kaj: `the conversion ${p} is correct`, how: c.how, ref: true, zaokrozeno: true });
    beri(zad);
    return true;
  }
  return false;
}

const fmt = (v) => String(Number(Number(v).toPrecision(8))).replace(".", ",");

/**
 * AUDIT-119: sporočilo z nalogo in odgovorom (»Reši 3x - 7 = 11. Dobil sem x = 6. Je prav?«). Vrne { naloga, odgovor, n }
 * ali null (razdeliSporocilo iz naloga.js).
 */
export { razdeliSporocilo, prepoznajNalogo };
// za teste oblike končnega odgovora
export const _oblika = { polnoRazstavljeno, poenostavljeno, steviloKoncno, polinom, dovoliZaokrozitev, oblikaIzraza };

// ---------------------------------------------------------------------------
// Klepet (server/app.js): AUDIT-119 in sodba s SymPy, ko stepVerdict ne sodi.

/**
 * Sodba kode za učenčevo sporočilo v klepetu, ko stepVerdict ni sodil. Dve poti:
 *  - prvo sporočilo z nalogo in odgovorom (AUDIT-119): najprej stepVerdict na odgovoru proti nalogi, nato SymPy;
 *  - poznejše sporočilo (claimAsked v app.js): SymPy proti nalogi iz zgodnejšega sporočila (taskMsg ali zadnje
 *    prepoznano nalogo, za katero ni bilo nove naloge).
 * Vrne { verdict, prvo } ali null. verdict ima obliko stepVerdict (wrong/partial/finding/note) ali je null.
 */
// Hipoteza v učenčevem sporočilu (»Če je x = 4, potem …«): sodba-koraka nima filtra dvoma, zato je na prvem
// sporočilu ne uporabimo; pot SymPy take dele izpusti sama (NI_TRDITEV v naloga.js).
const HIPOTEZA = /(?<!\p{L})(?:če|recimo|denimo|npr|predpostavim|kaj če|ali bi|bi bil\p{L}*)(?!\p{L})/iu;

// Kot stepVerdict (sodba-koraka.js, AUDIT-059): sporočilo z vprašajem je predlog; »asked« in »vals« omilita
// verdictIgnored (inštruktorjevo »Kako si prišel do tega?« ni prezrta sodba).
const stevilo = (s) => Number(String(s).replace("−", "-").replace(",", "."));
function oznaciVprasanje(v, text) {
  if (!v || v.sodba === null) return v;
  const core = izTeX(String(text || "")).trim();
  if (!/\?\s*$/.test(core)) return v;
  const vals = [...core.matchAll(/(?<![\p{L}\d])([a-zA-Z])(?:_?\d)?\s*=\s*([-−]?\d+(?:[.,]\d+)?)(?!\d|[.,]\d)/gu)].map((m) => ({ v: m[1], x: stevilo(m[2]) }));
  return { ...v, asked: true, vals };
}

export async function sodbaKlepeta({ text, isFirst, claimAsked, earlier = [], taskMsg = "", firstPre = null, prevTutorText = "", stepVerdict, presolve, looksLikeTask, cas }) {
  if (isFirst) {
    const r = razdeliSporocilo(text);
    if (!r) return null;
    if (/⍰/.test(izTeX(text))) return null;
    // zavrnitev, popravek, tuj vir ali še ena naloga v odgovoru (»Reši še x^2 = 9.«; štirinajsti pregled): brez sodbe,
    // tudi brez stepVerdict
    const odg = izTeX(r.odgovor);
    if (NI_CISTO.test(odg) || ZAVRNE.test(odg) || dvoumenOdgovor(odg) || ARG_DVOUMEN.test(odg) || neznanZnak(r.odgovor) || neznanZnak(odg) || /(?<!\p{L})(?:reši|izračunaj|odvajaj|poenostavi|razstavi|določi|pretvori|integriraj)\p{L}*\s+(?:še|tudi|naslednj\p{L}*|nalog\p{L}*)?/iu.test(odg)) return null;
    const pre = presolve(r.naloga, { first: true, narrow: false });
    // ukazi TeX, ki jih bere le izTeX (»\\pm«, »\\lvert«, »\\div«, »\\dfrac«): stepVerdict bi jih izpustil (deseti pregled)
    const texSamoTu = /\\(?:pm|mp|lvert|rvert|vert|mid|div|arcsin|arccos|arctan|approx|not|[dt]frac|Rightarrow|implies|rightarrow|to|Longrightarrow|longrightarrow)(?![a-zA-Z])|\\left\s*\||\\right\s*\|/.test(text);
    const svRaw = texSamoTu || /[½⅓⅔¼¾⅕⅖⅗⅘⅙⅚⅛⅜⅝⅞]|\/\s*[-+−·:*×]\s*\d|\d\s*√|\d[.,]\d*\(\d+\)/.test(text) ? null : stepVerdict(r.odgovor, { pre, prevTutor: "", seen: r.naloga, turns: 0 });
    const sv = svRaw && !HIPOTEZA.test(r.odgovor) ? svRaw : null;
    const izid = (verdict, meritev) => ({ verdict: oznaciVprasanje(verdict, text), meritev, prvo: true, taskMsg: r.naloga, pre });
    // zapis druge osebe (»sošolec pa x = 5«), »x1/x2 = 2/3«: na prvem sporočilu ne sodimo (peti pregled)
    if (DRUGA_OSEBA.test(r.odgovor) || /[a-z]_?\{?\d\}?\s*\/\s*[a-z]_?\{?\d\}?/.test(r.odgovor)) return izid(null, null);
    const v = await sodbaCas(r.odgovor, { n: r.n, prvo: true, pre, cas });
    const vs = v && v.sodba !== null ? v : null;
    // »napačno« iz stepVerdict velja, razen ko SymPy potrdi celoto (nasprotje: brez sodbe)
    if (sv?.wrong) return izid(vs && !vs.wrong && !vs.partial ? null : sv, v);
    // pravilen rezultat z napačnim vmesnim korakom: napaka SymPy ima prednost pred »rezultat je pravilen« iz stepVerdict,
    // a le simbolna (lastnik kalkulatorja 6. 12.); številčna ob sv »pravilno«: brez sodbe
    if (vs?.wrong) return sv && vs.how !== "symbolic" ? izid(null, v) : izid(vs, v);
    // nepopolno (izgubljena rešitev) in »le rezultat« (besedno opisan korak) imata prednost pred sv »pravilno«
    if (vs?.partial) return izid(vs, v);
    // »nepopolno« iz stepVerdict na prvem sporočilu (»x = 3, -3 in 0«) velja le, ko ga potrdi SymPy
    if (sv?.partial) return izid(null, v);
    // zavrnjen kandidat (»x = -3 ni rešitev«): stepVerdict zavrnitev prezre; potrdi le SymPy
    if (sv && (deliTrditev(r.odgovor).some((d) => d.zavrnjen) || ZAVRNE.test(izTeX(r.odgovor)))) return izid(vs, v);
    // stepVerdict na prvem sporočilu prej ni tekel: njegov »pravilno« velja le, ko ga potrdi tudi SymPy (z vsePrebrano)
    if (sv && !sv.wrong && !sv.partial) return izid(vs && !vs.wrong && !vs.partial ? vs : null, v);
    return izid(sv || vs, v);
  }
  if (!claimAsked) return null;
  if (GOLO_STEVILO.test(izTeX(text)) && /\$[^$\n]*[-+*/^\\·×:][^$\n]*\$/.test(String(prevTutorText).slice(-400))) return null;
  // taskMsg velja le skupaj s firstPre: app.js počisti firstPre, ko je za nalogo nova naloga (pregled 2)
  let naloga = firstPre ? taskMsg : "";
  if (naloga) {
    const i = earlier.lastIndexOf(naloga);
    if (i >= 0 && earlier.slice(i + 1).some(looksLikeTask)) naloga = "";
  }
  let n = naloga ? prepoznajNalogo(naloga) : null;
  if (!n?.vrsta) {
    // zadnje učenčevo sporočilo z nalogo, ki jo prepoznamo; za njim ne sme biti nove naloge
    for (let i = earlier.length - 1; i >= 0; i--) {
      const k = prepoznajNalogo(earlier[i]);
      if (k?.vrsta) {
        if (earlier.slice(i + 1).some(looksLikeTask)) return null;
        naloga = earlier[i];
        n = k;
        break;
      }
      if (looksLikeTask(earlier[i])) return null;
    }
  }
  if (!n?.vrsta) return null;
  const v = await sodbaCas(text, { n, prevTutor: prevTutorText, pre: firstPre, cas });
  return { verdict: v && v.sodba !== null ? oznaciVprasanje(v, text) : null, meritev: v, prvo: false, taskMsg: naloga, pre: firstPre };
}

// Anonimna dnevna meritev (brez besedila in učenca): koliko sporočil je koda presodila in kako (j: »Zabeleži anonimne
// meritve pokritosti«). Ključ kv »sodbe_kode«: { dan: { vir: { status: število, ms: [vsota, največ] } } }, 60 dni.
export const SODBE_KV = "sodbe_kode";
export function zabeleziSodbo(db, { vir, status, ms = 0 }) {
  try {
    const day = new Date().toISOString().slice(0, 10);
    const cur = JSON.parse(db.prepare("SELECT value FROM kv WHERE key = ?").get(SODBE_KV)?.value || "{}");
    const v = ((cur[day] ||= {})[vir] ||= {});
    v[status] = (v[status] || 0) + 1;
    v.ms = [(v.ms?.[0] || 0) + ms, Math.max(v.ms?.[1] || 0, ms)];
    for (const d of Object.keys(cur).sort().slice(0, -60)) delete cur[d];
    db.prepare("INSERT OR REPLACE INTO kv (key, value) VALUES (?, ?)").run(SODBE_KV, JSON.stringify(cur));
  } catch {
    // brez tabele kv
  }
}
