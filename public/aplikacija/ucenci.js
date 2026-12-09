// Učenci: profili, izbira profila, prvi koraki, prenesena pola.
// Del public/app.js (vstopni modul): samo deklaracije, brez kode, ki se izvede ob nalaganju; app.js jih uvozi in kliče.
import { paperTask, isUni, state, ZACETEK, zagonIzbira } from "../app.js";
import { accountsOn, openAddChild, openProfileLock, renderAccount } from "../racun/account.js";
import { t, currentLang, currentRegion, setLanguage, deviceRegion } from "../i18n-osnova.js";
import { currentSource } from "../strani/vir.js";
import { refreshBubble, floatingViews } from "../okna.js";
import { loadPrograms } from "../profil/programs.js";
import { mountLanguageCard } from "../profil/language.js";
import { mountLevelPicker, schoolSystemOptions } from "../profil/level-picker.js";
import { onbGoal } from "../napredek/goal.js";
import { paperLabel } from "../exam-papers.js";
import { refreshProfileButton } from "../racun/profile-menu.js";
import { renderFeedbackCard } from "../pilot/feedback.js";
import { saveStudents } from "../offline.js";
import { systemForCountry } from "../regions.js";
import { showGames, leaveGames, showScan, showLab, loadPilot, loadLeague, loadPaperViewer } from "./zasloni.js";
import { $, api } from "./api.js";
import { showView, dropOtherShot, initView, renderMe } from "./pogledi.js";
import { loadConversations, renderEmptyChat, chatKeepId, openConversation } from "./pogovori.js";
import { chatDraftRestore, autoGrow, clearImage } from "./sporocila.js";
import { applyLite, sendOffline, fillSettingsForm, clearLevelCard } from "./nastavitve.js";
import { loadProgress, toast, escapeHtml, localStorageGet, localStorageSet, refreshXp } from "./napredek.js";
import { siExams, leaveHiddenGames, syncCompetitionTab, nalogaPole, maybeTour } from "./nacini.js";

// ---------- učenci ----------

async function loadStudents(selectId) {
  state.students = await api("/api/students");
  saveStudents(state.students);
  if (!state.students.length) {
    if (accountsOn()) return openAddChild(); // otroka doda starš s soglasjem
    state.students = [await onboard()];
  }
  const sel = $("#student-select");
  sel.innerHTML = state.students.map((s) => `<option value="${s.id}">${escapeHtml(s.name)}</option>`).join("");
  const saved = Number(selectId ?? localStorageGet("studentId"));
  const pick = state.students.find((s) => s.id === saved) || state.students[0];
  sel.value = pick.id;
  await selectStudent(pick.id);
}

