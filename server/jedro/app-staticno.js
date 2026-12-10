// Statične datoteke in vstopna stran (del createApp v server/app.js): service worker, kratke povezave, števci obiskov,
// vstopna stran, besedila zaslonov, lene odvisnosti, stisnjene datoteke in knjižnice pod /vendor.
import express from "express";
import fs from "node:fs";
import path from "node:path";
import crypto from "node:crypto";
import zlib from "node:zlib";
import { fileURLToPath } from "node:url";
import { isMockMode } from "../instruktor/claude.js";
import { visitCounter } from "../pilot/pilot.js";
import { sourceVisitCounter } from "../pilot/rast.js";
import { mountSolePage } from "../accounts/sole.js";
import { mountShortLinks } from "./ni-strani.js";
import { mountInvitePage } from "../accounts/vabila.js";
import { mountVidnost } from "./vidnost.js";
import { compressedStatic, compressedJson, pickEncoding } from "./compress.js";
import { skrciJs, skrciVklopljeno, skrciOznaka } from "./skrci.js";
import { slZasloni } from "./i18n-jedro.js";
import { startupFiles, moduleDeps, zaBrskalnik } from "./startup-files.js";
import { sestaviApp, preveriSestavo, sestavaVklopljena, SESTAVA_VSTOP } from "./sestava-app.js";
import { vendorVersion, liveStaticVersion } from "./razlicica.js";
import { entryPage } from "./vstopna-stran.js";
import { landingPage } from "./pristajalna-takoj.js";
import { zacetniPodatki, zacetniPodatkiKlic } from "./zacetni-podatki.js";
import { potTakoj } from "./pot-takoj.js";
import { BRAND } from "../brand.js";
import { storeAppPages } from "../mobile/trgovina.js";
import { mount3d } from "../orodja/tri-d.js";
import { pogojiStran } from "../accounts/pogoji-stran.js";
import { CSP } from "./app-varnost.js";

// server/ (kot here v server/app.js): poti do node_modules, public in practice ostanejo enake.
const here = path.join(path.dirname(fileURLToPath(import.meta.url)), "..");

// Moduli drugih zaslonov, ki jih app.js naloži po prvem izrisu (public/app.js lenModul): stisnemo jih ob zagonu kot igre.
// Tudi knjižnice za izris formul (public/rich.js naloziKnjiznice) in moduli Učbenika, oznak formul, preverjanja, cel slovar (i18n.js) in tipkovnica.
const ZASLONI_POZNEJE = ["vendor/katex/katex.min.js", "vendor/marked/lib/marked.umd.js", "vendor/dompurify/purify.min.js", "formula-info.js", "sirina.js", "ucenje/textbook.js", "vaja/vadnica.js", "kalkulator-zaslon.js", "napredek/schedule.js", "racun/racun.js", "vaja/flashcards.js", "klepet/odpri.js", "ucenje/laboratorij.js", "koticek/corner.js", "pilot/pilot-naloge.js", "klepet/chat-settings.js", "pilot/prijave.js", "i18n-zasloni.js", "scan/scan.js", "skupnost/zbirke-view.js", "skupnost/leagues.js", "pole/our-paper.js", "practice/check.js", "graph/math.js", "i18n.js", "tipkovnica.js", "tipkovnica-data.js"];
// Leni moduli, ki jih odjemalec naloži z vsemi odvisnostmi hkrati (/lene-odvisnosti.js, public/kliki.js vzporedno;
// app.js lenModul ob prvem nalaganju): brez tega brskalnik odkriva uvoze raven za ravnijo.
const LENI_MODULI = ["graph/sci.js", "graph/calc.js", "graph/tools.js", "games/index.js", "ucenje/textbook.js", "scan/scan.js", "skupnost/zbirke-view.js", "skupnost/leagues.js", "vaja/vadnica.js", "kalkulator-zaslon.js", "napredek/schedule.js", "racun/racun.js", "vaja/flashcards.js", "ucenje/laboratorij.js", "koticek/corner.js", "priprava/priprava.js"];

