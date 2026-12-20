// AUDIT-251 (P2) in AUDIT-252 (P3), ChatGPT ponovni pregled #1565 (20. 12. 2026, j »prosim za odpravo vseh«).
// 251: »1 constructor → m«, »1 m → toString« … so vrgli TypeError (reading 'forEach'), ker je atom() bral ATOMS[sym]
// tudi za podedovane lastnosti objekta (constructor, toString, valueOf, hasOwnProperty), »__proto__« pa je bil
// »znana enota« prek `sym in OFFSET_TEMP`. Zdaj le lastni ključi: neveljavna enota vrne navodilo ali »Enote … ne pozna«.
// 252: obratne enote v natipkani pretvorbi (»1 Hz → 1/s«, »60 1/min → Hz«) kot iz menija; »1/2 h → min« ostane navodilo.
import { test } from "node:test";
import assert from "node:assert/strict";
import http from "node:http";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";
import { analyze, previewTex } from "../../public/graph/scisolve.js";
import { evaluate, convert } from "../../public/graph/scicore.js";
import { analyzeLive } from "../../public/graph/sci-vnos.js";
import { tipkanaPretvorba, parseUnit, knownUnit, token } from "../../public/graph/enote.js";

const NAVODILO = { code: "unitTarget", info: { typed: true } };
const PODEDOVANE = [...new Set([...Object.getOwnPropertyNames(Object.prototype), ...Object.getOwnPropertyNames(Function.prototype).filter((n) => /^[A-Za-z_]+$/.test(n)), "__proto__", "prototype"])];
const v = (r) => (r?.error ? r.error : { v: Number(r.value.toPrecision(12)), u: r.unit?.sym });
const VSE = [["analyze", analyze], ["evaluate", evaluate], ["analyzeLive", analyzeLive], ["previewTex", previewTex]];
const brezIzjeme = (s, env = {}) => {
  for (const [ime, f] of VSE) assert.doesNotThrow(() => f(s, env), `${ime}: ${JSON.stringify(s)}`);
  assert.doesNotThrow(() => tipkanaPretvorba(s), `tipkanaPretvorba: ${JSON.stringify(s)}`);
};

test("AUDIT-251: podedovane lastnosti objekta niso enote in ne vržejo izjeme", () => {
  assert.ok(PODEDOVANE.includes("constructor") && PODEDOVANE.includes("toString") && PODEDOVANE.includes("valueOf") && PODEDOVANE.includes("hasOwnProperty"));
  for (const u of PODEDOVANE) {
    assert.equal(parseUnit(u), null, u);
    assert.equal(knownUnit(u), false, u);
    for (const s of [`1 ${u} → m`, `1 m → ${u}`, `1 ${u} -> m`, `1 k${u} → m`, `1 ${u}/s → m/s`, `1 m/${u} → m/s`]) {
      brezIzjeme(s);
      // natipkano: obstoječe lokalizirano navodilo (sc.errUnitTyped); »__proto__« s podčrtaji ni zapis enote (napaka znaka)
      for (const f of [analyze, evaluate]) assert.deepEqual(f(s, {}).error, /^[A-Za-z]+$/.test(u) ? NAVODILO : f(s, {}).error, s);
      assert.ok(analyze(s, {}).error, s);
    }
    // žeton (prilepljen ⟦…⟧): »Enote … kalkulator ne pozna«
    for (const s of [`1 ${token(u)} → ${token("m")}`, `5 ${token(u)}`, `1 ${token("K")} → ${token(u)}`]) {
      brezIzjeme(s);
      assert.deepEqual(analyze(s, {}).error, { code: "unitUnknown", info: { u } }, s);
    }
  }
  // primeri iz drugega pregleda ChatGPT (19. 12.)
  for (const s of ["2 constructor → m", "2 m → constructor", "2 toString → m", "2 m → toString", "2 valueOf → m", "2 m → hasOwnProperty"]) {
    for (const f of [analyze, evaluate]) assert.deepEqual(f(s, {}).error, NAVODILO, s);
    assert.doesNotThrow(() => analyzeLive(s, {}), s);
    assert.doesNotThrow(() => previewTex(s, {}), s);
  }
  // pretvornik količin (scicore convert): le lastni ključi
  assert.ok(Number.isNaN(convert(5, "temperature", "constructor", "toString")));
  assert.equal(convert(20, "temperature", "°C", "K"), 293.15);
  // po neveljavnem vnosu kalkulator normalno računa naprej
  assert.deepEqual(v(analyze("72 km/h → m/s", {})), { v: 20, u: "m/s" });
});