// Nov profil: ime in izbira šole po korakih (OŠ / SŠ / fakulteta → … → letnik).
async function onboard(name = "") {
  const programs = await loadPrograms(api);
  // Privzeti šolski sistem po državi naprave (Indija → CBSE, Nigerija → JSS/SS …), sicer Slovenija.
  const defaultSystem = systemForCountry(deviceRegion());
  const box = $("#view-onboard");
  box.innerHTML = `
    <form id="onboard-form" class="card form">
      <h1>${t("onb.hello")}</h1>
      <p class="muted">${t("onb.text")}</p>
      <div class="onb-lang"></div>
      <label>${t("onb.name")} <input name="name" maxlength="40" required placeholder="${escapeHtml(t("onb.namePh"))}" value="${escapeHtml(name)}"></label>
      <fieldset class="level-field">
        <legend>${t("set.school")}</legend>
        <label class="system-field"><span>${t("set.system")}</span>
          <select name="school_system">${schoolSystemOptions(defaultSystem)}</select>
        </label>
        <div class="level-picker"></div>
        <input type="hidden" name="educational_track">
        <input type="hidden" name="study_program">
        <input type="hidden" name="curriculum_level">
      </fieldset>
      <fieldset class="goal-field">
        <legend>${t("goal.title")}</legend>
        <small class="muted">${t("goal.note")}</small>
        <div class="goal-box"></div>
      </fieldset>
      <p class="form-error" hidden></p>
      <button class="primary big" type="submit">${t("common.start")}</button>
      ${state.student ? `<button type="button" class="ghost" data-onb-cancel>${t("cards.cancel")}</button>` : ""}
    </form>`;
  const f = $("#onboard-form");
  mountLanguageCard(f.querySelector(".onb-lang"), { compact: true });
  // Cilj in datum: vprašamo samo tokrat (izbira ciljev je odvisna od šole).
  const goal = onbGoal(f.querySelector(".goal-box"), f);
  const picker = mountLevelPicker(f.querySelector(".level-picker"), f, { programs, settings: { school_system: defaultSystem }, onChange: goal.draw });
  f.school_system.addEventListener("change", () => {
    picker.setSystem(f.school_system.value);
    goal.draw();
  });
  showView("onboard");
  document.body.classList.add("onboarding");
  return new Promise((resolve) => {
    let busy = false; // ob počasni povezavi večkratni pritisk ne sme ustvariti več učencev
    // Dodajanje profila iz Nastavitev se da preklicati (brez tega ni bilo poti nazaj).
    f.querySelector("[data-onb-cancel]")?.addEventListener("click", () => {
      document.body.classList.remove("onboarding");
      resolve(null);
    });
    f.addEventListener("submit", async (e) => {
      e.preventDefault();
      if (busy) return;
      const err = f.querySelector(".form-error");
      if (!picker.complete()) {
        err.textContent = t("onb.finish");
        err.hidden = false;
        return;
      }
      const track = f.educational_track.value;
      const settings = {
        school_system: f.school_system.value,
        educational_track: track,
        study_program: f.study_program.value,
        curriculum_level: f.curriculum_level.value,
        language: currentLang(),
        region: currentRegion(),
        ...goal.read(),
      };
      if (track === "UNIVERZA") settings.subject = programs.find((p) => p.id === settings.study_program)?.mainSubject || "MAT";
      const btn = f.querySelector('button[type="submit"]');
      busy = true;
      btn.disabled = true;
      err.hidden = true;
      let s;
      try {
        s = await api("/api/students", { method: "POST", body: { name: f.name.value, settings, vir: currentSource() } });
      } catch (ex) {
        err.textContent = ex.body?.code === "ime_neprimerno" ? t("set.nameBad") : ex.message; // #754
        err.hidden = false;
        busy = false;
        btn.disabled = false;
        return;
      }
      document.body.classList.remove("onboarding");
      resolve(s);
    });
  });
}
async function selectStudent(id) {
  const target = state.students.find((s) => s.id === Number(id));
  // Vsak profil ima svoje geslo (z računi): zaklenjen profil najprej odklenemo, profil brez gesla ga dobi.
  // Uporabnik lahko namesto tega izbere drug profil; seznam se nato naloži znova (stanje zaklepa profilov se je lahko spremenilo).
  // Brez povezave s strežnikom (shranjena kopija) računi niso vklopljeni: odpremo profil za vadbo brez gesla,
  // zaklenjenega pa ne (zanj ni shranjenih nastavitev).
  if (target?.locked || (target && accountsOn() && target.needs_password)) ZACETEK?.pozabi?.(); // zaklenjen profil: posnetek njegovega zaslona izgine
  if (target && accountsOn() && (target.locked || target.needs_password)) return loadStudents(await openProfileLock(target, state.students));
  if (target?.locked) {
    const open = state.students.find((s) => !s.locked);
    // Vsi profili zaklenjeni: brez strežnika ni kaj odpreti; ob zagonu bootFailed pokaže »ni dosegljiva« in počaka.
    if (!open) throw new Error(t("lock.offline"));
    $("#student-select").value = open.id;
    return selectStudent(open.id);
  }
  dropOtherShot(target?.id); // menjava profila: posnetek zaslona prejšnjega profila izgine takoj
  if (target) ZACETEK?.znova?.(); // izbran odklenjen profil: zapis zadnjega zaslona in posnetka spet velja
  // Natipkano vprašanje in fotografija prejšnjega profila ne ostaneta v polju (in se ne shranita kot osnutek drugega
  // profila); osnutek novega profila vrne chatDraftRestore spodaj.
  if (state.student && target && state.student.id !== target.id) {
    $("#input").value = "";
    clearImage();
    autoGrow();
  }
  state.student = target;
  state.aiOut = false; // delež drugega profila ne skrije »Razloži podrobneje« (osveži ga naslednji odgovor)
  keptPaper = null;
  nalogaPole?.pozabi(); // izbrani izvirniki pol (public/naloga-pole/klepet.js) so od prejšnjega profila
  state.paperCtx = null; // skrit kontekst pole ne gre v pogovor drugega profila
  state.ucniKontekst = null;
  state.chatReturn = null; // ne vrnitev v poskus ali 3D drugega profila (pregled 2, #963)
  // Jezik je del profila: ob menjavi učenca se vmesnik preklopi v njegov jezik (stran se naloži znova).
  const want = state.student.settings.language;
  if (want && want !== currentLang()) {
    localStorageSet("studentId", state.student.id);
    if (setLanguage(want)) return;
  }
  syncCompetitionTab();
  applyLite();
  refreshBubble(); // premična okna zavihkov, ki jih ta profil nima (NPZ in matura, Tekmovanja), se zaprejo
  localStorageSet("studentId", state.student.id);
  leaveHiddenGames(); // »Skrij igre« novega profila
  // Igre (glavni pogled ali okno): igra, kovanci in videz po stopnji prejšnjega profila ne ostanejo.
  if (!$("#view-games").hidden) {
    leaveGames();
    showGames();
  }
  sendOffline();
  state.conversationId = null;
  // Učna pot novega profila takoj, hkrati s seznamom pogovorov (prej šele za njim: dva čakanja strežnika zapored).
  state.pathKey = null;
  state.modes = null; // »Nadaljuj z učenjem« in goNew ne smeta pokazati naslednje teme prejšnjega profila
  clearLevelCard();
  maybeTour.done = false; // vodič je za vsak profil posebej (settings.tour_version)
  refreshProfileButton();
  // Ob zagonu Učno pot pokaže start (showView takoj za izbiro profila): brez dvojnega izrisa poti pred prvim prikazom.
  if (!zagonIzbira && (!$("#view-path").hidden || !$("#view-topic").hidden)) showView("path");
  await loadConversations();
  // Nov pogovor ob odprtju (j 2026-11-14): zadnji pogovor samo, če je bil učenec v inštruktorju pred manj kot 10 min.
  const keep = chatKeepId();
  if (keep) await openConversation(keep, { mark: false });
  else renderEmptyChat();
  chatDraftRestore(); // osnutek po osvežitvi strani ali »Nadaljuj tukaj«
  if (!$("#view-settings").hidden) fillSettingsForm();
  if (!$("#view-progress").hidden) loadProgress();
  if (!$("#view-me").hidden) renderMe(); // pregled (aktivnost, testi) novega profila
  if (!$("#view-league").hidden) loadLeague(state.student.id);
  if (!$("#view-scan").hidden) showScan(); // naloga prejšnjega profila ne ostane na zaslonu
  if (!$("#view-lab").closest("[hidden]")) showLab(); // zaklep in vrstni red poskusov sta po profilu
  // Tekmovanja, Izpiti ter NPZ in matura: izbira in rezultati prejšnjega profila ne ostanejo na zaslonu.
  state.examKey = state.compKey = null;
  state.examRaven = null;
  if (!$("#view-exams").hidden) showView(siExams() ? "exams" : "path");
  if (!$("#view-competition").hidden) showView(isUni(state.student.settings) ? "path" : "competition");
  // Drugi pogledi v premičnih oknih pokažejo podatke novega profila (zgornji so se že osvežili).
  for (const v of floatingViews()) if (!["settings", "progress", "league", "scan", "path", "exams", "competition", "games"].includes(v)) v === "account" ? renderAccount() : initView(v);
  refreshProfileButton();
  refreshXp();
  loadPilot(); // naloge za člane pilota (vrstica v Jaz, obvestilo ob prvi prijavi)
  // Vprašalnik zanimanj in vodič prideta šele po prvi rešeni nalogi, na Učni poti (maybeIntro, j 15. 11. 2026).
  state.interestsAsk = null;
  renderFeedbackCard(); // kartica mnenja šele od drugega dne profila
}

// ---------- načini učenja (spodnja vrstica) ----------
// Prenesena pola ostane v pomnilniku (ta seja, ta učenec): po »Pomoč pri tej nalogi« jo »Odpri preneseno polo« pri isti
// poli odpre znova pri isti strani, brez ponovne izbire datoteke. Zapiranje pole ali menjava profila jo pozabi.
let keptPaper = null;
function openLocalPaper(entry, file, subjectName, page = 0, task = "") {
  const key = paperLabel(entry, subjectName);
  const sid = state.student.id;
  loadPaperViewer().then(({ openPaperViewer }) => openPaperViewer(file, {
    title: key,
    page,
    task,
    onClose: () => (keptPaper = null),
    onHelp: (task) => {
      keptPaper = { sid, key, file, page: task.page };
      paperTask(entry, subjectName, task);
    },
  }), () => toast(t(navigator.onLine === false ? "off.noConnection" : "off.serverBusy"))); // modul se ni naložil (naslednjič ?r=)
}

export { loadStudents, onboard, selectStudent, keptPaper, openLocalPaper };
