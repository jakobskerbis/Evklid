// Lekcija ob zvezku (funkcija 18 iz seznama 50, kot deljen zaslon v Notability in GoodNotes): učenec bere Evklidovo
// lekcijo levo (na telefonu zgoraj), piše v zvezek desno (spodaj). Besedilo lekcije je isto kot v Učbeniku
// (GET /api/lesson, brez stroškov AI, brez interaktivnih delov); »Premisli« ima odgovor skrit kot v Učbeniku.
// Lekcija se izbere z iskanjem (GET /api/textbook/search); zadnja izbrana ostane na tej napravi. Prva ponujena je
// lekcija, ki je odprta v Učbeniku.
export const LEKCIJA_KEY = "evklid.zvezek.lekcija";
export const TEMA_ID = /^[A-Z]{2,6}-[A-Z0-9-]{1,20}\/[a-z0-9-]{1,120}$/;

const ls = {
  get() {
    try {
      const v = localStorage.getItem(LEKCIJA_KEY);
      return TEMA_ID.test(v || "") ? v : null;
    } catch {
      return null;
    }
  },
  set(v) {
    try {
      localStorage.setItem(LEKCIJA_KEY, v);
    } catch {}
  },
};

// HTML lekcije (čisto, za preizkuse): naslov, pot in razdelki (md gre skozi rich, ki počisti HTML).
export function htmlLekcije(v, { rich, esc, t }) {
  const razdelki = (v.lesson?.sections || []).map((s) => `<section class="zv-lk-del"><h3>${esc(s.title || "")}</h3>${rich(s.md || "")}</section>`).join("");
  return `<h2 class="zv-lk-naslov">${esc(v.name || v.id)}</h2>
    <p class="zv-lk-pot">${esc(v.pathLabel || "")}</p>
    ${razdelki || `<p class="zv-lk-prazno">${esc(t("zv.lesson.none"))}</p>`}`;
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
  let zadnja = 0; // zadnja zahteva (starejši odgovor ne prepiše novejšega)
  let prikazana = null; // zadnja prikazana lekcija (ponovni izris, ko se naloži KaTeX)

  async function odpri(id) {
    const st = ++zadnja;
    zadetki.hidden = true;
    vsebina.innerHTML = `<p class="zv-lk-prazno">${esc(t("zv.lesson.loading"))}</p>`;
    let v = null;
    try {
      const r = await fetch(`/api/lesson?id=${encodeURIComponent(id)}`);
      v = r.ok ? await r.json() : null;
    } catch {
      v = null;
    }
    if (st !== zadnja || !el.isConnected) return;
    if (!v) {
      vsebina.innerHTML = `<p class="zv-lk-prazno">${esc(t("zv.lesson.fail"))}</p>`;
      return;
    }
    ls.set(id);
    el.dataset.lkTema = id;
    prikazana = v;
    vsebina.innerHTML = htmlLekcije(v, { rich, esc, t });
    vsebina.scrollTop = 0;
  }
  async function isci(q) {
    const st = ++zadnja;
    let r = [];
    try {
      const res = await fetch(`/api/textbook/search?q=${encodeURIComponent(q)}`);
      r = res.ok ? await res.json() : [];
    } catch {
      r = null;
    }
    if (st !== zadnja || !el.isConnected) return;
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
    if (e.target.closest("[data-lk-zapri]")) obZapri();
  });
  const prva = TEMA_ID.test(zacetna || "") ? zacetna : ls.get();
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
