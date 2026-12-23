// Povezave (funkcija 24): učenec z lasom poveže zapis s stranjo v istem zvezku ali z Evklidovo lekcijo. Povezava je živ
// predmet { vrsta: "povezava", id, x, y, v, vnos, c, cilj, ob } (vnos = ime ob nastanku: ime lekcije, jeziček ali
// številka strani; cilj = »s:<id strani>« ali »l:<id teme>«; ob = povezani del strani, kot pri oznakah): modra značka
// ob zapisu, dotik skoči na stran ali odpre lekcijo ob zvezku (funkcija 18). Ime strani se izračuna ob izrisu (zaporedna
// številka in jeziček se lahko spremenita), lekcija ostane pod imenom ob nastanku.
import { cistJezicek } from "./kazalo.js";
import { CILJ_POVEZAVE as CILJ } from "./evklid.js";

export const BARVA_POVEZAVE = "#1565C0";
export const MAX_W_POVEZAVE = 220; // najširša značka (točke strani, zvezek.css .zv-povezava max-width); daljše ime se skrajša
export const jeCilj = (c) => typeof c === "string" && CILJ.test(c);
export const vrstaCilja = (c) => (jeCilj(c) ? (c[0] === "s" ? "stran" : "lekcija") : null);
export const idCilja = (c) => c.slice(2);

// Ime povezave: stran po zaporedni številki in jezičku (ali »ni v tem zvezku«: izbrisana ali kopija v drugem zvezku), lekcija po shranjenem imenu.
export function imePovezave(p, strani, { t }) {
  if (vrstaCilja(p.cilj) !== "stran") return p.vnos;
  const i = strani.findIndex((st) => String(st.id) === idCilja(p.cilj));
  if (i < 0) return t("zv.link.gone");
  const jz = cistJezicek(strani[i].jz);
  return jz ? `${t("zv.page", { i: i + 1 })} · ${jz.ime}` : t("zv.page", { i: i + 1 });
}

// Značka na strani: gumb, ki sledi povezavi (zvezek.js)
export function izrisiPovezavo(el, p, { t, esc, icon, strani }) {
  el.style.setProperty("--zv-oznaka", BARVA_POVEZAVE);
  el.style.height = `${p.v}px`;
  el.removeAttribute("role");
  el.removeAttribute("aria-label"); // ime nosi gumb (ime ob nastanku bi zastarelo)
  const ime = imePovezave(p, strani, { t });
  el.innerHTML = `<button type="button" class="zv-povezava" data-zv-povezava data-cilj="${esc(p.cilj)}" data-vnos="${esc(p.vnos)}" aria-label="${esc(t("zv.link.label", { ime }))}">${icon(vrstaCilja(p.cilj) === "lekcija" ? "book-open" : "file-text")}<span>${esc(ime)}</span></button>`;
}

// Okence »Poveži zapis«: strani zvezka (razen te) in iskanje lekcij; dotik izbere cilj.
export function htmlPovezovanja(strani, tekoca, { esc, t, icon }) {
  const druge = strani.map((st, i) => ({ st, i })).filter(({ st, i }) => i !== tekoca && jeCilj(`s:${st.id}`));
  const seznam = druge.length
    ? `<ol class="zv-kazalo">${druge
        .map(({ st, i }) => {
          const jz = cistJezicek(st.jz);
          return `<li><button type="button" class="zv-kazalo-vnos" data-zv-cilj="s:${esc(st.id)}" data-zv-ime="${esc(jz?.ime || t("zv.page", { i: i + 1 }))}">${icon("file-text")}<span class="zv-kazalo-ime">${esc(jz?.ime || t("zv.page", { i: i + 1 }))}</span><span class="zv-kazalo-st">${jz ? esc(t("zv.page", { i: i + 1 })) : ""}</span></button></li>`;
        })
        .join("")}</ol>`
    : `<p class="muted">${esc(t("zv.link.noPages"))}</p>`;
  return `<h2>${esc(t("zv.link.title"))}</h2>
    <section class="zv-pov-del"><h3>${esc(t("zv.link.pages"))}</h3>${seznam}</section>
    <section class="zv-pov-del"><h3>${esc(t("zv.link.lessons"))}</h3>
      <label class="zv-polje"><span class="sr-only">${esc(t("zv.link.search"))}</span><input type="search" name="lq" maxlength="80" placeholder="${esc(t("zv.link.search"))}" autocomplete="off" enterkeyhint="search"></label>
      <ul class="zv-pov-lekcije" aria-live="polite"></ul>
    </section>`;
}

// Zadetki iskanja lekcij (GET /api/textbook/search): le teme z lekcijo, do 8.
export function htmlLekcijZaPovezavo(r, { esc, t, icon }) {
  if (r === null) return `<li class="muted">${esc(t("zv.lesson.fail"))}</li>`;
  const z = (Array.isArray(r) ? r : []).filter((x) => x.lesson && jeCilj(`l:${x.id}`)).slice(0, 8);
  if (!z.length) return `<li class="muted">${esc(t("zv.lesson.noResults"))}</li>`;
  return z
    .map((x) => `<li><button type="button" class="zv-kazalo-vnos" data-zv-cilj="l:${esc(x.id)}" data-zv-ime="${esc(x.name)}">${icon("book-open")}<span class="zv-kazalo-ime"><b>${esc(x.name)}</b> <span class="muted">${esc(x.pathLabel || "")}</span></span></button></li>`)
    .join("");
}
