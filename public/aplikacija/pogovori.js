// Pogovori: seznam, odpiranje, prazni klepet, predlogi.
// Del public/app.js (vstopni modul): samo deklaracije, brez kode, ki se izvede ob nalaganju; app.js jih uvozi in kliče.
import { openAdminBug, prefetchGet, MODE_NAMES, isUni, state, syncChatReturn, izrisNared, renderRich, bugAdmin } from "../app.js";
import { programsCache, schoolSubjectsFor, SUBJECT_NAMES } from "../profil/programs.js";
import { greekFactHtml, wireGreekFacts } from "../koticek/greek.js";
import { icon } from "../icons.js";
import { isFloating, refreshBubble, syncTabbarH } from "../okna.js";
import { isRegional } from "../regions.js";
import { jeFaks } from "../stopnja.js";
import { levelLabel, levelChoices, ravenChoices } from "../profil/level-picker.js";
import { ogrej as ogrejNujno } from "../nujno.js";
import { chatIdeas as pickIdeas } from "../klepet/predlogi.js";
import { t } from "../i18n-osnova.js";
import { vnaprejGotovo } from "../zasloni-vnaprej.js";
import { isPilotMember, pozneje, poZagonu } from "./zasloni.js";
import { $, whenIdle, api } from "./api.js";
import { withFormulaSubject, prilagodiZdaj, pripraviIzris, openLesson, topicSubject, topicScope, currentView, openSchoolSettings } from "./pogledi.js";
import { addMessage, send, fillInput, chatDraftGet, chatDraftSave, chatDraftRestore, autoGrow } from "./sporocila.js";
import { subjectChoices, pickSubject, studentUpdated } from "./nastavitve.js";
import { toast, escapeHtml, localStorageGet, localStorageSet } from "./napredek.js";
import { topicCache } from "./nacini.js";

let oznakaZdaj = null; // aiOznaka: showView("chat") jo naloži takoj, ne šele po prenosu zaslonov

// ---------- pogovori ----------

async function loadConversations() {
  state.conversations = await api(`/api/students/${state.student.id}/conversations`);
  renderConversationList();
  refreshBubble();
}

function renderConversationList() {
  const list = $("#conversation-list");
  list.innerHTML = "";
  for (const c of state.conversations) {
    const li = document.createElement("li");
    li.className = c.id === state.conversationId ? "active" : "";
    li.dataset.id = c.id; // prenos vnaprej ob dotiku (prefetchConversations)
    li.innerHTML = `<span>${escapeHtml(c.title)}</span><button title="${t("chat.delete")}" aria-label="${t("chat.delete")}">${icon("trash-2")}</button>`;
    // Klik kjerkoli v vrstici (ne le na besedilu): dotik ob robu vrstice je prej samo zaprl seznam (j, 17. 11. 2026).
    li.addEventListener("click", () => openConversation(c.id));
    // Brisanje z enim klikom, brez potrditve (j, 4. 11.): pogovor takoj izgine iz seznama (tudi ob hitrem
    // brisanju več pogovorov), ob napaki se seznam znova naloži.
    li.querySelector("button").addEventListener("click", async (e) => {
      e.stopPropagation();
      state.conversations = state.conversations.filter((x) => x.id !== c.id);
      if (state.paperCtx?.conv === c.id) state.paperCtx = null; // id se lahko ponovi pri novem pogovoru
      chatDraftSave(c.id, ""); // osnutek izbrisanega pogovora ne ostane v zavihku
      if (state.conversationId === c.id) {
        state.pacer?.skip();
        state.conversationId = null;
        state.convTopic = null;
        $("#input").value = ""; // vprašanje je bilo za izbrisani pogovor
        autoGrow();
        renderEmptyChat();
        chatDraftRestore();
      }
      renderConversationList();
      refreshBubble();
      $("#new-chat")?.focus(); // fokus ne pade na stran (tipkovnica, bralnik zaslona)
      try {
        await api(`/api/conversations/${c.id}`, { method: "DELETE" });
        toast(t("chat.deleted"), "trash-2");
      } catch (err) {
        await loadConversations().catch(() => {});
        if (err.status !== 404) throw err; // obvestilo o napaki (unhandledrejection)
      }
    });
    list.appendChild(li);
  }
}

