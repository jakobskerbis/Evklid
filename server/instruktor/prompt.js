// Sestavi sistemski prompt iz predloge in aktivnih nastavitev.
import "../env.js";
import { BRAND } from "../brand.js";
import fs from "node:fs";
import { goalPrompt } from "../../public/goal-data.js";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { cleanText } from "../accounts/settings.js";
import { nowParts } from "../orodja/slovenski-cas.js";
import { IME_OZNAKA, pupilGender } from "../varnost/ime-oznaka.js";
import { interestById } from "../../public/interests.js";
import { studyProgramPrompt } from "../vsebina/curriculum.js";
import { langInfo } from "../../public/i18n/languages.js";
import { dialectInfo } from "../../public/dialects.js";
import { SCHOOL_SYSTEMS, isRegional, gradeInfo } from "../../public/regions.js";
import { kandidatOn } from "./instruktor-kandidat.js";

const here = path.dirname(fileURLToPath(import.meta.url));
export const PROMPT_PATH = path.join(here, "..", "..", "prompts", "system_prompt.md");
// Kandidat izboljšav (server/instruktor/instruktor-kandidat.js): EVKLID_INSTRUKTOR_KANDIDAT=1 izbere prompts/system_prompt-kandidat.md;
// izrecna EVKLID_PROMPT_PATH ima prednost. Prebrano ob prvem klicu loadTemplate (okolje je tedaj že nastavljeno).
export const KANDIDAT_PROMPT_PATH = path.join(here, "..", "..", "prompts", "system_prompt-kandidat.md");
export const templatePath = (env = process.env) => env.EVKLID_PROMPT_PATH || (kandidatOn(env) ? KANDIDAT_PROMPT_PATH : PROMPT_PATH);

// Vrstica, ki loči stalni del prompta (enak za vse učence, predpomnjen pri
// Claude API) od nastavitev učenca, ki jih vstavi strežnik.
export const SPLIT_MARKER = `<!-- ${BRAND.env}:NASTAVITVE`;

let cached = null;
export function loadTemplate() {
  if (!cached) cached = fs.readFileSync(templatePath(), "utf8");
  return cached;
}

// Vrstica »Ime učenca« v delu za učenca (pod oznako NASTAVITVE, ni v predpomnjenem delu). Sklonjene oblike
// strežnik ne more sestaviti, zato samo nagovor v imenovalniku (besedilo pregledal Opus, PR #845).
const NAME_LINE =
  `\`${IME_OZNAKA}\` – oznaka namesto učenčevega imena; aplikacija jo pred prikazom zamenja s pravim imenom. ` +
  `Uporabljaj jo samo v nagovoru, natanko tako in brez končnic, npr. »Bravo, ${IME_OZNAKA}!«, »${IME_OZNAKA}, poglejva drugi korak.« ` +
  `Nikoli je ne skloni, ne dodajaj ji končnic in ne delaj iz nje svojilnega pridevnika (namesto »${IME_OZNAKA}ova rešitev« reci »tvoja rešitev«); ` +
  "kjer bi ime moral skloniti, ga izpusti. To velja v vseh jezikih pogovora. Oznake učencu ne omenjaj in je ne razlagaj.";

// Slovnični spol namesto imena (j, 18. 11. 2026): iz nastavitve ali uganjen iz imena (server/varnost/ime-oznaka.js).
const GENDER_LINE = {
  m: "Slovnični spol učenca: moški",
  z: "Slovnični spol učenca: ženski",
  "": "Spola učenca ne poznaš; dokler ga ne razbereš iz njegovih sporočil, se izogibaj spolno zaznamovanim oblikam v 2. osebi (namesto »si rešil« piši »rešitev je pravilna«, »odlično ti gre«); nikoli »rešil/a«.",
};

// Starost za pravila v stiski (j, 1. 12. 2026, pilot s polnoletnimi kandidati za maturo): polnoleten samo, ko je to iz
// datuma rojstva gotovo (accounts.ageOfStudent, spodnja meja); sicer velja kot doslej (mladoletni in neznani).
const AGE_LINE = { true: "polnoleten (18 let ali več)", false: "mladoleten ali ni znana" };

const PLACEHOLDERS = [
  "student_name",
  "student_gender",
  "student_age",
  "subject",
  "track",
  "educational_track",
  "curriculum_level",
  "study_program",
  "solving_mode",
  "personality_setting",
  "weaknesses",
  "student_results",
  "learning_path",
  "language",
  "dialect",
  "school_system",
  "reply_length",
  "student_schedule",
  "interests",
];

