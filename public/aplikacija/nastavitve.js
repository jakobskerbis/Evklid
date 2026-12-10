// Lahki način, delo brez povezave, različica, nastavitve in prehod v višji razred.
// Del public/app.js (vstopni modul): samo deklaracije, brez kode, ki se izvede ob nalaganju; app.js jih uvozi in kliče.
import { loadPrograms, subjectOptions, schoolSubjectsFor, SUBJECT_NAMES } from "../profil/programs.js";
import { loadExams, cornerMod, isUni, state, ourMod, ZACETEK, pageApp, appVersion } from "../app.js";
import { accountsOn } from "../racun/account.js";
import { dialectsFor } from "../profil/dialects.js";
import { gamesOn } from "../games/stage.js";
import { goalFieldsHtml, wireGoalFields, readGoalFields } from "../napredek/goal.js";
import { icon } from "../icons.js";
import { isRegional } from "../regions.js";
import { jsonAliNic } from "../odgovor.js";
import { mountLevelPicker, levelLabel, schoolSystemOptions } from "../profil/level-picker.js";
import { syncOffline, packTaskCount, pendingCount } from "../offline.js";
import { refreshProfileButton } from "../racun/profile-menu.js";
import { renderSuggestion, renderWelcome, stageUp } from "../napredek/level-up.js";
import { showUci } from "../ucenje/uci-se.js";
import { t } from "../i18n-osnova.js";
import { loadCompetition, showFlashcards } from "./zasloni.js";
import { $, serverIsDown, serverUpdating, api } from "./api.js";
import { showView, shotMod, loadShot, currentView, renderMe, odpriNastavitev } from "./pogledi.js";
import { ideasKey, refreshIdeas, renderState } from "./pogovori.js";
import { renderGoal, toast, escapeHtml, localStorageSet, refreshXp } from "./napredek.js";
import { refreshModes, loadPath, regionalExams, leaveHiddenGames, syncCompetitionTab } from "./nacini.js";

// ---------- lahki način in delo brez povezave ----------

// Lahki način: vedno, nikoli ali samodejno, kadar naprava varčuje s podatki ali ima počasno povezavo.
function liteActive() {
  const mode = state.student?.settings?.data_mode || "auto";
  if (mode !== "auto") return mode === "lite";
  const c = navigator.connection;
  return !!(c && (c.saveData || /(^|-)2g$/.test(c.effectiveType || "")));
}
function applyLite() {
  const on = liteActive();
  document.documentElement.classList.toggle("lite", on);
  localStorageSet("evklid.lite", on ? "1" : "0"); // za theme.js ob naslednjem odprtju
}
const serverVersion = () =>
  fetch("/healthz/stanje", { cache: "no-store" })
    .then((r) => jsonAliNic(r))
    .then((s) => (pageApp ? s?.datoteke : s?.razlicica) || null)
    .catch(() => null);
const unsentText = () =>
  [...document.querySelectorAll("textarea, input[type=text], input[type=search], input:not([type])")].some(
    (el) => el.offsetParent !== null && !el.readOnly && el.value.trim() && el.value !== el.defaultValue,
  );