function renderEmptyChat() {
  zgodovina = { conv: null, ostala: [], prvo: null, zadnji: {} };
  state.chatFx = null; // nov pogovor (tudi po brisanju odprtega ali menjavi profila): predmet iz nastavitev
  $("#chat-title").textContent = t("chat.new");
  state.ideasNow = null; // nov prazen klepet: novi predlogi
  const ideas = chatIdeas(state.student);
  // .empty-hall: okvir pozdrava (ui.css → »Klepet obdobja«: s chat.frame »stebri« pročelje templa iz
  // ERAS[…].arch.temple, templeParts doda dele in jih ob menjavi sloga zamenja; »pilon« iz ERAS[…].building enako).
  $("#messages").innerHTML = `<div class="empty"><div class="empty-hall">
    <div class="tutor-avatar big" aria-hidden="true">${icon("sparkles")}</div>
    <p class="big">${t("chat.hello", { name: escapeHtml(state.student.name) })}</p>
    <p>${t("chat.intro")}</p>
    <div class="ideas">${ideasHtml(ideas)}</div></div>
    ${greekFactHtml("gr-chat")}</div>`;
  templeParts();
  wireGreekFacts($("#messages"));
  // Predlog se pošlje takoj in inštruktor nanj odgovori (j, 3. 11.): ni ga treba še enkrat poslati.
  // Če je učenec že kaj napisal ali dodal fotografijo, predlog gre v polje (da se nič ne izgubi).
  renderState(null);
  if (!ideasPath(state.student)) refreshIdeas();
  aiOznaka();
}
// AI Act čl. 50 (public/ai-oznaka/)
// Oznaka je v Inštruktorju: ob zagonu (Učna pot) šele po prvem izrisu, sicer takoj.
function aiOznaka() {
  const go = () => import("../ai-oznaka/ai-oznaka.js").then((m) => m.oznaciKlepet(state.student)).catch(() => {});
  if (pozneje || currentView === "chat" || isFloating("chat")) return go();
  // Na Učni poti počaka, da so zasloni za prvi klik preneseni (zasloni-vnaprej.js), a ne dlje, kot je Inštruktor skrit.
  return new Promise((ok) => poZagonu(() => Promise.race([vnaprejGotovo, new Promise((r) => (oznakaZdaj = r))]).then(go).then(ok)));
}
function ideaClick(e) {
  const b = e.target.closest?.("[data-idea]");
  if (!b) return;
  if (!$("#input").value.trim() && !state.image) return send(b.dataset.idea);
  fillInput(b.dataset.idea);
}
const ideasHtml = (ideas) => ideas.map((x) => `<button type="button" class="idea" data-idea="${escapeHtml(x)}">${escapeHtml(x)}</button>`).join("");

// Predlogi v praznem klepetu po profilu in vsakič drugačni (public/klepet/predlogi.js). Izbrani predlogi ostanejo isti,
// dokler je odprt isti prazen klepet (sicer bi se ob vsakem osveženju zamenjali pred očmi); nov klepet = novi predlogi.
const ideasKey = (s) => [s?.subject, s?.educational_track, s?.curriculum_level, s?.study_program, s?.study_course, s?.school_system].join("|");
const ideasPath = (st) => (state.ideasPath && state.ideasPath.student === st?.id && state.ideasPath.key === ideasKey(st?.settings) ? state.ideasPath : null);
function chatIdeas(st) {
  const path = ideasPath(st);
  const key = `${st?.id}|${ideasKey(st?.settings)}|${path?.topics?.length || path?.next ? 1 : 0}`; // pot brez tem = splošni predlogi, brez ponovnega žrebanja
  if (state.ideasNow?.key !== key) state.ideasNow = { key, list: pickIdeas(st?.settings || {}, path, t) };
  return state.ideasNow.list;
}
// Učna pot za predloge: shrani jo loadPath; sicer (klepet odprt pred Učno potjo, menjava v glavi) jo naložimo tu.
async function refreshIdeas() {
  const st = state.student;
  if (!st || ideasPath(st)) return showIdeas();
  try {
    const p = await api(`/api/students/${st.id}/path`);
    rememberIdeasPath(st, p);
  } catch { return; }
  showIdeas();
}
function rememberIdeasPath(st, p) {
  if (!st || !p) return;
  state.ideasPath = { student: st.id, key: ideasKey(st.settings), next: p.next || null, topics: (p.units || []).flatMap((u) => u.topics || []) };
}
function showIdeas() {
  const box = $("#messages .empty-hall .ideas");
  if (!box || state.conversationId || !state.student) return;
  box.innerHTML = ideasHtml(chatIdeas(state.student));
}

