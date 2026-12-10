// Sporočila (send, izpis odgovora, vnosno polje) in fotografije.
// Del public/app.js (vstopni modul): samo deklaracije, brez kode, ki se izvede ob nalaganju; app.js jih uvozi in kliče.
import { FREE_LIMIT_CODES, showLimitCard } from "../placila/meja-placilo.js";
import { applyDeviceSettings, addProposal, startSession, state, ucniKontekstOk, renderRich, input } from "../app.js";
import { isFloating, chatReply } from "../okna.js";
import { showFull, closeFull, fullOpen } from "../vmesnik/razpri.js";
import { createIzrisBlokov, enIzrisNaSlicico } from "../klepet/izpis-toka.js";
import { createPacer } from "../klepet/pace.js";
import { t, currentLang, setLanguage } from "../i18n-osnova.js";
import { zaznajNujno, stevilke, vrstice, klici, telHref, drzavaNaprave, izoliraj, izsiljevanje, opomba } from "../nujno.js";
import { icon } from "../icons.js";
import { refreshUsageMeter } from "../racun/usage-meter.js";
import { stopnja } from "../stopnja.js";
import { streamSafe } from "../rich.js";
import { unlockedText, deviceSnapshot, openTopic, addCardsNote, addOpen } from "./zasloni.js";
import { $, serverDown, fetchThroughRestart, serverError, sprememba, api } from "./api.js";
import { prilagodiZdaj, openLesson, renderUserText, showView, currentView, openFromTutor, scheduleChanged } from "./pogledi.js";
import { loadConversations, renderEmptyChat, renderState, chatRich, markChat, zgodovina } from "./pogovori.js";
import { liteActive, studentUpdated, confirmChatProposal } from "./nastavitve.js";
import { addMsgFoot, addDeepButton, addFullButton, addChoices, toast, escapeHtml, currentPace } from "./napredek.js";
import { MOZNA_POLA, nalogaPole, odpriNalogoPole, addGraphButton } from "./nacini.js";

let ucniKontekstConv = null; // pogovor vprašanja (kot chatReturn.conv): v drug pogovor posnetek ne gre (pregled 2, #975)
// »Vprašaj inštruktorja« iz poskusa ali 3D modela: klepet z vpisanim vprašanjem (pošlje ga učenec sam); ← , Nazaj in
// gumb »Nazaj na: …« vrnejo na isto mesto (back = { view, open, oznaka }).
// back.kontekst: posnetek stanja (sourceType, sourceId, …), ki gre z naslednjim vpisanim sporočilom kot skrit blok.
function askTutorFrom(text, back = null) {
  // poskus: ključ odprtega poskusa (povezave C1): inštruktorjev gumb za isti poskus ga nastavi, ne odpre znova.
  const poskus = back?.kontekst?.sourceType === "lab" && typeof back.kontekst.sourceId === "string" ? back.kontekst.sourceId : "";
  state.chatReturn = back?.view && back.view !== "chat" ? { view: back.view, open: back.open || (() => {}), conv: state.conversationId ?? "nov", oznaka: back.oznaka || "", poskus } : null;
  showView("chat");
  ucniKontekstConv = state.conversationId ?? "nov";
  state.ucniKontekst = back?.kontekst && typeof back.kontekst === "object" ? back.kontekst : null;
  if (!$("#input").value.includes(text)) fillInput(text); // drugo vprašanje iz istega poskusa ne podvoji začetka
}

// ---------- sporočila ----------

// meri: false = brez meritev (klicatelj enkrat za vsa sporočila prilagodi formule in pomakne na dno); pred: starejše
// sporočilo gre pred ta element; globoko: false = brez »Razloži podrobneje« (ima ga novejši odgovor); zgodovina: že
// shranjeno sporočilo (odprtje pogovora, starejša ob drsenju) je brez vstopne animacije (.msg.iz-zgodovine).
function addMessage(role, text, hasImage = false, info = null, { meri = true, pred = null, globoko = true, zgodovina = false } = {}) {
  const box = $("#messages");
  box.querySelector(".empty")?.remove();
  const el = document.createElement("div");
  // Napaka (npr. izklopljen klepet) je brez »Razloži podrobneje« in brez prijave.
  el.className = `msg ${role}${info?.error ? " error" : ""}${zgodovina ? " iz-zgodovine" : ""}`;
  if (role === "user") {
    el.innerHTML = renderUserText(text);
    if (hasImage) {
      const note = document.createElement("div");
      note.className = "photo-note";
      note.innerHTML = `${icon("camera")} ${t("chat.photoNote")}`;
      el.prepend(note);
    }
  } else {
    el.innerHTML = chatRich(text);
    if (!info?.error) el.dataset.aiGenerated = "true";
    if (text && globoko) addDeepButton(el, false);
    if (text && info?.full_offer) addFullButton(el);
    if (text && info?.choices) addChoices(el, info.choices);
    if (text && info?.open) addOpen(el, info.open);
    if (text && !info?.open?.some((x) => x.kind === "graph")) addGraphButton(el, text);
    if (text && info?.id) addMsgFoot(el, info);
  }
  if (pred?.parentNode === box) box.insertBefore(el, pred);
  else box.appendChild(el);
  if (!meri) return el;
  prilagodiZdaj();
  box.scrollTop = box.scrollHeight;
  return el;
}

