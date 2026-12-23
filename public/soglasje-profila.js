// Soglasje na zaslonu »Ustvari profil« in »Dodaj profil« (account.js childForm; UX-117, j 23. 12. 2026 »Prevod ob
// slovenskem«): potrdi se slovensko besedilo (tako ga shrani strežnik, server/accounts/skupno.js), v drugem jeziku je pod
// njim prevod za razumevanje. Izbira »Za koga je profil?« je del vmesnika, zato je samo prevedena.
import { currentLang, t } from "./i18n-osnova.js";

const esc = (s) => String(s ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]);

// Prevod pod slovenskim besedilom; v slovenščini nič. dir="auto": v arabščini se pokaže angleški prevod.
const prevod = (besedilo) => (currentLang() === "sl" ? "" : `<small class="muted soglasje-prevod" dir="auto"><b>${esc(t("consent.note"))}</b> ${esc(besedilo)}</small>`);
const OBVESTILO = "Obvestilo o varstvu osebnih podatkov";
const povezava = (ime) => `<a href="/zasebnost.html" target="_blank">${ime}</a>`;

/** Izbira »Za koga je profil?«; povabljen: povabilo za otroka je vnaprej izbralo prvo možnost; starost: od kdaj soglaša sam. */
export const zaKogaHtml = (povabljen, starost) => `
      <fieldset class="whose-field">
        <legend>${esc(t("child.who"))}</legend>
        <label class="check"><input type="radio" name="whose" value="child"${povabljen ? " checked" : ""} required> <span>${esc(t("child.forChild"))}</span></label>
        <label class="check"><input type="radio" name="whose" value="self"> <span>${esc(t("child.forSelf", { age: starost || 15 }))}</span></label>
      </fieldset>`;

/** Soglasje za lasten profil (self) in za otroka; bindChildForm pokaže pravo. acc: besedili s strežnika (GET /api/account). */
export const soglasjeHtml = (self, acc) => `<label class="check"><input type="checkbox" name="consent" required>
        <span class="consent-self"${self ? "" : " hidden"}><span lang="sl" dir="ltr">${esc(acc.consent_self).replace(OBVESTILO, povezava(OBVESTILO))}</span>${prevod(t("consent.self"))}</span>
        <span class="consent-child"${self ? " hidden" : ""}><span lang="sl" dir="ltr">${esc(acc.consent_text)} ${povezava("Obvestilo o varstvu podatkov")}.</span>${prevod(t("consent.child"))}</span>
</label>`;
