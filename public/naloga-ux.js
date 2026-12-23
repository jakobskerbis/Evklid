// Pot nazaj na nalogo, čakanje in napake v Vadnici (UX-121, 126–134, 142, 157; docs/NACRT-UX-UI.md §3). Ločeno od
// vadnica.js, ki je tik pod mejo velikosti datoteke. Naloži se z vadnico (zasloni-vnaprej.js), ne s prvim odprtjem.
import { icon } from "./icons.js";
import { t } from "./i18n-osnova.js";
import { lessonFromTopic, izNaloge, uciTab } from "./uci-se.js";
import { isFloating } from "./okna.js";

// Strežnik lahko sprejme zahtevo in ne odgovori (UX-132): po tem času jo prekinemo (api({ rok }), restart-retry.js) in
// učenec dobi napako in gumb; prej je »Preverjam …« ostal brez konca. Čakanje med objavo nove različice (~70 s ponovnih
// poskusov s pasico »Evklid se posodablja«) roka ne porabi, zato odgovor ne gre na strežnik dvakrat.
export const CAKAJ_MS = 30000;

/** Gumb med čakanjem: takoj onemogočen (dvojni dotik), napis »Nalagam …« šele po 300 ms. Vrne funkcijo, ki ga sprosti. */
export function zasedi(btn) {
  if (!btn || btn.disabled) return () => {};
  const prej = btn.innerHTML;
  btn.disabled = true;
  btn.setAttribute("aria-busy", "true");
  const ura = setTimeout(() => (btn.textContent = t("common.loading")), 300);
  return () => {
    clearTimeout(ura);
    btn.disabled = false;
    btn.removeAttribute("aria-busy");
    btn.innerHTML = prej;
  };
}

/** Napaka z gumbom »Poskusi znova« (UX-134). besedilo je že ubežano. */
export function napakaZnova(besedilo, znova) {
  const el = document.createElement("div");
  el.className = "nalozi-napaka";
  el.setAttribute("role", "alert");
  el.innerHTML = `<div class="fb bad">${icon("circle-x")}<span>${besedilo}</span></div><div class="actions"><button type="button" class="primary">${t("task.retry")}</button></div>`;
  el.querySelector("button").addEventListener("click", () => {
    const mesto = el.parentElement;
    el.remove();
    znova();
    // Gumb je izginil: tipkovnica in bralnik zaslona nadaljujeta pri nalogi, ne na začetku strani.
    if (!document.activeElement || document.activeElement === document.body) {
      const cilj = mesto?.closest("#practice") || mesto;
      if (!cilj?.isConnected) return;
      if (!cilj.hasAttribute("tabindex")) cilj.setAttribute("tabindex", "-1");
      cilj.focus({ preventScroll: true });
    }
  });
  return el;
}

/** Napaka v vidni del; še enkrat, ko se tipkovnica zapre (njena zapora prekine gladki pomik, UX-130). */
export function pokaziNapako(el) {
  const pomik = () => el.isConnected && el.scrollIntoView({ block: "nearest", behavior: "smooth" });
  pomik();
  setTimeout(pomik, 400);
}

// Stran teme ali serije ostane v pogledu, dokler je ne zamenja druga: vrnitev jo samo pokaže, z istim vnosom, namigi in
// mestom. Če je medtem ni več (osvežena tema), se tema odpre znova.
function naStran({ showView, openTopic, id }) {
  const stran = document.getElementById("topic-content")?.firstElementChild;
  const pogled = document.getElementById("view-topic");
  const okno = window.scrollY;
  const vrh = pogled?.scrollTop || 0;
  return {
    ime: stran?.querySelector("h1")?.textContent.trim() || t("topic.practice"), // ime teme ali serije (»Današnji trening«)
    mesto() {
      if (!stran?.isConnected) return id ? openTopic(id) : showView("path");
      if (pogled) pogled.scrollTop = vrh;
      window.scrollTo(0, okno);
    },
  };
}

// Lekcija v Učbeniku: vrnitev jo pokaže na istem mestu, z njenim gumbom ← na nalogo vred (leaveUci ga sicer pozabi).
function vLekcijo(prej) {
  const ime = document.querySelector("#view-textbook .tb-title")?.textContent.trim();
  if (uciTab() !== "textbook" || !ime) return null;
  if (ime === prej?.ime) return prej;
  const naloga = izNaloge();
  return { view: "uci", ime, mesto: () => lessonFromTopic(naloga) }; // mesto v lekciji ohrani textbook.js (tb.lessonY)
}

/**
 * Odpre pogovor o nalogi ali temi in pošlje vprašanje; ←, Nazaj in gumb »Nazaj na: …« vrnejo na isto mesto (UX-121,
 * state.chatReturn, app.js chatReturnBack). odpri() ustvari pogovor in vrne { conv, text }.
 */
export async function klepetIzNaloge(deps, odpri) {
  const { state, naTemi, naLekciji, showView, loadConversations, openConversation, send } = deps;
  let s = naTemi ? naStran(deps) : naLekciji ? vLekcijo() : null; // mesto, preden se pogled zamenja
  const { conv, text } = await odpri();
  if (s?.view === "uci") s = vLekcijo(s); // učenec je medtem lahko odprl drugo lekcijo
  await loadConversations();
  showView("chat");
  if ((await openConversation(conv)) === false) return; // AUDIT-236: učenec je medtem odprl drug pogovor
  // Klepet v premičnem oknu: naloga ostane v glavnem pogledu, vrnitve ni treba.
  state.chatReturn = s && !isFloating("chat") ? { view: s.view || "topic", open: s.mesto, conv, oznaka: s.ime } : null;
  send(text);
}

