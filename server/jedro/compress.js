// Stiskanje odgovorov (brotli ali gzip) brez dodatnih knjižnic: za počasne in drage
// mobilne povezave. Statične datoteke stisnemo enkrat in jih hranimo v pomnilniku,
// JSON odgovore API stisnemo sproti. Pretočni odgovori (SSE klepet) ostanejo nestisnjeni.
// Statične datoteke stiskamo v ozadju (zlib v niti, ne v glavni zanki), da prvi obiski po
// posodobitvi ne ustavijo strežnika; warm() jih po zagonu pripravi vnaprej (j, 2026-11-04:
// »zakaj spletna stran deluje zelo počasi«).
import fs from "node:fs";
import path from "node:path";
import zlib from "node:zlib";
import crypto from "node:crypto";

const TYPES = {
  ".js": "text/javascript; charset=utf-8",
  ".mjs": "text/javascript; charset=utf-8",
  ".css": "text/css; charset=utf-8",
  ".html": "text/html; charset=utf-8",
  ".json": "application/json; charset=utf-8",
  ".svg": "image/svg+xml",
  ".md": "text/markdown; charset=utf-8",
  ".txt": "text/plain; charset=utf-8",
  ".webmanifest": "application/manifest+json",
};
const MIN_SIZE = 1024;

// Izbere kodiranje iz glave Accept-Encoding (brotli ima prednost). »q=0« pomeni »ne« (RFC 9110 §12.5.3).
export function pickEncoding(header = "") {
  const ok = new Set();
  for (const part of String(header).toLowerCase().split(",")) {
    const [name, ...params] = part.split(";").map((x) => x.trim());
    const q = params.find((x) => x.startsWith("q="));
    if (name && !(q && Number(q.slice(2)) === 0)) ok.add(name);
  }
  if (ok.has("br")) return "br";
  if (ok.has("gzip")) return "gzip";
  return null;
}

const encode = (buf, enc) =>
  new Promise((resolve, reject) => {
    const done = (err, out) => (err ? reject(err) : resolve(out));
    if (enc === "br") zlib.brotliCompress(buf, { params: { [zlib.constants.BROTLI_PARAM_QUALITY]: 9, [zlib.constants.BROTLI_PARAM_SIZE_HINT]: buf.length } }, done);
    else zlib.gzip(buf, { level: 9 }, done);
  });

// Stisnjene statične datoteke iz mape `root` (in podmap, npr. vendor), predpomnjene po času spremembe.
// mounts: [[url predpona, mapa], ...]. Vrne vmesnik (middleware) z metodo warm(urls) za pripravo vnaprej.
// Meja predpomnilnika: EVKLID_STATIC_MB (privzeto 16 MB). Brez meje je zrasel na vse stisnjene datoteke iz public in
// vendor (~37 MB surovo, br in gzip posebej), strežnik ima na Renderju 512 MB. Najdlje neuporabljene gredo prve;
// izpuščena datoteka se ob naslednjem zahtevku spet stisne (zlib v ozadju), nikoli ne odpove.
const defaultStaticMax = () => (Number(process.env.EVKLID_STATIC_MB) > 0 ? Number(process.env.EVKLID_STATIC_MB) : 16) * 1024 * 1024;

// skrci(buf, datoteka): neobvezno, pred stiskanjem vrne skrčeno vsebino ali null (server/jedro/skrci.js); samo predpona »/«.
// Knjižnice (/vendor/) se ne spreminjajo: teden v predpomnilniku brskalnika. Izjema three (3D): njen naslov je brez
// različice, three.module.js pa uvozi ./three.core.js, zato bi stara kopija enega ob novi drugega (po posodobitvi three)
// dala »Indirectly exported binding name … is not found« (iPad 27. 11. 2026). Tam brskalnik vsakič preveri (ETag, 304);
// odprtje 3D je vseeno hitro, ker datoteke da service worker (public/sw.js cacheFirst).
export const vendorCache = (prefix) => (prefix.startsWith("/vendor/three/") ? "no-cache" : prefix.startsWith("/vendor") ? "public, max-age=604800" : "no-cache");

