// Laboratorij (zavihek v »Uči se«, public/uci-se.js): vsi virtualni poskusi na enem mestu, po predmetih,
// najprej učenčev predmet in razred. Klik na poskus ga odpre čez celo širino; »← Laboratorij«, Esc ali
// tipka Nazaj (labBack v app.js) vrnejo na seznam. Strežnik: server/orodja/laboratorij.js (zaklep kot v učbeniku).
import { t } from "./i18n-osnova.js";
import { icon } from "./icons.js";
import { mountSim } from "./sim/index.js";
import { isStoreApp } from "./pay-ui.js";

let D = null; // { api, escapeHtml, getStudent, openLesson, askTutor(text, oznaka) }
let data = null; // { sid, myPath, experiments, offers }
let openKey = null; // odprt poskus
let shownKey = null; // poskus, ki je zdaj narisan

const view = () => document.getElementById("view-lab");
// Zavihek je skrit tudi, ko je skrit pogled »Uči se« okoli njega.
const hidden = () => !view() || !!view().closest("[hidden]");
const box = () => document.getElementById("lab-content");
const esc = (s) => D.escapeHtml(String(s ?? ""));
const find = (key) => data?.experiments.find((x) => x.key === key);

export function initLab(deps) {
  D = deps;
  const root = view();
  if (!root) return;
  root.addEventListener("click", (e) => {
    const go = e.target.closest("[data-lab-open]");
    if (go) return openExperiment(go.dataset.labOpen);
    const topic = e.target.closest("[data-lab-topic]");
    if (topic) return D.openLesson(topic.dataset.labTopic);
    const vaja = e.target.closest("[data-lab-practice]");
    if (vaja) return D.practice?.(vaja.dataset.labPractice)?.catch?.(() => D.toast?.(t("lab.error")));
    if (e.target.closest("[data-lab-back]")) return labBack();
    // »Vprašaj inštruktorja«: klepet z vpisanim začetkom vprašanja; poskus ostane odprt, vrnitev iz klepeta (app.js).
    // Posnetek stanja (nastavitve, odčitki, zapisane meritve; public/sim/lab.js stanjePoskusa) gre z vprašanjem kot
    // skrit kontekst (server/instruktor/ucni-kontekst.js). Modul lab.js je že naložen, ker je poskus odprt.
    if (e.target.closest("[data-lab-ask]")) {
      const x = find(openKey);
      if (!x || x.locked) return;
      const mount = box().querySelector(".lab-mount");
      // Med maturitetnim poskusom inštruktor ne pomaga (gumb je skrit, public/lab.css); po oddaji spet.
      if (mount?.dataset.matura === "tece") return;
      const kontekst = { v: 1, sourceType: "lab", sourceId: x.key }; // temo izbere strežnik (učenčeva pot)
      import("./sim/lab.js")
        .then((m) => Object.assign(kontekst, m.stanjePoskusa(mount)))
        .catch(() => {})
        .then(() => D.askTutor?.(t("lab.askText", { title: x.title }), x.title, kontekst));
      return;
    }
    if (e.target.closest("[data-lab-upgrade]")) document.querySelector("#account-tab")?.click();
  });
  // Esc v odprtem poskusu: nazaj na seznam (ne, ko je odprt meni ali okno, ki Esc porabi samo).
  // Tudi na pogledu samem, da v premičnem oknu (public/okna.js) Esc najprej vrne na seznam, šele nato zapre okno.
  const onEsc = (e) => {
    if (e.key !== "Escape" || e.defaultPrevented || !openKey || hidden()) return;
    const shown = (el) => !el.closest("[hidden]") && el.getClientRects().length > 0;
    if ([...document.querySelectorAll('[aria-modal="true"], [role="listbox"], [role="menu"]')].some(shown)) return;
    const at = e.target;
    if (at !== document.body && !root.contains(at)) return;
    if (at.matches?.("textarea, select, input:not([type=range], [type=checkbox], [type=radio], [type=button])")) return;
    if (labBack()) e.preventDefault();
  };
  root.addEventListener("keydown", onEsc);
  document.addEventListener("keydown", onEsc);
}

// Prikaz pogleda: seznam ali že odprt poskus (ostane, kot je bil, npr. po skoku v kalkulator).
export async function showLab() {
  const s = D?.getStudent();
  if (!s || !box()) return;
  if (data && data.sid !== s.id) openKey = null; // drug profil: seznam znova
  if (openKey && shownKey === openKey && box().querySelector(".lab-stage") && !find(openKey)?.locked) return; // zaklenjen: znova (morda je zdaj odklenjen)
  if (!data || data.sid !== s.id) box().innerHTML = `<p class="muted">${esc(t("common.loading"))}</p>`;
  try {
    const r = await D.api(`/api/students/${s.id}/lab`);
    if (D.getStudent()?.id !== s.id) return; // med nalaganjem zamenjan profil: velja novejši klic
    data = { ...r, sid: s.id };
  } catch {
    if (D.getStudent()?.id !== s.id) return;
    box().innerHTML = `<p class="muted">${esc(t("lab.error"))}</p>`;
    return;
  }
  if (openKey && find(openKey)) return renderExperiment();
  openKey = null;
  renderList();
}

