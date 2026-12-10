// Skupne konstante računov (soglasja, piškotek starosti, priporočilne kode) za ./index.js in poti-*.js.
import { BRAND, LEGACY } from "../brand.js";
import { randomToken } from "./auth.js";
import { SELF_CONSENT_PREFIX } from "./age.js";

export const CONSENT_TEXT =
  "Izjavljam, da sem starš ali zakoniti zastopnik tega otroka in soglašam, da Evklid obdeluje otrokove osebne podatke " +
  "(ime ali vzdevek, letnica rojstva, nastavitve, pogovori z AI inštruktorjem, fotografije nalog in napredek) za namen " +
  "učenja, kot je opisano v Obvestilu o varstvu osebnih podatkov. Soglasje lahko kadar koli prekličem z izbrisom otrokovega profila.";

// Soglasje dijaka, ki je dovolj star za lastno privolitev in ustvarja svoj profil.
export const SELF_CONSENT_TEXT =
  SELF_CONSENT_PREFIX + " Prebral(a) sem Obvestilo o varstvu osebnih podatkov in soglašam, da Evklid obdeluje moje podatke " +
  "(ime ali vzdevek, letnica rojstva, nastavitve, pogovori z AI inštruktorjem, fotografije nalog in napredek) za namen učenja.";

export const EMAIL_RE = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
export const PAID = new Set(["active", "trialing", "past_due"]);
const CODE_CHARS = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
// Povezava za potrditev e-naslova velja 7 dni (nato »Pošlji znova« v Računu); migracija v schema.js.
export const VERIFY_DAYS = 7;
// Piškotek po zavrnjeni registraciji zaradi starosti: 24 ur je na tej napravi mogoča samo
// registracija polnoletnega (starša), da otrok ne poskusi znova z drugim datumom.
export const AGE_COOKIE = `${BRAND.slug}_age`;
export const LEGACY_AGE_COOKIES = LEGACY.map((l) => `${l.slug}_age`); // prejšnja imena (velja en dan)

export function referralCode() {
  let s = "";
  for (const b of randomToken(8).split("")) s += CODE_CHARS[b.charCodeAt(0) % CODE_CHARS.length];
  return s.slice(0, 7);
}