// settings: normalizirane nastavitve; weaknesses: seznam nizov.
// lite: lahki način (kratki odgovori za drag ali počasen prenos podatkov).
// results: besedilo iz studentResults() (server/instruktor/results.js) za zahtevnost primerov in nalog.
export function buildSystemPrompt({ settings, weaknesses = [], studentName = "", learningPath = "", lite = false, results = "", schedule = "", adult = false }, template = loadTemplate()) {
  const values = {
    learning_path: learningPath || "(Prost pogovor: ni izbrane teme učne poti.)",
    ...settings,
    study_program: studyProgramPrompt(settings),
    // Ime ne gre k ponudniku AI (server/varnost/ime-oznaka.js): model dobi oznako, strežnik jo v odgovoru zamenja z imenom.
    student_name: cleanText(studentName, 40) ? NAME_LINE : "(ni podano)",
    student_gender: GENDER_LINE[pupilGender(settings, cleanText(studentName, 40))] ?? GENDER_LINE[""],
    student_age: AGE_LINE[adult === true],
    personality_setting: settings.personality_setting || "nevtralna",
    weaknesses: weaknesses.length ? weaknesses.join(", ") : "(še ni podatkov)",
    student_results: results || "še ni podatkov. Predlagana začetna zahtevnost: osnovna.",
    language: languagePrompt(settings.language, settings.region),
    dialect: dialectPrompt(settings),
    school_system: schoolSystemPrompt(settings) + goalPrompt(settings, nowParts().date), // slovenski dan kot v urniku, ne dan strežnika (AUDIT-411)
    // Stikalo »Podrobna razlaga« (j, 27. 11. 2026): izklopljeno = kratki odgovori (prompt, Šolski sistem in lahki način).
    reply_length: lite ? "kratka (lahki način)" : settings.detailed ? "podrobna" : "kratka",
    student_schedule: schedule || "(ni podatkov)",
    interests: interestsPrompt(settings),
  };
  // Zamenjamo samo znana imena, da LaTeX zapisi kot {,} ostanejo nedotaknjeni.
  return template.replace(/\{(\w+)\}/g, (match, key) =>
    PLACEHOLDERS.includes(key) ? String(values[key] ?? "") : match,
  );
}

// Zanimanja iz kotička: inštruktor lahko primere vzame iz njih, kadar se prilegajo snovi.
function interestsPrompt(settings) {
  const names = (settings.interests || []).map((id) => interestById(id)?.name).filter(Boolean);
  const own = cleanText(settings.interest_custom, 40);
  if (own) names.push(own);
  return names.length ? names.join(", ") : "(ni izbranih)";
}

// Razdeli sestavljeni prompt na stalni del (predpomnjen) in del z nastavitvami.
// Vrne bloke za polje `system` Claude API; če oznake ni, en sam blok.
export function systemBlocks(prompt, { cacheStatic = true, ttl = null } = {}) {
  const at = prompt.indexOf(SPLIT_MARKER);
  if (at === -1) return [{ type: "text", text: prompt }];
  const end = prompt.indexOf("\n", at);
  const staticPart = prompt.slice(0, at).trimEnd();
  const dynamicPart = (end === -1 ? "" : prompt.slice(end + 1)).trim();
  const blocks = [{ type: "text", text: staticPart }];
  if (cacheStatic) blocks[0].cache_control = ttl ? { type: "ephemeral", ttl } : { type: "ephemeral" };
  if (dynamicPart) blocks.push({ type: "text", text: dynamicPart });
  return blocks;
}

// Narečje za prompt: »knjižni jezik« ali »Štajersko – štajersko narečje (…)«.
export function dialectPrompt(settings) {
  const d = dialectInfo(settings.dialect, settings.language);
  return d ? `${d.name} – ${d.hint}` : "knjižni jezik";
}

// Jezik pogovora za prompt, npr. »slovenščina (sl)« ali »German – Deutsch (de)«.
export function languagePrompt(code, region = "") {
  const l = langInfo(code || "sl");
  const base = l.code === "sl" ? "slovenščina (sl)" : `${l.english} – ${l.native} (${l.code})`;
  if (!region || (l.code === "sl" && region === "SI")) return base;
  let name = region;
  try {
    name = new Intl.DisplayNames(["en"], { type: "region" }).of(region) || region;
  } catch {}
  return `${base}, regija: ${name} (${region})`;
}

// Šolski sistem za prompt: »Slovenija« ali npr. »India – CBSE / NCERT; razred Class 8 (8. leto šolanja); …«.
export function schoolSystemPrompt(settings) {
  if (!isRegional(settings.school_system)) return "Slovenija (slovenski učni načrt)";
  const sys = SCHOOL_SYSTEMS[settings.school_system];
  const g = gradeInfo(settings.school_system, settings.curriculum_level);
  return [
    `${sys.name}; razred ${settings.curriculum_level}${g ? ` (${g.level}. leto šolanja, ${g.stage})` : ""}`,
    sys.exams ? `izpiti: ${sys.exams}` : "",
    sys.help ? `pomoč v stiski: ${sys.help}` : "",
  ]
    .filter(Boolean)
    .join("; ");
}