test("AUDIT-251: neznane, neveljavne sestavljene in naključne enote ne vržejo izjeme", () => {
  for (const u of ["xyz", "kmh", "km/h/s", "m//s", "/s", "m·", "·m", "m^7", "m⁷", "1/", "1/1/s", "°K", "°", "μ", "da", "Ω/", "m²²", "kgg"]) {
    assert.doesNotThrow(() => parseUnit(u), u);
    assert.equal(knownUnit(u), false, u);
    for (const s of [`1 ${u} → m`, `1 m → ${u}`, `1 ${token(u)} → ${token("m")}`]) brezIzjeme(s);
  }
  // naključni nizi iz črk enot, števk, puščic, žetonov in ločil (ponovljivo seme)
  let seme = 2512;
  const rnd = (n) => ((seme = (seme * 1103515245 + 12345) % 2147483648), seme % n);
  const KOSI = ["1", "72", "9,81", "1e3", " ", "→", "->", "/", "·", "*", "^2", "²", "km", "h", "m", "s", "°C", "K", "l", "µ", "Hz", "constructor", "toString", "__proto__", "⟦", "⟧", "(", ")", "-", "lim", "x", "=", ";", "Ans"];
  for (let i = 0; i < 3000; i++) {
    const s = Array.from({ length: 1 + rnd(9) }, () => KOSI[rnd(KOSI.length)]).join("");
    brezIzjeme(s);
    brezIzjeme(s, { comma: false });
  }
  assert.deepEqual(v(analyze("2 l → ml", {})), { v: 2000, u: "mL" });
});

test("AUDIT-252: obratne enote v natipkani pretvorbi kot iz menija, ulomki ostanejo ulomki", () => {
  const primeri = [
    ["1 Hz → 1/s", 1, "1/s", "Hz", "1/s"],
    ["1000 Hz → 1/s", 1000, "1/s", "Hz", "1/s"],
    ["1 1/s → Hz", 1, "Hz", "1/s", "Hz"],
    ["60 1/min → Hz", 1, "Hz", "1/min", "Hz"],
    ["1 kHz → 1/s", 1000, "1/s", "kHz", "1/s"],
    ["1 kHz -> 1 / s", 1000, "1/s", "kHz", "1/s"],
  ];
  for (const [vnos, val, u, a, b] of primeri) {
    const n = Number(vnos.split(" ")[0]);
    const meni = `${n} ${token(a)} → ${token(b)}`;
    assert.deepEqual(v(analyze(meni, {})), { v: val, u }, meni);
    for (const [ime, f] of VSE.slice(0, 3)) assert.deepEqual(v(f(vnos, {})), { v: val, u }, `${ime}: ${vnos}`);
    assert.equal(previewTex(vnos, {}), previewTex(meni, {}), vnos);
  }
  // nejasno ostane navodilo: 1/2 h (ulomek), 11/s (število 11 ali 1 · 1/s?), 1 1/2 h
  for (const s of ["1/2 h → min", "11/s → Hz", "1 1/2 h → min", "1/s → Hz"]) assert.deepEqual(analyze(s, {}).error, NAVODILO, s);
  // brez puščice nič novega: ulomki, simbolni izrazi, limite, enačbe
  assert.equal(analyze("72/3", {}).value, 24);
  assert.equal(analyze("1/2", {}).value, 0.5);
  assert.equal(analyze("lim_(x→0)(sin(x)/x)", {}).value, 1);
  assert.equal(analyze("lim_(x->0)(sin(x)/x)", {}).value, 1);
  assert.deepEqual(analyze("x/2 = 1", {}).roots, [2]);
  assert.equal(tipkanaPretvorba("1/s"), null);
});

