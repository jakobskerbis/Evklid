// Paket slik in skic ene lekcije (public/skice-lekcij/<paket>/): slike.html (predloge), slog.css, skica.js (skice,
// ki se premikajo) in tisk.html (njihova začetna slika za tisk). Čista koda brez DOM: isto razčlenitev uporabljata
// brskalnik (nalozi.js) in strežnik (server/vsebina/skice.js: preverjanje lekcij, tisk in PDF).

/** »nihanje/deska« → { paket, ime }; napačen zapis → null. */
export function kljucSkice(kljuc) {
  const m = /^([a-z0-9-]+)\/([a-z0-9-]+)$/.exec(String(kljuc || "").trim());
  return m && { paket: m[1], ime: m[2] };
}

/** slike.html ali tisk.html → { skupno: skupni prelivi in oblike (<svg><defs> pred prvo predlogo), slike: Map ime → HTML }. */
export function razcleniPaket(html) {
  const s = String(html);
  const slike = new Map([...s.matchAll(/<template id="([a-z0-9-]+)">([\s\S]*?)<\/template>/g)].map((m) => [m[1], m[2].trim()]));
  const glava = s.split("<template ", 1)[0];
  const zacetek = glava.indexOf("<svg");
  return { skupno: zacetek < 0 ? "" : glava.slice(zacetek).trim(), slike };
}

const LIGHT_DARK = /light-dark\(((?:[^(),]|\([^()]*\))+),((?:[^()]|\([^()]*\))+)\)/g;
/** light-dark(svetla, temna) → ena od njiju: tisk je vedno svetel, brskalniki pred letom 2024 zapisa ne poznajo. */
export const enaBarva = (s, temno = false) => s.replace(LIGHT_DARK, (_, svetla, temna) => (temno ? temna : svetla).trim());

/** Vsebina senčnega korena ene slike. */
export const senca = (slog, skupno, telo) => `<style>${slog}</style>${skupno}${telo}`;
