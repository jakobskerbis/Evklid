// Velikost pisave v kalkulatorju (predlog 10, j 27. 11., »Vseh 10«): Običajna, Večja, Največja.
// Ena nastavitev na napravi za Znanstveni in Grafični (tipka ⋯ in ključ z nastavitvami). graph.css pomnoži
// pisavo tipk, zapisa, zgodovine in seznama funkcij z --kalk-f, ki ga določi html[data-kalk-pisava].
export const PISAVE = [1, 2, 3];
const KEY = "evklid.kalkPisava";

/** Shranjena velikost: 1 (običajna), 2 ali 3. */
export function pisava() {
  try {
    const v = Number(localStorage.getItem(KEY));
    return v === 2 || v === 3 ? v : 1;
  } catch {
    return 1;
  }
}

export function uporabiPisavo(v = pisava()) {
  const r = document.documentElement;
  if (v > 1) r.dataset.kalkPisava = String(v);
  else delete r.dataset.kalkPisava;
}

export function nastaviPisavo(v) {
  v = PISAVE.includes(v) ? v : 1;
  try {
    if (v > 1) localStorage.setItem(KEY, String(v));
    else localStorage.removeItem(KEY);
  } catch {}
  uporabiPisavo(v);
  window.dispatchEvent(new CustomEvent("evklid:kalkPisava", { detail: v }));
}

/** Stikalo s tremi gumbi (data-pisava); klik obdela klicatelj z izberiPisavo. */
export function izbiraPisave(t, esc) {
  const v = pisava();
  return `<div class="seg gc-seg kalk-pisava" role="group" aria-label="${esc(t("gc.fontSize"))}">${PISAVE.map((n) => `<button type="button" data-pisava="${n}" class="${n === v ? "active" : ""}" aria-pressed="${n === v}">${esc(t(`gc.font${n}`))}</button>`).join("")}</div>`;
}

/** Klik v stikalu: nastavi in označi izbrani gumb. Vrne true, če je bil klik na gumbu velikosti. */
export function izberiPisavo(e) {
  const b = e.target.closest("[data-pisava]");
  if (!b) return false;
  const v = Number(b.dataset.pisava);
  nastaviPisavo(v);
  for (const x of b.parentElement.querySelectorAll("[data-pisava]")) {
    const on = x === b;
    x.classList.toggle("active", on);
    x.setAttribute("aria-pressed", String(on));
  }
  return true;
}
