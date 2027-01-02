// Izbira enote pri številski nalogi (j, 16. 11. 2026: v »Testu predznanja« je gumb ob polju za odgovor že
// pred odgovorom pokazal pravo enoto »V« zaporne napetosti). Enota je del odgovora, zato je privzeto ni
// (prazna izbira »Enota«), ponudba pa je šest enot po abecedi: prava, 2–3 z isto osnovo in drugo predpono
// (V → mV, kV) in enote predmeta. Med ponujenimi ni enote, ki jo preverjanje sprejme kot pravo (accepts), in ne
// enote, ki je enakovredna pravi (mL in cm³, N s in kg m/s), ker bi jo preverjanje zavrnilo, čeprav je prav.
// Ponudbo sestavi strežnik (server/practice/index.js publicTask → task.units, s pravim preverjanjem); odjemalec
// jo izračuna sam le, če je ni (aplikacija brez povezave). Brez DOM. Pomožne funkcije za vpis enote v polje
// (withUnit, unitAtEnd) uporabljajo plošča (pad.js), tipkovnica (tipkovnica.js) in aplikacija Expo.

// Enote, ki jih uporabljajo generatorji nalog po predmetih (server/practice/generators, 17. 11. 2026); »_« je presledek.
// Brez ne-enot (c, D) in brez €, As, let, dni v fiziki (pregled PR 786, F); čas v besedah le, ko je prava enota čas.
const POOL = {
  FIZ: "N m/s m cm J A ° V s m/s² W kJ kg Ω % Hz km/h min Pa km/s °C mm kPa K N/m nm kg/m³ eV km g W/m² nC mol mA h THz kWh dB cm³ mN µT g/cm³ µJ mg ps pF L µC mL MeV kN/C mT kW dpt MJ mJ mV MBq m² ns V/m MW ms N_s kg_m/s bar GHz t µF N_m min⁻¹ MW/m² dm dm² dm³",
  KEM: "g % mol/L g/mol mol L kJ kg V mL kJ/mol mol/(L·s) kPa MJ mol/(L·min) h g/cm³ min g/L kg/mol K °C Pa s mg mmol µmol",
  MAT: "cm ° € m cm² cm³ dm³ % km m² dm m³ mm min °C h km/h g dm² L mm² kg dag s ml dl t dni let ur",
  BIO: "% kJ cm µm mm g mg mL L h min °C",
  DENAR: "€ % let dni mesecev tednov ur",
  CAS: "s min h dni let ur tednov mesecev ms",
};
POOL.UNI = `${POOL.FIZ} ${POOL.KEM} MPa kN µmol/L mmol/L pm µs kNm kg/h µmol/min`;
POOL.NAR = `${POOL.FIZ} ${POOL.KEM}`;
const CAS = /^(?:min|h|dni|let|ur|tednov|mesecev|leto|leti|dan|dneva)$/;
const poolOf = (subject, unit) => {
  if (/^(?:€|EUR|\$)$/.test(unit)) return POOL.DENAR.split(" ");
  const base = POOL[subject] || `${POOL.FIZ} ${POOL.KEM} ${POOL.MAT}`;
  return `${base}${CAS.test(unit) ? ` ${POOL.CAS}` : ""}`.split(" ").map((u) => u.replace(/_/g, " "));
};

// Zapis za prikaz: ^2 → ², ^3 → ³, ^-1 → ⁻¹.
export const prettyUnit = (u) => String(u).replace(/\^\{?-1\}?/g, "⁻¹").replace(/\^\{?2\}?/g, "²").replace(/\^\{?3\}?/g, "³");
// Enako zapisani enoti (l in L, cm^3 in cm³, »N s« in »N·s«).
const norm = (u) => prettyUnit(u).replace(/[\s·*]+/g, "").toLowerCase();