// Service worker pobriše kopije stare različice (public/sw.js »app-stale«), da osvežitev ne dobi znova stare strani.
function dropStaleCopies(v) {
  const sw = navigator.serviceWorker?.controller;
  if (!sw) return Promise.resolve();
  return new Promise((done) => {
    const ch = new MessageChannel();
    ch.port1.onmessage = () => done();
    setTimeout(done, 1500);
    sw.postMessage({ type: "app-stale", app: v }, [ch.port2]);
  });
}
// once: osveži samo, če ta zavihek za to različico še ni bil osvežen (brez zanke osveževanja). Oznaka se zapiše
// šele tik pred osvežitvijo, ko so tekmovanje in neposlano besedilo že preverjeni (pregled B2 P2-1).
const RELOADED = "evklid.osvezeno";
// Pola na čas v fazi pisanja (public/pole/our-paper.js) je delo kot tekmovanje: osvežitev bi jo zaprla, ura pa teče (AUDIT-139).
const simWriting = () => ourMod.now()?.simWriting?.() || false;
// Oznaka pole na čas, ki je bila odprta ob osvežitvi (isti ključ kot SIM_OPEN v public/vaja/vadnica.js): samo z njo se ob
// zagonu vadnica naloži za obnovo pole.
const simMarked = () => {
  try {
    return !!sessionStorage.getItem("evklid.pola-na-cas");
  } catch {
    return false;
  }
};
async function reloadIfNewer(once = false) {
  const busy = () => state.contestTimer || unsentText() || simWriting();
  if (!appVersion || busy()) return;
  const shot = shotMod ? null : loadShot(); // vzporedno s klicem različice (posnetek ob pagehide)
  const v = await serverVersion();
  // Med klicem je lahko začel pisati (B4).
  if (!v || v === appVersion || busy()) return;
  try {
    if (once && sessionStorage.getItem(RELOADED) === v) return;
  } catch {
    return; // brez sessionStorage ne tvegamo zanke
  }
  if (pageApp) await dropStaleCopies(v);
  // Posnetek tega zaslona se zapiše ob pagehide (saveSnapshot): modul mora biti že naložen (največ 1,5 s čakanja).
  if (!shotMod && shot) await Promise.race([shot, new Promise((ok) => setTimeout(ok, 1500))]);
  if (busy()) return;
  // Brez reg.update(): osvežitev sama preveri sw.js; klic med že tekočo namestitvijo je v Chromiumu zataknil novi
  // service worker ali izgubil osvežitev (pregled B2 P2-4).
  try {
    if (once) sessionStorage.setItem(RELOADED, v); // šele tik pred osvežitvijo
    // Nova stran ob tej osvežitvi pokaže posnetek tega zaslona, čeprav je iz prejšnje različice (public/zacetek.js
    // PRENOS): sicer se je po vsaki objavi zaslon izpraznil v okostje in nato izrisal znova (j 16. 11. 2026, utripanje).
    sessionStorage.setItem(ZACETEK?.PRENOS || "evklid.posnetek-prenos", "1");
  } catch {}
  location.reload();
}
// Stara stran iz predpomnilnika (npr. počasno omrežje), strežnik pa že ima novo različico: osvežimo takoj, preden
// učenec odpre zaslon, ki bi naložil modul nove različice. Do osvežitve service worker tej strani daje lene module
// njene različice (sporočilo »page-app«, public/sw.js).
const reloadOnceFor = () => reloadIfNewer(true);
// Service worker izve, katero različico izvaja ta stran (ob zagonu in ob vsaki menjavi service workerja).
const tellPage = () => pageApp && navigator.serviceWorker?.controller?.postMessage({ type: "page-app", app: pageApp });

// Pasica brez povezave na učni poti in pošiljanje odgovorov, ko se povezava vrne.
function syncOfflineBanner() {
  const box = $("#offline-banner");
  if (!box || !state.student) return;
  const sid = state.student.id;
  const off = !navigator.onLine || serverIsDown || serverUpdating;
  const n = packTaskCount(sid);
  const pending = pendingCount(sid);
  box.hidden = !off && !pending;
  // internet deluje, strežnik pa se ravno znova zaganja (objava nove različice)
  const updating = serverUpdating && navigator.onLine !== false;
  box.innerHTML = updating
    ? `${icon("refresh-cw")}<span>${t("off.updating")}</span>`
    : off
    ? `${icon("wifi-off")}<span>${n ? t("off.banner", { n }) : t("off.bannerEmpty")}</span>`
    : `${icon("refresh-cw")}<span>${t("off.pending", { n: pending })}</span>`;
}
async function sendOffline() {
  if (!state.student || !navigator.onLine) return;
  const out = await syncOffline(api, state.student.id).catch(() => null);
  if (out?.synced) {
    toast(t("off.synced", { n: out.synced }), "cloud-upload");
    refreshXp().catch(() => null);
  }
  syncOfflineBanner();
}

// ---------- nastavitve ----------

// Izbira predmeta: OŠ in SŠ matematika, fizika, kemija; fakulteta predmeti iz predmetnika
// izbrane smeri in letnika (in izbirni predmeti).
function fillSubjectOptions() {
  const f = $("#settings-form");
  const uni = f.educational_track.value === "UNIVERZA";
  $("#subject-row").hidden = uni;
  $("#course-row").hidden = !uni;
  if (uni) return fillCourseOptions();
  const prev = f.subject.value || state.student?.settings?.subject;
  const list = schoolSubjectsFor(f.educational_track.value, f.curriculum_level.value, isRegional(f.school_system.value));
  // Predmet, ki ga razred nima: fizika, kemija ali biologija v 6./7. → naravoslovje, naravoslovje v 8. → fizika.
  const want = list.includes(prev) ? prev : ["FIZ", "KEM", "BIO"].includes(prev) && list.includes("NAR") ? "NAR" : prev === "NAR" || prev === "BIO" ? "FIZ" : "MAT";
  f.subject.innerHTML = subjectOptions(null, want, list);
  if (![...f.subject.options].some((o) => o.value === want)) f.subject.selectedIndex = 0;
}