// Iz lekcije (»Poskus v laboratoriju«): ta poskus se odpre, ko se pokaže zavihek Laboratorij (showLab).
export function openLabExperiment(key) {
  openKey = key || null;
}

// Tipka Nazaj ali Esc: iz poskusa na seznam. Vrne true, če je bil poskus odprt.
export function labBack() {
  if (!openKey || hidden()) return false;
  const key = openKey;
  openKey = null;
  renderList();
  view().classList.remove("lab-open");
  const card = box().querySelector(`[data-lab-card="${CSS.escape(key)}"] [data-lab-open]`);
  card?.focus({ preventScroll: true });
  card?.closest(".lab-card")?.scrollIntoView({ block: "center" });
  return true;
}

function openExperiment(key) {
  if (!find(key)) return;
  openKey = key;
  renderExperiment();
  window.scrollTo(0, 0);
  view().scrollTop = 0;
}

const subjectName = (s) => {
  const name = t(`subj.${s}`);
  return name === `subj.${s}` ? s : name;
};

// Teme za »Preveri se« (C4): vse teme najbolje razvrščene poti (učenčeva pot najprej, server/orodja/laboratorij.js), največ 3.
// Poskus, ki pokrije več tem iste poti (lab-lom: Odboj in Lom svetlobe), dobi gumb za vsako (pregled #1041).
function vajaTeme(x) {
  const teme = x.topics || [];
  if (!teme.length) return [];
  const pot = teme.some((tp) => tp.path === data.myPath) ? data.myPath : teme[0].path;
  return teme.filter((tp) => tp.path === pot).slice(0, 3);
}

function topicsHtml(x) {
  return `<p class="lab-topics-label">${icon("book-open")}<span>${esc(t("lab.inTextbook"))}</span></p>
    <div class="lab-topics">${x.topics
      .map((tp) => {
        const lvl = tp.subject === x.subject ? tp.level : `${subjectName(tp.subject)}, ${tp.level}`;
        const mine = tp.path === data.myPath ? " mine" : "";
        return `<button type="button" class="lab-topic${mine}" data-lab-topic="${esc(tp.id)}" aria-label="${esc(`${t("lab.inTextbook")}: ${tp.name} (${lvl})`)}"><small dir="auto">${esc(lvl)}</small><span dir="auto">${esc(tp.name)}</span></button>`;
      })
      .join("")}</div>`;
}

function renderList() {
  shownKey = null;
  view()?.classList.remove("lab-open");
  const list = data?.experiments || [];
  if (!list.length) {
    box().innerHTML = `<p class="muted">${esc(t("lab.empty"))}</p>`;
    return;
  }
  const groups = [];
  for (const x of list) {
    let g = groups.find((y) => y.subject === x.subject);
    if (!g) groups.push((g = { subject: x.subject, items: [] }));
    g.items.push(x);
  }
  box().innerHTML =
    `<p class="muted lab-intro">${esc(t("lab.intro"))}</p><div class="lab-groups">` +
    groups
      .map(
        (g) => `<section class="lab-group${g.items.length > 1 ? " many" : ""}">
      <h2>${esc(subjectName(g.subject))}</h2>
      <div class="lab-grid">${g.items
        .map(
          (x) => `<article class="card lab-card${x.locked ? " locked" : ""}" data-lab-card="${esc(x.key)}">
          <div class="lab-card-head"><span class="ic">${icon("flask-conical")}</span><h3 dir="auto">${esc(x.title)}</h3>${x.locked ? `<span class="lab-lock" role="img" aria-label="${esc(t("lab.locked"))}" title="${esc(t("lab.locked"))}">${icon("lock")}</span>` : ""}</div>
          <p class="lab-desc" dir="auto">${esc(x.desc)}</p>
          ${topicsHtml(x)}
          <button type="button" class="${x.locked ? "secondary" : "primary"} lab-start" data-lab-open="${esc(x.key)}">${icon(x.locked ? "lock" : "play")}<span>${esc(t("lab.start"))}</span></button>
        </article>`,
        )
        .join("")}</div>
    </section>`,
      )
      .join("") +
    "</div>";
}

