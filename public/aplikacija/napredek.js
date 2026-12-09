// Napredek, cilj, pomožne funkcije in učna pot.
// Del public/app.js (vstopni modul): samo deklaracije, brez kode, ki se izvede ob nalaganju; app.js jih uvozi in kliče.
import { openMsgReport, nextPractice, state, LEVEL_NAMES, COMP_LEVEL_NAMES } from "../app.js";
import { PACES, DEFAULT_PACE } from "../klepet/pace.js";
import { xpStatsHtml, paintBadge, celebrateXp } from "../napredek/xp-fx.js";
import { goalLineHtml, goalName, countdown, hasGoal, reminderDue, reminderCardHtml } from "../napredek/goal.js";
import { gamesOn } from "../games/stage.js";
import { heatmapHtml, weeksHtml } from "../napredek/aktivnost.js";
import { icon } from "../icons.js";
import * as izris from "../napredek/zacetna.js";
import { jeFaks, jeSs, stopnja } from "../stopnja.js";
import { levelLabel } from "../profil/level-picker.js";
import { t } from "../i18n-osnova.js";
import { zdruzi } from "../datum.js";
import { openTopic } from "./zasloni.js";
import { $, api } from "./api.js";
import { paintMeLevel } from "./pogledi.js";
import { send, autoGrow } from "./sporocila.js";
import { refreshModes, regionalExams, siExams, tabbarFourth, setBack } from "./nacini.js";

// ---------- napredek ----------

// Cilj: vrstica na Učni poti, značka v zgornji vrstici in dnevni opomnik (public/napredek/goal.js, OPOMNIK_URA).
function goalLevelText(st) {
  return [jeFaks(st) ? t("lp.uni") : jeSs(st) ? t("lp.ss") : t("lp.os"), levelLabel(st.curriculum_level, st.school_system)].filter(Boolean).join(" ");
}
// Gumb cilja v zgornji vrstici (od 1440 px): cilj in odštevanje (datum je v vrstici na Učni poti). Ko je zgoraj zavihek
// »Matura« ali »NPZ« (UX-111), gumb ne ponovi istega napisa z drugim dejanjem (UX-172, 2. 12. 2026): kaže le
// odštevanje, brez datuma se skrije (cilj se spremeni v vrstici na Učni poti); ime cilja ostane v namigu in za bralnik.
function renderGoalChip() {
  const s = state.student?.settings;
  const chip = $("#goal-chip");
  if (!s || !hasGoal(s)) return void (chip.hidden = true);
  const zavihek = tabbarFourth() === "exams";
  const dni = countdown(s.goal_date);
  chip.hidden = zavihek && !dni;
  chip.querySelector("b").textContent = zavihek ? dni : zdruzi([goalName(s.goal), dni]);
  chip.title = zdruzi([goalName(s.goal), dni, t("goal.change")]);
  chip.setAttribute("aria-label", chip.title);
}

function renderGoal() {
  const st = state.student;
  if (!st) return;
  const s = st.settings;
  const line = $("#goal-line");
  line.hidden = !hasGoal(s);
  if (hasGoal(s)) line.innerHTML = goalLineHtml(st, goalLevelText(s), s.goal == "matura");
  renderGoalChip();
  const rem = $("#goal-reminder");
  rem.innerHTML = opomnikDanes(st) ? reminderCardHtml(st) : izris.maturaPonudbaHtml(t, s);
  rem.hidden = !rem.innerHTML;
  renderGoalModes();
}

// Domači zaslon po cilju: dve bližnjici na Učni poti, pri NPZ, maturi, tekmovanju in izpitu nad načini učenja
// (public/napredek/goal-data.js → goalShortcuts). Videz je isti kot pri načinih; vse ostane dosegljivo tudi v meniju.
// Cilj »test« premakne Pripravo na test na prvo mesto; ob drugem cilju gre nazaj pred svojega prejšnjega soseda.
// Le ta gumb, da ostane red, ki ga je učenec nastavil s potegom (public/vrstice.js).
let testModeNext; // undefined: ni premaknjen; sicer gumb (ali null = konec), pred katerim je bil
function renderGoalModes() {
  const st = state.student;
  const box = $("#goal-modes");
  const bar = $("#modebar");
  if (!st || !box || !bar) return;
  const s = st.settings;
  const { first, list } = izris.goalModes(s, { level: stopnja(s), games: gamesOn(s), siExams: siExams(), regionalExams: regionalExams() });
  box.innerHTML = izris.goalModesHtml(t, list);
  box.hidden = !list.length;
  if (first) bar.before(box);
  else bar.after(box);
  const test = bar.querySelector('[data-mode="test"]');
  if (!test) return;
  if (s.goal === "test" && testModeNext === undefined && bar.firstElementChild !== test) {
    testModeNext = test.nextElementSibling;
    bar.prepend(test);
  } else if (s.goal !== "test" && testModeNext !== undefined) {
    if (testModeNext?.parentElement === bar && testModeNext !== test) testModeNext.before(test);
    else bar.append(test);
    testModeNext = undefined;
  }
}
// Kartica opomnika ne na dan, ko je učenec že zbral XP (state.xp.today; refreshXp jo ob prvem XP skrije).
function opomnikDanes(st) {
  return reminderDue(st, new Date(), { vadil: state.xp?.sid === st.id && state.xp.today > 0 });
}