const courseCache = new Map(); // program → predmeti po letnikih (/api/paths?program=)
let courseReq = 0;
// Predmeti študijskega programa za letnik: predmeti letnika in izbirni predmeti (Nastavitve in meni profila).
async function courseChoices(program, level) {
  if (!courseCache.has(program)) courseCache.set(program, await api(`/api/paths?program=${encodeURIComponent(program)}`).catch(() => []));
  const list = courseCache.get(program);
  const year = Number((String(level).match(/([1-4])/) || [])[1]) || 1;
  // Letnik brez predmetov (moduli): zadnji letnik s predmeti, kot na učni poti.
  const years = [...new Set(list.filter((c) => c.year).map((c) => c.year))].filter((y) => y <= year);
  const y = years.length ? Math.max(...years) : null;
  return { y, mine: list.filter((c) => c.year === y), elect: list.filter((c) => c.elective) };
}
const courseName = (c) => c.label.replace(/ \([^)]*\)$/, "");
const currentCourse = (mine, elect, s) =>
  [...mine, ...elect].some((c) => c.key === s.study_course) ? s.study_course : (mine.find((c) => c.subject === s.subject) || mine[0] || elect[0])?.key;

// Menjava predmeta iz menija profila (zgoraj desno, na vsakem zaslonu), ne le v Nastavitvah.
async function subjectChoices() {
  const s = state.student?.settings || {};
  if (!isUni(s)) {
    const list = schoolSubjectsFor(s.educational_track, s.curriculum_level, isRegional(s.school_system));
    return [{ items: list.map((k) => ({ id: k, label: SUBJECT_NAMES[k], current: k === s.subject })) }];
  }
  if (!s.study_program) return [];
  const { y, mine, elect } = await courseChoices(s.study_program, s.curriculum_level);
  const cur = currentCourse(mine, elect, s);
  const items = (list) => list.map((c) => ({ id: c.key, subject: c.subject, label: courseName(c), current: c.key === cur }));
  return [
    { label: y ? t("path.year", { n: y }) : null, items: items(mine) },
    { label: t("path.electives"), items: items(elect) },
  ].filter((g) => g.items.length);
}
async function pickSubject(item) {
  const uni = isUni(state.student.settings);
  const settings = uni ? { study_course: item.id, subject: item.subject || state.student.settings.subject } : { subject: item.id, study_course: "" };
  // Optimistično (j 6. 11. 2026: odziven Evklid): izbira, glava in obvestilo takoj, shranjevanje na strežnik
  // v ozadju (meni se zapre brez čakanja). Podatke zaslona naložimo po shranjevanju (strežnik jih bere po
  // shranjenem predmetu); ob napaki se vrne prejšnji predmet in pokaže napaka.
  const prev = state.student;
  const save = api(`/api/students/${prev.id}`, { method: "PUT", body: { settings } });
  studentUpdated({ ...prev, settings: { ...prev.settings, ...settings } });
  toast(`${t("set.subject")}: ${item.label}`, "check");
  save.then(
    (updated) => {
      studentUpdated(updated);
      if (state.student?.id !== prev.id) return;
      // Odprt zaslon pokaže novi predmet.
      if (currentView === "path") loadPath();
      else if (currentView === "uci") showUci(); // učbenik, poskusi in 3D svet po novem predmetu
      else if (currentView === "me") renderMe();
      else if (currentView === "exams") loadExams();
      else if (currentView === "competition") regionalExams() ? loadExams() : loadCompetition();
      else if (currentView === "cards") showFlashcards();
    },
    (err) => {
      if (state.student?.id === prev.id) studentUpdated({ ...state.student, settings: prev.settings });
      toast(err?.message || String(err));
    },
  );
}

