// Učbenik za tiskanje in PDF (del createApp v server/app.js): /ucbenik, /ucbenik-pdf in predgretje predpomnilnika tiska.
import express from "express";
import { listBooks } from "../vsebina/textbook.js";
import { printPage, printPageParts, printSignature, printSizeHint, streamParts } from "../vsebina/textbook-print.js";
import { createPdfStore, pdfDownloadName, printFallbackExists } from "../vsebina/ucbenik-pdf.js";
import { createPageCache } from "../jedro/tisk-predpomnilnik.js";
import { pickEncoding } from "../jedro/compress.js";

export function namestiTisk(app, ctx) {
  const { opts } = ctx;
  // Učbenik za tiskanje / PDF: brezplačno in brez prijave.
  // Javno, brez prijave: izris celotnega učbenika traja do ~0,8 s, zato predpomnjeno po različicah lekcij
  // (spremenjena lekcija takoj da nov izris) in poslano stisnjeno (server/jedro/tisk-predpomnilnik.js).
  // Velik cel učbenik (ocena > pol meje, printSizeHint), ki ga še ni v predpomnilniku, gre kos za kosom
  // (printPageParts): učbenik programa ima do 67 MB in je kot en niz proces dvignil na ~900 MB (strežnik ima
  // 512 MB). Med pošiljanjem ga zbira največ en tok na stran in le, če je ocena do 1,25 × meje (ocena preceni
  // za 14–20 %); večji se nikoli ne shrani. Hkrati teče največ EVKLID_TISK_TOKOV (privzeto 3) velikih tokov,
  // ostali dobijo 503 z Retry-After (pregled #519 A: mirujoče povezave so držale po 40 MB + medpomnilnik br).
  const printCache = createPageCache();
  const maxStreams = Number(process.env.EVKLID_TISK_TOKOV) > 0 ? Number(process.env.EVKLID_TISK_TOKOV) : 3;
  let streams = 0;
  const collecting = new Set(); // ključi, za katere en tok že zbira stran za predpomnilnik
  app.locals.tiskTokovi = () => ({ streams, collecting: [...collecting] }); // testi
  app.get("/ucbenik/:path{/:topic}", (req, res, next) => {
    const { path: key, topic = null } = req.params;
    // ?poglavje=<naslov sklopa>: »PDF poglavja« (samo en sklop poti, brez kazala). Pri lekciji in listu formul ga ni.
    const unit = !topic && typeof req.query.poglavje === "string" && req.query.poglavje && req.query.poglavje.length <= 200 ? req.query.poglavje : null;
    const cacheKey = `${key}/${topic || ""}${unit ? `?${unit}` : ""}`;
    const sig = printSignature(key, topic, unit);
    if (sig == null) return res.status(404).send("Ta del učbenika ne obstaja.");
    const hit = printCache.peek(cacheKey, sig);
    const hint = hit || topic || unit ? 0 : printSizeHint(key);
    if (hit || topic || unit || hint <= printCache.maxBytes / 2) {
      const page = hit || printCache.get(cacheKey, sig, () => printPage(key, topic, unit));
      if (!page) return res.status(404).send("Ta del učbenika ne obstaja.");
      return printCache.send(req, res, page).catch(next);
    }
    res.type("html");
    res.setHeader("Vary", "Accept-Encoding");
    // HEAD: glave brez izrisa (prej je HEAD izrisal cel učbenik in ga zavrgel).
    if (req.method === "HEAD") return res.end();
    if (streams >= maxStreams) {
      res.setHeader("Retry-After", "20");
      return res.status(503).send("Učbenik se ravno pripravlja za druge bralce. Poskusi čez pol minute.");
    }
    const parts = printPageParts(key, null);
    if (!parts) return res.status(404).send("Ta del učbenika ne obstaja.");
    const encoding = process.env.EVKLID_COMPRESS === "0" ? null : pickEncoding(req.headers["accept-encoding"]);
    const collect = hint <= printCache.maxBytes * 1.25 && !collecting.has(cacheKey) ? printCache.maxBytes : 0;
    if (collect) collecting.add(cacheKey);
    streams++;
    // Odjemalec, ki ne bere (ali bere prepočasi), ne drži toka v nedogled.
    res.setTimeout(Number(process.env.EVKLID_TISK_ROK_MS) || 60_000, () => res.destroy());
    streamParts(res, parts, { collect, encoding })
      .then((buf) => buf && printCache.put(cacheKey, sig, buf))
      .catch(next)
      .finally(() => {
        streams--;
        if (collect) collecting.delete(cacheKey);
      });
  });

  // Vnaprej izdelan PDF razreda, poglavja ali predmeta (server/vsebina/ucbenik-pdf.js): prava datoteka z diska, ki jo
  // telefon samo prenese (delni zahtevki Range, ETag iz zgoščene vrednosti vsebine). Če PDF-ja (še) ni ali ne
  // ustreza sedanjim lekcijam, preusmeri na tisk v brskalniku (/ucbenik/…#natisni). Enaka pravila dostopa kot
  // /ucbenik (besedilo lekcij je za vse; za skupnim geslom, kadar je vklopljeno).
  const pdfStore = opts.pdfStore || createPdfStore();
  app.locals.pdfStore = pdfStore;
  // Datoteko pošlje express.static (Range, If-Range, 304, HEAD); ETag spodaj je iz vsebine lekcij, ne iz časa datoteke.
  const pdfFiles = express.static(pdfStore.dir, { index: false, etag: false, cacheControl: false, dotfiles: "ignore", redirect: false });
  app.get("/ucbenik-pdf/:path", (req, res, next) => {
    const key = req.params.path;
    const unit = typeof req.query.poglavje === "string" && req.query.poglavje && req.query.poglavje.length <= 200 ? req.query.poglavje : null;
    const lang = typeof req.query.l === "string" && /^[A-Za-z-]{2,12}$/.test(req.query.l) ? req.query.l : "";
    const fallback = () => {
      if (!printFallbackExists(key, unit)) return res.status(404).send("Ta del učbenika ne obstaja.");
      const q = new URLSearchParams();
      if (unit) q.set("poglavje", unit);
      if (lang) q.set("l", lang);
      for (const h of ["Content-Type", "Content-Disposition", "ETag"]) res.removeHeader(h);
      res.set("Cache-Control", "no-store");
      res.redirect(302, `/ucbenik/${encodeURIComponent(key)}${q.size ? `?${q}` : ""}#natisni`);
    };
    const hit = pdfStore.find(key, unit);
    if (!hit) return fallback();
    const name = pdfDownloadName(key, unit) || hit.name;
    const ascii = name.normalize("NFD").replace(/[\u0300-\u036f]/g, "").replace(/[^\x20-\x7e]/g, "_").replace(/["\\]/g, "_");
    res.set({
      "Content-Type": "application/pdf",
      "Content-Disposition": `inline; filename="${ascii}"; filename*=UTF-8''${encodeURIComponent(name)}`,
      ETag: `"${hit.etag}"`,
      "Cache-Control": "no-cache", // vedno preveri ETag (304 brez prenosa); nova izdaja lekcij pride takoj
    });
    req.url = `/${hit.name}`; // ime iz kazala (samo črke, številke, pika, vezaj; server/vsebina/ucbenik-pdf.js FILE_RE)
    pdfFiles(req, res, (err) => (err ? next(err) : fallback())); // datoteka je med tem izginila: rezerva
  });

  // Po zagonu (server/index.js) v ozadju izriše strani razredov v predpomnilnik, da prvi bralec ne čaka na izris
  // (hladen izris razreda 0,3–2 s procesorja, na Renderju počasneje). Lekcijo za lekcijo s predahom med njimi
  // (glavna nit ostane prosta), le strani do 1/8 meje, skupaj do polovice meje predpomnilnika in brez velikih
  // programskih učbenikov (ti gredo kos za kosom). EVKLID_TISK_PREDGREJ=0 ga izklopi. Predpomnilnik je v pomnilniku
  // (podpis vsebuje različice lekcij, ki se ob zagonu štejejo na novo): disk bi prihranil le izris, ne 28 s izrisa v brskalniku.
  app.locals.tiskPredgrej = async () => {
    if (process.env.EVKLID_TISK_PREDGREJ === "0") return 0;
    let n = 0;
    for (const book of listBooks()) {
      for (const p of book.paths) {
        const cacheKey = `${p.key}/`;
        const sig = printSignature(p.key, null);
        if (sig == null || printSizeHint(p.key) > printCache.maxBytes / 8) continue;
        if (printCache.stats().bytes > printCache.maxBytes / 2) return n;
        if (printCache.peek(cacheKey, sig)) continue;
        const parts = printPageParts(p.key, null);
        if (!parts) continue;
        let html = "";
        for (const part of parts) {
          html += part;
          await new Promise((ok) => setTimeout(ok, Number(process.env.EVKLID_TISK_PREDAH_MS ?? 20))); // predah: zahtevki in klepet ne čakajo na izris
        }
        printCache.put(cacheKey, sig, Buffer.from(html));
        n++;
      }
    }
    return n;
  };
}
