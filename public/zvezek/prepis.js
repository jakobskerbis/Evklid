// Zvezek: okence ob izboru z lasom (»Izračunaj«, »Nariši graf«) in plošča s prepisom (2. različica).
// Plošča ni modalno okno: Evklidova tipkovnica (public/tipkovnica.js) ostane pod njo uporabna, zapis na strani viden.
// Prepis je vedno natipkan in popravljiv, preden Evklid kaj zapiše na stran (načelo public/zvezek/evklid.js).
import { configureKeyboard, hideKeyboard } from "../tipkovnica-lena.js";
import { izracunaj, presodiKorak, besediloTiska, MAX_VNOS, MAX_VRSTIC_IZPELJAVE } from "./evklid.js";
import { PERO_BARVE, UCENCEVE_BARVE } from "./poteza.js";
import { OZNAKE, BARVE_OZNAK, IKONE_OZNAK } from "./oznake.js";

// lucide »clipboard-paste« (public/icons.js je skupen, ikona je le tu)
// polnilo (funkcija 21): vedro z barvo
const POLNILO_IKONA = `<svg class="i" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m19 11-8-8-8.6 8.6a2 2 0 0 0 0 2.8l5.2 5.2c.8.8 2 .8 2.8 0L19 11Z"/><path d="m5 2 5 5"/><path d="M2 13h15"/><path d="M22 20a2 2 0 1 1-4 0c0-1.6 1.7-2.4 2-4 .3 1.6 2 2.4 2 4Z"/></svg>`;
// element (funkcija 28): lucide »bookmark-plus«
const ELEMENT_IKONA = `<svg class="i" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m19 21-7-4-7 4V5a2 2 0 0 1 2-2h10a2 2 0 0 1 2 2v16z"/><path d="M12 7v6M9 10h6"/></svg>`;
// uredi diagram (ideja 43): lucide »workflow«
const DIAGRAM_IKONA = `<svg class="i" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect width="8" height="8" x="3" y="3" rx="2"/><path d="M7 11v4a2 2 0 0 0 2 2h4"/><rect width="8" height="8" x="13" y="13" rx="2"/></svg>`;
// zravnaj rokopis (ideja 47): lucide »baseline«
const ZRAVNAJ_IKONA = `<svg class="i" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M4 20h16"/><path d="m6 16 6-12 6 12"/><path d="M8 12h8"/></svg>`;
// preveri črkovanje (ideja 48): lucide »spell-check«; v vrsti za urejanje (v vrsti Evklidovih gumbov bi okence na telefonu
// dobilo novo vrsto)
const CRKOVANJE_IKONA = `<svg class="i" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m6 16 6-12 6 12"/><path d="M8 12h8"/><path d="m16 20 2 2 4-4"/></svg>`;
const PRILEPI_IKONA = `<svg class="i" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M15 2H9a1 1 0 0 0-1 1v2c0 .6.4 1 1 1h6c.6 0 1-.4 1-1V3c0-.6-.4-1-1-1Z"/><path d="M8 4H6a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2M16 4h2a2 2 0 0 1 2 2v2M11 14h10"/><path d="m17 10 4 4-4 4"/></svg>`;

