// Naše pole (content/exam-papers) v angleščini. content/prevodi/en/exam-papers/<id>.json = { besedila: { odtis slovenskega
// besedila: angleško } }; sestavi ga scripts/prevodi/pole.mjs. Zgradba, točke, pravilne izbire in slike ostanejo iz
// slovenske pole, zato je ocenjevanje v obeh jezikih isto. Če manjka eno samo besedilo, dobi učenec celo polo v
// slovenščini (nikoli mešane).
import crypto from "node:crypto";
import fs from "node:fs";
import { potPrevoda, prikazBesedila } from "../vsebina/prevod-prikaza.js";

const BREZ_BESEDILA = new Set(["id", "exam", "subject", "author", "format"]);
export const odtisBesedila = (s) => crypto.createHash("sha256").update(s).digest("hex").slice(0, 12);
const NAPIS = /(>|\saria-label=")([^<>"]*[^<>"\s][^<>"]*)(?=[<"])/g;

const OZNAKE = { Preizkus: "Check", Podatki: "Given", Iščemo: "Find", Odgovor: "Answer", Rešitev: "Solution" };

const SLIKA = /^\s*<svg[\s>]/;
// Angleški napisi so včasih za znak ali dva daljši: slika dobi na levi in desni 4 enote prostora, da se ne odrežejo.
const sirsa = (v) =>
  typeof v === "string"
    ? SLIKA.test(v)
      ? v.replace(/(\sviewBox=")(-?[\d.]+) (-?[\d.]+) ([\d.]+) /, (_, a, x, y, w) => `${a}${+x - 4} ${y} ${+w + 8} `)
      : v
    : Array.isArray(v)
      ? v.map(sirsa)
      : v && typeof v === "object"
        ? Object.fromEntries(Object.entries(v).map(([k, x]) => [k, sirsa(x)]))
        : v;

/** Kopija pole, v kateri vsako besedilo (tudi napis v sliki SVG) zamenja fn(besedilo). */
export function zamenjajBesedila(v, fn, kljuc = "") {
  if (typeof v === "string") {
    if (BREZ_BESEDILA.has(kljuc) || !v.trim()) return v;
    if (SLIKA.test(v)) return v.replace(NAPIS, (_, pred, t) => pred + fn(t, true));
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
  let besedila;
  try {
    ({ besedila } = JSON.parse(fs.readFileSync(pot, "utf8")));
  } catch {
    return null; // pokvarjena datoteka: slovenska pola
  }
  let celo = true;
  // Oznake skladnje (»**Podatki:**«, »Preizkus:«) ostanejo v prevodu slovenske kot pri lekcijah; prevede jih prikaz.
  const oznake = (s) => prikazBesedila(s, "en").replace(/(?<!\p{L})(Preizkus|Podatki|Iščemo|Odgovor|Rešitev)(?=:|\*\*:| \([^)]*\):)/gu, (_, o) => OZNAKE[o]);
  const en = zamenjajBesedila(pola, (s, slika) => {
    const v = besedila?.[odtisBesedila(s)];
    if (typeof v !== "string") celo = false;
    return typeof v !== "string" ? s : slika ? v : oznake(v);
  });
  return celo ? { ...sirsa(en), textLang: "en" } : null;
}
