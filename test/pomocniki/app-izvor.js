// Izvorna koda vstopnega modula public/app.js skupaj z njegovimi deli v public/aplikacija/ (app.js je razdeljen na
// module; koda, ki se izvede ob zagonu, je ostala v app.js, deklaracije so v aplikacija/*.js). Testi, ki v kodi
// aplikacije iščejo vzorec, ga tako najdejo ne glede na to, v katerem delu je.
import fs from "node:fs";

const PUB = new URL("../../public/", import.meta.url);
export const APP_DELI = [
  "app.js",
  ...fs
    .readdirSync(new URL("aplikacija/", PUB))
    .filter((f) => f.endsWith(".js"))
    .sort()
    .map((f) => `aplikacija/${f}`),
];
export const appIzvor = () => APP_DELI.map((f) => fs.readFileSync(new URL(f, PUB), "utf8")).join("\n");
// Del (app.js ali aplikacija/*.js), v katerem je oznaka: za vzorce, ki segajo čez več vrstic ([\s\S]…), in za izreze,
// ki naj ostanejo v istem modulu kot prej v enem app.js (ne čez mejo dveh delov).
export function appDel(oznaka) {
  const deli = APP_DELI.map((f) => fs.readFileSync(new URL(f, PUB), "utf8")).filter((s) => s.includes(oznaka));
  if (deli.length !== 1) throw new Error(`»${oznaka}« je v ${deli.length} delih aplikacije (pričakovan natanko en)`);
  return deli[0];
}
// Besedilo funkcije na vrhu modula od začetka (npr. "function backStep(") do njenega zaključnega »}« v svoji vrstici:
// enako kot prej izrez med to funkcijo in naslednjim stavkom v app.js.
export function appFunkcija(zacetek) {
  const src = appDel(zacetek);
  const i = src.indexOf(zacetek);
  return src.slice(i, src.indexOf("\n}\n", i) + 3);
}
