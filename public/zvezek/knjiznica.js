// Zvezek: knjižnica (seznam zvezkov; ustvari, preimenuj, izbriši v koš) in okenca za ime in potrditev; koš (funkcija 4
// iz seznama 50): izbrisani zvezki in strani 30 dni, vrni ali izbriši za vedno.
// Na napravi brez pisanja (računalnik) samo ogled: brez ustvarjanja, preimenovanja, brisanja in koša.
import { dateText } from "../datum.js";
import { currentLang } from "../i18n.js";
import { narisiSlicico } from "./stran.js";
import { PAPIRJI, PREDLOGE_STRANI } from "./oblike.js";
import { FORMATI, imenaFormatov } from "./poteza.js";
import { zvezekNaVrsti } from "../kartice-sklopi.js";

const kdaj = (s) => String(s).replace(" ", "T") + (String(s).endsWith("Z") ? "" : "Z");
// datum in ura se lahko prelomita (ozek telefon), le dan in mesec ostaneta skupaj
const datumUra = (s) => dateText(kdaj(s), currentLang(), { day: "numeric", month: "short", hour: "2-digit", minute: "2-digit" }).replace(/(\d\.?) (\p{L})/u, "$1\u00a0$2");
const datum = (s) => dateText(String(s).replace(" ", "T") + (String(s).endsWith("Z") ? "" : "Z"), currentLang(), { day: "numeric", month: "short" }).replace(/ /g, "\u00a0");

const NAJVEC_SKLOPOV = 4; // na telefonu ostane prvi zvezek viden

// Okence (<dialog>): vrne vrednost obrazca ali null (Prekliči, Esc). ob(dialog): po odprtju (npr. izbira, ki se
// napolni sproti).
export function okence(html, { t, esc, potrdi, nevarno = false, preklici = null, ob = null, brezPreklica = false, razred = "" }) {
  return new Promise((ok) => {
    const d = document.createElement("dialog");
    d.className = `zv-okence ${razred}`.trim();
    d.innerHTML = `<form method="dialog">${html}<div class="zv-okence-gumbi">${brezPreklica ? "" : `<button type="button" class="ghost" data-zv-preklici>${esc(preklici || t("zv.cancel"))}</button>`}<button type="submit" class="${nevarno ? "danger" : "primary"}" value="ok">${esc(potrdi)}</button></div></form>`;
    document.body.appendChild(d);
    const form = d.querySelector("form");
    let vrednost = null;
    form.addEventListener("submit", (e) => {
      const ime = form.querySelector("[name=naslov]");
      if (ime && !ime.value.trim()) {
        e.preventDefault();
        ime.focus();
        return;
      }
      vrednost = Object.fromEntries(new FormData(form));
    });
    d.querySelector("[data-zv-preklici]")?.addEventListener("click", () => d.close());
    d.addEventListener("close", () => {
      d.remove();
      ok(vrednost);
    });
    d.showModal();
    d.querySelector("input[name=naslov]")?.select();
    ob?.(d);
  });
}

// Izbira papirja (ob novem zvezku in novi strani; funkcija 8): sličica in ime vsakega papirja.
// Papirji, nato predloge strani (funkcija 25: Cornell, tedenski plan, poročilo) s svojim naslovom.
export const izbiraPapirja = (predloga, { t, esc }) => {
  const izbira = (p) => `<label class="zv-predloga"><input type="radio" name="predloga" value="${p}" ${p === predloga ? "checked" : ""}><span class="zv-ovitek zv-p-${p}" aria-hidden="true"></span><span>${esc(t(`zv.tpl.${p}`))}</span></label>`;
  return `<fieldset class="zv-predloge"><legend>${esc(t("zv.template"))}</legend>${PAPIRJI.filter((p) => !PREDLOGE_STRANI.includes(p)).map(izbira).join("")}</fieldset><fieldset class="zv-predloge"><legend>${esc(t("zv.templates"))}</legend>${PREDLOGE_STRANI.map(izbira).join("")}</fieldset>`;
};

