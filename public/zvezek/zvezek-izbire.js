// Zvezek, del urejevalnika (iz zvezek.js odpriZvezek): elementi (funkcija 28: vstavi, shrani kot element), barva
// papirja (funkcija 26) in nastavitve pisanja. Stanje urejevalnika pride prek ur (getterji in setterji v zvezek.js).
import { icon } from "../icons.js";
import { risiPotezo } from "./stran.js";
import { VGRAJENI, potezeVgrajenega, potezeElementa, narisiSlicico as slicicaElementa, zapisElementa } from "./elementi.js";
import { okence, neskoncnaVklopljena, nastaviNeskoncno } from "./knjiznica.js";
import { obseg, jeNeskoncna } from "./poteza.js";
import { vrstaPapirja, KARO, CRTE } from "./oblike.js";

export function ustvariIzbire(ur) {
  // zacetno, opozorilo: ponovno odprto okence po neuspelem vstavljanju besedila (ideja 50): besedilo ostane, razlog je v okencu
  async function izberiElement({ zacetno = "", opozorilo = "" } = {}) {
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
      <p class="muted zv-elementi-prazno" role="status">${ur.esc(ur.t("common.loading"))}</p></fieldset>
      <fieldset class="zv-elementi zv-elementi-besedilo"><legend>${ur.esc(ur.t("zv.elements.text"))}</legend>
      <label class="zv-polje"><span class="sr-only">${ur.esc(ur.t("zv.elements.text"))}</span><textarea name="besedilo" rows="2" maxlength="200" aria-describedby="zv-besedilo-opomba" placeholder="${ur.esc(ur.t("zv.elements.textPh"))}" autocomplete="off" spellcheck="false"></textarea></label>
      ${opozorilo ? `<p class="zv-elementi-opomba" role="alert">${ur.esc(opozorilo)}</p>` : ""}<p class="muted zv-elementi-opomba" id="zv-besedilo-opomba">${ur.esc(ur.t("zv.elements.textNote"))}</p></fieldset>`;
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
        // »Vstavi« je na voljo, ko je izbran element ali natipkano besedilo (ideja 50)
        const besedilo = d.querySelector('textarea[name="besedilo"]');
        const polje = d.querySelector(".zv-elementi-besedilo");
        // izbran element ima prednost pred natipkanim besedilom: besedilo ostane, a je zatemnjeno (ne vstavi se)
        const omogoci = () => {
          const element = !!d.querySelector('input[name="element"]:checked');
          vstavi.disabled = !element && !besedilo.value.trim();
          polje.classList.toggle("zv-neizbrano", element && !!besedilo.value.trim());
        };
        d.addEventListener("change", omogoci);
        if (zacetno) {
          besedilo.value = zacetno;
          omogoci();
          besedilo.focus();
        }
        // zadnje izbrano velja: tipkanje odznači element, da natipkano ne izgine
        besedilo.addEventListener("input", () => {
          if (besedilo.value.trim()) for (const r of d.querySelectorAll('input[name="element"]:checked')) r.checked = false;
          omogoci();
        });
        d.addEventListener("click", async (e) => {
          // dotik sličice (miška, prst) takoj vstavi; tipkovnica izbere s puščicami in potrdi z »Vstavi«
          if (e.target.closest(".zv-element-izbira") && e.detail > 0 && !besedilo.value.trim()) return void setTimeout(() => d.isConnected && d.querySelector("form")?.requestSubmit(), 0);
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
          omogoci();
          (d.querySelector('[data-moji] input[name="element"]') || d.querySelector('input[name="element"]'))?.focus();
          ur.D.toast(ur.t("zv.elements.deleted"));
        });
      },
    });
    if (!r) return;
    if (!r.element && r.besedilo?.trim()) return vstaviBesedilo(r.besedilo);
    if (!r.element) return;
    const p = poteze(r.element);
    if (!p.length) return;
    if (!ur.pogon.vstavi(ur.pogon.tekoca, p)) return ur.D.toast(ur.t("zv.sel.full"));
    ur.fokusUredi();
  }
  // Besedilo v pisavi (ideja 50): natipkano besedilo → poteze peresa v pripravljeni rokopisni pisavi, z barvo in
  // debelino izbranega peresa; vstavi se kot izbor (premakni, pobarvaj, zbriši). Pisava se naloži šele ob prvi uporabi.
  // Ob neuspehu se okence odpre znova z istim besedilom in razlogom (nič se ne vstavi napol ali na drugo stran).
  async function vstaviBesedilo(besedilo) {
    const znova = (kljuc, v) => izberiElement({ zacetno: besedilo, opozorilo: ur.t(kljuc, v) });
    // cilj je stran, na kateri je bilo besedilo potrjeno: preberi jo pred nalaganjem pisave
    const i = ur.pogon.tekoca, stran = ur.strani[i];
    let besediloVPoteze;
    try {
      ({ besediloVPoteze } = await import("./pisava.js"));
    } catch {
      if (ur.zapiram) return;
      return znova("zv.elements.textOffline"); // pisava se naloži ob prvi uporabi (brez povezave je še ni)
    }
    // zvezek se je med nalaganjem zaprl: nič (okence bi se odprlo nad knjižnico, poteze bi šle v zaprt zvezek)
    if (ur.zapiram) return;
    // med nalaganjem se je stran zamenjala: ne vstavi na drugo stran
    if (!stran || ur.pogon.tekoca !== i || ur.strani[i] !== stran) return znova("zv.elements.textMoved");
    // vedno nastavitve peresa (ne označevalnika ali traku, ki sta morda izbrana)
    const n = ur.orodja.nastavitvePeresa();
    // velikost po obsegu (neskončna tabla: trenutni obseg, kamorkoli na tabli; stran: [0, 0, W, H] kot doslej)
    const [X0, Y0, X1, Y1] = obseg(stran), W = X1 - X0, H = Y1 - Y0;
    // razmik vrstic po papirju: na karu dva kvadratka (vsaka osnovnica na črti mreže), sicer razmik črt
    const razmik = vrstaPapirja(stran.predloga) === "karo" ? 2 * KARO : CRTE;
    const { poteze: p, manjka, osnovnica } = besediloVPoteze(besedilo, { b: n.barva, d: n.debelina, w: n.sirina, sirina: Math.min(640, W - 120), razmik });
    // znak, ki ga pisava nima, bi spremenil zapis (2π → 2, x≠2 → x 2): ne vstavi, besedilo ostane za popravek
    if (manjka.length) return znova("zv.elements.textMissing", { chars: manjka.join(" ") });
    if (n.vrsta) for (const s of p) s.k = n.vrsta;
    if (!p.length) return;
    // višje od strani (pod glavo) ali od obsega table (brez glave): ne vstavi se (stisnjene poteze ob robu strani bi se
    // ob shranjevanju pokvarile)
    let visina = 0;
    for (const s of p) for (const [, y] of s.pts) visina = Math.max(visina, y);
    if (visina > H - (jeNeskoncna(stran) ? 0 : 3 * CRTE) - 20) return znova("zv.elements.textTooLong");
    if (!ur.pogon.vstavi(i, p, { osnovnica })) return znova("zv.elements.textFull");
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
    const dotik = ur.naDotik();
    const moznost = (v, kljuc) =>
      `<label class="zv-izbira"><input type="radio" name="pisanje" value="${v}"${v === nacin ? " checked" : ""}><span>${ur.esc(ur.t(kljuc))}</span></label>`;
    const zdaj = ur.t(ur.pogon.samoPisalo ? "zv.write.nowPen" : "zv.write.nowFinger");
    const nesk = neskoncnaVklopljena();
    const pisanjeHtml = dotik
      ? `<fieldset class="zv-izbire" aria-describedby="zv-pisanje-zdaj"><legend>${ur.esc(ur.t("zv.write.legend"))}</legend>${moznost("samo", "zv.write.pen")}${moznost("prst", "zv.write.finger")}${moznost("", "zv.write.auto")}</fieldset><p class="muted" id="zv-pisanje-zdaj" data-zv-pisanje-zdaj>${ur.esc(zdaj)}</p>`
      : "";
    // neskončna tabla: stikalo na tej napravi (knjiznica.js), privzeto izklopljeno
    const neskHtml = `<label class="zv-izbira"><input type="checkbox" name="neskoncna" value="1" aria-describedby="zv-neskoncna-opis"${nesk ? " checked" : ""}><span>${ur.esc(ur.t("zv.infinite.label"))}</span></label><p class="muted" id="zv-neskoncna-opis">${ur.esc(ur.t("zv.infinite.hint"))}</p>`;
    const r = await okence(`<h2>${ur.esc(ur.t("zv.settings"))}</h2>${pisanjeHtml}${neskHtml}`, { t: ur.t, esc: ur.esc, potrdi: ur.t("zv.save") });
    if (!r || !ur.koren.isConnected) return;
    const sporocila = [];
    if ((r.neskoncna === "1") !== nesk) {
      nastaviNeskoncno(!nesk);
      sporocila.push(ur.t(nesk ? "zv.infinite.off" : "zv.infinite.on"));
    }
    if (dotik && r.pisanje !== nacin) {
      const je = ur.pogon.nastaviNacinPisanja(r.pisanje);
      sporocila.push(ur.t(r.pisanje === "" ? (je ? "zv.write.autoPen" : "zv.write.autoFinger") : je ? "zv.penOnly.on" : "zv.penOnly.off"));
    }
    if (sporocila.length) ur.D.toast(sporocila.join(" "));
  }
  return { izberiElement, shraniKotElement, izberiPapir, nastavitveZvezka };
}
