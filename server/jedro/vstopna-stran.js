// Vstopna stran (public/index.html) z vnaprejšnjim nalaganjem modulov (<link rel="modulepreload">).
// Brskalnik sicer odkrije uvoze app.js šele, ko prenese in prebere vsak modul (7 ravni uvozov: na
// počasni mobilni povezavi več sekund samega čakanja). S seznamom v glavi strani začne vse prenose
// takoj (naloga hitrost, j 6. 11. 2026). Seznam sestavi server/jedro/startup-files.js iz istih uvozov, zato
// ga ni treba vzdrževati na roke. Stran stisnemo enkrat in jo ponovno sestavimo, ko se index.html spremeni.
// Stran nosi različico datotek aplikacije (<meta name="evklid-app"> in glava X-Evklid-App, ista vrednost kot
// APP v public/sw.js): service worker po njej ve, da je objavljena nova različica, in ne postreže starih
// kopij modulov ob novi strani; app.js po njej ve, katero različico res izvaja (PR #481, pregled točka 1).
import fs from "node:fs";
import path from "node:path";
import zlib from "node:zlib";
import crypto from "node:crypto";
import { moduleDeps, startupFiles } from "./startup-files.js";
import { pickEncoding } from "./compress.js";
import { icon } from "../../public/icons.js";
import { translateStatic } from "./pristajalna-takoj.js";
import { slJedro } from "./i18n-jedro.js";
import { vnaprejEn } from "../prevodi/strezi.js";
import { contentLanguage } from "../../public/i18n/languages.js";

// Navadni (ne-modulski) <script src> v index.html: teh ne nalagamo kot modul.
const CLASSIC = /<script(?![^>]*type="module")[^>]*\ssrc="([^"?#]+)/g;

// Angleški vmesnik uvaža prevedene module (public/zagon.js, naslov …?l=en): tudi prenos vnaprej naj bo zanje.
const zaJezik = (html, jezik) => (jezik && contentLanguage(jezik) === "en" ? vnaprejEn(html) : html);

const META = "evklid-app";
// Vstopni moduli obrazca pred zagonom aplikacije (public/zagon.js uvozi account.js, ko zacetek.js nastavi obrazec).
export const OBRAZEC = ["zagon.js", "account.js"];

// Ikone lupine (<i data-icon="ime"></i>) pošljemo že izrisane (j 16. 11. 2026: »vedno ko odprem evklida se zaslon
// osveži in utripne«): prej jih je dopolnil šele app.js (hydrateIcons), zato so se glava, spodnja vrstica in pasici
// ob vsakem odprtju za pol sekunde ali več pokazale brez ikon, nato pa poskočile. Isti izris kot icons.js icon();
// data-zg: ob zgodovinskem slogu ostane skrita do ikon obdobja (style.css), kot prej. Neznano ime ostane <i>.
// icons.js se naloži ob zagonu strežnika: nove oblike ikon (scripts/slike/build-icons.js) veljajo po ponovnem zagonu.
const ICON = /<i data-icon="([a-z0-9-]+)"><\/i>/g;
export const withIcons = (html) =>
  html.replace(ICON, (m, name) => {
    const svg = icon(name);
    return svg.endsWith('aria-hidden="true"></svg>') ? m : svg.replace("<svg ", "<svg data-zg ");
  });

