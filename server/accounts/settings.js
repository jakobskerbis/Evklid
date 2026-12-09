// Nastavitve učenca (nadzorna plošča) in njihovo preverjanje.
import { PROGRAMS, UNI_PATHS } from "../vsebina/university-data.js";
import { ALL_SUBJECTS, SCHOOL_SUBJECTS, REGIONAL_SUBJECTS, subjectForLevel } from "../vsebina/subjects.js";
import { LANGUAGE_CODES, DEFAULT_LANGUAGE } from "../../public/i18n/languages.js";
import { cleanInterests, NEWS_LEVELS, NEWS_LANGS } from "../../public/koticek/interests.js";
import { cleanDialect } from "../../public/profil/dialects.js";
import { cleanChildhood, cleanTitles } from "../../public/games/childhood.js";
import { SYSTEM_IDS, DEFAULT_SYSTEM, isRegional, gradeInfo, defaultGrade, trackForLevel } from "../../public/regions.js";
import { GOALS, DEFAULT_GOAL, goalsFor, validDate } from "../../public/napredek/goal-data.js";
import { DEFAULT_XP_GOAL, cleanXpGoal } from "../../public/xp-levels.js";
import { jeFaks } from "../../public/stopnja.js";

export const ENUMS = {
  subject: ALL_SUBJECTS,
  track: ["REGULAR", "COMPETITION"],
  educational_track: ["OSNOVNA_SOLA", "SREDNJA_SOLA", "UNIVERZA"],
  study_program: ["", ...Object.keys(PROGRAMS)],
  solving_mode: ["A", "B"],
  language: LANGUAGE_CODES,
  // Šolski sistem (public/regions.js): SI = slovenski učni načrt, drugo = regijski profil.
  school_system: SYSTEM_IDS,
  // Lahki način (varčevanje s podatki): auto = po povezavi naprave, lite = vedno, normal = nikoli.
  data_mode: ["auto", "lite", "normal"],
  // Cilj učenca (public/napredek/goal-data.js); datum je neobvezen, dnevni opomnik velja le z datumom.
  goal: GOALS,
  // Kotiček zanimanj: kako zahtevne novice (auto = po šoli) in ali tudi v angleščini.
  news_level: NEWS_LEVELS,
  news_lang: NEWS_LANGS,
  // Stikalo »Skrij igre« (j, 2. 11. 2026): off skrije razdelek Igre na vseh napravah profila.
  games: ["on", "off"],
  // Slovnični spol, v katerem inštruktor piše učencu (j, 18. 11. 2026; »« = po imenu, server/varnost/ime-oznaka.js).
  // Namesto imena gre k ponudniku AI samo spol.
  gender: ["", "m", "z"],
};

export const DEFAULT_SETTINGS = {
  subject: "MAT",
  track: "REGULAR",
  educational_track: "OSNOVNA_SOLA",
  curriculum_level: "8. razred",
  study_program: "",
  study_course: "", // fakulteta: izbrani predmet iz predmetnika (ključ poti), prazno = prvi predmet letnika
  solving_mode: "A",
  personality_setting: "prijazen in spodbuden",
  language: DEFAULT_LANGUAGE,
  // Narečje inštruktorja / različica jezika (public/profil/dialects.js), "" = knjižni jezik.
  dialect: "",
  region: "",
  school_system: DEFAULT_SYSTEM,
  data_mode: "auto",
  goal: DEFAULT_GOAL,
  goal_date: "", // YYYY-MM-DD ali prazno
  // Podrobna razlaga (j, 27. 11. 2026): izklopljeno = kratki odgovori inštruktorja (do 50 besed, izjemoma 150 oz. 300).
  detailed: false,
  goal_reminder: true, // dnevni opomnik (OPOMNIK_URA, 16.00) do datuma cilja
  xp_goal: DEFAULT_XP_GOAL, // dnevni cilj XP (public/xp-levels.js XP_GOALS)
  // Kotiček zanimanj (public/koticek/interests.js): null = vprašalnik še ni bil izpolnjen, [] = preskočen.
  interests: null,
  interest_custom: "",
  news_level: "auto",
  news_lang: "all",
  // Igre iz otroštva (public/games/childhood.js): null = vprašalnik še ni bil izpolnjen, [] = preskočen.
  game_childhood: null,
  games: "on", // razdelek Igre: on = viden, off = skrit (»Skrij igre«)
  game_titles: [], // lastni naslovi iger iz vprašalnika (childhood.js matchTitle)
  gender: "", // »m«, »z« ali »« (po imenu)
};

