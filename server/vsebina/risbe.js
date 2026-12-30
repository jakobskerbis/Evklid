// Risbe v lekcijah (j, 10. 11. 2026): blok »:::risba <vrsta> … :::« se na strežniku izriše v vrstični SVG.
// Izris je čista koda brez DOM v public/risbe-izris.js, ker isto kodo uporablja tudi brskalnik za grafe z
// drsniki (public/risbe-zive.js); tu jo strežnik samo izvozi naprej. Oblika in vrste: content/lessons/README.md, »Risbe«.
export * from "../../public/risbe-izris.js";

// Slike in interaktivne skice (»:::skica«, server/vsebina/skice.js) gredo povsod po isti poti kot risbe (aplikacija,
// tisk, inštruktor, iskanje, branje na glas), zato jih klicatelji tega modula dobijo brez svoje kode: spodnji izvozi
// imajo prednost pred istoimenskimi iz risbe-izris.js.
import * as risbe from "../../public/risbe-izris.js";
import { expandSketches, sketchErrors } from "./skice.js";

export const DRAW_RE = /^[ \t]*:::[ \t]*(?:risba|skica)(?:[ \t]+([^\n]*?))?[ \t]*\n([\s\S]*?)\n[ \t]*:::[ \t]*$/gm;
export const expandDrawings = (md, mode = "html", jezik = "sl") => risbe.expandDrawings(expandSketches(md, mode, jezik), mode, jezik);
export const drawingErrors = (md) => [...risbe.drawingErrors(md), ...sketchErrors(md)];