// Okence ob izboru: postavi se nad izbor (ali pod njega, če zgoraj ni prostora), vedno na zaslonu. Spodnja vrsta ureja
// izbor (funkcija 1: barva, kopiraj, izreži, izbriši; premik in povečava z vlekom). Dotik z lasom na prazno mesto, ko je
// kaj kopirano, pokaže le »Prilepi«. obUredi(dejanje, barva).
export function ustvariOkenceIzbora(oder, { t, esc, icon, obIzberi, obUredi = () => {}, obOznaci = () => {}, obPovezi = () => {} }) {
  const el = document.createElement("div");
  el.className = "zv-izbor-okence";
  el.setAttribute("role", "toolbar");
  el.setAttribute("aria-label", t("zv.lasso"));
  el.hidden = true;
  el.innerHTML = `<button type="button" class="zv-izbor-gumb" data-namen="racun">${icon("calculator")}<span>${esc(t("zv.calc"))}</span></button><button type="button" class="zv-izbor-gumb" data-namen="graf">${icon("chart-spline")}<span>${esc(t("zv.graph"))}</span></button><button type="button" class="zv-izbor-gumb" data-namen="tabela">${icon("table")}<span>${esc(t("zv.table"))}</span></button><button type="button" class="zv-izbor-gumb" data-namen="skica">${icon("spline")}<span>${esc(t("zv.sketch"))}</span></button><button type="button" class="zv-izbor-gumb" data-namen="korak">${icon("list-checks")}<span>${esc(t("zv.step"))}</span></button><button type="button" class="zv-izbor-gumb" data-namen="namig">${icon("lightbulb")}<span>${esc(t("zv.hint.btn"))}</span></button><button type="button" class="zv-izbor-gumb" data-namen="vprasaj">${icon("message-circle")}<span>${esc(t("zv.ask.btn"))}</span></button><button type="button" class="zv-izbor-gumb" data-namen="latex" title="${esc(t("zv.typeset.btn"))}">${icon("sigma")}<span>${esc(t("zv.typeset.btn"))}</span></button><button type="button" class="zv-izbor-gumb" data-oznaci aria-expanded="false" title="${esc(t("zv.tag.btn"))}">${icon("flag")}<span>${esc(t("zv.tag.btn"))}</span></button><button type="button" class="zv-gumb" data-namen="" aria-label="${esc(t("zv.close"))}" title="${esc(t("zv.close"))}">${icon("x")}</button>
    <div class="zv-izbor-uredi" role="group" aria-label="${esc(t("zv.sel.edit"))}">
      ${UCENCEVE_BARVE.map((b) => `<button type="button" class="zv-gumb" data-uredi="barva" data-barva-izbora="${b}" aria-label="${esc(t("zv.sel.color", { barva: t(`zv.ink.${b}`) }))}" title="${esc(t("zv.sel.color", { barva: t(`zv.ink.${b}`) }))}"><span class="zv-pika" style="background:${PERO_BARVE[b]}"></span></button>`).join("")}
      <button type="button" class="zv-gumb" data-uredi="zapolni" aria-label="${esc(t("zv.sel.fill"))}" title="${esc(t("zv.sel.fill"))}">${POLNILO_IKONA}</button>
      <button type="button" class="zv-gumb" data-uredi="diagram" aria-label="${esc(t("zv.sel.diagram"))}" title="${esc(t("zv.sel.diagram"))}">${DIAGRAM_IKONA}</button>
      <button type="button" class="zv-gumb" data-uredi="zravnaj" aria-label="${esc(t("zv.sel.straighten"))}" title="${esc(t("zv.sel.straighten"))}">${ZRAVNAJ_IKONA}</button>
      <button type="button" class="zv-gumb" data-namen="crkovanje" aria-label="${esc(t("zv.spell.btn"))}" title="${esc(t("zv.spell.btn"))}">${CRKOVANJE_IKONA}</button>
      <button type="button" class="zv-gumb" data-uredi="kopiraj" aria-label="${esc(t("zv.sel.copy"))}" title="${esc(t("zv.sel.copy"))}">${icon("copy")}</button>
      <button type="button" class="zv-gumb" data-uredi="izrezi" aria-label="${esc(t("zv.sel.cut"))}" title="${esc(t("zv.sel.cut"))}">${icon("scissors")}</button>
      <button type="button" class="zv-gumb" data-uredi="element" aria-haspopup="dialog" aria-label="${esc(t("zv.sel.element"))}" title="${esc(t("zv.sel.element"))}">${ELEMENT_IKONA}</button>
      <button type="button" class="zv-gumb" data-uredi="izbrisi" aria-label="${esc(t("zv.sel.delete"))}" title="${esc(t("zv.sel.delete"))}">${icon("trash-2")}</button>
    </div>
    <div class="zv-izbor-oznake" role="group" aria-label="${esc(t("zv.tag.btn"))}">
      <button type="button" class="zv-gumb" data-oznaci-nazaj aria-label="${esc(t("zv.tag.back"))}" title="${esc(t("zv.tag.back"))}">${icon("arrow-left")}</button>
      ${OZNAKE.map((v) => `<button type="button" class="zv-izbor-gumb" data-oznaka="${v}" style="--zv-oznaka:${BARVE_OZNAK[v]}">${icon(IKONE_OZNAK[v])}<span>${esc(t(`zv.tag.${v}`))}</span></button>`).join("")}
      <button type="button" class="zv-izbor-gumb" data-povezi>${icon("link")}<span>${esc(t("zv.link.btn"))}</span></button>
    </div>
    <button type="button" class="zv-izbor-gumb zv-izbor-prilepi" data-uredi="prilepi">${PRILEPI_IKONA}<span>${esc(t("zv.sel.paste"))}</span></button>`;
  oder.append(el);
  // Dotik okenca ne sme začeti poteze na platnu pod njim.
  el.addEventListener("pointerdown", (e) => e.stopPropagation());
  // Označi (funkcija 23): okence pokaže le izbiro oznake, »Nazaj« vrne vse gumbe
  let zadnjiR = null;
  const izbiram = (da) => {
    el.classList.toggle("zv-izbor-izbiram", da);
    el.querySelector("[data-oznaci]").setAttribute("aria-expanded", String(da));
    if (zadnjiR) api.postavi(zadnjiR);
    el.querySelector(da ? "[data-oznaka]" : "[data-oznaci]")?.focus();
  };
  el.addEventListener("click", (e) => {
    if (e.target.closest("button[data-oznaci]")) return izbiram(true);
    if (e.target.closest("button[data-oznaci-nazaj]")) return izbiram(false);
    if (e.target.closest("button[data-povezi]")) return obPovezi();
    const oz = e.target.closest("button[data-oznaka]");
    if (oz) return obOznaci(oz.dataset.oznaka);
    const u = e.target.closest("button[data-uredi]");
    if (u) return obUredi(u.dataset.uredi, u.dataset.barvaIzbora || null);
    const b = e.target.closest("button[data-namen]");
    if (b) obIzberi(b.dataset.namen || null);
  });
  let lepim = false;
  const api = {
    get lepim() {
      return !el.hidden && lepim;
    },
    // r: okvir izbora na zaslonu (pogon.naZaslonu) ali null (skrij); prilepi: le gumb »Prilepi« (dotik na prazno mesto)
    postavi(r, { prilepi = false } = {}) {
      // nov izbor ali skrito okence: spet vsi gumbi (izbira oznake velja le za izbor, ob katerem se je odprla)
      if (!r || prilepi || el.hidden) (el.classList.remove("zv-izbor-izbiram"), el.querySelector("[data-oznaci]").setAttribute("aria-expanded", "false"));
      zadnjiR = r && !prilepi ? r : null;
      // mesto za lepljenje izven zaslona (premik strani): okence se skrije, ne ostane prilepljeno ob robu
      if (!r || (prilepi && (r.x < 0 || r.y < 0 || r.x > r.vw || r.y > r.vh))) return void (el.hidden = true);
      lepim = prilepi;
      el.classList.toggle("zv-izbor-lepi", prilepi);
      el.hidden = false;
      const w = el.offsetWidth, h = el.offsetHeight;
      const x = Math.max(8, Math.min(r.vw - w - 8, r.x + r.w / 2 - w / 2));
      let y = r.y - h - 14;
      if (y < 8) y = Math.min(r.vh - h - 8, r.y + r.h + 14);
      el.style.transform = `translate(${Math.round(x)}px, ${Math.round(Math.max(8, y))}px)`;
    },
    unici: () => el.remove(),
  };
  return api;
}