/** »Lekcija« s strani teme ali ob nalogi (UX-128): gumb ← v lekciji in Nazaj vrneta na isto mesto. */
export function lekcijaIzNaloge(deps, openLesson) {
  const s = naStran(deps);
  if (!isFloating("uci")) lessonFromTopic({ id: deps.id, ime: s.ime, nazaj: () => (deps.showView("topic"), s.mesto()) });
  return openLesson(deps.id);
}

const cisto = (s) => String(s || "").replace(/\s+/g, " ").trim();
/** Namig ob napačnem odgovoru, ki je že odprt v lestvi namigov, se ne ponovi. */
export function brezPodvojenegaNamiga(fb, lestev) {
  const ze = cisto(lestev?.textContent);
  if (!ze) return;
  for (const n of fb.querySelectorAll(":scope > .fb.hint")) {
    const kopija = n.cloneNode(true);
    kopija.querySelector("b")?.remove();
    const b = cisto(kopija.textContent);
    if (b && ze.includes(b)) n.remove();
  }
}

/** »Poskusi znova« (UX-127): sporočilo in gumbi gredo, namig in razlaga napake ostaneta ob nalogi. */
export function pocistiIzid(fb) {
  for (const el of [...fb.children]) if (!el.matches(".fb.hint, .fb.mistake")) el.remove();
}

/**
 * Naloga z izbiro (UX-157): izbrana možnost je označena do naslednje izbire; ob rešitvi še pravilna. Brez izida (odgovor
 * je na poti) in ob že preverjeni nalogi, ki rešitve ne pove, je izbrana, a brez sodbe.
 */
export function oznaciIzbiro(card, i, izid) {
  const { correct, correctIndex, closed } = izid || {};
  const sodba = !!izid && !(closed && correctIndex == null);
  card.querySelectorAll(".choices .choice").forEach((b) => {
    const izbrana = b.dataset.i === String(i);
    // correctIndex ima prednost: že preverjena naloga vrne izid prejšnje izbire, ne te, ki je zdaj označena.
    const prava = correctIndex != null ? b.dataset.i === String(correctIndex) : sodba && !!correct && izbrana;
    b.classList.toggle("izbrana", izbrana && !sodba);
    b.classList.toggle("bad", sodba && izbrana && !prava);
    b.classList.toggle("right", prava);
    b.setAttribute("aria-pressed", String(izbrana));
  });
}

/** Naloga na vrh pogleda. */
export const naVrhNaloge = (box = document.getElementById("practice"), behavior = "smooth") => box?.scrollIntoView({ behavior, block: "start" });

/**
 * Pravkar odprta tema s testom predznanja pod razlago (»Vadi«, UX-142): naloga takoj na vrh. Razlaga nad njo se še
 * izrisuje (formule, pisava) in jo odrine, zato ostane pripeta 2 s oziroma do prvega dotika, kolesca ali tipke.
 */
export function pripniNalogo(box = document.getElementById("practice")) {
  if (!box) return;
  const uravnaj = () => naVrhNaloge(box, "instant");
  uravnaj();
  const ro = new ResizeObserver(uravnaj);
  if (box.parentElement) for (const el of box.parentElement.children) ro.observe(el);
  const DOGODKI = ["pointerdown", "wheel", "keydown", "touchstart"];
  const konec = () => {
    clearTimeout(ura);
    ro.disconnect();
    DOGODKI.forEach((d) => removeEventListener(d, konec, true));
  };
  const ura = setTimeout(konec, 2000);
  DOGODKI.forEach((d) => addEventListener(d, konec, { capture: true, passive: true }));
}

// Pravkar odprt namig je viden v celoti (UX-116: na telefonu je bil pod robom zaslona ali pod tipkovnico); daljši od
// zaslona se pokaže od začetka. Klic ob dotiku »Namig« začne spremljati učenca: če medtem (tudi med čakanjem na
// strežnik) sam premakne pogled, ga ne premikamo. Vrne { pokazi(namig), ustavi() }. Formule se prelomijo šele po izrisu,
// zato višini sledimo še pol sekunde.
const PREMIKI = ["touchmove", "wheel", "keydown"];
export function sledNamigu() {
  let ro = null;
  let konec = false;
  const ustavi = () => {
    konec = true;
    ro?.disconnect();
    for (const d of PREMIKI) removeEventListener(d, ustavi, { capture: true });
  };
  for (const d of PREMIKI) addEventListener(d, ustavi, { passive: true, capture: true });
  const pokazi = (namig) => {
    if (konec || !namig) return ustavi();
    const okvir = namig.closest("main");
    const pomik = () => namig.isConnected && namig.scrollIntoView({ block: namig.offsetHeight > (okvir?.clientHeight ?? innerHeight) ? "start" : "nearest" });
    ro = new ResizeObserver(pomik); // prvi klic pride takoj po izrisu
    ro.observe(namig);
    if (okvir) ro.observe(okvir); // tipkovnica se odpre ali zapre
    setTimeout(ustavi, 500);
  };
  return { pokazi, ustavi };
}
