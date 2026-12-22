// Skrčene datoteke JS (N-08c, j 26. 11. 2026, kartica »Vse tri«): pred stiskanjem (server/jedro/compress.js) odstranimo
// komentarje in presledke ter skrajšamo sintakso (esbuild transform: minifyWhitespace + minifySyntax). Imena funkcij
// in spremenljivk ostanejo (izgubi se le ime funkcijskega izraza, ki ga koda ne uporabi: const f = function g() {}), zato so sporočila o napakah iz brskalnika še berljiva. Prenos prvega odprtja je ~27 %
// manjši (brotli), vsebina modula se ne spremeni. Samo datoteke aplikacije iz public/ (ne vendor, ne sw.js, ki mu
// strežnik vstavi različico); licenčni komentarji ostanejo (legalComments: "inline").
// Slogi CSS (3. 12. 2026): samo komentarji in presledki (minifyWhitespace, brez minifySyntax, ki bi prepisal vrednosti).
// Datoteke v public/ ostanejo nespremenjene; brskalnik skrčeno razčleni v ista pravila in iste deklaracije kot izvirnik
// (test/jedro/skrci.test.js primerja CSSOM vseh datotek), prenos slogov je ~34 % manjši (brotli).
// V lastnosti po meri (--x) se zaporedje presledkov in prelomov vrstic skrči v en presledek in narekovaji v url()
// odpadejo: pomen je isti, a JS, ki tako vrednost bere, naj je ne primerja kot besedilo. Slog z napako v zapisu
// (esbuild jo popravi po svoje in opozori) gre nespremenjen, da napako kot doslej obravnava brskalnik sam.
// Vklop: na produkciji (jeProdukcija) in v dimnem testu (scripts/preveri-aplikacijo.cjs), izklop EVKLID_SKRCI=0.
// Neuspeh (napaka razčlenjevanja) ne ustavi ničesar: datoteka gre nespremenjena.
import fs from "node:fs";
import { createRequire } from "node:module";
import { jeProdukcija } from "../varnost/crypto-polje.js";

export const skrciVklopljeno = (env = process.env) => env.EVKLID_SKRCI === "1" || (env.EVKLID_SKRCI !== "0" && jeProdukcija(env));

let esbuild = null;
let opozorjeno = false;
const opozorjeniSlogi = new Set();
const IZPUSTI = /(^|[\\/])sw\.js$/;

// Največ NAENKRAT krčenj hkrati. Prvo odprtje po objavi (prazen predpomnilnik) zahteva ~130 modulov naenkrat; brez
// meje jih esbuild (svoj proces, šteje v 512 MB na Renderju) krči vse hkrati in zraste na ~145 MB, ki jih Go ne vrne
// takoj; dve naenkrat ~21 MB, skupni čas skoraj enak (stiskanje brotli tako ali tako čaka v niti zlib).
const NAENKRAT = 2;
let tece = 0;
const caka = [];
const vzemi = () => (tece < NAENKRAT ? (tece++, Promise.resolve()) : new Promise((r) => caka.push(r)));
const vrni = () => {
  const naslednji = caka.shift();
  if (naslednji) naslednji(); // mesto preide neposredno na čakajočega (tece ostane enak)
  else tece--;
};
export const skrciVrsta = () => ({ tece, caka: caka.length }); // testi

// Oznaka načina krčenja (različica esbuild in kaj krčimo): del ETag (server/jedro/compress.js) in različice datotek
// (server/app.js), da nova različica esbuild, nov način ali vklop/izklop ne pusti brskalniku in service workerju starih
// skrčenih kopij (304).
export const skrciOznaka = (() => {
  try {
    return `esbuild-${JSON.parse(fs.readFileSync(createRequire(import.meta.url).resolve("esbuild/package.json"), "utf8")).version}+css`;
  } catch {
    return "esbuild-?+css";
  }
})();

const SKUPNO = { minifyWhitespace: true, legalComments: "inline", charset: "utf8" };
// Navadni skripti v slogu ES5 (zacetek.js v <head>, sole.js …) ostanejo ES5: brez »catch {}« (ES2019).
const ZA_JS = { ...SKUPNO, minifySyntax: true, supported: { "optional-catch-binding": false } };
const ZA_CSS = { ...SKUPNO, loader: "css" };

// Vrne skrčeno vsebino (Buffer) ali null, če datoteke ne krčimo. Ime je iz časa, ko je krčila samo JS; zdaj tudi CSS.
export async function skrciJs(buf, file) {
  const css = file.endsWith(".css");
  if ((!css && !file.endsWith(".js")) || IZPUSTI.test(file)) return null;
  await vzemi();
  try {
    esbuild ||= await import("esbuild");
    const { code, warnings } = await esbuild.transform(buf.toString("utf8"), { ...(css ? ZA_CSS : ZA_JS), sourcefile: file });
    if (css && warnings.length) {
      if (!opozorjeniSlogi.has(file)) console.warn(`[evklid] slog ${file} ni skrčen, gre nespremenjen (esbuild: ${warnings[0].text})`);
      opozorjeniSlogi.add(file);
      return null;
    }
    return Buffer.from(code);
  } catch (e) {
    // Datoteka gre nespremenjena (server/jedro/compress.js); enkrat v dnevnik, da izpad krčenja (manjka esbuild) ni tih.
    if (!opozorjeno) console.warn(`[evklid] krčenje ${css ? "CSS" : "JS"} ni uspelo (${file}), datoteke gredo nespremenjene: ${e?.message || e}`);
    opozorjeno = true;
    throw e;
  } finally {
    vrni();
  }
}
skrciJs.oznaka = skrciOznaka;
