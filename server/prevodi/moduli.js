// Angleške različice modulov (naslov …?l=en): kateri moduli jih imajo, priprava in predpomnilnik. Pretvorba: pretvornik.js.
// Brskalnik (public/): modul dobi ?l=en v vseh uvozih natanko takrat, ko ima slovar on ali katera od njegovih odvisnosti (ali ko
// uvaža z izračunanim naslovom). Isti modul ima zato v strani vedno en sam naslov in eno stanje; moduli brez prevoda ostanejo skupni.
// Strežnik (generatorji nalog, katalog simulacij): registerHooks, spodaj.
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import crypto from "node:crypto";
import * as nodeModule from "node:module";
import { fileURLToPath, pathToFileURL } from "node:url";
import { prevediHtml, prevediJson } from "./html.js";

export const KOREN = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
const SLOVARJI = process.env.EVKLID_PREVOD_SLOVARJI || path.join(KOREN, "server", "prevodi", "en", "koda"); // spremenljivka: testi
const PUBLIC = path.join(KOREN, "public");
const POMOC = path.join(PUBLIC, "prevod-kode.js");
export const potSlovarja = (datoteka) => path.join(SLOVARJI, `${path.relative(KOREN, datoteka)}.json`);
export const imaSlovar = (datoteka) => fs.existsSync(potSlovarja(datoteka));

export function slovar(datoteka) {
  try {
    return JSON.parse(fs.readFileSync(potSlovarja(datoteka), "utf8"));
  } catch (e) {
    if (e.code === "ENOENT") return {};
    throw e;
  }
}

// ---------- predpomnilnik pretvorjenih modulov na disku (ključ je vsebina: nikoli zastarel) ----------
const MAPA = process.env.EVKLID_PREVOD_PREDPOMNILNIK || path.join(os.tmpdir(), `evklid-prevod-${process.getuid?.() ?? 0}`);
let pretvornik = null;
const zahtevaj = nodeModule.createRequire(import.meta.url);
function nalozi() {
  return (pretvornik ||= zahtevaj("./pretvornik.js")); // acorn šele, ko ga kdo potrebuje (sinhrono: kliče ga tudi kljuka za nalaganje modulov)
}
const RAZLICICA = crypto.createHash("sha1").update(fs.readFileSync(new URL("./pretvornik.js", import.meta.url))).digest("hex");
// Mapa v /tmp je prava samo, če je naša: tuji uporabnik istega računalnika ne sme podtakniti kode.
let varna = null;
function mapaVarna() {
  if (varna !== null) return varna;
  try {
    fs.mkdirSync(MAPA, { recursive: true, mode: 0o700 });
    const st = fs.lstatSync(MAPA);
    varna = st.isDirectory() && (!process.getuid || (st.uid === process.getuid() && !(st.mode & 0o022)));
  } catch {
    varna = false;
  }
  return varna;
}
function pretvorjeno(datoteka, moznosti, sol) {
  const src = fs.readFileSync(datoteka, "utf8");
  const s = slovar(datoteka);
  const ime = path.join(MAPA, `${crypto.createHash("sha256").update(RAZLICICA).update(src).update("\0").update(JSON.stringify(s)).update("\0").update(`${moznosti.pomoc || ""}|${sol}`).digest("hex").slice(0, 32)}.js`);
  try {
    if (mapaVarna()) return fs.readFileSync(ime, "utf8");
  } catch {}
  const out = nalozi().pretvori(src, s, moznosti);
  if (mapaVarna()) try {
    const zacasno = `${ime}.${process.pid}.${crypto.randomBytes(8).toString("hex")}`;
    fs.writeFileSync(zacasno, out, { flag: "wx", mode: 0o600 });
    fs.renameSync(zacasno, ime);
  } catch {} // brez predpomnilnika na disku deluje enako, le počasneje
  return out;
}