// Ustno spraševanje (public/ustno/ustno.js, naloži se ob odprtju).
const openUstno = (src) => state.student && import("../ustno/ustno.js").then((m) => m.odpri(src, { api, student: state.student, renderRich, openLesson, topic: state.chatFx?.topic?.id }));
// paper: skrit kontekst pole za to sporočilo (naloga, omenjena v klepetu); afterUser(el): po učenčevem oblačku
// (opomba »Evklidova naloga« s povezavo na izvirnik); plain: ne išči omembe pole znova; draft: besedilo, ki se ob
// neuspehu vrne v polje (namesto sestavljenega sporočila z nalogo).
async function send(text, { deep = false, image: attached = null, paper: paperOpt = null, afterUser = null, plain = false, draft = null } = {}) {
  if (state.sending) return;
  if (nalogaPole?.busy() && !plain) return; // Evklid še odpira nalogo pole: novo sporočilo počaka (besedilo ostane v polju)
  if (!attached && !state.image && /^\s*vprašaj me\b/i.test(text)) return ($("#input").value = ""), chatDraftSave(), openUstno({ besedilo: text });
  // Samodejno sestavljeno sporočilo (Razloži, Vprašaj o temi, izbire …) ni iz polja: učenčev osnutek in
  // fotografija v polju ostaneta (ne pošljemo ju zraven in ju ne pobrišemo). Slika samodejnega sporočila
  // (izrez naloge iz pole) pride kot attached.
  const fromInput = !attached && ($("#input").value.trim() || "") === (text || "").trim();
  const image = attached || (fromInput ? state.image : null);
  if (!text && !image) return;
  // Izklopljen klepet (EVKLID_CHAT_OFF): nič ne pošljemo, vprašanje in fotografija ostaneta. Varnostni
  // odgovor pa se pokaže tudi zdaj (lokalni zaznavalnik, strošek 0; pregled A V3).
  if (!$("#chat-off").hidden) {
    const n = lokalnoNujno(text);
    if (n) addNujno(n, { meja: true });
    return;
  }
  // »matura mat OR 2024 pola 1 naloga 5«: Evklid v klepetu odpre našo nalogo s to številko (public/naloga-pole/naloga-pole.js).
  // Ne med reševanjem pole (»Rešuj z inštruktorjem«: učenec dopiše izvirno nalogo).
  if (fromInput && !image && !plain && !deep && state.student && state.paperCtx?.conv !== state.conversationId && MOZNA_POLA(text)) return odpriNalogoPole(text);
  let userEl = null;
  let bubble = null;
  let pacer = null;
  let shownText = ""; // že izpisano besedilo odgovora (napis med čakanjem ni del odgovora)
  // Varnostni odgovor (public/nujno.js) največ enkrat na sporočilo: lokalni zaznavalnik takoj ob pošiljanju,
  // nato strežnik (AI pregled čez mejo). meja: učenec ni dobil odgovora → opomba »ne šteje se med vprašanja«.
  let nujnoEl = null;
  const showNujno = (n, opts = {}) => {
    if (nujnoEl) {
      if (opts.meja) {
        nujnoEl.querySelector(".nujno-opomba").textContent = t(opomba(nujnoEl._st, true));
        nujnoNaVrh(nujnoEl);
      }
      return;
    }
    // Izsiljevanje prepozna vmesnik sam iz besedila (tudi, ko vrsto pošlje AI pregled).
    if (n?.vrsta) nujnoEl = addNujno({ ...n, izs: izsiljevanje(text) }, opts);
  };
  state.sending = true;
  state.sendSeq = (state.sendSeq || 0) + 1; // »Razloži podrobneje« v čakanju ve, ali je vmes šlo novo sporočilo
  $("#send").disabled = true;
  state.pacer?.skip();

  const wasNew = !state.conversationId; // osnutek novega pogovora je shranjen pod »nov«
  try {
    if (!state.conversationId) {
      const conv = await api(`/api/students/${state.student.id}/conversations`, { method: "POST" });
      state.conversationId = conv.id;
      if (state.chatReturn?.conv === "nov") state.chatReturn.conv = conv.id; // vrnitev iz poskusa ali 3D gre z novim pogovorom
      if (ucniKontekstConv === "nov") ucniKontekstConv = conv.id; // posnetek tudi
    }
    const sentTo = state.conversationId;
    // Skrit kontekst pole (»Pomoč pri tej nalogi«, »Rešuj z inštruktorjem«): samo s prvim sporočilom tega pogovora.
    const paperCtx = paperOpt || (state.paperCtx?.conv === sentTo ? state.paperCtx : null);
    // Posnetek poskusa ali 3D modela (»Vprašaj inštruktorja«, server/instruktor/ucni-kontekst.js): z naslednjim vpisanim sporočilom.
    const kontekst = fromInput && !paperCtx && ucniKontekstOk() ? state.ucniKontekst : null;
    document.querySelectorAll(".full-btn, .choice-row").forEach((x) => x.remove());
    zgodovina.zadnji = {}; // tudi starejši, še neizrisani odgovori teh gumbov ne dobijo več
    const nacin = fromInput && state.dictated ? "glas" : undefined; // narekovano z mikrofonom (strežnik preveri stikalo starša)
    // Tap »Pošlji« (INP, docs/meritve/prijavljen-mobilno-2026-11-19.md, 3. točka): oba mehurčka in prazno polje brez
    // sinhronih meritev; formule, višino polja in pomik na dno naredi naDno enkrat, tik pred izrisom sličice (ali prej,
    // če kaj drugega meri prej: varnostno okno, izris odgovora).
    const box = $("#messages");
    let naDnoRaf = 0;
    const naDno = () => {
      if (!naDnoRaf) return;
      cancelAnimationFrame(naDnoRaf);
      naDnoRaf = 0;
      if (fromInput) autoGrow(true);
      prilagodiZdaj();
      box.scrollTop = box.scrollHeight;
    };
    userEl = addMessage("user", text, !!image, null, { meri: false });
    naDnoRaf = requestAnimationFrame(naDno);
    if (fromInput) {
      $("#input").value = "";
      clearImage();
      chatDraftSave(sentTo, ""); // poslano: osnutek tega pogovora (in novega, če je bil nov) ni več potreben
      if (wasNew) chatDraftSave(null, "");
      state.dictated = false;
    }
    if (afterUser) naDno(); // opomba pod učenčevim oblačkom (public/naloga-pole/klepet.js) meri sama
    afterUser?.(userEl);
    if (afterUser) naDnoRaf = requestAnimationFrame(naDno); // še enkrat na dno, ko sta opomba in mehurček odgovora dodana

    bubble = addMessage("assistant", "", false, null, { meri: false });
    bubble.classList.add("typing");
    // Napis med čakanjem (j 16. 11.): takoj, ob piki »piše«; #messages je aria-live, zato ga bralnik prebere.
    // Pravo fazo pove strežnik (dogodek phase: »check«, ko koda ali pregled preverja račun); nikoli izmišljene.
    let waitNote = t(deep ? "chat.waitDeep" : "chat.wait");
    let checkTimer = null;
    let vVrsti = false; // napis »Si v vrsti (mesto N)« (naval, server/poraba/vrsta-ai.js)
    const noteHtml = () => (waitNote ? `<p class="wait-note">${escapeHtml(waitNote)}</p>` : "");
    // Takoj, brez čakanja na strežnik (objava nove različice, počasen AI pregled): pregled A V4.
    // Blažje okno »pogovor« (posredna stiska) počaka na strežnik, ki lahko pošlje močnejšo vrsto.
    const takoj = lokalnoNujno(text);
    if (takoj?.vrsta && takoj.vrsta !== "pogovor") {
      naDno(); // okno meri, ali je učenec na dnu
      showNujno(takoj, { before: bubble });
    }
    // D5: med izpisom dokončani bloki iz predpomnilnika in največ en izris na sličico; končni izris cel in takoj.
    const izrisBlokov = createIzrisBlokov(chatRich);
    const narisi = (shown, koncno) => {
      shownText = shown || "";
      const html = koncno ? chatRich(shown) : izrisBlokov(streamSafe(shown));
      // Napis med čakanjem: dokler odgovora ni, in med preverjanjem računa pod že izpisanim besedilom.
      // Zadnji odstavek nosi piko »piše« (style.css).
      bubble.innerHTML = (html ? html + (bubble.classList.contains("checking") ? noteHtml() : "") : noteHtml()) || "<p></p>";
    };
    // Največ en izris na sličico: ena meritev (formule, pomik na dno) na sličico, ne na žeton.
    const paint = enIzrisNaSlicico((shown, koncno) => {
      naDno();
      const atBottom = box.scrollHeight - box.scrollTop - box.clientHeight < 80;
      narisi(shown, koncno);
      prilagodiZdaj(); // dolgo enačbo zloži že zdaj, da pomik na dno šteje njeno pravo višino
      if (atBottom) box.scrollTop = box.scrollHeight;
      // Varnostno okno ostane v celoti vidno: izpis odgovora ga ne potisne nad zgornji rob (pregled B2).
      if (atBottom && nujnoEl?.isConnected) box.scrollTop = Math.min(box.scrollTop, box.scrollTop + nujnoEl.getBoundingClientRect().top - box.getBoundingClientRect().top - 8);
    });
    narisi("", true); // napis med čakanjem takoj, izmeri ga naDno
    // Odgovor se izpisuje z berljivim tempom; dotik sporočila pokaže vse naenkrat.
    pacer = createPacer(currentPace(), paint);
    state.pacer = pacer;
    const skip = () => pacer.skip();
    bubble.addEventListener("click", skip);
    bubble.title = t("chat.tapToSkip");

    sprememba(); // sporočilo spremeni pogovor (mimo api())
    const res = await fetchThroughRestart(`/api/conversations/${state.conversationId}/messages`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ text, deep, nacin, lite: liteActive(), device: await deviceSnapshot(), image: image ? { media_type: image.media_type, data: image.data } : undefined, paper: paperCtx || undefined, kontekst: kontekst || undefined }),
    });
    if (!res) {
      bubble.remove();
      throw Object.assign(new Error(t("off.noConnection")), { offline: true });
    }
    if (!res.ok) {
      const err = await res.json().catch(() => ({}));
      bubble.remove();
      // Zavrnitev (meja porabe, izklopljen klepet, strežnik ne odgovarja): najprej varnostni odgovor, če je nujno.
      showNujno(err.nujno || lokalnoNujno(text), { meja: true });
      if (serverDown(res)) throw new Error(t("off.serverBusy"));
      if (err.chat_off) throw Object.assign(new Error(t("chat.off")), { chatOff: true });
      // Meja porabe (429, limit): sporočilo je »poslano« (ostane v oblačku), polje ostane prazno.
      // limitBody: kartica »Z naročnino dobiš« ob porabljenih brezplačnih vprašanjih (public/placila/meja-placilo.js).
      throw Object.assign(new Error(serverError(err, res.status)), { limit: res.status === 429 && err.limit === true, limitBody: res.status === 429 ? err : null });
    }

    if (paperCtx && state.paperCtx === paperCtx) state.paperCtx = null; // strežnik ga je shranil s sporočilom
    if (kontekst && state.ucniKontekst === kontekst) state.ucniKontekst = null; // tudi posnetek: shranjen s sporočilom
    if (paperOpt && state.paperCtx?.conv === sentTo) state.paperCtx = null; // starejši kontekst pole ne gre k naslednjemu
    let doneData = null;
    let cardsData = null;
    let proposal = null;
    let newLanguage = null;
    let allowanceData = null;
    await readSse(res, {
      // Zajamčena poraba naročnika: obvestilo pri 80 %, opomba pri 100 % (server/app.js, j 2026-11-01).
      allowance: (d) => {
        allowanceData = d;
        if (d.stage === "out") state.aiOut = true;
      },
      delta: (d) => {
        if (!shownText && !bubble.classList.contains("checking")) waitNote = ""; // odgovor se začne: napis zamenja besedilo
        pacer.push(d.text);
      },
      // Uvod pred klicem orodja se umakne (server/instruktor/claude.js onRetract): spet napis med čakanjem, dokler ni novega besedila.
      retract: () => {
        if (!bubble.classList.contains("checking")) waitNote = t(deep ? "chat.waitDeep" : "chat.wait");
        pacer.reset();
      },
      // Strežnik preverja odgovor (server/app.js): napis »Preverjam odgovor …«; pod izpisanim besedilom šele čez 0,6 s,
      // da hitro preverjanje ne utripne.
      phase: (d) => {
        // Konec čakanja v vrsti (server/poraba/vrsta-ai.js): spet »Pripravljam razlago …«, dokler ne pride besedilo.
        if (d?.phase === "answer" && vVrsti) {
          vVrsti = false;
          if (!shownText && !bubble.classList.contains("checking")) {
            waitNote = t(deep ? "chat.waitDeep" : "chat.wait");
            return paint("");
          }
        }
        // Preverjanje je končano (»answer«): napis izgine pod besedilom; brez besedila spet »Pripravljam …«.
        if (d?.phase === "answer") {
          clearTimeout(checkTimer);
          checkTimer = null;
          if (!bubble.classList.contains("checking")) return;
          bubble.classList.remove("checking");
          waitNote = shownText ? "" : t(deep ? "chat.waitDeep" : "chat.wait");
          return paint(shownText);
        }
        // »Razmišljam …« (server/instruktor/claude.js onPhase), dokler ne pride prvo besedilo.
        if (d?.phase === "think") return shownText || bubble.classList.contains("checking") || ((waitNote = t("chat.waitThink")), paint(""));
        // Naval (server/poraba/vrsta-ai.js): veliko učencev hkrati, učenec vidi svoje mesto v vrsti namesto zamrznitve.
        if (d?.phase === "queue") {
          if (shownText || bubble.classList.contains("checking")) return;
          vVrsti = true;
          waitNote = t("chat.waitQueue", { n: Math.max(1, Math.floor(Number(d.mesto)) || 1) });
          return paint("");
        }
        if (d?.phase !== "check" || bubble.classList.contains("checking") || checkTimer) return;
        const show = () => {
          checkTimer = null;
          if (!bubble.classList.contains("typing")) return;
          waitNote = t("chat.waitCheck");
          bubble.classList.add("checking");
          paint(shownText);
        };
        if (shownText) checkTimer = setTimeout(show, 600);
        else show();
      },
      // Pod mejo: varnostni odgovor nad odgovorom inštruktorja (ga ne ustavi).
      nujno: (d) => showNujno(d, { before: bubble }),
      cards: (d) => (cardsData = d),
      // Inštruktor je spremenil nastavitve (server/instruktor/chat-settings.js).
      settings: (d) => {
        studentUpdated(d.student);
        if (d.language) newLanguage = d.language;
      },
      device_settings: (d) => applyDeviceSettings(d.changes),
      // »Odpri kalkulator«, »pokaži periodni sistem« … (server/instruktor/chat-settings.js): okno ob klepetu.
      open_window: (d) => openFromTutor(d),
      // Inštruktor je spremenil urnik: kartica na Učni poti in stran Urnik se osvežita.
      schedule: () => scheduleChanged(),
      proposal: (d) => (proposal = d),
      mastered: (d) => toast(d.unlocked?.length ? `${t("chat.mastered", { topic: d.topic })} ${unlockedText(d.unlocked)}` : t("chat.mastered", { topic: d.topic }), "trophy"),
      done: (d) => {
        doneData = d;
        clearTimeout(checkTimer);
        checkTimer = null;
        bubble.classList.remove("checking");
        waitNote = "";
        // Strežnik ni poslal okna, lokalni zaznavalnik pa je našel nujnost: lokalno okno.
        if (!nujnoEl && takoj) showNujno(takoj, { before: bubble });
        // Ves delež podrobnih razlag porabljen (strežnik, ai_out): gumba »Razloži podrobneje« ne kažemo več.
        state.aiOut = !!d.ai_out;
        // Predmet pogovora, ki ga je inštruktor pravkar določil (nov pogovor brez teme): formule v tem in naslednjih odgovorih.
        if (d.state?.subject && state.conversationId === sentTo && !state.chatFx?.symbols) state.chatFx = { subject: d.state.subject, symbols: null };
        pacer.finish(d.text);
        chatReply(d.text); // mehurček, če klepet ni na zaslonu (public/okna.js)
        // Pogovor je med odgovorom morda izbrisan ali zamenjan: naslov in stanje ostaneta odprtemu pogovoru.
        if (state.conversationId !== sentTo) return;
        if (d.state) renderState(d.state);
        if (d.title) $("#chat-title").textContent = d.title;
      },
      error: (d) => {
        clearTimeout(checkTimer);
        bubble.classList.remove("checking");
        waitNote = "";
        showNujno(d.nujno || lokalnoNujno(text), { before: bubble, meja: true });
        bubble.classList.add("error");
        // Strežnik se ustavlja zaradi posodobitve (server/index.js): besedilo v jeziku vmesnika.
        pacer.finish(d.posodobitev ? t("off.serverBusy") : d.error);
        pacer.skip();
        if (state.conversationId === sentTo && !deep) restoreDraft(draft ?? text, image); // vrni besedilo za ponovni poskus
      },
    });
    clearTimeout(checkTimer);
    waitNote = ""; // tok se je končal: napis med čakanjem ne ostane v mehurčku
    pacer.finish();
    pacer.done.then(() => {
      bubble.classList.remove("typing");
      bubble.removeEventListener("click", skip);
      bubble.removeAttribute("title");
      // Odgovor, ki samo spremeni nastavitve, ne potrebuje »Razloži podrobneje«.
      if (doneData && !doneData.settings) addDeepButton(bubble, doneData.deep);
      // Ne, če je učenec med počasnim izpisom že poslal novo sporočilo (gumb samo pri zadnjem odgovoru).
      // bubble.isConnected: učenec je med izpisom morda odprl drug pogovor.
      if (doneData?.full_offer && bubble.isConnected && !bubble.nextElementSibling) addFullButton(bubble);
      if (doneData?.choices && bubble.isConnected && !bubble.nextElementSibling) {
        // Gumbi pridejo po izpisu: če je bil učenec na dnu, jih pokažemo (na telefonu bi bili pod robom).
        const box = $("#messages");
        const atBottom = box.scrollHeight - box.scrollTop - box.clientHeight < 80;
        addChoices(bubble, doneData.choices);
        if (atBottom) requestAnimationFrame(() => (box.scrollTop = box.scrollHeight));
      }
      if (doneData?.open) addOpen(bubble, doneData.open);
      if (doneData?.text && !doneData.open?.some((x) => x.kind === "graph")) addGraphButton(bubble, doneData.text);
      if (cardsData) addCardsNote(bubble, cardsData);
      if (allowanceData) addAllowanceNote(bubble, allowanceData);
      if (doneData?.id) addMsgFoot(bubble, doneData);
      if (proposal) addProposal(bubble, proposal, { onConfirm: confirmChatProposal });
      checkReplyFits(bubble, doneData?.id);
      if (state.pacer === pacer) state.pacer = null;
      // Nov jezik: vmesnik se naloži znova v njem (ko je odgovor izpisan).
      if (newLanguage && newLanguage !== currentLang()) setTimeout(() => setLanguage(newLanguage), 1200);
      refreshUsageMeter();
    });
    await loadConversations();
  } catch (err) {
    // Odgovor, prekinjen sredi izpisa: pokažemo, kar je prišlo, brez pike »piše« (prazen mehurček odstranimo).
    if (pacer) {
      pacer.finish();
      pacer.skip();
      if (state.pacer === pacer) state.pacer = null;
    }
    if (bubble) {
      bubble.classList.remove("typing");
      bubble.classList.remove("checking");
      bubble.removeAttribute("title");
      bubble.querySelector(".wait-note")?.remove(); // napis med čakanjem ni del odgovora
      if (!shownText.trim() || !bubble.textContent.trim()) bubble.remove();
    }
    // Brez povezave ali prekinjen odgovor: lokalni zaznavalnik (strošek 0).
    if (text) showNujno(lokalnoNujno(text), { meja: true });
    // Izklopljen klepet: samo obvestilo nad poljem, vprašanje ostane v polju.
    if (err.chatOff) {
      userEl?.remove();
      if (!$("#messages .msg")) renderEmptyChat(); // prazen pogovor spet pokaže pozdrav in predloge
      $("#chat-off").hidden = false;
      if (!deep) restoreDraft(draft ?? text, image);
      return;
    }
    // Prekinjena povezava (npr. med objavo nove različice) je TypeError z »network error« v angleščini: učenec
    // dobi razumljivo obvestilo, vprašanje ostane v polju za ponovno pošiljanje.
    const dropped = err instanceof TypeError && /^(network ?error|failed to fetch|load failed|networkerror)/i.test(err.message);
    if (!dropped && !err.limit) console.error(err); // meja porabe je pričakovan odgovor, ne napaka aplikacije
    // Internet dela (navigator.onLine), Evklid pa ne odgovori: ne »Ni povezave z internetom« (UX maturanta 11).
    // Samo, ko se vprašanje spodaj vrne v polje (ne pri »Razloži podrobneje«).
    const nedosegljiv = err.offline && !deep && navigator.onLine !== false;
    if (err.limitBody && FREE_LIMIT_CODES.has(err.limitBody.code)) await showLimitCard($("#messages"), err.limitBody, limitCardCtx());
    else addMessage("assistant", nedosegljiv ? t("off.serverUnreachable") : dropped ? t("off.serverBusy") : err.message, false, { error: true });
    // Neuspelo pošiljanje (omrežje, strežnik): besedilo in fotografija se vrneta v polje, da se ne izgubita.
    // Meja porabe: ne (sporočilo ostane v oblačku, polje prazno).
    // »Razloži podrobneje« (deep) se ne vrne v polje (kot mobilna): ponovno pošiljanje bi šlo kot navadno vprašanje.
    if (!err.limit && !deep) restoreDraft(draft ?? text, image);
  } finally {
    state.sending = false;
    sprememba(); // odgovor je v pogovoru: kopije, prenesene vnaprej med pisanjem, niso več sveže
    $("#send").disabled = false;
    if (currentView === "chat" || isFloating("chat")) markChat(); // učenec je v pogovoru: 10 min teče od zdaj
  }
}