function templeParts() {
  const hall = $("#messages .empty-hall");
  if (!hall) return;
  hall.querySelectorAll(".t-part").forEach((e) => e.remove());
  const t = window.STEMTheme?.temple?.(document.documentElement.dataset.era);
  if (!t) return;
  hall.insertAdjacentHTML("afterbegin", t.top);
  hall.insertAdjacentHTML("beforeend", t.bottom);
}

function renderState(convState) {
  const s = state.student.settings;
  const subject = convState?.subject || s.subject;
  // Izbira načina kaže nastavitev, ki jo spreminja, ne načina zadnjega odgovora (META): sicer je po
  // zamenjavi v glavi spet pisalo »Vodenje«, čeprav je bila nastavitev že celotna rešitev (j 14. 11.).
  const mode = s.solving_mode || "A";
  const program = isUni(s) ? programsCache().find((p) => p.id === s.study_program)?.label : null;
  // Predmet, način in letnik se zamenjajo kar v glavi (izbirni seznam), program je le napis.
  const pick = (key, label, options) =>
    `<span class="chip chip-pick"><select data-pick="${key}" aria-label="${escapeHtml(label)}">${options}</select></span>`;
  const opt = (value, label, current, attrs = "") => `<option value="${escapeHtml(value)}"${current ? " selected" : ""}${attrs}>${escapeHtml(label)}</option>`;
  const levels = levelChoices(s);
  const ravni = ravenChoices(s);
  const head = $("#chat-state");
  head.innerHTML = [
    SUBJECT_NAMES[subject] && pick("subject", t("set.subject"), opt(subject, SUBJECT_NAMES[subject], true)),
    MODE_NAMES[mode] && pick("mode", t("set.mode"), Object.entries(MODE_NAMES).map(([k, v]) => opt(k, v, k === mode)).join("")),
    program && `<span class="chip">${escapeHtml(program)}</span>`,
    // Zadnja izbira »Druga šola ali stopnja …« odpre Jaz → Šola in letnik (prehod OŠ ↔ SŠ ↔ fakulteta, drug sistem; #792).
    // SŠ: letnik in raven matematike v enem seznamu (»3. letnik OR«), da glava na telefonu (360 px) ne gre čez rob.
    levelLabel(s.curriculum_level, s.school_system) &&
      // Ime seznama pove tudi raven; trenutna raven ima kljukico (data-checked), pred »Druga šola …« je črta (data-sep; dropdown.js).
      pick("level", ravni.length ? `${t("set.school")}, ${t("tbk.level")}` : t("set.school"), (() => {
        const years = levels.length ? levels.map((x, i) => opt(i, x.label, x.current)).join("") : opt("", levelLabel(s.curriculum_level, s.school_system), true);
        const grp = (label, html) => `<optgroup label="${escapeHtml(label)}">${html}</optgroup>`;
        const raven = (x, i) => opt(`r${i}`, x.label, false, x.current ? " data-checked" : "");
        return (ravni.length ? grp(t("tbk.year"), years) + grp(t("tbk.level"), ravni.map(raven).join("")) : years) + opt("other", t("chat.levelOther"), false, " data-sep");
      })()),
  ]
    .filter(Boolean)
    .join("");
  wireStatePicks(head, subject, levels, ravni);
  // Pogovor o temi učne poti: povezava na lekcijo v učbeniku.
  const topicId = state.conversationId && state.convTopic;
  if (topicId) {
    const b = document.createElement("button");
    b.type = "button";
    b.className = "chip chip-btn chat-lesson";
    b.innerHTML = `${icon("book-open")}<span>${escapeHtml(t("chat.readLesson"))}</span>`;
    b.addEventListener("click", () => openLesson(topicId));
    $("#chat-state").prepend(b); // prvi tudi za tipko Tab, ne le na zaslonu
  }
}