// Enakovredne enote: preverjanje jih ne sprejme kot pravo (zahteva zapis naloge), zato niso med drugimi enotami.
const EQUIV = [
  ["ml", "cm³"],
  ["l", "dm³"],
  ["ns", "kgm/s"],
  ["n/c", "v/m"],
  ["kn/c", "kv/m"],
  ["j", "nm", "ws"],
  ["pa", "n/m²"],
  ["kwh", "3,6mj"],
  ["as", "c"],
  ["1/s", "s⁻¹", "hz"],
  ["min⁻¹", "1/min"],
];
const equivalent = (a, b) => EQUIV.some((g) => g.includes(norm(a)) && g.includes(norm(b)));

// Enote, ki imajo predpone, in predpone po ravni (OŠ: brez µ, n, p, G; pregled PR 786, B). Pri ² in ³ le mm, cm,
// dm, m, km.
const PREFIXED = {
  m: ["k", "c", "m", "d", "µ", "n"],
  g: ["k", "m", "µ"],
  s: ["m", "µ", "n"],
  V: ["m", "k", "M"],
  A: ["m", "k", "µ"],
  W: ["k", "M", "m"],
  J: ["k", "M", "m", "µ"],
  N: ["k", "m", "M"],
  Pa: ["k", "M", "h"],
  Hz: ["k", "M", "G"],
  Ω: ["k", "M", "m"],
  C: ["µ", "n", "m"],
  F: ["µ", "n", "p"],
  T: ["m", "µ"],
  L: ["m", "d", "c"],
  eV: ["k", "M", "G"],
  mol: ["m", "µ", "k"],
  Bq: ["k", "M", "G"],
  Wb: ["m"],
};
const OS_PREFIX = ["k", "c", "m", "d", "h", "M"];
const POW_PREFIX = ["k", "c", "m", "d"];
// Ali naloga je za osnovno šolo (OŠ: MAT-OS-8/…, NAR-OS-6/…).
const levelOf = (subject) => (/(?:^|[-/])OS(?:[-/]|$)/.test(String(subject)) ? "OS" : "SS");
const PREFIXES = "kMGcmdµnph";
// Enota → { base, pre, pow } za enote s predpono (V, mV, cm³) ali null.
function parseSi(unit) {
  const m = /^(.*?)([²³]?)$/.exec(prettyUnit(unit));
  const body = m[1];
  for (const base of Object.keys(PREFIXED).sort((a, b) => b.length - a.length)) {
    if (body === base) return { base, pre: "", pow: m[2] };
    if (body.endsWith(base) && body.length === base.length + 1 && PREFIXES.includes(body[0])) return { base, pre: body[0], pow: m[2] };
  }
  return null;
}
const familyKey = (u) => {
  const s = parseSi(u);
  return s ? `${s.base}${s.pow}` : `=${norm(u)}`;
};
// Enote iste družine (ista osnova in potenca, druga predpona), primerne za raven.
function family(base, pow, level) {
  let pre = PREFIXED[base] || [];
  if (pow) pre = base === "m" ? POW_PREFIX : [];
  if (level === "OS") pre = pre.filter((p) => OS_PREFIX.includes(p));
  return ["", ...pre].map((p) => `${p}${base}${pow}`);
}
// Druge osnove za vabo (druga količina, tudi druga črka osnove), po predmetih.
const DECOY = {
  FIZ: ["m", "g", "V", "A", "W", "J", "N", "Pa", "Hz", "s"],
  KEM: ["g", "L", "mol", "Pa", "J"],
  MAT: ["m", "g", "L"],
  BIO: ["m", "g", "L"],
};

// Deterministično naključje iz besedila naloge: ista naloga vedno pokaže iste enote.
function rng(seed) {
  let h = 2166136261;
  for (const ch of String(seed)) h = Math.imul(h ^ ch.codePointAt(0), 16777619);
  return () => {
    h = Math.imul(h ^ (h >>> 15), 2246822507);
    h = Math.imul(h ^ (h >>> 13), 3266489909);
    return ((h ^= h >>> 16) >>> 0) / 4294967296;
  };
}
function shuffle(list, r) {
  for (let i = list.length - 1; i > 0; i--) {
    const j = Math.floor(r() * (i + 1));
    [list[i], list[j]] = [list[j], list[i]];
  }
  return list;
}