async function loadProgress() {
  const st = state.student;
  const pg = $("#prog-goal");
  pg.hidden = !hasGoal(st.settings);
  if (hasGoal(st.settings))
    pg.innerHTML = `<div class="goal-line">${goalLineHtml(st, goalLevelText(st.settings))}</div>${
      st.settings.goal_reminder && st.settings.goal_date ? `<div class="goal-reminder preview">${reminderCardHtml(st, { preview: true })}</div>` : ""
    }`;
  const p = await api(`/api/students/${state.student.id}/progress`);
  import("../napredek/vrzeli.js").then((m) => m.narisiVrzeli(state.student.id, { vadi: (id) => (setBack("path"), openTopic(id).then((x) => !x && $("#t-practice") && nextPractice())) })).catch(() => {}); // »Kaj še ne znam« (P1-8)
  // Delovni list za doma iz šibkih tem (iz nalog v Vadnici; strežnik pove, če je zaklenjen).
  const sheetBtn = $("#weak-sheet");
  $("#weak-sheet-msg").hidden = true;
  api(`/api/students/${state.student.id}/gradiva/sibke`)
    .then((w) => (sheetBtn.hidden = !w.topics.length || w.locked))
    .catch(() => (sheetBtn.hidden = true));

  // Koledar aktivnosti čez zadnje leto in XP po tednih (public/napredek/aktivnost.js).
  $("#prog-heatmap").innerHTML = heatmapHtml(p.xpDays);
  $("#prog-weeks").innerHTML = weeksHtml(p.xpDays);

  // 30 stolpcev, en na dan (dnevi brez aktivnosti so prazni).
  const byDay = Object.fromEntries(p.activity.map((a) => [a.day, a]));
  const days = [...Array(30)].map((_, i) => {
    const d = new Date(Date.now() - (29 - i) * 86400000).toISOString().slice(0, 10);
    return byDay[d] || { day: d, turns: 0, errors: 0 };
  });
  const max = Math.max(1, ...days.map((a) => a.turns));
  $("#prog-turns").hidden = !p.activity.length; // koledar zgoraj že pokaže, da še ni aktivnosti
  $("#activity").innerHTML = p.activity.length
    ? days
        .map(
          (a) => `<div class="bar" style="height:${(a.turns / max) * 100}%" title="${t("prog.dayTitle", { day: a.day, turns: a.turns, errors: a.errors })}">
            <div class="err" style="height:${a.turns ? (a.errors / a.turns) * 100 : 0}%"></div></div>`,
        )
        .join("")
    : `<p class="muted">${t("prog.noActivity")}</p>`;

  $("#topic-rows").innerHTML = p.topics.length
    ? p.topics
        .map(
          (t) => `<tr><td>${t.subject ?? "–"}</td><td>${escapeHtml(t.topic)}</td><td>${t.turns}</td>
            <td class="${(t.weak ?? (t.rate >= 0.4 && t.turns >= 3)) ? "bad" : ""}">${t.errors} (${Math.round(t.rate * 100)} %)<span class="tp-bar" aria-hidden="true"><i style="width:${Math.round((1 - t.rate) * 100)}%"></i></span></td></tr>`,
        )
        .join("")
    : `<tr><td colspan="4" class="muted">${t("common.noData")}</td></tr>`;

  const FLAG_NAMES = { distress: t("flag.distress"), unsafe: t("flag.unsafe"), injection: t("flag.injection"), offtopic: t("flag.offtopic") };
  const flags = p.flags.filter((f) => f.flag !== "offtopic" && f.flag !== "photo"); // zavrnjena fotografija ni opozorilo za starše
  $("#flags-card").hidden = !flags.length;
  refreshXp();
  $("#flag-list").innerHTML = flags
    .map((f) => `<li>${t("prog.flagIn", { when: f.created_at.slice(0, 16), flag: FLAG_NAMES[f.flag] ?? f.flag, title: escapeHtml(f.title) })}</li>`)
    .join("");
}

