// Kazalo in jezički (ideja 16, j 3. 12. 2026): strani dobijo jeziček (ime in barvo), ki se vidi ob robu zvezka in na
// sličici; kazalo našteje strani z jezički in skoči nanje. Jeziček je del vsebine strani (vsebina.jz, server/zvezek.js
// cistJezicek), zato gre z različicami in shranjevanjem strani.
export const MAX_JEZICEK = 40;
export const BARVE_JEZICKOV = ["#E53935", "#FB8C00", "#FDD835", "#43A047", "#1E88E5", "#8E24AA"];
export function cistJezicek(jz) {
  if (!jz || typeof jz !== "object" || Array.isArray(jz)) return null;
  const ime = typeof jz.ime === "string" ? jz.ime.replace(/\s+/g, " ").trim() : "";
  if (!ime || ime.length > MAX_JEZICEK || /[\u0000-\u001f\u007f]/.test(ime) || !(Number.isInteger(jz.b) && jz.b >= 0 && jz.b <= 5)) return null;
  return { ime, b: jz.b };
}
// Strani z jezički po vrsti: [{ i, ime, b }].
export const kazalo = (strani) => strani.map((s, i) => (cistJezicek(s.jz) ? { i, ...cistJezicek(s.jz) } : null)).filter(Boolean);

// Okence »Kazalo«: seznam strani z jezički (dotik skoči na stran) in jeziček tekoče strani (ime, barva, brez).
// brezRokopisa: iskanje po rokopisu je izklopljeno (profil pod 15 let brez vklopa starša), išče se le po zapisih Evklida.
// oznake: seznam označenih zapisov (funkcija 23, public/zvezek/oznake.js htmlSeznamaOznak), prazen niz brez oznak
export function htmlKazala(strani, tekoca, { esc, t, samoBranje = false, brezRokopisa = false, oznake = "" }) {
  const seznam = kazalo(strani);
  const jz = cistJezicek(strani[tekoca]?.jz);
  const barve = BARVE_JEZICKOV.map(
    (c, b) => `<label class="zv-jez-barva"><input type="radio" name="b" value="${b}"${(jz?.b ?? 4) === b ? " checked" : ""}><span style="background:${c}" aria-hidden="true"></span><span class="sr-only">${esc(t(`zv.tab.c${b}`))}</span></label>`,
  ).join("");
  // iskanje po zvezku (ideja 15, public/zvezek/iskanje.js): med vpisom zadetki zamenjajo kazalo
  return `<h2>${esc(t("zv.toc"))}</h2>
    <label class="zv-polje zv-iskanje"><span>${esc(t("zv.search"))}</span><input type="search" name="q" maxlength="80" placeholder="${esc(t("zv.search.ph"))}" autocomplete="off" enterkeyhint="search"></label>
    ${brezRokopisa ? `<p class="muted small zv-iskanje-opomba" data-zv-brez-rokopisa>${esc(t("zv.search.parentOff"))}</p>` : ""}
    <p class="sr-only" aria-live="polite" data-zv-stevilo></p>
    <div class="zv-iskanje-zadetki" hidden></div>
    <div class="zv-kazalo-telo">${
      seznam.length
        ? `<ol class="zv-kazalo">${seznam
            .map((j) => `<li><button type="button" class="zv-kazalo-vnos" data-zv-na-stran="${j.i}"${j.i === tekoca ? ' aria-current="page"' : ""}><span class="zv-jez-pika" style="background:${BARVE_JEZICKOV[j.b]}" aria-hidden="true"></span><span class="zv-kazalo-ime">${esc(j.ime)}</span><span class="zv-kazalo-st">${esc(t("zv.tab.page", { n: j.i + 1 }))}</span></button></li>`)
            .join("")}</ol>`
        : `<p class="muted">${esc(t("zv.toc.empty"))}</p>`
    }
    ${oznake ? `<section class="zv-oznake" aria-labelledby="zv-oznake-naslov"><h3 id="zv-oznake-naslov">${esc(t("zv.tag.list"))}</h3>${oznake}</section>` : ""}
    ${samoBranje ? "" : `<fieldset class="zv-jez-uredi"><legend>${esc(t("zv.tab.this", { n: tekoca + 1 }))}</legend>
      <label class="zv-polje"><span>${esc(t("zv.tab.name"))}</span><input name="ime" maxlength="${MAX_JEZICEK}" value="${esc(jz?.ime || "")}" placeholder="${esc(t("zv.tab.namePh"))}" autocomplete="off"></label>
      <div class="zv-jez-barve" role="radiogroup" aria-label="${esc(t("zv.tab.color"))}">${barve}</div>
    </fieldset>`}</div>`;
}
