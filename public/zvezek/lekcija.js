// Lekcija ob zvezku (funkcija 18 iz seznama 50, kot deljen zaslon v Notability in GoodNotes): učenec bere Evklidovo
// lekcijo levo (na telefonu zgoraj), piše v zvezek desno (spodaj). Besedilo lekcije je isto kot v Učbeniku
// (GET /api/lesson, brez stroškov AI, brez interaktivnih delov); »Premisli« ima odgovor skrit kot v Učbeniku.
// Lekcija se izbere z iskanjem (GET /api/textbook/search); zadnja izbrana ostane na tej napravi. Lekcija, ki je na
// novo odprta v Učbeniku, je ponujena prva.
import { withFormulaSubject } from "../formula-data.js";
import { izrisZObsegom } from "../obseg-oznak.js";
import { jsonAliNic } from "../odgovor.js";

export const LEKCIJA_KEY = "evklid.zvezek.lekcija";
const UCBENIK_KEY = "evklid.zvezek.lekcija.ucbenik"; // zadnja lekcija Učbenika, ki jo je plošča že ponudila
export const TEMA_ID = /^[A-Z]{2,6}-[A-Z0-9-]{1,20}\/[a-z0-9-]{1,120}$/;

const ls = {
  get(k = LEKCIJA_KEY) {
    try {
      const v = localStorage.getItem(k);
      return TEMA_ID.test(v || "") ? v : null;
    } catch {
      return null;
    }
  },
  set(v, k = LEKCIJA_KEY) {
    try {
      localStorage.setItem(k, v);
    } catch {}
  },
  del() {
    try {
      localStorage.removeItem(LEKCIJA_KEY);
    } catch {}
  },
};

// Predmet za pomen črk v formulah kot v Učbeniku (FIZ-OS-9 → fizika; fakultetna tema ima predmet v podatkih).
export const predmetLekcije = (v) => v.subject || (/^UNI-/.test(v.id || "") ? null : (/^([A-Z]{3})-/.exec(v.id || "") || [])[1] || null);

// HTML lekcije (čisto, za preizkuse): naslov, pot in razdelki (md gre skozi rich, ki počisti HTML); tema brez lekcije
// pokaže razlago kot Učbenik. Simboli v formulah po predmetu in oznakah lekcije (T v fiziki ni vedno perioda).
export function htmlLekcije(v, { rich, esc, t }) {
  const R = (md, symbols = v.lesson?.symbols) => withFormulaSubject(predmetLekcije(v), () => rich(md || ""), symbols, [v.name, v.unit].filter(Boolean).join(" · "));
  const razdelki = (v.lesson?.sections || []).map((s) => `<section class="zv-lk-del">${s.title ? `<h3>${esc(s.title)}</h3>` : ""}<div class="explanation">${izrisZObsegom(s.md, s.oznake, v.lesson?.symbols, R)}</div></section>`).join("");
  const razlaga = !razdelki && v.explanation ? `<section class="zv-lk-del"><div class="explanation">${R(v.explanation)}</div></section>` : "";
  return `<h2 class="zv-lk-naslov">${esc(v.name || v.id)}</h2>
    <p class="zv-lk-pot">${esc(v.pathLabel || "")}</p>
    ${razdelki || razlaga || `<p class="zv-lk-prazno">${esc(t("zv.lesson.none"))}</p>`}`;
}

