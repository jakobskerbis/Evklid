// Zvezek, del urejevalnika (iz zvezek.js odpriZvezek): elementi (funkcija 28: vstavi, shrani kot element), barva
// papirja (funkcija 26) in nastavitve pisanja. Stanje urejevalnika pride prek ur (getterji in setterji v zvezek.js).
import { icon } from "../icons.js";
import { risiPotezo } from "./stran.js";
import { VGRAJENI, potezeVgrajenega, potezeElementa, narisiSlicico as slicicaElementa, zapisElementa } from "./elementi.js";
import { okence } from "./knjiznica.js";

export function ustvariIzbire(ur) {
  async function izberiElement() {
    // okence se odpre takoj s pripravljenimi; »Moji elementi« pridejo s strežnika, ko so naloženi
    let moji = [];
    const seznam = ur.shramba.elementi().then((r) => r.elementi || []);
    seznam.catch(() => {});
    const ploscica = (v, ime, brisi = null) =>
      `<span class="zv-element"><label class="zv-element-izbira"><input type="radio" name="element" value="${ur.esc(v)}"><canvas aria-hidden="true" data-slicica="${ur.esc(v)}"></canvas><span dir="auto">${ur.esc(ime)}</span></label>${
        brisi ? `<button type="button" class="ghost zv-gumb zv-element-brisi" data-element-brisi="${brisi}" aria-label="${ur.esc(`${ur.t("zv.elements.delete")}: ${ime}`)}" title="${ur.esc(ur.t("zv.elements.delete"))}">${icon("trash-2")}</button>` : ""
      }</span>`;
    const html = `<h2>${ur.esc(ur.t("zv.elements.title"))}</h2>
      <fieldset class="zv-elementi"><legend>${ur.esc(ur.t("zv.elements.builtin"))}</legend>${Object.keys(VGRAJENI).map((k) => ploscica(`v:${k}`, ur.t(`zv.el.${k}`))).join("")}</fieldset>
      <fieldset class="zv-elementi" data-moji><legend>${ur.esc(ur.t("zv.elements.mine"))}</legend>
      <p class="muted zv-elementi-prazno" role="status">${ur.esc(ur.t("common.loading"))}</p></fieldset>`;
    const poteze = (v) => (v.startsWith("v:") ? potezeVgrajenega(v.slice(2)) : potezeElementa(moji.find((e) => `m:${e.id}` === v)?.vsebina));
    const slicice = (koren) => {
      for (const cv of koren.querySelectorAll("canvas[data-slicica]")) slicicaElementa(cv, poteze(cv.dataset.slicica), { risiPotezo, ozadje: ur.ozadjeSlicic() });
    };
    const r = await okence(html, {
      t: ur.t,
      esc: ur.esc,
      potrdi: ur.t("zv.elements.insert"),
      razred: "zv-okence-elementi",
      ob: (d) => {
        const vstavi = d.querySelector('button[type="submit"]');
        const prazno = d.querySelector(".zv-elementi-prazno");
        vstavi.disabled = true; // »Vstavi« šele, ko je element izbran
        slicice(d);
        seznam.then(
          (el) => {
            if (!d.isConnected) return;
            moji = el;
            prazno.insertAdjacentHTML("beforebegin", moji.map((e) => ploscica(`m:${e.id}`, e.ime, e.id)).join(""));
            slicice(d.querySelector("[data-moji]"));
            prazno.textContent = ur.t("zv.elements.none");
            prazno.hidden = moji.length > 0;
          },
          () => d.isConnected && (prazno.textContent = ur.t("zv.elements.offline")),
        );
        d.addEventListener("change", () => (vstavi.disabled = !d.querySelector('input[name="element"]:checked')));
        d.addEventListener("click", async (e) => {
          // dotik sličice (miška, prst) takoj vstavi; tipkovnica izbere s puščicami in potrdi z »Vstavi«
          if (e.target.closest(".zv-element-izbira") && e.detail > 0) return void setTimeout(() => d.isConnected && d.querySelector("form")?.requestSubmit(), 0);
          const b = e.target.closest("[data-element-brisi]");
          if (!b) return;
          const el = moji.find((x) => String(x.id) === b.dataset.elementBrisi);
          if (!el) return;
          const da = await okence(`<p>${ur.esc(ur.t("zv.elements.deleteAsk", { name: el.ime }))}</p>`, { t: ur.t, esc: ur.esc, potrdi: ur.t("zv.elements.delete"), nevarno: true });
          if (!da) return;
          try {
            await ur.shramba.izbrisiElement(el.id);
          } catch (err) {
            return ur.c.napaka(err);
          }
          moji = moji.filter((x) => x !== el);
          b.closest(".zv-element").remove();
          prazno.textContent = ur.t("zv.elements.none");
          prazno.hidden = moji.length > 0;
          vstavi.disabled = !d.querySelector('input[name="element"]:checked');
          (d.querySelector('[data-moji] input[name="element"]') || d.querySelector('input[name="element"]'))?.focus();
          ur.D.toast(ur.t("zv.elements.deleted"));
        });
      },
    });
    if (!r?.element) return;
    const p = poteze(r.element);
    if (!p.length) return;
    if (!ur.pogon.vstavi(ur.pogon.tekoca, p)) return ur.D.toast(ur.t("zv.sel.full"));
    ur.fokusUredi();
  }
  // Izbor z lasom → »Shrani kot element« (funkcija 28): ime, nato na strežnik (vsi zvezki, vse naprave).
  async function shraniKotElement() {
    const izb = ur.pogon.izbor;
    const vsebina = izb && zapisElementa(izb.poteze);
    if (!vsebina?.poteze.length) return ur.D.toast(ur.t("zv.element.empty"));
    // meje strežnika (server/zvezek.js MAX_ELEMENT_POTEZ, MAX_ELEMENT_B): prevelik izbor se ne pošlje zaman
    if (vsebina.poteze.length > 800 || JSON.stringify(vsebina).length > 48_000) return ur.D.toast(ur.t("zv.err.zvezek_element_velik"));
    const v = await okence(
      `<h2>${ur.esc(ur.t("zv.element.title"))}</h2><canvas class="zv-element-predogled" aria-hidden="true"></canvas><label class="zv-polje"><span>${ur.esc(ur.t("zv.element.name"))}</span><input name="naslov" maxlength="40" required placeholder="${ur.esc(ur.t("zv.element.namePh"))}" autocomplete="off"></label>`,
      { t: ur.t, esc: ur.esc, potrdi: ur.t("zv.save"), ob: (d) => slicicaElementa(d.querySelector("canvas"), potezeElementa(vsebina), { risiPotezo, ozadje: ur.ozadjeSlicic(), w: 160, h: 110 }) },
    );
    if (!v?.naslov?.trim()) return;
    try {
      await ur.shramba.shraniElement(v.naslov.trim().slice(0, 40), vsebina);
    } catch (err) {
      return ur.c.napaka(err);
    }
    ur.D.toast(ur.t("zv.element.saved"));
  }
  async function izberiPapir() {
    const html = `<h2>${ur.esc(ur.t("zv.paper.title"))}</h2><p class="muted">${ur.esc(ur.t("zv.paper.note"))}</p><fieldset class="zv-papirji-barve"><legend class="sr-only">${ur.esc(ur.t("zv.paper.title"))}</legend>${ur.IZBIRE_PAPIRJA.map(
      (v) => `<label class="zv-papir-barva"><input type="radio" name="papir" value="${v}"${v === ur.izbranPapir ? " checked" : ""}><span class="zv-papir-vzorec zv-pv-${v}" aria-hidden="true"></span><span>${ur.esc(ur.t(`zv.paper.${v}`))}</span></label>`,
    ).join("")}</fieldset>`;
    const r = await okence(html, { t: ur.t, esc: ur.esc, potrdi: ur.t("zv.save"), razred: "zv-okence-papir" });
    if (!r || !ur.IZBIRE_PAPIRJA.includes(r.papir) || r.papir === ur.izbranPapir) return;
    ur.izbranPapir = r.papir;
    try {
      localStorage.setItem(ur.PAPIR_KEY, ur.izbranPapir);
    } catch {}
    ur.uporabiPapir();
    ur.pogon?.narisi();
    ur.izrisiSlicice();
  }
  async function nastavitveZvezka() {
    if (!ur.pogon) return;
    const nacin = ur.pogon.nacinPisanja;
    const moznost = (v, kljuc) =>
      `<label class="zv-izbira"><input type="radio" name="pisanje" value="${v}"${v === nacin ? " checked" : ""}><span>${ur.esc(ur.t(kljuc))}</span></label>`;
    const zdaj = ur.t(ur.pogon.samoPisalo ? "zv.write.nowPen" : "zv.write.nowFinger");
    const r = await okence(
      `<h2>${ur.esc(ur.t("zv.settings"))}</h2><fieldset class="zv-izbire" aria-describedby="zv-pisanje-zdaj"><legend>${ur.esc(ur.t("zv.write.legend"))}</legend>${moznost("samo", "zv.write.pen")}${moznost("prst", "zv.write.finger")}${moznost("", "zv.write.auto")}</fieldset><p class="muted" id="zv-pisanje-zdaj" data-zv-pisanje-zdaj>${ur.esc(zdaj)}</p>`,
      { t: ur.t, esc: ur.esc, potrdi: ur.t("zv.save") },
    );
    if (!r || r.pisanje === nacin || !ur.koren.isConnected) return;
    const je = ur.pogon.nastaviNacinPisanja(r.pisanje);
    ur.D.toast(ur.t(r.pisanje === "" ? (je ? "zv.write.autoPen" : "zv.write.autoFinger") : je ? "zv.penOnly.on" : "zv.penOnly.off"));
  }
  return { izberiElement, shraniKotElement, izberiPapir, nastavitveZvezka };
}