// Pod odgovorom inštruktorja: koda sporočila (z njo najdemo sporočilo s posnetka zaslona,
// scripts/najdi-sporocilo.js) in »Prijavi napako« (server/pilot/reports.js, docs/varnost/krizni-nacrt.md).
function addMsgFoot(el, { id, code, reported }) {
  if (el.classList.contains("error") || el.querySelector(".msg-foot")) return;
  const foot = document.createElement("div");
  foot.className = "msg-foot";
  // Koda sporočila (#00YA, server/pilot/reports.js: z njo skrbnik najde sporočilo s posnetka zaslona) je samo v obrazcu
  // prijave, z napisom »Koda sporočila«; pod vsakim odgovorom je bila videti kot notranja številka (#792).
  if (code) foot.dataset.code = code;
  const done = () => {
    foot.querySelector(".msg-report")?.remove();
    const s = document.createElement("span");
    s.className = "rep-done";
    s.innerHTML = `${icon("check")}<span></span>`;
    s.lastChild.textContent = t("rep.done");
    foot.append(s);
  };
  if (reported) done();
  else {
    const b = document.createElement("button");
    b.type = "button";
    b.className = "ghost msg-report";
    b.innerHTML = `${icon("flag")}<span></span>`;
    b.lastChild.textContent = t("rep.btn");
    b.addEventListener("click", () => openReport(el, foot, b, id, done));
    foot.append(b);
  }
  el.appendChild(foot);
}

// Obrazec »Prijavi napako« pod odgovorom je v public/pilot/prijave.js (openMsgReport).
function openReport(el, foot, btn, id, done) {
  openMsgReport(el, foot, btn, id, done, { convId: state.conversationId, api, toast });
}

// Gumb »Razloži podrobneje« uporabi zmogljivejši (dražji) model samo na zahtevo.
function addDeepButton(el, wasDeep) {
  // Ponovna razlaga je vedno na voljo (tudi po ponovni razlagi); strežnik izbere najcenejši model.
  if (el.classList.contains("error") || el.querySelector(".deep-btn:not(.full-btn)")) return;
  document.querySelectorAll(".deep-btn:not(.full-btn)").forEach((x) => x.remove()); // samo pri zadnjem odgovoru
  if (state.aiOut) return; // 100 % deleža: inštruktor odgovarja v hitrem načinu, podrobne razlage ni
  const b = document.createElement("button");
  b.className = "deep-btn";
  b.type = "button";
  b.innerHTML = `${icon("search")} ${t("chat.deeper")}`;
  // Takojšen odziv (j 16. 11.): gumb je pritisnjen in onemogočen; če prejšnji odgovor še ni povsem zaključen
  // (state.sending), počaka nanj, namesto da bi se dotik izgubil. Nato napis »Pripravljam podrobnejšo razlago …«.
  b.addEventListener("click", () => {
    if (b.disabled || !$("#chat-off").hidden) return;
    b.disabled = true;
    b.classList.add("pressed");
    b.setAttribute("aria-busy", "true");
    const seq = state.sendSeq;
    const release = () => {
      b.disabled = false;
      b.classList.remove("pressed");
      b.removeAttribute("aria-busy");
    };
    const go = (tries = 0) => {
      if (!b.isConnected) return;
      // Vmes je učenec poslal novo sporočilo: podrobnejša razlaga prejšnjega odgovora ne gre več.
      if (state.sendSeq !== seq) return b.remove();
      if (state.sending && tries < 150) return setTimeout(() => go(tries + 1), 100);
      if (state.sending) return release(); // po 15 s tiho spet omogočen
      b.remove();
      send(t("chat.deeperMsg"), { deep: true });
    };
    go();
  });
  el.appendChild(b);
}

// »Pokaži celoten postopek«: strežnik ga ponudi po treh zaporednih korakih vodenja (način A) v istem pogovoru.
// Je enkratna prošnja: inštruktor pokaže celotno rešitev te naloge, nato se vrne v vodenje.
function addFullButton(el) {
  if (el.classList.contains("error") || el.querySelector(".full-btn")) return;
  document.querySelectorAll(".full-btn").forEach((x) => x.remove()); // samo pri zadnjem odgovoru
  const b = document.createElement("button");
  b.className = "deep-btn full-btn";
  b.type = "button";
  b.innerHTML = `${icon("list-checks")} ${t("chat.full")}`;
  b.addEventListener("click", () => {
    if (state.sending || !$("#chat-off").hidden) return;
    b.remove();
    send(t("chat.fullMsg"));
  });
  (el.querySelector(".deep-btn:not(.full-btn)") || el.lastElementChild)?.after(b);
  if (!b.isConnected) el.appendChild(b);
}