async function fillCourseOptions() {
  const f = $("#settings-form");
  const program = f.study_program.value;
  const sel = f.study_course;
  if (!program) return (sel.innerHTML = "");
  const req = ++courseReq;
  const { y, mine, elect } = await courseChoices(program, f.curriculum_level.value);
  if (req !== courseReq) return; // medtem je bil izbran drug program
  const s = state.student?.settings || {};
  const prev = [...mine, ...elect].some((c) => c.key === sel.value) ? sel.value : currentCourse(mine, elect, s);
  const opt = (c) => `<option value="${c.key}" data-subject="${c.subject}"${c.key === prev ? " selected" : ""}>${escapeHtml(courseName(c))}</option>`;
  sel.innerHTML =
    (mine.length ? `<optgroup label="${escapeHtml(t("path.year", { n: y }))}">${mine.map(opt).join("")}</optgroup>` : "") +
    (elect.length ? `<optgroup label="${escapeHtml(t("path.electives"))}">${elect.map(opt).join("")}</optgroup>` : "");
}

// Narečje inštruktorja: možnosti za jezik pogovora; brez možnosti je vrstica skrita.
function fillDialectOptions(f, s) {
  const list = dialectsFor(s.language);
  $("#dialect-row").hidden = !list.length;
  f.dialect.innerHTML = [`<option value="">${escapeHtml(t("set.dialectStd"))}</option>`, ...list.map((d) => `<option value="${d.id}">${escapeHtml(d.name)}</option>`)].join("");
  f.dialect.value = list.some((d) => d.id === s.dialect) ? s.dialect : "";
}

function fillLevelOptions() {
  fillSubjectOptions();
  fillGoalFields();
}
// Cilj, datum in dnevni opomnik (cilji so odvisni od šole: NPZ v OŠ, matura v SŠ, izpit na fakulteti).
function fillGoalFields(fresh = false) {
  const box = $("#settings-goal");
  const f = $("#settings-form");
  if (!box || !state.student) return;
  const base = fresh || !box.innerHTML ? state.student.settings : { ...state.student.settings, ...readGoalFields(box) };
  box.innerHTML = goalFieldsHtml({ ...base, educational_track: f.educational_track.value || base.educational_track, school_system: f.school_system.value || base.school_system }, { withReminder: true, idPrefix: "set-goal" });
  wireGoalFields(box);
}

// Izbira šole po korakih (OŠ/SŠ/fakulteta → … → letnik).
let levelPicker = null;

// Kartica »Izbriši profil« nosi ime trenutnega profila (tudi po preimenovanju v Nastavitvah).
function fillDeleteCard() {
  const name = state.student.name;
  $("#delete-student-text").textContent = t("set.deleteText", { name });
  $("#delete-student").textContent = t("set.deleteStudent", { name });
}

async function fillSettingsForm() {
  const f = $("#settings-form");
  const s = state.student.settings;
  fillCornerSummary();
  f.name.value = state.student.name;
  fillDeleteCard();
  const programs = await loadPrograms(api);
  f.personality_setting.value = s.personality_setting;
  f.gender.value = s.gender || "";
  f.data_mode.value = s.data_mode || "auto";
  f.games.checked = !gamesOn(s);
  f.detailed.value = s.detailed ? "1" : "0";
  f.querySelector("[data-detailed]").setAttribute("aria-checked", String(!!s.detailed));
  f.xp_goal.value = String(s.xp_goal || 50);
  fillDialectOptions(f, s);
  f.subject.innerHTML = subjectOptions(null, s.subject, schoolSubjectsFor(s.educational_track, s.curriculum_level, isRegional(s.school_system)));
  f.study_course.innerHTML = "";
  f.school_system.innerHTML = schoolSystemOptions(s.school_system || "SI");
  if (!levelPicker) {
    levelPicker = mountLevelPicker($("#settings-level"), f, { programs, settings: s, onChange: () => fillLevelOptions() });
    f.school_system.addEventListener("change", () => levelPicker.setSystem(f.school_system.value));
  } else levelPicker.set(s);
  f.querySelector(`input[name=solving_mode][value=${s.solving_mode}]`).checked = true;
  f.manual_weaknesses.value = state.student.manual_weaknesses.join(", ");
  fillGoalFields(true);
  fillLevelOptions();
  if (state.pickUniversity) {
    state.pickUniversity = false;
    levelPicker.set({ ...s, educational_track: "UNIVERZA", study_program: "", curriculum_level: "" });
    odpriNastavitev($("#settings-level")).scrollIntoView({ block: "center" });
  }
}

// ---------- nastavitve, ki jih spremeni inštruktor ----------