export function compressedStatic(mounts, { maxBytes = defaultStaticMax(), skrci = null } = {}) {
  const cache = new Map(); // "enc:datoteka" -> { mtime, body, etag } (vrstni red = nazadnje uporabljen na koncu)
  const pending = new Map(); // "enc:datoteka" -> Promise (ista datoteka se stiska samo enkrat naenkrat)
  let bytes = 0;
  const remember = (key, entry) => {
    const old = cache.get(key);
    if (old) {
      cache.delete(key);
      bytes -= old.body.length;
    }
    if (entry.body.length > maxBytes) return; // prevelika za predpomnilnik: pošljemo jo, ne hranimo
    cache.set(key, entry);
    bytes += entry.body.length;
    for (const [k, e] of cache) {
      if (bytes <= maxBytes) break;
      cache.delete(k);
      bytes -= e.body.length;
    }
  };

  // URL → { file, st, prefix } ali null (ni naša datoteka); "skip" = prepusti express.static.
  const locate = (url) => {
    if (url.endsWith("/")) url += "index.html";
    if (!TYPES[path.extname(url).toLowerCase()]) return null;
    for (const [prefix, dir] of mounts) {
      if (!url.startsWith(prefix)) continue;
      const file = path.join(dir, url.slice(prefix.length));
      if (!file.startsWith(dir + path.sep) && file !== dir) return "skip"; // ../ ven iz mape
      let st;
      try {
        st = fs.statSync(file);
      } catch {
        continue;
      }
      if (!st.isFile() || st.size < MIN_SIZE) return "skip";
      return { file, st, prefix };
    }
    return null;
  };

  const compressed = (file, st, enc, prefix = "/") => {
    const key = `${enc}:${file}`;
    const hit = cache.get(key);
    if (hit && hit.mtime === st.mtimeMs) {
      cache.delete(key); // LRU: na konec
      cache.set(key, hit);
      return hit;
    }
    const running = pending.get(key);
    if (running && running.mtime === st.mtimeMs) return running.promise;
    const raw = fs.readFileSync(file);
    const krci = skrci && prefix === "/";
    // Skrčena vsebina je odvisna tudi od načina krčenja (skrci.oznaka, različica esbuild): ta je v zgoščeni vrednosti.
    const etag = `"${crypto.createHash("sha1").update(raw).update(krci ? String(skrci.oznaka || "") : "").digest("base64url").slice(0, 20)}-${enc}${krci ? "-s" : ""}"`;
    const promise = (krci ? skrci(raw, file).then((b) => b || raw, () => raw) : Promise.resolve(raw))
      .then((buf) => encode(buf, enc))
      .then((body) => {
        const entry = { mtime: st.mtimeMs, body, etag };
        remember(key, entry);
        return entry;
      })
      .finally(() => {
        if (pending.get(key)?.promise === promise) pending.delete(key);
      });
    pending.set(key, { mtime: st.mtimeMs, promise });
    return promise;
  };

  const middleware = async (req, res, next) => {
    if (req.method !== "GET" && req.method !== "HEAD") return next();
    const enc = pickEncoding(req.headers["accept-encoding"]);
    if (!enc) return next();
    let url;
    try {
      url = decodeURIComponent(req.path);
    } catch {
      return next();
    }
    const found = locate(url);
    if (!found || found === "skip") return next();
    let hit;
    try {
      hit = await compressed(found.file, found.st, enc, found.prefix);
    } catch {
      return next(); // stiskanje ni uspelo: datoteko pošlje express.static nestisnjeno
    }
    // Dopolni Vary poti (strani za aplikacijo iz trgovine: User-Agent, server/mobile/trgovina.js storeAppPages).
    if (typeof res.vary === "function") res.vary("Accept-Encoding");
    else res.setHeader("Vary", "Accept-Encoding");
    res.setHeader("ETag", hit.etag);
    res.setHeader("Cache-Control", vendorCache(found.prefix));
    if (req.headers["if-none-match"] === hit.etag) return res.status(304).end();
    res.setHeader("Content-Type", TYPES[path.extname(found.file).toLowerCase()]);
    res.setHeader("Content-Encoding", enc);
    res.setHeader("Content-Length", hit.body.length);
    return req.method === "HEAD" ? res.end() : res.end(hit.body);
  };

  // Po zagonu: datoteke, ki jih potrebuje prvo odprtje strani, stisnemo eno za drugo v ozadju
  // (brotli, ki ga uporabljajo vsi današnji brskalniki). Napake ne ustavijo ničesar.
  middleware.warm = async (urls, enc = "br") => {
    let n = 0;
    for (const url of urls) {
      const found = locate(url);
      if (!found || found === "skip") continue;
      try {
        await compressed(found.file, found.st, enc, found.prefix);
        n++;
      } catch {}
    }
    return n;
  };
  middleware.stats = () => ({ entries: cache.size, bytes, maxBytes }); // testi
  return middleware;
}

// JSON odgovori API: res.json stisne telo, če je dovolj veliko in ga odjemalec sprejme.
export function compressedJson() {
  return (req, res, next) => {
    const enc = pickEncoding(req.headers["accept-encoding"]);
    if (!enc) return next();
    const plain = res.json.bind(res);
    res.json = (obj) => {
      const body = Buffer.from(JSON.stringify(obj));
      if (body.length < MIN_SIZE || res.headersSent) return plain(obj);
      // Hitrejša raven za sprotno stiskanje.
      const out = enc === "br" ? zlib.brotliCompressSync(body, { params: { [zlib.constants.BROTLI_PARAM_QUALITY]: 5 } }) : zlib.gzipSync(body, { level: 6 });
      // Dopolni (ne zamenja) Vary, ki ga je nastavila pot (lekcija: x-app-kviz, server/app.js).
      if (typeof res.vary === "function") res.vary("Accept-Encoding");
      else res.setHeader("Vary", "Accept-Encoding");
      res.setHeader("Content-Type", "application/json; charset=utf-8");
      res.setHeader("Content-Encoding", enc);
      res.setHeader("Content-Length", out.length);
      return res.end(out);
    };
    next();
  };
}