// Pisave slogov (docs/oblikovanje.md): vsak paket @fontsource-variable/* iz package.json se streže pod /vendor/<ime>/
// (Čist = Instrument Sans, Igriv = Nunito, zgodovinski slogi po public/theme.js → ERAS).
const FONTS = Object.keys(JSON.parse(fs.readFileSync(new URL("../../package.json", import.meta.url), "utf8")).dependencies || {})
  .filter((m) => m.startsWith("@fontsource-variable/"))
  .map((m) => [m.split("/")[1], m.split("/")[1]]);

export const SLIKE_3D_CACHE = "public, max-age=86400, stale-while-revalidate=604800";

export function namestiStaticno(app, ctx) {
  const { store, accounts } = ctx;
  // testNotice določi app-poti-ucenci.js pozneje (vstopna stran ga kliče ob zahtevi), zato prek ctx.
  const testNotice = () => ctx.testNotice();
  // Knjižnice za izris strežemo lokalno (brez odvisnosti od CDN).
  const modules = path.join(here, "..", "node_modules");
  const publicDir = path.join(here, "..", "public");
  // Service worker z različico knjižnic v imenu predpomnilnika (glej server/jedro/razlicica.js).
  // in z različico datotek aplikacije (APP): kopije iste različice se odprejo takoj, brez omrežja.
  // Različica datotek se ponovno izračuna, ko se public/ spremeni (domači strežnik po posodobitvi, razvoj).
  // Skrčene datoteke JS (server/jedro/skrci.js) so del različice: vklop ali izklop brez nove gradnje da novo različico.
  const skrci = process.env.EVKLID_COMPRESS !== "0" && skrciVklopljeno();
  const sestava = sestavaVklopljena();
  // Vklop ali izklop sestave /app.js (EVKLID_SESTAVA) spremeni postreženo vsebino: nova različica kot pri krčenju.
  const filesVersion = liveStaticVersion(publicDir, undefined, `${skrci ? `skrci:${skrciOznaka}` : ""}${sestava ? "" : "|nesestavljeno"}`); // tudi v vstopni strani, glavi X-Evklid-App in /healthz/stanje
  const vendor = vendorVersion();
  let sw = { app: null, src: "" };
  const swSource = () => {
    const v = filesVersion();
    if (sw.app !== v) {
      const src = fs.readFileSync(path.join(publicDir, "sw.js"), "utf8").replace('"evklid-v1"', `"evklid-v1-${vendor}"`).replace('const APP = "";', `const APP = "${v}";`);
      sw = { app: v, src };
    }
    return sw.src;
  };
  app.get("/sw.js", (_req, res) => {
    res.set("Cache-Control", "no-cache");
    res.type("text/javascript").send(swSource());
  });
  // Vsak odgovor zunaj API pove različico datotek: service worker po njej ve, da je strežnik na novi različici
  // (tudi ob vstopu s poizvedbo, /kalkulator.html, /3d), in kopijo označi z različico, ki jo je res prejel.
  app.use((req, res, next) => {
    if (!req.path.startsWith("/api/")) res.setHeader("X-Evklid-App", filesVersion());
    next();
  });
  mountShortLinks(app); // /pogoji, /zasebnost, /starsi, /garancija → .html (pred števcem obiskov, server/jedro/ni-strani.js)
  app.get("/pogoji.html", pogojiStran(publicDir)); // osnutek ali objavljeni pogoji (EVKLID_POGOJI_OBJAVLJENI)
  // Merjenje v pilotu: števec ogledov strani za starše (pred statičnimi datotekami, glej pilot.js).
  app.use(visitCounter(store.db));
  app.use(sourceVisitCounter(store.db)); // obiski s povezav z oznako vira (server/pilot/rast.js)
  mountSolePage(app, store); // stran za šole /sole (cene iz server/accounts/schools.js, glej sole.js)
  mountInvitePage(app); // stran /vabilo (public/vabilo.html, server/accounts/vabila.js)
  app.use(storeAppPages(publicDir)); // Za starše in Garancija v aplikaciji iz trgovine brez cen in /prenesi (server/mobile/trgovina.js)
  mountVidnost(app, store); // robots.txt, sitemap.xml, llms.txt in stran /o-evklidu za iskalnike (server/jedro/vidnost.js)
  mount3d(app, { csp: CSP, modules }); // 3D atlas /3d, three pod /vendor/three (pred stisnjenimi datotekami: svoja CSP)
  // Vstopna stran z vnaprejšnjim nalaganjem modulov (server/jedro/vstopna-stran.js): prvo odprtje brez slapa uvozov,
  // in z različico datotek (service worker in app.js ne mešata stare in nove različice).
  // Obiskovalec brez seje dobi pristajalno stran že izrisano (server/jedro/pristajalna-takoj.js), ne šele po ~130 modulih.
  // EVKLID_PRISTAJALNA_TAKOJ=0 jo izklopi (primerjava hitrosti).
  const landing =
    accounts && process.env.EVKLID_PRISTAJALNA_TAKOJ !== "0"
      ? (req) => landingPage(req, { publicDir, name: BRAND.name, prices: accounts.pricesFor, mock: isMockMode(), testNotice: testNotice() })
      : null;
  // Prijavljen učenec dobi začetne podatke Učne poti v strani (server/jedro/zacetni-podatki.js), brez verige klicev API po
  // zagonu app.js. EVKLID_ZACETNI_PODATKI=0 jih izklopi (primerjava hitrosti).
  const seja = accounts && process.env.EVKLID_ZACETNI_PODATKI !== "0" ? zacetniPodatki(app) : null;
  // Isti podatki v enem klicu za stran iz service workerja (ponovni obisk, public/zacetek.js); brez njih 404 kot prej.
  if (seja) app.get("/api/zacetni-podatki", zacetniPodatkiKlic(app));
  // Učna pot v prvem odgovoru strani (server/jedro/pot-takoj.js); EVKLID_POT_STREZNIK=0: okostje kot prej (izklop, primerjava).
  const pot = seja && process.env.EVKLID_POT_STREZNIK !== "0" ? potTakoj({ publicDir }) : null;
  app.use(entryPage(publicDir, { version: filesVersion, preload: process.env.EVKLID_MODULEPRELOAD !== "0", landing, seja, pot })); // =0: brez seznama (primerjava)
  // Besedila zaslonov po prvem izrisu (public/i18n-zasloni.js, server/jedro/i18n-jedro.js slZasloni): modul, sestavljen iz kode
  // enkrat, stisnjen enkrat (brotli 11, ~45 KB surovo → ~15 KB). Kot datoteke aplikacije: no-cache + ETag.
  // Sestavljanje prebere vse datoteke JS v public/ (~75 ms zasedene niti): server/index.js ga sproži takoj po zagonu
  // (app.locals.pripraviZasloniSl), da ga ne čaka prva zahteva; tu le, če pride zahteva prej.
  let zasloniSl = null;
  // Stiskanje (~60 ms za br 11) v niti zlib, da ne zadrži drugih zahtev (npr. prvega sporočila).
  const stisni = (fn, raw, o) => new Promise((ok, ne) => fn(raw, o, (e, b) => (e ? ne(e) : ok(b))));
  const pripraviZasloniSl = () =>
    (zasloniSl ||= slZasloni(publicDir).then(async (txt) => {
      const raw = Buffer.from(txt);
      const [br, gzip] = await Promise.all([
        stisni(zlib.brotliCompress, raw, { params: { [zlib.constants.BROTLI_PARAM_QUALITY]: 11, [zlib.constants.BROTLI_PARAM_SIZE_HINT]: raw.length } }),
        stisni(zlib.gzip, raw, { level: 9 }),
      ]);
      return { raw, etag: `"${crypto.createHash("sha1").update(raw).digest("base64url").slice(0, 20)}`, br, gzip };
    }).catch((e) => {
      zasloniSl = null;
      throw e;
    }));
  app.locals.pripraviZasloniSl = pripraviZasloniSl;
  app.get("/i18n/zasloni-sl.js", async (req, res, next) => {
    try {
      const z = await pripraviZasloniSl();
      const enc = process.env.EVKLID_COMPRESS === "0" ? null : pickEncoding(req.headers["accept-encoding"]);
      const etag = `${z.etag}${enc ? `-${enc}` : ""}"`;
      res.setHeader("Content-Type", "text/javascript; charset=utf-8");
      res.setHeader("Cache-Control", "no-cache");
      res.setHeader("Vary", "Accept-Encoding");
      res.setHeader("ETag", etag);
      if (req.headers["if-none-match"] === etag) return res.status(304).end();
      const body = enc ? z[enc] : z.raw;
      if (enc) res.setHeader("Content-Encoding", enc);
      res.setHeader("Content-Length", body.length);
      return res.end(body);
    } catch (e) {
      return next(e);
    }
  });
  // Ikone vej drevesa 3D sveta in sličice modelov (slike, ki se spremenijo le z novim izrisom): brskalnik jih dan
  // vzame iz svojega predpomnilnika brez vprašanja strežniku, nato še teden prikaže staro in v ozadju preveri novo.
  // Prej max-age=0: po vsaki objavi (service worker zavrže kopije stare različice) je vsaka ikona čakala na
  // strežnik, zato so bile ikone vidne šele po sekundi ali dveh (j, 15. 11. 2026: »vse se ob kliku odpre takoj«).
  app.use(["/3d/ikone-drevo/", "/3d/slicice/"], (req, res, next) => {
    if (/\.webp$/i.test(req.path)) res.set("Cache-Control", SLIKE_3D_CACHE);
    next();
  });
  // Odvisnosti lenih modulov (kalkulator, igre …): brskalnik jih naloži vse hkrati, ne raven za ravnijo uvozov (na Slow 4G
  // ~0,6 s na raven; kalkulator in igre imata 4 ravni). Sestavi se takoj po zagonu (server/index.js, kot besedila
  // zaslonov; branje datotek ~70 ms zasedene niti, vsaka datoteka enkrat) in ob novi različici datotek; stisnjeno.
  let odvisnosti = null; // { v, p: Promise<{ raw, br, gzip, etag }> }
  const pripraviOdvisnosti = () => {
    const v = filesVersion();
    if (odvisnosti?.v === v) return odvisnosti.p;
    const beri = new Map();
    const raw = Buffer.from(`export default ${JSON.stringify(Object.fromEntries(LENI_MODULI.map((m) => [m, moduleDeps(publicDir, m, beri)])))};\n`);
    const p = Promise.all([
      stisni(zlib.brotliCompress, raw, { params: { [zlib.constants.BROTLI_PARAM_QUALITY]: 11, [zlib.constants.BROTLI_PARAM_SIZE_HINT]: raw.length } }),
      stisni(zlib.gzip, raw, { level: 9 }),
    ]).then(([br, gzip]) => ({ raw, br, gzip, etag: `"${crypto.createHash("sha1").update(raw).digest("base64url").slice(0, 20)}` }));
    p.catch(() => odvisnosti?.p === p && (odvisnosti = null));
    odvisnosti = { v, p };
    return p;
  };
  app.locals.pripraviOdvisnosti = pripraviOdvisnosti;
  app.get("/lene-odvisnosti.js", async (req, res, next) => {
    try {
      const z = await pripraviOdvisnosti();
      const enc = process.env.EVKLID_COMPRESS === "0" ? null : pickEncoding(req.headers["accept-encoding"]);
      const etag = `${z.etag}${enc ? `-${enc}` : ""}"`;
      res.setHeader("Content-Type", "text/javascript; charset=utf-8");
      res.setHeader("Cache-Control", "no-cache");
      res.setHeader("Vary", "Accept-Encoding");
      res.setHeader("ETag", etag);
      if (req.headers["if-none-match"] === etag) return res.status(304).end();
      const body = enc ? z[enc] : z.raw;
      if (enc) res.setHeader("Content-Encoding", enc);
      res.setHeader("Content-Length", body.length);
      return res.end(body);
    } catch (e) {
      return next(e);
    }
  });
  // Vstopni modul /app.js kot ena datoteka iz public/app.js in delov v public/aplikacija/ (server/jedro/sestava-app.js):
  // prvo odprtje brez 9 dodatnih zahtev. Sestavi se enkrat (in znova le, ko se kateri del spremeni: razvoj, domači
  // strežnik po posodobitvi), skrči in stisne kot druge datoteke aplikacije (no-cache + ETag). server/index.js jo pripravi
  // takoj po zagonu. Če sestava ne uspe, gre /app.js nesestavljen (express.static) kot prej, z enim opozorilom v dnevniku.
  const compress = process.env.EVKLID_COMPRESS !== "0";
  let sestavljen = null; // { kljuc, datoteke, p: Promise<{ raw, etag, s, enc: { br?, gzip? } } | null> }
  let opozorjenoSestava = false;
  const kljucDatotek = (datoteke) => datoteke.map((f) => { try { return `${f}|${fs.statSync(f).mtimeMs}`; } catch { return `${f}|-`; } }).join("\n");
  const pripraviSestavo = () => {
    if (sestavljen && kljucDatotek(sestavljen.datoteke) === sestavljen.kljuc) return sestavljen.p;
    let s;
    try {
      s = sestaviApp(publicDir);
    } catch (e) {
      s = { napaka: e, datoteke: [path.join(publicDir, SESTAVA_VSTOP), ...(sestavljen?.datoteke || [])] };
    }
    const kljuc = kljucDatotek(s.datoteke);
    // Preverjanje in krčenje hkrati (oboje esbuild, ~60 + ~25 ms); postreže se šele preverjena sestava.
    const izvor = s.napaka ? null : Buffer.from(s.koda);
    const p = (s.napaka ? Promise.reject(s.napaka) : Promise.all([preveriSestavo(publicDir, s), skrci ? skrciJs(izvor, path.join(publicDir, SESTAVA_VSTOP)).catch(() => null) : null]))
      .then(([, skrcen]) => {
        const raw = skrcen || izvor;
        // Oznaka -s kot pri drugih skrčenih datotekah (server/jedro/compress.js).
        return { raw, etag: `"${crypto.createHash("sha1").update(raw).digest("base64url").slice(0, 20)}`, s: skrcen ? "-s" : "", enc: {} };
      })
      .catch((e) => {
        if (!opozorjenoSestava) console.warn(`[evklid] /app.js gre nesestavljen (deli posebej): ${e?.message || e}`);
        opozorjenoSestava = true;
        return null;
      });
    sestavljen = { kljuc, datoteke: s.datoteke, p };
    return p;
  };
  // Stisnjeno ob prvi zahtevi s tem kodiranjem (brotli 11 kot besedila zaslonov: enkrat na sestavo, v niti zlib).
  const stisnjen = (z, enc) =>
    (z.enc[enc] ||=
      enc === "br"
        ? stisni(zlib.brotliCompress, z.raw, { params: { [zlib.constants.BROTLI_PARAM_QUALITY]: 11, [zlib.constants.BROTLI_PARAM_SIZE_HINT]: z.raw.length } })
        : stisni(zlib.gzip, z.raw, { level: 9 }));
  if (sestava) {
    app.locals.pripraviSestavo = () => pripraviSestavo().then((z) => z && compress && stisnjen(z, "br"));
    app.get(`/${SESTAVA_VSTOP}`, async (req, res, next) => {
      try {
        const z = await pripraviSestavo();
        if (!z) return next();
        const enc = compress ? pickEncoding(req.headers["accept-encoding"]) : null;
        const etag = `${z.etag}${enc ? `-${enc}` : ""}${z.s}"`;
        res.setHeader("Content-Type", "text/javascript; charset=utf-8");
        res.setHeader("Cache-Control", "no-cache");
        res.setHeader("Vary", "Accept-Encoding");
        res.setHeader("ETag", etag);
        if (req.headers["if-none-match"] === etag) return res.status(304).end();
        const body = enc ? await stisnjen(z, enc) : z.raw;
        if (enc) res.setHeader("Content-Encoding", enc);
        res.setHeader("Content-Length", body.length);
        return res.end(body);
      } catch (e) {
        return next(e);
      }
    });
  }
  // Lahki način: stisnjene datoteke in JSON (brotli/gzip) za počasne in drage mobilne povezave.
  if (process.env.EVKLID_COMPRESS !== "0") {
    const statics = compressedStatic([
      ["/vendor/katex/", path.join(modules, "katex", "dist")],
      ["/vendor/pdfjs/", path.join(modules, "pdfjs-dist")],
      ["/vendor/marked/", path.join(modules, "marked")],
      ["/vendor/dompurify/", path.join(modules, "dompurify", "dist")],
      ["/vendor/three/build/", path.join(modules, "three", "build")],
      ...FONTS.map(([dir, pkg]) => [`/vendor/${dir}/`, path.join(modules, "@fontsource-variable", pkg)]),
      // Iz server/practice samo check.js (kot spodaj brez stiskanja), ne cela mapa s kodo strežnika (točka 1.7).
      ["/practice/check.js", path.join(here, "practice", "check.js")],
      ["/", publicDir],
    ], { skrci: skrci ? skrciJs : null });
    app.use(statics);
    // server/index.js po zagonu vnaprej stisne datoteke prvega odprtja strani (prvi obiski po posodobitvi hitri).
    // Paketi nalog iger (games/subjects/*.js) se v brskalniku naložijo z import() po predmetih, zato jih naštejemo posebej.
    const gamePacks = () => fs.readdirSync(path.join(publicDir, "games", "subjects")).filter((f) => f.endsWith(".js")).map((f) => `games/subjects/${f}`);
    // Sestavljen /app.js pripravi pripraviSestavo (zgoraj), zato ga tu ne stiskamo še nesestavljenega.
    app.locals.warmStatic = () => statics.warm(zaBrskalnik(publicDir, startupFiles(publicDir, "index.html", ["games/index.js", ...ZASLONI_POZNEJE, ...gamePacks()])).filter((u) => !(sestava && u === `/${SESTAVA_VSTOP}`)));
    app.use("/api", compressedJson());
  }
  app.use(express.static(publicDir));
  // Preverjanje odgovorov tudi v brskalniku (vaje brez povezave); datoteka nima odvisnosti.
  app.get("/practice/check.js", (_req, res) => res.type("text/javascript").sendFile(path.join(here, "practice", "check.js")));
  app.use("/vendor/katex", express.static(path.join(modules, "katex", "dist")));
  // pdf.js za prenešeno polo (public/pole/paper-viewer.js): izris v brskalniku, pole ne gredo na strežnik.
  app.use("/vendor/pdfjs", express.static(path.join(modules, "pdfjs-dist")));
  app.use("/vendor/marked", express.static(path.join(modules, "marked")));
  app.use("/vendor/dompurify", express.static(path.join(modules, "dompurify", "dist")));
  for (const [dir, pkg] of FONTS) app.use(`/vendor/${dir}`, express.static(path.join(modules, "@fontsource-variable", pkg)));
  app.use("/vendor/three/build", express.static(path.join(modules, "three", "build"))); // 3D (server/orodja/tri-d.js)
  return { filesVersion };
}