// Neskončna tabla (načrt neskoncna-tabla-nacrt.md, odločitev 2A): stikalo v nastavitvah zvezka velja na tej napravi
// (kot E-papir in barva papirja), privzeto izklopljeno. Vklopljeno ponudi neskončno tablo pri izbiri velikosti nove
// strani in zvezka; izklopljeno jo le skrije (obstoječe table se odprejo in delujejo naprej).
const NESKONCNA_KEY = "evklid.zvezek.neskoncna";
export function neskoncnaVklopljena() {
  try {
    return localStorage.getItem(NESKONCNA_KEY) === "1";
  } catch {
    return false;
  }
}
export function nastaviNeskoncno(da) {
  try {
    if (da) localStorage.setItem(NESKONCNA_KEY, "1");
    else localStorage.removeItem(NESKONCNA_KEY);
  } catch {}
}

// Velikost in lega strani (funkcija 30): pravokotnik v razmerju strani in ime. Predloge strani (Cornell, plan, poročilo)
// so narisane za A4 pokončno: ob njihovi izbiri je izbran A4 pokončno, druge velikosti niso na voljo (poveziFormat).
// neskoncna: neskončna tabla je med možnostmi (stikalo); izbrana velikost, ki je ni med možnostmi, izbere A4 pokončno.
export const izbiraFormata = (format, { t, esc, neskoncna = neskoncnaVklopljena() }) => {
  // obe tabli (ideja 44, neskončna) sta mnogo večji: ikona v razmerju 4 : 3 v polni velikosti (neskončna s črtkanim
  // robom, ker raste), druge glede na največjo stran (brez obeh tabel)
  const najvec = Math.max(...Object.entries(FORMATI).filter(([f]) => f !== "tabla" && f !== "neskoncna").flatMap(([, v]) => v));
  const imena = imenaFormatov(neskoncna);
  if (!imena.includes(format)) format = "a4";
  const opis = { tabla: "zv.format.tablaOpis", neskoncna: "zv.format.neskoncnaOpis" };
  const izbira = (f) => {
    const [w, h] = f === "tabla" || f === "neskoncna" ? [44, 33] : FORMATI[f].map((v) => Math.round((36 * v) / najvec));
    return `<label class="zv-predloga zv-format"><input type="radio" name="format" value="${f}" ${f === format ? "checked" : ""}><span class="zv-format-ikona" style="width:${w}px;height:${h}px${f === "neskoncna" ? ";border-style:dashed" : ""}" aria-hidden="true"></span><span>${esc(t(`zv.format.${f}`))}${opis[f] ? `<small class="muted zv-format-opis">${esc(t(opis[f]))}</small>` : ""}</span></label>`;
  };
  return `<fieldset class="zv-predloge zv-formati" aria-describedby="zv-format-opomba"><legend>${esc(t("zv.format"))}</legend>${imena.map(izbira).join("")}<small class="muted zv-format-opomba" id="zv-format-opomba" hidden>${esc(t("zv.format.tplOnly"))}</small></fieldset>`;
};
export function poveziFormat(d) {
  // zadnja velikost, ki jo je učenec izbral sam: vrne se, ko spet izbere navaden papir
  let izbrana = d.querySelector("input[name=format]:checked")?.value || "a4";
  d.addEventListener("change", (e) => e.target.name === "format" && (izbrana = e.target.value));
  const uskladi = () => {
    const predloga = PREDLOGE_STRANI.includes(d.querySelector("input[name=predloga]:checked")?.value);
    for (const r of d.querySelectorAll("input[name=format]")) {
      r.disabled = predloga && r.value !== "a4";
      r.checked = predloga ? r.value === "a4" : r.value === izbrana;
    }
    const op = d.querySelector(".zv-format-opomba");
    if (op) op.hidden = !predloga;
  };
  d.addEventListener("change", (e) => e.target.name === "predloga" && uskladi());
  uskladi();
}