// Gumbi z izbirami (<<IZBIRE [...]>>, server/instruktor/meta.js): kratki odgovori pod zadnjim sporočilom. Tap pošlje
// odgovor kot učenčevo sporočilo (kot predlogi v praznem klepetu); če je učenec že kaj napisal, gre pred to besedilo.
function addChoices(el, choices) {
  if (el.classList.contains("error") || el.querySelector(".choice-row") || !Array.isArray(choices) || choices.length < 2) return;
  document.querySelectorAll(".choice-row").forEach((x) => x.remove()); // samo pri zadnjem odgovoru
  const row = document.createElement("div");
  row.className = "choice-row";
  row.setAttribute("role", "group");
  row.setAttribute("aria-label", t("chat.choices"));
  for (const c of choices.slice(0, 4)) {
    const b = document.createElement("button");
    b.type = "button";
    b.className = "secondary small choice-btn";
    b.dir = "auto";
    b.textContent = c;
    b.addEventListener("click", () => {
      // Med pošiljanjem ali ob izklopljenem klepetu tap ne sme izgubiti gumbov.
      if (state.sending || !$("#chat-off").hidden) return;
      const typed = $("#input").value.trim();
      row.remove();
      if (typed || state.image) {
        // Napisano besedilo in fotografija ostaneta: izbira gre pred besedilo, učenec pošlje sam.
        $("#input").value = typed ? `${c}, ${typed}` : c;
        autoGrow();
        $("#input").focus();
        return;
      }
      send(c);
    });
    row.append(b);
  }
  // Takoj za besedilom odgovora, pred »Razloži podrobneje« in nogo sporočila.
  const before = el.querySelector(":scope > .deep-btn, :scope > .graph-btn, :scope > .msg-foot");
  before ? before.before(row) : el.appendChild(row);
}

function toast(msg, ic = null) {
  const t = $("#toast");
  t.innerHTML = `${ic ? icon(ic) : ""}<span></span>`;
  t.querySelector("span").textContent = msg;
  t.hidden = false;
  t.dataset.at = Date.now();
  clearTimeout(toast.timer);
  toast.timer = setTimeout(() => (t.hidden = true), 3500);
}
// Obvestilo s prejšnjega zaslona ne ostane po menjavi pogleda; tisto, ki ga je pokazalo isto dejanje tik pred
// menjavo (npr. »Zdaj si v …« in nato Učna pot), ostane.
function hideOldToast() {
  const el = $("#toast"); // čas zapišejo vsi toast() (app.js, account.js, leagues.js)
  if (Date.now() - Number(el.dataset.at || 0) > 500) el.hidden = true;
}

// ---------- pomožno ----------

function escapeHtml(s) {
  return String(s).replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]);
}
function currentPace() {
  return PACES[localStorageGet("pace")] || PACES[DEFAULT_PACE];
}
function localStorageGet(k) {
  try {
    return localStorage.getItem(k);
  } catch {
    return null;
  }
}
function localStorageSet(k, v) {
  try {
    localStorage.setItem(k, v);
  } catch {}
}
function localStorageRemove(k) {
  try {
    localStorage.removeItem(k);
  } catch {}
}

// ---------- učna pot ----------
const isCompTopic = (id) => /^(MAT|FIZ|KEM)-TEK-/.test(String(id || ""));
const diffBadge = (level, comp = false) =>
  `<span class="diff d${level}" title="${t("level.title")}"><span class="dots"><i></i><i></i><i></i></span>${(comp ? COMP_LEVEL_NAMES : LEVEL_NAMES)[level] || ""}</span>`;

// Povzetek XP (skupaj, raven, danes, cilj …). Ob rasti istega profila: animacija in čestitke (public/napredek/xp-fx.js).
let xpSeq = 0; // samo zadnji odgovor velja (starejši, ki pride pozneje, ne sme povoziti novejšega)
async function refreshXp() {
  if (!state.student) return;
  const sid = state.student.id;
  const seq = ++xpSeq;
  const x = await api(`/api/students/${sid}/xp`);
  if (state.student?.id !== sid || seq !== xpSeq) return x;
  const prev = state.xp?.sid === sid ? state.xp : null;
  state.xp = { ...x, sid };
  const chip = $("#xp-badge .stat.xp");
  paintBadge(chip, x);
  if (prev && x.total > prev.total) celebrateXp(prev, x, { badge: chip, total: $("#xp-total"), alive: () => state.student?.id === sid });
  else $("#xp-total").textContent = x.total;
  $("#xp-streak").textContent = x.streak;
  const card = $("#xp-card .xp-stats");
  if (card) card.innerHTML = xpStatsHtml(x, prev);
  if (!$("#view-me").hidden) paintMeLevel();
  if (x.today > 0 && $("#goal-reminder .gr-body")) renderGoal(); // danes že vadil: kartica opomnika izgine
  refreshModes();
  return x;
}

export { renderGoalChip, renderGoal, opomnikDanes, loadProgress, addMsgFoot, addDeepButton, addFullButton, addChoices, toast, hideOldToast, escapeHtml, currentPace, localStorageGet, localStorageSet, localStorageRemove, isCompTopic, diffBadge, refreshXp };
