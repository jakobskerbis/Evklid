// Zvezek (1. različica, j 1. 12. 2026): samostojen del Evklida, beležnica s pisalom. Modul, besedila in slog se naložijo
// šele ob odprtju (app.js lenModul), samo ko je Zvezek računu odprt (server/zvezek.js, /api/account/status zvezek).
// Na napravi na dotik ali z znanim pisalom se piše; na računalniku je samo ogled.
//   knjiznica.js  seznam zvezkov      stran.js   risalni pogon        oblike.js  ravne oblike, karo, ravnilo
//   orodja.js     vrstica orodij      shramba.js strežnik in vrsta    poteza.js  zapis in obris poteze
//   evklid.js     most do kalkulatorja in inštruktorja (naslednje različice)
import { t as tg, currentLang } from "../i18n.js";
import { uiChain, LIVE_UI_LANGUAGES } from "../i18n/languages.js";
import { icon } from "../icons.js";
import { zavrzi } from "../odgovor.js";
import SL from "./sl.js";
import { izZapisa } from "./poteza.js";
import { ustvariPogon, narisiSlicico, pisaloZnano } from "./stran.js";
import { ustvariOrodja } from "./orodja.js";
import { ustvariShrambo } from "./shramba.js";
import { prikaziKnjiznico, okence } from "./knjiznica.js";

let D = null; // { box, getStudent, back, toast, escapeHtml }
let dicts = [SL];
let loaded = null;
let shramba = null;
let shrambaZa = null;
let urejevalnik = null; // { zapri }

export function t(key, vars = {}) {
  for (const d of dicts) if (d[key] !== undefined) return d[key].replace(/\{(\w+)\}/g, (m, k) => (vars[k] !== undefined ? String(vars[k]) : m));
  return tg(key, vars);
}
// Prevod samo v živem jeziku vmesnika (prvi živi v verigi, npr. sr → hr, fr → en); slovenščina je v sl.js.
function loadDicts() {
  const code = uiChain(currentLang()).find((c) => LIVE_UI_LANGUAGES.includes(c));
  if (!code || code === "sl") return Promise.resolve();
  return fetch(`/zvezek/i18n/${code}.json`)
    .then((r) => (r.ok ? r.json() : (zavrzi(r), null)))
    .then((d) => d && (dicts = [d, SL]))
    .catch(() => {});
}
function loadCss() {
  if (document.querySelector("link[data-zvezek]")) return Promise.resolve();
  return new Promise((ok) => {
    const l = document.createElement("link");
    l.rel = "stylesheet";
    l.href = "/zvezek/zvezek.css";
    l.dataset.zvezek = "";
    l.onload = l.onerror = () => ok();
    document.head.appendChild(l);
  });
}
const esc = (s) => D.escapeHtml(String(s ?? ""));
// Piše se na napravi na dotik ali z znanim pisalom (evklid.pisalo); miška na računalniku samo gleda.
export const lahkoPise = () => {
  try {
    return matchMedia("(pointer: coarse)").matches || navigator.maxTouchPoints > 0 || pisaloZnano();
  } catch {
    return false;
  }
};
const napakaBesedilo = (e) => (e?.code && SL[`zv.err.${e.code}`] ? t(`zv.err.${e.code}`) : e?.mreza ? t("off.noConnection") : t("zv.err.other"));

export async function showZvezek(deps) {
  D = deps;
  await Promise.all([loadCss(), (loaded ||= loadDicts())]);
  if (D.box()?.closest(".view")?.hidden) return; // med nalaganjem je učenec že odšel drugam
  document.body.classList.add("zvezek-odprt");
  const sid = D.getStudent()?.id;
  if (!sid) return D.back();
  if (shrambaZa !== sid) {
    shramba?.zapri();
    shramba = ustvariShrambo(sid, {
      obStanju: (s, koda) => urejevalnik?.stanje(s, koda),
      obSporu: async (...a) => (urejevalnik ? urejevalnik.spor(...a) : false),
      obNapaki: (e) => D.toast(napakaBesedilo(e)),
      obPolno: (...a) => urejevalnik?.polno(...a),
    });
    shrambaZa = sid;
  }
  await knjiznica();
}
export async function leaveZvezek() {
  document.body.classList.remove("zvezek-odprt");
  const u = urejevalnik;
  urejevalnik = null;
  await u?.zapri();
}