// Zaporedna izbira v glavi: odgovor starejše izbire, ki pride za novejšo, glave ne prepiše nazaj.
let izbiraGlave = 0;
let zadnjiShranjen = null; // odgovor uspešne izbire, ki ga je prehitela novejša (uporabi se, če novejša pade)
async function wireStatePicks(head, subject, levels, ravni = []) {
  const save = async (settings, what, label) => {
    const n = ++izbiraGlave;
    let updated;
    try {
      updated = await api(`/api/students/${state.student.id}`, { method: "PUT", body: { settings } });
    } catch (err) {
      if (n === izbiraGlave && zadnjiShranjen) studentUpdated(zadnjiShranjen); // strežnik ima prejšnjo izbiro
      throw err;
    }
    if (n !== izbiraGlave) return void (zadnjiShranjen = updated);
    zadnjiShranjen = null;
    studentUpdated(updated);
    toast(`${what}: ${label}`, "check");
  };
  head.querySelector('[data-pick="mode"]')?.addEventListener("change", (e) =>
    save({ solving_mode: e.target.value }, t("set.mode"), MODE_NAMES[e.target.value]).catch(() => renderState(null)),
  );
  head.querySelector('[data-pick="level"]')?.addEventListener("change", (e) => {
    if (e.target.value === "other") return renderState(null), openSchoolSettings(); // izbira v glavi ostane sedanja
    // Raven matematike (SŠ, »r0«…): ostaneta letnik in predmet, spremeni se le OR/VR/še ne vem.
    if (e.target.value.startsWith("r")) {
      const r = ravni[Number(e.target.value.slice(1))];
      if (!r || r.current) return renderState(null);
      return save({ ...r.settings }, t("tbk.level"), r.label).catch(() => renderState(null));
    }
    if (!levels[Number(e.target.value)]) return;
    const next = { ...levels[Number(e.target.value)].settings };
    // Predmet, ki ga novi razred nima (npr. fizika v 7. razredu), zamenja prvi predmet razreda.
    if (!jeFaks(next)) {
      const list = schoolSubjectsFor(next.educational_track, next.curriculum_level, isRegional(next.school_system));
      if (list.length && !list.includes(state.student.settings.subject)) next.subject = list.includes("NAR") && ["FIZ", "KEM", "BIO"].includes(state.student.settings.subject) ? "NAR" : list[0];
    } else next.study_course = "";
    save(next, t("set.school"), levels[Number(e.target.value)].label).catch(() => renderState(null));
  });
  const sel = head.querySelector('[data-pick="subject"]');
  if (!sel) return;
  const groups = await subjectChoices().catch(() => []);
  if (!sel.isConnected || !groups.length) return;
  const items = groups.flatMap((g) => g.items);
  const isCur = (it) => (isUni(state.student.settings) ? it.current : it.id === subject);
  let i = 0;
  sel.innerHTML = groups
    .map((g) => {
      const o = g.items.map((it) => `<option value="${i++}"${isCur(it) ? " selected" : ""}>${escapeHtml(it.label)}</option>`).join("");
      return g.label && groups.length > 1 ? `<optgroup label="${escapeHtml(g.label)}">${o}</optgroup>` : o;
    })
    .join("");
  // Predmet pogovora ni na seznamu: ostane prikazan, izbira drugega ga zamenja.
  if (!items.some(isCur)) sel.insertAdjacentHTML("afterbegin", `<option value="" selected>${escapeHtml(SUBJECT_NAMES[subject] || subject)}</option>`);
  sel.addEventListener("change", () => {
    const it = sel.value === "" ? null : items[Number(sel.value)];
    if (it) pickSubject(it).catch(() => renderState(null));
  });
}