test("AUDIT-251/252: obvezne regresije (vejica in pika, negativno, znanstveni zapis, temperature, nezdružljive, mešano, dolgo)", () => {
  const R = (s, env = {}) => v(analyze(s, env));
  assert.deepEqual(R("72 km/h → m/s"), { v: 20, u: "m/s" });
  assert.deepEqual(R("72 km/h -> m/s"), { v: 20, u: "m/s" });
  assert.deepEqual(R("100 km/h → m/s"), { v: 27.7777777778, u: "m/s" });
  assert.deepEqual(R("2 l → ml"), { v: 2000, u: "mL" });
  assert.deepEqual(R("5 µm → nm"), { v: 5000, u: "nm" });
  assert.deepEqual(R("20 °C → K"), { v: 293.15, u: "K" });
  assert.deepEqual(R("1e3 m → km"), { v: 1, u: "km" });
  assert.deepEqual(R("9,81 m/s² → km/h²"), { v: 127137.6, u: "km/h²" });
  assert.deepEqual(R("9.81 m/s² → km/h²", { comma: false }), { v: 127137.6, u: "km/h²" });
  assert.deepEqual(R("2.5 km → m", { comma: false }), { v: 2500, u: "m" });
  assert.deepEqual(R("2,5 km → m"), { v: 2500, u: "m" });
  assert.deepEqual(R("-40 °C → °F"), { v: -40, u: "°F" });
  assert.deepEqual(R("−5 °C → °F"), { v: 23, u: "°F" });
  assert.deepEqual(R("-3 m → cm"), { v: -300, u: "cm" });
  assert.deepEqual(R("3·10^8 m/s → km/h"), { v: 1.08e9, u: "km/h" });
  assert.deepEqual(R("2E-3 kg → g"), { v: 2, u: "g" });
  assert.deepEqual(R("2 Hz → 1/s"), { v: 2, u: "1/s" });
  assert.deepEqual(R(".5 m → cm"), { v: 50, u: "cm" });
  assert.deepEqual(R(".5 m → cm", { comma: false }), { v: 50, u: "cm" });
  assert.notDeepEqual(analyze(",5 m → cm", {}).error, NAVODILO); // vejica na začetku ni število (kot ,5 + 1): ne navodilo za enote
  assert.equal(analyze("5 km → kg", {}).error.code, "unitConvert");
  assert.equal(analyze("1 Hz → m", {}).error.code, "unitConvert");
  assert.deepEqual(R(`72 ${token("km/h")} → m/s`), { v: 20, u: "m/s" });
  assert.deepEqual(R(`72 km/h → ${token("m/s")}`), { v: 20, u: "m/s" });
  assert.deepEqual(R(`1 ${token("Hz")} → 1/s`), { v: 1, u: "1/s" });
  assert.equal(analyze("lim_(x→0)(sin(x)/x)", {}).value, 1);
  assert.equal(analyze("72/3", {}).value, 24);
  // varovalo pred ReDoS v regularnih izrazih enot. Število ima 1.000 števk (prej 5.000): že nad mejo 200 znakov,
  // a branje dolgega števila je samo po sebi približno kvadratno (5.000 števk ~1 s na vseh vhodih), kar je v CI
  // pod obremenitvijo preseglo 2 s (PR #1573, testi 1/8, dvakrat) in ni povezano z enotami.
  const t0 = Date.now();
  for (const s of [`1 a${" ".repeat(20000)}! → m`, `1 m → 1/${" ".repeat(20000)}!`, `${"1".repeat(1000)} constructor → m`]) brezIzjeme(s);
  assert.ok(Date.now() - t0 < 2000, `${Date.now() - t0} ms`);
});

