// Prevedeni moduli za brskalnik: /pot.js?l=en (server/prevodi/moduli.js), skrčeni in stisnjeni enkrat na vsebino. Enako
// slike lekcij (.html) in podatki 3D (.json), ki imajo slovar; brez slovarja gre naprej navadna datoteka.
import path from "node:path";
import zlib from "node:zlib";
import crypto from "node:crypto";
import { pickEncoding } from "./compress.js";
import { KOREN, modulZaBrskalnik, nastaviGraf, podatkiZaBrskalnik, prevedenNaslov } from "../prevodi/moduli.js";
export { oznakaPrevodov } from "../prevodi/moduli.js";

const VRSTE = { ".js": "text/javascript; charset=utf-8", ".html": "text/html; charset=utf-8", ".json": "application/json; charset=utf-8" };
const NAJVEC = 8 * 1024 * 1024; // stisnjena vsebina in ključi v pomnilniku; izpuščeno se pripravi znova
const NAJVEC_VNOSOV = 1500; // modulov v public/ je okrog 700, vsak v največ dveh zapisih (br, gzip)
const NAJDALJSA_POT = 200;
// Ena datoteka ima natanko en naslov: »/./app.js«, »//app.js« in »/x/../app.js« niso naši naslovi (vsak bi bil svoj vnos).
const navadnaPot = (p) => p.length <= NAJDALJSA_POT && !p.includes("//") && !p.includes("\\") && !p.includes("\0") && path.posix.normalize(p) === p;
const stisni = (raw, enc) =>
  new Promise((ok, ne) => {
    const konec = (e, b) => (e ? ne(e) : ok(b));
    if (enc === "br") zlib.brotliCompress(raw, { params: { [zlib.constants.BROTLI_PARAM_QUALITY]: 9, [zlib.constants.BROTLI_PARAM_SIZE_HINT]: raw.length } }, konec);
    else if (enc === "gzip") zlib.gzip(raw, { level: 9 }, konec);
    else ok(raw);
  });

/** version(): različica datotek aplikacije; skrci: skrciJs ali null (server/jedro/skrci.js); odvisnosti: seznam /lene-odvisnosti.js. */
export function prevedeniModuliPot({ version, skrci = null, odvisnosti = null }) {
  const shramba = new Map(); // "enc:pot" → { p, n }
  let v = null, bajtov = 0;
  const izpusti = (k) => {
    const x = shramba.get(k);
    if (x && shramba.delete(k)) bajtov -= x.n;
  };
  const pocisti = () => {
    shramba.clear();
    bajtov = 0;
  };
  const pripravi = async (rel, enc) => {
    const koda = !rel.endsWith(".js") ? podatkiZaBrskalnik(rel) : rel === "lene-odvisnosti.js" && odvisnosti ? odvisnostiEn(String((await odvisnosti()).raw)) : modulZaBrskalnik(rel);
    if (koda === null) return null;
    let raw = Buffer.from(koda);
    if (skrci && rel.endsWith(".js")) raw = (await skrci(raw, path.join(KOREN, "public", rel)).catch(() => null)) || raw;
    const body = raw.length < 1024 ? raw : await stisni(raw, enc);
    return { body, enc: body === raw ? null : enc, etag: `"${crypto.createHash("sha1").update(raw).digest("base64url").slice(0, 20)}${body === raw || !enc ? "" : `-${enc}`}"` };
  };
  const pot = async (req, res, next) => {
    if (req.query.l !== "en" || (req.method !== "GET" && req.method !== "HEAD") || !VRSTE[path.extname(req.path)]) return next();
    let naslov;
    try {
      naslov = decodeURIComponent(req.path);
    } catch {
      return next();
    }
    if (!navadnaPot(naslov)) return next();
    if (version && v !== version()) {
      if (v !== null) nastaviGraf(null);
      v = version();
      pocisti();
    }
    const enc = process.env.EVKLID_COMPRESS === "0" ? null : pickEncoding(req.headers["accept-encoding"]);
    try {
      const rel = naslov.slice(1);
      const k = `${enc}:${rel}`;
      let x = shramba.get(k);
      if (!x) {
        x = { p: pripravi(rel, enc), n: 2 * k.length };
        shramba.set(k, x);
        bajtov += x.n;
        if (shramba.size > NAJVEC_VNOSOV) izpusti(shramba.keys().next().value);
        const svoj = x;
        x.p.then(
          (m) => {
            if (shramba.get(k) !== svoj) return;
            if (!m) return izpusti(k);
            svoj.n += m.body.length;
            bajtov += m.body.length;
            for (const kk of shramba.keys()) {
              if (bajtov <= NAJVEC) break;
              izpusti(kk);
            }
          },
          () => shramba.get(k) === svoj && izpusti(k),
        );
      } else shramba.delete(k), shramba.set(k, x);
      const m = await x.p;
      if (!m) return next();
      res.setHeader("Content-Type", VRSTE[path.extname(req.path)]);
      res.setHeader("Cache-Control", "no-cache");
      res.setHeader("Vary", "Accept-Encoding");
      res.setHeader("ETag", m.etag);
      if (req.headers["if-none-match"] === m.etag) return res.status(304).end();
      if (m.enc) res.setHeader("Content-Encoding", m.enc);
      res.setHeader("Content-Length", m.body.length);
      return req.method === "HEAD" ? res.end() : res.end(m.body);
    } catch (e) {
      // Modul, ki ga ni mogoče prevesti: slovenski (stran dela, besedilo ostane slovensko).
      console.error(`Prevod modula ${req.path}: ${e?.message || e}`.replace(/\n|\r/g, "")); // en zapis = ena vrstica dnevnika
      res.setHeader("Cache-Control", "no-store");
      return next();
    }
  };
  pot.stanje = () => ({ vnosov: shramba.size, bajtov });
  return pot;
}

const PRENOS = /(<link rel="modulepreload" href=")(\/[^"?]+\.js)(")/g;
/** Seznam vnaprejšnjih prenosov v strani za učenca z angleškim vmesnikom. */
export const vnaprejEn = (html) => html.replace(PRENOS, (_, a, u, b) => `${a}${prevedenNaslov(u)}${b}`);
// /lene-odvisnosti.js?l=en: »export default { modul: [naslovi] }« z naslovi prevedenih modulov.
const odvisnostiEn = (js) => js.replace(/"(\/[^"?]+\.js)"/g, (_, u) => JSON.stringify(prevedenNaslov(u)));