// --- varnostni odgovor (public/nujno.js, besedila potrdil j 6. 11.) ---
// Lokalni zaznavalnik v brskalniku: brez povezave in kot rezerva, ko strežnik ne pošlje vrste.
function lokalnoNujno(text) {
  const vrsta = zaznajNujno(text);
  return vrsta ? { vrsta, izs: izsiljevanje(text) } : null;
}
// Okno na vrh vidnega dela klepeta, razen če je učenec seznam sam odmaknil navzgor (pregled B2).
function nujnoNaVrh(el) {
  const box = $("#messages");
  if (!el?.isConnected || el._odmaknjen?.()) return;
  el.scrollIntoView?.({ block: "start" });
}
// Številke v besedilu krepko (kartica: **112**), pregled B.
function krepke(html, p) {
  const nums = [p.sos, p.policija, p.otroci, p.odrasli, p.stevilka].filter(Boolean).sort((a, b) => b.length - a.length);
  if (!nums.length) return html;
  const re = new RegExp(`(?<![0-9])(${nums.map((x) => x.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")).join("|")})(?![0-9])`, "g");
  return html.replace(re, "<strong>$1</strong>");
}
// Okno z varnostnim odgovorom: ni napaka, se zapre (×), inštruktorja ne ustavi. before: nad tem mehurčkom.
// meja: učenec ni dobil odgovora inštruktorja (opomba, da se ne šteje med vprašanja).
function addNujno(n, { before = null, meja = false } = {}) {
  const box = $("#messages");
  box.querySelector(".empty")?.remove();
  const el = document.createElement("section");
  el.className = `msg nujno-card nujno-${n.vrsta}`;
  el.setAttribute("role", "alert");
  // Bralnik zaslona prebere naslov in vsebino (aria-labelledby, ne aria-label: pregled B2).
  const hid = `nujno-h-${Date.now()}`;
  el.setAttribute("aria-labelledby", hid);
  // Številke vedno tu: strežnik ne pozna države naprave (učenec brez izbrane države, telefon v HR …).
  const st = stevilke(state.student?.settings, drzavaNaprave());
  // Parameter [ključ, parametri] (ure, splošno ime linije) najprej prevedemo.
  const tr = ([k, p]) => t(k, Object.fromEntries(Object.entries(izoliraj(p)).map(([a, v]) => [a, Array.isArray(v) ? t(v[0], v[1]) : v ?? ""])));
  const [head, ...rest] = vrstice(n.vrsta, st, { izsiljevanje: !!n.izs });
  const calls = klici(n.vrsta, st).filter(Boolean);
  el.innerHTML =
    `<button type="button" class="nujno-zapri" aria-label="${escapeHtml(t("nujno.zapri"))}">${icon("x")}</button>` +
    `<h3 id="${hid}">${escapeHtml(tr(head))}</h3>` +
    rest.map((v) => `<p>${krepke(escapeHtml(tr(v)), v[1])}</p>`).join("") +
    `<div class="nujno-klici">${calls.map((c) => `<a class="nujno-klic" href="${telHref(c)}">${icon("phone")} ${escapeHtml(t("nujno.klic", izoliraj({ n: c })))}</a>`).join("")}</div>` +
    `<p class="nujno-opomba">${escapeHtml(t(opomba(st, meja)))}</p>`;
  el._st = st;
  // Po zaprtju fokus v polje za vnos (samo z miško in tipkovnico: na telefonu se tipkovnica ne odpre sama).
  const zapri = () => {
    el.remove();
    if (!matchMedia("(hover: none)").matches) $("#input")?.focus();
  };
  el.querySelector(".nujno-zapri").addEventListener("click", zapri);
  // Esc zapre okno, ko je fokus v njem (pregled B).
  el.addEventListener("keydown", (e) => {
    if (e.key === "Escape") zapri();
  });
  // Učenec je seznam sam pomaknil navzgor (bere starejša sporočila): okna ne vlečemo na vrh.
  const top0 = box.scrollTop;
  const atBottom = box.scrollHeight - box.scrollTop - box.clientHeight < 80;
  el._odmaknjen = () => !atBottom && box.scrollTop < top0 - 40;
  if (before?.isConnected) box.insertBefore(el, before);
  else box.appendChild(el);
  nujnoNaVrh(el);
  return el;
}

