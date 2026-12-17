// Zvezek: vrstica orodij (pero, označevalnik, radirka, ravnilo, šestilo, kotomer, barve, debeline, razveljavi in ponovi).
// Izbira orodja ostane na napravi (localStorage evklid.zvezek.orodja; ni osebni podatek).
import { PERO_BARVE, UCENCEVE_BARVE, OZN_BARVA, TRAK_BARVA, PALETA, LASTNA_BARVA, barvaHex, podobnaZeleni, DEBELINE, SIRINE, cistaSirina, VRSTE_PERESA, cistaVrsta } from "./poteza.js";

const KLJUC = "evklid.zvezek.orodja";
// Lucide nima označevalnika v naboru aplikacije (public/icons.js): majhna lastna risba v istem slogu.
// Laso (Lucide »lasso-select«, ni v naboru aplikacije): obkroži zapis, da ga Evklid prebere in izračuna.
const LASO_IKONA = `<svg class="i" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M7 22a5 5 0 0 1-2-4"/><path d="M7 16.93c.96.43 1.96.74 2.99.91"/><path d="M3.34 14A6.8 6.8 0 0 1 2 10c0-4.42 4.48-8 10-8s10 3.58 10 8a7.19 7.19 0 0 1-.33 2"/><path d="M5 18a2 2 0 1 0 0-4 2 2 0 0 0 0 4z"/><path d="M14.33 22h-.09a.35.35 0 0 1-.24-.32v-10a.34.34 0 0 1 .33-.34c.08 0 .15.03.21.08l7.34 6a.33.33 0 0 1-.21.59h-4.49l-2.57 3.85a.35.35 0 0 1-.28.14z"/></svg>`;
// Šestilo (Lucide »drafting-compass«) in kotomer: nista v naboru aplikacije, lastni risbi v istem slogu.
// E-papir (j 3. 12. 2026): e-bralnik (Lucide »tablet« s črtami besedila).
// plasti (ideja 49): lucide »layers«
const PLAST_IKONA = `<svg class="i" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m12.83 2.18a2 2 0 0 0-1.66 0L2.6 6.08a1 1 0 0 0 0 1.83l8.58 3.91a2 2 0 0 0 1.66 0l8.58-3.9a1 1 0 0 0 0-1.83Z"/><path d="m2 12 9.17 4.17a2 2 0 0 0 1.66 0L22 12" stroke-dasharray="2 2.5"/><path d="m2 17 9.17 4.17a2 2 0 0 0 1.66 0L22 17"/></svg>`;
const EPAPIR_IKONA = `<svg class="i" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="4" y="2" width="16" height="20" rx="2"/><path d="M8 7h8M8 11h8M8 15h5"/></svg>`;
// Radirka (funkcija 2): briši le del poteze (črta s presledkom pod krogom radirke).
const DEL_IKONA = `<svg class="i" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M2 16c2-3 4-4 6-4"/><path d="M16 12c2 0 4 1 6 4"/><circle cx="12" cy="12" r="3" stroke-dasharray="2 2"/></svg>`;
// ozn (funkcija 29): radirka briše le označevalnik, krog ima rumeno polnilo označevalnika
const velikostIkona = (r, crtkano = false, ozn = false) => `<svg class="i" viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="${r}" fill="${ozn ? OZN_BARVA : "none"}"${ozn ? ' fill-opacity="0.55"' : ""} stroke="currentColor" stroke-width="2"${crtkano ? ' stroke-dasharray="3 2"' : ""}/></svg>`;
// Radirka samo za označevalnik (funkcija 29): rumen pas označevalnika z vrzeljo pod črtkanim krogom radirke (kot DEL_IKONA)
const OZN_RADIRKA_IKONA = `<svg class="i" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M2 9h6v6H2zM16 9h6v6h-6z" fill="${OZN_BARVA}" fill-opacity="0.6" stroke-width="1.5"/><circle cx="12" cy="12" r="3" stroke-dasharray="2 2"/></svg>`;
const RADIRKA_R = [4, 6.5, 9];
// Trak (funkcija 3): pas lepilnega traku s črticami.
const TRAK_IKONA = `<svg class="i" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="2" y="8" width="20" height="8" rx="1.5"/><path d="M7 8l-2 8M12 8l-2 8M17 8l-2 8"/></svg>`;
const SESTILO_IKONA = `<svg class="i" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m12.99 6.74 1.93 3.44"/><path d="M19.136 12a10 10 0 0 1-14.271 0"/><path d="m21 21-2.16-3.84"/><path d="m3 21 8.02-14.26"/><circle cx="12" cy="5" r="2"/></svg>`;
const KOTOMER_IKONA = `<svg class="i" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M2 18h20"/><path d="M3 18a9 9 0 0 1 18 0"/><path d="M12 18 17 11"/><path d="M12 9v1.5M7.5 10.5l.8 1.2M16.5 10.5l-.8 1.2"/></svg>`;
// Kapalka (Lucide »pipette«, ni v naboru aplikacije).
const PIPETA_IKONA = `<svg class="i" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m2 22 1-1h3l9-9"/><path d="M3 21v-3l9-9"/><path d="m15 6 3.4-3.4a2.1 2.1 0 1 1 3 3L18 9l.4.4a2.1 2.1 0 1 1-3 3l-3.8-3.8a2.1 2.1 0 1 1 3-3l.4.4Z"/></svg>`;
// Vrste peresa (funkcija 20): vzorec sledi (kemični enakomerno, nalivno od tanke do debele, svinčnik zrnato).
const VZOREC = "M2 11c6-8 10 4 14-2s8 4 14-4";
const VRSTA_IKONE = [
  `<svg class="zv-vrsta-ikona" viewBox="0 0 32 16" aria-hidden="true"><path d="${VZOREC}" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>`,
  `<svg class="zv-vrsta-ikona" viewBox="0 0 32 16" aria-hidden="true"><path d="M2 11.5c6-8 10 4 14-2.5s8 4 14-4.5l.2 1.6c-6 6-8-2-13.6 3.4S6 5 2.4 11.8z" fill="currentColor"/><path d="${VZOREC}" fill="none" stroke="currentColor" stroke-width="0.8" stroke-linecap="round"/></svg>`,
  `<svg class="zv-vrsta-ikona" viewBox="0 0 32 16" aria-hidden="true"><path d="${VZOREC}" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-dasharray="1.2 0.8" opacity="0.7"/></svg>`,
];
// Elementi (funkcija 28): lucide »shapes«
const ELEMENTI_IKONA = `<svg class="i" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M8.3 10a.7.7 0 0 1-.626-1.079L11.4 3a.7.7 0 0 1 1.198-.043L16.3 8.9a.7.7 0 0 1-.572 1.1Z"/><rect x="3" y="14" width="7" height="7" rx="1"/><circle cx="17.5" cy="17.5" r="3.5"/></svg>`;
const OZN_IKONA = `<svg class="i" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m9 11-6 6v3h9l3-3"/><path d="m22 12-4.6 4.6a2 2 0 0 1-2.8 0l-5.2-5.2a2 2 0 0 1 0-2.8L14 4"/></svg>`;

