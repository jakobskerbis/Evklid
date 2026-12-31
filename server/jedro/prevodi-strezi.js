// Prevedeni moduli za brskalnik: /pot.js?l=en (server/prevodi/moduli.js), skrčeni in stisnjeni enkrat na vsebino. Enako
// slike lekcij (.html) in podatki 3D (.json), ki imajo slovar; brez slovarja gre naprej navadna datoteka.
import fs from "node:fs";
import path from "node:path";
import zlib from "node:zlib";
import crypto from "node:crypto";
import { Worker } from "node:worker_threads";
import { pickEncoding } from "./compress.js";
import { KOREN, modulZaBrskalnik, nastaviGraf, podatkiZaBrskalnik, prevedenNaslov } from "../prevodi/moduli.js";
export { oznakaPrevodov } from "../prevodi/moduli.js";

const VRSTE = { ".js": "text/javascript; charset=utf-8", ".html": "text/html; charset=utf-8", ".json": "application/json; charset=utf-8" };
const NAJVEC = 8 * 1024 * 1024; // stisnjena vsebina v pomnilniku; izpuščeno se pripravi znova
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
  return async (req, res, next) => {
    if (req.query.l !== "en" || (req.method !== "GET" && req.method !== "HEAD") || !VRSTE[path.extname(req.path)]) return next();
    if (version && v !== version()) {
      if (v !== null) nastaviGraf(null);
      v = version();
      pocisti();
    }
    const enc = process.env.EVKLID_COMPRESS === "0" ? null : pickEncoding(req.headers["accept-encoding"]);
    try {
      const rel = decodeURIComponent(req.path).slice(1);
      const k = `${enc}:${rel}`;
      let x = shramba.get(k);
      if (!x) {
        x = { p: pripravi(rel, enc), n: 0 };
        shramba.set(k, x);
        x.p.then(
          (m) => {
            if (!m) return shramba.delete(k);
            if (shramba.get(k) !== x) return;
            bajtov += x.n = m.body.length;
            for (const [kk, y] of shramba) {
              if (bajtov <= NAJVEC) break;
              if (y.n) shramba.delete(kk), (bajtov -= y.n);
            }
          },
          () => shramba.delete(k),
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
      console.error(`Prevod modula ${req.path}: ${e?.message || e}`);
      res.setHeader("Cache-Control", "no-store");
      return next();
    }
  };
}

const PRENOS = /(<link rel="modulepreload" href=")(\/[^"?]+\.js)(")/g;
/** Seznam vnaprejšnjih prenosov v strani za učenca z angleškim vmesnikom. */
export const vnaprejEn = (html) => html.replace(PRENOS, (_, a, u, b) => `${a}${prevedenNaslov(u)}${b}`);
// /lene-odvisnosti.js?l=en: »export default { modul: [naslovi] }« z naslovi prevedenih modulov.
const odvisnostiEn = (js) => js.replace(/"(\/[^"?]+\.js)"/g, (_, u) => JSON.stringify(prevedenNaslov(u)));

/** Ob zagonu strežnika: pripravi prevedene module v niti v ozadju, nato naloži angleške generatorje nalog (nato). */
export function ogrejPrevode(nato) {
  if (!fs.existsSync(path.join(KOREN, "server", "prevodi", "en", "koda"))) return Promise.resolve(false);
  return new Promise((ok) => {
    const nit = new Worker(new URL("../prevodi/ogrevanje.js", import.meta.url), { workerData: { generatorji: true, brskalnik: true }, resourceLimits: { maxOldGenerationSizeMb: 160 } });
    nit.unref();
    nit.once("message", (moduli) => {
      nastaviGraf(moduli);
      ok(true);
    });
    nit.once("error", (e) => {
      console.warn(`[evklid] prevodi kode: ${e?.message || e}`);
      ok(false);
    });
  }).then((r) => Promise.resolve(nato?.()).then(() => r));
}
