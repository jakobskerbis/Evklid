// Imenovane trditve v učenčevem koraku, katerih resničnost določa naloga sama: vrednost funkcije in odvoda
// (»f(1) = -1«, »f'(1) = 1«, »f'(x) = 3x^2 - 2«, »f(-x) = -x^3 - x«), diskriminanta enačbe iz naloge (»D = 25 - 24 = 1«),
// člen in vsota zaporedja (»a20 = 67«, »s6 = 189«), dolžina in skalarni produkt vektorjev, razdalja med točkama.
// Napačna trditev → »napačno«. Potrditev le, ko je VSAK račun v koraku preverjen in drugih besed ni (»torej«, »je«).
// j 10. 12. 2026: »Mislil sem 100% preverljivih korakov odgovorov«.
import { casCheck } from "../cas.js";
import { NOTE_TAG } from "../live-check.js";
import { WRONG_RULES, RIGHT_RULES, value } from "../sodba-koraka.js";
import { texToText } from "../../public/scan/solvecore.js";
import { racun } from "./racuni-koraka.js";
import { dvoumenZapis, dvoumnaPotenca, deljenjeDvoumno, dvoumenKoren } from "./naloga.js";
import { TUTOR_NEVTRALNE, oblikaIzraza } from "./sodba-oblika.js";

export const imenovaneOn = () => process.env.EVKLID_IMENOVANE !== "0";

