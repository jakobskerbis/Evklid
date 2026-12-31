// Lokalno iskanje lekcije za vprašanje v prostem pogovoru (optimizator 2026-11-04, »local lesson search«).
// Pri prvem vprašanju prostega pogovora poiščemo lekcijo iz našega učbenika, ki se z vprašanjem najbolj
// ujema (le predmet in raven učenca, do njegovega razreda), in inštruktorju damo njen povzetek kot skrito
// opombo v prvem sporočilu. Tako razlaga z istimi oznakami in postopki kot učbenik in lahko učenca nanj
// napoti. Brez klica modela in brez zunanjih storitev: iskanje po besedah s težo redkosti (IDF).
// Opomba je del shranjenega sporočila, zato se začetek zgodovine ne spreminja (predpomnilnik ostane).
import { listPaths, localTopic, topicOrder } from "../vsebina/curriculum.js";
import { contentLanguage } from "../../public/i18n/languages.js";
import { potPrikaza } from "../vsebina/prevod-prikaza.js";
import { stopnja } from "../../public/stopnja.js";
import { loadLesson, expandFormulaBlocks } from "../vsebina/textbook.js";

export const LESSON_TAG = "lekcija_ucbenika";
export const LESSON_NOTE_HEAD = `<${LESSON_TAG}>`;
// j vklopil 4. 11. (kartica); EVKLID_LESSON_SEARCH=0 izklopi.
export const lessonSearchOn = () => process.env.EVKLID_LESSON_SEARCH !== "0";

const fold = (s) =>
  String(s || "")
    .toLowerCase()
    .normalize("NFD")
    .replace(/[̀-ͯ]/g, "");

// Pogoste besede vprašanj, ki ne povedo nič o snovi.
const STOP = new Set(
  `kako kaj kje zakaj koliko kdaj kateri katera katero katere kateri kdo cemu
  ali ampak tudi samo zelo malo vec manj prav lahko mora moram moras moramo mogoce
  sem smo ste jaz ti mi vi on ona ono oni nas vas njih mene tebe meni tebi sebe svoj svoja svoje
  bil bila bilo bili bo bom bos bomo bodo bi naj ker ce da pa ter in ne niti se ze sele
  tega temu tem tej ta ti to te tisto tista tisti ena eno en dva dve tri
  za na pri po od do iz ob pod nad med pred brez cez skozi proti okoli glede
  prosim pomagaj pomoc pomagas razlozi razlozis razlozite resi resis resite izracunaj izracunam
  naloga nalogo naloge nalogi nalog primer primera primeru vprasanje odgovor rezultat
  ne razumem razumes vem ves znam znas rabim hocem imam imas dobim dobis
  kaksen kaksna kaksno kaksni dela delam naredi naredim napisi pokazi povej povejte
  zacnem zacnes zacni zacnemo nadaljujem
  napisi napisem napises narisi narisem narises poglej preveri pojasni pojasnis
  potem zdaj sedaj vedno nikoli spet tako taka tak tudi kot kakor
  test testu kontrolna jutri danes sola soli ucitelj uciteljica`.split(/\s+/),
);

// Kratke besede, ki so pojmi.
const SHORT = new Set(["ph"]);
// Grobo krnjenje: slovenske končnice odpadejo tako, da primerjamo začetek besede.
const stem = (w) => w.replace(/(?<=...)[aeiou]$/, "").slice(0, 5);
export function terms(text) {
  const out = [];
  for (const w of fold(text).split(/[^a-z]+/)) if ((w.length >= 3 || SHORT.has(w)) && !STOP.has(w)) out.push(stem(w));
  return out;
}
// Angleško vprašanje in angleške lekcije (content/prevodi/en): druge pogoste besede, množinski -s odpade.
const STOP_EN = new Set(
  `how what where why when which who whose whom much many the and but not nor for from with without into onto over under about above below between
  this that these those there here then than them they you your our his her its she him are was were been being have has had can could will would shall should
  may might must does did doing done let get got use used using please help explain solve calculate find determine show tell give write draw look check want need
  know understand task tasks problem problems exercise question answer result example examples also only just very too more most less least some any all each every
  other same such like one two three first next last again always never now today tomorrow test homework teacher school step steps following given`.split(/\s+/),
);
const mnozina = (w) => (w.length > 3 && /[^sui]s$/.test(w) ? w.slice(0, -1) : w);
const termsEn = (text) => {
  const out = [];
  for (const w of fold(text).split(/[^a-z]+/)) if ((w.length >= 3 || SHORT.has(w)) && !STOP_EN.has(w)) out.push(stem(mnozina(w)));
  return out;
};

