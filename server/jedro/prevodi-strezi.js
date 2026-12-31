// Prevedeni moduli za brskalnik: /pot.js?l=en (server/prevodi/moduli.js), skrčeni in stisnjeni enkrat na vsebino.
import fs from "node:fs";
import path from "node:path";
import zlib from "node:zlib";
import crypto from "node:crypto";
import { Worker } from "node:worker_threads";
import { pickEncoding } from "./compress.js";
import { KOREN, modulZaBrskalnik, nastaviGraf, prevedenNaslov } from "../prevodi/moduli.js";
export { oznakaPrevodov } from "../prevodi/moduli.js";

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
    const koda = rel === "lene-odvisnosti.js" && odvisnosti ? odvisnostiEn(String((await odvisnosti()).raw)) : modulZaBrskalnik(rel);
    if (koda === null) return null;
    let raw = Buffer.from(koda);
    if (skrci) raw = (await skrci(raw, path.join(KOREN, "public", rel)).catch(() => null)) || raw;
    const body = raw.length < 1024 ? raw : await stisni(raw, enc);
    return { body, enc: body === raw ? null : enc, etag: `"${crypto.createHash("sha1").update(raw).digest("base64url").slice(0, 20)}${body === raw || !enc ? "" : `-${enc}`}"` };
  };
  const pot = async (req, res, next) => {
    if (req.query.l !== "en" || (req.method !== "GET" && req.method !== "HEAD") || !req.path.endsWith(".js")) return next();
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
      res.setHeader("Content-Type", "text/javascript; charset=utf-8");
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
  pot.stanje = () => ({ vnosov: shramba.size, bajtov });
  return pot;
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
