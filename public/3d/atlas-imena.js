// Imena struktur in skupin atlasa (atlas-strukture.json, atlas-imena.json): slovensko ime s pridevnikom strani, v drugih
// jezikih anatomsko ime z oznako strani. Ločeno od atlas.js, ker jih potrebuje tudi iskanje v zbirki /3d (stran.js).
import { t } from "/i18n.js";

// Pridevnik strani se ujema s spolom in številom imena: leva stegnenica, levi zob, levo oko, leve rebra …
export function pridevnikStrani(stran, spol = "m", mn = false) {
  const l = stran === "l";
  if (mn) return spol === "z" ? (l ? "leve" : "desne") : spol === "s" ? (l ? "leva" : "desna") : l ? "levi" : "desni";
  return spol === "z" ? (l ? "leva" : "desna") : spol === "s" ? (l ? "levo" : "desno") : l ? "levi" : "desni";
}
// Prva črka imena ostane velika, če je ime lastno (Ahilova tetiva, Evstahijeva cev).
const lastno = (beseda) => /^[A-ZČŠŽ][a-zčšž]+(ov|ova|ovo|ev|eva|evo|in|ina|ino|ski|ska|sko)$/.test(beseda);
const zMalo = (s) => (lastno(s.split(/\s/)[0]) || /^[A-ZČŠŽ]{2}/.test(s) ? s : s.charAt(0).toLowerCase() + s.slice(1));
const zVeliko = (s) => s.charAt(0).toUpperCase() + s.slice(1);
export function imeStrukture(row, im, jezik = "sl") {
  if (jezik === "sl" && im?.sl) {
    if (row.stran !== "l" && row.stran !== "r") return zVeliko(im.sl);
    return zVeliko(`${pridevnikStrani(row.stran, im.spol, !!im.mn)} ${zMalo(im.sl)}`);
  }
  const base = row.ime || row.id;
  return row.stran === "l" || row.stran === "r" ? `${base} (${t(row.stran === "l" ? "a3.left" : "a3.right")})` : base;
}

// Skupine v poti imajo lahko stran (».l«, ».r«): ime brez nje, pridevnik strani kot pri strukturah.
export function imeSkupine(g, imena, jezik = "sl") {
  const st = /\.(l|r)$/.exec(g);
  const base = st ? g.slice(0, -2) : g;
  return imeStrukture({ ime: base, stran: st?.[1] || "" }, imena[base], jezik);
}