const SCHOOL_RANK = { OS: 0, SS: 1 };
export function levelOf(settings) {
  const st = stopnja(settings || {});
  const school = st === "FAKS" ? null : st;
  const grade = Number((String(settings?.curriculum_level || "").match(/([1-9])/) || [])[1]) || (school === "SS" ? 4 : 9);
  return school ? { school, grade } : null;
}

// Iskanje po učbeniku (in vaja iz testa) deluje za slovensko OŠ in SŠ: stopnja in šolski sistem SI.
export const searchOn = (settings) => !!levelOf(settings) && (!settings?.school_system || settings.school_system === "SI");

const summaryOf = (lesson) => lesson?.sections?.find((s) => /^povzetek/i.test(s.title))?.md || "";

// Kazalo tem za predmet in raven: krni naslova, ciljev in (kjer je lekcija s »Povzetkom«) besedila.
// Teme brez lekcije so v kazalu tudi, da vprašanje o njih ne dobi sosednje lekcije z eno skupno besedo.
// Kazalo ima ~1 MB kopice (množice besed vseh lekcij do ravni); hranimo največ INDEX_MAX nazadnje uporabljenih
// (prej meja 200, v praksi do ~65 MB: 5 predmetov × 13 ravni, ob 512 MB na Renderju). Izpuščeno se ob naslednjem vprašanju zgradi znova (~10–50 ms).
export const INDEX_MAX = 16;
const indexes = new Map();
export const indexCount = () => indexes.size; // testi
function indexFor(subject, school, grade, lang) {
  const key = `${subject}|${school}|${grade}|${lang}`;
  const besede = lang === "en" ? termsEn : terms;
  const hit = indexes.get(key);
  if (hit) {
    indexes.delete(key); // LRU: na konec
    indexes.set(key, hit);
    return hit;
  }
  const docs = [];
  for (const p of listPaths(subject)) {
    if (!(p.school in SCHOOL_RANK)) continue; // brez tekmovalnih poti
    const below = SCHOOL_RANK[p.school] < SCHOOL_RANK[school] || (p.school === school && p.grade <= grade);
    if (!below) continue;
    for (const tema of topicOrder(p.key)) {
      const t = lang === "en" ? localTopic(tema, "en") : tema;
      const lesson = loadLesson(t.id, lang);
      const has = !!summaryOf(lesson);
      docs.push({
        id: t.id,
        name: t.name,
        path: p.key,
        pathLabel: potPrikaza(p.label, lang, p.subject || subject),
        has,
        title: new Set(besede(t.name)),
        meta: new Set(besede(`${t.goals || ""} ${t.unit || ""}`)),
        body: new Set(has ? besede(lesson.sections.map((s) => `${s.title} ${s.md}`).join(" ")) : []),
      });
    }
  }
  const df = new Map();
  for (const d of docs) for (const w of new Set([...d.title, ...d.meta, ...d.body])) df.set(w, (df.get(w) || 0) + 1);
  const idf = (w) => Math.log(1 + docs.length / (df.get(w) || 0.5));
  const idx = { docs, idf, besede };
  indexes.set(key, idx);
  while (indexes.size > INDEX_MAX) indexes.delete(indexes.keys().next().value);
  return idx;
}

// Najmanjša ocena in prednost pred drugo lekcijo; umerjeno na vzorčnih vprašanjih (test/instruktor/lekcija-za-vprasanje.test.js).
// Vsaj ena beseda vprašanja mora biti v naslovu lekcije, sicer je ujemanje preveč ohlapno.
const MIN_SCORE = 4.5;
const MIN_LEAD = 1.2;

/**
 * Lekcija, ki se z vprašanjem dovolj jasno ujema, ali null.
 * @returns {{id, name, path, pathLabel, summary, score} | null}
 */
export function lessonForQuestion(text, settings) {
  if (!lessonSearchOn()) return null;
  const scored = rankLessons(text, settings);
  const [best, second] = scored;
  if (!best || !best.d.has || !best.inTitle || best.score < MIN_SCORE) return null;
  // Bližnja druga lekcija je v redu le, če vprašanje pokrije ves naslov prve (»Pitagorov izrek«, »Logaritem«).
  const whole = best.inTitle === best.d.title.size;
  if (second && !whole && best.score < second.score * MIN_LEAD) return null;
  // Ena sama beseda iz večbesednega naslova je preohlapna (»kocka« pri metu kocke → »Kocka in kvader«,
  // »koren enačbe« → »Kvadratni koren«, »geometrijsko« → »Osnovni geometrijski pojmi«).
  if (!whole && best.inTitle === 1) return null;
  // Povzetek beremo sproti (loadLesson ima predpomnilnik po času spremembe), da velja popravljena lekcija.
  const { id, name, path, pathLabel } = best.d;
  const summary = summaryOf(loadLesson(id, contentLanguage(settings?.language || "sl")));
  if (!summary) return null;
  return { id, name, path, pathLabel, summary, score: Math.round(best.score * 10) / 10 };
}