function renderExperiment() {
  const x = find(openKey);
  if (!x) return renderList();
  shownKey = openKey;
  view().classList.add("lab-open");
  const offers = data.offers;
  // Aplikacija iz trgovine: brez ponudbe paketov mimo trgovine.
  const showOffer = !isStoreApp() && (!offers || (offers.show && offers.prices));
  box().innerHTML = `<div class="lab-stage">
    <button type="button" class="ghost back lab-back" data-lab-back>${icon("arrow-left")}<span>${esc(t("nav.lab"))}</span></button>
    <span class="folio-study" aria-hidden="true"></span>
    <h2 class="lab-title" dir="auto">${icon("flask-conical")}<span>${esc(x.title)}</span></h2>
    <p class="lab-desc" dir="auto">${esc(x.desc)}</p>
    ${x.locked || !D.askTutor ? "" : `<button type="button" class="secondary lab-ask" data-lab-ask>${icon("message-circle")}<span>${esc(t("task.askTutor"))}</span></button>`}
    ${
      x.locked
        ? `<section class="card tb-locked lab-locked"><h2>${icon("lock")}<span>${esc(t("lab.lockedTitle", { title: x.title }))}</span></h2>
        <p>${esc(t("lab.lockedText"))}</p>
        ${showOffer ? `<button type="button" class="primary" data-lab-upgrade>${icon("sparkles")}<span>${esc(t("lab.packages"))}</span></button>` : ""}</section>`
        : `<section class="card lab-bench"><div class="lab-mount"></div></section>`
    }
    ${x.locked || !D.practice || !vajaTeme(x).length ? "" : `<section class="card lab-check"><p dir="auto">${icon("circle-check")}<span>${esc(t("lab.checkText"))}</span></p><div class="lab-check-go">${vajaTeme(x)
      .map((tp, i, all) => `<button type="button" class="${i ? "secondary" : "primary"}" data-lab-practice="${esc(tp.id)}">${icon("pencil")}<span dir="auto">${esc(all.length > 1 ? `${t("lab.check")}: ${tp.name}` : t("lab.check"))}</span></button>`)
      .join("")}</div></section>`}
    <div class="lab-foot">${topicsHtml(x)}</div>
  </div>`;
  const study = box().querySelector(".folio-study");
  if (study && !document.documentElement.classList.contains("lite"))
    import("./folio/studije.js").then(({ ozivi }) => ozivi(study, x.subject)).catch(() => study.remove());
  const m = box().querySelector(".lab-mount");
  if (m) m.dataset.labKey = x.key; // app.js odprtiPoskus: »Nastavi v poskusu« le v istem poskusu
  if (m) zazeni(x, m);
  box().querySelector("[data-lab-back]")?.focus({ preventScroll: true });
}

// Vodeni poskus (public/sim/lab-vodeno.js): pri poskusih s koraki izbira »Vodeno | Prosto« (in »Matura«, če ima poskus
// maturitetno nalogo), zapomnjena na napravi. Ob prvem odprtju je izbrano »Vodeno«; »Matura« se ne zapomni, ker vsak
// začetek naloge pobriše meritve. Uporaba laboratorija se šteje brez učenca (server/orodja/laboratorij.js → lab_uporaba).
const NACIN = "evklid.lab.nacin";
const beriNacin = () => {
  try {
    return localStorage.getItem(NACIN) === "prosto" ? "prosto" : "vodeno";
  } catch {
    return "vodeno";
  }
};
const shraniNacin = (n) => {
  try {
    localStorage.setItem(NACIN, n);
  } catch {}
};
function stej(key, nacin, dogodek) {
  const s = D?.getStudent();
  if (!s) return;
  D.api(`/api/students/${s.id}/lab/uporaba`, { method: "POST", body: { key, nacin, dogodek } }).catch(() => {});
}
// Šibke točke (docs/sibke-tocke.md, #1094): prvo preverjanje sklepa ali računa v poskusu (public/sim/lab.js →
// LAB_PREVERJENO, sibkaTocka) gre kot rezultat orodja k temi poskusa na učenčevi ravni šolanja (SIBKE_TEME).
async function zazeni(x, m) {
  // Profil ob odprtju poskusa: po menjavi profila (app.js selectStudent, poskus je lahko še odprt) se nič ne pošlje.
  const sid = D?.getStudent()?.id;
  m.addEventListener("evklid:lab-preverjeno", (e) => {
    const s = D?.getStudent();
    if (!s || s.id !== sid) return;
    // lab.js je že naložen (dogodek prihaja iz njega)
    import("./sim/lab.js")
      .then(({ sibkaTocka }) => {
        const body = sibkaTocka(x, e.detail);
        if (body) return D.api(`/api/students/${s.id}/tool-check`, { method: "POST", body });
      })
      .catch(() => {});
  });
  if (!(await mountSim(x.id, m, x.opts, x.title))) return;
  const { imaVodeno, vodi } = await import("./sim/lab-vodeno.js");
  if (!m.isConnected) return;
  if (!imaVodeno(x.key)) return stej(x.key, "brez", "odprt");
  const nacin = beriNacin();
  stej(x.key, nacin, "odprt");
  vodi(m, x.key, {
    nacin,
    onNacin: (n) => (n !== "matura" && shraniNacin(n), stej(x.key, n, "preklop")),
    onKonec: () => stej(x.key, "vodeno", "koncano"),
    onMatura: (d) => d === "oddano" && stej(x.key, "matura", "oddano"),
  });
}
