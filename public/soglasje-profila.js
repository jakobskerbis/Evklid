// Soglasje na zaslonu »Ustvari profil« in »Dodaj profil« (account.js childForm; UX-117, j 23. 12. 2026 »Prevod ob
// slovenskem«): potrdi se slovensko besedilo (tako ga shrani strežnik, server/accounts/skupno.js), v drugem jeziku je pod
// njim prevod za razumevanje. Izbira »Za koga je profil?« je del vmesnika, zato je samo prevedena.
import { currentLang, t } from "./i18n-osnova.js";

const esc = (s) => String(s ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]);

// Prevod pod slovenskim besedilom; v slovenščini nič.
const prevod = (besedilo) => (currentLang() === "sl" ? "" : `<small class="muted soglasje-prevod"><b>${esc(t("consent.note"))}</b> ${esc(besedilo)}</small>`);

/** Izbira »Za koga je profil?«; povabljen: povabilo za otroka je vnaprej izbralo prvo možnost. */
export const zaKogaHtml = (povabljen) => `
      <fieldset class="whose-field">
        <legend>${esc(t("child.who"))}</legend>
        <label class="check"><input type="radio" name="whose" value="child"${povabljen ? " checked" : ""} required> <span>${esc(t("child.forChild"))}</span></label>
        <label class="check"><input type="radio" name="whose" value="self"> <span>${esc(t("child.forSelf"))}</span></label>
      </fieldset>`;

/** Soglasje za lasten profil (self) in za otroka; bindChildForm pokaže pravo. besediloOtrok: CONSENT_TEXT s strežnika. */
export const soglasjeHtml = (self, besediloOtrok) => `<label class="check"><input type="checkbox" name="consent" required>
        <span class="consent-self"${self ? "" : " hidden"}><span lang="sl">Profil je moj. Prebral(a) sem <a href="/zasebnost.html" target="_blank">obvestilo o varstvu podatkov</a> in soglašam z obdelavo svojih podatkov (ime ali vzdevek, letnica rojstva, nastavitve, pogovori z AI inštruktorjem, fotografije nalog in napredek) za namen učenja.</span>${prevod(t("consent.self"))}</span>
        <span class="consent-child"${self ? " hidden" : ""}><span lang="sl">${esc(besediloOtrok)} <a href="/zasebnost.html" target="_blank">Obvestilo o varstvu podatkov</a>.</span>${prevod(t("consent.child"))}</span>
</label>`;