/**
 * Enote za izbiro: prava in `count − 1` drugih, razvrščene po abecedi (ne prava prva).
 * Če ima prava enota predpone: 2 enoti iste družine (V → mV, kV) in vaba, enako velika družina druge količine
 * (g, kg, mg), da velikost družine ne izda odgovora (pregled PR 786, B). Sicer posamezne enote predmeta, največ
 * ena iz vsake družine.
 * @param {string} unit prava enota naloge; brez nje prazen seznam
 * @param {{ subject?: string, seed?: string, count?: number, accepts?: (u: string) => boolean }} [o]
 *   subject: predmet ali id teme (FIZ-SS-4/…: predmet in raven); accepts: ali preverjanje sprejme to enoto kot pravo.
 */
export function unitChoices(unit, { subject = "", seed = "", count = 6, accepts = null } = {}) {
  if (!unit) return [];
  const right = prettyUnit(unit);
  const subj = String(subject || "").split(/[-/]/)[0].toUpperCase();
  const level = levelOf(subject);
  const seen = new Set([norm(right)]);
  const ok = (u) => {
    if (seen.has(norm(u)) || equivalent(u, right)) return false;
    if (accepts && accepts(u)) return false;
    seen.add(norm(u));
    return true;
  };
  const r = rng(`${seed}|${unit}`);
  const out = [right];
  const si = parseSi(right);
  const famSize = 3;
  if (si) {
    const lower = new Set([norm(right)]);
    const sib = shuffle(family(si.base, si.pow, level), r)
      .filter((u) => !lower.has(norm(u)) && !equivalent(u, right) && !(accepts && accepts(u)) && lower.add(norm(u)))
      .slice(0, famSize - 1);
    // Premalo enot iste družine (s in ms v OŠ): brez družin, sicer bi bila prava edina dvojica.
    if (sib.length === famSize - 1) {
      sib.forEach((u) => ok(u) && out.push(u));
      // Vaba: druga osnova (druga črka), enako velika družina.
      for (const base of shuffle([...(DECOY[subj] || DECOY.FIZ)], r)) {
        // Druga količina: ne ista črka osnove, ne prostornina ob prostornini (L ob cm³).
        if (base[0] === si.base[0] || (base === "L" && si.base === "m" && si.pow === "³") || (si.base === "L" && base === "m")) continue;
        // mW in MW sta za preverjanje lahko isto (velikost črke): iz vsake take dvojice le ena.
        const lower = new Set();
        const cand = shuffle(family(base, "", level), r).filter((u) => {
          if (seen.has(norm(u)) || lower.has(norm(u)) || equivalent(u, right) || (accepts && accepts(u))) return false;
          lower.add(norm(u));
          return true;
        });
        if (cand.length < famSize) continue;
        cand.slice(0, famSize).forEach((u) => ok(u) && out.push(u));
        break;
      }
    }
  }
  // Dopolni s posameznimi enotami predmeta, največ ena iz vsake družine (ne nova družina, ki bi izstopala).
  const fams = new Set(out.map(familyKey));
  // Prava enota je čas v besedah (let, dni): najprej druge enote časa, da ne izstopa.
  const pool = poolOf(subj, right).map(prettyUnit);
  const time = CAS.test(right) ? shuffle(POOL.CAS.split(" "), r) : [];
  for (const u of [...time, ...shuffle(pool, r)]) {
    if (out.length >= count) break;
    const k = familyKey(u);
    if (fams.has(k)) continue;
    if (level === "OS" && /[µnpG]/.test(parseSi(u)?.pre || "")) continue;
    if (ok(u)) {
      out.push(u);
      fams.add(k);
    }
  }
  return out.sort((a, b) => a.localeCompare(b, "sl", { sensitivity: "base" }) || (a < b ? -1 : 1));
}