// Pripravljeno vprašanje (kalkulator, skener, 3D, kotiček, predlog) v polje: učenčevega osnutka ne prepiše,
// ampak ga doda na konec v novi vrstici (j, 6. 11.: nikoli izgube vnosa).
function fillInput(text) {
  const box = $("#input");
  const typed = box.value.replace(/\s+$/, "");
  box.value = typed ? `${typed}\n\n${text}` : text;
  chatDraftSave();
  autoGrow();
  box.focus();
  box.setSelectionRange?.(box.value.length, box.value.length);
}

// Osnutek vprašanja za vsak pogovor (UX maturanta 2 in 9) v sessionStorage: preživi osvežitev strani (telefon zavihek
// v ozadju pogosto naloži znova) in »Nadaljuj tukaj« ob prevzemu profila (account.js osveži stran). Po pošiljanju se
// zbriše. Nov, še neustvarjen pogovor ima ključ »nov«.
// Največ 20 000 znakov (prilepljeno dolgo besedilo ne zasede shrambe zavihka). Izbris pogovora in »Nov pogovor«
// osnutek tega pogovora pobrišeta (pri »Nov pogovor« besedilo iz polja preide k novemu pogovoru).
const chatDraftKey = (conv) => `evklid.osnutek.${state.student?.id}.${conv || "nov"}`;
function chatDraftGet(conv) {
  try {
    return (state.student && sessionStorage.getItem(chatDraftKey(conv))) || "";
  } catch {
    return "";
  }
}
function chatDraftSave(conv = state.conversationId, v = $("#input")?.value || "") {
  if (!state.student) return;
  try {
    if (v.trim()) sessionStorage.setItem(chatDraftKey(conv), v.slice(0, 20000));
    else sessionStorage.removeItem(chatDraftKey(conv));
  } catch {}
}
// Prazno polje dobi osnutek odprtega pogovora (ob zagonu in ob odprtju pogovora); vneseno besedilo ostane.
function chatDraftRestore() {
  const box = $("#input");
  const v = box && !box.value.trim() ? chatDraftGet(state.conversationId) : "";
  if (!v) return;
  box.value = v;
  box.dispatchEvent(new Event("input")); // višina polja in izris formul kot pri tipkanju
}