// Formule v odgovorih inštruktorja: črke s pomenom iz predmeta pogovora in, pri pogovoru o temi
// učne poti, iz lekcije te teme (:::simboli). Nov pogovor: predmet iz nastavitev.
async function setChatFx(conv) {
  state.chatFx = { subject: conv?.state?.subject || state.student?.settings?.subject || "MAT", symbols: null };
  const id = conv?.topic?.id;
  if (!id) return;
  try {
    if (!topicCache.has(id)) topicCache.set(id, await api(`/api/topic?id=${encodeURIComponent(id)}`));
    if (state.conversationId !== conv.id) return; // medtem odprt drug pogovor
    const tp = topicCache.get(id);
    state.chatFx = { subject: topicSubject(tp) || state.chatFx.subject, symbols: tp?.symbols || null, topic: tp?.id ? { id: tp.id, unit: tp.unit, name: tp.name, subject: tp.subject } : null };
  } catch { /* brez oznak lekcije */ }
}
const chatRich = (text) => withFormulaSubject(state.chatFx?.subject || state.student?.settings?.subject || "MAT", () => renderRich(text), state.chatFx?.symbols, topicScope(state.chatFx?.topic));

// Nov pogovor v inštruktorju (j 2026-11-14): ko je učenec 10 min ali več zunaj inštruktorja (tudi z zaprto
// aplikacijo) ali je medtem odprl drugo temo, kot je tema pogovora, se inštruktor odpre na novem pogovoru.
// Stari pogovori ostanejo v seznamu »Pogovori«; nedokončano vprašanje v polju se nikoli ne izgubi.
const CHAT_FRESH_MS = 10 * 60 * 1000;
const chatSeenKey = () => `evklid.chatSeen.${state.student?.id}`;
const chatTopicKey = () => `evklid.chatTopic.${state.student?.id}`;
const readRec = (k) => {
  try {
    return JSON.parse(localStorageGet(k) || "null");
  } catch {
    return null;
  }
};
// Učenec je (bil) v inštruktorju: čas in odprti pogovor.
function markChat() {
  if (state.student) localStorageSet(chatSeenKey(), JSON.stringify({ t: Date.now(), conv: state.conversationId }));
}
// Odprta tema (učna pot, lekcija): za pravilo »druga tema«.
function markTopic(id) {
  if (state.student && id) localStorageSet(chatTopicKey(), JSON.stringify({ id, t: Date.now() }));
}
// Ali pogovor po pravilu ostane (zadnji obisk pred manj kot 10 min in vmes ni bila odprta druga tema).
function chatStillFresh(convTopic) {
  const seen = readRec(chatSeenKey());
  if (!seen || !(Date.now() - seen.t < CHAT_FRESH_MS)) return false;
  const tp = readRec(chatTopicKey());
  return !(convTopic && tp && tp.t >= seen.t && tp.id !== convTopic);
}
// Ob zagonu: id pogovora, ki naj ostane odprt, ali null (nov pogovor).
function chatKeepId() {
  const seen = readRec(chatSeenKey());
  const conv = seen?.conv && state.conversations.find((c) => c.id === seen.conv);
  // Z nedokončanim osnutkom pogovor ostane (kot v freshChatIfStale z besedilom v polju).
  return conv && (chatStillFresh(conv.path_topic ?? null) || chatDraftGet(conv.id)) ? conv.id : null;
}
// Inštruktor se prikaže: zastarel pogovor zamenja nov (razen z nedokončanim besedilom v polju ali med odgovorom).
// Samo ob vrnitvi (chatAway): klik zavihka ali okna, ko je učenec že v inštruktorju, pogovora ne zamenja.
let chatAway = true;
function leaveChat() {
  markChat();
  chatAway = true;
}
function freshChatIfStale() {
  if (!state.student) return; // profil se še nalaga
  const back = chatAway;
  chatAway = false;
  if (!state.conversationId) return; // nov pogovor je že odprt
  if (!back || state.sending || $("#input")?.value.trim()) return markChat();
  if (!chatStillFresh(state.convTopic)) {
    state.conversationId = null;
    state.convTopic = null;
    state.chatFx = null;
    renderConversationList();
    renderEmptyChat();
    refreshBubble();
  }
  markChat();
}