export function ustvariLekcijo(ovoj, { rich, esc, t, icon, zacetna = null, obZapri = () => {} }) {
  const el = document.createElement("aside");
  el.className = "zv-lekcija";
  el.setAttribute("aria-label", t("zv.lesson"));
  el.innerHTML = `<div class="zv-lk-glava">
      <form class="zv-lk-iskanje" role="search"><input type="search" name="q" enterkeyhint="search" autocomplete="off" placeholder="${esc(t("zv.lesson.search"))}" aria-label="${esc(t("zv.lesson.search"))}"></form>
      <button type="button" class="zv-gumb" data-lk-zapri aria-label="${esc(t("zv.lesson.close"))}" title="${esc(t("zv.lesson.close"))}">${icon("x")}</button>
    </div>
    <ul class="zv-lk-zadetki" hidden></ul>
    <div class="zv-lk-vsebina" tabindex="0"></div>`;
  ovoj.prepend(el);
  const vsebina = el.querySelector(".zv-lk-vsebina");
  const zadetki = el.querySelector(".zv-lk-zadetki");
  const vnos = el.querySelector("input");
  // zadnja zahteva za lekcijo in za iskanje, vsaka svoja (starejši odgovor ne prepiše novejšega; iskanje med
  // nalaganjem lekcije lekcije ne zavrže)
  let zadnjaLekcija = 0;
  let zadnjeIskanje = 0;
  let prikazana = null; // zadnja prikazana lekcija (ponovni izris, ko se naloži KaTeX)

  async function odpri(id) {
    const st = ++zadnjaLekcija;
    zadnjeIskanje++; // izbira prekliče iskanje, ki še teče (zadetki se ne pokažejo čez lekcijo)
    zadetki.hidden = true;
    vsebina.innerHTML = `<p class="zv-lk-prazno">${esc(t("zv.lesson.loading"))}</p>`;
    let v = null, ni = false;
    try {
      const r = await fetch(`/api/lesson?id=${encodeURIComponent(id)}`);
      ni = r.status === 404;
      v = await jsonAliNic(r, null);
    } catch {
      v = null;
    }
    if (st !== zadnjaLekcija || !el.isConnected) return;
    if (!v) {
      // lekcije ni več (preimenovana tema): ne ponujaj je znova; sicer (brez povezave) gumb za ponovni poskus
      if (ni && ls.get() === id) ls.del();
      vsebina.innerHTML = ni
        ? `<p class="zv-lk-prazno">${esc(t("zv.lesson.pick"))}</p>`
        : `<p class="zv-lk-prazno">${esc(t("zv.lesson.fail"))}</p><button type="button" class="ghost" data-lk-znova="${esc(id)}">${esc(t("zv.retry"))}</button>`;
      return ni ? "ni" : "napaka";
    }
    ls.set(id);
    el.dataset.lkTema = id;
    prikazana = v;
    vsebina.innerHTML = htmlLekcije(v, { rich, esc, t });
    vsebina.scrollTop = 0;
  }
  async function isci(q) {
    const st = ++zadnjeIskanje;
    let r = [];
    try {
      const res = await fetch(`/api/textbook/search?q=${encodeURIComponent(q)}`);
      r = await jsonAliNic(res, []);
    } catch {
      r = null;
    }
    if (st !== zadnjeIskanje || !el.isConnected) return;
    const z = (Array.isArray(r) ? r : []).filter((x) => x.lesson && TEMA_ID.test(x.id)).slice(0, 12);
    zadetki.innerHTML = z.length
      ? z.map((x) => `<li><button type="button" data-lk-id="${esc(x.id)}"><b>${esc(x.name)}</b> <span>${esc(x.pathLabel || "")}</span></button></li>`).join("")
      : `<li class="zv-lk-prazno">${esc(t(r === null ? "zv.lesson.fail" : "zv.lesson.noResults"))}</li>`;
    zadetki.hidden = false;
  }
  el.querySelector("form").addEventListener("submit", (e) => {
    e.preventDefault();
    const q = vnos.value.trim();
    if (q.length >= 2) isci(q);
  });
  el.addEventListener("click", (e) => {
    const b = e.target.closest("[data-lk-id]");
    if (b) return void odpri(b.dataset.lkId);
    const z = e.target.closest("[data-lk-znova]");
    if (z) return void odpri(z.dataset.lkZnova);
    if (e.target.closest("[data-lk-zapri]")) obZapri();
  });
  // Esc zapre ploščo kot druga okenca zvezka
  el.addEventListener("keydown", (e) => {
    if (e.key === "Escape") (e.preventDefault(), obZapri());
  });
  // lekcija iz Učbenika samo, ko je nova (sicer učenčeva zadnja izbira ostane, čeprav je Učbenik še na tisti lekciji)
  const izUcbenika = TEMA_ID.test(zacetna || "") && zacetna !== ls.get(UCBENIK_KEY) ? zacetna : null;
  if (izUcbenika) ls.set(izUcbenika, UCBENIK_KEY);
  const prva = izUcbenika || ls.get();
  if (prva) odpri(prva);
  else vsebina.innerHTML = `<p class="zv-lk-prazno">${esc(t("zv.lesson.pick"))}</p>`;
  return {
    el,
    odpri,
    // ponoven izris brez zahteve (npr. ko se naloži KaTeX); mesto branja ostane
    osvezi() {
      if (!prikazana) return;
      const y = vsebina.scrollTop;
      vsebina.innerHTML = htmlLekcije(prikazana, { rich, esc, t });
      vsebina.scrollTop = y;
    },
    unici: () => el.remove(),
  };
}
