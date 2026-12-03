// Zvezek: knjižnica (seznam zvezkov; ustvari, preimenuj, izbriši s potrditvijo) in okenca za ime in potrditev.
// Na napravi brez pisanja (računalnik) samo ogled: brez ustvarjanja, preimenovanja in brisanja.
import { dateText } from "../datum.js";
import { currentLang } from "../i18n.js";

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

export async function prikaziKnjiznico(ctx) {
  const { box, t, esc, icon, shramba, samoBranje, nazaj, odpri, napaka } = ctx;
  box.innerHTML = `<div class="zv-knjiznica">
    <div class="zv-knj-glava">
      <button type="button" class="ghost back" data-zv-nazaj>${icon("arrow-left")}<span>${esc(t("nav.me"))}</span></button>
      <h1 class="with-icon" tabindex="-1">${icon("notebook-pen")} <span>${esc(t("zv.title"))}</span></h1>
    </div>
    ${samoBranje ? `<p class="zv-opomba">${icon("eye")} ${esc(t("zv.readOnly"))}</p>` : `<button type="button" class="primary zv-nov" data-zv-nov>${icon("plus")} ${esc(t("zv.new"))}</button><p class="zv-opomba">${icon("lightbulb")} <span dir="auto">${esc(t("zv.hint"))}</span></p>`}
    <ul class="zv-seznam" aria-busy="true"></ul>
  </div>`;
  box.querySelector("[data-zv-nazaj]").addEventListener("click", nazaj);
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
            <span class="zv-opis"><b dir="auto">${esc(z.naslov)}</b><small class="muted"><bdi>${esc(t("zv.pages", { n: z.strani }))}</bdi> · <bdi>${esc(t("zv.updated", { date: dateText(String(z.posodobljen).replace(" ", "T") + "Z", currentLang(), { day: "numeric", month: "short" }).replace(/ /g, "\u00a0") }))}</bdi></small></span>
          </button>
          ${
            samoBranje
              ? ""
              : `<span class="zv-dejanja"><button type="button" class="ghost zv-gumb" data-zv-preimenuj="${z.id}" aria-label="${esc(t("zv.rename"))}: ${esc(z.naslov)}" title="${esc(t("zv.rename"))}">${icon("pencil")}</button><button type="button" class="ghost zv-gumb" data-zv-izbrisi="${z.id}" aria-label="${esc(t("zv.delete"))}: ${esc(z.naslov)}" title="${esc(t("zv.delete"))}">${icon("trash-2")}</button></span>`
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
  const imeHtml = (naslov = "", predloga = null) => `
    <label class="zv-polje"><span>${esc(t("zv.name"))}</span><input name="naslov" maxlength="80" required value="${esc(naslov)}" placeholder="${esc(t("zv.namePh"))}" autocomplete="off"></label>
    ${
      predloga
        ? `<fieldset class="zv-predloge"><legend>${esc(t("zv.template"))}</legend>${["karo", "crte", "prazno"]
            .map((p) => `<label class="zv-predloga"><input type="radio" name="predloga" value="${p}" ${p === predloga ? "checked" : ""}><span class="zv-ovitek zv-p-${p}" aria-hidden="true"></span><span>${esc(t(`zv.tpl.${p}`))}</span></label>`)
            .join("")}</fieldset>`
        : ""
    }`;
  box.querySelector("[data-zv-nov]")?.addEventListener("click", async () => {
    const v = await okence(`<h2>${esc(t("zv.new"))}</h2>${imeHtml("", "karo")}`, { t, esc, potrdi: t("zv.create") });
    if (!v) return;
    try {
      const { zvezek } = await shramba.ustvari(v.naslov.trim(), v.predloga);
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
        const v = await okence(`<h2>${esc(t("zv.rename"))}</h2>${imeHtml(z.naslov)}`, { t, esc, potrdi: t("zv.save") });
        if (!v) return;
        Object.assign(z, (await shramba.preimenuj(z.id, v.naslov.trim())).zvezek);
      } else {
        const v = await okence(`<p>${esc(t("zv.deleteAsk", { name: z.naslov, n: z.strani }))}</p>`, { t, esc, potrdi: t("zv.delete"), nevarno: true });
        if (!v) return;
        await shramba.izbrisi(z.id);
        zvezki = zvezki.filter((x) => x !== z);
      }
      izrisi();
    } catch (err) {
      napaka(err);
    }
  });
  await nalozi();
}