async function openConversation(id, { mark = true } = {}) {
  const conv = await api(`/api/conversations/${id}`);
  state.conversationId = conv.id;
  state.convTopic = conv.topic?.id || null;
  syncChatReturn(); // »Nazaj na: …« le v pogovoru, kjer je bilo vprašanje
  if (mark) markChat();
  await setChatFx(conv);
  if (state.conversationId !== conv.id) return; // medtem odprt drug pogovor
  $("#chat-title").textContent = conv.title;
  const box = $("#messages");
  box.innerHTML = "";
  if (!conv.messages.length) renderEmptyChat();
  izrisiZgodovino(conv.id, conv.messages);
  renderState(conv.state);
  renderConversationList();
  chatDraftRestore();
  const oznaka = aiOznaka();
  prilagodiZdaj(); // zložene formule (sirina.js) so višje: na dno šele zdaj
  box.scrollTop = box.scrollHeight;
  // Obvestilo »AI« nad pogovorom (prvi pogovor profila) pride za pomikom; brskalnik ga ne izravna vedno: še enkrat na dno,
  // če se učenec vmes ni premaknil.
  const st = box.scrollTop;
  oznaka.then(() => state.conversationId === conv.id && box.scrollTop === st && (box.scrollTop = box.scrollHeight));
  // Pogovor, odprt takoj po zagonu, ko knjižnice za formule (rich.js) še prihajajo: nadomestke zamenja višji izris.
  // Ko so zamenjani, še enkrat na dno, razen če se je učenec vmes pomaknil navzgor.
  if (!izrisNared()) pripraviIzris().then(() => requestAnimationFrame(() => {
    if (state.conversationId !== conv.id || !box.clientHeight || box.scrollTop < st - 2) return;
    prilagodiZdaj();
    box.scrollTop = box.scrollHeight;
  }), () => {});
  zgodovina.naDno = !box.clientHeight; // skrit Inštruktor (zagon, menjava profila): na dno, ko se pokaže
  refreshBubble();
  dopolniKmalu(); // kratka zadnja sporočila ne napolnijo zaslona: starejša takoj za prvo sliko
}