// Tema učne poti za kratko ime teme (META iz klepeta, kartica, besedilo naloge na poli) ali null: ista pravila
// kot lessonForQuestion, le da tema ne potrebuje lekcije. Za šibke točke (server/napredek/weaknesses.js), da se
// rezultati iz klepeta, vaj, iger, učbenika in pol zberejo pod isto temo. Brez klica modela.
export function topicForName(text, settings) {
  const [best, second] = rankLessons(text, settings);
  if (!best || !best.inTitle || best.score < MIN_SCORE) return null;
  const whole = best.inTitle === best.d.title.size;
  if (!whole && (best.inTitle === 1 || (second && best.score < second.score * MIN_LEAD))) return null;
  return best.d.id;
}

// Vse lekcije z oceno, od najboljše (za lessonForQuestion in umerjanje).
// Angleški učenec: angleške lekcije in imena, slovenske le, če se vprašanje z njimi bolje ujema (slovenska naloga iz šole).
export function rankLessons(text, settings) {
  const sl = oceni(text, settings, "sl");
  if (contentLanguage(settings?.language || "sl") !== "en") return sl;
  const en = oceni(text, settings, "en");
  return (en[0]?.score || 0) >= (sl[0]?.score || 0) ? en : sl;
}
function oceni(text, settings, lang) {
  const lvl = levelOf(settings);
  if (!lvl || !settings?.subject || (settings.school_system && settings.school_system !== "SI")) return [];
  const { docs, idf, besede } = indexFor(settings.subject, lvl.school, lvl.grade, lang);
  const q = [...new Set(besede(text))];
  if (!q.length) return [];
  const byName = new Map();
  for (const d of docs) {
    let score = 0;
    let inTitle = 0;
    for (const w of q) {
      if (d.title.has(w)) inTitle++;
      score += idf(w) * (d.title.has(w) ? 3 : d.meta.has(w) ? 2 : d.body.has(w) ? 0.6 : 0);
    }
    if (!score) continue;
    // Naslov, ki ga vprašanje pokrije v celoti (»Pitagorov izrek«), pred širšim (»Uporaba Pitagorovega izreka«).
    if (inTitle) score += 3 * (inTitle / d.title.size);
    // Prednost lekciji učenčeve šole (srednješolec dobi lekcijo OŠ le, če SŠ nima ustrezne) in razreda.
    if (d.path.includes(`-${lvl.school}-`)) score += 2;
    if (d.path.endsWith(`-${lvl.school}-${lvl.grade}`)) score += 0.5;
    // Ista tema na več ravneh (Newtonovi zakoni v OŠ in SŠ): ostane tista z boljšo oceno.
    const key = fold(d.name);
    if (!byName.has(key) || byName.get(key).score < score) byName.set(key, { d, score, inTitle });
  }
  // Enaka ocena (naslova z enakimi koreni, »Celični organeli« in »Od celice do organizma«): prednost ima tema,
  // katere celo ime je v vprašanju.
  const fq = fold(text);
  const named = (x) => (fq.includes(fold(x.d.name)) ? 1 : 0);
  return [...byName.values()].sort((a, b) => b.score - a.score || named(b) - named(a));
}

// Skrita opomba za inštruktorja (kot opomba pole): povzetek lekcije in kje jo učenec najde.
// mode: način učenca (A/B); pri B (celotna rešitev) opomba ne zadrži rešitve (j 14. 11.); B1 = način A, a učenec v tem
// sporočilu izrecno prosi za rešitev (server/instruktor/nacin.js asksForSolution).
export function lessonNote(hit, mode = "A") {
  if (!hit) return "";
  const pace =
    mode === "B"
      ? "The student has chosen način B (celotna rešitev): follow the rules of način B."
      : mode === "B1"
        ? "The student explicitly asks for the full solution of this task: follow the rules of način B for it."
        : "Keep your usual step-by-step pace and do not give formulas or the answer before the student tries.";
  const summary = expandFormulaBlocks(hit.summary, "plain").replace(/\n{3,}/g, "\n\n").trim().slice(0, 1200);
  return [
    LESSON_NOTE_HEAD,
    `The app's textbook (Učbenik) has a lesson that probably matches this question: »${hit.name}« (${hit.pathLabel}). Its summary:`,
    summary,
    `Background only: if it matches the question, use the same notation and terms as the lesson. If the student or their task uses another method, follow the student. ${pace} If the question is about something else, ignore this note. Under your answer the app already shows a link to this lesson: do not add your own \`ucbenik\` block for it and do not say »klikni spodaj«; never mention this note itself.`,
    `</${LESSON_TAG}>`,
  ].join("\n");
}