// Besedilo neuspelega sporočila nazaj v polje; osnutka, ki ga je učenec medtem (ali že prej) napisal, ne prepiše.
// (Pri sporočilu iz polja je polje ob pošiljanju izpraznjeno; kar je v njem zdaj, je nov osnutek.)
function restoreDraft(text, image) {
  const box = $("#input");
  if (text && !box.value.trim()) {
    box.value = text;
    chatDraftSave();
    autoGrow();
  }
  if (image && !state.image) {
    state.image = image;
    $("#image-preview img").src = image.url;
    $("#image-preview").hidden = false;
  }
}

// Odgovor inštruktorja ne gre v vidni del klepeta (telefon z odprto tipkovnico ali ploščo): pokažemo ga v oknu.
function checkReplyFits(bubble, id) {
  const box = $("#messages");
  if (!bubble?.isConnected || !box.offsetParent || !matchMedia("(hover: none) and (pointer: coarse)").matches) return;
  const typing = document.activeElement?.matches?.("textarea, input:not([type=checkbox]):not([type=radio])");
  if (!typing && !document.body.classList.contains("pad-open")) return;
  if (bubble.offsetHeight <= box.clientHeight * 1.1) return;
  const copy = bubble.cloneNode(true);
  copy.querySelectorAll("button, .msg-foot, .graph-btn").forEach((b) => b.remove());
  showFull({ kind: "reply", sig: String(id || bubble.textContent.length), title: t("nav.chat"), html: copy.innerHTML });
}

