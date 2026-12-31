// Naše pole (content/exam-papers) v angleščini. content/prevodi/en/exam-papers/<id>.json = { besedila: { odtis slovenskega
// besedila: angleško } }; sestavi ga scripts/prevodi/pole.mjs. Zgradba, točke, pravilne izbire in slike ostanejo iz
// slovenske pole, zato je ocenjevanje v obeh jezikih isto. Če manjka eno samo besedilo, dobi učenec celo polo v
// slovenščini (nikoli mešane).
import crypto from "node:crypto";
import fs from "node:fs";
import { potPrevoda } from "../vsebina/prevod-prikaza.js";

const BREZ_BESEDILA = new Set(["id", "exam", "subject", "author", "format"]);
export const odtisBesedila = (s) => crypto.createHash("sha256").update(s).digest("hex").slice(0, 12);
const NAPIS = /(>|\saria-label=")([^<>"]*[^<>"\s][^<>"]*)(?=[<"])/g;

/** Kopija pole, v kateri vsako besedilo (tudi napis v sliki SVG) zamenja fn(besedilo). */
export function zamenjajBesedila(v, fn, kljuc = "") {
  if (typeof v === "string") {
    if (BREZ_BESEDILA.has(kljuc) || !v.trim()) return v;
    if (/^\s*<svg[\s>]/.test(v)) return v.replace(NAPIS, (_, pred, t) => pred + fn(t, true));
    return fn(v, false);
  }
  if (Array.isArray(v)) return v.map((x) => zamenjajBesedila(x, fn, kljuc));
  if (v && typeof v === "object") return Object.fromEntries(Object.entries(v).map(([k, x]) => [k, zamenjajBesedila(x, fn, k)]));
  return v;
}

/** Angleška pola ali null (prevoda ni ali ni popoln). */
export function polaEn(id, pola) {
  const pot = potPrevoda("exam-papers", `${id}.json`, "en");
  if (!pot || !fs.existsSync(pot)) return null;
  const { besedila } = JSON.parse(fs.readFileSync(pot, "utf8"));
  let celo = true;
  const en = zamenjajBesedila(pola, (s) => besedila[odtisBesedila(s)] ?? ((celo = false), s));
  return celo ? { ...en, textLang: "en" } : null;
}