// Posodobljen profil (iz klepeta): stanje, zavihki, pot in odprte Nastavitve.
function studentUpdated(updated) {
  if (!updated || updated.id !== state.student?.id) return;
  const before = state.student.settings;
  const i = state.students.findIndex((s) => s.id === updated.id);
  if (i >= 0) state.students[i] = updated;
  state.student = updated;
  syncCompetitionTab();
  applyLite();
  leaveHiddenGames();
  refreshProfileButton();
  renderState(null);
  if (before.goal !== updated.settings.goal || before.games !== updated.settings.games) renderGoal(); // bližnjici po cilju na Učni poti
  if (ideasKey(before) !== ideasKey(updated.settings)) refreshIdeas(); // predlogi v praznem klepetu po novem razredu, ravni, predmetu
  if (levelChanged(before, updated.settings) || before.subject !== updated.settings.subject || before.study_course !== updated.settings.study_course) {
    state.pathKey = null;
    refreshModes(); // številki na gumbih Ponavljanje in Kartice za novi predmet
  }
  const up = stageUp(before, updated.settings);
  if (up) state.welcome = { stage: up };
  if (!$("#view-settings").hidden) fillSettingsForm();
  fillCornerSummary();
  if (before.xp_goal !== updated.settings.xp_goal) refreshXp().catch(() => null); // dnevni cilj spremenil inštruktor
}

// Kotiček zanimanj v Nastavitvah: kratek seznam izbranih tem in gumb za vprašalnik.
function fillCornerSummary() {
  const el = $("#corner-summary");
  if (!el || !state.student) return;
  // Kotiček (corner.js) se naloži po prvem izrisu; Nastavitve, odprte prej, dobijo povzetek ob njegovem prihodu.
  const povzetek = (m) => state.student && (el.textContent = m.interestsSummary(state.student.settings) || t("set.cornerNone"));
  const m = cornerMod.now();
  if (m) povzetek(m);
  else cornerMod.load().then(povzetek).catch(() => {});
}

// Gumb »Da, spremeni« pod predlogom inštruktorja (šola, razred/letnik, program).
async function confirmChatProposal(settings) {
  const updated = await api(`/api/students/${state.student.id}`, { method: "PUT", body: { settings } });
  studentUpdated(updated);
  toast(t("chat.setDone"), "check");
}

// ---------- prehod v višji razred / letnik ----------

const levelChanged = (a, b) => ["educational_track", "curriculum_level", "study_program", "school_system"].some((k) => a?.[k] !== b?.[k]);

function clearLevelCard() {
  const box = $("#level-card");
  box.hidden = true;
  box.innerHTML = "";
  state.levelChecked = null;
  state.welcome = null;
}

async function showLevelCard() {
  const box = $("#level-card");
  const sid = state.student?.id;
  if (!sid) return;
  if (state.welcome) {
    const { stage } = state.welcome;
    state.welcome = null;
    const r = await api(`/api/students/${sid}/level-up`).catch(() => ({ premium: true }));
    renderWelcome(box, { stage, premium: r.premium, offers: r.offers, accounts: accountsOn(), onAccount: () => $("#account-tab").click() });
    return;
  }
  if (!box.hidden || state.levelChecked === sid) return;
  state.levelChecked = sid;
  const r = await api(`/api/students/${sid}/level-up`).catch(() => null);
  if (!r?.suggestion || state.student?.id !== sid) return;
  renderSuggestion(box, { studentId: sid, suggestion: r.suggestion, onApply: (s) => applyLevel(s.settings), onChoose: chooseUniversity });
}

// En klik: nov razred ali letnik.
async function applyLevel(settings) {
  const before = state.student.settings;
  const updated = await api(`/api/students/${state.student.id}`, { method: "PUT", body: { settings } });
  state.students[state.students.findIndex((s) => s.id === updated.id)] = updated;
  state.student = updated;
  syncCompetitionTab();
  state.pathKey = null;
  const up = stageUp(before, updated.settings);
  if (up) state.welcome = { stage: up };
  else toast(t("path.levelNow", { level: levelLabel(updated.settings.curriculum_level, updated.settings.school_system) }), "circle-arrow-up");
  showView("path");
}

// Iz srednje šole na fakulteto: izbira univerze, fakultete in programa v Nastavitvah.
function chooseUniversity() {
  state.pickUniversity = true;
  showView("settings");
}

export { liteActive, applyLite, serverVersion, unsentText, simMarked, reloadIfNewer, reloadOnceFor, tellPage, syncOfflineBanner, sendOffline, subjectChoices, pickSubject, levelPicker, fillDeleteCard, fillSettingsForm, studentUpdated, confirmChatProposal, levelChanged, clearLevelCard, showLevelCard };