// Kartica ob porabljenih brezplačnih vprašanjih: Vadnica odpre temo pogovora (če jo ima) ali dnevno vajo.
const limitCardCtx = () => ({
  api,
  toast,
  level: stopnja(state.student),
  inApp: / EvklidApp\//.test(navigator.userAgent),
  openAccount: () => $("#account-tab").click(),
  openPractice: () => (state.chatFx?.topic?.id ? openTopic(state.chatFx.topic.id) : startSession("daily", { path: state.pathKey })),
  key: () => `${state.student?.id ?? ""}|${state.conversationId ?? ""}`,
});

// Obvestilo pod odgovorom: koliko podrobnih razlag je še ostalo (nikoli € ali $). Gumb za dokup samo, ko ga
// strežnik dovoli (polnoleten imetnik, profil 15+, ena ponudba naenkrat).
function addAllowanceNote(bubble, d) {
  const el = document.createElement("div");
  el.className = "cards-note allowance-note";
  // Pri 80 % dve vrstici: obvestilo, pod njim preostanek (»Podrobne razlage v tem obdobju: še 6«).
  // Pri 100 % še, kaj sledi hitremu načinu (do konca obdobja naročnine, aiPeriodEnd, vsak dan kot brezplačni paket, server/poraba/usage.js tailToday).
  const base = d.stage === "out" ? (d.spread ? `${escapeHtml(t("ai.out"))}<br><small>${escapeHtml(t("ai.then"))}</small>` : escapeHtml(t("ai.out"))) : `${escapeHtml(t("ai.low"))}<br><small>${escapeHtml(t("ai.left", { n: d.left }))}</small>`;
  // Družina: obvestilo velja za skupen delež vseh profilov.
  const text = d.pool ? `${base}<br><small>${escapeHtml(t("ai.pool"))}</small>` : base;
  el.innerHTML = `<div class="cn-head">${icon("info")} <span>${text}</span></div>${d.buy ? `<button type="button" class="text-btn">${escapeHtml(t("ai.buy"))} ${icon("chevron-right")}</button>` : ""}`;
  el.querySelector("button")?.addEventListener("click", () => $("#account-tab").click());
  bubble.appendChild(el);
}

