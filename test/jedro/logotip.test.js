// Logotip (kristal soli, scripts/slike/logotip.cjs): vse ikone obstajajo v pravih velikostih, vmesnik uporablja ikono »kristal«,
// stari logotip (»elementi«, akademski klobuček) ne ostane nikjer.
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { createRequire } from "node:module";

const ROOT = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
const read = (f) => fs.readFileSync(path.join(ROOT, f));
const pngSize = (buf) => [buf.readUInt32BE(16), buf.readUInt32BE(20)];

test("logo: every install icon exists as PNG with the expected size", () => {
  const want = {
    "public/icons/icon-192.png": 192, "public/icons/icon-512.png": 512, "public/icons/maskable-512.png": 512,
    "public/icons/apple-touch-icon.png": 180, "mobile/assets/icon.png": 1024, "mobile/assets/splash-icon.png": 512,
    "mobile/assets/android-icon-foreground.png": 1024, "mobile/assets/android-icon-background.png": 1024,
    "mobile/assets/android-icon-monochrome.png": 1024, "assets/evklid.png": 1024,
  };
  for (const [f, n] of Object.entries(want)) {
    const b = read(f);
    assert.equal(b.toString("latin1", 1, 4), "PNG", `${f} ni PNG`);
    assert.deepEqual(pngSize(b), [n, n], `${f} mora biti ${n} × ${n}`);
  }
  const ico = read("assets/evklid.ico");
  assert.equal(ico.readUInt16LE(2), 1, "evklid.ico je ikona");
  assert.ok(ico.readUInt16LE(4) >= 4, "evklid.ico ima več velikosti (16 … 256)");
});

test("logo: favicon SVG and the in-app icon are the salt crystal", () => {
  const fav = read("public/icons/favicon.svg").toString();
  assert.match(fav, /^<svg[^>]+viewBox="0 0 64 64"/);
  assert.ok(/<mask id=/.test(fav) && (fav.match(/<circle /g) || []).length >= 7 * 2, "polni znak: ploskve z masko in 7 ionov");
  const html = read("public/index.html").toString();
  assert.ok(html.includes('href="/icons/favicon.svg?v='), "index.html naloži favicon.svg (z ?v=, da brskalnik ne kaže stare ikone)");
  for (const f of ["public/index.html", "public/ucitelj.html"]) assert.ok(read(f).toString().includes('data-icon="kristal"'), `${f}: logotip je ikona kristal`);
  const icons = read("public/icons.js").toString();
  assert.ok(icons.includes('"kristal":'), "icons.js ima ikono kristal");
  assert.ok(!icons.includes('"elementi":'), "stara ikona logotipa je odstranjena");
  const { tile } = createRequire(import.meta.url)(path.join(ROOT, "scripts", "slike", "logotip.cjs"));
  assert.equal(tile({ size: 64, pad: 0.1, radius: 0.22 }) + "\n", fav, "favicon.svg je enak izrisu scripts/slike/logotip.cjs");
});

// Brskalnik si ikono zapomni po naslovu: vsaka stran jo naloži z ?v=, sicer ostane stari klobuček (j 2026-11-04).
test("logo: every HTML page links the icon with a cache-busting ?v=", () => {
  const pages = fs.readdirSync(path.join(ROOT, "public")).filter((f) => f.endsWith(".html"));
  for (const f of pages) {
    const html = read(`public/${f}`).toString();
    assert.match(html, /rel="icon"[^>]+href="\/icons\/[\w.-]+\?v=/, `${f}: <link rel="icon"> z ?v=`);
    assert.ok(!/href="\/icons\/(favicon\.svg|icon-192\.png|apple-touch-icon\.png)"/.test(html), `${f}: ikona brez ?v=`);
  }
  const gate = read("server/accounts/gate.js").toString();
  assert.ok(gate.includes('rel="icon"') && gate.includes("apple-touch-icon.png?v="), "prijavna stran ima ikono z ?v=");
});

// Strani, ki jih izdela strežnik (tisk učbenika, gradiva, /gradiva/tisk/<žeton>, predračun ...), imajo enake ikone
// kot index.html; brez njih Chrome na Androidu pokaže star /favicon.ico iz predpomnilnika (j 2026-11-18).
test("logo: server-rendered HTML pages link the versioned icons (server/jedro/ikone.js)", async () => {
  const { IKONE_HEAD, IKONE_VERZIJA } = await import("../../server/jedro/ikone.js");
  const index = read("public/index.html").toString();
  for (const l of IKONE_HEAD.match(/<link [^>]+>/g)) assert.ok(index.includes(l), `index.html ima enako povezavo: ${l}`);
  assert.equal(IKONE_HEAD.match(/<link /g).length, 3);
  assert.ok(IKONE_HEAD.includes(`?v=${IKONE_VERZIJA}`));
  const { shell } = await import("../../server/vsebina/textbook-print.js");
  const page = shell("Naslov", "<p>x</p>");
  assert.ok(page.includes(IKONE_HEAD) && page.indexOf(IKONE_HEAD) < page.indexOf("</head>"), "lupina tiska (učbenik, gradiva) ima ikone v <head>");
  // Vsaka datoteka v server/, ki pošlje celo HTML stran, uporabi IKONE_HEAD ali ima ikono z ?v= (e-pošta nima zavihka).
  const walk = (d) => fs.readdirSync(d, { withFileTypes: true }).flatMap((e) => (e.isDirectory() ? walk(path.join(d, e.name)) : e.name.endsWith(".js") ? [path.join(d, e.name)] : []));
  for (const f of walk(path.join(ROOT, "server"))) {
    const rel = path.relative(ROOT, f);
    if (rel === path.join("server", "accounts", "email.js") || rel === path.join("server", "jedro", "ikone.js")) continue;
    const src = fs.readFileSync(f, "utf8");
    if (!/<!doctype html/i.test(src)) continue;
    assert.ok(src.includes("IKONE_HEAD") || /rel="icon"[^>]+href="\/icons\/[\w.-]+\?v=/.test(src), `${rel}: HTML stran brez ikon (uporabi IKONE_HEAD iz server/jedro/ikone.js)`);
  }
});