function ctx() {
  return { box: D.box(), t, esc, icon, shramba, samoBranje: !lahkoPise(), nazaj: () => D.back(), odpri: odpriZvezek, napaka: (e) => D.toast(napakaBesedilo(e)) };
}
async function knjiznica() {
  const u = urejevalnik;
  urejevalnik = null;
  await u?.zapri();
  await prikaziKnjiznico(ctx());
  D.box().querySelector("h1")?.focus({ preventScroll: true });
}

const stranIzStreznika = (s) => ({ id: s.id, predloga: s.predloga, razlicica: s.razlicica, poteze: (s.vsebina?.poteze || []).map(izZapisa) });

async function odpriZvezek(zid) {
  const c = ctx();
  const box = c.box;
  box.innerHTML = `<p class="zv-nalaganje muted" role="status">${esc(t("zv.loading"))}</p>`;
  let data;
  try {
    data = await shramba.odpri(zid);
  } catch (e) {
    c.napaka(e);
    return knjiznica();
  }
  const strani = data.strani.map(stranIzStreznika);
  // Strani, ki so ostale na napravi (zaprt zavihek ali brez povezave): ista različica = novejše od strežnika.
  const lokalno = await shramba.naNapravi(zid);
  const spori = [];
  for (const st of strani) {
    const l = lokalno[st.id];
    if (!l) continue;
    // Kopija na napravi ostane, dokler je strežnik ne sprejme (shraniKasneje jo prepiše z isto vsebino).
    if (l.razlicica === st.razlicica) {
      st.poteze = l.vsebina.poteze.map(izZapisa);
      st.izNaprave = true;
    } else spori.push({ st, vsebina: l.vsebina });
  }
  const samoBranje = c.samoBranje;
  box.innerHTML = `<div class="zv-urejevalnik">
    <header class="zv-glava">
      <button type="button" class="ghost back zv-nazaj" data-zv-nazaj aria-label="${esc(t("zv.library"))}">${icon("arrow-left")}<span aria-hidden="true">${esc(t("zv.library"))}</span></button>
      <h1 class="zv-naslov" tabindex="-1">${esc(data.zvezek.naslov)}</h1>
      ${samoBranje ? "" : `<button type="button" class="zv-stanje" data-zv-stanje><span class="zv-stanje-ikona" aria-hidden="true"></span><span class="zv-stanje-txt" aria-hidden="true"></span></button><span class="sr-only" role="status" aria-live="polite" data-zv-zivo></span>`}
      <span class="zv-zgodovina"></span>
    </header>
    <div class="zv-orodja"></div>
    ${samoBranje ? `<p class="zv-opomba">${icon("eye")} ${esc(t("zv.readOnly"))}</p>` : ""}
    <div class="zv-platno" role="img" aria-label="${esc(data.zvezek.naslov)}"></div>
    <nav class="zv-trak" aria-label="${esc(t("zv.pagesNav"))}"><ol class="zv-slicice"></ol>${
      samoBranje
        ? ""
        : `<button type="button" class="zv-gumb" data-zv-nova aria-label="${esc(t("zv.addPage"))}" title="${esc(t("zv.addPage"))}">${icon("plus")}</button><button type="button" class="zv-gumb" data-zv-brisi-stran aria-label="${esc(t("zv.deletePage"))}" title="${esc(t("zv.deletePage"))}">${icon("trash-2")}</button>`
    }</nav>
  </div>`;
  const koren = box.querySelector(".zv-urejevalnik");
  const stanjeEl = koren.querySelector(".zv-stanje");
  const zivoEl = koren.querySelector("[data-zv-zivo]");
  let stanjeZdaj = { s: "saved", koda: null };
  const slicice = koren.querySelector(".zv-slicice");
  let pogon = null;
  const orodja = ustvariOrodja(koren.querySelector(".zv-orodja"), koren.querySelector(".zv-zgodovina"), {
    t,
    icon,
    esc,
    samoBranje,
    obRazveljavi: () => pogon?.razveljavi(),
    obPonovi: () => pogon?.ponovi(),
    obRavnilo: () => pogon?.preklopiRavnilo() ?? false,
  });
  const steviloPotez = () => (koren.dataset.poteze = String(strani.reduce((n, s) => n + s.poteze.length, 0)));
  // Sličice strani (osvežijo se z zamikom po spremembi).
  const izrisiSlicice = () => {
    slicice.innerHTML = strani
      .map((s, i) => `<li><button type="button" class="zv-slicica" data-i="${i}" aria-label="${esc(t("zv.page", { i: i + 1 }))}"><canvas aria-hidden="true"></canvas><span>${i + 1}</span></button></li>`)
      .join("");
    slicice.querySelectorAll("canvas").forEach((cv, i) => narisiSlicico(cv, strani[i]));
    oznaciTekoco(pogon?.tekoca ?? 0);
  };
  const oznaciTekoco = (i) => {
    slicice.querySelectorAll(".zv-slicica").forEach((b) => (Number(b.dataset.i) === i ? b.setAttribute("aria-current", "page") : b.removeAttribute("aria-current")));
    slicice.querySelector('[aria-current="page"]')?.scrollIntoView?.({ block: "nearest", inline: "nearest" });
  };
  const casovniki = new Map();
  const osveziSlicico = (st) => {
    clearTimeout(casovniki.get(st));
    casovniki.set(
      st,
      setTimeout(() => {
        const i = strani.indexOf(st);
        const cv = slicice.querySelector(`[data-i="${i}"] canvas`);
        if (cv) narisiSlicico(cv, st);
      }, 500),
    );
  };
  pogon = ustvariPogon(koren.querySelector(".zv-platno"), {
    strani,
    samoBranje,
    nastavitve: () => orodja.nastavitve(),
    obSpremembi: (st) => {
      steviloPotez();
      osveziSlicico(st);
      if (!samoBranje) shramba.shraniKasneje(zid, st);
    },
    obStrani: oznaciTekoco,
    obZgodovini: () => orodja.zgodovina(pogon?.lahkoRazveljavi(), pogon?.lahkoPonovi()),
    obDvojniDotik: () => orodja.preklopiRadirko(),
  });
  izrisiSlicice();
  steviloPotez();

  // Nova stran z dano vsebino za stranjo i (gumb »Nova stran« ali spor različic).
  async function novaStranZa(i, poteze = []) {
    const za = strani[i];
    const { stran } = await shramba.novaStran(zid, { za: za?.id, predloga: za?.predloga });
    const st = { ...stranIzStreznika(stran), poteze };
    pogon.dodajStran(st, i + 1);
    izrisiSlicice();
    steviloPotez();
    if (poteze.length) await shramba.shraniZdaj(zid, st);
    return st;
  }
  koren.addEventListener("click", async (e) => {
    const b = e.target.closest("button");
    if (!b) return;
    try {
      if (b.hasAttribute("data-zv-nazaj")) return await knjiznica();
      if (b.hasAttribute("data-zv-stanje")) {
        const { s: st, koda } = stanjeZdaj;
        if (st !== "error" && st !== "offline") return;
        const zakaj = st === "offline" ? t("zv.why.offline") : koda === "taken" ? t("zv.why.taken") : [koda && SL[`zv.err.${koda}`] ? t(`zv.err.${koda}`) : "", t("zv.why.error")].filter(Boolean).join(" ");
        if (await okence(`<h2>${esc(t(st === "offline" ? "zv.offline" : "zv.notSaved"))}</h2><p>${esc(zakaj)}</p>`, { t, esc, potrdi: t("zv.retry"), preklici: t("zv.close") })) shramba.poskusiZnova();
        return;
      }
      if (b.classList.contains("zv-slicica")) return pogon.pojdiNaStran(Number(b.dataset.i));
      if (b.hasAttribute("data-zv-nova")) {
        await novaStranZa(pogon.tekoca);
        return pogon.pojdiNaStran(pogon.tekoca + 1);
      }
      if (b.hasAttribute("data-zv-brisi-stran")) {
        const i = pogon.tekoca;
        if (strani.length <= 1) return D.toast(t("zv.err.zvezek_zadnja"));
        if (!(await okence(`<p>${esc(t("zv.deletePageAsk", { i: i + 1 }))}</p>`, { t, esc, potrdi: t("zv.delete"), nevarno: true }))) return;
        await shramba.izbrisiStran(zid, strani[i].id);
        pogon.odstraniStran(i);
        izrisiSlicice();
        steviloPotez();
      }
    } catch (err) {
      c.napaka(err);
    }
  });
  // Tipkovnica (računalnik, tablica s tipkovnico): Ctrl/⌘+Z, Ctrl/⌘+Shift+Z ali Ctrl+Y.
  const tipke = (e) => {
    if (samoBranje || !(e.ctrlKey || e.metaKey) || e.target.closest?.("input, textarea, dialog")) return;
    const k = e.key.toLowerCase();
    if (k === "z" && !e.shiftKey) (e.preventDefault(), pogon.razveljavi());
    else if ((k === "z" && e.shiftKey) || k === "y") (e.preventDefault(), pogon.ponovi());
  };
  document.addEventListener("keydown", tipke);
  const odhod = () => shramba.izprazni();
  const ponujeno = new WeakSet();
  addEventListener("pagehide", odhod);

  urejevalnik = {
    // Stanje v glavi: ikona (na telefonu samo ikona) in kratko besedilo; ob »Ni shranjeno« in »Na napravi« dotik pove
    // razlog in ponudi »Poskusi znova«.
    stanje(s, koda) {
      if (!stanjeEl) return;
      stanjeZdaj = { s, koda };
      const besedilo = t(s === "error" ? "zv.notSaved" : s === "offline" ? "zv.offline" : s === "saving" ? "zv.saving" : "zv.saved");
      stanjeEl.dataset.stanje = s;
      stanjeEl.querySelector(".zv-stanje-ikona").innerHTML = icon(s === "error" ? "info" : s === "offline" ? "wifi-off" : s === "saving" ? "refresh-cw" : "circle-check");
      stanjeEl.querySelector(".zv-stanje-txt").textContent = besedilo;
      stanjeEl.setAttribute("aria-label", besedilo);
      if (zivoEl.textContent !== besedilo) zivoEl.textContent = besedilo;
    },
    // Strežnik ima novejšo različico strani: njegova ostane, učenčeva postane nova stran za njo (obe kopiji).
    // Kopija na napravi se pozabi šele, ko je nova stran ustvarjena in njena vsebina zapisana (strežnik ali naprava).
    async spor(z, st, vsebina) {
      if (z !== zid) return false;
      const i = strani.indexOf(st);
      if (i < 0) return false;
      await novaStranZa(i, vsebina.poteze.map(izZapisa));
      await shramba.pozabiNaNapravi(zid, st.id);
      const sveze = (await shramba.odpri(zid).catch(() => null))?.strani.find((s) => s.id === st.id);
      if (sveze && strani.indexOf(st) >= 0) pogon.zamenjajStran(strani.indexOf(st), stranIzStreznika(sveze));
      izrisiSlicice();
      steviloPotez();
      D.toast(t("zv.conflict"));
      return true;
    },
    // Stran je polna (meja strežnika): ponudi novo stran (enkrat na stran, dokler je zvezek odprt).
    async polno(z, st) {
      if (z !== zid || ponujeno.has(st) || strani.indexOf(st) < 0) return;
      ponujeno.add(st);
      if (!(await okence(`<p>${esc(t("zv.err.zvezek_stran_velika"))}</p>`, { t, esc, potrdi: t("zv.addPage") }))) return;
      try {
        await novaStranZa(strani.indexOf(st));
        pogon.pojdiNaStran(strani.indexOf(st) + 1);
      } catch (e) {
        c.napaka(e);
      }
    },
    async zapri() {
      document.removeEventListener("keydown", tipke);
      removeEventListener("pagehide", odhod);
      pogon.unici();
      orodja.unici();
      await shramba.izprazni();
      shramba.pozabiOdprte();
    },
  };
  urejevalnik.stanje("saved");
  // Neshranjeno z naprave gre zdaj na strežnik; spori postanejo nove strani.
  for (const st of strani) if (st.izNaprave) shramba.shraniKasneje(zid, st);
  for (const { st, vsebina } of spori) await urejevalnik.spor(zid, st, vsebina).catch(() => {});
  koren.querySelector(".zv-naslov").focus({ preventScroll: true });
}