export async function prikaziKnjiznico(ctx) {
  const { box, t, esc, icon, shramba, samoBranje, nazaj, odpri, napaka, kartice, ponovi } = ctx;
  box.innerHTML = `<div class="zv-knjiznica">
    <div class="zv-knj-glava">
      <button type="button" class="ghost back" data-zv-nazaj>${icon("arrow-left")}<span>${esc(t("nav.me"))}</span></button>
      <h1 class="with-icon" tabindex="-1">${icon("notebook-pen")} <span>${esc(t("zv.title"))}</span></h1>
    </div>
    ${samoBranje ? `<p class="zv-opomba">${icon("eye")} ${esc(t("zv.readOnly"))}</p>` : `<div class="zv-knj-gumbi"><button type="button" class="primary zv-nov" data-zv-nov>${icon("plus")} ${esc(t("zv.new"))}</button>${ctx.pola ? `<button type="button" class="ghost zv-pola-gumb" data-zv-pola>${icon("file-text")} ${esc(t("zv.exam.new"))}</button>` : ""}<button type="button" class="ghost zv-kos-gumb" data-zv-kos>${icon("trash-2")} ${esc(t("zv.trash"))}</button></div><p class="zv-opomba">${icon("lightbulb")} <span dir="auto">${esc(t("zv.hint"))}</span></p>`}
    <section class="card zv-ponovi" aria-labelledby="zv-ponovi-h" hidden></section>
    <ul class="zv-seznam" aria-busy="true"></ul>
  </div>`;
  box.querySelector("[data-zv-nazaj]").addEventListener("click", nazaj);
  box.querySelector("[data-zv-kos]")?.addEventListener("click", () => prikaziKos(ctx));
  box.querySelector("[data-zv-pola]")?.addEventListener("click", () => ctx.pola().catch((e) => napaka(e)));
  const seznam = box.querySelector(".zv-seznam");
  let zvezki = [];
  const izrisi = () => {
    seznam.removeAttribute("aria-busy");
    if (!zvezki.length) {
      seznam.innerHTML = `<li class="zv-prazno muted">${esc(t(samoBranje ? "zv.emptyRead" : "zv.empty"))}</li>`;
      return;
    }
    seznam.innerHTML = zvezki
      .map(
        (z) => `<li class="card zv-zvezek" data-id="${z.id}">
          <button type="button" class="zv-odpri" data-zv-odpri="${z.id}">
            <span class="zv-ovitek zv-p-${esc(z.predloga)}" aria-hidden="true"></span>
            <span class="zv-opis"><b dir="auto">${esc(z.naslov)}</b><small class="muted"><bdi>${esc(t("zv.pages", { n: z.strani }))}</bdi> · <bdi>${esc(t("zv.updated", { date: datum(z.posodobljen) }))}</bdi></small></span>
          </button>
          ${
            samoBranje
              ? ""
              : `<span class="zv-dejanja"><button type="button" class="ghost zv-gumb" data-zv-preimenuj="${z.id}" aria-label="${esc(t("zv.editNb"))}: ${esc(z.naslov)}" title="${esc(t("zv.editNb"))}">${icon("pencil")}</button><button type="button" class="ghost zv-gumb" data-zv-izbrisi="${z.id}" aria-label="${esc(t("zv.delete"))}: ${esc(z.naslov)}" title="${esc(t("zv.delete"))}">${icon("trash-2")}</button></span>`
          }
        </li>`,
      )
      .join("");
  };
  const nalozi = async () => {
    try {
      zvezki = (await shramba.seznam()).zvezki;
      izrisi();
    } catch (e) {
      seznam.removeAttribute("aria-busy");
      seznam.innerHTML = `<li class="zv-prazno muted">${esc(t("zv.err.load"))}</li>`;
      if (!e.mreza) napaka(e);
    }
  };
  // »Danes ponovi« (funkcija 11): sklopi kartic iz napak, ki so danes na vrsti; dotik začne ponavljanje sklopa.
  // Brez povezave ali brez kartic na vrsti se nič ne prikaže.
  const naloziPonavljanje = async () => {
    const el = box.querySelector(".zv-ponovi");
    if (!kartice || !ponovi || !el) return; // tudi na računalniku brez pisala: kartice se ponavljajo z miško
    let sklopi;
    try {
      sklopi = zvezekNaVrsti((await kartice())?.cards, new Intl.Collator(currentLang()));
    } catch {
      return;
    }
    if (!el.isConnected || !sklopi.length) return;
    const vseh = sklopi.reduce((v, s) => v + s.n, 0);
    const prikazani = sklopi.slice(0, NAJVEC_SKLOPOV);
    el.innerHTML = `<h2 id="zv-ponovi-h">${icon("layers")} <span>${esc(t("zv.review.title"))}</span></h2>
      <p class="muted">${esc(t("zv.review.intro", { n: vseh }))}</p>
      <div class="zv-ponovi-sklopi">${prikazani
        .map((s, i) => {
          const ime = s.sklop;
          return `<button type="button" class="zv-ponovi-sklop" data-zv-ponovi="${i}" aria-label="${esc(t("zv.review.set", { name: ime, n: s.n }))}"><span dir="auto">${esc(ime)}</span><b>${s.n}</b></button>`;
        })
        .join("")}${sklopi.length > NAJVEC_SKLOPOV ? `<button type="button" class="zv-ponovi-sklop" data-zv-ponovi-vse><span>${esc(t("zv.review.all"))}</span></button>` : ""}</div>`;
    el.hidden = false;
    el.addEventListener("click", (e) => {
      const b = e.target.closest("button");
      if (!b) return;
      ponovi(b.hasAttribute("data-zv-ponovi-vse") ? null : prikazani[Number(b.dataset.zvPonovi)].sklop);
    });
  };
  const imeHtml = (naslov = "", predloga = null, rezultat = "vstavi") => `
    <label class="zv-polje"><span>${esc(t("zv.name"))}</span><input name="naslov" maxlength="80" required value="${esc(naslov)}" placeholder="${esc(t("zv.namePh"))}" autocomplete="off"></label>
    ${
      predloga
        ? izbiraPapirja(predloga, { t, esc }) + izbiraFormata("a4", { t, esc })
        : ""
    }
    <fieldset class="zv-rezultat-izbira"><legend>${esc(t("zv.result.mode"))}</legend>${["vstavi", "predlagaj", "izklop"]
      .map((m) => `<label><input type="radio" name="rezultat" value="${m}" ${m === rezultat ? "checked" : ""}><span><b>${esc(t(`zv.result.${m}`))}</b><small class="muted zv-rezultat-opis">${esc(t(`zv.result.${m}.opis`))}</small></span></label>`)
      .join("")}</fieldset>`;
  box.querySelector("[data-zv-nov]")?.addEventListener("click", async () => {
    const v = await okence(`<h2>${esc(t("zv.new"))}</h2>${imeHtml("", "karo")}`, { t, esc, potrdi: t("zv.create"), ob: poveziFormat });
    if (!v) return;
    try {
      const { zvezek } = await shramba.ustvari(v.naslov.trim(), v.predloga, v.rezultat, v.format);
      odpri(zvezek.id);
    } catch (e) {
      napaka(e);
    }
  });
  seznam.addEventListener("click", async (e) => {
    const b = e.target.closest("button");
    if (!b) return;
    const z = zvezki.find((x) => String(x.id) === (b.dataset.zvOdpri || b.dataset.zvPreimenuj || b.dataset.zvIzbrisi));
    if (!z) return;
    if (b.dataset.zvOdpri) return odpri(z.id);
    try {
      if (b.dataset.zvPreimenuj) {
        const v = await okence(`<h2>${esc(t("zv.editNb"))}</h2>${imeHtml(z.naslov, null, z.rezultat)}`, { t, esc, potrdi: t("zv.save") });
        if (!v) return;
        Object.assign(z, (await shramba.preimenuj(z.id, v.naslov.trim(), v.rezultat)).zvezek);
      } else {
        const v = await okence(`<p>${esc(t("zv.deleteAsk", { name: z.naslov, n: z.strani }))}</p>`, { t, esc, potrdi: t("zv.delete"), nevarno: true });
        if (!v) return;
        await shramba.izbrisi(z.id);
        zvezki = zvezki.filter((x) => x !== z);
        ctx.toast?.(t("zv.trash.movedNb"));
      }
      izrisi();
    } catch (err) {
      napaka(err);
    }
  });
  naloziPonavljanje(); // ne čaka: seznam zvezkov je pomembnejši
  await nalozi();
}