function preberi() {
  try {
    const v = JSON.parse(localStorage.getItem(KLJUC) || "{}");
    return {
      // Laso se ne zapomni: ob odprtju zvezka prva poteza piše.
      // trak (funkcija 3) se ne zapomni (kot laso): ob odprtju prva poteza piše
      orodje: ["pero", "oznacevalec", "radirka"].includes(v.orodje) ? v.orodje : "pero",
      barva: PALETA.includes(v.barva) || (LASTNA_BARVA.test(v.barva) && !podobnaZeleni(v.barva)) ? v.barva : "modra",
      debelina: v.debelina === 1 ? 1 : 0,
      // funkcija 7: širina z drsnika (null = gumb Tanko ali Debelo) in zadnje lastne barve
      sirina: { pero: cistaSirina("pero", v.sirina?.pero), oznacevalec: cistaSirina("oznacevalec", v.sirina?.oznacevalec) },
      zadnje: (Array.isArray(v.zadnje) ? v.zadnje : []).filter((b) => LASTNA_BARVA.test(b) && !podobnaZeleni(b)).slice(0, 5),
      trakD: v.trakD === 1 ? 1 : 0, // trak ima svojo širino (ožji pokrije eno vrstico)
      // radirka: privzeto cele poteze, srednja (kot prej)
      radirkaDel: v.radirkaDel === true,
      radirkaV: [0, 1, 2].includes(v.radirkaV) ? v.radirkaV : 1,
      radirkaOzn: v.radirkaOzn === true, // funkcija 29: briše le označevalnik (črnilo ostane)
      vrsta: cistaVrsta("pero", v.vrsta), // funkcija 20: 0 kemični, 1 nalivno, 2 svinčnik
    };
  } catch {
    return { orodje: "pero", barva: "modra", debelina: 0, trakD: 0, radirkaDel: false, radirkaV: 1, radirkaOzn: false, vrsta: 0, sirina: { pero: null, oznacevalec: null }, zadnje: [] };
  }
}