// Naslov pogovora iz prvega sporočila (j 17. 11., pregled: naslov skeniranega pogovora je bil surov zapis): formule v
// $…$ in zapis kalkulatorja (2*(x-3), sqrt(x), x^2) kot berljivo besedilo, brez klica AI.
// Zapis tipk a/b, xⁿ, aₙ in logₐ (public/tipkovnica-data.js: »(3)/(4)«, »x^(2)«, »a_(n)«, »log_(2)(8)«) prav tako
// (AUDIT-140). Spremeni se samo naslov; sporočilo za model ostane, kot ga je učenec napisal.
const SUP = { 0: "⁰", 1: "¹", 2: "²", 3: "³", 4: "⁴", 5: "⁵", 6: "⁶", 7: "⁷", 8: "⁸", 9: "⁹", "-": "⁻", "−": "⁻", "+": "⁺", n: "ⁿ", x: "ˣ" };
const SUB = { 0: "₀", 1: "₁", 2: "₂", 3: "₃", 4: "₄", 5: "₅", 6: "₆", 7: "₇", 8: "₈", 9: "₉", "-": "₋", "−": "₋", "+": "₊", n: "ₙ" };
const TEX = { cdot: "·", times: "×", div: ":", le: "≤", leq: "≤", ge: "≥", geq: "≥", ne: "≠", neq: "≠", pi: "π", alpha: "α", beta: "β", gamma: "γ", Delta: "Δ", delta: "δ", lambda: "λ", mu: "μ", omega: "ω", varphi: "φ", phi: "φ", theta: "θ", rho: "ρ", sigma: "σ", infty: "∞", to: "→", rightarrow: "→", approx: "≈", pm: "±", circ: "°", degree: "°", int: "∫", sum: "Σ", sqrt: "√" };
const SIMPLE = new RegExp(`^[\\w.,${Object.values(SUP).join("")}${Object.values(SUB).join("")}]+$`); // x² v števcu brez oklepaja
const par = (x) => (SIMPLE.test(x.trim()) ? x.trim() : `(${x.trim()})`);
// Prva ujeta skupina (pred odmikom in celim nizom) v nadpisane ali podpisane znake.
const zapis = (map) => (m, ...g) => [...g.find((x) => typeof x === "string")].map((c) => map[c] ?? c).join("");
// Ulomek tipke a/b samo, kjer stoji sam (začetek, presledek, operator, oklepaj): f(3)/(4), √(3)/(4) in x^(a)/(2)
// ostanejo, kot so. Pred črko, številko ali oklepajem gre v oklepaj: (1)/(2)x → (1/2)x, ne 1/2x. Pred potenco ne:
// (3)/(4)² je 3/4² (potenca velja za imenovalec), zato ², ⁿ in ˣ (\p{Lm}) niso na seznamu.
const KEY_FRAC = /(?<=^|[\s=+\-−±·×*:;,(\[<>≤≥≠≈→»«„"'])\(([^()]+)\)\/\(([^()]+)\)(?=([\p{Lu}\p{Ll}\p{Lo}0-9(√∛∜]?))/gu;
export function plainTitle(value) {
  if (typeof value !== "string") return "";
  let s = value
    .replace(/\*\*([^*]+)\*\*/g, "$1") // krepko (**Naloga**) brez zvezdic
    .replace(/\\(?:d|t)?frac\s*\{([^{}]*)\}\s*\{([^{}]*)\}/g, (m, a, b) => `${par(a)}/${par(b)}`)
    .replace(/\\sqrt\s*\{([^{}]*)\}/g, "√$1")
    .replace(/\\(?:text|mathrm|mathbf|operatorname)\s*\{([^{}]*)\}/g, "$1")
    .replace(/\\(left|right)\b/g, "")
    .replace(/\\([a-zA-Z]+)/g, (m, c) => TEX[c] ?? c) // neznan ukaz ostane z imenom: sin, cos, log, ln, lim
    .replace(/\\[,;:! ]/g, " ")
    .replace(/\^\{([0-9nx+\-−]+)\}|\^\(([0-9nx+\-−]+)\)|\^([0-9nx])/g, zapis(SUP)) // x^(2) → x², 10^(−3) → 10⁻³
    .replace(/_\{?([0-9]+)\}?/g, zapis(SUB)) // log_2 → log₂
    .replace(/_\{([0-9n+\-−]+)\}|_\(([0-9n+\-−]+)\)/g, zapis(SUB)) // log_(2)(8) → log₂(8), a_(n+1) → aₙ₊₁
    .replace(/_\{([^{}]*)\}/g, "$1")
    .replace(/[{}$]/g, "")
    .replace(/\bsqrt\(/g, "√(");
  // Vgnezden ulomek ((1)/(2))/(3) v dveh korakih: (1/2)/(3) → (1/2)/3.
  for (let i = 0; i < 3; i++) {
    const t = s.replace(KEY_FRAC, (m, a, b, next) => (next ? `(${par(a)}/${par(b)})` : `${par(a)}/${par(b)}`));
    if (t === s) break;
    s = t;
  }
  return s.replace(/(?<=\S)\s*\*\s*(?=\S)/g, "·"); // 2*3*4 → 2·3·4
}

// Proste besedilne nastavitve gredo v sistemski prompt, zato jih skrajšamo
// in odstranimo prelome vrstic, da ne morejo posnemati novih razdelkov.
export function cleanText(value, maxLen) {
  if (typeof value !== "string") return "";
  return value.replace(/[\r\n\t]+/g, " ").replace(/\s{2,}/g, " ").trim().slice(0, maxLen);
}

// Shranjene nastavitve + sprememba. Ker track sledi cilju, ob novem cilju stari track ne velja več
// (sicer bi shranjeni »COMPETITION« cilj spet vrnil na Tekmovanje).
export function mergeSettings(cur = {}, patch = {}) {
  const base = { ...cur };
  if (patch.goal !== undefined && patch.track === undefined) delete base.track;
  return normalizeSettings({ ...base, ...patch });
}

export function normalizeSettings(input = {}) {
  const out = { ...DEFAULT_SETTINGS };
  for (const [key, allowed] of Object.entries(ENUMS)) {
    if (allowed.includes(input[key])) out[key] = input[key];
  }
  if (input.curriculum_level !== undefined) {
    out.curriculum_level = cleanText(input.curriculum_level, 60) || DEFAULT_SETTINGS.curriculum_level;
  }
  // Regijski sistem: razred mora biti iz tega sistema, šola sledi letu šolanja, fakultet ni.
  if (isRegional(out.school_system)) {
    if (!gradeInfo(out.school_system, out.curriculum_level)) out.curriculum_level = defaultGrade(out.school_system);
    out.educational_track = trackForLevel(gradeInfo(out.school_system, out.curriculum_level).level, out.school_system);
  } else if (
    /^(Class|Grade|JSS|SS|JHS|SHS|Form|S\d|Prep|Secondary|Kelas|Lớp|[1-6](e|re|nde)|Terminale)/.test(out.curriculum_level) ||
    (!/^[1-9]\. (razred|letnik)( OR| VR)?$/.test(out.curriculum_level) && SYSTEM_IDS.some((id) => isRegional(id) && gradeInfo(id, out.curriculum_level)))
  ) {
    // Nazaj na Slovenijo z razredom iz drugega sistema: privzeti slovenski razred.
    out.educational_track = DEFAULT_SETTINGS.educational_track;
    out.curriculum_level = DEFAULT_SETTINGS.curriculum_level;
  }
  // Fakulteta: program je obvezen, tekmovanj ni; brez fakultete programa ne hranimo.
  if (jeFaks(out)) {
    if (!out.study_program) out.study_program = Object.keys(PROGRAMS)[0];
    // Predmet iz predmetnika: veljati mora za program in letnik (ali biti izbirni),
    // sicer (npr. po prehodu v višji letnik) velja prvi predmet letnika. Predmet aplikacije sledi njemu.
    const course = typeof input.study_course === "string" ? input.study_course : "";
    if (course && courseKeysFor(out.study_program, out.curriculum_level).includes(course)) {
      out.study_course = course;
      if (ALL_SUBJECTS.includes(UNI_PATHS[course]?.subject)) out.subject = UNI_PATHS[course].subject;
    }
  } else {
    out.study_program = "";
    // Strokovni predmeti fakultet (biologija …) v OŠ/SŠ ne obstajajo.
    if (!SCHOOL_SUBJECTS.includes(out.subject)) out.subject = DEFAULT_SETTINGS.subject;
    // Predmetnik: v 6. in 7. razredu OŠ naravoslovje namesto fizike, kemije in biologije (regijski sistemi imajo svoje).
    if (!isRegional(out.school_system)) out.subject = subjectForLevel(out.subject, out.educational_track, out.curriculum_level);
    else if (!REGIONAL_SUBJECTS.includes(out.subject)) out.subject = "FIZ";
  }
  // Regija naprave (ISO 3166, npr. "BR"): inštruktor prilagodi izraze in zapis.
  if (typeof input.region === "string" && /^[A-Z]{2}$/.test(input.region)) out.region = input.region;
  if (input.interests !== undefined) out.interests = cleanInterests(input.interests);
  if (input.game_childhood !== undefined) out.game_childhood = cleanChildhood(input.game_childhood);
  if (input.game_titles !== undefined) out.game_titles = cleanTitles(input.game_titles);
  if (input.interest_custom !== undefined) out.interest_custom = cleanText(input.interest_custom, 40);
  // Narečje mora pripadati jeziku pogovora (ob menjavi jezika se vrne na knjižni jezik).
  out.dialect = cleanDialect(input.dialect, out.language);
  if (input.personality_setting !== undefined) {
    out.personality_setting = cleanText(input.personality_setting, 200);
  }
  // Program (redni pouk / tekmovanja) ni več posebna izbira, sledi cilju (j, 4. 11.): cilj Tekmovanje = tekmovalni način.
  // Stari profili in starejši odjemalci imajo track »COMPETITION«: to pomeni cilj Tekmovanje.
  if (input.track === "COMPETITION" && goalsFor(out).includes("tekmovanje")) out.goal = "tekmovanje";
  // Cilj mora ustrezati šoli (NPZ le v OŠ, matura le v SŠ …), sicer sprotno učenje.
  if (!goalsFor(out).includes(out.goal)) out.goal = DEFAULT_GOAL;
  out.track = out.goal === "tekmovanje" ? "COMPETITION" : "REGULAR";
  if (validDate(input.goal_date)) out.goal_date = input.goal_date;
  if (input.xp_goal !== undefined) out.xp_goal = cleanXpGoal(input.xp_goal);
  if (input.detailed !== undefined) out.detailed = input.detailed === true || input.detailed === 1 || input.detailed === "1" || input.detailed === "true" || input.detailed === "on";
  if (input.goal_reminder !== undefined) out.goal_reminder = input.goal_reminder === true || input.goal_reminder === 1 || input.goal_reminder === "1" || input.goal_reminder === "true";
  // Različica vodiča ob prvi uporabi, ki jo je profil že videl (public/app.js TOUR_VERSION); ni nastavitev za inštruktorja.
  const tv = Number(input.tour_version);
  if (Number.isInteger(tv) && tv >= 0 && tv <= 99) out.tour_version = tv;
  // Profil je rešil prvo nalogo (public/app.js): šele potem vprašalnik zanimanj in vodič; ni nastavitev za inštruktorja.
  if (input.first_task === true || input.first_task === 1) out.first_task = 1;
  // Maturant je ponudbo »cilj matura« na Učni poti sprejel ali zavrnil (public/napredek/goal-data.js ponudiMaturo); ni za inštruktorja.
  if (input.matura_offer === true || input.matura_offer === 1) out.matura_offer = 1;
  return out;
}

// Ključi predmetov programa za letnik (»2. letnik«) in izbirni predmeti.
export function courseKeysFor(programId, level) {
  const p = PROGRAMS[programId];
  if (!p) return [];
  const year = Number((String(level || "").match(/([1-4])/) || [])[1]) || 1;
  return [...(p.courseKeys[year - 1] || []), ...(p.electiveKeys || [])];
}

export function normalizeWeaknessList(value) {
  const list = Array.isArray(value) ? value : String(value ?? "").split(",");
  return [...new Set(list.map((w) => cleanText(String(w), 60)).filter(Boolean))].slice(0, 20);
}