// Koš: zvezki in strani v košu (najnovejši zgoraj), pri vsakem datum, ko se izbriše za vedno, »Vrni« in »Izbriši za
// vedno«; »Izprazni koš« s potrditvijo. Nazaj gre v knjižnico.
export async function prikaziKos(ctx) {
  const { box, t, esc, icon, shramba, napaka, stranIz } = ctx;
  box.innerHTML = `<div class="zv-knjiznica zv-kos">
    <div class="zv-knj-glava">
      <button type="button" class="ghost back" data-zv-v-knjiznico>${icon("arrow-left")}<span>${esc(t("zv.library"))}</span></button>
      <h1 class="with-icon" tabindex="-1">${icon("trash-2")} <span>${esc(t("zv.trash"))}</span></h1>
    </div>
    <p class="zv-opomba">${icon("info")} <span dir="auto">${esc(t("zv.trash.note", { n: 30 }))}</span></p>
    <ul class="zv-seznam" aria-busy="true"></ul>
    <button type="button" class="danger zv-kos-prazni" data-zv-izprazni hidden>${icon("trash-2")} ${esc(t("zv.trash.empty"))}</button>
  </div>`;
  const seznam = box.querySelector(".zv-seznam");
  const prazni = box.querySelector("[data-zv-izprazni]");
  let kos = { zvezki: [], strani: [] };
  // ime v oznaki gumbov: pri strani še čas izbrisa (dve strani z istim mestom se ločita)
  const vrstica = (vrsta, id, ovitek, ime, opis, oznaka = ime) => `<li class="card zv-zvezek" data-${vrsta}="${id}">
      <span class="zv-odpri zv-kos-vrstica">${ovitek}<span class="zv-opis"><b dir="auto">${esc(ime)}</b><small class="muted">${opis}</small></span></span>
      <span class="zv-dejanja">
        <button type="button" class="ghost zv-gumb zv-vrni" data-zv-vrni aria-label="${esc(t("zv.trash.restore"))}: ${esc(oznaka)}">${icon("rotate-ccw")}<span aria-hidden="true">${esc(t("zv.trash.restore"))}</span></button>
        <button type="button" class="ghost zv-gumb" data-zv-za-vedno aria-label="${esc(t("zv.trash.forever"))}: ${esc(oznaka)}" title="${esc(t("zv.trash.forever"))}">${icon("trash-2")}</button>
      </span>
    </li>`;
  const izrisi = () => {
    seznam.removeAttribute("aria-busy");
    prazni.hidden = !kos.zvezki.length && !kos.strani.length;
    if (prazni.hidden) {
      seznam.innerHTML = `<li class="zv-prazno muted">${esc(t("zv.trash.none"))}</li>`;
      return;
    }
    const potece = (x) => `<bdi>${esc(t("zv.trash.until", { date: datum(x.potece) }))}</bdi>`;
    seznam.innerHTML =
      kos.zvezki.map((z) => vrstica("zvezek", z.id, `<span class="zv-ovitek zv-p-${esc(z.predloga)}" aria-hidden="true"></span>`, z.naslov, `<bdi>${esc(t("zv.pages", { n: z.strani }))}</bdi> · ${potece(z)}`)).join("") +
      kos.strani
        .map((s) => {
          const ime = t("zv.trash.page", { name: s.zvezek, i: s.mesto });
          const izbrisano = t("zv.trash.deleted", { date: datumUra(s.izbrisan) });
          return vrstica("stran", s.id, `<canvas class="zv-kos-slicica" aria-hidden="true"></canvas>`, ime, `<bdi>${esc(izbrisano)}</bdi> · ${potece(s)}`, `${ime} (${izbrisano})`);
        })
        .join("");
    seznam.querySelectorAll("[data-stran] canvas").forEach((cv) => {
      const s = kos.strani.find((x) => String(x.id) === cv.closest("li").dataset.stran);
      if (s) narisiSlicico(cv, stranIz(s));
    });
  };
  const nalozi = async () => {
    try {
      kos = await shramba.kos();
      izrisi();
    } catch (e) {
      seznam.removeAttribute("aria-busy");
      seznam.innerHTML = `<li class="zv-prazno muted">${esc(t("zv.trash.loadErr"))} <button type="button" class="ghost" data-zv-kos-znova>${esc(t("zv.retry"))}</button></li>`;
      if (!e.mreza) napaka(e);
    }
  };
  box.querySelector("[data-zv-v-knjiznico]").addEventListener("click", async () => {
    await prikaziKnjiznico(ctx);
    box.querySelector("[data-zv-kos]")?.focus({ preventScroll: true });
  });
  // fokus po odstranitvi vrstice: na naslednjo vrstico (ali prejšnjo), sicer na naslov
  const fokusPo = (i) => {
    const gumbi = seznam.querySelectorAll("[data-zv-vrni]");
    (gumbi[Math.min(i, gumbi.length - 1)] || box.querySelector("h1"))?.focus({ preventScroll: true });
  };
  seznam.addEventListener("click", async (e) => {
    const b = e.target.closest("button");
    if (b?.hasAttribute("data-zv-kos-znova")) {
      seznam.setAttribute("aria-busy", "true");
      await nalozi();
      return (seznam.querySelector("[data-zv-vrni], [data-zv-kos-znova]") || box.querySelector("h1"))?.focus({ preventScroll: true });
    }
    const li = b?.closest("li");
    if (!li) return;
    const i = [...seznam.children].indexOf(li);
    const z = li.dataset.zvezek && kos.zvezki.find((x) => String(x.id) === li.dataset.zvezek);
    const s = li.dataset.stran && kos.strani.find((x) => String(x.id) === li.dataset.stran);
    if (!z && !s) return;
    try {
      if (b.hasAttribute("data-zv-vrni")) {
        if (z) await shramba.obnoviZvezek(z.id);
        else await shramba.obnoviStran(s.id);
        ctx.toast?.(z ? t("zv.trash.restoredNb", { name: z.naslov }) : t("zv.trash.restoredPage", { name: s.zvezek }));
      } else if (b.hasAttribute("data-zv-za-vedno")) {
        const ime = z ? z.naslov : t("zv.trash.page", { name: s.zvezek, i: s.mesto });
        if (!(await okence(`<p>${esc(t("zv.trash.foreverAsk", { name: ime }))}</p>`, { t, esc, potrdi: t("zv.trash.forever"), nevarno: true }))) return;
        if (z) await shramba.zaVednoZvezek(z.id);
        else await shramba.zaVednoStran(s.id);
      } else return;
      // po vrnitvi se mesta drugih strani lahko premaknejo: seznam znova s strežnika
      if (b.hasAttribute("data-zv-vrni")) await nalozi();
      else {
        if (z) kos.zvezki = kos.zvezki.filter((x) => x !== z);
        else kos.strani = kos.strani.filter((x) => x !== s);
        izrisi();
      }
      fokusPo(i);
    } catch (err) {
      // že vrnjeno ali izbrisano na drugi napravi: seznam znova
      // že vrnjeno ali izbrisano drugje: seznam je po osvežitvi pravilen, obvestilo o napaki ni potrebno
      if (err.status === 404) {
        await nalozi();
        return fokusPo(i);
      }
      napaka(err);
    }
  });
  prazni.addEventListener("click", async () => {
    if (!(await okence(`<p>${esc(t("zv.trash.emptyAsk"))}</p>`, { t, esc, potrdi: t("zv.trash.empty"), nevarno: true }))) return;
    try {
      await shramba.izprazniKos();
      kos = { zvezki: [], strani: [] };
      izrisi();
      box.querySelector("h1")?.focus({ preventScroll: true });
    } catch (err) {
      napaka(err);
    }
  });
  box.querySelector("h1")?.focus({ preventScroll: true });
  await nalozi();
}
