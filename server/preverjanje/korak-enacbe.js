// Prehodi med enačbami (neenačbami) v istem učenčevem koraku: »x + 1 = 5, torej x = 6«, »k³ = 27, k = 9«,
// »3x² − 6x = 0, x = 2« (izgubljena rešitev). Vsak zaporedni par v isti neznanki preveri SymPy (op »korak«, PV-06):
// napaka → »napačno«, izguba → »nepopolno«; ekvivalenca ali posledica → brez sodbe (prvi zapis ni preverjen proti
// nalogi, zato koda tu nikoli ne potrdi). j 10. 12. 2026: »Mislil sem 100% preverljivih korakov odgovorov«.
import { casCheck } from "../cas.js";
import { NOTE_TAG } from "../live-check.js";
import { WRONG_RULES, PARTIAL_RULES, value } from "../sodba-koraka.js";
import { texToText } from "../../public/scan/solvecore.js";
import { dvoumenZapis, dvoumnaPotenca, deljenjeDvoumno, dvoumenKoren } from "./naloga.js";
import { relacijaNaloge } from "./resitev-naloge.js";
import { TUTOR_NEVTRALNE, zaprtTutor } from "./sodba-oblika.js";

export const korakEnacbeOn = () => process.env.EVKLID_KORAK_ENACBE !== "0";