async function readSse(res, handlers) {
  const reader = res.body.getReader();
  const decoder = new TextDecoder();
  let buf = "";
  for (;;) {
    const { value, done } = await reader.read();
    if (done) break;
    buf += decoder.decode(value, { stream: true });
    let idx;
    while ((idx = buf.indexOf("\n\n")) !== -1) {
      const chunk = buf.slice(0, idx);
      buf = buf.slice(idx + 2);
      const event = /^event: (.*)$/m.exec(chunk)?.[1];
      const data = /^data: (.*)$/m.exec(chunk)?.[1];
      if (event && data && handlers[event]) handlers[event](JSON.parse(data));
    }
  }
}
// Polje raste z besedilom do 40 % vidne višine (tudi z odprto tipkovnico), nato drsi; nobena vrstica ni odrezana.
// Če besedilo ne gre več v polje, se samodejno pokaže v večjem oknu (public/vmesnik/razpri.js). Zadnja sporočila
// ostanejo vidna nad poljem.
function autoGrow(stick, again) {
  const box = $("#messages");
  const atBottom = typeof stick === "boolean" ? stick : box.scrollHeight - box.scrollTop - box.clientHeight < 80;
  // Ležeč telefon (UX PR 2): dolgo vprašanje (npr. iz 3D sveta ali poskusa) ne vzame sporočil, polje največ tri vrstice.
  const lezece = matchMedia("(orientation: landscape) and (max-height: 500px)").matches;
  const max = lezece ? 72 : Math.max(80, Math.round((window.visualViewport?.height || window.innerHeight) * 0.4));
  input.style.maxHeight = `${max}px`;
  input.style.height = "auto";
  // Formule (ulomek, koren …) se izrišejo kar v polju (public/predogled-vnosa.js): višina po izrisu, ne po surovem zapisu.
  const izris = input.classList.contains("vnos-izrisan") ? Number(input.dataset.izrisVisina) || 0 : 0;
  const h = izris || input.scrollHeight;
  input.style.height = `${Math.min(h, max)}px`;
  input.style.overflowY = h > max && !izris ? "auto" : "hidden";
  // Telefon: daljše besedilo dobi celo širino vrstice, gumbi gredo pod polje (nazaj šele, ko je polje prazno).
  const row = input.closest(".composer-row");
  const multi = h > 60 || (row.classList.contains("multi") && !!input.value);
  // Samo enkrat: v ozkem oknu se prazno polje z zavitim namigom sicer preklaplja v neskončnost (prekoračen sklad).
  if (multi !== row.classList.contains("multi") && !again) {
    row.classList.toggle("multi", multi);
    return autoGrow(atBottom, true); // širina polja se je spremenila: višino izmerimo znova
  }
  if (atBottom) box.scrollTop = box.scrollHeight;
  if (h > max + 2 && input.value.trim() && input.offsetParent) showFull({ kind: "composer", title: t("full.message"), field: input });
  else if (fullOpen("composer") && (h <= max || !input.value.trim())) closeFull();
}