// Dolg pogovor se odpre takoj (docs/meritve/prijavljen-mobilno-2026-11-19.md, 1. točka: 120 sporočil je na telefonu
// trajalo 11 s, ker je vsako sporočilo posebej merilo formule in pomikalo na dno). Izrišemo zadnjih ZGODOVINA_NAJPREJ
// sporočil brez meritev, formule prilagodimo in na dno pomaknemo enkrat; starejša pridejo po ZGODOVINA_PO, ko se
// učenec pomakne proti vrhu (dopolniZgodovino), mesto na zaslonu pa ostane isto.
const ZGODOVINA_NAJPREJ = 20;
const ZGODOVINA_PO = 20;
// conv: pogovor, ostala: še neizrisana starejša sporočila (od najstarejšega), prvo: najstarejše izrisano sporočilo (starejša gredo pred njega), zadnji: kateremu od neizrisanih pripadajo gumbi,
// ki so samo pri zadnjem takem odgovoru (addDeepButton, addFullButton, addChoices).
let zgodovina = { conv: null, ostala: [], prvo: null, zadnji: {} };
// Po naslednji sliki, v svoji nalogi (ne v tapu ali drsenju), največ ena čakajoča naenkrat.
let dopolniCaka = false;
function dopolniKmalu() {
  if (dopolniCaka || !zgodovina.ostala.length) return;
  dopolniCaka = true;
  requestAnimationFrame(() =>
    setTimeout(() => {
      dopolniCaka = false;
      dopolniZgodovino();
    }, 0),
  );
}
// Inštruktor se pokaže (initView): pogovor, odprt, ko je bil skrit, gre na dno (sicer bi se pokazal njegov vrh in
// sprožil nalaganje starejših); kratek pogovor, ki ne napolni zaslona, dobi starejša sporočila.
// Varnostni zaznavalnik (public/nujno.js ogrej) prevede svoje vzorce vnaprej, ko se Inštruktor prvič pokaže, v kosih po
// 8 ms v času mirovanja: prvi tap »Pošlji« je sicer čakal nanj (telefon ~0,8 s, docs/meritve/prijavljen-mobilno-2026-11-19.md).
// Modul zaznavalnika je namenoma statično uvožen (del prvega odprtja): varnostni odgovor mora biti na voljo vedno,
// tudi brez povezave in ob zavrnitvi strežnika (pregled varnosti #888: varnost pred ~32 KB).
let zaznavalnikPripravljen = false;
function pripraviZaznavalnik() {
  if (zaznavalnikPripravljen) return;
  zaznavalnikPripravljen = true;
  // Kos traja, kolikor je v času mirovanja prostora (requestIdleCallback), od 8 do 20 ms (vzorci zdaj nastanejo šele tu,
  // nujno.js: po 8 ms na sličico bi to na telefonu trajalo več sekund); ko čaka dotik ali tipka (isInputPending), kos
  // izpusti. Tako ni nikoli dolgo opravilo ob interakciji.
  const kos = () => whenIdle((d) => (navigator.scheduling?.isInputPending?.() ? kos() : ogrejNujno(Math.min(20, Math.max(8, (d?.timeRemaining?.() ?? 0) - 2))) || kos()));
  kos();
}
function zgodovinaVidna() {
  const box = $("#messages");
  if (zgodovina.naDno && box.clientHeight) {
    zgodovina.naDno = false;
    box.scrollTop = box.scrollHeight;
    // Formule skritega pogovora se prilagodijo šele zdaj (sirina.js; na telefonu tudi ~0,7 s dolgo opravilo, ki
    // pogovor podaljša): do 2 s ga v vsaki sličici drži na dnu, razen ko se učenec sam pomakne navzgor.
    let st = box.scrollTop;
    const konec = performance.now() + 2000;
    const drzi = () => {
      if (box.scrollTop < st - 2 || !box.clientHeight) return; // učenec se je pomaknil ali je zapustil Inštruktor
      box.scrollTop = box.scrollHeight;
      st = box.scrollTop;
      if (performance.now() < konec) requestAnimationFrame(drzi);
    };
    requestAnimationFrame(drzi);
  }
  dopolniKmalu();
}

function izrisiZgodovino(convId, msgs) {
  const n = Math.max(0, msgs.length - ZGODOVINA_NAJPREJ);
  // Kot da bi bila izrisana vsa: gumb ima zadnji odgovor, ki ga sme imeti (pogoji kot v addMessage in add…Button).
  const zadnji = {};
  msgs.forEach((m, i) => {
    if (m.role === "user" || !m.text || m.error) return;
    zadnji.deep = i;
    if (m.full_offer) zadnji.full = i;
    if (Array.isArray(m.choices) && m.choices.length >= 2) zadnji.choices = i;
  });
  for (const k of Object.keys(zadnji)) if (zadnji[k] >= n) delete zadnji[k];
  zgodovina = { conv: convId, ostala: msgs.slice(0, n), prvo: null, zadnji };
  for (const m of msgs.slice(n)) {
    const el = addMessage(m.role, m.text, m.has_image, m, { meri: false, zgodovina: true });
    zgodovina.prvo ||= el;
  }
}