export function entryHtml(publicDir, { version = "", preload = true } = {}) {
  const file = path.join(publicDir, "index.html");
  const html = withIcons(fs.readFileSync(file, "utf8"));
  const classic = new Set([...html.matchAll(CLASSIC)].map((m) => "/" + m[1].replace(/^\.?\//, "")));
  const vsi = startupFiles(publicDir, "index.html").filter((u) => u.endsWith(".js") && !u.startsWith("/vendor/") && !classic.has(u));
  // Najprej moduli obrazca za prijavo in registracijo (zagon.js, account.js z odvisnostmi): na /#registracija ga zagon.js
  // izriše, ko so preneseni, ne šele za celo aplikacijo (public/zacetek.js obrazec). Ostali v istem vrstnem redu; vsi so
  // potrebni pred app.js, zato vrstni red drugih strani ne upočasni.
  const prvi = new Set(OBRAZEC.flatMap((m) => moduleDeps(publicDir, m)));
  const mods = [...vsi.filter((u) => prvi.has(u)), ...vsi.filter((u) => !prvi.has(u))];
  const head = [];
  if (version) head.push(`  <meta name="${META}" content="${version}">`);
  // fetchpriority="low": moduli ne tekmujejo s slogi in pisavami za prvi izris (počasen 4G, j 19. 11. 2026). Prej so vsi
  // hkrati jemali pasovno širino slogom, zato je bil prvi izris v Lighthouse (telefon, počasen 4G) šele po ~9 s.
  // Cel slovar (public/i18n.js, i18n/sl.js) zagon naloži z import(): brez jedra besedil (withSlJedro: drugi jeziki, nova
  // različica brez ponovnega zagona) ga počaka pred vsem, tudi pred obrazcem, zato takoj za moduli obrazca (pregled #932).
  const slovar = mods.filter((u) => prvi.has(u)).length;
  const vrsta = [...mods.slice(0, slovar), ...CEL_SLOVAR, ...mods.slice(slovar)];
  if (preload) for (const u of vrsta) head.push(`  <link rel="modulepreload" href="${u}" fetchpriority="low">`);
  return { html: head.length ? html.replace("</head>", `${head.join("\n")}\n</head>`) : html, modules: preload ? mods : [] };
}

const CEL_SLOVAR = ["/i18n.js", "/i18n/sl.js"];
// Stran prijavljenega učenca: jedro slovenskih besedil (server/jedro/i18n-jedro.js) namesto vnaprejšnjega prenosa celega
// slovarja, ki ga app.js naloži šele po prvem izrisu Učne poti (public/i18n-osnova.js).
export function withSlJedro(html, json) {
  if (!json) return html;
  for (const u of CEL_SLOVAR) html = html.replace(`  <link rel="modulepreload" href="${u}" fetchpriority="low">\n`, "");
  // Na koncu strani (pred zagon.js): ni potreben za prvi izris okostja, zato ga ne zadrži (prebere ga šele i18n-osnova.js).
  const zagon = html.lastIndexOf('<script type="module" src="zagon.js"');
  const at = zagon >= 0 ? zagon : html.lastIndexOf("</body>");
  if (at < 0) return html;
  return `${html.slice(0, at)}<script type="application/json" id="evklid-sl-jedro">${json}</script>\n  ${html.slice(at)}`;
}

// Zadnji slog, ki ga pristajalna stran potrebuje za prvi izris (pred njim pisave, style.css, ui.css).
const ZADNJI_SLOG = "account.css";
// Za account.css, a vseeno pred prvim izrisom: touch.css ima pravila za zgornjo vrstico na tablicah na dotik (761–1240 px,
// znak »Evklid«, višina vrstice); brez njega bi vrstica ob prihodu sloga poskočila (pregled 3, 19. 11. 2026).
const PRVI_IZRIS = ["touch.css"];
// Slogi pred account.css, ki jih pristajalna stran ne uporablja (brez formul): v <template> na svojem mestu kot slogi za
// druge zaslone (meritev 21. 11. 2026: manj prenosa in razčlenjevanja pred prvim izrisom na telefonu).
const PRISTAJALNA_POZNEJE = ["vendor/katex/katex.min.css"];
// Pisavi pristajalne strani (vendor/instrument-sans/index.css): latinica in razširjena latinica (č, š, ž).
const PISAVE = ["/vendor/instrument-sans/files/instrument-sans-latin-wght-normal.woff2", "/vendor/instrument-sans/files/instrument-sans-latin-ext-wght-normal.woff2"];

// Pristajalna stran, izrisana na strežniku (server/jedro/pristajalna-takoj.js landingPage): v <main id="view-auth"> ostane
// skrita (hidden), dokler public/zacetek.js pred prvim izrisom ne potrdi, da bi jo pokazal tudi app.js. <meta> pove jezik,
// prvo oznako jezika, smer pisave in pasici, ki ju app.js pokaže po /api/config (da se stran ob tem ne premakne).
const AUTH_MAIN = '<main id="view-auth" class="view narrow" hidden></main>';
export function withLanding(html, page) {
  if (!page || !html.includes(AUTH_MAIN) || !html.includes('<meta charset="utf-8">')) return html;
  const attr = (s) => String(s).replace(/[&<>"]/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" })[c]);
  const meta = `  <meta name="evklid-pristajalna" content="${attr(page.lang)}" data-oznaka="${attr(page.tag)}" data-smer="${page.rtl ? "rtl" : "ltr"}" data-tn="${attr(page.testNotice || "")}"${page.mock ? ' data-mock="1"' : ""}>`;
  // Moduli (modulepreload) gredo v <template>: zacetek.js jih začne prenašati šele po prvem izrisu pristajalne strani
  // (prej so si s slogi delili počasno povezavo), ali takoj, ko strani ne pokaže (nato je vse kot prej).
  const links = [];
  html = html.replace(/^ *<link rel="modulepreload"[^>]*>\n/gm, (l) => (links.push(l.trim()), ""));
  const tpl = links.length ? `\n  <template id="evklid-moduli">${links.join("")}</template>` : "";
  // Slogi za druge zaslone (vsi za account.css razen PRVI_IZRIS) gredo v <template data-evklid-slogi> na svojem mestu
  // (zaporedni v isti <template>, vrstni red ostane): zacetek.js vsakega zamenja z njegovimi povezavami po prvem izrisu
  // pristajalne strani (je ne spremenijo, test/jedro/pristajalna-takoj.test.js) ali takoj, ko je ne pokaže.
  let head = html.slice(0, html.indexOf("</head>"));
  const zadnji = `<link rel="stylesheet" href="${ZADNJI_SLOG}">`;
  let last = head.indexOf(zadnji);
  if (last > 0) {
    const prej = PRISTAJALNA_POZNEJE.reduce((h, f) => h.replace(`<link rel="stylesheet" href="${f}">`, (l) => `<template data-evklid-slogi>${l}</template>`), head.slice(0, last));
    html = prej + html.slice(last);
    head = prej + head.slice(last);
    last = prej.length;
    const from = last + zadnji.length;
    const rest = head
      .slice(from)
      .replace(/(?:\n? *<link rel="stylesheet" href="[^"]+">)+/g, (run) => {
        const out = [];
        let grp = [];
        const flush = () => grp.length && (out.push(`<template data-evklid-slogi>${grp.join("")}</template>`), (grp = []));
        for (const [l, href] of run.matchAll(/<link rel="stylesheet" href="([^"]+)">/g)) {
          if (PRVI_IZRIS.includes(href)) flush(), out.push(l);
          else grp.push(l);
        }
        flush();
        return out.join("\n  ");
      });
    html = html.slice(0, from) + "\n  " + rest.replace(/^\n\s*/, "") + html.slice(head.length);
  }
  // Pisava pristajalne strani takoj s slogi: brez preloma besedila ob zamenjavi pisave po prvem izrisu (pregled 3).
  const pisave = PISAVE.map((f) => `\n  <link rel="preload" href="${f}" as="font" type="font/woff2" crossorigin>`).join("");
  // Pred public/zacetek.js (navaden skript v <head>), ki ju prebere pred prvim izrisom.
  let out = html.replace('<meta charset="utf-8">', `<meta charset="utf-8">\n${meta}${tpl}${pisave}`).replace(AUTH_MAIN, `<main id="view-auth" class="view narrow" hidden data-vnaprej>${page.html}</main>`);
  // Pasici »Preizkusni način« in »Testna različica« v jeziku strani (sicer so v index.html slovenske do applyI18n).
  if (page.lang !== "sl" && page.t)
    for (const id of ["mock-banner", "test-notice"]) {
      const a = out.indexOf(`<div id="${id}"`);
      const b = a < 0 ? -1 : out.indexOf("\n  </div>", a);
      if (b > a) out = out.slice(0, a) + translateStatic(out.slice(a, b), page.t) + out.slice(b);
    }
  return out;
}

