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