// Ponujena enota na koncu odgovora (»1,25 V«, »12V«, sama »V«), najdaljša; sicer "".
export function unitAtEnd(value, units = []) {
  const v = String(value ?? "").trimEnd();
  return (
    [...units]
      .sort((a, b) => b.length - a.length)
      .find((u) => {
        if (!v.endsWith(u)) return false;
        const rest = v.slice(0, -u.length);
        if (kotVFunkciji(v)) return false;
        // »1/min«: v »11/min« in »3 + 1/min« je enica del števila, v »5 1/min« del enote.
        if (/^\d/.test(u)) return rest === "" || ZA_STEVILOM.test(rest);
        return rest === "" || /\s$/.test(rest) || /[\d)}\]]$/.test(rest);
      }) || ""
  );
}

// Vpis enote odstrani samo znano staro enoto na KONCU vnosa; vse drugo ostane, kot je učenec napisal. Zapisov števila je
// preveč, da bi jih naštevali (»7x10^(2)«, »p = 204«, »,5«, »2{,}5«, »∛(8)«, »5!«, »2 h 30«): prej je izbira enote
// odrezala, česar ni prepoznala (»7e+2« → »7 cm«, AUDIT-281).
const POTENCA = String.raw`(?:\s*\^\s*(?:\{\s*[-−]?\d+\s*\}|\(\s*[-−]?\d+\s*\)|[-−]?\d+)|[⁺⁻]?[¹²³⁴⁵⁶]+|[-−]?[1-3](?!\d))?`;
const SIMBOL = [
  // SI s predpono ali brez; »u« je µ s tipkovnice
  String.raw`(?:da|[kMGTcdmµμunph]|\\mu\s*)?(?:mol|eV|Pa|Hz|Bq|Wb|Wh|Nm|Ns|As|Ws|Vs|Ah|bar|cal|gm|[mgsVAWJNΩCFTLMKH]|\\Omega)`,
  String.raw`kg\s*K|m?L(?:min|s)|min|[hdtacu]|ha|rad|sr|lm|lx|Gy|Sv`,
].join("|");
const BREZ_POTENCE = [
  String.raw`kg\s*[°º]\s*C|D|dpt|dB|obr|ae|AU|au|a\.\s?e\.|\\?%|‰|€|EUR|(?<!\$.*)\$|cent(?:a|i|ov)?|ct`,
  String.raw`[°º˚]\s*[CFK]?|\^?\s*(?:\\circ|\{\s*\\circ\s*\})\s*(?:C|F|K|\\(?:mathrm|text)\{\s*[CFK]\s*\})?`,
  // z besedo (tudi sklanjano): »kilometrov«, »minut«, »obratov«
  String.raw`(?:kilo|mega|centi|deci|mili|mikro|nano)?(?:met(?:er|r)|lit(?:er|r)|gram|joul|vat|watt|volt|amper|newton|pascal|sekund|mol|ohm|om)\p{L}{0,3}`,
  String.raw`minut\p{L}{0,3}|stopinj\p{L}?|odstot(?:ek|k\p{L}{1,2})|procent\p{L}{0,2}|evr\p{L}{1,2}|euro\p{L}?|dioptrij\p{L}?|obrat\p{L}{0,2}|let[aio]?|dan|dni|dne\p{L}{1,2}|ur[aeio]?|ted(?:en|n\p{L}{1,2})|mesec\p{L}{0,2}`,
].join("|");
const MED = String.raw`(?:\s*(?:[/·⋅*×]|\\cdot|\\times)\s*|\s+na\s+|(?:\s|\\[,;:! ])+)`; // med dvema enotama
const FAKTOR = String.raw`(?:(?:${SIMBOL})(?!(?!π)\p{L})${POTENCA}|(?:${BREZ_POTENCE})(?!(?!π)\p{L}))`;
const ZNOTRAJ = String.raw`${FAKTOR}(?:${MED}(?:${FAKTOR}|\(\s*${FAKTOR}(?:${MED}${FAKTOR}){0,3}\s*\))){0,5}`;
const V_LATEXU = String.raw`\\(?:mathrm|text|operatorname)\{(?:\s|\\[,;:! ])*${ZNOTRAJ}\s*\}${POTENCA}`;
const DEL = String.raw`(?:${V_LATEXU}|${FAKTOR}|\(\s*${FAKTOR}(?:${MED}${FAKTOR}){0,3}\s*\))`;
const IZRAZ = String.raw`(?:${V_LATEXU}|${FAKTOR})(?:${MED}${DEL}|${V_LATEXU}){0,5}`; // omejeno: brez zgornje meje čas z dolžino vnosa podivja
const ZA = String.raw`(?:[\d)\]}π²³¹⁰⁴⁵⁶⁷⁸⁹½⅓¼¾⅔!|]|\\?pi|e)(?:\s|\\[,;:! ])+`;
const ZA_STEVILOM = new RegExp(`${ZA}$`, "u");
// »2·sin 30°«, »\sin² 30 stopinj«: stopinje so del števila (pri »arcsin 0,5 °« pa enota rezultata).
const STOPINJE = String.raw`\s*(?:[°º˚]|\^?\s*\{?\s*\\circ\s*\}?|stopinj\p{L}?|deg(?:rees?)?|Grad|gradi|stupnj\p{L}{0,3}|fok)`;
const KOT_FUNKCIJE = new RegExp(String.raw`(?:^|[^ac])(?:sin|cos|tan|tg|ctg|cot)\s*(?:[²³]|\^\s*\{?\s*\d\s*\}?)?\s*\(?\s*[-−]?\d[\d.,/]*\s*\)?${STOPINJE}$`, "iu");
const kotVFunkciji = (v) => KOT_FUNKCIJE.test(v.slice(-40)); // zapis kota je kratek: daljši presledki ne smejo upočasniti izraza
const NA_STOPINJE = new RegExp(`^${STOPINJE}`, "iu");
// Enoto začne »1/« le za številom (»5 1/min«) ali »/« (»5/min«), sicer enota sama ali v oklepaju (»5 [m]«).
// Izraz nastane šele ob prvi izbiri enote: starejši brskalnik brez pogleda nazaj (Safari pred 16.4) modul vseeno naloži
// in odstrani le ponujene enote.
let staraEnota;
const sestaviEnoto = () => new RegExp(
  String.raw`(?:(?<=${ZA})1\s*/\s*|(?<!(?![πei])\p{L}\s*)/\s*|(?<!(?!π)\p{L}|[/^\\_+\-−=°º˚])(?![°º˚])|(?=[°º˚])|(?=[%‰€^\\]))(?:${IZRAZ}|(?<=\s)[(\[]\s*${IZRAZ}\s*[)\]])(?:\s*[/·*^.])?\s*$`,
  "iu",
);
const KONEC = 80; // enota je kratka: izraz pogleda samo konec vnosa
function zacetekEnote(v) {
  const od = Math.max(0, v.length - KONEC);
  try {
    const i = (staraEnota ||= sestaviEnoto()).exec(v.slice(od))?.index ?? -1;
    return i > 0 || (i === 0 && !od) ? od + i : v.length;
  } catch {
    return v.length;
  }
}
// Navadno število in za njim samo besedilo: vse za številom je stara enota, v kateremkoli jeziku in zapisu
// (»5 ton«, »5 metres per second«, »5 \frac{m}{s}«). null, če je za številom še kaj, kar je lahko račun (»7e+2«, »5!«, »5²«).
const STEVILO = /^\s*[+\-−]?\s*(?:\d[\d\s.,]*\d|\d)(?:\s*\/\s*\d+)?(?:\s*(?:·|\\cdot|\*|×)\s*10\s*\^\s*\{?\s*[+\-−]?\d+\s*\}?)?(?:\s*(?:π|\\pi(?![a-zA-Z])))?/;
const RACUN = /[\d=+\-−!|<>≈±√∛π∞½⅓¼¾⅔⅕⅛⁰¹²³⁴⁵⁶⁷⁸⁹]|(?:^|[^\p{L}])(?:pi|e|x|sin|cos|tan|tg|ctg|cot|log|ln|lg|sqrt|exp|sto|mila|pol|mio|mrd|lakh|crore|sz[áa]z|(?:(?:m|b|tr)il+i?j?[ou]n|(?:mil|bil|tril)li[óo]|mil+i?j?[áa]rd|miliard|hiljad|tiso[čc]|tisu[ćc]|četrtin|tretjin|thousand|tausend|ezer|hundred|hundert)\p{L}*)(?!\p{L})/iu; // tudi »5 milijonov«, »2 in pol«
const EKSPONENT = /\^\s*(?:\{\s*[-−]?\d\s*\}|\(\s*[-−]?\d\s*\)|[-−]?\d)(?!\d)|[⁺⁻]?[¹²³⁴⁵⁶]+(?!\d)|\^\s*\{?\s*(?=\\circ|[°º˚])/gu; // »m^2«, »s⁻¹«, »^\circ«
// Snov za enoto (»5 g CO2«, »5 mol/L H2SO4«): števke v formuli niso račun.
const SNOV = /(\p{L}\S*\s+)(?:[A-Z][a-z]?(?:[2-9]|1\d)?|\((?:[A-Z][a-z]?[2-9]?)+\)[2-9]?)+(?=$|[\s,.])/gu;
function zaNavadnimStevilom(v) {
  let n = STEVILO.exec(v)?.[0];
  if (!n) return null;
  const rep = v.slice(n.length);
  if (/^\s*\//.test(rep)) {
    if (/^\s*1\s*$/.test(n)) return null; // »1/min« je lahko sama enota
    n = n.replace(/\s+1\s*$/, ""); // »5 1/min«
  }
  if (!/[\p{L}%‰°º˚℃℉€$'’′″]/u.test(rep) || /^\s*(?:\)|\^(?!\s*\{?\s*(?:\\circ|[°º˚]))|[⁺⁻⁰¹²³⁴⁵⁶⁷⁸⁹])/u.test(rep)) return null;
  const brez = rep.replace(EKSPONENT, "·").replace(SNOV, "$1").replace(/([kcdmµn]?m)(?:\s+|\*\*)[23]$/u, "$1").replace(/((?:^|[^\p{L}])(?:[kcdmµn]?m|s))[-−]?[1-3](?!\d)/gu, "$1");
  return RACUN.test(brez) ? null : n.trim();
}
const JE_STEVILO = /\d|[½⅓¼¾⅔⅕⅛π∞]|(?:^|[^\p{L}])(?:pi|e)(?!\p{L})/u;

const NAJVEC = 200; // tako dolg vnos ni število z enoto: ostane, kot je
function brezEnote(v, units) {
  if (v.length > NAJVEC) return v;
  const navadno = zaNavadnimStevilom(v);
  if (navadno !== null) return navadno;
  const old = unitAtEnd(v, units);
  const ponujena = old ? v.length - old.length : v.length;
  let konec = Math.min(ponujena, zacetekEnote(v)); // »5 N m« ob ponujeni »m«: vsa enota
  const stopinje = NA_STOPINJE.exec(v.slice(konec, konec + 40))?.[0];
  if (stopinje && kotVFunkciji(v.slice(0, konec) + stopinje)) konec += stopinje.length;
  const rest = konec < v.length ? v.slice(0, konec).replace(/(?:\s|\\[,;:! ]|~|[·⋅*×]|\\cdot|\\times)+$/, "") : v;
  return JE_STEVILO.test(rest) ? rest.trim() : ""; // brez števila (»abc«) ostane samo nova enota
}

// Vpis enote: zamenja staro enoto na koncu (tudi »N s«, »kg m/s«, »30°«); prazna enota jo odstrani; prazno število da
// samo enoto. Števila nikoli ne spremeni.
export function withUnit(value, unit, units = []) {
  const v = brezEnote(String(value ?? "").trimEnd(), units);
  if (!unit) return v;
  return v ? `${v} ${unit}` : unit;
}

// ---------- paket za vaje brez povezave (public/offline.js, mobile/src/lib/offline.ts) ----------
// Paket iz različice pred PR 786 ima pri nalogi z enoto le »unit« (brez hasUnit in units): zastarel paket.
// Isto pravilo ima offline.js (spletna aplikacija ga ne uvozi statično); ta kopija je za aplikacijo za telefon
// (mobile/src/lib/offline.ts), ki ne sme uvoziti brskalniškega modula offline.js.
export const isStalePack = (pack) =>
  Object.values(pack?.tasks || {}).some((list) => Array.isArray(list) && list.some((x) => x?.task && x.task.hasUnit === undefined && !!(x.task.unit || x.answer?.unit)));

// Naloga iz paketa za prikaz: hasUnit ?? !!unit (stari paket); ponudbo enot izračuna odjemalec, kadar je ni;
// prava enota (»unit«) ne gre naprej. check: checkAnswer (iste enote, kot jih sprejme preverjanje, ne ponudi).
/** @param {((answer: any, input: string) => { kind?: string }) | null} [check] */
export function offlineTask(task, answer, check = null) {
  if (!task) return task;
  const { unit, ...rest } = task;
  const right = answer?.unit || unit || null;
  const hasUnit = task.hasUnit ?? !!right;
  if (!hasUnit || Array.isArray(task.units)) return { ...rest, hasUnit };
  const accepts = check && answer
    ? (u) => {
        try {
          return check(answer, `1 ${u}`).kind !== "unit";
        } catch {
          return true; // v dvomu enote ne ponudimo
        }
      }
    : null;
  return { ...rest, hasUnit, units: right ? unitChoices(right, { subject: task.topicId || "", seed: task.text || "", accepts }) : [] };
}

// ---------- preverjanje odgovora pri angleški nalogi (answer.dot, server/practice/naloga-en.js) ----------
// »1,234«, »1,234.5«: vejica loči tisočice; »1.234,5« je enoumno slovensko. Preverjanje (server/practice/check.js) prebere
// vejico vedno kot decimalno, zato mu damo najprej zapis brez ločil tisočic, nato izvirnik: učenec, ki piše »1,234« za
// 1.234, ima tudi prav. Brez pogleda nazaj v izrazu (Safari pred 16.4).
export const brezLocilTisocic = (s) =>
  String(s)
    .replace(/(^|[^\d.,])([1-9]\d{0,2}(?:,\d{3})+)(?![\d,]|\.\d+[.,]\d)/g, (_, pred, n) => pred + n.replace(/,/g, ""))
    .replace(/(^|[^\d.,])([1-9]\d{0,2}(?:\.\d{3})+),(\d+)(?![\d.,])/g, (_, pred, n, d) => `${pred}${n.replace(/\./g, "")}.${d}`);
/**
 * @template {{ kind: string }} R
 * @param {(answer: any, input: any, opts?: any) => R} check checkAnswer
 * @returns {R}
 */
export function preveriOdgovor(check, answer, input, opts) {
  if (!answer?.dot || input == null || !["number", "fraction"].includes(answer.type)) return check(answer, input, opts);
  const en = brezLocilTisocic(input);
  const r = check(answer, en, opts);
  if (en === String(input) || r.kind === "correct" || /,000(?!\d)/.test(input)) return r; // »1,000« je tisoč, ne 1 na tri mesta: napaka za faktor 1000 ni prav
  const dob = check(answer, input, opts);
  return dob.kind === "correct" || (dob.kind === "rounding" && r.kind !== "rounding") ? dob : r;
}