const require = createRequire(import.meta.url);
let playwright = null;
try {
  playwright = require("playwright");
} catch {}
const PUB = path.resolve("public");
const KX = path.resolve("node_modules/katex/dist");
const PAGE = `<!doctype html><meta charset="utf-8"><link rel="stylesheet" href="/vendor/katex/katex.min.css"><link rel="stylesheet" href="/graph.css"><script src="/vendor/katex/katex.min.js"></script><div id="s" style="height:700px"></div>
<script type="module">
import { createScientific } from "/graph/sci.js";
localStorage.clear();
// enota Ans iz shrambe (starejša ali ponarejena): »constructor« ni enota, Ans ostane število (AUDIT-251)
if (location.search.includes("ans")) localStorage.setItem("t-sci", JSON.stringify({ ans: 5, ansUnit: "constructor" }));
window.sci = createScientific(document.getElementById("s"), { t: (k) => k, icon: () => "", locale: () => "sl", storageKey: () => "t-sci", toast() {}, canSteps: () => false });
window.ready = true;
</script>`;

test("AUDIT-251/252: v kalkulatorju neveljavna enota da navodilo, nato veljaven račun; brez omrežja in brez AI", { skip: playwright ? false : "Playwright ni nameščen" }, async (t) => {
  const server = http.createServer((req, res) => {
    const url = decodeURIComponent(req.url.split("?")[0]);
    if (url === "/stran.html") return res.writeHead(200, { "content-type": "text/html; charset=utf-8" }).end(PAGE);
    const file = url.startsWith("/vendor/katex/") ? path.join(KX, url.slice(14)) : path.join(PUB, path.normalize(url));
    if (!(file.startsWith(PUB) || file.startsWith(KX)) || !fs.existsSync(file) || fs.statSync(file).isDirectory()) return res.writeHead(404).end();
    res.writeHead(200, { "content-type": file.endsWith(".js") ? "text/javascript" : file.endsWith(".css") ? "text/css" : "application/octet-stream" }).end(fs.readFileSync(file));
  });
  await new Promise((ok) => server.listen(0, "127.0.0.1", ok));
  const browser = await playwright.chromium.launch();
  t.after(async () => {
    await browser.close();
    server.close();
  });
  const page = await browser.newPage();
  const napake = [];
  page.on("pageerror", (e) => napake.push(e.message));
  await page.goto(`http://127.0.0.1:${server.address().port}/stran.html`);
  await page.waitForFunction(() => window.ready);
  await page.waitForLoadState("networkidle");
  // po nalaganju: računanje brez kakršne koli zahteve (brez povezave, brez klicev AI)
  const zahteve = [];
  page.on("request", (r) => zahteve.push(r.url()));
  const vnesi = async (s) => {
    await page.fill(".sc-input", s);
    await page.press(".sc-input", "Enter");
  };
  for (const s of ["1 constructor → m", "1 m → toString", "1 valueOf → m", "1 m → hasOwnProperty"]) {
    await vnesi(s);
    assert.match(await page.textContent(".sc-live"), /sc\.errUnitTyped/, s);
  }
  await vnesi("72 km/h → m/s");
  await vnesi("1 Hz → 1/s");
  await vnesi("60 1/min → Hz");
  const r = await page.$$eval(".sc-h-row .sc-h-res annotation", (l) => l.map((a) => a.textContent));
  assert.equal(r.length, 3, JSON.stringify(r));
  assert.match(r[0], /20.*m\/s/);
  assert.match(r[1], /1.*1\/s|1.*\\frac\{1\}\{\s*\\mathrm\{s\}|s\^\{-1\}/, r[1]);
  assert.match(r[2], /1.*Hz/);
  assert.deepEqual(zahteve.filter((u) => !/\/vendor\/katex\/fonts\//.test(u)), []);
  // shramba z neveljavno enoto Ans: Ans je 5 brez enote, brez izjeme
  await page.goto(`http://127.0.0.1:${server.address().port}/stran.html?ans`);
  await page.waitForFunction(() => window.ready);
  await vnesi("Ans*2");
  const a = await page.$$eval(".sc-h-row .sc-h-res annotation", (l) => l.map((x) => x.textContent));
  assert.match(a.at(-1), /^= ?10$/, JSON.stringify(a));
  assert.deepEqual(napake, []);
});