// Besedilo v odložišče (funkcija 22). besedilo je niz ali Promise niza: Safari dovoli kopiranje le med dotikom, zato
// zapis, ki ga je treba še izračunati, gre v odložišče kot ClipboardItem z obljubo (Safari ga sprejme tudi po čakanju).
// Sicer Clipboard API, nazadnje skrito polje in ukaz copy (starejši brskalniki, http); fokus se vrne, kjer je bil.
export async function vOdlozisce(besedilo) {
  if (typeof besedilo !== "string" && typeof ClipboardItem === "function" && navigator.clipboard?.write) {
    try {
      const blob = Promise.resolve(besedilo).then((s) => {
        if (!s) throw new Error("prazno");
        return new Blob([s], { type: "text/plain" });
      });
      await navigator.clipboard.write([new ClipboardItem({ "text/plain": blob })]);
      return true;
    } catch {}
  }
  const s = await besedilo;
  if (!s) return false;
  try {
    await navigator.clipboard.writeText(s);
    return true;
  } catch {}
  const prej = document.activeElement;
  const ta = document.createElement("textarea");
  try {
    ta.value = s;
    ta.setAttribute("readonly", "");
    ta.dataset.kbOwn = "";
    ta.style.cssText = "position:fixed;left:-9999px;top:0;opacity:0;font-size:16px";
    document.body.append(ta);
    ta.select();
    ta.setSelectionRange(0, s.length);
    return document.execCommand("copy");
  } catch {
    return false;
  } finally {
    ta.remove();
    prej?.focus?.({ preventScroll: true });
  }
}
// LaTeX za lepljenje drugam: enote kot pokončno besedilo s presledkom (3,5 m), kot v vrstici rezultata
export const texZaKopijo = (tex) => String(tex || "").replace(/\\operatorname\{((?:[^{}]|\{[^{}]*\})*)\}\{\}/g, "\\,\\mathrm{$1}").trim();
// Plošča s prepisom. odpri({ namen, berem, vnos, obstojec, comma, rad }) → Promise { dejanje: "racun" | "graf" | "tabela" | "skica" |
// "odstrani" | null, vnos, rad, izracun }. berem: Promise prepisa ({ text, message }), med branjem plošča kaže
// »Berem zapis …«. comma, rad: decimalno ločilo in koti zapisa (obstoječ predmet ima svoje, nov po napravi in stopinje).
export function ustvariPloscoPrepisa(koren, { t, esc, icon, izrisiTex, comma: commaNaprave, multText }) {
  let odprta = null; // { razresi, el }
  const zapri = (rezultat) => {
    if (!odprta) return;
    const { razresi, el } = odprta;
    odprta = null;
    document.removeEventListener("keydown", esc_);
    hideKeyboard();
    el.remove();
    razresi(rezultat);
  };
  // Esc zapre ploščo tudi med branjem (polje je takrat onemogočeno in fokus ni v plošči).
  function esc_(e) {
    if (e.key === "Escape" && odprta) (e.preventDefault(), zapri({ dejanje: null }));
  }
  // vars: spremenljivke s strani nad zapisom (a = 5), da predogled kaže isto kot zapis na strani
  // rezultat (funkcija 5): »predlagaj« predogled rezultata skrije (zapiše se skrit), »izklop« ga skrije in rezultata ne zapiše
  function odpri({ namen = "racun", berem = null, vnos = "", obstojec = null, comma = commaNaprave, rad = false, vars = {}, rezultat = "vstavi", tisk = true } = {}) {
    zapri({ dejanje: null });
    return new Promise((razresi) => {
      const el = document.createElement("section");
      el.className = "zv-prepis";
      el.setAttribute("aria-labelledby", "zv-prepis-naslov");
      el.innerHTML = `<div class="zv-prepis-glava"><h2 id="zv-prepis-naslov">${esc(t(obstojec ? "zv.editTitle" : "zv.readTitle"))}</h2><button type="button" class="zv-gumb" data-zapri aria-label="${esc(t("zv.close"))}" title="${esc(t("zv.close"))}">${icon("x")}</button></div>
        <p class="zv-prepis-stanje muted" role="status" aria-live="polite"></p>
        <label class="zv-prepis-polje"><span class="sr-only">${esc(t("zv.readField"))}</span><input type="text" maxlength="${MAX_VNOS}" autocomplete="off" autocapitalize="off" spellcheck="false" enterkeyhint="done"></label>
        <div class="zv-prepis-predogled" aria-live="polite"><span class="zv-prepis-vnos"></span><span class="zv-prepis-rez"></span></div>
        <p class="zv-prepis-opomba"></p>
        <div class="zv-prepis-koti" role="group" aria-label="${esc(t("zv.angles"))}" hidden><button type="button" data-koti="deg">${esc(t("zv.deg"))}</button><button type="button" data-koti="rad">${esc(t("zv.rad"))}</button></div>
        ${namen === "latex" ? `<textarea class="zv-prepis-tex" readonly rows="2" aria-label="${esc(t("zv.copyAs.tex"))}" hidden></textarea>
        <div class="zv-prepis-gumbi">
          ${tisk ? `<button type="button" class="secondary" data-dejanje="tisk" disabled>${icon("text")}<span>${esc(t("zv.typeset.do"))}</span></button>` : ""}
          <button type="button" class="secondary" data-kopiraj="besedilo" disabled>${icon("copy")}<span>${esc(t("zv.copyAs.text"))}</span></button>
          <button type="button" class="primary" data-kopiraj="tex" disabled>${icon("sigma")}<span>${esc(t("zv.copyAs.tex"))}</span></button>
        </div>` : namen === "tisk" ? `<div class="zv-prepis-gumbi">
          ${obstojec ? `<button type="button" class="ghost zv-odstrani" data-dejanje="odstrani">${icon("trash-2")}<span>${esc(t("zv.remove"))}</span></button>` : ""}
          <button type="button" class="primary" data-dejanje="tisk" disabled>${icon("text")}<span>${esc(t(obstojec ? "zv.typeset.save" : "zv.typeset.do"))}</span></button>
        </div>` : `<div class="zv-prepis-gumbi">
          ${obstojec ? `<button type="button" class="ghost zv-odstrani" data-dejanje="odstrani">${icon("trash-2")}<span>${esc(t("zv.remove"))}</span></button>` : ""}
          ${namen === "skica" ? `<button type="button" class="primary" data-dejanje="skica" disabled>${icon("badge-check")}<span>${esc(t("zv.sketch.check"))}</span></button>` : ""}
          <button type="button" class="${namen === "tabela" ? "primary" : "secondary"}" data-dejanje="tabela" disabled>${icon("table")}<span>${esc(t("zv.table"))}</span></button>
          <button type="button" class="${namen === "graf" ? "primary" : "secondary"}" data-dejanje="graf" disabled>${icon("chart-spline")}<span>${esc(t("zv.graph"))}</span></button>
          <button type="button" class="${namen === "graf" || namen === "tabela" || namen === "skica" ? "secondary" : "primary"}" data-dejanje="racun" disabled>${icon("calculator")}<span>${esc(t("zv.write"))}</span></button>
        </div>`}`;
      koren.append(el);
      odprta = { razresi, el };
      document.addEventListener("keydown", esc_);
      const polje = el.querySelector("input");
      const stanje = el.querySelector(".zv-prepis-stanje");
      const vnosEl = el.querySelector(".zv-prepis-vnos");
      const rezEl = el.querySelector(".zv-prepis-rez");
      const opombaEl = el.querySelector(".zv-prepis-opomba");
      const kotiEl = el.querySelector(".zv-prepis-koti");
      const gRacun = el.querySelector('[data-dejanje="racun"]');
      const gGraf = el.querySelector('[data-dejanje="graf"]');
      const gTabela = el.querySelector('[data-dejanje="tabela"]');
      const gSkica = el.querySelector('[data-dejanje="skica"]'); // Preveri mojo skico (ideja 9): le pri namenu »skica«
      const gTex = el.querySelector('[data-kopiraj="tex"]'), gBesedilo = el.querySelector('[data-kopiraj="besedilo"]'); // funkcija 22
      const gTisk = el.querySelector('[data-dejanje="tisk"]'); // Natisni (funkcija 31)
      const texEl = el.querySelector(".zv-prepis-tex"); // pokaže LaTeX, ko odložišče ne dela (označiš in kopiraš sam)
      configureKeyboard(polje, { math: true, parsed: true, layers: ["num", "fx", "sym", "abc"], start: "num", enter: "go", enterText: namen === "latex" ? t("zv.copyAs.tex") : namen === "tisk" ? t("zv.typeset.do") : t("zv.ok"), onEnter: () => potrdi() });
      let zadnji = null;
      let st = 0;
      let izracunanZa = null; // vnos, za katerega veljajo predogled in gumbi
      const oznaciKote = () => kotiEl.querySelectorAll("[data-koti]").forEach((b) => b.setAttribute("aria-pressed", String((b.dataset.koti === "rad") === rad)));
      oznaciKote();
      function osvezi() {
        clearTimeout(casovnik);
        const moj = ++st;
        const besedilo = polje.value;
        return (async () => {
          const r = besedilo.trim() ? await izracunaj(besedilo, { comma, rad, multText, vars, par: {}, zaTex: namen === "latex" || namen === "tisk" }).catch(() => null) : null;
          if (moj !== st || !odprta || odprta.el !== el) return;
          zadnji = r;
          izracunanZa = besedilo;
          vnosEl.innerHTML = r?.tex ? izrisiTex(r.tex) : "";
          // predlagaj: »= ?« (rezultat ostane skrit); izklop: nič
          rezEl.innerHTML = !r?.rez || rezultat === "izklop" ? "" : rezultat === "vstavi" ? izrisiTex(r.rez) : `<span class="zv-skrit-rez" role="img" aria-label="${esc(t("zv.result.hiddenShort"))}">= ?</span>`;
          // brez rezultata na zahtevo tudi opombe in »ni definiran« ne izdajo odgovora (ni realnih rešitev, sistem nima rešitve …)
          const skrito = rezultat !== "vstavi";
          if (namen === "latex" || namen === "tisk") {
            // kopiranje in tisk (funkcija 31): brez napak kalkulatorja (manjka r ...) in brez rezultata; le kadar
            // zapisa ni mogoče zapisati v LaTeX
            rezEl.innerHTML = ""; // kopira oz. natisne se le zapis, rezultat ne
            if (texEl) texEl.hidden = true;
            stanje.classList.remove("zv-prepis-napaka");
            // navadno besedilo (besede) se pretvori kot besedilo (evklid.js besediloTiska), predogled ga tako pokaže
            const beseda = namen === "tisk" && besediloTiska(besedilo);
            if (beseda) vnosEl.innerHTML = izrisiTex(`\\text{${besedilo.trim().replace(/\s+/g, " ")}}`);
            stanje.textContent = !besedilo.trim() ? t("zv.typeIt") : r?.tex || beseda ? "" : t(namen === "tisk" ? "zv.typeset.noTex" : "zv.copyAs.noTex");
            kotiEl.hidden = true;
            if (gTisk) gTisk.disabled = !(r?.tex || besediloTiska(besedilo));
            if (gTex) gTex.disabled = !r?.tex;
            if (gBesedilo) gBesedilo.disabled = !besedilo.trim();
            return;
          }
          const napaka = besedilo.trim() && r?.napaka && !(skrito && r.napaka.kljuc === "zv.calc.undefined") ? t(r.napaka.kljuc, r.napaka.vars || {}) : "";
          stanje.textContent = napaka || (besedilo.trim() ? "" : t("zv.typeIt"));
          stanje.classList.toggle("zv-prepis-napaka", !!napaka && !!besedilo.trim());
          opombaEl.textContent = skrito ? (r?.rez || r?.opomba || r?.napaka?.kljuc === "zv.calc.undefined" ? t(`zv.result.${rezultat}.plosca`) : "") : r?.opomba ? t(r.opomba.kljuc, r.opomba.vars || {}) : "";
          kotiEl.hidden = !r?.koti;
          gRacun.disabled = !r?.rez || rezultat === "izklop";
          gRacun.hidden = rezultat === "izklop";
          gGraf.disabled = !(r?.graf || r?.ploskev); // ploskev z = f(x, y): 3D graf (ideja 39)
          gTabela.disabled = !r?.tabela; // tabela vrednosti (ideja 8): le funkcija y = f(x)
          if (gSkica) gSkica.disabled = !r?.tabela; // skica: le graf funkcije y = f(x)
        })();
      }
      let casovnik = 0;
      polje.addEventListener("input", () => {
        clearTimeout(casovnik);
        casovnik = setTimeout(osvezi, 120);
      });
      // Kopiraj zapis (funkcija 22): LaTeX (zapis, kot ga izriše Evklid, nikoli rezultat, ki je morda skrit) ali besedilo
      // polja. Kopira se med dotikom (Safari): besedilo takoj, LaTeX kot obljuba, ko je treba vnos še izračunati.
      async function texZdaj() {
        for (let i = 0; i < 3 && polje.value !== izracunanZa; i++) await osvezi();
        return polje.value === izracunanZa ? texZaKopijo(zadnji?.tex) : "";
      }
      async function kopiraj(vrsta) {
        if (!odprta || odprta.el !== el) return;
        const tex = vrsta === "tex" ? (polje.value === izracunanZa ? texZaKopijo(zadnji?.tex) : texZdaj()) : null;
        const ok = await vOdlozisce(vrsta === "tex" ? tex : polje.value.trim());
        if (!odprta || odprta.el !== el) return;
        const t0 = await tex;
        if (vrsta === "tex" && !t0) {
          stanje.classList.remove("zv-prepis-napaka");
          stanje.textContent = t("zv.copyAs.noTex");
          return;
        }
        stanje.textContent = ""; // isto sporočilo dvakrat zapored bralnik zaslona prebere znova
        await new Promise((r) => requestAnimationFrame(r));
        stanje.classList.toggle("zv-prepis-napaka", !ok);
        stanje.textContent = t(ok ? (vrsta === "tex" ? "zv.copyAs.doneTex" : "zv.copyAs.doneText") : vrsta === "tex" ? "zv.copyAs.failTex" : "zv.copyAs.fail");
        if (texEl) {
          texEl.hidden = ok || vrsta !== "tex";
          if (!texEl.hidden) (texEl.value = t0), texEl.focus(), texEl.select();
        }
      }
      // Potrdi šele po izračunu zadnjega vnosa (Enter takoj po tipkanju ne vzame starega stanja gumbov).
      async function potrdi(dejanje) {
        // Kopiraj kot LaTeX (funkcija 22): Enter kopira LaTeX, plošča ostane odprta (učenec lahko kopira še besedilo)
        if (!dejanje && namen === "latex") return kopiraj("tex");
        if (dejanje !== "odstrani" && polje.value !== izracunanZa) await osvezi();
        if (!odprta || odprta.el !== el) return;
        // skica: Enter le preveri (nikoli ne nariše pravega grafa ali zapiše rezultata, to bi izdalo rešitev)
        const d = dejanje || (namen === "tisk" ? "tisk" : namen === "skica" ? (gSkica && !gSkica.disabled ? "skica" : null) : namen === "graf" && !gGraf.disabled ? "graf" : namen === "tabela" && !gTabela.disabled ? "tabela" : !gRacun.disabled ? "racun" : !gGraf.disabled ? "graf" : null);
        if (!d) return;
        const gumb = { racun: gRacun, tabela: gTabela, skica: gSkica, graf: gGraf, tisk: gTisk }[d];
        if (d !== "odstrani" && (!gumb || gumb.disabled)) return;
        zapri({ dejanje: d, vnos: polje.value.trim().slice(0, MAX_VNOS), rad, izracun: zadnji });
      }
      el.addEventListener("click", (e) => {
        const b = e.target.closest("button");
        if (!b) return;
        if (b.hasAttribute("data-zapri")) return zapri({ dejanje: null });
        if (b.dataset.koti) {
          rad = b.dataset.koti === "rad";
          oznaciKote();
          return osvezi();
        }
        if (b.dataset.kopiraj) return kopiraj(b.dataset.kopiraj);
        if (b.dataset.dejanje) potrdi(b.dataset.dejanje);
      });
      el.addEventListener("keydown", (e) => {
        if (e.key === "Enter" && e.target === polje) (e.preventDefault(), potrdi());
      });
      const zacni = (besedilo) => {
        polje.value = besedilo || "";
        osvezi();
        polje.focus({ preventScroll: true });
      };
      if (!berem) return zacni(vnos);
      polje.disabled = true;
      stanje.textContent = t("zv.reading");
      el.classList.add("zv-berem");
      berem.then(
        (r) => {
          if (!odprta || odprta.el !== el) return;
          polje.disabled = false;
          el.classList.remove("zv-berem");
          zacni(r?.text || "");
          if (!r?.text) stanje.textContent = r?.message || t("zv.readFail");
        },
        (e) => {
          if (!odprta || odprta.el !== el) return;
          polje.disabled = false;
          el.classList.remove("zv-berem");
          zacni("");
          stanje.textContent = e?.message || t("zv.readFail");
          stanje.classList.add("zv-prepis-napaka");
        },
      );
    });
  }
  // Plošča »Preveri korak« (ideja 1) in »Preveri izpeljavo« (ideja 2): 2–MAX_VRSTIC_IZPELJAVE popravljivih vrstic in
  // sodba za vsak prehod (evklid.js presodiKorak). odpriKorak({ berem: Promise[] | null, vrstice, obstojec, comma, rad })
  // → Promise { dejanje: "korak" | "odstrani" | null, vrstice, rad, sodbe }. Zapisati je mogoče samo zanesljive sodbe
  // (»pravilno ali nič«): prehodi brez sodbe ostanejo brez oznake.
  function odpriKorak({ berem = null, vrstice = ["", ""], obstojec = null, comma = commaNaprave, rad = false } = {}) {
    zapri({ dejanje: null });
    const n = Math.max(2, Math.min(MAX_VRSTIC_IZPELJAVE, berem ? berem.length : vrstice.length));
    const dve = n === 2;
    return new Promise((razresi) => {
      const el = document.createElement("section");
      el.className = "zv-prepis zv-korak-plosca";
      el.setAttribute("aria-labelledby", "zv-prepis-naslov");
      const oznaka = (k) => (dve ? t(k ? "zv.step.after" : "zv.step.before") : `${k + 1}.`);
      const polje = (k) => `<label class="zv-prepis-polje zv-korak-polje"><span>${esc(oznaka(k))}</span><input type="text" data-polje="${k}" maxlength="${MAX_VNOS}" autocomplete="off" autocapitalize="off" spellcheck="false" enterkeyhint="${k < n - 1 ? "next" : "done"}"></label>`;
      const vrsta = (k) => (k ? `<p class="zv-korak-sodba" data-par="${k - 1}" aria-live="polite"></p>` : "") + polje(k);
      el.innerHTML = `<div class="zv-prepis-glava"><h2 id="zv-prepis-naslov">${esc(t(dve ? "zv.step" : "zv.steps"))}</h2><button type="button" class="zv-gumb" data-zapri aria-label="${esc(t("zv.close"))}" title="${esc(t("zv.close"))}">${icon("x")}</button></div>
        <p class="zv-prepis-stanje muted" role="status" aria-live="polite"></p>
        ${Array.from({ length: n }, (_, k) => vrsta(k)).join("")}
        <div class="zv-prepis-koti" role="group" aria-label="${esc(t("zv.angles"))}" hidden><button type="button" data-koti="deg">${esc(t("zv.deg"))}</button><button type="button" data-koti="rad">${esc(t("zv.rad"))}</button></div>
        <div class="zv-prepis-gumbi">
          ${obstojec ? `<button type="button" class="ghost zv-odstrani" data-dejanje="odstrani">${icon("trash-2")}<span>${esc(t("zv.remove"))}</span></button>` : ""}
          <button type="button" class="primary" data-dejanje="korak" disabled>${icon("check")}<span>${esc(t(dve ? "zv.step.write" : "zv.steps.write"))}</span></button>
        </div>`;
      if (!dve) el.classList.add("zv-izpeljava");
      koren.append(el);
      odprta = { razresi, el };
      document.addEventListener("keydown", esc_);
      const polja = [...el.querySelectorAll("[data-polje]")];
      const sodbeEl = [...el.querySelectorAll(".zv-korak-sodba")];
      const stanje = el.querySelector(".zv-prepis-stanje");
      const kotiEl = el.querySelector(".zv-prepis-koti");
      const gumb = el.querySelector('[data-dejanje="korak"]');
      polja.forEach((p, k) =>
        configureKeyboard(p, { math: true, parsed: true, layers: ["num", "fx", "sym", "abc"], start: "num", enter: "go", enterText: t(k < n - 1 ? "zv.next" : "zv.ok"), onEnter: () => (k < n - 1 ? polja[k + 1].focus() : potrdi()) }),
      );
      let st = 0;
      let sodbe = [];
      let za = null; // besedila in rad, za katere veljajo sodbe
      const kljuc = () => JSON.stringify([...polja.map((p) => p.value), rad]);
      const kratko = { prav: "✓ ", dodatne: "✓ ", izgubljene: "✗ ", narobe: "✗ " };
      const besediloSodbe = (s) =>
        dve ? (s ? t(`zv.step.${s}`) : t("zv.step.unknown")) : s ? kratko[s] + t(s === "dodatne" || s === "izgubljene" ? `zv.step.mark.${s}` : `zv.step.short.${s}`) : `? ${t("zv.step.short.unknown")}`;
      const oznaciKote = () => kotiEl.querySelectorAll("[data-koti]").forEach((b) => b.setAttribute("aria-pressed", String((b.dataset.koti === "rad") === rad)));
      oznaciKote();
      function osvezi() {
        clearTimeout(casovnik);
        const moj = ++st;
        const v = polja.map((p) => p.value);
        const k0 = kljuc();
        return (async () => {
          const [s, koti] = await Promise.all([
            Promise.all(v.slice(1).map((b, k) => presodiKorak(v[k], b, { comma, rad }).catch(() => null))),
            Promise.all(v.map((x) => (x.trim() ? izracunaj(x, { comma, rad }).then((r) => !!r?.koti).catch(() => false) : false))),
          ]);
          if (moj !== st || !odprta || odprta.el !== el) return;
          sodbe = s;
          za = k0;
          kotiEl.hidden = !koti.some(Boolean);
          s.forEach((x, k) => {
            sodbeEl[k].dataset.sodba = x || "";
            sodbeEl[k].textContent = v[k].trim() && v[k + 1].trim() ? besediloSodbe(x) : "";
          });
          // ko so vse vrstice izpolnjene, napaka branja ne velja več
          const polne = v.every((x) => x.trim());
          if (polne) (stanje.textContent = ""), stanje.classList.remove("zv-prepis-napaka");
          else if (!stanje.classList.contains("zv-prepis-napaka")) stanje.textContent = t("zv.typeIt");
          gumb.disabled = !s.some(Boolean);
        })();
      }
      let casovnik = 0;
      for (const p of polja)
        p.addEventListener("input", () => {
          clearTimeout(casovnik);
          casovnik = setTimeout(osvezi, 150);
        });
      async function potrdi(dejanje = "korak") {
        // sodbe morajo veljati za trenutno besedilo (med tipkanjem se lahko spremeni, ko presoja še teče)
        const zastarela = () => za !== kljuc();
        for (let k = 0; dejanje !== "odstrani" && zastarela() && k < 5; k++) await osvezi();
        if (dejanje !== "odstrani" && zastarela()) return;
        if (!odprta || odprta.el !== el) return;
        if (dejanje !== "odstrani" && !sodbe.some(Boolean)) return;
        zapri({ dejanje, vrstice: polja.map((p) => p.value.trim().slice(0, MAX_VNOS)), rad, sodbe });
      }
      el.addEventListener("click", (e) => {
        const b = e.target.closest("button");
        if (!b) return;
        if (b.hasAttribute("data-zapri")) return zapri({ dejanje: null });
        if (b.dataset.koti) {
          rad = b.dataset.koti === "rad";
          oznaciKote();
          return osvezi();
        }
        if (b.dataset.dejanje) potrdi(b.dataset.dejanje);
      });
      el.addEventListener("keydown", (e) => {
        if (e.key !== "Enter" || !polja.includes(e.target)) return;
        e.preventDefault();
        const k = polja.indexOf(e.target);
        k < n - 1 ? polja[k + 1].focus() : potrdi();
      });
      const zacni = (v) => {
        polja.forEach((p, k) => (p.value = v[k] || ""));
        (polja.find((p) => !p.value) || polja[n - 1]).focus({ preventScroll: true });
        return osvezi();
      };
      if (!berem) return zacni(vrstice);
      for (const p of polja) p.disabled = true;
      stanje.textContent = t("zv.reading");
      el.classList.add("zv-berem");
      Promise.allSettled(berem.slice(0, n)).then((r) => {
        if (!odprta || odprta.el !== el) return;
        for (const p of polja) p.disabled = false;
        el.classList.remove("zv-berem");
        const v = r.map((x) => (x.status === "fulfilled" ? x.value?.text || "" : ""));
        // napaka branja se zapiše po presoji, da je osvezi ne prepiše
        zacni(v).then(() => {
          if (v.every(Boolean)) return;
          const napaka = r.find((x) => x.status === "rejected")?.reason?.message;
          stanje.textContent = napaka || r.map((x) => x.value?.message).find(Boolean) || t("zv.readFail");
          stanje.classList.add("zv-prepis-napaka");
        });
      });
    });
  }
  return { odpri, odpriKorak, zapri: () => zapri({ dejanje: null }), get odprta() {
    return !!odprta;
  } };
}
