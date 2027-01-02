// Angleški podatki strežnika se naložijo šele, ko pride prvi angleški učenec: drugi primerek generatorjev nalog vzame
// ~20 MB kopice in ~30 MB pomnilnika procesa, ki ga slovenski učenci ne potrebujejo (strežnik ima 512 MB).
//
// Potek: nekaj sekund po zagonu ločen proces (ogrevanje.js) pripravi prevedeno kodo na disku in se konča; pomnilnik vrne v
// celoti (nit v istem procesu bi ga pustila ~30 MB). Prva zahteva angleškega učenca v ozadju naloži generatorje z diska
// (~0,5 s); zahteva, ki lahko sestavi nalogo, počaka nanje. Zato je že prva naloga angleška, brez nadomestne slovenske, in
// izid je v testih vedno enak (tam procesa ni, koda se pripravi sproti).
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { fork } from "node:child_process";
import { fileURLToPath } from "node:url";
import { contentLanguage } from "../../public/i18n/languages.js";
import { angleskeNalozene, naloziAngleske } from "./naloga-en.js";
import { KOREN } from "../prevodi/moduli.js";
import { jezikZahteve } from "../prevodi/sporocila.js";

const NAJVEC_CAKANJA = 15000; // obtičal proces ne sme zadržati zahtev: koda se potem pripravi sproti
const cas = (ms) => new Promise((ok) => setTimeout(ok, ms).unref());
let priprava = null; // obljuba: koda generatorjev je na disku (ali pa je proces končal in se pripravi sproti)
/** Pripravi prevedeno kodo na disku v ločenem procesu z nizko prednostjo (enkrat; server/index.js po zagonu). */
export function ogrejPrevode() {
  if (priprava || !fs.existsSync(path.join(KOREN, "server", "prevodi", "en", "koda"))) return priprava;
  return (priprava = new Promise((ok) => {
    const p = fork(fileURLToPath(new URL("../prevodi/ogrevanje.js", import.meta.url)), { execArgv: ["--max-old-space-size=160"], stdio: ["ignore", "ignore", "inherit", "ipc"] });
    p.unref();
    p.channel?.unref();
    try {
      os.setPriority(p.pid, 10);
    } catch {} // brez pravice teče z navadno prednostjo
    p.on("message", ok);
    p.on("error", (e) => (console.warn(`[evklid] prevodi kode: ${e?.message || e}`), ok()));
    p.on("exit", ok);
  }));
}
/** Naloži angleške generatorje (enkrat); če proces še pripravlja kodo, počaka nanj, da ta nit ni zasedena. */
export const naloziGeneratorje = () => Promise.race([Promise.resolve(priprava), cas(NAJVEC_CAKANJA)]).then(naloziAngleske);

const UCENEC = /^\/api\/students\/(\d+)\/./;
const RAZRED = /^\/api\/teacher\/classes\/\d+\/gradiva/; // delovni list za razred (?lang=en)
// Prve zahteve strani po prijavi: nalog ne sestavljajo, zato ne čakajo.
const BREZ_NALOG = /^\/api\/students\/\d+\/(?:path|conversations|modes)$/;
// Paket brez povezave, izdan v angleščini, se oceni v angleščini, tudi če ima učenec zdaj drug jezik (AUDIT-406).
const SINHRONIZACIJA = /^\/api\/students\/\d+\/offline-sync$/;
const angleskiPaket = (req, store, id) => SINHRONIZACIJA.test(req.path) && !!store.db.prepare("SELECT 1 FROM offline_issued WHERE student_id = ? AND lang = 'en-GB' LIMIT 1").get(id);
const angleskaZahteva = (req, store) => {
  if (RAZRED.test(req.path)) return contentLanguage(String(req.query.lang || "sl")) === "en";
  const id = UCENEC.exec(req.path)?.[1];
  const s = id ? store.getStudent(Number(id)) : null;
  // Naloge sledijo jeziku profila (progress.js taskLang), ustno spraševanje in gradiva tudi glavi ali ?lang=.
  return Boolean(s) && (contentLanguage(s.settings?.language || "sl") === "en" || jezikZahteve(req) === "en" || req.query.lang === "en" || angleskiPaket(req, store, s.id));
};
/** Vmesnik Express pred potmi: angleški generatorji so naloženi, preden jih pot potrebuje. */
export const angleskiGeneratorji = (store) => (req, res, next) => {
  if (angleskeNalozene() || !angleskaZahteva(req, store)) return next();
  const p = naloziGeneratorje();
  if (req.method === "GET" && BREZ_NALOG.test(req.path)) return next();
  p.then(() => next(), next);
};