// Učenec je blizu vrha izrisanega dela: še ZGODOVINA_PO starejših sporočil nad njim, brez premika vidnega dela.
function dopolniZgodovino() {
  const box = $("#messages");
  const z = zgodovina;
  // Skrit klepet (clientHeight 0) počaka: initView("chat") pokliče znova, ko se pokaže.
  if (!z.ostala.length || z.conv !== state.conversationId || !box.clientHeight || box.scrollTop > box.clientHeight) return;
  const pred = z.prvo?.isConnected ? z.prvo : box.querySelector(".msg");
  // To sporočilo ostane na istem mestu na zaslonu. Sidro je vedno sporočilo iz zgodovine, ki je brez vstopne animacije
  // (.msg.iz-zgodovine): med animacijo (translateY, style.css msg-in) je bila meritev do 6 px napačna (AUDIT-150).
  const y0 = pred?.getBoundingClientRect().top;
  const kos = z.ostala.splice(-ZGODOVINA_PO);
  const zac = z.ostala.length;
  let prvo = null;
  kos.forEach((m, j) => {
    const i = zac + j;
    const info = { ...m, full_offer: z.zadnji.full === i ? m.full_offer : undefined, choices: z.zadnji.choices === i ? m.choices : undefined };
    const el = addMessage(m.role, m.text, m.has_image, info, { meri: false, pred, globoko: z.zadnji.deep === i, zgodovina: true });
    prvo ||= el;
  });
  z.prvo = prvo || z.prvo;
  prilagodiZdaj();
  if (pred) box.scrollTop += pred.getBoundingClientRect().top - y0;
  dopolniKmalu(); // zaslon še ni poln: naslednji kos v svoji nalogi
}

// Telefon: seznam pogovorov se odpre čez klepet; gumb ostane viden in ga zapre (tudi Esc).
const setSidebar = (open) => {
  $(".sidebar").classList.toggle("open", open);
  $("#toggle-sidebar").setAttribute("aria-expanded", String(open));
  syncTabbarH(); // odprt seznam je pregledni zaslon: vrstica je v postavitvi (touch.css, j 2026-12-01)
  if (open) prefetchConversations();
};
// Viden seznam pogovorov: zadnji pogovori vnaprej, dotik vrstice začne prenos ob pointerdown.
function prefetchConversations() {
  whenIdle(() => {
    if (!$(".sidebar")?.getClientRects().length) return; // seznam ni viden (telefon z zaprtim seznamom)
    for (const c of state.conversations.slice(0, 4)) if (c.id !== state.conversationId) prefetchGet(`/api/conversations/${c.id}`);
  });
}
function syncBugButton() {
  $("#chat-bug").hidden = !(bugAdmin || isPilotMember());
  $("#chat-idea").hidden = !bugAdmin; // zahteva za novo funkcijo: samo skrbnik (j, 20. 11. 2026)
}
const openChatBug = (e, feature) => {
  const btn = e.currentTarget;
  const open = $("#view-chat .bug-box");
  // Odprt je isti obrazec ali drug obrazec z že napisanim besedilom (da se ne izgubi): samo fokus nanj.
  if (open && (open.dataset.kind === (feature ? "idea" : "bug") || open.querySelector("textarea").value.trim())) return open.focusFirst();
  open?.querySelector(".rep-cancel").click(); // odprt je prazen drug obrazec (napaka ↔ nova funkcija)
  btn.setAttribute("aria-expanded", "true");
  openAdminBug($("#view-chat .chat-head"), {
    api,
    studentId: state.student.id,
    conversationId: () => state.conversationId,
    view: "chat",
    toast,
    feature,
    thanks: bugAdmin ? null : t("pn.bugThanks"), // »najdeš jo v Računu« velja samo za skrbnika
    ask: bugAdmin ? null : t("pn.bugAsk"), // član pilota: kdo vidi sporočila, ki gredo zraven
    onClose: () => {
      btn.setAttribute("aria-expanded", "false");
      btn.focus();
    },
  });
};

export { oznakaZdaj, loadConversations, renderConversationList, renderEmptyChat, ideaClick, ideasKey, refreshIdeas, rememberIdeasPath, showIdeas, templeParts, renderState, chatRich, markChat, markTopic, chatKeepId, leaveChat, freshChatIfStale, openConversation, zgodovina, dopolniKmalu, pripraviZaznavalnik, zgodovinaVidna, setSidebar, prefetchConversations, syncBugButton, openChatBug };