const SUP = { "⁰": "0", "¹": "1", "²": "2", "³": "3", "⁴": "4", "⁵": "5", "⁶": "6", "⁷": "7", "⁸": "8", "⁹": "9" };
const DVOM = /(?<!\p{L})(?:ni|ne|nisem|narobe|napačn\p{L}*|napak\p{L}*|zmot\p{L}*|ampak|vendar|toda|če|bi|morda|mogoče|recimo|denimo|predpostav\p{L}*|knjig\p{L}*|piše|pravi|učitelj\p{L}*|sošol\p{L}*|preizkus\p{L}*|preveri\p{L}*|kandidat\p{L}*|primer\p{L}*|pogoj\p{L}*|odpade|ustreza|velja)(?!\p{L})|≠|!=|\?/iu;
// pogoj ali omejitev v nalogi: izguba rešitve je lahko namerna (»na intervalu«, »x > 0«, »naravna števila«)
// besedilna naloga: negativna ali druga rešitev je lahko nesmiselna (obrestna mera, dolžina, količnik zaporedja …)
const BESEDILNA = /€|%|(?<!\p{L})(?:mm|cm|dm|m|km|kg|g|l|s|h|let\p{L}*|leto)(?!\p{L})|obrest|hitrost|cen[aei]|dijak|bakterij|kapital|vlog|dolžin|ploščin|prostornin|stranic|zaporedj|kot(?!\p{L})/iu;
const POGOJ_NALOGE = /interval|območ|naravn|cel\p{L}* števil|pozitivn|negativn|\[|[<>≤≥]|∈|kvadrant|stopin|°|[ℕℤℚℝ]|večj\p{L}*\s+od|manjš\p{L}*\s+od|(?<!\p{L})je\s+(?:čas|število|dolžina|starost|cena|stranica|masa|hitrost|polmer)|otrok|učenc|dijak|sekund|minut|zanima|smiseln/iu;
// »v N«, »na R+«, »v Z+« (velike črke, brez i)
const MNOZICA_NALOGE = /(?<![A-Za-z])(?:v|na)\s*[NZQR](?:\+|_?0)?(?![a-zA-Z])/;
const VEZNIKI = /^(?:torej|zato|potem|nato|sledi|dobim\p{L}*|dobiš|in|ter|oziroma|oz\.?|tako|je|pa|→|⇒|=>)\s+/iu;

function navaden(text) {
  if (/\\(?:sqrt|[dt]?frac)(?!\s*[{[])/.test(String(text || ""))) return "";
  return String(text || "")
    .replace(/\\([a-zA-Z]+)\s+(?=\{)/g, "\\$1")
    .replace(/\$\$([\s\S]+?)\$\$|\$([^$\n]+?)\$/g, (_, a, b) => ` ${texToText(a ?? b)} `)
    .replace(/(?<=[\w)])[⁰¹²³⁴⁵⁶⁷⁸⁹]+/g, (m) => `^${[...m].map((c) => SUP[c]).join("")}`)
    .replace(/[   ]/g, " ");
}

// Zapis relacije za SymPy ali null: ena neznanka, brez besed (razen imen funkcij), brez dvoumnega zapisa.
const FUNKCIJE = /(?:sqrt|sin|cos|tan|tg|ctg|cot|ln|log(?:_\d+)?|exp)/g;
function relacija(del) {
  // alineja na začetku vrstice (»- x = 2«) ni minus
  // tisočice s presledkom (»2 500«): SymPy bi bral produkt
  let s = del.replace(/^\s*[-−–•*]\s+(?=\S)/, "").trim().replace(/(\d)\s(?=\d{3}(?!\d))/g, "$1");
  for (let i = 0; i < 3 && VEZNIKI.test(s); i++) s = s.replace(VEZNIKI, "").trim();
  s = s.replace(/[.!]+$/, "").trim();
  // »log« brez osnove je v šoli desetiški, SymPy pa ga bere kot naravnega: brez sodbe
  if (!s || !/[=<>≤≥]/.test(s) || dvoumenZapis(s) || /(?<![a-z])(?:log|lg)(?!_)/.test(s)) return null;
  // oznaka operacije na desni (»2x + 3 = 9 / -3«, »\qquad / :2«) ni del enačbe
  if (/\s\/\s*[-+−*:·×]?\s*[\w(]*\s*$|\|\s*[-+−*:·×]/.test(s) || /\/\s*\//.test(s) || /\/\s*[-−–+]/.test(s)) return null;
  // zapis operacije v oklepaju ali za zvezdico (»= 7 (−3)«, »= 2 (+5)«, »= 7 *(-1)«, »= 7 · 2«) in dvoumno deljenje
  // (»1/2x«, »x/2π«): brez sodbe (36. pregled)
  if (/\(\s*[-+−:·*×/]\s*[\d.,]+\s*\)\s*$|[*·×:]\s*\(\s*[-+−]?[\d.,]+\s*\)\s*$|=\s*[-−]?[\d.,]+\s+[·*×:]\s*[\d.,]+\s*$|\s\(\s*[-+−]\s*\d/.test(s) || deljenjeDvoumno(s)) return null;
  // veriga »f'(x) = 3x² − 6x = 0« ali »D = b² − 4ac = 1«: ime na začetku odpade, ostane zadnji par
  const deli = s.split(/=/);
  let ime = "";
  if (deli.length > 2) {
    if (/[<>≤≥]/.test(s)) return null;
    const imenovan = /^\s*[A-Za-z]\w*'*\s*(?:\(\s*[a-z]\s*\))?\s*$/.test(deli[0]);
    if (imenovan) ime = deli[0].replace(/\s+/g, "");
    const ostali = imenovan ? deli.slice(1) : deli;
    if (ostali.length < 2) return null;
    s = `${ostali[0].trim()} = ${ostali.at(-1).trim()}`;
  }
  const brez = s.replace(FUNKCIJE, "");
  if (!/^[\da-zA-Z\s+\-−–*/^().,·×√π<>≤≥=]+$/.test(brez)) return null;
  // samo ena črka (neznanka), ki ni predlog; »f(x)«, »x1«, »f'« in imena z več črkami niso del koraka
  const crke = new Set(brez.match(/[a-zA-Z]/g) || []);
  if (crke.size !== 1 || /[a-zA-Z]\s*\(|[a-zA-Z]\d|'/.test(brez)) return null;
  const x = [...crke][0];
  // decimalna vejica → pika; vejica med števili brez presledka je decimalna, z presledkom je seznam (brez sodbe)
  if (/\d,\s+\d/.test(s)) return null;
  const z = s.replace(/(\d),(\d)/g, "$1.$2").replace(/[−–]/g, "-").replace(/[·×]/g, "*").replace(/≤/g, "<=").replace(/≥/g, ">=").replace(/√\s*(\d+(?:\.\d+)?|[a-zA-Z])/g, "sqrt($1)").replace(/π/g, "pi");
  if (/√/.test(z)) return null;
  // preprosta oblika »x = 3«, »x > -2«, »3 < x«: neznanka na eni strani, število na drugi (seznam ali rešitev)
  const [l, op, d] = z.split(/(<=|>=|=|<|>)/).map((u) => u?.trim());
  const sama = (u) => u === x;
  const stevilo = (u) => !!u && !new RegExp(`(?<![a-z])${x}(?![a-z])`).test(u);
  // dvojna neenačba s števili (»-1 < x < 0«) je tudi rešena oblika (40. pregled)
  const tri = z.split(/(<=|>=|<|>)/).map((u) => u?.trim());
  const dvojna = tri.length === 5 && !/=(?!<|>)/.test(z.replace(/<=|>=/g, "")) && stevilo(tri[0]) && sama(tri[2]) && stevilo(tri[4]);
  const prosta = dvojna || (z.split(/<=|>=|=|<|>/).length === 2 && ((sama(l) && stevilo(d)) || (sama(d) && stevilo(l))));
  // zapis operacije kot nedokončan račun na desni (»2x + 3 = 7 − 3«): brez sodbe (37. pregled)
  if (!prosta && /^[-−]?[\d.,]+\s+[-−+]\s*[\d.,]+$/.test(String(d))) return null;
  return { s: s.trim(), z, x, prosta, dvojna, enacba: op === "=", ime };
}

/**
 * Napačen prehod med zapisoma v istem koraku: sodba ali null. naloga: besedilo naloge (pogoj prepreči »izgubo«).
 */
export async function korakEnacbe(text, { naloga = "", tutor = "", rok = Date.now() + 1500, cas = casCheck } = {}) {
  const t = navaden(text).replace(/(\d)\.(?=\s)/g, "$1;");
  // sporočilo z nalogo (»Reši 2x = 6 in 3x = 12«): zapisi so lahko ločene naloge, ne izpeljava
  // »x = 2, 3«, »x = 3 in -3« (več vrednosti za enim »=«), »x = 2 x = 3«, »x = 2 / x = 3«, tisočice s piko (»1.200«),
  // »2^2x«: brez sodbe (35. pregled)
  // »x = 3 in –3«, »x = 3 in (−3)«, »x = 3 in minus 3«, »x = +-3« (42. pregled)
  if (/(?<![\p{L}\d])[a-z]\s*=\s*[-−–]?\s*\(?\s*\d+(?:[.,]\d+)?\s*\)?\s*(?:[,;]\s*|\s+(?:in|ter|ali|oz\.?|oziroma|pa)\s+)(?:tudi\s+|še\s+)?(?:\\\(\s*)?\(?\s*(?:[-−–]|minus|plus)?\s*\(?\s*\d|\+\s*\/?\s*[-−–]|[-−–]\s*\/?\s*\+|\d\s+[a-z]\s*=|\s[/|]\s*[a-z]\s*=|\d\.\d{3}(?!\d)/u.test(t) || dvoumnaPotenca(t) || dvoumnaPotenca(naloga) || dvoumenKoren(t) || dvoumenKoren(naloga)) return null;
  // naloga ali tutor zahteva zaokrožitev (»zaokroži na celo število«): zaokrožen rezultat ni napačen prehod (MAT-15)
  // (tudi v živih jezikih vmesnika: en, de, hr, it, hu)
  if (/zaokro|približ|≈|cel\p{L}*\s+števil|decimal|mest|enic|desetic|stotic|desetink|stotink|tisočink|round|nearest|approx|rund|ganze?\s*zahl|zaokruž|arrotond|approssim|kerek/iu.test(`${naloga} ${tutor}`)) return null;
  if (!t.trim() || t.length > 1200 || /(?<!\p{L})(?:reši|izračunaj|poenostavi|enačb\p{L}*|neenačb\p{L}*|naloga|sistem\p{L}*)(?!\p{L})/iu.test(t)) return null;
  const rel = [];
  // ločilo pred zapisom (»,«, »in«, »\n«, »torej« …) ostane v loc
  const kosi = t.split(/(\n|;|,\s+|\s+(?:in|ter|torej|zato|nato|potem|oziroma|sledi)\s+|\.\s+(?=\p{L})|→|⇒|=>)/u);
  for (let i = 0; i < kosi.length; i += 2) {
    const odsek = kosi[i];
    if (DVOM.test(odsek) || /\s(?:ali|or)\s/i.test(odsek)) {
      rel.push(null);
      continue;
    }
    const r = relacija(odsek);
    rel.push(r && { ...r, loc: i ? kosi[i - 1].trim() : "", ki: i });
  }
  // preproste neenačbe pred združevanjem (»x < 1/2 in x < 0« je presek s pogojem; 44. pregled)
  const prosteNeenacbe = rel.filter((q) => q && !q.enacba && q.prosta).length;
  // zaporedne preproste enačbe v isti neznanki so seznam rešitev (»x = 2, x = 3« → »x = 2 ali x = 3«); zaporedne
  // preproste neenačbe so presek ali unija (»x > -2 in x < 2«)? brez sodbe
  for (let i = 0; i < rel.length; i++) {
    let j = i;
    while (rel[j + 1]?.prosta && rel[i]?.prosta && rel[j + 1].x === rel[i].x) j++;
    if (j === i) continue;
    const skupina = rel.slice(i, j + 1);
    rel.splice(i, j - i + 1, skupina.every((r) => r.enacba) ? { ...skupina[0], ki: skupina.at(-1).ki, s: skupina.map((r) => r.s).join(", "), z: skupina.map((r) => r.z).join(" ali "), seznam: true } : null);
  }
  // imenovalci v nalogi in koraku (»(2x + 1)/(x − 3)«, »1/x«): neenačba »x − 3 > 0« je pogoj primera (43. pregled)
  const imenovalci = new Set([...`${String(naloga).replace(/[−–]/g, "-")} ${rel.map((q) => q?.z || "").join(" ")}`.matchAll(/\/\s*(?:\(([^()]*)\)|([a-z]))/g)].map((m) => (m[1] ?? m[2]).replace(/\s+/g, "")));
  for (let i = 0; i + 1 < rel.length; i++) {
    const a = rel[i], b = rel[i + 1];
    // iz rešene oblike se ne izpeljuje: za njo se začne nov račun (»x - 1 = 0 → x = 1; x + 2 = 0 → x = -2«)
    if (!a || !b || a.x !== b.x || a.prosta || a.seznam) continue;
    // neenačba in pripadajoča enačba (»x² − 5x + 6 < 0, x² − 5x + 6 = 0«) nista prehod (32. pregled)
    if (a.enacba !== b.enacba) continue;
    // razcep na primere: oboje »… = 0« prve stopnje (»x − 2 = 0, x + 3 = 0«) ali ista leva stran z nasprotno desno
    // (»x − 5 = 3, x − 5 = −3«)
    const [la, da] = a.z.split("=").map((u) => u.trim().replace(/\s+/g, ""));
    const [lb, db] = b.z.split("=").map((u) => u.trim().replace(/\s+/g, ""));
    const linearna = (u) => !/\^|\)\s*\(|sqrt|log|ln|exp|\//.test(u) && (u.match(new RegExp(`(?<![a-z])${a.x}(?![a-z])`, "g")) || []).length === 1;
    if (a.enacba && b.enacba && ((da === "0" && db === "0" && linearna(la) && linearna(lb)) || (la === lb && (da === `-${db}` || db === `-${da}` || da === `-(${db})` || db === `-(${da})`)))) continue;
    // primeri razcepa (33. pregled): ista leva stran, desni sta števili (»x² = 1, x² = 4«, »x − 1 < 2, x − 1 > −2«)
    // ali ista desna stran in nasprotna leva (»x − 1 = 3, −(x − 1) = 3«)
    const [pa, , qa] = a.z.split(/(<=|>=|=|<|>)/).map((u) => u.trim().replace(/\s+/g, ""));
    const [pb, , qb] = b.z.split(/(<=|>=|=|<|>)/).map((u) => u.trim().replace(/\s+/g, ""));
    const prost = (u) => !new RegExp(`(?<![a-z])${a.x}(?![a-z])`).test(u);
    // analiza predznaka: faktor produkta proti ničli (»(x − 1)(x − 3) < 0, x − 1 > 0«, »x − 1 > 0, x − 3 < 0«)
    const faktor = (u) => `${a.z}|${String(naloga).replace(/[−–]/g, "-")}`.replace(/\s+/g, "").includes(`(${u})`);
    if (!a.enacba && qb === "0" && (faktor(pb) || (qa === "0" && linearna(pa) && linearna(pb)))) continue;
    // različni imenovani funkciji (»f(x) = … = 0«, »f'(x) = … = 0«) sta dve enačbi, ne izpeljava (37. pregled)
    if ((a.ime || b.ime) && a.ime !== b.ime) continue;
    // pogoji (definicijsko območje »x² − 4 > 0, x + 1 > 0«): dve neenačbi proti ničli nista prehod
    if (!a.enacba && !b.enacba && qa === "0" && qb === "0") continue;
    // dva pogoja, ločena z vejico ali »in« (»x − 1 > 0, x ≤ 4«, »x^2 > 4, x > 1«): seznam, ne prehod (38. pregled)
    if (!a.enacba && !b.enacba && /^(?:,|in|ter|;)$/.test(b.loc || "") && (!b.prosta || !linearna(pa))) continue;
    // pogoj v novi vrstici (»x − 1 > 0\nx ≤ 4«): linearna prva s pozitivnim koeficientom in rešena oblika v drugi smeri ni
    // prehod (napačen obrat znaka pri negativnem koeficientu ostane napaka; 38. pregled)
    // linearna neenačba se reši v eno mejo; dvojna za njo je presek z drugim pogojem (40. pregled)
    if (!a.enacba && b.dvojna && linearna(pa)) continue;
    if (!a.enacba && !b.enacba && b.prosta && linearna(pa)) {
      const ux = (u, t) => value(u.replace(new RegExp(`(?<![a-z])${a.x}(?![a-z])`, "g"), `(${t})`));
      const k = ux(pa, 1) - ux(pa, 0) - (ux(qa, 1) - ux(qa, 0));
      const gor = (z) => /[<>]=?/.exec(z)?.[0]?.startsWith(">");
      const bGor = new RegExp(`^\\s*${a.x}\\s*[<>]`).test(b.z) ? gor(b.z) : !gor(b.z);
      if (Number.isFinite(k) && k > 0 && gor(a.z) !== bGor) continue;
      // drug pogoj (»4 − x > 0, x ≥ 1«, »x + 1 > 0, x ≥ −3«): meja rešene oblike ni ničla prve (39. pregled)
      const f0 = ux(pa, 0) - ux(qa, 0), meja = value(b.z.split(/<=|>=|<|>/).find((u) => !new RegExp(`(?<![a-z])${a.x}(?![a-z])`).test(u)) ?? "");
      if (!Number.isFinite(k) || !k || meja === null || !Number.isFinite(meja) || Math.abs(meja + f0 / k) > 1e-9 * Math.max(1, Math.abs(meja))) continue;
    }
    // dve enačbi »… = 0«, druga nižje stopnje in ne rešena oblika (»x² − 5x + 6 = 0 in 2x − 5 = 0«): drugi izraz, ne prehod
    const stopnja = (u) => Math.max(new RegExp(`(?<![a-z])${a.x}(?![a-z])`).test(u) ? 1 : 0, ...[...u.matchAll(/\^\(?(\d+)/g)].map((m) => Number(m[1])));
    if (a.enacba && b.enacba && qa === "0" && qb === "0" && !b.prosta && stopnja(pb) < stopnja(pa)) continue;
    // enačba funkcije in odvoda v poljubnem vrstnem redu (»2x − 6 = 0, x^2 − 6x + 5 = 0«, »… = 0, 2x − 4 = 1«): različna
    // stopnja brez korena ali ulomka v prvi ni prehod (38. pregled)
    if (a.enacba && b.enacba && !b.prosta && stopnja(pb) !== stopnja(pa) && !/sqrt|√|\/|\|/.test(a.z)) continue;
    // drugi primer |L| z obrnjenim predznakom (»x − 1 = 3, 1 − x = 3«): leva stran je nasprotna (preverjeno numerično)
    const nasprotni = [0.37, 1.91, -2.3, 4.7].every((t) => {
      const u = value(pa.replace(new RegExp(`(?<![a-z])${a.x}(?![a-z])`, "g"), `(${t})`)), w = value(pb.replace(new RegExp(`(?<![a-z])${a.x}(?![a-z])`, "g"), `(${t})`));
      return u !== null && w !== null && Number.isFinite(u) && Math.abs(u + w) <= 1e-9 * Math.max(1, Math.abs(u));
    });
    if (qa === qb && nasprotni) continue;
    if ((pa === pb && prost(qa) && prost(qb)) || (qa === qb && (pb === `-(${pa})` || pa === `-(${pb})` || pb === `-${pa}` || pa === `-${pb}`))) continue;
    // neenačba ob pogoju (»Reši 1/x > 2 za x > 0«, »x > 0, zato 1/x > 2 → 1 > 2x«): prehod je lahko pravilen le na pogoju (42. pregled)
    if (!a.enacba && (MNOZICA_NALOGE.test(naloga) || /interval|območ|naravn|cel\p{L}* števil|∈|[ℕℤℚℝ]|pozitiv|negativ|(?<!\p{L})(?:za|če|kjer|ko|pri)\s+[a-z]\s*[<>≤≥]/iu.test(`${naloga} ${t}`) ||
      (String(naloga).match(/[<>≤≥]/g) || []).length > 1 || (t.replace(/sqrt|log|ln|sin|cos|tan|exp/g, " ").match(/\p{L}{2,}/gu) || []).some((w) => !/^(?:torej|zato|sledi|in|ter|potem|nato|dobim|dobimo|je|velja)$/iu.test(w)) ||
      rel.some((q) => q && q !== b && !q.enacba && q.prosta) || prosteNeenacbe > (b.prosta && !b.enacba ? 1 : 0) ||
      // pogoj v sporočilu ali namigu (»x < 0:«, »1) x > 0«, »Ker je x > 0«, »Obravnavaj primer x > 0.«) ali rešena oblika, ki ji sledi
      // še zapis (pogoj med koraki); 43. pregled
      /:|(?<!\p{L})(?:ker|če|kjer|ko|za|primer\p{L}*|pogoj\p{L}*|naj|kadar|predpostav\p{L}*|vzemi\p{L}*|denimo|recimo|dokler|sedaj|zdaj|manjš\p{L}*|večj\p{L}*|pozitiv\p{L}*|negativ\p{L}*)(?!\p{L})|(?:^|\n)\s*(?:\d+|[a-zA-Z]{1,3})\)/iu.test(t) ||
      /[<>≤≥]|primer|pozitiv|negativ|pogoj|obravnav/iu.test(String(tutor)) || (String(naloga).trim() && !relacijaNaloge(naloga)) ||
      !zaprtTutor(tutor, naloga) || (b.prosta && rel.slice(i + 2).some(Boolean)) ||
      [a, ...rel.slice(0, i)].some((q) => q && !q.enacba && /[<>]=?\s*0$/.test(q.z) && imenovalci.has(q.z.split(/[<>]/)[0].replace(/\s+/g, ""))))) continue;
    // decimalni približek v zapisu (»3x = 10, x = 3.33«, »x = 3,33«): zaokrožitev ni napačen prehod (MAT-15, kot resitev-naloge.js)
    if (/\d[.,]\d/.test(b.z) && !/\d[.,]\d/.test(a.z)) continue;
    const r = await cas("korak", [a.z, b.z, a.x, ""], { rok });
    if (r?.ok !== false || !["napaka", "izguba"].includes(r.vrsta)) continue;
    // sodba le ob simbolnem preverjanju (MAT-15, MAT-17)
    if (r.how && r.how !== "symbolic") continue;
    // b je eden od primerov: skupaj z naslednjimi zapisi (»x² = 1, x² = 4«) ali kot brat prejšnjega primera da isto
    const naslednji = [];
    // rešene oblike vmes (»x − 2 = 0 → x = 2; x + 3 = 0 → x = −3«) preskočimo
    for (let j = i + 2; j < rel.length && naslednji.length < 3 && rel[j] && rel[j].x === a.x && rel[j].enacba === b.enacba; j++) if (!rel[j].prosta && !rel[j].seznam) naslednji.push(rel[j]);
    const zdruzi = async (prej, deli) => {
      const q = await cas("korak", [prej.z, deli.map((u) => u.z).join(" ali "), a.x, ""], { rok });
      return q?.ok === true && ["ekvivalenca", "posledica"].includes(q.vrsta);
    };
    if (naslednji.length && (await zdruzi(a, [b, ...naslednji]))) continue;
    // b je primer naloge (33. pregled): vsaka rešitev b reši nalogo ali b sledi iz naloge (»|x − 1| < 2 ⇒ x − 1 > −2«)
    const nal = relacijaNaloge(naloga);
    if (nal && nal.x === a.x) {
      const ok = async (p, q) => { const u = await cas("korak", [p, q, a.x, ""], { rok }); return u?.ok === true && ["ekvivalenca", "posledica"].includes(u.vrsta); };
      // rešena oblika (»x = 3«) je odgovor, ne primer: izgubljena rešitev ostane »nepopolno«
      if ((!b.prosta && (await ok(b.z, nal.z))) || (await ok(nal.z, b.z))) continue;
    }
    if (i > 0 && rel[i - 1] && rel[i - 1].x === a.x && !rel[i - 1].prosta && !rel[i - 1].seznam && (await zdruzi(rel[i - 1], [a, b]))) continue;
    // prvi zapis je istovetnost (»(x + 1)^2 = x^2 + 2x + 1«), ne enačba: izgubljen »del« realne osi pri enačbah
    if (a.enacba && b.enacba && /manjka del rešitve/.test(r.why || "")) continue;
    // izguba le pri čisti nalogi z isto neznanko (enačba, ničle, stacionarne točke), brez pogoja in brez besedilne naloge
    // tujo rešitev pri logaritmu, korenu, ulomku ali absolutni vrednosti učenec zavrže namerno
    // izguba le pri nalogi »Reši …« brez pogoja, brez možne tuje rešitve (ulomek, koren, logaritem, absolutna vrednost) in ob
    // splošnem inštruktorjevem vprašanju (»Poišči največjo rešitev«, »x ≠ 0«, »\frac«, »Najprej poišči pozitivno«; 34. pregled)
    const nalR = relacijaNaloge(naloga);
    // »x = 2 in tudi x = -2«, »druga rešitev je x = −2«: zapis, ki ga relacija ne prebere, ima še eno vrednost (41. pregled)
    const reX = new RegExp(`(?<![a-zA-Z])${a.x}(?:_?\\{?\\d\\}?)?\\s*=`, "g");
    // izguba le, ko za b ni ničesar več (»…, pa še −3«, »negativna rešitev je −3«, »x' = −3«; 42. pregled)
    if (r.vrsta === "izguba" && kosi.some((k, j) => j > b.ki && j % 2 === 0 && /[\p{L}\d]/u.test(k))) return null;
    if (r.vrsta === "izguba" && (t.match(reX) || []).length > rel.reduce((s, q) => s + ((q?.s || "").match(reX) || []).length, 0)) return null;
    if (r.vrsta === "izguba" && (!nalR || /log|sqrt|Abs|\//.test(nalR.z) || /≠|\\|\)\s*:\s*\(|[\dx)]\s*:\s*[\dx(]|(?<!\p{L})(?:eno|ena|eni|koren\p{L}*|največ\p{L}*|najmanj\p{L}*|večj\p{L}*|manjš\p{L}*|celošt\p{L}*|sod\p{L}*|lih\p{L}*|različ\p{L}*|pozitiv\p{L}*|negativ\p{L}*|nenegativ\p{L}*)(?!\p{L})/iu.test(naloga) ||
      !(String(tutor).match(/\p{L}+/gu) || []).every((w) => TUTOR_NEVTRALNE.has(w.toLowerCase())) || /\$/.test(tutor))) return null;
    if (r.vrsta === "izguba" && (POGOJ_NALOGE.test(naloga) || MNOZICA_NALOGE.test(naloga) || BESEDILNA.test(naloga) || /log|ln|√|sqrt|\/|\|/.test(naloga) || !new RegExp(`(?<![a-zA-Z])${a.x}(?![a-zA-Z])`).test(naloga))) return null;
    const finding = `from the student's »${a.s}« does not follow »${b.s}«: ${r.why}`;
    if (r.vrsta === "izguba")
      return { wrong: false, partial: true, finding, fact: null, how: "symbolic", status: "delno", vir: "sympy", izvor: "korak",
        note: `<${NOTE_TAG}>\nAn exact check (computer algebra) compared two steps in the student's last message: ${finding}.\n${PARTIAL_RULES}\n</${NOTE_TAG}>` };
    return { wrong: true, finding, fact: null, how: "symbolic", status: "napaka", vir: "sympy", izvor: "korak",
      note: `<${NOTE_TAG}>\nAn exact check (computer algebra) found an error in the student's last message: ${finding}.\n${WRONG_RULES}\n</${NOTE_TAG}>` };
  }
  return null;
}