// Prijavljen učenec (server/jedro/zacetni-podatki.js): začetni podatki Učne poti v <head>, pred public/zacetek.js, ki jih prebere.
// json je že varen za <script> (varenJson). Stran je osebna: no-store, brez ETag, brez shranjenih različic.
export function withSession(html, json) {
  if (!json || !html.includes('<meta charset="utf-8">')) return html;
  // Zamenjava s funkcijo: »$'«, »$&«, »$$« v podatkih (ime, naslov pogovora, LaTeX) niso vzorci String.replace.
  return html.replace('<meta charset="utf-8">', () => `<meta charset="utf-8">\n  <script type="application/json" id="evklid-zacetni">${json}</script>`);
}

// Slogi zaslonov, ki jih Učna pot ne uporablja (preverjeno s posnetki: brez njih je Učna pot na telefonu in računalniku
// enaka). Na strani s podatki seje gredo v <template data-evklid-slogi> na svojem mestu (vrstni red ostane); zacetek.js
// jih vstavi, ko je prvi zaslon izrisan (Učna pot), ali takoj, ko je prvi zaslon drug. Prej so si s slogi Učne poti in
// moduli delili počasno povezavo pred prvim izrisom.
// kviz.css, competition.css in tipkovnica.css (tipkovnica se naloži po prvem izrisu, public/tipkovnica-lena.js): preverjeno
// s posnetki Učne poti brez njih (telefon 390×844 in računalnik 1280×800, enaki do piksla).
// leagues.css: njeno splošno pravilo za gumbe (button.secondary, button.ghost.small) je v style.css, ker velja tudi na
// Učni poti, ki jo strežnik pošlje že izrisano (server/jedro/pot-takoj.js; brez njega so gumbi sklopov pred zagonom 2 px širši).
export const SEJA_POZNEJE = ["vendor/nunito/index.css", "vendor/katex/katex.min.css", "textbook.css", "risbe.css", "leagues.css", "kviz.css", "competition.css", "scan.css", "games.css", "zbirke.css", "lab.css", "uci.css", "corner.css", "tipkovnica.css"];
export function withSessionStyles(html) {
  const end = html.indexOf("</head>");
  if (end < 0) return html;
  const head = html
    .slice(0, end)
    .replace(/(?:\n? *<link rel="stylesheet" href="[^"]+">)+/g, (run) => {
      const out = [];
      let grp = [];
      const flush = () => grp.length && (out.push(`\n  <template data-evklid-slogi>${grp.join("")}</template>`), (grp = []));
      for (const [l, href] of run.matchAll(/<link rel="stylesheet" href="([^"]+)">/g)) {
        if (SEJA_POZNEJE.includes(href)) grp.push(l);
        else flush(), out.push(`\n  ${l}`);
      }
      flush();
      return out.join("");
    });
  return head + html.slice(end);
}