// el: orodja in barve; elZ: razveljavi in ponovi (v glavi, da vrstica orodij na telefonu ostane v eni vrsti).
export function ustvariOrodja(el, elZ, { t, icon, esc, samoBranje, obRazveljavi, obPonovi, obRavnilo, obSestilo = () => false, obKotomer = () => false, obOrodje = () => {}, obEvklid = () => false, obSvincnik = null, laso = true, nastavitve = null, epapir = null, okence = null, obKapalka = null, povecava = null, lekcija = null, papir = null, elementi = null }) {
  const st = preberi();
  let ravnilo = false, sestilo = false, kotomer = false;
  let brezSvincnika = false; // plast »svinčnik« skrita (ideja 49); ne zapomni se
  let skrito = false; // Evklidovi zapisi skriti (samopreverjanje); ne zapomni se, ob odprtju so vidni
  const shrani = () => {
    try {
      localStorage.setItem(KLJUC, JSON.stringify(st));
    } catch {}
  };
  const gumb = (attrs, vsebina, oznaka) => `<button type="button" class="zv-gumb" ${attrs} aria-label="${esc(oznaka)}" title="${esc(oznaka)}">${vsebina}</button>`;
  el.innerHTML = samoBranje
    ? ""
    : `<div class="zv-skupina" role="group" aria-label="${esc(t("zv.tools"))}">
        ${gumb('data-orodje="pero"', icon("pencil"), t("zv.pen"))}
        ${gumb('data-orodje="oznacevalec"', OZN_IKONA, t("zv.highlighter"))}
        ${gumb('data-orodje="radirka"', icon("eraser"), t("zv.eraser"))}
        ${gumb('data-orodje="trak"', TRAK_IKONA, t("zv.tape"))}
        ${laso ? gumb('data-orodje="laso"', LASO_IKONA, t("zv.lasso")) : ""}
        ${laso ? gumb("data-evklid", `<span class="zv-oko">${icon("eye")}</span><span class="zv-oko-ne">${icon("eye-off")}</span>`, t("zv.hideEvklid")) : ""}
      </div>
      <button type="button" class="zv-gumb zv-prip-gumb" data-prip aria-expanded="false" aria-controls="zv-prip" aria-label="${esc(t("zv.instruments"))}" title="${esc(t("zv.instruments"))}">${icon("ruler")}</button>
      <div class="zv-skupina zv-prip" id="zv-prip" role="group" aria-label="${esc(t("zv.instruments"))}">
        ${gumb("data-ravnilo", icon("ruler"), t("zv.ruler"))}
        ${gumb("data-sestilo", SESTILO_IKONA, t("zv.compass"))}
        ${gumb("data-kotomer", KOTOMER_IKONA, t("zv.protractor"))}
        ${obSvincnik ? gumb("data-plast-svincnik", PLAST_IKONA, t("zv.hidePencil")) : ""}
        ${povecava ? gumb("data-povecava", icon("zoom-in"), t("zv.zoomWin")) : ""}
        ${lekcija ? gumb("data-lekcija", icon("graduation-cap"), t("zv.lesson")) : ""}
        ${elementi ? gumb('data-elementi aria-haspopup="dialog"', ELEMENTI_IKONA, t("zv.elements")) : ""}
      </div>
      <button type="button" class="zv-gumb zv-slog-gumb" data-slog aria-expanded="false" aria-controls="zv-slog" aria-label="${esc(t("zv.style"))}" title="${esc(t("zv.style"))}"><span class="zv-pika"></span><span class="zv-crta"></span><span class="zv-slog-radirka"></span></button>
      <div class="zv-slog" id="zv-slog">
        <div class="zv-skupina zv-barve" role="group" aria-label="${esc(t("zv.style"))}">
          ${UCENCEVE_BARVE.map((b) => gumb(`data-barva="${b}"`, `<span class="zv-pika" style="background:${PERO_BARVE[b]}"></span>`, t(`zv.ink.${b}`))).join("")}
          ${gumb('data-barva-tekoca hidden aria-pressed="true"', '<span class="zv-pika"></span>', t("zv.palette.current"))}
        </div>
        <div class="zv-skupina zv-debeline" role="group">
          ${gumb('data-debelina="0"', '<span class="zv-crta zv-crta-0"></span>', t("zv.thin"))}
          ${gumb('data-debelina="1"', '<span class="zv-crta zv-crta-1"></span>', t("zv.thick"))}
          ${okence ? gumb("data-paleta", `${icon("palette")}<span class="zv-pika zv-paleta-pika" aria-hidden="true"></span>`, t("zv.palette")) : ""}
        </div>
        <div class="zv-skupina zv-radirka-moznosti" role="group" aria-label="${esc(t("zv.eraser.opts"))}" hidden>
          ${gumb("data-radirka-del", DEL_IKONA, t("zv.eraser.part"))}${gumb("data-radirka-ozn", OZN_RADIRKA_IKONA, t("zv.eraser.hl"))}<span class="zv-locilo" aria-hidden="true"></span>
          ${RADIRKA_R.map((r, v) => gumb(`data-radirka-v="${v}"`, velikostIkona(r), t(`zv.eraser.size${v}`))).join("")}
        </div>
        ${nastavitve || epapir || papir ? `<div class="zv-skupina" role="group">${nastavitve ? gumb('data-nastavitve aria-haspopup="dialog"', icon("settings"), t("zv.settings")) : ""}${epapir ? gumb("data-epapir", EPAPIR_IKONA, t("zv.eink")) : ""}${papir ? gumb('data-papir aria-haspopup="dialog"', icon("sun-moon"), t("zv.paper")) : ""}</div>` : ""}
      </div>`;
  elZ.innerHTML = samoBranje
    ? ""
    : `${gumb("data-razveljavi disabled", icon("undo-2"), t("zv.undo"))}${gumb("data-ponovi disabled", `<span class="zv-zrcali">${icon("undo-2")}</span>`, t("zv.redo"))}`;
  const deb = () => (st.orodje === "trak" ? st.trakD : st.debelina);
  // širina z drsnika za orodje (pero, označevalnik) ali null
  const sir = () => (SIRINE[st.orodje] ? st.sirina[st.orodje] : null);
  const osnovna = () => UCENCEVE_BARVE.includes(st.barva);
  const osvezi = () => {
    el.querySelectorAll("[data-orodje]").forEach((b) => b.setAttribute("aria-pressed", String(b.dataset.orodje === st.orodje)));
    el.querySelectorAll("[data-barva]").forEach((b) => b.setAttribute("aria-pressed", String(b.dataset.barva === st.barva)));
    // izbrana barva iz palete ali lastna: četrta pika ob osnovnih treh
    const tek = el.querySelector("[data-barva-tekoca]");
    if (tek) {
      tek.hidden = osnovna();
      tek.querySelector(".zv-pika").style.background = barvaHex(st.barva);
      const ime = t("zv.palette.currentIs", { ime: PALETA.includes(st.barva) ? t(`zv.ink.${st.barva}`) : t("zv.palette.custom", { hex: st.barva }) });
      tek.setAttribute("aria-label", ime);
      tek.title = ime;
    }
    el.querySelectorAll("[data-debelina]").forEach((b) => b.setAttribute("aria-pressed", String(!sir() && Number(b.dataset.debelina) === deb())));
    const pal = el.querySelector("[data-paleta]");
    if (pal) {
      pal.hidden = !SIRINE[st.orodje];
      pal.classList.toggle("zv-vklopljen", !!sir() || (st.orodje === "pero" && !osnovna()));
      // iPad pokonci (800–899 px): četrta pika je skrita, izbrano barvo pokaže gumb Paleta (vrstica ostane v zaslonu)
      // samo za pero: označevalnik riše v svoji barvi
      const lastnaPeresa = st.orodje === "pero" && !osnovna();
      pal.classList.toggle("zv-paleta-lastna", lastnaPeresa);
      pal.style.setProperty("--zv-tekoca", barvaHex(st.barva));
      if (!lastnaPeresa) pal.removeAttribute("aria-description");
      else pal.setAttribute("aria-description", tek?.getAttribute("aria-label") || "");
    }
    el.querySelector("[data-ravnilo]")?.setAttribute("aria-pressed", String(ravnilo));
    el.querySelector("[data-povecava]")?.setAttribute("aria-pressed", String(!!povecava?.je()));
    el.querySelector("[data-lekcija]")?.setAttribute("aria-pressed", String(!!lekcija?.je()));
    el.querySelector("[data-epapir]")?.setAttribute("aria-pressed", String(!!epapir?.je()));
    el.querySelector("[data-sestilo]")?.setAttribute("aria-pressed", String(sestilo));
    el.querySelector("[data-kotomer]")?.setAttribute("aria-pressed", String(kotomer));
    const plast = el.querySelector("[data-plast-svincnik]");
    if (plast) (plast.setAttribute("aria-pressed", String(brezSvincnika)), (plast.title = t(brezSvincnika ? "zv.showPencil" : "zv.hidePencil")));
    // gumb okenca je razkritje (aria-expanded); prižgan pripomoček pokaže le barva
    el.querySelector("[data-prip]")?.classList.toggle("zv-vklopljen", ravnilo || sestilo || kotomer || brezSvincnika || !!povecava?.je());
    const ev = el.querySelector("[data-evklid]");
    if (ev) {
      // stalno ime gumba, stanje v aria-pressed (vzorec preklopnega gumba); namig pove, kaj naredi dotik
      ev.setAttribute("aria-pressed", String(skrito));
      ev.title = t(skrito ? "zv.showEvklid" : "zv.hideEvklid");
    }
    el.querySelector(".zv-barve")?.toggleAttribute("hidden", st.orodje !== "pero");
    // radirka: namesto debeline velikost in »le del poteze«
    el.querySelector(".zv-debeline")?.toggleAttribute("hidden", st.orodje === "radirka");
    el.querySelector(".zv-radirka-moznosti")?.toggleAttribute("hidden", st.orodje !== "radirka");
    el.querySelector("[data-radirka-del]")?.setAttribute("aria-pressed", String(st.radirkaDel));
    el.querySelector("[data-radirka-ozn]")?.setAttribute("aria-pressed", String(st.radirkaOzn));
    el.querySelectorAll("[data-radirka-v]").forEach((b) => b.setAttribute("aria-pressed", String(Number(b.dataset.radirkaV) === st.radirkaV)));
    // Telefon: barva in debelina sta pod enim gumbom (zv-slog-gumb kaže trenutno izbiro, okence zv-slog izbiro).
    const sg = el.querySelector("[data-slog]");
    if (sg) {
      sg.querySelector(".zv-pika").style.background = st.orodje === "oznacevalec" ? OZN_BARVA : st.orodje === "trak" ? TRAK_BARVA : barvaHex(st.barva);
      sg.querySelector(".zv-crta").className = `zv-crta zv-crta-${deb()}`;
      // radirka: gumb kaže velikost radirke (črtkano: le del poteze) in se imenuje »Možnosti radirke«
      const rad = st.orodje === "radirka";
      sg.querySelector(".zv-pika").style.display = sg.querySelector(".zv-crta").style.display = rad ? "none" : "";
      sg.querySelector(".zv-slog-radirka").innerHTML = rad ? velikostIkona(RADIRKA_R[st.radirkaV], st.radirkaDel, st.radirkaOzn) : "";
      const ime = t(rad ? "zv.eraser.opts" : "zv.style");
      sg.setAttribute("aria-label", ime);
      sg.title = ime;
    }
  };
  const odpriSlog = (da) => {
    el.classList.toggle("zv-slog-odprt", da);
    el.querySelector("[data-slog]")?.setAttribute("aria-expanded", String(da));
    if (da) odpriPrip(false);
  };
  // Telefon: ravnilo, šestilo in kotomer pod enim gumbom (okence kot pri barvah).
  // 800–1099 px: slog je v vrstici, okence pripomočkov se odpre pod svojim gumbom (ne ob desnem robu kot na telefonu)
  const odpriPrip = (da) => {
    el.classList.toggle("zv-prip-odprt", da);
    const g = el.querySelector("[data-prip]");
    g?.setAttribute("aria-expanded", String(da));
    const okno = el.querySelector(".zv-prip");
    if (okno && g) {
      const pod = da && matchMedia("(min-width: 800px)").matches;
      okno.style.left = pod ? `${Math.max(4, g.offsetLeft - 8)}px` : "";
      okno.style.right = pod ? "auto" : "";
    }
    if (da) odpriSlog(false);
  };
  // Izbira v okencu (telefon) ga zapre; fokus gre nazaj na gumb okenca (izbrani gumb se skrije).
  const zapriPrip = (b) => {
    const odprto = el.classList.contains("zv-prip-odprt");
    odpriPrip(false);
    if (odprto && b.contains(document.activeElement)) el.querySelector("[data-prip]")?.focus();
  };
  // Esc zapre odprto okence (barve ali pripomočki) in vrne fokus na njegov gumb.
  el.addEventListener("keydown", (e) => {
    if (e.key !== "Escape") return;
    const k = el.classList.contains("zv-prip-odprt") ? "data-prip" : el.classList.contains("zv-slog-odprt") ? "data-slog" : null;
    if (!k) return;
    e.preventDefault();
    odpriSlog(false);
    odpriPrip(false);
    el.querySelector(`[${k}]`)?.focus();
  });
  // Dotik zunaj okenca ga zapre.
  const zunaj = (e) => {
    if (el.classList.contains("zv-slog-odprt") && !e.target.closest?.(".zv-slog, [data-slog]")) odpriSlog(false);
    if (el.classList.contains("zv-prip-odprt") && !e.target.closest?.(".zv-prip, [data-prip]")) odpriPrip(false);
  };
  document.addEventListener("pointerdown", zunaj, true);
  const klik = (e) => {
    const b = e.target.closest("button");
    if (!b) return;
    obKapalka?.(null); // drug gumb orodne vrstice prekliče kapalko, ki še čaka na dotik
    if (b.hasAttribute("data-slog")) return odpriSlog(!el.classList.contains("zv-slog-odprt"));
    if (b.hasAttribute("data-prip")) return odpriPrip(!el.classList.contains("zv-prip-odprt"));
    if (b.dataset.barva || b.dataset.debelina || b.hasAttribute("data-barva-tekoca")) odpriSlog(false);
    if (b.hasAttribute("data-paleta")) return void (odpriSlog(false), odpriPaleto(b));
    const prej = st.orodje;
    if (b.dataset.orodje) st.orodje = b.dataset.orodje;
    else if (b.dataset.barva) (st.barva = b.dataset.barva), (st.orodje = "pero");
    else if (b.hasAttribute("data-barva-tekoca")) st.orodje = "pero";
    else if (b.dataset.debelina) {
      st[st.orodje === "trak" ? "trakD" : "debelina"] = Number(b.dataset.debelina);
      if (SIRINE[st.orodje]) st.sirina[st.orodje] = null; // gumb Tanko ali Debelo velja namesto drsnika
    }
    else if (b.hasAttribute("data-radirka-del")) st.radirkaDel = !st.radirkaDel;
    else if (b.hasAttribute("data-radirka-ozn")) st.radirkaOzn = !st.radirkaOzn;
    else if (b.dataset.radirkaV) {
      st.radirkaV = Number(b.dataset.radirkaV);
      // okence se zapre (izbrani gumb se skrije): fokus nazaj na gumb »Slog«
      const odprto = el.classList.contains("zv-slog-odprt");
      odpriSlog(false);
      if (odprto && b.contains(document.activeElement)) el.querySelector("[data-slog]")?.focus();
    }
    else if (b.hasAttribute("data-razveljavi")) return obRazveljavi();
    else if (b.hasAttribute("data-ponovi")) return obPonovi();
    else if (b.hasAttribute("data-ravnilo")) (ravnilo = obRavnilo()), zapriPrip(b);
    else if (b.hasAttribute("data-sestilo")) (sestilo = obSestilo()), zapriPrip(b);
    else if (b.hasAttribute("data-kotomer")) (kotomer = obKotomer()), zapriPrip(b);
    else if (b.hasAttribute("data-evklid")) skrito = obEvklid(!skrito);
    else if (b.hasAttribute("data-plast-svincnik")) (brezSvincnika = obSvincnik(!brezSvincnika)), zapriPrip(b);
    else if (b.hasAttribute("data-nastavitve")) {
      // Nastavitve zvezka (j 5. 12. 2026: pisanje s prstom ali pisalom): okence; »Slog« se zapre, fokus se po okencu
      // vrne na gumb »Slog« (na ozkem zaslonu je gumb v njem)
      if (el.classList.contains("zv-slog-odprt")) (odpriSlog(false), el.querySelector("[data-slog]")?.focus());
      nastavitve.odpri();
      return;
    }
    else if (b.hasAttribute("data-povecava")) (povecava?.nastavi(!povecava.je()), zapriPrip(b));
    else if (b.hasAttribute("data-lekcija")) (lekcija?.nastavi(!lekcija.je()), zapriPrip(b));
    else if (b.hasAttribute("data-elementi")) (zapriPrip(b), elementi?.odpri());
    else if (b.hasAttribute("data-papir")) {
      // barva papirja (funkcija 26): okence; »Slog« se zapre, fokus se po okencu vrne na gumb »Slog«
      odpriSlog(false);
      el.querySelector("[data-slog]")?.focus();
      papir?.odpri();
    } else if (b.hasAttribute("data-epapir")) {
      epapir?.nastavi(!epapir.je());
      // okence se zapre (izbrani gumb se skrije): fokus nazaj na gumb »Slog«
      const odprto = el.classList.contains("zv-slog-odprt");
      odpriSlog(false);
      if (odprto && b.contains(document.activeElement)) el.querySelector("[data-slog]")?.focus();
    }
    shrani();
    osvezi();
    if (st.orodje !== prej) obOrodje(st.orodje);
  };
  el.addEventListener("click", klik);
  elZ.addEventListener("click", klik);

  // Paleta (funkcija 7): 10 barv, zadnje lastne barve, lastna barva (ne zelena: Evklidova), kapalka in drsnik debeline.
  // Sprememba velja takoj; »Končano« zapre okence, fokus gre nazaj na gumb.
  const izberiBarvo = (b, zadnja = true) => {
    st.barva = b;
    if (zadnja && LASTNA_BARVA.test(b)) st.zadnje = [b, ...st.zadnje.filter((x) => x !== b)].slice(0, 5);
    const prej = st.orodje;
    st.orodje = "pero";
    shrani();
    osvezi();
    if (prej !== "pero") obOrodje("pero");
  };
  async function odpriPaleto(gumbP) {
    const o = st.orodje === "oznacevalec" ? "oznacevalec" : "pero";
    const [lo, hi] = SIRINE[o];
    const w0 = st.sirina[o] ?? DEBELINE[o][st.debelina];
    const vzorec = (b, ime) => `<button type="button" class="zv-vzorec" data-p-barva="${esc(b)}" aria-pressed="${b === st.barva}" aria-label="${esc(ime)}" title="${esc(ime)}"><span style="background:${barvaHex(b)}"></span></button>`;
    const html = `<h2>${esc(t(o === "pero" ? "zv.palette.title" : "zv.palette.width"))}</h2>
      ${
        o === "pero"
          ? `<div class="zv-paleta" role="group" aria-label="${esc(t("zv.palette.colors"))}">${PALETA.map((b) => vzorec(b, t(`zv.ink.${b}`))).join("")}</div>
        ${st.zadnje.length ? `<p class="zv-paleta-nas">${esc(t("zv.palette.recent"))}</p><div class="zv-paleta" role="group" aria-label="${esc(t("zv.palette.recent"))}">${st.zadnje.map((b) => vzorec(b, t("zv.palette.custom", { hex: b }))).join("")}</div>` : ""}
        <div class="zv-paleta-vrstica">
          <label class="zv-lastna"><input type="color" name="lastna" value="${esc(barvaHex(st.barva))}"><span>${esc(t("zv.palette.own"))}</span></label>
          ${obKapalka ? `<button type="button" class="ghost zv-kapalka-gumb" data-kapalka>${PIPETA_IKONA}<span>${esc(t("zv.palette.pick"))}</span></button>` : ""}
        </div>
        <p class="zv-paleta-napaka" role="status" aria-live="polite"></p>
        <p class="zv-paleta-nas" id="zv-vrsta-nas">${esc(t("zv.pen.kind"))}</p>
        <div class="zv-vrste" role="group" aria-labelledby="zv-vrsta-nas">${VRSTE_PERESA.map((v, i) => `<button type="button" class="ghost" data-p-vrsta="${i}" aria-pressed="${i === st.vrsta}">${VRSTA_IKONE[i]}<span>${esc(t(`zv.pen.${v}`))}</span></button>`).join("")}</div>`
          : ""
      }
      <label class="zv-sirina"><span>${esc(t("zv.palette.width"))}</span><input type="range" name="sirina" min="${lo}" max="${hi}" step="${o === "pero" ? 0.2 : 1}" value="${w0}"></label>
      <svg class="zv-sirina-predogled" viewBox="0 0 220 44" aria-hidden="true"><path d="M12 30 C 70 6, 130 40, 208 14" fill="none" stroke-linecap="round"/></svg>`;
    let kapalka = false;
    await okence(html, {
      t,
      esc,
      potrdi: t("zv.palette.done"),
      brezPreklica: true,
      razred: "zv-paleta-okence",
      ob: (d) => {
        const pot = d.querySelector(".zv-sirina-predogled path");
        const drsnik = d.querySelector("[name=sirina]");
        const napaka = d.querySelector(".zv-paleta-napaka");
        const predogled = () => {
          pot.setAttribute("stroke", o === "pero" ? barvaHex(st.barva) : OZN_BARVA);
          pot.setAttribute("stroke-width", String(Number(drsnik.value) * 1.6));
          if (o === "oznacevalec") pot.setAttribute("stroke-opacity", "0.55");
          drsnik.setAttribute("aria-valuetext", Number(drsnik.value).toLocaleString(document.documentElement.lang || "sl"));
          if (lastna && LASTNA_BARVA.test(barvaHex(st.barva).toLowerCase())) lastna.value = barvaHex(st.barva).toLowerCase();
          d.querySelectorAll("[data-p-barva]").forEach((x) => x.setAttribute("aria-pressed", String(x.dataset.pBarva === st.barva)));
          d.querySelectorAll("[data-p-vrsta]").forEach((x) => x.setAttribute("aria-pressed", String(Number(x.dataset.pVrsta) === st.vrsta)));
          // predogled: nalivno tanjše in debelejše po krivulji ni mogoče v eni črti SVG; svinčnik svetlejši
          if (o === "pero") pot.setAttribute("stroke-opacity", st.vrsta === 2 ? "0.7" : "1");
        };
        const lastna = d.querySelector("[name=lastna]");
        predogled();
        (d.querySelector('[data-p-barva][aria-pressed="true"]') || d.querySelector("[data-p-barva], [name=sirina]"))?.focus();
        drsnik.addEventListener("input", () => {
          st.sirina[o] = cistaSirina(o, Number(drsnik.value));
          shrani();
          osvezi();
          predogled();
        });
        d.querySelectorAll("[data-p-barva]").forEach((x) => x.addEventListener("click", () => (izberiBarvo(x.dataset.pBarva), (napaka.textContent = ""), predogled())));
        d.querySelectorAll("[data-p-vrsta]").forEach((x) =>
          x.addEventListener("click", () => {
            st.vrsta = cistaVrsta("pero", Number(x.dataset.pVrsta));
            izberiBarvo(st.barva, false); // pero postane izbrano orodje (shrani in osveži)
            predogled();
          }),
        );
        lastna?.addEventListener("input", () => {
          const hex = lastna.value.toLowerCase();
          if (podobnaZeleni(hex)) return void (napaka.textContent = t("zv.palette.green"));
          napaka.textContent = "";
          izberiBarvo(hex, false); // med vlečenjem po izbirniku: sproti, med zadnje šele ob izbiri (change)
          predogled();
        });
        lastna?.addEventListener("change", () => {
          const hex = lastna.value.toLowerCase();
          if (!podobnaZeleni(hex)) izberiBarvo(hex);
        });
        d.querySelector("[data-kapalka]")?.addEventListener("click", () => {
          kapalka = true;
          d.close();
        });
      },
    });
    if (kapalka)
      return obKapalka((b) => {
        // zelene (Evklidove) barve kapalka ne vzame
        const ok = !!b && !podobnaZeleni(b);
        if (ok) izberiBarvo(b);
        return ok;
      });
    // na telefonu je gumb v zaprtem oknu sloga: fokus na gumb, ki okno odpre
    const cilj = gumbP?.isConnected && gumbP.checkVisibility?.() !== false ? gumbP : el.querySelector("[data-slog]");
    cilj?.focus({ preventScroll: true });
  }
  osvezi();
  return {
    // debelina z drsnika: še najbližji gumb (d), da jo starejša aplikacija nariše podobno
    nastavitve: () => ({ orodje: st.orodje, barva: st.barva, debelina: sir() ? (sir() >= (DEBELINE[st.orodje][0] + DEBELINE[st.orodje][1]) / 2 ? 1 : 0) : deb(), sirina: sir(), vrsta: st.vrsta, radirkaDel: st.radirkaDel, radirkaV: st.radirkaV, radirkaOzn: st.radirkaOzn }),
    // nastavitve peresa ne glede na izbrano orodje (besedilo v pisavi, ideja 50: označevalnik ali trak nista pero)
    nastavitvePeresa: () => {
      const w = st.sirina?.pero || null;
      return { barva: st.barva, debelina: w ? (w >= (DEBELINE.pero[0] + DEBELINE.pero[1]) / 2 ? 1 : 0) : st.debelina, sirina: w, vrsta: st.vrsta };
    },
    zgodovina(lahkoR, lahkoP) {
      const r = elZ.querySelector("[data-razveljavi]");
      const p = elZ.querySelector("[data-ponovi]");
      if (r) r.disabled = !lahkoR;
      if (p) p.disabled = !lahkoP;
    },
    unici: () => document.removeEventListener("pointerdown", zunaj, true),
    osvezi, // okno za povečavo (funkcija 17): stanje gumba po zaprtju okna
    // Dvojni dotik s prstom: pero ↔ radirka.
    preklopiRadirko() {
      st.orodje = st.orodje === "radirka" ? "pero" : "radirka";
      shrani();
      osvezi();
      obOrodje(st.orodje);
    },
    // Nov ali spremenjen Evklidov zapis (tudi razveljavi): skriti zapisi se spet pokažejo (učenec vidi, kaj se je zgodilo).
    pokaziEvklida() {
      if (!skrito) return;
      skrito = obEvklid(false);
      osvezi();
    },
    // Nova poteza s svinčnikom je plast spet pokazala (ideja 49).
    pokaziSvincnik() {
      brezSvincnika = false;
      osvezi();
    },
    // Po vstavljenem predmetu nazaj na pero (učenec piše naprej).
    nastaviOrodje(o) {
      if (st.orodje === o) return;
      st.orodje = o;
      shrani();
      osvezi();
      obOrodje(o);
    },
  };
}