const SUP = { "⁰": "0", "¹": "1", "²": "2", "³": "3", "⁴": "4", "⁵": "5", "⁶": "6", "⁷": "7", "⁸": "8", "⁹": "9" };
function navaden(text) {
  if (/\\(?:sqrt|[dt]?frac)(?!\s*[{[])/.test(String(text || ""))) return "";
  return String(text || "")
    .replace(/\\([a-zA-Z]+)\s+(?=\{)/g, "\\$1")
    .replace(/\\vec\{([a-z])\}/g, "$1")
    .replace(/\$\$([\s\S]+?)\$\$|\$([^$\n]+?)\$/g, (_, a, b) => ` ${texToText(a ?? b)} `)
    .replace(/(?<=[\w)])[⁰¹²³⁴⁵⁶⁷⁸⁹]+/g, (m) => `^${[...m].map((c) => SUP[c]).join("")}`)
    .replace(/[   ]/g, " ")
    .replace(/[−–]/g, "-");
}
const DVOM = /(?<!\p{L})(?:ni|ne|nisem|narobe|napačn\p{L}*|napak\p{L}*|zmot\p{L}*|ampak|vendar|toda|če|ali\s+je|bi|morda|mogoče|recimo|denimo|predpostav\p{L}*|knjig\p{L}*|piše|pravi|učitelj\p{L}*|sošol\p{L}*|približno)(?!\p{L})|≠|!=/iu;
// besede, ob katerih je korak še vedno samo račun (za potrditev); vse druge besede pomenijo neprevereno trditev
const VEZNE = /^(?:torej|zato|potem|nato|tako|in|ter|je|sta|so|dobim\p{L}*|dobiš|imam|sledi|skupaj|kajne|res|da|prav|mislim|oziroma|oz)$/iu;

// ---------------------------------------------------------------------------
// Kontekst naloge

const X = /(?<![a-zA-Z])x(?![a-zA-Z])/g;
const vstavi = (izraz, a) => izraz.replace(X, `(${a})`);
const num = (s) => {
  const v = value(String(s).replace(/−/g, "-"));
  return v === null || !Number.isFinite(v) ? null : v;
};

function funkcije(naloga) {
  const out = {};
  // pred vprašanjem le predpisi in zaprt seznam besed (»kjer je x celo število«, »za x med 1 in 4«, »za nenegativne x«,
  // »(x je število dijakov)« omejijo funkcijo; 36. pregled)
  const zac = naloga.search(/(?<!\p{L})(?:izračunaj|določi|zapiši|poišči|odvajaj|koliko|kolikšn\p{L}*|ali)(?!\p{L})/iu);
  const pred = (zac >= 0 ? naloga.slice(0, zac) : naloga)
    .replace(/(?<![a-zA-Z])[fgh]\s*\(\s*x\s*\)\s*=\s*[^\n;?]+?(?=$|\n|;|\?|,\s|\.\s|\.$|\s(?:in|ter|na|za|pri|v|kjer|če|ko)\s)/g, " ");
  if (!(pred.match(/\p{L}{2,}/gu) || []).every((w) => /^(?:dana|dan[aeiou]?|je|sta|so|funkcij\p{L}*|in|ter|naj|bo|imamo|predpis\p{L}*|realn\p{L}*|polinom\p{L}*|kvadratn\p{L}*|linearn\p{L}*|eksponentn\p{L}*|racionaln\p{L}*|naslednj\p{L}*)$/iu.test(w)) || /\(/.test(pred.replace(/(?<![a-zA-Z])[fgh]\s*\(\s*x\s*\)/g, ""))) return out;
  // odsekoma podana ali omejena funkcija (»2x + 1 za x < 0 in x² za x ≥ 0«, »za x ≥ 0«): brez branja (34. pregled)
  if (/[<>≤≥≠]|(?<!\p{L})(?:sicer|odsek\p{L}*|definiran\p{L}*|definicijsk\p{L}*|območj\p{L}*|interval\p{L}*|pozitiv\p{L}*|negativ\p{L}*|naravn\p{L}*|celoštevil\p{L}*)(?!\p{L})|[{[\]∈→ℕℤℚℝ]|[fgh]\s*:|(?<!\p{L})na\s*\(/u.test(naloga) || dvoumnaPotenca(naloga)) return out;
  for (const m of naloga.matchAll(/(?<![a-zA-Z])([fgh])\s*\(\s*x\s*\)\s*=\s*([^\n;?]+?)(?=$|\n|;|\?|,\s|\.\s|\.$|\s(?:in|ter|na|za|pri|v|ter)\s)/g)) {
    const izraz = m[2].trim();
    // »log(x)« brez osnove je v šoli desetiški, SymPy pa naravni: brez sodbe (32. pregled)
    if (out[m[1]] !== undefined || dvoumenZapis(izraz) || deljenjeDvoumno(izraz) || dvoumenKoren(izraz) || dvoumnaPotenca(izraz) || /(?<![a-z_])(?:log|lg)(?!_)/.test(izraz) ||
      // »1/2x« (½·x ali 1/(2x)) in kotne funkcije (stopinje ali radiani) sta dvoumna (33. pregled)
      /\d\s*\/\s*\d+(?:[.,]\d+)?\s*[a-z(√]/.test(izraz) || /\^\s*\d+\s*\//.test(izraz) || /x\s*\^\s*\(?[^)\s]*x/.test(izraz) || /sin|cos|tan|tg|ctg|cot/.test(izraz) || /(?:√|sqrt)\s*[a-z0-9]+\s*[+\-−]/.test(izraz) || /[a-wyzA-Z]/.test(izraz.replace(/sqrt|sin|cos|tan|ln|log|exp|e\^|pi/g, ""))) out[m[1]] = null;
    else out[m[1]] = izraz;
  }
  return out;
}

// edina kvadratna enačba ali polinom v nalogi: a, b, c
function kvadratna(naloga) {
  const enacbe = [...naloga.matchAll(/([^=\n:.]*x\^2[^=\n.]*)=\s*([^\n,;.?]+)/g)];
  if (enacbe.length !== 1) return null;
  // decimalni koeficient (»0.5x^2«, »1,5x^2«): branje bi izgubilo del števila (32. pregled)
  if (/\d[.,]\d/.test(enacbe[0][0]) || /\d[.,]\d+\s*\*?\s*x/.test(naloga)) return null;
  const [l, d] = [enacbe[0][1], enacbe[0][2]].map((s) => s.replace(/^.*?(?=[-\d(x])/, "").trim());
  if (/[a-wyzA-Z]/.test(`${l} ${d}`.replace(/x/g, "")) || dvoumenZapis(l) || dvoumenZapis(d)) return null;
  const p = (t) => {
    const a = num(vstavi(l, t)), b = num(vstavi(d, t));
    return a === null || b === null ? null : a - b;
  };
  const [p0, p1, pm, p2, p3] = [0, 1, -1, 2, 3].map(p);
  if ([p0, p1, pm, p2, p3].some((v) => v === null)) return null;
  const c = p0, a = (p1 + pm) / 2 - c, b = (p1 - pm) / 2;
  // res kvadratna: p(2) in p(3) se ujemata, a ≠ 0
  if (Math.abs(a) < 1e-12 || Math.abs(4 * a + 2 * b + c - p2) > 1e-9 || Math.abs(9 * a + 3 * b + c - p3) > 1e-9) return null;
  return { a, b, c };
}

const ZAPRTA_NALOGA = /^(?:aritmetičn\p{L}*|geometrijsk\p{L}*|zaporedj\p{L}*|ima|imamo|je|so|sta|dan\p{L}*|in|ter|izračunaj|določi|zapiši|poišči|koliko|kolikšn\p{L}*|člen\p{L}*|vsot\p{L}*|prvih|razlik\p{L}*|količnik\p{L}*|vektor\p{L}*|točk\p{L}*|dolžin\p{L}*|razdalj\p{L}*|med|skalarn\p{L}*|produkt\p{L}*|diskriminant\p{L}*|enačb\p{L}*|reši|kvadratn\p{L}*|polinom\p{L}*|trinom\p{L}*|funkcij\p{L}*|odvod\p{L}*|odvajaj|vrednost|naj|bo|njegov\p{L}*|njen\p{L}*|ki|za|od|do|iz|v|na|s|z|sqrt|vec)$/iu;
function zaporedje(naloga) {
  // isto ime dvakrat (»Zdaj vzemi a1 = 5 in d = 4«, »drugo pa …«): brez branja (42. pregled)
  if ([/(?<![a-zA-Z])a_?\{?1\}?\s*=/g, /(?<![a-zA-Z])d\s*=/g, /(?<![a-zA-Z])q\s*=/g].some((re) => (naloga.match(re) || []).length > 1)) return null;
  const a1 = /(?<![a-zA-Z])a_?\{?1\}?\s*=\s*(-?[\d.,/]+)/.exec(naloga);
  const d = /(?<![a-zA-Z])d\s*=\s*(-?[\d.,/]+)/.exec(naloga);
  // količnik le kot »q« (»Za k = 4 …« je drugo; 36. pregled)
  const q = /(?<![a-zA-Z])q\s*=\s*(-?[\d.,/]+)/.exec(naloga);
  if (!a1) return null;
  const A = num(a1[1].replace(/,$/, ""));
  if (A === null) return null;
  if (/aritmetičn/i.test(naloga) && d && !q) {
    const D = num(d[1].replace(/,$/, ""));
    return D === null ? null : { an: (n) => A + (n - 1) * D, sn: (n) => (n * (2 * A + (n - 1) * D)) / 2 };
  }
  if (/geometrijsk/i.test(naloga) && q && !d) {
    const Q = num(q[1].replace(/,$/, ""));
    return Q === null ? null : { an: (n) => A * Q ** (n - 1), sn: (n) => (Q === 1 ? n * A : (A * (Q ** n - 1)) / (Q - 1)) };
  }
  return null;
}

function vektorji(naloga) {
  const out = {};
  // decimalna vejica v komponentah (»(1,5, 2)«) je dvoumna: brez branja (34. pregled)
  if (/\(\s*[^)]*\d,\d/.test(naloga)) return { vek: out, tocke: {} };
  for (const m of naloga.matchAll(/(?<![a-zA-Z])(?:\\vec\{)?([a-z])\}?\s*=\s*\(\s*(-?[\d.]+(?:\s*,\s*-?[\d.]+){1,2})\s*\)/g)) out[m[1]] = m[1] in out ? null : m[2].split(/\s*,\s*/).map(Number);
  const tocke = {};
  for (const m of naloga.matchAll(/(?<![a-zA-Z])([A-Z])\s*\(\s*(-?[\d.]+(?:\s*,\s*-?[\d.]+){1,2})\s*\)/g)) tocke[m[1]] = m[1] in tocke ? null : m[2].split(/\s*,\s*/).map(Number);
  // ime, podano dvakrat (»Nato vzemi a = (2, 2)«): brez branja (42. pregled)
  for (const o of [out, tocke]) for (const k of Object.keys(o)) if (!o[k]) delete o[k];
  if (Object.keys(out).length + Object.keys(tocke).length < (naloga.match(/(?<![a-zA-Z])(?:\\vec\{)?[a-z]\}?\s*=\s*\(|(?<![a-zA-Z])[A-Z]\s*\(\s*-?\d/g) || []).length) return { vek: {}, tocke: {} };
  return { vek: out, tocke };
}

// ---------------------------------------------------------------------------
// Trditve v koraku

const IMENA = String.raw`[fgh]'{0,2}\(\s*-?x\s*\)|[fgh]'{0,2}\(\s*-?[\d.,/]+\s*\)|D|[as]_?\{?\d+\}?|S_?\{?\d+\}?|\|[a-z]\||\|[A-Z]{2}\||[a-z]\s*[·*]\s*[a-z]|d\s*\(\s*[A-Z]\s*,\s*[A-Z]\s*\)|d`;
const TRDITEV = new RegExp(`^\\s*(${IMENA})\\s*=\\s*(.+)$`);

// resnična vrednost imenovane količine: { st: število } ali { izraz, x } (simbolno, za odvod) ali null
function resnica(ime, ctx) {
  ime = ime.replace(/\s+/g, "");
  let m;
  if ((m = /^([fgh])('{0,2})\((-?[\d.,/]+)\)$/.exec(ime))) {
    const f = ctx.fun[m[1]];
    if (!f) return null;
    const a = num(m[3]);
    if (a === null) return null;
    const v = (t) => num(vstavi(f, t));
    const fa = v(a);
    // funkcija v točki ni definirana (»(x² − 1)/(x − 1)« pri 1): brez sodbe (34. pregled)
    if (fa === null || !Number.isFinite(fa)) return null;
    if (!m[2]) return { st: fa };
    // odvod numerično (sredinska razlika); potrditev le pri »lepih« vrednostih (spodaj)
    const h = 1e-4;
    const d1 = (t) => (v(t + h) - v(t - h)) / (2 * h);
    const st = m[2].length === 1 ? d1(a) : (v(a + h) - 2 * fa + v(a - h)) / (h * h);
    // odvod v točki ne obstaja (»|x|« pri 0, »x|x|« drugi odvod pri 0): enostranska kvocienta se razlikujeta (34. pregled)
    const levo = m[2].length === 1 ? (fa - v(a - h)) / h : (fa - 2 * v(a - h) + v(a - 2 * h)) / (h * h);
    const desno = m[2].length === 1 ? (v(a + h) - fa) / h : (v(a + 2 * h) - 2 * v(a + h) + fa) / (h * h);
    if (![levo, desno].every(Number.isFinite) || Math.abs(levo - desno) > 1e-2 * Math.max(1, Math.abs(st))) return null;
    // potrditev odvoda v točki le s točnim preverjanjem (MAT-16): obe enostranski limiti v SymPy (limit je privzeto desna)
    const F = (t) => vstavi(f, `${a} + ${t}`);
    const F0 = vstavi(f, String(a));
    const tocno = m[2].length === 1 ? [`limit((${F("t")} - (${F0}))/t, t, 0)`, `limit((${F("(-t)")} - (${F0}))/(-t), t, 0)`]
      : [`limit(diff(${F("t")}, t, 2), t, 0)`, `limit(diff(${F("(-t)")}, t, 2), t, 0)`];
    return Number.isFinite(st) ? { st, priblizno: true, tocno } : null;
  }
  if ((m = /^([fgh])('{0,2})\((-?)x\)$/.exec(ime))) {
    const f = ctx.fun[m[1]];
    if (!f) return null;
    if (m[3]) return m[2] ? null : { izraz: vstavi(f, "-x"), x: "x" };
    return { izraz: f, x: "x", odvod: m[2].length };
  }
  if (ime === "D") {
    // enačbo s skupnim faktorjem ali necelimi koeficienti učenec pogosto prej deli ali pomnoži (»Reši 2x² − 10x + 12 = 0«
    // → »x² − 5x + 6 = 0, D = 1«): D take enačbe ni enolična, brez sodbe (32. pregled)
    if (!ctx.kv) return null;
    const { a, b, c } = ctx.kv;
    const g = (u, v) => (v ? g(v, u % v) : Math.abs(u));
    if (![a, b, c].every(Number.isInteger) || g(g(a, b), c) > 1 || a < 0 || ctx.preoblikuje) return null;
    return { st: b ** 2 - 4 * a * c };
  }
  if ((m = /^([asS])_?\{?(\d+)\}?$/.exec(ime))) {
    if (!ctx.zap) return null;
    const n = Number(m[2]);
    if (n < 1 || n > 200) return null;
    return { st: m[1] === "a" ? ctx.zap.an(n) : ctx.zap.sn(n) };
  }
  if ((m = /^\|([a-z])\|$/.exec(ime))) {
    const v = ctx.vek.vek[m[1]];
    return v ? { st: Math.hypot(...v) } : null;
  }
  if ((m = /^([a-z])[·*]([a-z])$/.exec(ime))) {
    const a = ctx.vek.vek[m[1]], b = ctx.vek.vek[m[2]];
    return a && b && a.length === b.length ? { st: a.reduce((s, ai, i) => s + ai * b[i], 0) } : null;
  }
  const razdalja = (P, Q) => (P && Q && P.length === Q.length ? { st: Math.hypot(...P.map((p, i) => p - Q[i])) } : null);
  if ((m = /^\|([A-Z])([A-Z])\|$/.exec(ime)) || (m = /^d\(([A-Z]),([A-Z])\)$/.exec(ime))) return razdalja(ctx.vek.tocke[m[1]], ctx.vek.tocke[m[2]]);
  if (ime === "d") {
    // »d« je razdalja le, ko naloga sprašuje po razdalji med natanko dvema točkama (sicer diferenca zaporedja)
    const t = Object.values(ctx.vek.tocke);
    // razdalja točke od izhodišča, osi, premice; razpolovišče: druga količina (33. pregled)
    // tretja točka v drugem zapisu (»C = (7, 9)«, »T1(…)«, »A'(…)«) ali vprašanje, ki ne imenuje obeh točk (36. pregled)
    const k = Object.keys(ctx.vek.tocke);
    if ((ctx.naloga.match(/(?<![a-zA-Z])[A-Z](?:'|_?\d)?\s*=?\s*\(/g) || []).length !== 2 || k.length !== 2 ||
      !new RegExp(`razdalj\\p{L}*\\s+(?:med\\s+)?(?:točkama\\s+)?(?:${k[0]}\\s+in\\s+${k[1]}|${k[1]}\\s+in\\s+${k[0]})(?!\\p{L})`, "u").test(ctx.naloga)) return null;
    return t.length === 2 && /razdalj/i.test(ctx.naloga) && !/zaporedj|izhodišč|(?<!\p{L})os(?:i|eh)?(?!\p{L})|abscis|ordinat|razpolovišč|središč|premic|ravnin|težišč/iu.test(ctx.naloga) ? razdalja(t[0], t[1]) : null;
  }
  return null;
}

// ---------------------------------------------------------------------------
// Ali trditev odgovarja na vprašanje? Pravilna trditev o drugi količini (»f(1) = 0«, ko naloga sprašuje po f(-1);
// »f'(x) = 2x«, ko inštruktor vpraša »Odvajaj $x^2$«) ni potrditev koraka, napačna pa je lahko ohlapen zapis delnega
// rezultata. Zato sodimo le, ko inštruktorjevo zadnje vprašanje ali (ob splošnem vprašanju) naloga sprašuje prav po njej.

const norm = (s) => navaden(s).replace(/\s+/g, "").replace(/\\prime|’/g, "'").replace(/_\{?(\d+)\}?/g, "$1").replace(/\\left|\\right/g, "");
const indeksRe = (vzorec, n, sicer) => ({ test: (t) => sicer.test(t) || [...String(t).matchAll(vzorec)].some((x) => (x[1] || x[2]) === n) });
function kljuc(ime) {
  const i = ime.replace(/\s+/g, "");
  let m;
  if ((m = /^([fgh])''\(x\)$/.exec(i))) return { re: /drug\p{L}* odvod|''/iu };
  if ((m = /^([fgh])'\(x\)$/.exec(i))) return { re: /odvod|odvajaj/iu, ne: /drug\p{L}* odvod|''|'\(\s*-?[\d.,/]+\s*\)|v\s+točki|pri\s+x\s*=|naklon|tangent/iu };
  if (/^[fgh]\(-x\)$/.test(i)) return { re: /\(-x\)|sod|lih/iu };
  if (/^[fgh]'{0,2}\(-?[\d.,/]+\)$/.test(i)) return { tocno: true };
  if (i === "D") return { re: /diskriminant|(?<![a-zA-Z])D(?![a-zA-Z])/u };
  // indeks iz besedila primerjamo kot število, brez regularnega izraza iz vnosa (CodeQL: regex injection)
  if ((m = /^a(\d+)$/.exec(i.replace(/_\{?|\}/g, "")))) return { re: indeksRe(/(?<![a-zA-Z])a_?\{?(\d+)(?!\d)|(\d+)\.\s*člen/giu, m[1], /splošn\p{L}* člen/iu) };
  if ((m = /^[sS](\d+)$/.exec(i.replace(/_\{?|\}/g, "")))) return { re: indeksRe(/(?<![a-zA-Z])[sS]_?\{?(\d+)(?!\d)/giu, m[1], /vsot/iu) };
  if (/^\|[a-z]\|$/.test(i)) return { re: /dolžin|\|[a-z]\||norm/iu };
  if (/^\|[A-Z]{2}\||^d\(/.test(i) || i === "d") return { re: /razdalj/iu };
  if (/^[a-z][·*][a-z]$/.test(i)) return { re: /skalarn/iu };
  return null;
}
// inštruktorjevo vprašanje brez lastne matematike (»Kaj dobiš?«, »Izračunaj.«): zaprt seznam besed (sodba-oblika.js) brez
// »odvajaj, rezultat, tvoj, razstavi …« (»Odvajaj tvoj rezultat.« sprašuje po drugi funkciji)
const NE_SPLOSNE = /^(?:odvajaj|odvajati|integriraj|integrirati|rezultat|tvoj|tvoja|tvoje|razstavi|razstaviti|razstaviš)$/u;
const besede = (t) => String(t || "").replace(/\$[^$]*\$/g, " § ").match(/[\p{L}§]+/gu) || [];
const METODA = /^(?:kateri|katero|obrazec|formulo|pravilo|uporabiš|uporabi)$/u;
const splosno = (t) => !/[$\d=<>+*/^√∫\\]/.test(t) &&
  besede(t).every((w) => (TUTOR_NEVTRALNE.has(w.toLowerCase()) || METODA.test(w.toLowerCase())) && !NE_SPLOSNE.test(w.toLowerCase()));
// besede, ki smejo biti v vprašanju po imenovani količini (»Koliko je odvod funkcije $f$?«, »Uporabi obrazec za vsoto.«);
// vse druge (»prvega člena«, »dvakrat«, »v točki«, »za četrto potenco«) pomenijo vprašanje po nečem drugem
const POIMENSKE = /^(?:§|odvod\p{L}*|funkcij\p{L}*|diskriminant\p{L}*|člen\p{L}*|vsot\p{L}*|zaporedj\p{L}*|dolžin\p{L}*|razdalj\p{L}*|vektor\p{L}*|skalarn\p{L}*|produkt\p{L}*|vrednost\p{L}*|določi|zapiši|kolikšn\p{L}*|med|točkama|enačbe|uporabi|uporabiš|pravil[oa]|formul[oa]|obrazec|obrazca|za|iz|po|komponent\p{L}*|sestavljen\p{L}*|kvocienta|se|glasi|splošn\p{L}*|izračunamo|izračunaš|vstavi|podatke|aritmetičn\p{L}*|geometrijsk\p{L}*)$/iu;
// besede, ob katerih učenčeva trditev ni nujno o celotni količini iz naloge (delni rezultat, druga funkcija, točka)
const DELNO = /(?<!\p{L})(?:prv\p{L}*|posamezn\p{L}*|notranj\p{L}*|zunanj\p{L}*|potenc\p{L}*|dvakrat|v\s+točk\p{L}*|rezultat\p{L}*|tvoj\p{L}*|ničl\p{L}*|stacionar\p{L}*|tangent\p{L}*|ekstrem\p{L}*|naklon\p{L}*|del|dela|delu|faktoriz\p{L}*|primer\p{L}*|denimo|recimo|nov\p{L}*|drug\p{L}*|tretj\p{L}*|odvod\p{L}*\s+odvod\p{L}*|odvajaj\s+odvod\p{L}*|če|bi|vzemi|namesto|brez|predpostav\p{L}*|kaj\s+pa)(?!\p{L})/iu;
// več vprašanj v nalogi (»Odvajaj … Koliko je f'(2)?«): ključna beseda ne zadošča
const VPRASALNE = /(?<!\p{L})(?:izračunaj|določi|zapiši|reši|odvajaj|poišči|koliko)(?!\p{L})/giu;
// Vprašanje po natanko tej količini (33. pregled): »Izračunaj f(1) in f(2)«, »2·f(1) + 3«, »f(g(1))«, »vsoto členov od a5
// do a10«, »splošni člen«, »razdaljo točke A od izhodišča« niso vprašanje po f(1), a10, s5 ali |AB|. Edini glagol vprašanja,
// za njim zaprt vzorec za vrsto količine.
const ZACETEK = /(?<!\p{L})(?:izračunaj|določi|zapiši|poišči|odvajaj|koliko\s+je|kolikšn\p{L}*\s+(?:je|sta|so)|koliko\s+meri)(?!\p{L})/giu;
const REP_MAT = (r) => !/[,;]/.test(r) && !(r.match(/\p{L}{2,}/gu) || []).some((w) => !/^(?:sqrt|sin|cos|tan|tg|ln|log|exp|pi)$/i.test(w));
export function vprasanjeCisto(besedilo, ime) {
  const n = navaden(besedilo).replace(/\$/g, "");
  if (/(?<!\p{L})(?:ali|še|nato|potem|tudi)(?!\p{L})/iu.test(n)) return false;
  if (/(?<!\p{L})(?:kater\p{L}*|kakšn\p{L}*)(?!\p{L})/iu.test(n)) return false;
  const m = [...n.matchAll(ZACETEK)];
  if (m.length !== 1) return false;
  // glagol začne poved (»Kateri je 5. člen in koliko je …« ni)
  if (/\S/.test(n.slice(0, m[0].index).split(/[.?!:]\s/).at(-1))) return false;
  const q = n.slice(m[0].index + m[0][0].length).trim().replace(/[.?!]+$/, "").trim();
  const glagol = m[0][0].toLowerCase();
  const i = ime.replace(/\s+/g, "").replace(/_\{?(\d+)\}?/g, "$1");
  const imeN = norm(ime);
  if (norm(q) === imeN || /^vrednost\p{L}*\s+/iu.test(q) && norm(q.replace(/^vrednost\p{L}*\s+/iu, "")) === imeN) return true;
  let r;
  if (/^[fgh]'\(x\)$/.test(i)) {
    const f = i[0];
    r = glagol === "odvajaj" ? new RegExp(`^(?:funkcijo\\s+)?${f}(?:\\s*\\(\\s*x\\s*\\))?(?:\\s*=\\s*(.+))?$`, "u").exec(q)
      : new RegExp(`^(?:prvi\\s+)?odvod\\s+(?:funkcije\\s+)?${f}(?:\\s*\\(\\s*x\\s*\\))?(?:\\s*=\\s*(.+))?$`, "u").exec(q);
    return !!r && (!r[1] || REP_MAT(r[1]));
  }
  if (i === "D") {
    r = /^diskriminant\p{L}*(?:\s+(?:kvadratn\p{L}*\s+)?(?:enačb\p{L}*|funkcij\p{L}*|polinom\p{L}*|trinom\p{L}*))?(?:\s+(.+))?$/iu.exec(q);
    return !!r && (!r[1] || REP_MAT(r[1]));
  }
  let a;
  if ((a = /^a(\d+)$/.exec(i))) return (r = /^(\d+)\.\s*člen(?:\s+zaporedja)?$/iu.exec(q)) ? r[1] === a[1] : false;
  if ((a = /^[sS](\d+)$/.exec(i))) return (r = /^vsot\p{L}*\s+(?:prvih\s+)?(\d+)\s+členov(?:\s+(?:tega\s+)?zaporedja)?$/iu.exec(q)) ? r[1] === a[1] : false;
  if (/^\|[a-z]\|$/.test(i)) return new RegExp(`^dolžin\\p{L}*\\s+vektorja\\s+${i[1]}$`, "iu").test(q);
  if (/^\|[A-Z]{2}\|$|^d\(/.test(i) || i === "d") {
    r = /^razdalj\p{L}*\s+(?:med\s+)?(?:točkama\s+)?([A-Z])\s+in\s+([A-Z])$/u.exec(q) || /^razdalj\p{L}*\s+([A-Z])([A-Z])$/u.exec(q);
    if (!r) return false;
    const p = (/^\|([A-Z])([A-Z])\|$/.exec(i) || /^d\(([A-Z]),([A-Z])\)$/.exec(i))?.slice(1);
    return !p || new Set([r[1], r[2]]).size === 2 && p.every((t) => t === r[1] || t === r[2]);
  }
  if (/^[a-z][·*][a-z]$/.test(i)) return new RegExp(`^skalarn\\p{L}*\\s+produkt\\p{L}*\\s+(?:vektorjev\\s+)?(?:${i[0]}\\s+in\\s+${i[2]}|${i[2]}\\s+in\\s+${i[0]})$`, "iu").test(q);
  return false;
}
// { zavrni, potrdi }: zavrni = napačna trditev je napaka (količina iz naloge, inštruktor ne sprašuje po drugem izrazu);
// potrdi = pravilna trditev je odgovor na vprašanje (strožje: zaprt seznam besed v inštruktorjevem vprašanju)
export function ustreza(ime, tutor0, naloga) {
  // »\(…\)«, »\[…\]« sta TeX kot »$…$« (39. pregled)
  let tutor = String(tutor0 || "").replace(/\\\(([\s\S]+?)\\\)|\\\[([\s\S]+?)\\\]/g, (_, a, b) => `$${a ?? b}$`);
  // enačba ali predpis brez »$« (»enačbe x^2 − 2x − 3 = 0«, »vzemi f(x) = 2x + 1«), ki ga ni v nalogi: drug izraz
  const plosko = (u) => String(u).replace(/\$/g, "").replace(/[−–]/g, "-").replace(/\s+/g, "").toLowerCase();
  const zunajDrug = (String(tutor).replace(/\$[^$]*\$/g, " ").match(/(?:[fgh]'?\s*\(\s*x\s*\)|[0-9x(])[0-9x()^+\-−–*/=.,'²³√ ]*/g) || [])
    .map((u) => u.trim().replace(/[.,]+$/, "")).some((u) => /=|\^|\dx|[²³]/.test(u) && !plosko(naloga).includes(plosko(u))) ||
    // drug podatek (»Kaj pa, ko je d = 3?«)
    [...String(tutor).replace(/\$[^$]*\$/g, " ").matchAll(/(?<![\p{L}\d])[a-zA-Z]\w?\s*=\s*[-−]?\d+(?:[.,]\d+)?/gu)].some((m) => !plosko(naloga).includes(plosko(m[0])));
  // podatek v TeX (»$d = 3$«, »$a_1 = 5$«) ali število, ki ga ni v nalogi niti v imenu (»razlika 4«, »(5, 12)«; 40. pregled)
  const plosko2 = (u) => plosko(u).replace(/[_{}\\]/g, "");
  const stevilaN = new Set([...`${naloga} ${ime}`.matchAll(/\d+(?:[.,]\d+)?/g)].map((m) => m[0].replace(",", ".")));
  const drugPodatek = [...String(tutor).replace(/\$/g, " ").matchAll(/(?<![\p{L}\d])[a-zA-Z](?:_?\{?\w{0,2}\}?)?\s*=\s*[-−]?\d+(?:[.,]\d+)?/gu)].some((m) => !/^x\s*=/.test(m[0]) && !plosko2(naloga).includes(plosko2(m[0]))) ||
    [...String(tutor).matchAll(/\d+(?:[.,]\d+)?/g)].some((m) => !stevilaN.has(m[0].replace(",", ".")));
  if (zunajDrug || drugPodatek) tutor = `${tutor} $§=x§$`;
  const k = kljuc(ime);
  if (!k) return { zavrni: false, potrdi: false };
  const imeN = norm(ime);
  const vsebuje = (t) => norm(t).includes(imeN);
  const ujema = (t, strogo) => vsebuje(t) || (!k.tocno && !strogo && k.re.test(navaden(t)) && !(k.ne && k.ne.test(navaden(t))));
  // drug izraz v inštruktorjevem vprašanju (»Odvajaj $x^2$«); obrazci z »=« (»$a_n = a_1 q^{n-1}$«, »$x = -1$«), imena
  // (»$D$«, »$a_n$«, »$\ln$«) in ta količina sama niso drug izraz
  // enačba z neznanko, ki je ni v nalogi (»diskriminanta enačbe $x^2 - 2x - 3 = 0$«), je drug izraz (33. pregled)
  const nalN = norm(naloga);
  const druga = [...String(tutor || "").matchAll(/\$([^$]+)\$/g)].some((m) => !norm(`$${m[1]}$`).includes(imeN) &&
    (!/=/.test(m[1]) || (/(?<![a-zA-Z\\])x(?![a-zA-Z])/.test(m[1]) && !/^\s*x\s*=[^x]*$/.test(m[1]) && !nalN.includes(norm(`$${m[1]}$`)))) &&
    !/^\\?[a-zA-Z]+(?:_\{?[a-z0-9]+\}?)?$/.test(m[1].trim()));
  // zavrnitev le ob praznem ali zaprtem vprašanju (»Koliko je $a_6$?«, »Izračunaj diskriminanto.«): opisno spremenjena naloga
  // (»Naj bo razlika za dve večja«, »Poskusiva s preprostejšo funkcijo: x na tretjo«) ni ujeta z besedami (40. pregled)
  const tutorZ = String(tutor || "").replace(/\$[^$]*\$/g, " § ").replace(/[a-zA-Z]_?\{?\d+\}?|[fgh]'*\s*\([^)]*\)|\|[^|]*\||(?<![\p{L}])[A-Z](?![\p{L}])|(?<![\p{L}])[a-z](?![\p{L}(])/gu, " § ");
  const zaprt = !/[\d=<>+*/^√∫\\]/.test(tutorZ) && besede(tutorZ).every((w) => TUTOR_NEVTRALNE.has(w.toLowerCase()) || POIMENSKE.test(w) || METODA.test(w.toLowerCase()));
  const zavrni = !druga && (!String(tutor || "").trim() || zaprt) && !DELNO.test(String(tutor || "").replace(/\$[^$]*\$/g, " "));
  if (tutor && !splosno(tutor)) {
    // inštruktor sprašuje po nečem drugem (»Odvajaj $x^2$«): le, če imenuje prav to količino, nič drugega in brez drugih besed
    const ostanek = String(tutor).replace(/\$[^$]*\$/g, " § ").replace(/[.!?,:;()]/g, " ");
    const cisto = !/[\d=<>+*/^√∫]/.test(ostanek) &&
      besede(ostanek).every((w) => (TUTOR_NEVTRALNE.has(w.toLowerCase()) && !/^(?:rezultat|tvoj|tvoja|tvoje)$/iu.test(w)) || POIMENSKE.test(w));
    const glagol = (navaden(tutor).match(ZACETEK) || []).length > 0;
    const objekti = (String(tutor).match(/\$[^$]+\$/g) || []).length;
    // tudi tu zavrnitev le ob čistem vprašanju naloge (»Izračunaj a5 zaporedja z razliko 7.« + »Koliko je $a_5$?«; 44. pregled)
    return { zavrni: zavrni && (!ujema(naloga, true) || vprasanjeCisto(naloga, ime)), potrdi: cisto && ujema(tutor) && !druga && (glagol ? vprasanjeCisto(tutor, ime) : objekti <= 1 && !/(?<!\p{L})(?:in|ter)(?!\p{L})|,/u.test(String(tutor))) };
  }
  const vec = (navaden(naloga).match(VPRASALNE) || []).length > 1;
  // tudi zavrnitev le ob čistem vprašanju naloge (»Izračunaj a5 zaporedja z razliko 7.«, »Koliko je f(-3), če …«; 43. pregled)
  return { zavrni: zavrni && vprasanjeCisto(naloga, ime), potrdi: !vec && ujema(naloga, vec) && vprasanjeCisto(naloga, ime) };
}

const fmt = (v) => String(Number(v.toPrecision(6))).replace(".", ",");
// del verige proti resnični vrednosti: true (enak), false (različen), null (ne vem)
function primerjajStevilo(del, st, priblizno) {
  const r = racun(del);
  if (!r || r.u) return null;
  if (deljenjeDvoumno(del)) return null;
  const gol = /^-?\d+(?:[.,](\d+))?$/.exec(r.s.replace(/\s+/g, ""));
  const dec = gol?.[1]?.length ?? 0;
  // velika cela števila: relativna toleranca bi dopustila ±1 (»2^30 = 1073741824« za s30; 36. pregled)
  if (Math.abs(st) >= 1e12) return null;
  let tol = Math.min(1e-9 * Math.max(1, Math.abs(st)), gol && !dec ? 0.25 : Infinity);
  // potrditev: pravilna zaokrožitev (»1,4« za √2, ne »1,5«); napaka: dlje od enote zadnjega mesta (32. pregled)
  const tol0 = tol;
  let tolP = tol;
  if (gol && dec) tolP = Math.max(tol, 0.5 * 10 ** -dec * (1 + 1e-9) + 1e-12);
  if (gol && dec) tol = Math.max(tol, 1.01 * 10 ** -dec);
  else if (gol && Math.abs(st - Math.round(st)) > 1e-6) tol = Math.max(tol, 0.51);
  if (r.dec) tol = Math.max(tol, 0.005 * Math.abs(st));
  if (priblizno) tol = Math.max(tol, 1e-5 * Math.max(1, Math.abs(st)));
  // zaokrožitev, ki ne ohrani dveh veljavnih cifer (»0,00« za 0,001), ali zaokrožen končen decimalni zapis (»1,56« za 1,5625):
  // potrditev le točne vrednosti (36. pregled)
  if (gol && dec && (Math.abs(st) < 10 ** (1 - dec) || Math.abs(st * 1e6 - Math.round(st * 1e6)) < 1e-6)) tolP = tol0;
  const enak = r.vrednosti.some((v) => Math.abs(v - st) <= Math.max(tolP, !gol && r.dec ? 0.005 * Math.abs(st) : 0, priblizno ? 1e-5 * Math.max(1, Math.abs(st)) : 0));
  const razlicen = r.vrednosti.every((v) => Math.abs(v - st) > Math.max(tol, priblizno ? 1e-3 * Math.max(1, Math.abs(st)) : 0));
  return enak ? true : razlicen ? false : null;
}

/**
 * Sodba imenovanih trditev v koraku: { verdict } ali null. naloga: besedilo naloge (kontekst).
 */
export async function imenovane(text, { naloga = "", tutor = "", rok = Date.now() + 1500, cas = casCheck } = {}) {
  const t = navaden(text).replace(/(\d)\.(?=\s)/g, "$1;");
  const n = navaden(naloga);
  if (!t.trim() || !n.trim() || t.length > 1000 || DVOM.test(t)) return null;
  // učenec ali inštruktor preoblikuje enačbo (deli, pomnoži, druga enačba v koraku): D se nanaša na novo enačbo
  const preoblikuje = /(?<!\p{L})(?:del\p{L}*|pomnož\p{L}*|množ\p{L}*|okrajš\p{L}*|krajš\p{L}*)(?!\p{L})/iu.test(`${t} ${navaden(tutor)}`) || /x\^?2[^=\n]*=\s*-?\d/.test(t.replace(/D\s*=.*$/s, ""));
  // naloga mora biti iz zaprtega seznama besed (»Vsakemu členu prištejemo 5.«, »Vektor a pomnožimo s 2.«: brez branja; 43. pregled)
  const zaprta = (n.replace(/(?<![a-zA-Z])[fgh]\s*\(\s*x\s*\)\s*=[^\n;?]*/g, " ").match(/\p{L}{2,}/gu) || []).every((w) => ZAPRTA_NALOGA.test(w));
  const ctx = { naloga: n, fun: funkcije(n), kv: zaprta ? kvadratna(n) : null, zap: zaprta ? zaporedje(n) : null, vek: zaprta ? vektorji(n) : { vek: {}, tocke: {} }, preoblikuje };
  const odseki = t.split(/\n|;|,\s+|\s+(?:in|torej|zato|nato|oziroma)\s+/u).map((s) => s.trim()).filter(Boolean);
  let preverjenih = 0;
  let numericno = false;
  let vseCisto = true;
  const potrjeno = [];
  for (const odsek of odseki) {
    const m = TRDITEV.exec(odsek.replace(/[.!?]+$/, ""));
    const u = m ? ustreza(m[1], tutor, naloga) : null;
    const res = u && (u.zavrni || u.potrdi) ? resnica(m[1], ctx) : null;
    if (!res) {
      // drug odsek: čist številski račun (vsi pari enaki) ali vezna beseda; sicer potrditve ni
      const besede = odsek.match(/\p{L}{2,}/gu) || [];
      const racunCist = /=/.test(odsek) && odsek.split(/\s*=\s*/).every((d) => racun(d)) && odsek.split(/\s*=\s*/).every((d, i, a) => i === 0 || primerjajStevilo(d, racun(a[0]).vrednosti[0]) === true);
      if (!(racunCist || besede.every((b) => VEZNE.test(b)) && !/\d/.test(odsek))) vseCisto = false;
      // račun potrdi koda numerično (»1/3 = 0,33«): potrditev ni simbolna (MAT-17)
      if (racunCist) numericno = true;
      continue;
    }
    const deli = m[2].split(/\s*=\s*/).map((d) => d.trim()).filter(Boolean);
    if (res.st !== undefined) {
      if (res.st === null || !Number.isFinite(res.st)) return null;
      const izidi = deli.map((d) => primerjajStevilo(d, res.st, res.priblizno));
      // napaka: končni del verige je napačen (vmesni napačni deli: račun ali zapis ostane orodju za račune)
      // potrditev le končne oblike (»f(2) = 8 - 4 + 1«, »|a| = √25«, »a5 = 2 · 3^4« niso; 38. pregled)
      const zadnji = deli.at(-1).replace(/\s+/g, "");
      const zapis = zadnji.replace(/,/g, ".").replace(/√(\d+)/g, "sqrt($1)").replace(/π/g, "pi");
      if (izidi.at(-1) === false && u.zavrni) {
        if (!res.priblizno) return napaka(`the student's »${m[1].trim()} = ${deli.at(-1)}« is wrong: ${m[1].trim()} = ${fmt(res.st)}`);
        // odvod v točki (MAT-16): zavrnitev le, ko SymPy obe enostranski limiti točno izračuna enako (odvod obstaja) in različno od zapisa;
        // vrednost v ugotovitvi je SymPy-jeva, ne končna razlika
        const qs = [];
        for (const izraz of res.tocno || []) qs.push(await cas("value", [izraz, zapis], { rok }));
        const pravo = qs[0]?.why;
        // (»numeric« pri ok: false pomeni le primerjavo s toleranco zapisa; limita sama je točna)
        if (qs.length === 2 && qs.every((q) => q?.ok === false && q.why === pravo) && /^pravilno je /.test(pravo || "") && !/oo|nan|Limit|AccumBounds|\bI\b/.test(pravo))
          return napaka(`the student's »${m[1].trim()} = ${deli.at(-1)}« is wrong: ${m[1].trim()} ${pravo.replace(/^pravilno je /, "= ").replace(/^= (\S+) ≈ \1$/, "= $1")}`);
        vseCisto = false;
        continue;
      }
      const koren = /^-?\d*√(\d+)$/.exec(zadnji);
      const kvFaktor = (n) => { for (let q = 2; q * q <= n; q++) if (n % (q * q) === 0) return true; return false; };
      const gcd = (p, q) => (q ? gcd(q, p % q) : Math.abs(p));
      const ulomek = /^-?(\d+)\/(\d+)$/.exec(zadnji);
      const koncna = /^-?\d+(?:[.,]\d+)?$|^-?\d*π(?:\/\d+)?$/.test(zadnji) || (ulomek && +ulomek[2] > 1 && gcd(+ulomek[1], +ulomek[2]) === 1) ||
        (koren && +koren[1] > 1 && !kvFaktor(+koren[1]));
      // približna vrednost (odvod v točki) se potrdi le, ko jo SymPy točno izračuna in je enaka zapisani (MAT-16)
      const tocnoOk = async () => {
        if (!res.priblizno) return true;
        // le en zapis (»f'(2) = 12«): veriga »12,00001 = 12« bi šla skozi sredinsko toleranco
        if (!res.tocno || deli.length !== 1) return false;
        for (const izraz of res.tocno) {
          const q = await cas("value", [izraz, zapis], { rok });
          if (!(q?.ok === true && q.how === "symbolic")) return false;
        }
        return true;
      };
      if (u.potrdi && koncna && izidi.every((x) => x === true) && !(res.priblizno && Math.abs(res.st - Math.round(res.st * 1000) / 1000) > 1e-6) && (await tocnoOk())) {
        preverjenih++;
        // vrednost iz računa v kodi (ne SymPy): sodba je numerična (MAT-17)
        if (!res.priblizno) numericno = true;
        potrjeno.push(`${m[1].trim()} = ${deli.at(-1)}`);
      } else vseCisto = false;
      continue;
    }
    // simbolno: f'(x) = izraz [= izraz …] [= 0 kot enačba]
    let simb = deli.filter((d) => /x/.test(d));
    if (deli.length > simb.length) {
      // »f'(x) = 6x^2 - 12x = 0« je enačba, ne trditev o odvodu: konec »= 0« se ne preverja
      if (!(deli.at(-1) === "0" && deli.length - simb.length === 1)) {
        vseCisto = false;
        continue;
      }
      // enačba »… = 0« ni odgovor na »Odvajaj«: napačen odvod je napaka, pravilen pa ni potrjen korak
      vseCisto = false;
    }
    // dve črki skupaj (»xe^x«, »ab«): produkt ali ime? brez sodbe
    if (!simb.length || simb.some((d) => dvoumenZapis(d) || /[a-zA-Z]{2}/.test(d.replace(/sqrt|sin|cos|tan|ln|log|exp|pi/g, "§")) || /[a-wyzA-Z]/.test(d.replace(/sqrt|sin|cos|tan|ln|log|exp|e\^|pi/g, "")))) {
      vseCisto = false;
      continue;
    }
    let vsiPravilni = true;
    for (const d of simb) {
      const z = d.replace(/(\d),(\d)/g, "$1.$2").replace(/·/g, "*").replace(/√\s*\(/g, "sqrt(");
      const r = res.odvod ? await cas("diff", [res.izraz, "x", z, String(res.odvod)], { rok }) : await cas("equal", [res.izraz, z], { rok });
      if (r?.ok === false && d === simb.at(-1) && u.zavrni) return napaka(`the student's »${m[1].trim()} = ${d}« is wrong${r.why ? `: ${r.why}` : ""}`, r.how);
      if (!(r?.ok === true && r.how === "symbolic")) vsiPravilni = false;
    }
    // potrditev le v končni obliki (»2x + 5 - 5«, »3/(3x)« sta pravilna, a nedokončana)
    // »sqrt(4)«, »\sqrt{4}«, »+ (-2)«, »3(x^2)«, »(3x^2 - 2)«, »4,0«, »04«: ni končna oblika (40. pregled)
    const konec = simb.at(-1);
    const nedokoncano = /sqrt|\\|\$|[+\-−·*×]\s*\(\s*[-−]|\d\s*\(\s*[a-z]\s*\^|^\s*\(.*\)\s*$|[.,]\d*0(?!\d)|(?<![\d.,])0\d/.test(konec);
    if (u.potrdi && vsiPravilni && !nedokoncano && oblikaIzraza(konec.replace(/(\d),(\d)/g, "$1.$2"))) {
      preverjenih++;
      potrjeno.push(`${m[1].trim()} = ${simb.at(-1)}`);
    } else vseCisto = false;
  }
  if (!preverjenih || !vseCisto) return null;
  const finding = `the student's statements ${potrjeno.map((p) => `»${p}«`).join(", ")} are correct`;
  return {
    verdict: { wrong: false, finding, fact: null, how: numericno ? "numeric" : "symbolic", status: "pravilno", vir: "sympy", izvor: "imenovane",
      note: `<${NOTE_TAG}>\n${numericno ? "A numeric check" : "An exact check (computer algebra)"} confirmed every calculation in the student's last message: ${finding}. Whether this is what you asked for was not checked.\n${RIGHT_RULES}\n</${NOTE_TAG}>` },
  };
}

function napaka(finding, how = "numeric") {
  return {
    verdict: { wrong: true, finding, fact: null, how, status: "napaka", vir: "sympy", izvor: "imenovane",
      note: `<${NOTE_TAG}>\n${how === "symbolic" ? "An exact check (computer algebra)" : "A numeric check"} found an error in the student's last message: ${finding}.\n${WRONG_RULES}\n</${NOTE_TAG}>` },
  };
}