// Glasovni vnos (brskalnik, sl-SI): public/klepet/speech.js se naloži po zagonu (ni del prvega odprtja). Za mlajše od 15 let
// le s stikalom starša v Računu (j 10. 11.); nacin "glas" ob pošiljanju preveri tudi strežnik. Tipkanje dela vedno.
const glasOk = {};
const glasZa = (id) => api(`/api/students/${id}/ustno`).then((r) => (glasOk[id] = r?.glas?.dovoljen !== false), () => true);

// ---------- fotografije ----------

// Slika za inštruktorja: največ 1200 px (lahki način 900 px, kakovost 0,6), da je pošiljanje hitro in poceni.
// Vir je datoteka (prilepljena slika) ali slika iz skenerja (data URL).
async function scaledImage(src) {
  // data URL brez fetch (pravila CSP za connect-src ga ne dovolijo): prek elementa <img>.
  let bitmap = src;
  if (typeof src === "string") {
    bitmap = new Image();
    bitmap.src = src;
    await bitmap.decode();
  } else bitmap = await createImageBitmap(src);
  const lite = liteActive();
  const scale = Math.min(1, (lite ? 900 : 1200) / Math.max(bitmap.width, bitmap.height)); // manjša slika = manj žetonov
  const canvas = document.createElement("canvas");
  canvas.width = Math.round(bitmap.width * scale);
  canvas.height = Math.round(bitmap.height * scale);
  canvas.getContext("2d").drawImage(bitmap, 0, 0, canvas.width, canvas.height);
  const url = canvas.toDataURL("image/jpeg", lite ? 0.6 : 0.8);
  return { media_type: "image/jpeg", data: url.split(",")[1], url };
}
function showImage(img) {
  state.image = img;
  $("#image-preview img").src = img.url;
  $("#image-preview").hidden = false;
}
async function loadImage(file) {
  if (!file || !file.type.startsWith("image/")) return;
  showImage(await scaledImage(file));
}
function clearImage() {
  state.image = null;
  $("#image-preview").hidden = true;
}
// Kamera v Inštruktorju (j 17. 11.: en vhod za fotografijo, skener namesto neposredne slike): zajem, izrez, branje,
// učenec prepis pregleda in popravi, nato gre naloga v odprti pogovor (predmet, način in letnik ostanejo).
// Fotografija gre zraven le, če jo učenec pusti označeno (skica, graf ali branje ni uspelo).
function scanFromChat(on) {
  state.scanFromChat = on;
  const back = $("#view-scan .me-back span");
  if (back) back.textContent = t(on ? "nav.chat" : "nav.me");
}
async function scanToChat({ text, image }) {
  // Pomanjšana kot slika iz polja; če pomanjšanje ne uspe, gre izvirni izrez (nikoli se ne izgubi).
  const img = image ? await scaledImage(image).catch(() => ({ media_type: "image/jpeg", data: image.split(",")[1], url: image })) : null;
  showView("chat");
  // Odgovor se še izpisuje ali je klepet izklopljen: naloga in fotografija gresta v polje (nič se ne izgubi),
  // učenec ju pošlje sam.
  if (state.sending || !$("#chat-off").hidden) {
    if (text) fillInput(text);
    if (img && !state.image) showImage(img);
    return $("#input").focus();
  }
  $("#input").focus(); // fokus nazaj v polje za pisanje (dostopnost), pošiljanje ga ne potrebuje
  send(text, { image: img });
}

export { ucniKontekstConv, askTutorFrom, addMessage, openUstno, send, fillInput, chatDraftGet, chatDraftSave, chatDraftRestore, restoreDraft, autoGrow, glasOk, glasZa, scaledImage, showImage, loadImage, clearImage, scanFromChat, scanToChat };