// ---------- brskalnik ----------
// Skupni moduli: jezik mora biti znan pred njimi in ima lahko samo eno stanje.
const NIKOLI = new Set(["zagon.js", "dotik.js", "i18n.js", "i18n-osnova.js", "i18n-zasloni.js", "i18n/languages.js", "i18n/sl.js", "i18n/sl-3d.js", "prevod-kode.js", "sw.js"]);
const VEDNO = new Set(["kliki.js", "zasloni-vnaprej.js"]); // seznama vnaprejšnjih prenosov (/lene-odvisnosti.js?l=en in ZASLONI)
const NAVIDEZNI = new Set(["lene-odvisnosti.js"]); // pripravi ga strežnik (server/app.js), ne datoteka
const STATICNI = /(?:^|[;\n}])\s*(?:import\s+(?:[\w*{}\s,$]+?\s+from\s+)?|export\s+(?:\*(?:\s+as\s+\w+)?|\{[^}]*\})\s+from\s+)["']([^"']+)["']/g;
const DINAMICNI = /\bimport\(\s*["'`]([^"'`$]+)["'`]\s*\)/g;
const IZRACUNANI = /\bimport\(\s*(?!["'][^"']*["']\s*\)|`[^`$]*`\s*\))/;

const vPublic = (iz, spec) => {
  if (/^(?:https?:)?\/\//.test(spec) || !/^[./]/.test(spec)) return null;
  const cilj = spec.startsWith("/") ? path.join(PUBLIC, spec) : path.resolve(path.dirname(iz), spec);
  const rel = path.relative(PUBLIC, cilj.replace(/[?#].*$/, "")).split(path.sep).join("/");
  return rel.startsWith("..") || rel.startsWith("vendor/") ? null : rel;
};
// Statični uvozi skupnih modulov so prav tako skupni (npr. odgovor.js v i18n-osnova.js): sicer bi obstajali dvakrat.
function skupni(abs, src, nikoli) {
  for (const m of src.matchAll(STATICNI)) {
    const cilj = vPublic(abs, m[1]);
    if (!cilj || nikoli.has(cilj) || !fs.existsSync(path.join(PUBLIC, cilj))) continue;
    nikoli.add(cilj);
    skupni(path.join(PUBLIC, cilj), fs.readFileSync(path.join(PUBLIC, cilj), "utf8"), nikoli);
  }
}
let graf = null;
/** Moduli z angleško različico (poti v public/). Izračun enkrat na proces (~700 datotek); razvoj: ponovni zagon. */
export function prevedeniModuli() {
  if (graf) return graf;
  const uvozniki = new Map();
  const nikoli = new Set(NIKOLI);
  const zacetni = new Set();
  for (const f of fs.readdirSync(PUBLIC, { recursive: true })) {
    if (!f.endsWith(".js")) continue;
    const rel = f.split(path.sep).join("/");
    const abs = path.join(PUBLIC, f);
    const src = fs.readFileSync(abs, "utf8");
    if (NIKOLI.has(rel)) {
      skupni(abs, src, nikoli);
      continue;
    }
    if (VEDNO.has(rel) || imaSlovar(abs) || (IZRACUNANI.test(src) && /^\s*(?:import|export)\b/m.test(src))) zacetni.add(rel);
    for (const re of [STATICNI, DINAMICNI])
      for (const m of src.matchAll(re)) {
        const cilj = vPublic(abs, m[1]);
        if (!cilj) continue;
        if (!uvozniki.has(cilj)) uvozniki.set(cilj, new Set());
        uvozniki.get(cilj).add(rel);
      }
  }
  const vsi = new Set();
  const vrsta = [...zacetni];
  while (vrsta.length) {
    const x = vrsta.pop();
    if (vsi.has(x) || nikoli.has(x)) continue;
    vsi.add(x);
    for (const u of uvozniki.get(x) || []) vrsta.push(u);
  }
  return (graf = vsi);
}
export const nastaviGraf = (moduli) => (graf = moduli && new Set(moduli)); // iz niti (ogrevanje.js); null: izračunaj znova

// Naslov modula v prevedeni strani (»/x.js« → »/x.js?l=en«, če ima angleško različico).
export const prevedenNaslov = (url) => (prevedeniModuli().has(url.replace(/^\//, "")) ? `${url}?l=en` : url);

/** Koda modula public/<rel> za ?l=en. Modul brez angleške različice: povezava na skupni modul (isto stanje). null: ni datoteke. */
export function modulZaBrskalnik(rel) {
  const abs = path.join(PUBLIC, rel);
  if (!abs.startsWith(PUBLIC + path.sep) || !fs.existsSync(abs)) return null;
  const moduli = prevedeniModuli();
  if (!moduli.has(rel)) {
    const src = fs.readFileSync(abs, "utf8");
    const pot = JSON.stringify(`/${rel}`);
    if (!/^\s*(?:import|export)\b/m.test(src)) return src;
    return `export * from ${pot};${/\bexport\s+default\b|\bas\s+default\b/.test(src) ? `export { default } from ${pot};` : ""}\n`;
  }
  const uvoz = (spec) => {
    const cilj = vPublic(abs, spec);
    if (!cilj || /[?&]l=/.test(spec) || !(moduli.has(cilj) || NAVIDEZNI.has(cilj))) return spec;
    return spec.includes("?") ? spec.replace("?", "?l=en&") : `${spec}?l=en`;
  };
  if (rel === "zasloni-vnaprej.js") return fs.readFileSync(abs, "utf8").replace(/"(\.\/[\w./-]+\.js)"/g, (_, u) => JSON.stringify(uvoz(u)));
  return pretvorjeno(abs, { uvoz, samoUvoz: !imaSlovar(abs) }, `brskalnik\0${rel}\0${imaSlovar(abs)}\0${podpisGrafa()}`);
}
/** Slike lekcije (.html) ali podatki 3D (.json) z angleškim besedilom; null, če datoteka nima slovarja. */
export function podatkiZaBrskalnik(rel) {
  const abs = path.join(PUBLIC, rel);
  if (!abs.startsWith(PUBLIC + path.sep) || !imaSlovar(abs) || !fs.existsSync(abs)) return null;
  const s = fs.readFileSync(abs, "utf8");
  return rel.endsWith(".html") ? prevediHtml(s, slovar(abs)) : prevediJson(s, slovar(abs));
}
let podpis = null;
const podpisGrafa = () => (podpis?.za === prevedeniModuli() ? podpis.v : (podpis = { za: prevedeniModuli(), v: crypto.createHash("sha1").update([...prevedeniModuli()].sort().join()).digest("hex") }).v);

/** Del različice datotek aplikacije (server/app.js): nov prevod da novo različico, da service worker ne streže starih kopij. */
export function oznakaPrevodov() {
  const h = crypto.createHash("sha1").update(RAZLICICA).update(fs.readFileSync(new URL("./html.js", import.meta.url)));
  try {
    for (const f of fs.readdirSync(SLOVARJI, { recursive: true }).sort()) {
      if (!f.endsWith(".json")) continue;
      const st = fs.statSync(path.join(SLOVARJI, f));
      h.update(`${f}|${st.size}|${Math.round(st.mtimeMs)}\n`);
    }
  } catch {}
  return h.digest("hex").slice(0, 12);
}

// ---------- strežnik ----------
const GENERATORJI = path.join(KOREN, "server", "practice", "generators");
const PRACTICE = path.join(KOREN, "server", "practice");
// Moduli, ki imajo v angleški različici svojo kopijo tudi brez slovarja (uvažajo prevedene ali pišejo decimalna števila).
const lasten = (f) =>
  (path.dirname(f) === GENERATORJI && !path.basename(f).startsWith("exam-")) || (path.dirname(f) === PRACTICE && ["index.js", "rng.js", "mesta.js", "choice.js"].includes(path.basename(f)));
const zaStreznik = (f) => f.startsWith(KOREN + path.sep) && !f.includes(`${path.sep}node_modules${path.sep}`) && (lasten(f) || imaSlovar(f));
const jeEn = (url) => /[?&]l=en(?:&|$)/.test(url || "");
const nalozeni = new Set();
let kljuka = null;
function zagotoviKljuko() {
  kljuka ||= nodeModule.registerHooks({
    resolve(spec, ctx, naprej) {
      const r = naprej(spec, ctx);
      if (!jeEn(ctx.parentURL) || jeEn(r.url) || !r.url.startsWith("file:")) return r;
      return zaStreznik(fileURLToPath(r.url)) ? { ...r, url: `${r.url}?l=en` } : r;
    },
    load(url, ctx, naprej) {
      if (!jeEn(url) || !url.startsWith("file:")) return naprej(url, ctx);
      const f = fileURLToPath(url.replace(/\?.*$/, ""));
      nalozeni.add(f);
      return { format: "module", shortCircuit: true, source: kodaZaStreznik(f) };
    },
  });
}
// Nabora za razvrščanje primerja generator s slovenskim seznamom izločenih primerov (razvrscanje-sporni.json): prevod šele ob izpisu.
const SAMO_PONORI = new Set(["nar-data.js", "bio-data.js"].map((f) => path.join(PUBLIC, "sim", f)));
export const kodaZaStreznik = (f) => pretvorjeno(f, { pomoc: pathToFileURL(POMOC).href, streznik: true, samoPonori: SAMO_PONORI.has(f) }, `streznik${SAMO_PONORI.has(f)}`);
/** Angleška različica strežniškega modula (npr. generatorji): isti izvozi, prevedena besedila. */
export function uvoziEn(datoteka) {
  zagotoviKljuko();
  return import(`${pathToFileURL(datoteka).href}?l=en`);
}
export const nalozeniEn = () => [...nalozeni];
/** Datoteke, ki jih potrebujejo angleški generatorji (za pripravo v ozadju, ogrevanje.js). */
export const datotekeGeneratorjev = () => [
  ...["index.js", "rng.js", "mesta.js", "choice.js"].map((f) => path.join(PRACTICE, f)).filter((f) => fs.existsSync(f)),
  ...fs.readdirSync(GENERATORJI).filter((f) => f.endsWith(".js") && !f.startsWith("exam-")).map((f) => path.join(GENERATORJI, f)),
];