// version: različica datotek aplikacije (server/jedro/razlicica.js staticVersion); preload=false: brez seznama
// modulov (EVKLID_MODULEPRELOAD=0, za primerjavo hitrosti), različica pa ostane.
// version: različica datotek (niz ali funkcija, ki jo vrne trenutno; server/jedro/razlicica.js liveStaticVersion).
// landing(req): podatki za pristajalno stran (server/jedro/pristajalna-takoj.js landingPage) ali null.
// seja(req): začetni podatki prijavljenega učenca (server/jedro/zacetni-podatki.js zacetniPodatki) ali null.
// pot(html, podatki, req): stran z Učno potjo (server/jedro/pot-takoj.js potTakoj) ali null (brez nje).
export function entryPage(publicDir, { version = "", preload = true, landing = null, seja = null, pot = null } = {}) {
  const ver = typeof version === "function" ? version : () => version;
  const file = path.join(publicDir, "index.html");
  // Jedro besedil se izračuna enkrat ob zagonu (EVKLID_SL_JEDRO=0: brez, za primerjavo); napaka: stran brez jedra.
  // Tudi slovenska pristajalna stran ga dobi (meritev hitrosti 21. 11. 2026): obrazec za registracijo (/#registracija,
  // gumb »Začni brezplačno«) tako ne čaka celega slovarja (~83 KB), obiskovalec, ki se ne registrira, pa ga ne prenese.
  const jedroP = (seja || landing) && process.env.EVKLID_SL_JEDRO !== "0" ? slJedro(publicDir).catch(() => null) : Promise.resolve(null);
  let jedro = null;
  // Jedro velja samo za različico datotek ob zagonu: po objavi brez ponovnega zagona (scripts/nadzor.js, do ~20 min)
  // bi obrazec dobil stara besedila in nov ključ bi bil viden kot ključ; tedaj stran brez jedra (cel slovar vnaprej).
  const v0 = ver();
  const jedroZa = (v) => (v === v0 ? jedro : null);
  let built = null; // { mtime, v, html, variants: Map(ključ → { raw, etag, enc }) }
  const variant = (raw) => ({ raw, etag: `"${crypto.createHash("sha1").update(raw).digest("base64url").slice(0, 20)}"`, enc: {} });
  const build = (req) => {
    const mtime = fs.statSync(file).mtimeMs;
    const v = ver();
    if (built?.mtime !== mtime || built.v !== v) {
      const html = entryHtml(publicDir, { version: v, preload }).html;
      built = { mtime, v, html, base: variant(Buffer.from(html)), variants: new Map() };
    }
    let page = null;
    try {
      page = landing?.(req) || null;
    } catch {
      page = null; // napaka pri izrisu: navadna stran (pristajalno stran izriše app.js)
    }
    if (!page) return { v, ...built.base };
    let x = built.variants.get(page.key);
    if (!x) {
      if (built.variants.size >= 64) built.variants.delete(built.variants.keys().next().value);
      // Jedro samo za slovensko stran: druge jezike i18n-osnova.js naloži s celim slovarjem kot prej (prenos ostane vnaprej).
      x = variant(Buffer.from(withLanding(page.lang === "sl" ? withSlJedro(built.html, jedroZa(built.v)) : zaJezik(built.html, page.lang), page)));
      built.variants.set(page.key, x);
    }
    return { v, ...x };
  };
  // Osebna stran (začetni podatki): sestavljena in stisnjena za vsako zahtevo (hitrejša stopnja stiskanja), nikjer shranjena.
  const osebna = (req, res, page, p) => {
    built.seja ||= withSlJedro(withSessionStyles(built.html), jedroZa(built.v));
    // Učna pot, izrisana na strežniku (server/jedro/pot-takoj.js), za učenca z enim profilom; brez nje okostje kot prej.
    const s = pot && p.podatki ? pot(built.seja, p.podatki, req) : built.seja;
    const raw = Buffer.from(withSession(zaJezik(s, p.podatki?.s?.settings?.language), p.json));
    const enc = process.env.EVKLID_COMPRESS === "0" ? null : pickEncoding(req.headers["accept-encoding"]);
    res.setHeader("Cache-Control", "no-store");
    res.setHeader("Vary", "Accept-Encoding, Accept-Language, Cookie");
    if (page.v) res.setHeader("X-Evklid-App", page.v);
    let body = raw;
    if (enc) {
      body = enc === "br" ? zlib.brotliCompressSync(raw, { params: { [zlib.constants.BROTLI_PARAM_QUALITY]: 5, [zlib.constants.BROTLI_PARAM_SIZE_HINT]: raw.length } }) : zlib.gzipSync(raw, { level: 6 });
      res.setHeader("Content-Encoding", enc);
    }
    res.setHeader("Content-Type", "text/html; charset=utf-8");
    res.setHeader("Content-Length", body.length);
    return res.end(body);
  };
  return async (req, res, next) => {
    if ((req.method !== "GET" && req.method !== "HEAD") || (req.path !== "/" && req.path !== "/index.html")) return next();
    let page;
    try {
      if (landing) jedro ??= await jedroP;
      page = build(req);
    } catch {
      return next(); // brez seznama: express.static pošlje navaden index.html
    }
    if (seja) {
      let p = null;
      try {
        jedro ??= await jedroP;
        p = await seja(req);
      } catch {
        p = null; // napaka pri zbiranju: navadna stran (app.js pokliče API sam)
      }
      // Piškotek notranjega klica (npr. nova naprava) dobi brskalnik tudi brez podatkov, kot bi ga dobil klic API.
      for (const c of p?.cookies || []) res.append("Set-Cookie", c);
      if (p?.json && built) return osebna(req, res, page, p);
    }
    const enc = process.env.EVKLID_COMPRESS === "0" ? null : pickEncoding(req.headers["accept-encoding"]);
    const etag = enc ? page.etag.replace(/"$/, `-${enc}"`) : page.etag;
    res.setHeader("Cache-Control", "no-cache");
    // Stran je odvisna od jezika brskalnika in od seje (pristajalna stran samo za obiskovalce brez seje).
    res.setHeader("Vary", landing ? "Accept-Encoding, Accept-Language, Cookie" : "Accept-Encoding");
    if (page.v) res.setHeader("X-Evklid-App", page.v); // tudi ob 304: service worker primerja z APP
    res.setHeader("ETag", etag);
    if (req.headers["if-none-match"] === etag) return res.status(304).end();
    let body = page.raw;
    if (enc) {
      body = page.enc[enc] ||= enc === "br" ? zlib.brotliCompressSync(page.raw, { params: { [zlib.constants.BROTLI_PARAM_QUALITY]: 9 } }) : zlib.gzipSync(page.raw, { level: 9 });
      res.setHeader("Content-Encoding", enc);
    }
    res.setHeader("Content-Type", "text/html; charset=utf-8");
    res.setHeader("Content-Length", body.length);
    return req.method === "HEAD" ? res.end() : res.end(body);
  };
}
